procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Count,Dest,Op: Integer;
begin
  case PC of
    1,2: Op := ioObtainWords;
    3: Op := ioReleaseWords;
  else D.Trap(1) end;
  Count := D.Argument();
  Dest := D.Argument();
  D.Service(Op,Dest,Count);
  D.ReturnFrame();
end;
