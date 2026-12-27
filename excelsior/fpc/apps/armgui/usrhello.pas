unit UsrHello;
{$mode objfpc}{$H+}
interface
implementation
uses ExArmApi;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
begin
  Api.Write(Api.Context,'Hello ',-1);
  Api.Write(Api.Context,'World'#10,-1)
end;
end.
