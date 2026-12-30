{$I exuserlegacyfileformat.inc}

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
begin
  if not (PC in [1..5]) then D.Trap(1);
  EmitFormat(D);
  D.ReturnFrame();
end;
