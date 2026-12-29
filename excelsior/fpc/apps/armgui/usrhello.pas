program UsrHello;
{$mode objfpc}{$H+}
uses StdIO;

procedure Run;
begin
  StdIO.WriteString('Hello ',-1);
  StdIO.WriteString('World'#10,-1)
end;

begin
  Run
end.
