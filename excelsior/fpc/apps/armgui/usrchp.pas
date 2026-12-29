unit UsrChp;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmModel;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Chip: TModelNode;
    Action: Integer;
  {$define ModelEditor}
  {$I usrmodel.inc}

  procedure Number(Value: LongInt);
  begin
    if Value<0 then begin
      Text('-');
      Api.WriteNumber(Api.Context,Cardinal(0)-Cardinal(Value))
    end else Api.WriteNumber(Api.Context,Value)
  end;

  function Coordinate(Prompt: PAnsiChar): LongInt;
  var Line: array[0..79] of AnsiChar;
      I,Base,Digit: Integer;
      N,Limit: Cardinal;
      Negative: Boolean;
  begin
    ReadLine(Prompt,@Line,SizeOf(Line));
    I:=0;
    while (Line[I]=#9) or (Line[I]=' ') do Inc(I);
    Negative:=Line[I]='-';
    if Negative or (Line[I]='+') then Inc(I);
    Base:=10;
    case Line[I] of
      '$': begin Base:=16; Inc(I) end;
      '&': begin Base:=8; Inc(I) end;
      '%': begin Base:=2; Inc(I) end
    end;
    Limit:=Cardinal(High(LongInt))+Ord(Negative);
    N:=0;
    repeat
      case Line[I] of
        '0'..'9': Digit:=Ord(Line[I])-48;
        'a'..'f': Digit:=Ord(Line[I])-87;
        'A'..'F': Digit:=Ord(Line[I])-55;
      else Digit:=Base end;
      if (Digit>=Base) or ((Base=10) and (N>214748364)) or
         ((Base=16) and (N>134217728)) or ((Base=8) and (N>268435456)) or
         ((Base=2) and (N>1073741824)) then
        Api.Fail(Api.Context,'invalid coordinate',nil);
      N:=N*Cardinal(Base);
      if (N>Limit) or (Cardinal(Digit)>Limit-N) then Api.Fail(Api.Context,'invalid coordinate',nil);
      Inc(N,Digit);
      Inc(I)
    until Line[I] in [#0,#9,' '];
    while Line[I] in [#9,' '] do Inc(I);
    if Line[I]<>#0 then Api.Fail(Api.Context,'invalid coordinate',nil);
    if Negative then Result:=LongInt(Cardinal(0)-N) else Result:=LongInt(N)
  end;

  procedure Pads(Insert: Boolean);
  var I: Integer;
      Pin,Place: TModelNode;
      Track: TModelSegment;
      More: Boolean;
  begin
    I:=0;
    while Next(Chip.Id,I,Pin) do begin
      Api.FileOp(Api.Context,moLocation,Pin.Id,@Place);
      if Pin.Signal=0 then Continue;
      More:=Api.FileOp(Api.Context,moStart,Pin.Signal,@Track)<>0;
      if Insert then begin
        Track.X1:=Place.X; Track.X2:=Place.X;
        Track.Y1:=Place.Y; Track.Y2:=Place.Y;
        Track.Size:=26; Track.ViasSize:=1; Track.Fixed:=1; Track.Layer:=3;
        Api.FileOp(Api.Context,moAppend,0,@Track)
      end else while More do begin
        if (Track.X1=Place.X) and (Track.X2=Place.X) and
           (Track.Y1=Place.Y) and (Track.Y2=Place.Y) then
          Api.FileOp(Api.Context,moRemove,0,nil);
        More:=Api.FileOp(Api.Context,moAdvance,0,@Track)<>0
      end
    end
  end;

  procedure Position(MovePads: Boolean);
  var X,Y,R: Integer;
  begin
    X:=Coordinate('X=');
    Y:=Coordinate('Y=');
    R:=Coordinate('R=');
    Text('Переместить в '); Number(X); Text(' '); Number(Y); Text(' '); Number(R); Text('?');
    if Key='y' then begin
      if MovePads then Pads(False);
      Chip.X:=X; Chip.Y:=Y; Chip.R:=R;
      Api.FileOp(Api.Context,moPosition,Chip.Id,@Chip);
      if MovePads then Pads(True)
    end;
    Text(#10)
  end;

  procedure Kill;
  var I: Integer;
      Pin: TModelNode;
  begin
    Pads(False);
    I:=0;
    while Next(Chip.Id,I,Pin) do begin
      if Pin.Signal<>0 then Api.FileOp(Api.Context,moUnlink,Pin.Signal,@Pin);
      Api.FileOp(Api.Context,moUnlink,Board,@Pin)
    end;
    Api.FileOp(Api.Context,moUnlink,Board,@Chip)
  end;

begin
  if not OpenBoard(' MODEL  Edit components in MODEL.mdl. Commands: move position delete insert kill bye.'#10,True) then Exit;
  while SelectObject('Имя компонента: ','Нет компонента ',mtChip,Chip) do
    repeat
      Text('Компонент '); PrintName(Chip.Name);
      Text(#10'Координаты: '); Number(Chip.X); Text(' '); Number(Chip.Y);
      Text('; ориентация: '); Number(Chip.R); Text('.'#10);
      Action:=Command('move','delete','insert','position','bye','kill');
      case Action of
        0: Position(True);
        1: Pads(False);
        2: Pads(True);
        3: Position(False);
        4: Break;
        5: begin Kill; Break end;
      else Text('Непонятная команда.'#10) end
    until False;
  Api.FileOp(Api.Context,moSave,Board,nil)
end;
end.
