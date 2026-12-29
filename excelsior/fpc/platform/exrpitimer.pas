unit ExRpiTimer;
{$mode objfpc}{$H+}{$B-}
{$if defined(EX_RPI_BARE) and (not defined(EX_QEMU) or (defined(EX_RPI_CAD) and not defined(EX_BARE_GUI)))}
  {$fatal Standalone timer requires QEMURPIA UART or bare GUI}
{$endif}
interface

uses Classes;

type
  TComputeWindow = record
    Id, LowSP, HighSP: PtrUInt;
    TLS: Pointer;
    State: PLongWord;
    FallbackClock: TThreadMethod;
  end;

procedure ExchangeWindow(var Other: TComputeWindow);
procedure StartRpiTimer;
procedure StopRpiTimer;
{$ifdef EX_RPI_BARE}
function WaitForRpiTick: Boolean;
procedure UserTimerIRQ;
procedure UserCheckpoint;
procedure CheckServiceTick(var SeenUS: LongWord);
function UserTimerReady: Boolean;
{$endif}
function RpiClockMS: QWord;
function EnterCompute: Boolean;
procedure LeaveCompute;

implementation

uses {$ifdef EX_RPI_BARE}ExBareTLS, ExBCM2835,
     {$else}GlobalConst, Platform, Threads, GlobalTypes, BCM2835,{$endif}
     SysUtils, ExKronos;

{$ifdef EX_RPI_BARE}
type
  TThreadHandle = PtrUInt;
  TIRQMask = LongWord;
const Interrupts: PBCM2835InterruptRegisters = Pointer(BCM2835_INTERRUPT_REGS_BASE);

function SaveIRQ: TIRQMask; assembler; nostackframe;
asm
  mrs r0, cpsr
  cpsid i
end;

procedure RestoreIRQ(Mask: TIRQMask); assembler; nostackframe;
asm
  tst r0, #128
  bne .Lmasked
  cpsie i
.Lmasked:
end;

procedure DataMemoryBarrier; assembler; nostackframe;
asm
  mov r12, #0
  mcr p15, #0, r12, cr7, cr10, #5
end;
{$endif}

const
  TickHz = 50;
  PeriodUS = 1000000 div TickHz;
  CoreDivider = 4;
  Timer: PBCM2835SystemTimerRegisters = Pointer(BCM2835_SYSTEM_TIMER_REGS_BASE);
  {$ifdef EX_QEMU}
  TimerIRQ = BCM2835_IRQ_SYSTEM_TIMER_2;
  {$else}
  TimerIRQ = BCM2835_IRQ_ARM_TIMER;
  ArmTimer: PBCM2835ARMTimerRegisters = Pointer(BCM2835_TIMER_REGS_BASE);
  TimerBits = BCM2835_ARM_TIMER_CONTROL_TIMER_ENABLED or
    BCM2835_ARM_TIMER_CONTROL_INT_ENABLED;
  {$endif}

var
  Running: Boolean;
  Owner: TThreadHandle;
  Window: TComputeWindow;
  AppsBegin: Byte; external name '__exapps_begin';
  AppsEnd: Byte; external name '__exapps_end';
  Guards: array[0..8192] of LongWord; external name '__exguards_begin';
  GuardsEnd: Byte; external name '__exguards_end';
  LastUS: LongWord;
  ClockMS: QWord;
  {$ifndef EX_QEMU}
  SavedLoad, SavedControl, SavedDivider: LongWord;
  {$endif}

const
  Automatic = 0;
  Graphics = 1;
  Suspended = 2;

function OwnsTLS(Id: TThreadHandle): Boolean;
begin
  {$ifdef EX_RPI_BARE}
  Result := CurrentTLS=Window.TLS;
  {$else}
  Result := PThreadEntry(Id)^.TlsPointer=Window.TLS;
  {$endif}
end;

procedure ExchangeWindow(var Other: TComputeWindow);
var
  Saved: TComputeWindow;
  Mask: TIRQMask;
begin
  Mask := SaveIRQ;
  Saved := Window;
  Window := Other;
  Other := Saved;
  RestoreIRQ(Mask);
end;

procedure Checkpoint(Slot: PLongWord);
begin
  try
    if Assigned(ExTickHook) then ExCheckpoint
    else if Assigned(Window.FallbackClock) then Window.FallbackClock();
  except
    { An exception bypasses the normal return through ResumeCompute. }
    Slot^ := Automatic;
    raise;
  end;
end;

{ RFE consumes the synthetic frame. SP now points to the
  original frame, which can be only word aligned inside a leaf routine. }
procedure ResumeCompute; assembler; nostackframe;
asm
  mov r4, sp
  bic r1, r4, #4
  mov sp, r1
  fstmdbd sp!, {d0-d15}
  fmrx r1, fpscr
  mov r5, r2
  push {r0,r1}
  bl Checkpoint
  pop {r0,r1}
  fmxr fpscr, r1
  fldmiad sp!, {d0-d15}
  cpsid i
  mov sp, r4
  str r5, [r0]
  pop {r0-r12,lr}
  .long 0xf8bd0a00
end;

function IsCall(Instruction: LongWord): Boolean; inline;
begin
  { ARM BL, BLX immediate (both H values), BLX register. }
  Result := ((Instruction and $0F000000)=$0B000000) or
    ((Instruction and $FE000000)=$FA000000) or
    ((Instruction and $0FFFFFF0)=$012FFF30);
end;

function Guarded(Address: PtrUInt): Boolean;
var First, Limit, Mid: LongWord;
begin
  First := 0;
  Limit := Guards[0];
  while First<Limit do
  begin
    Mid := (First+Limit) shr 1;
    if Address<Guards[2*Mid+1] then Limit := Mid
    else if Address>=Guards[2*Mid+2] then First := Mid+1
    else Exit(True);
  end;
  Result := False;
end;

function CanInterrupt(PC: PtrUInt; State: LongWord; Frame: PtrUInt): Boolean;
var FP, Bottom, Depth, First: PtrUInt;
begin
  Result := False;
  if (PC and 3)<>0 then Exit;
  First := PtrUInt(@AppsBegin);
  if (State=Automatic) and ((PC<First) or (PC>=PtrUInt(@AppsEnd))) then Exit;
  if (PC<4) or (PLongWord(PC)^=$E51FF004) or IsCall(PLongWord(PC)^) then Exit;
  if ((State=Graphics) or (PC>First)) and IsCall(PLongWord(PC-4)^) then Exit;
  if Guarded(PC) or Guarded(PLongWord(Frame+52)^) then Exit;
  Bottom := Frame+64;
  FP := PLongWord(Frame+44)^;
  Depth := 0;
  while FP<>0 do
  begin
    if (Depth>=256) or ((FP and 3)<>0) or (FP<Bottom+12) or (FP>Window.HighSP+60) then Exit;
    if Guarded(PLongWord(FP-4)^) then Exit;
    Bottom := FP+4;
    FP := PLongWord(FP-12)^;
    Inc(Depth);
  end;
  Result := True;
end;

{ IRQ mode has banked SP and LR. Keep the SYS frame across the helper call. }
procedure Redirect(Slot: PLongWord; Bottom, Top: PtrUInt); assembler; nostackframe;
asm
  cps #31
  mov r12, sp
  cps #18
  cmp r12, r1
  bcc .Lskip
  cmp r12, r2
  bhi .Lskip
  ldr r2, [r12,#60]
  and r3, r2, #0xbf
  cmp r3, #31
  bne .Lskip
  push {r0,r2,r12,lr}
  ldr r1, [r0]
  ldr r0, [r12,#56]
  mov r2, r12
  bl CanInterrupt
  cmp r0, #0
  pop {r0,r2,r12,lr}
  beq .Lskip
  ldr r1, [r0]
  mov r3, #Suspended
  str r3, [r0]
  sub r12, r12, #64
  str r0, [r12]
  str r1, [r12,#8]
  ldr r3, .Lresume
  str r3, [r12,#56]
  str r2, [r12,#60]
  cps #31
  mov sp, r12
  cps #18
  b .Lskip
.Lresume:
  .long ResumeCompute
.Lskip:
end;

{$push}{$Q-}{$R-}
function DeltaUS(Current, Previous: LongWord): LongWord; inline;
begin
  Result := Current-Previous;
end;

function NextCompare(Previous, Steps: LongWord): LongWord; inline;
begin
  Result := Previous+(Steps+1)*PeriodUS;
end;

{$ifdef EX_RPI_TEST_CONTEXT}
procedure CheckWrap;
var Previous: LongWord;
begin
  Previous := $FFFFB1E0;
  if (DeltaUS($FFFFFFFF,Previous)>=PeriodUS) or
     (NextCompare(Previous,DeltaUS(1,Previous) div PeriodUS)<>20000) then
    raise Exception.Create('Timer rollover');
end;
{$endif}

procedure ArmNext;
var
  Elapsed, Steps: LongWord;
begin
  repeat
    Elapsed := DeltaUS(Timer^.CLO,LastUS);
    Steps := Elapsed div PeriodUS;
    {$ifdef EX_QEMU}
    Timer^.C2 := NextCompare(LastUS,Steps);
    DataMemoryBarrier;
    {$endif}
    Inc(LastUS,Steps*PeriodUS);
    Inc(ClockMS,QWord(Steps)*(1000 div TickHz));

  until DeltaUS(Timer^.CLO,LastUS) < PeriodUS;
end;
{$pop}

{$if defined(EX_QEMU) and defined(EX_RPI_CAD) and not defined(EX_RPI_BARE)}
{$I exrpirecover.inc}
{$endif}

procedure UpdateClock;
begin
  {$ifdef EX_QEMU}
  Timer^.CS := BCM2835_SYSTEM_TIMER_CS_2;
  {$else}
  ArmTimer^.IRQClear := 1;
  {$endif}
  DataMemoryBarrier;
  ArmNext;
  {$if defined(EX_QEMU) and defined(EX_RPI_CAD) and not defined(EX_RPI_BARE)}
  RecoverTimers(Timer^);
  DataMemoryBarrier;
  {$endif}
end;

{$ifdef EX_RPI_BARE}
procedure BareTick;
{$else}
function Tick(CPU: LongWord; Id: TThreadHandle; Param: Pointer): TThreadHandle;
{$endif}
begin
  {$ifndef EX_RPI_BARE}
  Result := Id;
  {$endif}
  UpdateClock;
  {$ifdef EX_RPI_BARE}
  if (CriticalDepth=0) and (Window.Id<>0) and (Window.Id=Owner) and
  {$else}
  if (Id<>0) and (Id=Owner) and (Id=Window.Id) and
  {$endif}
     OwnsTLS(Window.Id) and (Window.State^<>Suspended) then
    Redirect(Window.State,Window.LowSP,Window.HighSP);
end;

{$ifdef EX_RPI_BARE}
{ The IRQ remains masked until its source has been acknowledged. A yield
  may resume a different task, so defer it until SYS has restored CPSR. }
procedure UserTimerIRQ;
begin
  UpdateClock;
end;

function UserTimerReady: Boolean;
begin
  Result := Running;
end;

function CanCheckpointUser: Boolean; inline;
begin
  Result := (CriticalDepth=0) and (Window.Id<>0) and
    (Window.Id=Owner) and OwnsTLS(Window.Id) and (Window.State^<>Suspended);
end;

procedure UserCheckpoint;
begin
  if CanCheckpointUser then Checkpoint(Window.State);
end;

procedure UserIRQ; external name 'EX_USER_IRQ';

{ The 64-byte SYS frame matches Redirect's offsets for r11, LR, PC and
  CPSR. Keep the helper's VFP state on the separate, aligned IRQ stack.
  Redirect can replace the SYS frame with an entry into ResumeCompute. }
procedure BareIRQ; assembler; nostackframe; public name 'EX_BARE_IRQ';
asm
  sub lr, lr, #4
  // USR and SYS share SP. Never store an IRQ frame through a user SP.
  push {r0}
  mrs r0, spsr
  and r0, r0, #31
  cmp r0, #16
  pop {r0}
  beq UserIRQ
  .long 0xf96d051f  // SRSDB sp_sys!, #31
  cpsid i, #31
  push {r0-r12,lr}
  cps #18
  fstmdbd sp!, {d0-d15}
  fmrx r0, fpscr
  push {r0,lr}
  bl BareTick
  pop {r0,lr}
  fmxr fpscr, r0
  fldmiad sp!, {d0-d15}
  cps #31
  pop {r0-r12,lr}
  .long 0xf8bd0a00  // RFEIA sp!
end;
{$endif}

procedure StartRpiTimer;
{$ifdef EX_QEMU}
var Mask: TIRQMask;
{$else}
var Rate: LongWord;
{$endif}
begin
  if Running then Exit;
  if (Guards[0]=0) or (Guards[0]>4096) or
     (PtrUInt(@GuardsEnd)-PtrUInt(@Guards)<>SizeOf(Guards)) then
    raise Exception.Create('Invalid application guard table');
  {$ifdef EX_RPI_TEST_CONTEXT}
  CheckWrap;
  {$endif}
  Owner := ThreadGetCurrent;
  {$ifndef EX_QEMU}
  Rate := ClockGetRate(CLOCK_ID_CORE);
  if (Rate<1000000) or (Rate>1000000000) then raise Exception.Create('Invalid core clock');
  SavedLoad := ArmTimer^.Load;
  SavedControl := ArmTimer^.Control;
  SavedDivider := ArmTimer^.Predivider;
  if (SavedControl and TimerBits)<>0 then raise Exception.Create('ARM timer busy');
  {$endif}
  DataMemoryBarrier;
  LastUS := Timer^.CLO;
  {$ifndef EX_RPI_BARE}
  if RequestExIRQ(0,TimerIRQ,nil,@Tick,nil)<>ERROR_SUCCESS then
    raise Exception.Create('Cannot request timer IRQ');
  {$endif}
  {$ifdef EX_QEMU}
  Mask := SaveIRQ;
  Timer^.CS := BCM2835_SYSTEM_TIMER_CS_2;
  DataMemoryBarrier;
  ArmNext;
  {$ifdef EX_RPI_BARE}
  Interrupts^.Enable_IRQs_1 := 1 shl TimerIRQ;
  DataMemoryBarrier;
  Mask := Mask and not TIRQMask($80);
  {$endif}
  RestoreIRQ(Mask);
  {$else}
  { Divide by four to fit the 23-bit down counter even at 1 GHz. }
  ArmTimer^.Predivider := CoreDivider-1;
  ArmTimer^.Load := Rate div (CoreDivider*TickHz);
  ArmTimer^.IRQClear := 1;
  ArmTimer^.Control := (SavedControl and not BCM2835_ARM_TIMER_CONTROL_PRESCALE)
    or BCM2835_ARM_TIMER_CONTROL_32BIT or TimerBits;
  {$endif}
  DataMemoryBarrier;
  Running := True;
end;

procedure StopRpiTimer;
{$ifdef EX_RPI_BARE}
var Mask: TIRQMask;
{$endif}
begin
  if not Running then Exit;
  {$ifdef EX_RPI_BARE}
  Mask := SaveIRQ;
  {$endif}
  Window.Id := 0;
  {$ifndef EX_QEMU}
  ArmTimer^.Control := SavedControl;
  ArmTimer^.IRQClear := 1;
  ArmTimer^.Predivider := SavedDivider;
  ArmTimer^.Load := SavedLoad;
  DataMemoryBarrier;
  {$endif}
  {$ifdef EX_RPI_BARE}
  Interrupts^.Disable_IRQs_1 := 1 shl TimerIRQ;
  DataMemoryBarrier;
  {$else}
  if ReleaseExIRQ(0,TimerIRQ,nil,@Tick,nil)<>ERROR_SUCCESS then
    raise Exception.Create('Cannot release timer IRQ');
  {$endif}
  {$ifdef EX_QEMU}
  Timer^.CS := BCM2835_SYSTEM_TIMER_CS_2;
  DataMemoryBarrier;
  {$endif}
  Running := False;
  {$ifdef EX_RPI_BARE}
  RestoreIRQ(Mask);
  {$endif}
end;

{$ifdef EX_RPI_BARE}
function IRQEnabled: Boolean; assembler; nostackframe;
asm
  mrs r0, cpsr
  tst r0, #128
  moveq r0, #1
  movne r0, #0
end;

procedure WaitForInterrupt; assembler; nostackframe;
asm
  mov r0, #0
  mcr p15, #0, r0, cr7, cr0, #4
end;

procedure CheckServiceTick(var SeenUS: LongWord);
var Stamp: LongWord;
begin
  { A timer IRQ in a system service can advance the clock while the kernel
    stack is protected. Sample once so a later IRQ stays pending. Only the
    host-clock hook can poll elapsed time without adding a fallback tick. }
  Stamp := LastUS;
  if Stamp=SeenUS then Exit;
  if Running and IRQEnabled and CanCheckpointUser and Assigned(ExTickHook) then
  begin
    SeenUS := Stamp;
    Checkpoint(Window.State);
  end;
end;

function WaitForRpiTick: Boolean;
begin
  { C2 is the only enabled IRQ. QEMU PL011 applies backpressure when its
    FIFO fills, so the next 50 Hz tick can resume the input poll. }
  Result := Running and (CriticalDepth=0) and IRQEnabled;
  if Result then WaitForInterrupt;
end;
{$endif}

function RpiClockMS: QWord;
var Mask: TIRQMask;
begin
  Mask := SaveIRQ;
  Result := ClockMS;
  RestoreIRQ(Mask);
end;

function EnterCompute: Boolean;
begin
  Result := Running and (Window.Id<>0) and (ThreadGetCurrent=Window.Id) and
    OwnsTLS(Window.Id) and Assigned(ExTickHook) and
    (Window.State^=Automatic);
  if Result then Window.State^ := Graphics;
end;

{ Only after successful EnterCompute, on the same process stack. }
procedure LeaveCompute;
begin
  Window.State^ := Automatic;
end;

end.
