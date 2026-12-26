unit ExTimeCmd;
{$mode objfpc}{$H+}
interface
uses ExLoader;

procedure Run(T: TExTask);

implementation
uses SysUtils, ExShellLib, ExStdIO, ExTime;

type
  TTimedShell = class(TExShellLib)
  protected
    procedure ChangePrivilege(Enabled: Boolean); override;
    procedure DispatchLine(Line: RawByteString); override;
  public
    procedure Measure;
  end;

procedure TTimedShell.ChangePrivilege(Enabled: Boolean);
begin
  raise ECommandError.Create('privilege change requires a session');
end;

procedure TTimedShell.DispatchLine(Line: RawByteString);
var Echo: RawByteString;
begin
  GetEcho(Echo);
  SystemCommand(Line,Echo);
end;

procedure TTimedShell.Measure;
var Start,Elapsed: Integer;
begin
  if Length(Task.Args.Raw) = 0 then Exit;
  Start := SysTime(Task.Kernel,tuMilisec);
  { ARGS joins tokens with spaces. Re-parsing it would turn quoted
    arguments into shell operators, so retain the loader's token array. }
  ExecuteTokens(Task.Args.Raw,Default(TRedirect),False,nil);
  Elapsed := SysTime(Task.Kernel,tuMilisec)-Start;
  Task.IO.WriteLn(Format('time = %d.%.3d secs',[Elapsed div 1000,Elapsed mod 1000]));
end;

procedure Run(T: TExTask);
var S: TTimedShell;
begin
  S := TTimedShell.Create(T);
  try
    S.Measure;
  finally
    S.Free;
  end;
end;
end.
