var
  Display: TWindowHandle;
  Pending: ShortString;

procedure OpenTerminal;
begin
  Display := ConsoleWindowCreate(ConsoleDeviceGetDefault,CONSOLE_POSITION_FULLSCREEN,True);
  if Display=INVALID_HANDLE_VALUE then
    raise EInOutError.Create('Cannot open framebuffer console');
  if not ConsoleWindowRedirectOutput(Display) then
    raise EInOutError.Create('Cannot redirect console output');
  ConsoleWindowCursorOn(Display);
  ExRpiMouse.InitMouse;
end;

{ The shell supplies echo and reads passwords itself. Keep standard input raw. }
procedure BeginKeyInput(out Old: TTerminalState; Mode: TInputMode);
begin
  Old := False;
end;

procedure EndKeyInput(const Old: TTerminalState; Flush: Boolean);
begin
  if not Flush then Exit;
  Pending := '';
  KeyboardFlush;
end;

{ Pending holds only the remaining bytes of a single USB key event. }
procedure DiscardKeySuffix;
begin
  Pending := '';
end;

{ Key sequences consumed by DecodeKey and the Keyboard.d imports. }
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

function InputReady(TimeoutMS: Integer): Boolean;
var Started: QWord;
begin
  Started := GetTickCount64;
  repeat
    if TerminalReady(False) then Exit(True);
    if (TimeoutMS>=0) and (GetTickCount64-Started>=QWord(TimeoutMS)) then Exit(False);
    Sleep(1);
  until False;
end;

{ Echo can split one UTF-8 character across several writes. }
var Continuations: Byte;

procedure DisplayByte(C: Byte);
var X,Y: LongWord;
begin
  if (Continuations>0) and (C in [$80..$BF]) then
  begin
    Dec(Continuations);
    Exit;
  end;
  Continuations := 0;
  if C >= $80 then
  begin
    case C of
      $C2..$DF: Continuations := 1;
      $E0..$EF: Continuations := 2;
      $F0..$F4: Continuations := 3;
    end;
    C := Ord('?');
  end;
  case C of
    8:
      begin
        ConsoleWindowGetXY(Display,X,Y);
        if X>1 then ConsoleWindowSetXY(Display,X-1,Y)
        else if Y>1 then ConsoleWindowSetXY(Display,ConsoleWindowGetCols(Display),Y-1);
      end;
    9: repeat ConsoleWindowWriteChr(Display,' ') until (ConsoleWindowGetX(Display)-1) mod 8=0;
    10,32..127: ConsoleWindowWriteChr(Display,AnsiChar(C));
    13: ConsoleWindowSetXY(Display,1,ConsoleWindowGetY(Display));
  end;
end;

function Transfer(H: THandle; Buf: Pointer; Count: Integer; Writing: Boolean;
                  out Transferred: Integer): Cardinal;
begin
  Transferred := 0;
  if (Count<0) or not TerminalHandle(H) then Exit(K_bad_parm);
  if Count=0 then Exit(K_ok);
  if Writing then
  begin
    while Transferred < Count do
    begin
      DisplayByte(PByte(Buf)[Transferred]);
      Inc(Transferred);
    end;
  end
  else
  begin
    if not TerminalReady(False) then Exit(K_not_ready);
    Transferred := Length(Pending);
    if Transferred>Count then Transferred := Count;
    Move(Pending[1],Buf^,Transferred);
    Delete(Pending,1,Transferred);
  end;
  Result := K_ok;
end;
