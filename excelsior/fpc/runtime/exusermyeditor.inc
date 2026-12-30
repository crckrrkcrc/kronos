procedure Run44(var PC: Integer; const D: TDirectContext);
var N,Index,Last,Name: Integer;
begin
  N := 0;
  while (N<=5) and (MyEditorEntry[N]<>PC) do Inc(N);
  case N of
    0: begin
      { These are MX procedure tokens. Editors can replace them in place. }
      for Index := 2 to 17 do D.WriteWord(D.Global(Index),D.Token(0,5));
      D.WriteWord(D.Global(18),D.Token(0,3));
      D.WriteWord(D.Global(19),D.Token(0,2));
      D.WriteWord(D.Global(20),D.Token(0,4));
      D.WriteWord(D.Global(21),D.Token(0,1));
      D.ResultWord(0);
    end;
    1: ;  { start }
    2,3: begin
      if N=2 then D.Argument();  { leave }
      Last := D.Argument();
      Name := D.Argument();
      if Last>=0 then begin
        if Last>1048576 then D.Trap(2);
        D.Check(Name);
      end;
      D.ResultWord(1);
    end;
    4: D.ResultWord(1);
    5: D.TrapValue(0,81);
  else D.Trap(1) end;
  D.ReturnFrame();
end;
