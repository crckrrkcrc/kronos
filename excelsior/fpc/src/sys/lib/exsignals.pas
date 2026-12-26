unit ExSignals;
{$mode objfpc}
interface
uses ExKernel;

{ Signals.m maps send, wait, signal(n), clear, broadcast and sendings to
  TExSignal.Send, Wait, Send(n), Clear, Broadcast and Pending. The kernel
  owns the queues. RemoveSignal/RemoveMutex reject outstanding users. }
function Awaited(S: TExSignal): Boolean;
function DelayWait(S: TExSignal; Milliseconds: Integer): Integer;
function DelayAcquire(M: TExMutex; Milliseconds: Integer): Boolean;
function Alts(K: TExKernel; Milliseconds: Integer; const Group: array of TExSignal): Integer;
function Alt(K: TExKernel; Milliseconds: Integer; const Group: array of TExSignal): TExSignal;

implementation

function Ticks(Ms: Integer): Integer;
begin
  Result := (Int64(Ms)+TickMilliseconds-1) div TickMilliseconds;
end;

function Awaited(S: TExSignal): Boolean;
begin
  Result := S.Waiting>0;
end;

function DelayWait(S: TExSignal; Milliseconds: Integer): Integer;
begin
  Result := S.WaitDel(Ticks(Milliseconds));
end;

function DelayAcquire(M: TExMutex; Milliseconds: Integer): Boolean;
begin
  Result := M.AcquireDel(Ticks(Milliseconds));
end;

function Alts(K: TExKernel; Milliseconds: Integer; const Group: array of TExSignal): Integer;
begin
  Result := K.AltWait(Ticks(Milliseconds),Group);
end;

function Alt(K: TExKernel; Milliseconds: Integer; const Group: array of TExSignal): TExSignal;
var N: Integer;
begin
  N := Alts(K,Milliseconds,Group);
  if N<0 then Exit(nil);
  Result := Group[N];
end;
end.
