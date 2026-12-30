  { Generated roots keep the original slots. Only the selected root gets
    an executable image and a private copy of its MX data and imports. }
  procedure LoadArmRoot(Slot: Integer; const Name,Stem: string;
    Stamp: Cardinal; var Image: TCodeModule; const ExpectedImports: array of Integer);
  var Target: Integer;
  begin
    { The default launcher passes the unqualified command (bcad). Another
      root with the same module name, bcad.473, requires its explicit slot. }
    if (EntryIndex<>Slot) and ((EntryIndex<>-1) or (EntryName<>Stem)) then Exit;
    if Name<>EntryName then raise ECommandError.Create('invalid ARM binding '+EntryName);
    for Target in ExpectedImports do
      if (Target<0) or (Target>=Length(Modules)) or (Target=Slot) then
        raise ECommandError.Create('invalid ARM import slot');
    OpenArm(Stem,ArmAOT,True);
    try
      if ArmImage.Format.Stamp<>Stamp then raise ELoadError.Create('invalid .cod module version');
      ArmImage.InitModule(Name,Image,ExpectedImports);
    except
      on E: ELoadError do raise ECommandError.Create(ArmPath+': '+E.Message);
    end;
    ArmSlot := Slot;
  end;

  procedure BindArmModules;
  var Slot: Integer;

    procedure LinkImports(var Image: TCodeModule; const Imports: TArmImports);
    var I,Target: Integer;
    begin
      if Length(Imports)<>Length(Image.Imports) then
        raise ECommandError.Create(Image.Name+': invalid .cod import count');
      for I := 0 to High(Imports) do
      begin
        Target := ResolveArmImport(ArmBindings,Imports[I]);
        { Generated Init procedures define the permitted call graph. An
          otherwise valid service must not replace another import ordinal. }
        if (Target<>Image.Imports[I].Target) or (Target<0) or
           (Target>=Length(Modules)) or (Modules[Target].Name='') then
          raise ECommandError.Create(Image.Name+': invalid .cod import '+Imports[I].Name);
        Image.Imports[I].Name := Imports[I].Name;
        Image.Imports[I].Stamp := Imports[I].Stamp;
        Image.Imports[I].Target := Target;
      end;
    end;

  begin
    try
      if ArmImage<>nil then
        LinkImports(Modules[ArmSlot],ArmImage.Format.Imports);
      for Slot in ArmLibrarySlots do
        BindArmLibrary(Slot,Modules[Slot]);
    except
      on E: EArmFormat do raise ECommandError.Create(E.Message);
    end;
  end;

  {$I exlegacybuffer.inc}
  procedure StoreEnvData(var Err: Integer; At: Integer; const Bytes: RawByteString); forward;
  function IOService(Op,A,B: Integer): Integer; forward;
  function WalkService(Op,A,B: Integer): Integer; forward;
  procedure LegacyTaskService(Op,A,B: Integer); forward;
  function FileTermService(Op,A,B: Integer): Integer; forward;
  function DeviceService(Op,A,B: Integer): Integer; forward;
  procedure InstallReaction(R: Integer); forward;
  procedure RemoveReaction(R: Integer); forward;
  procedure RaiseReaction(Reason: Integer); forward;

  procedure RunArmRoot(var Counter: Integer; const API: TDirectContext; LibraryEntry: Pointer=nil);
  type PArmDirect = ^TArmDirect;
       TPair = packed record case Boolean of
         False: (Wide: Int64);
         True: (Lo,Hi: Cardinal);
       end;
  var Space: TUserSpace;
      Entry: Pointer;
      User: PArmDirect;
      Resume: PLongInt;
      Operation: TArmOperation;
      Number: Cardinal;
      A,B,C,K,Index,Left,Right: Integer;
      V: TPair;

    function Import(Ordinal: Integer): Integer;
    begin
      { Resolve against the currently executing module, including callbacks. }
      Result := API.Target(Ordinal);
      if (Result<0) or (Result>=Length(Modules)) then Trap('ARM import bounds');
    end;

    procedure CheckProc(Slot,ProcNo: Integer);
    begin
      if (Slot<0) or (Slot>=Length(Modules)) or (ProcNo<0) or
         (ProcNo>255) or ((Globals[Slot]<>0) and (ProcNo>=Modules[Slot].Procs)) then
        Trap('ARM procedure bounds');
    end;

    procedure CheckIndirect;
    var T,Slot,N: Integer;
    begin
      { IndirectCall uses Take on the MX process stack. The expression
        stack contains only call arguments at this point. }
      if S<=Floor then Trap('process stack underflow');
      T := Mem[S-1];
      if (T=SourceReader) or (T=StreamWriter) then Exit;
      Slot := ProcedureModule(T);
      if not TurboHook(Slot,T) then CheckProc(Slot,Cardinal(T) shr 24);
      { A library may call back into a prepared importer. Native services
        without globals still require an explicit import by the caller. }
      if (Slot=Current) or ((Slot<LegacyBase) and (Globals[Slot]<>0)) then Exit;
      for N := 1 to Length(M.Imports) do
        if Slot=Import(N) then Exit;
      Trap('ARM procedure import');
    end;

    function OutputWord(Address: Cardinal): PLongInt;
    begin
      if (Address and 3<>0) or (Address<Space.DataBase) or
         (Address>Space.DataBase+UserSectionSize-SizeOf(Integer)) then
        Trap('ARM output bounds');
      Result := PLongInt(Address);
    end;

    procedure CheckSpan(Address,Count: Integer);
    begin
      { Check the contiguous host range after translating video aliases.
        Translating only the last word could hide an oversized interval. }
      Index := TranslateAddress(Address,False);
      if (Count<0) or (Count>Length(Mem)-Index) then Trap('ARM copy bounds');
    end;

    procedure SavePC;
    begin
      if Resume^<0 then Trap('ARM continuation');
      Counter := Resume^;
    end;

  begin
    if ArmImage=nil then Trap('unloaded ARM module');
    if LibraryEntry=nil then begin
      if Current<>ArmSlot then Trap('invalid ARM root');
      Entry := ArmImage.Entry;
    end else Entry := LibraryEntry;
    Space := ArmImage.Space;
    Resume := PLongInt(Space.DataBase);
    Resume^ := Counter;
    User := PArmDirect(Space.DataBase+SizeOf(LongInt));
    User^.Frame := L;
    User^.MX := PLongInt(Space.MXBase);
    User^.Limit := Space.MXWords;
    if User^.Limit>$1F0000 then User^.Limit := $1F0000;
    User^.VideoPoll := PedVideo+$20;
    User^.GlobalBase := G;
    User^.GlobalLimit := M.Globals-Length(M.Imports)-1;
    User^.PoolBase := Pools[Current];
    for Operation := Low(TArmOperation) to aoTrapValue do
      User^.Stubs[Operation] := Space.Stub(Ord(Operation)+1);
    User^.Service := TTaskService(Space.Stub(Ord(aoTaskService)+1));
    Space.StartProgram(profileAOT,Entry,PtrUInt(Resume),PtrUInt(User));
    repeat
      { A generated branch can set PC and leave Run without calling Enter
        or Invoke. The next dispatcher entry checks the continuation. }
      case Space.NextService(Number) of
        svcReturn: begin SavePC; Exit end;
        svcInvalid: Trap('invalid AOT service');
      end;
      Operation := TArmOperation(Number-1);
      V.Lo := Space.R[0];
      V.Hi := Space.R[1];
      A := Integer(V.Lo);
      B := Integer(V.Hi);
      C := Integer(Space.R[2]);
      case Operation of
        aoTaskService: case Current of
          38,41,842,844,846,861,863,864: Space.R[0] := Cardinal(IOService(A,B,C));
          45,76,845: Space.R[0] := Cardinal(WalkService(A,B,C));
          851,854,856: LegacyTaskService(A,B,C);
          843,847,848,849,860,872: Space.R[0] := Cardinal(FileTermService(A,B,C));
          857,859,866,869,870,871: Space.R[0] := Cardinal(DeviceService(A,B,C));
          850,865: begin
            { The reaction saves or replaces the caller's continuation. End
              the adapter first and never resume its suspended ARM frame. }
            if (L<Floor) or (L>S-4) or (S<>L+4) or
               (Mem[L+2] and CrossModule=0) or (C<>0) then Trap('invalid reaction frame');
            if (A<ioInstallReaction) or (A>ioRaiseReaction) then Trap('invalid reaction operation');
            API.ReturnFrame();
            case A of
              ioInstallReaction: InstallReaction(B);
              ioRemoveReaction: RemoveReaction(B);
              ioRaiseReaction: RaiseReaction(B);
            end;
            Exit
          end;
        else Trap('invalid AOT task service') end;
        aoReadWord: Space.R[0] := Cardinal(Mem[API.Check(V.Wide)]);
        aoWriteWord: Mem[API.Check(V.Wide)] := C;
        aoReadByte: Space.R[0] := API.Bytes[API.ByteIndex(A,B)];
        aoWriteByte: API.Bytes[API.ByteIndex(A,B)] := Byte(C);
        aoAddWord: begin
          Index := API.Check(A);
          Mem[Index] := Integer(Int64(Mem[Index])+B)
        end;
        aoCheck: Space.R[0] := API.Check(V.Wide);
        aoGlobal: begin
          if A<0 then Trap('global bounds');
          Space.R[0] := API.Global(A)
        end;
        aoReserve: Space.R[0] := API.Reserve(A);
        aoExternalAddress: Space.R[0] := API.ExternalAddress(Import(A),B);
        aoExternalWord: Space.R[0] := Cardinal(API.ExternalWord(Import(A),B));
        aoToken: begin
          if B<0 then Trap('invalid procedure token');
          Space.R[0] := Cardinal(API.Token(A,B))
        end;
        aoPool: Space.R[0] := API.Pool();
        aoArgument: Space.R[0] := Cardinal(API.Argument());
        aoTake: Space.R[0] := Cardinal(API.Take());
        aoResultWord: API.ResultWord(A);
        aoStore: API.Store(A);
        aoRelease: API.Release(A);
        aoRestoreValues: API.RestoreValues(A);
        aoStep: begin
          if A<0 then Trap('ARM continuation');
          API.Step(A)
        end;
        aoTrap: case A of
          0: Trap('invalid continuation');
          1: Trap('invalid procedure');
          2: Trap('range');
          3: Trap('set element');
          4: Trap('dynamic array range');
          5: Trap('TRAP 69');
          6: Trap('TRAP 72');
          7: Trap('NIL');
          8: Trap('division by zero');
          9: Trap('real division by zero');
          10: Trap('TRAP 65');
          11: Trap('TRAP 67');
          12: Trap('TRAP 68');
          13: Trap('TRAP 70');
          14: Trap('TRAP 74');
          15: Trap('TRAP 75');
          16: Trap('TRAP 79');
          17: Trap('TRAP 80');
          18: Trap('TRAP 81');
          19: Trap('TRAP 94');
          20: Trap('TRAP 129');
          21: Trap('TRAP 132');
          22: Trap('TRAP 142');
          23: Trap('TRAP 165');
          24: Trap('TRAP 273');
        else Trap('invalid AOT diagnostic') end;
        aoTrapValue: case A of
          0: Trap('TRAP '+IntToStr(B));
          1: Trap('HALT '+IntToStr(B));
          2: Trap('CPU diagnostic stop $'+IntToHex(B,4));
        else Trap('invalid AOT diagnostic') end;
        aoReadMask: Space.R[0] := Cardinal(Mask);
        aoReadProcessBase: Space.R[0] := ProcessBase;
        aoWriteMask: Mask := A;
        aoReadPort,aoWritePort: begin
          { Ports belong to the MX task. These are never MMIO addresses. }
          if (A<0) or (A>=Length(Ports)) then Trap('ARM port bounds');
          if Operation=aoReadPort then Space.R[0] := Cardinal(Ports[A])
          else API.WritePort(A,B)
        end;
        aoGraphics: begin
          if (A<0) or (A>9) then Trap('invalid bitmap operation');
          API.Graphics(A)
        end;
        aoStaticDisk: begin
          { The guest video window aliases ordinary memory. Validate the
            actual buffer before the disk service uses its raw word index. }
          if SP<5 then Trap('ARM disk arguments');
          if (Stack[SP-5] in [3..5]) and (Stack[SP-4] in [0..7]) then begin
            Index := Stack[SP-2];
            if (Index<=0) or (Index>=Length(Mem)) then Trap('ARM disk address');
            if (Stack[SP-5]<>3) and (Stack[SP-1]>0) and
               (Stack[SP-1]>(Length(Mem)-Index)*SizeOf(LongInt)) then Trap('ARM disk bounds');
          end;
          API.StaticDisk()
        end;
        aoTestResetByte: API.TestResetByte();
        aoResetPorts: API.ResetPorts();
        aoBoxesIntersect: API.BoxesIntersect();
        aoBitTransfer,aoBitField: begin
          if Cardinal(A)>1 then Trap('ARM bit mode');
          if Operation=aoBitTransfer then API.BitTransfer(A<>0)
          else API.BitField(A<>0)
        end;
        aoCopyWords,aoForwardWords: if C<>0 then begin
          if Operation=aoForwardWords then begin
            A := A and $3FFFFFFF;
            B := B and $3FFFFFFF;
          end;
          CheckSpan(A,C);
          CheckSpan(B,C);
          if Operation=aoCopyWords then API.CopyWords(A,B,C)
          else API.ForwardWords(A,B,C)
        end;
        aoCompareText: begin
          OutputWord(Space.R[2]);
          OutputWord(Space.R[3]);
          API.CompareText(A,B,Left,Right);
          PLongInt(Space.R[2])^ := Left;
          PLongInt(Space.R[3])^ := Right
        end;
        aoSaveValues: API.SaveValues();
        { These calls end the generated block. Return to the trusted
          dispatcher immediately, before any nested guest callback can
          reuse the same user stack. Never resume an old ARM frame. }
        aoInterrupt: begin
          if A<0 then Trap('ARM interrupt bounds');
          SavePC;
          API.Interrupt(A);
          Exit
        end;
        aoTransferProcess: begin SavePC; API.TransferProcess(); Exit end;
        aoIdle: begin SavePC; API.Idle(); Exit end;
        aoEnter: begin
          CheckProc(Current,A);
          SavePC;
          API.Enter(A,B);
          Exit
        end;
        aoInvoke: begin
          K := Import(A);
          CheckProc(K,B);
          SavePC;
          API.Invoke(K,B);
          Exit
        end;
        aoReturnFrame: begin
          if (L=0) and TurboEditor(Current) then InstallTurboHooks;
          API.ReturnFrame();
          Exit
        end;
        aoIndirectCall: begin
          CheckIndirect;
          SavePC;
          API.IndirectCall();
          Exit
        end;
        aoFinish: begin Finished := True; Exit end;
      end;
    until False;
  end;
