unit ExBareUSB;
{$mode objfpc}{$H+}{$B-}

interface

{ Call InitUSB once at boot. PollUSB runs in task context, outside IRQ.
  ReadKey follows TRpiGraph.ReadKey, with 139..148 for F2..F11 and
  149 for Shift+Tab. Mouse deltas have positive Y down and HID buttons. }
procedure InitUSB;
procedure PollUSB;
procedure FlushKeys;
function KeysQueued: Integer;
function MouseQueued: Boolean;
function ReadKey(out Code: Integer): Boolean;
function ReadMouse(out DX,DY,Buttons: Integer): Boolean;

implementation

uses ExBCM2835, SysUtils, ExBareTLS, ExStdIO, ExHidApi, osLoader, ExArmFormat, ExRpiTimer;

{$I exuserhid.inc}

const
  USBBase = BCM2835_USB_REGS_BASE;
  AHBConfig: PLongWord = Pointer(USBBase+$008);
  Port: PLongWord = Pointer(USBBase+$440);
  Channel: PLongWord = Pointer(USBBase+$500);
  Status: PLongWord = Pointer(USBBase+$508);
  TransferSize: PLongWord = Pointer(USBBase+$510);
  DMA: PLongWord = Pointer(USBBase+$514);

  PortPower = 1 shl 12;
  PortReset = 1 shl 8;
  PortEnabled = 1 shl 2;
  Attached = 1;
  FullSpeed = 1 shl 17;
  SpeedMask = 3 shl 17;

  StartChannel = LongWord(1) shl 31;
  SinglePacket = 1 shl 19;
  USBIn = 1 shl 15;
  InterruptPipe = 3 shl 18;
  Complete = 1;
  Halted = 2;
  Nak = 16;
  Data0 = 0;
  Data1 = 2;
  Setup = 3;
  MaxPacket = 64;

  GetDescriptor = 6;
  SetAddress = 5;
  SetConfiguration = 9;
  SetProtocol = 11;
  SetFeature = 3;
  GetStatus = 0;
  DescriptorDevice = $100;
  DescriptorConfig = $200;
  DescriptorHub = $2900;
  HubAddress = 1;
  HubPacket = 8;
  Keyboard = 1;
  Mouse = 2;

type
  TPipe = record
    Address, Endpoint, PacketSize, Toggle: LongWord;
  end;

var
  { With caches disabled the ARM physical address is DMA-visible in QEMU.
    Only channel 0 owns this aligned buffer. A timeout ends all polling so
    no future packet can reuse the buffer while DMA may still be active. }
  Buffer: array[0..MaxPacket div 4-1] of LongWord;
  Bytes: array[0..MaxPacket-1] of Byte absolute Buffer;
  Keys, PointerPipe: TPipe;
  Initialized, Online: Boolean;
  Decoder: TArmImage;
  Polling: Boolean;

function Packet(Address, Endpoint, Kind, PacketSize, PID, Count: LongWord;
                Offset: LongWord=0): Integer;
var Started: QWord;
    Flags, Remaining: LongWord;
begin
  Result := -1;
  if not Online or (Offset>SizeOf(Buffer)) or (Count>SizeOf(Buffer)-Offset) or
     (Count>PacketSize) then Exit;
  Status^ := $3fff;
  TransferSize^ := Count or SinglePacket or (PID shl 29);
  DMA^ := PtrUInt(@Buffer)+Offset;
  Channel^ := StartChannel or (Address shl 22) or Kind or (Endpoint shl 11) or PacketSize;
  Started := GetTickCount64;
  repeat
    Flags := Status^;
    if (Flags and Halted)<>0 then Break;
    if GetTickCount64-Started>=20 then begin
      Online := False;
      Exit;
    end;
  until False;
  if (Flags and Complete)=0 then Exit;
  Remaining := TransferSize^ and $7ffff;
  if Remaining<=Count then Result := Count-Remaining;
end;

{ EP0 requests read one descriptor or have an empty data stage. }
function Request(Address, PacketSize, Kind, Command, Value, Index, Count: LongWord): Boolean;
var N, Used, PID: LongWord;
begin
  Result := False;
  if not Online or (Count>SizeOf(Buffer)) then Exit;
  Buffer[0] := Kind or (Command shl 8) or (Value shl 16);
  Buffer[1] := Index or (Count shl 16);
  if Packet(Address,0,0,PacketSize,Setup,8)<>8 then Exit;
  if Count=0 then Exit(Packet(Address,0,USBIn,PacketSize,Data1,0)=0);
  Used := 0;
  PID := Data1;
  while Used<Count do begin
    N := Count-Used;
    if N>PacketSize then N := PacketSize;
    if Packet(Address,0,USBIn,PacketSize,PID,N,Used)<>Integer(N) then Exit;
    Inc(Used,N);
    PID := PID xor Data1;
  end;
  Result := Packet(Address,0,0,PacketSize,Data1,0)=0;
end;

function ConfigureHID(Address, Size, Config, Total: Integer): Boolean;
var Offset, Protocol, InterfaceId, Number, PacketSize: Integer;
    Target: ^TPipe;
begin
  Result := False;
  Offset := 0;
  Protocol := 0;
  InterfaceId := 0;
  while Offset+2<=Total do begin
    if (Bytes[Offset]<2) or (Bytes[Offset]>Total-Offset) then Exit;
    case Bytes[Offset+1] of
      4: begin
        { Boot interface, subclass 1. }
        if Bytes[Offset]<9 then Exit;
        if (Bytes[Offset+5]<>3) or (Bytes[Offset+6]<>1) then Exit;
        Protocol := Bytes[Offset+7];
        InterfaceId := Bytes[Offset+2];
      end;
      5: begin
        if Bytes[Offset]<7 then Exit;
        if (Bytes[Offset+2] and $f0)<>$80 then Exit;
        if (Bytes[Offset+3] and 3)<>3 then Exit;
        Number := Bytes[Offset+2] and 15;
        PacketSize := Bytes[Offset+4]+Bytes[Offset+5]*256;
        if (Number=0) or (PacketSize>MaxPacket) then Exit;
        case Protocol of
          Keyboard: begin
            if PacketSize<8 then Exit;
            Target := @Keys;
          end;
          Mouse: begin
            if PacketSize<3 then Exit;
            Target := @PointerPipe;
          end;
          else Exit;
        end;
        if Target^.Address<>0 then Exit;
        if not Request(Address,Size,0,SetConfiguration,Config,0,0) then Exit;
        if not Request(Address,Size,$21,SetProtocol,0,InterfaceId,0) then Exit;
        Target^.Address := Address;
        Target^.Endpoint := Number;
        Target^.PacketSize := PacketSize;
        Target^.Toggle := Data0;
        Exit(True);
      end;
    end;
    Inc(Offset,Bytes[Offset]);
  end;
end;

function Enumerate(Address: Integer): Boolean;
var Size, Config, Total: Integer;
begin
  Result := False;
  if not Request(0,8,$80,GetDescriptor,DescriptorDevice,0,8) then Exit;
  if (Bytes[1]<>1) or (Bytes[0]<8) then Exit;
  Size := Bytes[7];
  if not (Size in [8,16,32,64]) then Exit;
  if (Address=HubAddress) and ((Bytes[4]<>9) or (Size<>HubPacket)) then Exit;
  if not Request(0,Size,0,SetAddress,Address,0,0) then Exit;
  Sleep(2);
  if not Request(Address,Size,$80,GetDescriptor,DescriptorConfig,0,9) then Exit;
  if (Bytes[1]<>2) or (Bytes[0]<>9) then Exit;
  Total := Bytes[2]+Bytes[3]*256;
  Config := Bytes[5];
  if (Config=0) or (Total<9) or (Total>SizeOf(Buffer)) then Exit;
  if Address=HubAddress then Exit(Request(Address,Size,0,SetConfiguration,Config,0,0));
  if not Request(Address,Size,$80,GetDescriptor,DescriptorConfig,0,Total) then Exit;
  Result := ConfigureHID(Address,Size,Config,Total);
end;

{ raspi1ap attaches its HID devices to one full-speed hub. Reset each port
  separately so that only one new device will answer at address zero. }
procedure InitUSB;
var N,I: Integer;
    Image: TBytes;
begin
  if Initialized then Exit;
  Initialized := True;
  if (Port^ and Attached)=0 then Exit;
  AHBConfig^ := 1 shl 5; { DMA, no global USB interrupts }
  Port^ := PortPower or PortReset;
  Sleep(50);
  Port^ := PortPower;
  Sleep(20);
  if (Port^ and (PortEnabled or SpeedMask))<>(PortEnabled or FullSpeed) then Exit;
  Online := True;
  if not Enumerate(HubAddress) then Exit;
  if not Request(HubAddress,HubPacket,$a0,GetDescriptor,DescriptorHub,0,7) then Exit;
  N := Bytes[2];
  if (N<1) or (N>16) then Exit;
  for I:=1 to N do
    if not Request(HubAddress,HubPacket,$23,SetFeature,8,I,0) then Exit; { PORT_POWER }
  Sleep(100);
  for I:=1 to N do begin
    if not Request(HubAddress,HubPacket,$a3,GetStatus,0,I,4) then Exit;
    if (Bytes[0] and 1)=0 then Continue;
    if not Request(HubAddress,HubPacket,$23,SetFeature,4,I,0) then Exit; { PORT_RESET }
    Sleep(20);
    Enumerate(I+1);
  end;
  if (Keys.Address=0) and (PointerPipe.Address=0) then Exit;
  SetLength(Image,SizeOf(DecoderImage));
  Move(DecoderImage,Image[0],Length(Image));
  Decoder := TLoader.load_arm(Image,ArmCLI);
  Decoder.Space.Driver := True;
end;

var
  Pending: TKeyEvents;
  NextKey, KeyCount: Integer;
  MouseReady: Boolean;
  MotionX,MotionY,MouseButtons: Integer;

function Report(var Pipe: TPipe): Integer;
begin
  Result := Packet(Pipe.Address,Pipe.Endpoint,USBIn or InterruptPipe,Pipe.PacketSize,
                   Pipe.Toggle,Pipe.PacketSize);
  if Result>=0 then Pipe.Toggle := Pipe.Toggle xor Data1
  else if (Status^ and Nak)=0 then Pipe.Address := 0;
end;

{ Only the kernel may address the USB controller and its DMA buffer. Copy
  the report while the channel is locked, then enter USR with a private
  mailbox and a timer budget. The driver has no service dispatcher. }
function Decode(var Pipe: TPipe; KeyboardReport: Boolean): Boolean;
var Mail: PHidReport;
    Size: Integer;
begin
  Result := False;
  if Pipe.Address=0 then Exit;
  Mail := Pointer(Decoder.Space.DataBase);
  Inc(CriticalDepth);
  try
    Size := Report(Pipe);
    if KeyboardReport then
    begin
      if Size<>8 then Exit;
      Move(Bytes[0],Mail^.Report[0],8);
    end
    else
    begin
      if Size<3 then Exit;
      Move(Bytes[0],Mail^.Report[0],3);
    end;
  finally
    Dec(CriticalDepth);
  end;
  try
    Decoder.Space.Start(Decoder.Entry,PtrUInt(Mail),Ord(KeyboardReport));
    Result := Decoder.Space.Next=0;
  except
    on E: ECommandError do Result := False;
  end;
  { Quarantine a faulting endpoint or a driver requesting a service. }
  if not Result then Pipe.Address := 0;
end;

function PollKeyboard: Boolean;
var I: Integer;
    Mail: PHidReport;
begin
  Result := (KeyCount=0) and Decode(Keys,True);
  if not Result then Exit;
  Mail := Pointer(Decoder.Space.DataBase);
  if (Mail^.Count<0) or (Mail^.Count>Length(Pending)) then Exit;
  for I:=0 to Mail^.Count-1 do
    if (Mail^.Events[I]<-1) or (Mail^.Events[I]>149) then Exit;
  NextKey := 0;
  Pending := Mail^.Events;
  KeyCount := Mail^.Count;
end;

{ A nested poll during a console switch must not reuse the driver's stack. }
function BeginPoll: Boolean;
begin
  Inc(CriticalDepth);
  Result := Online and (Decoder<>nil) and UserTimerReady and not Polling;
  if Result then Polling := True;
  Dec(CriticalDepth);
end;

procedure FlushKeys;
var I: Integer;
begin
  { Drain complete reports, including releases, until NAK. Keep Previous
    so a key still held across the switch does not become a fresh press. }
  if not BeginPoll then Exit;
  try
    KeyCount := 0;
    for I:=1 to 256 do begin
      if not PollKeyboard then Break;
      KeyCount := 0;
    end;
  finally
    Polling := False;
  end;
end;

procedure PollUSB;
var Mail: PHidReport;
begin
  if not BeginPoll then Exit;
  { Hold at most one boot report per device. Leave further reports at
    the endpoint until the corresponding consumer catches up. }
  try
    PollKeyboard;
    if not MouseReady and Decode(PointerPipe,False) then
    begin
      Mail := Pointer(Decoder.Space.DataBase);
      if (Mail^.Buttons<0) or (Mail^.Buttons>7) or
         (Mail^.DX<Low(ShortInt)) or (Mail^.DX>High(ShortInt)) or
         (Mail^.DY<Low(ShortInt)) or (Mail^.DY>High(ShortInt)) then Exit;
      MouseButtons := Mail^.Buttons;
      MotionX := Mail^.DX;
      MotionY := Mail^.DY;
      MouseReady := True;
    end;
  finally
    Polling := False;
  end;
end;

function KeysQueued: Integer;
begin
  Result := KeyCount;
end;

function MouseQueued: Boolean;
begin
  Result := MouseReady;
end;

function ReadKey(out Code: Integer): Boolean;
begin
  Result := KeyCount<>0;
  if not Result then begin
    Code := 0;
    Exit;
  end;
  Code := Pending[NextKey];
  Inc(NextKey);
  Dec(KeyCount);
end;

function ReadMouse(out DX,DY,Buttons: Integer): Boolean;
begin
  Result := MouseReady;
  if not Result then begin
    DX := 0;
    DY := 0;
    Buttons := 0;
    Exit;
  end;
  DX := MotionX;
  DY := MotionY;
  Buttons := MouseButtons;
  MouseReady := False;
end;

finalization
  Decoder.Free;
end.
