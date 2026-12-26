MODULE graphedge;
IMPORT SYSTEM, bm: BMG, f: Fonts, sc: Screen, io: StdIO;

VAR pixels: ARRAY [0..15] OF BITSET;
    map: bm.BMD;
    tool: bm.TOOL;
    surface: bm.BITMAP;
    a,b: bm.BLOCK;
    i: INTEGER;
    font: f.FONT;

PROCEDURE sample(VAL key: ARRAY OF CHAR; v: INTEGER);
BEGIN io.print("GREF %s %d\n",key,v) END sample;

PROCEDURE metrics(VAL name: ARRAY OF CHAR);
BEGIN
  f.read(font,name);
  ASSERT(f.done);
  sample("w",font^.W); sample("h",font^.H);
  sample("base",font^.bline); sample("words",font^.size);
  f.unpack(font); sample("unpack",ORD(f.done));
  sample("state",INTEGER(font^.state)); sample("rows",font^.size);
  f.dispose(font)
END metrics;

PROCEDURE dump(VAL key: ARRAY OF CHAR);
  VAR i: INTEGER;
BEGIN
  FOR i:=0 TO 15 DO sample(key,INTEGER(pixels[i])) END
END dump;

BEGIN
  surface:=SYSTEM.ADR(map);
  map.W:=64; map.H:=8; map.WPL:=2;
  map.mask:={0}; map.layers[0]:=SYSTEM.ADR(pixels);
  tool.mode:=bm.rep; tool.mask:={0}; tool.color:={0}; tool.back:={};
  tool.clip.x:=0; tool.clip.y:=0; tool.clip.w:=64; tool.clip.h:=8;
  tool.zX:=0; tool.zY:=0;
  FOR i:=0 TO 15 DO pixels[i]:={} END;
  bm.line(surface,tool,30,7,34,7);
  tool.mode:=bm.xor;
  bm.line(surface,tool,31,7,33,7);
  bm.line(surface,tool,2,-4,2,18);
  bm.line(surface,tool,4,0,12,6);
  dump("lines");
  bm.erase(surface);
  tool.mode:=bm.rep;
  bm.rect(surface,tool,36,5,29,1);
  tool.mode:=bm.xor;
  bm.frame(surface,tool,31,0,39,6);
  dump("boxes");
  tool.mode:=bm.rep; tool.color:={};
  bm.scroll(surface,tool,2,-1); dump("scroll");
  tool.color:={0};
  a.x:=4; a.y:=2; a.w:=12; a.h:=8;
  b.x:=2; b.y:=3; b.w:=9; b.h:=3;
  bm.cross(a,a,b);
  sample("x",a.x); sample("y",a.y); sample("w",a.w); sample("h",a.h);
  sample("fw",f.font^.W); sample("fh",f.font^.H);
  sample("width",bm.width(f.font,"abc")); sample("margin",bm.margin(f.font,"abc"));
  f.new(font,33,12,"A","Z",{}); sample("bad",ORD(f.done)); sample("err",f.error);
  f.new(font,8,12,"A","Z",{}); sample("ok",ORD(f.done)); sample("size",font^.size);
  f.dispose(font);
  bm.erase(surface);
  tool.mode:=bm.rep;
  bm.write(surface,tool,0,0,f.font,"ABC",0,3);
  dump("glyphs");
  f.read(font,"/usr1/pm.fnt"); sample("read",ORD(f.done));
  IF f.done THEN
    sample("pmw",font^.W); sample("pmh",font^.H);
    sample("length",bm.lenght(font,"Test 123"));
    sample("pwidth",bm.width(font,"Test 123")); sample("pmargin",bm.margin(font,"Test 123"));
    f.dispose(font)
  END;
  metrics("/usr1/bcpm.fnt"); metrics("/usr1/bcdesk1.fnt");
  metrics("/usr1/bcdesk2.fnt"); metrics("/usr1/bcspec.fnt");
  sample("screen",ORD(sc.done)); sample("sw",sc.state^.W); sample("sh",sc.state^.H);
  sc.nop; sample("attached",ORD(sc.done));
  sample("width",sc.state^.W); sample("height",sc.state^.H);
  sample("type",sc.state^.type); sample("rgb",sc.state^.RGB); sample("bpp",sc.state^.bpp);
  sc.set_ldcx(17); sample("xshift",sc.state^.ldcx);
  sc.set_ldcy(3); sample("yshift",sc.state^.ldcy);
  sc.set_ldcx(512); sample("bounds",ORD(sc.done)); sample("err",sc.error);
  sc.set_palette(sc.state^.pal,0,16); sample("palette",ORD(sc.done));
  sc.refresh(-1,0,2,2); sample("refresh",sc.error);
  sc.refreshw(0,0,2,2); sample("refreshw",sc.error);
  io.print("GREF done\n")
END graphedge.
