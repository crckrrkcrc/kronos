program stop;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

const
  Action = jobStop;
  Usage = 'usage: stop TASK ...';

procedure Run;
  {$I jobs.inc}

begin
  Run
end.
