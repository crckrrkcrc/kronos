procedure Run74(var PC: Integer; const D: TDirectContext);
const
  PiValue = 3.1415926535;
  HalfPi = PiValue/2;
  LnTwo = 0.69314718055994530942;
type
  TDoubleBits = record
    case Boolean of
      False: (Value: Double);
      True: (Lo,Hi: Cardinal);
  end;
var
  N,Bits,Second: Integer;
  X,Y,R: Single;

  procedure Extrema;
  var Last,Source,Lo,Hi,I: Integer;
      Smallest,Largest,V: Single;
  begin
    Last := D.Argument();
    Source := D.Argument();
    Hi := D.Check(D.Argument());
    Lo := D.Check(D.Argument());
    Smallest := RealValue($7F7FFFFF);
    Largest := -Smallest;
    if Last>=0 then begin
      D.Check(Source);
      D.Check(Int64(Source)+Last);
      { The result pointers may alias elements of the source array. }
      for I := 0 to Last do begin
        V := RealValue(D.ReadWord(Source+I));
        if V<Smallest then Smallest := V;
        if V>Largest then Largest := V;
      end;
    end;
    D.WriteWord(Lo,RealBits(Smallest));
    D.WriteWord(Hi,RealBits(Largest));
  end;

  function Nearest(V: Single): Integer;
  begin
    if (V < -2147483648.0) or (V>=2147483648.0) then D.Trap(2);
    Result := TruncBits(Cardinal(RealBits(V)));
    if Abs(V-Result)>=0.5 then
      if V<0 then Dec(Result) else Inc(Result);
  end;

  { Reduce |V| to the nearest multiple of pi/2. Keep the low two
    integer bits and the fraction of V * 2/pi. A binary32 mantissa
    times one base-256 digit and the carry fits in an unsigned word.
    With 192 bits of 2/pi even maxREAL has 64 guard bits. }
  function ReduceAngle(V: Single; out Quadrant: Integer): Double;
  const
    TwoOverPi: array[0..23] of Byte = (
      $41,$90,$43,$3C,$99,$95,$62,$DB,$C0,$DD,$34,$F5,
      $D1,$57,$27,$FC,$29,$15,$44,$4E,$6E,$83,$F9,$A2);
  var Product: array[0..28] of Byte;
      Mantissa,Carry: Cardinal;
      I,Shift,Index,Head: Integer;
      Fraction: Double;
  begin
    if V<=HalfPi/2 then begin Quadrant := 0; Exit(V) end;
    Mantissa := Cardinal(RealBits(V));
    Shift := 192+23+127-Integer(Mantissa shr 23);
    Mantissa := (Mantissa and $7FFFFF) or $800000;
    Carry := 0;
    for I := 0 to High(TwoOverPi) do begin
      Carry := Carry+Mantissa*Cardinal(TwoOverPi[I]);
      Product[I] := Carry and 255;
      Carry := Carry shr 8;
    end;
    for I := 24 to High(Product) do begin
      Product[I] := Carry and 255;
      Carry := Carry shr 8;
    end;
    Index := Shift shr 3;
    Shift := Shift and 7;
    Head := Product[Index]+Integer(Product[Index+1])*256;
    Quadrant := (Head shr Shift) and 3;
    Fraction := 0;
    for I := Index-8 to Index-1 do Fraction := (Fraction+Product[I])/256;
    Fraction := (Fraction+(Head and ((1 shl Shift)-1)))/(1 shl Shift);
    if Fraction>=0.5 then begin
      Fraction := Fraction-1;
      Quadrant := (Quadrant+1) and 3;
    end;
    Result := Fraction*1.57079632679489661923;
  end;

  procedure SinCos(V: Single; out Sine,Cosine: Single);
  var A,Z,S,C: Double;
      Q: Integer;
  begin
    A := ReduceAngle(Abs(V),Q);
    Z := A*A;
    { On [-pi/4,pi/4] the next Taylor terms are below 4e-13. }
    S := A*(1+Z*(-1/6+Z*(1/120+Z*(-1/5040+Z*(1/362880+Z*(-1/39916800+Z/6227020800))))));
    C := 1+Z*(-1/2+Z*(1/24+Z*(-1/720+Z*(1/40320+Z*(-1/3628800+Z/479001600)))));
    case Q of
      0: begin Sine := S; Cosine := C end;
      1: begin Sine := C; Cosine := -S end;
      2: begin Sine := -S; Cosine := -C end;
      3: begin Sine := -C; Cosine := S end;
    end;
    if V<0 then Sine := -Sine;
    { Match the exact single-precision zeros of ExRealMath. }
    if Abs(V)=Single(PiValue) then Sine := 0;
    if Abs(V)=Single(HalfPi) then Cosine := 0;
  end;

  function InverseTangent(V: Double): Double;
  var A,Z,P: Double;
      K: Integer;
      Invert: Boolean;
  begin
    A := Abs(V);
    Invert := A>1;
    if Invert then A := 1/A;
    { Two half-angle steps give |A| <= tan(pi/16). }
    for K := 1 to 2 do A := A/(1+System.Sqrt(1+A*A));
    Z := A*A;
    P := 0;
    for K := 9 downto 0 do P := 1/(2*K+1)-Z*P;
    Result := 4*A*P;
    if Invert then Result := HalfPi-Result;
    if V<0 then Result := -Result;
  end;

  function NaturalLog(V: Single): Single;
  var M: TDoubleBits;
      E,K: Integer;
      T,Z,P: Double;
  begin
    if V<=0 then D.TrapValue(0,79);
    { Converting to binary64 normalizes every positive binary32 value,
      including subnormals. Centre the mantissa around one for atanh. }
    M.Value := V;
    E := Integer(M.Hi shr 20)-1023;
    M.Hi := (M.Hi and $FFFFF) or $3FF00000;
    if M.Value>1.414213562373095 then begin
      M.Value := M.Value*0.5;
      Inc(E);
    end;
    T := (M.Value-1)/(M.Value+1);
    Z := T*T;
    P := 0;
    for K := 8 downto 0 do P := 1/(2*K+1)+Z*P;
    Result := E*LnTwo+2*T*P;
  end;

  function Exponential(V: Double): Single;
  var Scale: TDoubleBits;
      E,K: Integer;
      T,P: Double;
  begin
    if V < -104 then Exit(0);
    if V>88.72283908187067 then D.Trap(2);
    E := Nearest(V/LnTwo);
    T := V-E*LnTwo;
    P := 1;
    for K := 12 downto 1 do P := 1+T*P/K;
    Scale.Lo := 0;
    Scale.Hi := Cardinal(E+1023) shl 20;
    Result := P*Scale.Value;
  end;

  function Ratio(A,B: Single): Single;
  begin
    if B=0 then D.Trap(9);
    Result := A/B;
  end;

var S,C: Single;
    Angle: Double;
begin
  N := 0;
  while (N<=High(RealMathEntry)) and (RealMathEntry[N]<>PC) do Inc(N);
  if N>High(RealMathEntry) then D.Trap(0);
  if N=0 then D.ResultWord(0)
  else if N=1 then Extrema
  else begin
    Second := 0;
    if N in [10,11,17,20] then Second := D.Argument();
    Bits := D.Argument();
    if ((Bits and $7FFFFFFF)>=$7F800000) or ((Second and $7FFFFFFF)>=$7F800000) then D.Trap(2);
    X := RealValue(Bits);
    Y := RealValue(Second);
    case N of
      2: begin
        if X<0 then D.TrapValue(0,66);
        R := System.Sqrt(X);
      end;
      3..6: begin
        SinCos(X,S,C);
        case N of
          3: R := S;
          4: R := C;
          5: R := Ratio(S,C);
          6: R := Ratio(C,S);
        end;
      end;
      7: R := InverseTangent(X);
      8,9: begin
        if Abs(X)>1 then D.Trap(2);
        if Abs(X)=1 then begin
          if N=8 then R := X*HalfPi else R := (1-X)*HalfPi;
        end else begin
          Angle := InverseTangent(X/System.Sqrt(1-Double(X)*X));
          if N=8 then R := Angle else R := HalfPi-Angle;
        end;
      end;
      10: if X>Y then R := X else R := Y;
      11: if X<Y then R := X else R := Y;
      12: R := X*180/PiValue;
      13: R := X*PiValue/180;
      14: begin
        D.ResultWord(Nearest(X));
        D.ReturnFrame();
        Exit;
      end;
      15: begin
        if X>126.099 then D.TrapValue(0,66);
        if X < -126.099 then R := 0 else R := Exponential(X*LnTwo);
      end;
      16: R := Exponential(X);
      17: begin
        { realMath.m defines zero for all nonpositive bases with Y>0. }
        if X>0 then R := Exponential(Single(NaturalLog(X)*Y))
        else if Y=0 then R := 1
        else if Y<0 then D.Trap(2)
        else R := 0;
      end;
      18: R := NaturalLog(X);
      19: R := NaturalLog(X)*0.434294481903;
      20: begin
        if Y=1 then D.TrapValue(0,79);
        R := NaturalLog(X)/NaturalLog(Y);
      end;
    end;
    D.ResultWord(RealBits(R));
  end;
  D.ReturnFrame();
end;
