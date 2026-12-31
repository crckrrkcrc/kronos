program UsrOrbit;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, ExUserMath;

{ users/math/orbit.m (Dima, 30-Jul-88). Keep binary32 rounding at each
  arithmetic step, including the sample increments along both axes. }
{$I usrlabtam.inc}

type TRealWord=record
  case Boolean of
    False: (S: Single);
    True: (Bits: Cardinal)
end;

function Whole(V: Single): Integer; inline;
var W: TRealWord;
begin
  W.S:=V;
  Result:=TruncBits(W.Bits)
end;

{ The Labtam graph uses only the bounded interval |y|<=10.
  Reduce the angle before evaluating the realMath polynomials. }
procedure SineCosine(X: Single; out Sine,Cosine: Single);
const HalfPi=1.57079632679489661923;
var A,Z,S,C: Double;
    Q: Integer;
begin
  if X<0 then A:=-X else A:=X;
  Q:=Whole(A/HalfPi+0.5);
  A:=A-Q*HalfPi;
  Z:=A*A;
  S:=A*(1+Z*(-1/6+Z*(1/120+Z*(-1/5040+Z*(1/362880+Z*(-1/39916800+Z/6227020800))))));
  C:=1+Z*(-1/2+Z*(1/24+Z*(-1/720+Z*(1/40320+Z*(-1/3628800+Z/479001600)))));
  case Q and 3 of
    0: begin Sine:=S; Cosine:=C end;
    1: begin Sine:=C; Cosine:=-S end;
    2: begin Sine:=-S; Cosine:=-C end;
    3: begin Sine:=-C; Cosine:=S end
  end;
  if X<0 then Sine:=-Sine
end;

function Exponential(Y: Single): Single;
const LnTwo=0.69314718055994530942;
var E,K: Integer;
    T,P: Double;
    Scale: TRealWord;
begin
  if Y<0 then E:=Whole(Y/LnTwo-0.5) else E:=Whole(Y/LnTwo+0.5);
  T:=Y-E*LnTwo;
  P:=1;
  for K:=12 downto 1 do P:=1+T*P/K;
  Scale.Bits:=Cardinal(E+127) shl 23;
  Result:=P*Scale.S
end;

function Converges(X,Y: Single): Boolean;
var E,Inv,S,C: Single;
    K: Integer;
begin
  for K:=1 to 51 do begin
    E:=Exponential(Y);
    Inv:=1/E;
    SineCosine(X,S,C);
    Y:=C*(E-Inv)*0.5;
    X:=S*(E+Inv)*0.5;
    if (K>50) or (Abs(Y)<0.5) then Exit(True);
    if Abs(Y)>10 then Exit(False)
  end;
  Result:=True
end;

procedure Run;
const Cols=Width-32; Rows=Height-16;
var Frame: TPanel;
    X,Y,DX,DY,StepX,StepY: Single;
    I,J,Key: Integer;
begin
  OpenPanel(Frame);
  ClearPanel(Frame);
  DX:=1/100;
  DY:=DX*0.75;
  StepX:=2/Cols; StepY:=1.5/Rows;
  X:=-1;
  while X<=1 do begin
    Y:=0.75;
    while Y<=2.25 do begin
      if Converges(X,Y) then begin
        I:=Whole((X+1)/StepX);
        J:=Rows-Whole((Y-0.75)/StepY);
        if (Cardinal(I)<Width) and (Cardinal(J)<Height) then Frame.Pixels[J,I]:=2
      end;
      Y:=Y+DY
    end;
    X:=X+DX;
    if ReadKey(0)<0 then Exit
  end;
  Terminal.Gui(guiIndexedFrame,Width,Height,@Frame);
  Key:=ReadKey(-1);
  if Key=0 then Exit
end;

begin
  Run
end.
