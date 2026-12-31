program UsrVS;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmModel, StdIO, tskArgs, tskEnv, BIO;

{ cds/VisModel. The installed version prints the physical placement of a
  chip. A pin has only five words, with no trailing object name. }
procedure Run;
var Root,Item: TModelNode;
    Index,Column: Integer;
    Path: TModelName;
    Request: TCopyRequest;
  {$define ModelEditor}
  {$I usrmodel.inc}

  procedure Number(Value,Width: Integer);
  var Buf: array[0..11] of AnsiChar;
      N,Q: Cardinal;
      I: Integer;
  begin
    if Value<0 then N:=Cardinal(0)-Cardinal(Value) else N:=Value;
    I:=Length(Buf);
    repeat
      Q:=N div 10;
      Dec(I); Buf[I]:=Chr(48+N-Q*10);
      N:=Q
    until N=0;
    if Value<0 then begin Dec(I); Buf[I]:='-' end;
    Dec(Width,Length(Buf)-I);
    if Width>0 then StdIO.WriteString('    ',Width);
    StdIO.WriteString(@Buf[I],Length(Buf)-I)
  end;

  procedure LabelOf(Id: Integer; Width: Integer);
  var Ref: TModelNode;
      N: Integer;
  begin
    if Id=0 then begin Text(' +++++++++++++ '); Exit end;
    BIO.FileOp(moFetch,Id,@Ref);
    PrintName(Ref.Name);
    N:=0;
    while Ref.Name[N]<>#0 do Inc(N);
    if Width>N then StdIO.WriteString('               ',Width-N)
  end;

  procedure ShowPin(const Pin: TModelNode; OwnerTag: Integer);
  begin
    if Column=4 then begin Text(#10); Column:=0 end;
    Number(LongInt(Cardinal(Pin.No)+1),3); Text(' ');
    case OwnerTag of
      mtSignal: LabelOf(Pin.Chip,15);
      mtChip: LabelOf(Pin.Signal,15);
      mtChipType: LabelOf(Pin.ChipType,15)
    end;
    Inc(Column)
  end;

  procedure Pins(const Owner: TModelNode);
  var Pin: TModelNode;
      I: Integer;
  begin
    I:=0; Column:=0;
    repeat
      Pin.No:=I;
      if Owner.Tag=mtChipType then I:=BIO.FileOp(moPads,Owner.Id,@Pin)
      else I:=BIO.FileOp(moNext,Owner.Id,@Pin);
      if Pin.Id=0 then Break;
      ShowPin(Pin,Owner.Tag)
    until False;
    if Column>0 then Text(#10)
  end;

  procedure Show(const Node: TModelNode);
  begin
    case Node.Tag of
      mtExternalPin: ShowPin(Node,mtChipType);
      mtSignal: begin Text('Signal '); PrintName(Node.Name); Text(#10); Pins(Node) end;
      mtPin: begin Text('Pin '); Number(Node.No,3); Text(' '); LabelOf(Node.Chip,15); Text(#10) end;
      mtChip: begin
        Text('Chip '); PrintName(Node.Name);
        if Node.ChipType<>0 then begin Text(', type '); LabelOf(Node.ChipType,0) end;
        Text(#10'    x='); Number(Node.X,0); Text(' y='); Number(Node.Y,0);
        Text(' r='); Number(Node.R,0); Text(#10);
        Pins(Node)
      end;
      mtChipType: begin Text('Chip type '); PrintName(Node.Name); Text(#10); Pins(Node) end;
      mtPicture: begin PrintName(Node.Name); Text(#10) end
    end
  end;

begin
  if tskArgs.WordCount=0 then begin
    ReadLine('File name: ',@Path,16);
    if Path[0]=#0 then Exit;
    Request.Source:=@Path;
    BIO.CopyOp(cmDecode,0,@Request);
    BIO.FileOp(moOpen,modelView,Request.Target)
  end else BIO.FileOp(moOpen,modelView,tskArgs.WordAt(0));
  BIO.FileOp(moFetch,Board,@Root);
  Column:=0; Show(Root);
  Index:=0;
  while Next(Board,Index,Item) do Show(Item)
end;

begin
  Run
end.
