unit unmount;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
  {$I shelltool.inc}

begin
  if Api.Argc<>1 then Fail('usage: unmount DIR');
  Api.Service(shUnmount,0,Api.Argv[0])
end;
end.
