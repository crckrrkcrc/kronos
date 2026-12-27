unit ExRpiTimer;
{$mode objfpc}{$H+}{$B-}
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
function RpiClockMS: QWord;
function EnterCompute: Boolean;
procedure LeaveCompute;

implementation

uses GlobalTypes, GlobalConst, Platform, Threads, BCM2835, SysUtils, ExKronos;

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

{ RFE from Ultibo consumes the synthetic frame. SP now points to the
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
var FP, Bottom, Depth: PtrUInt;
begin
  Result := False;
  if (PC and 3)<>0 then Exit;
  if (State=Automatic) and ((PC<PtrUInt(@AppsBegin)) or (PC>=PtrUInt(@AppsEnd))) then Exit;
  if (PC<4) or (PLongWord(PC)^=$E51FF004) or IsCall(PLongWord(PC)^) then Exit;
  if ((State=Graphics) or (PC>PtrUInt(@AppsBegin))) and IsCall(PLongWord(PC-4)^) then Exit;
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

{$if defined(EX_QEMU) and defined(EX_RPI_CAD)}
{$I exrpirecover.inc}
{$endif}

function Tick(CPU: LongWord; Id: TThreadHandle; Param: Pointer): TThreadHandle;
begin
  Result := Id;
  {$ifdef EX_QEMU}
  Timer^.CS := BCM2835_SYSTEM_TIMER_CS_2;
  {$else}
  ArmTimer^.IRQClear := 1;
  {$endif}
  DataMemoryBarrier;
  ArmNext;
  {$if defined(EX_QEMU) and defined(EX_RPI_CAD)}
  RecoverTimers(Timer^);
  DataMemoryBarrier;
  {$endif}
  if (Id<>0) and (Id=Owner) and (Id=Window.Id) and
     (PThreadEntry(Id)^.TlsPointer=Window.TLS) and (Window.State^<>Suspended) then
    Redirect(Window.State,Window.LowSP,Window.HighSP);
end;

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
  if RequestExIRQ(0,TimerIRQ,nil,@Tick,nil)<>ERROR_SUCCESS then
    raise Exception.Create('Cannot request timer IRQ');
  {$ifdef EX_QEMU}
  Mask := SaveIRQ;
  Timer^.CS := BCM2835_SYSTEM_TIMER_CS_2;
  DataMemoryBarrier;
  ArmNext;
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
begin
  if not Running then Exit;
  Window.Id := 0;
  {$ifndef EX_QEMU}
  ArmTimer^.Control := SavedControl;
  ArmTimer^.IRQClear := 1;
  ArmTimer^.Predivider := SavedDivider;
  ArmTimer^.Load := SavedLoad;
  DataMemoryBarrier;
  {$endif}
  if ReleaseExIRQ(0,TimerIRQ,nil,@Tick,nil)<>ERROR_SUCCESS then
    raise Exception.Create('Cannot release timer IRQ');
  {$ifdef EX_QEMU}
  Timer^.CS := BCM2835_SYSTEM_TIMER_CS_2;
  DataMemoryBarrier;
  {$endif}
  Running := False;
end;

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
    (PThreadEntry(Window.Id)^.TlsPointer=Window.TLS) and Assigned(ExTickHook) and
    (Window.State^=Automatic);
  if Result then Window.State^ := Graphics;
end;

{ Only after successful EnterCompute, on the same process stack. }
procedure LeaveCompute;
begin
  Window.State^ := Automatic;
end;

end.
