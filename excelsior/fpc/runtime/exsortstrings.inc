{ Native replacement of COMP and the KOI8-R collation loops in Sorts.m.
  The open array boundary acts as an implicit terminator. }
function CompareChars(const A,B: array of TExChar; Mode: Integer): TExInteger;
var I,X,Y: Integer;
begin
  I := 0;
  repeat
    X := 0;
    Y := 0;
    if I < Length(A) then X := Ord(A[I]);
    if I < Length(B) then Y := Ord(B[I]);
    if Mode = 2 then
    begin
      X := FoldedOrder[X];
      Y := FoldedOrder[Y];
    end;
    if (X = 0) or (X <> Y) then Break;
    Inc(I);
  until False;
  if Mode = 1 then Result := LetterOrder[X]-LetterOrder[Y]
  else Result := X-Y;
end;

function str_comp(const A,B: array of TExChar): TExInteger;
begin
  Result := CompareChars(A,B,0);
end;

function abc_comp(const A,B: array of TExChar): TExInteger;
begin
  Result := CompareChars(A,B,1);
end;

function abc_comp_folded(const A,B: array of TExChar): TExInteger;
begin
  Result := CompareChars(A,B,2);
end;
