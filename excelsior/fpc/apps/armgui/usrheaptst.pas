program UsrHeapTst;
{$mode objfpc}{$H+}
uses StdIO, tskArgs;

{ The original entry has test_heap commented out. It exercises tskArgs. }
procedure Run;
var Number,I,Count: LongInt;
    Value: PAnsiChar;
begin
  if tskArgs.ArgumentNumber('num',Number) then begin
    StdIO.WriteString('num=',4);
    if Number<0 then begin
      StdIO.WriteString('-',1);
      StdIO.WriteNumber(Cardinal(-Int64(Number)))
    end else StdIO.WriteNumber(Number);
    StdIO.WriteString(#10,1)
  end else StdIO.WriteString('num undef'#10,-1);
  if tskArgs.ArgumentValue('str',Value,Count) then begin
    StdIO.WriteString('str=',4);
    StdIO.WriteString(Value,Count);
    StdIO.WriteString(#10,1)
  end else StdIO.WriteString('str undef'#10,-1);
  for I:=0 to tskArgs.WordCount-1 do begin
    StdIO.WriteString(tskArgs.WordAt(I),-1);
    StdIO.WriteString(#10,1)
  end
end;

begin
  Run
end.
