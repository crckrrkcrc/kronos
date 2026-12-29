program UsrUnset;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

procedure Run;
  {$I usrvariable.inc}

begin
  Change(False)
end;

begin
  Run
end.
