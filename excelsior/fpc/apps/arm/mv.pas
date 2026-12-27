unit mv;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
begin
  if Api.Argc<>2 then Api.Fail(Api.Context,'usage: mv SOURCE DEST',nil);
  Api.Change(Api.Context,acMove,Api.Argv[0],Api.Argv[1]);
end;
end.
