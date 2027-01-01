unit ExTerminal;
{$mode objfpc}{$H+}
interface
uses SysUtils{$if defined(EX_RPI_BARE)}, ExXDDriver{$elseif not (defined(ultibo) or defined(windows))}, Termio{$endif};

type
  TTerminalState = {$if defined(ultibo) or defined(EX_RPI_BARE)}Boolean{$elseif defined(windows)}Cardinal{$else}Termios{$endif};
  TInputMode = (keyInput, interruptibleInput);
procedure BeginKeyInput(out Old: TTerminalState; Mode: TInputMode = keyInput);
procedure EndKeyInput(const Old: TTerminalState; Flush: Boolean = False);
function InputReady(TimeoutMS: Integer): Boolean;
{$if defined(ultibo) or defined(EX_RPI_BARE)}
procedure OpenTerminal;
function TerminalReady(Writing: Boolean): Boolean;
{$ifdef EX_RPI_BARE}
procedure BareTerminalIO(var R: TXDRequest; var Data: array of Byte);
{$endif}
{$ifndef EX_RPI_UART}
procedure DiscardKeySuffix;
{$endif}
{$endif}

{$ifdef windows}
function HostReady(H: THandle; Writing: Boolean): Boolean;
{$endif}
function DecodeKey(const Sequence: string): Integer;
function TerminalHandle(H: THandle): Boolean;
function TryHostRead(H: THandle; var Buf; Count: Integer; out Transferred: Integer; PreserveCR: Boolean=False): Cardinal;
function TryHostWrite(H: THandle; const Buf; Count: Integer; out Transferred: Integer): Cardinal;

implementation
uses {$if defined(EX_RPI_BARE)}ExBCM2835, ExRpiDrivers, ExDefRequest,
       {$ifdef EX_BARE_GUI}ExBareDisplay, ExBareUSB, ExRpiTimer, Math,{$endif}
     {$elseif defined(ultibo)}GlobalConst,
       {$ifdef EX_RPI_UART}{$ifdef EX_QEMU}UART, Threads,{$endif}Serial,
       {$else}GlobalTypes, Console, Keyboard, ExRpiMouse,
         Math, Font, ExFonts, ExValues,{$endif}
     {$elseif defined(windows)}Windows,
     {$else}BaseUnix,{$endif} ExDefErrors;

{ ANSI CSI/SS3 sequence following ESC. Codes from Keyboard.d. }
function DecodeKey(const Sequence: string): Integer;
const
  FunctionKeys: array[0..14] of string = ('[11~','[12~','[13~','[14~','[15~',
    '[17~','[18~','[19~','[20~','[21~','[23~','[24~','[25~','[26~','[28~');
var I: Integer;
begin
  case Sequence of
    '[A','OA': Result := 128;
    '[B','OB': Result := 129;
    '[C','OC': Result := 130;
    '[D','OD': Result := 131;
    '[5~': Result := 132;
    '[6~': Result := 133;
    '[H','OH','[1~','[7~': Result := 134;
    '[F','OF','[4~','[8~': Result := 135;
    '[3~': Result := 136;
    '[2~': Result := 137;
    '[Z': Result := 138;
    'OM': Result := 139;
    'OP','OQ','OR','OS': Result := 144+Ord(Sequence[2])-Ord('P');
    '[E','OE': Result := 159;
  else
    for I := Low(FunctionKeys) to High(FunctionKeys) do
      if Sequence=FunctionKeys[I] then Exit(144+I);
    Result := -1;
  end;
end;

{$if defined(ultibo) or defined(EX_RPI_BARE)}
function TerminalHandle(H: THandle): Boolean;
begin
  Result := (H=StdInputHandle) or (H=StdOutputHandle) or (H=StdErrorHandle);
end;

{$ifdef EX_RPI_UART}
{$ifdef EX_RPI_BARE}
{$I expl011.inc}
{$else}
{$I exuart.inc}
{$endif}
{$else}
{$I exdisplay.inc}
{$endif}
{$ifdef EX_RPI_BARE}
{$I exbareterminal.inc}
{$endif}
{$elseif defined(windows)}
{$I exwinterminal.inc}
{$else}
procedure BeginKeyInput(out Old: TTerminalState; Mode: TInputMode);
var Settings: Termios;
begin
  if TCGetAttr(StdInputHandle,Old)<>0 then RaiseLastOSError;
  Settings := Old;
  Settings.c_lflag := Settings.c_lflag and not (ECHO or ECHONL or ICANON);
  if Mode<>interruptibleInput then Settings.c_lflag := Settings.c_lflag and not ISIG;
  Settings.c_cc[VMIN] := 1;
  Settings.c_cc[VTIME] := 0;
  if TCSetAttr(StdInputHandle,TCSANOW,Settings)<>0 then RaiseLastOSError;
end;

procedure EndKeyInput(const Old: TTerminalState; Flush: Boolean);
var Action: Integer;
begin
  if Flush then Action := TCSAFLUSH else Action := TCSANOW;
  if TCSetAttr(StdInputHandle,Action,Old)<>0 then RaiseLastOSError;
end;

function InputReady(TimeoutMS: Integer): Boolean;
var FD: TPollFD;
begin
  FD := Default(TPollFD);
  FD.fd := StdInputHandle;
  FD.events := POLLIN;
  Result := (fpPoll(@FD,1,TimeoutMS)>0) and ((FD.revents and POLLIN)<>0);
end;

function TerminalHandle(H: THandle): Boolean;
begin
  Result := IsATTY(H) = 1;
end;

function Transfer(H: THandle; Buf: Pointer; Count: Integer; Writing: Boolean;
                  out Transferred: Integer): Cardinal;
var Flags,N,Err: Integer;
    Change: Boolean;
begin
  Transferred := 0;
  if Count < 0 then Exit(K_bad_parm);
  if Count = 0 then Exit(K_ok);
  Flags := fpFcntl(H,F_GETFL);
  if Flags < 0 then Exit(K_io_error);
  Change := (Flags and O_NONBLOCK) = 0;
  { Duplicated descriptors may share flags. Restore them before yielding. }
  if Change and (fpFcntl(H,F_SETFL,Flags or O_NONBLOCK) < 0) then Exit(K_io_error);
  try
    repeat
      if Writing then N := fpWrite(H,Buf^,Count)
      else N := fpRead(H,Buf^,Count);
      if N >= 0 then Break;
      Err := fpGetErrNo;
    until Err <> ESysEINTR;
    if N < 0 then
    begin
      if Err = ESysEAGAIN then Result := K_not_ready
      else Result := K_io_error;
    end
    else if N = 0 then
    begin
      if Writing then Result := K_io_error else Result := K_no_data;
    end
    else
    begin
      Transferred := N;
      if Writing and (N < Count) then Result := K_not_ready else Result := K_ok;
    end;
  finally
    if Change and (fpFcntl(H,F_SETFL,Flags) < 0) then Result := K_io_error;
  end;
end;

{$endif}

function TryHostRead(H: THandle; var Buf; Count: Integer; out Transferred: Integer; PreserveCR: Boolean): Cardinal;
{$ifdef EX_BARE_GUI}
var I: Integer;
{$endif}
begin
  Result := Transfer(H,@Buf,Count,False,Transferred);
  {$ifdef EX_BARE_GUI}
  { Keep Enter distinct from Ctrl+J for editors, even across a pending key. }
  if (Result=0) and not PreserveCR then
    for I:=0 to Transferred-1 do
      if PByte(@Buf)[I]=13 then PByte(@Buf)[I]:=10;
  {$endif}
end;

function TryHostWrite(H: THandle; const Buf; Count: Integer; out Transferred: Integer): Cardinal;
begin
  Result := Transfer(H,@Buf,Count,True,Transferred);
end;

{$ifdef windows}
initialization
  SetupConsole;
finalization
  RestoreConsole;
{$endif}
end.
