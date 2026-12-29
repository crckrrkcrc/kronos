program UsrExit;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExProgram, ExArmShell, ExArmShellTools;

procedure Run(const Api: TArmShellApi);
  {$I shelltool.inc}

begin
  if Api.Argc<>0 then Fail('exit: unexpected argument');
  Api.Service(shEndSession,0,nil)
end;

begin
  Run(CurrentApi^)
end.
