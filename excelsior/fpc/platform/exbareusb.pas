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

uses ExBCM2835, SysUtils, ExBareTLS;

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
end;

type
  TUsages = array[0..5] of Byte;

var
  Previous: TUsages;
  Pending: array[0..5] of Integer;
  NextKey, KeyCount: Integer;
  CapsLock, MouseReady: Boolean;
  MotionX,MotionY,MouseButtons: Integer;

function KeyCode(Usage, Modifiers: Byte): Integer;
const
  Plain: ShortString = '1234567890'#13#27#8#9' -=[]\#;'''#96',./';
  Shifted: ShortString = '!@#$%^&*()'#13#27#8#9' _+{}|~:"~<>?';
var Shift: Boolean;
begin
  Shift := (Modifiers and $22)<>0;
  case Usage of
    4..29: begin
      if (Modifiers and $11)<>0 then Exit(Usage-3);
      if Shift xor CapsLock then Exit(Ord('A')+Usage-4);
      Exit(Ord('a')+Usage-4);
    end;
    30..56: begin
      if (Usage=43) and Shift then Exit(149);
      if Shift then Exit(Ord(Shifted[Usage-29]));
      Exit(Ord(Plain[Usage-29]));
    end;
    57: CapsLock := not CapsLock;
    58..68: Exit(138+Usage-58);
    69: Exit(-1);
    73: Exit(137);
    74: Exit(134);
    75: Exit(132);
    76: Exit(136);
    77: Exit(135);
    78: Exit(133);
    79: Exit(130);
    80: Exit(131);
    81: Exit(129);
    82: Exit(128);
    84: Exit(Ord('/'));
    85: Exit(Ord('*'));
    86: Exit(Ord('-'));
    87: Exit(Ord('+'));
    88: Exit(13);
    89..97: Exit(Ord('1')+Usage-89);
    98: Exit(Ord('0'));
    99: Exit(Ord('.'));
  end;
  Result := 0;
end;

function Report(var Pipe: TPipe): Integer;
begin
  Result := Packet(Pipe.Address,Pipe.Endpoint,USBIn or InterruptPipe,Pipe.PacketSize,
                   Pipe.Toggle,Pipe.PacketSize);
  if Result>=0 then Pipe.Toggle := Pipe.Toggle xor Data1
  else if (Status^ and Nak)=0 then Pipe.Address := 0;
end;

function PollKeyboard: Boolean;
var I,J,Code: Integer;
    Usage: Byte;
begin
  Result := (Keys.Address<>0) and (KeyCount=0) and (Report(Keys)=8);
  if not Result then Exit;
  { Ignore HID error reports, including key rollover. Only new presses
    become events. A release lets the next press of the same key through. }
  for I:=2 to 7 do
    if Bytes[I] in [1..3] then Exit;
  NextKey := 0;
  for I:=2 to 7 do begin
    Usage := Bytes[I];
    if Usage=0 then Continue;
    J := 0;
    while (J<Length(Previous)) and (Previous[J]<>Usage) do Inc(J);
    if J<Length(Previous) then Continue;
    Code := KeyCode(Usage,Bytes[0]);
    if Code=0 then Continue;
    Pending[KeyCount] := Code;
    Inc(KeyCount);
  end;
  Move(Bytes[2],Previous,SizeOf(Previous));
end;

procedure FlushKeys;
var I: Integer;
begin
  { Drain complete reports, including releases, until NAK. Keep Previous
    so a key still held across the switch does not become a fresh press. }
  Inc(CriticalDepth);
  try
    KeyCount := 0;
    for I:=1 to 256 do begin
      if not PollKeyboard then Break;
      KeyCount := 0;
    end;
  finally
    Dec(CriticalDepth);
  end;
end;

procedure PollUSB;
begin
  if not Online then Exit;
  { Hold at most one boot report per device. Leave further reports at
    the endpoint until the corresponding consumer catches up. }
  Inc(CriticalDepth);
  try
    PollKeyboard;
    if (PointerPipe.Address<>0) and not MouseReady and (Report(PointerPipe)>=3) then begin
      MouseButtons := Bytes[0] and 7;
      MotionX := ShortInt(Bytes[1]);
      MotionY := ShortInt(Bytes[2]);
      MouseReady := True;
    end;
  finally
    Dec(CriticalDepth);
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

end.
