unit ExBareTLS;
{$mode objfpc}{$H+}
interface

var
  CurrentTLS: Pointer;
  ThreadVarBlockSize: DWord;
  CriticalDepth: SizeUInt;

function ThreadGetCurrent: PtrUInt; inline;

implementation

{ A single dispatcher owns all SYS stacks on ARM1176. Each stack has its
  own RTL state. SwitchContext swaps CurrentTLS together with SP and LR. }
function ThreadGetCurrent: PtrUInt;
begin
  Result := PtrUInt(@CurrentTLS);
end;

function ProcessId: TThreadID;
begin
  Result := PtrUInt(CurrentTLS);
end;

procedure ReserveVar(var Offset: DWord; Size: DWord);
begin
  ThreadVarBlockSize := (ThreadVarBlockSize+7) and not DWord(7);
  Offset := ThreadVarBlockSize;
  Inc(ThreadVarBlockSize,Size);
end;

function RelocateVar(Offset: DWord): Pointer;
begin
  Result := CurrentTLS+Offset;
end;

procedure AllocatePrimary;
begin
  CurrentTLS := AllocMem(ThreadVarBlockSize);
  if CurrentTLS=nil then Halt(203);
end;

{ There is only one CPU. The IRQ continues to account time while the RTL
  holds a critical section, but must defer switching to another process. }
procedure ClearSection(var Section);
begin
  FillChar(Section,SizeOf(TRTLCriticalSection),0);
end;

procedure LockSection(var Section);
begin
  Inc(CriticalDepth);
end;

function TryLockSection(var Section): LongInt;
begin
  LockSection(Section);
  Result := 1;
end;

procedure UnlockSection(var Section);
begin
  Dec(CriticalDepth);
end;

{ Classes creates its queue and namespace events during initialization.
  Only already signalled events can be consumed synchronously on this CPU.
  Waiting on another process requires an Excelsior kernel wait operation. }
type
  PLocalEvent = ^TLocalEvent;
  TLocalEvent = record
    Manual, Signalled: Boolean;
  end;

function CreateEvent(Attributes: Pointer; Manual, Initial: Boolean;
  const Name: AnsiString): PEventState;
var Event: PLocalEvent;
begin
  New(Event);
  Event^.Manual := Manual;
  Event^.Signalled := Initial;
  Result := PEventState(Event);
end;

function CreateRTLEvent: PRTLEvent;
begin
  Result := PRTLEvent(CreateEvent(nil,False,False,''));
end;

procedure DestroyEvent(Event: PEventState);
begin
  Dispose(PLocalEvent(Event));
end;

procedure SetEvent(Event: PEventState);
begin
  PLocalEvent(Event)^.Signalled := True;
end;

procedure ResetEvent(Event: PEventState);
begin
  PLocalEvent(Event)^.Signalled := False;
end;

function WaitEvent(Timeout: Cardinal; Event: PEventState; UseCOM: Boolean): LongInt;
begin
  if not PLocalEvent(Event)^.Signalled then
  begin
    if Timeout=0 then Exit(1); { wrTimeout }
    Exit(3); { wrError }
  end;
  if not PLocalEvent(Event)^.Manual then ResetEvent(Event);
  Result := 0;
end;

procedure DestroyRTLEvent(Event: PRTLEvent);
begin
  DestroyEvent(PEventState(Event));
end;

procedure SetRTLEvent(Event: PRTLEvent);
begin
  SetEvent(PEventState(Event));
end;

procedure ResetRTLEvent(Event: PRTLEvent);
begin
  ResetEvent(PEventState(Event));
end;

procedure WaitRTLEvent(Event: PRTLEvent);
begin
  if WaitEvent(High(Cardinal),PEventState(Event),False)<>0 then RunError(232);
end;

procedure WaitRTLEventTimeout(Event: PRTLEvent; Timeout: LongInt);
begin
  if WaitEvent(Timeout,PEventState(Event),False)=3 then RunError(232);
end;

procedure InitBareTLS; public name 'EX_BARE_INIT_TLS';
var Manager: TThreadManager;
begin
  GetThreadManager(Manager);
  Manager.GetCurrentThreadID := @ProcessId;
  Manager.InitThreadVar := @ReserveVar;
  Manager.RelocateThreadVar := @RelocateVar;
  Manager.AllocateThreadVars := @AllocatePrimary;
  Manager.InitCriticalSection := @ClearSection;
  Manager.DoneCriticalSection := @ClearSection;
  Manager.EnterCriticalSection := @LockSection;
  Manager.TryEnterCriticalSection := @TryLockSection;
  Manager.LeaveCriticalSection := @UnlockSection;
  Manager.RTLEventCreate := @CreateRTLEvent;
  Manager.RTLEventDestroy := @DestroyRTLEvent;
  Manager.RTLEventSetEvent := @SetRTLEvent;
  Manager.RTLEventResetEvent := @ResetRTLEvent;
  Manager.RTLEventWaitFor := @WaitRTLEvent;
  Manager.RTLEventWaitForTimeout := @WaitRTLEventTimeout;
  Manager.BasicEventCreate := @CreateEvent;
  Manager.BasicEventDestroy := @DestroyEvent;
  Manager.BasicEventSetEvent := @SetEvent;
  Manager.BasicEventResetEvent := @ResetEvent;
  Manager.BasicEventWaitFor := @WaitEvent;
  if not SetThreadManager(Manager) then Halt(232);
  InitThreadVars(@RelocateVar);
  ThreadID := ProcessId;
end;

end.
