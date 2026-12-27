unit ExUserMath;
{$mode objfpc}{$Q-}{$R-}
interface

type TDivision = (kdDiv,kdMod,kdQuot,kdRem);
function KronosDivide(A,B: LongInt; Operation: TDivision): LongInt;

function TruncBits(Bits: Cardinal): LongInt;

implementation

function TruncBits(Bits: Cardinal): LongInt;
var Exponent: Integer;
    Mantissa: Cardinal;
begin
  { The MX result is the low word of Trunc(Single). Decode IEEE binary32
    directly to avoid loading the RTL's floating-point error state. }
  Exponent := Integer((Bits shr 23) and $FF)-127;
  if Exponent<0 then Exit(0);
  if Exponent>=63 then begin
    if (Bits and $80000000=0) or ((Bits and $7FFFFFFF)>$7F800000) then Exit(-1);
    Exit(0)
  end;
  if Exponent>=55 then Exit(0);
  Mantissa := (Bits and $7FFFFF) or $800000;
  if Exponent>=23 then Result := LongInt(Mantissa shl (Exponent-23))
  else Result := LongInt(Mantissa shr (23-Exponent));
  if Bits and $80000000<>0 then Result := -Result
end;

function KronosDivide(A,B: LongInt; Operation: TDivision): LongInt;
var Dividend,Divisor,Q,R: Cardinal;
    I: Integer;
begin
  { ARMv6 has no integer DIV. The translated code traps a zero divisor
    before this call. Use unsigned magnitudes so MININT / -1 wraps like MX,
    without pulling in the RTL's exception handler or writable globals. }
  Dividend := Cardinal(Abs(Int64(A)));
  Divisor := Cardinal(Abs(Int64(B)));
  Q := 0;
  R := 0;
  for I := 31 downto 0 do begin
    R := (R shl 1) or ((Dividend shr I) and 1);
    if R>=Divisor then begin
      R := R-Divisor;
      Q := Q or (Cardinal(1) shl I)
    end
  end;
  if (A<0)<>(B<0) then Q := -Q;
  if A<0 then R := -R;
  { QUOT and REM truncate. DIV rounds down, MOD has the divisor's sign. }
  if (Operation in [kdDiv,kdMod]) and (R<>0) and ((A<0)<>(B<0)) then begin
    Dec(Q);
    Inc(R,Cardinal(B))
  end;
  if Operation in [kdDiv,kdQuot] then Result := LongInt(Q)
  else Result := LongInt(R)
end;

end.
