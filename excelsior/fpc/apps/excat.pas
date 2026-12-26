program ExCat;
{$mode objfpc}{$H+}
uses cthreads, SysUtils, ExCommand, ExPrograms, ExTerminal;

begin
  if (ParamCount < 1) or
     ((ParamStr(2) = '--as') and (ParamStr(3) = '')) or
     (((ParamCount = 1) or ((ParamStr(2) = '--as') and (ParamCount = 3))) and
      not TerminalHandle(StdInputHandle)) then
  begin
    WriteLn(StdErr,'Usage: excat IMAGE [--as USER] [PATH ...]');
    Halt(2);
  end;
  try
    if ParamStr(2) = '--as' then RunCommand('cat',@Cat,Arguments(4),ParamStr(3))
    else RunCommand('cat',@Cat,Arguments(2),'');
  except
    on E: Exception do
    begin
      WriteLn(StdErr,'excat: ',E.Message);
      ExitCode := 1;
    end;
  end;
end.
