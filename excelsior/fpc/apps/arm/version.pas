program version;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExProgram, ExArmShell, ExArmShellTools;

procedure Run(const Api: TArmShellApi);
begin
  Api.Service(shWrite,-1,PAnsiChar('Excelsior iV  v1.310  (c) 1990 KRONOS'#10))
end;

begin
  Run(CurrentApi^)
end.
