  { The legacy .d files in tools/legacy have their own slot numbers.
    Open arrays use (address,HIGH). Arguments beyond four words are
    stored in reverse order below S and released by the caller. }
  procedure LegacyCall(const Name: string; N: Integer);
  var A,B,C,W,H,P,Last: Integer;
      U: Cardinal;
      Text: RawByteString;
      {$ifndef EX_RPI_BARE}Other: RawByteString;{$endif}
      OK: Boolean;
      {$ifndef EX_RPI_BARE}
      EnvText: string;
      EnvError: Integer;
      {$endif}
      One: array[0..0] of Byte;


    procedure Emit(const Value: RawByteString);
    var Data: TBytes;
    begin
      Inc(OutputBytes,Length(Value));
      if OutputBytes>8388608 then Trap('output limit');
      if LegacyTransparent and (LegacyTerm<>0) and (Value<>'') then
      begin
        SetLength(Data,Length(Value)); System.Move(Value[1],Data[0],Length(Value));
        IO.WriteBytes(Data,Length(Data))
      end
      else IO.Write(DecodePath(StringReplace(Value,#30,#10,[rfReplaceAll])));
    end;

    function ReadChar: Integer;
    begin
      if EntryName='wm' then Exit(EditorChar(IO));
      if IO.Read(One)=0 then Exit(0);
      Result:=One[0];
    end;

    function FormatArgs: RawByteString;
    var Arg,HighArg: Integer;
    begin
      HighArg:=Pop; Arg:=Pop;
      Result:=Formatted(PopText,Arg,HighArg,True);
    end;

    {$I exlegacygraphics.inc}

    procedure Buffer;
    begin
      H:=Pop; W:=Pop;
      if (H< -1) or (H>1048576) then Trap('legacy text size');
      if H>=0 then ByteIndex(W,H);
    end;

    procedure ReadLine;
    begin
      Buffer;
      if Name<>'@WMHost' then Emit(PopText);
      Text:='';
      repeat
        A:=ReadChar;
        if (A=0) and (EntryName='ped') then begin Finished:=True; Exit end;
        if (A=0) and (Text='') and ((EntryName='brd') or (EntryName='gph')) then Trap('input required');
        if A in [0,10,13,30] then Break;
        if A in [8,127] then begin
          if (EntryName='wm') and (Text<>'') then Emit(#8' '#8);
          System.Delete(Text,Length(Text),1)
        end else if Length(Text)<H then begin
          Text:=Text+AnsiChar(A);
          if EntryName='wm' then Emit(AnsiChar(A))
        end;
      until False;
      PutText(W,H,Text)
    end;

    function NewFile: Integer;
    begin
      Result:=0;
      while (Result<Length(LegacyFiles)) and
        (LegacyFiles[Result].Pending or (LegacyFiles[Result].Stream<>nil)) do Inc(Result);
      if Result=Length(LegacyFiles) then begin
        if Result>=256 then Trap('legacy file table exhausted');
        SetLength(LegacyFiles,Result+1);
      end;
    end;

    procedure GameInput(Wait: Integer);
    var DX,DY,Buttons,Key,Delay: Integer; UntilTime,NowMS: QWord;
    begin
      if not Assigned(GraphPump) or (GraphBitmap=0) then Trap('Game requires exgraph');
      UntilTime:=GetTickCount64+QWord(Abs(Wait));
      repeat
        { -1 is a blocking keyboard read. The host still pumps window events. }
        Delay:=-1;
        if Wait>=0 then begin
          Delay:=16;
          NowMS:=GetTickCount64;
          if NowMS>=UntilTime then Delay:=0
          else if UntilTime-NowMS<16 then Delay:=UntilTime-NowMS
        end;
        if not GraphPump(Mem,GraphBitmap,GraphPalette,GraphCursor,Delay,DX,DY,Buttons,Key) then begin
          Finished:=True; Exit
        end;
        Steps:=0; LocalSteps:=0
      until (Key<>0) or ((Wait>=0) and (GetTickCount64>=UntilTime));
      Push(Key)
    end;

    procedure LegacyMouse;
    const OnCode: array[0..2] of Integer = (&215,&227,&226);
          OffCode: array[0..2] of Integer = (&225,&237,&236);
    var Buttons,J: Integer;
    begin
      if N=3 then begin LegacyEvent:=False; Exit end;
      if not LegacyEvent then begin
        LegacyDX:=0; LegacyDY:=0; LegacyKey:=0;
        if Assigned(GraphPump) and (GraphBitmap<>0) then begin
          Buttons:=-1;
          if not GraphPump(Mem,GraphBitmap,GraphPalette,GraphCursor,Ord(N=4)*20,
                           LegacyDX,LegacyDY,Buttons,LegacyKey) then begin
            Finished:=True; Exit
          end;
          { A graphical PED session can span many input waits. }
          if (EntryName='ped') or (EntryName='cds') then begin Steps:=0; LocalSteps:=0 end;
          if Buttons>=0 then begin
            for J:=0 to 2 do
              if ((Buttons xor LegacyButtons) and (1 shl J))<>0 then begin
                if EntryName='ped' then begin
                  if Buttons and (1 shl J)<>0 then LegacyKey:=&266 else LegacyKey:=&267
                end else if Buttons and (1 shl J)<>0 then LegacyKey:=OnCode[J] else LegacyKey:=OffCode[J];
                Break
              end;
            LegacyButtons:=Buttons
          end
        end else if (N=1) and (M.Name='pedMouse') then begin
          { A pipe at EOF is readable but supplies no mouse event. }
          if ImportsAPI.Call('Keyboard.ready',[]).V.Truth then LegacyKey:=ReadChar
        end else if N=4 then begin
          LegacyKey:=ReadChar;
          if LegacyKey=0 then Trap('mouse input unavailable')
        end;
        LegacyEvent:=(LegacyDX<>0) or (LegacyDY<>0) or (LegacyKey<>0)
      end;
      if N=2 then begin
        Mem[Addr(Pop)]:=LegacyKey; Mem[Addr(Pop)]:=LegacyDY; Mem[Addr(Pop)]:=LegacyDX
      end
    end;

    procedure LegacySerial;
    var PosRef,LenRef,Count,Offset: Integer;
        Bytes: TBytes;
    begin
      { Gtek's serial stream is explicit redirection on the task. Never
        send programmer commands to the interactive console. }
      if N=1 then begin
        if (Pop<>2) or (IO.Input=nil) or (IO.Output=nil) or IO.Input.IsTty or IO.Output.IsTty then
          Trap('Gtek requires redirected serial input and output');
        Exit
      end;
      LenRef:=Addr(Pop); PosRef:=Addr(Pop); Buffer;
      Offset:=Mem[PosRef]; Count:=Mem[LenRef];
      if (Offset<0) or (Count<0) or (Int64(Offset)+Count>H+1) then Trap('serial buffer');
      if Count=0 then Exit;
      SetLength(Bytes,Count);
      if N=2 then begin
        Count:=IO.Read(Bytes);
        if Count>0 then System.Move(Bytes[0],PByte(@Mem[W])[Offset],Count)
      end else begin
        System.Move(PByte(@Mem[W])[Offset],Bytes[0],Count);
        IO.WriteBytes(Bytes,Count)
      end;
      Inc(Mem[PosRef],Count); Dec(Mem[LenRef],Count)
    end;

    procedure StreamIO;
    var F,Count,Dest,Mode: Integer;
        Code: Cardinal;
        Bytes: TBytes;
    begin
      if N in [1,2,3] then begin
        Text:=PopText;
        F:=NewFile;
        with LegacyFiles[F] do begin
          Stream:=TExBIO.Create(Task.Files);
          if N=3 then Code:=Stream.Open(DecodePath(Text),'m',True)
          else Code:=Stream.Open(DecodePath(Text),'r');
          if Code=K_ok then Push(F)
          else begin FreeAndNil(Stream); Push(-LongInt(Code)) end
        end;
        Exit
      end;
      case N of
        5: Buffer;
        40: One[0]:=Byte(Pop);
        6,7: begin
          Count:=Pop; Dest:=Pop;
          if (Count<0) or (Count>Length(Mem)*4) then Trap('legacy stream length');
          if Count>0 then ByteIndex(Dest,Count-1);
        end;
        8: begin Mode:=Pop; Count:=Pop end;
      end;
      F:=Pop;
      if (F<0) or (F>=Length(LegacyFiles)) or (LegacyFiles[F].Stream=nil) then begin
        if N in [40,41] then Trap('legacy stream descriptor');
        Push(-LongInt(K_bad_desc)); Exit
      end;
      with LegacyFiles[F] do case N of
        4: begin Code:=Stream.Close; FreeAndNil(Stream); Push(-LongInt(Code)) end;
        5: begin
          Text:=''; Count:=0;
          while (Length(Text)<H) and (Stream.Read(One,1)=K_ok) do begin
            Inc(Count);
            if One[0] in [0,10,30] then Break;
            if One[0]<>13 then Text:=Text+AnsiChar(One[0]);
          end;
          PutText(W,H,Text); Push(Count)
        end;
        6,7: begin
          SetLength(Bytes,Count);
          if N=6 then begin
            Code:=Stream.Read(Bytes,Count);
            if Code=K_no_data then Code:=K_ok;
            if Stream.IoLen>0 then System.Move(Bytes[0],Mem[Dest],Stream.IoLen)
          end else begin
            if Count>0 then System.Move(Mem[Dest],Bytes[0],Count);
            Code:=Stream.ChangeMode('m');
            if Code=K_ok then Code:=Stream.Write(Bytes,Count);
          end;
          if Code=K_ok then Push(Stream.IoLen) else Push(-LongInt(Code))
        end;
        40: begin
          Code:=Stream.Write(One,1);
          if Code<>K_ok then Trap(FileDiagnostic(Code,Stream.FileName))
        end;
        41: begin
          Code:=Stream.Read(One,1);
          if Code<>K_ok then Trap(FileDiagnostic(Code,Stream.FileName));
          Push(One[0])
        end;
        8: begin
          Code:=Stream.Seek(Count,Mode);
          if Code=K_ok then Push(Stream.Position) else Push(-LongInt(Code))
        end;
      end
    end;

    procedure Reaction;
    var R,Index,Reason: Integer;
    begin
      Index:=High(Reactions);
      if N=1 then begin
        R:=Addr(Pop); Addr(Int64(R)+10);
        if Index>=1023 then Trap('reaction stack overflow');
        if Index<0 then Mem[R]:=GuestNil else Mem[R]:=Reactions[Index].Address;
        SetLength(Reactions,Index+2);
        with Reactions[Index+1] do begin
          Address:=R; ModuleID:=Current; Frame:=L; Top:=S; Resume:=PC; SavedMask:=Mask;
          SetLength(Values,SP);
          if SP>0 then System.Move(Stack[0],Values[0],SP*4)
        end;
        Push(0); Exit
      end;
      if Index<0 then Trap('unhandled model exception');
      if N=2 then begin
        if Reactions[Index].Address<>Pop then Trap('reaction order')
      end else begin
        Reason:=Pop;
        with Reactions[Index] do begin
          if (Top> S) or (Top<Floor) then Trap('expired reaction');
          SwitchTo(ModuleID); L:=Frame; S:=Top; PC:=Resume; Mask:=SavedMask;
          SP:=Length(Values);
          if SP>0 then System.Move(Values[0],Stack[0],SP*4);
        end;
        Push(Reason)
      end;
      SetLength(Reactions,Index)
    end;

    procedure LegacyBIO;
    const BlockBytes=4096;
    var F,Dir,Dest,Offset,Count,Block,Len,OnError,SavedS: Integer;
        Writer: TExHandle;
        Code: Cardinal;
        Bytes: TBytes;
        Path: string;
      function Valid: Boolean;
      begin
        Result:=(F>=0) and (F<Length(LegacyFiles)) and
          (LegacyFiles[F].Pending or (LegacyFiles[F].Stream<>nil));
      end;
    begin
      Code:=K_ok; OnError:=GuestNil;
      case N of
        1: begin Push(0); Exit end; { current directory }
        15: begin
          OnError:=Pop;
          Buffer; Dest:=Addr(Pop); Dir:=Pop;
          if Dir<>0 then Code:=K_bad_desc
          else begin
            Path:=DecodePath(TextAt(W,H+1));
            if Length(LegacyDirs)>255 then Trap('legacy directory limit');
            SetLength(LegacyDirs,Length(LegacyDirs)+1);
            LegacyDirs[High(LegacyDirs)]:=ExtractFilePath(Path);
            Mem[Dest]:=Length(LegacyDirs);
            PutText(W,H,EncodePath(ExtractFileName(Path)))
          end
        end;
        3,4,5,8: begin
          if N in [5,8] then OnError:=Pop;
          if N<>3 then Path:=DecodePath(PopText);
          Dest:=Addr(Pop);
          if N=4 then begin Dir:=Pop; if Dir<>0 then Code:=K_bad_desc end;
          F:=NewFile;
          with LegacyFiles[F] do begin
            if N=3 then Pending:=True
            else if Code=K_ok then begin
              Stream:=TExBIO.Create(Task.Files);
              Code:=Stream.Open(Path,'r');
              if Code<>K_ok then FreeAndNil(Stream);
            end;
          end;
          if Code=K_ok then Mem[Dest]:=F;
        end;
        6: begin
          F:=Pop; Path:=DecodePath(PopText); Dir:=Pop;
          if (Dir>0) and (Dir<=Length(LegacyDirs)) then Path:=LegacyDirs[Dir-1]+Path;
          if (Dir<0) or (Dir>Length(LegacyDirs)) or not Valid then Code:=K_bad_desc
          else with LegacyFiles[F] do
            if Pending then begin
              Code:=Task.Files.CreateData(Path,Data,Length(Data));
              { Early PED uses BIO.Link for both Save and Save As. }
              if (Code=K_duplicate) and ((EntryName='ped') or (EntryName='ve')) then begin
                Code:=Task.Files.OpenWriter(Path,Writer);
                if Code=K_ok then
                  try Code:=Task.Files.Rewrite(Writer,Data,Length(Data))
                  finally Task.Files.Close(Writer) end
              end;
              if Code=K_ok then begin
                Stream:=TExBIO.Create(Task.Files);
                Code:=Stream.Open(Path,'r');
                if Code=K_ok then begin Pending:=False; Data:=nil end
                else FreeAndNil(Stream);
              end
            end else Code:=Stream.Link(Path,False);
        end;
        13,14: begin
          Buffer;
          if Pop<>0 then begin
            if N=13 then Trap(FileDiagnostic(LegacyError,DecodePath(TextAt(W,H+1))));
            PutText(W,H,EncodePath(FileDiagnostic(LegacyError,'')));
            Push(1)
          end else if N=14 then Push(0);
          Exit
        end;
        2,9,10,11,12,16,17: begin
          Len:=0;
          if N in [10,16] then Len:=Pop;
          if N in [11,12] then begin
            Count:=Pop; Dest:=Pop; Block:=Pop;
            if (Count<0) or (Count>Length(Mem)*4) then Trap('legacy transfer length');
            if Count>0 then ByteIndex(Dest,Count-1);
            if (Block<0) or (Block>ExFileTypes.MaxFileBytes div BlockBytes) then Trap('legacy block');
            Offset:=Block*BlockBytes;
            Len:=Offset+Count;
          end;
          F:=Pop;
          if not Valid then Code:=K_bad_desc
          else with LegacyFiles[F] do begin
            if (Len<0) or (Len>ExFileTypes.MaxFileBytes) then Code:=K_too_large
            else if (N in [10,12,16,17]) and not Pending then
              Code:=Stream.ChangeMode('m');
            if Code=K_ok then case N of
              2: begin
                if Stream<>nil then Code:=Stream.Close;
                FreeAndNil(Stream); Pending:=False; Data:=nil;
              end;
              9: begin
                if Pending then Push(Length(Data)) else Push(Stream.Eof);
                Exit
              end;
              10: if Pending then SetLength(Data,Len) else Code:=Stream.SetEnd(Len);
              11,12: if Count>0 then begin
                SetLength(Bytes,Count);
                if N=12 then System.Move(Mem[Dest],Bytes[0],Count);
                if Pending then begin
                  if N=12 then begin
                    if Len>Length(Data) then SetLength(Data,Len);
                    System.Move(Bytes[0],Data[Offset],Count)
                  end else if Offset<Length(Data) then begin
                    if Count>Length(Data)-Offset then Count:=Length(Data)-Offset;
                    System.Move(Data[Offset],Bytes[0],Count)
                  end
                end else begin
                  Code:=Stream.Seek(Offset,0);
                  if Code=K_ok then
                    if N=12 then Code:=Stream.Write(Bytes,Count)
                    else begin
                      Code:=Stream.Read(Bytes,Count);
                      if (Code=K_no_data) and (Stream.IoLen>0) then Code:=K_ok;
                    end;
                end;
                if (N=11) and (Code=K_ok) then System.Move(Bytes[0],Mem[Dest],Length(Bytes));
              end;
              16: if not Pending then Code:=Stream.Extend(Len);
              17: if not Pending then Code:=Stream.Cut(Stream.Eof);
            end;
          end;
        end;
      else Trap('legacy BIO slot') end;
      if (Code<>K_ok) and (OnError<>GuestNil) and (OnError<>0) then begin
        LegacyError:=Code;
        SavedS:=S;
        Dest:=Reserve(64);
        PutText(Dest,255,EncodePath(FileDiagnostic(Code,Path)));
        Push(Dest); Push(255);
        GuestCallback(OnError,2,0);
        if Finished then Exit;
        S:=SavedS
      end;
      LegacyError:=Code;
      if N in [9,10] then begin
        if Code<>K_ok then Trap(FileDiagnostic(Code,'BIO'));
      end else Push(Ord(Code<>K_ok))
    end;

    {$I exwordmaker.inc}

  begin
    case Name of
      '@GameHost': case N of
        1: GameInput(Pop);
        2: if Assigned(GameTone) then GameTone(Pop) else Trap('Piano requires SDL audio')
      end;
      '@WMHost': WordMaker;
      '@BIO': LegacyBIO;
      {$ifndef EX_RPI_BARE}
      '@CdsHash': ModelIndex;
      {$endif}
      '@Toshiba': PrintWindow;
      '@Ped','@PedSeg','@Video': Video;
      '@Terminal286': Emit(FormatArgs);
      {$ifndef EX_RPI_BARE}
      '@Env286': begin
        W:=Addr(Pop); OK:=Task.Env.Get(DecodePath(PopText),EnvText);
        EnvError:=K_ok;
        if OK then StoreEnvData(EnvError,W,EncodePath(EnvText)+#0)
        else begin
          EnvError:=K_no_entry;
          StoreEnvData(EnvError,W,'')
        end;
        A:=Globals[Find(Name)];
        Mem[A+2]:=Ord(EnvError=K_ok);
        Mem[A+3]:=EnvError
      end;
      '@FsPublic': begin
        Buffer;
        if Pop<>0 then PutText(W,H,EncodePath(FileDiagnostic(LegacyError,'')))
        else PutText(W,H,'');
      end;
      '@Clock': if N=1 then Push(ExTime.SysTime(Task.Kernel,tuMilisec))
                else Push(ExTime.Time(Task.Kernel));
      '@Random': Push(Random(High(Integer)));
      {$endif}
      '@Resource': begin
        if Length(Finals)>=Length(Mem) then Trap('legacy finalizer count');
        SetLength(Finals,Length(Finals)+1); Finals[High(Finals)]:=Pop;
      end;
      '@fedHeap': begin
        U:=ResizeGuest(UserArea,N,False);
        if U<>K_ok then Trap('libHeap allocation '+IntToStr(U))
      end;
      '@libCrash': begin
        if N>=3 then begin
          if N=3 then begin
            Last:=Pop; P:=Pop; Text:=Formatted(PopText,P,Last)
          end else Text:=TextAt(Addr(Int64(Pop)+14),256);
          if Length(Reactions)=0 then Trap(DecodePath(Text));
          PutText(Reactions[High(Reactions)].Address+14,255,Text);
          Push(1)
        end;
        Reaction
      end;
      '@intExcp','@ModelPbl': Reaction;
      '@MouseDrv': LegacyMouse;
      '@SIOmBUS': LegacySerial;
      {$ifndef EX_RPI_BARE}
      '@Misc': begin
        B:=Pop; A:=Pop;
        if (A<B)=(N=1) then Push(A) else Push(B)
      end;
      '@FileNames': begin
        if N=1 then Other:=PopText;
        Buffer;
        if N=2 then Text:=ExtractFileName(PopText)
        else begin
          Text:=ChangeFileExt(TextAt(W,H+1),'');
          if (N=1) and (Other<>'') then begin
            if Other[1]<>'.' then Text:=Text+'.';
            Text:=Text+Other
          end
        end;
        PutText(W,H,Text)
      end;
      {$endif}
      '@Keyboard': if Assigned(LegacyPump) then begin
        if LegacyVideo=nil then LegacyVideo:=TLegacyVideo.Create;
        A:=LegacyPump(LegacyVideo);
        if A<0 then Finished:=True else Push(A);
        Steps:=0; LocalSteps:=0
      end else Push(ReadChar);
      {$ifndef EX_RPI_BARE}
      '@Pattern': begin Text:=PopText; Push(Ord(ExFsWalk.Matches(PopText,Text))) end;
      {$endif}
      '@Scheduler': begin
        if Pop<>Mem[Globals[Find('@Scheduler')]+2] then Trap('unknown legacy signal');
        Task.Kernel.Delay(1)
      end;
      {$ifndef EX_RPI_BARE}
      '@Time': if N=5 then Push(ExTime.SysTime(Task.Kernel,TimeUnitOf(Pop)))
        else begin
          Last:=Addr(Pop); P:=Addr(Pop); H:=Addr(Pop); C:=Addr(Pop); B:=Addr(Pop);
          A:=Addr(Mem[Addr(S-1)]);
          ExTime.Unpack(Mem[Addr(S-2)],Mem[A],Mem[B],Mem[C],Mem[H],Mem[P],Mem[Last])
        end;
      {$endif}
      '@pedHeap','@pcSystem','@cdsHeap','@cdsHeap5': begin
        if Name='@pcSystem' then A:=N-7
        else if Name='@cdsHeap5' then A:=N-3
        else if N=3 then A:=2 else A:=1;
        U:=ResizeGuest(UserArea,A,False);
        if U<>K_ok then Trap(Name+' allocation '+IntToStr(U));
      end;
      {$ifndef EX_RPI_BARE}
      '@KRONOS': case N of
        1: begin C:=Pop; B:=Pop; A:=Pop; ForwardWords(A,B,C) end;
        2,3: begin B:=Pop; A:=Pop;
          if N=2 then Push(LongInt(Cardinal(A) shr (B and 31)))
          else Push(LongInt(Cardinal(A) shl (B and 31)))
        end;
        4: Push(Mask);
        5: Mask:=Pop;
      end;
      '@Args': case N of
        1: begin
          Buffer;
          PutText(W,H,EncodePath(Task.Args.TakeWord(LegacyArg)))
        end;
        3: LegacyArg:=0;
        4: Push(Ord(Task.Args.Flag('-',AnsiChar(Pop))));
        5: begin W:=Addr(Pop); Push(Ord(not Task.Args.Number(AnsiChar(Pop),Mem[W]))) end;
        6: Push(Length(Task.Args.Words)-LegacyArg);
        7: begin
          W:=Addr(Pop);
          Push(Ord(not Task.Args.TakeNumber(LegacyArg,Mem[W])))
        end;
      end;
      {$endif}
      '@Terminal','@StdIO': begin
        if Name='@StdIO' then begin
          if N in [1..8,40,41] then begin StreamIO; Exit end;
          if N=11 then begin
            Buffer; A:=Pop;
            PutText(W,H,EncodePath(FileDiagnostic(Cardinal(-Int64(A)),''))); Exit
          end;
          if N=35 then begin ReadLine; Exit end;
          if N in [10,36] then begin
            Emit(PopText); A:=ReadChar;
            Push(Ord(A in [Ord('y'),Ord('Y'),13,10]));
            if N=36 then Emit(#10);
            Exit
          end;
          Dec(N,11)
        end;
        case N of
          1: Emit(FormatArgs);
          2: Emit(AnsiChar(Pop));
          3: Emit(#10);
          4,5,6: begin
            Emit(PopText);
            if N>4 then Emit(#10);
            if N=6 then ReadChar;
          end;
          7: Emit(#13#27'[K');
          8: Emit(#27'[2J'#27'[H');
          9: Emit(#27'[H');
          10: begin B:=Pop; A:=Pop; Emit(#27'['+IntToStr(A+1)+';'+IntToStr(B+1)+'H') end;
          11: begin
            A:=ReadChar;
            if EntryName='wm' then begin
              if A=0 then begin Finished:=True; Exit end;
              Steps:=0; LocalSteps:=0; OutputBytes:=0
            end;
            Push(A)
          end;
          12,13: begin
            OK:=(IO.Input<>nil) and (IO.Input.Position<IO.Input.Eof);
            if N=13 then Push(Ord(OK)) else if OK then Push(ReadChar) else Push(0);
          end;
          14: if Pop=0 then Emit(#27'[27m') else Emit(#27'[7m');
          16: Emit(#27'[D');
          17: Emit(#27'[C');
          18: Emit(#27'[A');
          19: Emit(#27'[B');
          20: Emit(#7);
          21: begin Emit(#27'[L'); Push(1) end;
          22: begin Emit(#27'[M'); Push(1) end;
          24: begin LegacyTerm:=Pop; if LegacyTerm=0 then LegacyTransparent:=False end;
          25: LegacyTransparent:=Pop<>0;
          26: begin
            A:=Pop; Push(LegacyCursor); LegacyCursor:=A;
            if A=0 then Emit(#27'[?25l') else Emit(#27'[?25h')
          end;
        else Trap('legacy terminal slot') end
      end;
      '@Edit': ReadLine;
      {$ifndef EX_RPI_BARE}
      '@Image': if N in [1,2] then begin
        Text:=FormatArgs;
        Last:=Mem[Addr(S-2)]; W:=Mem[Addr(S-1)];
        if N=2 then Text:=TextAt(W,Last+1)+Text;
        PutText(W,Last,Text)
      end else begin
        A:=Addr(Pop);
        if N=3 then P:=Pop else P:=0;
        Buffer; Text:=TextAt(W,H+1);
        if (P<0) or (P>=Length(Text)) then begin Push(-1); Exit end;
        ExStrings.IScan(U,MxChars(Text),P,OK);
        if not OK then begin Push(-1); Exit end;
        Mem[A]:=LongInt(U);
        if N=4 then PutText(W,H,System.Copy(Text,P+1,Length(Text)));
        Push(P)
      end;
      '@Strings': begin
        if N=1 then begin Push(Length(PopText)); Exit end;
        if N=10 then begin
          Buffer; A:=W; B:=H; Buffer;
          Text:=TrimLeft(TextAt(W,H+1)); P:=1;
          while (P<=Length(Text)) and (Text[P]>' ') do Inc(P);
          PutText(A,B,System.Copy(Text,1,P-1));
          PutText(W,H,TrimLeft(System.Copy(Text,P,Length(Text))));
          Exit
        end;
        if N=4 then Other:=PopText;
        if N in [3,4,5] then Text:=PopText;
        if N=9 then B:=Pop;
        if N in [6,7,8,9] then A:=Pop;
        if N=4 then begin H:=Mem[Addr(S-2)]; W:=Mem[Addr(S-1)] end else Buffer;
        case N of
          2: Text:='';
          3: ;
          4: Text:=Text+Other;
          5: Text:=TextAt(W,H+1)+Text;
          6: Text:=TextAt(W,H+1)+AnsiChar(A);
          7,8,9: begin
            Text:=TextAt(W,H+1);
            if (A<0) or (A>Length(Text)) then Trap('legacy string position');
            if N=8 then System.Insert(' ',Text,A+1)
            else if N=7 then System.Delete(Text,A+1,1) else System.Delete(Text,A+1,B);
          end;
        end;
        PutText(W,H,Text)
      end;
      {$endif}
    else Trap('unknown legacy service '+Name) end;
  end;
