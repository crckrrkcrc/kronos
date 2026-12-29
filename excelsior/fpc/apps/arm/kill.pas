program kill;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

const
  Action = jobKill;
  Usage = 'usage: kill TASK ...';

procedure Run;
  {$I jobs.inc}

begin
  Run
end.
