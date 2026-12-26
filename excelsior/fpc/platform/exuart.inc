var Port: PSerialDevice;
    AfterCR: Boolean;

procedure OpenTerminal;
begin
  Port := SerialDeviceGetDefault;
  if (Port=nil) or (SerialDeviceOpen(Port,115200,SERIAL_DATA_8BIT,SERIAL_STOP_1BIT,
     SERIAL_PARITY_NONE,SERIAL_FLOW_NONE,0,0)<>ERROR_SUCCESS) then
    raise EInOutError.Create('Cannot open UART');
  if not SerialDeviceRedirectOutput(Port) then
    raise EInOutError.Create('Cannot redirect UART output');
end;

{ UART always delivers individual bytes without local echo. }
procedure BeginKeyInput(out Old: TTerminalState; Mode: TInputMode);
begin
  Old := False;
end;

procedure EndKeyInput(const Old: TTerminalState; Flush: Boolean);
begin
  if Flush and (SerialDeviceFlush(Port,SERIAL_FLUSH_RECEIVE)=ERROR_SUCCESS) then
    AfterCR := False;
end;

{$ifdef EX_QEMU}
var Pending: LongWord;
    LastProgress: QWord;

procedure RetryTransmit;
var Hardware: PUARTDevice; NowMS: QWord;
begin
  { Retry only when the transmit queue has stopped draining in QEMU. }
  if Port^.Transmit.Count=0 then begin
    Pending := 0;
    Exit;
  end;
  if MutexTryLock(Port^.Lock)<>ERROR_SUCCESS then Exit;
  try
    NowMS := GetTickCount64;
    if Pending<>Port^.Transmit.Count then begin
      Pending := Port^.Transmit.Count;
      LastProgress := NowMS;
      Exit;
    end;
    if (Pending=0) or (NowMS-LastProgress<10) or
       (Port^.Device.DeviceType<>SERIAL_TYPE_UART) then Exit;
    Hardware := PUARTDevice(Port^.Device.DeviceData);
    if (Hardware=nil) or (MutexTryLock(Hardware^.Lock)<>ERROR_SUCCESS) then Exit;
    try
      LastProgress := NowMS;
      if UARTSerialDeviceTransmit(Hardware)=ERROR_SUCCESS then
        Pending := Port^.Transmit.Count;
    finally
      MutexUnlock(Hardware^.Lock);
    end;
  finally
    MutexUnlock(Port^.Lock);
  end;
end;
{$endif}

function TerminalReady(Writing: Boolean): Boolean;
var N,Status: LongWord;
    Dummy: Byte;
begin
  {$ifdef EX_QEMU}RetryTransmit;{$endif}
  { SerialDeviceWait treats zero as an infinite wait. Peek without blocking. }
  if Writing then
    Status := SerialDeviceWrite(Port,@Dummy,1,SERIAL_WRITE_PEEK_BUFFER or SERIAL_WRITE_NON_BLOCK,N)
  else
    Status := SerialDeviceRead(Port,@Dummy,1,SERIAL_READ_PEEK_BUFFER or SERIAL_READ_NON_BLOCK,N);
  Result := (Status=ERROR_SUCCESS) and (N>0);
end;

function InputReady(TimeoutMS: Integer): Boolean;
var N,Timeout: LongWord;
begin
  if TimeoutMS=0 then Exit(TerminalReady(False));
  if TimeoutMS<0 then Timeout := INFINITE else Timeout := TimeoutMS;
  Result := (SerialDeviceWait(Port,SERIAL_WAIT_RECEIVE,Timeout,N)=ERROR_SUCCESS) and (N<>0);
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
    Code := SerialDeviceWrite(Port,Buf,Count,SERIAL_WRITE_NON_BLOCK,N)
  else
    Code := SerialDeviceRead(Port,Buf,Count,SERIAL_READ_NON_BLOCK,N);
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
