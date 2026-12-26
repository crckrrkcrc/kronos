  { Offsets are word indices in osKernel.d, never native pointers.
    A task owns its descriptors and all wait objects for one execution. }
  procedure HostedKernel;
  const TaskWords=38; ProcessWords=18;
  var N,P,Q,Count,Flags,Index,Token,Owner,Entry,Delay: Integer;
      Sig: TExSignal;
      Lock: TExMutex;
      Acquired: Boolean;
      Id,Done: ICell;

    function Worker(Descriptor: Integer): Integer;
    begin
      for Result:=0 to High(KernelWorkers) do
        if (Descriptor>0) and (KernelWorkers[Result].Descriptor=Descriptor) then Exit;
      Trap('unknown kernel process');
      Result:=-1
    end;

    procedure MakeWorker;
    var H: Integer;
    begin
      Count:=Pop; Token:=Pop; Q:=Addr(Pop);
      Mem[Q]:=GuestNil;
      Owner:=(Token and $FFFFFF)-1;
      Entry:=Cardinal(Token) shr 24;
      if (Count<0) or (Owner<0) or (Owner>=Length(Modules)) or
         (Globals[Owner]=0) or (Entry>=Modules[Owner].Procs) then begin
        Push(K_bad_parm); Exit
      end;
      if Count>Length(Mem)-56 then begin Push(K_no_memory); Exit end;
      P:=ThreadArea.Obtain(Heap,MainStack,Count+56,0);
      if P=0 then begin Push(K_no_memory); Exit end;
      FillDWord(Mem[P],Count+56,0);
      H:=P+ProcessWords+6;
      FillDWord(Mem[P],ProcessWords,GuestNil);
      Mem[P+1]:=H; Mem[P+2]:=0; Mem[P+3]:=0; Mem[P+4]:=0;
      Mem[P+5]:=Mem[KernelProcess+5]; Mem[P+14]:=KernelTask;
      Mem[P+12]:=P; Mem[P+13]:=Count+55;
      Mem[H+1]:=H+9; Mem[H+4]:=H+14; Mem[H+5]:=P+Count+55;
      Mem[H]:=Globals[Owner]; Mem[H+2]:=WordAt(Modules[Owner].Data,
        SizeOf(T_code_rec) div 4+Modules[Owner].Pool+Entry);
      Mem[H+3]:=Mask; Mem[H+8]:=P;
      Index:=Length(KernelWorkers); SetLength(KernelWorkers,Index+1);
      KernelWorkers[Index].Descriptor:=P; KernelWorkers[Index].Token:=Token;
      KernelWorkers[Index].Size:=Count;
      Mem[Q]:=P;
      if HostedTrace then begin WriteLn(StdErr,'[boot] osKernel create ',P,' ',Modules[Owner].Name,' entry ',Entry); Flush(StdErr) end;
      Push(K_ok)
    end;

    function RecordAt(Last: Integer): Integer;
    begin
      Result:=Addr(Pop);
      Addr(Int64(Result)+Last)
    end;

    procedure Guard(Delta: Integer);
    begin
      { The original guard counts deferred aborts. It does not turn off
        scheduling and an unmatched unlock leaves the count at zero. }
      if (Delta>0) or (Mem[KernelProcess+4]>0) then Inc(Mem[KernelProcess+4],Delta)
    end;

    function CreateArea: Integer;
    var I: Integer;
    begin
      Result:=Allocate(1);
      I:=Length(KernelAreas);
      SetLength(KernelAreas,I+1);
      KernelAreas[I].Handle:=Result;
      KernelAreas[I].Space.Init;
      Mem[Result]:=$5241
    end;

    procedure AreaCall(var Space: TGuestHeap);
    begin
      if N=30 then begin
        Mem[P]:=Space.Reserved;
        Mem[Count]:=Space.Reserved-Space.Used
      end else begin
        Push(P); Push(Count);
        if ResizeGuest(Space,N-27,False)<>K_ok then begin
          if N=28 then Mem[P]:=GuestNil else Trap('invalid kernel deallocation')
        end
      end
    end;

    procedure NewProcess;
    begin
      Q:=Addr(Pop); Count:=Pop; P:=Pop; Token:=Pop;
      if (P=GuestNil) or (Count<=30) then begin Mem[Q]:=GuestNil; Exit end;
      Addr(P); Addr(Int64(P)+Count-1);
      Owner:=(Token and $FFFFFF)-1;
      Entry:=Cardinal(Token) shr 24;
      if (Owner<0) or (Owner>=Length(Modules)) or (Globals[Owner]=0) or
         (Entry>=Modules[Owner].Procs) then Trap('invalid process entry');
      { HW_descriptor followed by the initial frame and empty expression stack. }
      Mem[P]:=Globals[Owner];
      Mem[P+1]:=P+9;
      Mem[P+2]:=WordAt(Modules[Owner].Data,SizeOf(T_code_rec) div 4+Modules[Owner].Pool+Entry);
      Mem[P+3]:=Mask; Mem[P+4]:=P+14; Mem[P+5]:=P+Count-1;
      Mem[P+6]:=0; Mem[P+7]:=GuestNil; Mem[P+8]:=KernelProcess;
      Mem[P+9]:=Owner; Mem[P+10]:=0; Mem[P+11]:=0; Mem[P+12]:=Mask;
      Mem[P+13]:=0;
      Mem[Q]:=P
    end;

  begin
    N:=NativeEntry;
    case N of
      0: begin
        KernelTask:=Allocate(TaskWords);
        KernelProcess:=Allocate(ProcessWords);
        FillDWord(Mem[KernelTask],TaskWords,GuestNil);
        FillDWord(Mem[KernelProcess],ProcessWords,GuestNil);
        Mem[KernelTask+2]:=Task.Id;
        Mem[KernelTask+3]:=Task.Files.User;
        KernelArea:=Allocate(1); Mem[KernelArea]:=$5241;
        Mem[KernelTask+11]:=KernelArea;
        Mem[KernelTask+13]:=KernelProcess;
        Mem[KernelTask+14]:=KernelProcess;
        Mem[KernelProcess+1]:=ProcessBase;
        Mem[KernelProcess+2]:=1;
        Mem[KernelProcess+3]:=0; Mem[KernelProcess+4]:=0;
        Mem[KernelProcess+5]:=Task.Kernel.Current.Prio;
        Mem[KernelProcess+14]:=KernelTask;
        Mem[Global(3)]:=1310;
        Mem[Global(4)]:=LongInt(Task.Kernel.Timer);
        Mem[Global(5)]:=TickMilliseconds;
        Mem[Global(6)]:=ExTime.Time(Task.Kernel);
        Mem[Global(7)]:=ExTime.Zone(Task.Kernel);
        Mem[Global(8)]:=GuestNil;
        Mem[Global(9)]:=CreateArea; Mem[Global(14)]:=GuestNil;
        Push(0)
      end;
      1: Push(KernelProcess);
      2: begin
        P:=Pop; Index:=Worker(P);
        if KernelWorkers[Index].Thread=0 then begin
          Id:=Num(0); Done:=Num(0);
          ImportsAPI.Call('Threads.xfork',[Id,BoundCallback(@KernelCallback,Index),
            Num(KernelWorkers[Index].Size),Num(0),Done,Num(KernelWorkers[Index].Size)]);
          if Done.V.N=0 then Trap('kernel worker allocation');
          KernelWorkers[Index].Thread:=Id.V.N;
          Mem[P+2]:=1;
          Task.Kernel.Delay(0)
        end
      end;
      3,4: begin
        Pop; P:=Pop; Index:=Worker(P);
        if (KernelWorkers[Index].Thread<>0) and (Mem[P+2]<>5) then
          ImportsAPI.Call('Threads.abort',[Num(KernelWorkers[Index].Thread),Num(Ord(N=3))]);
        Mem[P+2]:=5
      end;
      5: begin
        Count:=Pop; P:=Pop;
        if P<>KernelProcess then Trap('foreign process priority');
        Mem[P+5]:=Count; Task.Kernel.SetPriority(Count)
      end;
      6: Guard(1);
      7: Guard(-1);
      8: Task.Kernel.Delay(Pop);
      9: begin
        Delay:=Pop; P:=Pop;
        if P=KernelProcess then begin
          Mem[P+2]:=2;
          try Task.Kernel.SuspendThread(Task.Kernel.Current,Delay)
          finally Mem[P+2]:=1 end
        end else begin
          Index:=Worker(P);
          ImportsAPI.Call('Threads.suspend',[Num(KernelWorkers[Index].Thread),
            Num(Int64(Delay)*TickMilliseconds)])
        end
      end;
      10: begin
        P:=Pop; Index:=Worker(P);
        ImportsAPI.Call('Threads.resume',[Num(KernelWorkers[Index].Thread)])
      end;
      11: begin
        Count:=Pop; Flags:=Pop; P:=RecordAt(3);
        if Count<0 then Count:=0;
        if Length(SignalTable)>=Length(Mem) then Trap('signal limit');
        SetLength(SignalTable,Length(SignalTable)+1);
        SignalTable[High(SignalTable)]:=Task.Kernel.NewSignal(Count,Flags and 4<>0);
        Mem[P]:=Length(SignalTable); Mem[P+1]:=GuestNil;
        Mem[P+2]:=Count; Mem[P+3]:=Flags
      end;
      12..16: begin
        if N=13 then Count:=Pop;
        P:=RecordAt(3); Index:=Mem[P];
        if (Index<1) or (Index>Length(SignalTable)) then Trap('invalid kernel signal');
        Sig:=SignalTable[Index-1];
        if Sig=nil then Trap('removed kernel signal');
        case N of
          12: begin Sig.Send; if Mem[P+3] and 1<>0 then Guard(-1) end;
          13: if Count>0 then Sig.Send(Count);
          14: Sig.Broadcast;
          15,16: begin
            if N=16 then Delay:=Pop else Delay:=0;
            { In offline mode the first foreground wait is for input.
              End at the next empty receive, after transmit completion. }
            if ArcDelivered and (N=15) and (ThreadLimit=0) then begin
              if ArcWait=0 then ArcWait:=P;
              if (ArcWait=P) and (Sig.Pending=0) then begin
                if not ArcReplied then Trap('arc0 request produced no reply');
                Finished:=True; Exit
              end
            end;
            if HostedTrace and (ThreadLimit<>0) then
              begin WriteLn(StdErr,'[boot] osKernel wait ',KernelProcess); Flush(StdErr) end;
            { netKernel.clock tests the queue for a parked timer worker. }
            if Sig.Pending=0 then Mem[P+1]:=KernelProcess;
            try Q:=Sig.WaitDel(Delay)
            finally
              if Sig.Waiting=0 then Mem[P+1]:=GuestNil
            end;
            if (Q=WaitOK) and (Mem[P+3] and 1<>0) then Guard(1);
            if N=16 then Push(Q)
          end
        end;
        Mem[P+2]:=Sig.Pending
      end;
      18: begin
        P:=RecordAt(4);
        if Length(MutexTable)>=Length(Mem) then Trap('mutex limit');
        SetLength(MutexTable,Length(MutexTable)+1);
        MutexTable[High(MutexTable)]:=Task.Kernel.NewMutex;
        Mem[P]:=-Length(MutexTable); Mem[P+1]:=GuestNil;
        Mem[P+2]:=0; Mem[P+3]:=GuestNil; Mem[P+4]:=GuestNil
      end;
      19..21: begin
        P:=RecordAt(4); Index:=Mem[P];
        if (Index>=0) or (Index< -Length(MutexTable)) then Trap('invalid kernel mutex');
        Lock:=MutexTable[-Index-1];
        if Lock=nil then Trap('removed kernel mutex');
        if N=20 then begin
          Lock.Release; Dec(Mem[P+2]);
          if Mem[P+2]=0 then Mem[P+1]:=GuestNil
        end else begin
          if N=21 then begin
            Delay:=Pop; Acquired:=Lock.AcquireDel(Delay); Push(Ord(Acquired))
          end else begin Lock.Acquire; Acquired:=True end;
          if Acquired then begin Inc(Mem[P+2]); Mem[P+1]:=KernelProcess end
        end
      end;
      22: begin
        Token:=Pop;
        if Length(KernelActions)>=64 then Push(K_no_memory)
        else begin
          SetLength(KernelActions,Length(KernelActions)+1);
          KernelActions[High(KernelActions)]:=Token;
          KernelTick:=Task.Kernel.Timer; Push(K_ok)
        end
      end;
      23: begin
        Token:=Pop;
        for Index:=High(KernelActions) downto 0 do
          if KernelActions[Index]=Token then System.Delete(KernelActions,Index,1)
      end;
      24: NewProcess;
      26: begin
        P:=Addr(Pop); Mem[P]:=CreateArea; Push(1)
      end;
      27: begin
        P:=Addr(Pop);
        for Index:=1 to High(KernelAreas) do
          if KernelAreas[Index].Handle=Mem[P] then begin
            KernelAreas[Index].Space.Init;
            KernelAreas[Index].Handle:=0;
            Mem[P]:=GuestNil;
            Break
          end
      end;
      28..30: begin
        Count:=Pop; P:=Addr(Pop); Q:=Pop;
        if N=30 then Addr(Count);
        if Q=KernelArea then AreaCall(TaskArea)
        else begin
          Index:=High(KernelAreas);
          while (Index>=0) and (KernelAreas[Index].Handle<>Q) do Dec(Index);
          if (Q=0) or (Index<0) then Trap('foreign kernel area');
          AreaCall(KernelAreas[Index].Space)
        end
      end;
      33: Push(KernelTask);
      40: begin
        Token:=Pop;
        if Pop<>KernelTask then Push(K_bad_parm)
        else begin
          if Length(Finals)>=Length(Mem) then Trap('finalizer count');
          SetLength(Finals,Length(Finals)+1); Finals[High(Finals)]:=Token; Push(K_ok)
        end
      end;
      41: MakeWorker;
      42: begin
        Q:=Addr(Pop); P:=Mem[Q]; Index:=Worker(P);
        Done:=Num(1);
        if KernelWorkers[Index].Thread<>0 then
          ImportsAPI.Call('Threads.rem_thread',[Num(KernelWorkers[Index].Thread),Done]);
        if Done.V.N=0 then Push(K_busy)
        else begin ThreadArea.Release(P); KernelWorkers[Index].Descriptor:=0; Mem[Q]:=GuestNil; Push(K_ok) end
      end;
      50: Mem[Global(14)]:=Pop;
      51: Mem[Global(14)]:=GuestNil;
      52: begin
        { The hosted process has no boot ROM parameter list. }
        P:=RecordAt(1); Addr(Pop);
        Mem[P]:=GuestNil; Mem[P+1]:=-1; Push(0)
      end;
    else Trap('unsupported hosted osKernel entry '+IntToStr(N)) end;
    ReturnFrame
  end;

  procedure RunKernelActions;
  var Actions: array of Integer;
      Token: Integer;
  begin
    KernelTick:=Task.Kernel.Timer;
    Mem[Globals[KernelIndex]+4]:=LongInt(KernelTick);
    Actions:=System.Copy(KernelActions);
    for Token in Actions do begin
      GuestCallback(Token,0,0);
      if Finished then Break
    end
  end;
