MODULE hostusers;
IMPORT u: Users;
IMPORT io: StdIO;
IMPORT tty: Terminal;
VAR user: u.USER; shell: ARRAY [0..127] OF CHAR;
BEGIN
  tty.nop; ASSERT(tty.done);
  ASSERT((tty.state^.lines>0) & (tty.state^.columns>0));
  tty.WriteString('tty'); ASSERT(tty.iolen=3); tty.WriteLn;
  io.WriteString('stdout'); ASSERT(io.iolen=6); io.WriteLn;
  user.name:='guest'; u.find(user); ASSERT(user.done);
  u.get_user(user); ASSERT(user.done);
  io.print('account %s\n',user.name);
  u.get_group(user); ASSERT(user.done);
  user.usr:=125; user.gro:=125; user.priv:=FALSE;
  user.name:='sample'; user.pass:='';
  u.set_group(user);
  io.print('group %d\n',ORD(user.done));
  u.set_user(user,'shell');
  io.print('user %d\n',ORD(user.done));
  IF user.done THEN
    u.get_shell(user,shell); ASSERT(user.done);
    io.print('command %s\n',shell)
  END
END hostusers.
