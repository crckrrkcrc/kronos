procedure RunLegacy(var PC: Integer; const D: TDirectContext);
begin
  if PC<>1 then D.Trap(1);
  D.Service(ioRegisterFinal,D.Argument(),0);
  D.ReturnFrame();
end;
