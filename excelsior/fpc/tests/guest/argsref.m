MODULE argsref;
IMPORT a: tskArgs;
IMPORT env: tskEnv;
IMPORT io: StdIO;
VAR n: INTEGER;
    s: STRING;
BEGIN
  io.print("ARGS %d %s %s\n",HIGH(a.words)+1,a.words[0],a.words[1]);
  io.print("ARGS %d %d %d %d\n",ORD(a.flag('-','a')),ORD(a.flag('-','b')),
           ORD(a.flag('+','x')),ORD(a.flag('-','x')));
  IF a.number("n",n) THEN io.print("ARGS %d\n",n) END;
  IF a.string(env.cd,s) THEN io.print("ARGS %s\n",s) END;
  a.pack_words(0,1);
  io.print("ARGS %d %s\n",HIGH(a.words)+1,a.words[0])
END argsref.
