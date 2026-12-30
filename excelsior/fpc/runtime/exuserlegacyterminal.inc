{$I exuserlegacyfileterminal.inc}

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
begin
  TerminalCall(D,PC);
  D.ReturnFrame();
end;
