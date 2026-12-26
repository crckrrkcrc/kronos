"""MX adaptations for the math examples and archived utilities."""
def adapt(name,s):
    if name=='pmWnd.m':
        # Traversal ends above the desktop, which has no enclosing window.
        return s.replace('  dsk:=Window(u^.d.desk);\n  bot:=Window(dsk^.d.bottom);\n  IF (u=NIL) OR ((u=bot) & (dsk=NIL)) OR (u=w^.stop) THEN', '''  IF (u=NIL) OR (u^.d.desk=NIL) OR (u=w^.stop) THEN''').replace('  IF u=bot THEN\n    x_traverse', '''  dsk:=Window(u^.d.desk); bot:=Window(dsk^.d.bottom);
  IF u=bot THEN
    x_traverse''')
    if name in ('dpm.m','dwnd.m'):
        return windows(name,s)
    if name=='cnv.m':
        s=s.replace('  TakeWord(nm);', "  TakeWord(nm); IF nm='' THEN print('usage: cnv model'); HALT END;")
        s=s.replace('PROCEDURE CalcEP', '''PROCEDURE Tag(o: Object): Objects;
CODE 0 mcd.lxb END Tag;
PROCEDURE CalcEP''').replace('FROM Model IMPORT','IMPORT mcd: defCodes; FROM Model IMPORT')
        for n in ('CalcEP','CreTyp','CreChip','CreSig','DoPin'):
            s=s.replace(n+'(o: Object)',n+'(o: Object; info: SYSTEM.WORD)').replace(','+n+');',','+n+',0);')
        return s.replace('FROM SYSTEM','IMPORT SYSTEM; FROM SYSTEM')
    if name=='logic.m':
        s=s.replace('FROM Strings    IMPORT  Len;', 'FROM Strings IMPORT len;')
        s=s.replace('FROM Keyboard   IMPORT  ReadKey;', 'IMPORT Keyboard;')
        s=s.replace('FROM Clock      IMPORT  miliClock;', 'IMPORT tm: Time;')
        s=s.replace('FROM Random     IMPORT  RanGe;', '''VAR seed: INTEGER;
PROCEDURE RanGe(lo,hi: INTEGER): INTEGER;
BEGIN
  seed:=(seed*25173+13849) MOD 65536;
  RETURN lo+(seed DIV 8) MOD (hi-lo+1)
END RanGe;
PROCEDURE ReadKey(): CHAR;
  VAR ch: CHAR;
BEGIN
  REPEAT Keyboard.read(ch);
    IF ch=33c THEN HALT END
  UNTIL (ch='0') OR (ch='1') OR (ch='n') OR (ch='y');
  RETURN ch
END ReadKey;''')
        s=s.replace('FROM Strings    IMPORT  Str0,Str1, Len, App, InsCh, AppStr;', 'FROM Strings IMPORT len, app, insert;')
        s=s.replace('Len(', 'len(').replace('InsCh(f.txt,0)', 'insert(f.txt,0,1)').replace('AppStr(', 'app(')
        s=s.replace('CONST N=70;', '''PROCEDURE App(VAR s: ARRAY OF CHAR; ch: CHAR);
  VAR i: INTEGER;
BEGIN i:=len(s); s[i]:=ch; s[i+1]:=0c END App;
CONST N=70;''').replace('Str0(f.txt);', 'f.txt[0]:=0c;')
        return s.replace('miliClock()', 'tm.sys_time(tm.milisec)').replace('  best:=0;', '  seed:=tm.time() MOD 65536; best:=0;')
    if name=='newcond.m':
        s=s.replace('IMPORT  mm: ModelMisc;', '').replace('IMPORT  tp: pedTopology;', '')
        s=s.replace('IMPORT  Args;', 'IMPORT  Args, Terminal;').replace('IMPORT Model, ModelFS;', 'IMPORT Model, ModelFS, Terminal;')
        # Read v21 segments directly behind the new cFree field. This
        # avoids an overlapping move of the packed segment array.
        s=s.replace('Allocate(o,s+2);','Allocate(o,s+3);').replace('sRead(ADDRESS(o)+2,s);','sRead(ADDRESS(o)+3,s);')
        s=s[:s.index('  IF NOT cdsHeap.Reallocate(c,')]+s[s.index('  fId:=-1;'):]
        s=s.replace('  IF cdsHeap.Reallocate(c,','  IF NOT cdsHeap.Reallocate(c,').replace('SIZE(Model.Segment)+3) THEN END;', 'SIZE(Model.Segment)+3) THEN HALT(1) END;')
        s=s.replace("    Str1(Message,'Reading model - version conflict.');", "    Terminal.print('Expected model version 21, got %d',i); HALT(1);")
        return '(*$U+*)'+s.replace('Table^[','Table[').replace('Table.', 'Table^.')
    if name=='d31g.m':
        import re
        s=s.replace('IF tri>HIGH(body)', 'IF tri>HIGH(poly)')
        s=s.replace('NEW(inp,eof);','NEW(inp,eof+2); inp[eof]:=ASCII.NL; inp[eof+1]:=0c;')
        return '(*$U+*)'+re.sub(r'\b(image|norms|name|poly|body|ints|inp|out)\.(ADR|HIGH)',r'\1^.\2',s)
    if name=='pedGD.m':
        return s.replace('MathLib0','realMath').replace('FROM Terminal','FROM StdIO')
    if name=='orbit.m':
        s=s.replace('FROM RealMath   IMPORT  E, PI, Sin, Cos, Exp;', 'FROM realMath IMPORT pi, sin, cos, exp;')
        s=s.replace('PROCEDURE sin(', 'PROCEDURE csin(').replace('END sin;', 'END csin;').replace('sin(x,y);','csin(x,y);')
        for a,b in [('PI','pi'),('Sin','sin'),('Cos','cos'),('Exp','exp')]: s=s.replace(a,b)
        s=s[:s.index('PROCEDURE cursor')]+s[s.index('PROCEDURE on ;'):]
        s=s.replace('point, cursor,','point,').replace('Clock, Terminal, ', '')
        # play only plots convergence. Neither the manual start routine
        # nor the standalone orbit tracer is called by the original.
        s=(s[:s.index('PROCEDURE orbit(')] +
           s[s.index('PROCEDURE conv?'):s.index('  PROCEDURE start;')] +
           s[s.index('  VAR xx,yy:'):])
        return s.replace('IF Terminal.Read()=0c THEN END;', 'Keyboard.read(ch);').replace(
            'BEGIN\n  play;', 'VAR ch: CHAR; BEGIN\n  play;')
    return s


def windows(name,s):
    if name=='dwnd.m':
        s=s.replace('IMPORT       PCX;', '').replace('IMPORT  rnd: Random;', '')
        s=s[:s.index(' header:')]+s[s.index('   zoom:'):]
        from pathlib import Path
        paper=Path(__file__).with_name('dwnd_paper.inc').read_text()
        s=s[:s.index('PROCEDURE bmv')]+paper+s[s.index('PROCEDURE fill'):]
        s=s.replace('^.inner','^.tool').replace('^.full','^.tool')
        s=s[:s.index('  wm.new')]+'''  wnd.create(w,wnd.desktop,x,y,90,50,{0..3}-{color},{color},wnd.image);
  ASSERT(wnd.done,wnd.error);
'''+s[s.index('  wnd.open  (w)'):]
        s=s.replace('wnd.bottom','wnd.desktop^.bottom').replace('wnd.top','wnd.desktop^.top')
        s=s.replace('wnd.new(w);','wnd.create(w,wnd.desktop,x,y,48,16,{0..2},{3},wnd.image);').replace('wnd.mask(w,{0..2},{3});','')
        s=s.replace('PROCEDURE activate',"""PROCEDURE buttons(w: wnd.WINDOW);
BEGIN
  fill(w);
  wnd.print(w,w^.tool,2,w^.h-13,fnt.font,'+ - x')
END buttons;

PROCEDURE scale(w: wnd.WINDOW; larger: BOOLEAN);
BEGIN
  IF larger & (w^.w<360) THEN wnd.resize(w,w^.w*2,w^.h*2)
  ELSIF NOT larger & (w^.w>45) THEN wnd.resize(w,w^.w DIV 2,w^.h DIV 2)
  END;
  buttons(w)
END scale;

PROCEDURE activate""").replace('  fill(w);\n  IF color','  buttons(w);\n  IF color')
        s=s.replace('      activate(w,x,y)\n',"""      activate(w,x,y);
      IF (w#NIL) & (wnd.locate(x,y)=w) & (y>=w^.y+w^.h-15) THEN
        IF x-w^.x<14 THEN scale(w,TRUE)
        ELSIF x-w^.x<30 THEN scale(w,FALSE)
        ELSIF x-w^.x<44 THEN wnd.dispose(w); w:=NIL END
      END
""")
        s=s.replace('  IF  n=NIL', '  IF (n=wnd.desktop) OR (n=NIL)')
        s=s.replace('  w:=n;', '  w:=n; wnd.ontop(w);')
        s=s.replace('wm.monitor;',"""crs.monitor(20);
      IF key.ready()>0 THEN
        key.read(ch);
        IF ch=33c THEN HALT
        ELSIF ch='n' THEN new(crs.x,crs.y); w:=wnd.desktop^.top
        ELSIF ch='c' THEN Cascade
        ELSIF w#NIL THEN
          IF ch='x' THEN wnd.dispose(w); w:=NIL
          ELSIF ch='m' THEN wnd.move(w,crs.x,crs.y)
          ELSIF (ch='+') OR (ch='-') THEN
            scale(w,ch='+')
          END
        END
      END;""")
        s=s.replace('rnd.random(rand[i])','rand[i]:=(i*113+17) MOD 257')
        s=s[:s.index('  bio.open(f,"PAPER') ]+'  wallpaper;\n'+s[s.index('  color:=3;'):]
        return s
    s=s.replace('IMPORT draw: pmDraw;', 'IMPORT draw: BMG; IMPORT scr: Screen;').replace('IMPORT  rnd: Random;', '')
    s=s.replace('  saveP: draw.PALETTE;', '  screen: draw.BITMAP;').replace('s: draw.COLOR;', 's: scr.COLOR;')
    # The SDL host reads the active Screen palette at each event pump.
    s=s.replace('rnd.random(j); rgb[i]:=j MOD 64','rgb[i]:=(i*37+13) MOD 64')
    s=s.replace('draw.palette','scr.state^.pal')
    s=s.replace('draw.paint(c,j MOD 4,j DIV 4 MOD 4,j DIV 16 MOD 4);','''WITH scr.state^.pal[INTEGER(c)] DO
      r:=j MOD 4; g:=j DIV 4 MOD 4; b:=j DIV 16 MOD 4
    END;
    scr.set_palette(scr.state^.pal,INTEGER(c),1);''')
    s=s.replace('draw.paint(c,s.r,s.g,s.b);','''scr.state^.pal[INTEGER(c)]:=s;
  scr.set_palette(scr.state^.pal,INTEGER(c),1);''')
    s=s.replace('draw.scr','screen')
    # The original demoBMG body is commented out. Keep the empty hook.
    return s[:s.index('PROCEDURE demoBMG(X')]+'''PROCEDURE demoBMG(X,Y,W,H: INTEGER);
BEGIN END demoBMG;
BEGIN
  scr.loophole(scr.bitmap,screen);
'''+s[s.rindex('  pup.setcolors;'):]
