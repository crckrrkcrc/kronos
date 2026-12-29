unit SysUtils;
{$mode objfpc}{$H+}
interface

{ Borrowed, zero-terminated bytes in the task's API area. }
function GetCurrentDir: PAnsiChar;
procedure Fail(Message: PAnsiChar);

implementation

uses ExProgram;

function GetCurrentDir: PAnsiChar;
begin
  Result := CurrentApi^.Cwd;
end;

procedure Fail(Message: PAnsiChar);
begin
  with CurrentApi^ do Fail(Context,Message,nil);
end;

end.
