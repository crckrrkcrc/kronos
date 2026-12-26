unit ExRpiGraph;
{$mode objfpc}{$H+}{$B-}
interface
uses ExScreen, ExPmCrs, Framebuffer, GlobalTypes;

type
  TRpiGraph = class
  private
    Display: PFramebufferDevice;
    Window: TWindowHandle;
    Hidden: Boolean;
    Mouse: TPointerDevice;
    Left,Top,X,Y: Integer;
    NextFrame: QWord;
    OldPlanes: array[0..ScreenDepth-1,0..ScreenHeight-1,0..ScreenWidth div 32-1] of LongInt;
    OldPalette: array[0..15] of Cardinal;
    Pixels: array[0..ScreenHeight-1,0..ScreenWidth-1] of Cardinal;
    procedure EnterGraphics;
    procedure Present(const Memory: array of LongInt; Bitmap,Palette: Integer);
  public
    constructor Create;
    destructor Destroy; override;
    function Poll(const Memory: array of LongInt; Bitmap,Palette,CursorBase,Timeout: Integer;
                  out DX,DY,Keys,Key: Integer): Boolean;
  end;

implementation
uses Console, GlobalConst, GlobalConfig, Keyboard, ExRpiMouse, ExTerminal, SysUtils, Math;

constructor TRpiGraph.Create;
begin
  inherited Create;
  Display:=FramebufferDeviceGetDefault;
  if (Display=nil) or (Display^.PhysicalWidth<ScreenWidth) or
     (Display^.PhysicalHeight<ScreenHeight) or (Display^.Depth<>32) then
    raise Exception.Create('Need a 32-bit framebuffer of at least 480x360');
  Left:=(Display^.PhysicalWidth-ScreenWidth) div 2;
  Top:=(Display^.PhysicalHeight-ScreenHeight) div 2;
  X:=ScreenWidth div 2;
  Y:=ScreenHeight div 2;
  Mouse:=TPointerDevice.Create;
  Window:=ConsoleWindowGetDefault(ConsoleDeviceGetDefault);
end;

procedure TRpiGraph.EnterGraphics;
begin
  { Leave the shell visible while the guest initializes its graphics modules. }
  Hidden:=True;
  if ConsoleWindowHide(Window)<>ERROR_SUCCESS then
    raise Exception.Create('Cannot hide terminal');
  UseGraphMouse(Mouse);
  if FramebufferDeviceFillRect(Display,0,0,Display^.PhysicalWidth,Display^.PhysicalHeight,0,0)<>ERROR_SUCCESS then
    raise Exception.Create('Cannot clear framebuffer');
end;

destructor TRpiGraph.Destroy;
begin
  if Mouse<>nil then begin
    DetachMouse(Mouse);
    Mouse.Free;
    if Hidden then begin
      ConsoleWindowShow(Window);
      DiscardKeySuffix;
      KeyboardFlush;
    end;
  end;
  inherited Destroy;
end;

procedure TRpiGraph.Present(const Memory: array of LongInt; Bitmap,Palette: Integer);
const
  PlaneWords=8192;
  RowWords=ScreenWidth div 32;
var
  Planes: array[0..ScreenDepth-1] of Integer;
  Colors: array[0..15] of Cardinal;
  Bits: array[0..ScreenDepth-1] of Cardinal;
  I,J,Row,Col,P,Index,First,Last: Integer;
  RGB: Cardinal;
  Repaint: Boolean;
begin
  if (Bitmap<=0) or (Bitmap>Length(Memory)-10) or (Palette<=0) or
     (Palette>Length(Memory)-48) then raise Exception.Create('Invalid screen descriptor');
  for I:=0 to High(Planes) do begin
    Planes[I]:=Memory[Bitmap+6+I];
    if (Planes[I]<=0) or (Planes[I]>Length(Memory)-PlaneWords) then
      raise Exception.Create('Invalid screen plane');
  end;
  for I:=0 to High(Colors) do begin
    P:=Palette+I*3;
    RGB:=$FF000000 or (Cardinal(EnsureRange(Memory[P],0,3)*85) shl 16)
        or (Cardinal(EnsureRange(Memory[P+1],0,3)*85) shl 8)
        or Cardinal(EnsureRange(Memory[P+2],0,3)*85);
    ColorDefaultToFormat(Display^.Format,RGB,@Colors[I],(Display^.Device.DeviceFlags and FRAMEBUFFER_FLAG_SWAP)<>0);
  end;
  Repaint:=not Hidden or not CompareMem(@OldPalette,@Colors,SizeOf(Colors));
  OldPalette:=Colors;
  First:=ScreenHeight;
  Last:=-1;
  { Kronos stores the visible rows at the end of four 512x512 bit planes.
    Bit zero is the leftmost pixel. The cursor is drawn in guest memory. }
  for Row:=0 to ScreenHeight-1 do begin
    P:=PlaneWords-(ScreenHeight-Row)*16;
    if not Repaint then begin
      I:=0;
      while (I<ScreenDepth) and CompareMem(@OldPlanes[I,Row],@Memory[Planes[I]+P],RowWords*4) do Inc(I);
      if I=ScreenDepth then Continue;
    end;
    First:=Min(First,Row);
    Last:=Row;
    for I:=0 to High(Planes) do
      Move(Memory[Planes[I]+P],OldPlanes[I,Row],RowWords*4);
    for Col:=0 to RowWords-1 do begin
      for I:=0 to High(Planes) do Bits[I]:=Cardinal(OldPlanes[I,Row,Col]);
      for J:=0 to 31 do begin
        Index:=((Bits[0] shr J) and 1) or (((Bits[1] shr J) and 1) shl 1)
           or (((Bits[2] shr J) and 1) shl 2) or (((Bits[3] shr J) and 1) shl 3);
        Pixels[Row,Col*32+J]:=Colors[Index];
      end;
    end;
  end;
  if not Hidden then EnterGraphics;
  if (Last>=First) and (FramebufferDevicePutRect(Display,Left,Top+First,@Pixels[First,0],
      ScreenWidth,Last-First+1,0,0)<>ERROR_SUCCESS) then
    raise Exception.Create('Cannot display graphics');
end;

function ReadKey: Integer;
var Event: TKeyboardData; Count: LongWord;
begin
  Result:=0;
  while KeyboardReadEx(@Event,SizeOf(Event),KEYBOARD_FLAG_NON_BLOCK,Count)=ERROR_SUCCESS do begin
    if (Event.Modifiers and (KEYBOARD_KEYUP or KEYBOARD_DEADKEY))<>0 then Continue;
    case Event.KeyCode of
      KEY_CODE_F12: Exit(-1);
      KEY_CODE_ESCAPE: Exit(27);
      KEY_CODE_RETURN,KEY_CODE_ENTER: Exit(13);
      KEY_CODE_UP_ARROW: Exit(128);
      KEY_CODE_DOWN_ARROW: Exit(129);
      KEY_CODE_RIGHT_ARROW: Exit(130);
      KEY_CODE_LEFT_ARROW: Exit(131);
      KEY_CODE_PAGEUP: Exit(132);
      KEY_CODE_PAGEDN: Exit(133);
      KEY_CODE_HOME: Exit(134);
      KEY_CODE_END: Exit(135);
      KEY_CODE_DELETE: Exit(136);
      KEY_CODE_INSERT: Exit(137);
      KEY_CODE_F1: Exit(138);
    end;
    Result:=Ord(Event.CharCode);
    if Result<>0 then Exit;
  end;
end;

function TRpiGraph.Poll(const Memory: array of LongInt; Bitmap,Palette,CursorBase,Timeout: Integer;
                        out DX,DY,Keys,Key: Integer): Boolean;
var Event: TMouseEvent; Started: QWord;
begin
  Started:=GetTickCount64;
  if Started>=NextFrame then begin
    Present(Memory,Bitmap,Palette);
    NextFrame:=GetTickCount64+25;
  end;
  if (CursorBase>0) and (CursorBase<=Length(Memory)-8) and (Memory[CursorBase+4]<>0) then begin
    X:=EnsureRange(Memory[CursorBase+6],0,ScreenWidth-1);
    Y:=EnsureRange(Memory[CursorBase+7],0,ScreenHeight-1);
  end;
  DX:=0; DY:=0; Keys:=-1;
  repeat
    Key:=ReadKey;
    if Key<0 then Exit(False);
    if Mouse.Pop(Event) or (PumpRpiMouse(Mouse) and Mouse.Pop(Event)) then begin
      DX:=EnsureRange(X+Event.DX,0,ScreenWidth-1)-X;
      DY:=EnsureRange(Y+Event.DY,0,ScreenHeight-1)-Y;
      Inc(X,DX); Inc(Y,DY);
      Keys:=Event.Keys;
      Exit(True);
    end;
    if (Key<>0) or (Timeout<=0) or (GetTickCount64-Started>=QWord(Timeout)) then Exit(True);
    Sleep(1);
  until False;
end;

end.
