unit ExValues;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses SysUtils, ExHeap;

type
  EMxFault = class(Exception);
  EMxHalt = class(Exception)
    Status: Integer;
  end;
  TCell = class;
  ICell = interface
    function V: TCell;
  end;
  TCells = array of ICell;
  TBoundBody = function(Token: Integer; const Args: array of ICell): ICell is nested;
  TBody = function(const Args: array of ICell): ICell is nested;
  { Each generated Run borrows its import provider. Values passed by VAR
    are writable cells. Nested callbacks may only run within their scope. }
  TImports = class
  private
    Finals: TCells;
  public
    procedure RegisterFinal(const CallbackCell: ICell);
    procedure RunFinals; virtual;
    procedure Require(const Names: array of string); virtual; abstract;
    function Lookup(const Name: string): ICell; virtual; abstract;
    function NewValue(const Name: string): ICell; virtual; abstract;
    function Call(const Name: string; const Args: array of ICell): ICell; virtual; abstract;
  end;

  TCell = class(TInterfacedObject,ICell)
  private
    Data: TCells;
    Keys: array of string;
    Body: TBody;
    BoundBody: TBoundBody;
    Prototype,Target: ICell;
    Lower: Integer;
    Storage,WordRef: IHeapBlock;
    Number: LongInt;
    function GetNumber: LongInt;
    procedure SetNumber(Value: LongInt);
  public
    Kind: string;
    property N: LongInt read GetNumber write SetNumber;
    function IsHeapAddress: Boolean;
    function AddressRange(Offset,Size: Integer): Boolean;
    procedure TransferBytes(Offset: Integer; var Buf: TBytes; Size: Integer; ToAddress: Boolean);
    function HeapStorage: IHeapBlock;
    function V: TCell;
    function Truth: Boolean;
    function Clone: ICell;
    function Item(I: Integer): ICell;
    function TryField(const Name: string; out Value: ICell): Boolean;
    function Field(const Name: string): ICell;
    procedure AddField(const Name: string; const Value: ICell);
    function HasTarget: Boolean;
    function Callable: Boolean;
    function Deref: ICell;
    function Invoke(const Args: array of ICell): ICell;
    function Bytes: Integer;
    function AsText: RawByteString;
    function Count: Integer;
    procedure Resize(Size: Integer);
    procedure Put(const Value: ICell);
  end;

procedure StoreValue(const Dest,Source: ICell);
function HeapAddress(const A: IHeapBlock): ICell;
function Scalar(const Kind: string): ICell;
function Num(X: Int64): ICell;
function Bool(B: Boolean): ICell;
function Character(X: Integer): ICell;
function TextValue(const S: RawByteString): ICell;
function Vector(Size: Integer; const Element: ICell; Lower: Integer=0): ICell;
function ArrayValue(const Element: ICell; const Items: array of ICell): ICell;
function SequenceOf(const Items: array of ICell): ICell;
function BoundCallback(F: TBoundBody; Token: Integer): ICell;
function Callback(F: TBody): ICell;
function CastTo(const Dest,Value: ICell): ICell;
function Binary(const Op: string; const L,R: ICell): ICell;
function Unary(const Op: string; const X: ICell): ICell;
function Matches(const X,Lo,Hi: ICell): Boolean;
function AddRange(const X,Lo,Hi: ICell): ICell;
function InLoop(const X: ICell; Limit,Step: Integer): Boolean;
procedure Advance(const X: ICell; Step: Integer);
procedure CheckCount(const Args: array of ICell; Count: Integer);
function Builtin(const Name: string; const Args: array of ICell): ICell;

implementation

procedure TImports.RegisterFinal(const CallbackCell: ICell);
begin
  if (CallbackCell=nil) or not Assigned(CallbackCell.V.Body) then
    raise EMxFault.Create('Invalid finalizer');
  SetLength(Finals,Length(Finals)+1);
  Finals[High(Finals)] := CallbackCell.V.Clone;
end;

procedure TImports.RunFinals;
var F: ICell;
    Failure: string;
begin
  Failure := '';
  while Length(Finals)>0 do
  begin
    F := Finals[High(Finals)];
    SetLength(Finals,High(Finals));
    try
      F.V.Invoke([]);
    except
      on E: Exception do if Failure='' then Failure := E.Message;
    end;
  end;
  if Failure<>'' then raise EMxFault.Create(Failure);
end;

procedure StoreValue(const Dest,Source: ICell);
begin
  { Keep both interface temporaries alive while writing a dereferenced word. }
  Dest.V.Put(Source);
end;

function TCell.GetNumber: LongInt;
begin
  if WordRef=nil then Result := Number else Result := WordRef.Block[Number];
end;

procedure TCell.SetNumber(Value: LongInt);
begin
  if WordRef=nil then Number := Value else WordRef.Block[Number] := Value;
end;

function HeapAddress(const A: IHeapBlock): ICell;
begin
  Result := Scalar('ADDRESS');
  if A=nil then Exit;
  Result.V.Target := Scalar('HEAP');
  Result.V.Target.V.Storage := A;
end;

function TCell.IsHeapAddress: Boolean;
begin Result := (Target<>nil) and (Target.V.Storage<>nil) end;

function TCell.HeapStorage: IHeapBlock;
begin
  if (Target=nil) or (Target.V.Storage=nil) then raise EMxFault.Create('Expected heap address');
  Result := Target.V.Storage;
end;

function TCell.V: TCell;
begin
  Result := Self;
end;

function Scalar(const Kind: string): ICell;
begin
  Result := TCell.Create;
  Result.V.Kind := Kind;
  if Kind='STRING' then Result.V.Prototype := Scalar('CHAR');
end;

function Num(X: Int64): ICell;
begin
  Result := Scalar('INTEGER');
  Result.V.N := LongInt(X);
end;

function Bool(B: Boolean): ICell;
begin
  Result := Scalar('BOOLEAN');
  Result.V.N := Ord(B);
end;

function Character(X: Integer): ICell;
begin
  Result := Scalar('CHAR');
  Result.V.N := X and 255;
end;

function TCell.Truth: Boolean;
begin
  Result := N<>0;
end;

function TCell.Count: Integer;
begin
  Result := Length(Data);
end;

procedure TCell.Resize(Size: Integer);
var I,Old: Integer;
begin
  if (Size<0) or (Prototype=nil) then raise EMxFault.Create('Invalid array size or type');
  Old := Count;
  SetLength(Data,Size);
  for I := Old to Size-1 do Data[I] := Prototype.V.Clone;
end;

function Vector(Size: Integer; const Element: ICell; Lower: Integer): ICell;
begin
  Result := Scalar('ARRAY');
  Result.V.Prototype := Element;
  Result.V.Lower := Lower;
  Result.V.Resize(Size);
end;

function ArrayValue(const Element: ICell; const Items: array of ICell): ICell;
var I: Integer;
begin
  Result := Vector(Length(Items),Element);
  for I := 0 to High(Items) do Result.V.Data[I].V.Put(Items[I]);
end;

function SequenceOf(const Items: array of ICell): ICell;
var I: Integer;
begin
  Result := Scalar('SEQ');
  SetLength(Result.V.Data,Length(Items));
  for I := 0 to High(Items) do Result.V.Data[I] := Items[I];
end;

function TextValue(const S: RawByteString): ICell;
var I: Integer;
begin
  if Length(S)=1 then Exit(Character(Ord(S[1])));
  Result := Vector(Length(S)+1,Character(0));
  for I := 1 to Length(S) do Result.V.Data[I-1].V.N := Ord(S[I]);
end;

function TCell.AsText: RawByteString;
var I: Integer;
begin
  if Kind='CHAR' then Exit(AnsiChar(N));
  if (Prototype=nil) or (Prototype.V.Kind<>'CHAR') then
    raise EMxFault.Create('Character array expected');
  SetLength(Result,Count);
  I := 0;
  while (I<Count) and (Data[I].V.N<>0) do
  begin
    Result[I+1] := AnsiChar(Data[I].V.N);
    Inc(I);
  end;
  SetLength(Result,I);
end;

function TCell.Item(I: Integer): ICell;
begin
  if (I<Lower) or (Int64(I)-Lower>=Count) then
    raise EMxFault.CreateFmt('Array index %d outside %d..%d',[I,Lower,Lower+Count-1]);
  Result := Data[I-Lower];
end;

procedure TCell.AddField(const Name: string; const Value: ICell);
var I: Integer;
begin
  I := Count;
  SetLength(Keys,I+1);
  SetLength(Data,I+1);
  Keys[I] := Name;
  Data[I] := Value;
end;

function TCell.TryField(const Name: string; out Value: ICell): Boolean;
var I: Integer;
begin
  for I := 0 to High(Keys) do
    if Keys[I]=Name then begin Value:=Data[I]; Exit(True) end;
  Result:=False;
end;

function TCell.Field(const Name: string): ICell;
begin
  if TryField(Name,Result) then Exit;
  raise EMxFault.Create('Missing field '+Name);
end;

{ SYSTEM.ADR on a CHAR array and an allocated address both use word
  offsets. Index Data directly so the array's declared lower bound is immaterial. }
function TCell.AddressRange(Offset,Size: Integer): Boolean;
var Limit: Int64;
begin
  if (Target=nil) or (N<0) or (Offset<0) or (Size<0) then Exit(False);
  if IsHeapAddress then Limit := Int64(Target.V.Storage.Block.Words)*4
  else if (Target.V.Prototype<>nil) and (Target.V.Prototype.V.Kind='CHAR') then
    Limit := Target.V.Count
  else Exit(False);
  Result := Int64(N)*4+Offset+Size<=Limit;
end;

procedure TCell.TransferBytes(Offset: Integer; var Buf: TBytes; Size: Integer; ToAddress: Boolean);
var I: Integer;
begin
  if (Size>Length(Buf)) or not AddressRange(Offset,Size) then
    raise EMxFault.Create('Byte transfer outside buffer');
  if IsHeapAddress then Target.V.Storage.Block.Transfer(N,Buf,Size,ToAddress,Offset)
  else
  begin
    Inc(Offset,N*4);
    for I := 0 to Size-1 do
      if ToAddress then Target.V.Data[Offset+I].V.N := Buf[I]
      else Buf[I] := Target.V.Data[Offset+I].V.N;
  end;
end;

function TCell.HasTarget: Boolean;
begin Result := Target<>nil end;

function TCell.Callable: Boolean;
begin Result := Assigned(Body) or Assigned(BoundBody) end;

function TCell.Deref: ICell;
var Offset: Int64;
    I: Integer;
    Bits: Cardinal;
begin
  if Target=nil then raise EMxFault.Create('Invalid address');
  if Target.V.Storage<>nil then
  begin
    if (N<0) or (N>=Target.V.Storage.Block.Words) then raise EMxFault.Create('Word outside heap block');
    Result := Scalar('WORD');
    Result.V.Number := N;
    Result.V.WordRef := Target.V.Storage;
    Exit;
  end;
  if (Target.V.Prototype<>nil) and (Target.V.Prototype.V.Kind='CHAR') then
  begin
    Offset := Int64(N)*4;
    if (Offset<0) or (Offset+4>Target.V.Count) then raise EMxFault.Create('Word outside buffer');
    Bits := 0;
    for I := 0 to 3 do
      Bits := Bits or (Cardinal(Target.V.Data[Offset+I].V.N) shl (8*I));
    Exit(Num(Bits));
  end;
  if N<>0 then raise EMxFault.Create('Invalid address offset');
  Result := Target;
end;

function Callback(F: TBody): ICell;
begin
  Result := Scalar('PROC');
  Result.V.Body := F;
end;

function BoundCallback(F: TBoundBody; Token: Integer): ICell;
begin
  Result := Scalar('PROC');
  Result.V.BoundBody := F;
  Result.V.N := Token;
end;

function TCell.Invoke(const Args: array of ICell): ICell;
begin
  if Assigned(BoundBody) then Exit(BoundBody(N,Args));
  if not Assigned(Body) then raise EMxFault.Create('Unassigned procedure');
  Result := Body(Args);
end;

function TCell.Bytes: Integer;
begin
  if Prototype<>nil then Exit(Count*Prototype.V.Bytes);
  if Kind='CHAR' then Exit(1);
  Result := 4;
end;

function TCell.Clone: ICell;
var I: Integer;
begin
  Result := Scalar(Kind);
  Result.V.N := N;
  Result.V.Body := Body;
  Result.V.BoundBody := BoundBody;
  Result.V.Target := Target;
  Result.V.Prototype := Prototype;
  Result.V.Lower := Lower;
  Result.V.Keys := Copy(Keys);
  SetLength(Result.V.Data,Count);
  for I := 0 to Count-1 do Result.V.Data[I] := Data[I].V.Clone;
end;

procedure TCell.Put(const Value: ICell);
var I: Integer;
    S: RawByteString;
    Src: TCell;
begin
  Src := Value.V;
  if Src=Self then Exit;
  if (Kind<>'BINARY') and (Prototype<>nil) and (Prototype.V.Kind='CHAR') then
  begin
    S := Src.AsText;
    if Kind='STRING' then Resize(Length(S)+1);
    if Length(S)>Count then raise EMxFault.Create('String too long');
    for I := 1 to Length(S) do Data[I-1].V.N := Ord(S[I]);
    if Length(S)<Count then Data[Length(S)].V.N := 0;
  end
  else if (Prototype<>nil) or (Length(Keys)>0) then
  begin
    if Count<>Src.Count then raise EMxFault.Create('Array length mismatch');
    for I := 0 to Count-1 do Data[I].V.Put(Src.Data[I]);
  end
  else
  begin
    N := Src.N;
    if Kind='CHAR' then N := N and 255;
    Target := Src.Target;
    Body := Src.Body;
    BoundBody := Src.BoundBody;
  end;
end;

function CastTo(const Dest,Value: ICell): ICell;
begin
  Dest.V.Put(Value);
  Result := Dest;
end;

function Unary(const Op: string; const X: ICell): ICell;
begin
  if Op='-' then Exit(Num(-Int64(X.V.N)));
  if Op='+' then Exit(X);
  Result := Bool(not X.V.Truth);
end;

function Mask(I: Integer): LongInt;
begin
  if (I<0) or (I>31) then raise EMxFault.Create('Bit number outside 0..31');
  Result := LongInt(Cardinal(1) shl I);
end;

function AddRange(const X,Lo,Hi: ICell): ICell;
var I,Last: Integer;
begin
  Last := Lo.V.N;
  if Hi<>nil then Last := Hi.V.N;
  for I := Lo.V.N to Last do X.V.N := X.V.N or Mask(I);
  Result := X;
end;

function Matches(const X,Lo,Hi: ICell): Boolean;
begin
  if Hi=nil then Exit(X.V.N=Lo.V.N);
  Result := (X.V.N>=Lo.V.N) and (X.V.N<=Hi.V.N);
end;

function Binary(const Op: string; const L,R: ICell): ICell;
var A,B,C: Int64;
    Sets: Boolean;
begin
  A := L.V.N;
  B := R.V.N;
  if (Op='+') and (L.V.Target=nil) and (R.V.Target<>nil) then Exit(Binary(Op,R,L));
  if (L.V.Target<>nil) and ((Op='+') or (Op='-')) then
  begin
    if R.V.Target<>nil then
    begin
      if (Op<>'-') or (L.V.Target<>R.V.Target) then raise EMxFault.Create('Unrelated addresses');
      Exit(Num(A-B));
    end;
    Result := L.V.Clone;
    if Op='+' then Result.V.N := A+B else Result.V.N := A-B;
    Exit;
  end;
  Sets := (L.V.Kind='BITSET') or (R.V.Kind='BITSET');
  if Op='IN' then Exit(Bool((B and Mask(A))<>0));
  if Sets then
  begin
    Result := Scalar('BITSET');
    case Op of
      '+': Result.V.N := A or B;
      '-': Result.V.N := A and not B;
      '*': Result.V.N := A and B;
      '/': Result.V.N := A xor B;
      '>>': Result.V.N := LongInt(RorDWord(Cardinal(A),B and 31));
      '<<': Result.V.N := LongInt(RolDWord(Cardinal(A),B and 31));
      '<=': Result := Bool((A and B)=A);
      '>=': Result := Bool((A and B)=B);
    else Result := nil;
    end;
    if Result<>nil then Exit;
  end;
  if (L.V.Prototype<>nil) or (R.V.Prototype<>nil) then
    C := CompareStr(L.V.AsText,R.V.AsText)
  else if (L.V.Target<>nil) or (R.V.Target<>nil) then
    C := Ord((L.V.Target<>R.V.Target) or (A<>B))
  else C := A-B;
  case Op of
    '=': Result := Bool(C=0);
    '#': Result := Bool(C<>0);
    '<': Result := Bool(C<0);
    '<=': Result := Bool(C<=0);
    '>': Result := Bool(C>0);
    '>=': Result := Bool(C>=0);
    '+': Result := Num(A+B);
    '-': Result := Num(A-B);
    '*': Result := Num(A*B);
    'DIV','MOD': begin
      C := A mod B;
      if (C<>0) and ((C<0)<>(B<0)) then Inc(C,B);
      if Op='MOD' then Result := Num(C) else Result := Num((A-C) div B);
    end;
    '>>': Result := Num(Cardinal(A) shr (B and 31));
    '<<': Result := Num(A shl (B and 31));
  else raise EMxFault.Create('Invalid operator '+Op);
  end;
end;

function InLoop(const X: ICell; Limit,Step: Integer): Boolean;
begin
  if Step=0 then raise EMxFault.Create('Zero step');
  if Step>0 then Result := X.V.N<=Limit else Result := X.V.N>=Limit;
end;

procedure Advance(const X: ICell; Step: Integer);
begin
  X.V.N := X.V.N+Step;
end;

procedure CheckCount(const Args: array of ICell; Count: Integer);
begin
  if Length(Args)<>Count then raise EMxFault.Create('Argument count');
end;

function Builtin(const Name: string; const Args: array of ICell): ICell;
var X: TCell;
    I: Integer;
    E: EMxHalt;
begin
  Result := nil;
  if Name='HALT' then
  begin
    E := EMxHalt.Create('HALT');
    if Length(Args)>0 then E.Status := Args[0].V.N;
    raise E;
  end;
  if Length(Args)=0 then raise EMxFault.Create('Missing argument for '+Name);
  X := Args[0].V;
  I := 1;
  if Length(Args)>1 then I := Args[1].V.N;
  case Name of
    'ASSERT': if not X.Truth then raise EMxFault.CreateFmt('ASSERT %x',[I]);
    'INC': X.N := X.N+I;
    'DEC': X.N := X.N-I;
    'INCL': X.N := X.N or Mask(I);
    'EXCL': X.N := X.N and not Mask(I);
    'ABS': Result := Num(Abs(Int64(X.N)));
    'ODD': Result := Bool(Odd(X.N));
    'CAP': Result := Character(Ord(UpCase(AnsiChar(X.N))));
    'CHAR','CHR': Result := Character(X.N);
    'ORD','INTEGER','CARDINAL','WORD': Result := Num(X.N);
    'ADDRESS','BITSET','PROC','BOOLEAN','STRING': Result := CastTo(Scalar(Name),Args[0]);
    'LEN': Result := Num(X.Count);
    'HIGH': Result := Num(X.Lower+X.Count-1);
    'BYTES': Result := Num(X.Bytes);
    'SIZE': Result := Num((X.Bytes+3) div 4);
    'ADR': begin Result := Scalar('ADDRESS'); Result.V.Target := Args[0] end;
    'MAX': Result := Num(High(LongInt));
    'MIN': Result := Num(Low(LongInt));
    'DISPOSE': X.Resize(0);
    'NEW','RESIZE': if Length(Args)=1 then X.Resize(0) else X.Resize(I);
  else raise EMxFault.Create('Unknown builtin '+Name);
  end;
end;
end.
