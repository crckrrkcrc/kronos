unit ExBCM2835;
{$mode objfpc}{$H+}
interface

{ BCM2835 ARM physical addresses, as seen by QEMU raspi1ap. The MMU maps
  peripherals at their physical addresses. Device registers are accessed as 32-bit words. }
const
  BCM2835_PERIPHERALS_BASE = $20000000;
  BCM2835_SYSTEM_TIMER_REGS_BASE = BCM2835_PERIPHERALS_BASE+$3000;
  BCM2835_INTERRUPT_REGS_BASE = BCM2835_PERIPHERALS_BASE+$B200;
  BCM2835_MAILBOX0_REGS_BASE = BCM2835_PERIPHERALS_BASE+$B880;
  BCM2835_MAILBOX1_REGS_BASE = BCM2835_PERIPHERALS_BASE+$B8A0;
  BCM2835_PL011_REGS_BASE = BCM2835_PERIPHERALS_BASE+$201000;
  BCM2835_SDHCI_REGS_BASE = BCM2835_PERIPHERALS_BASE+$300000;
  BCM2835_USB_REGS_BASE = BCM2835_PERIPHERALS_BASE+$980000;

  { QEMU exposes system timer compare 2 to the ARM interrupt controller. }
  BCM2835_IRQ_SYSTEM_TIMER_2 = 2;
  BCM2835_SYSTEM_TIMER_CS_2 = 1 shl BCM2835_IRQ_SYSTEM_TIMER_2;

  BCM2835_PL011_DR_DATA = $FF;
  BCM2835_PL011_DR_ERROR = $F00;
  BCM2835_PL011_FR_RXFE = 1 shl 4;
  BCM2835_PL011_FR_TXFF = 1 shl 5;
  BCM2835_PL011_LCRH_FEN = 1 shl 4;
  BCM2835_PL011_LCRH_WLEN8 = 3 shl 5;
  BCM2835_PL011_CR_UARTEN = 1;
  BCM2835_PL011_CR_TXE = 1 shl 8;
  BCM2835_PL011_CR_RXE = 1 shl 9;

  { VideoCore firmware property channel and framebuffer tags. }
  BCM2835_MAILBOX0_CHANNEL_PROPERTYTAGS_ARMVC = 8;
  BCM2835_MAILBOX_STATUS_FULL = $80000000;
  BCM2835_MAILBOX_STATUS_EMPTY = $40000000;
  BCM2835_MBOX_RESPONSE_CODE_SUCCESS = $80000000;
  BCM2835_MBOX_TAG_RESPONSE_CODE = $80000000;
  BCM2835_MBOX_TAG_GET_ARM_MEMORY = $00010005;
  BCM2835_MBOX_TAG_GET_VC_MEMORY = $00010006;
  BCM2835_MBOX_TAG_ALLOCATE_BUFFER = $00040001;
  BCM2835_MBOX_TAG_GET_PITCH = $00040008;
  BCM2835_MBOX_TAG_SET_PHYSICAL_W_H = $00048003;
  BCM2835_MBOX_TAG_SET_VIRTUAL_W_H = $00048004;
  BCM2835_MBOX_TAG_SET_DEPTH = $00048005;
  BCM2835_MBOX_TAG_SET_PIXEL_ORDER = $00048006;
  BCM2835_MBOX_PIXEL_ORDER_BGR = 0;

type
  PBCM2835SystemTimerRegisters = ^TBCM2835SystemTimerRegisters;
  TBCM2835SystemTimerRegisters = record
    CS, CLO, CHI, C0, C1, C2: LongWord;
  end;
  PBCM2835InterruptRegisters = ^TBCM2835InterruptRegisters;
  TBCM2835InterruptRegisters = record
    Pending: array[0..2] of LongWord;
    FIQControl, Enable_IRQs_1, Enable_IRQs_2, EnableBasic, Disable_IRQs_1: LongWord;
  end;
  PBCM2835PL011Registers = ^TBCM2835PL011Registers;
  TBCM2835PL011Registers = record
    DR, RSR: LongWord;
    Reserved: array[0..3] of LongWord;
    FR, Unused, ILPR, IBRD, FBRD, LCRH, CR, IFLS, IMSC: LongWord;
  end;
  PBCM2835MailboxRegisters = ^TBCM2835MailboxRegisters;
  TBCM2835MailboxRegisters = record
    Data: LongWord;  { Read mailbox 0, write mailbox 1. }
    Reserved: array[0..4] of LongWord;
    Status: LongWord;
  end;

{ Boot-time property requests use persistent 16-byte aligned storage.
  The firmware can still write the answer after a timeout. }
function MailboxRequest(Message: Pointer; Bytes: LongWord): Boolean;

implementation
uses SysUtils;

procedure Barrier; assembler; nostackframe;
asm
  mov r0,#0
  mcr p15,#0,r0,cr7,cr10,#5
end;

function MailboxRequest(Message: Pointer; Bytes: LongWord): Boolean;
const
  Inbox: PBCM2835MailboxRegisters = Pointer(BCM2835_MAILBOX0_REGS_BASE);
  Outbox: PBCM2835MailboxRegisters = Pointer(BCM2835_MAILBOX1_REGS_BASE);
var Data,Answer: LongWord;
    Started: QWord;
begin
  Result := False;
  if (PtrUInt(Message) and 15<>0) or (Message=nil) then Exit;
  Data := PtrUInt(Message) or BCM2835_MAILBOX0_CHANNEL_PROPERTYTAGS_ARMVC;
  Started := GetTickCount64;
  while (Outbox^.Status and BCM2835_MAILBOX_STATUS_FULL)<>0 do
    if GetTickCount64-Started>=500 then Exit;
  Barrier;
  Outbox^.Data := Data;
  repeat
    if GetTickCount64-Started>=500 then Exit;
    if (Inbox^.Status and BCM2835_MAILBOX_STATUS_EMPTY)<>0 then Continue;
    Answer := Inbox^.Data;
    if Answer=Data then Break;
  until False;
  Barrier;
  Result := (PLongWord(Message)[0]=Bytes) and
    (PLongWord(Message)[1]=BCM2835_MBOX_RESPONSE_CODE_SUCCESS);
end;

const
  Compare2Offset = PtrUInt(@PBCM2835SystemTimerRegisters(nil)^.C2);
  EnableOffset = PtrUInt(@PBCM2835InterruptRegisters(nil)^.Enable_IRQs_1);
  DisableOffset = PtrUInt(@PBCM2835InterruptRegisters(nil)^.Disable_IRQs_1);
  FlagsOffset = PtrUInt(@PBCM2835PL011Registers(nil)^.FR);
  LineControlOffset = PtrUInt(@PBCM2835PL011Registers(nil)^.LCRH);
  MailboxStatusOffset = PtrUInt(@PBCM2835MailboxRegisters(nil)^.Status);

{$if (SizeOf(TBCM2835SystemTimerRegisters)<>$18) or (Compare2Offset<>$14)}
  {$fatal Incorrect BCM2835 timer layout}
{$endif}
{$if (SizeOf(TBCM2835InterruptRegisters)<>$20) or (EnableOffset<>$10) or (DisableOffset<>$1C)}
  {$fatal Incorrect BCM2835 interrupt layout}
{$endif}
{$if (SizeOf(TBCM2835PL011Registers)<>$3C) or (FlagsOffset<>$18) or (LineControlOffset<>$2C)}
  {$fatal Incorrect PL011 layout}
{$endif}
{$if (SizeOf(TBCM2835MailboxRegisters)<>$1C) or (MailboxStatusOffset<>$18)}
  {$fatal Incorrect BCM2835 mailbox layout}
{$endif}

end.
