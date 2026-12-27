unit ExBareDisplay;
{$mode objfpc}{$H+}{$B-}
interface
uses ExPmCrs;

const
  { ARGB32 palette shared with the ANSI terminal. }
  COLOR_BLACK = $FF000000;
  COLOR_RED = $FFFF0000;
  COLOR_GREEN = $FF00FF00;
  COLOR_YELLOW = $FFFFFF00;
  COLOR_BLUE = $FF0000FF;
  COLOR_MAGENTA = $FFFF00FF;
  COLOR_CYAN = $FF00FFFF;
  COLOR_WHITE = $FFFFFFFF;
  COLOR_DARKGRAY = $FF595959;

  DisplayWidth = 800;
  DisplayHeight = 600;
  Margin = 4;
  CellWidth = 8;
  CellHeight = 16;
  Cols = (DisplayWidth-2*Margin) div CellWidth;
  Rows = (DisplayHeight-2*Margin) div CellHeight;

procedure InitDisplay;
{ Coordinates are in pixels from the top left. The source contains ARGB32
  pixels and Stride is the distance between row starts in pixels. }
procedure FillRect(X,Y,W,H: Integer; Ink: Cardinal);
procedure PutRect(X,Y,W,H: Integer; Source: Pointer; Stride: Integer);
procedure ShowConsole(Visible: Boolean);
procedure DrawCaret(Col,Row: Integer; Visible: Boolean; Ink: Cardinal);
procedure DrawCell(Col,Row: Integer; Code: Byte; Ink,Paper: Cardinal);
procedure MoveCells(X,Y,W,H,DX,DY: Integer);
procedure DrawPointer;
procedure ErasePointer;
procedure UseGraphMouse(Device: TPointerDevice);
procedure DetachMouse(Device: TPointerDevice);
procedure PollMouse;
function PumpRpiMouse(Device: TPointerDevice; Poll: Boolean = True): Boolean;

implementation
uses ExBCM2835, SysUtils, Math, ExFonts, ExValues, ExBareUSB;

type
  TMessage = array[0..35] of LongWord;
  TPixelRow = array[0..DisplayWidth-1] of Cardinal;
  PPixelRow = ^TPixelRow;

var
  Framebuffer: PByte;
  Storage: array[0..SizeOf(TMessage)+14] of Byte;
  Pitch: LongWord;
  Glyph: array[0..255,0..CellHeight-1] of Byte;
  Hidden: Boolean;
  CaretVisible: Boolean;
  CaretX,CaretY: Integer;
  CaretInk: Cardinal;
  ConsoleImage: array[0..DisplayHeight-1] of TPixelRow;
  PointerX,PointerY,Buttons: Integer;
  Active,GraphMouse: TPointerDevice;

procedure Barrier; assembler; nostackframe;
asm
  mov r0,#0
  mcr p15,#0,r0,cr7,cr10,#5
end;

procedure DrawCaret(Col,Row: Integer; Visible: Boolean; Ink: Cardinal);
var X,Y: Integer;
begin
  X:=Margin+(Col-1)*CellWidth;
  Y:=Margin+Row*CellHeight-1;
  CaretVisible:=Visible;
  CaretX:=X;
  CaretY:=Y;
  CaretInk:=Ink;
  if Hidden then Exit;
  if Visible then FillRect(X,Y,CellWidth,1,Ink)
  else PutRect(X,Y,CellWidth,1,@ConsoleImage[Y,X],DisplayWidth)
end;

function ConfigureScreen: Boolean;
const
  Inbox: PBCM2835MailboxRegisters = Pointer(BCM2835_MAILBOX0_REGS_BASE);
  Outbox: PBCM2835MailboxRegisters = Pointer(BCM2835_MAILBOX1_REGS_BASE);
  { Property channel: set geometry, select little-endian BGR (ARGB32),
    allocate a page-aligned buffer and return its actual row stride. }
  Request: TMessage = (SizeOf(TMessage),0,
    BCM2835_MBOX_TAG_SET_PHYSICAL_W_H,8,8,DisplayWidth,DisplayHeight,
    BCM2835_MBOX_TAG_SET_VIRTUAL_W_H,8,8,DisplayWidth,DisplayHeight,
    BCM2835_MBOX_TAG_SET_DEPTH,4,4,32,
    BCM2835_MBOX_TAG_SET_PIXEL_ORDER,4,4,BCM2835_MBOX_PIXEL_ORDER_BGR,
    BCM2835_MBOX_TAG_ALLOCATE_BUFFER,8,4,4096,0,
    BCM2835_MBOX_TAG_GET_PITCH,4,0,0,
    BCM2835_MBOX_TAG_GET_VC_MEMORY,8,0,0,0,0,0);
var
  Msg: ^TMessage;
  Address,Data,Answer,Base,Bytes: LongWord;
  Started: QWord;
  function Response(Index: Integer; Size: LongWord): Boolean;
  begin
    Result:=(Msg^[Index]=Request[Index]) and
      (Msg^[Index+2]=(BCM2835_MBOX_TAG_RESPONSE_CODE or Size));
  end;
begin
  Result:=False;
  Msg:=Pointer((PtrUInt(@Storage)+15) and not PtrUInt(15));
  Msg^:=Request;
  Data:=PtrUInt(Msg) or BCM2835_MAILBOX0_CHANNEL_PROPERTYTAGS_ARMVC;
  Started:=GetTickCount64;
  while (Outbox^.Status and BCM2835_MAILBOX_STATUS_FULL)<>0 do
    if GetTickCount64-Started>=500 then Exit;
  Barrier;
  Outbox^.Data:=Data;
  while True do begin
    if GetTickCount64-Started>=500 then Exit;
    if (Inbox^.Status and BCM2835_MAILBOX_STATUS_EMPTY)<>0 then Continue;
    Answer:=Inbox^.Data;
    if Answer=Data then Break;
  end;
  Barrier;
  if (Msg^[0]<>SizeOf(TMessage)) or (Msg^[1]<>BCM2835_MBOX_RESPONSE_CODE_SUCCESS) or
     not Response(2,8) or not Response(7,8) or not Response(12,4) or
     not Response(16,4) or not Response(20,8) or not Response(25,4) or
     not Response(29,8) or
     (Msg^[5]<>DisplayWidth) or (Msg^[6]<>DisplayHeight) or
     (Msg^[10]<>DisplayWidth) or (Msg^[11]<>DisplayHeight) or
     (Msg^[15]<>32) or (Msg^[19]<>BCM2835_MBOX_PIXEL_ORDER_BGR) then Exit;
  Address:=Msg^[23] and $3FFFFFFF;
  Bytes:=Msg^[24];
  Pitch:=Msg^[28];
  Base:=Msg^[32] and $3FFFFFFF;
  if (Base<$0C000000) or (Base>=BCM2835_PERIPHERALS_BASE) or
     (Msg^[33]>BCM2835_PERIPHERALS_BASE-Base) or (Address<Base) or
     (Address-Base>=Msg^[33]) or (Address mod 4<>0) or
     (Bytes>Msg^[33]-(Address-Base)) or (Pitch<DisplayWidth*4) or
     (Pitch mod 4<>0) or (Pitch>Bytes div DisplayHeight) then Exit;
  Framebuffer:=Pointer(Address);
  Result:=True;
end;

function Pixel(X,Y: Integer): PCardinal; inline;
begin
  Result:=PCardinal(Framebuffer+Y*Pitch)+X;
end;

procedure CheckRect(X,Y,W,H: Integer);
begin
  if (Framebuffer=nil) or (X<0) or (Y<0) or (W<0) or (H<0) or
     (X>DisplayWidth-W) or (Y>DisplayHeight-H) then
    raise ERangeError.Create('Framebuffer rectangle out of bounds');
end;

procedure FillRect(X,Y,W,H: Integer; Ink: Cardinal);
var I: Integer;
begin
  CheckRect(X,Y,W,H);
  if (W=0) or (H=0) then Exit;
  for I:=Y to Y+H-1 do FillDWord(Pixel(X,I)^,W,Ink);
end;

procedure PutRect(X,Y,W,H: Integer; Source: Pointer; Stride: Integer);
var I: Integer;
begin
  CheckRect(X,Y,W,H);
  if (W=0) or (H=0) then Exit;
  if (Source=nil) or (Stride<W) or
     (QWord(H-1)*Cardinal(Stride)+Cardinal(W)>(High(PtrUInt)-PtrUInt(Source)) div 4) then
    raise ERangeError.Create('Invalid source bitmap');
  for I:=0 to H-1 do
    Move(PCardinal(Source)[I*Stride],Pixel(X,Y+I)^,W*4)
end;

procedure InitDisplay;
var Source: ICell; Face: TFontCell;
    X,Y,C: Integer;
begin
  if Framebuffer<>nil then Exit;
  if not ConfigureScreen then raise EInOutError.Create('Cannot open BCM2835 framebuffer');
  Source:=ExFonts.DefaultFont;
  Face:=FontOf(Source);
  { The archived KOI8-R glyphs have their origin at the bottom left. }
  for C:=0 to 255 do
    for Y:=0 to 13 do
      for X:=0 to 5 do
        if Face.Ink(C,X,Y) then Glyph[C,14-Y]:=Glyph[C,14-Y] or (1 shl (6-X));
  Glyph[$A3]:=Glyph[$C5]; Glyph[$A3,3]:=$28;
  Glyph[$B3]:=Glyph[$E5]; Glyph[$B3,1]:=$28;
  PointerX:=DisplayWidth div 2;
  PointerY:=DisplayHeight div 2;
  FillDWord(ConsoleImage,DisplayHeight*DisplayWidth,COLOR_WHITE);
  PutRect(0,0,DisplayWidth,DisplayHeight,@ConsoleImage,DisplayWidth);
  DrawPointer;
end;

procedure DrawCell(Col,Row: Integer; Code: Byte; Ink,Paper: Cardinal);
var X,Y,I,J: Integer; Bits: Byte; Dest: PCardinal;
begin
  X:=Margin+(Col-1)*CellWidth;
  Y:=Margin+(Row-1)*CellHeight;
  for J:=0 to CellHeight-1 do begin
    Bits:=Glyph[Code,J];
    Dest:=@ConsoleImage[Y+J,X];
    for I:=0 to CellWidth-1 do begin
      if (Bits and ($80 shr I))<>0 then Dest[I]:=Ink else Dest[I]:=Paper
    end;
    if not Hidden then Move(Dest^,Pixel(X,Y+J)^,CellWidth*4)
  end
end;

procedure MoveCells(X,Y,W,H,DX,DY: Integer);
var I,J: Integer;
begin
  X:=Margin+(X-1)*CellWidth;
  Y:=Margin+(Y-1)*CellHeight;
  W:=W*CellWidth; H:=H*CellHeight;
  DX:=DX*CellWidth; DY:=DY*CellHeight;
  CheckRect(X,Y,W,H);
  CheckRect(X+DX,Y+DY,W,H);
  for I:=0 to H-1 do begin
    if DY>0 then J:=Y+H-1-I else J:=Y+I;
    Move(ConsoleImage[J,X],ConsoleImage[J+DY,X+DX],W*4)
  end;
  if not Hidden then PutRect(X+DX,Y+DY,W,H,@ConsoleImage[Y+DY,X+DX],DisplayWidth)
end;

const
  ArrowSize = Length(Cursor_arrow)+2;

procedure ErasePointer;
begin
  if not Hidden then
    PutRect(PointerX,PointerY,Min(ArrowSize,DisplayWidth-PointerX),Min(ArrowSize,DisplayHeight-PointerY),
      @ConsoleImage[PointerY,PointerX],DisplayWidth)
end;

procedure DrawPointer;
var I,J: Integer; Body,Ink,Outline,Mask: Cardinal;
begin
  if Hidden then Exit;
  { The saved text image contains neither cursor. Paint the arrow last. }
  if CaretVisible then FillRect(CaretX,CaretY,CellWidth,1,CaretInk);
  if Buttons=0 then Body:=COLOR_WHITE else Body:=COLOR_YELLOW;
  { Reuse the desktop arrow mask. A one-pixel black outline keeps the
    pointer visible over white console cells, including at the screen edges. }
  for J:=0 to Min(ArrowSize,DisplayHeight-PointerY)-1 do begin
    Ink:=0;
    Outline:=0;
    if (J>0) and (J<=Length(Cursor_arrow)) then Ink:=Cursor_arrow[J-1] shl 1;
    if J<Length(Cursor_arrow) then Outline:=Cursor_arrow[J];
    if J>1 then Outline:=Outline or Cursor_arrow[J-2];
    Outline:=Outline or (Ink shr 1);
    Outline:=Outline or (Outline shl 1) or (Outline shl 2);
    for I:=0 to Min(ArrowSize,DisplayWidth-PointerX)-1 do begin
      Mask:=Cardinal(1) shl I;
      if (Ink and Mask)<>0 then Pixel(PointerX+I,PointerY+J)^:=Body
      else if (Outline and Mask)<>0 then Pixel(PointerX+I,PointerY+J)^:=COLOR_BLACK
    end
  end
end;

procedure ShowConsole(Visible: Boolean);
begin
  Hidden:=not Visible;
  if Visible then begin
    PutRect(0,0,DisplayWidth,DisplayHeight,@ConsoleImage,DisplayWidth);
    DrawPointer
  end else FillRect(0,0,DisplayWidth,DisplayHeight,COLOR_BLACK)
end;

procedure UseGraphMouse(Device: TPointerDevice);
begin
  GraphMouse:=Device;
end;

procedure DetachMouse(Device: TPointerDevice);
begin
  if Device=GraphMouse then GraphMouse:=nil;
  if Device=Active then Active:=nil;
end;

function PumpRpiMouse(Device: TPointerDevice; Poll: Boolean): Boolean;
var DX,DY,Raw,I: Integer;
begin
  if GraphMouse<>nil then Device:=GraphMouse else Active:=Device;
  Result:=False;
  if Poll then PollUSB;
  for I:=1 to 16 do begin
    if not ReadMouse(DX,DY,Raw) then Break;
    if not Result then ErasePointer;
    Result:=True;
    PointerX:=EnsureRange(PointerX+DX,0,DisplayWidth-1);
    PointerY:=EnsureRange(PointerY+DY,0,DisplayHeight-1);
    { HID reports right before middle and uses positive Y downwards. }
    Buttons:=(Raw and 1) or ((Raw and 2) shl 1) or ((Raw and 4) shr 1);
    if Device<>nil then Device.Push(DX,-DY,Buttons)
  end;
  if Result then DrawPointer;
end;

procedure PollMouse;
begin
  PumpRpiMouse(Active);
end;

end.
