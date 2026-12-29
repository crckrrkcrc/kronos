program UsrHome;
{$mode objfpc}{$H+}{$B-}{$J-}
uses tskArgs, Tasks;

procedure Run;
var Dir: PAnsiChar;

begin
  if tskArgs.Argc>0 then
    Tasks.UseHome
  else if Tasks.ReadHome(Dir) then begin
    Tasks.HomeText('#home is "');
    Tasks.HomeText(Dir);
    Tasks.HomeText('"'#10)
  end else Tasks.HomeText('#home is not defined'#10)
end;

begin
  Run
end.
