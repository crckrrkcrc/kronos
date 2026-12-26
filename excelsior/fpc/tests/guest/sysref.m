MODULE sysref;
IMPORT t: Time;
IMPORT s: Statistics;
IMPORT l: lowLevel;
IMPORT io: StdIO;
VAR a,b,c: INTEGER;
    data: ARRAY [0..3] OF INTEGER;
BEGIN
  s.get(s.os_vers,a); s.get(0,b);
  io.print("SYS %d %d %d\n",a,b,l.cpu);
  l.fill(data,17); a:=data[3]; l.zero(data);
  io.print("SYS %d %d %d\n",a,data[0],data[3]);
  io.print("SYS %d %d %d\n",t.eval(t.tick,1,t.milisec),t.eval(t.milisec,21,t.tick),t.eval(t.microsec,1,t.sec));
  io.print("SYS %d %d %d\n",t.eval(t.sec,61,t.minute),t.eval(t.minute,1,t.sec),t.eval(t.hour,1,t.minute));
  a:=t.pack(2000,2,29,23,59,59);
  io.print("SYS %d %d %d\n",t.day(0),a,t.day(a));
  t.scan_date(b,"29/02/2000",TRUE);
  io.print("SYS %d %d %d\n",b,t.pack(2001,2,29,0,0,0),t.pack(1986,1,1,0,0,0));
END sysref.
