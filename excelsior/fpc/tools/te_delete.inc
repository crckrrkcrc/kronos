PROCEDURE eraseTile(old,new: INTEGER): INTEGER;
BEGIN RETURN tile.spc END eraseTile;

PROCEDURE delete(vv: VIEW; x,y: INTEGER);
  VAR v: FVIEW; i: INTEGER; t: tile.TILE; b: BLOCK;
BEGIN
  IF badview(v,vv) OR badmodel(v^.m) THEN RETURN END;
  done:=TRUE;
  FOR i:=HIGH(v^.ws^.box) TO 0 BY -1 DO
    t:=tile.where(v^.ws^.box[i],x,y);
    IF t^.type>tile.spc THEN
      b.x:=t^.x; b.y:=t^.y; b.w:=t^.rg^.x-b.x; b.h:=t^.up^.y-b.y;
      tile.insert(v^.ws^.box[i],tile.spc,b.x,b.y,b.w,b.h,eraseTile);
      done:=tile.done;
      IF NOT done THEN error:=tile.error; RETURN END;
      refreshround(v,b); RETURN
    END
  END
END delete;
