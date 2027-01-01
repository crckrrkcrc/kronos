program version;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO;

{$I exbuildinfo.inc}

procedure Run;
begin
  StdIO.WriteString('Excelsior iV  v1.310  (c) 1990 KRONOS'#10);
  StdIO.WriteString('commit ' + BuildCommit + ' built ' + BuildTimeUTC + #10)
end;

begin
  Run
end.
