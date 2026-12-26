MODULE kernelref;
IMPORT k: osKernel;
IMPORT io: StdIO;
VAR s,t: k.signal_rec; m: k.mutex_rec;
    a: ARRAY [0..2] OF k.signal_ptr;
    id,x: INTEGER; data: STRING; priv: BOOLEAN;
BEGIN
  k.ini_signal(s,{},-1); k.ini_signal(t,{},0);
  io.print("KREF %d\n",s.cou);
  k.signal(s,3); k.wait(s); k.broadcast(s);
  io.print("KREF %d\n",s.cou);
  a[0]:=NIL; a[1]:=REF(t,k.signal_ptr); a[2]:=REF(s,k.signal_ptr);
  io.print("KREF %d\n",k.alt_wait(2,a));
  k.wait(s);
  io.print("KREF %d\n",k.alt_wait(2,a));
  k.ini_mutex(m); k.acquire(m);
  ASSERT(k.acquire_del(0,m));
  io.print("KREF %d\n",m.cou);
  k.release(m); k.release(m);
  io.print("KREF %d\n",m.cou);
  x:=k.put_str(k.self(),"KTEST","abcd",TRUE);
  io.print("KREF %d\n",x);
  x:=k.get_env(k.self(),-1,"KTEST",data,priv);
  io.print("KREF %d\n",HIGH(data));
  io.print("KREF %d\n",ORD(priv));
  io.print("KREF %d\n",k.del_env(k.self(),"KTEST"));
  io.print("KREF %d\n",k.del_env(k.self(),"KTEST"));
  k.papa(k.task0,id); io.print("KREF %d\n",id);
  io.print("KREF done\n")
END kernelref.
