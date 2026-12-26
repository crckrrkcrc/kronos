unit ExKrest7;
{$mode objfpc}{$H+}
interface
procedure Tst208;

implementation
uses ExKronos, SysUtils;

{ krest7.m TEST2. Independent arithmetic reference using shifts and subtraction. }
function IMul(X,Y: LongInt): LongInt;
var A,B,Z: Int64;
begin
  A := X;
  B := Y;
  if B<0 then begin A := -A; B := -B end;
  Z := 0;
  while B<>0 do
  begin
    if Odd(B) then Inc(Z,A);
    B := B shr 1;
    A := A shl 1;
  end;
  Result := LongInt(Z);
end;

function DivideRef(X,Y: LongInt; FloorMode: Boolean; out R: LongInt): LongInt;
var A,B,Q,Bit: Int64;
begin
  A := Abs(Int64(X));
  B := Abs(Int64(Y));
  Bit := 1;
  while A>B do
  begin
    B := B shl 1;
    Bit := Bit shl 1;
  end;
  Q := 0;
  while Bit<>0 do
  begin
    if A>=B then begin Dec(A,B); Inc(Q,Bit) end;
    B := B shr 1;
    Bit := Bit shr 1;
  end;
  if X<0 then A := -A;
  if (X<0)<>(Y<0) then
  begin
    Q := -Q;
    if FloorMode and (A<>0) then begin Dec(Q); Inc(A,Y) end;
  end;
  R := A;
  Result := LongInt(Q);
end;

procedure TestOne(X,Y: LongInt);
var Q,R: LongInt;
  procedure Verify(Code,Actual,Expected: LongInt);
  begin
    if Actual<>Expected then
      raise Exception.CreateFmt('krest7 %x (%d,%d) got %d expected %d',
                                [Code,X,Y,Actual,Expected]);
  end;
begin
  Verify($20811,LongInt(Int64(X)*Y),IMul(X,Y));
  if Y=0 then Exit;
  Q := DivideRef(X,Y,True,R);
  Verify($20814,KronosDivide(X,Y,kdDiv),Q);
  Verify($20815,KronosDivide(X,Y,kdMod),R);
  Q := DivideRef(X,Y,False,R);
  Verify($20816,KronosDivide(X,Y,kdQuot),Q);
  Verify($20817,KronosDivide(X,Y,kdRem),R);
end;

procedure Tst208;
const Inputs: array[0..14] of LongInt =
  (0,3,-3,334,13,777,7,-334,-13,-777,-7,1,-1,Low(LongInt),High(LongInt));
var X,Y: LongInt;
begin
  for X in Inputs do
    for Y in Inputs do TestOne(X,Y);
end;
end.
