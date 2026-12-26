MODULE textedge;
IMPORT SYSTEM;
IMPORT fmt: Formats;
IMPORT io: StdIO;
IMPORT s: Strings;
IMPORT r: regExpr;
IMPORT ed: strEditor;

VAR a,b: ARRAY [0..15] OF CHAR;
    calls,total,tag,first: INTEGER;
    p: INTEGER; ok: BOOLEAN;
    re: r.EXPR;
    d: ed.descriptor;

PROCEDURE collect(par: SYSTEM.WORD; data: ARRAY OF CHAR; pos,count: INTEGER);
BEGIN
  INC(calls); INC(total,count); tag:=INTEGER(par);
  IF calls=1 THEN first:=count END
END collect;

PROCEDURE sample(VAL key: ARRAY OF CHAR; v: INTEGER);
BEGIN io.print("TXREF %s %d\n",key,v) END sample;

BEGIN
  calls:=0; total:=0; fmt.format(27,collect,"%300s","ab");
  sample("calls",calls); sample("total",total); sample("tag",tag); sample("chunk",first);
  s.print(a,"A\nB"); sample("nl",ORD(a[1]));
  s.copy(a,"abcd");
  s.insert(a,1,2); sample("insert",s.len(a)); sample("gap",ORD(a[1]));
  s.delete(a,1,2); sample("delete",ORD(a[1]));
  s.sub_str(b,a,1,2); sample("sub",s.len(b));
  s.append(b,"-%03d",7); sample("append",s.len(b)); sample("digit",ORD(b[5]));
  p:=14; s.image(a,p,"%04d",42); sample("image",p); sample("tail",ORD(a[15]));
  s.copy(a,"  abc"); p:=0; s.skip(a,p," "); sample("skip",p);
  s.search(a,p,"x"); sample("search",p);
  p:=2; s.scan(a,p,"abz",ok); sample("partial",p); sample("scan",ORD(ok));
  s.replace(a,"XYZ",2,2); sample("replace",ORD(a[3]));
  s.move(a,1,a,0,4); sample("overlap",ORD(a[4]));
  s.copy(a,"hello"); s.sub_arr(b,a,2,2); sample("array",ORD(b[1]));
  r.compile("ab*$1.?$2",re); sample("compile",ORD(r.done));
  sample("literal",ORD(r.const(re)));
  sample("match",ORD(r.match(re,"!abcd.x",1)));
  sample("pos",r.pos(re,1)); sample("len",r.len(re,1));
  sample("second",r.pos(re,2));
  r.substitute(re,"!abcd.x","$2-$1",b);
  sample("subst",s.len(b)); sample("first",ORD(b[0]));
  sample("miss",ORD(r.match(re,"bad",0))); sample("cleared",r.len(re,1));
  r.dispose(re);
  r.compile("[z-a]",re); sample("invalid",ORD(r.done)); sample("error",r.error); sample("epos",r.epos);
  r.compile("abc",re); sample("constant",ORD(r.const(re))); sample("previous",r.error);
  r.dispose(re);
  ed.new(d,1); sample("ins",ORD(d^.ins)); sample("bel",ORD(d^.bel));
  sample("last",ORD(d^.last)); sample("how",INTEGER(d^.how));
  ed.set_prefix(d,"abc",ok); sample("prefix",ORD(ok));
  ed.set_prefix(d,"ab" 10c "cd" 15c,ok);
  ed.read_str("",a,d,15c);
  sample("edited",s.len(a)); sample("middle",ORD(a[1])); sample("stop",ORD(d^.last));
  ed.set_prefix(d,"xy" 203c "z" 15c,ok);
  ed.edit_str("",a,2,1,20,d,15c);
  sample("field",s.len(a)); sample("left",ORD(a[1]));
  ed.edit_str("",a,2,9,2,d,15c); sample("invalid_field",ORD(d^.last));
  ed.set_prefix(d,"q" 200c 201c 15c,ok);
  ed.read_str("",a,d,15c); sample("draft",ORD(a[0]));
  ed.set_prefix(d,"" 200c 15c,ok);
  ed.read_str("",a,d,15c); sample("recall",ORD(a[0]));
  ed.set_prefix(d,"abc" 203c 32c "Z" 15c,ok);
  ed.read_str("",a,d,15c); sample("overwrite",ORD(a[2])); sample("mode",ORD(d^.ins));
  ed.dispose(d);
  io.print("TXREF done\n")
END textedge.
