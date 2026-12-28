unit stop;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

const
  Action = shStop;
  Usage = 'usage: stop TASK ...';

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
  {$I jobs.inc}
end.
