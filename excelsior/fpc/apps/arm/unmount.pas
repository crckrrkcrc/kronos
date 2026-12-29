program unmount;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

procedure Run;

begin
  if tskArgs.Argc<>1 then StdIO.Fail('usage: unmount DIR');
  Tasks.Unmount(tskArgs.Arg(0))
end;

begin
  Run
end.
