unit BIO;
{$mode objfpc}{$H+}
interface

{ One reader per command. A nil path selects redirected input. The result
  is negative for no input, zero for a file and one for a terminal. }
function OpenInput(Path: PAnsiChar): LongInt;
function ReadInput(Buffer: Pointer; Count: LongInt): LongInt;
procedure CloseInput;
function CopyOp(Operation,Value: LongInt; Buffer: Pointer): LongInt;
{ Terminates the command with 'file service unavailable' on UART and SD. }
function FileOp(Operation,Value: LongInt; Buffer: Pointer): LongInt;
function MoveOp(Operation,Value: LongInt; Buffer: Pointer): LongInt;
function PatchOp(Operation,Value: LongInt; Buffer: Pointer): LongInt;

implementation

uses ExProgram, StdIO;

function OpenInput(Path: PAnsiChar): LongInt;
begin
  with CurrentApi^ do Result := OpenInput(Context,Path)
end;

function ReadInput(Buffer: Pointer; Count: LongInt): LongInt;
begin
  with CurrentApi^ do Result := ReadInput(Context,Buffer,Count)
end;

procedure CloseInput;
begin
  with CurrentApi^ do CloseInput(Context)
end;

function CopyOp(Operation,Value: LongInt; Buffer: Pointer): LongInt;
begin
  with CurrentApi^ do Result := CopyOp(Context,Operation,Value,Buffer)
end;

function FileOp(Operation,Value: LongInt; Buffer: Pointer): LongInt;
begin
  if not Assigned(CurrentApi^.FileOp) then StdIO.Fail('file service unavailable');
  with CurrentApi^ do Result := FileOp(Context,Operation,Value,Buffer)
end;

function MoveOp(Operation,Value: LongInt; Buffer: Pointer): LongInt;
begin
  with CurrentApi^ do Result := MoveOp(Context,Operation,Value,Buffer)
end;

function PatchOp(Operation,Value: LongInt; Buffer: Pointer): LongInt;
begin
  with CurrentApi^ do Result := PatchOp(Context,Operation,Value,Buffer)
end;

end.
