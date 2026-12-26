MODULE userref;
IMPORT u: Users;
IMPORT io: StdIO;

PROCEDURE probe(uid,gid: INTEGER; priv: BOOLEAN);
  VAR code,a,b,s: INTEGER; p: BOOLEAN;
BEGIN
  code:=u.pack(uid,gid,priv);
  u.unpack(code,a,b,p);
  IF u.su(code) THEN s:=1 ELSE s:=0 END;
  io.print("USER %d %d %d %d %d\n",code,a,b,ORD(p),s)
END probe;

BEGIN
  probe(0,0,FALSE); probe(0,3,FALSE); probe(7,3,FALSE);
  probe(127,127,TRUE); probe(131,130,FALSE)
END userref.
