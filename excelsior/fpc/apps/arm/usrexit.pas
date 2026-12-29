program UsrExit;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

procedure Run;

begin
  if tskArgs.Argc<>0 then StdIO.Fail('exit: unexpected argument');
  Tasks.EndSession
end;

begin
  Run
end.
