unit TestRpiContext;
{$mode objfpc}{$H+}
interface
{$ifdef EX_RPI_BARE}
uses osBlockDevice;
procedure CheckRamXD1(const Disk: IBlockDevice);
procedure CheckUpperHeap(AvailableStart: PtrUInt);
{$endif}

procedure CheckRpiContexts;

implementation

uses SysUtils, {$ifdef EX_RPI_BARE}ExBareTLS, ExBareMemory, ExTerminal, osFileSystem,{$else}Threads,{$endif} ExContext, ExKronos, osKernel, osLoader, ExRpiTimer, ExKernel, ExRpiLRK, ExPreemptProbe;

threadvar
  Tag: Integer;

type
  TVfpState = record
    First, Last: QWord;
    Control: LongWord;
  end;

  TProbe = class
    Outer, Inner: TExContext;
    Owner: PtrUInt;
    Started, Cleaned, Resumed: Integer;
    procedure Child;
    procedure Parent;
    procedure Cancelled;
    procedure Alternate(Context: TExContext; Id: Integer);
    procedure First;
    procedure Second;
    procedure CheckAlternation;
    procedure Run;
  end;

procedure Require(Condition: Boolean; const Detail: string);
begin
  if not Condition then raise Exception.Create('ARM context: '+Detail);
end;

procedure LoadState(var State: TVfpState); assembler; nostackframe;
asm
  vldr d8, [r0]
  vldr d15, [r0, #8]
  ldr r1, [r0, #16]
  vmsr fpscr, r1
end;

procedure SaveState(var State: TVfpState); assembler; nostackframe;
asm
  vstr d8, [r0]
  vstr d15, [r0, #8]
  vmrs r1, fpscr
  str r1, [r0, #16]
end;

{$ifdef EX_RPI_BARE}
procedure CheckBareStrings(const Slot: string);
const
  Upper: UnicodeString = #$0410#$0401;
  Lower: UnicodeString = #$0430#$0451;
  Utf8Bytes: array[0..7] of Byte = ($D0,$90,$D0,$B0,$D0,$81,$D1,$91);
var
  Manager: TUnicodeStringManager;
  Decoded: UTF8String;
  Line: string;
  CP: TStandardCodePageEnum;
begin
  GetUnicodeStringManager(Manager);
  with Manager do begin
    for CP := Low(CP) to High(CP) do
      Require(GetStandardCodePageProc(CP)=1252,'standard code page');
    Require((CompareUnicodeStringProc(Upper,Lower,[coIgnoreCase])=0) and
      (CompareUnicodeStringProc(Upper,Lower,[])<>0) and
      (CompareUnicodeStringProc(#$0401,#$0451,[])<>0),'Cyrillic case');
    Require((CompareUnicodeStringProc('','',[])=0) and
      (CompareUnicodeStringProc('','a',[])<0) and
      (CompareUnicodeStringProc('a','ab',[])<0) and
      (CompareUnicodeStringProc('a'#0'b','a'#0'c',[])<0),'Unicode lengths');
    Require((CompareStrAnsiStringProc('','')=0) and
      (CompareStrAnsiStringProc('','a')<0) and
      (CompareStrAnsiStringProc('ab','a')>0) and
      (CompareStrAnsiStringProc('a'#0'b','a'#0'c')<0) and
      (CompareStrAnsiStringProc('same','same')=0),'ANSI string lengths');
    Require((StrCompAnsiStringProc('a'#0'b','a'#0'c')=0) and
      (StrLCompAnsiStringProc('a'#0'b','a'#0'c',3)=0) and
      (StrLCompAnsiStringProc('ab','ac',0)=0) and
      (StrLCompAnsiStringProc('ab','ac',1)=0) and
      (StrLCompAnsiStringProc('ab','ac',2)<0),'ANSI limits');
  end;
  Decoded := DecodeKOI8(TBytes.Create($E1,$C1,$B3,$A3),0,4);
  Require((Length(Decoded)=SizeOf(Utf8Bytes)) and
    CompareMem(@Decoded[1],@Utf8Bytes,SizeOf(Utf8Bytes)),'KOI8-R bytes');
  Require((TextRec(Input).Mode=fmInput) and (TextRec(Output).Mode=fmOutput) and
    (TextRec(ErrOutput).Mode=fmOutput) and (TextRec(StdOut).Mode=fmOutput) and
    (TextRec(StdErr).Mode=fmOutput),'standard streams');
  {$ifdef embedded}
  Require((@StdOut=@Output) and (@StdErr=@ErrOutput),'embedded text aliases');
  {$endif}
  Write(Output,'RTL '); Flush(Output);
  Write(ErrOutput,Slot); Flush(ErrOutput);
  Write(StdOut,' input'); Flush(StdOut);
  WriteLn(StdErr,' requested'); Flush(StdErr);
  ReadLn(Input,Line);
  Require(Line=Slot,'RTL input');
end;
{$endif}

procedure TProbe.Child;
var
  Expected, Actual: TVfpState;
  Local: string;
begin
  Require((Tag=0) and (ThreadGetCurrent=Owner),'child entry');
  {$ifdef EX_RPI_BARE}
  Require((CurrentTLS<>nil) and (GetCurrentThreadID=PtrUInt(CurrentTLS)) and
    (ThreadID=GetCurrentThreadID),'process TLS slot');
  CheckBareStrings('child');
  {$endif}
  try
    Outer.YieldToHost;
    raise Exception.Create('foreign yield accepted');
  except
    on E: Exception do
      if E.Message<>'Invalid process yield' then raise;
  end;
  Tag := 2;
  Local := IntToStr(Tag);
  Expected.First := $123456789ABCDEF0;
  Expected.Last := $76543210FEDCBA98;
  Expected.Control := $400000;
  try
    raise Exception.Create('child exception');
  except
    on E: Exception do begin
      LoadState(Expected);
      Inner.YieldToHost;
      SaveState(Actual);
      Require((Actual.First=Expected.First) and (Actual.Last=Expected.Last)
        and (Actual.Control=Expected.Control),'child VFP');
      Require((Tag=2) and (Local='2') and (ThreadGetCurrent=Owner),'child resume');
      Require((ExceptObject=E) and (E.Message='child exception'),'exception');
      raise;
    end;
  end;
end;

procedure TProbe.Parent;
var
  Expected, Actual: TVfpState;
begin
  Require((Tag=0) and (ThreadGetCurrent=Owner),'parent entry');
  Tag := 1;
  Expected.First := 11;
  Expected.Last := 12;
  Expected.Control := $800000;
  LoadState(Expected);
  Inner.RunSlice;
  SaveState(Actual);
  Require((Actual.First=11) and (Actual.Last=12) and
    (Actual.Control=Expected.Control),'parent VFP');
  Require((Tag=1) and not Inner.Done,'nested yield');
  Outer.YieldToHost;
  Require((Tag=1) and (ThreadGetCurrent=Owner),'parent resume');
  Inner.RunSlice;
  Require(Inner.Done and (Inner.Error='Exception: child exception'),'child error');
end;

procedure TProbe.Cancelled;
begin
  Inc(Started);
  try
    Outer.YieldToHost;
    Inc(Resumed);
  finally
    Inc(Cleaned);
  end;
end;

procedure TProbe.Alternate(Context: TExContext; Id: Integer);
var
  Count: Integer;
begin
  Require(Tag=0,'initial TLS');
  Tag := Id;
  for Count := 1 to 1000 do begin
    if Count=500 then Sleep(1);
    Context.YieldToHost;
    Require((Tag=Id) and (ThreadGetCurrent=Owner),'alternating TLS');
    Inc(Tag,2);
    Inc(Id,2);
  end;
end;

procedure TProbe.First;
begin
  Alternate(Outer,1);
end;

procedure TProbe.Second;
begin
  Alternate(Inner,2);
end;

procedure TProbe.CheckAlternation;
var
  I: Integer;
begin
  Outer := TExContext.Create(@First);
  try
    Inner := TExContext.Create(@Second);
    try
      for I := 1 to 1000 do begin
        Outer.RunSlice;
        Inner.RunSlice;
        Require((Tag=3) and not Outer.Done and not Inner.Done,'alternating yield');
      end;
      Outer.RunSlice;
      Inner.RunSlice;
      Require(Outer.Done and Inner.Done and (Outer.Error='') and (Inner.Error=''),
        'alternating completion');
    finally
      Inner.Free;
    end;
  finally
    Outer.Free;
  end;
end;

procedure TProbe.Run;

  procedure CheckStackLimit(StackWords: Integer);
  var
    Context: TExContext;
  begin
    try
      Context := TExContext.Create(@Cancelled,StackWords);
    except
      on ERangeError do Exit;
    end;
    Context.Free;
    raise Exception.Create('oversized stack accepted');
  end;

var
  I, OldTag: Integer;
  Original, Actual: TVfpState;
begin
  Owner := ThreadGetCurrent;
  OldTag := Tag;
  SaveState(Original);
  try
    Tag := 3;
    Inner := TExContext.Create(@Child);
    try
      Outer := TExContext.Create(@Parent);
      try
        Outer.RunSlice;
        SaveState(Actual);
        Require((Actual.First=Original.First) and (Actual.Last=Original.Last)
          and (Actual.Control=Original.Control),'host VFP');
        Require((Tag=3) and not Outer.Done,'host yield '+Outer.Error);
        Outer.RunSlice;
        Require(Outer.Done and (Outer.Error=''),'parent '+Outer.Error);
      finally
        Outer.Free;
      end;
    finally
      Inner.Free;
    end;
    Outer := TExContext.Create(@Cancelled);
    try
      Outer.Terminate;
      Outer.RunSlice;
      Require(Outer.Done and (Outer.Error=''),'terminate before start');
    finally
      Outer.Free;
    end;
    Require(Started=0,'cancel before start');
    CheckStackLimit($3FFFFBFE);
    CheckStackLimit(High(Integer));
    CheckStackLimit((High(SizeInt)-7) div 4+1);
    CheckAlternation;
    for I := 1 to 8 do begin
      Outer := TExContext.Create(@Cancelled);
      try
        Outer.RunSlice;
        if Odd(I) then begin
          Outer.Terminate;
          Outer.RunSlice;
          Require(Outer.Done and (Outer.Error=''),'terminate after yield');
        end;
      finally
        Outer.Free;
      end;
      Require((Started=I) and (Cleaned=I) and (Resumed=0) and (Tag=3),'cancel');
    end;
  finally
    LoadState(Original);
    Tag := OldTag;
  end;
end;

type
  TTickMode = (ClosedWindow, NegativePriority, OpenWindow);

  TTickProbe = class
    K: TKernel;
    A, B: process;
    Mode: TTickMode;
    Progress: array[0..1] of Integer;
    Valid: array[0..1] of Boolean;
    procedure Worker;
    procedure Run(TestMode: TTickMode);
  end;

procedure TTickProbe.Worker;
var
  Id, I, Round: Integer;
  Expected, Actual: TVfpState;
  {$ifdef EX_RPI_BARE}
  Block: PByte;
  {$endif}
begin
  Id := Ord(K.active=B);
  Tag := 100+Id;
  {$ifdef EX_RPI_BARE}
  if Mode=OpenWindow then begin
    Block := GetMem(257);
    Require(Block<>nil,'worker allocation');
    FillChar(Block^,257,Tag);
  end;
  {$endif}
  if (Mode=NegativePriority) and (Id=0) then K.set_prio(A,-1);
  Expected.First := 101+Id;
  Expected.Last := 201+Id;
  Expected.Control := LongWord(Id+1) shl 22;
  Round := 0;
  LoadState(Expected);
    if Mode=ClosedWindow then begin
      for I := 1 to 5000000 do Inc(Round);
      Progress[Id] := Ord(Round=5000000);
    end else
      AdvanceRounds(Progress[Id],Progress[1-Id],Id);
    SaveState(Actual);
  Valid[Id] := (Tag=100+Id) and (Actual.First=Expected.First) and
    (Actual.Last=Expected.Last) and (Actual.Control=Expected.Control);
  {$ifdef EX_RPI_BARE}
  if Mode=OpenWindow then begin
    for I := 0 to 256 do
      if Block[I]<>100+Id then Valid[Id] := False;
    FreeMem(Block);
  end;
  {$endif}
  if (Id=0) and (Mode<>OpenWindow) then Valid[0] := Valid[0] and (Progress[1]=0);
end;

procedure TTickProbe.Run(TestMode: TTickMode);
var
  Before: QWord;
begin
  Mode := TestMode;
  K := TKernel.Create;
  try
    Require(K.make_process(A,@Worker,4096)=0,'timer process A');
    Require(K.make_process(B,@Worker,4096)=0,'timer process B');
    K.start(A);
    K.start(B);
    Before := RpiClockMS;
    K.dispatch;
    Require(Valid[0] and Valid[1],'timer TLS/VFP or priority');
    Require(((Mode=ClosedWindow) or (K.timer>0)) and (RpiClockMS>Before),'timer progress');
    if Mode=OpenWindow then
      Require((Progress[0]=4) and (Progress[1]=4),'repeated preemption')
    else
      Require((Progress[0]=1) and (Progress[1]=1),'unexpected preemption');
  finally
    K.Free;
  end;
end;

type
  TCancelWork = class(TInterfacedObject, IExWork)
    Count, Cleanups, OuterCleanups, DelayCount: Integer;
    Finished: Boolean;
    procedure Execute(K: TExKernel);
  end;

procedure TCancelWork.Execute(K: TExKernel);
begin
  try
    try
      Compute(Count);
      Finished := True;
    finally
      Inc(Cleanups);
    end;
  finally
    while DelayCount<5000000 do Inc(DelayCount);
    Inc(OuterCleanups);
  end;
end;

type
  TMaskedWork = class(TInterfacedObject, IExWork)
    Count: Integer;
    Deferred, Finished: Boolean;
    procedure Execute(K: TExKernel);
  end;

procedure TMaskedWork.Execute(K: TExKernel);
begin
  K.DisableSwitch;
  try
    K.DisableSwitch;
    try
      Compute(Count);
    finally
      K.EnableSwitch;
    end;
    Deferred := Count=5000000;
  finally
    K.EnableSwitch;
  end;
  Finished := True;
end;

procedure ReadyPeer(K: TExKernel; Arg: TExWord);
begin
end;

type
  TLRKWork = class(TInterfacedObject, IExWork)
    Finished: Boolean;
    procedure Execute(K: TExKernel);
  end;

procedure TLRKWork.Execute(K: TExKernel);
begin
  CheckLRKFirst;
  Finished := True;
end;

procedure CheckLRKPreemption;
var
  K: TExKernel;
  Work: TLRKWork;
  KeepAlive: IExWork;
begin
  K := TExKernel.Create(clockHost);
  try
    Work := TLRKWork.Create;
    KeepAlive := Work;
    K.StartThread(KeepAlive,nil,4096);
    K.Spawn(@ReadyPeer);
    Require(K.Step and not Work.Finished and (K.LiveCount=2),'IRQ during LRK');
    Require(K.Step and not Work.Finished and (K.LiveCount=1),'LRK ready peer');
    K.Run;
    Require(Work.Finished and (K.LiveCount=0),'LRK completion');
  finally
    K.Free;
  end;
  WriteLn('ARM LRK preemption OK');
end;
type
  TCleanupWork = class(TInterfacedObject, IExWork)
    Started, Finished, Count, BeforeCount: Integer;
    Interrupted, SawBefore, TimedOut: Boolean;
    procedure Execute(K: TExKernel);
  end;

procedure TCleanupWork.Execute(K: TExKernel);
begin
  Compute(BeforeCount);
  RunCleanup(Started,Finished,Count);
end;

var
  CleanupWork: TCleanupWork;

procedure ObserveCleanup(K: TExKernel; Arg: TExWord);
var
  I: Integer;
begin
  for I := 1 to 1000 do begin
    if CleanupWork.Finished<>0 then Exit;
    if CleanupWork.Started=0 then
      CleanupWork.SawBefore := True
    else
      CleanupWork.Interrupted := True;
    K.Delay(0);
  end;
  CleanupWork.TimedOut := CleanupWork.Finished=0;
end;

procedure CheckCleanup(Clock: TClockMode);
var
  K: TExKernel;
  KeepAlive: IExWork;
begin
  K := TExKernel.Create(Clock);
  try
    CleanupWork := TCleanupWork.Create;
    KeepAlive := CleanupWork;
    K.StartThread(KeepAlive,nil,4096);
    K.Spawn(@ObserveCleanup);
    Require(K.Step,'cleanup start');
    if Clock=clockManual then
      Require(CleanupWork.Finished=1,'manual clock switch');
    K.Run;
    Require(not CleanupWork.TimedOut,'cleanup observer timeout');
    if Clock=clockHost then
      Require(CleanupWork.SawBefore,'peer before cleanup');
    Require(not CleanupWork.Interrupted,'peer during cleanup');
    Require((CleanupWork.Started=1) and (CleanupWork.Finished=1) and
      (CleanupWork.Count=5000000) and (K.LiveCount=0),'cleanup completion');
  finally
    K.Free;
    CleanupWork := nil;
  end;
end;

type
  TNativeProbe = class
    Kernel: TKernel;
    Loader: TLoader;
    Completed: Boolean;
    procedure Start;
    procedure Run;
  end;

var
  NativeRounds: array[0..1] of Integer;

procedure NativeWorker(K: TExKernel; Id: TExWord);
begin
  AdvanceRounds(NativeRounds[Id],NativeRounds[1-Id],Id);
end;

procedure NativeShell(K: TExKernel; Arg: TExWord);
var
  Done: TExSignal;
begin
  Done := K.NewSignal;
  K.Spawn(@NativeWorker,0,Done);
  K.Spawn(@NativeWorker,1,Done);
  Done.Wait;
  Done.Wait;
end;

procedure TNativeProbe.Start;
var
  Host: TExKernel;
begin
  Host := TExKernel.Create(clockHost);
  try
    Host.Attach(Kernel,Loader);
    Host.Spawn(@NativeShell);
    Host.Run;
    Completed := Host.LiveCount=0;
  finally
    Host.Free;
  end;
end;

procedure TNativeProbe.Run;
var
  Task: task_ptr;
begin
  NativeRounds[0] := 0;
  NativeRounds[1] := 0;
  Kernel := TKernel.Create;
  try
    Loader := TLoader.Create(Kernel);
    try
      Require(Kernel.create_task(Task,Kernel.task0)=ok,'native task');
      Require(Loader.load_native(Task,'shell',@Start)=ok,'native load');
      Require(Loader.run(Task,4096)=ok,'native run');
      Kernel.send(Task.inp[sig_start]^);
      Kernel.dispatch;
      Require(Completed and (Task.status=killed) and (Task.main.failure='') and
        (NativeRounds[0]=4) and (NativeRounds[1]=4),'native rounds');
      Kernel.close(Task);
      Kernel.dispatch;
    finally
      Loader.Free;
    end;
  finally
    Kernel.Free;
  end;
end;

procedure CheckMasked;
var
  K: TExKernel;
  Work: TMaskedWork;
  KeepAlive: IExWork;
begin
  K := TExKernel.Create(clockHost);
  try
    Work := TMaskedWork.Create;
    KeepAlive := Work;
    K.StartThread(KeepAlive,nil,4096);
    K.Spawn(@ReadyPeer);
    Require(K.Step and Work.Deferred and (Work.Count=5000000) and
      not Work.Finished,'nested mask');
    Require(K.Step and (K.LiveCount=1) and not Work.Finished,'deferred peer');
    K.Run;
    Require(Work.Finished and (K.LiveCount=0),'unmasked completion');
  finally
    K.Free;
  end;
end;

procedure CheckTickCancel;
var
  K: TExKernel;
  Work: TCancelWork;
  KeepAlive: IExWork;
  P: TExProcess;
begin
  K := TExKernel.Create(clockHost);
  try
    Work := TCancelWork.Create;
    KeepAlive := Work;
    P := K.StartThread(KeepAlive,nil,4096);
    K.Spawn(@ReadyPeer);
    Require(K.Step and not Work.Finished and (K.LiveCount=2),'IRQ before cancel');
    K.CancelThread(P);
    Require((Work.Cleanups=1) and (Work.OuterCleanups=1) and (Work.DelayCount=5000000) and not Work.Finished and (K.LiveCount=1),'IRQ cancel');
    K.Run;
    Require(K.LiveCount=0,'ready peer completion');
  finally
    K.Free;
  end;
end;

procedure CheckTicks;
var
  Mode: TTickMode;
  Probe: TTickProbe;
  Before, Elapsed: QWord;
  {$ifdef EX_RPI_BARE}
  Started: QWord;
  {$endif}
begin
  StopRpiTimer;
  try
    Before := RpiClockMS;
    {$ifdef EX_RPI_BARE}
    Started := GetTickCount64;
    {$endif}
    Sleep(60);
    {$ifdef EX_RPI_BARE}
    Require(GetTickCount64-Started>=60,'system clock without scheduler timer');
    {$ifdef embedded}
    Require(Trunc(Now)=Trunc(EncodeDate(1986,1,1)),'embedded clock epoch');
    {$endif}
    {$endif}
    Require(RpiClockMS=Before,'timer stop');
  finally
    StartRpiTimer;
  end;
  Before := RpiClockMS;
  Sleep(200);
  Elapsed := RpiClockMS-Before;
  Require((Elapsed>=180) and (Elapsed<=240) and (Elapsed mod 20=0),'50 Hz');
  WriteLn('ARM timer cancel');
  Flush(Output);
  for Mode := ClosedWindow to NegativePriority do begin
    WriteLn('ARM timer mode ',Ord(Mode));
    Flush(Output);
    Probe := TTickProbe.Create;
    try
      Probe.Run(Mode);
    finally
      Probe.Free;
    end;
  end;
  CheckCleanup(clockHost);
  CheckCleanup(clockManual);
  with TNativeProbe.Create do
  try
    Run;
  finally
    Free;
  end;
  WriteLn('ARM native preemption OK');
  Flush(Output);
  CheckMasked;
  CheckTickCancel;
  CheckLRKPreemption;
  WriteLn('ARM preemption OK');
end;

{$ifdef EX_RPI_BARE}
procedure CheckHeapFragmentation;
const
  Count = 20000;
var
  Blocks: array of PByte;
  I, J, Size: Integer;
  Before, After: TFPCHeapStatus;
begin
  Before := GetFPCHeapStatus;
  SetLength(Blocks,Count);
  for I := 0 to Count-1 do begin
    Blocks[I] := GetMem(8);
    Require(Blocks[I]<>nil,'small heap block');
    FillChar(Blocks[I]^,8,Byte(I));
  end;
  for I := 0 to Count div 2-1 do FreeMem(Blocks[2*I]);
  for I := 0 to Count div 2-1 do begin
    Blocks[2*I] := GetMem(16);
    Require(Blocks[2*I]<>nil,'fragmented heap allocation');
    FillChar(Blocks[2*I]^,16,Byte(2*I));
  end;
  for I := 0 to Count-1 do begin
    if Odd(I) then Size := 8 else Size := 16;
    for J := 0 to Size-1 do
      Require(Blocks[I][J]=Byte(I),'fragmented heap data');
    FreeMem(Blocks[I]);
  end;
  SetLength(Blocks,0);
  After := GetFPCHeapStatus;
  Require((Before.CurrHeapUsed=After.CurrHeapUsed) and
    (Before.CurrHeapFree=After.CurrHeapFree),'fragmented heap accounting');
end;

var
  BssEnd: Byte; external name '_bss_end';
  HeapLimit: Byte; external name '__ex_heap_limit';

procedure CheckUpperHeap(AvailableStart: PtrUInt);
const
  MiB = 1024*1024;
var
  Info: TBoardMemory;
  Before,After: TFPCHeapStatus;
  P: PByte;
  Bytes: PtrUInt;
begin
  Require(DecodeMemory(0,192*MiB,192*MiB,64*MiB,Info) and
    (Info.Physical=256*MiB),'256 MiB board');
  Require(DecodeMemory(0,448*MiB,448*MiB,64*MiB,Info) and
    (Info.Physical=512*MiB),'512 MiB board');
  Require(DecodeMemory(0,192*MiB,224*MiB,32*MiB,Info) and
    (Info.Physical=0),'unreported physical range');
  Require(not DecodeMemory(1,192*MiB,192*MiB,64*MiB,Info),'non-zero ARM base');
  Require(not DecodeMemory(0,64*MiB,192*MiB,64*MiB,Info),'ARM below boot stacks');
  Require(not DecodeMemory(0,224*MiB,192*MiB,64*MiB,Info),'overlapping video memory');
  Require(not DecodeMemory(0,448*MiB,448*MiB,High(Cardinal),Info),'video overflow');
  Require(not DecodeMemory(0,448*MiB,448*MiB,0,Info),'empty video memory');
  Info := BoardMemory;
  Before := GetFPCHeapStatus;
  Require(Info.Arm>AvailableStart,'ARM memory above XD1');
  Require(Before.CurrHeapSize=PtrUInt(@HeapLimit)-((PtrUInt(@BssEnd)+7) and not PtrUInt(7))+
    Info.Arm-AvailableStart,'expanded heap size');
  { Request the entire upper span, including its two-word block header.
    Touch both ends and force a split followed by coalescing on release. }
  Bytes := Info.Arm-AvailableStart-2*SizeOf(PtrUInt);
  P := GetMem(Bytes);
  Require((P<>nil) and (PtrUInt(P)>=AvailableStart) and
    (PtrUInt(P)+Bytes=Info.Arm),'upper allocation boundaries');
  P[0] := $BA;
  P[Bytes-1] := $ED;
  Require((P[0]=$BA) and (P[Bytes-1]=$ED),'upper region readback');
  Require(ReAllocMem(P,Bytes div 2)<>nil,'upper region split');
  Require((ReAllocMem(P,Bytes)<>nil) and (P[0]=$BA),'upper region coalescing');
  FreeMem(P);
  After := GetFPCHeapStatus;
  Require((Before.CurrHeapSize=After.CurrHeapSize) and
    (Before.CurrHeapUsed=After.CurrHeapUsed) and
    (Before.CurrHeapFree=After.CurrHeapFree),'upper region release');
  WriteLn('ARM upper heap OK');
end;

procedure CheckBareHeap;
const
  BoundarySizes: array[0..2] of PtrUInt = (240,248,256);
var
  Before, After: TFPCHeapStatus;
  P, Guard, Left, Middle, Right: Pointer;
  Size, Depth: PtrUInt;
  I: Integer;
begin
  Depth := CriticalDepth;
  Before := GetFPCHeapStatus;
  { The embedded RTL must keep the allocator installed before InitTLS. }
  Require(Before.CurrHeapSize=PtrUInt(@HeapLimit)-((PtrUInt(@BssEnd)+7) and not PtrUInt(7)),
    'kernel heap after RTL startup');
  Require(Before.CurrHeapSize=Before.CurrHeapUsed+Before.CurrHeapFree,'heap totals');
  FreeMem(nil);
  P := GetMem(0);
  Require((P<>nil) and (MemSize(P)>0) and (PtrUInt(P) mod 8=0),'minimum heap block');
  FreeMem(P);
  P := AllocMem(27);
  Require((P<>nil) and (PtrUInt(P) mod 8=0) and (MemSize(P)>=27),'aligned allocation');
  for I := 0 to 26 do Require(PByte(P)[I]=0,'AllocMem clearing');
  FillChar(P^,27,$A5);
  Guard := GetMem(17);
  Require((Guard<>nil) and (PtrUInt(Guard) mod 8=0),'heap guard block');
  Require(ReAllocMem(P,8193)<>nil,'heap growth');
  for I := 0 to 26 do Require(PByte(P)[I]=$A5,'heap growth data');
  Require(ReAllocMem(P,13)<>nil,'heap shrink');
  Left := P;
  Require(GetMem(High(PtrUInt))=nil,'heap size overflow');
  Require(GetMem(Before.CurrHeapSize)=nil,'heap exhaustion');
  Require(ReAllocMem(P,High(PtrUInt))=nil,'reallocation overflow');
  Require(P=Left,'heap pointer after overflow');
  Require(ReAllocMem(P,Before.CurrHeapSize)=nil,'reallocation exhaustion');
  Require(P=Left,'heap pointer after exhaustion');
  for I := 0 to 12 do Require(PByte(P)[I]=$A5,'heap shrink and failed growth data');
  ReAllocMem(P,0);
  Require(P=nil,'zero size reallocation');
  FreeMem(Guard,17);
  CheckHeapFragmentation;
  Left := GetMem(240);
  Middle := GetMem(248);
  Right := GetMem(256);
  Require((Left<>nil) and (Middle<>nil) and (Right<>nil),'heap boundary guards');
  FreeMem(Middle);
  P := GetMem(248);
  Require(P=Middle,'heap span 256 reuse');
  Guard := GetMem(248);
  Require((Guard<>nil) and (Guard<>P),'heap span 256 fallback');
  FreeMem(Guard);
  FreeMem(P);
  FreeMem(Right);
  FreeMem(Left);
  for Size in BoundarySizes do begin
    P := GetMem(Size);
    Require((P<>nil) and (MemSize(P)>=Size),'heap size class boundary');
    FillChar(P^,Size,$A5);
    FreeMem(P);
  end;

  { Three quarters leave less than one block free after header costs.
    A larger request then needs two adjacent blocks to be merged. }
  Size := Before.CurrHeapFree div 4;
  Left := GetMem(Size);
  Middle := GetMem(Size);
  Right := GetMem(Size);
  Require((Left<>nil) and (Middle<>nil) and (Right<>nil),'heap split');
  FreeMem(Middle);
  P := GetMem(Size);
  Require(P=Middle,'heap reuse');
  FreeMem(Left);
  FreeMem(P);
  P := GetMem(Size+Size div 2);
  Require(P<>nil,'heap coalescing');
  FreeMem(P);
  FreeMem(Right);
  After := GetFPCHeapStatus;
  Require((Before.CurrHeapSize=After.CurrHeapSize) and
    (Before.CurrHeapUsed=After.CurrHeapUsed) and
    (Before.CurrHeapFree=After.CurrHeapFree),'heap accounting after release');
  Require(CriticalDepth=Depth,'heap critical depth');
end;

procedure CheckBareRTL;
var
  Event: PEventState;
  Section: TRTLCriticalSection;
  Depth: SizeUInt;
begin
  Require((CurrentTLS<>nil) and (ThreadID=GetCurrentThreadID),'kernel TLS slot');
  CheckBareStrings('kernel');
  Depth := CriticalDepth;
  InitCriticalSection(Section);
  try
    EnterCriticalSection(Section);
    try
      Require(CriticalDepth=Depth+1,'RTL critical section');
      CheckBareHeap;
    finally
      LeaveCriticalSection(Section);
    end;
  finally
    DoneCriticalSection(Section);
  end;
  Require(CriticalDepth=Depth,'RTL critical section release');
  Event := BasicEventCreate(nil,False,False,'');
  try
    Require(BasicEventWaitFor(0,Event)=1,'unset RTL event');
    BasicEventSetEvent(Event);
    Require(BasicEventWaitFor(0,Event)=0,'signalled RTL event');
    Require(BasicEventWaitFor(0,Event)=1,'auto-reset RTL event');
  finally
    BasicEventDestroy(Event);
  end;
end;
{$endif}

procedure CheckRpiContexts;
var
  Probe: TProbe;
begin
  {$ifdef EX_RPI_BARE}
  CheckBareRTL;
  {$endif}
  with TTickProbe.Create do
  try
    Run(OpenWindow);
  finally
    Free;
  end;
  WriteLn('ARM application preemption OK');
  {$ifdef EX_RPI_BARE}
  WriteLn('ARM heap OK');
  {$endif}
  Flush(Output);
  Probe := TProbe.Create;
  try
    Probe.Run;
  finally
    Probe.Free;
  end;
  CheckTicks;
  WriteLn('ARM contexts OK');
  Flush(Output);
end;

{$ifdef EX_RPI_BARE}
type
  TUartProbe = class(TInterfacedObject,IExWork)
    Passed: Boolean;
    Failure: string;
    procedure Execute(K: TExKernel);
  end;

procedure TUartProbe.Execute(K: TExKernel);
var Attempt, N: Integer;
    Ch: Byte;
begin
  Require(K.WaitIODel(StdInputHandle,ioReadable,1)=WaitTimeout,'idle UART timeout');
  WriteLn('PL011 input requested');
  Flush(Output);
  for Attempt := 1 to 200 do begin
    if K.WaitIODel(StdInputHandle,ioReadable,1)=WaitOK then begin
      TryHostRead(StdInputHandle,Ch,1,N);
      if N<>1 then Failure := 'PL011 WaitOK without byte'
      else if Ch<>Ord('z') then Failure := 'PL011 WaitOK byte '+IntToStr(Ch)
      else Passed := True;
      Exit;
    end;
    { A pending byte must not be consumed by the next immediate poll. }
    if TerminalReady(False) then begin
      Failure := 'PL011 ready after timeout';
      Exit;
    end;
  end;
  Failure := 'PL011 wait attempts exhausted';
end;

procedure CheckUartDeadline;
var K: TExKernel;
    Probe: TUartProbe;
    Work: IExWork;
begin
  K := TExKernel.Create(clockHost);
  try
    Probe := TUartProbe.Create;
    Work := Probe;
    K.StartThread(Work,nil,4096);
    K.Run;
    Require(Probe.Passed,'PL011 one-tick wait '+Probe.Failure);
    WriteLn('PL011 deadline OK');
  finally
    K.Free;
  end;
end;

procedure CheckRamXD1(const Disk: IBlockDevice);
var Page: TBytes;
  procedure Reject(Offset: Int64; Count: Integer);
  begin
    try
      Disk.ReadAt(Offset,Page[0],Count);
    except
      on EBlockDevice do Exit;
    end;
    raise Exception.Create('Invalid XD1 RAM range accepted');
  end;
begin
  SetLength(Page,PageBytes);
  Disk.ReadAt(Disk.Size-512,Page[0],512);
  Reject(Disk.Size,1);
  Reject(Disk.Size-1,2);
  Reject(High(Int64),1);
  Reject(-1,1);
  Reject(PageBytes-1,2);
  try
    Disk.Reserve(0,Page);
  except
    on EBlockDevice do begin
      if Disk.Size>512 then CheckUartDeadline;
      WriteLn('XD1 RAM bounds OK');
      Exit;
    end;
  end;
  raise Exception.Create('Writable XD1 RAM');
end;
{$endif}
end.
