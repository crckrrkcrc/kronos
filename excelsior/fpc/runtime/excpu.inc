{ A bounded subset of defCodes.d, with word addresses relative to a private
  guest array. Never reinterpret a guest address as a native pointer. }
{$ifdef STATIC_BODY}
procedure TCodeGraph.ExecuteStatic(Context: TObject; const EntryName: string; EntryIndex: Integer);
{$else}
procedure TCodeGraph.Execute(Context: TObject);
{$endif}
const GuestNil = $7FFFFF80;
      SourceReader = -1;
      StreamWriter = -2;
      CrossModule = Low(LongInt);
type TOutputStream = record
       Address: Integer;
       Path: string;
       Data: TBytes;
     end;
var OpenFiles: array of TExBIO;
    GuestPaths: array of TExPaths;
    GuestAPI: TImports;
    GuestKeys,WorkerFrame,WorkerSignal,WorkerId: Integer;
    ProcessCell,Diagnostic,P26: Boolean;
    NextTick,ClockStep: Integer;
    Outputs: array of TOutputStream;
    SignalTable: array of TExSignal;
    MutexTable: array of TExMutex;
    Written,ProcessBase,Mask: Integer;
    Current,InitCount,NextInit: Integer;
    Globals,Order: array of Integer;
    SourceData: TBytes;
    SourcePos,SourceRecord,SourceCapacity,SourceBuffer: Integer;
    M: TCodeModule;
    Task: TExTask;
    IO: TExStdIO;
    Host: TMxListing;
    Pools: array of Integer;
    SourcePath: RawByteString;
    SymbolPath: RawByteString;
    Tree: TWalkTree;
    Dir,Node: TWalkNode;
    L,Floor,Heap,Words,Screen,ErrName: Integer;
    WalkError,BioError: Cardinal;
    TerminalCount,StdCount,BioCount: Integer;
    Storage: array of LongInt;
    MemWords: Integer;
    {$if defined(EX_RPI_BARE) and defined(STATIC_BODY)}
    MX: PLongInt;
    {$endif}
    Stack: array[0..255] of LongInt;
    Base,PC,Start,G,S,SP,Op,J,A,B,C,Steps,StepLimit,OutputBytes: Integer;
    EnvDone: Boolean;
    Ports: array of Integer;
    {$ifdef STATIC_BODY}
    Finished: Boolean;
    RootIndex: Integer;
    {$ifdef EX_RPI_BARE}
    ArmSlot: Integer;
    {$endif}
    {$ifdef EX_STATIC_UNITS}
    Direct: TDirectContext;
    PedVideo,BusChannels,EditorRow: Integer;
    EditorLines: array of RawByteString;
    EditorPath: RawByteString;
    HasPedVideo,WrapDisabled: Boolean;
    KeyboardEOF: Boolean;
    ArcBase,ArcWait: Integer;
    ArcActive,ArcDelivered,ArcReplied: Boolean;
    ArcHooks: array[0..5] of Integer;
    KernelIndex,KernelTask,KernelProcess,KernelArea: Integer;
    KernelWorkers: array of record
      Descriptor,Token,Size,Thread: Integer;
    end;
    KernelActions: array of Integer;
    KernelTick: Int64;
    KernelAreas: array of record
      Handle: Integer;
      Space: TGuestHeap;
    end;
    LegacyBase,LegacyCursor,LegacyTerm: Integer;
    LegacyTransparent,LegacyEvent: Boolean;
    LegacyDX,LegacyDY,LegacyKey,LegacyButtons: Integer;
    LegacyVideo: TLegacyVideo;
    {$ifdef EX_RPI_BARE}
    RasterInput,RasterOutput,LegacyLine: TBytes;
    RasterStem: RawByteString;
    {$endif}
    {$ifndef EX_RPI_BARE}
    LegacyArg: Integer;
    IndexCount: Integer;
    IndexObjects: array[0..990] of Integer;
    {$endif}
    LegacyError: Cardinal;
    LegacyDirs: array of string;
    Reactions: array of record
      Address,ModuleID,Frame,Top,Resume,SavedMask,SavedDepth: Integer;
      Values: array of LongInt;
    end;
    LegacyFiles: array of record
      Stream: TExBIO;
      Pending: Boolean;
      Data: TBytes;
    end;
    LocalSteps,CallbackDepth,CallbackSteps: Integer;
    UserArea,TaskArea,ThreadArea: TGuestHeap;
    ThreadLimit,MainTop: Integer;
    Collectors: array[0..15] of Integer;
    Collecting: Boolean;
    Finals: array of Integer;
    GuestExitCode: Integer;
    Lexicons: array of TLexicon;
    SystemMessages: TLexicon;
    {$ifndef EX_RPI_BARE}
    EditorArea: TGuestHeap;
    Macros: TEditorMacros;
    MacroAddresses: array[TMacroBank,AnsiChar] of Integer;
    Editor: TEditorMemory;
    EditorGlobals,EditorBuffer: Integer;
    EditorBorrowed: Boolean;
    {$endif}
    PointerDevice: TCPD;
    Mouse: TMouseQQ;
    GraphBitmap,GraphPalette,GraphCursor,GraphKey: Integer;
    Services: TImports;
    Serial: TSerialPort;
    SerialCoder,TerminalIndex,KeyboardIndex: Integer;
    ConsoleOnline,ConsolePrepared: Boolean;
    Walks: array of record Cursor: TWalkTree; Handle: ICell; Live,InDir: Boolean end;
    Patterns: array of record Expr: TExpression; Live: Boolean end;
    {$endif}
    {$endif}

  { Preparing the graph determines the size of the MX workspace. An open
    array keeps the same bounds for a normal Pascal array and for a private
    ARM mapping without exposing the allocator's array header to USR. }
  {$push}
  {$if defined(EX_RPI_BARE) and defined(STATIC_BODY)}{$R+}{$endif}
  procedure RunMX(var Mem: array of LongInt);
  var I: Integer;

  function MainStack: Integer;
  begin
    {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
    if ThreadLimit<>0 then Exit(MainTop);
    {$endif}
    Result := S;
  end;

  procedure Trap(const Why: string);
  begin
    {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
    if not Assigned(GraphPump) and
       (((M.Name='videoGames') and (Why='TRAP 75')) or
        ((M.Name='bcSet') and (Why='TRAP 72'))) then
      raise ECommandError.CreateFmt('%s PC=%d: %s (font load failed, see %s.%d.pas -h for SDL launch)',
        [M.Path,Start,Why,LowerCase(EntryName),EntryIndex]);
    {$endif}
    if Why='HALT '+IntToStr(LongInt(K_not_ready)) then
      raise ECommandError.CreateFmt('%s PC=%d: %s (device not ready)',[M.Path,Start,Why]);
    if Why='HALT '+IntToStr(LongInt(K_write_pro)) then
      raise ECommandError.CreateFmt('%s PC=%d: %s (volume is write-protected)',[M.Path,Start,Why]);
    raise ECommandError.CreateFmt('%s PC=%d: %s',[M.Path,Start,Why]);
  end;

  {$ifndef STATIC_BODY}
  function Fetch: Integer;
  begin
    if (PC < 4*M.Procs) or (PC >= 4*M.Code) then Trap('code bounds');
    Result := M.Data[Base+PC];
    Inc(PC);
  end;

  function Fetch16: Integer;
  begin
    Result := Fetch;
    Inc(Result,Fetch shl 8);
  end;

  {$endif}

  procedure Push(V: LongInt);
  begin
    if SP >= Length(Stack) then Trap('stack overflow');
    Stack[SP] := V;
    Inc(SP);
  end;

  function Pop: LongInt;
  begin
    if SP = 0 then Trap('stack underflow');
    Dec(SP);
    Result := Stack[SP];
  end;

  { P2.6 latches integer overflow in T, unlike the VM profile. }
  function CPUWord(V: Int64): LongInt;
  begin
    if P26 and ((V<Low(LongInt)) or (V>High(LongInt))) then
      Mem[ProcessBase+6]:=$41;
    Result:=LongInt(V)
  end;

  procedure WritePort(Reg,Value: Integer);
  begin
    case Word(Reg) of
      32698: Ports[32698]:=$80 or (Value and $40); { synchronous Q-bus transmitter }
      32699: begin
        if OutputBytes>=8388608 then Trap('output limit');
        Inc(OutputBytes);
        if not ((Value and 255) in [14,15]) then IO.Write(Chr(Value and 127))
      end;
      29697: Trap('UTK6 test fixture unavailable');
      else Ports[Word(Reg)]:=Value
    end
  end;

  function TranslateAddress(V: Int64; Poll: Boolean): Integer;
  begin
    {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
    { VG stores the translated retrace address in its globals. Polls
      through that pointer must see the same edges as raw I/O reads. }
    if Poll and (PedVideo<>0) and (V=PedVideo+$20) then
      Mem[PedVideo+$20]:=Mem[PedVideo+$20] xor 1;
    if (PedVideo<>0) and (V>=$1F0000) and (V<$200000) then begin
      Result:=PedVideo+Integer(V-$1F0000);
      { Each poll advances the virtual retrace edge. }
      if Poll and (V=$1F0020) then Mem[Result]:=Mem[Result] xor 1;
      Exit
    end;
    {$endif}
    if (V=0) and ProcessCell then Exit(0);
    if (V>=GuestNil) and (V<=High(LongInt)) then Trap('NIL pointer dereference');
    if (V <= 0) or (V >= Length(Mem)) then begin
      Trap('memory bounds '+IntToStr(V));
    end;
    Result := V;
  end;

  function Addr(V: Int64): Integer;
  begin
    Result := TranslateAddress(V,True);
  end;

  { BBU and BBP address bits from the low end of a Kronos word. Validate
    both words before storing a field that crosses a word boundary. }
  procedure BitField(WriteField: Boolean);
  var Base,Offset,Width: Integer;
      Value,Mask64,Pair: QWord;
      Crosses: Boolean;
  begin
    Value:=0;
    if WriteField then Value:=Cardinal(Pop);
    Width:=Pop; Offset:=Pop; Base:=Pop;
    if (Width<1) or (Width>32) or (Offset<0) then Trap('bit field bounds');
    Base:=Addr(Int64(Base)+Offset div 32);
    Offset:=Offset and 31;
    Crosses:=Offset+Width>32;
    Pair:=Cardinal(Mem[Base]);
    if Crosses then Pair:=Pair or (QWord(Cardinal(Mem[Addr(Base+1)])) shl 32);
    Mask64:=(QWord(1) shl Width)-1;
    if WriteField then
    begin
      Pair:=(Pair and not (Mask64 shl Offset)) or ((Value and Mask64) shl Offset);
      Mem[Base]:=LongInt(Pair);
      if Crosses then Mem[Base+1]:=LongInt(Pair shr 32);
    end
    else Push(LongInt((Pair shr Offset) and Mask64));
  end;

  function Global(Index: Integer): Integer;
  begin
    if Index >= M.Globals-Length(M.Imports)-1 then Trap('global bounds');
    Result := G+Index;
  end;

  function ByteIndex(W,Index: Integer): Integer;
  begin
    {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
    { The Multibus channel directory is byte-addressed at F8010h.
      Empty descriptors report absent hardware to the original loader. }
    if (EntryIndex=366) and (W=$F00000) and (Index=$F804C) then
      Trap('Multibus channel 15 unavailable');
    if (BusChannels<>0) and (W>=$F3E004) and (W<$F3E014) and
       (Index>=0) and (Index<4) then W:=BusChannels+(W-$F3E004);
    if (PedVideo<>0) and (W>=$1F0000) and (W<$200000) then W:=Addr(W);
    {$endif}
    if (Index < 0) or (W <= 0) or (Int64(W)*4+Index >= Length(Mem)*4) then Trap('byte bounds');
    Result := W*4+Index;
  end;

  { MX represents an empty dynamic string by (NIL, -1). COMP gets
    only its address. Keep ordinary byte loads strictly bounds checked. }
  function ComparisonByte(W,Index: Integer): Byte;
  begin
    if W=GuestNil then Exit(0);
    Result:=PByte(@Mem[0])[ByteIndex(W,Index)];
  end;

  function TextAt(W,MaxLen: Integer): string;
  var P,N: Integer;
  begin
    P := ByteIndex(W,0);
    N := 0;
    while (N < MaxLen) and (P+N < Length(Mem)*4) and (PByte(@Mem[0])[P+N] <> 0) do Inc(N);
    if N > 1048576 then Trap('string too long');
    SetString(Result,PAnsiChar(@Mem[0])+P,N);
  end;

  function Target(Index: Integer): Integer;
  begin
    if (Index < 1) or (Index > Length(M.Imports)) then Trap('external bounds');
    Result := M.Imports[Length(M.Imports)-Index].Target;
  end;

  function ExternalAddress(K,Offset: Integer): Integer;
  begin
    if (Globals[K] = 0) or (Offset < 1) or
       (Offset >= Modules[K].Globals-Length(Modules[K].Imports)-1) then
      Trap('invalid global '+Modules[K].Name+'.'+IntToStr(Offset));
    Result := Globals[K]+Offset;
  end;

  procedure SwitchTo(K: Integer);
  begin
    if (K < 0) or (K >= Length(Modules)) or (Globals[K] = 0) then Trap('module link');
    Current := K;
    M := Modules[K];
    G := Globals[K];
    Base := SizeOf(T_code_rec)+4*M.Pool;
  end;

  { Only traverse imports of interpreted modules. Native services own their
    own dependencies. The import table is stored in reverse declaration order. }
  procedure Prepare(K: Integer);
  var N: Integer;
  begin
    {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
    if KernelIndex>=0 then begin
      if (Modules[K].Name='VG') or (Modules[K].Name='SPOws') or (Modules[K].Name='libWindows') or
         (Modules[K].Name='krest') then HasPedVideo:=True;
      if (Modules[K].Name='Heap') or (Modules[K].Name='pedMouse') or
         (Modules[K].Name='Screen') then Modules[K].NativeBody:=True
    end;
    if K>=LegacyBase then begin
      if Globals[K]=0 then begin
        Globals[K]:=S;
        Inc(S,Modules[K].Globals+Modules[K].Extra);
      end;
      Exit
    end;
    {$endif}
    if Globals[K] <> 0 then Exit;
    {$ifdef STATIC_BODY}
    { The probe exercises editor buffers without opening the interactive
      screen. exHead is only called on editor allocation failure. }
    if (EntryName='StaticProbe') and (Modules[K].Name='exHead') then Exit;
    {$ifndef EX_STATIC_UNITS}
    { The separate service probe only runs against the Pascal units. }
    if (EntryName='StaticProbe') and ((Modules[K].Name='Tasks') or
       (Modules[K].Name='Threads') or (Modules[K].Name='osFiles') or
       (Modules[K].Name='SIOqqBUS')) then Exit;
    {$endif}
    if (K<>RootIndex) and ((EntryName='mx') or
       ((EntryName='StaticProbe') and
        {$ifdef EX_STATIC_UNITS}
        not Modules[K].NativeBody and
        {$endif}
        (Modules[K].Name<>'Strings') and (Modules[K].Name<>'Terminal'))) then
    {$else}
    if (K<>0) and ((Modules[K].Name='Keyboard') or
       (Modules[K].Name='Tasks') or (Modules[K].Name='Threads')) then Exit;
    if K <> 0 then
    {$endif}
      case Modules[K].Name of
        'tskArgs','tskEnv','Users','Heap','Strings','Lexicon','StdIO','Terminal',
        'Shell','Time','Signals','Statistics','deBug','BIO','fsWalk','coolIO','lowLevel','ASCII': Exit;
      end;
    {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
    { Give every static console client the same task-local driver set.
      MX retains its own compiler I/O bindings. }
    if not ConsolePrepared and (EntryName<>'mx') and Modules[K].NativeBody and
       ((K=TerminalIndex) or (K=KeyboardIndex) or (Modules[K].Name='TT2ANSI') or
        (Modules[K].Name='osFiles')) then begin
      ConsolePrepared := True;
      Prepare(Find('SIOqqBUS'));
      Prepare(TerminalIndex); Prepare(KeyboardIndex);
      Prepare(Find('TT2ANSI'));
      if Globals[K]<>0 then Exit;
    end;
    {$endif}
    if Diagnostic then Inc(S);
    Globals[K] := S+Modules[K].Pool;
    with Modules[K] do
    begin
      Pools[K] := S-Ord(Diagnostic);
      Inc(S,Pool);
      Inc(S,Globals-Length(Imports)-1+Extra);
      {$if defined(EX_STATIC_UNITS) and not defined(EX_RPI_BARE)}
      if NativeBody and (Name='StdIO') then begin
        for N := High(Imports) downto 0 do
          if (Imports[N].Target>=0) and (Modules[Imports[N].Target].Name='Lexicon') then
            Prepare(Imports[N].Target);
      end else if not NativeBody or (Name='exTex') then
      {$elseif defined(EX_STATIC_UNITS)}
      if not NativeBody then
      {$endif}
      for N := High(Imports) downto 0 do Prepare(Imports[N].Target);
    end;
    Order[InitCount] := K;
    Inc(InitCount);
  end;

  procedure Install(K: Integer);
  var N,P,Q: Integer;
  begin
    SwitchTo(K);
    System.Move(M.Data[SizeOf(T_code_rec)],Mem[Pools[K]],M.Pool*4);
    Mem[G+1] := Pools[K];
    Q := G+M.Globals-Length(M.Imports)-1;
    for N := 0 to M.Multi-1 do
    begin
      P := Base div 4+M.Code+N*2;
      Mem[G+WordAt(M.Data,P)] := Q;
      Inc(Q,WordAt(M.Data,P+1));
    end;
  end;

  procedure StartModule;
  begin
    SwitchTo(Order[NextInit]);
    Inc(NextInit);
    PC := WordAt(M.Data,Base div 4);
    Start := PC;
    S := Floor;
    L := 0;
    SP := 0;
  end;

  function Reserve(N: Integer): Integer;
  begin
    {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
    if ThreadLimit<>0 then begin
      if (N<0) or (N>ThreadLimit-S) then Trap('thread stack overflow');
    end else
    {$endif}
    if (N < 0) or (N > Heap-S) then Trap('process stack overflow');
    Result := S;
    Inc(S,N);
  end;

  procedure Store(V: Integer);
  begin
    Mem[Reserve(1)] := V;
  end;

  function Take: Integer;
  begin
    if S <= Floor then Trap('process stack underflow');
    Dec(S);
    Result := Mem[S];
  end;

  procedure Enter(ProcNo,Link: Integer);
  var Frame: Integer;
  begin
    if (ProcNo < 0) or (ProcNo >= M.Procs) then Trap('invalid procedure');
    Frame := Reserve(4);
    Mem[Frame] := Link;
    Mem[Frame+1] := L;
    Mem[Frame+2] := PC;
    Mem[Frame+3] := Mask;
    L := Frame;
    PC := WordAt(M.Data,Base div 4+ProcNo);
  end;

  { MOVE copies in ascending address order. BMG uses the overlap to
    replicate the first word across a scan line. WMV permits either order. }
  procedure ForwardWords(Dest,Src,N: Integer);
  var K: Integer;
  begin
    if N=0 then Exit;
    if N<0 then Trap('invalid MOVE size');
    Dest:=Addr(Dest and $3fffffff);
    Src:=Addr(Src and $3fffffff);
    Addr(Int64(Dest)+N-1);
    Addr(Int64(Src)+N-1);
    for K:=0 to N-1 do Mem[Dest+K]:=Mem[Src+K];
  end;

  procedure CopyWords(Dest,Src,N: Integer);
  begin
    if N = 0 then Exit;
    if (N < 0) or (N > Length(Mem)) then Trap('invalid copy size');
    Addr(Int64(Dest)+N-1);
    Addr(Int64(Src)+N-1);
    System.Move(Mem[Addr(Src)],Mem[Addr(Dest)],N*4);
  end;

  {$ifdef STATIC_BODY}
  procedure FloatOp(Op,Conversion: Integer);
  {$else}
  procedure FloatOp;
  {$endif}
  type TRealWord = record
         case Boolean of
           False: (Bits: LongInt);
           True: (Value: Single);
       end;
  var X,Y: TRealWord;
  begin
    if Op <= $9C then Y.Bits := Pop;
    X.Bits := Pop;
    case Op of
      $98: X.Value := X.Value+Y.Value;
      $99: X.Value := X.Value-Y.Value;
      $9A: X.Value := X.Value*Y.Value;
      $9B: begin
        if Y.Value = 0 then Trap('real division by zero');
        X.Value := X.Value/Y.Value;
      end;
      $9C: begin
        { mxScan compares against REAL(7FFFFFFFh). It is a NaN on IEEE
          hosts. Like the VM, return two false flags for unordered pairs
          without raising a host floating-point exception. }
        if ((X.Bits and $7FFFFFFF)>$7F800000) or ((Y.Bits and $7FFFFFFF)>$7F800000) then
        begin Push(0); Push(0); Exit end;
        Push(Ord(X.Value > Y.Value));
        Push(Ord(X.Value < Y.Value));
        Exit;
      end;
      $9D: X.Value := Abs(X.Value);
      $9E: X.Value := -X.Value;
      $9F: case {$ifdef STATIC_BODY}Conversion{$else}Fetch{$endif} of
        0: X.Value := X.Bits;
        1: X.Bits := Trunc(X.Value);
      else Trap('invalid conversion');
      end;
    end;
    Push(X.Bits);
  end;

  procedure TestResetByte;
  var P: Integer;
  begin
    P:=Pop;
    { krest uses IO3 as writeVM on CPU 7. Labtam uses it for TRB. }
    if Diagnostic and not P26 and (ExLowLevel.VMCPU=7) then begin
      if OutputBytes>=8388608 then Trap('output limit');
      Inc(OutputBytes);
      if P=30 then IO.WriteLn('')
      else if not (P in [14,15]) then IO.Write(Chr(P and 255));
      Exit
    end;
    if (P<0) or (P>=Length(Mem)*4) then Trap('byte address');
    Push(PByte(@Mem[0])[P]);
    PByte(@Mem[0])[P]:=0;
  end;

  {$I extransfer.inc}
  {$I exservices.inc}

  {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
  {$I exhosteditor.inc}
  procedure ArcCall(K,N: Integer); forward;
  procedure LegacyCall(const Name: string; N: Integer); forward;
  procedure LegacyMouse(N: Integer); forward;
  procedure Reaction(N: Integer); forward;
  {$endif}

  { LPC normally uses the hosted module index. A standalone diagnostic
    can install a descriptor on its stack, with G in its first word. }
  function ProcedureBase(K: Integer): Integer;
  var D: Integer;
  begin
    Result:=K+1;
    if (K<>Current) or (G<=1) or not ProcessCell then Exit;
    D:=Mem[G-1];
    if (D>=Floor) and (D<Length(Mem)) and (D<$1000000) and (Mem[D]=G) then Result:=D
  end;

  function ProcedureModule(Token: Integer): Integer;
  begin
    Result:=(Token and $FFFFFF)-1;
    if (Result+1)=ProcedureBase(Current) then Result:=Current
  end;

  {$if defined(STATIC_BODY) and defined(EX_RPI_BARE)}
  {$I exturboeditor.inc}
  {$endif}

  procedure Invoke(K,ProcNo: Integer);
  var Caller: Integer;
  begin
    if (K < 0) or (K >= Length(Modules)) then Trap('procedure module');
    {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
    if ArcBase<>0 then begin
      if (Modules[K].Name='netdrv') and
         (((ProcNo=3) and (SP>=3) and (TextAt(Stack[SP-3],Stack[SP-2]+1)='arc0')) or
          (ProcNo=6) or ((ProcNo=2) and ArcActive)) then begin ArcCall(K,ProcNo); Exit end;
      if ArcActive and (Modules[K].Name='tskEnv') and (ProcNo=8) then begin
        ArcCall(K,8); Exit
      end
    end;
    {$ifdef EX_RPI_BARE}
    if TurboEditor(K) and
    {$else}
    if (KernelIndex>=0) and (Modules[K].Name='myEditor') and
    {$endif}
       (ProcNo in [34,35,36,38,48,49]) then begin
      HostEditorCall(ProcNo-32); Exit
    end;
    { FED uses only the public word allocator and local crash frames.
      Its original libHeap obtains pages directly from a workstation. }
    if KernelIndex>=0 then begin
      if (EntryName='fed') and (Modules[K].Name='libHeap') and (ProcNo in [1..3]) then begin
        LegacyCall('@fedHeap',ProcNo); Exit
      end;
      if (Modules[K].Name='libCrash') and (ProcNo in [1..4]) then begin
        LegacyCall('@libCrash',ProcNo); Exit
      end
    end;
    { ModelPbl implements exception frames via TRANSFER at physical address
      zero. Its public slots have the same ABI as the hosted reaction stack. }
    if (KernelIndex>=0) and (Modules[K].Name='ModelPbl') and (ProcNo in [1..4]) then begin
      if (ProcNo=4) and (Length(Reactions)=0) then
        Trap(DecodePath(TextAt(Mem[ExternalAddress(K,2)],81)));
      Reaction(ProcNo);
      Exit
    end;
    {$ifdef EX_RPI_BARE}
    { The only declaration without an ARM image is the import-only @Definition. }
    if (K>=LegacyBase) and (Modules[K].Code=0) then Trap('non-executable legacy interface');
    {$else}
    if K>=LegacyBase then begin
      LegacyCall(Modules[K].Name,ProcNo);
      Exit
    end;
    {$endif}
    {$endif}
    if Globals[K] = 0 then Call(K,ProcNo)
    else
    begin
      Caller := Current;
      SwitchTo(K);
      Enter(ProcNo,Caller);
      Mem[L+2] := Mem[L+2] or CrossModule;
    end;
  end;

  {$ifdef STATIC_BODY}
  {$ifdef EX_RPI_BARE}
  {$I excpu_arm.inc}
  {$endif}
  {$I exstaticops.inc}
  {$I exstatic.inc}
  {$ifdef EX_STATIC_UNITS}{$I exhostarc.inc}{$I exhostkernel.inc}{$I exbcad.inc}{$endif}
  {$endif}

  procedure PrepareMX;
  var I: Integer;
  begin
  GuestAPI:=nil; ProcessCell:=False;
  Task := Context as TExTask;
  IO := Task.IO;
  {$ifdef STATIC_BODY}
  {$ifdef EX_STATIC_UNITS}CallbackDepth := 0; CallbackSteps := 0;
  {$ifndef EX_RPI_BARE}Macros := nil; Editor := nil;{$endif}
  PointerDevice := nil; Mouse := nil;{$endif}
  {$ifdef EX_STATIC_UNITS}GraphBitmap:=0; GraphPalette:=0; GraphCursor:=0; GraphKey:=0;{$endif}
  InitModules;
  {$ifdef EX_RPI_BARE}
  if ArmImage<>nil then
    for I := 0 to High(Modules[ArmSlot].Imports) do
      if Modules[Modules[ArmSlot].Imports[I].Target].Name='' then
        raise ECommandError.Create(ArmPath+': missing system module');
  {$endif}
  {$ifdef EX_STATIC_UNITS}
  { A hosted command is already inside a running kernel. Never run the
    standalone kernel startup code against an application stack. }
  WrapDisabled:=False; PedVideo:=0; HasPedVideo:=False; BusChannels:=0; EditorRow:=0;
  KernelTick:=Task.Kernel.Timer; KernelProcess:=0; KernelTask:=0;
  KeyboardEOF:=False; KernelIndex:=-1;
  if EntryIndex>=0 then begin
    { These workstation diagnostics explicitly require bootstrap mode.
      They probe physical RAM and the ROM entry transfers into a booter. }
    if (EntryName='mainWStest') or (EntryName='arcWStest') then
      raise ECommandError.Create(EntryName+': bootstrap only, requires physical workstation memory');
    if EntryName='elorgROM' then
      raise ECommandError.Create(EntryName+': bootstrap only, requires the SCSI boot adapter');
    KernelIndex:=Find('osKernel');
    if KernelIndex>=0 then Modules[KernelIndex].NativeBody:=True;
  end;
  {$endif}
  {$endif}
  SetLength(Pools,Length(Modules));
  SetLength(Globals,Length(Modules));
  SetLength(Order,Length(Modules));
  {$ifdef STATIC_BODY}Diagnostic:=(EntryName='krest7') or (EntryName='krest');
  {$else}Diagnostic:=(Modules[0].Name='krest7') or (Modules[0].Name='krest');{$endif}
  { sys/test/krest targets P2.6. Leo's similarly named program uses IO3. }
  {$ifdef STATIC_BODY}P26:=Diagnostic and (EntryIndex=154);{$else}P26:=False;{$endif}
  if Diagnostic then S:=128 else S:=2; { Private interrupt vectors or TRA save slot. }
  InitCount := 0;
  SetLength(Ports,65536);
  Ports[32698]:=$80;
  {$ifdef STATIC_BODY}
  Finished := False;
  if EntryIndex=-1 then RootIndex:=Find(EntryName)
  else begin
    if (EntryIndex<0) or (EntryIndex>=Length(Modules)) or
       (Modules[EntryIndex].Name<>EntryName) then
      raise ECommandError.Create('Invalid static binding '+EntryName);
    RootIndex:=EntryIndex
  end;
  if RootIndex<0 then raise ECommandError.Create('Unknown static entry '+EntryName);
  if Modules[RootIndex].Missing<>'' then
    raise ECommandError.Create(EntryName+' requires '+Modules[RootIndex].Missing);
  {$ifdef EX_STATIC_UNITS}
  TerminalIndex := Find('Terminal');
  KeyboardIndex := Find('Keyboard');
  ConsolePrepared := False;
  {$endif}
  Prepare(RootIndex);
  {$ifdef EX_STATIC_UNITS}
  PrepareArc;
  {$endif}
  {$else}
  Prepare(0);
  {$endif}
  Floor := S;
  StepLimit:=40000000;
  {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
  { The PED workspace holds the routing grid in addition to the video planes. }
  if (EntryName='tl') or (EntryName='ped') or (EntryName='bmp') or (EntryName='cds') or
     (EntryName='pwb') or (EntryName='chn') then begin
    MemWords:=S+1048576;
    if EntryName='tl' then StepLimit:=1000000000
  end else
  {$endif}
  MemWords:=S+262144;
  end;

  begin
  if Length(Mem)=0 then begin PrepareMX; Exit end;
  if Length(Mem)<>MemWords then Trap('MX workspace size');
  Heap := Length(Mem);
  {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
  for I:=LegacyBase to High(Modules) do
    if Globals[I]<>0 then case Modules[I].Name of
      '@Env286': begin
        Mem[Globals[I]+1]:=Globals[I]+4;
        PutText(Globals[I]+6,4,'ARGS')
      end;
      '@Ped','@PedSeg': begin
        Mem[Globals[I]+2]:=1; Mem[Globals[I]+3]:=2;
        Mem[Globals[I]+4]:=400; Mem[Globals[I]+5]:=300;
        Mem[Globals[I]+7]:=799; Mem[Globals[I]+9]:=502
      end;
      '@Video': begin
        Mem[Globals[I]+2]:=300; Mem[Globals[I]+3]:=800;
        Mem[Globals[I]+4]:=6; Mem[Globals[I]+5]:=4;
        Mem[Globals[I]+6]:=2; Mem[Globals[I]+7]:=1;
        Mem[Globals[I]+8]:=1; Mem[Globals[I]+9]:=2;
        Mem[Globals[I]+10]:=10; Mem[Globals[I]+11]:=12;
        Mem[Globals[I]+12]:=10; Mem[Globals[I]+13]:=12;
        Mem[Globals[I]+15]:=799; Mem[Globals[I]+16]:=251
      end;
      '@MouseDrv': Mem[Globals[I]+2]:=1;
      '@ModelPbl': Mem[Globals[I]+2]:=Globals[I]+3;
      '@Scheduler': Mem[Globals[I]+2]:=Globals[I]+3;
      '@Keyboard': Mem[Globals[I]+2]:=$00989796;
    end;
  {$endif}
  for I := 0 to InitCount-1 do Install(Order[I]);
  NextInit := 0;
  StartModule;
  Written := 0;
  Host := TMxListing.Create(Task);
  try
    {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
    LegacyError := K_ok;
    LegacyEvent:=False; LegacyButtons:=0;
    LegacyVideo:=nil; LegacyCursor:=1; LegacyTerm:=0; LegacyTransparent:=False;
    {$ifndef EX_RPI_BARE}
    LegacyArg := 0;
    IndexCount:=0; FillDWord(IndexObjects,Length(IndexObjects),GuestNil);
    {$endif}
    BindDirect;
    Services := nil; Serial := nil; ConsoleOnline := False; SerialCoder := 0;
    GuestExitCode := 0;
    {$ifndef EX_RPI_BARE}EditorArea.Init;{$endif}
    ThreadArea.Init; ThreadLimit := 0; MainTop := 0;
    if (EntryIndex>=0) and (EntryName='run') then BusChannels:=Allocate(16);
    if HasPedVideo then begin
      PedVideo:=Allocate($10000);
      GraphBitmap:=Allocate(14);
      Mem[GraphBitmap]:=480; Mem[GraphBitmap+1]:=360; Mem[GraphBitmap+2]:=16;
      for I:=0 to 3 do Mem[GraphBitmap+6+I]:=PedVideo+$8000+I*$2000;
      GraphPalette:=PedVideo+$10
    end;
    UserArea.Init; TaskArea.Init; Collecting := False;
    for I := 0 to High(Collectors) do Collectors[I] := GuestNil;
    SystemMessages := TLexicon.Create;
    {$endif}
    InitServices;
    ProcessBase := Allocate(7);
    NextTick:=0;
    if Diagnostic then begin
      { NEWPROCESS reads the descriptor and procedure table through G. }
      {$ifdef STATIC_BODY}SwitchTo(RootIndex);{$else}SwitchTo(0);{$endif}
      Mem[G-1]:=Allocate(1);
      Mem[Mem[G-1]]:=G;
      Mem[G]:=Allocate(M.Procs);
      for I:=0 to M.Procs-1 do Mem[Mem[G]+I]:=WordAt(M.Data,Base div 4+I);
      SwitchTo(Order[0])
    end;
    Mask := Low(LongInt);
    OutputBytes := 0;
    EnvDone := False;
    Steps:=0;
    while Steps<StepLimit do
    begin
      Inc(Steps);
      {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
      if Steps+LocalSteps>StepLimit then Trap('instruction limit');
      if (Steps+LocalSteps) mod 1024=0 then ExCheckpoint;
      {$else}
      if Steps mod 1024 = 0 then ExCheckpoint;
      {$endif}
      {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}
      if (Length(KernelActions)>0) and (KernelTick<>Task.Kernel.Timer) then RunKernelActions;
      {$endif}
      { The P2.6 standalone test jumps back to its entry forever. The
        process launcher returns after one complete pass. }
      if P26 and ProcessCell and (PC=WordAt(M.Data,Base div 4)) then Exit;
      if Diagnostic and ProcessCell and (Mask and 2<>0) and (Mem[2]<>0) then begin
        ClockStep:=Steps;
        {$if defined(STATIC_BODY) and defined(EX_STATIC_UNITS)}Inc(ClockStep,LocalSteps);{$endif}
        if ClockStep>=NextTick then begin
          NextTick:=ClockStep+4096;
          Interrupt(1)
        end
      end;
      Start := PC;
      {$ifdef STATIC_BODY}
      {$ifdef EX_STATIC_UNITS}
      try DispatchBlock
      except
        on E: ERangeError do begin
          Trap(E.Message)
        end
      end
      {$else}RunBlock{$endif};
      if Finished then begin
        {$ifdef EX_STATIC_UNITS}FinishGuest;{$endif}
        Exit;
      end;
      {$else}
      Op := Fetch;
      case Op of
        0..15: Push(Op);
        $10: Push(Fetch);
        $11: Push(Fetch16);
        $12: begin A := Fetch16; Push(LongInt(Cardinal(A) or (Cardinal(Fetch16) shl 16))) end;
        $13: Push(GuestNil);
        $14: Push(Addr(L+Fetch));
        $15: Push(Addr(Int64(G)+Fetch)); { LGA computes an address, not a load. }
        $16: begin A := Fetch; Push(LongInt(Int64(Pop)+A)) end;
        $17: begin A := Target(Fetch); Push(ExternalAddress(A,Fetch)) end;
        $18..$1F:
          begin
            if Op and 2 = 0 then A := Fetch16 else A := Fetch;
            if Op and 4 <> 0 then A := -A;
            if (Op and 1 <> 0) or (Pop = 0) then Inc(PC,A);
          end;
        $20: Push(Mem[Addr(L+Fetch)]);
        $21: Push(Mem[Global(Fetch)]);
        $22: begin A := Target(Fetch); B := Fetch; Push(ExternalWord(A,B)) end;
        $23: begin A := Fetch; Push(Mem[Addr(Int64(Pop)+A)]) end;
        $24..$2F: Push(Mem[Addr(L+(Op and 15))]);
        $30: Mem[Addr(L+Fetch)] := Pop;
        $31: Mem[Global(Fetch)] := Pop;
        $32: begin A := Target(Fetch); B := Fetch; Mem[ExternalAddress(A,B)] := Pop end;
        $33: begin A := Fetch; B := Pop; Mem[Addr(Int64(Pop)+A)] := B end;
        $34..$3F: Mem[Addr(L+(Op and 15))] := Pop;
        $40: begin B := Pop; A := Pop; Push(PByte(@Mem[0])[ByteIndex(A,B)]) end;
        $41: begin B := Pop; Push(Mem[Addr(Int64(Pop)+B)]) end;
        $42..$4F: Push(Mem[Global(Op and 15)]);
        $50: begin C := Pop; B := Pop; A := Pop; PByte(@Mem[0])[ByteIndex(A,B)] := Byte(C) end;
        $51: begin C := Pop; B := Pop; Mem[Addr(Int64(Pop)+B)] := C end;
        $52..$5F: Mem[Global(Op and 15)] := Pop;
        $60..$6F: Push(Mem[Addr(Int64(Pop)+(Op and 15))]);
        $70..$7F: begin B := Pop; Mem[Addr(Int64(Pop)+(Op and 15))] := B end;
        $81: begin
          if (M.Name='krest7') or (M.Name='krest') then
            Trap('CPU diagnostic stop $'+IntToHex(Mem[Global(3)],4));
          Exit
        end;
        $82: Push(Mask);
        $85: TransferProcess;
        $83: Mask := Pop;
        $FA: Push(ProcessBase);
        $FC: begin
          A:=Fetch;
          case A of
            0: Push(ExLowLevel.VMCPU);
            2: Push(ExLowLevel.VMModel);
          else Trap('unsupported SYS '+IntToStr(A)) end
        end;
        $84: begin
          A := Pop;
          if A = 71 then Exit;
          if A = 77 then Trap('HALT '+IntToStr(Pop));
          Interrupt(A);
        end;
        $88..$8A,$A0..$A5:
          begin
            B := Pop; A := Pop;
            case Op of
              { Kronos word arithmetic wraps even in a checked FPC build. }
              $88: Push(CPUWord(Int64(A)+B));
              $89: Push(CPUWord(Int64(A)-B));
              $8A: Push(CPUWord(Int64(A)*B));
              $A0: Push(Ord(A<B)); $A1: Push(Ord(A<=B)); $A2: Push(Ord(A>B));
              $A3: Push(Ord(A>=B)); $A4: Push(Ord(A=B)); $A5: Push(Ord(A<>B));
            end;
          end;
        $8B,$AF: begin
          B := Pop; A := Pop;
          if B = 0 then Trap('division by zero');
          if Op = $8B then Push(KronosDivide(A,B,kdDiv))
          else Push(KronosDivide(A,B,kdMod));
        end;
        $E3: begin
          C := Fetch;
          B := Pop; A := Pop;
          if (C in [1,3]) and (B=0) then Trap('division by zero');
          case C of
            0: Push(LongInt(Cardinal(A) shr (B and 31)));
            1: Push(KronosDivide(A,B,kdQuot));
            2: Push(A and ((Int64(1) shl (B and 31))-1));
            3: Push(KronosDivide(A,B,kdRem));
          else Trap('unknown QUOT operation') end;
        end;
        $8C..$8F: begin
          B := Pop and 31; A := Pop;
          case Op of
            $8C: Push(LongInt(Cardinal(A) shl B));
            $8D: Push(SarLongInt(A,B));
            $8E: Push(LongInt(RolDWord(Cardinal(A),B)));
            $8F: Push(LongInt(RorDWord(Cardinal(A),B)));
          end;
        end;
        $90: Push(Ports[Word(Pop)]);
        $91: begin B:=Pop; A:=Pop; WritePort(A,B) end;
        $93: TestResetByte;
        $98..$9F: FloatOp;
        $A6: Push(CPUWord(Abs(Int64(Pop))));
        $A7: Push(CPUWord(-Int64(Pop)));
        $A8: begin B := Pop; Push(Pop or B) end;
        $A9: begin B := Pop; Push(Pop and B) end;
        $AA: begin B := Pop; Push(Pop xor B) end;
        $AB: begin B := Pop; Push(Pop and not B) end;
        $AC: begin B := Pop; A := Pop; Push(Ord((A >= 0) and (A < 32) and ((B shr A) and 1 <> 0))) end;
        $AD: begin
          A := Pop;
          if (A < 0) or (A > 31) then Trap('set element');
          Push(LongInt(Cardinal(1) shl A));
        end;
        $AE: Push(Ord(Pop = 0));
        $B0: begin A := Pop; if (A < 0) or (A > S-Floor) then Trap('stack bounds'); Dec(S,A) end;
        $B1: Pop;
        $B2: begin
          A := Pop; B := Take;
          if (B < 0) or (B >= Length(Stack)) then Trap('invalid expression stack');
          for I := 1 to B do Push(Take);
          Push(A);
        end;
        $B3,$B4: begin
          if Op = $B4 then A := Pop;
          B := SP;
          while SP > 0 do Store(Pop);
          Store(B);
          if Op = $B4 then Store(A);
        end;
        $B5: begin A := Pop; Push(A); Push(A) end;
        $B6,$B7: begin
          A := Fetch; B := Pop;
          if Op = $B6 then B := B div 4;
          Inc(B); C := Reserve(B);
          Mem[Addr(L+A)] := C;
          CopyWords(C,Pop,B);
        end;
        $B8: begin
          I := Fetch; J := Fetch16;
          C := Pop; B := Pop; A := Addr(Pop);
          if ((I = 0) and (B <= C)) or ((I <> 0) and (B >= C)) then
          begin
            Mem[A] := B;
            Store(A); Store(C);
          end
          else Inc(PC,J);
        end;
        $B9: begin
          I := ShortInt(Fetch); J := Fetch16;
          if S < Floor+2 then Trap('invalid FOR frame');
          A := Addr(Mem[S-2]); B := Mem[A]+I; C := Mem[S-1];
          if ((I >= 0) and (B > C)) or ((I <= 0) and (B < C)) then Dec(S,2)
          else begin Mem[A] := B; Dec(PC,J) end;
        end;
        $BA: begin
          I := Fetch16; Inc(PC,I);
          A := Pop; B := Fetch16; C := Fetch16;
          Store(PC+2*(C-B)+4);
          if (A >= B) and (A <= C) then Inc(PC,2*(A-B+1));
          I := Fetch16; Dec(PC,I);
        end;
        $BB: PC := Take;
        $BC: Push(Pop+PC);
        $BD: PC := Pop;
        $BE,$BF: begin
          A := Fetch; B := Pop;
          if (B <> 0) = (Op = $BE) then begin Push(Ord(B <> 0)); Inc(PC,A) end;
        end;
        $C0: begin C := Pop; B := Pop; A := Pop; ForwardWords(A,B,C) end;
        $C1: begin A := Pop; if A = GuestNil then Trap('NIL'); Push(A) end;
        $C2: Push(Pools[Current]+Fetch16);
        $C3: begin
          B := Pop; A := Pop; I := 0;
          repeat
            J := ComparisonByte(A,I);
            C := ComparisonByte(B,I);
            Inc(I);
            if I > 1048576 then Trap('string too long');
          until (J = 0) or (J <> C);
          Push(J); Push(C);
        end;
        $C4: begin
          A := L;
          for I := 1 to Fetch do A := Mem[Addr(A)];
          Push(A);
        end;
        $C5: Push(Mem[Addr(L)]);
        $C6: begin
          C := Pop; B := Pop; A := Pop;
          Push(A);
          if (A < B) or (A > C) then begin
            if Diagnostic then Interrupt($4A) else Trap('range')
          end;
        end;
        $C7: begin B := Pop; A := Pop; Push(A);
          if (A < 0) or (A > B) then begin
            if Diagnostic then Interrupt($4A) else Trap('range')
          end
        end;
        $C8: Push(Reserve(Pop));
        $C9: Reserve(Fetch);
        $CA: begin
          if L = 0 then
          begin
            if NextInit < InitCount then
            begin
              StartModule;
              Continue;
            end;
            { The shell normally supplies the line ending after echo returns. }
            if M.Name = 'echo' then IO.WriteLn('');
            Exit;
          end;
          if L=WorkerFrame then begin
            WorkerFrame:=0;
            SignalTable[WorkerSignal-1].Send
          end;
          if (L < Floor) or (L > S-4) then Trap('invalid frame');
          S := L; PC := Mem[L+2]; L := Mem[L+1];
          if PC and CrossModule <> 0 then
          begin
            Mask := Mem[S+3];
            SwitchTo(Mem[S]);
            PC := PC and not CrossModule;
          end;
          if (L <> 0) and ((L < Floor) or (L > S-4)) then Trap('invalid link');
        end;
        $CB: ;
        $CC: begin A := Target(Fetch); B := Fetch; Invoke(A,B) end;
        $CD: begin A := Fetch; Enter(A,Pop) end;
        $CE: begin
          A := Take;
          if A = SourceReader then ReadSource
          else if A = StreamWriter then WriteStream
          else Invoke(ProcedureModule(A),Cardinal(A) shr 24);
        end;
        $CF: Enter(Fetch,L);
        $D0..$DF: Enter(Op and 15,L);
        $E0,$E1: begin
          B := Pop; A := Addr(Pop);
          if (B < 0) or (B > 31) then Trap('set element');
          if Op = $E0 then Mem[A] := Mem[A] or (1 shl B)
          else Mem[A] := Mem[A] and not (1 shl B);
        end;
        $E2: begin
          C:=Pop; B:=Pop; A:=Pop;
          if (A<0) or (A>=C) then Push(0)
          else Push(Ord(Odd(Cardinal(Mem[Addr(Int64(B)+A div 32)]) shr (A and 31))));
        end;
        $E4..$E7: begin
          if Op >= $E6 then B := Pop else B := 1;
          A := Addr(Pop);
          if Odd(Op) then Dec(Mem[A],B) else Inc(Mem[A],B);
        end;
        $E8: Store(Pop);
        $E9: Push(Take);
        $EA: begin C := Pop; B := Pop; Push(Addr(Int64(Pop)+Int64(B)*C)) end;
        $EC: BitField(False);
        $ED: BitField(True);
        $EB: begin
          { Guest procedure tokens contain only module and procedure indices. }
          A := Fetch; B := Fetch;
          if A > Length(M.Imports) then Trap('procedure module');
          if A <> 0 then A := Target(A) else A := Current;
          if B >= Modules[A].Procs then Trap('procedure index');
          Push((B shl 24) or ProcedureBase(A));
        end;
        $EF: begin
          B := Pop; A := Addr(Pop);
          if (B < 0) or (B > Mem[Addr(A+1)]) then Trap('dynamic array range');
          Push(Mem[A]); Push(B);
        end;
        $F0: begin B := Pop; A := Pop; Push(B); Push(A) end;
        $F1: Push(L-Fetch-1);
        $F3: Mem[Addr(L-Fetch-1)] := Pop;
        $F4: begin B := Pop; Mem[Addr(Pop)] := B; Push(B) end;
        $F2: Push(Mem[Addr(L-Fetch-1)]);
        $F5: begin C := Pop; B := Pop; A := Pop; Push(Ord((A >= B) and (A <= C))) end;
        $F6: begin B := Pop; A := Pop; Push(Ord((A >= 0) and (A <= B))) end;
      else Trap('unsupported opcode $'+IntToHex(Op,2));
      end;
      {$endif}
    end;
    Trap('instruction limit');
  finally
    {$ifdef STATIC_BODY}
    {$ifdef EX_STATIC_UNITS}
    LegacyVideo.Free;
    for I := 0 to High(LegacyFiles) do LegacyFiles[I].Stream.Free;
    for I := 0 to High(Lexicons) do Lexicons[I].Free;
    {$ifdef EX_RPI_BARE}
    for I := 0 to High(Walks) do
      if Walks[I].Handle<>nil then
        ImportsAPI.Call('BIO.close',[Walks[I].Handle]);
    {$endif}
    try
      RestoreTaskConsole(Services);
      if WrapDisabled then IO.Write(#27'[?7h');
    except
      on E: EStreamFailure do ; { A closed terminal must not prevent task cleanup. }
    end;
    Services.Free;
    Serial.Free;
    SystemMessages.Free;
    PointerDevice.Free; Mouse.Free;
    {$ifndef EX_RPI_BARE}Editor.Free; Macros.Free;{$endif}
    {$endif}
    {$endif}
    GuestAPI.Free;
    for I:=0 to High(GuestPaths) do GuestPaths[I].Free;
    for I:=0 to High(OpenFiles) do OpenFiles[I].Free;
    Host.Free;
    for I := 0 to High(SignalTable) do
      if SignalTable[I]<>nil then Task.Kernel.RemoveSignal(SignalTable[I]);
    for I := 0 to High(MutexTable) do
      if MutexTable[I]<>nil then Task.Kernel.DisposeOwnedMutex(MutexTable[I]);
  end;
  end;
  {$pop}

begin
  {$if defined(EX_RPI_BARE) and not defined(STATIC_BODY)}
  if ArmImage<>nil then
  begin
    RunArmCommand(Context,ArmImage.Space,ArmImage.Entry);
    Exit;
  end;
  {$endif}
  RunMX(Storage);
  {$if defined(EX_RPI_BARE) and defined(STATIC_BODY)}
  if ArmImage<>nil then
  begin
    MX := ArmImage.Space.AllocateMX(MemWords);
    RunMX(MX[0..MemWords-1]);
    Exit;
  end;
  {$endif}
  SetLength(Storage,MemWords);
  RunMX(Storage);
end;
