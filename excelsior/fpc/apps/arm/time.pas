unit time;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Start,Elapsed: Cardinal;
begin
  if Api.Argc=0 then Exit;
  Start := Api.ClockMs(Api.Context);
  Api.ExecArgs(Api.Context);
  Elapsed := Api.ClockMs(Api.Context)-Start;
  Api.Write(Api.Context,'time = ',-1);
  Api.WriteNumber(Api.Context,Elapsed div 1000);
  Api.Write(Api.Context,'.',1);
  Dec(Elapsed,(Elapsed div 1000)*1000);
  if Elapsed<100 then Api.Write(Api.Context,'0',1);
  if Elapsed<10 then Api.Write(Api.Context,'0',1);
  Api.WriteNumber(Api.Context,Elapsed);
  Api.Write(Api.Context,' secs'#10,-1);
end;
end.
