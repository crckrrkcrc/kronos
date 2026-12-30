{ Each process can read a single guest byte at a time. Keep the remaining
  UTF-8 bytes or key sequence for the next scheduler slice. }
var EditedLine: UnicodeString;
    PendingInput: RawByteString;
    RepeatedKey: TKeyEventRecord;
    Repeats: Word;
    SavedOutputMode,SavedCodePage: DWORD;

procedure SetupConsole;
const VTProcessing = $0004;
begin
  if not GetConsoleMode(StdOutputHandle,SavedOutputMode) then Exit;
  SavedCodePage := GetConsoleOutputCP;
  SetConsoleOutputCP(CP_UTF8);
  SetConsoleMode(StdOutputHandle,SavedOutputMode or ENABLE_PROCESSED_OUTPUT or VTProcessing);
end;

procedure RestoreConsole;
begin
  if SavedCodePage=0 then Exit;
  SetConsoleMode(StdOutputHandle,SavedOutputMode);
  SetConsoleOutputCP(SavedCodePage);
end;

function TerminalHandle(H: THandle): Boolean;
var Mode: DWORD;
begin
  Result := GetConsoleMode(H,Mode);
end;

procedure BeginKeyInput(out Old: TTerminalState; Mode: TInputMode);
var Settings: DWORD;
begin
  if not GetConsoleMode(StdInputHandle,Old) then RaiseLastOSError;
  Settings := Old and not (ENABLE_ECHO_INPUT or ENABLE_LINE_INPUT);
  if Mode<>interruptibleInput then Settings := Settings and not ENABLE_PROCESSED_INPUT;
  if not SetConsoleMode(StdInputHandle,Settings) then RaiseLastOSError;
end;

procedure EndKeyInput(const Old: TTerminalState; Flush: Boolean);
begin
  if not SetConsoleMode(StdInputHandle,Old) then RaiseLastOSError;
  if Flush then begin
    EditedLine := '';
    Repeats := 0;
    PendingInput := '';
    if not FlushConsoleInputBuffer(StdInputHandle) then RaiseLastOSError;
  end;
end;

function KeyBytes(const Key: TKeyEventRecord): RawByteString;
var C: WideChar;
begin
  if not Key.bKeyDown then Exit('');
  C := Key.UnicodeChar;
  if C<>#0 then begin
    if C=#$9B then Exit(#$9B);
    Exit(UTF8Encode(UnicodeString(C)));
  end;
  case Key.wVirtualKeyCode of
    VK_UP: Result := #27'[A';
    VK_DOWN: Result := #27'[B';
    VK_RIGHT: Result := #27'[C';
    VK_LEFT: Result := #27'[D';
    VK_HOME: Result := #27'[H';
    VK_END: Result := #27'[F';
    VK_INSERT: Result := #27'[2~';
    VK_DELETE: Result := #27'[3~';
    VK_PRIOR: Result := #27'[5~';
    VK_NEXT: Result := #27'[6~';
    VK_F1..VK_F4: Result := #27'O'+AnsiChar(Ord('P')+Key.wVirtualKeyCode-VK_F1);
    VK_F5..VK_F12: Result := #27'['+IntToStr(15+Key.wVirtualKeyCode-VK_F5+
        Ord(Key.wVirtualKeyCode>=VK_F6)+Ord(Key.wVirtualKeyCode>=VK_F11))+'~';
  else Result := '' end;
end;

function HostReady(H: THandle; Writing: Boolean): Boolean;
var Available,Mode: DWORD;
    Event: TInputRecord;
begin
  if Writing then Exit(True);
  if GetConsoleMode(H,Mode) then begin
    if (PendingInput<>'') or (Repeats<>0) then Exit(True);
    { A console handle is signalled for mouse, focus and key-up events too. }
    repeat
      if not PeekConsoleInputW(H,Event,1,Available) then Exit(True);
      if Available=0 then Exit(False);
      if (Event.EventType=KEY_EVENT) and (KeyBytes(Event.Event.KeyEvent)<>'') then Exit(True);
      if not ReadConsoleInputW(H,Event,1,Available) then Exit(True);
    until False;
  end;
  if GetFileType(H)=FILE_TYPE_PIPE then
    Exit(not PeekNamedPipe(H,nil,0,nil,@Available,nil) or (Available<>0));
  Result := True;
end;

function InputReady(TimeoutMS: Integer): Boolean;
var Started: QWord;
begin
  Started := GetTickCount64;
  repeat
    if HostReady(StdInputHandle,False) then Exit(True);
    if (TimeoutMS>=0) and (GetTickCount64-Started>=QWord(TimeoutMS)) then Exit(False);
    Sleep(1);
  until False;
end;

function ConsoleRead(H: THandle; Mode: DWORD; Buf: Pointer; Count: Integer;
                     out Transferred: Integer): Cardinal;
var Event: TInputRecord;
    C: WideChar;
    Echo: UnicodeString;
    N: DWORD;
begin
  if PendingInput='' then begin
    { Cooked ReadConsole waits for Enter even after the first key.
      Consume one event so other tasks keep running during editing. }
    if Repeats=0 then begin
      if not ReadConsoleInputW(H,Event,1,N) then Exit(K_io_error);
      if (N=0) or (Event.EventType<>KEY_EVENT) or not Event.Event.KeyEvent.bKeyDown then
        Exit(K_not_ready);
      RepeatedKey := Event.Event.KeyEvent;
      Repeats := RepeatedKey.wRepeatCount;
      if Repeats=0 then Exit(K_not_ready);
    end;
    Dec(Repeats);
    if Mode and ENABLE_LINE_INPUT<>0 then begin
      C:=RepeatedKey.UnicodeChar;
      Echo:='';
      case C of
        #0: Exit(K_not_ready);
        #8,#127: if EditedLine<>'' then begin
          Delete(EditedLine,Length(EditedLine),1);
          Echo:=#8' '#8;
        end;
        #10,#13: begin
          PendingInput:=UTF8Encode(EditedLine+#10);
          EditedLine:='';
          Echo:=#13#10;
        end;
      else
        begin
          EditedLine:=EditedLine+C;
          Echo:=C;
        end;
      end;
      if (Mode and ENABLE_ECHO_INPUT<>0) and (Echo<>'') and TerminalHandle(StdOutputHandle) then
        WriteConsoleW(StdOutputHandle,PWideChar(Echo),Length(Echo),N,nil);
      if PendingInput='' then Exit(K_not_ready);
    end else begin
      PendingInput := KeyBytes(RepeatedKey);
      if PendingInput='' then Exit(K_not_ready);
    end;
  end;
  if Count>Length(PendingInput) then Count := Length(PendingInput);
  Move(PendingInput[1],Buf^,Count);
  Delete(PendingInput,1,Count);
  Transferred := Count;
  Result := K_ok;
end;

{ Write the original bytes to files and pipes. Only the screen needs a
  carriage return with a bare LF. Keep explicit CR/LF pairs intact. }
function ConsoleWrite(H: THandle; Data: PByte; Count: Integer;
                      out Transferred: Integer): Cardinal;
var First,I: Integer;
    N: DWORD;
begin
  First:=0;
  for I:=0 to Count-1 do
    if (Data[I]=10) and ((I=0) or (Data[I-1]<>13)) then begin
      if (I>First) and (not WriteFile(H,Data[First],I-First,N,nil) or (N<>DWORD(I-First))) then
        Exit(K_io_error);
      if not WriteFile(H,LineEnding[1],2,N,nil) or (N<>2) then Exit(K_io_error);
      First:=I+1;
    end;
  if (Count>First) and (not WriteFile(H,Data[First],Count-First,N,nil) or (N<>DWORD(Count-First))) then
    Exit(K_io_error);
  Transferred:=Count;
  Result:=K_ok;
end;

function Transfer(H: THandle; Buf: Pointer; Count: Integer; Writing: Boolean;
                  out Transferred: Integer): Cardinal;
var N,Mode,Settings,Chunk: DWORD;
    OK: Boolean;
begin
  Transferred := 0;
  if Count<0 then Exit(K_bad_parm);
  if Count=0 then Exit(K_ok);
  if not Writing and not HostReady(H,False) then Exit(K_not_ready);
  if Writing then begin
    if TerminalHandle(H) then Exit(ConsoleWrite(H,Buf,Count,Transferred));
    if GetFileType(H)=FILE_TYPE_PIPE then begin
      if not GetNamedPipeHandleStateW(H,@Mode,nil,nil,nil,nil,0) then Exit(K_io_error);
      Settings:=Mode or PIPE_NOWAIT;
      if not SetNamedPipeHandleState(H,@Settings,nil,nil) then begin
        if GetLastError<>ERROR_PIPE_BUSY then Exit(K_io_error);
        Sleep(1);
        Exit(K_not_ready);
      end;
      { A synchronous pipe can report zero when the entire request
        does not fit. Bound the chunk for anonymous 4 KiB pipes. }
      Chunk:=Count;
      if Chunk>4096 then Chunk:=4096;
      OK:=WriteFile(H,Buf^,Chunk,N,nil);
      if not SetNamedPipeHandleState(H,@Mode,nil,nil) then Exit(K_io_error);
      if not OK then Exit(K_io_error);
      if N=0 then begin Sleep(1); Exit(K_not_ready) end;
    end else begin
      if not WriteFile(H,Buf^,Count,N,nil) or (N=0) then Exit(K_io_error);
    end;
  end else begin
    if GetConsoleMode(H,Mode) then Exit(ConsoleRead(H,Mode,Buf,Count,Transferred));
    if not ReadFile(H,Buf^,Count,N,nil) then
      case GetLastError of
        ERROR_BROKEN_PIPE, ERROR_HANDLE_EOF: Exit(K_no_data);
      else Exit(K_io_error) end;
    if N=0 then Exit(K_no_data);
  end;
  Transferred := N;
  if Writing and (N<Cardinal(Count)) then Result:=K_not_ready else Result:=K_ok;
end;
