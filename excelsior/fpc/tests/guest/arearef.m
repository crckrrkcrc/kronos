MODULE arearef;
IMPORT sys: SYSTEM;
IMPORT k: osKernel;
IMPORT io: StdIO;

VAR area: k.AREA;
    a,b,c,d,e,f: sys.ADDRESS;

PROCEDURE show(n,offset: INTEGER);
  VAR total,free: INTEGER;
BEGIN
  k.info(area,total,free);
  io.print("AREA %d %d %d %d\n",n,total,free,offset)
END show;

BEGIN
  ASSERT(k.new(area)); show(0,0);
  k.ALLOCATE(area,a,10); show(1,0);
  k.ALLOCATE(area,b,20); show(2,INTEGER(a)-INTEGER(b));
  k.ALLOCATE(area,c,30); show(3,INTEGER(c)-INTEGER(b));
  k.ALLOCATE(area,d,40); show(4,INTEGER(d)-INTEGER(b));
  k.DEALLOCATE(area,b,20); show(5,0);
  k.DEALLOCATE(area,d,40); show(6,0);
  k.DEALLOCATE(area,c,30); show(7,0);
  k.ALLOCATE(area,e,243); show(8,INTEGER(a)-INTEGER(e));
  k.ALLOCATE(area,f,255); show(9,0);
  k.DEALLOCATE(area,e,243); show(10,0);
  k.DEALLOCATE(area,a,10); show(11,0);
  k.DEALLOCATE(area,f,255); show(12,0);
  k.delete(area); io.print("AREA done\n")
END arearef.
