program TestOSKernel;
{$mode objfpc}{$H+}{$C+}
uses cthreads, SysUtils, ExWordArena, osKernel, ExDefErrors;

type
  TProbe = class
    k: TKernel;
    gate: array[0..1] of signal_rec;
    a,b,c: process;
    m,m2: mutex_rec;
    history: string;
    trace: array[0..13] of Integer;
    count,actions,scenario,handled: Integer;
    procedure worker;
    procedure timeouts;
    procedure owner;
    procedure waiter;
    procedure blocked;
    procedure guarded;
    procedure guardedChild;
    procedure guardedParent;
    procedure breakServer;
    procedure protectedWaits;
    procedure protectedWorker;
    procedure stopWorker;
    procedure choose;
    procedure notify;
    procedure action;
    procedure main;
    procedure cleanup1;
    procedure cleanup2;
    procedure cleanupFault;
    procedure cleanupWorker;
    procedure finalizerTest;
    procedure failure;
    procedure debug(const text: RawByteString);
    procedure scheduler;
    procedure sync;
    procedure lifecycle;
    procedure compare_kernel;
    procedure hardware;
    procedure trap_handler;
    procedure trap_test;
    procedure rotation;
    procedure clockStop;
    procedure timedWorker;
    procedure pendingDelay;
    procedure scheduling;
    procedure spinner;
    procedure suspend_test;
    procedure controls;
    procedure fault_server;
    procedure faulting;
    procedure abort_with_result;
    procedure interrupts;
    procedure test;
  end;

procedure TProbe.worker;
var i,id: Integer;
begin
  id := Ord(k.active=b);
  for i:=1 to 6 do begin
    k.wait(gate[id]);
    trace[count] := 100*(id+1)+i;
    Inc(count);
    k.send(gate[1-id]);
  end;
end;

procedure TProbe.timeouts;
begin
  trace[12] := k.wait_del(2,gate[1]);
  trace[13] := k.wait_del(2,gate[0]);
end;

procedure TProbe.scheduler;
var i,v: Integer;
begin
  for i:=0 to 1 do k.ini_signal(gate[i],0,0);
  Assert(k.make_process(a,@worker,1024)=ok);
  Assert(k.make_process(b,@worker,1024)=ok);
  k.start(a); k.start(b); k.send(gate[0]);
  k.dispatch;
  Assert((count=12) and (a.pp.T=$47) and (b.pp.T=$47));
  Assert(k.rem_process(a)=ok);
  Assert(k.rem_process(b)=ok);
  Assert(k.make_process(c,@timeouts,512)=ok);
  k.start(c); k.dispatch;
  Assert((c.pp.T=$47) and (k.timer=2));
  Assert(k.rem_process(c)=ok);
  for i:=0 to 13 do begin ReadLn(v); Assert(v=trace[i]) end;
  WriteLn('osKernel scheduler: 14/14 VM values OK');
end;

procedure TProbe.owner;
begin
  k.acquire(m); k.acquire(m);
  history := history+'A';
  k.delay(4);
  k.release(m); k.release(m);
end;

procedure TProbe.waiter;
begin
  Assert(not k.acquire_del(0,m));
  Assert(not k.acquire_del(2,m));
  history := history+'B';
  Assert(k.acquire_del(10,m));
  history := history+'C';
  k.release(m);
end;

procedure TProbe.blocked;
begin
  k.acquire(m); k.acquire(m2);
  k.wait(gate[0]);
end;

procedure TProbe.guarded;
begin
  k.lock;
  Assert(k.wait_del(10,gate[0])=1);
  history := history+'G';
  k.unlock;
  history := history+'!';
end;

procedure TProbe.breakServer;
begin
  Assert((k.active.guard=0) and (k.active.pp.T=K_break));
  Inc(handled);
end;

procedure TProbe.guardedChild;
var token: signal_rec;
begin
  k.ini_signal(token,guard or break_tag,1);
  k.wait(token);
  k.lock;
  Assert(k.active.guard=2);
  Assert(k.wait_del(100,gate[0])=1);
  Assert((b.tags and abort_tag<>0) and (c.tags and abort_tag<>0));
  Assert(k.active.guard=2);
  k.send(token);
  Assert((k.active.guard=1) and (token.cou=1));
  { A pending break takes precedence even over an available signal. }
  Assert(k.wait_del(1,token)=1);
  Assert((token.cou=1) and (k.active.guard=1));
  history += 'B';
  k.unlock;
  history += '!';
end;

procedure TProbe.guardedParent;
begin
  k.active.server := @breakServer;
  Assert(k.make_process(b,@guardedChild,512)=ok);
  Assert(k.make_process(c,@guardedChild,512)=ok);
  b.halt := nil; c.halt := nil;
  k.start(b); k.start(c);
  k.wait(gate[1]);
  history += 'P';
end;

procedure TProbe.protectedWorker;
begin
  k.lock;
  k.wait(gate[0]);
  history += 'W';
  k.unlock;
  history += '!';
end;

procedure TProbe.stopWorker;
var child: process; done: signal_rec;
begin
  k.ini_signal(done,0,0);
  Assert(k.make_process(child,@guarded,512)=ok);
  child.halt := @done;
  child.autoRemove := True;
  k.start(child); k.delay(0);
  Assert(child.status=_brk_wait);
  k.abort(k.active,True);
  Assert((done.cou=1) and (k.active.sons=nil));
  history += 'H';
end;

procedure TProbe.protectedWaits;
var initial: Integer;
begin
  history := ''; handled := 0;
  initial := k.memory.free_words;
  k.ini_signal(gate[0],guard or break_tag,0);
  k.ini_signal(gate[1],0,0);
  Assert(k.make_process(a,@guardedParent,512)=ok);
  k.start(a);
  Assert(k.step); Assert(k.step); Assert(k.step);
  Assert((a.status=_wait) and (b.status=_brk_wait) and (c.status=_brk_wait));
  k.abort(a,True);
  Assert((a.status=_wait) and (a.tags=0));
  Assert((b.pp.T=K_break) and (c.pp.T=K_break));
  Assert((handled=2) and (history='BB'));
  Assert((gate[0].queue=nil) and not k.step);
  k.send(gate[1]); k.dispatch;
  Assert((history='BBP') and (a.pp.T=K_halt));
  Assert(k.rem_process(a)=ok);
  Assert(k.memory.free_words=initial);
  history := '';
  k.ini_signal(gate[0],break_tag,0);
  Assert(k.make_process(a,@protectedWorker,512)=ok);
  k.start(a); Assert(k.step);
  k.stop(a,False);
  Assert((a.status=_wait) and (gate[0].queue<>nil));
  k.send(gate[0]); k.dispatch;
  Assert((a.pp.T=K_break) and (history='W'));
  Assert(k.rem_process(a)=ok);
  Assert(k.make_process(a,@stopWorker,512)=ok);
  k.start(a); k.dispatch;
  Assert((a.pp.T=K_halt) and (history='WGH'));
  Assert(k.rem_process(a)=ok);
  Assert(k.memory.free_words=initial);
  k.set_prio(k.active,-1); k.set_prio(k.active,0);
  WriteLn('osKernel: nested guards, interruptible waits and descendant abort OK');
end;

procedure TProbe.choose;
begin
  Assert(k.alt_wait(10,[@gate[0],nil,@gate[1]])=2);
  Assert(k.alt_wait(3,[@gate[0],@gate[1]])=-1);
  Assert(k.alt_wait(0,[nil])=-1);
  history := history+'W';
end;

procedure TProbe.notify;
begin
  k.delay(1);
  k.broadcast(gate[1]);
end;

procedure TProbe.action;
begin Inc(actions) end;

procedure TProbe.sync;
var i: Integer;
begin
  history := '';
  k.ini_mutex(m); k.ini_mutex(m2);
  Assert(k.insert_action(@action)=ok);
  Assert(k.make_process(a,@owner,512)=ok);
  Assert(k.make_process(b,@waiter,512)=ok);
  k.start(a); k.start(b); k.dispatch;
  Assert((history='ABC') and (actions=4) and (m.prs=nil));
  Assert(k.rem_process(a)=ok); Assert(k.rem_process(b)=ok);
  k.remove_action(@action);
  Assert(k.make_process(a,@blocked,512)=ok);
  k.start(a); k.dispatch;
  Assert((a.status=_wait) and (m.prs=a));
  k.stop(a,True);
  Assert((m.prs=nil) and (m2.prs=nil) and (gate[0].queue=nil));
  Assert(k.rem_process(a)=ok);
  k.ini_signal(gate[0],break_tag,0);
  Assert(k.make_process(a,@guarded,512)=ok);
  k.start(a); Assert(k.step); k.stop(a,False); k.dispatch;
  Assert((history='ABCG') and (a.pp.T=$50));
  Assert(k.rem_process(a)=ok);
  Assert(k.make_process(a,@choose,512)=ok);
  Assert(k.make_process(b,@choose,512)=ok);
  Assert(k.make_process(c,@notify,512)=ok);
  k.start(a); k.start(b); k.start(c); k.dispatch;
  Assert((a.pp.T=$47) and (b.pp.T=$47) and (c.pp.T=$47));
  Assert((history='ABCGWW') and (actions=4));
  Assert((gate[0].queue=nil) and (gate[1].queue=nil));
  Assert(k.rem_process(a)=ok); Assert(k.rem_process(b)=ok); Assert(k.rem_process(c)=ok);
  for i:=1 to 50 do k.Clock;
  Assert(k.time=1);
  WriteLn('osKernel signals, alternatives, timeouts and mutex handoff OK');
end;

procedure TProbe.main;
begin
  history := history+'M';
  k.delay(2);
end;

procedure TProbe.cleanup1;
begin history := history+'1' end;

procedure TProbe.cleanup2;
begin history := history+'2' end;

procedure TProbe.cleanupFault;
begin
  history += 'F';
  raise ERangeError.Create('finalizer fault');
end;

procedure TProbe.cleanupWorker;
var child: process;
begin
  Assert(k.active=k.self_task.main);
  Assert(k.make_process(child,@blocked,256)=ok);
  child.halt := nil;
  k.start(child);
  k.delay(1);
  Assert((m.prs=child) and (m2.prs=child));
  history += 'W';
end;

procedure TProbe.finalizerTest;
var t: task_ptr; initial: Integer; reserve: ADDRESS; data: RawByteString; small: TKernel;
begin
  { Enough space for the reserve, but not for the header afterwards. }
  small := TKernel.Create(area_size+req_size+block_size+500);
  try
    initial := small.memory.free_words;
    Assert(small.create_task(t,small.task0)=no_memory);
    Assert((t=nil) and (small.task0.sons=nil) and (small.memory.free_words=initial));
  finally small.Free end;
  initial := k.memory.free_words;
  history := '';
  Assert(k.create_task(t,k.task0)=ok);
  t.status := loaded;
  Assert(k.run(t,@main,512)=ok);
  Assert(k.final(t,@cleanup1)=ok);
  Assert(k.final(t,@cleanupFault)=ok);
  Assert(k.final(t,@cleanup2)=ok);
  Assert(k.final(t,@cleanupFault)=ok);
  { Leave no free block for a new process workspace. }
  k.memory.ALLOCATE(t.area,reserve,k.memory.free_words-block_size-1);
  Assert((reserve<>0) and (k.memory.free_words=0));
  k.send(t.inp[sig_start]^); k.dispatch;
  Assert((history='MF') and (t.status=stopped));
  k.extract(data,t.main);
  Assert((t.main.pp.T=$4A) and (Pos('finalizer fault',data)>0));
  k.send(t.inp[sig_kill]^); k.dispatch;
  Assert((history='MF2F1') and (t.status=killed) and (t.reso=nil));
  Assert((t.main.pp.T=K_halt) and (t.main.failure=''));
  k.close(t); k.task_manager;
  Assert(k.memory.free_words=initial);
  history := '';
  k.ini_mutex(m); k.ini_mutex(m2); k.ini_signal(gate[0],0,0);
  Assert(k.create_task(t,k.task0)=ok);
  Assert(k.final(t,@cleanupWorker)=ok);
  k.send(t.inp[sig_kill]^); k.dispatch;
  Assert((history='W') and (t.status=killed) and (t.prs.sons=t.main) and (t.main.sons=nil));
  Assert((m.prs=nil) and (m2.prs=nil));
  k.close(t); k.task_manager;
  Assert(k.memory.free_words=initial);
  WriteLn('osKernel: finalizer faults, forced cleanup and exhausted arena OK');
end;

procedure TProbe.failure;
begin raise Exception.Create('fault') end;

procedure TProbe.debug(const text: RawByteString);
begin history := history+text end;

procedure TProbe.lifecycle;
var t,u,h: task_ptr; n,initial: Integer; name,data: RawByteString; priv: Boolean;
begin
  history := '';
  Assert(k.put_str(k.task0,'X','hello',False)=ok);
  initial := k.memory.free_words;
  Assert(k.create_task(t,k.task0)=ok);
  Assert(k.create_task(u,t)=ok);
  k.son(t,n); Assert(n=u.id);
  k.papa(u,n); Assert(n=t.id);
  Assert(k.open(h,k.task0,u.id)=ok);
  Assert(h=u); k.close(h);
  Assert(k.copy_env(k.task0,t)=ok);
  Assert(k.get_env(t,0,'NAME',data,priv)=no_entry);
  Assert(k.get_env(t,0,'X',data,priv)=ok);
  Assert((data='hello'#0#0#0) and not priv);
  Assert(k.put_env(t,'X',[$41424344],True)=ok);
  Assert(k.show_env(t,0,0,name,data,priv)=ok);
  Assert((name='X') and priv and (data='DCBA'));
  Assert(k.del_env(t,'X')=ok);
  Assert(k.del_env(t,'X')=no_entry);
  Assert(k.run(t,@main,512)=ill_desc);
  t.status := loaded;
  Assert(k.run(t,@main,512)=ok);
  Assert(k.final(t,@cleanup1)=ok);
  Assert(k.final(t,@cleanup2)=ok);
  k.send(t.inp[sig_start]^);
  k.dispatch;
  Assert((history='M21') and (t.status=killed) and (u.status=killed));
  Assert(k.open(h,k.task0,t.id)=no_entry);
  k.close(u); k.reopen(u); k.close(u);
  k.close(t); k.task_manager;
  Assert(initial=k.memory.free_words);
  Assert(k.create_task(t,k.task0)=ok);
  t.status := loaded;
  Assert(k.run(t,@failure,512)=ok);
  k.send(t.inp[sig_start]^);
  k.dispatch;
  Assert((t.status=stopped) and (t.res=0) and (t.main.pp.T=K_abort));
  k.extract(data,t.main); Assert(Pos('fault',data)>0);
  k.send(t.inp[sig_kill]^); k.close(t);
  k.dispatch;
  Assert(initial=k.memory.free_words);
  WriteLn('osKernel environment, tasks, finalizers, traps and cleanup OK');
end;

procedure TProbe.compare_kernel;
var s,t: signal_rec; mu: mutex_rec; id: Integer; data: RawByteString; priv: Boolean;
    ref: TextFile;
  procedure check(value: Integer);
  var expected: Integer;
  begin
    ReadLn(ref,expected); Assert(value=expected);
  end;
begin
  AssignFile(ref,'tests/kernel.ref'); Reset(ref);
  try
    k.ini_signal(s,0,-1); k.ini_signal(t,0,0);
    check(s.cou);
    k.signal(s,3); k.wait(s); k.broadcast(s);
    check(s.cou);
    check(k.alt_wait(2,[nil,@t,@s]));
    k.wait(s);
    check(k.alt_wait(2,[nil,@t,@s]));
    k.ini_mutex(mu); k.acquire(mu);
    Assert(k.acquire_del(0,mu));
    check(mu.cou);
    k.release(mu); k.release(mu); check(mu.cou);
    check(k.put_str(k.self_task,'KTEST','abcd',True));
    Assert(k.get_env(k.self_task,-1,'KTEST',data,priv)=ok);
    check(Length(data)-1); check(Ord(priv));
    check(k.del_env(k.self_task,'KTEST'));
    check(k.del_env(k.self_task,'KTEST'));
    k.papa(k.task0,id); check(id);
    Assert(Eof(ref));
  finally CloseFile(ref) end;
end;

procedure TProbe.hardware;
var w,p,frame: ADDRESS; his,expected: RawByteString; i: Integer;
begin
  k.memory.ALLOCATE(system_area,w,1080);
  Assert(w<>0);
  k.memory.WriteWord(w,w+1);
  k.memory.WriteWord(w+1,w+3);
  k.memory.WriteWord(w+2,w+5);
  k.memory.WriteWord(w+3,8);
  k.memory.WriteWord(w+4,24);
  k.memory.WriteWord(w+5,$00434241);
  k.set_mask(5,False);
  Assert(k.mask=$800000FA);
  k.new_process(Cardinal(w) or $01000000,w,w+16,30,42,False,p);
  Assert(p=0);
  k.new_process(Cardinal(w) or $01000000,w,w+16,64,42,False,p);
  Assert((p=w+16) and (k.memory.ReadWord(p+2)=24));
  Assert((k.memory.ReadWord(p+5)=p+63) and (k.memory.ReadWord(p+8)=42));
  Assert(Cardinal(k.memory.ReadWord(p+11))=$C0000008);
  k.extract(his,p);
  Assert(Pos('#ABC: 1 [0]',his)>0);
  k.memory.WriteWord(p+10,-1);
  k.extract(his,p); Assert(Pos('illegal register L=FFFFFFFF',his)>0);
  k.memory.WriteWord(p+9,0);
  k.extract(his,p); Assert(Pos('illegal global links',his)>0);
  { A local return followed by a call across modules. }
  k.memory.WriteWord(p+6,$4A);
  k.memory.WriteWord(p+10,p+14);
  k.memory.WriteWord(p+11,$4000000C);
  k.memory.WriteWord(p+14,w+8);
  k.memory.WriteWord(p+15,p+18);
  k.memory.WriteWord(p+16,Low(LongInt) or $10013);
  k.memory.WriteWord(p+19,0);
  k.memory.WriteWord(w+8,w+10);
  k.memory.WriteWord(w+9,w+12);
  k.memory.WriteWord(w+10,16);
  k.memory.WriteWord(w+11,8);
  k.memory.WriteWord(w+12,$00464544);
  k.extract(his,p);
  Assert(Pos('cause: [4A]',his)>0);
  Assert(Pos('#ABC: 1 [0] 0 [4] { '+LineEnding+'DEF: 0 [3]',his)>0);
  k.memory.WriteWord(p+19,p+14);
  k.memory.WriteWord(p+20,12);
  k.extract(his,p);
  Assert((Pos('cyclic frame',his)>0) and (Length(his)<200));
  k.memory.WriteWord(p+15,High(LongInt));
  k.extract(his,p); Assert(Pos('illegal register L=7FFFFFFF',his)>0);
  k.memory.WriteWord(p+15,0);
  k.memory.WriteWord(w+3,0);
  k.extract(his,p); Assert(Pos('invalid P-tab!',his)>0);
  k.memory.WriteWord(p+1,0);
  k.extract(his,p); Assert((Pos('cause: [4A]',his)>0) and (Pos('#ABC',his)=0));
  k.extract(his,High(LongInt)); Assert(Pos('#ILLEGAL process:',his)=1);
  { Exactly 256 complete frames fit. Only a further link means truncation. }
  k.memory.WriteWord(w+3,8);
  k.memory.WriteWord(p+1,p+9);
  k.memory.WriteWord(p+5,w+1079);
  expected := '#ABC: 1 [0]';
  for i:=0 to 255 do begin
    if i>0 then expected += ' 0 [4]';
    frame := p+9+i*4;
    k.memory.WriteWord(frame+1,frame+4);
    k.memory.WriteWord(frame+2,12);
  end;
  k.extract(his,p); Assert(Pos('frame limit',his)>0);
  k.memory.WriteWord(frame+1,0);
  k.extract(his,p);
  Assert(Copy(his,Pos('#ABC:',his),Length(his))=expected);
  k.memory.DEALLOCATE(system_area,w,1080);
  k.set_mask(6,True); Assert(k.mask=$800010FB);
  k.parameters.Add('ignored'); k.parameters.Add('$MEM 123 256K'); i := 0;
  Assert(k.get_sys_parm(i,his) and (his='$MEM 123 256K'));
  Assert(not k.get_sys_parm(i,his));
  WriteLn('osKernel descriptor, stack trace, mask and parameters OK');
end;

procedure TProbe.trap_handler;
begin
  if k.active.pp.T=7 then k.active.pp.T := 0;
end;

procedure TProbe.trap_test;
begin
  k.active.server := @trap_handler;
  k.interrupt(7);
  history := history+'R';
  k.interrupt(3);
  history := history+'!';
end;

procedure TProbe.rotation;
begin
  if k.active=a then begin
    k.set_prio(a,-1);
    history += 'A';
    k.interrupt(1);
    history += 'a';
    k.set_prio(a,0);
    history += 'R';
  end else begin
    history += 'B';
    k.Clock;
    history += 'b';
  end;
end;

procedure TProbe.clockStop;
begin
  if k.active=a then begin
    k.stop(a,False);
    k.Clock;
    history += '!';
  end else if a.status=_aborted then history += 'S';
end;

procedure TProbe.timedWorker;
begin
  if k.active=b then begin k.delay(1); history += 'B' end
  else begin
    k.delay(3);
    if k.active=a then history += 'A' else history += 'C';
  end;
end;

procedure TProbe.pendingDelay;
begin
  k.lock;
  k.wait(gate[0]);
  k.delay(2);
  history += 'D';
  k.unlock;
  history += 'R';
  k.delay(0);
  history += 'Y';
end;

procedure TProbe.scheduling;
var before: Integer;
begin
  history := ''; before := k.timer;
  Assert(k.make_process(a,@rotation,512)=ok);
  Assert(k.make_process(b,@rotation,512)=ok);
  k.start(a); k.start(b); k.dispatch;
  Assert((history='AaBRb') and (k.timer=before+2));
  Assert(k.rem_process(a)=ok); Assert(k.rem_process(b)=ok);
  history := ''; before := k.timer;
  Assert(k.make_process(a,@timedWorker,512)=ok);
  Assert(k.make_process(b,@timedWorker,512)=ok);
  Assert(k.make_process(c,@timedWorker,512)=ok);
  k.start(a); k.start(b); k.start(c); k.dispatch;
  Assert((history='BAC') and (k.timer=before+3));
  Assert(k.rem_process(a)=ok); Assert(k.rem_process(b)=ok);
  Assert(k.rem_process(c)=ok);
  history := ''; before := k.timer;
  k.ini_signal(gate[0],0,0);
  Assert(k.make_process(a,@pendingDelay,512)=ok);
  k.start(a); Assert(k.step);
  k.suspend(a,-1);
  k.send(gate[0]); k.dispatch;
  Assert((history='D') and (a.status=_suspended) and (k.timer=before+2));
  k.resume(a); Assert(k.step);
  Assert((history='DRY') and (a.pp.T=K_halt));
  Assert(k.rem_process(a)=ok);
  { A timed suspend can expire while the worker still holds guard. }
  history := ''; before := k.timer;
  Assert(k.make_process(a,@pendingDelay,512)=ok);
  k.start(a); Assert(k.step);
  k.suspend(a,1);
  k.send(gate[0]); k.dispatch(20);
  Assert((history='DRY') and (k.timer=before+2) and (a.pp.T=K_halt));
  Assert(a.tags and suspend_tag<>0);
  Assert(k.rem_process(a)=ok);
  history := '';
  Assert(k.make_process(a,@clockStop,512)=ok);
  Assert(k.make_process(b,@clockStop,512)=ok);
  k.start(a); k.start(b); k.dispatch;
  Assert((history='S') and (a.pp.T=K_break));
  Assert(k.rem_process(a)=ok); Assert(k.rem_process(b)=ok);
  before := k.memory.free_words;
  Assert(k.make_process(a,@clockStop,512)=ok);
  a.autoRemove := True;
  k.start(a); k.dispatch;
  Assert(k.memory.free_words=before);
  WriteLn('osKernel: priority rotation, equal deadlines and deferred suspend OK');
end;

procedure TProbe.spinner;
var i: Integer;
begin
  for i:=1 to 10 do begin
    if history='D' then Break;
    k.delay(0);
  end;
  Assert(history='D');
end;

procedure TProbe.suspend_test;
begin
  k.lock; k.delay(0); k.unlock;
  history := history+'D';
end;

procedure TProbe.controls;
var i: Integer;
begin
  history := '';
  Assert(k.make_process(a,@trap_test,512)=ok);
  k.start(a); k.dispatch;
  Assert((history='R') and (a.pp.T=3));
  Assert(k.rem_process(a)=ok);
  history := '';
  Assert(k.make_process(a,@suspend_test,512)=ok);
  Assert(k.make_process(b,@spinner,512)=ok);
  k.start(a); k.start(b);
  Assert(k.step);
  Assert(a.guard=1);
  k.suspend(a,3);
  k.dispatch;
  Assert((history='D') and (a.pp.T=$47) and (b.pp.T=$47));
  Assert(k.rem_process(a)=ok); Assert(k.rem_process(b)=ok);
  Assert(k.make_process(a,@main,512)=ok);
  k.suspend(a,100); k.resume(a);
  k.set_prio(a,-1); k.dispatch;
  Assert((history='DM') and (a.pp.T=$47));
  Assert(k.rem_process(a)=ok);
  for i:=1 to 32 do Assert(k.insert_action(@action)=ok);
  Assert(k.insert_action(@action)=not_enough);
  for i:=1 to 6 do k.remove_action(@action);
  Assert(k.make_process(a,@choose,512)=ok);
  k.start(a); Assert(k.step);
  k.stop(a,True); Assert(k.rem_process(a)=ok);
  Assert((gate[0].queue=nil) and (gate[1].queue=nil));
  WriteLn('osKernel traps, suspend, resume and timer progress OK');
end;

procedure TProbe.fault_server;
begin
  Inc(handled);
  case scenario of
    1,5: k.active.pp.T := 0;
    2: raise Exception.Create('server failed');
    3: k.trap(K_assert);
  end;
end;

procedure TProbe.faulting;
begin
  k.active.server := @fault_server;
  case scenario of
    1: begin
      k.interrupt(K_trace_ipt);
      k.trap(K_bounds_check);
      history := 'resumed';
    end;
    2,3: k.interrupt(K_mem_vio);
    4: begin k.lock; k.trap(K_halt) end;
    5: raise ERangeError.Create('outside array');
    6: begin k.lock; k.interrupt(K_inv_instr) end;
    7: begin k.active.pp.T := K_int_overflow; k.interrupt($3F) end;
    8: k.interrupt(12);
  end;
  if scenario<>1 then history += 'returned';
end;

procedure TProbe.abort_with_result;
var p: process;
begin
  p := k.active;
  k.memory.WriteWord(p.pp.S,123);
  k.memory.WriteWord(p.pp.S+1,1);
  Inc(p.pp.S,2);
  k.trap(K_abort);
end;

procedure TProbe.interrupts;
const causes: array[1..8] of Integer = (K_halt,K_mem_vio,K_mem_vio,K_halt,
                                      K_bounds_check,K_inv_instr,K_int_overflow,K_halt);
      calls: array[1..8] of Integer = (2,1,1,0,1,0,1,0);
var i,initial: Integer; his: RawByteString; t: task_ptr;
begin
  initial := k.memory.free_words;
  k.set_debug(@debug);
  for i:=1 to High(causes) do begin
    history := ''; handled := 0; scenario := i;
    Assert(k.make_process(a,@faulting,512)=ok);
    k.start(a); k.dispatch;
    Assert((a.pp.T=causes[i]) and (handled=calls[i]));
    k.extract(his,a);
    Assert(Pos('M=800010FB',his)>0);
    Assert(Pos('cause: ['+IntToHex(causes[i],2)+']',his)>0);
    if i in [2..7] then Assert(Pos('returned',history)=0);
    case i of
      1: Assert(history='resumed');
      2: Assert(Pos('server failed',his)>0);
      3: Assert(Pos('Trap handler',his)>0);
      5: Assert(Pos('outside array',his)>0);
      6: Assert(Pos('protected process',history)>0);
      8: Assert((Pos('unexpected interrupt',history)>0) and (Pos('returned',history)>0));
    end;
    Assert(k.rem_process(a)=ok);
  end;
  k.debug_off;
  Assert(k.create_task(t,k.task0)=ok);
  t.status := loaded;
  Assert(k.run(t,@abort_with_result,512)=ok);
  k.send(t.inp[sig_start]^); k.dispatch;
  Assert((t.status=stopped) and (t.res=123));
  k.send(t.inp[sig_kill]^); k.close(t); k.dispatch;
  Assert(k.memory.free_words=initial);
  WriteLn('osKernel: trap dispatch, server faults, register history and ABORT result OK');
end;

procedure TProbe.test;
begin
  k := TKernel.Create;
  try
    scheduler; sync; lifecycle; finalizerTest; hardware; controls; scheduling; protectedWaits; interrupts;
    Assert(k.make_process(a,@compare_kernel,1024)=ok);
    k.start(a); k.dispatch;
    if a.failure<>'' then WriteLn(StdErr,a.failure);
    Assert(a.pp.T=$47); Assert(k.rem_process(a)=ok);
    WriteLn('osKernel primitives: 12/12 VM values OK');
    history := ''; k.set_debug(@debug); k.vis_common; k.vis_area(system_area);
    Assert((Pos('slice',history)>0) and (Pos('area',history)>0));
    k.debug_off;
  finally k.Free end;
end;

begin
  with TProbe.Create do try test finally Free end;
end.
