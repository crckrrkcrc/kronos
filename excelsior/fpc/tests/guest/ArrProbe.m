IMPLEMENTATION MODULE ArrProbe;
IMPORT SYSTEM;
IMPORT mem: Heap;
WITH STORAGE: mem;
TYPE Vector = DYNARR OF INTEGER;

PROCEDURE total(base: INTEGER; SEQ x: INTEGER): INTEGER;
  VAR i: INTEGER;
BEGIN
  i:=0;
  WHILE i<=HIGH(x) DO base:=base+x[i]; INC(i) END;
  RETURN base
END total;

PROCEDURE relay(SEQ x: INTEGER): INTEGER;
BEGIN RETURN total(10,x) END relay;

PROCEDURE last(SEQ w: SYSTEM.WORD): SYSTEM.WORD;
BEGIN RETURN w[HIGH(w)] END last;

PROCEDURE exercise(): INTEGER;
  VAR v: Vector; n: INTEGER; c: DYNARR OF CHAR;
BEGIN
  NEW(v,2);
  v[0]:=7; v[1]:=11;
  RESIZE(v,5);
  v[4]:=HIGH(v);
  n:=total(1,v[0],v[1],v[4]);
  RESIZE(v,1);
  n:=n+v[0]+HIGH(v);
  DISPOSE(v);
  NEW(c);
  RESIZE(c,3);
  c[0]:=101c;
  RESIZE(c,2);
  n:=n+ORD(c[0])+HIGH(c);
  DISPOSE(c);
  RETURN n+HIGH(v)+relay(3,5)+total(2)
END exercise;
END ArrProbe.
