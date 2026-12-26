program ExLs;
{$mode objfpc}{$H+}
uses cthreads, SysUtils, ExCommand, ExPrograms, ExMxLs;

procedure Usage;
begin
  WriteLn(StdErr,'Usage: exls IMAGE [--as USER] [--mx] [OPTIONS] [PATH ...]');
  Halt(2);
end;

var I,UserIndex: Integer;
    S,AsUser: string;
    Args: TStringArray;
begin
  if ParamCount < 1 then Usage;
  I := 2;
  UserIndex := 0;
  AsUser := '';
  while I <= ParamCount do
  begin
    S := ParamStr(I);
    if (S = '') or (S[1] <> '-') or (S = '--') then Break;
    if S = '--as' then
    begin
      if UserIndex <> 0 then Usage;
      UserIndex := I;
      Inc(I);
      AsUser := ParamStr(I);
      if AsUser = '' then Usage;
    end;
    Inc(I);
  end;
  try
    Args := Arguments(2);
    if UserIndex > 0 then Delete(Args,UserIndex-2,2);
    if (Length(Args) > 0) and (Args[0] = '--mx') then
    begin
      Delete(Args,0,1);
      RunCommand('ls',@ExMxLs.Run,Args,AsUser);
    end
    else RunCommand('ls',@List,Args,AsUser);
  except
    on E: Exception do
    begin
      WriteLn(StdErr,'exls: ',E.Message);
      ExitCode := 1;
    end;
  end;
end.
