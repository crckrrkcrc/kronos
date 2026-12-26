MODULE pminput;
IMPORT SYSTEM, p: CPD, w: pmWnd, m: pmWM, c: pmCrs;
VAR v: m.WINDOW; dx,dy: INTEGER; k: BITSET; saved: p.STATUS; info: p.STATE;
BEGIN
  p.nop; ASSERT(p.done & (p.state^.nokeys=3));
  p.wait(0); ASSERT(p.done);
  p.read(dx,dy,k); ASSERT((dx=5) & (dy=-2) & (k={}));
  c.move(20,20); c.read(dx,dy);
  ASSERT((dx=22) & (dy=24) & (c.x=20) & (c.y=20));
  ASSERT(p.state^.keys={2});
  c.monitor; ASSERT(p.state^.keys={});
  m.new(v); w.resize(v,120,80); w.move(v,10,10);
  m.button(v,5,m.luc,20,-14,30,12); w.open(v);
  m.monitor;
  ASSERT((m.active=v) & (m.abutton=5) & m.pressed(v,5));
  ASSERT(p.ready()=0);
  p.wait(0); ASSERT(NOT p.done);
  m.dispose(v);
  p.attach("/dev/absent"); ASSERT(NOT p.done);
  p.attach("/dev/mou0"); ASSERT(p.done);
  p.ioctl(0,SYSTEM.ADR(info)); ASSERT(p.done & (info^.nokeys=3));
  saved:=p.state^; saved.x:=7; saved.keys:={1};
  p.restore(saved); ASSERT(p.done & (p.state^.x=7));
  p.ioctl(1); ASSERT(p.done & (p.state^.keys={}));
  p.ioctl(2,SYSTEM.ADR(saved)); ASSERT(p.done & (p.state^.keys={1}));
  p.ioctl(42); ASSERT(NOT p.done); p.reset
END pminput.
