unit TestRpiContext;
{$mode objfpc}{$H+}
interface

procedure CheckRpiContexts;

implementation

uses SysUtils, Threads, ExContext, ExKronos, osKernel, osLoader, ExRpiTimer, ExKernel, ExRpiLRK, ExPreemptProbe;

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

procedure TProbe.Child;
var
  Expected, Actual: TVfpState;
  Local: string;
begin
  Require((Tag=0) and (ThreadGetCurrent=Owner),'child entry');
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
begin
  Id := Ord(K.active=B);
  Tag := 100+Id;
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
begin
  StopRpiTimer;
  try
    Before := RpiClockMS;
    Sleep(60);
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

procedure CheckRpiContexts;
var
  Probe: TProbe;
begin
  with TTickProbe.Create do
  try
    Run(OpenWindow);
  finally
    Free;
  end;
  WriteLn('ARM application preemption OK');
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

end.
