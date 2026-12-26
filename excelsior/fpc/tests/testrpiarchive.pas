program TestRpiArchive;
{$mode objfpc}{$H+}
uses cthreads, SysUtils, ExCommand, ExPrograms, ExRpiArchive, ExLoader, ExSession, ExRpiSK;

{$I shelloptions.inc}

procedure RegisterAll(Loader: TExLoader);
begin
  RegisterPrograms(Loader);
  RegisterArchiveApps(Loader);
  Loader.RegisterModule('sk.pas',[],0,nil,nil,@ExRpiSK.Run)
end;

begin
  ParseOptions;
  try
    RunCommand('shell',@Shell,Tokens,AsUser,SaveAs,@RegisterAll,Devices)
  except
    on E: Exception do begin WriteLn(StdErr,E.Message); ExitCode:=1 end
  end
end.
