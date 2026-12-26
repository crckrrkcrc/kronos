unit ExThreads;
{$mode objfpc}{$H+}{$B-}
interface

uses SysUtils, ExValues, ExKernel;

type
  { One table per translated module invocation. Id 1 denotes the caller.
    Finished threads retain diagnostics, but never a released host stack. }
  TExThreads = class
  private
    K: TExKernel;
    Threads: array of record
      Process: TExProcess;
      Parent,Cause,Priority: Integer;
      Removed,Stopping: Boolean;
      History: string;
    end;
    Borrowed: array of Boolean;
    Signals: array of TExSignal;
    Mutexes: array of TExMutex;
    function SelfId: Integer;
    function Signal(Id: Integer): TExSignal;
    function Mutex(Id: Integer): TExMutex;
    function Valid(Id: Integer): Boolean;
    function Descends(Id,Ancestor: Integer): Boolean;
    procedure Stop(Id: Integer);
    procedure Fork(const A: array of ICell; Extended: Boolean);
    function Sync(const Name: string; const A: array of ICell): ICell;
  public
    function Borrow(S: TExSignal): Integer;
    function GiveBack(Id: Integer): Boolean;
    constructor Create(Kernel: TExKernel);
    destructor Destroy; override;
    function Call(const Name: string; const A: array of ICell): ICell;
  end;

implementation
uses ExSignals, ExDefErrors, osKernel;

type
  TWorker = class(TInterfacedObject,IExWork)
    Group: TExThreads;
    Id: Integer;
    Entry,Args: ICell;
    StopCaller: Boolean;
    procedure Execute(K: TExKernel);
  end;

procedure TWorker.Execute(K: TExKernel);
var Status: Integer;
    Detail: string;
    Reason: EMxHalt;
begin
  Status := 0;
  try
    try
      Entry.V.Invoke([Args]);
    except
      on E: EMxHalt do Status := E.Status;
      on E: Exception do
      begin
        Status := ProcessCause(E);
        if E is EMxFault then Status := K_assert;
        Detail := E.Message;
      end;
    end;
  finally
    { A nested fork can resize the table while this callback is parked. }
    with Group.Threads[Id] do
    begin
      if not Stopping then
      begin
        Cause := Status;
        History := Detail;
        if (Status<>0) and (Detail='') then History := 'HALT '+IntToStr(Status);
        if StopCaller and not K.Closing then
        begin
          Reason := EMxHalt.Create('fork finished');
          Reason.Status := Status;
          K.ExitOnResume(Group.Threads[1].Process,Reason);
        end;
      end;
      Process := nil;
    end;
  end;
end;

constructor TExThreads.Create(Kernel: TExKernel);
begin
  inherited Create;
  K := Kernel;
  SetLength(Threads,2);
  Threads[1].Process := K.Current;
  SetLength(Signals,1);
  SetLength(Mutexes,1);
end;

destructor TExThreads.Destroy;
var I: Integer;
begin
  if not K.Closing then
  begin
    for I := High(Threads) downto 2 do Stop(I);
    for I := 1 to High(Signals) do
      if (Signals[I]<>nil) and not Borrowed[I] then K.RemoveSignal(Signals[I]);
    for I := 1 to High(Mutexes) do
      if Mutexes[I]<>nil then K.DisposeOwnedMutex(Mutexes[I]);
  end;
  inherited Destroy;
end;

function TExThreads.Borrow(S: TExSignal): Integer;
begin
  Result := Length(Signals);
  SetLength(Signals,Result+1);
  SetLength(Borrowed,Result+1);
  Signals[Result] := S;
  Borrowed[Result] := True;
end;

function TExThreads.GiveBack(Id: Integer): Boolean;
begin
  Result := Borrowed[Id] and not Awaited(Signal(Id));
  if Result then Signals[Id] := nil;
end;

function TExThreads.SelfId: Integer;
begin
  for Result := 1 to High(Threads) do
    if Threads[Result].Process=K.Current then Exit;
  raise EMxFault.Create('Unknown thread');
end;

function TExThreads.Valid(Id: Integer): Boolean;
begin
  Result := (Id>0) and (Id<=High(Threads)) and not Threads[Id].Removed;
end;

function TExThreads.Descends(Id,Ancestor: Integer): Boolean;
begin
  while Id>Ancestor do Id := Threads[Id].Parent;
  Result := Id=Ancestor;
end;

procedure TExThreads.Stop(Id: Integer);
begin
  if Threads[Id].Process=nil then Exit;
  Threads[Id].Stopping := True;
  Threads[Id].Cause := K_abort;
  Threads[Id].History := 'abort';
  K.CancelThread(Threads[Id].Process);
  Threads[Id].Process := nil;
end;

function TExThreads.Signal(Id: Integer): TExSignal;
begin
  if (Id<=0) or (Id>High(Signals)) or (Signals[Id]=nil) then
    raise EMxFault.Create('Invalid signal');
  Result := Signals[Id];
end;

function TExThreads.Mutex(Id: Integer): TExMutex;
begin
  if (Id<=0) or (Id>High(Mutexes)) or (Mutexes[Id]=nil) then
    raise EMxFault.Create('Invalid mutex');
  Result := Mutexes[Id];
end;

procedure TExThreads.Fork(const A: array of ICell; Extended: Boolean);
var Worker: TWorker;
    Work: IExWork;
    Halt: TExSignal;
    Id,Done,Size,I: Integer;
    Params: TCells;
begin
  Done := 3+Ord(Extended);
  Size := A[2].V.N;
  Halt := nil;
  if Extended and (A[3].V.N<>0) then Halt := Signal(A[3].V.N);
  if (Size<0) or (Size>8*1024*1024) or
     ((Halt<>nil) and Borrowed[A[3].V.N]) then
  begin
    A[Done].V.N := 0;
    A[0].V.N := 0;
    Exit;
  end;
  Id := Length(Threads);
  Worker := TWorker.Create;
  Work := Worker;
  Worker.Group := Self;
  Worker.Id := Id;
  Worker.StopCaller := not Extended;
  Worker.Entry := A[1].V.Clone;
  SetLength(Params,Length(A)-Done-1);
  for I := 0 to High(Params) do Params[I] := A[Done+1+I].V.Clone;
  Worker.Args := SequenceOf(Params);
  SetLength(Threads,Id+1);
  Threads[Id].Parent := SelfId;
  try
    Threads[Id].Process := K.StartThread(Work,Halt,Size);
  except
    on E: Exception do
    begin
      if not ((E is EOutOfMemory) or (E is EThreadStackError)) then raise;
      SetLength(Threads,Id);
      A[Done].V.N := 0;
      A[0].V.N := 0;
      Exit;
    end;
  end;
  A[0].V.N := Id;
  A[Done].V.N := 1;
end;

function TExThreads.Sync(const Name: string; const A: array of ICell): ICell;
var I,N,Id: Integer;
    Group: array of TExSignal;
begin
  Result := nil;
  Id := A[0].V.N;
  case Name of
    'Signals.new_signal': begin
      N := Length(Signals);
      SetLength(Signals,N+1);
      SetLength(Borrowed,N+1);
      Signals[N] := K.NewSignal(A[1].V.N);
      A[0].V.N := N;
      A[2].V.N := 1;
    end;
    'Signals.new_mutex': begin
      N := Length(Mutexes);
      SetLength(Mutexes,N+1);
      Mutexes[N] := K.NewMutex;
      A[0].V.N := N;
      A[1].V.N := 1;
    end;
    'Signals.rem_signal': begin
      Signal(Id);
      if Borrowed[Id] then raise EMxFault.Create('Borrowed task signal');
      K.RemoveSignal(Signals[Id]);
      A[0].V.N := 0;
    end;
    'Signals.rem_mutex': begin
      Mutex(Id);
      K.RemoveMutex(Mutexes[Id]);
      A[0].V.N := 0;
    end;
    'Signals.wait': Signal(Id).Wait;
    'Signals.send': Signal(Id).Send;
    'Signals.signal': Signal(Id).Send(A[1].V.N);
    'Signals.broadcast': Signal(Id).Broadcast;
    'Signals.clear': Signal(Id).Clear;
    'Signals.awaited': Result := Bool(Awaited(Signal(Id)));
    'Signals.sendings': Result := Num(Signal(Id).Pending);
    'Signals.delay_wait': A[0].V.N := DelayWait(Signal(A[2].V.N),A[1].V.N);
    'Signals.acquire': Mutex(Id).Acquire;
    'Signals.release': Mutex(Id).Release;
    'Signals.delay_acquire': A[2].V.N := Ord(DelayAcquire(Mutex(Id),A[1].V.N));
    'Signals.alt','Signals.alts': begin
      if Name='Signals.alt' then SetLength(Group,Length(A)-2)
      else SetLength(Group,A[2].V.Count);
      for I := 0 to High(Group) do
      begin
        if Name='Signals.alt' then Id := A[I+2].V.N else Id := A[2].V.Item(I).V.N;
        if Id<>0 then Group[I] := Signal(Id);
      end;
      N := Alts(K,A[1].V.N,Group);
      if Name='Signals.alts' then A[0].V.N := N
      else if N<0 then A[0].V.N := 0
      else
        for I := 1 to High(Signals) do
          if Signals[I]=Group[N] then A[0].V.N := I;
    end;
  else raise EMxFault.Create('Unknown signal call '+Name) end;
end;

function ToTicks(Ms: Integer): Integer;
begin
  if Ms<=0 then Exit(Ms);
  Result := (Int64(Ms)+TickMilliseconds-1) div TickMilliseconds;
end;

function TExThreads.Call(const Name: string; const A: array of ICell): ICell;
var Id,I,Me: Integer;
    P: TExProcess;
    StopSelf: Boolean;
    E: EMxHalt;
begin
  Result := nil;
  if Copy(Name,1,8)='Signals.' then Exit(Sync(Name,A));
  case Name of
    'Threads.self': Exit(Num(SelfId));
    'Threads.fork','Threads.xfork': begin Fork(A,Name='Threads.xfork'); Exit end;
    'Threads.delay': begin
      if A[0].V.N>0 then K.Delay(ToTicks(A[0].V.N));
      Exit;
    end;
  end;
  Id := A[0].V.N;
  if not Valid(Id) then raise EMxFault.Create('Invalid thread');
  P := Threads[Id].Process;
  case Name of
    'Threads.status': A[1].V.N := K.ThreadStatus(P);
    'Threads.cause': A[1].V.N := Threads[Id].Cause;
    'Threads.history': A[1].V.Put(TextValue(Copy(Threads[Id].History,1,A[1].V.Count-1)));
    'Threads.get_prio': if P<>nil then A[1].V.N := P.Prio else A[1].V.N := Threads[Id].Priority;
    'Threads.set_prio': ; { intentionally disabled in Threads.m }
    'Threads.suspend': K.SuspendThread(P,ToTicks(A[1].V.N));
    'Threads.resume': K.ResumeThread(P);
    'Threads.abort': begin
      if (A[1].V.N<>0) and (A[1].V.N<>1) then raise EMxFault.Create('Invalid abort mode');
      Me := SelfId;
      StopSelf := False;
      { Threads.m calls os.abort (descendants) for zero, then os.stop. }
      for I := High(Threads) downto Id do
        if (I=Id) or ((A[1].V.N=0) and Descends(I,Id)) then
          if I=Me then StopSelf := True
          else if I=1 then
          begin
            E := EMxHalt.Create('abort');
            E.Status := K_abort;
            K.ExitOnResume(Threads[1].Process,E);
          end
          else Stop(I);
      if StopSelf then
      begin
        E := EMxHalt.Create('abort');
        E.Status := K_abort;
        raise E;
      end;
    end;
    'Threads.rem_thread': begin
      A[1].V.N := 0;
      for I := Id to High(Threads) do
        if Descends(I,Id) and (Threads[I].Process<>nil) then Exit;
      for I := Id to High(Threads) do
        if Descends(I,Id) then
        begin
          Threads[I].Removed := True;
          Threads[I].History := '';
        end;
      A[0].V.N := 0;
      A[1].V.N := 1;
    end;
  else raise EMxFault.Create('Unknown thread call '+Name) end;
end;
end.
