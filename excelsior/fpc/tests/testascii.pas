program TestASCII;
{$mode objfpc}
uses ExASCII;

var
  I, Index, K, S, U: LongInt;

procedure Check(const Name: ShortString; Actual, Expected: LongInt);
begin
  if Actual <> Expected then
  begin
    WriteLn(StdErr, Name, '(', I, ') got ', Actual, ', expected ', Expected);
    Halt(1);
  end;
end;

begin
  for I := 0 to 255 do
  begin
    if System.Eof(Input) then Halt(2);
    ReadLn(Index, K, S, U);
    Check('index', Index, I);
    Check('Kind', Kind(Chr(I)), K);
    Check('Small', Ord(Small(Chr(I))), S);
    Check('Capital', Ord(Capital(Chr(I))), U);
  end;
  if not System.Eof(Input) then Halt(2);
  WriteLn('ExASCII: 768/768 OK');
end.
