program UsrHel;
{$mode objfpc}{$H+}{$J-}
uses StdIO;

{$I usrhel.inc}

procedure Run;
begin
  StdIO.WriteString(@Font[0],SizeOf(Font))
end;

begin
  Run
end.
