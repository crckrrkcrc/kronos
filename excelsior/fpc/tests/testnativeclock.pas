program TestNativeClock;
{$mode objfpc}{$H+}{$C+}
uses cthreads, BaseUnix, ExKronos, ExKernel, osKernel, osLoader;

type
  TSession = class
    procedure start;
  end;

var
  kernel: TKernel;
  loader: TLoader;
  host: TExKernel;
  gate,done,other: TExSignal;
  history: string;
  guardLock: TExMutex;
  key: IInterface;
  session: TSession;
  task: task_ptr;
  initial: Integer;

procedure worker(k: TExKernel; ticks: TExWord);
begin
  k.Delay(ticks);
  if ticks=2 then begin
    history := history+'A';
    gate.Send;
  end else history := history+'B';
end;

procedure owner(k: TExKernel; arg: TExWord);
begin
  guardLock.Acquire;
  guardLock.Acquire;
  Assert(kernel.active.mutex^.cou=2);
  Assert(k.AcquireKey(key,7,0));
  Assert(k.AcquireKey(key,7,0));
  other.Send;
  k.Delay(4);
  { Both recursive locks must pass to the waiters on exit. }
end;

procedure keyWaiter(k: TExKernel; arg: TExWord);
begin
  other.Send;
  Assert(k.AcquireKey(key,7,10));
  Assert((kernel.timer=35) and (kernel.active.mutex^.cou=1));
  Assert(k.ReleaseKey(key,7));
  history := history+'K';
end;

procedure priorityWorker(k: TExKernel; arg: TExWord);
begin
  if arg=0 then history += 'N'
  else begin
    k.SetPriority(-1);
    gate.Wait;
    history += 'P';
  end;
end;

procedure shell(k: TExKernel; arg: TExWord);
var pipeFD: TFilDes; value: Byte;
begin
  gate := k.NewSignal;
  done := k.NewSignal;
  k.Spawn(@worker,6,done);
  k.Spawn(@worker,2,done);
  other := k.NewSignal;
  Assert(k.AltWait(20,[nil,other,gate])=2);
  Assert((gate.Waiting=0) and (other.Waiting=0));
  other.Send(2);
  Assert(k.AltWait(1,[gate,other])=1);
  Assert(other.Pending=1);
  other.Clear;
  Assert(other.Pending=0);
  Assert((kernel.timer=2) and (history='A'));
  Assert(gate.WaitDel(1)=WaitTimeout);
  Assert((kernel.timer=3) and (gate.Waiting=0));
  done.Wait;
  done.Wait;
  Assert((history='AB') and (kernel.timer=6));
  { Cross the cancelled deadline. No stale wakeup may shorten this delay. }
  k.Delay(17);
  Assert((kernel.timer=23) and (k.Timer=23));
  Assert(k.AltWait(2,[gate,other])=WaitTimeout);
  Assert((gate.Waiting=0) and (other.Waiting=0) and (kernel.timer=25));
  Assert(fpPipe(pipeFD)=0);
  try
    value := 42;
    Assert(fpWrite(pipeFD[1],value,1)=1);
    Assert(k.WaitIODel(pipeFD[0],ioReadable,5,gate)=WaitOK);
    Assert((kernel.timer=25) and (gate.Waiting=0));
    Assert(fpRead(pipeFD[0],value,1)=1);
    Assert(k.WaitIODel(pipeFD[0],ioReadable,2,gate)=WaitTimeout);
    Assert((kernel.timer=27) and (gate.Waiting=0));
    gate.Send;
    Assert(gate.Pending=1);
    k.Delay(4);
    Assert(kernel.timer=31);
  finally fpClose(pipeFD[0]); fpClose(pipeFD[1]) end;
  key := TInterfacedObject.Create;
  guardLock := k.NewMutex;
  k.Spawn(@owner,0,done);
  Assert(other.WaitDel(10)=WaitOK);
  k.Spawn(@keyWaiter,0,done);
  Assert(other.WaitDel(10)=WaitOK);
  Assert(not guardLock.AcquireDel(0));
  Assert(not guardLock.AcquireDel(2));
  Assert((kernel.timer=33) and (guardLock.Waiting=0));
  Assert(not k.AcquireKey(key,7,0));
  Assert(guardLock.AcquireDel(8));
  Assert((kernel.timer=35) and (kernel.active.mutex^.cou=1));
  done.Wait;
  done.Wait;
  Assert(history='ABK');
  Assert(k.AcquireKey(key,7,0));
  Assert(k.AcquireKey(key,8,0));
  Assert(not k.ReleaseKey(key,7));
  Assert(k.ReleaseKey(key,8));
  Assert(k.ReleaseKey(key,7));
  guardLock.Release;
  Assert(kernel.active.mutex=nil);
  k.RemoveMutex(guardLock);
  key := nil;
  gate.Clear;
  k.Spawn(@priorityWorker,1,done);
  k.Delay(0);
  Assert(gate.Waiting=1);
  k.Spawn(@priorityWorker,0,done);
  gate.Send;
  done.Wait; done.Wait;
  history += 'C';
end;

procedure TSession.start;
begin
  host := TExKernel.Create(clockManual);
  try
    host.Attach(kernel,loader);
    host.Spawn(@shell);
    host.Run;
    Assert(host.LiveCount=0);
  finally host.Free end;
end;

begin
  kernel := TKernel.Create;
  loader := TLoader.Create(kernel);
  session := TSession.Create;
  try
    initial := kernel.memory.free_words;
    Assert(kernel.create_task(task,kernel.task0)=ok);
    Assert(loader.load_native(task,'shell',@session.start)=ok);
    Assert(loader.run(task,1024)=ok);
    kernel.send(task.inp[sig_start]^);
    kernel.dispatch;
    if task.main.failure<>'' then WriteLn(StdErr,task.main.failure);
    Assert((history='ABKPNC') and (task.status=killed));
    kernel.close(task);
    kernel.dispatch;
    Assert(kernel.memory.free_words=initial);
    WriteLn('Native clock: ordered waits, signal cancellation, timeout cleanup and recursive mutex handoff OK');
  finally session.Free; loader.Free; kernel.Free end;
end.
