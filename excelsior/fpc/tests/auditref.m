MODULE auditref;
IMPORT k: osKernel;
IMPORT d: defTasks;
IMPORT io: StdIO;
VAR p,me: k.process; t: k.task_ptr; done,started: k.signal_rec;
    x,prio,lookup,id: INTEGER; s: STRING; priv: BOOLEAN;
    bytes: ARRAY [0..4] OF CHAR;

PROCEDURE inspect;
  VAR name,data: STRING; private: BOOLEAN;
BEGIN
  k.send(started);
  lookup:=k.show_env(k.self(),0,0,name,data,private)
END inspect;

BEGIN
  me:=k.active();
  ASSERT(k.make_process(p,inspect,512)=0);
  p^.halt:=NIL;
  k.stop(p,TRUE);
  io.print("AUD stop %d\n",p^.pp^.T);
  ASSERT(k.rem_process(p)=0);

  ASSERT(k.make_process(p,inspect,512)=0);
  p^.halt:=NIL;
  prio:=me^.prio; k.set_prio(me,-1);
  k.suspend(p,0); x:=p^.status;
  k.stop(p,TRUE);
  k.set_prio(me,prio);
  io.print("AUD suspend %d\n",x);
  ASSERT(k.rem_process(p)=0);

  bytes[0]:='A'; bytes[1]:=0c; bytes[2]:='B'; bytes[3]:='C'; bytes[4]:=0c;
  ASSERT(k.put_str(k.self(),"AUDIT",bytes,TRUE)=0);
  ASSERT(k.get_env(k.self(),0,"AUDIT",s,priv)=0);
  io.print("AUD put_str %d\n",HIGH(s)+1);
  ASSERT(k.del_env(k.self(),"AUDIT")=0);

  ASSERT(k.make_process(p,inspect,512)=0);
  k.ini_signal(done,{},0); p^.halt:=REF(done,k.signal_ptr);
  t:=k.self(); k.acquire(t^.lock);
  k.ini_signal(started,{},0); k.set_prio(p,-1);
  k.start(p); k.wait(started); x:=p^.status;
  k.release(t^.lock); k.wait(done);
  io.print("AUD show_env %d\n",x);
  ASSERT(k.rem_process(p)=0);

  ASSERT(k.create(t,k.self())=0);
  io.print("AUD copy_env %d\n",k.copy_env(t,NIL));
  k.send(t^.inp[d.kill]^); k.wait(t^.out[d.kill]^);
  k.papa(t,id);
  io.print("AUD papa %d\n",ORD(id=me^.task^.id));
  k.close(t);
  io.print("AUD done\n")
END auditref.
