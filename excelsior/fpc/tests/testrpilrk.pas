program TestRpiLRK;
{$mode objfpc}{$H+}
uses cthreads, SysUtils, ExCommand, ExRpiLRK;

begin
  try
    RunCommand('lrk.pas',@ExRpiLRK.Run,Arguments(2),'')
  except
    on E: Exception do begin WriteLn(StdErr,E.Message); ExitCode:=1 end
  end
end.
