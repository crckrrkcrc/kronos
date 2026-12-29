program UsrUs;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExProgram, ExArmShell, ExArmShellTools;

procedure Run(const Api: TArmShellApi);
  {$I shelltool.inc}

begin
  if Api.Argc<>0 then Fail('us: unexpected argument');
  Api.Service(shPrivilege,0,nil)
end;

begin
  Run(CurrentApi^)
end.
