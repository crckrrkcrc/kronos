MODULE fileref;
IMPORT SYSTEM;
IMPORT fs: osFiles;
IMPORT io: StdIO;
VAR dir,f: fs.FILE;
    size,res: INTEGER;
    buf: ARRAY [0..15] OF CHAR;

PROCEDURE probe(pos,n: INTEGER);
  VAR r: INTEGER;
BEGIN
  buf[2]:=0c;
  r:=fs.read(f,pos,SYSTEM.ADR(buf),2,n);
  io.print("FILE %d %d %d\n",r,n,ORD(buf[2]))
END probe;

BEGIN
  res:=fs.open(fs.root(),dir,"usr1",{});
  IF res#0 THEN io.print("dir %d\n",res); HALT END;
  res:=fs.open(dir,f,"LoadCount.m",{});
  IF res#0 THEN io.print("open %d\n",res); HALT END;
  fs.getattr(f,fs.a_eof,size);
  probe(0,8); probe(size-2,8); probe(size,8);
  probe(size+1,8); probe(size+1,0); probe(-1,8); probe(0,-1);
  res:=fs.close(f); res:=fs.close(dir)
END fileref.
