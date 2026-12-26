MODULE blockref;
IMPORT SYSTEM;
IMPORT fs: osFiles;
IMPORT io: StdIO;
VAR d,f: fs.FILE;
    base,used,len,res: INTEGER;
    buf: ARRAY [0..3] OF CHAR;

PROCEDURE put(pos,n: INTEGER);
BEGIN
  buf:="abc"; len:=n;
  ASSERT(fs.write(f,pos,SYSTEM.ADR(buf),0,len)=0);
  ASSERT(len=n)
END put;

PROCEDURE probe(n: INTEGER);
  VAR mode,eof,free: INTEGER;
BEGIN
  fs.getattr(f,fs.a_mode,mode);
  fs.getattr(f,fs.a_eof,eof);
  ASSERT(fs.du(d,free,used)=0);
  io.print("BREF %d %d %d %d\n",n,INTEGER(2 IN BITSET(mode)),eof,used-base)
END probe;

BEGIN
  ASSERT(fs.open(fs.root(),d,"usr1",{})=0);
  ASSERT(fs.create(d,f,0,{})=0);
  ASSERT(fs.du(d,used,base)=0);
  probe(0);
  ASSERT(fs.extend(f,7*4096)=0); probe(1);
  ASSERT(fs.extend(f,8*4096)=0); probe(2);
  ASSERT(fs.extend(f,9*4096)=0); probe(3);
  ASSERT(fs.cut(f,8*4096)=0); probe(4);
  ASSERT(fs.cut(f,7*4096)=0); probe(5);
  ASSERT(fs.cut(f,0)=0); probe(6);
  put(7*4096+3,1); probe(7);
  len:=1; res:=fs.read(f,0,SYSTEM.ADR(buf),0,len);
  io.print("HOLE %d %d\n",res,len);
  put(8*4096-1,3); probe(8);
  put(1024*4096+1,1); probe(9);
  put(1024*4096-1,3); probe(10);
  put(0,1); probe(11);
  (* Keep the sparse inode on the disposable VM volume. Cutting this
     two-page layout on the archived OS traps in osFileSystem. *)
  ASSERT(fs.link(d,f,"sparse.tmp",FALSE)=0);
  ASSERT(fs.close(f)=0); ASSERT(fs.close(d)=0);
  io.print("BREF done\n")
END blockref.
