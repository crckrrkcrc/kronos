procedure Run41(var PC: Integer; const D: TDirectContext);
const
  EndOfInput = 28;
  NoData = $0A3;
var
  N,Dest,Last,Count,Ch,Arg,Bound,HighArg,Fmt,Buffer,Code: Integer;
  {$I exuserioformat.inc}

  procedure Send(Address,Length: Integer);
  begin
    if Length>0 then D.Service(ioWriteBytes,Address,Length);
  end;

begin
  N := 0;
  while (N<=13) and (StdIOEntry[N]<>PC) do Inc(N);
  D.WriteWord(D.Global(2),1);
  case N of
    0: begin
      D.WriteWord(D.Global(3),0);
      D.WriteWord(D.Global(4),0);
      D.WriteWord(D.Global(5),EndOfInput);
      D.WriteWord(D.Global(6),0);
      D.WriteWord(D.Global(7),1);
      D.ResultWord(0);
    end;
    1,9: begin
      Ch := D.Argument();
      Buffer := D.Reserve(1);
      D.WriteWord(Buffer,Ch and 255);
      Send(Buffer,1);
      D.WriteWord(D.Global(4),1);
    end;
    2,7: begin
      Dest := D.Check(D.Argument());
      Ch := D.Service(ioReadByte,0,0);
      if Ch<0 then begin
        D.WriteWord(Dest,EndOfInput);
        D.WriteWord(D.Global(2),0);
        D.WriteWord(D.Global(3),NoData);
        D.WriteWord(D.Global(4),0);
      end else begin
        if Ch=10 then Ch := 30;
        D.WriteWord(Dest,Ch);
        D.WriteWord(D.Global(4),1);
      end;
    end;
    3,10: begin
      Last := D.Argument();
      Dest := D.Argument();
      if Last>1048576 then D.Trap(2);
      Count := 0;
      if Last>=0 then begin
        if (Dest<=0) or (Dest>=D.Limit) then D.Trap(2);
        while (Count<=Last) and (Count<(D.Limit-Dest)*4) and
              (D.ReadByte(Dest,Count)<>0) do Inc(Count);
      end;
      if Count>1048576 then D.Trap(2);
      Send(Dest,Count);
      D.WriteWord(D.Global(4),Count);
    end;
    4,11: begin
      Buffer := D.Reserve(1);
      D.WriteWord(Buffer,10);
      D.Service(ioWriteBytes,Buffer,1);
    end;
    5,8: begin
      Last := D.Argument();
      Dest := D.Argument();
      Count := 0;
      if Last>=0 then begin
        if (Dest<=0) or (Dest>=D.Limit) or (Last>=(D.Limit-Dest)*4) then D.Trap(2);
        while Count<=Last do begin
          Ch := D.Service(ioReadByte,0,0);
          if Ch<0 then Break;
          if (Ch=10) or (Ch=30) then begin
            D.WriteByte(Dest,Count,0);
            Inc(Count);
            Break;
          end;
          D.WriteByte(Dest,Count,Ch);
          Inc(Count);
        end;
        if Count<=Last then D.WriteByte(Dest,Count,0);
        if Count=0 then D.WriteByte(Dest,0,EndOfInput);
      end;
      D.WriteWord(D.Global(4),Count);
    end;
    6: D.ResultWord(D.Service(ioIsTTY,D.Argument(),0));
    12,13: begin
      HighArg := D.Argument();
      Arg := D.Argument();
      Bound := D.Argument();
      Fmt := D.Argument();
      Buffer := FormatText(Fmt,Bound,Arg,HighArg);
      if N=13 then begin
        Code := D.Argument();
        Count := FormatCode(Code,0,Buffer,-1,0);
        D.WriteWord(D.Global(2),D.Service(ioCatalogStatus,0,1));
        if D.ReadWord(D.Global(2))=0 then
          D.WriteWord(D.Global(3),D.Service(ioCatalogError,0,0));
      end else Count := D.Service(ioFormat,Buffer,0);
      D.WriteWord(D.Global(4),Count);
    end;
  else D.Trap(1) end;
  D.ReturnFrame();
end;