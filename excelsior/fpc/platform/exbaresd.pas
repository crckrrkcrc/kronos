unit ExBareSD;
{$mode objfpc}{$H+}{$B-}
interface

function InitCard(out Writable: Boolean): Int64;
function ReadCard(Device: Pointer; const Start, Count: Int64; Buffer: Pointer): LongWord;
function WriteCard(Device: Pointer; const Start, Count: Int64; Buffer: Pointer): LongWord;

implementation
uses SysUtils, ExBCM2835, osBlockDevice;

{ QEMU raspi1ap has one SDHCI slot. Use 32-bit accesses and the data port
  so that neither DMA nor a controller IRQ handler is needed. }
type
  PSDHost = ^TSDHost;
  TSDHost = record
    DMA, Block, Argument, Command: LongWord;
    Response: array[0..3] of LongWord;
    Data, State, Control, Clock, Status, StatusEnable, SignalEnable: LongWord;
  end;

const
  DataOffset = PtrUInt(@PSDHost(nil)^.Data);
  StatusOffset = PtrUInt(@PSDHost(nil)^.Status);
  {$if (SizeOf(TSDHost)<>$3C) or (DataOffset<>$20) or (StatusOffset<>$30)}
    {$fatal Incorrect SDHCI register layout}
  {$endif}
  Host: PSDHost = Pointer(BCM2835_SDHCI_REGS_BASE);
  SectorBytes = 512;
  ResetHost = $01000000;
  Power3V3 = $0F00;
  ClockInternal = 1;
  ClockStable = 2;
  ClockCard = 4;
  ClockDiv256 = $8000;
  DataTimeout = $000E0000;
  CommandInhibit = 1;
  DataInhibit = 2;
  CardInserted = $10000;
  WriteEnabled = $80000;
  CommandDone = 1;
  DataDone = 2;
  WriteReady = $10;
  ReadReady = $20;
  ErrorMask = $FFFF8000;
  Response136 = $09;
  Response48 = $1A;
  ResponseBusy = $1B;
  ResponseOCR = $02;
  DataPresent = $20;
  ReadMode = $10;
  HighCapacity = $40000000;
  CardReady = LongWord($80000000);
  CardErrors = LongWord($FDF9A008);
  TimeoutMS = 1000;

var
  CardSectors: Int64;
  SectorAddressed, CanWrite: Boolean;

procedure WaitClear(Reg: PLongWord; Mask: LongWord);
var Start: QWord;
begin
  Start := GetTickCount64;
  while (Reg^ and Mask)<>0 do
    if GetTickCount64-Start>=TimeoutMS then raise EBlockDevice.Create('SD controller busy');
end;

procedure WaitEvent(Mask: LongWord);
var Started: QWord;
    Flags: LongWord;
begin
  Started := GetTickCount64;
  repeat
    Flags := Host^.Status;
    if (Flags and ErrorMask)<>0 then
      raise EBlockDevice.CreateFmt('SD controller error %x',[Flags]);
    if (Flags and Mask)<>0 then Break;
    if GetTickCount64-Started>=TimeoutMS then
      raise EBlockDevice.CreateFmt('SD event timeout %x',[Mask]);
  until False;
  Host^.Status := Mask;
end;

function Send(Index,Arg,Response: LongWord; Mode: LongWord = 0): LongWord;
var Inhibit: LongWord;
begin
  Inhibit := CommandInhibit;
  if ((Response and DataPresent)<>0) or (Response=ResponseBusy) then Inhibit := CommandInhibit or DataInhibit;
  WaitClear(@Host^.State,Inhibit);
  Host^.Status := High(LongWord);
  Host^.Argument := Arg;
  Host^.Command := (Index shl 24) or (Response shl 16) or Mode;
  WaitEvent(CommandDone);
  Result := Host^.Response[0];
  if Response=ResponseBusy then WaitEvent(DataDone);
end;

procedure CheckStatus(Status: LongWord);
begin
  if (Status and CardErrors)<>0 then
    raise EBlockDevice.CreateFmt('SD card status %x',[Status]);
end;

function InitCard(out Writable: Boolean): Int64;
var
  Started: QWord;
  OCR, RCA, Upper, Middle, Size, Multiplier, BlockShift: LongWord;
begin
  CardSectors := 0;
  CanWrite := False;
  Host^.Clock := ResetHost;
  WaitClear(@Host^.Clock,ResetHost);
  if (Host^.State and CardInserted)=0 then raise EBlockDevice.Create('Missing SD card');
  Host^.Control := Power3V3;
  Host^.SignalEnable := 0;
  { Poll normal and error status without routing events to the CPU. }
  Host^.StatusEnable := $00FF00FF;
  Host^.Clock := DataTimeout or ClockDiv256 or ClockInternal;
  Started := GetTickCount64;
  while (Host^.Clock and ClockStable)=0 do
    if GetTickCount64-Started>=TimeoutMS then raise EBlockDevice.Create('SD clock timeout');
  Host^.Clock := Host^.Clock or ClockCard;
  Send(0,0,0);
  if (Send(8,$1AA,Response48) and $FFF)<>$1AA then
    raise EBlockDevice.Create('Invalid SD voltage');
  Started := GetTickCount64;
  repeat
    CheckStatus(Send(55,0,Response48));
    OCR := Send(41,HighCapacity or $FF8000,ResponseOCR);
    if (OCR and CardReady)<>0 then Break;
    if GetTickCount64-Started>=TimeoutMS then raise EBlockDevice.Create('SD power-up timeout');
    Sleep(1);
  until False;
  SectorAddressed := (OCR and HighCapacity)<>0;
  Send(2,0,Response136);
  RCA := Send(3,0,Response48) and $FFFF0000;
  if RCA=0 then raise EBlockDevice.Create('Invalid SD address');
  Send(9,RCA,Response136);
  { SDHCI omits CSD bits 7..0. Response[0] starts at CSD bit 8. }
  Upper := Host^.Response[2];
  Middle := Host^.Response[1];
  Writable := ((Host^.Response[0] and $30)=0) and ((Host^.State and WriteEnabled)<>0);
  { CSD_STRUCTURE [127..126], C_SIZE [73..62] (v1) or [69..48] (v2). }
  case Host^.Response[3] shr 22 of
    0: begin
      BlockShift := (Upper shr 8) and $F;
      Size := ((Upper and 3) shl 10) or (Middle shr 22);
      Multiplier := (Middle shr 7) and 7;
      if SectorAddressed or (BlockShift<9) or (BlockShift>11) then
        raise EBlockDevice.Create('Invalid SDSC parameters');
      Result := Int64(Size+1) shl (Multiplier+2+BlockShift-9);
    end;
    1: begin
      if not SectorAddressed then raise EBlockDevice.Create('Invalid SDHC parameters');
      Size := (Middle shr 8) and $3FFFFF;
      Result := Int64(Size+1) shl 10;
    end;
    else raise EBlockDevice.Create('Unsupported SD capacity');
  end;
  CheckStatus(Send(7,RCA,ResponseBusy));
  if not SectorAddressed then CheckStatus(Send(16,SectorBytes,Response48));
  CardSectors := Result;
  CanWrite := Writable;
end;

function Transfer(const Start, Count: Int64; Buffer: Pointer; Writing: Boolean): LongWord;
var LBA: Int64; I: Integer; Arg: LongWord; Data: PLongWord;
begin
  if (Start<0) or (Count<1) or (Start>CardSectors-Count) or (Buffer=nil) or
     ((PtrUInt(Buffer) and 3)<>0) then Exit(1);
  if Writing and not CanWrite then Exit(2);
  Data := Buffer;
  LBA := Start;
  while LBA<Start+Count do begin
    if (Host^.State and CardInserted)=0 then Exit(3);
    if SectorAddressed then Arg := LBA else Arg := LBA*SectorBytes;
    Host^.Block := $10000 or SectorBytes;
    if Writing then begin
      CheckStatus(Send(24,Arg,Response48 or DataPresent));
      WaitEvent(WriteReady);
      for I := 1 to SectorBytes div 4 do begin
        Host^.Data := Data^;
        Inc(Data);
      end;
    end else begin
      CheckStatus(Send(17,Arg,Response48 or DataPresent,ReadMode));
      WaitEvent(ReadReady);
      for I := 1 to SectorBytes div 4 do begin
        Data^ := Host^.Data;
        Inc(Data);
      end;
    end;
    WaitEvent(DataDone);
    Inc(LBA);
  end;
  Result := 0;
end;

function ReadCard(Device: Pointer; const Start, Count: Int64; Buffer: Pointer): LongWord;
begin
  Result := Transfer(Start,Count,Buffer,False);
end;

function WriteCard(Device: Pointer; const Start, Count: Int64; Buffer: Pointer): LongWord;
begin
  Result := Transfer(Start,Count,Buffer,True);
end;
end.
