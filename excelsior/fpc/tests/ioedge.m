MODULE ioedge;
IMPORT io: StdIO;
IMPORT k: Keyboard;
IMPORT t: Terminal;

PROCEDURE sample(VAL key: ARRAY OF CHAR; v: INTEGER);
BEGIN io.print("IOREF %s %d\n",key,v) END sample;

BEGIN
  k.nop;
  sample("type",k.state^.type);
  sample("fkeys",k.state^.fkeys);
  sample("freq",k.state^.freq);
  sample("autorep",k.state^.autorep);
  k.set_raw(3); sample("raw",k.state^.raw);
  k.set_raw(-1); sample("cooked",k.state^.raw);
  k.set_break(0); sample("off",k.state^.breakon);
  k.set_break(-1); sample("on",k.state^.breakon);
  k.set_foreign(2); sample("foreign",k.state^.foreign);
  k.set_foreign(-1); sample("local",k.state^.foreign);
  k.set_bell(10,20); sample("bell",ORD(k.done)); sample("error",k.error);
  k.set_caps(1); sample("caps",ORD(k.done));
  k.set_shift(1); sample("shift",ORD(k.done));
  k.set_nums(1); sample("nums",ORD(k.done));
  k.set_autorep(0); sample("repeat",ORD(k.done));
  k.reset; sample("reset",ORD(k.done)); sample("previous",k.error);
  sample("reset_break",k.state^.breakon);
  t.nop;
  sample("term",t.state^.type);
  sample("fonts",t.state^.fonts);
  sample("screens",t.state^.screens);
  sample("cursor",t.state^.cursor);
  sample("cinter",t.state^.cinter);
  t.WriteString("abc"); sample("term_write",t.iolen);
  t.WriteLn; sample("term_newline",t.iolen);
  t.write("xyz",1,2); sample("slice",t.iolen);
  io.WriteString("abc"); sample("write",io.iolen);
  io.WriteString("abcd"); io.WriteLn; sample("newline",io.iolen);
  sample("eof",ORD(io.EOF));
  io.print("IOREF done\n")
END ioedge.
