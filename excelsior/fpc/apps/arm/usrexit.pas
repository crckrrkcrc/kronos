unit UsrExit;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
  {$I shelltool.inc}

begin
  if Api.Argc<>0 then Fail('exit: unexpected argument');
  Api.Service(shEndSession,0,nil)
end;
end.
