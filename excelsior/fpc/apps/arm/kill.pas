program kill;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExProgram, ExArmShell, ExArmShellTools;

const
  Action = shKill;
  Usage = 'usage: kill TASK ...';

procedure Run(const Api: TArmShellApi);
  {$I jobs.inc}

begin
  Run(CurrentApi^)
end.
