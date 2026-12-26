VAR clipboard: md.VIEW;

PROCEDURE label(e: EDITOR; x,y: INTEGER);
  VAR s: ARRAY [0..31] OF CHAR; n: INTEGER; ch: CHAR;
BEGIN
  FOR n:=0 TO HIGH(s) DO s[n]:=0c END;
  n:=0;
  LOOP
    wm.print(e^.o,_name,pm.font,'%s_',s);
    Keyboard.read(ch);
    IF ch=33c THEN putname(e); RETURN END;
    IF (ch=15c) OR (ch=12c) OR (ch=36c) THEN EXIT END;
    IF ((ch=10c) OR (ch=177c) OR (ch=210c)) & (n>0) THEN
      DEC(n); s[n]:=0c
    ELSIF (ch>=' ') & (ch<177c) & (n<HIGH(s)) THEN
      s[n]:=ch; INC(n)
    END
  END;
  putname(e);
  IF n>0 THEN md.instxt(e^.v,x,y,x,y,e^.t,s) END
END label;

PROCEDURE key(ch: CHAR);
  VAR o: wn.WINDOW; e: EDITOR; b: wn.BLOCK;
      x,y: INTEGER; v: md.VIEW;
BEGIN
  o:=wn.top;
  LOOP
    IF o=NIL THEN RETURN END;
    e:=o^.obj;
    IF (e#NIL) & (e^.type=type) THEN EXIT END;
    o:=wn.dw(o)
  END;
  CASE ch OF
  |'1','2','3','4': e^.t:=ORD(ch)-ORD('0')
  |'+': zoomin(e)
  |'-': zoomout(e)
  |200c: scroll(e,0,1)
  |201c: scroll(e,0,-1)
  |202c: scroll(e,1,0)
  |203c: scroll(e,-1,0)
  |'b','d','c','v','t','x':
    pointxy(o,x,y);
    IF (x<0) OR (x>=o^.inner.clip.w) OR (y<0) OR (y>=o^.inner.clip.h) THEN
      x:=o^.inner.clip.w DIV 2; y:=o^.inner.clip.h DIV 2
    END;
    scalepoint(e,b.x,b.y,x,y); b.w:=8; b.h:=4;
    IF (b.x<0) OR (b.y<0) OR (b.x>65528) OR (b.y>65532) THEN RETURN END;
    IF ch='b' THEN md.insbox(e^.v,e^.t,b)
    ELSIF ch='t' THEN label(e,b.x,b.y); RETURN
    ELSIF ch='x' THEN md.deltxt(e^.v,b.x,b.y)
    ELSIF ch='d' THEN md.delete(e^.v,b.x,b.y)
    ELSIF ch='c' THEN
      IF clipboard#NIL THEN md.dispose(clipboard) END;
      md.cut(clipboard,e^.v,b)
    ELSIF clipboard#NIL THEN md.paste(e^.v,clipboard,b)
    ELSE RETURN END;
    IF NOT md.done THEN HALT(md.error) END
  |'w':
    md.write(e^.v,'work.top'); IF NOT md.done THEN RETURN END;
    md.setname(e^.v,'work.top'); putname(e)
  |'r':
    v:=NIL; md.read(v,'work.top'); IF NOT md.done THEN RETURN END;
    md.dispose(e^.v); e^.v:=v;
    md.setname(v,'work.top'); md.setwindow(v,o);
    md.setview(v,0,0,1); putname(e)
  ELSE
  END
END key;

