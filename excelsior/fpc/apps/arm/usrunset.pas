unit UsrUnset;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
  {$I shelltool.inc}
  {$I usrvariable.inc}

begin
  Change(False)
end;
end.
