function Minimum(A,B: Integer): Integer;
begin
  if A<B then Result := A else Result := B;
end;

function Maximum(A,B: Integer): Integer;
begin
  if A>B then Result := A else Result := B;
end;

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var A,B: Integer;
begin
  if not (PC in [1,2]) then D.Trap(1);
  B := D.Argument();
  A := D.Argument();
  if PC=1 then D.ResultWord(Minimum(A,B)) else D.ResultWord(Maximum(A,B));
  D.ReturnFrame();
end;
