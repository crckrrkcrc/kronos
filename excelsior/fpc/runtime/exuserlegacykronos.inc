procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var A,B,Count: Integer;
begin
  case PC of
    1: begin
      Count := D.Argument();
      B := D.Argument();
      A := D.Argument();
      D.ForwardWords(A,B,Count);
    end;
    2,3: begin
      B := D.Argument() and 31;
      A := D.Argument();
      if PC=2 then D.ResultWord(LongInt(Cardinal(A) shr B))
      else D.ResultWord(LongInt(Cardinal(A) shl B));
    end;
    4: D.ResultWord(D.ReadMask());
    5: begin
      { ReturnFrame restores the saved mask for this cross-module call. }
      if (D.Frame<=0) or (D.Frame>D.Limit-4) then D.Trap(2);
      D.WriteWord(D.Frame+3,D.Argument());
    end;
  else D.Trap(1) end;
  D.ReturnFrame();
end;
