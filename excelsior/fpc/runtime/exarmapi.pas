unit ExArmApi;
{$mode objfpc}{$H+}
interface

{ CLI v2. The host owns the buffers for one invocation. Argv and Cwd are
  zero-terminated. GetEnv stops at the first zero byte. EnvAt uses byte counts.
  No managed types or RTL calls may cross this interface. }
type
  TArmNode = record
    Name, Rights, UserName, GroupName: PAnsiChar;
    UserId, GroupId, Size: Cardinal;
    Directory, Hidden: LongBool;
  end;

  TArmApi = record
    Context: Pointer;
    Argc: LongInt;
    Argv: PPAnsiChar;
    Cwd: PAnsiChar;
    { GetEnv returns a private, writable copy until the next GetEnv. }
    GetEnv: function(C: Pointer; Key: PAnsiChar; out Data: PAnsiChar; out Count: LongInt): LongBool; cdecl;
    EnvAt: function(C: Pointer; Index: LongInt; out Data: PAnsiChar; out Count: LongInt): LongBool; cdecl;
    { A negative count of -1 denotes a zero-terminated string. }
    Write: procedure(C: Pointer; Data: PAnsiChar; Count: LongInt); cdecl;
    WriteNumber: procedure(C: Pointer; Value: Cardinal); cdecl;
    Fail: procedure(C: Pointer; Message, Detail: PAnsiChar); cdecl;
    { OpenDir replaces the previous snapshot and returns its entry count.
      Node text is borrowed until the next ReadDir or OpenDir. }
    OpenDir: function(C: Pointer; Path: PAnsiChar; All,Dirs,FilesOnly,LongForm: LongBool): LongInt; cdecl;
    ReadDir: procedure(C: Pointer; Index: LongInt; Names: LongBool; out Node: TArmNode); cdecl;
    Yield: procedure(C: Pointer); cdecl;
    ListMx: procedure(C: Pointer); cdecl;
  end;
  TArmMain = procedure(const Api: TArmApi); cdecl;

implementation
end.
