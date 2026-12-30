procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var LengthRef,PositionRef,Last,Buffer,Offset,Count,Param: Integer;
begin
  case PC of
    1: D.Service(devSerialReady,D.Argument(),0);
    2,3: begin
      LengthRef := D.Check(D.Argument());
      PositionRef := D.Check(D.Argument());
      Last := D.Argument();
      Buffer := D.Argument();
      Offset := D.ReadWord(PositionRef);
      Count := D.ReadWord(LengthRef);
      if (Last< -1) or (Last>1048576) then D.Service(devSerialError,0,0);
      if ((Last>=0) and ((Buffer<=0) or (Buffer>=D.Limit) or (Last div 4>=D.Limit-Buffer))) then D.Trap(2);
      if (Offset<0) or (Count<0) or (Int64(Offset)+Count>Last+1) then D.Service(devSerialError,1,0);
      if Count>0 then begin
        Param := D.Reserve(2);
        D.WriteWord(Param,Buffer);
        D.WriteWord(Param+1,Offset);
        if PC=2 then Count := D.Service(devSerialRead,Param,Count)
        else D.Service(devSerialWrite,Param,Count);
        { Update in order, even when both references point to one word. }
        D.AddWord(PositionRef,Count);
        D.AddWord(LengthRef,-Count);
      end;
    end;
  else D.Trap(1) end;
  D.ReturnFrame();
end;
