unit cd;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
begin
  if Api.Argc<>0 then Api.Fail(Api.Context,'cd: unexpected argument',nil);
  Api.Write(Api.Context,'#current directory: ',-1);
  Api.Write(Api.Context,Api.Cwd,-1);
  Api.Write(Api.Context,#10,1);
end;
end.
