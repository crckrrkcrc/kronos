PROCEDURE Read_Line(fno: INTEGER; VAR ln: ARRAY OF CHAR): BOOLEAN;
  VAR n: INTEGER; ch: CHAR;
BEGIN
  n:=0;
  LOOP
    IF (wf.blnr-1)*blsize+wf.blinx>=wf.fsize THEN
      IF n=0 THEN RETURN FALSE END;
      EXIT
    END;
    IF wf.blinx=blsize THEN
      IF Read_Block(fno) THEN Message(29,fno,continue); HALT(1) END
    END;
    ch:=wf.block[wf.blinx]; INC(wf.blinx);
    IF (ch=0c) OR (ch=12c) OR (ch=36c) THEN EXIT END;
    IF ch#15c THEN
      IF (n>=255) OR (n>=HIGH(ln)) THEN Message(20,fno,continue); HALT(1) END;
      INC(n); ln[n]:=ch
    END
  END;
  ln[0]:=CHAR(n);
  RETURN TRUE
END Read_Line;
