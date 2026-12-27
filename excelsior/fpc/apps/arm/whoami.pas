unit whoami;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Value: PAnsiChar;
    Count: LongInt;
begin
  if Api.Argc <> 0 then Api.Fail(Api.Context,'whoami: unexpected argument',nil);
  if Api.GetEnv(Api.Context,'USER',Value,Count) then Api.Write(Api.Context,Value,Count);
  Api.Write(Api.Context,#10,1);
end;
end.
