var
  Pending: ShortString;
  DefaultInk,DefaultPaper: LongWord;
{$ifdef EX_BARE_GUI}
{$I exbareconsole.inc}
{$else}
  Display: TWindowHandle;

procedure InstallConsoleFont;
const
  Header: TFontHeader = (Width:8;Height:16;Count:256;Mode:FONT_MODE_PIXEL;
    Flags:FONT_FLAG_NONE;Mask:0;CodePage:0;Name:('Excelsior8x16');
    Description:('Ultibo ASCII and Kronos KOI8-R'));
var Source: ICell; Face: TFontCell;
    Base,Loaded: TFontHandle;
    Cells: TFontData8x16;
    C,X,Y: Integer;
begin
  Base:=ConsoleWindowGetFont(Display);
  if (Base=INVALID_HANDLE_VALUE) or (FontGetWidth(Base)<>8) or
     (FontGetHeight(Base)<>16) or (PFontEntry(Base)^.FontMode<>FONT_MODE_PIXEL) or
     (PFontEntry(Base)^.CharCount<256) then
    raise EInOutError.Create('Expected an 8x16 console font');
  { Keep the boot font for ASCII and use the same KOI8-R font as the
    Excelsior graphics programs. Ink has its origin at the bottom left. }
  Move(PFontEntry(Base)^.CharData^,Cells,SizeOf(Cells));
  Source:=ExFonts.DefaultFont;
  Face:=FontOf(Source);
  for C:=$C0 to $FF do begin
    FillChar(Cells.Data[C],16,0);
    for Y:=0 to 13 do
      for X:=0 to 5 do
        if Face.Ink(C,X,Y) then Cells.Data[C,14-Y]:=Cells.Data[C,14-Y] or (1 shl (6-X))
  end;
  { The archived font has box drawing characters in the two Yo slots. }
  Cells.Data[$A3]:=Cells.Data[$C5]; Cells.Data[$A3,3]:=$28;
  Cells.Data[$B3]:=Cells.Data[$E5]; Cells.Data[$B3,1]:=$28;
  Loaded:=FontLoad(@Header,@Cells,SizeOf(Cells));
  if Loaded=INVALID_HANDLE_VALUE then raise EInOutError.Create('Cannot load console font');
  if ConsoleWindowSetFont(Display,Loaded)<>ERROR_SUCCESS then begin
    FontUnload(Loaded);
    raise EInOutError.Create('Cannot select console font')
  end
end;

procedure OpenTerminal;
begin
  Display := ConsoleWindowCreate(ConsoleDeviceGetDefault,CONSOLE_POSITION_FULLSCREEN,True);
  if Display=INVALID_HANDLE_VALUE then
    raise EInOutError.Create('Cannot open framebuffer console');
  if not ConsoleWindowRedirectOutput(Display) then
    raise EInOutError.Create('Cannot redirect console output');
  InstallConsoleFont;
  DefaultInk := ConsoleWindowGetForecolor(Display);
  DefaultPaper := ConsoleWindowGetBackcolor(Display);
  ConsoleWindowCursorOn(Display);
  ExRpiMouse.InitMouse;
end;
{$endif}

{ The shell supplies echo and reads passwords itself. Keep standard input raw. }
procedure BeginKeyInput(out Old: TTerminalState; Mode: TInputMode);
begin
  Old := False;
end;

{$ifdef EX_BARE_GUI}
procedure FlushInput;
begin
  Pending := '';
  FlushPortKeys;
end;
{$else}
procedure EndKeyInput(const Old: TTerminalState; Flush: Boolean);
begin
  if not Flush then Exit;
  Pending := '';
  KeyboardFlush;
end;
{$endif}

{ Pending holds only the remaining bytes of a single USB key event. }
procedure DiscardKeySuffix;
begin
  Pending := '';
end;

{ Key sequences consumed by DecodeKey and the Keyboard.d imports. }
{$ifdef EX_BARE_GUI}
function KeyBytes(Code: Integer): ShortString;
const
  Suffix: array[128..149] of ShortString = ('[A','[B','[C','[D','[5~','[6~','[H','[F',
    '[3~','[2~','[11~','[12~','[13~','[14~','[15~','[17~','[18~','[19~','[20~','[21~','[23~','[Z');
begin
  case Code of
    -1: Result:=#27'[24~';
    13: Result:=#10;
    1..12,14..127: Result:=AnsiChar(Code);
    128..149: Result:=#27+Suffix[Code];
    else Result:=''
  end
end;

function HardwareReady(Writing: Boolean): Boolean;
var Code: Integer;
begin
  PollMouse;
  if Writing or (Pending<>'') then Exit(True);
  while PortKey(Code,False) do begin
    Pending:=KeyBytes(Code);
    if Pending<>'' then Exit(True);
  end;
  Result:=False;
end;
{$else}
function KeyBytes(const Key: TKeyboardData): ShortString;
const
  FunctionNumber: array[0..11] of Byte = (11,12,13,14,15,17,18,19,20,21,23,24);
var C: Word;
begin
  case Key.KeyCode of
    KEY_CODE_UP_ARROW: Exit(#27'[A');
    KEY_CODE_DOWN_ARROW: Exit(#27'[B');
    KEY_CODE_RIGHT_ARROW: Exit(#27'[C');
    KEY_CODE_LEFT_ARROW: Exit(#27'[D');
    KEY_CODE_PAGEUP: Exit(#27'[5~');
    KEY_CODE_PAGEDN: Exit(#27'[6~');
    KEY_CODE_HOME: Exit(#27'[H');
    KEY_CODE_END: Exit(#27'[F');
    KEY_CODE_DELETE: Exit(#27'[3~');
    KEY_CODE_INSERT: Exit(#27'[2~');
    KEY_CODE_F1..KEY_CODE_F12:
      Exit(#27'['+IntToStr(FunctionNumber[Key.KeyCode-KEY_CODE_F1])+'~');
    KEY_CODE_TAB:
      if (Key.Modifiers and (KEYBOARD_LEFT_SHIFT or KEYBOARD_RIGHT_SHIFT))<>0 then
        Exit(#27'[Z');
    KEY_CODE_ENTER,KEY_CODE_RETURN: Exit(#10);
  end;
  C := Ord(Key.CharUnicode);
  if C=0 then C := Ord(Key.CharCode);
  if C=0 then Exit('');
  if (Key.Modifiers and (KEYBOARD_LEFT_CTRL or KEYBOARD_RIGHT_CTRL))<>0 then
    C := KeyboardRemapCtrlCode(Key.KeyCode,C);
  if C=13 then C := 10;
  Result := UTF8Encode(WideChar(C));
end;

function TerminalReady(Writing: Boolean): Boolean;
var Key: TKeyboardData;
    Count: LongWord;
begin
  ExRpiMouse.PollMouse;
  if Writing or (Pending<>'') then Exit(True);
  while KeyboardReadEx(@Key,SizeOf(Key),KEYBOARD_FLAG_NON_BLOCK,Count)=ERROR_SUCCESS do
    if (Key.Modifiers and (KEYBOARD_KEYUP or KEYBOARD_DEADKEY))=0 then
    begin
      Pending := KeyBytes(Key);
      if Pending<>'' then Exit(True);
    end;
  Result := False;
end;

{$endif}
function InputReady(TimeoutMS: Integer): Boolean;
var Started: QWord;
begin
  Started := GetTickCount64;
  repeat
    if TerminalReady(False) then Exit(True);
    if (TimeoutMS>=0) and (GetTickCount64-Started>=QWord(TimeoutMS)) then Exit(False);
    {$ifdef EX_BARE_GUI}if (TimeoutMS<0) and WaitForRpiTick then Continue;{$endif}
    Sleep(1);
  until False;
end;

{$I exdisplayansi.inc}

{ Echo can split one UTF-8 character across several writes. All Russian
  letters fit in two bytes. Other non-ASCII characters occupy one cell. }
var Continuations,Lead: Byte;

function DisplayChar(First,Last: Byte): Byte;
const
  Upper: array[0..31] of Byte = (
    $E1,$E2,$F7,$E7,$E4,$E5,$F6,$FA,$E9,$EA,$EB,$EC,$ED,$EE,$EF,$F0,
    $F2,$F3,$F4,$F5,$E6,$E8,$E3,$FE,$FB,$FD,$FF,$F9,$F8,$FC,$E0,$F1);
var Code: Integer;
begin
  Code:=((First and $1F) shl 6) or (Last and $3F);
  case Code of
    $0401: Result:=$B3;
    $0451: Result:=$A3;
    $0410..$044F: begin
      Result:=Upper[(Code-$0410) mod 32];
      if Code>=$0430 then Dec(Result,32)
    end
  else Result:=Ord('?') end
end;

procedure DisplayByte(C: Byte);
var X,Y: LongWord;
begin
  if (Continuations>0) and (C in [$80..$BF]) then
  begin
    Dec(Continuations);
    if Continuations<>0 then Exit;
    if Lead<$E0 then C:=DisplayChar(Lead,C) else C:=Ord('?')
  end else begin
    Continuations := 0;
    if ConsumeEscape(C) then Exit;
    if C>=$80 then begin
      Lead:=C;
      case C of
        $C2..$DF: Continuations := 1;
        $E0..$EF: Continuations := 2;
        $F0..$F4: Continuations := 3;
      else C:=Ord('?') end;
      if Continuations>0 then Exit
    end;
  end;
  case C of
    8:
      begin
        ConsoleWindowGetXY(Display,X,Y);
        if X>1 then ConsoleWindowSetXY(Display,X-1,Y)
        else if Y>1 then ConsoleWindowSetXY(Display,ConsoleWindowGetCols(Display),Y-1);
      end;
    9: repeat ConsoleWindowWriteChr(Display,' ') until (ConsoleWindowGetX(Display)-1) mod 8=0;
    10,32..255:
      if NoWrap and (C>=32) and (ConsoleWindowGetX(Display)=ConsoleWindowGetCols(Display)) then
        ConsoleWindowWriteChrEx(Display,AnsiChar(C),ConsoleWindowGetX(Display),
          ConsoleWindowGetY(Display),ConsoleWindowGetForecolor(Display),ConsoleWindowGetBackcolor(Display))
      else ConsoleWindowWriteChr(Display,AnsiChar(C));
    13: ConsoleWindowSetXY(Display,1,ConsoleWindowGetY(Display));
  end;
end;

{$ifdef EX_BARE_GUI}
function HardwareTransfer(Buf: Pointer; Count: Integer; Writing: Boolean;
                          out Transferred: Integer): Cardinal;
{$else}
function Transfer(H: THandle; Buf: Pointer; Count: Integer; Writing: Boolean;
                  out Transferred: Integer): Cardinal;
{$endif}
begin
  Transferred := 0;
  {$ifndef EX_BARE_GUI}
  if (Count<0) or not TerminalHandle(H) then Exit(K_bad_parm);
  {$endif}
  if Count=0 then Exit(K_ok);
  if Writing then
  begin
    {$ifdef EX_BARE_GUI}BeginUpdate;{$endif}
    while Transferred < Count do
    begin
      DisplayByte(PByte(Buf)[Transferred]);
      Inc(Transferred);
    end;
    {$ifdef EX_BARE_GUI}EndUpdate;{$endif}
  end
  else
  begin
    {$ifdef EX_BARE_GUI}
    if not HardwareReady(False) then Exit(K_not_ready);
    {$else}
    if not TerminalReady(False) then Exit(K_not_ready);
    {$endif}
    Transferred := Length(Pending);
    if Transferred>Count then Transferred := Count;
    Move(Pending[1],Buf^,Transferred);
    Delete(Pending,1,Transferred);
  end;
  Result := K_ok;
end;
