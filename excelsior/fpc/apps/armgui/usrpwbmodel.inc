{ pwbWorld writes a tree of submodels followed by signals, chips, external
  pins and a trailer. Names are variable length and can leave the following
  word unaligned. Preserve embedded packages and existing routed copper. }
const
  MaxPackages=48;
  MaxParts=512;
  MaxWires=1024;
  MaxContacts=8192;
  MaxPads=2048;
  MaxTracks=1536;
  FreeWire=1;
  FixedBit=$40000000;
type
  TFootprint=record
    Name:TLabel16;
    Start,Bytes,PadBase,Count,Width,Height:Integer
  end;
  TPart=record
    Code,Mark:TLabel16;
    PackageNo,X,Y,R,First:Integer
  end;
  TWire=record
    Name:TLabel16;
    Layers,Raw,Count,Head,Tail,Links:Integer
  end;
  TContact=record
    Wire,Prev,Next,Part:Word
  end;
  TPad=record
    First,Count:Integer;
    Pin:TLabel16
  end;
  TCopper=array[0..2] of LongInt;
  TTrace=record
    Bounds:TCopper;
    Signal:Integer
  end;
var
  Raw:array[0..(96*1024 div 4)-1] of LongInt;
  Packages:array[0..MaxPackages-1] of TFootprint;
  Parts:array[0..MaxParts-1] of TPart;
  Wires:array[0..MaxWires-1] of TWire;
  Contacts:array[0..MaxContacts] of TContact;
  Pads:array[0..MaxPads-1] of TPad;
  Tracks:array[0..MaxTracks-1] of TTrace;
  PackagesCount,PartsCount,WiresCount,PinCount,PadCount,TrackCount:Integer;
  BoardName:TLabel16;
  BoardW,BoardH,RawSize,Cursor,EndOfData,PortStart,PortBytes:Integer;
  RebuildPads:Boolean;

function Unaligned(P:Integer):LongInt;
var I:Integer;
begin
  Result:=0;
  for I:=3 downto 0 do Result:=(Result shl 8) or PByte(@Raw)[P+I]
end;

function TakeWord:Integer;
begin
  if Cursor>EndOfData-4 then Bad;
  Result:=Unaligned(Cursor); Inc(Cursor,4)
end;

function Length32(LimitValue:Integer):Integer;
begin
  Result:=TakeWord;
  if (Result< -1) or (Result>=LimitValue) then Bad;
  Inc(Result)
end;

procedure ReadLabel(var LabelName:TLabel16);
var I,N:Integer;
begin
  N:=Length32(256);
  if (N=0) or (N>EndOfData-Cursor) or (PByte(@Raw)[Cursor+N-1]<>0) then Bad;
  I:=0;
  while (I<16) and (I<N) and (PByte(@Raw)[Cursor+I]<>0) do begin
    LabelName[I]:=PAnsiChar(@Raw)[Cursor+I]; Inc(I)
  end;
  if I=16 then Limit;
  LabelName[I]:=#0; Inc(Cursor,N)
end;

function ReadCopper:Integer;
begin
  Result:=Length32((EndOfData-Cursor) div 12);
  if Result>(EndOfData-Cursor) div 12 then Bad;
  Inc(Cursor,Result*12)
end;

function TrackAt(Pos:Integer):TCopper;
var J:Integer;
begin
  for J:=0 to 2 do Result[J]:=Unaligned(Pos+4*J)
end;

function ReadPartFile(Name:PAnsiChar):Integer;
var Count,Amount:Integer;
begin
  Cursor:=(RawSize+3) and not 3;
  if Cursor>=SizeOf(Raw) then Limit;
  Result:=Cursor;
  Count:=UsrFileIO.FileSize(Name,SizeOf(Raw)-Cursor);
  EndOfData:=Cursor+Count;
  while Count>0 do begin
    Amount:=Count;
    if Amount>copyReadChunk then Amount:=copyReadChunk;
    UsrFileIO.ReadAt(Name,Cursor-Result,@PByte(@Raw)[Cursor],Amount);
    Inc(Cursor,Amount); Dec(Count,Amount)
  end;
  Cursor:=Result;
  RawSize:=EndOfData
end;

procedure ReadPackage;
var I,Num,Index,Size:Integer;
    Dummy:TLabel16;
begin
  if PackagesCount=MaxPackages then Limit;
  with Packages[PackagesCount] do begin
    Start:=Cursor;
    if TakeWord<>-1 then Bad;
    Num:=Length32(MaxWires);
    for I:=0 to Num-1 do begin
      ReadCopper; TakeWord; Size:=Length32(MaxContacts);
      if Size<>0 then Bad;
      ReadLabel(Dummy)
    end;
    if TakeWord<>-1 then Bad;
    PadBase:=PadCount;
    Count:=Length32(MaxPads-PadCount+1)-1;
    if Count<0 then Bad;
    for I:=0 to Count do begin
      if I=0 then begin ReadCopper; ReadLabel(Dummy) end
      else begin
        Index:=PadCount; Inc(PadCount);
        Pads[Index].First:=Cursor+4;
        Pads[Index].Count:=ReadCopper;
        ReadLabel(Pads[Index].Pin)
      end
    end;
    Width:=TakeWord; Height:=TakeWord;
    if (Cardinal(Width)>65535) or (Cardinal(Height)>65535) then Bad;
    { When inserted, a package is marked unchanged. }
    if EndOfData-Cursor<4 then Bad;
    for I:=0 to 3 do PByte(@Raw)[Cursor+I]:=$FF;
    Inc(Cursor,4); ReadLabel(Name);
    Bytes:=Cursor-Start
  end;
  Inc(PackagesCount)
end;

procedure InitWire(Id:Integer; LabelValue:PAnsiChar; Flags:Integer);
begin
  with Wires[Id] do begin
    LabelCopy(@Wires[Id].Name,LabelValue);
    Layers:=Flags; Raw:=0; Count:=0; Head:=0; Tail:=0; Links:=0
  end
end;

procedure AddContact(Pin,Wire:Integer);
begin
  with Wires[Wire] do begin
    Contacts[Pin].Wire:=Wire;
    Contacts[Pin].Prev:=Tail; Contacts[Pin].Next:=0;
    if Tail=0 then Head:=Pin else Contacts[Tail].Next:=Pin;
    Tail:=Pin; Inc(Links)
  end
end;

procedure AssignWire(Pin,Wire:Integer);
var Last,A,B,Old:Integer;
begin
  Old:=Contacts[Pin].Wire;
  if Wire=Old then Exit;
  with Wires[Old] do begin
    { PWB removes a connection by filling the hole with the last pin. }
    Last:=Tail;
    Tail:=Contacts[Last].Prev;
    if Tail=0 then Head:=0 else Contacts[Tail].Next:=0;
    Dec(Links);
    if Pin<>Last then begin
      A:=Contacts[Pin].Prev; B:=Contacts[Pin].Next;
      if A=0 then Head:=Last else Contacts[A].Next:=Last;
      if B=0 then Tail:=Last else Contacts[B].Prev:=Last;
      Contacts[Last].Prev:=A; Contacts[Last].Next:=B
    end
  end;
  AddContact(Pin,Wire); RebuildPads:=True
end;

procedure BlankBoard(Name:PAnsiChar);
begin
  PackagesCount:=0; PartsCount:=0; WiresCount:=2;
  PinCount:=0; PadCount:=0; TrackCount:=0; RawSize:=0;
  BoardW:=0; BoardH:=0; PortStart:=0; PortBytes:=0;
  RebuildPads:=True;
  LabelCopy(@BoardName,Name);
  InitWire(0,'',FixedBit);
  InitWire(1,'..free..',4)
end;

procedure LoadPwb(Name:PAnsiChar);
var
  I,J,K,StartWires,EndWires,Pins,Id,Ref,Count,Num:Integer;
  Dummy:TLabel16;
begin
  BlankBoard('');
  ReadPartFile(Name);
  Num:=Length32(MaxPackages);
  for I:=0 to Num-1 do ReadPackage;
  WiresCount:=Length32(MaxWires);
  if WiresCount<2 then Bad;
  StartWires:=Cursor;
  for I:=0 to WiresCount-1 do begin
    Wires[I].Raw:=Cursor+4;
    Wires[I].Count:=ReadCopper;
    Wires[I].Layers:=TakeWord;
    if I>0 then Wires[I].Layers:=Wires[I].Layers and 7;
    Wires[I].Links:=0; Wires[I].Head:=0; Wires[I].Tail:=0;
    Pins:=Length32(MaxContacts);
    if Pins>(EndOfData-Cursor) div 4 then Bad;
    Inc(Cursor,4*Pins);
    ReadLabel(Wires[I].Name)
  end;
  EndWires:=Cursor;
  PartsCount:=Length32(MaxParts);
  for I:=0 to PartsCount-1 do with Parts[I] do begin
    PackageNo:=TakeWord;
    if Cardinal(PackageNo)>=Cardinal(PackagesCount) then Bad;
    X:=TakeWord; Y:=TakeWord; R:=TakeWord;
    if (Cardinal(X)>65535) or (Cardinal(Y)>65535) or (R< -1) or (R>3) then Bad;
    ReadLabel(Code); ReadLabel(Mark);
    First:=PinCount+1; Inc(PinCount,Packages[PackageNo].Count);
    if PinCount>MaxContacts then Limit;
    for J:=First to PinCount do begin Contacts[J].Part:=I; Contacts[J].Wire:=0 end
  end;
  PortStart:=Cursor;
  Num:=Length32(MaxPads);
  for I:=0 to Num-1 do begin ReadCopper; ReadLabel(Dummy) end;
  PortBytes:=Cursor-PortStart;
  BoardW:=TakeWord; BoardH:=TakeWord;
  if (Cardinal(BoardW)>65535) or (Cardinal(BoardH)>65535) then Bad;
  TakeWord; ReadLabel(BoardName);
  if Cursor<>EndOfData then Bad;
  Cursor:=StartWires;
  for I:=0 to WiresCount-1 do begin
    ReadCopper; TakeWord; Count:=Length32(MaxContacts);
    for J:=1 to Count do begin
      Ref:=TakeWord;
      Id:=Cardinal(Ref) shr 16; K:=Ref and 65535;
      if (Id>=PartsCount) or (K<1) or (K>Packages[Parts[Id].PackageNo].Count) then Bad;
      Inc(K,Parts[Id].First-1);
      if (I=0) or (Contacts[K].Wire<>0) then Bad;
      AddContact(K,I)
    end;
    ReadLabel(Dummy)
  end;
  if Cursor<>EndWires then Bad;
  for I:=1 to PinCount do if Contacts[I].Wire=0 then Bad;
  RebuildPads:=False
end;

function PinTemplate(Index:Integer):Integer;
begin
  with Parts[Contacts[Index].Part] do
    Result:=Packages[PackageNo].PadBase+(Index-First)
end;

procedure Transform(var X,Y:Integer; Chip:Integer);
var A:Integer;
begin
  A:=X;
  case Parts[Chip].R of
    0: ;
    1: begin X:=Y; Y:=-A end;
    2: begin X:=-X; Y:=-Y end;
    3: begin X:=-Y; Y:=A end
  end;
  Inc(X,Parts[Chip].X);
  Inc(Y,Parts[Chip].Y)
end;

function PackedPoint(X,Y:Integer):Cardinal;
begin
  if (X< -32768) or (X>32767) or (Y< -32768) or (Y>32767) then Bad;
  Result:=Cardinal(X+$8000) or (Cardinal(Y+$8000) shl 16)
end;

function PadSegment(Chip:Integer; S:TCopper):TCopper;
var X1,Y1,X2,Y2,T,W:Integer;
begin
  W:=Cardinal(S[2]) shr 20;
  X1:=(S[0] and $FFFF)-32768+W;
  Y1:=(Cardinal(S[0]) shr 16)-32768+W;
  X2:=(S[1] and $FFFF)-32768-W;
  Y2:=(Cardinal(S[1]) shr 16)-32768-W;
  if (S[2] and 2)=0 then begin T:=Y1; Y1:=Y2; Y2:=T end;
  Transform(X1,Y1,Chip); Transform(X2,Y2,Chip);
  Result[2]:=S[2] and not 2;
  if (X1=X2) or (Y1=Y2) or ((X1>X2)=(Y1>Y2)) then Result[2]:=Result[2] or 2;
  if X1>X2 then begin T:=X1; X1:=X2; X2:=T end;
  if Y1>Y2 then begin T:=Y1; Y1:=Y2; Y2:=T end;
  Result[0]:=PackedPoint(X1-W,Y1-W);
  Result[1]:=PackedPoint(X2+W,Y2+W)
end;
