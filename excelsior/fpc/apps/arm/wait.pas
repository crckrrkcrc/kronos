program wait;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExProgram, ExArmShell, ExArmShellTools;

const
  Action = shWait;
  Usage = 'usage: wait TASK ...';

procedure Run(const Api: TArmShellApi);
  {$I jobs.inc}

begin
  Run(CurrentApi^)
end.
