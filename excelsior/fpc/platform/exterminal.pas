unit ExTerminal;
{$mode objfpc}{$H+}
interface
uses SysUtils;

function DecodeKey(const Sequence: string): Integer;
function TerminalHandle(H: THandle): Boolean;
function TryHostRead(H: THandle; var Buf; Count: Integer; out Transferred: Integer): Cardinal;
function TryHostWrite(H: THandle; const Buf; Count: Integer; out Transferred: Integer): Cardinal;

implementation
uses BaseUnix, Termio, ExDefErrors;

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

function TryHostRead(H: THandle; var Buf; Count: Integer; out Transferred: Integer): Cardinal;
begin
  Result := Transfer(H,@Buf,Count,False,Transferred);
end;

function TryHostWrite(H: THandle; const Buf; Count: Integer; out Transferred: Integer): Cardinal;
begin
  Result := Transfer(H,@Buf,Count,True,Transferred);
end;
end.
