unit UsrBad;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmModel;

{ Repair in the order used by bad.m. A later owner in the All list
  wins a duplicated reverse link. A second walk drops the stale links. }
procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var RootIndex,FreeSignal: Integer;
    Item: TModelNode;
  {$I usrmodel.inc}

  procedure ConnectPins(const Owner: TModelNode; Check: Boolean);
  var Index: Integer; Pin: TModelNode;
  begin
    Index:=0;
    while Next(Owner.Id,Index,Pin) do begin
      if Pin.Tag<>mtPin then Api.FileOp(Api.Context,moUnlink,Owner.Id,@Pin)
      else if Check then begin
        if ((Owner.Tag=mtChip) and (Pin.Chip<>Owner.Id)) or
           ((Owner.Tag=mtSignal) and (Pin.Signal<>Owner.Id)) then
          Api.FileOp(Api.Context,moUnlink,Owner.Id,@Pin)
      end else begin
        if Owner.Tag=mtChip then Pin.Chip:=Owner.Id else Pin.Signal:=Owner.Id;
        Api.FileOp(Api.Context,moConnect,Pin.Id,@Pin)
      end
    end
  end;

  procedure RepairChip(const Chip: TModelNode);
  var Index: Integer;
      Pad,Pin: TModelNode;
      Request: TCopyRequest;
  begin
    if Chip.ChipType=0 then Api.Fail(Api.Context,'missing chip type',nil);
    Index:=0;
    while Next(Chip.ChipType,Index,Pad) do begin
      if Pad.Tag<>mtExternalPin then begin
        Api.FileOp(Api.Context,moUnlink,Chip.ChipType,@Pad);
        Continue
      end;
      Pin.No:=Pad.No;
      if Api.FileOp(Api.Context,moPinAt,Chip.Id,@Pin)=0 then begin
        Request.Source:=@Chip.Name;
        Api.CopyOp(Api.Context,cmDecode,0,@Request);
        Text('create free pin in chip '); Text(Request.Target); Text(#10);
        if FreeSignal=0 then Api.Fail(Api.Context,'missing ..free.. signal',nil);
        Pin.Id:=Api.FileOp(Api.Context,moNewPin,0,nil);
        Pin.Signal:=FreeSignal;
        Pin.No:=Pad.No;
        Api.FileOp(Api.Context,moSetPin,Chip.Id,@Pin);
        Api.FileOp(Api.Context,moTie,Board,@Pin)
      end;
      Pin.No:=Pad.No;
      Pin.Chip:=Chip.Id;
      Api.FileOp(Api.Context,moConnect,Pin.Id,@Pin)
    end
  end;

  procedure RepairPin(const Pin: TModelNode);
  var Current: TModelNode;
  begin
    if Pin.Chip<>0 then begin
      Current.No:=Pin.No;
      if Api.FileOp(Api.Context,moPinAt,Pin.Chip,@Current)=0 then begin
        Api.FileOp(Api.Context,moSetPin,Pin.Chip,@Pin);
        Exit
      end;
      if Current.Id=Pin.Id then Exit
    end;
    if Pin.Signal<>0 then Api.FileOp(Api.Context,moUnlink,Pin.Signal,@Pin);
    Api.FileOp(Api.Context,moUnlink,Board,@Pin)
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
  Api.FileOp(Api.Context,moSave,Board,nil)
end;
end.
