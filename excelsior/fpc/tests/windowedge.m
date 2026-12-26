MODULE windowedge;
IMPORT io: StdIO;
IMPORT w: pmWnd;
IMPORT s: Screen;
IMPORT b: BMG;

VAR a,c: w.WINDOW; map: b.BITMAP;

BEGIN
  s.nop; ASSERT(s.done);
  s.loophole(s.bitmap,map); ASSERT(s.done);
  ASSERT((map^.W=512) & (map^.H=512));
  ASSERT((w.scrW=480) & (w.scrH=360));
  w.new(a); w.new(c); ASSERT(w.done);
  ASSERT(a^.closed & c^.closed);
  w.resize(a,24,18); w.move(a,5,5);
  w.resize(c,12,10); w.move(c,12,10);
  a^.full.color:={0}; c^.full.color:={1};
  w.rect(a,a^.full,0,0,23,17); w.rect(c,c^.full,0,0,11,9);
  w.open(a); w.open(c);
  ASSERT(w.locate(12,10)=c);
  ASSERT((w.dw(c)=a) & (w.up(a)=c));
  ASSERT(w.upperthen(c,a));
  w.onbottom(c); ASSERT(w.locate(12,10)=a);
  w.ontop(c); ASSERT(w.locate(12,10)=c);
  w.move(c,40,10); ASSERT(w.locate(12,10)=a);
  w.inner(c,2,1,7,6);
  c^.inner.color:={2}; w.line(c,c^.inner,-1,0,10,0);
  w.close(c); ASSERT(w.locate(40,10)=w.desktop);
  w.open(c); ASSERT(w.locate(40,10)=c);
  io.print("Windows OK\n")
END windowedge.
