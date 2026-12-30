{$I exuserlegacytext.inc}

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Last,Dest: Integer;
    Buffer: TGuestText;
begin
  if PC<>1 then D.Trap(1);
  Last := D.Argument();
  Dest := D.Argument();
  Buffer := GuestText(D,Dest,Last,True);
  { The code is a flag. BIO owns the error even inside its callback. }
  if D.Argument()<>0 then D.Service(ioFileDiagnostic,Dest,Last)
  else if Buffer.Data<>nil then Buffer.Data[0] := #0;
  D.ReturnFrame();
end;
