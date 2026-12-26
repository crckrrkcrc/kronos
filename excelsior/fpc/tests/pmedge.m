MODULE pmedge;
IMPORT SYSTEM, w: pmWnd, c: pmCrs, m: pmWM, io: StdIO;
VAR v,other: m.WINDOW; r: w.BLOCK; a: ARRAY [0..1] OF SYSTEM.WORD;
BEGIN
  ASSERT(c.cur=c.arrow);
  c.move(-10,500); ASSERT((c.x=0) & (c.y=359));
  c.style(c.cross); ASSERT(c.done & (c.color={0,3}));
  c.style(12); ASSERT(NOT c.done);
  a[0]:=1; a[1]:=2;
  c.define(1,0,0,2,a); c.setcolor(1,{1}); c.style(1);
  ASSERT(c.done & (c.color={1}));
  r.x:=12; r.y:=16; r.w:=40; r.h:=30;
  c.setclip(1,r); c.move(100,0); ASSERT((c.x=100) & (c.y=6));
  c.style(c.arrow); c.style(1); c.move(100,0); ASSERT((c.x=51) & (c.y=16));
  c.toggle(TRUE); ASSERT(c.on); c.toggle(FALSE);
  c.style(c.arrow);
  m.new(v); ASSERT(m.done);
  m.disable(v); m.enable(v);
  w.resize(v,100,60);
  ASSERT((v^.inner.zX=4) & (v^.inner.zY=4));
  ASSERT((v^.inner.clip.w=92) & (v^.inner.clip.h=41));
  m.button(v,7,m.luc,20,-13,40,11);
  m.buttoncolors(v,7,{0},{1},{2});
  m.print(v,7,m.ssfont,"%c",m.ssmove);
  ASSERT(m.done & NOT m.pressed(v,7));
  m.toggle(v,7,TRUE); ASSERT(m.pressed(v,7));
  m.toggle(v,8,TRUE); ASSERT(NOT m.done);
  w.new(other); m.dispose(v); ASSERT(v=NIL);
  io.print("Desktop OK\n")
END pmedge.
