unit echo;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Value: PAnsiChar;
    Count,I: LongInt;
begin
  if Api.GetEnv(Api.Context,'ARGS',Value,Count) then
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
    Api.Write(Api.Context,Value,Count);
  end;
  Api.Write(Api.Context,#10,1);
end;
end.
