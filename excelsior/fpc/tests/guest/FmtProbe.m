IMPLEMENTATION MODULE FmtProbe;
IMPORT s: Strings;
PROCEDURE render(VAR dst: ARRAY OF CHAR; value: INTEGER);
  VAR pos: INTEGER;
BEGIN
  s.print(dst,"xx");
  pos:=2;
  s.image(dst,pos," %s:%04d","Код",value);
  s.append(dst,"/%#h",value)
END render;
END FmtProbe.
