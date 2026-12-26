MODULE execedge;
IMPORT io: StdIO;
IMPORT t: Tasks;
IMPORT e: tskEnv;
IMPORT x: Execute;
IMPORT sh: Shell;

VAR n,id: INTEGER; jobs: ARRAY [0..0] OF INTEGER; key,s: STRING; p: BOOLEAN; list: x.ENV;
PROCEDURE sample(VAL name: ARRAY OF CHAR; v: INTEGER);
BEGIN io.print("XREF %s %d\n",name,v) END sample;

BEGIN
  t.caller(id); sample("caller",ORD(id=e.id));
  n:=42; t.papa(t.null,n); sample("bad",t.error); sample("papa",n);
  n:=42; t.son(t.null,n); sample("son",n);
  n:=42; t.brother(t.null,n); sample("brother",n);
  t.caller(n); sample("saved",t.error);
  p:=TRUE; e.get_env("X_ABSENT",0,s,p);
  sample("missing",e.error); sample("priv",ORD(p)); sample("length",LEN(s));
  e.put_str("X_KEY","body",TRUE); sample("previous",e.error);
  e.get_env("X_KEY",0,s,p); sample("bytes",LEN(s)); sample("private",ORD(p));
  t.env_entry(t.null,0,0,key,s,p); sample("invalid",LEN(s));
  t.get_env(t.self,"X_ABSENT",0,s,p); sample("tpriv",ORD(p));
  sample("mask",INTEGER(x.mask));
  x.break_mask({1}); sample("newmask",INTEGER(x.mask));
  sh.hold_break(TRUE); sh.hold_break(TRUE); sh.hold_break(FALSE);
  sample("held",ORD(x.done));
  x.new(list); sample("empty",ORD(list=x.null));
  x.append(list,"A","one",TRUE); sample("append",ORD(list#x.null));
  x.fappend(list,"B=two",0,1,2,3,FALSE); sample("slice",ORD(x.done));
  x.dispose(list); sample("dispose",ORD(list=x.null));
  x.change_env(-1,"X_KEY","new",FALSE);
  e.get_env("X_KEY",0,s,p); sample("update",ORD((s="new") & NOT p));
  x.change_env(-1,"X_KEY","",FALSE); sample("delete",ORD(x.done));
  x.change_env(-1,"X_KEY","",FALSE); sample("again",x.error);
  sample("note",ORD(x.note='"X_KEY"'));
  jobs[0]:=-1;
  x.task_controll(3,jobs); sample("control",x.error);
  x.task_controll(x._wait,jobs); sample("ignore",ORD(x.done));
  x.run_task("echo",x.null,"","XREF output 1",TRUE);
  sample("run",ORD(x.done)); sample("child",ORD(x.task>0));
  sample("cause",INTEGER(x.cause));
  e.get_env("SON",0,s,p); sample("sonpriv",ORD(e.done & p));
  io.print("XREF done\n")
END execedge.
