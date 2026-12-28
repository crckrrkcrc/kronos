unit delay;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
var Seconds: LongInt;
  {$I shelltool.inc}

begin
  Seconds := 1;
  if Api.Argc>0 then Seconds := Api.Service(shInteger,0,nil);
  if (Api.Argc>1) or (Seconds<0) or (Seconds>Api.Service(shMaxDelay,0,nil)) then
    Fail('usage: delay [SECONDS]');
  Api.Service(shDelay,Seconds,nil)
end;
end.
