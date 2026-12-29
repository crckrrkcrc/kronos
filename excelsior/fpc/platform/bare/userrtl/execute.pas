unit Execute;
{$mode objfpc}{$H+}
interface

procedure ExecArgs;

implementation

uses ExProgram;

procedure ExecArgs;
begin
  with CurrentApi^ do ExecArgs(Context)
end;

end.
