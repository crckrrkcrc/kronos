{$mode objfpc}{$modeswitch nestedprocvars}{$H+}{$B-}{$J-}
uses ExArmCopy, BIO, StdIO, UsrFileIO, osKernel, ExArmClock;

{ krest.m exercises the machine executing the user program. Test equivalent
  operations in the ARM program on private scratch words. Device registers
  and raw trap vectors are unavailable to a user process. }
procedure Run;
var
  Stack,Global,CopyArea: array[0..255] of Cardinal;
  StackPtr,Mask,Tick,Current,Steps,I,J,K,Left,Right: Integer;
  A,B,Seed,Word,Value,Other: Cardinal;
  Q: array[0..31] of Integer;
  Seen: set of 0..31;
  Entry: procedure is nested;

  procedure Show(S: PAnsiChar);
  begin
    StdIO.WriteString(S)
  end;

  procedure Check(OK: Boolean);
  begin
    if OK then Exit;
    Show('FAIL '); Number(Current); Show(#10);
    BIO.CopyOp(cmStop,Current,nil)
  end;

  procedure Test(Id: Integer; MessageText: PAnsiChar);
  const Digits: PAnsiChar='0123456789ABCDEF';
  var Code: array[0..3] of AnsiChar;
      N: Integer;
  begin
    Current:=Id;
    for N:=2 downto 0 do begin Code[N]:=Digits[Id and 15]; Id:=Id shr 4 end;
    Code[3]:=#0;
    Show('TEST '); Show(@Code); Show(' -- '); Show(MessageText); Show(#10)
  end;

  function RandomWord: Cardinal;
  begin
    Seed:=Seed xor (Seed shl 13);
    Seed:=Seed xor (Seed shr 17);
    Seed:=Seed xor (Seed shl 5);
    Result:=Seed
  end;

  procedure Push(X: Cardinal);
  begin
    Check(StackPtr<Length(Stack));
    Stack[StackPtr]:=X; Inc(StackPtr)
  end;

  function Pop: Cardinal;
  begin
    Check(StackPtr>0);
    Dec(StackPtr); Result:=Stack[StackPtr]
  end;

  function Nest(Depth: Integer): Integer;
  var T: Integer;
  begin
    T:=Depth*37;
    if Depth=0 then Exit(0);
    Result:=Nest(Depth-1)+T;
    Check(T=Depth*37)
  end;

  procedure StackCheck(Count: Integer);
  var N: Integer;
  begin
    StackPtr:=0;
    for N:=0 to Count-1 do begin
      Global[N]:=RandomWord;
      Push(Global[N])
    end;
    for N:=Count-1 downto 0 do Check(Pop=Global[N]);
    Check(StackPtr=0)
  end;

  procedure Increment;
  begin
    Inc(Steps)
  end;

  procedure DivCheck(X,D: Cardinal);
  var Remain,Quotient: Cardinal;
  begin
    Quotient:=0; Remain:=X;
    while Remain>=D do begin Dec(Remain,D); Inc(Quotient) end;
    Check(Quotient*D<=X);
    Remain:=X-Quotient*D;
    Check(Remain<D);
    Check(Quotient*D+Remain=X)
  end;

  function Fits(X,LowBound,HighBound: Integer): Boolean;
  begin
    Result:=(X>=LowBound) and (X<=HighBound)
  end;

begin
  Seed:=$CB2D49D3;
  Show(#10#10'               KREST v0.0.0  hacked by Leopold /1988 March 14/'#10#10+
       '                                 (c)  KRONOS'#10#10);
  Current:=0;
  for I:=0 to 255 do begin
    Global[I]:=I;
    Check(Global[I]=Cardinal(I))
  end;
  Show('                     ---   preliminary test finished ---'#10#10);
  Test(1,'JFLC, JFL, JFSC, JFS, JBLC, JBL, JBSC, JBS, ORJP, ANDJP, NOT');
  I:=0; J:=0;
  while I<256 do begin
    if not ((I and 1=0) or (I=J)) then Inc(J);
    Inc(I)
  end;
  Check((I=256) and (J=128));
  Test(2,'COPT, DROP, LI0..LI0F, LIB, LID, LIW');
  StackPtr:=0;
  for I:=0 to 255 do begin Push(I); Push(Stack[StackPtr-1]); Check(Pop=Cardinal(I)); Check(Pop=Cardinal(I)) end;
  Test(3,'STACK bits');
  for I:=0 to 31 do begin Push(Cardinal(1) shl I); Check(Pop shr I=1) end;
  Test(4,'STACK positions'); StackCheck(256);
  Test(5,'STACK top'); Push($55555555); Push($AAAAAAAA); Check(Pop=$AAAAAAAA); Check(Pop=$55555555);
  Test(6,'LLW4..0F, SLW4..0F, LLA, LGA, LPA');
  for I:=4 to 15 do begin Stack[I]:=I; Check(PCardinal(@Stack[I])^=Cardinal(I)) end;
  Test(7,'LLW4..0F, SLW4..0F positions'); StackCheck(16);
  Test(8,'LLW 10..FF, SLW 10..FF positions'); StackCheck(256);
  Test(9,'LGW2..0F SGW2..0F');
  for I:=2 to 15 do begin Global[I]:=I; Check(Global[I]=Cardinal(I)) end;
  Test(10,'LGW2..0F SGW2..0F positions'); StackCheck(16);
  Test(11,'LGW 10..FF, SGW 10..FF  positions'); StackCheck(256);
  Test(12,'ALLOC, DECS, CL01..CL0F, RTN');
  for I:=1 to 15 do Check(Nest(I)=37*I*(I+1) shr 1);
  Test(13,'CL'); Check(Nest(64)=37*2080);
  Test(14,'STOT, LODT, SWAP, STORE, LODFV');
  for I:=0 to 127 do begin
    A:=RandomWord; B:=RandomWord;
    Push(A); Push(B); Value:=Pop; Other:=Pop; Push(Value); Push(Other);
    Check(Pop=A); Check(Pop=B)
  end;
  Test(15,'STORE, LODFV whole stack'); StackCheck(256);
  Test(16,'STOFV, LODFV whole stack'); StackCheck(256);
  Show(#10); Test($101,'LXB, SXB, LXW, SXW');
  for I:=0 to 255 do PByte(@CopyArea)[I]:=I;
  for I:=0 to 63 do Check(CopyArea[I]=Cardinal($03020100)+$04040404*Cardinal(I));
  Test($102,'OR, AND, XOR, BIC');
  for I:=0 to 255 do begin
    A:=RandomWord; B:=RandomWord;
    Check(((A or B) and not (A and B))=(A xor B));
    Check(((A and not B) or (A and B))=A)
  end;
  Test($103,'ROL, ROR, IN, BIT');
  A:=RandomWord; B:=A;
  for I:=1 to 32 do B:=(B shl 1) or (B shr 31);
  Check(A=B);
  Test($104,'LSW, SSW, LSW0..0F, SSW0..0F');
  for I:=0 to 255 do Stack[I]:=Global[I];
  for I:=0 to 255 do Check(Stack[I]=Global[I]);
  Test($105,'INC, DEC, INC1, DEC1');
  for I:=0 to 255 do begin A:=RandomWord; B:=A; Inc(B); Dec(B); Check(A=B) end;
  Test($106,'LSTA'); Check(PByte(@Stack[1])-PByte(@Stack[0])=4);
  Show(#10); Test($FFF,'QIN, QOUT');
  Left:=0; Right:=0;
  for I:=0 to 255 do begin
    Q[Right]:=I; Right:=(Right+1) and 31;
    if Right=Left then begin Check(Q[Left]=I-31); Left:=(Left+1) and 31 end
  end;
  I:=225;
  while Left<>Right do begin Check(Q[Left]=I); Inc(I); Left:=(Left+1) and 31 end;
  Show(#10); Test($201,'GETM, SETM');
  Mask:=0;
  for I:=0 to 31 do begin Mask:=Mask or (1 shl I); Check(Mask and (1 shl I)<>0) end;
  Test($202,'ADD, SUB');
  for I:=1 to 512 do begin A:=RandomWord; B:=RandomWord; Value:=A+B; Other:=Value-B; Check(Other=A) end;
  Test($203,'LSS, LEQ, GTR, GEQ, EQU, NEQ');
  for I:=-64 to 64 do for J:=-64 to 64 do begin
    Check((I<=J)=(J>=I)); Check((I<>J)=((I<J) or (I>J)))
  end;
  Test($204,'ABS, NEG');
  for I:=-256 to 256 do Check(Abs(-I)=Abs(I));
  Test($205,'LPC'); Entry:=@Increment; Steps:=0; Entry; Check(Steps=1);
  Test($206,'INCL, EXCL'); Seen:=[];
  for I:=0 to 31 do begin Include(Seen,I); Check(I in Seen); Exclude(Seen,I); Check(not (I in Seen)) end;
  Test($207,'LPW, SPW');
  for I:=0 to 255 do begin Word:=RandomWord; PCardinal(@Global[I])^:=Word; Check(Global[I]=Word) end;
  Test($208,'MUL, DIV, QUOT');
  for I:=0 to 512 do for J:=1 to 64 do DivCheck(I,J);
  Show(#10); Test($301,'soft TRAP');
  Check(not Fits(-1,0,255)); Check(not Fits(256,0,255));
  Test($302,'CLOCK');
  Tick:=osKernel.ClockOp(clkUptime,0,nil);
  osKernel.ClockOp(clkDelayMs,10,nil);
  Check(osKernel.ClockOp(clkUptime,0,nil)>=Tick);
  Show(#10); Test($401,'INCL, EXCL traps 4A');
  for I:=-32 to 63 do Check(Fits(I,0,31)=(Cardinal(I)<32));
  Test($402,'CHK, CHKZ');
  for I:=0 to 255 do Check(Fits(I,0,High(Stack)));
  Test($403,'SLEQ, SGEQ');
  for I:=0 to 255 do Check(Fits(I,0,255)=((I>=0) and (I<=255)));
  Test($404,'COMP (slow)');
  for I:=0 to 255 do CopyArea[I]:=Global[I];
  for I:=1 to 8 do begin
    Number(I); Show(#10);
    for J:=0 to 255 do begin
      CopyArea[J]:=not Global[J];
      for K:=0 to 255 do Check((Global[K]=CopyArea[K])=(J<>K));
      CopyArea[J]:=Global[J]
    end
  end;
  Test($405,'MOVE');
  for I:=0 to 255 do begin
    for J:=I downto 1 do CopyArea[J]:=CopyArea[J-1];
    for J:=1 to I do Check(CopyArea[J]=Global[J-1]);
    for J:=0 to I do CopyArea[J]:=Global[J]
  end;
  Show(#10); Test($901,'CI, GB, GB1');
  Steps:=0; for I:=0 to 31 do Entry; Check(Steps=32);
  Test($902,'FOR1, FOR2'); Steps:=0;
  for I:=255 downto 0 do Inc(Steps,I);
  Check(Steps=32640);
  Test($903,'ENTC, XIT');
  I:=0; repeat Inc(I); if I=128 then Break until False; Check(I=128);
  Test($904,'CF'); Steps:=0;
  for I:=0 to 255 do begin Entry; Check(Steps=I+1) end;
  Show(#10'KREST FINISHED'#10)
end;

begin
  Run
end.
