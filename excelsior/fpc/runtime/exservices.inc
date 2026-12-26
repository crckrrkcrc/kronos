  { External calls use guest word addresses. Open array arguments are
    (address, HIGH), with initial arguments spilled below S when needed. }
  function Allocate(N: Integer): Integer;
  begin
    if (N < 0) or (N > Heap-MainStack) then Trap('guest heap exhausted');
    if N = 0 then Exit(GuestNil);
    Dec(Heap,N);
    Result := Heap;
  end;

  procedure PutText(W,Last: Integer; const Value: RawByteString);
  var N: Integer;
  begin
    if Last < 0 then Exit;
    N := Length(Value);
    if N > Last then N := Last;
    ByteIndex(W,N);
    if N > 0 then System.Move(Value[1],Mem[W],N);
    PByte(@Mem[W])[N] := 0;
  end;

  procedure PutString(Dest: Integer; const Value: RawByteString);
  var W: Integer;
  begin
    W := Allocate(Length(Value) div 4+1);
    Mem[Addr(Dest)] := W;
    Mem[Addr(Int64(Dest)+1)] := Length(Value);
    PutText(W,Length(Value),Value);
  end;

  function PopText: RawByteString;
  var Last,W: Integer;
  begin
    Last := Pop;
    W := Pop;
    if Last < 0 then Exit('');
    if Last > 1048576 then Trap('string length');
    Result := TextAt(W,Last+1);
  end;

  function GuestImports: TImports;
  begin
    if GuestAPI=nil then GuestAPI:=TaskServices(Task,False,nil,True);
    Result:=GuestAPI
  end;

  procedure InitServices;
  begin
    GuestKeys:=Allocate(16);
    Mem[GuestKeys+4]:=GuestNil;
    WorkerFrame:=0; WorkerId:=0;
    SourceRecord := 0;
    WalkError := 0;
    BioError := 0;
    SetLength(GuestPaths,2);
    GuestPaths[0]:=TExPaths.Create(Task.Files);
    GuestPaths[1]:=TExPaths.Create(Task.Files);
    GuestPaths[1].OpenPaths('.');
    Words := 0;
    TerminalCount:=0; StdCount:=0; BioCount:=0;
    { STATUS has 25 guest words. Match the hosted console defaults. }
    Screen := Allocate(25);
    FillDWord(Mem[Screen],25,0);
    Mem[Screen]:=52; Mem[Screen+2]:=24;
    Mem[Screen+1]:=$a4; Mem[Screen+3]:=$b3;
    Mem[Screen+5]:=$bfa28a; Mem[Screen+6]:=$b4a5a3; Mem[Screen+7]:=$89a1a0;
    Mem[Screen+10]:=7; Mem[Screen+11]:=7;
    Mem[Screen+12]:=1; Mem[Screen+14]:=1; Mem[Screen+16]:=1; Mem[Screen+23]:=1;
    Mem[Screen+4] := Host.columns;
    Mem[Screen+8] := Host.min_color;
    ErrName := Allocate(64);
  end;

  function ExternalWord(Index,Offset: Integer): Integer;
  var Name: string;
      K: Integer;
  begin
    Name := Modules[Index].Name;
    if Globals[Index] <> 0 then Exit(Mem[ExternalAddress(Index,Offset)]);
    if Offset = 1 then
    begin
      K := Index;
      if Pools[K] = 0 then
      begin
        Pools[K] := Allocate(Modules[K].Pool);
        System.Move(Modules[K].Data[SizeOf(T_code_rec)],Mem[Pools[K]],Modules[K].Pool*4);
      end;
      Exit(Pools[K]);
    end;
    { The service allocator traps on exhaustion, so a returning call succeeded. }
    if Name='Keyboard' then case Offset of
      2: Exit(GuestImports.Lookup('Keyboard.done').V.N);
      3: Exit(GuestImports.Lookup('Keyboard.error').V.N);
      4: Exit(GuestKeys)
    end;
    if Name='Tasks' then case Offset of
      2: Exit(GuestImports.Lookup('Tasks.done').V.N);
      3: Exit(GuestImports.Lookup('Tasks.error').V.N);
      5: Exit(GuestNil);
      6: Exit(GuestImports.Lookup('Tasks.self').V.N);
      7: Exit(GuestImports.Lookup('Tasks.task0').V.N);
    end;
    if (Name='Users') and (Offset=2) then Exit(Accounts.Count);
    if (Name='Users') and (Offset=3) then Exit(Accounts.GroupCount);
    if (Name = 'Heap') and (Offset=2) then Exit(1);
    if (Name = 'Signals') and (Offset=2) then Exit(GuestNil);
    if Name = 'lowLevel' then
      case Offset of
        2: Exit(ExLowLevel.VMCPU);
        3: Exit(ExLowLevel.VMModel);
        4: Exit(ExLowLevel.VMVers);
      end
    else if Name = 'tskEnv' then
    begin
      if Offset = 2 then Exit(Task.Id);
      if Offset = 3 then Exit(Ord(EnvDone));
      if Offset = 4 then begin
        if EnvDone then Exit(K_ok) else Exit(K_no_entry);
      end;
    end
    else if Name = 'tskArgs' then
    begin
      if Offset = 3 then Exit(High(Task.Args.Words));
      if Offset = 2 then
      begin
        if Words = 0 then
        begin
          Words := Allocate(2*Length(Task.Args.Words));
          for K := 0 to High(Task.Args.Words) do
            PutString(Words+K*2,EncodePath(Task.Args.Words[K]));
        end;
        Exit(Words);
      end;
    end
    else if Name = 'fsWalk' then
      case Offset of
        3: Exit(Host.ErrorPos);
        4: Exit(Ord(WalkError = 0));
        5: Exit(Integer(WalkError));
      end
    else if Name = 'BIO' then
      case Offset of
        2: Exit(GuestNil); { BIO.null }
        3: Exit(3);
        4: Exit(1); { BIO.here }
        5: Exit(0); { BIO.empty }
        6: Exit($FA0);
        7: Exit(BioCount);
        8: Exit(Ord(BioError = 0));
        9: Exit(Integer(BioError));
        10: Exit(ErrName);
      end
    else if ((Name='StdIO') or (Name='Terminal')) and (Offset=2) then Exit(1)
    else if ((Name='StdIO') or (Name='Terminal')) and (Offset=3) then Exit(K_ok)
    else if (Name='Terminal') and (Offset=4) then Exit(TerminalCount)
    else if (Name='StdIO') and (Offset=4) then Exit(StdCount)
    else if (Name = 'StdIO') and (Offset = 6) then Exit(0)
    else if (Name = 'StdIO') and (Offset = 7) then Exit(1)
    else if (Name = 'Terminal') and (Offset = 5) then Exit(Screen);
    Trap(SysUtils.Format('unsupported external global %s.%d',[Name,Offset]));
    Result := 0;
  end;

  function Formatted(const Fmt: RawByteString; Arg,Last: Integer; PreserveNL: Boolean = False): RawByteString;
  var Values: array of TVarRec;
      Strings: array of RawByteString;
      K,P,N: Integer;
  begin
    if (Last < -1) or (Last > 63) or (Length(Fmt) > 4096) then Trap('format bounds');
    SetLength(Values,Last+1);
    SetLength(Strings,Last+1);
    for K := 0 to Last do
    begin
      Values[K].VType := vtInteger;
      Values[K].VInteger := Mem[Addr(Int64(Arg)+K)];
    end;
    P := 1;
    N := 0;
    while (P <= Length(Fmt)) and (N <= Last) do
    begin
      if Fmt[P] = '%' then
      begin
        Inc(P);
        while (P <= Length(Fmt)) and (Fmt[P] in ['0'..'9','-','+','|',' ','.','#','$','*']) do
        begin
          if Fmt[P] = '*' then Inc(N);
          Inc(P);
        end;
        if (P > Length(Fmt)) or (N > Last) then Break;
        if Fmt[P] in ['s','S'] then
        begin
          if Values[N].VInteger=GuestNil then Strings[N]:=''
          else Strings[N] := TextAt(Values[N].VInteger,1048577);
          Values[N].VType := vtAnsiString;
          Values[N].VAnsiString := Pointer(Strings[N]);
        end;
        if Fmt[P] <> '%' then Inc(N);
      end;
      Inc(P);
    end;
    if PreserveNL then Result := ExFormats.FormatBytes(Fmt,Values)
    else Result := Render(MxChars(Fmt),Values);
  end;

  procedure ReadSource;
  var W,P,N: Integer;
      Line: RawByteString;
  begin
    W := Pop;
    if (SourceRecord = 0) or (W <> SourceRecord) then Trap('invalid source stream');
    Mem[W+2] := 0;
    P := SourcePos;
    while (SourcePos < Length(SourceData)) and not (SourceData[SourcePos] in [10,30]) do
      Inc(SourcePos);
    if SourcePos = Length(SourceData) then Exit;
    N := SourcePos-P;
    Inc(SourcePos);
    if (N > 0) and (SourceData[P+N-1] = 13) then Dec(N);
    if N >= SourceCapacity then
    begin
      SourceCapacity := N+16;
      SourceBuffer := Allocate((SourceCapacity+3) div 4);
    end;
    SetString(Line,PAnsiChar(@SourceData[P]),N);
    PutText(SourceBuffer,N,Line);
    Mem[W+4] := SourceBuffer;
    Mem[W+5] := SourceCapacity-1;
    Mem[W+6] := N;
    Mem[W+2] := 1;
  end;

  function ReadInput(Paths,FileName: RawByteString): TBytes;
  var H: TExHandle;
      Path: RawByteString;
      Part: string;
      N: Integer;
      Error: Cardinal;
  begin
    Result := nil;
    if (Paths = '') or (System.Copy(FileName,1,1) = '/') then Paths := '.';
    Error := K_no_entry;
    for Part in string(Paths).Split([' '],TStringSplitOptions.ExcludeEmpty) do
    begin
      if Part = '.' then Path := FileName else Path := Part+'/'+FileName;
      Error := Task.Files.Open(DecodePath(Path),H);
      if Error <> K_no_entry then Break;
    end;
    Check(Error,DecodePath(FileName));
    try
      Check(Task.Files.Size(H,N),DecodePath(Path));
      if N > MaxGraphBytes then Trap('input too large');
      SetLength(Result,N);
      Check(Task.Files.Read(H,0,Result,0,N),DecodePath(Path));
      if N <> Length(Result) then Trap('short input');
    finally
      Task.Files.Close(H);
    end;
  end;

  { coolDefs.io_rec. Keep host buffers outside guest memory and commit only
    completed streams using the task's XD file permissions. }
  procedure OpenStream;
  const Suffix: array[4..8] of string = ('.sym','.sym','.ref','.cod','.cod');
  var Callback,Kind,Dest,W,N,K: Integer;
      FileName: RawByteString;
      Data: TBytes;
  begin
    Callback := Pop; Kind := Pop; FileName := PopText; Dest := Addr(Pop);
    W := Allocate(8);
    Mem[Dest] := W;
    Mem[W] := Kind;
    Mem[W+2] := 1;
    Mem[W+3] := Callback;
    Mem[W+5] := -1;
    case Kind of
      3: begin
        if SourceRecord <> 0 then Trap('source already open');
        SourceData := ReadInput(SourcePath,FileName);
        SourcePos := 0;
        SourceCapacity := 256;
        SourceBuffer := Allocate(64);
        SourceRecord := W;
        Mem[W+1] := SourceReader;
      end;
      4: begin
        Data := ReadInput(SymbolPath,FileName+Suffix[Kind]);
        N := Length(Data);
        K := Allocate((N+3) div 4);
        if N > 0 then System.Move(Data[0],Mem[K],N);
        Mem[W+4] := K;
        Mem[W+5] := N-1;
        Mem[W+6] := N;
      end;
      5..8: begin
        if (FileName = '') or (Pos('/',FileName) <> 0) then Trap('invalid output name');
        K := Length(Outputs);
        if K >= 1024 then Trap('stream limit');
        SetLength(Outputs,K+1);
        Outputs[K].Address := W;
        Outputs[K].Path := DecodePath(FileName+Suffix[Kind]);
        Mem[W+1] := StreamWriter;
      end;
    else Trap('unsupported coolIO stream kind');
    end;
  end;

  procedure WriteStream;
  var W,K,N,P,B: Integer;
  begin
    W := Pop;
    for K := High(Outputs) downto 0 do
      if (W <> 0) and (Outputs[K].Address = W) then
      begin
        if Mem[W+2] = 0 then Exit;
        N := Mem[W+6];
        if (N < 0) or (N > MaxGraphBytes-Written) then Trap('output size');
        if N = 0 then Exit;
        B := Addr(Mem[W+4]);
        ByteIndex(B,N-1);
        P := Length(Outputs[K].Data);
        SetLength(Outputs[K].Data,P+N);
        System.Move(Mem[B],Outputs[K].Data[P],N);
        Inc(Written,N);
        Exit;
      end;
    Trap('invalid output stream');
  end;

  procedure CloseStream;
  var Dest,W,K: Integer;
  begin
    Dest := Addr(Pop);
    W := Addr(Mem[Dest]);
    if W = SourceRecord then
    begin
      SourceRecord := 0;
      SourceData := nil;
    end;
    for K := High(Outputs) downto 0 do
      if Outputs[K].Address = W then
      begin
        with Outputs[K] do
        begin
          if Mem[W+2] <> 0 then Check(Task.Files.CreateData(Path,Data,Length(Data)),Path);
          Address := 0;
          Data := nil;
        end;
        Break;
      end;
    Mem[Dest] := GuestNil;
  end;

  function TimeUnitOf(N: Integer): TTimeUnit;
  begin
    if (N < 0) or (N > Ord(High(TTimeUnit))) then Trap('invalid time unit');
    Result := TTimeUnit(N);
  end;

  procedure GetStatistic;
  var Snapshot: TSystemSnapshot;
      Dest,No: Integer;
      Val: TExWord;
  begin
    Dest := Addr(Pop);
    No := Pop;
    Snapshot.Version := 1310;
    Snapshot.Timer := LongInt(Task.Kernel.Timer);
    Snapshot.Tick := TickMilliseconds;
    { Memory is measured in guest words. The pool, globals and reserved
      word below the first stack frame are unavailable for allocation. }
    Snapshot.MemTop := Length(Mem);
    Snapshot.Core := Floor;
    Snapshot.Total := Length(Mem)-Floor;
    Snapshot.Free := Heap-MainStack;
    Snapshot.Disk := Task.Files.DiskStats;
    ExStatistics.Get(Snapshot,No,Val);
    Mem[Dest] := LongInt(Val);
  end;

  {$I expurecalls.inc}
  {$I exstockcalls.inc}

  procedure UsersCall(N: Integer);
  var W,Bound,Dest: Integer;
      U: TUserRecord;
      Command: RawByteString;
  begin
    case N of
      0: Push(0);
      1..6: begin
        if N=2 then Command := PopText;
        if N=6 then begin Bound := Pop; Dest := Pop end;
        W := Addr(Pop); Addr(Int64(W)+7);
        U.Uid := Mem[W]; U.Gid := Mem[W+1];
        U.Privileged := Mem[W+2]<>0;
        if N in [2,4,5] then U.Name := DecodePath(TextAt(W+3,8));
        if N=2 then U.Password := TextAt(W+5,8);
        case N of
          1: Accounts.GetUser(Task.Files.User,U);
          2: Accounts.SetUser(Task.Files.User,U,Command);
          3: Accounts.GetGroup(U);
          4: Accounts.SetGroup(Task.Files.User,U);
          5: Accounts.FindUser(U);
          6: begin
            Accounts.GetShell(U,Command);
            if U.Done then PutText(Dest,Bound,Command);
          end;
        end;
        if N in [1,3,5] then begin Mem[W] := U.Uid; Mem[W+1] := U.Gid end;
        if N in [1,3] then begin
          Mem[W+2] := Ord(U.Privileged);
          FillDWord(Mem[W+3],4,0);
          PutText(W+3,7,EncodePath(U.Name));
          PutText(W+5,7,U.Password);
        end;
        Mem[W+7] := Ord(U.Done);
      end;
      7..10: UserCodeCall(N);
    else Trap('Users procedure') end;
  end;

  {$I exguestbio.inc}

  procedure GuestKeyboard(N: Integer);
  var Key: ICell; Dest: Integer;
  begin
    case N of
      1: begin
        Dest:=Addr(Pop); Key:=Character(0);
        try GuestImports.Call('Keyboard.read',[Key])
        except
          on E: EMxHalt do begin
            if E.Message<>'EOF' then raise;
            Trap('keyboard input closed')
          end
        end;
        Mem[Dest]:=Key.V.N
      end;
      5: Push(GuestImports.Call('Keyboard.ready',[]).V.N);
      6: GuestImports.Call('Keyboard.wait',[Num(Pop)]);
      9: GuestImports.Call('Keyboard.set_raw',[Num(Pop)]);
      10: Mem[GuestKeys+4]:=Pop;
      21: GuestImports.Call('Keyboard.nop',[]);
    else Trap('unsupported Keyboard.'+IntToStr(N)) end
  end;

  procedure GuestTasks(N: Integer);
  var T,Cause,History: ICell;
      Id,Father,D,W,Last: Integer; Text: RawByteString;
  begin
    case N of
      5: begin
        Id:=Pop; Father:=Pop; D:=Addr(Pop);
        T:=Num(0);
        GuestImports.Call('Tasks.open',[T,Num(Father),Num(Id)]);
        if T.V.N=0 then Mem[D]:=GuestNil else Mem[D]:=T.V.N
      end;
      6: begin
        D:=Addr(Pop); T:=Num(Mem[D]);
        GuestImports.Call('Tasks.close',[T]); Mem[D]:=GuestNil
      end;
      16: begin
        Last:=Pop; W:=Pop; D:=Addr(Pop); Id:=Pop;
        if (Last<0) or (Last>65535) then Trap('history buffer');
        ByteIndex(W,Last);
        Cause:=Num(0); History:=Vector(Last+1,Character(0));
        GuestImports.Call('Tasks.history',[Num(Id),Cause,History]);
        Mem[D]:=Cause.V.N;
        Text:=EncodePath(History.V.AsText);
        { A hosted failure has no MX stack. Terminate the cause with an
          empty frame list so history readers can safely scan it. }
        if Text='' then Text:='No history';
        if Pos('#',Text)=0 then Text:=System.Copy(Text,1,Last-18)+' ['+IntToStr(Cause.V.N)+'] # ';
        PutText(W,Last,Text)
      end
    else Trap('unsupported Tasks.'+IntToStr(N)) end
  end;

  procedure Call(Index,ProcNo: Integer);
  var Name,Value,Fmt: RawByteString; T: string;
      Dest,Last,W,Arg,N,K,Size,Old: Integer;
      Mode: TExBits;
      Number: Cardinal;
      Ok: Boolean;
  begin
    Name := Modules[Index].Name;
    if (Name = 'tskEnv') and (ProcNo = 1) then
    begin
      Dest := Pop;
      EnvDone := Task.Env.Get(PopText,T);
      PutString(Dest,EncodePath(T));
    end
    else if ((Name = 'tskEnv') and (ProcNo = 6)) or
            ((Name = 'Heap') and (ProcNo = 9)) then Pop { task lifetime hooks }
    else if (Name = 'tskEnv') and (ProcNo = 7) then Push(Ord(Task.Background))
    else if (Name = 'tskEnv') and (ProcNo = 4) then
    begin
      Ok := Pop <> 0;
      Value := PopText;
      T := PopText;
      if T <> 'INFO' then Trap('unsupported environment update');
      Task.Env.Put(T,DecodePath(Value),Ok);
    end
    else if Name='Keyboard' then GuestKeyboard(ProcNo)
    else if Name='Tasks' then GuestTasks(ProcNo)
    else if (Name='Threads') and (ProcNo=2) then begin
      { Cooperative xfork. A local worker runs until return, then signals
        its parent. The first two arguments spill below the caller's S. }
      Last:=Pop; W:=Pop; Dest:=Addr(Pop); K:=Pop; Size:=Pop;
      Arg:=Mem[Addr(S-1)]; Old:=Addr(Mem[Addr(S-2)]);
      if (WorkerFrame<>0) or (K<=0) or (K>Length(SignalTable)) or
         (SignalTable[K-1]=nil) or (Size<4) or (Size>Heap-S) or
         ((Arg and $FFFFFF)<>Current+1) then begin Mem[Dest]:=0; Exit end;
      Inc(WorkerId); Mem[Old]:=WorkerId; WorkerSignal:=K; Mem[Dest]:=1;
      Push(W); Push(Last); Enter(Cardinal(Arg) shr 24,L); WorkerFrame:=L
    end
    else if (Name='Threads') and (ProcNo=7) then begin
      Dest:=Addr(Pop); K:=Pop;
      if (K<>WorkerId) or (WorkerFrame<>0) then Trap('invalid thread');
      Mem[Dest]:=0
    end
    else if (Name='Strings') and (ProcNo=7) then begin
      N:=Pop; K:=Pop; Last:=Pop; Dest:=Pop; Value:=TextAt(Dest,Last+1);
      System.Delete(Value,K+1,N); PutText(Dest,Last,Value)
    end
    else if (Name='Strings') and (ProcNo=15) then begin
      Dest:=Addr(Pop); W:=Addr(Pop); Value:=PopText; Arg:=Addr(Pop);
      Number:=Cardinal(Mem[Arg]);
      ExStrings.IScan(Number,MxChars(Value),Mem[W],Ok);
      Mem[Arg]:=LongInt(Number); Mem[Dest]:=Ord(Ok)
    end
    else if Name = 'tskArgs' then ArgsCall(ProcNo,S)
    else if (Name = 'StdIO') and (ProcNo = 6) then
    begin
      K:=Pop;
      if K=0 then Push(Ord((IO.Input<>nil) and IO.Input.IsTty))
      else Push(Ord((K=1) and (IO.Output<>nil) and IO.Output.IsTty));
    end
    else if (Name = 'coolIO') and (ProcNo = 3) then
    begin
      Pop; { diagnostic procedure }
      if PopText <> '' then Trap('mxOUT patterns not supported');
      SymbolPath := PopText;
      N := Mem[Addr(S-2)];
      if N < 0 then SourcePath := '.'
      else SourcePath := TextAt(Mem[Addr(S-1)],N+1);
    end
    else if (Name = 'coolIO') and (ProcNo = 1) then OpenStream
    else if (Name = 'coolIO') and (ProcNo = 2) then CloseStream
    else if (Name='Shell') and (ProcNo=2) then begin
      Last:=Pop; Dest:=Pop; Task.Env.Get('ECHO',T); PutText(Dest,Last,EncodePath(T))
    end
    else if (Name='Terminal') and (ProcNo=41) then TerminalCount:=0 { tty.nop }
    else if ((Name='Terminal') and (ProcNo in [1..4,6])) or
            ((Name='StdIO') and (ProcNo in [1,3,4,9..11])) then begin
      if (Name='Terminal') and (ProcNo=6) then begin
        Size:=Pop; K:=Pop; Last:=Pop; Dest:=Pop;
        if (Size<0) or (K<0) or (Int64(K)+Size>Int64(Last)+1) then Trap('terminal slice');
        Value:='';
        if Size>0 then begin
          ByteIndex(Dest,Int64(K)+Size-1);
          SetString(Value,PAnsiChar(@Mem[Dest])+K,Size)
        end
      end else if ProcNo in [1,9] then Value:=AnsiChar(Pop)
      else if ((Name='Terminal') and (ProcNo=2)) or
              ((Name='StdIO') and (ProcNo in [3,10])) then Value:=PopText
      else begin
        if (Name='Terminal') and (ProcNo=4) then Value:=PopText else Value:='';
        if (Name='StdIO') or ((IO.Output<>nil) and IO.Output.IsTty) then Value:=Value+#10
        else Value:=Value+#13#10
      end;
      Inc(OutputBytes,Length(Value));
      if OutputBytes>8388608 then Trap('output limit');
      IO.Write(DecodePath(StringReplace(Value,#30,#10,[rfReplaceAll])));
      if Name='StdIO' then StdCount:=Length(Value) else TerminalCount:=Length(Value)
    end
    else if (Name = 'Terminal') and (ProcNo = 13) then Pop
    else if ((Name = 'StdIO') and (ProcNo = 12)) or
            ((Name = 'Strings') and (ProcNo in [4,5])) or
            ((Name = 'Terminal') and (ProcNo in [5,7])) or
            ((Name = 'Lexicon') and (ProcNo = 6)) then
    begin
      Last := Pop; Arg := Pop; Fmt := PopText;
      Value := Formatted(Fmt,Arg,Last);
      if (Name = 'StdIO') or ((Name = 'Terminal') and (ProcNo = 5)) then
      begin
        Inc(OutputBytes,Length(Value));
        if OutputBytes > 8388608 then Trap('output limit');
        IO.Write(DecodePath(Value));
        if Name='StdIO' then StdCount:=Length(Value) else TerminalCount:=Length(Value);
      end
      else if Name = 'Terminal' then Host.Report(Pop,Value,[])
      else
      begin
        Last := Mem[Addr(S-2)]; Dest := Mem[Addr(S-1)];
        if Name = 'Lexicon' then Host.MessageText(Value,Pop,Fmt)
        else if ProcNo = 5 then Value := TextAt(Dest,Last+1)+Value;
        PutText(Dest,Last,Value);
      end;
    end
    else if (Name='Strings') and (ProcNo=6) then begin
      Old:=Pop; Arg:=Pop; Fmt:=PopText; W:=Addr(Pop);
      Last:=Mem[Addr(S-2)]; Dest:=Mem[Addr(S-1)];
      K:=Mem[W];
      if K<0 then Trap('image offset');
      if K<=Last then begin
        ByteIndex(Dest,Last);
        Value:=Formatted(Fmt,Arg,Old,True);
        N:=Length(Value);
        if N>Last-K then N:=Last-K;
        if N>0 then System.Move(Value[1],PByte(@Mem[Dest])[K],N);
        PByte(@Mem[Dest])[K+N]:=0;
        Mem[W]:=K+N
      end
    end
    else if (Name = 'Strings') and (ProcNo = 2) then
    begin
      Value := PopText; Last := Pop; Dest := Pop;
      PutText(Dest,Last,TextAt(Dest,Last+1)+Value);
    end
    else if (Name = 'Strings') and (ProcNo = 1) then Push(Length(PopText))
    else if (Name = 'Strings') and (ProcNo in [3,9,10]) then
    begin
      if ProcNo in [9,10] then begin N := Pop; K := Pop end;
      Value := PopText;
      if ProcNo in [9,10] then
      begin
        Value := System.Copy(Value,K+1,N);
        Dest := Mem[Addr(S-1)]; Last := Mem[Addr(S-2)];
      end
      else begin Last := Pop; Dest := Pop end;
      PutText(Dest,Last,Value);
    end
    else if (Name = 'Terminal') and (ProcNo in [27,37,43]) then Pop
    else if (Name = 'Statistics') and (ProcNo = 1) then GetStatistic
    else if Name = 'ASCII' then ASCIICall(ProcNo)
    else if Name = 'lowLevel' then LowLevelCall(ProcNo,False)
    else if (Name = 'deBug') and (ProcNo = 1) then
    begin
      Pop; Pop; Pop; Pop; { deBug.print is empty in the original }
    end
    else if Name = 'Time' then TimeCall(ProcNo,S)
    else if Name = 'Signals' then SignalCall(ProcNo)
    else if (Name = 'Heap') and (ProcNo in [1,2,4,5]) then
    begin
      Size := Pop; Dest := Addr(Pop);
      if ProcNo in [1,4] then Mem[Dest] := Allocate(Size) else Mem[Dest] := GuestNil;
    end
    else if (Name = 'Heap') and (ProcNo in [3,6]) then
    begin
      Size := Pop; N := Pop; Last := Addr(Pop); Dest := Addr(Pop);
      if (Size < 1) or (N < 0) or (Int64(N)*Size > 4*Length(Mem)) then Trap('array size');
      W := Allocate((Int64(N)*Size+3) div 4);
      Old := Mem[Last]+1;
      if Old > N then Old := N;
      if Old > 0 then CopyWords(W,Mem[Dest],(Int64(Old)*Size+3) div 4);
      Mem[Dest] := W; Mem[Last] := N-1;
    end
    else if (Name = 'fsWalk') and (ProcNo in [1,5,6,7,9,12,13,14,16]) then
    begin
      case ProcNo of
        1: begin
          Ok := Pop <> 0; Value := PopText; Dest := Addr(Pop);
          Host.Walk(Tree,Value,Ok);
          { Installed ls traverses its prepended list backwards. }
          Tree.ForwardNames := Modules[0].Name='ls';
          Mem[Dest] := 1;
        end;
        5: begin Pop; Push(Ord(Host.NextDir(Tree))) end;
        6: begin Pop; Dir := Host.Directory(Tree); Push(1) end;
        7: begin
          Last := Pop; Dest := Pop; Pop;
          Host.DirPath(Tree,Value); PutText(Dest,Last,Value);
        end;
        9: begin
          W := Addr(Pop); Last := Pop; Dest := Pop; Pop;
          Ok := Host.NextEntry(Tree,Value,Mode);
          if Ok then begin PutText(Dest,Last,Value); Mem[W] := Integer(Mode) end;
          Push(Ord(Ok));
        end;
        12,13: begin
          Last:=Pop; Dest:=Pop; Pop;
          if ProcNo=12 then Value:=JoinPath(Tree.Path,Tree.EntryName)
          else Value:=Tree.EntryName;
          PutText(Dest,Last,Value)
        end;
        14: begin W:=Addr(Pop); Pop; Mem[W]:=Integer(Tree.EntryMode) end;
        16: begin Pop; Host.FinishWalk(Tree) end;
      end;
      WalkError := Host.Error;
    end
    else if (Name='BIO') and (ProcNo in [1,3,4,8,16,18,22,24,26,34,35,46,55,60..63]) then GuestBIO(ProcNo)
    else if (Name='Users') and (ProcNo in [1..10]) then UsersCall(ProcNo)
    else Trap(SysUtils.Format('unsupported call %s.%d',[Name,ProcNo]));
  end;
