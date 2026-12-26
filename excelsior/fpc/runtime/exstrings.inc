{ Native adaptations of Strings.m. Context lives only during a synchronous Format call. }
type
  PDestination = ^TDestination;
  TDestination = record
    Data: PAnsiChar;
    Position, Limit: TExInteger;
  end;

procedure WriteChunk(Context: Pointer; const Data: array of TExChar; Start, Count: TExInteger);
var D: PDestination;
begin
  D := Context;
  if D^.Position >= D^.Limit then Exit;
  if Count > D^.Limit-D^.Position then Count := D^.Limit-D^.Position;
  if Count > 0 then
  begin
    System.Move(Data[Start], D^.Data[D^.Position], Count);
    Inc(D^.Position, Count);
  end;
end;

procedure Image(var p_str: array of TExChar; var p_pos: TExInteger;
                const p_fmt: array of TExChar; const p_arg: array of const);
var D: TDestination;
begin
  if p_pos < 0 then raise ERangeError.Create('Negative image offset');
  if p_pos > High(p_str) then Exit;
  D.Data := @p_str[0];
  D.Position := p_pos;
  D.Limit := High(p_str);
  ExFormats.Format(@D, @WriteChunk, p_fmt, p_arg);
  p_pos := D.Position;
  p_str[p_pos] := #0;
end;

procedure Print(var p_str: array of TExChar; const p_fmt: array of TExChar;
                const p_arg: array of const);
var P: TExInteger;
begin
  P := 0;
  Image(p_str, P, p_fmt, p_arg);
end;

procedure Append(var p_str: array of TExChar; const p_fmt: array of TExChar;
                 const p_arg: array of const);
var P: TExInteger;
begin
  P := Len(p_str);
  Image(p_str, P, p_fmt, p_arg);
end;

procedure Move(var p_to: array of TExChar; p_t_ofs: TExInteger;
               const p_from: array of TExChar; p_f_ofs: TExInteger; p_len: TExInteger);
var I: TExInteger;
begin
  if p_len <= 0 then Exit;
  if (p_t_ofs < 0) or (p_f_ofs < 0) then raise ERangeError.Create('Negative move offset');
  if (p_t_ofs > High(p_to)) or (p_f_ofs > High(p_from)) then Exit;
  if p_len > Length(p_to)-p_t_ofs then p_len := Length(p_to)-p_t_ofs;
  if p_len > Length(p_from)-p_f_ofs then p_len := Length(p_from)-p_f_ofs;
  { Kronos low.cmove copies forward even when the buffers overlap. }
  for I := 0 to p_len-1 do p_to[p_t_ofs+I] := p_from[p_f_ofs+I];
end;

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
