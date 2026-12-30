procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Key: Integer;
begin
  if PC<>1 then D.Trap(1);
  Key := D.Service(devReadKey,0,0);
  if Key=-2 then Key := D.Service(devReadChar,0,0);
  if Key<0 then begin D.Finish(); Exit end;
  D.ResultWord(Key);
  D.ReturnFrame();
end;
