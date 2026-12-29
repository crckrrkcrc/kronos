procedure IScan(var p_num: TExWord; const p_str: array of TExChar;
                var p_pos: TExInteger; var p_done: Boolean);
var
  Negative: Boolean;
  First, I, Base, Digit: TExInteger;
  Magnitude, Limit: QWord;
  C: AnsiChar;

  function At(Index: TExInteger): AnsiChar;
  begin
    if Index > High(p_str) then Exit(#0);
    Result := UpCase(p_str[Index]);
  end;

begin
  p_done := False;
  if p_pos < 0 then Exit;
  while At(p_pos) = ' ' do Inc(p_pos);
  Negative := At(p_pos) = '-';
  if At(p_pos) in ['+', '-'] then Inc(p_pos);
  First := p_pos;
  Base := 10;
  while At(p_pos) in ['0'..'9','A'..'F'] do
  begin
    if (At(p_pos) in ['B','C']) and
       not (At(p_pos+1) in ['0'..'9','A'..'F','H']) then
    begin
      Base := 8;
      Break;
    end;
    Inc(p_pos);
  end;
  if p_pos = First then Exit;
  if At(p_pos) = 'H' then Base := 16;
  if Base = 10 then Limit := $80000000 else Limit := $FFFFFFFF;
  Magnitude := 0;
  for I := First to p_pos-1 do
  begin
    C := At(I);
    if C <= '9' then Digit := Ord(C)-48 else Digit := Ord(C)-55;
    if Digit >= Base then Exit;
    Magnitude := Magnitude*Base + Digit;
    if Magnitude > Limit then Exit;
  end;
  if Base <> 10 then Inc(p_pos);
  if Negative then p_num := Cardinal(-Int64(Magnitude)) else p_num := Magnitude;
  p_done := True;
end;

procedure RScan(var p_real: Single; const p_str: array of TExChar;
                var p_pos: TExInteger; var p_done: Boolean);
const MaxFinite = 3.4028234663852886e38;
      MinNormal = 1.1754943508222875e-38;
var I, E, Digit: TExInteger;
    Negative, Inverse: Boolean;
    X, Factor: Single;

  function Peek: AnsiChar;
  begin
    if I > High(p_str) then Exit(#0);
    Result := p_str[I];
  end;

begin
  p_done := False;
  I := p_pos;
  if I < 0 then Exit;
  while Peek = ' ' do Inc(I);
  Negative := Peek = '-';
  if Peek in ['+','-'] then Inc(I);
  if not (Peek in ['0'..'9']) then Exit;
  X := 0;
  while Peek in ['0'..'9'] do
  begin
    Digit := Ord(Peek)-48;
    if X >= (MaxFinite-Digit)/10 then Exit;
    X := X*10 + Digit;
    Inc(I);
  end;
  if Peek = '.' then
  begin
    Inc(I);
    Factor := 0.1;
    while Peek in ['0'..'9'] do
    begin
      X := X + (Ord(Peek)-48)*Factor;
      Factor := Factor/10;
      Inc(I);
    end;
  end;
  if Peek in ['e','E'] then
  begin
    Inc(I);
    Inverse := Peek = '-';
    if Peek in ['+','-'] then Inc(I);
    if not (Peek in ['0'..'9']) then Exit;
    E := 0;
    while Peek in ['0'..'9'] do
    begin
      E := E*10 + Ord(Peek)-48;
      if E > 38 then Exit;
      Inc(I);
    end;
    while E > 0 do
    begin
      if Inverse then
      begin
        if X <= MinNormal*10 then Exit;
        X := X/10;
      end
      else begin
        if X >= MaxFinite/10 then Exit;
        X := X*10;
      end;
      Dec(E);
    end;
  end;
  if Negative then X := -X;
  p_real := X;
  p_pos := I;
  p_done := True;
end;
