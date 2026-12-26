program TestRandom;
{$mode objfpc}
uses ExKronos, ExRandom;
var R,Other: TExRandom;
    I: Integer;
    X,Y: TExWord;
    A,B: LongInt;
begin
  R.Reset;
  Other.Reset;
  Y := $12340000;
  for I := 0 to 10 do
  begin
    if I = 6 then
    begin
      R.Init(13);
      R.Init16(3);
    end;
    R.Random(X);
    R.Rand16(Y);
    ReadLn(A,B);
    if (LongInt(X) <> A) or (LongInt(Y) <> B) then Halt(1);
  end;
  Other.Random(X);
  if X <> 733700828 then Halt(2);
  WriteLn('Random: 11 pairs and independent state OK');
end.
