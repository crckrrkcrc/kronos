{ ModelIO revision 22. References are zero-based object numbers, -1 is NIL.
  W holds word offsets, never guest addresses. Imported subgraphs get their
  own consecutive range of object numbers. A list has Size slots including
  holes and an offset to a length word followed by the references. }
const
  SignalTag=0; PinTag=1; PadTag=2; ChipTag=3; TypeTag=4;
  TrackTag=5; BusTag=6; PictureTag=7;
  {$ifdef GUIBoard}
  MaxModelWords=40000;
  MaxNodes=4096;
  {$else}
    {$ifdef ConvertPCB}
    MaxModelWords=59000;
    {$else}
    {$if defined(ChainCommand) or defined(PlotBoard)}
    MaxModelWords=64000;
    {$else}
    MaxModelWords=82300;
    {$endif}
    {$endif}
  MaxNodes=6144;
  {$endif}
type
  TNodeMap=array[0..MaxNodes-1] of Integer;
var
  W: array[0..MaxModelWords-1] of LongInt;
  Obj: TNodeMap;
  Nodes,UsedWords: Integer;
  {$ifdef PED_CDS}
  { CDS persists capacity while storing only the used segments. }
  CompactTrack: array[0..MaxNodes-1] of Boolean;
  {$endif}

function ReserveWords(N: Integer): Integer;
begin
  if (N<0) or (N>Length(W)-UsedWords) then Limit;
  Result:=UsedWords;
  Inc(UsedWords,N)
end;

function ModelTag(A: Integer): Integer;
begin
  if (A<0) or (A>=Nodes) then Bad;
  Result:=W[Obj[A]] and 255
end;

function ObjectOf(A,Tag: Integer): Integer;
begin
  if ModelTag(A)<>Tag then Bad;
  Result:=Obj[A]
end;

function NodeName(A: Integer): PAnsiChar;
begin
  if ModelTag(A) in [PinTag,TrackTag] then Bad;
  Result:=PAnsiChar(@W[Obj[A]+11])
end;

{ Field kind codes follow Model.Do. A list takes two consecutive words. }
function Links(Tag: Integer): PAnsiChar;
begin
  case Tag of
    SignalTag: Result:='L ***';
    PinTag: Result:=' **';
    PadTag: Result:='* *';
    ChipTag: Result:='*L ';
    TypeTag,BusTag: Result:='L L ';
    PictureTag: Result:='*****';
    TrackTag: Result:='';
  else Bad; Result:=nil end
end;

function RecordWords(Base: Integer): Integer;
begin
  case W[Base] and 255 of
    PinTag: Result:=5;
    TrackTag: Result:=3+W[Base+{$ifdef PED_CDS}2{$else}1{$endif}]*3;
  else Result:=15 end
end;

function ListItem(Offset,Index: Integer): Integer;
begin
  if Cardinal(Index)>=Cardinal(W[Offset]) then Bad;
  Result:=W[W[Offset+1]+1+Index]
end;

function IsListMember(Offset,Id: Integer): Boolean;
var I: Integer;
begin
  for I:=0 to W[Offset]-1 do
    if ListItem(Offset,I)=Id then Exit(True);
  Result:=False
end;

function LoadModel(Path: PAnsiChar; Revision: Integer): Integer;
var Base,Size,Count,I,J,N,A,Cursor,Slot,Tag,EndPos,Index,L: Integer;
    Layout: PAnsiChar;
    Occupied: array[0..(MaxModelWords-1) div 32] of Cardinal;

  procedure Claim(First,N: Integer);
  var K: Integer; B: Cardinal;
  begin
    for K:=First-Base to First-Base+N-1 do begin
      B:=Cardinal(1) shl (K and 31);
      if Occupied[K shr 5] and B<>0 then Bad;
      Occupied[K shr 5]:=Occupied[K shr 5] or B
    end
  end;

  procedure Relocate(var Id: Integer);
  begin
    if Id=-1 then Exit;
    if Cardinal(Id)>=Cardinal(Count) then Bad;
    Inc(Id,Result)
  end;

begin
  Base:=UsedWords;
  Size:=ReadWords(Path,@W[Base],Length(W)-Base);
  if Size<4 then Bad;
  if W[Base]<>Revision then begin
    if Revision=21 then begin
      Text('Expected model version 21, got '); Number(W[Base]); Text(#10);
      BIO.CopyOp(cmStop,1,nil)
    end;
    StdIO.Fail('unsupported model version: ',Path)
  end;
  Count:=W[Base+1];
  if (Count<1) or (Count>Size-2) then Bad;
  if Count>Length(Obj)-Nodes then Limit;
  Result:=Nodes;
  Inc(Nodes,Count);
  EndPos:=Base+Size;
  { v21 accepts nonadjacent lists and shared empty lists. Check every
    nonempty range before modifying any embedded references. }
  for I:=0 to (Size-1) shr 5 do Occupied[I]:=0;
  Cursor:=Base+Count+2;
  for I:=0 to Count-1 do begin
    Slot:=W[Base+2+I];
    if (Slot<Cursor-Base) or (Slot>Size-2) then Bad;
    A:=Base+Slot;
    if W[A] shr 8<>I then Bad;
    Tag:=W[A] and 255;
    if (I=0) and (Tag<>TypeTag) then Bad;
    Layout:=Links(Tag);
    if Tag=TrackTag then begin
      N:=W[A+1];
      {$ifdef PED_CDS}
      if (EndPos-A<3) or (N<0) or (N>MaxModelWords) or (W[A+2]>N) then Bad;
      CompactTrack[Result+I]:=True;
      N:=W[A+2];
      {$endif}
      if (N<0) or (N>(EndPos-A-2) div 3) then Bad;
      if Revision=21 then begin
        { Keep the v21 payload in place. The writer inserts cFree. }
        Claim(A,2+3*N);
        Obj[Result+I]:=A;
        Cursor:=A+2+N*3;
        Continue
      end else if EndPos-A<3+N*3 then Bad;
      if (W[A+2]<0) or (W[A+2]>N) then Bad
    end else begin
      if EndPos-A<RecordWords(A) then Bad
    end;
    Claim(A,RecordWords(A));
    Obj[Result+I]:=A;
    Index:=1;
    while Layout^<>#0 do begin
      case Layout^ of
        '*': Relocate(W[A+Index]);
        'L': begin
          L:=W[A+Index];
          Slot:=W[A+Index+1];
          if (L<0) or (L>65536) or (Slot<2+Count) or (Slot>=Size-L)
             or (W[Base+Slot]<>L) then Bad;
          W[A+Index+1]:=Base+Slot;
          if L>0 then begin
            Claim(Base+Slot,L+1);
            for J:=1 to L do Relocate(W[Base+Slot+J])
          end
        end
      end;
      Inc(Index); Inc(Layout)
    end;
    Cursor:=A+RecordWords(A)
  end;
  UsedWords:=EndPos
end;

{ Mark in Model.Do order to preserve the numbering and circular references
  of the original writer. Lists precede each record, so count their words
  before emitting the initial table. }
procedure WriteModel(Path: PAnsiChar; CreateOnly: Boolean; Pad: Boolean=True);
var
  Order,Index,BaseOf: TNodeMap;
  Count,I,J,NodeId,Base,Offset,Used,Total,Len,Start,K: Integer;
  Layout: PAnsiChar;
  Page: array[0..1023] of LongInt;
  Request: TCopyRequest;

  procedure Mark(A,Depth: Integer);
  var F,B,J: Integer; Keys: PAnsiChar;
  begin
    if A=-1 then Exit;
    if Cardinal(A)>=Cardinal(Nodes) then Bad;
    if Index[A]>=0 then Exit;
    if Depth>640 then Limit;
    Index[A]:=Count; Order[Count]:=A; Inc(Count);
    B:=Obj[A]; F:=1; Keys:=Links(ModelTag(A));
    while Keys^<>#0 do begin
      case Keys^ of
        '*': Mark(W[B+F],Depth+1);
        'L': for J:=0 to W[B+F]-1 do Mark(ListItem(B+F,J),Depth+1)
      end;
      Inc(Keys); Inc(F)
    end
  end;

  function MapRef(A: Integer): Integer;
  begin
    if A=-1 then Exit(-1);
    Result:=Index[A];
    if Result<0 then Bad
  end;

  function Rounded(N: Integer): Integer;
  begin
    Result:=(N+15) and not 15
  end;

  procedure Flush;
  begin
    Request.Data:=@Page; Request.Count:=Used*4;
    BIO.CopyOp(cmWrite,0,@Request);
    Inc(Request.Offset,Used*4);
    Used:=0
  end;

  procedure Put(V: Integer);
  begin
    Page[Used]:=V; Inc(Used); Inc(Offset);
    if Used=Length(Page) then Flush
  end;

  procedure TrimTrack(B: Integer);
  var Pos,N,I: Integer;
  begin
    N:=W[B+2]; Pos:=0;
    while Pos<N do begin
      if W[B+5+Pos*3]<>0 then Inc(Pos)
      else begin
        Dec(N);
        if Pos<N then
          for I:=0 to 2 do W[B+3+Pos*3+I]:=W[B+3+N*3+I]
      end
    end;
    {$ifndef PED_CDS}
    W[B+1]:=N;
    {$endif}
    W[B+2]:=N
  end;

begin
  Count:=0;
  for I:=0 to Nodes-1 do Index[I]:=-1;
  Mark(0,0);
  Total:=Count+2;
  for I:=0 to Count-1 do begin
    NodeId:=Order[I]; Base:=Obj[NodeId];
    if ModelTag(NodeId)=TrackTag then TrimTrack(Base);
    Layout:=Links(ModelTag(NodeId)); J:=1;
    while Layout^<>#0 do begin
      if Layout^='L' then Inc(Total,1+Rounded(W[Base+J]));
      Inc(Layout); Inc(J)
    end;
    BaseOf[I]:=Total;
    Inc(Total,RecordWords(Base))
  end;
  if Total>MaxModelWords then Limit;
  if Pad then Total:=(Total+1023) and not 1023;
  Request.Source:=Path;
  if CreateOnly then BIO.CopyOp(cmCanCreate,0,@Request);
  BIO.CopyOp(cmBeginReplace,Total*4,@Request);
  Request.Offset:=0; Used:=0; Offset:=0;
  Put(22); Put(Count);
  for I:=0 to Count-1 do Put(BaseOf[I]);
  for I:=0 to Count-1 do begin
    NodeId:=Order[I]; Base:=Obj[NodeId];
    Layout:=Links(ModelTag(NodeId)); J:=1;
    while Layout^<>#0 do begin
      case Layout^ of
        '*': W[Base+J]:=MapRef(W[Base+J]);
        'L': begin
          Start:=Offset;
          Len:=Rounded(W[Base+J]);
          Put(Len);
          for K:=0 to W[Base+J]-1 do Put(MapRef(ListItem(Base+J,K)));
          for K:=W[Base+J] to Len-1 do Put(-1);
          W[Base+J]:=Len; W[Base+J+1]:=Start
        end
      end;
      Inc(Layout); Inc(J)
    end;
    Put((I shl 8) or ModelTag(NodeId));
    for J:=1 to RecordWords(Base)-1 do Put(W[Base+J])
  end;
  while Offset<Total do Put(0);
  if Used>0 then Flush;
  BIO.CopyOp(cmCommitReplace,0,@Request)
end;

{ Compact tracks store only the used segments. }
function GrowTrack(Id: Integer): Integer;
var B,Count,Size,Next,I: Integer;
begin
  B:=ObjectOf(Id,TrackTag); Size:=W[B+1]; Count:=W[B+2];
  {$ifdef PED_CDS}
  if CompactTrack[Id] then begin
    Size:=Count; W[B+1]:=Size; CompactTrack[Id]:=False
  end;
  {$endif}
  if Count=Size then begin
    if B+3+3*Size=UsedWords then ReserveWords(3*16)
    else begin
      Next:=ReserveWords(3+3*(Size+16));
      for I:=0 to 2+3*Size do W[Next+I]:=W[B+I];
      Obj[Id]:=Next; B:=Next
    end;
    Inc(W[B+1],16)
  end;
  Result:=B
end;
