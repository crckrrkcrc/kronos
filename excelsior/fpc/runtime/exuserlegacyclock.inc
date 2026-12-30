procedure RunLegacy(var PC: Integer; const D: TDirectContext);
const Milliseconds = 2;  { Ord(ExTime.tuMilisec) }
begin
  case PC of
    1: D.ResultWord(D.Service(ioSysTime,Milliseconds,0));
    2: D.ResultWord(D.Service(ioTime,0,0));
  else D.Trap(1) end;
  D.ReturnFrame();
end;
