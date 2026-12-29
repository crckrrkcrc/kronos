program Login;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExProgram, ExArmShell;

procedure Run(const Api: TArmShellApi);
var State: LongInt;
begin
  repeat
    Api.Service(shWrite,-1,PAnsiChar(#10'username: '));
    State := Api.Service(shLoginName,0,nil);
    while State=loginChallenge do
    begin
      Api.Service(shWrite,-1,PAnsiChar(#10'password: '));
      State := Api.Service(shLoginPassword,0,nil);
    end;
    if State=loginReady then Api.Service(shLoginStart,0,nil);
  until False;
end;

begin
  Run(CurrentApi^)
end.
