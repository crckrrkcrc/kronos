function MatchBytes(Patt,Name: PAnsiChar; PattSize,NameSize: Integer): Boolean;
var I,J,Star,Resume: Integer;
    Hit: Boolean;
    C: AnsiChar;
begin
  I := 0; J := 0; Star := 0; Resume := 0;
  while J < NameSize do
  begin
    Hit := False;
    if I < PattSize then
      case Patt[I] of
        '*': begin
          Inc(I); Star := I; Resume := J;
          Continue;
        end;
        '?': begin Hit := True; Inc(I) end;
        '[': begin
          Inc(I);
          while (I < PattSize) and (Patt[I] <> ']') do
          begin
            C := Patt[I]; Inc(I);
            if (I+1 < PattSize) and (Patt[I] = '-') and (Patt[I+1] <> ']') then
            begin
              if (Name[J] >= C) and (Name[J] <= Patt[I+1]) then Hit := True;
              Inc(I,2);
            end
            else if C = Name[J] then Hit := True;
          end;
          Inc(I);
        end;
      else
        Hit := Patt[I] = Name[J];
        Inc(I);
      end;
    if Hit then Inc(J)
    else if Star <> 0 then
    begin
      Inc(Resume);
      J := Resume;
      I := Star;
    end
    else Exit(False);
  end;
  while (I < PattSize) and (Patt[I] = '*') do Inc(I);
  Result := I >= PattSize;
end;
