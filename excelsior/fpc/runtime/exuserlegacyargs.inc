procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Cursor,Index,Dest,Last,Param,Error: Integer;
begin
  { The cursor follows the twelve interface globals in task-local MX. }
  if (D.GlobalBase<=0) or (D.GlobalBase>D.Limit-13) then D.Trap(2);
  Cursor := D.GlobalBase+12;
  Index := D.MX[Cursor];
  if (PC in [1,6,7]) and (Index<0) then D.Trap(2);
  case PC of
    1: begin
      Last := D.Argument();
      Dest := D.Argument();
      Param := D.Reserve(2);
      D.WriteWord(Param,Dest);
      D.WriteWord(Param+1,Last);
      D.MX[Cursor] := D.Service(ArgTakeWord,Index,Param);
    end;
    2: ; { TakeParm leaves the arguments untouched. }
    3: D.MX[Cursor] := 0;
    4: D.ResultWord(D.Service(ArgFlag,Ord('-'),D.Argument() and 255));
    5: begin
      Dest := D.Argument();
      D.ResultWord(D.Service(ArgNumber,D.Argument() and 255,Dest));
    end;
    6: D.ResultWord(D.Service(ArgCount,0,0)-Index);
    7: begin
      Error := D.Service(ArgTakeNumber,Index,D.Argument());
      if Error=0 then D.MX[Cursor] := Index+1;
      D.ResultWord(Error);
    end;
  else D.Trap(1) end;
  D.ReturnFrame();
end;
