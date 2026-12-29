program cp;
{$mode objfpc}{$H+}{$B-}
uses ExProgram, ExArmApi;

procedure Run(const Api: TArmApi);
begin
  if Api.Argc<>2 then Api.Fail(Api.Context,'usage: cp SOURCE DEST',nil);
  Api.Change(Api.Context,acCopy,Api.Argv[0],Api.Argv[1]);
end;

begin
  Run(CurrentApi^)
end.
