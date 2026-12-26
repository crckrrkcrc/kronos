var UART: PSerialDevice;
    AfterCR: Boolean;

procedure OpenTerminal;
begin
  UART := SerialDeviceGetDefault;
  if (UART=nil) or (SerialDeviceOpen(UART,115200,SERIAL_DATA_8BIT,SERIAL_STOP_1BIT,
     SERIAL_PARITY_NONE,SERIAL_FLOW_NONE,0,0)<>ERROR_SUCCESS) then
    raise EInOutError.Create('Cannot open UART');
  if not SerialDeviceRedirectOutput(UART) then
    raise EInOutError.Create('Cannot redirect UART output');
end;

{ UART always delivers individual bytes without local echo. }
procedure BeginKeyInput(out Old: TTerminalState; Mode: TInputMode);
begin
  Old := False;
end;

procedure EndKeyInput(const Old: TTerminalState; Flush: Boolean);
begin
  if Flush and (SerialDeviceFlush(UART,SERIAL_FLUSH_RECEIVE)=ERROR_SUCCESS) then
    AfterCR := False;
end;

function TerminalReady(Writing: Boolean): Boolean;
var N,Status: LongWord;
    Dummy: Byte;
begin
  { SerialDeviceWait treats zero as an infinite wait. Peek without blocking. }
  if Writing then
    Status := SerialDeviceWrite(UART,@Dummy,1,SERIAL_WRITE_PEEK_BUFFER or SERIAL_WRITE_NON_BLOCK,N)
  else
    Status := SerialDeviceRead(UART,@Dummy,1,SERIAL_READ_PEEK_BUFFER or SERIAL_READ_NON_BLOCK,N);
  Result := (Status=ERROR_SUCCESS) and (N>0);
end;

function InputReady(TimeoutMS: Integer): Boolean;
var N,Timeout: LongWord;
begin
  if TimeoutMS=0 then Exit(TerminalReady(False));
  if TimeoutMS<0 then Timeout := INFINITE else Timeout := TimeoutMS;
  Result := (SerialDeviceWait(UART,SERIAL_WAIT_RECEIVE,Timeout,N)=ERROR_SUCCESS) and (N<>0);
end;

function Transfer(H: THandle; Buf: Pointer; Count: Integer; Writing: Boolean;
                  out Transferred: Integer): Cardinal;
var N,Code: LongWord;
    I: Integer;
    Ch: Byte;
begin
  Transferred := 0;
  if (Count<0) or not TerminalHandle(H) then Exit(K_bad_parm);
  if Count=0 then Exit(K_ok);
  if Writing then
    Code := SerialDeviceWrite(UART,Buf,Count,SERIAL_WRITE_NON_BLOCK,N)
  else
    Code := SerialDeviceRead(UART,Buf,Count,SERIAL_READ_NON_BLOCK,N);
  Transferred := N;
  if (Code<>ERROR_SUCCESS) and (Code<>ERROR_NO_MORE_ITEMS) and
     (Code<>ERROR_INSUFFICIENT_BUFFER) then Exit(K_io_error);
  if (N=0) or (Writing and (N<LongWord(Count))) then Exit(K_not_ready);
  if not Writing then
  begin
    { A CRLF can span two reads, even across a password prompt. }
    Transferred := 0;
    for I := 0 to Integer(N)-1 do
    begin
      Ch := PByte(Buf)[I];
      if not (AfterCR and (Ch=10)) then
      begin
        if Ch=13 then PByte(Buf)[Transferred] := 10
        else PByte(Buf)[Transferred] := Ch;
        Inc(Transferred);
      end;
      AfterCR := Ch=13;
    end;
    if Transferred=0 then Exit(K_not_ready);
  end;
  Result := K_ok;
end;
