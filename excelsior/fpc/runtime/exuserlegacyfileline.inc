{$I exuserlegacytext.inc}

procedure SendArgument(const D: TDirectContext);
var Address,Last: Integer;
    Text: TGuestText;
begin
  Last := D.Argument();
  Address := D.Argument();
  Text := GuestText(D,Address,Last,False);
  if Text.Size>0 then D.Service(ftEmit,Address,Text.Size);
end;

procedure EmitChars(const D: TDirectContext; const Value: ShortString);
var P,I: Integer;
begin
  P := D.Reserve((Length(Value)+3) div 4);
  for I := 1 to Length(Value) do D.WriteByte(P,I-1,Ord(Value[I]));
  D.Service(ftEmit,P,Length(Value));
  D.Release((Length(Value)+3) div 4);
end;

procedure InputLine(const D: TDirectContext; Prompt: Boolean);
var Target: TGuestText;
    Mode,Ch,Used,Address,Last: Integer;
begin
  Last := D.Argument();
  Address := D.Argument();
  Target := GuestText(D,Address,Last,True);
  if Last<0 then Address := 0;
  if Prompt then SendArgument(D);
  Mode := D.Service(ftSession,0,0);
  { Commit only the edited prefix. Erased characters never touch MX. }
  Used := 0;
  repeat
    Ch := D.Service(ftReadChar,0,0);
    if Ch=0 then begin
      if Mode=ftQuitOnEOF then begin
        D.Service(ftLineCopy,0,0);
        D.Service(ftStop,0,0);
        Exit;
      end;
      if (Mode=ftNeedInput) and (Used=0) then begin
        D.Service(ftLineCopy,0,0);
        D.Service(ftFault,ftMissingInput,0);
      end;
    end;
    if Ch in [0,10,13,30] then Break;
    if Ch in [8,127] then begin
      if Used>0 then begin
        Dec(Used);
        if Mode=ftEditor then EmitChars(D,#8' '#8);
      end;
    end else if Used<Target.Size then begin
      D.Service(ftLineByte,Used,Ch);
      Inc(Used);
      if Mode=ftEditor then EmitChars(D,AnsiChar(Ch));
    end;
  until False;
  D.Service(ftLineCopy,Address,Used);
end;
