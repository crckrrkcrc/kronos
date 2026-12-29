program UsrUnset;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExProgram, ExArmShell, ExArmShellTools;

procedure Run(const Api: TArmShellApi);
  {$I shelltool.inc}
  {$I usrvariable.inc}

begin
  Change(False)
end;

begin
  Run(CurrentApi^)
end.
