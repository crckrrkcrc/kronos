program TestNativePure;
{$mode objfpc}{$H+}{$B-}
uses SysUtils, ExRealMath, ExMyEditor, ExDebug, ExStatistics, ExMetrics,
     ExAot40_Statistics, ExAot44_myEditor, ExAot49_deBug, ExAot52_coolDefs,
     ExAot74_realMath, ExCodeTypes, ExASCII, ExLowLevel, ExAot32_ASCII,
     ExAot35_lowLevel, ExAot290_lowlevel2, ExAot528_lowlevel7;

var M: TCodeModule;
    Base,PC,SP,Returns: Integer;
    Stack: array[0..15] of Integer;
    Mem: array[0..31] of LongInt;
    Finished: Boolean;
    Current: Integer;

procedure Trap(const Reason: string);
begin raise ERangeError.Create(Reason) end;

procedure Check(OK: Boolean);
begin if not OK then raise Exception.CreateFmt('%s entry %d',[M.Name,PC]) end;

function WordAt(const Data: TBytes; Index: Integer): Cardinal;
begin Result := LEtoN(PCardinal(@Data[Index*4])^) end;

function Global(N: Integer): Integer;
begin Result := N end;

procedure Push(V: LongInt);
begin Stack[SP] := V; Inc(SP) end;

function Pop: LongInt;
begin Dec(SP); Result := Stack[SP] end;

procedure ReturnFrame;
begin Inc(Returns) end;

function Addr(N: Int64): Integer;
begin
  if (N<=0) or (N>High(Mem)) then Trap('memory bounds');
  Result := N;
end;

function ByteIndex(W,Offset: Integer): Integer;
begin
  if (Offset<0) or (W<=0) or (Int64(W)*4+Offset>=SizeOf(Mem)) then Trap('byte bounds');
  Result := W*4+Offset;
end;

procedure ForwardWords(Dest,Src,N: Integer);
var I: Integer;
begin
  for I := 0 to N-1 do Mem[Dest+I] := Mem[Src+I];
end;

{$I expurecalls.inc}
{$I expure.inc}

function PopText: RawByteString;
var Last,Source: Integer;
begin
  Last := Pop;
  Source := Addr(Pop);
  SetString(Result,PAnsiChar(@Mem[Source]),Last+1);
end;

procedure GetStatistic;
var Dest: Integer;
    Val: Cardinal;
    Snapshot: TSystemSnapshot;
begin
  Snapshot := Default(TSystemSnapshot);
  Snapshot.Version := 1310;
  Dest := Addr(Pop);
  ExStatistics.Get(Snapshot,Pop,Val);
  Mem[Dest] := LongInt(Val);
end;

{$I exnativelib.inc}

procedure Entry(N: Integer);
begin
  Base := 64+4*M.Pool;
  PC := WordAt(M.Data,Base div 4+N);
  Returns := 0;
end;

procedure TestChars;
var I,Index,K,S,U,N: Integer;
begin
  Init32(M);
  Entry(0); NativeASCII; Check(Pop=0);
  for I := 0 to 255 do begin
    ReadLn(Index,K,S,U);
    Check(Index=I);
    for N := 1 to 3 do begin
      Entry(N); Push(I); NativeASCII;
      Check((Returns=1) and (SP=1));
      case N of
        1: Check(Pop=K);
        2: Check(Pop=S);
        3: Check(Pop=U);
      end;
    end;
  end;
  Push(256);
  try NativeASCII; Check(False) except on ERangeError do Check(SP=0) end;
end;

procedure TestMemory(V7: Boolean);
  procedure Call(N: Integer; const Args: array of Integer);
  var V: Integer;
  begin
    Entry(N);
    for V in Args do Push(V);
    NativeLowLevel(V7);
    Check((SP=0) and (Returns=Ord(N<>7)));
  end;
begin
  Finished := False;
  Entry(0); NativeLowLevel(V7); Check(Pop=0);
  Check((Mem[2]=2+5*Ord(V7)) and (Mem[3]=2) and
        (Mem[4]=2*Ord(V7)) and (Mem[5]=Ord(not V7)));
  Mem[8] := $04030201;
  Call(1,[9,8,3]);
  Check(Mem[11]=Mem[8]);
  Call(2,[8,1,8,0,7]);
  Check((Mem[8]=$01010101) and (Mem[9]=Mem[8]));
  Call(2,[10,4,8,0,5]);
  Check((Mem[11]=Mem[8]) and (Mem[12]=1));
  Call(3,[8,2]); Check((Mem[8]=0) and (Mem[9]=0));
  Call(4,[9,2,-1]); Check((Mem[9]=-1) and (Mem[10]=-1));
  Call(5,[9,0]); Check((Mem[9]=0) and (Mem[10]=-1));
  Call(6,[9,1,7]); Check((Mem[9]=7) and (Mem[10]=7));
  Call(6,[0,-1,5]);
  try Call(2,[31,3,8,0,2]); Check(False) except on ERangeError do Check(Mem[31]=0) end;
  try Call(4,[31,2,9]); Check(False) except on ERangeError do Check(Mem[31]=0) end;
  Call(7,[]); Check(Finished);
end;

function Bits(X: Single): LongInt;
begin Move(X,Result,4) end;

function Float(X: LongInt): Single;
begin Move(X,Result,4) end;

procedure TestMath;
  procedure Run(N: Integer; X,Expected: Single; Y: Single = 0);
  begin
    Entry(N); Push(Bits(X));
    if N in [10,11,17,20] then Push(Bits(Y));
    NativeRealMath;
    Check((Returns=1) and (SP=1));
    if N=14 then Check(Pop=Expected)
    else Check(Abs(Float(Pop)-Expected)<0.00001);
  end;
  procedure Domain(N: Integer; const Reason: string);
  begin
    Entry(N); Push(Bits(-1));
    try NativeRealMath; Check(False)
    except on E: ERangeError do Check((E.Message=Reason) and (SP=0)) end;
  end;
begin
  Init74(M);
  Entry(0); NativeRealMath; Check(Pop=0);
  Mem[3] := Bits(8); Mem[4] := Bits(-3); Mem[5] := Bits(1);
  Entry(1); Push(3); Push(4); Push(3); Push(2); NativeRealMath;
  Check((Float(Mem[3])=-3) and (Float(Mem[4])=8) and (SP=0));
  Run(2,9,3); Run(3,pi2,1); Run(4,pi2,0);
  Run(5,pi4,1); Run(6,pi4,1); Run(7,1,pi4);
  Run(8,-1,-pi2); Run(9,-1,ExRealMath.pi);
  Run(10,4,6,6); Run(11,4,4,6);
  Run(12,pi2,90); Run(13,90,pi2); Run(14,-2.5,-3);
  Run(15,-3,0.125); Run(16,1,ExRealMath.e); Run(17,3,9,2);
  Run(18,ExRealMath.e,1); Run(19,100,2); Run(20,8,3,2);
  Domain(2,'TRAP 66'); Domain(18,'TRAP 79');
end;

procedure TestLibrary;
var I: Integer;
begin
  Init52(M); Entry(0); NativeDefinition; Check(Pop=0);
  Init40(M); Entry(0); NativeStatistics; Check(Pop=0);
  Entry(1); Push(os_vers); Push(3); NativeStatistics;
  Check((Mem[3]=1310) and (SP=0));
  Init49(M); Entry(0); NativeDebug; Check(Pop=0);
  Entry(1); Push(3); Push(0); Push(4); Push(-1); NativeDebug;
  Check((Returns=1) and (SP=0));
  Current := 44;
  Init44(M); Entry(0); NativeMyEditor; Check(Pop=0);
  for I := 2 to 17 do Check(Mem[I]=(5 shl 24)+45);
  Check((Mem[18]=(3 shl 24)+45) and (Mem[19]=(2 shl 24)+45));
  Check((Mem[20]=(4 shl 24)+45) and (Mem[21]=(1 shl 24)+45));
  Entry(1); NativeMyEditor; Check((Returns=1) and (SP=0));
  Entry(2); Push(3); Push(0); Push(1); NativeMyEditor; Check(Pop=1);
  Entry(3); Push(3); Push(0); NativeMyEditor; Check(Pop=1);
  Entry(4); NativeMyEditor; Check(Pop=1);
  Entry(5);
  try NativeMyEditor; Check(False)
  except on E: ERangeError do Check(E.Message='TRAP 81') end;
end;

begin
  TestChars;
  Init35(M); TestMemory(False);
  Init290(M); TestMemory(False);
  Init528(M); TestMemory(True);
  TestLibrary;
  TestMath;
  WriteLn('Definitions, statistics, debug, editor callbacks and 20 realMath entries OK');
  WriteLn('Native ASCII: 768 results, lowLevel: 3 images OK');
end.
