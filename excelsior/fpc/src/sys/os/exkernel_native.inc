{ Host terminals and the translated command API use ExKernel queues.
  With an attached osKernel only its ready ring owns execution stacks. }
procedure TExKernel.Attach(kernel: TKernel; loader: TLoader);
begin
  if (kernel=nil) or (loader=nil) or Assigned(kernel.OnIdle) or (FLive.Count<>0) then
    raise EKernelError.Create('Invalid scheduler attachment');
  FNative := kernel;
  FLoader := loader;
  kernel.OnIdle := @NativeIdle;
end;

function TExKernel.IsQueued(p: TExProcess): Boolean;
begin
  if FNative<>nil then Exit(not p.Parked);
  Result := FReady.IndexOf(p)>=0;
end;

procedure TExKernel.StartNative(p: TExProcess; stackWords: Integer);
var name: string; t: task_ptr; code: Integer;
begin
  { The shell is already running as osLoader's initial task. }
  if FLive.Count=1 then begin
    p.NativeProcess := FNative.active;
    if p.Command<>nil then p.Command.BindTask(FNative,FNative.self_task);
    Exit;
  end;
  if stackWords=0 then stackWords := 1024;
  if not p.IsCommand then begin
    { Threads._fork shares the caller's task, area and command globals.
      Finish sends the requested halt signal, never the task stop signal. }
    code := FNative.make_process(p.NativeProcess,@p.NativeEntry,stackWords);
    if code=no_memory then raise EThreadStackError.Create('Cannot allocate thread stack in task area');
    if code<>ok then raise EKernelError.CreateFmt('make_process failed (%d)',[code]);
    p.NativeProcess.halt := nil;
    p.NativeProcess.autoRemove := True;
    FNative.start(p.NativeProcess);
    Exit;
  end;
  code := p.Command.CommandDescriptor.AcquireNative(FNative,t);
  if code<>ok then raise EKernelError.CreateFmt('create_task failed (%d)',[code]);
  try
    name := p.Command.BindTask(FNative,t);
    code := FLoader.load_native(t,name,@p.NativeEntry);
    if code=ok then code := FLoader.run(t,stackWords);
    if code<>ok then raise EKernelError.CreateFmt('Cannot start %s (%d)',[name,code]);
    p.NativeProcess := t.main;
    FNative.send(t.inp[sig_start]^);
  except
    p.Command.UnbindTask;
    FNative.send(t.inp[sig_kill]^);
    FNative.close(t);
    raise;
  end;
end;

procedure TExProcess.NativeEntry;
var k: TExKernel;
begin
  k := Kernel;
  k.FCurrent := Self;
  try
    try
      if not Cancelled then Execute;
    except
      on EContextClosed do ;
    end;
  finally
    if IsCommand then k.FNative.close(NativeProcess.task);
    try k.Finish(Self) finally k.FCurrent := nil end;
  end;
end;

procedure TExProcess.NativeWake(code: Integer);
begin
  { The kernel hands ownership over before waking the waiter. Track the
    wrapper for cleanup even if cancellation precedes its next slice. }
  if (code=WaitOK) and (WaitingOn is TExMutex) then Locks.Add(WaitingOn);
  Kernel.Wake(Self,code,False);
end;

procedure TExProcess.NativeWait;
var ticks,i,code: Integer; signals: array of signal_ptr;
begin
  ticks := -1;
  if Deadline>0 then ticks := Deadline-Kernel.FTicks;
  if WaitingOn is TExMutex then begin
    if Kernel.FNative.acquire_del(ticks,TExMutex(WaitingOn).FMutex,@NativeWake) then
      code := WaitOK else code := WaitTimeout;
    if Parked then NativeWake(code);
    Exit;
  end;
  if not (WaitingOn is TExSignal) then begin
    Kernel.FNative.suspend(Kernel.FNative.active,ticks,@NativeWake);
    Exit;
  end;
  if Length(Alternatives)=0 then begin
    SetLength(signals,1);
    signals[0] := @TExSignal(WaitingOn).FSignal;
  end else begin
    SetLength(signals,Length(Alternatives));
    for i := 0 to High(Alternatives) do
      if Alternatives[i]<>nil then signals[i] := @Alternatives[i].FSignal;
  end;
  code := Kernel.FNative.alt_wait(ticks,signals,@NativeWake);
  if Parked then NativeWake(code);
end;

function TExKernel.NativeIdle(waitTicks: Integer): Boolean;
var timeout: Int64; pending: Integer;
begin
  { Pending host I/O keeps the dispatcher alive even if only a
    background service has a deadline. Limit the poll to that deadline. }
  if (waitTicks<0) and (FIOWait.Count>0) then waitTicks := FNative.next_timeout;
  Result := (waitTicks>=0) or (FIOWait.Count>0);
  if not Result then Exit;
  if (FClock=clockManual) and (waitTicks>=0) then begin
    pending := FIOWait.Count;
    PollIO(0);
    if FIOWait.Count=pending then Advance(waitTicks);
    Exit;
  end;
  timeout := -1;
  if waitTicks>=0 then begin
    timeout := (FTicks+waitTicks)*TickMilliseconds-Int64(KernelClockMS-FEpoch);
    if timeout<0 then timeout := 0;
    if timeout>1000 then timeout := 1000;
  end;
  if FIOWait.Count>0 then PollIO(timeout)
  else if timeout>0 then
  begin
    {$ifdef EX_RPI_BARE}
    if not WaitForRpiTick then
    {$endif}
      Sleep(timeout);
  end;
  SyncClock;
end;
