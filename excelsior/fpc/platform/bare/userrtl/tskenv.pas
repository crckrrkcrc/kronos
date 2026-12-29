unit tskEnv;
{$mode objfpc}{$H+}
interface

{ Data is borrowed until the next GetEnv, EnvAt or tskArgs.ArgumentValue.
  GetEnv stops at the first zero byte. EnvAt returns the full byte count. }
function GetEnv(Key: PAnsiChar; out Data: PAnsiChar; out Count: LongInt): LongBool;
function EnvAt(Index: LongInt; out Data: PAnsiChar; out Count: LongInt): LongBool;

implementation

uses ExProgram;

function GetEnv(Key: PAnsiChar; out Data: PAnsiChar; out Count: LongInt): LongBool;
begin
  with CurrentApi^ do Result := GetEnv(Context,Key,Data,Count)
end;

function EnvAt(Index: LongInt; out Data: PAnsiChar; out Count: LongInt): LongBool;
begin
  with CurrentApi^ do Result := EnvAt(Context,Index,Data,Count)
end;

end.
