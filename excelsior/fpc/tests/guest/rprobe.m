MODULE rprobe;
IMPORT r: Random;
IMPORT io: StdIO;
VAR x,y,i: INTEGER;
BEGIN
  y:=12340000h;
  FOR i:=0 TO 5 DO
    r.random(x); r.rand16(y); io.print("%d %d\n",x,y)
  END;
  r.init(13); r.init16(3);
  FOR i:=0 TO 4 DO
    r.random(x); r.rand16(y); io.print("%d %d\n",x,y)
  END
END rprobe.
