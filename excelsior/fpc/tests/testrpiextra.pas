program TestRpiExtra;
{$mode objfpc}{$H+}
uses cthreads, SysUtils, ExCommand, ExLoader, ExStdIO, ExRpiExtra;

procedure Exercise(T: TExTask);
begin
  T.RunChild(ParamStr(2),Arguments(4),Default(TRedirect))
end;

begin
  RunCommand('testextra',@Exercise,nil,'',ParamStr(3),@RegisterExtraApps)
end.
