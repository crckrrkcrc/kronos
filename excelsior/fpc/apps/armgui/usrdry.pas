program UsrDry;
{$mode objfpc}{$H+}{$B-}{$J-}
uses osKernel, StdIO, ExUserMath;

{ sys/test/dry.m and users/leo/test/dry.m use milliseconds. The guest
  and lib286p versions measure in 50 Hz ticks and spell the unit differently. }
const
  {$if defined(DRY_GUEST)}
  Passes = 100000;
  {$elseif defined(DRY_286)}
  Passes = 10000;
  {$else}
  Passes = 50000;
  {$endif}
  {$if defined(DRY_GUEST) or defined(DRY_286)}
  LastIndex = 51;
  {$else}
  LastIndex = 50;
  {$endif}
  FirstString = 'DHRYSTONE PROGRAM, SOME STRING';

type
  TIdent = (Ident1, Ident2, Ident3, Ident4, Ident5);
  TText = array[0..31] of AnsiChar;
  TRow = array[0..LastIndex] of LongInt;
  TMatrix = array[0..LastIndex] of TRow;
  PRecord = ^TRecord;
  TRecord = record
    PtrComp: PRecord;
    Discr,EnumComp: TIdent;
    IntComp: LongInt;
    StringComp: TText;
  end;

function Elapsed(Start: Cardinal): Cardinal;
var Now: Cardinal;
begin
  Now:=ClockMs;
  if Now>=Start then Result:=Now-Start
  else Result:=(High(Cardinal)-Start)+1+Now
end;

procedure Report(Measured,Overhead: Cardinal);
var Millis,Rate: LongInt;
    {$if defined(DRY_GUEST) or defined(DRY_286)}Ticks: LongInt;{$endif}
    {$ifdef DRY_GUEST}Seconds,Fraction: LongInt;{$endif}
begin
  if Measured<=Overhead then Millis:=1
  else Millis:=Measured-Overhead;
  {$if defined(DRY_GUEST) or defined(DRY_286)}
  { The two tick-based versions take at least one tick. }
  Ticks:=Millis div 20;
  if Ticks=0 then Ticks:=1;
  Rate:=KronosDivide(Passes*50,Ticks,kdDiv);
  {$else}
  Rate:=KronosDivide(Passes*1000,Millis,kdDiv);
  {$endif}
  {$if defined(DRY_286)}
  WriteString('This machine benchmarks at ');
  WriteNumber(Rate);
  WriteString(' drystones/second.'#10)
  {$elseif defined(DRY_GUEST)}
  WriteString('Drystone time for 100000 passes = ');
  Seconds:=Ticks div 50;
  WriteNumber(Seconds);
  WriteString('.');
  Fraction:=(Ticks-Seconds*50)*2;
  if Fraction<10 then WriteString('0');
  WriteNumber(Fraction);
  WriteString(#10'This machine benchmarks at ');
  WriteNumber(Rate);
  WriteString(' drystones/second '#10)
  {$else}
  WriteString('Dhrystone time for 50000 passes = ');
  WriteNumber(Millis div 1000);
  WriteString(' secs'#10'This machine benchmarks at ');
  WriteNumber(Rate);
  WriteString(' dhrystones/second'#10)
  {$endif}
end;

{ Keep the benchmark's shared state on the process stack. }
procedure Run;
var
  IntGlob: LongInt;
  BoolGlob: Boolean;
  Char1Glob,Char2Glob: AnsiChar;
  Array1Glob: TRow;
  Array2Glob: TMatrix;
  Current,Next: TRecord;
  PtrGlob: PRecord;
  IntLoc1,IntLoc2,IntLoc3,I,J: LongInt;
  CharIndex: AnsiChar;
  EnumLoc: TIdent;
  String1Loc,String2Loc: TText;
  Start,Overhead,Measured: Cardinal;

  function Func1(A,B: AnsiChar): TIdent;
  var CharLoc1,CharLoc2: AnsiChar;
  begin
    CharLoc1:=A;
    CharLoc2:=CharLoc1;
    if CharLoc2<>B then Result:=Ident1 else Result:=Ident2
  end;

  function Func2(const A,B: TText): Boolean;
  var IntLoc,Pos: LongInt;
      CharLoc: AnsiChar;
  begin
    IntLoc:=1;
    while IntLoc<=1 do
      if Func1(A[IntLoc],B[IntLoc+1])=Ident1 then begin
        CharLoc:='A';
        Inc(IntLoc)
      end;
    if (CharLoc>='W') and (CharLoc<='Z') then IntLoc:=7;
    if CharLoc='X' then Exit(True);
    { Compare the zero-terminated strings as the MX cmps instruction does. }
    for Pos:=0 to High(A) do begin
      if A[Pos]<>B[Pos] then begin
        Inc(IntLoc,7);
        Exit(True)
      end;
      if A[Pos]=#0 then Break
    end;
    Result:=False
  end;

  function Func3(Value: TIdent): Boolean;
  begin
    Result:=Value=Ident3
  end;

  procedure Proc6(Value: TIdent; var Dest: TIdent);
  begin
    Dest:=Value;
    if not Func3(Value) then Dest:=Ident4;
    case Value of
      Ident1: Dest:=Ident1;
      Ident2: if IntGlob>100 then Dest:=Ident1 else Dest:=Ident4;
      Ident3: Dest:=Ident2;
      Ident4: ;
      Ident5: Dest:=Ident3
    end
  end;

  procedure Proc7(A,B: LongInt; var Dest: LongInt);
  var IntLoc: LongInt;
  begin
    IntLoc:=A+2;
    Dest:=B+IntLoc
  end;

  procedure Proc3(var Link: PRecord);
  begin
    if PtrGlob<>nil then Link:=PtrGlob^.PtrComp
    else IntGlob:=100;
    Proc7(10,IntGlob,PtrGlob^.IntComp)
  end;

  procedure Proc1(Item: PRecord);
  var Child: PRecord;
  begin
    Child:=Item^.PtrComp;
    Child^:=PtrGlob^;
    Item^.IntComp:=5;
    Child^.IntComp:=Item^.IntComp;
    Child^.PtrComp:=Item^.PtrComp;
    Proc3(Child^.PtrComp);
    if Child^.Discr=Ident1 then begin
      Child^.IntComp:=6;
      Proc6(Item^.EnumComp,Child^.EnumComp);
      Child^.PtrComp:=PtrGlob^.PtrComp;
      Proc7(Child^.IntComp,10,Child^.IntComp)
    end else Item^:=Child^
  end;

  procedure Proc2(var Value: LongInt);
  var IntLoc: LongInt;
      Enum: TIdent;
  begin
    { Match the repaired Proc2 in tools/direct_pas.py for guest and lib286p. }
    IntLoc:=Value+10;
    repeat
      if Char1Glob='A' then begin
        Dec(IntLoc);
        Value:=IntLoc-IntGlob;
        Enum:=Ident1
      end
    until Enum=Ident1
  end;

  procedure Proc4;
  var BoolLoc: Boolean;
  begin
    BoolLoc:=Char1Glob='A';
    {$if defined(DRY_GUEST) or defined(DRY_286)}
    BoolLoc:=BoolLoc or BoolGlob;
    {$else}
    BoolLoc:=not BoolGlob;
    {$endif}
    Char2Glob:='B'
  end;

  procedure Proc5;
  begin
    Char1Glob:='A';
    BoolGlob:=False
  end;

  procedure Proc8(var Row: TRow; var Matrix: TMatrix; A,B: LongInt);
  var IntLoc,Index: LongInt;
  begin
    IntLoc:=A+5;
    Row[IntLoc]:=B;
    Row[IntLoc+1]:=Row[IntLoc];
    Row[IntLoc+30]:=IntLoc;
    for Index:=IntLoc to IntLoc+1 do Inc(Matrix[IntLoc,IntLoc-1]);
    Matrix[IntLoc+20,IntLoc]:=Row[IntLoc];
    IntGlob:=5
  end;

begin
  for I:=0 to High(Array1Glob) do begin
    Array1Glob[I]:=0;
    for J:=0 to High(Array2Glob[I]) do Array2Glob[I,J]:=0
  end;
  PtrGlob:=@Current;
  PtrGlob^.PtrComp:=@Next;
  PtrGlob^.Discr:=Ident1;
  PtrGlob^.EnumComp:=Ident3;
  PtrGlob^.IntComp:=40;
  PtrGlob^.StringComp:=FirstString;
  {$if defined(DRY_GUEST) or defined(DRY_286)}
  String1Loc:=FirstString;
  {$else}
  for I:=0 to High(String1Loc) do String1Loc[I]:=#0;
  WriteString('Please, wait about 60 seconds'#10);
  {$endif}
  Start:=ClockMs;
  for I:=1 to Passes do begin end;
  Overhead:=Elapsed(Start);
  {$ifdef DRY_286}WriteString('begin'#10);{$endif}
  Start:=ClockMs;
  for I:=1 to Passes do begin
    Proc5;
    Proc4;
    IntLoc1:=2;
    IntLoc2:=3;
    {$if defined(DRY_GUEST) or defined(DRY_286)}
    String2Loc:='DHRYSTONE PROGRAM; 2''ND STRING';
    {$else}
    String2Loc:='DHRYSTONE PROGRAM, 2''ND STRING';
    {$endif}
    EnumLoc:=Ident2;
    BoolGlob:=not Func2(String1Loc,String2Loc);
    while IntLoc1<IntLoc2 do begin
      IntLoc3:=5*IntLoc1-IntLoc2;
      Proc7(IntLoc1,IntLoc2,IntLoc3);
      Inc(IntLoc1)
    end;
    Proc8(Array1Glob,Array2Glob,IntLoc1,IntLoc3);
    Proc1(PtrGlob);
    for CharIndex:='A' to Char2Glob do
      if Func1(CharIndex,'C')=EnumLoc then Proc6(Ident1,EnumLoc);
    IntLoc3:=IntLoc2*IntLoc1;
    IntLoc2:=KronosDivide(IntLoc3,IntLoc1,kdQuot);
    IntLoc2:=7*(IntLoc3-IntLoc2)-IntLoc1;
    Proc2(IntLoc1)
  end;
  Measured:=Elapsed(Start);
  if (Array2Glob[8,7]<>2*Passes) or (Array2Glob[28,8]<>7) or
     (Current.IntComp<>17) or (Next.IntComp<>18) or (Next.EnumComp<>Ident2) or
     (IntLoc1<>7) or (IntLoc2<>39) or BoolGlob then
    StdIO.Fail('Dhrystone check failed');
  Report(Measured,Overhead)
end;

begin
  Run
end.
