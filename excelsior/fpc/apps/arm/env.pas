program env;
{$mode objfpc}{$H+}{$B-}
uses StdIO, tskArgs, tskEnv;

procedure Run;
var Value: PAnsiChar;
    Count,I: LongInt;
begin
  case tskArgs.Argc of
    0: begin
         I := 0;
         while tskEnv.EnvAt(I,Value,Count) do
         begin
           StdIO.WriteString(Value,Count);
           StdIO.WriteString(#10,1);
           Inc(I);
         end;
       end;
    1: begin
         if not tskEnv.GetEnv(tskArgs.Arg(0),Value,Count) then
           StdIO.Fail('unknown variable: ',tskArgs.Arg(0));
         StdIO.WriteString(Value,Count);
         StdIO.WriteString(#10,1);
       end;
  else StdIO.Fail('usage: env [NAME]',nil);
  end;
end;

begin
  Run
end.
