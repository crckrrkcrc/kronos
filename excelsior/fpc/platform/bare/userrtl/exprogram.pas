unit ExProgram;
{$mode objfpc}{$H+}{$B-}

interface

{$ifdef EX_ARM_SHELL}
uses ExArmShell;

type
  PArmApi = ^TArmShellApi;
{$else}
uses ExArmApi;

type
  PArmApi = ^TArmApi;
{$endif}

function CurrentApi: PArmApi;

implementation

{ TUserSpace.Start passes the API in r0 and Stub(0) in lr. Keep both
  words in an aligned frame at the top of this task's data section.
  The compiler treats PASCALMAIN as non-returning. }
procedure PascalMain; external name 'PASCALMAIN';

procedure ArmMain(Api: PArmApi); cdecl; assembler; nostackframe; public name 'ArmMain';
asm
  push {r0,lr}
  bl PascalMain
  pop {r0,pc}
end;

type
  PStartFrame = ^TStartFrame;
  TStartFrame = record
    Api: PArmApi;
    ReturnStub: Pointer;
  end;

{ Each task has a private 1 MiB section aligned to its size. SP is
  strictly below its upper boundary after ArmMain has pushed the frame. }
function StartFrame: PStartFrame; assembler; nostackframe;
asm
  mov r0, sp, lsr #20
  mov r0, r0, lsl #20
  add r0, r0, #0x100000
  sub r0, r0, #8
end;

function CurrentApi: PArmApi;
begin
  Result := StartFrame^.Api;
end;

procedure DoExit; assembler; nostackframe; public name 'fpc_do_exit';
asm
  bl StartFrame
  mov sp, r0
  pop {r0,pc}
end;

function ArgumentCount: LongInt; public name 'SYSTEM_$$_PARAMCOUNT$$LONGINT';
begin
  Result := CurrentApi^.Argc;
end;

{ The packer rejects units with startup or shutdown code. The loader
  provides the API and output stream before transferring control. }
procedure InitializeUnits; public name 'fpc_initializeunits';
begin
end;

{$ifndef EX_ARM_SHELL}
{ FPC passes the implicit Output handle back as the file argument.
  Only this handle denotes the task's standard output. }
function GetOutput: Pointer; public name 'fpc_get_output';
begin
  Result := CurrentApi;
end;

procedure Emit(Stream: Pointer; Data: PAnsiChar; Count,Width: LongInt);
var Api: PArmApi;
    Used: SizeInt;
begin
  Api := CurrentApi;
  if Stream<>Api then Api^.Fail(Api^.Context,'unsupported text file',nil);
  if Width>0 then
  begin
    Used := Count;
    if Used=-1 then
    begin
      Used := 0;
      while (Used<Width) and (Data[Used]<>#0) do Inc(Used);
    end;
    while Used<Width do
    begin
      Api^.Write(Api^.Context,' ',1);
      Inc(Used);
    end;
  end;
  if Count<>0 then Api^.Write(Api^.Context,Data,Count);
end;

procedure WriteShort(Width: LongInt; Stream: Pointer; const Value: ShortString);
  public name 'fpc_write_text_shortstr';
begin
  Emit(Stream,@Value[1],Length(Value),Width);
end;

procedure WriteChar(Width: LongInt; Stream: Pointer; Value: AnsiChar);
  public name 'fpc_write_text_char';
begin
  Emit(Stream,@Value,1,Width);
end;

procedure WritePointer(Width: LongInt; Stream: Pointer; Value: PAnsiChar);
  public name 'fpc_write_text_pchar_as_pointer';
begin
  if Value<>nil then Emit(Stream,Value,-1,Width);
end;

procedure EndLine(Stream: Pointer); public name 'fpc_writeln_end';
begin
  Emit(Stream,#10,1,0);
end;

{ The host handles buffering and reports write errors at the SVC. }
procedure EndWrite(Stream: Pointer); public name 'fpc_write_end';
begin
end;

procedure CheckIO; public name 'fpc_iocheck';
begin
end;
{$endif}

end.
