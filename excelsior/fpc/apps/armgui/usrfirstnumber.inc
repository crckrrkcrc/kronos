{ Args.Num? consumes the first word. Accept the radix prefixes of Val
  without linking the hosted string conversion routines. }
function FirstNumber(Default: Integer): Integer;
var S: PAnsiChar;
    Base,Digit,Value,Limit: Cardinal;
    Negative: Boolean;
begin
  S:=tskArgs.WordAt(0);
  if S=nil then Exit(Default);
  while (S^<>#0) and (S^<=' ') do Inc(S);
  Negative:=S^='-';
  if Negative or (S^='+') then Inc(S);
  Base:=10;
  case S^ of
    '$': begin Base:=16; Inc(S) end;
    '&': begin Base:=8; Inc(S) end;
    '%': begin Base:=2; Inc(S) end;
    '0': if S[1] in ['x','X'] then begin Base:=16; Inc(S,2) end
  end;
  if S^=#0 then Exit(Default);
  Limit:=Cardinal(High(Integer))+Ord(Negative);
  Value:=0;
  while S^<>#0 do begin
    case S^ of
      '0'..'9': Digit:=Ord(S^)-Ord('0');
      'a'..'f': Digit:=Ord(S^)-Ord('a')+10;
      'A'..'F': Digit:=Ord(S^)-Ord('A')+10;
      else Exit(Default)
    end;
    if Digit>=Base then Exit(Default);
    { Check the magnitude before multiplying. The negative range has
      one more value, including for non-decimal input. }
    case Base of
      10: if (Value>High(Integer) div 10) or
             ((Value=High(Integer) div 10) and (Digit>Limit-10*(High(Integer) div 10))) then Exit(Default);
      16: if Value>(Limit-Digit) shr 4 then Exit(Default);
      8: if Value>(Limit-Digit) shr 3 then Exit(Default);
      2: if Value>(Limit-Digit) shr 1 then Exit(Default)
    end;
    Value:=Value*Base+Digit;
    Inc(S)
  end;
  if Value>High(Integer) then Exit(Low(Integer));
  if Negative then Result:=-Integer(Value) else Result:=Integer(Value)
end;
