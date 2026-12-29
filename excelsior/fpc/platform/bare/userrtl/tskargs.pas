unit tskArgs;
{$mode objfpc}{$H+}
interface

{ Both vectors use zero-based indices. Arg includes flags and assignments. }
function Argc: LongInt;
function Arg(Index: LongInt): PAnsiChar;
{$ifndef EX_ARM_SHELL}
function WordCount: LongInt;
function WordAt(Index: LongInt): PAnsiChar;
function HasFlag(Prefix,Letter: AnsiChar): LongBool;
function ArgumentNumber(Key: PAnsiChar; out Value: LongInt): LongBool;
{ Text borrows the same buffer as tskEnv.GetEnv and EnvAt. }
function ArgumentValue(Key: PAnsiChar; out Text: PAnsiChar; out Size: LongInt): LongBool;
{$endif}

implementation

uses ExProgram;

function Argc: LongInt;
begin
  Result := CurrentApi^.Argc
end;

function Arg(Index: LongInt): PAnsiChar;
begin
  with CurrentApi^ do
    if (Index<0) or (Index>=Argc) then Result := nil else Result := Argv[Index]
end;

{$ifndef EX_ARM_SHELL}
function WordCount: LongInt;
begin
  Result := CurrentApi^.WordCount
end;

function WordAt(Index: LongInt): PAnsiChar;
begin
  with CurrentApi^ do
    if (Index<0) or (Index>=WordCount) then Result := nil else Result := Words[Index]
end;

function HasFlag(Prefix,Letter: AnsiChar): LongBool;
begin
  with CurrentApi^ do Result := HasFlag(Context,Prefix,Letter)
end;

function ArgumentNumber(Key: PAnsiChar; out Value: LongInt): LongBool;
begin
  with CurrentApi^ do Result := ArgumentNumber(Context,Key,Value)
end;

function ArgumentValue(Key: PAnsiChar; out Text: PAnsiChar; out Size: LongInt): LongBool;
begin
  with CurrentApi^ do Result := ArgumentValue(Context,Key,Text,Size)
end;
{$endif}

end.
