unit ExRealMath;
{$mode objfpc}{$H+}
interface
const
  e = 2.7182818285;
  pi = 3.1415926535;
  pi2 = pi/2;
  pi4 = pi/4;
  maxREAL = 3.4028234663852886e38;
  minREAL = -maxREAL;

procedure Ext(out Lo,Hi: Single; const X: array of Single);
function Max(X,Y: Single): Single;
function Min(X,Y: Single): Single;
function Round(X: Single): LongInt;
function RTod(X: Single): Single;
function DTor(X: Single): Single;
function Sqrt(X: Single): Single;
function Sin(X: Single): Single;
function Cos(X: Single): Single;
function Tg(X: Single): Single;
function Ctg(X: Single): Single;
function ArcTg(X: Single): Single;
function ArcSin(X: Single): Single;
function ArcCos(X: Single): Single;
function Exp2(X: Single): Single;
function Exp(X: Single): Single;
function Pow(X,Y: Single): Single;
function Ln(X: Single): Single;
function Lg(X: Single): Single;
function Log(X,Y: Single): Single;

implementation
uses Math, SysUtils;

procedure Ext(out Lo,Hi: Single; const X: array of Single);
var V: Single;
begin
  Lo := maxREAL;
  Hi := minREAL;
  for V in X do
  begin
    if V<Lo then Lo := V;
    if V>Hi then Hi := V;
  end;
end;

function Max(X,Y: Single): Single;
begin if X>Y then Result := X else Result := Y end;
function Min(X,Y: Single): Single;
begin if X<Y then Result := X else Result := Y end;
function Round(X: Single): LongInt;
var I: Int64;
begin
  I := Trunc(X);
  if Abs(Frac(X))>=0.5 then
    if X<0 then Dec(I) else Inc(I);
  if (I<Low(LongInt)) or (I>High(LongInt)) then raise ERangeError.Create('realMath.round');
  Result := I;
end;
function RTod(X: Single): Single;
begin Result := X*180/pi end;
function DTor(X: Single): Single;
begin Result := X*pi/180 end;

procedure Domain;
begin raise EInvalidOp.Create('realMath: argument outside domain') end;

function Sqrt(X: Single): Single;
begin
  if X<0 then Domain;
  Result := System.Sqrt(X);
end;
function Sin(X: Single): Single;
begin
  if Abs(X)=Single(pi) then Exit(0);
  Result := System.Sin(X);
end;
function Cos(X: Single): Single;
begin
  if Abs(X)=Single(pi2) then Exit(0);
  Result := System.Cos(X);
end;
function Tg(X: Single): Single;
begin Result := Sin(X)/Cos(X) end;
function Ctg(X: Single): Single;
begin Result := Cos(X)/Sin(X) end;
function ArcTg(X: Single): Single;
begin Result := System.ArcTan(X) end;
function ArcSin(X: Single): Single;
begin
  if Abs(X)>1 then Domain;
  Result := Math.ArcSin(X);
end;
function ArcCos(X: Single): Single;
begin
  if Abs(X)>1 then Domain;
  Result := Math.ArcCos(X);
end;
function Exp2(X: Single): Single;
begin
  if X < -126.099 then Exit(0);
  if X > 126.099 then Domain;
  Result := Math.Power(2.0,X);
end;
function Exp(X: Single): Single;
begin Result := System.Exp(X) end;
function Ln(X: Single): Single;
begin
  if X<=0 then Domain;
  Result := System.Ln(X);
end;
function Lg(X: Single): Single;
begin Result := Ln(X)*0.434294481903 end;
function Log(X,Y: Single): Single;
begin Result := Ln(X)/Ln(Y) end;
function Pow(X,Y: Single): Single;
begin
  { Preserve the unusual nonpositive-base rule in realMath.m. }
  if X<=0 then
  begin
    if Y=0 then Exit(1);
    if Y<0 then Domain;
    Exit(0);
  end;
  Result := Exp(Ln(X)*Y);
end;
end.
