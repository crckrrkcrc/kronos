unit ExKernel;
{$mode objfpc}{$H+}{$B-}
{$modeswitch nestedprocvars}
interface

uses Classes, SysUtils, ExKronos, ExContext, osKernel, osLoader;

const
  TickMilliseconds = osKernel.tick;
  WaitOK = 0;
  WaitTimeout = -1;

type
  EKernelError = class(Exception);
  EDeadlock = class(EKernelError);
  EThreadStackError = class(EKernelError);
  EProcessFailed = class(EKernelError);
  TIOEvent = (ioReadable, ioWritable);
  TClockMode = (clockManual, clockHost);
  TExKernel = class;
  { The scheduler retains a managed entry until its stack is unwound. }
  IExWork = interface
    procedure Execute(K: TExKernel);
  end;
  INativeWork = interface
    ['{A3115017-D233-46C6-81B6-F0FB71267BE3}']
    function CommandDescriptor: TCommandTask;
    function BindTask(K: TKernel; t: task_ptr): string;
    procedure UnbindTask;
  end;
  TProcessEntry = procedure(K: TExKernel; Arg: TExWord);
  TExProcess = class;

  TWaitQueue = class
  private
    FKernel: TExKernel;
    FWaiters: TFPList;
  public
    constructor Create(K: TExKernel);
    destructor Destroy; override;
    function Waiting: Integer;
  end;

  TExSignal = class(TWaitQueue)
  private
    FSignal: signal_rec;
    FSendUp: Boolean;
    function GetPending: Integer;
  public
    procedure Send(Count: Integer = 1);
    procedure Broadcast;
    procedure Clear;
    procedure Wait;
    function WaitDel(Ticks: Integer): Integer;
    property Pending: Integer read GetPending;
  end;

  TExMutex = class(TWaitQueue)
  private
    FMutex: mutex_rec;
    FOwner: TExProcess;
    FKey: IInterface;
    FNumber: Cardinal;
    FKeyed: Boolean;
    FDepth: Integer;
    procedure DropOwner;
  public
    procedure Acquire;
    function AcquireDel(Ticks: Integer): Boolean;
    procedure Release;
  end;

  TSwitchHook = procedure is nested;
  TExProcess = class
  private
    Kernel: TExKernel;
    Stack: TExContext;
    Entry: TProcessEntry;
    Work: IExWork;
    Arg: TExWord;
    WaitingOn: TWaitQueue;
    Alternatives: array of TExSignal;
    IOHandle: THandle;
    IOEvent: TIOEvent;
    WaitingIO: Boolean;
    Deadline,PauseUntil: Int64;
    Paused,PausePending,IsThread: Boolean;
    PendingExit: Exception;
    ResultCode: Integer;
    Priority, MaskDepth: Integer;
    Deferred: Boolean;
    Locks: TFPList;
    HaltSignal: TExSignal;
    NativeProcess: osKernel.process;
    IsCommand: Boolean;
    Command: INativeWork;
    Parked,Cancelled: Boolean;
    procedure NativeEntry;
    procedure NativeWake(code: Integer);
    procedure NativeWait;
    procedure Park(yieldOnly: Boolean=False);
    procedure Execute;
  public
    SwitchHook: TSwitchHook;
    destructor Destroy; override;
    property Prio: Integer read Priority;
  end;

  TExKernel = class
  private
    FReady, FTimers, FLive, FQueues, FIOWait: TFPList;
    FCurrent: TExProcess;
    FNative: TKernel;
    FLoader: TLoader;
    function NativeIdle(waitTicks: Integer): Boolean;
    procedure SyncClock;
    procedure StartNative(p: TExProcess; stackWords: Integer);
    function IsQueued(p: TExProcess): Boolean;
  private
    FTicks: Int64;
    FClosing: Boolean;
    FClock: TClockMode;
    FEpoch: QWord;
    procedure PollTimer;
    procedure PollIO(TimeoutMS: Integer);
    procedure Rotate;
    procedure IdleUntil(Deadline: Int64);
    function Active: TExProcess;
    procedure Wake(P: TExProcess; Code: Integer; Urgent: Boolean);
    function Block(Q: TWaitQueue; Ticks: Integer): Integer;
    procedure Finish(P: TExProcess);
    function StartProcess(Entry: TProcessEntry; Arg: TExWord;
                           const Work: IExWork; HaltSignal: TExSignal; StackWords: Integer = 0): TExProcess;
    procedure SetDeadline(P: TExProcess; Ticks: Integer);
    procedure Expire;
  public
    { The hosted console outlives individual Keyboard module instances. }
    KeyboardMap: array[0..255] of Byte;
    { Excelsior wall clock offset is local to this kernel instance. }
    TimeBase: Int64;
    ZoneHours: Integer;
    { Bare ARM programs share the IP configuration for this boot only.
      Zero is a valid host address, so it cannot mark an empty slot. }
    HostAddress: Cardinal;
    HostConfigured: Boolean;
    property NativeKernel: TKernel read FNative;
    procedure Attach(kernel: TKernel; loader: TLoader);
    constructor Create(Clock: TClockMode = clockManual);
    destructor Destroy; override;
    function NewSignal(Initial: Integer = 0; SendUp: Boolean = False): TExSignal;
    function NewMutex: TExMutex;
    function AcquireKey(const Key: IInterface; Number: Cardinal; Ticks: Integer): Boolean;
    function ReleaseKey(const Key: IInterface; Number: Cardinal): Boolean;
    procedure RemoveSignal(var S: TExSignal);
    procedure RemoveMutex(var M: TExMutex);
    function AltWait(Ticks: Integer; const Signals: array of TExSignal): Integer;
    procedure Spawn(Entry: TProcessEntry; Arg: TExWord = 0; HaltSignal: TExSignal = nil);
    procedure SpawnAndWait(const Work: IExWork);
    procedure ReleaseCaller(Completion: TExSignal);
    function WorkState(const Work: IExWork): string;
    procedure InterruptWork(const Work: IExWork);
    function StartThread(const Work: IExWork; HaltSignal: TExSignal; StackWords: Integer): TExProcess;
    function ThreadStatus(P: TExProcess): Integer;
    procedure SuspendThread(P: TExProcess; Ticks: Integer);
    procedure ResumeThread(P: TExProcess);
    procedure CancelThread(P: TExProcess);
    procedure ExitOnResume(P: TExProcess; Reason: Exception);
    procedure DisposeOwnedMutex(var M: TExMutex);
    property Current: TExProcess read FCurrent;
    property Closing: Boolean read FClosing;
    procedure SpawnWork(const Work: IExWork; HaltSignal: TExSignal = nil);
    procedure WaitIO(H: THandle; Event: TIOEvent);
    function WaitIODel(H: THandle; Event: TIOEvent; Ticks: Integer;
                       Also: TExSignal=nil): Integer;
    procedure Delay(Ticks: Integer);
    procedure Advance(Ticks: Integer);
    procedure DisableSwitch;
    procedure EnableSwitch;
    procedure SetPriority(Value: Integer);
    function Step: Boolean;
    procedure Run;
    function LiveCount: Integer;
    property Timer: Int64 read FTicks;
  end;

function CurrentCommand: TCommandTask;

implementation
{$if defined(CPUARM) and (defined(ULTIBO) or defined(EX_RPI_BARE)) and not defined(EX_RPI_THREAD_CONTEXT)}
{$define EX_RPI_TIMER}
{$endif}
uses {$ifdef EX_RPI_TIMER}ExRpiTimer,{$endif} {$if defined(windows) or defined(ultibo) or defined(EX_RPI_BARE)}ExTerminal{$else}BaseUnix{$endif};

function KernelClockMS: QWord; inline;
begin
  {$ifdef EX_RPI_TIMER}
  Result := RpiClockMS;
  {$else}
  Result := GetTickCount64;
  {$endif}
end;

threadvar ActiveCommand: TCommandTask;

function CurrentCommand: TCommandTask;
begin
  Result := ActiveCommand;
end;

constructor TWaitQueue.Create(K: TExKernel);
begin
  inherited Create;
  FKernel := K;
  FWaiters := TFPList.Create;
  K.FQueues.Add(Self);
end;

destructor TWaitQueue.Destroy;
begin
  FWaiters.Free;
  inherited Destroy;
end;

function TWaitQueue.Waiting: Integer;
var first,n: queue_ptr;
begin
  if FKernel.FNative=nil then Exit(FWaiters.Count);
  if Self is TExSignal then first := TExSignal(Self).FSignal.queue
  else if Self is TExMutex then first := TExMutex(Self).FMutex.queue
  else Exit(FWaiters.Count);
  Result := 0;
  if first=nil then Exit;
  n := first;
  repeat
    Inc(Result);
    n := n^.bck;
  until n=first;
end;

function TExSignal.GetPending: Integer;
begin
  Result := FSignal.cou;
end;

procedure TExSignal.Clear;
begin
  FSignal.cou := 0;
end;

procedure TExKernel.RemoveSignal(var S: TExSignal);
var I: Integer;
begin
  if (S = nil) or (S.FKernel <> Self) or (S.Waiting <> 0) then
    raise EKernelError.Create('Invalid or busy signal');
  for I := 0 to FLive.Count-1 do
    if TExProcess(FLive[I]).HaltSignal = S then
      raise EKernelError.Create('Signal needed on process exit');
  FQueues.Remove(S);
  FreeAndNil(S);
end;

procedure TExKernel.RemoveMutex(var M: TExMutex);
begin
  if (M = nil) or (M.FKernel <> Self) or (M.FOwner <> nil) or (M.FMutex.prs<>nil) then
    raise EKernelError.Create('Invalid or busy mutex');
  FQueues.Remove(M);
  FreeAndNil(M);
end;

function TExKernel.AltWait(Ticks: Integer; const Signals: array of TExSignal): Integer;
var P: TExProcess;
    I: Integer;
    First,S: TExSignal;
begin
  P := Active;
  First := nil;
  for I := 0 to High(Signals) do
  begin
    S := Signals[I];
    if S = nil then Continue;
    if S.FKernel <> Self then raise EKernelError.Create('Foreign signal');
    if S.FSignal.cou > 0 then
    begin
      Dec(S.FSignal.cou);
      Exit(I);
    end;
    if First = nil then First := S;
  end;
  if (First = nil) and (Ticks <= 0) then Exit(WaitTimeout);
  if FClosing then raise EKernelError.Create('Scheduler closing');
  SetLength(P.Alternatives,Length(Signals));
  for I := 0 to High(Signals) do
  begin
    S := Signals[I];
    P.Alternatives[I] := S;
    if (FNative=nil) and (S <> nil) and (S <> First) and (S.FWaiters.IndexOf(P)<0) then
      S.FWaiters.Add(P);
  end;
  Result := Block(First,Ticks);
end;

procedure TExSignal.Send(Count: Integer);
var P: TExProcess;
    I: Integer;
begin
  if Count <= 0 then Exit;
  if FKernel.FNative<>nil then begin
    FKernel.FNative.signal(FSignal,Count);
    Exit;
  end;
  while (Count > 0) and (Waiting > 0) do
  begin
    P := TExProcess(FWaiters[0]);
    I := 0;
    if Length(P.Alternatives)>0 then
      while P.Alternatives[I] <> Self do Inc(I);
    FKernel.Wake(P,I,FSendUp);
    Dec(Count);
  end;
  Inc(FSignal.cou, Count);
end;

procedure TExSignal.Broadcast;
begin
  if FKernel.FNative<>nil then FKernel.FNative.broadcast(FSignal) else Send(Waiting);
end;

function TExSignal.WaitDel(Ticks: Integer): Integer;
begin
  FKernel.Active;
  if FSignal.cou > 0 then
  begin
    Dec(FSignal.cou);
    Exit(WaitOK);
  end;
  { osKernel.wait_del uses a timer only for positive timeouts. }
  Result := FKernel.Block(Self, Ticks);
end;

procedure TExSignal.Wait;
begin
  WaitDel(0);
end;

function TExMutex.AcquireDel(Ticks: Integer): Boolean;
var P: TExProcess;
begin
  P := FKernel.Active;
  if FKernel.FNative<>nil then begin
    if FKernel.FNative.acquire_del(0,FMutex) then begin
      if FMutex.cou=1 then P.Locks.Add(Self);
      Exit(True);
    end;
    if Ticks=0 then Exit(False);
    Exit(FKernel.Block(Self,Ticks)=WaitOK);
  end;
  if FOwner = P then Inc(FDepth)
  else if FOwner = nil then
  begin
    P.Locks.Add(Self);
    FOwner := P;
    FDepth := 1;
  end
  else if Ticks = 0 then Exit(False)
  else Exit(FKernel.Block(Self, Ticks) = WaitOK);
  Result := True;
end;

procedure TExMutex.Acquire;
begin
  AcquireDel(-1);
end;

procedure TExMutex.DropOwner;
begin
  if FKernel.FNative<>nil then begin
    while FMutex.prs=FKernel.FNative.active do Release;
    Exit;
  end;
  FOwner.Locks.Remove(Self);
  FDepth := 0;
  FOwner := nil;
  if Waiting > 0 then
  begin
    FOwner := TExProcess(FWaiters[0]);
    FOwner.Locks.Add(Self);
    FDepth := 1;
    FKernel.Wake(FOwner, WaitOK, False);
  end
  else FKey := nil;
end;

procedure TExMutex.Release;
var P: TExProcess;
begin
  P := FKernel.Active;
  if FKernel.FNative<>nil then begin
    if FMutex.prs<>FKernel.FNative.active then
      raise EKernelError.Create('Mutex not owned by current process');
    if (FMutex.cou=1) and (FMutex.prs.mutex<>@FMutex) then
      raise EKernelError.Create('Mutex release order');
    FKernel.FNative.release(FMutex);
    if FMutex.prs<>FKernel.FNative.active then P.Locks.Remove(Self);
    if FMutex.prs=nil then FKey := nil;
    Exit;
  end;
  if P <> FOwner then raise EKernelError.Create('Mutex not owned by current process');
  if FDepth > 1 then Dec(FDepth)
  else begin
    if TExMutex(P.Locks.Last) <> Self then raise EKernelError.Create('Mutex release order');
    DropOwner;
  end;
end;

{$I exkernel_native.inc}

procedure TExProcess.Park(yieldOnly: Boolean);
var Reason: Exception;
begin
  if Assigned(SwitchHook) then SwitchHook;
  try
    if Kernel.FNative=nil then Stack.YieldToHost
    else begin
      Kernel.FCurrent := nil;
      try
        if yieldOnly then Kernel.FNative.delay(0)
        else begin
          Parked := True;
          NativeWait;
        end;
      finally Kernel.FCurrent := Self end;
      if Cancelled then begin
        { A finally block can yield again while joining a cancelled child.
          Deliver cancellation once so it cannot replace its own exception. }
        Cancelled := False;
        raise EContextClosed.Create('Command interrupted');
      end;
    end;
  finally
    if Assigned(SwitchHook) then SwitchHook;
  end;
  { Match Step when a suspension was requested during an I/O or signal wait.
    Restore the current task's hooks before entering a second Park. }
  if (Kernel.FNative<>nil) and PausePending then begin
    PausePending := False;
    if PauseUntil<0 then Kernel.SuspendThread(Self,-1)
    else if PauseUntil>Kernel.FTicks then Kernel.SuspendThread(Self,PauseUntil-Kernel.FTicks);
  end;
  if PendingExit<>nil then
  begin
    Reason := PendingExit;
    PendingExit := nil;
    raise Reason;
  end;
end;

procedure TExProcess.Execute;
var previous: TCommandTask;
begin
  previous := ActiveCommand;
  if Command<>nil then ActiveCommand := Command.CommandDescriptor else ActiveCommand := nil;
  if Kernel.FClock = clockHost then ExTickHook := @Kernel.PollTimer;
  try
    if Work <> nil then Work.Execute(Kernel) else Entry(Kernel, Arg);
  finally
    ExTickHook := nil;
    ActiveCommand := previous;
  end;
end;

destructor TExProcess.Destroy;
begin
  Stack.Free;
  PendingExit.Free;
  Locks.Free;
  inherited Destroy;
end;

constructor TExKernel.Create(Clock: TClockMode);
var I: Integer;
begin
  inherited Create;
  for I:=0 to High(KeyboardMap) do KeyboardMap[I]:=I;
  FClock := Clock;
  TimeBase := Trunc((Now-EncodeDate(1986,1,1))*86400);
  FEpoch := KernelClockMS;
  FReady := TFPList.Create;
  FTimers := TFPList.Create;
  FLive := TFPList.Create;
  FQueues := TFPList.Create;
  FIOWait := TFPList.Create;
end;

destructor TExKernel.Destroy;
var I: Integer;
begin
  FClosing := True;
  if FNative<>nil then FNative.OnIdle := nil;
  { Keep all queues and process descriptors alive while user finally blocks run. }
  { Unwind callbacks before the module stack they reference. }
  for I := FLive.Count-1 downto 0 do
  begin
    FCurrent := TExProcess(FLive[I]);
    FreeAndNil(FCurrent.Stack);
  end;
  FCurrent := nil;
  for I := 0 to FLive.Count-1 do TExProcess(FLive[I]).Free;
  for I := 0 to FQueues.Count-1 do TWaitQueue(FQueues[I]).Free;
  FIOWait.Free;
  FQueues.Free;
  FLive.Free;
  FTimers.Free;
  FReady.Free;
  inherited Destroy;
end;

function TExKernel.Active: TExProcess;
begin
  if FCurrent = nil then raise EKernelError.Create('No active process');
  Result := FCurrent;
end;

function TExKernel.NewSignal(Initial: Integer; SendUp: Boolean): TExSignal;
begin
  if Initial < 0 then raise EKernelError.Create('Negative signal count');
  Result := TExSignal.Create(Self);
  if FNative<>nil then FNative.ini_signal(Result.FSignal,Ord(SendUp)*osKernel.sendup,Initial)
  else Result.FSignal.cou := Initial;
  Result.FSendUp := SendUp;
end;

{ Keep one mutex per actively locked volume/inode pair. The queue stays
  with the scheduler and is reusable after the last owner exits. }
function TExKernel.AcquireKey(const Key: IInterface; Number: Cardinal; Ticks: Integer): Boolean;
var I: Integer;
    M,Idle: TExMutex;
begin
  if Key=nil then Exit(False);
  Active;
  Idle := nil;
  for I := 0 to FQueues.Count-1 do
    if TObject(FQueues[I]) is TExMutex then
    begin
      M := TExMutex(FQueues[I]);
      if not M.FKeyed then Continue;
      if (M.FKey=Key) and (M.FNumber=Number) then Exit(M.AcquireDel(Ticks));
      if M.FKey=nil then Idle := M;
    end;
  if Idle=nil then Idle := NewMutex;
  Idle.FKeyed := True;
  Idle.FKey := Key;
  Idle.FNumber := Number;
  Result := Idle.AcquireDel(Ticks);
end;

function TExKernel.ReleaseKey(const Key: IInterface; Number: Cardinal): Boolean;
var I: Integer;
    M: TExMutex;
begin
  if Key=nil then Exit(False);
  for I := 0 to FQueues.Count-1 do
    if TObject(FQueues[I]) is TExMutex then
    begin
      M := TExMutex(FQueues[I]);
      if (M.FKey<>Key) or (M.FNumber<>Number) then Continue;
      if FNative<>nil then begin
        if M.FMutex.prs<>FNative.active then Exit(False);
        if (M.FMutex.cou=1) and (M.FMutex.prs.mutex<>@M.FMutex) then Exit(False);
      end else begin
        if M.FOwner<>Active then Exit(False);
        if (M.FDepth=1) and (TExMutex(M.FOwner.Locks.Last)<>M) then Exit(False);
      end;
      M.Release;
      Exit(True);
    end;
  Result := False;
end;

function TExKernel.NewMutex: TExMutex;
begin
  Result := TExMutex.Create(Self);
  if FNative<>nil then FNative.ini_mutex(Result.FMutex);
end;

procedure TExKernel.Spawn(Entry: TProcessEntry; Arg: TExWord; HaltSignal: TExSignal);
begin
  StartProcess(Entry, Arg, nil, HaltSignal);
end;

procedure TExKernel.ReleaseCaller(Completion: TExSignal);
var P: TExProcess;
    Caller: TExSignal;
begin
  P := Active;
  Caller := P.HaltSignal;
  if (Caller=nil) or (Completion=nil) or (Completion.FKernel<>Self) or
     (Caller=Completion) then raise EKernelError.Create('No waiting caller');
  { Swap first. SpawnAndWait frees its private signal as soon as it wakes. }
  P.HaltSignal := Completion;
  Caller.Send;
end;

procedure TExKernel.SpawnAndWait(const Work: IExWork);
var Finished: TExSignal;
    Child: TExProcess;
begin
  Active;
  Finished := NewSignal;
  Child := nil;
  try
    Child := StartThread(Work,Finished,0);
    Finished.Wait;
  finally
    { Shutdown owns all queues while it unwinds the parked stacks. }
    if not FClosing then
    begin
      { If the waiting stack was cancelled, join the child before releasing
        its completion signal. ReleaseCaller already replaced it on detach. }
      if (FLive.IndexOf(Child)>=0) and (Child.HaltSignal=Finished) then
        CancelThread(Child);
      FQueues.Remove(Finished);
      Finished.Free;
    end;
  end;
end;

function TExKernel.WorkState(const Work: IExWork): string;
var I: Integer;
    P: TExProcess;
begin
  for I := 0 to FLive.Count-1 do
  begin
    P := TExProcess(FLive[I]);
    if P.Work <> Work then Continue;
    if P = FCurrent then Exit('running');
    if FIOWait.IndexOf(P) >= 0 then
    begin
      if P.IOEvent = ioReadable then Exit('read') else Exit('write');
    end;
    if P.WaitingOn <> nil then Exit('signal');
    if P.Deadline <> 0 then Exit('timer');
    Exit('ready');
  end;
  Result := 'done';
end;

{ Only interrupt an already started leaf program at a scheduler boundary.
  The stack unwinds on its next slice, including module cleanup and job signals. }
procedure TExKernel.InterruptWork(const Work: IExWork);
var I: Integer;
    P: TExProcess;
begin
  if Work = nil then raise EKernelError.Create('Missing work');
  for I := 0 to FLive.Count-1 do
  begin
    P := TExProcess(FLive[I]);
    if P.Work <> Work then Continue;
    if (P = FCurrent) or ((P.WaitingOn <> nil) and not P.WaitingIO) then
      raise EKernelError.Create('Cannot interrupt a synchronized task');
    if not IsQueued(P) then Wake(P,WaitTimeout,False);
    if FNative<>nil then P.Cancelled := True else P.Stack.Terminate;
    Exit;
  end;
  raise EKernelError.Create('Unknown work');
end;

function TExKernel.StartThread(const Work: IExWork; HaltSignal: TExSignal; StackWords: Integer): TExProcess;
begin
  Result := StartProcess(nil,0,Work,HaltSignal,StackWords);
  Result.IsThread := True;
end;

function TExKernel.ThreadStatus(P: TExProcess): Integer;
begin
  if (P=nil) or (FLive.IndexOf(P)<0) then Exit(4);
  if P=FCurrent then Exit(1);
  if FNative<>nil then begin
    if P.WaitingIO then Exit(2);
    case P.NativeProcess.status of
      _wait,_brk_wait: Exit(2);
      _suspended: Exit(3);
      _aborted: Exit(4);
    end;
    Exit(1);
  end;
  if (P.WaitingOn<>nil) or (FIOWait.IndexOf(P)>=0) then Exit(2);
  if P.Paused or (P.Deadline<>0) then Exit(3);
  Result := 1;
end;

procedure TExKernel.SetDeadline(P: TExProcess; Ticks: Integer);
var I: Integer;
begin
  if (FNative=nil) and (P.Deadline<>0) then FTimers.Remove(P);
  P.Deadline := 0;
  if Ticks<=0 then Exit;
  P.Deadline := FTicks+Ticks;
  { Native waits are inserted by osKernel.suspend. }
  if FNative<>nil then Exit;
  I := FTimers.Count;
  while (I>0) and (TExProcess(FTimers[I-1]).Deadline>P.Deadline) do Dec(I);
  FTimers.Insert(I,P);
end;

procedure TExKernel.SuspendThread(P: TExProcess; Ticks: Integer);
begin
  if (P=nil) or (FLive.IndexOf(P)<0) then Exit;
  if Ticks=0 then Ticks := 1;
  if Ticks<0 then P.PauseUntil := -1 else P.PauseUntil := FTicks+Ticks;
  P.PausePending := ThreadStatus(P)=2;
  if P.PausePending then Exit;
  if FNative=nil then FReady.Remove(P)
  else if P<>FCurrent then begin
    if P.Parked then FNative.resume(P.NativeProcess);
    P.Parked := True;
    if Ticks>0 then FNative.suspend(P.NativeProcess,Ticks,@P.NativeWake)
    else FNative.suspend(P.NativeProcess,-1);
  end;
  SetDeadline(P,Ticks);
  P.Paused := True;
  if P=FCurrent then P.Park;
end;

procedure TExKernel.ResumeThread(P: TExProcess);
begin
  if (P=nil) or (FLive.IndexOf(P)<0) then Exit;
  P.PausePending := False;
  if ThreadStatus(P)=3 then Wake(P,WaitOK,False);
end;

{ A normal fork can request termination of the caller. Raise on the
  caller's own stack so that its Pascal finally blocks still run. }
procedure TExKernel.ExitOnResume(P: TExProcess; Reason: Exception);
begin
  if FClosing or (P=nil) or (FLive.IndexOf(P)<0) or (P.PendingExit<>nil) then
  begin
    Reason.Free;
    Exit;
  end;
  if P=FCurrent then raise Reason;
  P.PendingExit := Reason;
  P.PausePending := False;
  if not IsQueued(P) then Wake(P,WaitTimeout,True);
end;

procedure TExKernel.DisposeOwnedMutex(var M: TExMutex);
begin
  if (M<>nil) and (FCurrent<>nil) and ((M.FOwner=FCurrent) or
     ((FNative<>nil) and (M.FMutex.prs=FNative.active))) then M.DropOwner;
  RemoveMutex(M);
end;

procedure TExKernel.CancelThread(P: TExProcess);
var Caller: TExProcess;
begin
  if (P=nil) or (FLive.IndexOf(P)<0) then Exit;
  if (P=FCurrent) or not P.IsThread then raise EKernelError.Create('Cannot unwind this stack');
  if not IsQueued(P) then Wake(P,WaitTimeout,False);
  if FNative<>nil then begin
    P.Cancelled := True;
    while FLive.IndexOf(P)>=0 do Delay(0);
    Exit;
  end;
  FReady.Remove(P);
  Caller := FCurrent;
  FCurrent := P;
  try
    { Join via the context destructor. A host thread cancelled before
      Execute starts may never signal the end of its first slice. }
    FreeAndNil(P.Stack);
  finally
    FCurrent := Caller;
  end;
  Finish(P);
end;

procedure TExKernel.SpawnWork(const Work: IExWork; HaltSignal: TExSignal);
begin
  StartProcess(nil, 0, Work, HaltSignal);
end;

function TExKernel.StartProcess(Entry: TProcessEntry; Arg: TExWord;
                                 const Work: IExWork; HaltSignal: TExSignal; StackWords: Integer = 0): TExProcess;
var P: TExProcess;
begin
  if FClosing or ((Work = nil) and not Assigned(Entry)) then
    raise EKernelError.Create('Invalid start');
  if (HaltSignal <> nil) and (HaltSignal.FKernel <> Self) then
    raise EKernelError.Create('Foreign halt signal');
  P := TExProcess.Create;
  try
    P.Kernel := Self;
    P.Entry := Entry;
    P.Work := Work;
    P.IsCommand := Supports(Work,INativeWork,P.Command);
    if not P.IsCommand and (FCurrent<>nil) then
      P.Command := FCurrent.Command;
    P.Arg := Arg;
    P.HaltSignal := HaltSignal;
    P.Locks := TFPList.Create;
    FLive.Add(P);
    if FNative<>nil then StartNative(P,StackWords)
    else begin
      P.Stack := TExContext.Create(@P.Execute,StackWords);
      FReady.Add(P);
    end;
    Result := P;
  except
    FLive.Remove(P);
    P.Free;
    raise;
  end;
end;

procedure TExKernel.Wake(P: TExProcess; Code: Integer; Urgent: Boolean);
var S: TExSignal;
begin
  { A timeout, cancellation or serial signal can win the race with
    descriptor readiness. PollIO compacts the list itself when it wins. }
  if P.WaitingIO then begin
    FIOWait.Remove(P);
    P.WaitingIO := False;
  end;
  if (FNative<>nil) and (P.WaitingOn<>nil) then
    FNative.cancel_wait(P.NativeProcess)
  else begin
    if P.WaitingOn <> nil then P.WaitingOn.FWaiters.Remove(P);
    for S in P.Alternatives do
      if (S <> nil) and (S <> P.WaitingOn) then S.FWaiters.Remove(P);
  end;
  P.Alternatives := nil;
  P.WaitingOn := nil;
  SetDeadline(P,0);
  if not P.Paused then P.ResultCode := Code;
  P.Paused := False;
  if FNative<>nil then begin
    P.Parked := False;
    FNative.resume(P.NativeProcess);
    Exit;
  end;
  if Urgent or (P.Priority < 0) then FReady.Insert(0, P) else FReady.Add(P);
end;

function TExKernel.Block(Q: TWaitQueue; Ticks: Integer): Integer;
var P: TExProcess;
begin
  P := Active;
  P.Deferred := False;
  if FClosing then raise EKernelError.Create('Scheduler closing');
  SetDeadline(P,Ticks);
  P.WaitingOn := Q;
  if (Q<>nil) and (FNative=nil) then Q.FWaiters.Add(P);
  P.Park;
  Result := P.ResultCode;
end;

procedure TExKernel.WaitIO(H: THandle; Event: TIOEvent);
begin
  WaitIODel(H,Event,0);
end;

function TExKernel.WaitIODel(H: THandle; Event: TIOEvent; Ticks: Integer;
                             Also: TExSignal): Integer;
var P: TExProcess;
begin
  P := Active;
  {$ifdef windows}
  if (H=0) or (H=High(THandle)) then
  {$else}
  if H < 0 then
  {$endif}
    raise EKernelError.Create('Invalid I/O handle');
  if FClosing then raise EKernelError.Create('Scheduler closing');
  if Also<>nil then begin
    if Also.FKernel<>Self then raise EKernelError.Create('Foreign I/O signal');
    if Also.Pending>0 then Exit(Also.WaitDel(0));
  end;
  P.IOHandle := H;
  P.IOEvent := Event;
  FIOWait.Add(P);
  P.WaitingIO := True;
  Result := Block(Also,Ticks);
end;

procedure TExKernel.PollIO(TimeoutMS: Integer);
var {$if defined(windows) or defined(ultibo) or defined(EX_RPI_BARE)}Started: QWord;{$else}FDs: array of TPollFD; N: Integer;{$endif}
    I,Pending: Integer;
    P: TExProcess;
begin
  if FIOWait.Count = 0 then Exit;
  {$if defined(windows) or defined(ultibo) or defined(EX_RPI_BARE)}
  Started := GetTickCount64;
  repeat
    Pending := 0;
    for I := 0 to FIOWait.Count-1 do
    begin
      P := TExProcess(FIOWait[I]);
      {$ifdef windows}
      if HostReady(P.IOHandle,P.IOEvent=ioWritable) then begin
      {$else}
      if TerminalReady(P.IOEvent=ioWritable) then begin
      {$endif}
        P.WaitingIO := False;
        Wake(P,WaitOK,False);
      end
      else begin
        FIOWait[Pending] := P;
        Inc(Pending);
      end;
    end;
    if Pending<FIOWait.Count then begin
      FIOWait.Count := Pending;
      Exit;
    end;
    if (TimeoutMS>=0) and (GetTickCount64-Started>=QWord(TimeoutMS)) then Exit;
    {$ifdef EX_RPI_BARE}
    if WaitForRpiTick then
    begin
      { Poll once more for input before the caller expires timed waits. }
      if TimeoutMS>=0 then TimeoutMS := 0;
      Continue;
    end;
    {$endif}
    Sleep(1);
  until False;
  {$else}
  SetLength(FDs,FIOWait.Count);
  for I := 0 to High(FDs) do
  begin
    P := TExProcess(FIOWait[I]);
    FDs[I].fd := P.IOHandle;
    if P.IOEvent = ioReadable then FDs[I].events := POLLIN
    else FDs[I].events := POLLOUT;
  end;
  N := fpPoll(@FDs[0],Length(FDs),TimeoutMS);
  if N < 0 then
  begin
    if fpGetErrNo = ESysEINTR then Exit;
    RaiseLastOSError(fpGetErrNo);
  end;
  if N = 0 then Exit;
  { Keep FIFO order. On hangup or error, retry the syscall to distinguish
    buffered input, EOF and an invalid descriptor. }
  Pending := 0;
  for I := 0 to High(FDs) do
  begin
    P := TExProcess(FIOWait[I]);
    if FDs[I].revents <> 0 then begin
      P.WaitingIO := False;
      Wake(P,WaitOK,False);
    end
    else
    begin
      FIOWait[Pending] := P;
      Inc(Pending);
    end;
  end;
  FIOWait.Count := Pending;
  {$endif}
end;

procedure TExKernel.Delay(Ticks: Integer);
var P: TExProcess;
begin
  P := Active;
  if Ticks < 0 then Exit;
  if Ticks > 0 then
  begin
    Block(nil,Ticks);
    Exit;
  end;
  if FNative<>nil then begin
    P.Deferred := False;
    SyncClock;
    PollIO(0);
    P.Park(True);
    Exit;
  end;
  { An explicit yield or a timer checkpoint may be the only way back
    to the dispatcher while another task is waiting for a descriptor. }
  if (FReady.Count = 0) and not FClosing then PollIO(0);
  if FReady.Count = 0 then Exit;
  if FClosing then raise EKernelError.Create('Scheduler closing');
  P.Deferred := False;
  FReady.Add(P);
  P.Park;
end;

procedure TExKernel.Expire;
begin
  while (FTimers.Count > 0) and (TExProcess(FTimers[0]).Deadline <= FTicks) do
    Wake(TExProcess(FTimers[0]), WaitTimeout, False);
end;

procedure TExKernel.DisableSwitch;
var P: TExProcess;
begin
  P := Active;
  Inc(P.MaskDepth);
end;

procedure TExKernel.EnableSwitch;
var P: TExProcess;
begin
  P := Active;
  if P.MaskDepth = 0 then raise EKernelError.Create('Unbalanced EnableSwitch');
  Dec(P.MaskDepth);
  if (P.MaskDepth = 0) and P.Deferred then Rotate;
end;

procedure TExKernel.SetPriority(Value: Integer);
var P: TExProcess;
    Previous: Integer;
begin
  P := Active;
  Previous := P.Priority;
  P.Priority := Value;
  { q_send reads the native descriptor. Keep the actual switch in Rotate
    so Park can save and restore the command's hooks and current process. }
  if FNative<>nil then P.NativeProcess.prio := Value;
  if (Previous < 0) and (Value >= 0) then Rotate;
end;

procedure TExKernel.Rotate;
begin
  if (FCurrent = nil) or (FCurrent.Priority < 0) or FClosing then Exit;
  FCurrent.Deferred := FCurrent.MaskDepth > 0;
  if not FCurrent.Deferred then Delay(0);
end;

procedure TExKernel.SyncClock;
var NowTick,Elapsed: Int64;
begin
  if FClosing or (FClock <> clockHost) then Exit;
  NowTick := (KernelClockMS - FEpoch) div TickMilliseconds;
  if NowTick <= FTicks then Exit;
  Elapsed := NowTick-FTicks;
  FTicks := NowTick;
  if FNative<>nil then FNative.advance_ticks(Elapsed) else Expire;
end;

procedure TExKernel.PollTimer;
var Previous: Int64;
begin
  Previous := FTicks;
  SyncClock;
  if Previous<>FTicks then Rotate;
end;

procedure TExKernel.IdleUntil(Deadline: Int64);
var Remaining: Int64;
begin
  if FClock = clockManual then
  begin
    FTicks := Deadline;
    Expire;
    Exit;
  end;
  while FTicks < Deadline do
  begin
    Remaining := Deadline * TickMilliseconds - Int64(KernelClockMS - FEpoch);
    if Remaining > 1000 then Remaining := 1000;
    if Remaining > 0 then
    begin
      if FIOWait.Count > 0 then PollIO(Remaining)
      {$ifdef EX_RPI_BARE}
      else if not WaitForRpiTick then Sleep(Remaining);
      {$else}
      else Sleep(Remaining);
      {$endif}
    end;
    PollTimer;
    if FReady.Count > 0 then Exit;
  end;
end;

procedure TExKernel.Advance(Ticks: Integer);
begin
  if FClock <> clockManual then raise EKernelError.Create('Host clock in use');
  if Ticks < 0 then raise EKernelError.Create('Negative clock advance');
  Inc(FTicks, Ticks);
  if FNative<>nil then FNative.advance_ticks(Ticks) else Expire;
  if Ticks > 0 then Rotate;
end;

procedure TExKernel.Finish(P: TExProcess);
begin
  if (FNative<>nil) and P.IsCommand then P.Command.UnbindTask;
  while P.Locks.Count > 0 do TExMutex(P.Locks.Last).DropOwner;
  if P.HaltSignal <> nil then P.HaltSignal.Send;
  FLive.Remove(P);
  P.Free;
end;

function TExKernel.Step: Boolean;
var P: TExProcess;
    Failure: string;
begin
  if FCurrent <> nil then raise EKernelError.Create('Nested dispatch');
  PollTimer;
  if (FReady.Count > 0) or (FClock = clockManual) then PollIO(0);
  while FReady.Count = 0 do
    if FTimers.Count > 0 then IdleUntil(TExProcess(FTimers[0]).Deadline)
    else if FIOWait.Count > 0 then
    begin
      PollIO(-1);
      PollTimer;
    end
    else Exit(False);
  P := TExProcess(FReady[0]);
  { A suspension requested during a signal or I/O wait takes effect only
    after that wait completes. Preserve its result across the extra park. }
  if P.PausePending and ((P.PauseUntil<0) or (P.PauseUntil>FTicks)) then
  begin
    if P.PauseUntil<0 then SuspendThread(P,-1)
    else SuspendThread(P,P.PauseUntil-FTicks);
    Exit(True);
  end;
  P.PausePending := False;
  FReady.Delete(0);
  FCurrent := P;
  try
    P.Stack.RunSlice;
  finally
    FCurrent := nil;
  end;
  if P.Stack.Done then
  begin
    Failure := P.Stack.Error;
    Finish(P);
    if Failure <> '' then raise EProcessFailed.Create(Failure);
  end;
  Result := True;
end;

procedure TExKernel.Run;
begin
  if FNative<>nil then begin
    if FLive.Count<>1 then raise EKernelError.Create('Missing attached shell');
    FCurrent := TExProcess(FLive[0]);
    try FCurrent.Execute
    finally
      Finish(FCurrent);
      FCurrent := nil;
    end;
    Exit;
  end;
  while Step do ;
  if LiveCount > 0 then raise EDeadlock.Create('Blocked processes without a wakeup');
end;

function TExKernel.LiveCount: Integer;
begin
  Result := FLive.Count;
end;

end.
