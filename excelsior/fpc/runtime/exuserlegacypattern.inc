{$I exuserlegacytext.inc}
{$I exmatchbytes.inc}

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Name,Mask: TGuestText;
begin
  if PC<>1 then D.Trap(1);
  Name := ArgumentText(D);
  Mask := ArgumentText(D);
  D.ResultWord(Ord(MatchBytes(Mask.Data,Name.Data,Mask.Size,Name.Size)));
  D.ReturnFrame();
end;
