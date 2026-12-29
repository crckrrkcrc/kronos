program mv;
{$mode objfpc}{$H+}{$B-}
uses ExProgram, ExArmApi;

procedure Run(const Api: TArmApi);
begin
  if Api.Argc<>2 then Api.Fail(Api.Context,'usage: mv SOURCE DEST',nil);
  Api.Change(Api.Context,acMove,Api.Argv[0],Api.Argv[1]);
end;

begin
  Run(CurrentApi^)
end.
