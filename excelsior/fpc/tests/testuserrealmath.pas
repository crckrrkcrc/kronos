program TestUserRealMath;
{$mode objfpc}{$H+}{$C+}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect, ExAot74_realMath, ExRealMath;

type EMathTrap = class(Exception);
var
  Image: TCodeModule;
  D: TDirectContext;
  Mem: array[0..31] of LongInt;
  Stack: array[0..3] of LongInt;
  SP,Fault,Checks: Integer;
  Returned: Boolean;

function EntryPC(N: Integer): Integer;
begin Result := PLongInt(@Image.Data[64+4*Image.Pool])[N] end;

procedure Trap(Code: Integer); cdecl;
begin
  Fault := Code;
  raise EMathTrap.CreateFmt('realMath trap %d',[Code]);
end;

procedure TrapValue(Kind,Value: Integer); cdecl;
begin
  Assert(Kind=0);
  Trap(Value);
end;

function Check(Address: Int64): Integer; cdecl;
begin
  if (Address<=0) or (Address>=D.Limit) then Trap(2);
  Result := Address;
end;

procedure Push(Value: Integer); cdecl;
begin
  Stack[SP] := Value;
  Inc(SP);
end;

function Pop: Integer; cdecl;
begin
  Dec(SP);
  Result := Stack[SP];
end;

procedure ReturnFrame; cdecl;
begin Returned := True end;

procedure Call(PC: Integer; ExpectedTrap: Integer=-1);
begin
  Fault := -1;
  Returned := False;
  try
    Run74(PC,D);
    Assert(Returned and (ExpectedTrap=-1));
  except
    on EMathTrap do
      if Returned or (Fault<>ExpectedTrap) then raise;
  end;
  Inc(Checks);
end;

procedure CheckResult(N: Integer; X: Single; Y: Single=0);
var Expected,Actual: Single;
begin
  Push(RealBits(X));
  if N in [10,11,17,20] then Push(RealBits(Y));
  Call(EntryPC(N));
  Assert(SP=1);
  if N=14 then begin
    Assert(Pop=ExRealMath.Round(X));
    Exit;
  end;
  Actual := RealValue(Pop);
  case N of
    2: Expected := ExRealMath.Sqrt(X);
    3: Expected := ExRealMath.Sin(X);
    4: Expected := ExRealMath.Cos(X);
    5: Expected := ExRealMath.Tg(X);
    6: Expected := ExRealMath.Ctg(X);
    7: Expected := ExRealMath.ArcTg(X);
    8: Expected := ExRealMath.ArcSin(X);
    9: Expected := ExRealMath.ArcCos(X);
    10: Expected := ExRealMath.Max(X,Y);
    11: Expected := ExRealMath.Min(X,Y);
    12: Expected := ExRealMath.RTod(X);
    13: Expected := ExRealMath.DTor(X);
    15: Expected := ExRealMath.Exp2(X);
    16: Expected := ExRealMath.Exp(X);
    17: Expected := ExRealMath.Pow(X,Y);
    18: Expected := ExRealMath.Ln(X);
    19: Expected := ExRealMath.Lg(X);
    20: Expected := ExRealMath.Log(X,Y);
  else raise Exception.Create('unknown realMath entry') end;
  if not (Abs(Actual-Expected)<=1e-5*Abs(Expected)) then
    raise Exception.CreateFmt('entry %d, x=%g y=%g got %g, expected %g',[N,X,Y,Actual,Expected]);
end;

procedure Reject(N,Code: Integer; X: Single; Y: Single=0);
begin
  Push(RealBits(X));
  if N in [10,11,17,20] then Push(RealBits(Y));
  Call(EntryPC(N),Code);
  Assert(SP=0);
end;

procedure CheckExtrema;
  procedure Extrema(Source,Last: Integer; Error: Integer=-1);
  begin
    Push(3); Push(4); Push(Source); Push(Last);
    Call(EntryPC(1),Error);
    Assert(SP=0);
  end;
begin
  Mem[3] := RealBits(8);
  Mem[4] := RealBits(-3);
  Mem[5] := RealBits(1);
  Extrema(3,2);
  Assert((RealValue(Mem[3])=-3) and (RealValue(Mem[4])=8));
  Extrema(Length(Mem),0,2);
  Extrema(High(Mem),High(Integer),2);
  Assert((RealValue(Mem[3])=-3) and (RealValue(Mem[4])=8));
  Extrema(0,-1);
  Assert((Mem[3]=$7F7FFFFF) and (Mem[4]=-$800001));
end;

procedure CheckFunctions;
const
  Angles: array[0..8] of Single = (0,0.5,pi4,pi2,ExRealMath.pi,4.0,7.0,10000.0,1e12);
var A: Single;
    K: Integer;
begin
  CheckResult(2,9);
  for A in Angles do begin
    CheckResult(3,A); CheckResult(3,-A);
    CheckResult(4,A); CheckResult(4,-A);
    CheckResult(7,A); CheckResult(7,-A);
  end;
  for K := -32 to 32 do begin
    A := K/32;
    CheckResult(8,A); CheckResult(9,A);
    CheckResult(14,K/2);
    CheckResult(15,K/3);
    CheckResult(16,K/4);
    if K<>0 then begin
      CheckResult(5,A); CheckResult(6,A);
      CheckResult(12,A); CheckResult(13,A);
    end;
    if K>0 then begin
      CheckResult(17,A,-1.25);
      CheckResult(18,A); CheckResult(19,A); CheckResult(20,A,2);
    end;
  end;
  CheckResult(10,4,6); CheckResult(11,4,6);
  CheckResult(14,-2147483648.0);
  CheckResult(14,2147483520.0);
  CheckResult(14,RealValue($3EFFFFFF));
  CheckResult(15,-127); CheckResult(15,126);
  CheckResult(16,-100); CheckResult(16,88);
  CheckResult(17,-2,3); CheckResult(17,0,0); CheckResult(17,3,2);
  CheckResult(18,RealValue(1));
  CheckResult(19,100);
  CheckResult(20,8,2);
  { x87 FSIN/FCOS do not reduce arguments >= 2^63. Use references for
    the exact binary32 value (2-2^-23)*2^127 at the far end of the range. }
  Push($7F7FFFFF);
  Call(EntryPC(3));
  Assert(Abs(RealValue(Pop)+0.5218765233)<1e-6);
  Push($7F7FFFFF);
  Call(EntryPC(4));
  Assert(Abs(RealValue(Pop)-0.8530210398)<1e-6);
end;

var I: Integer;
begin
  Init74(Image);
  Assert(not Image.NativeBody and (Image.Procs=26) and (Image.Pool=13) and
         (Length(Image.Imports)=1) and (Image.Imports[0].Target=55));
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.Argument := @Pop;
  D.ResultWord := @Push;
  D.ReturnFrame := @ReturnFrame;
  D.SlowCheck := @Check;
  D.Trap := @Trap;
  D.TrapValue := @TrapValue;
  Call(EntryPC(0));
  Assert((SP=1) and (Pop=0));
  D.Frame := 10;
  CheckExtrema;
  CheckFunctions;
  Reject(2,2,RealValue($7F800000));
  Reject(10,2,1,RealValue($7FC00000));
  Reject(17,2,1,RealValue($7F800000));
  Reject(2,66,-1); Reject(15,66,127);
  Reject(5,9,pi2); Reject(6,9,ExRealMath.pi);
  Reject(8,2,1.1); Reject(9,2,-1.1);
  Reject(14,2,2147483648.0);
  Reject(17,2,0,-1);
  Reject(18,79,-1); Reject(19,79,0);
  Reject(20,79,0,2); Reject(20,79,2,0); Reject(20,79,2,1);
  for I := 21 to Image.Procs-1 do Call(EntryPC(I),0);
  Assert(SP=0);
  WriteLn('realMath user functions, extrema, domains and bounds OK (',Checks,')');
end.
