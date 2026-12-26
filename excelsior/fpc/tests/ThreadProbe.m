MODULE ThreadProbe;
IMPORT SYSTEM, Threads, Signals;
VAR main,t,u,v: Threads.THREAD;
    done: BOOLEAN;
    halt,gate,s: Signals.SIGNAL;
    ss: ARRAY [0..1] OF Signals.SIGNAL;
    m: Signals.MUTEX;
    n,x,phase,i: INTEGER;
    log: ARRAY [0..31] OF CHAR;

PROCEDURE worker(SEQ args: SYSTEM.WORD);
BEGIN
  ASSERT(Threads.self()=t);
  ASSERT((HIGH(args)=1) & (args[0]=12) & (args[1]=34));
  phase:=1;
  Signals.wait(gate);
  phase:=2;
  Threads.suspend(Threads.self(),-1);
  phase:=3;
  HALT(23)
END worker;

PROCEDURE parked(SEQ args: SYSTEM.WORD);
BEGIN
  ASSERT(HIGH(args)=-1);
  Signals.acquire(m);
  Signals.wait(gate);
  ASSERT(FALSE)
END parked;

PROCEDURE child(SEQ args: SYSTEM.WORD);
BEGIN
  Threads.suspend(Threads.self(),-1);
  phase:=7
END child;

PROCEDURE timer(SEQ args: SYSTEM.WORD);
BEGIN
  Signals.delay_wait(n,200,gate);
  ASSERT(n=0);
  phase:=8;
  Threads.suspend(Threads.self(),21);
  phase:=9
END timer;

PROCEDURE branch(SEQ args: SYSTEM.WORD);
BEGIN
  Threads.xfork(v,child,512,Signals.null,done); ASSERT(done);
  Threads.suspend(Threads.self(),-1)
END branch;

PROCEDURE finish(SEQ args: SYSTEM.WORD);
BEGIN
  HALT(19)
END finish;

BEGIN
  main:=Threads.self();
  Threads.status(main,n); ASSERT(n=Threads.ready);
  Threads.get_prio(main,x); Threads.set_prio(main,7);
  Threads.get_prio(main,n); ASSERT(n=x);
  Signals.new_signal(halt,0,done); ASSERT(done);
  Signals.new_signal(gate,0,done); ASSERT(done);
  Signals.new_mutex(m,done); ASSERT(done);
  x:=12;
  Threads.xfork(t,worker,1024,halt,done,x,34); ASSERT(done);
  x:=1;
  Threads.rem_thread(t,done); ASSERT(NOT done);
  Threads.delay(1);
  Threads.status(t,n); ASSERT((n=Threads.blocked) & (phase=1));
  ASSERT(Signals.awaited(gate));
  Signals.send(gate);
  Threads.delay(1);
  Threads.status(t,n); ASSERT((n=Threads.suspended) & (phase=2));
  Threads.resume(t);
  Signals.wait(halt);
  Threads.status(t,n); ASSERT((n=Threads.aborted) & (phase=3));
  Threads.cause(t,n); ASSERT(n=23);
  Threads.history(t,log); ASSERT(log="HALT 23");
  Threads.rem_thread(t,done); ASSERT(done & (t=Threads.null));
  Threads.xfork(u,parked,512,Signals.null,done); ASSERT(done);
  Threads.delay(1);
  Signals.delay_acquire(m,0,done); ASSERT(NOT done);
  Threads.abort(u,1);
  ASSERT(NOT Signals.awaited(gate));
  Signals.delay_acquire(m,0,done); ASSERT(done);
  Signals.release(m);
  Threads.rem_thread(u,done); ASSERT(done);
  Threads.xfork(t,branch,512,halt,done); ASSERT(done);
  Threads.delay(1);
  Threads.abort(t,1); Signals.wait(halt);
  Threads.status(v,n); ASSERT(n=Threads.suspended);
  Threads.rem_thread(t,done); ASSERT(NOT done);
  Threads.resume(v); Threads.delay(1);
  ASSERT(phase=7);
  Threads.rem_thread(t,done); ASSERT(done);
  Threads.xfork(t,branch,512,halt,done); ASSERT(done);
  Threads.delay(1); Threads.abort(t,0); Signals.wait(halt);
  Threads.status(v,n); ASSERT(n=Threads.aborted);
  Threads.rem_thread(t,done); ASSERT(done);
  FOR i:=1 TO 64 DO
    Threads.xfork(t,child,512,halt,done); ASSERT(done);
    Threads.suspend(t,-1);
    Threads.status(t,n); ASSERT(n=Threads.suspended);
    Threads.abort(t,0); Signals.wait(halt);
    Threads.rem_thread(t,done); ASSERT(done);
  END;
  Threads.xfork(t,timer,512,halt,done); ASSERT(done);
  Threads.delay(1);
  Threads.suspend(t,-1);
  Signals.send(gate);
  Threads.delay(1);
  Threads.status(t,n); ASSERT((n=Threads.suspended) & (phase=7));
  Threads.resume(t);
  Threads.delay(1); ASSERT(phase=8);
  Signals.wait(halt); ASSERT(phase=9);
  Threads.rem_thread(t,done); ASSERT(done);
  Signals.signal(gate,2); ASSERT(Signals.sendings(gate)=2);
  Signals.alt(s,1,halt,gate); ASSERT(s=gate);
  ss[0]:=halt; ss[1]:=gate;
  Signals.alts(n,1,ss); ASSERT(n=1);
  Signals.delay_wait(n,1,gate); ASSERT(n=-1);
  Signals.broadcast(gate); Signals.clear(gate);
  Signals.rem_mutex(m);
  Signals.rem_signal(gate);
  Signals.rem_signal(halt);
  ASSERT(halt=Signals.null);
  Threads.fork(u,finish,-1,done); ASSERT(NOT done);
  Threads.xfork(t,child,512,Signals.null,done); ASSERT(done);
  Threads.fork(u,finish,512,done); ASSERT(done);
  Threads.delay(500);
  ASSERT(FALSE)
END ThreadProbe.
