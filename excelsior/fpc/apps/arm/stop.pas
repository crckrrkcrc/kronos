program stop;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExProgram, ExArmShell, ExArmShellTools;

const
  Action = shStop;
  Usage = 'usage: stop TASK ...';

procedure Run(const Api: TArmShellApi);
  {$I jobs.inc}

begin
  Run(CurrentApi^)
end.
