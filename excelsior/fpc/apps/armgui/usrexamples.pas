unit UsrExamples;
{$mode objfpc}{$H+}
interface
implementation
uses ExArmApi, ExArmFile;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var First,Count: LongInt;
begin
  First:=0;
  repeat
    Count:=Api.FileOp(Api.Context,afInstallBatch,First,nil);
    Inc(First,Count)
  until Count<ExampleBatch;
  Api.Write(Api.Context,'Examples ready. Use cd /graph'#10,-1)
end;
end.
