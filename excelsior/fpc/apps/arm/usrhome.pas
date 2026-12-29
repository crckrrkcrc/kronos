program UsrHome;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExProgram, ExArmShell, ExArmShellTools;

procedure Run(const Api: TArmShellApi);
var Dir: PAnsiChar;

  procedure Print(S: PAnsiChar);
  begin
    Api.Service(shHomeText,0,S)
  end;

begin
  if Api.Argc>0 then
    Api.Service(shUseHome,0,nil)
  else if Api.Service(shReadHome,0,@Dir)<>0 then begin
    Print('#home is "');
    Print(Dir);
    Print('"'#10)
  end else Print('#home is not defined'#10)
end;

begin
  Run(CurrentApi^)
end.
