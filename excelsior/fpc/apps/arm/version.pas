unit version;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
begin
  Api.Service(shWrite,-1,PAnsiChar('Excelsior iV  v1.310  (c) 1990 KRONOS'#10))
end;
end.
