program UsrT9P5D7;
{$mode objfpc}{$H+}
uses ExProgram, ExArmApi;

{ Both tests exercise a CASE with a label outside the control variable's
  subrange. The Kronos compiler accepts the label, so keep its arm here. }
procedure Run(const Api: TArmApi);
type TDay = (mon,tue,wed);
var Day: mon..tue;
    A: Integer;
begin
  for Day:=mon to tue do
    case TDay(Day) of
      mon: A:=1;
      tue: A:=2;
      wed: A:=3
    end;
  if A<>2 then Api.Fail(Api.Context,'CASE range',nil);
  Api.Write(Api.Context,'PERMITS IMPOSSIBLE CASE LABEL...9.5-7 ',38)
end;

begin
  Run(CurrentApi^)
end.
