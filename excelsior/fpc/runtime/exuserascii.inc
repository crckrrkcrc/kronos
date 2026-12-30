procedure Run32(var PC: Integer; const D: TDirectContext);
var N,Value: Integer;
begin
  N := 0;
  while (N<=High(ASCIIEntry)) and (PC<>ASCIIEntry[N]) do Inc(N);
  if N=0 then D.ResultWord(0)
  else begin
    if N>High(ASCIIEntry) then D.Trap(1);
    Value := D.Argument();
    if (Value<0) or (Value>255) then D.Trap(2);
    case N of
      1: D.ResultWord(Kind(AnsiChar(Value)));
      2: D.ResultWord(Ord(Small(AnsiChar(Value))));
      3: D.ResultWord(Ord(Capital(AnsiChar(Value))));
    end;
  end;
  D.ReturnFrame();
end;
