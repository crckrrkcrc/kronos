program UsrChdir;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

procedure Run;

begin
  if tskArgs.Argc<>1 then StdIO.Fail('usage: cd [DIR]');
  Tasks.ChDir(tskArgs.Arg(0))
end;

begin
  Run
end.
