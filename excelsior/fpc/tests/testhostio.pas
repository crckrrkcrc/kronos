program TestHostIO;
{$mode objfpc}{$H+}
uses {$ifdef unix}cthreads,{$endif} SysUtils, ExKronos, ExKernel, ExStdIO;

var IO: TExStdIO;
    Errors,Written,ReadFinished,LineInput: Boolean;
    Payload: UTF8String;

procedure Notify(const S: UTF8String);
begin
  if Errors then IO.Write(S) else IO.Error(S);
end;

procedure Writer(K: TExKernel; Arg: TExWord);
begin
  if Errors then IO.Error(Payload) else IO.Write(Payload);
  Written := True;
end;

procedure Reader(K: TExKernel; Arg: TExWord);
var Buf: array[0..0] of Byte;
begin
  if LineInput then begin
    if (IO.Read(Buf) <> 1) or (Buf[0] <> 65) then raise Exception.Create('console input');
    if (IO.Read(Buf) <> 1) or (Buf[0] <> 10) then raise Exception.Create('console line');
    ReadFinished := True;
    Exit;
  end;
  if (IO.Read(Buf) <> 1) or (Buf[0] <> 65) then raise Exception.Create('input');
  if IO.Read(Buf) <> 0 then raise Exception.Create('missing EOF');
  if Written then raise Exception.Create('writer did not block');
  ReadFinished := True;
  Notify('read' + #10);
end;

procedure Timer(K: TExKernel; Arg: TExWord);
begin
  K.Delay(2);
  if Written then raise Exception.Create('output too small');
  Notify('timer' + #10);
  { Exercise three paths: idle dispatcher, explicit yield and generated loop. }
  if Errors then
    while not ReadFinished do K.Delay(0)
  else if ParamStr(1) = 'tty' then
    while not ReadFinished do ExCheckpoint;
end;

var K: TExKernel;
    I: Integer;
begin
  LineInput := ParamStr(1) = 'line';
  Errors := ParamStr(1) = 'stderr';
  SetLength(Payload,1024*1024);
  for I := 1 to Length(Payload) do Payload[I] := Chr((I-1) mod 251);
  K := TExKernel.Create(clockHost);
  IO := TExStdIO.Create(nil,Default(TRedirect));
  try
    IO.Open(K);
    if not LineInput then K.Spawn(@Writer);
    K.Spawn(@Reader);
    K.Spawn(@Timer);
    K.Run;
    if not ReadFinished then raise Exception.Create('reader lost');
    if not LineInput and not Written then raise Exception.Create('writer lost');
    IO.Commit;
  finally
    K.Free;
    IO.Free;
  end;
end.
