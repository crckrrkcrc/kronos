type
  EProcessTrap = class(Exception)
    code: Integer;
    constructor CreateCause(value: Integer; const text: string);
  end;

constructor EProcessTrap.CreateCause(value: Integer; const text: string);
begin
  inherited CreateFmt('%s [%2.2x]',[text,value]);
  code := value;
end;

function ProcessCause(E: Exception): Integer;
begin
  if E is EProcessTrap then Exit(EProcessTrap(E).code);
  if E is EContextClosed then Exit(K_break);
  if E is EAssertionFailed then Exit(K_assert);
  if E is ERangeError then Exit(K_bounds_check);
  if E is EIntOverflow then Exit(K_int_overflow);
  if E is EOverflow then Exit(K_real_overflow);
  if E is EUnderflow then Exit(K_real_underflow);
  if E is EAccessViolation then Exit(K_mem_vio);
  if E is EStackOverflow then Exit(K_pstk_overflow);
  Result := K_abort;
end;

procedure process.ServiceTrap;
var original: Integer;
begin
  if servicing or not Assigned(server) or (pp.T=K_halt) or (guard>0) then Exit;
  original := pp.T;
  servicing := True;
  try
    try
      server();
    except
      on EContextClosed do raise;
      on E: Exception do begin
        pp.T := original;
        if failure<>'' then failure += LineEnding;
        failure += 'Trap handler: '+E.ClassName+': '+E.Message;
      end;
    end;
  finally servicing := False end;
end;

procedure process.RecordException(E: Exception);
var cause: Integer;
begin
  cause := ProcessCause(E);
  pp.T := cause;
  if E is EProcessTrap then begin
    { Already dispatched by next_ready. Preserve any handler diagnostics. }
    if (failure='') and (cause<>K_halt) then failure := E.Message;
    Exit;
  end;
  failure := E.ClassName+': '+E.Message;
  ServiceTrap;
  { Pascal has already unwound the failing frame. Only a synchronous
    kernel trap can resume at the interrupted instruction. }
  if pp.T=0 then pp.T := cause;
end;

procedure process.Execute;
begin
  try
    entry();
    if pp.T=0 then pp.T := K_halt;
  except
    on EContextClosed do raise;
    on E: Exception do RecordException(E);
  end;
end;

destructor process.Destroy;
begin
  context.Free;
  inherited Destroy;
end;

function TKernel.active: process;
begin Result := current end;

function TKernel.self_task: task_ptr;
begin Result := current.task end;

procedure TKernel.transfer;
begin
  if current.context=nil then raise EInvalidOp.Create('Cannot park dispatcher');
  current.context.YieldToHost;
end;

{ Ring head is the oldest waiter. The scheduler follows bck. }
procedure link(var q: queue_ptr; n: queue_ptr; up: Boolean);
var anchor: queue_ptr;
begin
  n^.sig := @q;
  if q=nil then begin
    q := n; n^.bck := n; n^.fwd := n;
  end else begin
    anchor := q;
    if up then anchor := q^.bck;
    n^.fwd := anchor^.fwd;
    n^.bck := anchor;
    n^.fwd^.bck := n;
    anchor^.fwd := n;
  end;
end;

procedure untie(n: queue_ptr);
var head: queue_ptr;
begin
  head := n;
  repeat
    if n^.sig<>nil then begin
      if n^.fwd=n then n^.sig^ := nil
      else begin
        if n^.sig^=n then n^.sig^ := n^.bck;
        n^.bck^.fwd := n^.fwd;
        n^.fwd^.bck := n^.bck;
      end;
      n^.sig := nil;
    end;
    n := n^.next;
  until n=head;
  head^.next := head;
end;

procedure TKernel.q_wait(var q: queue_ptr; status: Integer);
var n: queue_ptr;
begin
  if current.context=nil then raise EInvalidOp.Create('Dispatcher cannot wait');
  n := @current.node;
  untie(n);
  current.status := status;
  n^.info := 0;
  link(q,n,False);
end;

procedure TKernel.q_send(x: queue_ptr; up: Boolean);
var p: process; n: queue_ptr; notify: TWakeHandler;
begin
  p := x^.prs; n := @p.node;
  n^.info := x^.info;
  untie(n);
  p.status := _ready;
  link(ready,n,up or (p.prio<0));
  { Unregister competing host I/O before another event can wake this task. }
  notify := p.onWake;
  p.onWake := nil;
  if Assigned(notify) then notify(n^.info);
end;

procedure TKernel.tie_to_timeq(r_time: Integer; n: queue_ptr);
var l: queue_ptr;
begin
  n^.info := r_time;
  if (timeq=nil) or (r_time<timeq^.info) then begin
    link(timeq,n,False);
    timeq := n;
  end else begin
    l := timeq^.fwd;
    while r_time<l^.info do l := l^.fwd;
    n^.bck := l^.bck; n^.fwd := l;
    l^.bck^.fwd := n; l^.bck := n;
    n^.sig := @timeq;
  end;
end;

procedure TKernel.start(p: process);
begin if p.status=_new then resume(p) end;

procedure TKernel.resume(p: process);
begin
  p.onWake := nil;
  p.tags := p.tags and not suspend_tag;
  p.r_time := -1;
  if p.status in [_new,_suspended] then begin
    untie(@p.node);
    p.status := _ready;
    link(ready,@p.node,False);
  end;
end;

procedure TKernel._suspend(p: process);
begin
  if (p.r_time>0) and (p.r_time<=timer) then Exit;
  p.tags := p.tags and not suspend_tag;
  untie(@p.node);
  p.status := _suspended;
  if p.r_time>=0 then tie_to_timeq(p.r_time,@p.node);
end;

procedure TKernel.suspend(p: process; ticks: Integer; notify: TWakeHandler);
begin
  if p=task0.prs then raise EInvalidOp.Create('Cannot suspend dispatcher');
  p.onWake := notify;
  if ticks<0 then p.r_time := -1 else p.r_time := timer+ticks;
  if ((p.status=_ready) and (p.guard=0)) or (p=current) then begin
    _suspend(p);
    if p=current then transfer;
  end else if p.status=_new then begin
    { The initial delay is queued even for a deadline equal to timer. }
    if ticks>=0 then begin
      p.status := _suspended;
      tie_to_timeq(p.r_time,@p.node);
    end;
  end else p.tags := p.tags or suspend_tag;
end;

procedure TKernel.delay(ticks: Integer);
begin
  if current.context=nil then raise EInvalidOp.Create('Dispatcher cannot delay');
  if ticks<0 then Exit;
  if ticks>0 then begin
    { A delay has its own deadline. Keep any suspend request pending
      until the outermost unlock, including its original r_time. }
    untie(@current.node);
    current.status := _suspended;
    tie_to_timeq(timer+ticks,@current.node);
  end else if ready^.bck<>ready then ready := ready^.bck
  else if (timeq=nil) and not Assigned(OnIdle) then Exit;
  { A lone cooperative worker can still drive pending timers or host I/O. }
  transfer;
end;

procedure TKernel.set_prio(p: process; prio: Integer);
var prev: Integer;
begin
  prev := p.prio; p.prio := prio;
  if (prev<0) and (prio>=0) and (p=current) and
     (ready=@p.node) and (ready^.fwd<>ready) then delay(0);
end;

procedure TKernel.lock;
begin Inc(current.guard) end;

procedure TKernel.unlock;
begin
  if current.guard<=0 then Exit;
  Dec(current.guard);
  if current.guard<>0 then Exit;
  if current.tags and abort_tag<>0 then begin
    trap(K_break);
    Exit;
  end;
  if current.tags and suspend_tag<>0 then begin
    _suspend(current);
    transfer;
  end;
end;

function TKernel.timed_wait(var q: queue_ptr; status,timeout: Integer): Integer;
var n: queue_ptr; delay_node: queue_rec;
begin
  n := @current.node;
  q_wait(q,status);
  if timeout>0 then begin
    delay_node.prs := current;
    tie_to_timeq(timer+timeout,@delay_node);
    delay_node.next := n; n^.next := @delay_node;
  end;
  transfer;
  Result := n^.info;
end;

procedure TKernel.ini_signal(var s: signal_rec; tags,no: Integer);
begin
  s.magic := sMAGIC; s.queue := nil; s.tags := tags;
  if no<0 then no := 0;
  s.cou := no;
end;

procedure check_signal(const s: signal_rec);
begin
  if s.magic<>sMAGIC then raise EInvalidOp.Create('Bad signal');
end;

procedure TKernel.wait(var s: signal_rec);
begin
  check_signal(s);
  if s.cou>0 then Dec(s.cou) else timed_wait(s.queue,_wait,-1);
  if s.tags and guard<>0 then lock;
end;

function TKernel.wait_del(timeout: Integer; var s: signal_rec): Integer;
var state: Integer;
begin
  check_signal(s);
  state := _wait;
  if s.tags and break_tag<>0 then begin
    if current.tags and abort_tag<>0 then Exit(1);
    state := _brk_wait;
  end;
  if s.cou>0 then begin Dec(s.cou); Result := 0 end
  else Result := timed_wait(s.queue,state,timeout);
  if (Result=0) and (s.tags and guard<>0) then lock;
end;

procedure TKernel.cancel_wait(p: process);
begin
  if (p.status<>_wait) or not Assigned(p.onWake) then Exit;
  p.onWake := nil;
  p.node.info := -1;
  q_send(@p.node,False);
end;

function TKernel.alt_wait(timeout: Integer; const s: array of signal_ptr;
                          notify: TWakeHandler): Integer;
var i,count: Integer; nodes: array of queue_rec; n,l: queue_ptr;
begin
  count := Ord(timeout>0);
  for i:=0 to High(s) do if s[i]<>nil then begin
    check_signal(s[i]^);
    if s[i]^.cou>0 then begin Dec(s[i]^.cou); Exit(i) end;
    Inc(count);
  end;
  if count=0 then Exit(-1);
  SetLength(nodes,count-1);
  if current.context=nil then raise EInvalidOp.Create('Dispatcher cannot wait');
  n := @current.node;
  untie(n);
  current.status := _wait;
  current.onWake := notify;
  l := n;
  for i:=0 to High(nodes) do begin
    l^.next := @nodes[i]; l := l^.next; l^.prs := current;
  end;
  l^.next := n;
  l := n;
  if timeout>0 then begin tie_to_timeq(timer+timeout,l); l := l^.next end;
  for i:=0 to High(s) do if s[i]<>nil then begin
    l^.info := i;
    link(s[i]^.queue,l,False);
    l := l^.next;
  end;
  transfer;
  Result := n^.info;
end;

procedure TKernel.signal(var s: signal_rec; no: Integer);
begin
  if no<=0 then Exit;
  check_signal(s);
  while (no>0) and (s.queue<>nil) do begin
    q_send(s.queue,s.tags and sendup<>0); Dec(no);
  end;
  if s.cou<0 then s.cou := 0;
  Inc(s.cou,no);
end;

procedure TKernel.send(var s: signal_rec);
begin
  signal(s,1);
  if s.tags and guard<>0 then unlock;
end;

procedure TKernel.broadcast(var s: signal_rec);
begin
  check_signal(s);
  while s.queue<>nil do q_send(s.queue,s.tags and sendup<>0);
end;

procedure TKernel.ini_mutex(var m: mutex_rec);
begin
  m := Default(mutex_rec); m.magic := mMAGIC;
end;

function TKernel.acquire_del(timeout: Integer; var m: mutex_rec; notify: TWakeHandler): Boolean;
begin
  if m.magic<>mMAGIC then raise EInvalidOp.Create('Bad mutex');
  if m.prs=current then Inc(m.cou)
  else if m.prs=nil then begin
    m.prs := current; m.cou := 1;
    m.next := current.mutex; current.mutex := @m;
  end else begin
    if (timeout=0) or (current.context=nil) then Exit(False);
    current.onWake := notify;
    Exit(timed_wait(m.queue,_wait,timeout)>=0);
  end;
  Result := True;
end;

procedure TKernel.acquire(var m: mutex_rec);
begin
  if not acquire_del(-1,m) then raise EInvalidOp.Create('Dispatcher cannot block');
end;

procedure TKernel.handoff(var m: mutex_rec);
begin
  m.prs := nil; m.next := nil; m.cou := 0;
  if m.queue=nil then Exit;
  m.prs := m.queue^.prs; m.cou := 1;
  m.next := m.prs.mutex; m.prs.mutex := @m;
  q_send(m.queue,False);
end;

procedure TKernel.release(var m: mutex_rec);
begin
  if (m.magic<>mMAGIC) or (m.prs<>current) then raise EInvalidOp.Create('Not mutex owner');
  if m.cou<=0 then begin m.cou := 1; Exit end;
  if m.cou>1 then begin Dec(m.cou); Exit end;
  if current.mutex<>@m then raise EInvalidOp.Create('Mutex release order');
  current.mutex := m.next;
  handoff(m);
end;

procedure TKernel.finish(p: process);
var m: mutex_ptr;
begin
  if p.status=_aborted then Exit;
  p.status := _aborted;
  untie(@p.node);
  while p.mutex<>nil do begin
    m := p.mutex; p.mutex := m^.next;
    handoff(m^);
  end;
  if p.halt<>nil then send(p.halt^);
end;

procedure TKernel.stop(p: process; waitForHalt: Boolean);
var save: signal_ptr; halted: signal_rec;
begin
  if (p=nil) or (p=task0.prs) or (p.status=_aborted) then Exit;
  if p.status in [_new,_suspended] then finish(p)
  else if p.status=_brk_wait then begin
    p.tags := p.tags or abort_tag; p.node.info := 1;
    q_send(@p.node,False);
  end else if (p.status in [_ready,_wait]) and ((p.guard>0) or (p=current)) then
    p.tags := p.tags or abort_tag
  else begin p.pp.T := $50; finish(p) end;
  if waitForHalt and (p.status<>_aborted) and (p<>current) then begin
    if current=task0.prs then begin
      while (processes.IndexOf(p)>=0) and (p.status<>_aborted) do
        if not step then raise EInvalidOp.Create('No runnable process while waiting for halt');
      Exit;
    end;
    save := p.halt;
    ini_signal(halted,0,0);
    p.halt := @halted;
    try wait(halted)
    finally
      if processes.IndexOf(p)>=0 then p.halt := save;
    end;
    if save<>nil then send(save^);
  end;
end;

procedure TKernel.abort(p: process; waitForHalt: Boolean);
var pending: TList; i: Integer; child: process;
begin
  if (p=nil) or (processes.IndexOf(p)<0) or (p.sons=nil) then Exit;
  { osKernel.m trav excludes the root. Mark the entire tree before
    stop can yield to a sibling still inside a protected section. }
  pending := TList.Create;
  try
    pending.Add(p);
    i := 0;
    while i<pending.Count do begin
      child := process(pending[i]).sons;
      Inc(i);
      while child<>nil do begin
        child.tags := child.tags or abort_tag;
        pending.Add(child);
        child := child.bro;
      end;
    end;
    for i:=pending.Count-1 downto 1 do begin
      child := process(pending[i]);
      { A completed native worker can be reaped during an earlier wait. }
      if processes.IndexOf(child)>=0 then stop(child,waitForHalt);
    end;
  finally pending.Free end;
end;

function TKernel.insert_action(p: TEntry): Integer;
begin
  if noAct=Length(act) then Exit(not_enough);
  act[noAct] := p; Inc(noAct); Result := ok;
end;

procedure TKernel.remove_action(p: TEntry);
var i,j: Integer;
begin
  i := 0;
  while i<noAct do begin
    if (TMethod(act[i]).Code=TMethod(p).Code) and
       (TMethod(act[i]).Data=TMethod(p).Data) then begin
      Dec(noAct);
      for j:=i to noAct-1 do act[j] := act[j+1];
      act[noAct] := nil;
    end;
    { osKernel.m advances even after shifting adjacent registrations. }
    Inc(i);
  end;
end;

procedure TKernel.advance_ticks(count: Integer);
begin
  while count>0 do begin tick_clock; Dec(count) end;
end;

procedure TKernel.tick_clock;
var i: Integer;
begin
  Inc(timer);
  if timer mod frequency=0 then Inc(time);
  for i:=noAct-1 downto 0 do if Assigned(act[i]) then act[i]();
  while (timeq<>nil) and (timeq^.info<=timer) do begin
    timeq^.info := -1;
    q_send(timeq,False);
  end;
end;

procedure TKernel.Clock;
var p: process;
begin
  tick_clock;
  if ready=nil then Exit;
  p := ready^.prs;
  if p.prio<0 then Exit;
  { Clock examines the interrupted process before rotating the ring.
    Leave a pending stop or suspend at the head for step to process
    on the dispatcher stack before another process gets the CPU. }
  if (p.guard<>0) or ((p.tags and abort_tag=0) and
     ((p.tags and suspend_tag=0) or ((p.r_time>0) and (p.r_time<=timer)))) then
    ready := ready^.bck;
  if current<>task0.prs then transfer;
end;

procedure TKernel.next_ready(ipted: process; n: Integer);
var his: RawByteString;
begin
  if not (n in [2,3,7,$0B,$3F]) then begin
    print(Format('Scheduler: unexpected interrupt %x',[n]));
    Exit;
  end;
  if ipted=task0.prs then
    raise EInvalidOp.Create('Illegal interrupt in dispatcher');
  if ipted.pp.T=0 then ipted.pp.T := n;
  if (ipted.guard>0) and (ipted.pp.T<>K_halt) then begin
    ipted.failure := 'Illegal interrupt in protected process';
    extract(his,ipted); print(his);
    raise EProcessTrap.CreateCause(ipted.pp.T,ipted.failure);
  end;
  ipted.ServiceTrap;
  if ipted.pp.T<>0 then raise EProcessTrap.CreateCause(ipted.pp.T,'Kronos trap');
end;

procedure TKernel.trap(cause: Integer);
begin
  if current=task0.prs then raise EInvalidOp.Create('Illegal trap in dispatcher');
  current.pp.T := cause;
  next_ready(current,$3F);
end;

procedure TKernel.interrupt(n: Integer);
begin
  if n=1 then Clock else next_ready(current,n);
end;

function TKernel.step: Boolean;
var p: process; before: Integer;
  procedure reap(worker: process);
  var parent: process;
  begin
    { A thread can finish before its own children. Its parent link must
      survive until the last child is gone. Never free an executing stack. }
    while (worker<>nil) and worker.autoRemove and (worker.status=_aborted) and (worker.sons=nil) do begin
      parent := worker.parent;
      if rem_process(worker)<>ok then raise EInvalidOp.Create('Cannot release worker process');
      worker := parent;
    end;
  end;
begin
  before := timer;
  if current<>task0.prs then raise EInvalidOp.Create('Nested dispatch');
  if ready=nil then begin
    if Assigned(OnIdle) then begin
      if not foreground_timer then Exit(OnIdle(-1));
      Exit(OnIdle(timeq^.info-timer));
    end;
    if not foreground_timer then Exit(False);
    tick_clock;
    Exit(True);
  end;
  p := ready^.prs;
  if p.guard=0 then begin
    if p.tags and abort_tag<>0 then begin
      p.pp.T := K_break;
      finish(p); reap(p);
      Exit(True);
    end;
    if p.tags and suspend_tag<>0 then begin
      _suspend(p);
      { An expired request leaves the process runnable. }
      if p.status=_suspended then Exit(True);
    end;
  end;
  if p.context=nil then p.context := TExContext.Create(@p.Execute,p.size);
  current := p;
  try
    Inc(p.ticks);
    {$if defined(CPUARM) and (defined(ULTIBO) or defined(EX_RPI_BARE)) and not defined(EX_RPI_THREAD_CONTEXT)}
    if Assigned(OnIdle) then p.context.FallbackClock := nil
    else p.context.FallbackClock := @Clock;
    {$endif}
    p.context.RunSlice;
    if p.context.Done then begin
      if p.context.Error<>'' then p.failure := p.context.Error;
      finish(p);
    end;
  finally current := task0.prs end;
  { A cooperative yield still advances pending deadlines when the
    ready ring never empties. The yielding process already rotated it. }
  if not Assigned(OnIdle) and (timer=before) and (p.status=_ready) and (timeq<>nil) then tick_clock;
  reap(p);
  Result := True;
end;

procedure TKernel.dispatch(maxSteps: Integer);
begin
  while maxSteps>0 do begin
    if not step then begin task_manager; Exit end;
    Dec(maxSteps);
  end;
  if (ready<>nil) or foreground_timer then raise EInvalidOp.Create('Dispatch limit');
  task_manager;
end;

function TKernel.foreground_timer: Boolean;
var n: queue_ptr;
begin
  n := timeq;
  if n<>nil then repeat
    if not n^.prs.backgroundTimer then Exit(True);
    n := n^.fwd;
  until n=timeq;
  Result := False;
end;

function TKernel.next_timeout: Integer;
begin
  if timeq=nil then Exit(-1);
  Result := timeq^.info-timer;
end;

{ Destroying a resource invalidates its mutex even when the owning
  process has since acquired another lock. Do not hand off a dead lock. }
procedure TKernel.retire_mutex(var m: mutex_rec);
var link: ^mutex_ptr;
begin
  if m.prs<>nil then begin
    link := @m.prs.mutex;
    while (link^<>nil) and (link^<>@m) do link := @link^^.next;
    if link^<>@m then raise EInvalidOp.Create('Mutex missing from owner');
    link^ := m.next;
  end;
  m.magic := 0; m.prs := nil; m.next := nil; m.cou := 0;
  while m.queue<>nil do begin
    m.queue^.info := -1;
    q_send(m.queue,False);
  end;
end;
