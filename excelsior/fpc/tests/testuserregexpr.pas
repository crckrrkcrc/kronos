program TestUserRegExpr;
{$mode objfpc}{$H+}{$C+}{$B-}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect, ExAot64_regExpr, ExRegExp;

const
  GuestNil = $7FFFFF80;
  Frame = 32;
  HeapBase = 100000;
  BlockSize = 24000;
  Pattern = 181000;
  TextAt = 201000;
  Model = 180000;
  Handle = 16;
type
  EGuestTrap = class(Exception);
var
  Image: TCodeModule;
  D: TDirectContext;
  Mem: array[0..262143] of LongInt;
  Stack: array[0..7] of Integer;
  Placement: (Normal,BeforeFrame,AfterRequest,OverlapFrame,OverlapRequest);
  Blocks: array[0..2] of Integer;
  Ceiling,SP,Top,Pending,TrapCode: Integer;
  Returned,FailNext,Nested: Boolean;

function EntryPC(N: Integer): Integer;
begin Result := PLongInt(@Image.Data[64+4*Image.Pool])[N] end;

procedure Trap(Code: Integer); cdecl;
begin
  TrapCode := Code;
  raise EGuestTrap.CreateFmt('regExpr trap %d',[Code]);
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

function Reserve(N: Integer): Integer; cdecl;
begin
  if (N<0) or (N>Ceiling-Top) then Trap(2);
  Result := Top;
  Inc(Top,N);
end;

procedure Release(N: Integer); cdecl;
begin
  Assert((N>=0) and (N<=Top-Frame-4));
  Dec(Top,N);
end;

procedure Push(V: Integer); cdecl;
begin
  Stack[SP] := V;
  Inc(SP);
end;

function Pop: Integer; cdecl;
begin
  Dec(SP);
  Result := Stack[SP];
end;

procedure ReturnFrame; cdecl;
begin Returned := True end;

procedure Invoke(Module,Entry: Integer); cdecl;
begin
  Assert((Module=1) and (Entry in [2,4]) and (Pending=0));
  Pending := Entry;
end;

{ Suspend Run64 at Heap, consume its arguments and resume in a fresh call.
  Reuse freed memory to distinguish stale sequence numbers from pointers. }
function Compile(const S: RawByteString; Dest: Integer=Handle): Integer; forward;

procedure HeapCall;
  procedure Reenter;
  var SavedTop,SavedFrame,SavedPending: Integer;
  begin
    SavedTop := Top;
    SavedFrame := D.Frame;
    SavedPending := Pending;
    D.Frame := Top+4;
    Nested := False;
    Assert(Compile('inner',Handle+1)<>GuestNil);
    D.Frame := SavedFrame;
    Top := SavedTop;
    Pending := SavedPending;
  end;
var Words,Dest,I,Base: Integer;
begin
  Assert(SP=2);
  Words := Pop;
  Dest := Pop;
  Assert((Words>0) and (Words<=BlockSize) and (Dest=D.Frame+4));
  if Pending=4 then begin
    Assert(Mem[Dest]=GuestNil);
    if FailNext then begin
      FailNext := False;
      Exit;
    end;
    if Nested then Reenter;
    I := 0;
    while (I<=High(Blocks)) and (Blocks[I]<>0) do Inc(I);
    Assert(I<=High(Blocks));
    Base := HeapBase+I*BlockSize;
    case Placement of
      BeforeFrame: Base := D.Frame-Words;
      AfterRequest: Base := Top;
      OverlapFrame: begin Mem[Dest] := D.Frame-Words+1; Exit end;
      OverlapRequest: begin Mem[Dest] := Top-1; Exit end;
    end;
    Blocks[I] := Words;
    FillDWord(Mem[Base],Words,0);
    Mem[Dest] := Base;
    Mem[Pattern] := 0;  { Compiler must use its saved copy after resumption. }
  end else begin
    Base := Mem[Dest];
    case Placement of
      BeforeFrame: begin Assert(Base+Words=D.Frame); I := 0 end;
      AfterRequest: begin Assert(Base>Top); I := 0 end;
    else I := (Base-HeapBase) div BlockSize end;
    Assert(((Placement<>Normal) or (Base=HeapBase+I*BlockSize)) and (Words=Blocks[I]));
    Blocks[I] := 0;
    Mem[Dest] := GuestNil;
  end;
end;

procedure Call(N: Integer; const Args: array of Integer; Error: Integer=-1);
var I,PC: Integer;
begin
  PC := EntryPC(N);
  Top := D.Frame+4;
  SP := 0;
  for I := 0 to High(Args) do Push(Args[I]);
  try
    repeat
      Returned := False;
      Pending := 0;
      Run64(PC,D);
      Assert(Returned xor (Pending<>0));
      if Returned then Break;
      Assert(((Pending=4) and (PC=1000)) or ((Pending=2) and (PC=1001)));
      HeapCall;
    until False;
    Assert((Error=-1) and (SP=Ord(N in [0,2,3,4,5])));
  except
    on E: EGuestTrap do Assert((Error=TrapCode) and not Returned,E.Message);
  end;
end;

procedure Put(Address: Integer; const S: RawByteString);
begin
  if S<>'' then Move(S[1],Mem[Address],Length(S));
  PByte(@Mem[Address])[Length(S)] := 0;
end;

function Compile(const S: RawByteString; Dest: Integer=Handle): Integer;
begin
  Put(Pattern,S);
  Call(1,[Pattern,Length(S)-1,Dest]);
  Result := Mem[Dest];
  Assert(Mem[D.Global(3)]=Ord(Result<>GuestNil));
end;

procedure Compare(const Form,Text: RawByteString; Start: Integer=0);
const ModelText = '$2/\$/$1/$0/$9';
var Expr: TExpression;
    Id,Posn,I: Integer;
    Expected: RawByteString;
    OK: Boolean;
begin
  Id := Compile(Form);
  OK := Expr.Compile(Form,Posn);
  Assert(OK=(Id<>GuestNil),Form);
  if not OK then begin
    Assert((Mem[D.Global(4)]=Posn) and (Mem[D.Global(5)]=$84),Form);
    Exit;
  end;
  Call(2,[Id]);
  Assert(Pop=Ord(Expr.Constant),Form);
  Put(TextAt,Text);
  Call(3,[Id,TextAt,Length(Text)-1,Start]);
  Assert(Pop=Ord(Expr.Match(Text,Start)),Form);
  for I := 0 to 9 do begin
    Call(4,[Id,I]);
    Assert(Pop=Expr.Captures[I].Count,Form);
    Call(5,[Id,I]);
    Assert(Pop=Expr.Captures[I].Offset,Form);
  end;
  Expected := Expr.Substitute(Text,ModelText);
  Mem[Frame-3] := Id;
  Mem[Frame-2] := Length(Text)-1;
  Mem[Frame-1] := TextAt;
  Put(Model,ModelText);
  Call(6,[Model,Length(ModelText)-1,TextAt,511]);
  Assert(StrPas(PAnsiChar(@Mem[TextAt]))=Expected,Form);
  Put(TextAt,Text);
  Call(6,[Model,Length(ModelText)-1,Model,3]);
  Assert(StrPas(PAnsiChar(@Mem[Model]))=Copy(Expected,1,3),Form);
  Call(7,[Handle]);
  Assert(Mem[Handle]=GuestNil);
  Expr.Dispose;
end;

procedure CheckPatterns;
begin
  Compare('abc','xabc',1);
  Compare('*$1.{0-9}$2','a.b.123');
  Compare('(a*|b*)&^*.d','abc.m');
  Compare('(a*|b*)&^*.d','b.d');
  Compare('(a*|b*)&^*.d','x');
  Compare('[^a-z]?','1a');
  Compare('[^a-z]?','aa');
  Compare('([A-Z]*$1)$0','!ABC',1);
  Compare('*$1*$2','abc');
  Compare('a\141\l','aa'+#10);
  Compare('^abc$1','abc');
  Compare('^abc$1','xyz');
  Compare('a','a',-1);
  Compare('a','a',2);
  Compare('*','');
  Compare('[z-a]','z');
  Compare('a$x','');
  Compare('[]','');
  Compare('(','');
  Compare('','');
end;

procedure CheckThreadHeap;
var Id: Integer;
begin
  D.Frame := 250000;
  Ceiling := 251000;
  for Placement := Normal to AfterRequest do begin
    Id := Compile('abc');
    Assert(Id<>GuestNil);
    Put(TextAt,'abc');
    Call(3,[Id,TextAt,2,0]);
    Assert(Pop=1);
    Call(7,[Handle]);
    Assert((Mem[Handle]=GuestNil) and (Blocks[0]=0));
  end;
  for Placement := OverlapFrame to OverlapRequest do begin
    Put(Pattern,'abc');
    Call(1,[Pattern,2,Handle],2);
    Assert((Mem[D.Global(6)]=GuestNil) and (Blocks[0]=0));
  end;
  Placement := Normal;
  Ceiling := HeapBase;
  D.Frame := Frame;
end;

procedure CheckNested;
  procedure CheckHandle(Address: Integer; const S: RawByteString);
  begin
    Put(TextAt,S);
    Call(3,[Mem[Address],TextAt,Length(S)-1,0]);
    Assert(Pop=1);
    Call(7,[Address]);
  end;
begin
  Assert(Compile('earlier',Handle+2)<>GuestNil);
  Nested := True;
  Assert(Compile('outer')<>GuestNil);
  Assert(not Nested and (Mem[Handle]<>Mem[Handle+1]));
  CheckHandle(Handle+1,'inner');
  CheckHandle(Handle,'outer');
  CheckHandle(Handle+2,'earlier');
end;

procedure CheckOverlap;
var I,J,K,N: Integer;
    S: RawByteString;
begin
  Compare('*$0ababababa$1','abababababa');
  { All binary strings of at most five characters, including overlaps. }
  for N := 0 to 5 do
    for I := 0 to (1 shl N)-1 do begin
      S := '';
      for J := 0 to N-1 do S := S+Chr(97+((I shr J) and 1));
      for K := 1 to 3 do
        Compare('*$0'+StringOfChar('a',K)+'$1*$2',S);
      Compare('{a}$1{a-b}$2{b}$3{a}$4{a-b}$5{b}$6',S);
    end;
end;

procedure CheckLarge;
var Id: Integer;
begin
  Ceiling := Frame+4;
  Put(Pattern,'abc');
  Call(1,[Pattern,2,Handle],2);
  Assert(Mem[D.Global(6)]=GuestNil);
  Ceiling := Frame+4+((100001+31) div 32);
  Compare(StringOfChar('*',150),StringOfChar('a',100000));
  Ceiling := HeapBase;
  Id := Compile('*$0'+StringOfChar('a',65536)+'$1*$2');
  Assert(Id<>GuestNil);
  Put(TextAt,StringOfChar('a',131072));
  Call(3,[Id,TextAt,131071,0]);
  Assert(Pop=1);
  Call(4,[Id,0]);
  Assert(Pop=0);
  Call(4,[Id,1]);
  Assert(Pop=65536);
  Call(4,[Id,2]);
  Assert(Pop=65536);
  Call(5,[Id,2]);
  Assert(Pop=65536);
  Put(TextAt,StringOfChar('a',65535)+'bb'+StringOfChar('a',65535));
  Call(3,[Id,TextAt,131071,0]);
  Assert(Pop=0);
  Call(4,[Id,2]);
  Assert(Pop=0);
  Call(7,[Handle]);
  Id := Compile(StringOfChar('*',150)+'$1');
  Put(TextAt,StringOfChar('a',100000));
  Call(3,[Id,TextAt,99999,0]);
  Assert(Pop=1);
  Call(4,[Id,1]);
  Assert(Pop=100000);
  Call(5,[Id,1]);
  Assert(Pop=0);
  Call(7,[Handle]);
  Id := Compile(StringOfChar('a',65536)+'$1*');
  Assert(Id<>GuestNil);
  Put(TextAt,StringOfChar('a',131072));
  Call(3,[Id,TextAt,131071,0]);
  Assert(Pop=1);
  Call(4,[Id,1]);
  Assert(Pop=65536);
  Call(3,[Id,TextAt,65534,0]);
  Assert(Pop=0);
  Call(4,[Id,1]);
  Assert(Pop=0);
  Call(7,[Handle]);
end;

procedure CheckLifetime;
var First,Second,Third,OldHead: Integer;
begin
  FailNext := True;
  Assert(Compile('abc')=GuestNil);
  Assert(not FailNext and (Mem[D.Global(5)]=$80) and (Mem[D.Global(6)]=GuestNil));
  First := Compile('a');
  Assert((First>0) and (First<>GuestNil) and (Mem[D.Global(3)]=1));
  OldHead := Mem[D.Global(6)];
  Second := Compile('b',Handle+1);
  Assert(Second>First);
  Call(7,[Handle]);
  Call(7,[Handle]);
  Third := Compile('c');
  Assert((Third>Second) and (Mem[D.Global(6)]=OldHead));
  Call(2,[First],79);
  Call(2,[GuestNil],79);
  Put(TextAt,'b');
  Call(3,[Second,TextAt,0,0]);
  Assert(Pop=1);
  Call(4,[Third,10],2);
  Call(5,[Third,-1],2);
  Call(3,[Third,D.Limit,3,0],2);
  Call(3,[Third,TextAt,1048577,0],2);
  Call(7,[Handle+1]);
  Call(7,[Handle]);
  Assert(Mem[D.Global(6)]=GuestNil);
end;

procedure CheckCorruption;
var Base,Link: Integer;
begin
  Assert(Compile('abc')<>GuestNil);
  Base := Mem[D.Global(6)];
  Link := Mem[Base];
  Mem[Base] := Base;
  Call(2,[Mem[Handle]-1],2);
  Mem[Base] := Link;
  Mem[D.Global(6)] := D.Limit;
  Call(2,[Mem[Handle]],2);
  Mem[D.Global(6)] := Base;
  Call(7,[Handle]);
end;

var I: Integer;
begin
  Ceiling := HeapBase;
  Init64(Image);
  Assert(not Image.NativeBody and (Image.Globals=11) and (Length(Image.Imports)=2) and
         (Image.Imports[0].Target=56) and (Image.Imports[1].Target=37));
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.GlobalBase := 1;
  D.GlobalLimit := Image.Globals-Length(Image.Imports)-1;
  D.Argument := @Pop;
  D.ResultWord := @Push;
  D.ReturnFrame := @ReturnFrame;
  D.SlowCheck := @Check;
  D.Reserve := @Reserve;
  D.Release := @Release;
  D.Invoke := @Invoke;
  D.Trap := @Trap;
  D.TrapValue := @TrapValue;
  D.Frame := 0;
  Call(0,[]);
  Assert((Pop=0) and (Mem[D.Global(2)]=GuestNil) and (Mem[D.Global(3)]=1));
  D.Frame := Frame;
  CheckThreadHeap;
  CheckNested;
  CheckLarge;
  CheckOverlap;
  CheckPatterns;
  CheckLifetime;
  CheckCorruption;
  for I := 8 to Image.Procs-1 do Call(I,[],1);
  for I := 0 to High(Blocks) do Assert(Blocks[I]=0);
  WriteLn('regExpr syntax, captures, heap continuations and invalid handles OK');
end.
