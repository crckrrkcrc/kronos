program wait;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

const
  Action = jobWait;
  Usage = 'usage: wait TASK ...';

procedure Run;
  {$I jobs.inc}

begin
  Run
end.
