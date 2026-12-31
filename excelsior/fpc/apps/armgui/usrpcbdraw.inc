{ Shared board routing primitives. A ModelIO segment stores the bounds
  inflated by the track radius and one inclination bit. }
type
  TTrace=record X1,Y1,X2,Y2,Radius,Layers,Drill,Locked: Integer end;
  TBytes4096=array[0..4095] of Byte;

function TagPos(Id,Tag: Integer): Integer;
begin
  Result:=ObjectOf(Id,Tag)
end;

function MatchesName(A,B: PAnsiChar): Boolean;
var I: Integer;
begin
  for I:=0 to 15 do begin
    if A[I]<>B[I] then Exit(False);
    if A[I]=#0 then Break
  end;
  Result:=True
end;

function Coordinate(X: Integer): Integer;
begin
  if X< -32768 then Exit(0);
  if X>32767 then Exit(65535);
  Result:=X+32768
end;

procedure SwapInt(var A,B: Integer);
var I: Integer;
begin I:=A; A:=B; B:=I end;

procedure DecodeSegment(Place: Integer; out S: TTrace);
var U,V,Flags: Cardinal;
begin
  U:=W[Place]; V:=W[Place+1]; Flags:=W[Place+2];
  S.Radius:=Flags shr 20;
  S.Drill:=Flags shr 4 and 255;
  S.Layers:=Flags shr 12 and 255; S.Locked:=Flags and 1;
  S.X1:=Integer(U and $FFFF)-32768+S.Radius;
  S.Y1:=Integer(U shr 16)-32768+S.Radius;
  S.X2:=Integer(V and $FFFF)-32768-S.Radius;
  S.Y2:=Integer(V shr 16)-32768-S.Radius;
  if Flags and 2=0 then SwapInt(S.Y1,S.Y2)
end;

procedure EncodeSegment(Place: Integer; S: TTrace);
var Flags: Cardinal;
begin
  if (Cardinal(S.Radius)>4095) or (Cardinal(S.Drill)>255) or
     (Cardinal(S.Layers)>255) then Bad;
  Flags:=Cardinal(S.Radius) shl 20 or Cardinal(S.Layers) shl 12 or
         Cardinal(S.Drill) shl 4 or Cardinal(S.Locked and 1);
  if (S.X1>S.X2)=(S.Y1>S.Y2) then Flags:=Flags or 2;
  if S.X1>S.X2 then SwapInt(S.X1,S.X2);
  if S.Y1>S.Y2 then SwapInt(S.Y1,S.Y2);
  W[Place]:=Coordinate(S.X1-S.Radius) or (Coordinate(S.Y1-S.Radius) shl 16);
  W[Place+1]:=Coordinate(S.X2+S.Radius) or (Coordinate(S.Y2+S.Radius) shl 16);
  W[Place+2]:=Flags
end;

function TrackOf(Net: Integer): Integer;
var Id: Integer;
begin
  Id:=W[ObjectOf(Net,SignalTag)+4];
  if Id<0 then Exit(0);
  Result:=ObjectOf(Id,TrackTag)
end;

{ Append in moderately sized batches. A full chain can be extended in
  place when it is the most recently allocated block. }
procedure AppendSegment(Net: Integer; var S: TTrace);
var AtWord,B,Id,Count: Integer;
begin
  AtWord:=ObjectOf(Net,SignalTag)+4;
  Id:=W[AtWord];
  if Id=-1 then begin
    Id:=AddNode(TrackTag,nil);
    W[AtWord]:=Id;
    {$ifdef PED_CDS}CompactTrack[Id]:=False;{$endif}
    W[Obj[Id]+1]:=0; W[Obj[Id]+2]:=0
  end;
  B:=GrowTrack(Id); Count:=W[B+2];
  EncodeSegment(B+3+Count*3,S);
  Inc(W[B+2])
end;

function NewSignal(Root: Integer; Name: PAnsiChar): Integer;
begin
  Result:=AddNode(SignalTag,Name);
  AddItem(Root+1,Result)
end;

procedure InitRoot(Stem: PAnsiChar);
begin
  Nodes:=0; UsedWords:=0;
  AddNode(TypeTag,Stem)
end;

procedure Rotate(var X,Y: Integer; Orientation: Integer);
var N: Integer;
begin
  case Orientation and 3 of
    1: begin N:=X; X:=Y; Y:=-N end;
    2: begin X:=-X; Y:=-Y end;
    3: begin N:=Y; Y:=X; X:=-N end
  end
end;

procedure PinLocation(Id: Integer; out X,Y,Ext,Chip: Integer);
var Pin,Kind,No: Integer;
begin
  Pin:=ObjectOf(Id,PinTag);
  Chip:=ObjectOf(W[Pin+3],ChipTag);
  Kind:=ObjectOf(W[Chip+1],TypeTag);
  No:=W[Pin+1];
  Ext:=ObjectOf(ListItem(Kind+3,No),PadTag);
  X:=W[Ext+4]; Y:=W[Ext+5];
  Rotate(X,Y,W[Chip+6]);
  Inc(X,W[Chip+4]); Inc(Y,W[Chip+5])
end;

procedure FilenameFromRoot(Root: Integer; Ext: PAnsiChar; out Path: TBoardPath);
var A: array[0..16] of AnsiChar; I: Integer; S: PAnsiChar;
begin
  S:=PAnsiChar(@W[Root+11]);
  I:=0;
  while (I<16) and (S[I]<>#0) do begin
    if S[I]='/' then Bad;
    A[I]:=S[I]; Inc(I)
  end;
  if I=0 then Bad;
  A[I]:=#0;
  PathOf(@A,Ext,Path)
end;
