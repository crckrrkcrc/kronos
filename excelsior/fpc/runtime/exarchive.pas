unit ExArchive;
{$mode objfpc}{$H+}{$B-}
interface
uses ExValues;
procedure ArcMove(const Dst,Src,Count:ICell);
function ArcBit(const Index:ICell):ICell;
function ArcFieldBits(const Address,Offset,Width,Value:ICell):ICell;
function ArcVector(const Lo,Hi,Element:ICell):ICell;
function ArcArray(const Dest:ICell; const Items:array of ICell):ICell;
function ArcRecord(const Names:array of string; const Fields:array of ICell):ICell;
function ArcField(H:TImports; const Records:array of ICell; const Name,Key:string):ICell;
function ArcReal(Value:Single):ICell;
function ArcUnary(const Op:string; const X:ICell):ICell;
function ArcBinary(const Op:string; const L,R:ICell):ICell;
implementation
uses SysUtils;

procedure ArcMove(const Dst,Src,Count:ICell);
var Data:TBytes;
    Size:Int64;
begin
  Size:=Int64(Count.V.N)*4;
  if Size=0 then Exit;
  if (Size<0) or (Size>High(Integer)) or not Dst.V.AddressRange(0,Size) or
     not Src.V.AddressRange(0,Size) then raise EMxFault.Create('MOVE bounds');
  SetLength(Data,Size);
  Src.V.TransferBytes(0,Data,Size,False);
  Dst.V.TransferBytes(0,Data,Size,True);
end;

function ArcBit(const Index:ICell):ICell;
begin
  if (Index.V.N<0) or (Index.V.N>31) then raise EMxFault.Create('BIT index');
  Result:=Num(Cardinal(1) shl Index.V.N);
end;

function ArcFieldBits(const Address,Offset,Width,Value:ICell):ICell;
var Data:TBytes;
    Bits,Mask:QWord;
    Size,Start,Shift,I:Integer;
begin
  if (Width.V.N<1) or (Width.V.N>32) or (Offset.V.N<0) then
    raise EMxFault.Create('Bit field bounds');
  Start:=Offset.V.N div 8;
  Shift:=Offset.V.N and 7;
  Size:=(Shift+Width.V.N+7) div 8;
  SetLength(Data,Size);
  Address.V.TransferBytes(Start,Data,Size,False);
  Bits:=0;
  for I:=0 to Size-1 do Bits:=Bits or (QWord(Data[I]) shl (I*8));
  Mask:=(QWord(1) shl Width.V.N)-1;
  if Value<>nil then
  begin
    Bits:=(Bits and not (Mask shl Shift)) or ((QWord(Cardinal(Value.V.N)) and Mask) shl Shift);
    for I:=0 to Size-1 do Data[I]:=Byte(Bits shr (I*8));
    Address.V.TransferBytes(Start,Data,Size,True);
  end;
  Result:=Scalar('BITSET');
  Result.V.N:=LongInt((Bits shr Shift) and Mask);
end;

function ArcVector(const Lo,Hi,Element:ICell):ICell;
var N:Int64;
begin
  N:=Int64(Hi.V.N)-Lo.V.N+1;
  if (N<0) or (N>1048576) then raise EMxFault.Create('Archive array bounds');
  Result:=Vector(N,Element,Lo.V.N);
end;

function ArcArray(const Dest:ICell; const Items:array of ICell):ICell;
var I:Integer;
begin
  Result:=Dest;
  Result.V.Resize(Length(Items));
  for I:=0 to High(Items) do Result.V.Item(I).V.Put(Items[I]);
end;

function ArcRecord(const Names:array of string; const Fields:array of ICell):ICell;
var I:Integer;
begin
  CheckCount(Fields,Length(Names));
  Result:=Scalar('RECORD');
  for I:=0 to High(Names) do Result.V.AddField(Names[I],Fields[I]);
end;

function ArcField(H:TImports; const Records:array of ICell; const Name,Key:string):ICell;
var I:Integer;
begin
  for I:=High(Records) downto 0 do
    if Records[I].V.TryField(Name,Result) then Exit;
  if H=nil then raise EMxFault.Create('Missing field '+Name);
  Result:=H.Lookup(Key);
end;

function ArcReal(Value:Single):ICell;
var Bits:LongInt;
begin
  Result:=Scalar('REAL');
  Move(Value,Bits,SizeOf(Bits));
  Result.V.N:=Bits;
end;

function RealValue(const X:ICell):Single;
var Bits:LongInt;
begin
  Bits:=X.V.N;
  if X.V.Kind='REAL' then Move(Bits,Result,SizeOf(Bits)) else Result:=Bits;
end;

function ArcUnary(const Op:string; const X:ICell):ICell;
begin
  if (Op='-') and (X.V.Kind='REAL') then Exit(ArcReal(-RealValue(X)));
  Result:=Unary(Op,X);
end;

function ArcBinary(const Op:string; const L,R:ICell):ICell;
var A,B:Single;
begin
  if Op='REM' then Exit(Num(L.V.N mod R.V.N));
  if (L.V.Kind<>'REAL') and (R.V.Kind<>'REAL') then Exit(Binary(Op,L,R));
  A:=RealValue(L);
  B:=RealValue(R);
  case Op of
    '+':Result:=ArcReal(A+B);
    '-':Result:=ArcReal(A-B);
    '*':Result:=ArcReal(A*B);
    '/':Result:=ArcReal(A/B);
    '=':Result:=Bool(A=B);
    '#':Result:=Bool(A<>B);
    '<':Result:=Bool(A<B);
    '>':Result:=Bool(A>B);
    '<=':Result:=Bool(A<=B);
    '>=':Result:=Bool(A>=B);
  else raise EMxFault.Create('Invalid REAL operator '+Op) end;
end;
end.
