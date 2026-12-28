unit his;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
var Id: LongInt;
    Line: PAnsiChar;
  {$I shelltool.inc}

begin
  if Api.Argc>1 then Fail('usage: his [TASK]');
  if Api.Argc=1 then begin
    Id := Api.Service(shInteger,0,nil);
    Api.Service(shHistory,Id,@Line)
  end else begin
    Api.Service(shLastError,0,@Line);
    if Line^=#0 then Exit
  end;
  Text(Line); Text(#10)
end;
end.
