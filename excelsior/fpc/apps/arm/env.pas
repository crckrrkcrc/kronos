unit env;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Value: PAnsiChar;
    Count,I: LongInt;
begin
  case Api.Argc of
    0: begin
         I := 0;
         while Api.EnvAt(Api.Context,I,Value,Count) do
         begin
           Api.Write(Api.Context,Value,Count);
           Api.Write(Api.Context,#10,1);
           Inc(I);
         end;
       end;
    1: begin
         if not Api.GetEnv(Api.Context,Api.Argv[0],Value,Count) then
           Api.Fail(Api.Context,'unknown variable: ',Api.Argv[0]);
         Api.Write(Api.Context,Value,Count);
         Api.Write(Api.Context,#10,1);
       end;
  else Api.Fail(Api.Context,'usage: env [NAME]',nil);
  end;
end;
end.
