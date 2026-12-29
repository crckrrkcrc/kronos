program UsrStrTest;
{$mode objfpc}{$H+}{$B-}
uses ExProgram, ExArmApi;

procedure Run(const Api: TArmApi);
var First,Second: array[0..10] of AnsiChar;
    I: Integer;
begin
  First:='ABC';
  Second:='DEF';
  I:=0;
  while (I<High(First)) and (First[I]<>#0) and (First[I]=Second[I]) do Inc(I);
  if First[I]>Second[I] then Api.Write(Api.Context,'"ABC" > "DEF"?!'#10,-1)
end;

begin
  Run(CurrentApi^)
end.
