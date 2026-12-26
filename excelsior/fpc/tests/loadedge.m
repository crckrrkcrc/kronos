MODULE loadedge;
IMPORT sys: SYSTEM;
IMPORT ld: osLoader;
IMPORT k: osKernel;
IMPORT d: defTasks;
IMPORT dc: defCode;
IMPORT io: StdIO;

TYPE Image = RECORD
  head: dc.code_rec;
  name: ARRAY [0..7] OF CHAR;
  entry,body,time: INTEGER;
  dep: ARRAY [0..7] OF CHAR
END;

VAR root,leaf: Image; t: k.task_ptr; calls,mode: INTEGER;
    msg: ARRAY [0..95] OF CHAR; c: dc.code_ptr; g: sys.ADDRESS;
    u: ld.UNPACKED;

PROCEDURE lookup(task: k.task_ptr; VAL name: ARRAY OF CHAR;
                 VAR code: dc.code_ptr; VAR frame: sys.ADDRESS;
                 VAR tags: BITSET): INTEGER;
BEGIN
  INC(calls); frame:=NIL; tags:=ld.new;
  IF mode=2 THEN tags:={} END;
  IF name="Unit" THEN code:=REF(root.head,dc.code_ptr)
  ELSE
    IF mode=1 THEN RETURN 143 END;
    code:=REF(leaf.head,dc.code_ptr)
  END;
  RETURN 0
END lookup;

PROCEDURE sample(VAL key: ARRAY OF CHAR; x: INTEGER);
BEGIN io.print("LREF %s %d\n",key,x) END sample;

PROCEDURE start;
BEGIN calls:=0; ASSERT(k.create(t,k.self())=0) END start;

PROCEDURE finish;
BEGIN k.send(t^.inp[d.kill]^); k.wait(t^.out[d.kill]^); k.close(t) END finish;

BEGIN
  WITH leaf.head DO
    vers:=dc.cur_vers+dc.check_time; def_time:=10; imp_time:=20;
    str_size:=2; code_size:=2; min_stack:=0; add_stack:=0;
    glo_size:=3; no_exts:=1; no_proc:=1; no_mg:=0; size:=0;
    tag:=0; usercode:={3}
  END;
  leaf.name:="Leaf"; leaf.entry:=4; leaf.body:=0;
  root:=leaf; root.head.no_exts:=2; root.head.glo_size:=4;
  root.name:="Unit"; root.time:=10; root.dep:="Leaf";
  mode:=0; start;
  sample("before",ld.load_codes(t,"Unit",lookup,msg));
  sample("load",ld.load(t,"Unit",lookup,msg));
  sample("calls",calls);
  sample("user",t^.mucode);
  ld.lookupModule(t,"Unit",c,g);
  ld.unpack(g,u);
  sample("cmds",HIGH(u.cmds)+1); sample("pool",HIGH(u.pool)+1);
  sample("proc",u.proc[0]); sample("exts",HIGH(u.exts)+1);
  sample("again",ld.load(t,"Unit",lookup,msg));
  finish;
  mode:=1; start;
  sample("missing",ld.load(t,"Unit",lookup,msg));
  sample("empty",ORD(msg[0]=0c));
  finish;
  mode:=0; root.time:=12; start;
  sample("conflict",ld.load(t,"Unit",lookup,msg));
  sample("caller",ORD(msg='recompile "Unit": time conflict with "Leaf"'));
  finish;
  leaf.head.imp_time:=11; start;
  sample("conflict2",ld.load(t,"Unit",lookup,msg));
  sample("callee",ORD(msg='recompile "Leaf": time conflict with "Unit"'));
  finish;
  leaf.name:="Else"; start;
  sample("wrong",ld.load(t,"Unit",lookup,msg));
  sample("names",ORD(msg='"Leaf"#"Else"'));
  finish;
  mode:=0; leaf.name:="Leaf"; root.time:=10; start;
  ASSERT(ld.load(t,"Leaf",lookup,msg)=0);
  mode:=2; calls:=0;
  sample("old",ld.load_codes(t,"Unit",lookup,msg));
  sample("oldcalls",calls);
  ld.lookupModule(t,"Unit",c,g); sample("skipped",ORD(c=NIL));
  mode:=1; calls:=0;
  sample("rollback",ld.load_codes(t,"Unit",lookup,msg));
  sample("failcalls",calls);
  ld.lookupModule(t,"Unit",c,g); sample("removed",ORD(c=NIL));
  ld.lookupModule(t,"Leaf",c,g); sample("kept",ORD(g#NIL));
  mode:=0; calls:=0;
  sample("cache",ld.load_codes(t,"Unit",lookup,msg));
  sample("cachecalls",calls);
  ld.lookupModule(t,"Leaf",c,g); sample("shadow",ORD((c#NIL) & (g=NIL)));
  calls:=0;
  sample("repeat",ld.load_codes(t,"Unit",lookup,msg));
  sample("repeatcalls",calls);
  mode:=1; calls:=0;
  sample("retry",ld.load_codes(t,"Unit",lookup,msg));
  sample("retrycalls",calls);
  ld.lookupModule(t,"Unit",c,g); sample("retained",ORD((c#NIL) & (g=NIL)));
  finish;
  io.print("LREF done\n")
END loadedge.
