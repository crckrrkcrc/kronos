program UsrExamples;
{$mode objfpc}{$H+}
uses ExArmFile, StdIO, BIO;

procedure Run;
var First,Count: LongInt;
begin
  First:=0;
  repeat
    Count:=BIO.FileOp(afInstallBatch,First,nil);
    Inc(First,Count)
  until Count<ExampleBatch;
  StdIO.WriteString('Examples ready. Use cd /graph'#10,-1)
end;

begin
  Run
end.
