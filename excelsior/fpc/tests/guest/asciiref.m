MODULE asciiref;
IMPORT a: ASCII;
IMPORT io: StdIO;
VAR i: INTEGER; c: CHAR;
BEGIN
  FOR i:=0 TO 255 DO
    c:=CHAR(i);
    io.print("REF %d %d %d %d\n",i,INTEGER(a.KIND(c)),ORD(a.SMALL(c)),ORD(a.CAPITAL(c)))
  END
END asciiref.
