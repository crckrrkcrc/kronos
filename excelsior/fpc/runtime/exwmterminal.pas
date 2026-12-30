unit ExWMTerminal;
{$mode objfpc}{$H+}
interface
uses ExTerminal, ExLoader, ExStdIO;

function EditorChar(IO: TExStdIO): Integer;

type
  TWMTerminal = record
    Active: Boolean;
    Old: TTerminalState;
  end;
procedure EnterEditor(T: TExTask; out State: TWMTerminal);
procedure LeaveEditor(T: TExTask; const State: TWMTerminal);

implementation
uses {$if defined(unix) and not defined(ultibo) and not defined(EX_RPI_BARE)}BaseUnix, Termio,{$endif} SysUtils, ExFsWalk;

function EditorChar(IO: TExStdIO): Integer;
var B: array[0..0] of Byte;
    S: UTF8String;
    Encoded: RawByteString;
    I,Count: Integer;
  function NextByte: Boolean;
  begin
    Result:=InputReady(35) and (IO.Read(B)=1)
  end;
begin
  repeat
    if IO.Read(B)=0 then Exit(0);
    Result:=B[0];
    { A redirected XD file already contains guest bytes. }
    if (IO.Input<>nil) and not IO.Input.IsTty then Exit;
    if (Result=27) and (IO.Input<>nil) then begin
      if not NextByte then Exit;
      if (B[0] in [Ord('['),Ord('O')]) and NextByte then
        case Chr(B[0]) of
          'A': Exit(5);
          'B': Exit(24);
          'C': Exit(4);
          'D': Exit(19);
          '3': if NextByte and (B[0]=126) then Exit(7)
        end;
      Exit(27)
    end;
    if Result<128 then Exit;
    case Result of
      $C2..$DF: Count:=2;
      $E0..$EF: Count:=3;
      $F0..$F4: Count:=4;
    else Continue end;
    SetLength(S,Count);
    S[1]:=AnsiChar(Result);
    for I:=2 to Count do begin
      if IO.Read(B)=0 then Exit(0);
      S[I]:=AnsiChar(B[0])
    end;
    try
      Encoded:=EncodePath(S);
      if Length(Encoded)=1 then Exit(Ord(Encoded[1]))
    except on E: ECommandError do IO.Write(#7) end
  until False
end;

procedure EnterEditor(T: TExTask; out State: TWMTerminal);
{$if defined(unix) and not defined(ultibo) and not defined(EX_RPI_BARE)}var Mode: Termios;{$endif}
begin
  State.Active:=not T.Background and (T.IO.Input<>nil) and T.IO.Input.IsTty
    and TerminalHandle(StdInputHandle);
  if not State.Active then Exit;
  {$if defined(windows) or defined(ultibo) or defined(EX_RPI_BARE)}
  BeginKeyInput(State.Old);
  {$else}
  if TCGetAttr(StdInputHandle,State.Old)<>0 then RaiseLastOSError;
  Mode:=State.Old;
  Mode.c_lflag:=Mode.c_lflag and not (ICANON or ISIG or ECHO or ECHONL or IEXTEN);
  Mode.c_iflag:=Mode.c_iflag and not (ICRNL or IXON or IXOFF);
  Mode.c_cc[VMIN]:=1; Mode.c_cc[VTIME]:=0;
  if TCSetAttr(StdInputHandle,TCSANOW,Mode)<>0 then RaiseLastOSError
  {$endif}
end;

procedure LeaveEditor(T: TExTask; const State: TWMTerminal);
begin
  if not State.Active then Exit;
  {$if defined(windows) or defined(ultibo) or defined(EX_RPI_BARE)}
  EndKeyInput(State.Old);
  {$else}
  if TCSetAttr(StdInputHandle,TCSANOW,State.Old)<>0 then RaiseLastOSError;
  {$endif}
  T.IO.WriteLn(#27'[0m'#27'[?1l')
end;
end.
