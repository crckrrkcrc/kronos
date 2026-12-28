unit ExArmApi;
{$mode objfpc}{$H+}
interface

{ CLI v6. Each task has its own user buffers and SVC stubs. Argv and Cwd are
  zero-terminated. GetEnv stops at the first zero byte. EnvAt uses byte counts.
  No managed types or RTL calls may cross this interface. }
type
  TArmChange = (acRemove, acCopy, acMove, acMkdir);
  PArmUsage = ^TArmUsage;
  TArmUsage = record
    Available,Used: LongInt;
  end;

  TArmNode = record
    Name, Rights, UserName, GroupName: PAnsiChar;
    UserId, GroupId, Size: Cardinal;
    Directory, Hidden: LongBool;
    SortKey: PAnsiChar;
  end;

  TArmApi = record
    Context: Pointer; { Reserved, always nil. The host selects the caller. }
    Argc: LongInt;
    Argv: PPAnsiChar;
    Cwd: PAnsiChar;
    { GetEnv, EnvAt and ArgumentValue share a private writable buffer.
      A call to any of them invalidates the previous result. }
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
    {$I exarmlsapi.inc}
    { Present on the standalone graphics target. Nil on serial builds. }
    Gui: function(Operation,X,Y: LongInt; Buffer: Pointer): LongInt; cdecl;
    { Words omits flags and assignments and preserves quoted token boundaries. }
    WordCount: LongInt;
    Words: PPAnsiChar;
    HasFlag: function(C: Pointer; Prefix,Letter: AnsiChar): LongBool; cdecl;
    Change: procedure(C: Pointer; Operation: TArmChange; Source,Target: PAnsiChar); cdecl;
    { OpenInput(nil) selects redirected input. Negative means no input,
      zero is a file and one a terminal. Only one reader per invocation. }
    OpenInput: function(C: Pointer; Path: PAnsiChar): LongInt; cdecl;
    ReadInput: function(C: Pointer; Buffer: Pointer; Count: LongInt): LongInt; cdecl;
    CloseInput: procedure(C: Pointer); cdecl;
    DiskUsage: procedure(C: Pointer; Path: PAnsiChar; Usage: PArmUsage); cdecl;
    ClockMs: function(C: Pointer): Cardinal; cdecl;
    ExecArgs: procedure(C: Pointer); cdecl;
    {$I exarmoptapi.inc}
    CopyOp: function(C: Pointer; Operation,Value: LongInt; Buffer: Pointer): LongInt; cdecl;
    { FileOp is present on the standalone graphics target. }
    FileOp: function(C: Pointer; Operation,Value: LongInt; Buffer: Pointer): LongInt; cdecl;
    MoveOp: function(C: Pointer; Operation,Value: LongInt; Buffer: Pointer): LongInt; cdecl;
    AdminOp: function(C: Pointer; Operation,Value: LongInt; Buffer: Pointer): LongInt; cdecl;
    ClockOp: function(C: Pointer; Operation,Value: LongInt; Buffer: Pointer): LongInt; cdecl;
    PatchOp: function(C: Pointer; Operation,Value: LongInt; Buffer: Pointer): LongInt; cdecl;
  end;
  TArmMain = procedure(const Api: TArmApi); cdecl;

implementation
end.
