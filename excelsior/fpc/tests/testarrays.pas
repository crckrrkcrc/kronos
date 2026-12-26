program TestArrays;
{$mode objfpc}{$H+}
uses SysUtils, ExArrProbe, ExStrings;

var
  B: array[0..5] of AnsiChar;
  Empty: array of AnsiChar;
  I, Rows: LongInt;
  Ok: Boolean;

procedure Compare(X, Y, Z: LongInt);
var A, D, E: LongInt;
begin
  Inc(Rows);
  if Eof(Input) then Halt(2);
  ReadLn(A, D, E);
  if (X <> A) or (Y <> D) or (Z <> E) then
  begin
    WriteLn(StdErr, 'Row ', Rows, ' got ', X, ' ', Y, ' ', Z,
            ', expected ', A, ' ', D, ' ', E);
    Halt(1);
  end;
end;

begin
  { Mirrors tests/guest/arrref.m. Explicit terminators model mx string literals. }
  Compare(Exercise(), Relay([]), Total(3, [1,4]));
  Compare(Last([7]), Last([3,5,11]), Relay([2,3]));
  ExStrings.Copy(B, 'abcdefg'#0);
  Compare(Len(B), Ord(B[4]), Ord(B[5]));
  ExStrings.Delete(B, 1, 3);
  App(B, 'fg'#0);
  Compare(Len(B), Ord(B[1]), Ord(B[3]));
  ExStrings.Insert(B, 1, 2);
  I := 1;
  Skip(B, I, ' ');
  Compare(Len(B), I, Ord(B[5]));
  Search(B, I, 'f');
  Scan(B, I, 'fg'#0, Ok);
  Compare(I, Ord(Ok), Ord(B[0]));
  Sub_Str(B, '0123456'#0, 2, 3);
  Replace(B, 'XY'#0, 1, 2);
  Compare(Len(B), Ord(B[0]), Ord(B[2]));
  Sub_Arr(B, '0123456'#0, 3, 2);
  Compare(Len(B), Ord(B[0]), Ord(B[1]));
  if not Eof(Input) then Halt(2);

  Empty := nil;
  ExStrings.Copy(Empty, B);
  App(Empty, B);
  if Len(Empty) <> 0 then Halt(3);
  SetLength(Empty, 1);
  ExStrings.Copy(Empty, B);
  if Empty[0] <> #0 then Halt(4);
  SetLength(Empty, 4);
  ExStrings.Copy(Empty, ['a', #0, 'b']);
  if (Len(Empty) <> 1) or (Empty[0] <> 'a') then Halt(5);
  I := 0;
  Scan(Empty, I, ['a','x'], Ok);
  if Ok or (I <> 1) then Halt(6);
  I := -1;
  try
    Search(B, I, 'a');
    Halt(7);
  except
    on ERangeError do WriteLn('Arrays and Strings: ', Rows, ' VM rows and bounds OK');
  end;
end.
