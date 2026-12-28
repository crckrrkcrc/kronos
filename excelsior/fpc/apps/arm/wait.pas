unit wait;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

const
  Action = shWait;
  Usage = 'usage: wait TASK ...';

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
  {$I jobs.inc}
end.
