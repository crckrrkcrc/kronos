unit UsrHel;
{$mode objfpc}{$H+}{$J-}
interface
implementation
uses ExArmApi;

{$I usrhel.inc}

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
begin
  Api.Write(Api.Context,@Font[0],SizeOf(Font))
end;
end.
