program whoami;
{$mode objfpc}{$H+}{$B-}
uses StdIO, tskArgs, tskEnv;

procedure Run;
var Value: PAnsiChar;
    Count: LongInt;
begin
  if tskArgs.Argc <> 0 then StdIO.Fail('whoami: unexpected argument',nil);
  if tskEnv.GetEnv('USER',Value,Count) then StdIO.WriteString(Value,Count);
  StdIO.WriteString(#10,1);
end;

begin
  Run
end.
