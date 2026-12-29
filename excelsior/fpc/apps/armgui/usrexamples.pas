program UsrExamples;
{$mode objfpc}{$H+}
uses ExProgram, ExArmApi, ExArmFile;

procedure Run(const Api: TArmApi);
var First,Count: LongInt;
begin
  First:=0;
  repeat
    Count:=Api.FileOp(Api.Context,afInstallBatch,First,nil);
    Inc(First,Count)
  until Count<ExampleBatch;
  Api.Write(Api.Context,'Examples ready. Use cd /graph'#10,-1)
end;

begin
  Run(CurrentApi^)
end.
