MODULE schedref;
IMPORT sys: SYSTEM;
IMPORT t: Threads;
IMPORT s: Signals;
IMPORT io: StdIO;

VAR gate: ARRAY [0..1] OF s.SIGNAL;
    halted: s.SIGNAL;
    workers: ARRAY [0..1] OF t.THREAD;
    trace: ARRAY [0..11] OF INTEGER;
    n,i,cause: INTEGER;
    done: BOOLEAN;

PROCEDURE worker(SEQ args: sys.WORD);
  VAR id,k,value: INTEGER;
BEGIN
  id:=args[0]; value:=(id+1)*100;
  FOR k:=1 TO 6 DO
    s.wait(gate[id]);
    INC(value); trace[n]:=value; INC(n);
    s.send(gate[1-id])
  END
END worker;

BEGIN
  n:=0;
  s.new_signal(halted,0,done); ASSERT(done);
  FOR i:=0 TO 1 DO s.new_signal(gate[i],0,done); ASSERT(done) END;
  FOR i:=0 TO 1 DO
    t.xfork(workers[i],worker,2048,halted,done,i); ASSERT(done)
  END;
  s.send(gate[0]);
  s.wait(halted); s.wait(halted);
  FOR i:=0 TO 1 DO t.rem_thread(workers[i],done); ASSERT(done) END;
  FOR i:=0 TO n-1 DO io.print("RUN %d\n",trace[i]) END;
  s.delay_wait(cause,40,gate[1]); io.print("RUN %d\n",cause);
  s.delay_wait(cause,40,gate[0]); io.print("RUN %d\n",cause);
  FOR i:=0 TO 1 DO s.rem_signal(gate[i]) END;
  s.rem_signal(halted)
END schedref.
