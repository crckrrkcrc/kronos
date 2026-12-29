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
