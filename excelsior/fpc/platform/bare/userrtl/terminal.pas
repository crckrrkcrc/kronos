unit Terminal;
{$mode objfpc}{$H+}
interface

function HasGui: Boolean;
{ Terminates the command with 'GUI service unavailable' on UART and SD. }
function Gui(Operation,X,Y: LongInt; Buffer: Pointer): LongInt;

implementation

uses ExProgram, StdIO;

function HasGui: Boolean;
begin
  Result := Assigned(CurrentApi^.Gui)
end;

function Gui(Operation,X,Y: LongInt; Buffer: Pointer): LongInt;
begin
  if not Assigned(CurrentApi^.Gui) then StdIO.Fail('GUI service unavailable');
  Result := CurrentApi^.Gui(Operation,X,Y,Buffer)
end;

end.
