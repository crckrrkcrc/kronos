{ The QEMU raspi1ap UART is wired directly to serial0. }
const
  PL011: PBCM2835PL011Registers = Pointer(BCM2835_PL011_REGS_BASE);

var UARTEnabled, AfterCR: Boolean;

function HardwareReady(Writing: Boolean): Boolean;
begin
  if Writing then Result := (PL011^.FR and BCM2835_PL011_FR_TXFF)=0
  else Result := (PL011^.FR and BCM2835_PL011_FR_RXFE)=0;
end;

function InputReady(TimeoutMS: Integer): Boolean;
var Started: QWord;
begin
  Started := GetTickCount64;
  while not TerminalReady(False) do begin
    if (TimeoutMS>=0) and (GetTickCount64-Started>=QWord(TimeoutMS)) then Exit(False);
    Sleep(1);
  end;
  Result := True;
end;

function BootChar(var Ch: Char): Boolean;
begin
  InputReady(-1);
  Ch := Chr(PL011^.DR and BCM2835_PL011_DR_DATA);
  Result := True;
end;

{$I exbaretext.inc}

procedure OpenTerminal;
begin
  if not UARTEnabled then begin
    PL011^.CR := 0;
    PL011^.IMSC := 0;
    { PL011 at 3 MHz, 115200 baud, 8N1 with FIFO. }
    PL011^.IBRD := 1;
    PL011^.FBRD := 40;
    PL011^.LCRH := BCM2835_PL011_LCRH_WLEN8 or BCM2835_PL011_LCRH_FEN;
    PL011^.CR := BCM2835_PL011_CR_UARTEN or BCM2835_PL011_CR_RXE or BCM2835_PL011_CR_TXE;
    UARTEnabled := True;
  end;
  OpenBareStreams;
end;

procedure BeginKeyInput(out Old: TTerminalState; Mode: TInputMode);
begin
  Old := False;
end;

procedure FlushInput;
var Discarded: LongWord;
begin
  while HardwareReady(False) do Discarded := PL011^.DR;
  AfterCR := False;
end;

function HardwareTransfer(Buf: Pointer; Count: Integer; Writing: Boolean;
                          out Transferred: Integer): Cardinal;
var Value: LongWord;
begin
  Transferred := 0;
  if Count=0 then Exit(K_ok);
  while (Transferred<Count) and HardwareReady(Writing) do begin
    if Writing then PL011^.DR := PByte(Buf)[Transferred]
    else begin
      Value := PL011^.DR;
      if (Value and BCM2835_PL011_DR_ERROR)<>0 then Exit(K_io_error);
      Value := Value and BCM2835_PL011_DR_DATA;
      { CRLF can span two FIFO drains. }
      if AfterCR and (Value=10) then begin
        AfterCR := False;
        Continue;
      end;
      AfterCR := Value=13;
      if AfterCR then Value := 10;
      PByte(Buf)[Transferred] := Value;
    end;
    Inc(Transferred);
  end;
  if (Transferred=0) or (Writing and (Transferred<Count)) then Exit(K_not_ready);
  Result := K_ok;
end;
