unit kill;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

const
  Action = shKill;
  Usage = 'usage: kill TASK ...';

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
  {$I jobs.inc}
end.
