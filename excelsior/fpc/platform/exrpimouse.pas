unit ExRpiMouse;
{$mode objfpc}{$H+}{$B-}
interface
uses ExPmCrs;

procedure InitMouse;
procedure UseGraphMouse(Device: TPointerDevice);
procedure DetachMouse(Device: TPointerDevice);
procedure PollMouse;
function PumpRpiMouse(Device: TPointerDevice): Boolean;

implementation
{$ifdef EX_BARE_GUI}
uses ExBareDisplay;

procedure InitMouse;
begin
  InitDisplay;
end;

procedure UseGraphMouse(Device: TPointerDevice);
begin
  ExBareDisplay.UseGraphMouse(Device);
end;

procedure DetachMouse(Device: TPointerDevice);
begin
  ExBareDisplay.DetachMouse(Device);
end;

procedure PollMouse;
begin
  ExBareDisplay.PollMouse;
end;

function PumpRpiMouse(Device: TPointerDevice): Boolean;
begin
  Result:=ExBareDisplay.PumpRpiMouse(Device);
end;
{$else}
uses Mouse, Framebuffer, GlobalConst, Math;

var
  Active: TPointerDevice;
  GraphMouse: TPointerDevice;
  Display: PFramebufferDevice;
  X,Y,Keys: Integer;


procedure SetArrow(Buttons: Integer);
var
  Arrow: array[0..CURSOR_ARROW_DEFAULT_HEIGHT-1,0..CURSOR_ARROW_DEFAULT_WIDTH-1] of LongWord;
  Row,Col: Integer;
begin
  Arrow:=CURSOR_ARROW_DEFAULT;
  if Buttons<>0 then
    for Row:=Low(Arrow) to High(Arrow) do
      for Col:=Low(Arrow[Row]) to High(Arrow[Row]) do
        if Arrow[Row,Col]=COLOR_WHITE then Arrow[Row,Col]:=COLOR_YELLOW;
  FramebufferDeviceSetCursor(Display,CURSOR_ARROW_DEFAULT_WIDTH,CURSOR_ARROW_DEFAULT_HEIGHT,
                             0,0,@Arrow,SizeOf(Arrow));
end;

procedure InitMouse;
begin
  Display:=FramebufferDeviceGetDefault;
  if Display=nil then Exit;
  X:=Display^.PhysicalWidth div 2;
  Y:=Display^.PhysicalHeight div 2;
  SetArrow(0);
  FramebufferDeviceUpdateCursor(Display,True,X,Y,False);
end;

procedure UseGraphMouse(Device: TPointerDevice);
begin
  if Display=nil then Exit;
  GraphMouse:=Device;
  FramebufferDeviceUpdateCursor(Display,False,X,Y,False);
end;

function PumpRpiMouse(Device: TPointerDevice): Boolean;
var
  Packets: array[0..15] of TMouseData;
  Count,I: LongWord;
  NewKeys: Integer;
begin
  if GraphMouse<>nil then Device:=GraphMouse else Active:=Device;
  Result:=False;
  if Display=nil then Exit;
  Count:=0;
  if MouseReadEx(@Packets,SizeOf(Packets),MOUSE_FLAG_NON_BLOCK,Count)<>ERROR_SUCCESS then Exit;
  if Count=0 then Exit;
  Result:=True;
  for I:=0 to Count-1 do
    with Packets[I] do begin
      X:=EnsureRange(X+OffsetX,0,Integer(Display^.PhysicalWidth)-1);
      Y:=EnsureRange(Y+OffsetY,0,Integer(Display^.PhysicalHeight)-1);
      { Excelsior uses positive Y upwards and left, middle, right in bits 0..2. }
      NewKeys:=(Buttons and MOUSE_LEFT_BUTTON) or ((Buttons and MOUSE_RIGHT_BUTTON) shl 1)
               or ((Buttons and MOUSE_MIDDLE_BUTTON) shr 1);
      if (GraphMouse=nil) and (NewKeys<>Keys) then SetArrow(NewKeys);
      Keys:=NewKeys;
      if Device<>nil then Device.Push(OffsetX,-Integer(OffsetY),Keys);
    end;
  if GraphMouse=nil then FramebufferDeviceUpdateCursor(Display,True,X,Y,False);
end;

procedure DetachMouse(Device: TPointerDevice);
begin
  if Active=Device then Active:=nil;
  if (GraphMouse<>nil) and (GraphMouse=Device) then begin
    GraphMouse:=nil;
    SetArrow(Keys);
    FramebufferDeviceUpdateCursor(Display,True,X,Y,False);
  end;
end;

procedure PollMouse;
begin
  PumpRpiMouse(Active);
end;
{$endif}

end.
