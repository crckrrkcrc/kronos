MODULE arrref;
IMPORT a: ArrProbe;
IMPORT s: Strings;
IMPORT io: StdIO;
VAR b: ARRAY [0..5] OF CHAR;
    i: INTEGER;
    ok: BOOLEAN;
BEGIN
  io.print("ARR %d %d %d\n",a.exercise(),a.relay(),a.total(3,1,4));
  io.print("ARR %d %d %d\n",a.last(7),a.last(3,5,11),a.relay(2,3));
  s.copy(b,"abcdefg");
  io.print("ARR %d %d %d\n",s.len(b),ORD(b[4]),ORD(b[5]));
  s.delete(b,1,3); s.app(b,"fg");
  io.print("ARR %d %d %d\n",s.len(b),ORD(b[1]),ORD(b[3]));
  s.insert(b,1,2); i:=1; s.skip(b,i,' ');
  io.print("ARR %d %d %d\n",s.len(b),i,ORD(b[5]));
  s.search(b,i,'f'); s.scan(b,i,"fg",ok);
  io.print("ARR %d %d %d\n",i,ORD(ok),ORD(b[0]));
  s.sub_str(b,"0123456",2,3); s.replace(b,"XY",1,2);
  io.print("ARR %d %d %d\n",s.len(b),ORD(b[0]),ORD(b[2]));
  s.sub_arr(b,"0123456",3,2);
  io.print("ARR %d %d %d\n",s.len(b),ORD(b[0]),ORD(b[1]))
END arrref.
