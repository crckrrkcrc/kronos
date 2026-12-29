unit ExUserArm;
{$mode objfpc}{$H+}{$B-}
{$if not defined(CPUARM) or not defined(EX_RPI_BARE)}
  {$fatal ExUserArm requires the standalone ARM target}
{$endif}
interface
{$ifdef EX_RPI_CAD}
uses SysUtils, ExCodeTypes;
{$endif}

const
  UserSectionSize = $100000;
  UserCodeLimit = UserSectionSize-$1000;

type
  TProgramProfile = (profileCLI, profileShell, profileAOT);
  TServiceState = (svcReturn, svcRequest, svcInvalid);

  TUserSpace = class
  private
    Allocation,MXAllocation: Pointer;
    FMXBase: PtrUInt;
    FMXWords,MXSections: Integer;
    function LibraryPC(PC: PtrUInt): Boolean; inline;
    procedure MapPrivate(Text,Data: LongWord);
  public
    CodeBase,DataBase: PtrUInt;
    R: array[0..15] of LongWord;
  private
    SavedPSR,SavedFPSCR: LongWord;
    VFP: array[0..15] of QWord;
    FDriver,Published: Boolean;
    FProfile: TProgramProfile;
    FServiceTickUS: LongWord;
  public
    constructor Create;
    destructor Destroy; override;
    function AllocateMX(Words: Integer): PLongInt;
    property MXBase: PtrUInt read FMXBase;
    property MXWords: Integer read FMXWords;
    function Stub(N: Cardinal): Pointer;
    procedure StartProgram(Profile: TProgramProfile; Entry: Pointer; Arg0,Arg1: Cardinal);
    function NextService(out Number: Cardinal): TServiceState;
    procedure Start(Entry: Pointer; Arg0,Arg1: Cardinal);
    function Next: Cardinal;
    property Driver: Boolean read FDriver write FDriver;
  end;

procedure InstallUserMMU;
{$ifdef EX_RPI_CAD}
procedure LoadArmLibrary(const Data: TBytes);
procedure UnloadArmLibrary;
function ArmLibraryEntry(Slot: Integer): Pointer;
procedure BindArmLibrary(Slot: Integer; var Image: TCodeModule);
{$endif}

implementation

uses {$ifndef EX_RPI_CAD}SysUtils,{$endif} ExStdIO, ExRpiTimer, ExArmServices, ExArmShell
  {$ifdef EX_STATIC_UNITS}, ExUserDirect{$endif}
  {$ifdef EX_RPI_CAD}, ExArmFormat, ExArmLibFormat{$endif};

const
  { ARMv6 extended sections, domain 0 in client mode. The normal RAM
    mapping is non-cacheable, so USB DMA keeps using physical addresses. }
  KernelRAM = $1402;             { AP=01 }
  Device = $0416;                { AP=01, XN, device }
  UserText = $1802;              { AP=10, SYS writes, USR reads }
  UserData = $1C12;              { AP=11, XN }
  {$ifdef EX_RPI_CAD}
  LibraryText = $9802;           { APX=1, AP=10, read-only in both modes }
  {$endif}
  TrapSVC = 1;
  TrapIRQ = 2;
  TrapFault = 3;

var
  Table: array[0..4095] of LongWord; external name '__ex_translation';
  KernelStack: Pointer;
  {$ifdef EX_RPI_CAD}
  LibraryBegin,LibraryEnd: PtrUInt;
  {$endif}

procedure EnableMMU(Base: Pointer); assembler; nostackframe;
asm
  mov r1, #0
  mcr p15, #0, r1, cr7, cr10, #4
  mcr p15, #0, r1, cr2, cr0, #2
  mcr p15, #0, r0, cr2, cr0, #0
  mov r2, #1
  mcr p15, #0, r2, cr3, cr0, #0
  mcr p15, #0, r1, cr8, cr7, #0
  mrc p15, #0, r0, cr1, cr0, #0
  bic r0, r0, #0x30000000  // fixed TEX and AP interpretation
  orr r0, r0, #0x800000    // XP enables extended ARMv6 descriptors
  orr r0, r0, #1
  mcr p15, #0, r0, cr1, cr0, #0
  mcr p15, #0, r1, cr7, cr5, #4
end;

procedure InstallUserMMU;
var I: Integer;
begin
  FillChar(Table,SizeOf(Table),0);
  for I:=0 to $1FF do Table[I] := (Cardinal(I) shl 20) or KernelRAM;
  for I:=$200 to $20F do Table[I] := (Cardinal(I) shl 20) or Device;
  EnableMMU(@Table);
end;

procedure Invalidate(Code,Data,MX: PtrUInt; Sections: Integer); assembler; nostackframe;
asm
  mov r12, #0
  mcr p15, #0, r12, cr7, cr10, #4
  mcr p15, #0, r0, cr8, cr7, #1
  mcr p15, #0, r1, cr8, cr7, #1
  cmp r3, #0
  beq .Lflushed
.Lmx:
  mcr p15, #0, r2, cr8, cr7, #1
  add r2, r2, #0x100000
  subs r3, r3, #1
  bne .Lmx
.Lflushed:
  mcr p15, #0, r12, cr7, cr10, #4
  mcr p15, #0, r12, cr7, cr5, #4
end;

procedure PublishCode; assembler; nostackframe;
asm
  mov r0, #0
  mcr p15, #0, r0, cr7, cr10, #4
  mcr p15, #0, r0, cr7, cr5, #0
  mcr p15, #0, r0, cr7, cr5, #6
  mcr p15, #0, r0, cr7, cr5, #4
end;

function SaveMask: Cardinal; assembler; nostackframe;
asm
  mrs r0, cpsr
  cpsid i
end;

procedure RestoreMask(CPSR: LongWord); assembler; nostackframe;
asm
  tst r0, #128
  bne .Ldone
  cpsie i
.Ldone:
end;

{$ifdef EX_RPI_CAD}
{$I exarmlibrary.inc}
{$endif}

{ SYS and USR share r13/r14. Park the kernel SP in privileged memory.
  The exception handlers always see a frame comprising R[0..15], CPSR,
  FPSCR and D0..D15 at offsets 0, 64, 68 and 72. }
function EnterUser(Frame: Pointer): Cardinal; assembler; nostackframe;
asm
  push {r4-r12,lr}
  fstmdbd sp!, {d8-d15}
  fmrx r1, fpscr
  push {r0,r1}
  ldr r1, .Lslot
  str sp, [r1]
  cps #19
  ldr r1, [r0,#64]
  msr spsr_cxsf, r1
  ldr r1, [r0,#68]
  fmxr fpscr, r1
  add r1, r0, #72
  fldmiad r1!, {d0-d15}
  ldr lr, [r0,#60]
  .long 0xe8d07fff  // LDMIA r0, {r0-r14}^
  nop
  movs pc, lr
.Lslot:
  .long KernelStack
end;

procedure SaveUser; assembler; nostackframe;
asm
  // The first two user registers are on a banked exception stack.
  // Never return a privileged exception through a stale user frame.
  mrs r0, spsr
  and r0, r0, #31
  cmp r0, #16
  bne .Lpanic
  ldr r0, .Lslot
  ldr r0, [r0]
  ldr r0, [r0]
  add r0, r0, #8
  .long 0xe8c07ffc  // STMIA r0, {r2-r14}^
  nop
  pop {r2,r3}
  stmdb r0, {r2,r3}
  str lr, [r0,#52]
  mrs r2, spsr
  str r2, [r0,#56]
  fmrx r2, fpscr
  str r2, [r0,#60]
  add r0, r0, #64
  fstmiad r0!, {d0-d15}
  ldr r2, .Lslot
  ldr r3, [r2]
  cps #31
  mov sp, r3
  mov r0, r1
  pop {r2,r3}
  fmxr fpscr, r3
  fldmiad sp!, {d8-d15}
  pop {r4-r12,pc}
.Lslot:
  .long KernelStack
.Lpanic:
  b .Lpanic
end;

procedure UserSVC; assembler; nostackframe; public name 'EX_USER_SVC';
asm
  cpsid if
  push {r0,r1}
  mov r1, #TrapSVC
  b SaveUser
end;

procedure UserIRQ; assembler; nostackframe; public name 'EX_USER_IRQ';
asm
  push {r0,r1}
  mov r1, #TrapIRQ
  b SaveUser
end;

procedure UserFault; assembler; nostackframe; public name 'EX_USER_FAULT';
asm
  cpsid if
  push {r0,r1}
  mov r1, #TrapFault
  b SaveUser
end;

constructor TUserSpace.Create;
var N: Integer;
    P: PLongWord;
begin
  inherited Create;
  if ((PtrUInt(@R) and 7)<>0) or (PtrUInt(@SavedPSR)-PtrUInt(@R)<>64) or
     (PtrUInt(@SavedFPSCR)-PtrUInt(@R)<>68) or (PtrUInt(@VFP)-PtrUInt(@R)<>72) then
    raise Exception.Create('Invalid ARM frame layout');
  Allocation := GetMem(3*UserSectionSize-1);
  if Allocation=nil then raise EOutOfMemory.Create('user memory');
  CodeBase := (PtrUInt(Allocation)+UserSectionSize-1) and not PtrUInt(UserSectionSize-1);
  DataBase := CodeBase+UserSectionSize;
  FillChar(Pointer(CodeBase)^,2*UserSectionSize,0);
  for N:=0 to 127 do
  begin
    P := Stub(N);
    P[0] := $EF000000 or N;  { SVC #N }
    P[1] := $E12FFF1E;       { BX LR }
  end;
end;

destructor TUserSpace.Destroy;
begin
  if MXAllocation<>nil then FreeMem(MXAllocation);
  if Allocation<>nil then FreeMem(Allocation);
  inherited Destroy;
end;

function TUserSpace.AllocateMX(Words: Integer): PLongInt;
var Bytes: PtrUInt;
begin
  if (MXAllocation<>nil) or (Words<=0) or (Words>$08000000 div SizeOf(LongInt)) then
    raise ECommandError.Create('invalid MX workspace');
  { The allocator owns the unaligned prefix and suffix. Only complete,
    cleared sections belong to the process, including the tail padding.
    MX services use the exact word count even in the final section. }
  MXSections := (Words*SizeOf(LongInt)+UserSectionSize-1) div UserSectionSize;
  Bytes := MXSections*UserSectionSize;
  MXAllocation := GetMem(Bytes+UserSectionSize-1);
  if MXAllocation=nil then raise EOutOfMemory.Create('MX workspace');
  FMXBase := (PtrUInt(MXAllocation)+UserSectionSize-1) and not PtrUInt(UserSectionSize-1);
  FMXWords := Words;
  Result := PLongInt(FMXBase);
  FillChar(Result^,Bytes,0);
end;

procedure TUserSpace.MapPrivate(Text,Data: LongWord);
var I: Integer;
    Address: PtrUInt;
begin
  Table[CodeBase shr 20] := CodeBase or Text;
  Table[DataBase shr 20] := DataBase or Data;
  Address := MXBase;
  for I:=1 to MXSections do
  begin
    Table[Address shr 20] := Address or Data;
    Inc(Address,UserSectionSize);
  end;
  Invalidate(CodeBase,DataBase,MXBase,MXSections);
end;

function TUserSpace.LibraryPC(PC: PtrUInt): Boolean;
begin
  {$ifdef EX_RPI_CAD}
  Result := (MXWords>0) and (PC>=LibraryBegin) and (PC<LibraryEnd);
  {$else}
  Result := False;
  {$endif}
end;

function TUserSpace.Stub(N: Cardinal): Pointer;
begin
  if N>127 then raise ECommandError.Create('user fault: service number');
  Result := Pointer(CodeBase+UserCodeLimit+N*8);
end;

procedure TUserSpace.StartProgram(Profile: TProgramProfile; Entry: Pointer; Arg0,Arg1: Cardinal);
begin
  FProfile := Profile;
  Start(Entry,Arg0,Arg1)
end;

function TUserSpace.NextService(out Number: Cardinal): TServiceState;
begin
  { Number alone is ambiguous. The kernel selects the profile before entry.
    Next accepts zero only from Stub(0). Each caller reports its own faults
    and saves its continuation or flushes its output on return. }
  { Kernel mappings and IRQ state are restored here. Keep the stamp across
    repeated AOT entries into the same address space. }
  CheckServiceTick(FServiceTickUS);
  Number := Next;
  if Number=0 then Exit(svcReturn);
  case FProfile of
    profileCLI:
      case Number of
        SysGetEnv..SysListMx, SysChange..SysCopy, SysMove..SysPatch,
        {$ifdef EX_BARE_GUI}SysGui,SysFile,{$endif}
        SysArgumentNumber,SysArgumentValue: Exit(svcRequest);
      end;
    profileShell:
      if Number=SysShell then Exit(svcRequest);
    {$ifdef EX_STATIC_UNITS}
    profileAOT:
      if Number<=Ord(High(TArmOperation))+1 then Exit(svcRequest);
    {$endif}
  end;
  Result := svcInvalid
end;

procedure TUserSpace.Start(Entry: Pointer; Arg0,Arg1: Cardinal);
begin
  if (PtrUInt(Entry) and 3<>0) or
     (((PtrUInt(Entry)<CodeBase) or (PtrUInt(Entry)>=CodeBase+UserCodeLimit)) and
      not LibraryPC(PtrUInt(Entry))) then raise ECommandError.Create('user fault: entry');
  FillChar(R,SizeOf(R),0);
  FillChar(VFP,SizeOf(VFP),0);
  SavedFPSCR := 0;
  SavedPSR := $50;  { USR, FIQ masked, IRQ enabled }
  R[0] := Arg0;
  R[1] := Arg1;
  R[13] := DataBase+UserSectionSize;
  R[14] := PtrUInt(Stub(0));
  R[15] := PtrUInt(Entry);
  if not Published then
  begin
    PublishCode;
    Published := True;
  end;
end;

function TUserSpace.Next: Cardinal;
var Mask,Reason,PC,Instruction: LongWord;
    Ticks: Integer;
begin
  Ticks := 0;
  repeat
    { Switch access rights only with IRQ masked and no task switch.
      The exception return enables IRQ atomically with entry to USR. }
    Mask := SaveMask;
    MapPrivate(UserText,UserData);
    Reason := EnterUser(@R);
    MapPrivate(KernelRAM,KernelRAM);
    if Reason=TrapIRQ then UserTimerIRQ;
    RestoreMask(Mask);
    if Reason=TrapIRQ then
    begin
      if not FDriver then UserCheckpoint;
      Inc(Ticks);
      if FDriver and (Ticks>=2) then raise ECommandError.Create('user fault: driver timeout');
    end;
    PC := R[15];
    if (Reason=TrapFault) or ((SavedPSR and $010002FF)<>$50) or
       (PC and 3<>0) or (((PC<CodeBase) or (PC>=DataBase)) and not LibraryPC(PC)) or
       (R[13]<DataBase) or (R[13]>DataBase+UserSectionSize) or (R[13] and 3<>0) then
      raise ECommandError.Create('user fault: exception or invalid context');
  until Reason=TrapSVC;
  if ((PC<=CodeBase) or (PC>DataBase)) and not LibraryPC(PC-4) then
    raise ECommandError.Create('user fault: invalid SVC address');
  Instruction := PLongWord(PC-4)^;
  Result := Instruction and $FFFFFF;
  if ((Instruction and $0F000000)<>$0F000000) or (Result>127) or
     ((Result=0) and (PC-4<>PtrUInt(Stub(0)))) then
    raise ECommandError.Create('user fault: invalid SVC');
end;

end.
