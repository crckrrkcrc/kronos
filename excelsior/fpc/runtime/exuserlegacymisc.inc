procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var A,B: Integer;
begin
  if not (PC in [1,2]) then D.Trap(1);
  B := D.Argument();
  A := D.Argument();
  if (A<B)=(PC=1) then D.ResultWord(A) else D.ResultWord(B);
  D.ReturnFrame();
end;
