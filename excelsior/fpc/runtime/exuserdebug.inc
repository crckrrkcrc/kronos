procedure Run49(var PC: Integer; const D: TDirectContext);
var Last,Source: Integer;
begin
  if PC=DebugEntry[0] then D.ResultWord(0)
  else if PC=DebugEntry[1] then begin
    { deBug.print is empty. Only its VAL format is read at the call boundary. }
    D.Argument();
    D.Argument();
    Last := D.Argument();
    Source := D.Argument();
    D.Check(Source);
    D.Check(Int64(Source)+Last div 4);
  end else D.Trap(1);
  D.ReturnFrame();
end;
