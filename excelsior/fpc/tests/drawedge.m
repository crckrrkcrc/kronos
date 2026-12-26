MODULE drawedge;
IMPORT SYSTEM, b: BMG, f: Fonts, s: Screen, w: pmWnd, io: StdIO;
VAR map: b.BMD; m: b.BITMAP; t: b.TOOL; r: b.BLOCK;
    bits: ARRAY [0..15] OF BITSET;
    pat: ARRAY [0..1] OF SYSTEM.WORD;
    xy: ARRAY [0..5] OF INTEGER;
    roll: SYSTEM.WORD; a: SYSTEM.ADDRESS; p,i: INTEGER;
    font: f.FONT;
    win,src: w.WINDOW;
    hits: INTEGER;

PROCEDURE out(VAL key: ARRAY OF CHAR; v: INTEGER);
BEGIN io.print("DREF %s %d\n",key,v) END out;

PROCEDURE dump(VAL key: ARRAY OF CHAR);
  VAR j: INTEGER;
BEGIN
  FOR j:=0 TO 15 DO out(key,INTEGER(bits[j])) END;
  b.erase(m)
END dump;

PROCEDURE paint(v: w.WINDOW; x,y,width,height: INTEGER);
BEGIN INC(hits) END paint;

BEGIN
  map.W:=32; map.H:=16; map.WPL:=1; map.mask:={0};
  map.layers[0]:=SYSTEM.ADR(bits); m:=SYSTEM.ADR(map);
  t.mask:={0}; t.color:={0}; t.back:={}; t.mode:=b.rep;
  t.zX:=0; t.zY:=0; t.clip.x:=0; t.clip.y:=0; t.clip.w:=32; t.clip.h:=16;
  b.erase(m);
  b.circle(m,t,7,7,5); b.circlef(m,t,22,8,5); dump("circle");
  b.ring(m,t,7,7,2,6); b.trif(m,t,16,2,28,2,22,12); dump("ring");
  b.ellipse0(m,t,7,7,6,4); b.ellipse0f(m,t,23,7,6,4); dump("ellipse");
  b.arc(m,t,2,7,8,7,2,13,6); b.arc3(m,t,17,7,22,12,27,7); dump("arc");
  r.x:=2; r.y:=1; r.w:=12; r.h:=6;
  pat[0]:=5; pat[1]:=10;
  b.pattern(m,t,r,4,2,pat);
  b.bblt(m,t,16,4,m,t,r);
  r.y:=9; b.fill(m,t,r,4,5,10);
  r.x:=17; b.grid(m,t,r,3,2); dump("pattern");
  xy[0]:=2; xy[1]:=2; xy[2]:=2; xy[3]:=6; xy[4]:=10; xy[5]:=6;
  b.polyline1(m,t,xy); b.polyline0(m,t,18,3,25,3,25,8);
  roll:=-1; b.dline(m,t,4,9,13,12,roll);
  dump("lines");
  b.offset(m,17,5,0,a,p); out("offset",p);
  s.attach("/dev/missing"); out("missing",ORD(s.done));
  s.attach("/dev/scr0"); out("attach",ORD(s.done));
  s.op(42); out("op",ORD(s.done)); out("error",s.error);
  f.read(font,"/usr1/pm.fnt"); f.unpack(font); f.pack(font);
  out("pack",ORD(f.done)); out("state",INTEGER(font^.state));
  f.write(font,"/usr1/test.fnt"); out("write",ORD(f.done)); f.dispose(font);
  f.read(font,"/usr1/test.fnt"); out("read",ORD(f.done));
  IF f.done THEN out("width",b.width(font,"Test 123")); f.dispose(font) END;
  w.new(win); w.resize(win,32,16); w.mask(win,{0,1},{1,2});
  out("fore",INTEGER(win^.fore)); out("back",INTEGER(win^.back));
  w.object(win,45); w.manager(win,23); out("object",INTEGER(win^.obj)); out("mgr",INTEGER(win^.mgr));
  w.new(src); w.resize(src,32,16);
  w.hline(src,t,1,3,8); w.vline(src,t,5,2,9); w.dline(src,t,2,1,5,8,roll);
  w.grid(src,t,r,2,2); w.pattern(src,t,r,4,2,pat); w.fill(src,t,r,4,5,10);
  w.circle(src,t,7,7,5); w.circlef(src,t,7,7,5); w.ring(src,t,7,7,2,5);
  w.trif(src,t,1,1,8,1,4,8); w.arc(src,t,2,7,8,7,2,13,6); w.arc3(src,t,17,7,22,12,27,7);
  w.bblt(win,t,2,2,src,t,r); out("blit",ORD(w.done));
  w.open(win); w.mode(win,w.normal);
  hits:=0; w.painter(win,paint); w.refreshbox(win,0,0,8,8); out("paint",hits);
  w.boarder(win,paint); w.refreshboard(win,0,0,8,8); out("board",hits);
  w.savebox(win,0,0,8,8); w.image(win,FALSE); out("image",ORD(win^.image));
  w.image(win,TRUE); w.close(win); w.dispose(win);
  io.print("DREF done\n")
END drawedge.
