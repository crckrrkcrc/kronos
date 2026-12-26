MODULE EnvironmentProbe;
IMPORT tskArgs, tskEnv, SYSTEM;
VAR data,key: STRING;
    private: BOOLEAN;
    words: ARRAY [0..1] OF INTEGER;
    a: SYSTEM.ADDRESS;
    last,n: INTEGER;

PROCEDURE lastCheck;
BEGIN
  tskEnv.get_str("FINAL",data);
  ASSERT(tskEnv.done & (data="first"));
  tskEnv.put_str("FINAL","last",TRUE)
END lastCheck;

PROCEDURE firstCheck;
BEGIN tskEnv.put_str("FINAL","first",TRUE) END firstCheck;

BEGIN
  tskEnv.final(lastCheck);
  tskEnv.final(firstCheck);
  ASSERT(tskEnv.id>0);
  ASSERT(NOT tskEnv.ipr());
  tskEnv.put_str("HIDE","secret",TRUE);
  tskEnv.get_env("HIDE",0,data,private);
  ASSERT(tskEnv.done & private & (data="secret"));
  tskEnv.env_entry(0,0,key,data,private);
  ASSERT(tskEnv.done & private & (key="HIDE") & (data="secret"));
  tskEnv.env_entry(9999,0,key,data,private);
  ASSERT(NOT tskEnv.done & (LEN(data)=0) & (LEN(key)=0));
  tskEnv.get_str("missing",data);
  ASSERT(NOT tskEnv.done & (tskEnv.error=143));
  words[0]:=00420041h; words[1]:=-1;
  tskEnv.put_env("RAW",words,TRUE);
  tskEnv.get_env("RAW",0,data,private);
  ASSERT(tskEnv.done & private & (LEN(data)=8));
  ASSERT((data[0]="A") & (data[1]=0c) & (data[2]="B") & (ORD(data[7])=255));
  tskEnv.allocate(a,1); ASSERT(tskEnv.done);
  a^:=42; last:=3;
  tskEnv.reallocate(a,last,9,1);
  ASSERT(tskEnv.done & (last=8) & (a^=42));
  tskEnv.deallocate(a,3); ASSERT(tskEnv.done & (a=NIL));
  tskArgs.scan_string("a /xy val=[3 4] b c k=2Ah",TRUE,TRUE,TRUE,"/","[]");
  ASSERT(tskArgs.flag("/","y") & (LEN(tskArgs.words)=3));
  ASSERT(tskArgs.string("val",data) & (data="3 4"));
  ASSERT(tskArgs.number("k",n) & (n=42));
  tskArgs.del_word(1);
  tskArgs.pack_words(1,0);
  ASSERT((LEN(tskArgs.words)=1) & (tskArgs.words[0]="a c"));
  tskArgs.dispose;
  ASSERT((LEN(tskArgs.words)=0) & NOT tskArgs.flag("/","x"));
  tskEnv.exit(17)
END EnvironmentProbe.
