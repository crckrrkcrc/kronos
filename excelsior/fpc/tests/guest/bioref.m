MODULE bioref;
IMPORT b: BIO;
IMPORT io: StdIO;
VAR f: b.FILE;
    buf: ARRAY [0..7] OF CHAR;

PROCEDURE report(transfer: BOOLEAN);
  VAR e,n,p,s: INTEGER;
BEGIN
  IF transfer THEN n:=b.iolen ELSE n:=0 END;
  IF b.done THEN e:=0 ELSE e:=b.error END;
  p:=b.pos(f); s:=b.eof(f);
  io.print("BIO %d %d %d %d\n",e,p,s,n)
END report;

BEGIN
  b.create(f,"bio.tmp","rw",0);
  IF NOT b.done THEN io.print("create %d\n",b.error); HALT END;
  buf:="abcdef";
  b.put(f,buf,6); report(TRUE);
  b.seek(f,-3,1); report(FALSE);
  b.put(f,buf,2); report(TRUE);
  b.seek(f,-2,2); report(FALSE);
  b.get(f,buf,4); report(TRUE);
  b.seek(f,-1,0); report(FALSE);
  b.cut(f,3); report(FALSE);
  b.extend(f,8192); report(FALSE);
  b.end(f,5); report(FALSE);
  b.close(f);
  b.open(f,"bio.tmp","a"); report(FALSE);
  b.put(f,buf,1); report(TRUE);
  b.close(f)
END bioref.
