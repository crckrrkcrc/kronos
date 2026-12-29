program TestUserSorts;
{$mode objfpc}{$H+}{$C+}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect, ExAot75_Sorts;

{ Run the user block repeatedly, discarding the Pascal frame between MX
  callbacks just as RunArmRoot does on an indirect call. }
const
  Base = 512;
  CompareToken = 123;
  SwapToken = 456;
type
  ESortTrap = class(Exception);
var
  Image: TCodeModule;
  D: TDirectContext;
  Mem: array[0..263000] of LongInt;
  Stack: array[0..7] of Integer;
  SP,Top,Count: Integer;
  Returned,Pending: Boolean;

function Reserve(N: Integer): Integer; cdecl;
begin
  Result := Top;
  Inc(Top,N);
  Assert((N>=0) and (Top<Base));
end;

procedure Store(Value: Integer); cdecl;
begin Mem[Reserve(1)] := Value end;

function Take: Integer; cdecl;
begin
  Assert(Top>D.Frame+4);
  Dec(Top);
  Result := Mem[Top];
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

procedure Trap(Code: Integer); cdecl;
begin
  if Code=2 then raise ESortTrap.Create('sort bounds');
  raise Exception.CreateFmt('unexpected trap %d',[Code]);
end;

procedure ReturnFrame; cdecl;
begin Returned := True end;

procedure IndirectCall; cdecl;
begin Pending := True end;

procedure Callback(Words: Boolean);
var Token,I,J,T: Integer;
begin
  Token := Take;
  J := Pop;
  I := Pop;
  if not Words then begin
    Assert(Pop=Base);
    Assert((I>=0) and (I<Count) and (J>=0) and (J<Count));
    if Token=SwapToken then begin
      T := Mem[Base+I];
      Mem[Base+I] := Mem[Base+J];
      Mem[Base+J] := T;
      Exit
    end;
    I := Mem[Base+I];
    J := Mem[Base+J];
  end;
  Assert(Token=CompareToken);
  Push(Ord(I>J)-Ord(I<J));
end;

procedure Run(Entry: Integer; const Args: array of Integer);
var PC,Value,Steps: Integer;
begin
  Top := D.Frame+4;
  { Reserve allocates uninitialized guest memory. }
  FillChar(Mem[Top],(Base-Top)*SizeOf(Integer),$FF);
  SP := 0;
  for Value in Args do Push(Value);
  PC := PLongInt(@Image.Data[64+4*Image.Pool])[Entry];
  Steps := 0;
  repeat
    Inc(Steps);
    Assert(Steps<10000);
    Pending := False;
    Returned := False;
    Run75(PC,D);
    Assert(Pending xor Returned);
    if Pending then Callback(Entry in [3,4]);
  until Returned;
  Assert(SP=Ord(Entry in [0,5..7]));
end;

procedure Reject(Entry: Integer; const Args: array of Integer);
begin
  try
    Run(Entry,Args);
    raise Exception.Create('invalid sort accepted')
  except
    on ESortTrap do ;
  end;
end;

procedure CheckSort(Entry,Input: Integer);
var I,J,K: Integer;
    Frequencies: array[0..2] of Integer;
begin
  FillChar(Frequencies,SizeOf(Frequencies),0);
  for I:=0 to Count-1 do begin
    K := Input mod 3;
    Input := Input div 3;
    Mem[Base+I] := K;
    Inc(Frequencies[K]);
  end;
  Mem[Base+Count] := 42;
  if Entry<=2 then Run(Entry,[Base,Count,CompareToken,SwapToken])
  else Run(Entry,[Base,Count-1,Count,CompareToken]);
  I := 0;
  for K:=0 to 2 do
    for J:=1 to Frequencies[K] do begin
      Assert(Mem[Base+I]=K);
      Inc(I);
    end;
  Assert(Mem[Base+Count]=42);
end;

procedure CheckText(Entry: Integer; const Left,Right: RawByteString; Expected: Integer);
begin
  if Length(Left)>0 then Move(Left[1],Mem[Base],Length(Left));
  if Length(Right)>0 then Move(Right[1],Mem[Base+4],Length(Right));
  Run(Entry,[Base,Length(Left)-1,Base+4,Length(Right)-1]);
  Assert(Pop=Expected);
end;

var Entry,Input,Cases: Integer;
begin
  Init75(Image);
  Assert(not Image.NativeBody and (Image.Imports[0].Target=55));
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.PoolBase := 1;
  Move(Image.Data[64],Mem[D.PoolBase],Image.Pool*4);
  D.Frame := 40;
  D.Reserve := @Reserve;
  D.Store := @Store;
  D.Take := @Take;
  D.Argument := @Pop;
  D.ResultWord := @Push;
  D.Trap := @Trap;
  D.ReturnFrame := @ReturnFrame;
  D.IndirectCall := @IndirectCall;
  Run(0,[]);
  Assert(Pop=0);
  Cases := 1;
  for Count:=0 to 6 do begin
    for Entry:=1 to 4 do
      for Input:=0 to Cases-1 do CheckSort(Entry,Input);
    Cases := Cases*3;
  end;
  Reject(1,[Base,-1,CompareToken,SwapToken]);
  Reject(2,[Base,D.Limit+1,CompareToken,SwapToken]);
  Reject(3,[Base,0,2,CompareToken]);
  Reject(4,[0,0,1,CompareToken]);
  Reject(4,[D.Limit-1,1,2,CompareToken]);
  Reject(5,[Base,0,D.Limit,0]);
  CheckText(5,'a'#0'b','a'#0'c',0);
  CheckText(5,'a','ab',-98);
  CheckText(5,'','a',-97);
  CheckText(5,'a','',97);
  FillChar(Mem[Base+4],1048577,98);
  Mem[Base] := 97;
  PByte(@Mem[Base+4])[1048576] := 0;
  Run(5,[Base,0,Base+4,1048576]);
  Assert(Pop=-1);
  Run(5,[Base+4,1048576,Base,0]);
  Assert(Pop=1);
  PByte(@Mem[Base+4])[1048576] := 98;
  Reject(5,[Base,0,Base+4,1048576]);
  Reject(5,[Base+4,1048576,Base,0]);
  CheckText(6,#193,#215,-2);
  CheckText(7,'a'#193,'A'#225,0);
  WriteLn('Sorts user callbacks, word arrays, bounds and text OK');
end.
