program echo;
{$mode objfpc}{$H+}{$B-}
uses StdIO, tskEnv;

procedure Run;
var Value: PAnsiChar;
    Count,I: LongInt;
begin
  if tskEnv.GetEnv('ARGS',Value,Count) then
  begin
    I := 0;
    while I < Count do
    begin
      if (Value[I] = '\') and (I+1 < Count) and (Value[I+1] = 'n') then
      begin
        Value[I] := #13;
        Inc(I);
        Value[I] := #10;
      end
      else if Value[I] = #30 then Value[I] := #10;
      Inc(I);
    end;
    StdIO.WriteString(Value,Count);
  end;
  StdIO.WriteString(#10,1);
end;

begin
  Run
end.
