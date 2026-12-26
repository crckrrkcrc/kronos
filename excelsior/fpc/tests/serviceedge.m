MODULE serviceedge;
IMPORT io: StdIO;
IMPORT u: Users;
IMPORT b: BIO;
IMPORT sh: Shell;
IMPORT env: tskEnv;
IMPORT os: osKernel;

VAR usr: u.USER; n: INTEGER; s: ARRAY [0..95] OF CHAR;
    f: b.FILE; ins,bell: BOOLEAN;

PROCEDURE sample(VAL key: ARRAY OF CHAR; x: INTEGER);
BEGIN io.print("SVC %s %d\n",key,x) END sample;

PROCEDURE status(VAL key: ARRAY OF CHAR);
VAR res: INTEGER;
BEGIN
  IF b.done THEN res:=0 ELSE res:=b.error END;
  sample(key,res)
END status;

BEGIN
  usr.usr:=127; s:="keep"; u.get_shell(usr,s);
  sample("unknown",ORD(usr.done)); sample("kept",ORD(s="keep"));
  usr.gro:=127; usr.name:="probe"; usr.priv:=FALSE; usr.pass:="";
  n:=u.no_users;
  u.set_user(usr,"first"); ASSERT(usr.done);
  u.set_user(usr,"second"0c"tail"); ASSERT(usr.done);
  sample("users",u.no_users-n);
  u.get_shell(usr,s); sample("command",ORD(s="second"));
  n:=u.no_groups;
  u.set_group(usr); u.set_group(usr);
  sample("groups",u.no_groups-n);
  u.find(usr); sample("uid",usr.usr); sample("gid",usr.gro);
  u.get_user(usr); sample("group",usr.gro);
  b.check_io(FALSE);
  b.open(f,"/dev/xd3","r"); ASSERT(b.done);
  b.cut(f,1); status("readcut");
  b.extend(f,1); status("readextend");
  b.end(f,1); status("readend");
  b.close(f);
  b.open(f,"/dev/xd3","m"); ASSERT(b.done);
  n:=b.eof(f);
  b.cut(f,1); status("cut");
  b.extend(f,1); status("extend");
  b.end(f,1); status("end");
  sample("size",ORD(n=b.eof(f)));
  b.close(f);
  env.put_str("USER","probe",TRUE);
  env.put_str("CD","/one/two",TRUE);
  env.put_str("PROMPT","%? %/ %p %% %x",TRUE);
  env.put_str("INSERT","0",TRUE); env.put_str("BELL","1",TRUE);
  sh.get_prompt(s,ins,bell);
  sample("prompt",ORD(s="probe two /one/two % %x"));
  sample("insert",ORD(ins)); sample("bell",ORD(bell));
  env.put_str("CD","/012345678901234567890123456789012345",TRUE);
  env.put_str("PROMPT","%/",TRUE);
  sh.get_prompt(s,ins,bell);
  sample("long",ORD(s="5678901234567890123456789012345"));
  n:=os.del_env(os.self(),"PROMPT");
  sh.get_prompt(s,ins,bell); sample("absent",ORD(s=""));
  io.print("SVC done\n")
END serviceedge.
