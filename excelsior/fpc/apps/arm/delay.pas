program delay;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

procedure Run;
var Seconds: LongInt;

begin
  Seconds := 1;
  if tskArgs.Argc>0 then Seconds := Tasks.IntegerArg(0);
  if (tskArgs.Argc>1) or (Seconds<0) or (Seconds>Tasks.MaxDelay) then
    StdIO.Fail('usage: delay [SECONDS]');
  Tasks.Delay(Seconds)
end;

begin
  Run
end.
