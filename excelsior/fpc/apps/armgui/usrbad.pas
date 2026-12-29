program UsrBad;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmModel, StdIO, tskArgs, tskEnv, BIO;

{ Repair in the order used by bad.m. A later owner in the All list
  wins a duplicated reverse link. A second walk drops the stale links. }
procedure Run;
var RootIndex,FreeSignal: Integer;
    Item: TModelNode;
  {$I usrmodel.inc}

  procedure ConnectPins(const Owner: TModelNode; Check: Boolean);
  var Index: Integer; Pin: TModelNode;
  begin
    Index:=0;
    while Next(Owner.Id,Index,Pin) do begin
      if Pin.Tag<>mtPin then BIO.FileOp(moUnlink,Owner.Id,@Pin)
      else if Check then begin
        if ((Owner.Tag=mtChip) and (Pin.Chip<>Owner.Id)) or
           ((Owner.Tag=mtSignal) and (Pin.Signal<>Owner.Id)) then
          BIO.FileOp(moUnlink,Owner.Id,@Pin)
      end else begin
        if Owner.Tag=mtChip then Pin.Chip:=Owner.Id else Pin.Signal:=Owner.Id;
        BIO.FileOp(moConnect,Pin.Id,@Pin)
      end
    end
  end;

  procedure RepairChip(const Chip: TModelNode);
  var Index: Integer;
      Pad,Pin: TModelNode;
      Request: TCopyRequest;
  begin
    if Chip.ChipType=0 then StdIO.Fail('missing chip type',nil);
    Index:=0;
    while Next(Chip.ChipType,Index,Pad) do begin
      if Pad.Tag<>mtExternalPin then begin
        BIO.FileOp(moUnlink,Chip.ChipType,@Pad);
        Continue
      end;
      Pin.No:=Pad.No;
      if BIO.FileOp(moPinAt,Chip.Id,@Pin)=0 then begin
        Request.Source:=@Chip.Name;
        BIO.CopyOp(cmDecode,0,@Request);
        Text('create free pin in chip '); Text(Request.Target); Text(#10);
        if FreeSignal=0 then StdIO.Fail('missing ..free.. signal',nil);
        Pin.Id:=BIO.FileOp(moNewPin,0,nil);
        Pin.Signal:=FreeSignal;
        Pin.No:=Pad.No;
        BIO.FileOp(moSetPin,Chip.Id,@Pin);
        BIO.FileOp(moTie,Board,@Pin)
      end;
      Pin.No:=Pad.No;
      Pin.Chip:=Chip.Id;
      BIO.FileOp(moConnect,Pin.Id,@Pin)
    end
  end;

  procedure RepairPin(const Pin: TModelNode);
  var Current: TModelNode;
  begin
    if Pin.Chip<>0 then begin
      Current.No:=Pin.No;
      if BIO.FileOp(moPinAt,Pin.Chip,@Current)=0 then begin
        BIO.FileOp(moSetPin,Pin.Chip,@Pin);
        Exit
      end;
      if Current.Id=Pin.Id then Exit
    end;
    if Pin.Signal<>0 then BIO.FileOp(moUnlink,Pin.Signal,@Pin);
    BIO.FileOp(moUnlink,Board,@Pin)
  end;

begin
  if not OpenBoard(' MODEL  Repair pin connections and rewrite MODEL.mdl.'#10,False) then Exit;
  FreeSignal:=0;
  RootIndex:=0;
  while Next(Board,RootIndex,Item) do begin
    if Item.Tag in [mtSignal,mtChip] then ConnectPins(Item,False);
    if (Item.Tag=mtSignal) and Equal(@Item.Name,'..free..') then FreeSignal:=Item.Id
  end;
  RootIndex:=0;
  while Next(Board,RootIndex,Item) do
    if Item.Tag in [mtSignal,mtChip] then ConnectPins(Item,True);
  RootIndex:=0;
  while Next(Board,RootIndex,Item) do
    if Item.Tag=mtChip then RepairChip(Item);
  RootIndex:=0;
  while Next(Board,RootIndex,Item) do
    if Item.Tag=mtPin then RepairPin(Item);
  BIO.FileOp(moSave,Board,nil)
end;

begin
  Run
end.
