  { MX keeps the leading arguments of long calls directly below the frame.
    A service call has no frame, so its boundary is S instead of L. }
  procedure TimeCall(N,Frame: Integer);
  var V,FromUnit,ToUnit,K: Integer;
      Date: array[0..5] of Integer;
      Night: Boolean;
      Text: RawByteString;
  begin
    case N of
      1: Push(ExTime.Time(Task.Kernel));
      2: ExTime.SetTime(Task.Kernel,Pop);
      3: Push(ExTime.Zone(Task.Kernel));
      4: ExTime.SetZone(Task.Kernel,Pop);
      5: Push(ExTime.SysTime(Task.Kernel,TimeUnitOf(Pop)));
      6: begin
        ToUnit := Pop; V := Pop; FromUnit := Pop;
        Push(ExTime.Eval(TimeUnitOf(FromUnit),V,TimeUnitOf(ToUnit)));
      end;
      7: begin ToUnit := Pop; ExTime.Delay(Task.Kernel,Pop,TimeUnitOf(ToUnit)) end;
      8: begin
        for K := 5 downto 1 do Date[K] := Pop;
        Push(ExTime.PackTime(Mem[Addr(Frame-1)],Date[1],Date[2],Date[3],Date[4],Date[5]));
      end;
      9: begin
        ExTime.Unpack(Mem[Addr(Frame-2)],Date[0],Date[1],Date[2],Date[3],Date[4],Date[5]);
        for K := 5 downto 1 do Mem[Addr(Pop)] := Date[K];
        Mem[Addr(Mem[Addr(Frame-1)])] := Date[0];
      end;
      10: Push(ExTime.Day(Pop));
      11: begin
        Night := Pop<>0; Text := PopText;
        ExTime.ScanDateAt(Mem[Addr(Pop)],Text,Night,ExTime.Time(Task.Kernel));
      end;
    else Trap('Time procedure') end;
  end;

  procedure SignalCall(N: Integer);
  var Dest,Done,Index,Count,Delay,W,K: Integer;
      Group: array of TExSignal;
      Sig: TExSignal;
      Lock: TExMutex;
    function SignalAt(Id: Integer): TExSignal;
    begin
      if (Id<=0) or (Id>Length(SignalTable)) or (SignalTable[Id-1]=nil) then
        Trap('invalid signal');
      Result := SignalTable[Id-1];
    end;
    function MutexAt(Id: Integer): TExMutex;
    begin
      if (Id>=0) or (Id< -Length(MutexTable)) or (MutexTable[-Id-1]=nil) then
        Trap('invalid mutex');
      Result := MutexTable[-Id-1];
    end;
  begin
    { Positive and negative task-local handles keep signals and mutexes disjoint.
      Never reuse a removed handle within the same execution. }
    case N of
      1: begin
        Done := Addr(Pop); Count := Pop; Dest := Addr(Pop);
        if Count<0 then Trap('negative signal count');
        if Length(SignalTable)>=Length(Mem) then begin
          Mem[Done] := 0; Mem[Dest] := GuestNil; Exit
        end;
        SetLength(SignalTable,Length(SignalTable)+1);
        SignalTable[High(SignalTable)] := Task.Kernel.NewSignal(Count);
        Mem[Done] := 1; Mem[Dest] := Length(SignalTable);
      end;
      2: begin
        Dest := Addr(Pop); Index := Mem[Dest];
        SignalAt(Index);
        Task.Kernel.RemoveSignal(SignalTable[Index-1]);
        Mem[Dest] := GuestNil;
      end;
      3: SignalAt(Pop).Send;
      4: SignalAt(Pop).Wait;
      5: SignalAt(Pop).Clear;
      6: SignalAt(Pop).Broadcast;
      7: begin Count := Pop; SignalAt(Pop).Send(Count) end;
      8: begin
        Sig := SignalAt(Pop); Delay := Pop; Dest := Addr(Pop);
        Mem[Dest] := ExSignals.DelayWait(Sig,Delay);
      end;
      9,10: begin
        Count := Pop; W := Pop; Delay := Pop; Dest := Addr(Pop);
        if (Count< -1) or (Count>=Length(Mem)) then Trap('signal group');
        SetLength(Group,Count+1);
        for K := 0 to Count do Group[K] := SignalAt(Mem[Addr(Int64(W)+K)]);
        Index := ExSignals.Alts(Task.Kernel,Delay,Group);
        if N=10 then Mem[Dest] := Index
        else if Index<0 then Mem[Dest] := GuestNil
        else Mem[Dest] := Mem[Addr(Int64(W)+Index)];
      end;
      11: Push(Ord(ExSignals.Awaited(SignalAt(Pop))));
      12: Push(SignalAt(Pop).Pending);
      13: begin
        Done := Addr(Pop); Dest := Addr(Pop);
        if Length(MutexTable)>=Length(Mem) then begin
          Mem[Done] := 0; Mem[Dest] := GuestNil; Exit
        end;
        SetLength(MutexTable,Length(MutexTable)+1);
        MutexTable[High(MutexTable)] := Task.Kernel.NewMutex;
        Mem[Done] := 1; Mem[Dest] := -Length(MutexTable);
      end;
      14: begin
        Dest := Addr(Pop); Index := Mem[Dest];
        MutexAt(Index);
        Task.Kernel.RemoveMutex(MutexTable[-Index-1]);
        Mem[Dest] := GuestNil;
      end;
      15: MutexAt(Pop).Acquire;
      16: begin
        Done := Addr(Pop); Delay := Pop; Lock := MutexAt(Pop);
        Mem[Done] := Ord(ExSignals.DelayAcquire(Lock,Delay));
      end;
      17: MutexAt(Pop).Release;
    else Trap('Signals procedure') end;
  end;

  procedure ArgsCall(N,Frame: Integer);
  var Dest,K: Integer;
      Value,Separators,Prefixes,Line: string;
      Esc,OK: Boolean;
  begin
    case N of
      1: Task.Args.DelWord(Pop);
      2: begin K := Pop; Task.Args.PackWords(Pop,K) end;
      3: begin K := Pop; Push(Ord(Task.Args.Flag(AnsiChar(Pop),AnsiChar(K)))) end;
      4: begin
        Dest := Pop;
        OK := Task.Args.Value(PopText,Value);
        if OK then PutString(Dest,EncodePath(Value));
        Push(Ord(OK));
      end;
      5: begin
        Dest := Addr(Pop);
        Push(Ord(Task.Args.Number(PopText,Mem[Dest])));
      end;
      6: Task.Args.Dispose;
      7: begin
        Separators := DecodePath(PopText); Prefixes := DecodePath(PopText); Esc := Pop<>0;
        K := Mem[Addr(Frame-4)];
        if (K< -1) or (K>1048576) then Trap('argument length');
        if K<0 then Line := ''
        else Line := DecodePath(TextAt(Mem[Addr(Frame-3)],K+1));
        Task.Args.ScanString(Line,Mem[Addr(Frame-2)]<>0,Mem[Addr(Frame-1)]<>0,
                             Esc,Prefixes,Separators);
      end;
    else Trap('tskArgs procedure') end;
    if N in [1,2,6,7] then Words := 0;
  end;

  procedure UserCodeCall(N: Integer);
  var UserAddr,GroupAddr,PrivAddr,Uid,Gid,Code: Integer;
      Privileged: Boolean;
  begin
    case N of
      7: begin
        Privileged := Pop<>0; Gid := Pop; Uid := Pop;
        Push(PackUser(Uid,Gid,Privileged));
      end;
      8: begin
        PrivAddr := Addr(Pop); GroupAddr := Addr(Pop); UserAddr := Addr(Pop); Code := Pop;
        UnpackUser(Word(Code),Uid,Gid,Privileged);
        Mem[UserAddr] := Uid; Mem[GroupAddr] := Gid; Mem[PrivAddr] := Ord(Privileged);
      end;
      9: Push(Task.Files.User);
      10: Push(Ord(SuperUser(Word(Pop))));
    else Trap('Users code procedure') end;
  end;
