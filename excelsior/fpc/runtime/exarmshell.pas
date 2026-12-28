unit ExArmShell;
{$mode objfpc}{$H+}
interface

{ Session packages use a separate SVC table. No kernel address or managed
  data crosses the boundary. The argument vector is indexed from zero. }
const
  SysShell = 25;
  shWrite = 1;    { Value is a byte count, or -1 for a terminated string. }
  shFail = 2;     { Buffer is the message, Value an optional detail pointer. }
  shNumber = 3;
  shInteractive = 4;
  shPrompt = 5;
  shKey = 6;      { Read one byte. EOF returns -1. }
  shEcho = 7;     { Write Value bytes to the terminal. }
  shDispatch = 8; { Submit exactly Value bytes. }
  shBatch = 9;    { Consume one line from the shared script reader. }

  ShellLineLimit = 4096;

type
  TArmShellApi = record
    Argc: LongInt;
    Argv: PPAnsiChar;
    Service: function(Op,Value: LongInt; Buffer: Pointer): LongInt; cdecl;
  end;

implementation
end.
