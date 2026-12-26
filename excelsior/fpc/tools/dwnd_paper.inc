VAR paper: bmg.BMD;

PROCEDURE ground(w: wnd.WINDOW; x,y,cx,cy: INTEGER);
  VAR b: bmg.BLOCK;
BEGIN
  b.x:=x; b.y:=y; b.w:=cx; b.h:=cy;
  bmg.bblt(B,T,x,y,SYSTEM.ADR(paper),T,b)
END ground;

PROCEDURE wallpaper;
  VAR file: bio.FILE; i: INTEGER;
BEGIN
  bio.open(file,'paper.raw','r'); IF NOT bio.done THEN RETURN END;
  paper.W:=480; paper.H:=360; paper.WPL:=15; paper.mask:={0..3};
  FOR i:=0 TO 7 DO paper.layers[i]:=NIL END;
  FOR i:=0 TO 3 DO
    mem.allocate(paper.layers[i],5400); IF paper.layers[i]=NIL THEN HALT(1) END;
    bio.read(file,paper.layers[i],21600); IF NOT bio.done THEN HALT(bio.error) END
  END;
  bio.close(file);
  wnd.painter(wnd.desktop,ground);
  wnd.refresh(wnd.desktop)
END wallpaper;

