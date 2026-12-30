procedure RunLegacy(var PC: Integer; const D: TDirectContext);
begin
  if PC<>1 then D.Trap(1);
  { Preserve the same RTL sequence shared with other users of System.Random. }
  D.ResultWord(D.Service(ioRandom,0,0));
  D.ReturnFrame();
end;
