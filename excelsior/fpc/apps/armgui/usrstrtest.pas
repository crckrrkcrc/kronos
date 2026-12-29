program UsrStrTest;
{$mode objfpc}{$H+}{$B-}
uses StdIO;

procedure Run;
var First,Second: array[0..10] of AnsiChar;
    I: Integer;
begin
  First:='ABC';
  Second:='DEF';
  I:=0;
  while (I<High(First)) and (First[I]<>#0) and (First[I]=Second[I]) do Inc(I);
  if First[I]>Second[I] then StdIO.WriteString('"ABC" > "DEF"?!'#10,-1)
end;

begin
  Run
end.
