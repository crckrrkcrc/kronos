program UsrChdir;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExProgram, ExArmShell, ExArmShellTools;

procedure Run(const Api: TArmShellApi);
  {$I shelltool.inc}

begin
  if Api.Argc<>1 then Fail('usage: cd [DIR]');
  Api.Service(shChDir,0,Api.Argv[0])
end;

begin
  Run(CurrentApi^)
end.
