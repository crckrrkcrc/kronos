program rm;
{$mode objfpc}{$H+}{$B-}
uses ExProgram, ExArmApi;

procedure Run(const Api: TArmApi);
begin
  if Api.Argc<>1 then Api.Fail(Api.Context,'usage: rm PATH',nil);
  Api.Change(Api.Context,acRemove,Api.Argv[0],nil);
end;

begin
  Run(CurrentApi^)
end.
