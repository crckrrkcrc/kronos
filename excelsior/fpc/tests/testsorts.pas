program TestSorts;
{$mode objfpc}
uses SysUtils, ExSorts;

const
  Key: array[0..2] of Cardinal = (0, $80000000, $FFFFFFFF);
  Context = 123;
type
  TBuffer = array[0..8] of Cardinal;
var
  A, B: TBuffer;
  N, Cases, Tested: Integer;

function Cmp(X, Y: Cardinal): LongInt;
begin
  Result := Ord(X > Y) - Ord(X < Y);
end;

function Compare(C: Cardinal; I, J: LongInt): LongInt;
begin
  if C <> Context then Halt(2);
  Result := Cmp(B[I], B[J]);
end;

procedure Exchange(C: Cardinal; I, J: LongInt);
var T: Cardinal;
begin
  if C <> Context then Halt(3);
  T := B[I];
  B[I] := B[J];
  B[J] := T;
end;

procedure Run(Input: Integer);
var
  Counts: array[0..2] of Integer;
  I, J, K: Integer;
begin
  FillChar(Counts, SizeOf(Counts), 0);
  for I := 0 to N-1 do
  begin
    K := Input mod 3;
    Input := Input div 3;
    Inc(Counts[K]);
    A[I] := Key[K];
  end;
  A[N] := 42;
  B := A;
  {$ifdef TEST_HEAP}
  HeapW(A, N, @Cmp);
  Heap(Context, N, @Compare, @Exchange);
  {$else}
  QuickW(A, N, @Cmp);
  Quick(Context, N, @Compare, @Exchange);
  {$endif}
  I := 0;
  for K := 0 to 2 do
    for J := 1 to Counts[K] do
    begin
      if (A[I] <> Key[K]) or (B[I] <> Key[K]) then Halt(4);
      Inc(I);
    end;
  if (A[N] <> 42) or (B[N] <> 42) then Halt(5);
  Inc(Tested);
end;

var Index: Integer;
begin
  Cases := 1;
  Tested := 0;
  for N := 0 to 8 do
  begin
    for Index := 0 to Cases-1 do Run(Index);
    Cases := Cases*3;
  end;
  try
    {$ifdef TEST_HEAP}
    HeapW(A, Length(A)+1, @Cmp);
    {$else}
    QuickW(A, Length(A)+1, @Cmp);
    {$endif}
    Halt(6);
  except
    on ERangeError do WriteLn('ExSorts: ', Tested, ' inputs per procedure OK');
  end;
end.
