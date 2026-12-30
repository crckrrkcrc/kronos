procedure EmitFormat(const D: TDirectContext);
var P,Last,Args,HighArg,Fmt: Integer;
begin
  HighArg := D.Argument();
  Args := D.Argument();
  Last := D.Argument();
  Fmt := D.Argument();
  P := D.Reserve(4);
  D.WriteWord(P,Fmt);
  D.WriteWord(P+1,Last);
  D.WriteWord(P+2,Args);
  D.WriteWord(P+3,HighArg);
  D.Service(ftFormat,P,0);
end;
