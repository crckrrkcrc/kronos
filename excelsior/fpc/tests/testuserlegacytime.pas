program TestUserLegacyTime;
{$mode objfpc}{$H+}{$C+}{$B-}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect,
     ExAot853_LegacyKRONOS, ExAot861_LegacyTime, ExAot863_LegacyClock;

const
  Frame = 20;
  Dest = 40;
type
  EGuestTrap = class(Exception);
  TRunner = procedure(var PC: Integer; const D: TDirectContext);
var
  D: TDirectContext;
  Mem: array[0..63] of LongInt;
  Stack: array[0..4] of Integer;
  SP,Mask,ResultCount,Value,Calls: Integer;
  Returned: Boolean;
  Kronos,Times,Clock: TCodeModule;

procedure Trap(Code: Integer); cdecl;
begin raise EGuestTrap.CreateFmt('MX trap %d',[Code]) end;

function Check(Index: Int64): Integer; cdecl;
begin
  if (Index<=0) or (Index>=D.Limit) then Trap(2);
  Result := Index;
end;

function Pop: Integer; cdecl;
begin
  Assert(SP>0);
  Dec(SP);
  Result := Stack[SP];
end;

procedure Push(N: Integer); cdecl;
begin
  Inc(ResultCount);
  Value := N;
end;

procedure ReturnFrame; cdecl;
begin
  Assert((SP=0) and not Returned);
  Mask := Mem[D.Frame+3];
  Returned := True;
end;

function ReadMask: Integer; cdecl;
begin Result := Mask end;

procedure ForwardWords(A,B,C: Integer); cdecl;
var I: Integer;
begin
  if C=0 then Exit;
  A := A and $3FFFFFFF;
  B := B and $3FFFFFFF;
  if (C<0) or (A<=0) or (B<=0) or (A>D.Limit-C) or (B>D.Limit-C) then Trap(2);
  for I := 0 to C-1 do Mem[A+I] := Mem[B+I];
end;

function Service(Op,A,B: Integer): Integer; cdecl;
begin
  Inc(Calls);
  Assert(B=0);
  case Op of
    ioSysTime: begin
      if (A<0) or (A>5) then Trap(2);
      Result := 1000+A;
    end;
    ioTime: begin
      Assert(A=0);
      Result := -123;
    end;
  else Trap(1); Result := 0 end;
end;

procedure Call(const Image: TCodeModule; Run: TRunner; Number: Integer;
               const Args: array of Integer; Valid: Boolean=True);
var PC,I: Integer;
begin
  SP := Length(Args);
  for I := 0 to SP-1 do Stack[I] := Args[I];
  ResultCount := 0;
  Returned := False;
  Mem[Frame+3] := Mask;
  PC := PLongInt(@Image.Data[64+4*Image.Pool])[Number];
  Assert(PC=Number);
  try
    Run(PC,D);
    Assert(Valid and Returned and (SP=0));
    Assert(ResultCount=Ord((Image.Name='@Clock') or
                           ((Image.Name='@Time') and (Number=5)) or
                           ((Image.Name='@KRONOS') and (Number in [2..4]))));
  except
    on EGuestTrap do Assert(not Valid and not Returned);
  end;
end;

procedure TestKronos;
var I: Integer;
begin
  Assert((Kronos.Name='@KRONOS') and (Kronos.Procs=6));
  Mem[Dest] := 17;
  Mem[Dest+1] := 19;
  Call(Kronos,@Run853,1,[Dest+1 or $40000000,Dest or Low(Integer),3]);
  for I := 1 to 3 do Assert(Mem[Dest+I]=17);
  Call(Kronos,@Run853,1,[0,0,0]);
  Call(Kronos,@Run853,1,[Dest,Dest,-1],False);
  Call(Kronos,@Run853,1,[Dest,D.Limit-1,2],False);
  Call(Kronos,@Run853,1,[D.Limit-1,Dest,2],False);
  for I := -32 to 33 do begin
    Call(Kronos,@Run853,2,[-1,I]);
    Assert(Value=LongInt(High(Cardinal) shr (I and 31)));
    Call(Kronos,@Run853,3,[-1,I]);
    Assert(Value=LongInt(High(Cardinal) shl (I and 31)));
  end;
  Mask := Low(Integer);
  Call(Kronos,@Run853,4,[]);
  Assert(Value=Low(Integer));
  Call(Kronos,@Run853,5,[-12345]);
  Assert(Mask=-12345);
  Call(Kronos,@Run853,4,[]);
  Assert(Value=-12345);
end;

procedure TestClock;
var I: Integer;
begin
  Assert((Clock.Name='@Clock') and (Clock.Procs=3));
  Assert((Times.Name='@Time') and (Times.Procs=10));
  Call(Clock,@Run863,1,[]);
  Assert(Value=1002);
  Call(Clock,@Run863,2,[]);
  Assert(Value=-123);
  for I := 0 to 5 do begin
    Call(Times,@Run861,5,[I]);
    Assert(Value=1000+I);
  end;
  Call(Times,@Run861,5,[-1],False);
  Call(Times,@Run861,5,[6],False);
  Assert(Calls=10);
end;

procedure TestUnpack;
var Base: TDateTime;
    I: Integer;

  procedure Compare(N,T: Integer);
  var Y,M,Day: Word;
  begin
    Mem[Frame-2] := T;
    Mem[Frame-1] := Dest;
    Call(Times,@Run861,N,[Dest+1,Dest+2,Dest+3,Dest+4,Dest+5]);
    if T<0 then T := 0;
    DecodeDate(Base+T div 86400,Y,M,Day);
    Assert((Mem[Dest]=Y) and (Mem[Dest+1]=M) and (Mem[Dest+2]=Day));
    Assert((Mem[Dest+3]=T div 3600 mod 24) and (Mem[Dest+4]=T div 60 mod 60)
           and (Mem[Dest+5]=T mod 60));
  end;

begin
  Base := EncodeDate(1986,1,1);
  for I := 1 to 9 do if I<>5 then Compare(I,Low(Integer));
  for I := 0 to High(Integer) div 86400 do Compare(9,I*86400);
  Compare(9,86399);
  Compare(1,Trunc(EncodeDate(2000,3,1)-Base)*86400-1); { End of leap day. }
  Compare(9,High(Integer));
  Mem[Frame-2] := 3723; { 01:02:03. Seconds must win when outputs alias. }
  Mem[Frame-1] := Frame-2;
  Call(Times,@Run861,9,[Dest,Dest,Dest,Dest,Dest]);
  Assert((Mem[Frame-2]=1986) and (Mem[Dest]=3));
  Mem[Frame-1] := Dest;
  Mem[Dest] := 111;
  Call(Times,@Run861,9,[D.Limit,Dest+2,Dest+3,Dest+4,Dest+5],False);
  Assert(Mem[Dest]=111);
  Mem[Frame-1] := 0;
  Call(Times,@Run861,9,[Dest+1,Dest+2,Dest+3,Dest+4,Dest+5],False);
  Assert(Mem[Dest]=111);
  D.Frame := 2;
  Call(Times,@Run861,9,[Dest+1,Dest+2,Dest+3,Dest+4,Dest+5],False);
  Assert(SP=5); { A bad frame must trap before popping any arguments. }
  D.Frame := Frame;
  Assert(Calls=10);
end;

begin
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.Frame := Frame;
  D.Trap := @Trap;
  D.SlowCheck := @Check;
  D.Argument := @Pop;
  D.ResultWord := @Push;
  D.ReturnFrame := @ReturnFrame;
  D.ReadMask := @ReadMask;
  D.ForwardWords := @ForwardWords;
  D.Service := @Service;
  Init853(Kronos);
  Init861(Times);
  Init863(Clock);
  TestKronos;
  TestClock;
  TestUnpack;
  WriteLn('Legacy moves, shifts, masks, clocks and all MX calendar days OK');
end.
