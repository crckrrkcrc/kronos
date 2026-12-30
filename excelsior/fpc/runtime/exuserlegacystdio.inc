{$I exuserlegacyfileterminal.inc}
{$I exuserlegacyfileops.inc}

function StreamCall(const D: TDirectContext; Slot: Integer): Integer;
var FD,P,Mode,Count,Dest,Code,Ch,Used: Integer;
    Target: TGuestText;
begin
  P := D.Reserve(5);
  case Slot of
    1..3: begin
      TakePath(D,P);
      if Slot=3 then Code := D.Service(ftOpenNew,P,P+3)
      else Code := D.Service(ftOpenRead,P,P+3);
      if Code=0 then Exit(D.ReadWord(P+3));
      Exit(LongInt(-Int64(Code)));
    end;
    5: Target := ArgumentText(D,True);
    6,7: begin
      Count := D.Argument();
      Dest := D.Argument();
      SetTransfer(D,P,Dest,Count,0);
    end;
    8: begin
      Mode := D.Argument();
      D.WriteWord(P,D.Argument());
      D.WriteWord(P+1,Mode);
    end;
    40: D.WriteWord(P+3,D.Argument() and 255);
  end;
  FD := D.Argument();
  if D.Service(ftDescriptor,FD,0)<>ftLive then begin
    if Slot in [40,41] then D.Service(ftFault,ftBadStream,0);
    Exit(-ftBadDesc);
  end;
  Code := 0;
  case Slot of
    4: Code := D.Service(ftClose,FD,0);
    5: begin
      { The count includes the line delimiter and skipped carriage returns. }
      Used := 0;
      Count := 0;
      while Used<Target.Size do begin
        SetTransfer(D,P,P+3,1,0);
        if D.Service(ftRead,FD,P)<>0 then Break;
        Inc(Count);
        Ch := D.ReadByte(P+3,0);
        if Ch in [0,10,30] then Break;
        if Ch<>13 then begin Target.Data[Used] := AnsiChar(Ch); Inc(Used) end;
      end;
      if Target.Data<>nil then Target.Data[Used] := #0;
      Exit(Count);
    end;
    6,7: begin
      if Slot=6 then begin
        Code := D.Service(ftRead,FD,P);
        if Code=ftNoData then Code := 0;
      end else begin
        Code := D.Service(ftModify,FD,0);
        if Code=0 then Code := D.Service(ftWrite,FD,P);
      end;
      if Code=0 then Exit(D.ReadWord(P+1));
    end;
    8: begin
      Code := D.Service(ftSeek,FD,P);
      if Code=0 then Exit(D.Service(ftPosition,FD,0));
    end;
    40,41: begin
      SetTransfer(D,P,P+3,1,0);
      if Slot=40 then Code := D.Service(ftWrite,FD,P)
      else Code := D.Service(ftRead,FD,P);
      if Code<>0 then D.Service(ftFatalStream,FD,Code);
      Exit(D.ReadByte(P+3,0));
    end;
  end;
  Result := LongInt(-Int64(Code));
end;

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var P,Answer: Integer;
begin
  case PC of
    1..8,40,41: begin
      Answer := StreamCall(D,PC);
      if PC<>40 then D.ResultWord(Answer);
    end;
    10,36: begin
      SendArgument(D);
      Answer := D.Service(ftReadChar,0,0);
      D.ResultWord(Ord(Answer in [Ord('y'),Ord('Y'),13,10]));
      if PC=36 then EmitChars(D,#10);
    end;
    11: begin
      P := D.Reserve(5);
      NoName(D,P);
      TakeBuffer(D,P+3);
      D.Service(ftDiagnostic,LongInt(-Int64(D.Argument())),P);
    end;
    35: InputLine(D,True);
  else TerminalCall(D,PC-11) end;
  D.ReturnFrame();
end;
