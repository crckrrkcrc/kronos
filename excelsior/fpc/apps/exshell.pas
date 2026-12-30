program ExShell;
{$mode objfpc}{$H+}
uses {$ifdef unix}cthreads,{$endif} SysUtils, ExCommand, ExPrograms, ExSession;

{$I shelloptions.inc}
begin
  ParseOptions;
  try
    if LoginMode then RunCommand('login',@Login,nil,'',SaveAs,@RegisterLoginPrograms,Devices)
    else if Original then RunCommand('shell',@MxShell,Tokens,AsUser,SaveAs,@RegisterPrograms,Devices)
    else RunCommand('shell',@Shell,Tokens,AsUser,SaveAs,@RegisterPrograms,Devices);
  except
    on E: Exception do
    begin
      WriteLn(StdErr,'exshell: ',E.Message);
      ExitCode := 1;
    end;
  end;
end.
