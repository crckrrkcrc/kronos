(* Hosted keyboard commands. Each project owns its selection and start point. *)
PROCEDURE route(wn: wnd.WINDOW; ch: CHAR);
  VAR p: PROJECT; x,y,w,h,r: INTEGER; name: STRING128;
      top: wld.TOPOLOGY; box,seg: wld.SEGMENT; wire: wld.WIRE;
      short,wrapped: BOOLEAN;

  PROCEDURE pad(select: BOOLEAN): BOOLEAN;
    VAR it: wld.ITERBOX; link,nearest: wld.SIGNAL; pt: wld.TOPOLOGY;
        dx,dy,d,best,bx,by: INTEGER;
  BEGIN
    top.size:=p^.scale;
    wld.pack(box,top);
    nearest:=wld.snull; best:=MAX(INTEGER);
    IF wld.first_in_box(seg,box,link,it,p^.main,TRUE) THEN
      REPEAT
        wld.unpack(seg,pt);
        IF (pt.vsize>0) & (p^.side IN pt.layer) & (select OR (link=p^.net)) THEN
          dx:=pt.x1-x; dy:=pt.y1-y; d:=dx*dx+dy*dy;
          r:=pt.size+p^.scale;
          IF (d<best) & (d<=r*r) THEN
            best:=d; bx:=pt.x1; by:=pt.y1; nearest:=link
          END
        END
      UNTIL NOT wld.next_in_box(seg,box,link,it)
    END;
    IF nearest=wld.snull THEN RETURN FALSE END;
    IF select THEN
      wld.sig_name(nearest,name);
      IF (name="..free..") OR (name="") THEN RETURN FALSE END;
      IF NOT wld.first_sig(link,p^.nets,p^.main) THEN RETURN FALSE END;
      WHILE link#nearest DO
        IF NOT wld.next_sig(link,p^.nets) THEN RETURN FALSE END
      END;
      p^.net:=nearest;
      tty.print("PWB pad %s %d %d\n",name,bx,by)
    END;
    x:=bx; y:=by; RETURN TRUE
  END pad;
BEGIN
  p:=wn^.obj;
  IF (p^.main=wld.mnull) OR p^.icon OR (p^.scale<=0) THEN RETURN END;
  IF ch='W' THEN
    IF (p^.fname="") OR (p^.fname=UNTIT) THEN info(wn,"Use Files / Save As"); RETURN END;
    wld.write_mdl(p^.main,p^.fname);
    IF NOT wld.done THEN wld_error(SAVE); RETURN END;
    info(wn,"Saved %s",p^.fname); tty.print("PWB saved %s\n",p^.fname); RETURN
  END;
  IF ch='C' THEN p^.drawing:=FALSE; info(wn,"Stopped"); RETURN END;
  IF ch='L' THEN p^.side:=1-p^.side; p^.drawing:=FALSE END;
  IF (ch='N') OR (p^.net=wld.snull) THEN
    p^.drawing:=FALSE;
    wrapped:=FALSE;
    LOOP
      IF (p^.net=wld.snull) OR NOT wld.next_sig(p^.net,p^.nets) THEN
        IF wrapped OR NOT wld.first_sig(p^.net,p^.nets,p^.main) THEN
          p^.net:=wld.snull; info(wn,"No named nets"); RETURN
        END;
        wrapped:=TRUE
      END;
      wld.sig_name(p^.net,name);
      IF (name#"..free..") & (name#"") THEN EXIT END
    END
  ELSE wld.sig_name(p^.net,name) END;
  IF (ch='N') OR (ch='L') THEN info(wn,"%s L%d",name,p^.side); RETURN END;
  x:=(crs.x-wn^.x-wn^.inner.zX)*p^.scale+p^.ldcx;
  y:=(crs.y-wn^.y-wn^.inner.zY)*p^.scale+p^.ldcy;
  wld.mdl_get_size(p^.main,w,h);
  IF (x<0) OR (y<0) OR (x>w) OR (y>h) THEN info(wn,"Outside board"); RETURN END;
  top.x1:=x; top.y1:=y; top.x2:=x; top.y2:=y;
  top.layer:={p^.side}; top.vsize:=0; top.fixed:=FALSE;
  IF ch='D' THEN
    p^.drawing:=FALSE;
    top.size:=p^.scale; wld.pack(box,top); wld.sig2wire(p^.net,wire);
    IF wld.first_seg(seg,box,wire) THEN
      REPEAT
        wld.unpack(seg,top); r:=top.size+p^.scale;
        IF NOT top.fixed & (top.vsize=0) & (p^.side IN top.layer) &
           (wld.len(top.x1,top.y1,top.x2,top.y2,x,y)<=r*r) THEN
          wld.del_seg(wire);
          IF NOT wld.done THEN wld_error("Delete"); RETURN END;
          refresh(wn,wn^.inner.clip); info(wn,"Deleted %s",name);
          tty.print("PWB deleted %s\n",name); RETURN
        END
      UNTIL NOT wld.next_seg(seg,box,wire)
    END;
    info(wn,"No track on %s",name); RETURN
  END;
  IF ch='A' THEN
    p^.drawing:=FALSE;
    IF NOT pad(TRUE) THEN info(wn,"No connected pad"); RETURN END
  ELSIF pad(FALSE) THEN
    top.x2:=x; top.y2:=y
  END;
  IF p^.drawing THEN
    IF (x=p^.ax) & (y=p^.ay) THEN RETURN END;
    top.x1:=p^.ax; top.y1:=p^.ay; top.size:=8;
    wld.ins_range(p^.net,top,TRUE,short);
    IF NOT wld.done THEN wld_error("Route"); RETURN END;
    IF short THEN info(wn,"Short circuit"); tty.print("PWB short\n"); RETURN END;
    refresh(wn,wn^.inner.clip);
    tty.print("PWB track %s L%d %d %d %d %d\n",name,p^.side,p^.ax,p^.ay,x,y)
  END;
  p^.drawing:=TRUE; p^.ax:=x; p^.ay:=y;
  info(wn,"%s L%d %d,%d",name,p^.side,x,y)
END route;

