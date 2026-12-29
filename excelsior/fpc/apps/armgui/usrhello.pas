program UsrHello;
{$mode objfpc}{$H+}
uses ExProgram, ExArmApi;

procedure Run(const Api: TArmApi);
begin
  Api.Write(Api.Context,'Hello ',-1);
  Api.Write(Api.Context,'World'#10,-1)
end;

begin
  Run(CurrentApi^)
end.
