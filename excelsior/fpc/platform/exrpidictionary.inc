function ReadData(T: TExTask; const Path: string; MaxSize: Integer=MaxFileBytes): TBytes;
var H: TExHandle; N: Integer;
begin
  Result:=nil;
  Check(T.Files.Open(Path,H),Path);
  try
    Check(T.Files.Size(H,N),Path);
    if (N<0) or (N>MaxSize) then Check(K_too_large,Path);
    SetLength(Result,N);
    if N>0 then begin
      Check(T.Files.Read(H,0,Result,0,N),Path);
      if N<>Length(Result) then Check(K_io_error,Path);
    end;
  finally T.Files.Close(H) end
end;

procedure BadData;
begin
  raise ECommandError.Create('invalid dictionary')
end;

function Field(const Data: TBytes; Offset: Integer): Integer;
begin
  if (Offset<0) or (Offset>Length(Data)-4) then BadData;
  Move(Data[Offset],Result,4)
end;

{ dicFile.m uses word offsets into a binary tree of seven-word nodes.
  Keep a bounded, iterative walk for user-supplied trees. }
function TextLength(const Data: TBytes; Pos,Words: Integer): Integer;
var N: Integer;
begin
  if (Words<0) or (Words>64) or (Pos<0) or (Pos>Length(Data) div 4-Words) then BadData;
  N:=0;
  while (N<Words*4) and (Data[Pos*4+N]<>0) do Inc(N);
  if N=Words*4 then BadData;
  Result:=N
end;

type
  TEntry = record Key,Value: RawByteString end;
  TEntries = array of TEntry;

{$I exrpidictbudget.inc}

procedure Reserve(var Budget: Integer; Amount: Integer);
begin
  if (Amount<0) or (Amount>Budget) then Check(K_too_large,'dictionary');
  Dec(Budget,Amount)
end;

function Entries(T: TExTask; const Name: string; Legacy: Boolean; Budget: Integer): TEntries;
const Roots = 117;  { vocVoc.dummy = 164b }
var Index,Keys,Translations,Seen: TBytes;
    Pending: array of Integer;
    N,I,Node,Count,KeyPos,ValuePos,KeyLen,ValueLen: Integer;
    Item: TEntry;

  function Load(const Ext: string): TBytes;
  begin
    Result:=ReadData(T,Name+Ext,Budget);
    Reserve(Budget,Length(Result))
  end;

  function LegacyText(const Data: TBytes; Pos,Limit: Integer): RawByteString;
  var L: Integer;
  begin
    if (Pos<0) or (Pos>=Length(Data)) then BadData;
    L:=0;
    while (Pos+L<Length(Data)) and (Data[Pos+L]<>30) do begin
      if L>=Limit then BadData;
      Inc(L)
    end;
    if Pos+L>=Length(Data) then BadData;
    SetString(Result,PAnsiChar(@Data[Pos]),L)
  end;

  procedure Push(P: Integer);
  begin
    if P=0 then Exit;
    if not Legacy then begin
      if (P<0) or (P>Length(Index) div 4-7) then BadData;
      P:=P*4
    end else if (P<Roots*4) or (P>Length(Index)-16) or (P mod 4<>0) then BadData;
    if Seen[P div 4]<>0 then BadData;
    if N=Length(Pending) then SetLength(Pending,N*2+32);
    Pending[N]:=P;
    Inc(N);
    Seen[P div 4]:=1
  end;

begin
  Result:=nil;
  Pending:=nil;
  N:=0; Count:=0;
  if Legacy then begin
    Index:=Load('.x');
    Keys:=Load('.r');
    Translations:=Load('.t');
  end else Index:=Load('.abc');
  if Length(Index) mod 4<>0 then BadData;
  { Reserve space for the visit map and a growing stack, including relocation. }
  Reserve(Budget,DictionaryIndexCost(Length(Index))-Length(Index));
  SetLength(Seen,Length(Index) div 4);
  if Legacy then begin
    for I:=Roots-1 downto 0 do Push(Field(Index,I*4))
  end else if Length(Index)>0 then begin
    if Length(Index)<28 then BadData;
    SetLength(Pending,32);
    Pending[0]:=0; N:=1; Seen[0]:=1
  end;
  while N>0 do begin
    ExCheckpoint;
    Node:=Pending[N-1];
    if Seen[Node div 4]=1 then begin
      Seen[Node div 4]:=2;
      Push(Field(Index,Node));
      Continue
    end;
    Dec(N);
    Push(Field(Index,Node+4));
    if Legacy then begin
      Reserve(Budget,2*256+128+4*SizeOf(TEntry));
      if Field(Index,Node+12)<0 then Continue;
      Item.Key:=LegacyText(Keys,Field(Index,Node+8),79);
      Item.Value:=LegacyText(Translations,Field(Index,Node+12),255)
    end else begin
      if Field(Index,Node+20)=0 then Continue;
      KeyPos:=Field(Index,Node+8);
      ValuePos:=Field(Index,Node+16);
      KeyLen:=TextLength(Index,KeyPos,Field(Index,Node+12));
      ValueLen:=TextLength(Index,ValuePos,Field(Index,Node+20));
      { Shared offsets still allocate a separate copy for each entry. }
      Reserve(Budget,DictionaryEntryCost(KeyLen,ValueLen));
      SetString(Item.Key,PAnsiChar(@Index[KeyPos*4]),KeyLen);
      SetString(Item.Value,PAnsiChar(@Index[ValuePos*4]),ValueLen)
    end;
    if (Item.Key='') or ((not Legacy) and (Count>0) and (Item.Key<=Result[Count-1].Key)) then BadData;
    if Count=Length(Result) then SetLength(Result,Count*2+32);
    Result[Count]:=Item; Inc(Count)
  end;
  SetLength(Result,Count)
end;

function Footprint(const List: TEntries): Integer;
var E: TEntry;
begin
  Result:=0;
  for E in List do Inc(Result,SizeOf(TEntry)+128+Length(E.Key)+Length(E.Value))
end;

function EncodeDictionary(const List: TEntries; Stamp: Integer): TBytes;
var Data: TBytes; Size,I: Integer;

  function Add(Lo,Hi: Integer): Integer;
  var Mid,Offset: Integer;
      Node: array[0..6] of Integer;
  begin
    if Lo>Hi then Exit(0);
    Mid:=(Lo+Hi) div 2;
    Offset:=Size;
    Result:=Offset div 4;
    Inc(Size,SizeOf(Node));
    Node[2]:=Size div 4;
    Node[3]:=Length(List[Mid].Key) div 4+1;
    Move(List[Mid].Key[1],Data[Size],Length(List[Mid].Key));
    Inc(Size,Node[3]*4);
    Node[4]:=Size div 4;
    Node[5]:=Length(List[Mid].Value) div 4+1;
    if List[Mid].Value<>'' then Move(List[Mid].Value[1],Data[Size],Length(List[Mid].Value));
    Inc(Size,Node[5]*4);
    Node[6]:=Stamp;
    Node[0]:=Add(Lo,Mid-1);
    Node[1]:=Add(Mid+1,Hi);
    Move(Node,Data[Offset],SizeOf(Node))
  end;

begin
  Size:=0;
  for I:=0 to High(List) do begin
    Inc(Size,28+4*(2+Length(List[I].Key) div 4+Length(List[I].Value) div 4));
    if Size>MaxFileBytes then Check(K_too_large,'vvv.abc')
  end;
  SetLength(Data,Size);
  Size:=0;
  Add(0,High(List));
  Result:=Data
end;
