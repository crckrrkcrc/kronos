program Login;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, Tasks;

procedure Run;
var State: TLoginState;
begin
  repeat
    StdIO.WriteString(#10'username: ');
    State := Tasks.LoginName;
    while State=loginChallenge do
    begin
      StdIO.WriteString(#10'password: ');
      State := Tasks.LoginPassword;
    end;
    if State=loginReady then Tasks.LoginStart;
  until False;
end;

begin
  Run
end.
