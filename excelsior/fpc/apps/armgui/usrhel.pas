program UsrHel;
{$mode objfpc}{$H+}{$J-}
uses ExProgram, ExArmApi;

{$I usrhel.inc}

procedure Run(const Api: TArmApi);
begin
  Api.Write(Api.Context,@Font[0],SizeOf(Font))
end;

begin
  Run(CurrentApi^)
end.
