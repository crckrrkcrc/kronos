procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Signal: Integer;
begin
  if PC<>1 then D.Trap(1);
  Signal := D.Argument();
  { Wait(VAR s) passes the address of TimeSignal. Older callers pass its value. }
  if Signal=D.Global(2) then Signal := D.ReadWord(Signal);
  D.Service(ioWaitSignal,Signal,0);
  D.ReturnFrame();
end;
