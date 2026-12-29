unit osKernel;
{$mode objfpc}{$H+}
interface

procedure Yield;
function ClockMs: Cardinal;
function AdminOp(Operation,Value: LongInt; Buffer: Pointer): LongInt;
function ClockOp(Operation,Value: LongInt; Buffer: Pointer): LongInt;

implementation

uses ExProgram;

procedure Yield;
begin
  with CurrentApi^ do Yield(Context)
end;

function ClockMs: Cardinal;
begin
  with CurrentApi^ do Result := ClockMs(Context)
end;

function AdminOp(Operation,Value: LongInt; Buffer: Pointer): LongInt;
begin
  with CurrentApi^ do Result := AdminOp(Context,Operation,Value,Buffer)
end;

function ClockOp(Operation,Value: LongInt; Buffer: Pointer): LongInt;
begin
  with CurrentApi^ do Result := ClockOp(Context,Operation,Value,Buffer)
end;

end.
