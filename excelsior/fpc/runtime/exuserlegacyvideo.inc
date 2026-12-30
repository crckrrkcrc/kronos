procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Param,X,Y,Right,Top,Value,Row: Integer;

  procedure Draw(Op,Left,Bottom,U,V: Integer);
  begin
    D.WriteWord(Param,Left);
    D.WriteWord(Param+1,Bottom);
    D.WriteWord(Param+2,U);
    D.WriteWord(Param+3,V);
    D.Service(Op,Param,0);
  end;

begin
  case PC of
    2: begin
      Value := D.Argument();
      if Value in [0..3] then D.WriteWord(D.Global(6),Value);
    end;
    3: begin
      Value := D.Argument();
      if Value in [0..2] then D.WriteWord(D.Global(7),Value);
    end;
    5: D.Service(devFill,D.Argument(),0);
    6,7,8,10,11: begin
      if PC=11 then D.Argument();  { unused cursor shape }
      if PC=8 then Value := D.Argument();
      if PC in [6,10] then begin Top := D.Argument(); Right := D.Argument() end;
      Y := D.Argument();
      X := D.Argument();
      Param := D.Reserve(6);
      if PC=11 then begin
        D.WriteWord(Param+4,3);
        D.WriteWord(Param+5,0);
        { In XOR mode the centre must be drawn exactly once. }
        Draw(devLine,X-5,Y,X+5,Y);
        Draw(devLine,X,Y-5,X,Y-1);
        Draw(devLine,X,Y+1,X,Y+5);
      end else begin
        D.WriteWord(Param+4,D.ReadWord(D.Global(6)) and 3);
        D.WriteWord(Param+5,D.ReadWord(D.Global(7)));
        case PC of
          6: Draw(devLine,X,Y,Right,Top);
          7: Draw(devLine,X,Y,X,Y);
          8: Draw(devCircle,X,Y,Value,0);
          10: Draw(devRect,X,Y,Right,Top);
        end;
      end;
    end;
    16: begin
      { Row is the fifth argument and lives under the cross-module frame. }
      if (D.Frame<2) or (D.Frame>D.Limit-4) then D.Trap(2);
      Row := D.ReadWord(D.Frame-1);
      Param := D.Reserve(4);
      D.WriteWord(Param+3,D.Argument());
      D.WriteWord(Param+2,D.Argument());
      D.WriteWord(Param+1,D.Argument());
      D.WriteWord(Param,D.Argument());
      D.Service(devTextRow,Param,Row);
    end;
  else D.Trap(1) end;
  D.ReturnFrame();
end;
