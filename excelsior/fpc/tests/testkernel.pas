program TestKernel;
{$mode objfpc}{$H+}
uses cthreads, SysUtils, ExKronos, ExKernel, ExSignals, ExSpin;

var
  K: TExKernel;
  Gate: array[0..1] of TExSignal;
  Halted, S: TExSignal;
  M: TExMutex;
  Trace: string;
  Rows, Freed: Integer;
  Reference: array[0..13] of Integer;
  Addresses: array[0..1] of PtrUInt;

procedure Check(B: Boolean; const Msg: string);
begin
  if not B then raise Exception.Create(Msg);
end;

procedure Compare(Value: Integer);
var Expected: Integer;
begin
  Expected := Reference[Rows];
  Check(Expected=Value, 'Reference mismatch: '+IntToStr(Value)+' vs '+IntToStr(Expected));
  Inc(Rows);
end;

procedure PingPong(Scheduler: TExKernel; Id: Cardinal);
var I, Value: Integer;
begin
  Value := (Id+1)*100;
  Addresses[Id] := PtrUInt(@Value);
  for I := 1 to 6 do
  begin
    Gate[Id].Wait;
    Inc(Value);
    Compare(Value);
    Gate[1-Id].Send;
  end;
end;

procedure MainTask(Scheduler: TExKernel; Arg: Cardinal);
begin
  Scheduler.Spawn(@PingPong, 0, Halted);
  Scheduler.Spawn(@PingPong, 1, Halted);
  Gate[0].Send;
  Halted.Wait;
  Halted.Wait;
  Compare(Gate[1].WaitDel(2));
  Compare(Gate[0].WaitDel(2));
end;

procedure RoundRobin(Scheduler: TExKernel; Arg: Cardinal);
var I: Integer;
    Saved: string;
begin
  Saved := StringOfChar(Chr(Arg), 80);
  for I := 1 to 3 do
  begin
    Trace += Saved[I];
    Scheduler.Delay(0);
    Check(Saved[I] = Chr(Arg), 'Lost local variable');
  end;
end;

procedure Timed(Scheduler: TExKernel; Arg: Cardinal);
begin
  if S.WaitDel(5) = WaitOK then Trace += Chr(Arg) else Trace += '!';
end;

procedure Sender(Scheduler: TExKernel; Arg: Cardinal);
begin
  Scheduler.Delay(2);
  S.Send;
  Trace += 's';
  Scheduler.Delay(1);
  S.Broadcast;
end;

procedure LockOwner(Scheduler: TExKernel; Arg: Cardinal);
begin
  M.Acquire;
  M.Acquire;
  M.Release;
  Trace += '1';
  Scheduler.Delay(3);
  if Arg <> 0 then raise Exception.Create('owner failed');
  M.Release;
  Trace += '2';
end;

procedure LockWaiter(Scheduler: TExKernel; Arg: Cardinal);
begin
  Check(not M.AcquireDel(0), 'Try-lock stolen');
  Check(not M.AcquireDel(1), 'Timed lock stolen');
  Trace += 't';
  M.Acquire;
  Trace += '3';
  M.Release;
end;

procedure Parked(Scheduler: TExKernel; Arg: Cardinal);
begin
  try
    S.Wait;
  finally
    Inc(Freed);
  end;
end;

procedure Stress(Scheduler: TExKernel; Arg: Cardinal);
var I: Integer;
    V: Int64;
begin
  V := Arg;
  for I := 1 to 100 do
  begin
    Inc(V, I);
    Scheduler.Delay(0);
  end;
  Check(V = Arg+5050, 'Lost stack state');
end;

procedure WaitForTick(Scheduler: TExKernel; Arg: Cardinal);
begin
  Scheduler.Delay(1);
  Trace += 'w';
end;

procedure Compute(Scheduler: TExKernel; Arg: Cardinal);
begin
  Trace += 'a';
  Scheduler.Advance(1);
  Trace += 'b';
end;

procedure ProtectedTask(Scheduler: TExKernel; Arg: Cardinal);
begin
  Trace += 'a';
  if Arg = 0 then
  begin
    Scheduler.DisableSwitch;
    Scheduler.DisableSwitch;
    Scheduler.Advance(1);
    Scheduler.EnableSwitch;
    Trace += 'b';
    Scheduler.EnableSwitch;
  end
  else begin
    Scheduler.SetPriority(-1);
    Scheduler.Advance(1);
    Trace += 'b';
    Scheduler.SetPriority(0);
  end;
  Trace += 'c';
end;

procedure UrgentSend(Scheduler: TExKernel; Arg: Cardinal);
begin
  S.Send;
  Trace += 's';
end;

procedure Mark(Scheduler: TExKernel; Arg: Cardinal);
begin
  Trace += 'm';
end;

var Flag: LongInt;

procedure TimerTask(Scheduler: TExKernel; Arg: Cardinal);
begin
  Scheduler.Delay(2);
  Flag := 1;
end;

procedure SpinTask(Scheduler: TExKernel; Arg: Cardinal);
begin
  Check(ExSpin.Compute(Flag)>0, 'Generated loop did not yield to timer');
end;

procedure SelectSignal(Scheduler: TExKernel; Arg: Cardinal);
begin
  Check(Alts(K,100,[Gate[0],nil,Gate[1],Gate[1]])=2,'selected index');
  Check(Alt(K,0,[nil,Gate[0]])=Gate[0],'pending signal');
  Check(Alt(K,21,Gate)=nil,'timeout');
  Check(Alts(K,0,[nil])=-1,'empty selection');
  Check(K.Timer=2,'rounded deadline');
end;

procedure Notify(Scheduler: TExKernel; Arg: Cardinal);
begin
  Check(Awaited(Gate[0]) and (Gate[1].Waiting=1),'registration');
  try
    K.RemoveSignal(Gate[0]);
    Halt(5);
  except
    on EKernelError do ;
  end;
  Gate[1].Broadcast;
  Check(not Awaited(Gate[0]) and not Awaited(Gate[1]),'detach');
  Gate[0].Send(2);
end;

var I: Integer;
begin
  K := TExKernel.Create;
  try
    try
      K.NewSignal(-1);
      Halt(6);
    except
      on EKernelError do ;
    end;
    for I := 0 to 1 do Gate[I] := K.NewSignal;
    K.Spawn(@SelectSignal);
    K.Spawn(@Notify);
    K.Step;
    K.Step;
    Gate[0].Clear;
    Gate[0].Send;
    K.Run;
    for I := 0 to 1 do K.RemoveSignal(Gate[I]);
    M := K.NewMutex;
    K.RemoveMutex(M);
  finally
    K.Free;
  end;
  for I := Low(Reference) to High(Reference) do ReadLn(Reference[I]);
  K := TExKernel.Create;
  try
    Halted := K.NewSignal;
    Gate[0] := K.NewSignal;
    Gate[1] := K.NewSignal;
    K.Spawn(@MainTask);
    K.Run;
    Check((Rows=14) and Eof(Input) and (K.Timer=2), 'Guest trace or timeout');
    Check((Addresses[0] <> Addresses[1]) and (K.LiveCount=0), 'Stack isolation');
    WriteLn('VM scheduler trace: 14/14 OK');

    Trace := '';
    for I := 65 to 67 do K.Spawn(@RoundRobin,I);
    K.Run;
    Check(Trace='ABCABCABC', 'Round robin: '+Trace);
    Trace := '';
    S := K.NewSignal;
    for I := 65 to 67 do K.Spawn(@Timed,I);
    K.Spawn(@Sender);
    K.Run;
    Check((Trace='sABC') and (K.Timer=5) and (S.Pending=0), 'Stale deadline: '+Trace);
    Trace := '';
    K.Spawn(@Timed,65);
    K.Run;
    S.Send(2);
    Check((Trace='!') and (S.Waiting=0) and (S.Pending=2), 'Stale waiter');
    Trace := '';
    K.Spawn(@WaitForTick);
    K.Spawn(@Compute);
    K.Run;
    Check(Trace='awb', 'Explicit clock tick');

    for I := 0 to 1 do
    begin
      Trace := '';
      K.Spawn(@WaitForTick);
      K.Spawn(@ProtectedTask,I);
      K.Run;
      Check(Trace='abwc', 'Premature timer rotation: '+Trace);
    end;
    Trace := '';
    S := K.NewSignal(0,True);
    K.Spawn(@Timed,65);
    K.Spawn(@UrgentSend);
    K.Spawn(@Mark);
    K.Run;
    Check(Trace='sAm', 'Urgent signal order');
    M := K.NewMutex;
    Trace := '';
    K.Spawn(@LockOwner);
    K.Spawn(@LockWaiter);
    K.Run;
    Check(Trace='1t23','Recursive mutex: '+Trace);
    Trace := '';
    K.Spawn(@LockOwner,1,Halted);
    K.Spawn(@LockWaiter);
    try
      K.Run;
      Check(False, 'Missing worker failure');
    except
      on E:EProcessFailed do Check(Pos('owner failed',E.Message)>0, 'Wrong failure');
    end;
    K.Run;
    Check((Trace='1t3') and (Halted.Pending=1), 'Owner cleanup: '+Trace);

    S := K.NewSignal;
    K.Spawn(@Parked);
    try
      K.Run;
      Check(False, 'Deadlock undetected');
    except
      on EDeadlock do Check(S.Waiting=1, 'Missing waiter');
    end;
    S.Send;
    K.Run;
    Check(Freed=1, 'Restart after deadlock');
    WriteLn('Queues, delays, signals, mutexes, failure recovery OK');

    for I := 1 to 50 do
    begin
      K.Spawn(@Stress, I);
      K.Spawn(@Stress, I+1);
      K.Run;
      Check(K.LiveCount=0, 'Unreleased process');
    end;
    WriteLn('100 processes, 10000 voluntary yields OK');
    K.Spawn(@Parked);
    Check(K.Step, 'Park for shutdown');
  finally
    K.Free;
  end;
  Check(Freed=2, 'Shutdown did not unwind stack');
  WriteLn('Shutdown cleanup OK');
  K := TExKernel.Create(clockHost);
  try
    Flag := 0;
    K.Spawn(@TimerTask);
    K.Spawn(@SpinTask);
    K.Run;
    Check((Flag=1) and (K.Timer>=2), 'Missing host ticks');
    Flag := 0;
    K.Spawn(@TimerTask);
    K.Run;
    Check(Flag=1, 'Idle timer');
    WriteLn('Host clock and generated loop checkpoints OK');
  finally
    K.Free;
  end;
end.
