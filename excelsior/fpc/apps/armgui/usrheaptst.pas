unit UsrHeapTst;
{$mode objfpc}{$H+}
interface
implementation
uses ExArmApi;

{ The original entry has test_heap commented out. It exercises tskArgs. }
procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Number,I,Count: LongInt;
    Value: PAnsiChar;
begin
  if Api.ArgumentNumber(Api.Context,'num',Number) then begin
    Api.Write(Api.Context,'num=',4);
    if Number<0 then begin
      Api.Write(Api.Context,'-',1);
      Api.WriteNumber(Api.Context,Cardinal(-Int64(Number)))
    end else Api.WriteNumber(Api.Context,Number);
    Api.Write(Api.Context,#10,1)
  end else Api.Write(Api.Context,'num undef'#10,-1);
  if Api.ArgumentValue(Api.Context,'str',Value,Count) then begin
    Api.Write(Api.Context,'str=',4);
    Api.Write(Api.Context,Value,Count);
    Api.Write(Api.Context,#10,1)
  end else Api.Write(Api.Context,'str undef'#10,-1);
  for I:=0 to Api.WordCount-1 do begin
    Api.Write(Api.Context,Api.Words[I],-1);
    Api.Write(Api.Context,#10,1)
  end
end;
end.
