{$I exuserlegacyfileline.inc}

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
begin
  if PC<>1 then D.Trap(1);
  InputLine(D,True);
  D.ReturnFrame();
end;
