"""Bind MSDOS.m's device operations to a task-local BIO image for transfers."""


def adapt(text):
    text=text.replace('IMPORT  SYSTEM;', 'IMPORT  SYSTEM, BIO, tskArgs;')
    text=text.replace('fs.read(', 'disk_read(').replace('fs.write(', 'disk_write(')
    text=text.replace('PROCEDURE loadFATs', '''
VAR image: BIO.FILE;
    local,changing: BOOLEAN;

PROCEDURE disk_read(dev: fs.FILE; at: INTEGER; data: SYSTEM.ADDRESS; ofs: INTEGER; VAR len: INTEGER): INTEGER;
BEGIN
  IF NOT local THEN RETURN fs.read(dev,at,data,ofs,len) END;
  BIO.seek(image,at,0); IF NOT BIO.done THEN RETURN BIO.error END;
  BIO.fread(image,data,ofs,len);
  IF NOT BIO.done THEN RETURN BIO.error END;
  IF BIO.iolen#len THEN RETURN err.no_data END;
  RETURN err.ok
END disk_read;

PROCEDURE disk_write(dev: fs.FILE; at: INTEGER; data: SYSTEM.ADDRESS; ofs: INTEGER; VAR len: INTEGER): INTEGER;
BEGIN
  IF NOT local THEN RETURN fs.write(dev,at,data,ofs,len) END;
  BIO.seek(image,at,0); IF NOT BIO.done THEN RETURN BIO.error END;
  BIO.fwrite(image,data,ofs,len);
  IF NOT BIO.done THEN RETURN BIO.error END;
  IF BIO.iolen#len THEN RETURN err.no_data END;
  RETURN err.ok
END disk_write;

PROCEDURE loadFATs''')
    text=text.replace('  res:=fs0.mountdev(dev);','  IF local THEN res:=err.ok ELSE res:=fs0.mountdev(dev) END;')
    text=text.replace('  res:=fs.doio(p^.dev,r);','  IF local THEN r.dmode:={}; res:=err.ok ELSE res:=fs.doio(p^.dev,r) END;')
    text=text.replace('  ignore:=fs.doio(p^.dev,p^.savspec);\n  res:=fs0.umountdev(fs0._FILE(p^.dev));',
                      '''  IF local THEN res:=err.ok ELSE
    ignore:=fs.doio(p^.dev,p^.savspec);
    res:=fs0.umountdev(fs0._FILE(p^.dev))
  END;''')
    text=text.replace('IF p^.dev#fs.null THEN','IF NOT local & (p^.dev#fs.null) THEN')
    text=text.replace('IF p^.bps#512', '''IF local & ((p^.spc<=0) OR (p^.rdent MOD 16#0) OR (p^.tsec>BIO.eof(image) DIV 512)) THEN u; RETURN err.bad_fsys END;
  IF p^.bps#512''')
    # The BPB total sector field width is independent of the FAT entry width.
    text=text.replace('  r.cyls:=p^.tsec DIV', """
  IF local THEN
    p^.FAT12:=p^.mclu-1<4085;
    IF (p^.rsec=0) OR (p^.rdent=0) OR (p^.nFATs#2) OR
       (p^.mclu<2) OR (p^.mclu>65525) OR
       (p^.FAT12 & (p^.mclu+p^.mclu DIV 2+2>p^.spFAT*512)) OR
       (NOT p^.FAT12 & (p^.mclu*2+2>p^.spFAT*512)) THEN
      u; RETURN err.bad_fsys
    END
  END;
  r.cyls:=p^.tsec DIV""")
    # Cluster zero also denotes the fixed root. Empty files are distinct by slot.
    text=text.replace('(l^.ffat=file.ffat) THEN', '(l^.ffat=file.ffat) & (l^.dir=file.dir) & (l^.entry=file.entry) THEN')
    text=text.replace('IF res#err.ok THEN os.unlock; RETURN err.ok END;', 'IF res#err.ok THEN os.unlock; RETURN res END;')
    text=text.replace("    ent[0]:='.';", "    low._zero(SYSTEM.ADR(ent),8); ent[0]:='.';")
    text=text.replace('s:=s+(m+h*64)*32;', 's:=s DIV 2+(m+h*64)*32;').replace('dt:=dt+(n+y*128)*16;', 'dt:=dt+(n+y*16)*32;')
    text=text.replace('WHILE (clu#0) & (clu#e) DO','WHILE (clu>=2) & (clu<=p^.mclu) DO')
    text=text.replace('WHILE (1<clu) & (clu<e) DO INC(sec);',"""WHILE (1<clu) & (clu<e-7) DO
      IF (clu>d^.dev^.mclu) OR (sec>=d^.dev^.mclu-1) THEN RETURN err.bad_fsys END;
      INC(sec);""")
    # Check the entire chain before any write. A damaged chain must not
    # turn a short write into allocation or free unrelated clusters.
    text=text.replace('PROCEDURE open  (dir:', """
PROCEDURE validchain(p: PORT; VAL f: inode): BOOLEAN;
  VAR n,cl,end: INTEGER;
BEGIN
  cl:=f.ffat;
  IF p^.FAT12 THEN end:=0FF8h ELSE end:=0FFF8h END;
  n:=0;
  WHILE (cl>=2) & (cl<end) DO
    IF (cl>p^.mclu) OR (n>=p^.mclu-1) THEN RETURN FALSE END;
    INC(n); cl:=FAT(p,cl)
  END;
  IF f.mode*_dir#{} THEN RETURN (n>0) & (cl>=end) END;
  IF f.eof=0 THEN RETURN f.ffat=0 END;
  RETURN (cl>=end) & (n=(f.eof+p^.bpc-1) DIV p^.bpc)
END validchain;

PROCEDURE open  (dir:""")
    text=text.replace('      res:=find(dir,nm,file);',"""      res:=find(dir,nm,file);
      IF local & (res=err.ok) & NOT validchain(dir^.dev,file) THEN res:=err.bad_fsys END;""")
    text=text.replace('        res  :=err.ok;\n        f.dir:=d^.ffat;',"""        res  :=err.ok;
        IF local & (dir[entry][31]#0c) THEN res:=err.bad_fsys END;
        IF changing & ((BITSET(dir[entry][11])*{0,2}#{}) OR
           ((entry>0) & (dir[entry-1][11]=17c) & (ORD(dir[entry-1][0])#deleted))) THEN
          res:=err.write_pro
        END;
        f.dir:=d^.ffat;""")
    text=text.replace('  i:=2; first:=0;', """  i:=2; first:=0;
  IF local THEN
    cl:=0;
    FOR i:=2 TO p^.mclu DO IF FAT(p,i)=0 THEN INC(cl) END END;
    IF cl<no THEN RETURN FALSE END;
    i:=2
  END;""")
    text=text.replace('    i:=saveFATs(p); p^.fd:=FALSE;', '    i:=saveFATs(p); IF i#err.ok THEN RETURN FALSE END; p^.fd:=FALSE;')
    text=text.replace('BEGIN\n\n  MAGIC:=_MAGIC;', '''
PROCEDURE transfer;
  VAR root,f,parent,next: FILE; name: str32; dest: BIO.FILE; lab: ARRAY [0..31] OF CHAR;
      pos,n: INTEGER; buf: ARRAY [0..4095] OF CHAR;
      wr,add,mk,del: BOOLEAN; i,j,k,res: INTEGER; c: CHAR;
  PROCEDURE check(code: INTEGER);
  BEGIN IF code#err.ok THEN tty.print('MSDOS error %d',code); HALT(1) END END check;
  PROCEDURE io;
  BEGIN IF NOT BIO.done THEN check(BIO.error) END END io;
BEGIN
  wr:=tskArgs.flag('-','w'); add:=tskArgs.flag('-','c');
  mk:=tskArgs.flag('-','m'); del:=tskArgs.flag('-','d');
  IF (ORD(wr)+ORD(add)+ORD(mk)+ORD(del)>1) OR
     (HIGH(tskArgs.words)#2-ORD(mk OR del)) THEN
    tty.print('usage: msdos.137.pas [-w|-c] device path localfile OR [-m|-d] device path'); RETURN
  END;
  wr:=wr OR add; changing:=wr OR mk OR del;
  IF changing THEN BIO.open(image,tskArgs.words[0],'rw')
  ELSE BIO.open(image,tskArgs.words[0],'r') END; io;
  check(mount0(root,NIL,NIL,'',lab,NOT changing));
  IF changing THEN
    WITH root^.dev^ DO
      i:=0;
      WHILE i<spFAT*512 DO
        n:=spFAT*512-i; IF n>4096 THEN n:=4096 END;
        check(disk_read(dev,(rsec+spFAT)*512+i,SYSTEM.ADR(buf),0,n));
        FOR j:=0 TO n-1 DO IF buf[j]#FATs^[i+j] THEN check(err.bad_fsys) END END;
        INC(i,n)
      END
    END
  END;
  parent:=root; i:=0;
  LOOP
    j:=0; k:=-1;
    LOOP
      c:=tskArgs.words[1][i]; IF (c=0c) OR (c='/') THEN EXIT END;
      IF c='.' THEN
        IF (j=0) OR (k>=0) THEN check(err.bad_name) END; k:=j
      ELSIF NOT (((c>='a') & (c<='z')) OR ((c>='A') & (c<='Z')) OR
                 ((c>='0') & (c<='9')) OR (c='_') OR (c='-')) THEN check(err.bad_name)
      END;
      IF ((k<0) & (j>=8)) OR ((k>=0) & (j-k>3)) THEN check(err.bad_name) END;
      name[j]:=c; INC(j); INC(i)
    END;
    IF (j=0) OR (k=j-1) THEN check(err.bad_name) END;
    name[j]:=0c; IF c=0c THEN EXIT END;
    check(open(parent,next,name,{})); IF NOT isdir(next) THEN check(err.not_dir) END;
    IF parent#root THEN check(close(parent)) END;
    parent:=next; INC(i)
  END;
  IF mk OR add THEN
    res:=open(parent,f,name,{});
    IF res=err.ok THEN check(err.duplicate) END;
    IF res#err.no_entry THEN check(res) END
  END;
  IF del THEN check(unlink(parent,name))
  ELSIF mk THEN
    check(makedir(f,parent)); check(link(parent,f,name,FALSE)); check(close(f))
  ELSE
    IF NOT add THEN
      check(open(parent,f,name,{}));
      IF isdir(f) THEN check(err.is_dir) END
    END;
    IF wr THEN
      BIO.open(dest,tskArgs.words[2],'r'); io;
      IF add THEN
        IF BIO.eof(dest)>0FFFFFFh THEN check(err.bad_parm) END;
        check(create(parent,f,BIO.eof(dest),{}));
        IF BIO.eof(dest)=0 THEN f^.ffat:=0 END
      END;
      IF BIO.eof(dest)#f^.eof THEN check(err.bad_parm) END
    ELSE BIO.create(dest,tskArgs.words[2],'w',0); io END;
    pos:=0;
    WHILE pos<f^.eof DO
      n:=f^.eof-pos; IF n>4096 THEN n:=4096 END;
      IF wr THEN
        BIO.read(dest,SYSTEM.ADR(buf),n); io;
        check(write(f,pos,SYSTEM.ADR(buf),0,n))
      ELSE
        check(read(f,pos,SYSTEM.ADR(buf),0,n));
        BIO.write(dest,SYSTEM.ADR(buf),n); io
      END;
      IF n=0 THEN check(err.no_data) END;
      INC(pos,n)
    END;
    BIO.close(dest); io;
    IF add THEN check(link(parent,f,name,FALSE)) END;
    check(close(f))
  END;
  IF parent#root THEN check(close(parent)) END;
  check(unmount0(root,0));
  BIO.close(image); io;
  IF mk OR del THEN tty.print('MSDOS OK') ELSE tty.print('MSDOS %d bytes',pos) END
END transfer;

BEGIN

  MAGIC:=_MAGIC;''')
    return text.replace('  initmsdos;', '''  local:=HIGH(tskArgs.words)>=0;
  IF local THEN transfer; HALT END;
  initmsdos;''')
