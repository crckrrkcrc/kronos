IMPORT bio: BIO, key: Keyboard, args: tskArgs;
FROM Terminal IMPORT print;
FROM SYSTEM IMPORT ADR, ADDRESS, WORD;
FROM intRAM IMPORT CoreWR, CoreRD, GetCode, ShowStat;

TYPE File = bio.FILE; FileName = ARRAY [0..255] OF CHAR;
VAR writable,opened: BOOLEAN;

PROCEDURE SHL(v,n: INTEGER): INTEGER; CODE 8Ch END SHL;
PROCEDURE SHR(v,n: INTEGER): INTEGER; CODE 8Dh END SHR;

PROCEDURE OpenDisk(VAR f: File; VAL name: FileName): INTEGER;
BEGIN
  IF opened THEN RETURN 1 END;
  IF writable THEN bio.open(f,name,'rw') ELSE bio.open(f,name,'r') END;
  IF NOT bio.done THEN RETURN bio.error END;
  opened:=TRUE; RETURN 0
END OpenDisk;

PROCEDURE Close(f: File): INTEGER;
BEGIN
  IF NOT opened THEN RETURN 1 END;
  bio.close(f); opened:=FALSE;
  IF NOT bio.done THEN RETURN bio.error END;
  RETURN 0
END Close;

PROCEDURE block(f: File; j: INTEGER; buf: ADDRESS; n: INTEGER; write: BOOLEAN): INTEGER;
BEGIN
  IF NOT opened OR (j<0) OR (j>7FFFFh) OR (n<0) OR (n>4096) THEN RETURN 1 END;
  IF j*4096>bio.eof(f)-n THEN RETURN 1 END;
  bio.seek(f,j*4096,0); IF NOT bio.done THEN RETURN bio.error END;
  IF write THEN
    IF NOT writable THEN RETURN 1 END;
    bio.write(f,buf,n)
  ELSE bio.read(f,buf,n) END;
  IF NOT bio.done THEN RETURN bio.error END;
  IF bio.iolen#n THEN RETURN 1 END;
  RETURN 0
END block;
