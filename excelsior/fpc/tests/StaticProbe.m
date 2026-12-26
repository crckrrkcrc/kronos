MODULE StaticProbe;
IMPORT tty: Terminal, key: Keyboard, ed: strEditor, out: StdIO;
IMPORT req: defRequest, sio: SIOqqBUS;
IMPORT walk: fsWalk, bio: BIO, fs: osFiles, tasks: Tasks, th: Threads;
IMPORT hp: Heap, env: tskEnv, usr: Users;
IMPORT sort: Sorts, mac: exMacro, mem: exMem, tex: exTex, ptr: CPD;
IMPORT re: regExpr, args: tskArgs;
IMPORT str: Strings, fmt: Formats, tm: Time, sig: Signals;
IMPORT SYSTEM, bm: BMG, zip: LZW0;
VAR d: ed.descriptor; ok: BOOLEAN; i,j: INTEGER;
    pixels: ARRAY [0..15] OF BITSET;
    map: bm.BMD;
    tool: bm.TOOL;
    surface: bm.BITMAP;

PROCEDURE fields;
  PROCEDURE pack(a: SYSTEM.ADDRESS; i,n,v: INTEGER); CODE 0EDh END pack;
  PROCEDURE unpack(a: SYSTEM.ADDRESS; i,n: INTEGER): INTEGER; CODE 0ECh END unpack;
  PROCEDURE member(i: INTEGER; a: SYSTEM.ADDRESS; n: INTEGER): BOOLEAN; CODE 0E2h END member;
  VAR a: SYSTEM.ADDRESS;
BEGIN
  pixels[0]:={0..31}; pixels[1]:={31};
  a:=SYSTEM.ADR(pixels);
  pack(a,29,6,42);
  ASSERT(unpack(a,29,6)=42);
  ASSERT((pixels[0]={0..28,30}) & (pixels[1]={0,2,31}));
  ASSERT(member(34,a,35) & NOT member(34,a,34));
  ASSERT(NOT member(-1,a,35));
  pack(a,32,32,-1);
  ASSERT(unpack(a,32,32)=-1)
END fields;

PROCEDURE raster;
  VAR i: INTEGER;
BEGIN
  surface:=SYSTEM.ADR(map);
  map.W:=64; map.H:=8; map.WPL:=2;
  map.mask:={0}; map.layers[0]:=SYSTEM.ADR(pixels);
  tool.mode:=bm.rep; tool.mask:={0}; tool.color:={0};
  tool.clip.x:=0; tool.clip.y:=0; tool.clip.w:=64; tool.clip.h:=8;
  tool.zX:=0; tool.zY:=0;
  FOR i:=0 TO HIGH(pixels) DO pixels[i]:={} END;
  bm.line(surface,tool,30,7,34,7);
  ASSERT((pixels[0]={30,31}) & (pixels[1]={0..2}));
  tool.mode:=bm.xor;
  bm.line(surface,tool,31,7,33,7);
  ASSERT((pixels[0]={30}) & (pixels[1]={2}));
  bm.line(surface,tool,2,-4,2,18);
  FOR i:=0 TO 7 DO ASSERT(2 IN pixels[i*2]) END;
  bm.line(surface,tool,2,0,2,7);
  FOR i:=0 TO 7 DO ASSERT(NOT (2 IN pixels[i*2])) END;
  ASSERT(zip.done)
END raster;

VAR result: ARRAY [0..63] OF CHAR; used: INTEGER;

PROCEDURE collect(par: SYSTEM.WORD; data: ARRAY OF CHAR; pos,count: INTEGER);
  VAR k: INTEGER;
BEGIN
  ASSERT(INTEGER(par)=27);
  FOR k:=0 TO count-1 DO
    result[used]:=data[pos+k]; INC(used)
  END;
  result[used]:=0c
END collect;

VAR arr: ARRAY [0..4] OF INTEGER;

PROCEDURE compare(a,b: SYSTEM.WORD): INTEGER;
BEGIN RETURN INTEGER(a)-INTEGER(b) END compare;

PROCEDURE indexed(x: SYSTEM.WORD; i,j: INTEGER): INTEGER;
BEGIN ASSERT(INTEGER(x)=27); RETURN arr[i]-arr[j] END indexed;

PROCEDURE exchange(x: SYSTEM.WORD; i,j: INTEGER);
  VAR t: INTEGER;
BEGIN ASSERT(INTEGER(x)=27); t:=arr[i]; arr[i]:=arr[j]; arr[j]:=t END exchange;

PROCEDURE sorting;
  VAR k: INTEGER;
BEGIN
  FOR k:=1 TO 4 DO
    arr[0]:=9; arr[1]:=3; arr[2]:=3; arr[3]:=-5; arr[4]:=2;
    CASE k OF
    |1: sort.quick(27,5,indexed,exchange)
    |2: sort.heap(27,5,indexed,exchange)
    |3: sort.quickw(arr,5,compare)
    |4: sort.heapw(arr,5,compare)
    END;
    ASSERT((arr[0]=-5) & (arr[1]=2) & (arr[2]=3) & (arr[3]=3) & (arr[4]=9))
  END;
  ASSERT(sort.str_comp("a","b")<0);
  ASSERT(sort.abc_comp("a","A")>0);
  ASSERT(sort.ABC_comp("aB","Ab")=0)
END sorting;

PROCEDURE editor;
  VAR a: ARRAY [0..63] OF CHAR; n: INTEGER;
BEGIN
  ASSERT(ptr.state^.nokeys=0);
  mac.StartMacro; mac.intomacro("x"); mac.intomacro("z"); mac.FinishGold("g",1);
  mac.GetGoldMacro("g"); ASSERT(mac.peekmacro()="x"); ASSERT(mac.getmacro()="x");
  ASSERT(mac.getmacro()=0c);
  mem.jump(0); mem.put("xyz",3); mem.sat(3);
  ASSERT((mem.gat()=3) & (mem.last=0) & (mem.cur=0));
  tex.centre(0,6); mem.get(a,n); ASSERT((n=5) & (a="  xyz"))
END editor;

VAR worker: th.THREAD; gate: sig.SIGNAL; phase: INTEGER;

PROCEDURE child(SEQ a: SYSTEM.WORD);
  VAR v: INTEGER;
BEGIN
  ASSERT(th.self()=worker);
  ASSERT((HIGH(a)=1) & (a[0]=12) & (a[1]=34));
  v:=a[0]; phase:=1; sig.wait(gate); phase:=v+INTEGER(a[1])
END child;

PROCEDURE driver(VAR r: req.REQUEST);
BEGIN
  ASSERT(r.drn=17); r.len:=77; r.res:=0
END driver;

PROCEDURE monitor;
BEGIN
  sio.put(sio.get()); sio.stop
END monitor;

PROCEDURE sender(SEQ a: SYSTEM.WORD);
BEGIN
  th.delay(40); sio.put("P")
END sender;

PROCEDURE console;
  VAR t: tty.STATUS; k: key.STATUS; c: CHAR; mods: BITSET;
      ts: tty.STATE; ks: key.STATE; completed: sig.SIGNAL; started: BOOLEAN;
BEGIN
  tty.attach("absent"); ASSERT(NOT tty.done);
  tty.attach("tty0"); ASSERT(tty.done);
  tty.ioctl(0,SYSTEM.ADR(ts)); ASSERT(ts=tty.state);
  ASSERT((ts^.columns=80) & (ts^.lines=24) & (ts^.cursor=1));
  tty.set_color(4); tty.set_back(2); tty.set_reverse(1);
  tty.set_blinking(1); tty.set_underline(1); tty.set_cursor(0);
  t:=ts^;
  ASSERT((t.color=4) & (t.back=2) & (t.reverse=1) & (t.underline=1));
  tty.reset; ASSERT((ts^.color=7) & (ts^.cursor=1));
  tty.restore(t); ASSERT((ts^.color=4) & (ts^.cursor=0));
  tty.set_color(8); ASSERT((NOT tty.done) & (ts^.color=4));
  tty.reset; tty.home; tty.set_pos(1,2); tty.erase_line(0);
  tty.write("abc",2,3); ASSERT(NOT tty.done);
  tty.write("xconsy",1,4); ASSERT(tty.done & (tty.iolen=4));
  tty.WriteString("ol"); tty.Write("e"); tty.repeat(" ",1);
  tty.print("%d",42); ASSERT(tty.iolen=2); tty.WriteLn;
  key.attach("absent"); ASSERT(NOT key.done);
  key.attach("key0"); ASSERT(key.done);
  key.ioctl(0,SYSTEM.ADR(ks)); ASSERT(ks=key.state);
  key.set_raw(1); key.set_break(0); k:=ks^;
  ASSERT((k.raw=1) & (k.breakon=0));
  key.reset; ASSERT(ks^.raw=0);
  key.restore(k); ASSERT((ks^.raw=1) & (ks^.breakon=0));
  key.reset; key.wait(20); ASSERT(NOT key.done);
  sig.new_signal(completed,0,started); ASSERT(started);
  th.xfork(worker,sender,1024,completed,started); ASSERT(started);
  key.wait(2000); ASSERT(key.done); key.read(c); ASSERT(c="P");
  sig.wait(completed); th.rem_thread(worker,started); ASSERT(started);
  sig.rem_signal(completed);
  tty.Show("waiting");
  key.wait(3000); ASSERT(key.done & (key.ready()>0));
  key.read(c); ASSERT((c="a") & (ks^.buf=c));
  key.scan(c,mods); ASSERT((c="b") & (mods={6}));
  key.scan(c,mods); ASSERT((c="b") & (mods={}));
  key.drop; key.read(c); ASSERT(c=key.up);
  key.read(c); ASSERT(c=key.f5);
  key.read(c); ASSERT(c=key.ins);
  key.read(c); ASSERT(c=key.f3);
  key.set_foreign(1); key.read(c); ASSERT(c=341c);
  key.set_foreign(0);
  sio.monitor(monitor); ASSERT(sio.init(177560b,60b)=0);
  key.read(c); ASSERT(c="Z");
  key.swallow;
  tty.set_cursor(0); tty.set_reverse(1);
  tty.Show("keyboard OK")
END console;

PROCEDURE serial;
  VAR r: req.REQUEST; n: INTEGER; f,k,log: fs.FILE; t: tty.STATE; ks: key.STATE;
      buf: ARRAY [0..7] OF CHAR; a: ARRAY [0..1] OF SYSTEM.WORD;
BEGIN
  ASSERT(sio.init(177560b,60b)=0);
  ASSERT(sio.coder["A"]="A"); sio.coder["A"]:="B";
  sio.put("A"); sio.put("C");
  r.op:=req.READY; sio.doio(r); ASSERT((r.res=0) & (r.len=2));
  r.op:=req.WAIT; r.len:=1; sio.doio(r); ASSERT(r.res=0);
  r.op:=req.READ; r.pos:=1; r.len:=2; r.buf:=SYSTEM.ADR(buf);
  sio.doio(r); ASSERT((r.res=0) & (r.pos=3) & (r.len=2));
  ASSERT((buf[1]="B") & (buf[2]="C")); sio.coder["A"]:="A";
  ASSERT(fs.open_dev(f,"tty0",{})=0);
  ASSERT(fs.open_dev(log,"SYSLOG0",{})=0);
  ASSERT(fs.open_dev(k,"key0",{})=0);
  ASSERT((fs.state(f)=fs.tty) & (fs.state(k)=fs.tty));
  a[0]:=SYSTEM.ADR(t); r.op:=req.CONTROL; r.buf:=SYSTEM.ADR(a);
  r.len:=1; ASSERT(fs.doio(f,r)=0); ASSERT(t=tty.state);
  a[0]:=SYSTEM.ADR(ks); ASSERT(fs.doio(k,r)=0); ASSERT(ks=key.state);
  sio.put("X"); r.op:=req.READ; r.pos:=0; r.len:=-1; r.buf:=SYSTEM.ADR(buf);
  ASSERT(fs.doio(k,r)=0); ASSERT((buf[0]="X") & (r.len=1));
  sio.put("Y"); n:=1;
  ASSERT(fs.read(k,0,SYSTEM.ADR(buf),3,n)=0); ASSERT((buf[3]="Y") & (n=1));
  r.op:=req.WRITE; buf:="xserial"; buf[7]:=36c;
  r.len:=7; r.pos:=1; ASSERT(fs.doio(log,r)=0); ASSERT(r.pos=8);
  r.op:=req.GET_SPEC; ASSERT(fs.doio(f,r)=0); ASSERT(r.baud=19200);
  ASSERT((r.xon=21c) & (r.xoff=23c));
  r.op:=req.FORMAT; ASSERT(fs.doio(f,r)#0);
  r.op:=req.WRITE; r.buf:=NIL; r.pos:=0; r.len:=1; ASSERT(fs.doio(log,r)#0);
  ASSERT(fs.close(f)=0); ASSERT(fs.close(k)=0); ASSERT(fs.close(log)=0);
  ASSERT(fs.doio(f,r)#0)
END serial;

PROCEDURE services;
  VAR t: tasks.TASK; id,n: INTEGER; stopped: sig.SIGNAL;
      done: BOOLEAN; root,f,g: fs.FILE; key: fs.FHANDLE;
      r: req.REQUEST; a: SYSTEM.ADDRESS; tree: walk.TREE;
      b: bio.FILE; buf: ARRAY [0..7] OF CHAR; data: STRING;
BEGIN
  tasks.caller(id); tasks.xole(tasks.self,n); ASSERT(id=n);
  tasks.create(t,tasks.self,"absentProbe","",0,"");
  ASSERT((NOT tasks.done) & (t=tasks.null) & (tasks.note#""));
  tasks.put_str(tasks.self,"probe","active",TRUE); ASSERT(tasks.done);
  tasks.get_str(tasks.self,"probe",data); ASSERT(tasks.done & (data="active"));
  tasks.del_env(tasks.self,"probe"); ASSERT(tasks.done);
  tasks.get_signal(stopped,tasks.self,tasks.stop); ASSERT(tasks.done);
  ASSERT(sig.sendings(stopped)=0);
  tasks.free_signal(stopped,tasks.self,tasks.stop); ASSERT(stopped=sig.null);
  root:=fs.root(); ASSERT(fs.isdir(root));
  ASSERT(fs.open(root,f,"bin",{})=0); ASSERT(fs.isdir(f));
  hp.set_limit(1); ASSERT(fs.read_dir(f,a,n)#0); ASSERT((a=NIL) & (n=0));
  hp.set_limit(65536); ASSERT(fs.read_dir(f,a,n)=0); ASSERT(n>0);
  hp.deallocate(a,n*16); ASSERT(hp.done);
  fs.getfhandle(f,key); ASSERT(fs.openfh(g,key)=0);
  ASSERT(fs.close(g)=0);
  ASSERT(fs.open(f,g,"mx.cod",{})=0);
  n:=4; ASSERT(fs.read(g,0,SYSTEM.ADR(buf),2,n)=0); ASSERT(n=4);
  ASSERT(fs.close(g)=0); ASSERT(fs.close(f)=0);
  walk.walk(tree,"/bin/*",TRUE); ASSERT(walk.next_dir(tree));
  bio.fopen(walk.dir(tree),b,"mx.cod","r"); ASSERT(bio.done);
  bio.close(b); walk.dispose(tree);
  bio.open(b,"/bin/mx.cod","r"); ASSERT(bio.done & (bio.eof(b)>0));
  bio.read(b,SYSTEM.ADR(n),4); ASSERT(bio.done & (bio.iolen=4));
  ASSERT((buf[2]=CHAR(n MOD 256)) & (bio.pos(b)=4));
  bio.close(b); ASSERT(bio.done & (b=bio.null));
  ASSERT(fs.define_driver("test","",17,fs.spec,driver)=0);
  ASSERT(fs.open_dev(f,"test",{})=0);
  r.op:=req.READY; ASSERT(fs.doio(f,r)=0); ASSERT(r.len=77);
  ASSERT(fs.remove_driver("test")=0); ASSERT(fs.close(f)=0);
  sig.new_signal(stopped,0,done); ASSERT(done);
  sig.new_signal(gate,0,done); ASSERT(done);
  phase:=0;
  th.xfork(worker,child,1024,stopped,done,12,34); ASSERT(done);
  th.delay(40); ASSERT(phase=1);
  sig.send(gate); sig.wait(stopped);
  th.cause(worker,n); ASSERT((n=0) & (phase=46));
  th.rem_thread(worker,done); ASSERT(done);
  sig.rem_signal(gate); sig.rem_signal(stopped);
  out.print("static services OK\n")
END services;

PROCEDURE traversal;
  VAR t: walk.TREE; name: ARRAY [0..255] OF CHAR; mode: BITSET;
BEGIN
  walk.walk(t,"/bin/*",TRUE); ASSERT(walk.done);
  ASSERT(walk.next_dir(t));
  walk.dpath(t,name); ASSERT(name[0]="/");
  ASSERT(walk.next_entry(t,name,mode)); ASSERT(name[0]#0c);
  walk.dispose(t); ASSERT(walk.done)
END traversal;

PROCEDURE system;
  VAR w: SYSTEM.ADDRESS; u,g: INTEGER; priv: BOOLEAN; data: STRING;
BEGIN
  hp.allocate(w,16); ASSERT(hp.done & (w#NIL));
  w^:=123; ASSERT(INTEGER(w^)=123);
  hp.deallocate(w,16); ASSERT(hp.done & (w=NIL));
  env.get_str("NO_ENTRY_PROBE",data);
  ASSERT(NOT env.done);
  usr.unpack(usr.pack(7,11,TRUE),u,g,priv);
  ASSERT((u=7) & (g=11) & priv)
END system;

PROCEDURE libraries;
  VAR a,b: ARRAY [0..63] OF CHAR;
      pos,n,t,y,m,day,h,mi,sec: INTEGER; r: REAL; done: BOOLEAN;
      s,got: sig.SIGNAL; mu: sig.MUTEX; rx: re.EXPR; group: ARRAY [0..0] OF sig.SIGNAL;
BEGIN
  str.copy(a,"ab"); str.app(a,"cd"); ASSERT(str.len(a)=4);
  str.delete(a,1,2); ASSERT(a="ad");
  str.insert(a,1,2); str.move(a,1,"bc",0,2); ASSERT(a="abcd");
  str.replace(a,"bc",1,2); str.sub_str(b,a,1,2); ASSERT(b="bc");
  str.sub_arr(b,a,0,3); ASSERT(b[2]="c");
  str.print(a,"%d",123); str.append(a,"%s","xy"); ASSERT(a="123xy");
  pos:=3; str.image(a,pos,"-%d",45); ASSERT((pos=6) & (a="123-45"));
  pos:=0; str.skip(a,pos,"1"); ASSERT(pos=1);
  str.search(a,pos,"-"); ASSERT(pos=3);
  str.scan(a,pos,"-45",done); ASSERT(done);
  pos:=0; str.iscan(n,a,pos,done); ASSERT(done & (n=123));
  pos:=0; r:=7.0; str.rscan(r,"oops",pos,done); ASSERT(NOT done & (r=7.0));
  used:=0; fmt.format(27,collect,"v=%d",123); ASSERT(result="v=123");
  t:=tm.pack(2000,2,29,12,34,56);
  tm.unpack(t,y,m,day,h,mi,sec);
  ASSERT((y=2000) & (m=2) & (day=29) & (h=12) & (mi=34) & (sec=56));
  ASSERT(tm.eval(tm.minute,2,tm.sec)=120);
  sig.new_signal(s,1,done); ASSERT(done);
  sig.wait(s); sig.signal(s,2); ASSERT(sig.sendings(s)=2);
  sig.clear(s); sig.send(s); ASSERT(NOT sig.awaited(s));
  sig.delay_wait(n,10,s); ASSERT(n=0);
  sig.broadcast(s); sig.send(s); sig.alt(got,10,s); ASSERT(got=s);
  group[0]:=s; sig.send(s); sig.alts(n,10,group); ASSERT(n=0);
  sig.rem_signal(s); ASSERT(s=sig.null);
  sig.new_mutex(mu,done); ASSERT(done);
  sig.acquire(mu); sig.release(mu);
  sig.delay_acquire(mu,10,done); ASSERT(done); sig.release(mu); sig.rem_mutex(mu);
  re.compile("abc",rx); ASSERT(re.done & re.const(rx));
  ASSERT(re.match(rx,"xabc",1)); re.dispose(rx);
  args.scan_string("one two -a x=17",TRUE,TRUE,FALSE,"-","");
  ASSERT((HIGH(args.words)=1) & args.flag("-","a"));
  ASSERT(args.number("x",n) & (n=17)); args.del_word(0); args.dispose
END libraries;

BEGIN
  IF args.flag("-","k") THEN console END;
  IF args.flag("-","s") THEN serial; services END;
  traversal; system; editor; sorting; libraries;
  fields; raster;
  ASSERT(tty.state#NIL);
  ASSERT(key.state#NIL);
  FOR i:=0 TO 3 DO
    ed.new(d,i);
    ASSERT(d#NIL);
    ASSERT(d^.ins & d^.bel);
    ed.set_prefix(d,"prefix",ok);
    ASSERT(ok);
    ed.dispose(d);
    ASSERT(d=NIL)
  END;
  j:=0;
  FOR i:=0 TO 9 DO
    CASE i OF
      |0,2,4,6,8: INC(j,i)
      |1,3,5,7,9: DEC(j,i)
    ELSE ASSERT(FALSE)
    END
  END;
  ASSERT(j=-5);
  out.print("static editor and bitmap OK\n")
END StaticProbe.
