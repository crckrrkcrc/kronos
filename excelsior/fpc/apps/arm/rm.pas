unit rm;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
begin
  if Api.Argc<>1 then Api.Fail(Api.Context,'usage: rm PATH',nil);
  Api.Change(Api.Context,acRemove,Api.Argv[0],nil);
end;
end.
