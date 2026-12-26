MODULE fmtref;
IMPORT probe: FmtProbe;
IMPORT s: Strings;
IMPORT io: StdIO;
VAR b: ARRAY [0..399] OF CHAR;
    tiny: ARRAY [0..5] OF CHAR;
    p, n: INTEGER; ok: BOOLEAN; r: REAL;

PROCEDURE dump(VAL a: ARRAY OF CHAR);
  VAR i: INTEGER;
BEGIN
  io.print("FMT ");
  FOR i:=0 TO s.len(a)-1 DO io.print("%02h",ORD(a[i])) END;
  io.print("!\n")
END dump;

BEGIN
  s.print(b,"%d|%+05d|% 4d|%.0d|%.4d",-123,42,7,0,17); dump(b);
  s.print(b,"%#h|%H|%x|%#X|%b|%#o|%i",255,255,255,255,63,7,5); dump(b);
  s.print(b,"%h|%d|%i",-1,80000000h,80000000h); dump(b);
  s.print(b,"%{}|%{}|%{}",0,103,80000001h); dump(b);
  s.print(b,"[%|8s][%-6.3s][%*.*.*s]","abc","Hello",6,3,2,"abcdefgh"); dump(b);
  s.print(b,"%%:%q:%d:%s",3); dump(b);
  s.print(b,"%.3c|%c|%s",'+',101c,"Привет"); dump(b);
  s.print(b,"a\nb\rc\ld\ee\gf\\z\q"); dump(b);
  s.print(b,"[%f][%+.2f][%#.0f][%e][%E]",1.25,-1.239,3.25,25.,0.5); dump(b);
  s.print(b,"[%g][%g][%G][%.4g]",0.,120.,12345.,0.0123); dump(b);
  s.print(tiny,"abc"); s.append(tiny,"-%d",42); dump(tiny);
  p:=2; s.image(tiny,p,"XYZXYZ"); dump(tiny);
  s.print(b,"pos=%d",p); dump(b);
  s.print(b,"%.140c",'*'); s.append(b,"/%d",7); dump(b);
  p:=0; s.iscan(n," -17b",p,ok); s.print(b,"%d/%d/%d",n,p,ORD(ok)); dump(b);
  p:=0; s.iscan(n,"0FFh!",p,ok); s.print(b,"%d/%d/%d",n,p,ORD(ok)); dump(b);
  r:=7.; p:=0; s.rscan(r," -1.25E+2!",p,ok); s.print(b,"%f/%d/%d",r,p,ORD(ok)); dump(b);
  r:=7.; p:=0; s.rscan(r,"42",p,ok); s.print(b,"%f/%d/%d",r,p,ORD(ok)); dump(b);
  r:=7.; p:=0; s.rscan(r,"oops",p,ok); s.print(b,"%f/%d/%d",r,p,ORD(ok)); dump(b);
  s.copy(b,"abcdef"); s.move(b,1,b,0,5); dump(b);
  probe.render(b,42); dump(b)
END fmtref.
