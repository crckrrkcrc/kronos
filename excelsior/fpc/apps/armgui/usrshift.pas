program UsrShift;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmModel, StdIO, tskArgs, tskEnv, BIO;

{ ped-exciv/shift.m. Unpacked coordinates are signed. ModelMisc.PackSeg
  adds the origin bias and clips each edge of the bounding box separately. }
function Coordinate(Value: Integer): Cardinal;
begin
  if Value<0 then Exit(0);
  if Value>$FFFF then Exit($FFFF);
  Result:=Value
end;

procedure MoveChain(Id: Integer);
var Seg: TModelSegment;
    Slot: TModelSlot;
    X1,Y1,X2,Y2: Integer;
  procedure Sort(var A,B: Integer);
  var N: Integer;
  begin if A>B then begin N:=A; A:=B; B:=N end end;
begin
  if BIO.FileOp(moStart,Id,@Seg)=0 then Exit;
  repeat
    X1:=Seg.X1+$8000; X2:=Seg.X2+$8000;
    Y1:=Seg.Y1+$8000; Y2:=Seg.Y2+$8000;
    BIO.FileOp(moInspect,0,@Slot);
    Slot.Flags:=Slot.Flags and not Cardinal(2);
    if (X1>X2)=(Y1>Y2) then Slot.Flags:=Slot.Flags or 2;
    Sort(X1,X2); Sort(Y1,Y2);
    Slot.First:=Coordinate(X1+$8000-Seg.Size) or (Coordinate(Y1+$8000-Seg.Size) shl 16);
    Slot.Last:=Coordinate(X2+$8000+Seg.Size) or (Coordinate(Y2+$8000+Seg.Size) shl 16);
    BIO.FileOp(moReplace,0,@Slot)
  until BIO.FileOp(moAdvance,0,@Seg)=0
end;

{ Use a work stack to visit every nested chip type before resuming the
  parent list. A model may refer to a type more than once or in a cycle. }
procedure Run;
type
  TCursor = record Owner,Offset: Integer end;
var Stack: array[0..1024] of TCursor;
    Seen: array[0..2047] of Cardinal;
    I,Depth: Integer;
    Item: TModelNode;
  {$I usrmodel.inc}

  procedure Enter(Id: Integer);
  var K: Integer;
  begin
    K:=Id-1;
    if (K<0) or (K>65535) then StdIO.Fail('invalid chip type');
    if Seen[K shr 5] and (Cardinal(1) shl (K and 31))<>0 then Exit;
    Seen[K shr 5]:=Seen[K shr 5] or (Cardinal(1) shl (K and 31));
    if Depth=High(Stack) then StdIO.Fail('model graph too deep');
    Inc(Depth); Stack[Depth].Owner:=Id; Stack[Depth].Offset:=0;
    I:=0;
    repeat
      Item.No:=I;
      I:=BIO.FileOp(moPads,Id,@Item);
      if Item.Id=0 then Break;
      if Item.Tag=mtExternalPin then MoveChain(Item.Id)
    until False
  end;

begin
  if tskArgs.WordCount=0 then begin BIO.CopyOp(cmStop,1,nil); Exit end;
  BIO.FileOp(moOpen,modelCopy,tskArgs.WordAt(0));
  for I:=0 to High(Seen) do Seen[I]:=0;
  Depth:=-1;
  Enter(Board);
  while Depth>=0 do begin
    Item.No:=Stack[Depth].Offset;
    Stack[Depth].Offset:=BIO.FileOp(moObjects,Stack[Depth].Owner,@Item);
    if Item.Id=0 then Dec(Depth)
    else case Item.Tag of
      mtSignal: MoveChain(Item.Id);
      mtChipType: Enter(Item.Id)
    end
  end;
  BIO.FileOp(moSave,Board,nil)
end;

begin
  Run
end.
