unit ExRpiGraph;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLegacyVideo, ExPmWM, ExScreen, ExPmCrs{$ifndef EX_BARE_GUI}, Framebuffer, GlobalTypes{$endif};

type
  TRpiGraph = class
  private
    {$ifndef EX_BARE_GUI}
    Display: PFramebufferDevice;
    Window: TWindowHandle;
    {$endif}
    PhysicalWidth,PhysicalHeight: Integer;
    DirectColor: Boolean;
    Hidden: Boolean;
    Mouse: TPointerDevice;
    Left,Top,X,Y: Integer;
    NextFrame: QWord;
    Width,Height: Integer;
    Desktop: TDesktop;
    LastX,LastY,LastButtons: Integer;
    Frame: array of Cardinal;
    Previous: array of LongInt;
    LastColors: array[0..15] of Cardinal;
    LastCaption: string;
    OldPlanes: array[0..ScreenDepth-1,0..ScreenHeight-1,0..ScreenWidth div 32-1] of LongInt;
    OldPalette: array[0..15] of Cardinal;
    Pixels: array[0..ScreenHeight*ScreenWidth-1] of Cardinal;
    function PixelColor(ARGB: Cardinal): Cardinal; inline;
    procedure FillArea(U,V,W,H: Integer; Ink: Cardinal);
    procedure PutArea(U,V,W,H: Integer; Source: Pointer);
    procedure SetSize(W,H: Integer);
    procedure PutFrame;
    procedure PresentPanel(const Memory: array of LongInt; Bitmap,Palette: Integer);
    function ReadKey: Integer;
    procedure EnterGraphics;
    procedure PresentPlanes(const Memory: array of LongInt; Bitmap,Palette: Integer);
  public
    Quit,Vector,OriginAtZero: Boolean;
    Key,DX,DY,Buttons: Integer;
    constructor Create;
    constructor CreatePanel(W,H: Integer);
    constructor CreateDesktop(D: TDesktop);
    function PanelSize(W,H: Integer): Boolean; inline;
    procedure Draw(const Image: array of Cardinal);
    function DrawIndexed(const Palette: array of Cardinal; const Image: array of Byte): Boolean;
    procedure Caption(const Text: string);
    function Pump(Timeout: Integer): Boolean;
    function Warp(U,V: Integer): Boolean;
    procedure Present;
    function ReadLegacy(Video: TLegacyVideo): Integer;
    procedure ShowTone(Period: Integer);
    destructor Destroy; override;
    function Poll(const Memory: array of LongInt; Bitmap,Palette,CursorBase,Timeout: Integer;
                  out DeltaX,DeltaY,Keys,Code: Integer): Boolean;
  end;

implementation
{$if defined(CPUARM) and (defined(ULTIBO) or defined(EX_RPI_BARE)) and not defined(EX_RPI_THREAD_CONTEXT)}
{$define EX_RPI_TIMER}
{$endif}
uses {$ifdef EX_RPI_TIMER}ExRpiTimer,{$endif} ExFonts, ExValues,
     {$ifdef EX_BARE_GUI}ExBareDisplay, ExRpiDrivers,
     {$else}Console, GlobalConst, GlobalConfig, Keyboard,{$endif}
     ExRpiMouse, ExTerminal, SysUtils, Math;

constructor TRpiGraph.Create;
begin
  inherited Create;
  {$ifdef EX_BARE_GUI}
  PhysicalWidth:=DisplayWidth;
  PhysicalHeight:=DisplayHeight;
  DirectColor:=True;
  {$else}
  Display:=FramebufferDeviceGetDefault;
  if (Display=nil) or (Display^.PhysicalWidth<ScreenWidth) or
     (Display^.PhysicalHeight<ScreenHeight) or (Display^.Depth<>32) then
    raise Exception.Create('Need a 32-bit framebuffer of at least 480x360');
  PhysicalWidth:=Display^.PhysicalWidth;
  PhysicalHeight:=Display^.PhysicalHeight;
  DirectColor:=(Display^.Format=COLOR_FORMAT_DEFAULT) and
               ((Display^.Device.DeviceFlags and FRAMEBUFFER_FLAG_SWAP)=0);
  Window:=ConsoleWindowGetDefault(ConsoleDeviceGetDefault);
  {$endif}
  SetSize(ScreenWidth,ScreenHeight);
  Mouse:=TPointerDevice.Create;
end;

function TRpiGraph.PixelColor(ARGB: Cardinal): Cardinal;
begin
  Result:=ARGB;
  {$ifndef EX_BARE_GUI}
  if not DirectColor then
    ColorDefaultToFormat(Display^.Format,ARGB,@Result,(Display^.Device.DeviceFlags and FRAMEBUFFER_FLAG_SWAP)<>0);
  {$endif}
end;

procedure TRpiGraph.FillArea(U,V,W,H: Integer; Ink: Cardinal);
begin
  {$ifdef EX_BARE_GUI}
  ScreenFill(U,V,W,H,Ink);
  {$else}
  if FramebufferDeviceFillRect(Display,U,V,W,H,Ink,0)<>ERROR_SUCCESS then
    raise Exception.Create('Cannot fill framebuffer');
  {$endif}
end;

procedure TRpiGraph.PutArea(U,V,W,H: Integer; Source: Pointer);
begin
  {$ifdef EX_BARE_GUI}
  ScreenPut(U,V,W,H,Source);
  {$else}
  if FramebufferDevicePutRect(Display,U,V,Source,W,H,0,0)<>ERROR_SUCCESS then
    raise Exception.Create('Cannot draw framebuffer');
  {$endif}
end;

procedure TRpiGraph.SetSize(W,H: Integer);
begin
  if (W<=0) or (H<=0) or (W>PhysicalWidth) or (H>PhysicalHeight) then
    raise Exception.CreateFmt('Need a framebuffer of at least %dx%d',[W,H]);
  Width:=W; Height:=H;
  Left:=(PhysicalWidth-W) div 2;
  Top:=(PhysicalHeight-H) div 2;
  X:=W div 2; Y:=H-1-H div 2;
end;

constructor TRpiGraph.CreatePanel(W,H: Integer);
begin
  Create;
  SetSize(W,H);
end;

function TRpiGraph.PanelSize(W,H: Integer): Boolean;
begin
  Result:=(Width=W) and (Height=H)
end;

constructor TRpiGraph.CreateDesktop(D: TDesktop);
begin
  Create;
  Desktop:=D;
  X:=D.Cursor.X; Y:=D.Cursor.Y;
  D.Cursor.Mouse.Pump:=@Pump;
end;

procedure TRpiGraph.EnterGraphics;
begin
  { Leave the shell visible while the guest initializes its graphics modules. }
  Hidden:=True;
  {$ifdef EX_BARE_GUI}
  ScreenConsole(False);
  {$else}
  if ConsoleWindowHide(Window)<>ERROR_SUCCESS then
    raise Exception.Create('Cannot hide terminal');
  {$endif}
  UseGraphMouse(Mouse);
  {$ifndef EX_BARE_GUI}
  FillArea(0,0,PhysicalWidth,PhysicalHeight,0);
  {$endif}
end;

destructor TRpiGraph.Destroy;
begin
  if Desktop<>nil then Desktop.Cursor.Mouse.Pump:=nil;
  if Mouse<>nil then begin
    DetachMouse(Mouse);
    Mouse.Free;
    if Hidden then begin
      DiscardKeySuffix;
      {$ifdef EX_BARE_GUI}
      FlushPortKeys;
      ScreenConsole(True);
      {$else}
      ConsoleWindowShow(Window);
      KeyboardFlush;
      {$endif}
    end;
  end;
  inherited Destroy;
end;

procedure TRpiGraph.PresentPlanes(const Memory: array of LongInt; Bitmap,Palette: Integer);
const
  PlaneWords=8192;
  RowWords=ScreenWidth div 32;
var
  Planes: array[0..ScreenDepth-1] of Integer;
  Colors: array[0..15] of Cardinal;
  Bits: array[0..ScreenDepth-1] of Cardinal;
  I,J,Row,Col,P,Index,First,Last: Integer;
  RGB: Cardinal;
  {$ifdef EX_RPI_TIMER}Opened: Boolean;{$endif}
  Repaint: Boolean;
begin
  if (Bitmap>0) and (Bitmap<=Length(Memory)-8) and (Memory[Bitmap]<>512) then begin
    PresentPanel(Memory,Bitmap,Palette);
    Exit
  end;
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
    Colors[I]:=PixelColor(RGB);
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
    {$ifdef EX_RPI_TIMER}
    Opened:=False;
    try
      Opened:=EnterCompute;
    {$endif}
      for Col:=0 to RowWords-1 do begin
        for I:=0 to High(Planes) do Bits[I]:=Cardinal(OldPlanes[I,Row,Col]);
        for J:=0 to 31 do begin
          Index:=((Bits[0] shr J) and 1) or (((Bits[1] shr J) and 1) shl 1)
             or (((Bits[2] shr J) and 1) shl 2) or (((Bits[3] shr J) and 1) shl 3);
          Pixels[Row*ScreenWidth+Col*32+J]:=Colors[Index];
        end;
      end;
    {$ifdef EX_RPI_TIMER}
      if Opened then begin
        LeaveCompute;
        Opened:=False
      end;
    finally
      if Opened then LeaveCompute;
    end;
    {$endif}
  end;
  if not Hidden then EnterGraphics;
  if Last>=First then
    PutArea(Left,Top+First,ScreenWidth,Last-First+1,@Pixels[First*ScreenWidth]);
end;

procedure TRpiGraph.PutFrame;
begin
  if not Hidden then EnterGraphics;
  PutArea(Left,Top,Width,Height,@Frame[0]);
end;

procedure TRpiGraph.PresentPanel(const Memory: array of LongInt; Bitmap,Palette: Integer);
const
  Levels: array[0..15] of Cardinal=(15,7,11,3,13,5,9,1,14,6,10,2,12,4,8,0);
  Lab: array[0..3] of Cardinal=($FF101820,$FFE7C480,$FF619B9D,$FFFFFFFF);
var
  Base: array[0..3] of Integer;
  Colors: array[0..15] of Cardinal;
  Bits: array[0..3] of Cardinal;
  I,J,Row,Col,Depth,Stride,Index: Integer;
  RGB: Cardinal;
  {$ifdef EX_RPI_TIMER}Opened: Boolean;{$endif}
begin
  case Memory[Bitmap] of
    480: begin Depth:=4; Stride:=16 end;
    800: begin Depth:=2; Stride:=25 end;
    else raise Exception.Create('Unknown display')
  end;
  if (Bitmap>Length(Memory)-6-Depth) or (Memory[Bitmap+2]<>Stride) then
    raise Exception.Create('Invalid screen stride');
  if (Width<>Memory[Bitmap]) or (Length(Frame)=0) then begin
    if Depth=2 then SetSize(800,300) else SetSize(480,360);
    SetLength(Frame,Width*Height)
  end;
  for I:=0 to Depth-1 do begin
    Base[I]:=Memory[Bitmap+6+I];
    if (Base[I]<=0) or (Base[I]>Length(Memory)-Stride*Height) then
      raise Exception.Create('Invalid panel plane')
  end;
  if (Depth=4) and ((Palette<=0) or (Palette>Length(Memory)-16)) then
    raise Exception.Create('Invalid panel palette');
  for I:=0 to (1 shl Depth)-1 do begin
    if Depth=2 then RGB:=Lab[I]
    else begin
      RGB:=$FF000000;
      for J:=0 to 2 do
        RGB:=RGB or ((Levels[(Memory[Palette+I] shr (4*J)) and 15]*17) shl (16-8*J))
    end;
    Colors[I]:=PixelColor(RGB)
  end;
  Index:=Stride*Height;
  if (Length(Previous)=Depth*Index) and CompareMem(@LastColors,@Colors,(1 shl Depth)*4) then begin
    I:=0;
    while (I<Depth) and CompareMem(@Previous[I*Index],@Memory[Base[I]],Index*4) do Inc(I);
    if I=Depth then Exit
  end;
  SetLength(Previous,Depth*Index);
  Move(Colors,LastColors,(1 shl Depth)*4);
  for I:=0 to Depth-1 do Move(Memory[Base[I]],Previous[I*Index],Index*4);
  {$ifdef EX_RPI_TIMER}
  Opened:=False;
  try
    Opened:=EnterCompute;
  {$endif}
  for Row:=0 to Height-1 do for Col:=0 to Width div 32-1 do begin
    for I:=0 to Depth-1 do Bits[I]:=Cardinal(Memory[Base[I]+Row*Stride+Col]);
    for J:=0 to 31 do begin
      Index:=0;
      for I:=0 to Depth-1 do if Odd(Bits[I] shr J) then Index:=Index or (1 shl I);
      Frame[Row*Width+Col*32+J]:=Colors[Index]
    end
  end;
  {$ifdef EX_RPI_TIMER}
    if Opened then begin
      LeaveCompute;
      Opened:=False
    end;
  finally
    if Opened then LeaveCompute;
  end;
  {$endif}
  PutFrame
end;

function TRpiGraph.ReadKey: Integer;
{$ifdef EX_BARE_GUI}
begin
  if not PortKey(Result,True) then Result:=0;
end;
{$else}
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
      KEY_CODE_BACKSPACE: Exit(8);
      KEY_CODE_TAB: Exit(9);
    end;
    Result:=Ord(Event.CharCode);
    if Result<>0 then Exit;
  end;
end;
{$endif}

procedure TRpiGraph.ShowTone(Period: Integer);
var Bar: Integer; Ink: Cardinal;
begin
  { QEMU's raspi1ap has no audio device. A light bar shows the last key. }
  if not Hidden or (Top<6) then Exit;
  Bar:=EnsureRange(1000000 div Max(1,Period),1,Width);
  Ink:=PixelColor($FF66DDBB);
  FillArea(Left,Top-6,Width,4,0);
  FillArea(Left,Top-6,Bar,4,Ink)
end;

function ReadPointer(Device: TPointerDevice): Boolean;
begin
  {$ifdef EX_BARE_GUI}
  { ReadKey has already polled both HID endpoints in this iteration. }
  Result:=ExBareDisplay.PumpRpiMouse(Device,False);
  {$else}
  Result:=PumpRpiMouse(Device);
  {$endif}
end;

procedure WaitInput(Milliseconds: Integer);
begin
  {$ifdef EX_BARE_GUI}
  if WaitForRpiTick then Exit;
  {$endif}
  Sleep(Milliseconds);
end;

function TRpiGraph.ReadLegacy(Video: TLegacyVideo): Integer;
const Lab: array[0..3] of Cardinal=($FF101820,$FFE7C480,$FF619B9D,$FFFFFFFF);
var Colors: array[0..3] of Cardinal;
    I,J,R,U,V: Integer; Font: ICell; F: TFontCell; Ch: AnsiChar;
begin
  SetSize(800,300);
  SetLength(Frame,Width*Height);
  for I:=0 to 3 do
    Colors[I]:=PixelColor(Lab[I]);
  for V:=0 to 251 do for U:=0 to Width-1 do
    Frame[(Height-1-V)*Width+U]:=Colors[Video.Pixel(U,V)];
  FillDWord(Frame[0],48*Width,Colors[0]);
  Font:=DefaultFont; F:=FontOf(Font);
  for R:=0 to 3 do begin
    U:=0;
    for Ch in Video.Rows[R] do begin
      if U+F.W>Width then Break;
      for J:=0 to Min(11,F.H-1) do for I:=0 to F.W-1 do
        if F.Ink(Ord(Ch),I,J) then Frame[(R*12+Min(11,F.H-1)-J)*Width+U+I]:=Colors[3];
      Inc(U,F.Advance(Ord(Ch)))
    end
  end;
  PutFrame;
  repeat
    Result:=ReadKey;
    if Result=0 then WaitInput(5)
  until Result<>0;
  if Vector then case Result of
    27: Result:=10;
    Ord('='): Result:=Ord('+')
  end
end;

procedure TRpiGraph.Draw(const Image: array of Cardinal);
var I: Integer;
begin
  if Length(Image)<>Width*Height then raise Exception.Create('Invalid panel image');
  SetLength(Frame,Length(Image));
  if DirectColor then
    Move(Image[0],Frame[0],Length(Image)*SizeOf(Cardinal))
  else for I:=0 to High(Frame) do
    Frame[I]:=PixelColor(Image[I]);
  PutFrame
end;

function TRpiGraph.DrawIndexed(const Palette: array of Cardinal; const Image: array of Byte): Boolean;
var Colors: array[0..15] of Cardinal;
    I,Index: Integer;
begin
  if (Length(Palette)<>Length(Colors)) or (Length(Image)<>Width*Height) then Exit(False);
  for I:=0 to High(Colors) do Colors[I]:=PixelColor(Palette[I]);
  SetLength(Frame,Length(Image));
  for I:=0 to High(Image) do begin
    Index:=Image[I];
    if Index>High(Colors) then Exit(False);
    Frame[I]:=Colors[Index]
  end;
  PutFrame;
  Result:=True
end;

procedure TRpiGraph.Caption(const Text: string);
var I,J,U: Integer; Font: ICell; F: TFontCell; Ch: AnsiChar; Ink: Cardinal;
begin
  if (Top<18) or (Text=LastCaption) then Exit;
  LastCaption:=Text;
  Font:=DefaultFont; F:=FontOf(Font);
  if F.H>Top then Exit;
  FillArea(Left,Top-F.H-2,Width,F.H,0);
  Ink:=PixelColor($FFFFFFFF);
  U:=0;
  for Ch in Text do begin
    if U+F.W>Width then Break;
    for J:=0 to F.H-1 do for I:=0 to F.W-1 do
      if F.Ink(Ord(Ch),I,J) then
        FillArea(Left+U+I,Top-3-J,1,1,Ink);
    Inc(U,F.Advance(Ord(Ch)))
  end
end;

procedure TRpiGraph.Present;
var Colors: array[0..15] of Cardinal;
    I: Integer; C: ICell; RGB: Cardinal;
  function Level(const Field: string): Cardinal;
  begin Result:=EnsureRange(C.V.Field(Field).V.N,0,3)*85 end;

  procedure PaintRect(X0,Y0,X1,Y1: Integer);
  var Planes: array[0..3] of Cardinal;
      U,V,J,K,P,Index,Dest,W,H: Integer;
  begin
    X0:=Max(0,X0); Y0:=Max(0,Y0);
    X1:=Min(ScreenWidth,X1); Y1:=Min(ScreenHeight,Y1);
    W:=X1-X0; H:=Y1-Y0;
    if (W<=0) or (H<=0) then Exit;
    Dest:=0;
    for V:=Y0 to Y1-1 do
      for U:=X0 div 32 to (X1-1) div 32 do begin
        Index:=(Desktop.Display.H-ScreenHeight+V)*Desktop.Display.Stride+U;
        for P:=0 to 3 do Planes[P]:=Cardinal(Desktop.Display.Planes[P].V.Item(Index).V.N);
        for J:=Max(0,X0-U*32) to Min(31,X1-1-U*32) do begin
          K:=0;
          for P:=0 to 3 do if Odd(Planes[P] shr J) then K:=K or (1 shl P);
          Pixels[Dest]:=Colors[K];
          Inc(Dest)
        end
      end;
    PutArea(Left+X0,Top+Y0,W,H,@Pixels[0])
  end;

  procedure PaintArrow(CX,CY: Integer);
  begin
    { Cursor_arrow is 15x15 with hotspot (1,14) in bottom-up coordinates. }
    PaintRect(CX-1,ScreenHeight-1-CY,CX+14,ScreenHeight-1-CY+15)
  end;
begin
  X:=Desktop.Cursor.X; Y:=Desktop.Cursor.Y;
  for I:=0 to 15 do begin
    C:=Desktop.Palette.V.Item(I);
    RGB:=$FF000000 or (Level('r') shl 16) or (Level('g') shl 8) or Level('b');
    Colors[I]:=PixelColor(RGB)
  end;
  if not Hidden or (Buttons<>LastButtons) then begin
    if not Hidden then EnterGraphics;
    PaintRect(0,0,ScreenWidth,ScreenHeight)
  end else if (X<>LastX) or (Y<>LastY) then begin
    PaintArrow(LastX,LastY);
    PaintArrow(X,Y)
  end;
  LastX:=X; LastY:=Y; LastButtons:=Buttons
end;

function TRpiGraph.Warp(U,V: Integer): Boolean;
begin
  Result:=(Cardinal(U)<Cardinal(Width)) and (Cardinal(V)<Cardinal(Height));
  if Result then begin X:=U; Y:=V end
end;

function TRpiGraph.Pump(Timeout: Integer): Boolean;
var Event: TMouseEvent; Started: QWord;
begin
  Started:=GetTickCount64;
  Result:=False; DX:=0; DY:=0;
  repeat
    Key:=ReadKey;
    if (Key<0) or ((Desktop<>nil) and (Key=27)) then Quit:=True;
    if Quit or (Key<>0) then Exit;
    if Mouse.Pop(Event) or (ReadPointer(Mouse) and Mouse.Pop(Event)) then begin
      if Desktop<>nil then begin X:=Desktop.Cursor.X; Y:=Desktop.Cursor.Y end;
      DX:=EnsureRange(X+Event.DX,0,Width-1)-X;
      DY:=EnsureRange(Y+Event.DY,0,Height-1)-Y;
      Inc(X,DX); Inc(Y,DY);
      Buttons:=Event.Keys;
      if Desktop<>nil then Desktop.Cursor.Mouse.Push(DX,DY,Buttons);
      Exit(True)
    end;
    if (Timeout<=0) or (GetTickCount64-Started>=QWord(Timeout)) then Exit;
    WaitInput(1)
  until False
end;

function TRpiGraph.Poll(const Memory: array of LongInt; Bitmap,Palette,CursorBase,Timeout: Integer;
                        out DeltaX,DeltaY,Keys,Code: Integer): Boolean;
var Event: TMouseEvent; Started: QWord;
begin
  Started:=GetTickCount64;
  if Started>=NextFrame then begin
    PresentPlanes(Memory,Bitmap,Palette);
    NextFrame:=GetTickCount64+25;
  end;
  if (CursorBase>0) and (CursorBase<=Length(Memory)-8) and (Memory[CursorBase+4]<>0) then begin
    X:=EnsureRange(Memory[CursorBase+6],0,Width-1);
    Y:=EnsureRange(Memory[CursorBase+7],0,Height-1);
  end;
  DeltaX:=0; DeltaY:=0; Keys:=-1;
  repeat
    Code:=ReadKey;
    if Code<0 then Exit(False);
    if Mouse.Pop(Event) or (ReadPointer(Mouse) and Mouse.Pop(Event)) then begin
      if OriginAtZero then begin
        X:=0; Y:=Height-1;
        Inc(Event.DX,Width div 2); Dec(Event.DY,Height-1-Height div 2);
        OriginAtZero:=False
      end;
      DeltaX:=EnsureRange(X+Event.DX,0,Width-1)-X;
      DeltaY:=EnsureRange(Y+Event.DY,0,Height-1)-Y;
      Inc(X,DeltaX); Inc(Y,DeltaY);
      Keys:=Event.Keys;
      Exit(True);
    end;
    if (Code<>0) or (Timeout<=0) or (GetTickCount64-Started>=QWord(Timeout)) then Exit(True);
    WaitInput(1);
  until False;
end;

end.
