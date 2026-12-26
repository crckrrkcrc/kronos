TYPE Report = PROCEDURE(ARRAY OF CHAR);
     Receive = PROCEDURE(INTEGER,INTEGER);
     Supply = PROCEDURE(INTEGER): INTEGER;
VAR chip: ARRAY [0..65535] OF CHAR; capacity: INTEGER;

PROCEDURE Init(t: CHAR): BOOLEAN;
  VAR i: INTEGER;
BEGIN
  CASE t OF
  |'A','G','P','R','T': capacity:=1024
  |'B','H','L','N','Q','S','U','W','Y','X': capacity:=2048
  |'C','D','I','M','V': capacity:=4096
  |'E','J','K','O','0','1','9','3': capacity:=8192
  |'F','2': capacity:=16384
  |'Z','8': capacity:=32768
  |'7': capacity:=65536
  ELSE RETURN FALSE END;
  FOR i:=0 TO capacity-1 DO chip[i]:=377c END;
  tty.print('Virtual EPROM, %d bytes\n',capacity);
  RETURN TRUE
END Init;

PROCEDURE Clear?(report: Report);
  VAR i: INTEGER;
BEGIN
  FOR i:=0 TO capacity-1 DO
    IF chip[i]#377c THEN report('EPROM is not erased'); RETURN END
  END;
  tty.print('Erased\n')
END Clear?;

PROCEDURE Read(lo,hi: INTEGER; put: Receive; report: Report);
  VAR i: INTEGER;
BEGIN
  IF hi>=capacity THEN report('Outside EPROM'); RETURN END;
  FOR i:=lo TO hi DO put(i,ORD(chip[i])) END
END Read;

PROCEDURE Write(lo,hi: INTEGER; take: Supply; report: Report);
  VAR i,v: INTEGER;
BEGIN
  IF hi>=capacity THEN report('Outside EPROM'); RETURN END;
  FOR i:=lo TO hi DO
    v:=take(i);
    IF BITSET(v)*BITSET(chip[i])#BITSET(v) THEN report('Erase required'); RETURN END;
    chip[i]:=CHAR(v)
  END;
  tty.print('Programmed %d bytes\n',hi-lo+1)
END Write;
