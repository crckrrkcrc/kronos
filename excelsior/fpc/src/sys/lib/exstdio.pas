unit ExStdIO;
{$mode objfpc}{$H+}
interface
uses SysUtils, ExBIO, ExFiles, ExKernel;

type
  ECommandError = class(Exception);
  EStreamFailure = class(ECommandError)
    Code: Cardinal;
  end;
  TRedirect = record
    Input,Output: string;
    Append: Boolean;
  end;
  TExStdIO = class
  private
    FKernel: TExKernel;
    FHostInput: Boolean;
    FFiles: TExFiles;
    FIn,FOut: TExBIO;
    FRedirect: TRedirect;
    procedure Send(H: THandle; const Data; Count: Integer; Device: TExBIO = nil);
  public
    constructor Create(Files: TExFiles; const Redirect: TRedirect);
    destructor Destroy; override;
    procedure Open(K: TExKernel; HostInput: Boolean = True);
    procedure DetachInput;
    procedure Commit;
    function Read(var Buf: array of Byte; PreserveCR: Boolean=False): Integer;
    procedure WriteBytes(const Data: array of Byte; Count: Integer);
    procedure Write(const Text: UTF8String);
    procedure WriteLn(const Text: UTF8String);
    procedure Error(const Text: UTF8String);
    property Output: TExBIO read FOut;
    property Input: TExBIO read FIn;
  end;

function ReadBIO(K: TExKernel; F: TExBIO; var Buf: array of Byte; Count: Integer; PreserveCR: Boolean=False): Cardinal;
function FileDiagnostic(Code: Cardinal; const Path: string): string;
procedure Check(Code: Cardinal; const Path: string);

implementation
uses ExDefErrors, ExTerminal;

function FileDiagnostic(Code: Cardinal; const Path: string): string;
begin
  if Code = K_write_pro then
    Result := Format('%s: read-only, use --save-as NEW_IMAGE (defErrors %u)',[Path,Int64(Code)])
  else
    Result := Format('%s (defErrors %u)',[Path,Int64(Code)]);
end;

procedure Check(Code: Cardinal; const Path: string);
var Failure: EStreamFailure;
begin
  if Code=K_ok then Exit;
  Failure := EStreamFailure.Create(FileDiagnostic(Code,Path));
  Failure.Code := Code;
  raise Failure;
end;

constructor TExStdIO.Create(Files: TExFiles; const Redirect: TRedirect);
begin
  inherited Create;
  FFiles := Files;
  FRedirect := Redirect;
end;

destructor TExStdIO.Destroy;
begin
  FIn.Free;
  FOut.Free;
  inherited Destroy;
end;

procedure TExStdIO.DetachInput;
begin
  FHostInput := False;
  if FRedirect.Input='' then FreeAndNil(FIn);
end;

procedure TExStdIO.Open(K: TExKernel; HostInput: Boolean);
var Mode: Char;
begin
  FKernel := K;
  FHostInput := HostInput;
  if HostInput and (FRedirect.Input = '') and TerminalHandle(StdInputHandle) then
  begin
    FIn := TExBIO.Create(FFiles);
    Check(FIn.AttachTerminal(StdInputHandle,False),'stdin');
  end
  else if FRedirect.Input <> '' then
  begin
    FIn := TExBIO.Create(FFiles);
    Check(FIn.OpenRedirect(FRedirect.Input,'r'),FRedirect.Input);
  end;
  if FRedirect.Output = '' then
  begin
    if TerminalHandle(StdOutputHandle) then
    begin
      FOut := TExBIO.Create(FFiles);
      Check(FOut.AttachTerminal(StdOutputHandle,True),'stdout');
    end;
    Exit;
  end;
  FOut := TExBIO.Create(FFiles);
  if FRedirect.Append then Mode := 'a' else Mode := 'w';
  Check(FOut.OpenRedirect(FRedirect.Output,Mode),FRedirect.Output);
end;

procedure TExStdIO.Commit;
begin
  if FIn <> nil then Check(FIn.Close,FRedirect.Input);
  if FOut <> nil then Check(FOut.Close,FRedirect.Output);
end;

function ReadBIO(K: TExKernel; F: TExBIO; var Buf: array of Byte; Count: Integer; PreserveCR: Boolean): Cardinal;
begin
  repeat
    Result := F.Read(Buf,Count,PreserveCR);
    if not F.IsTty or (Result <> K_not_ready) then Exit;
    K.WaitIO(F.TerminalFD,ioReadable);
  until False;
end;

function TExStdIO.Read(var Buf: array of Byte; PreserveCR: Boolean): Integer;
var Code: Cardinal;
    I: Integer;
begin
  if Length(Buf) = 0 then Exit(0);
  if FIn = nil then
  begin
    if not FHostInput then Exit(0);
    repeat
      Code := TryHostRead(StdInputHandle,Buf[0],Length(Buf),Result,PreserveCR);
      if Code = K_not_ready then FKernel.WaitIO(StdInputHandle,ioReadable);
    until Code <> K_not_ready;
    if Code <> K_no_data then Check(Code,'stdin');
    if TerminalHandle(StdInputHandle) then
      for I:=0 to Result-1 do Buf[I]:=FKernel.KeyboardMap[Buf[I]];
    Exit;
  end;
  if FIn.IsTty then
  begin
    Code := ReadBIO(FKernel,FIn,Buf,Length(Buf),PreserveCR);
    if Code = K_no_data then Exit(0);
    Check(Code,'stdin');
    for I:=0 to FIn.IoLen-1 do Buf[I]:=FKernel.KeyboardMap[Buf[I]];
    Exit(FIn.IoLen);
  end;
  Result := FIn.Eof-FIn.Position;
  if Result <= 0 then Exit(0);
  if Result > Length(Buf) then Result := Length(Buf);
  Check(FIn.Read(Buf,Result),FRedirect.Input);
end;

procedure TExStdIO.Send(H: THandle; const Data; Count: Integer; Device: TExBIO);
var Sent,N: Integer;
    Code: Cardinal;
begin
  Sent := 0;
  while Sent < Count do
  begin
    if Device = nil then
      Code := TryHostWrite(H,PByte(@Data)[Sent],Count-Sent,N)
    else
    begin
      Code := Device.Write(PByte(@Data)[Sent..Count-1],Count-Sent);
      N := Device.IoLen;
    end;
    Inc(Sent,N);
    if Code = K_not_ready then FKernel.WaitIO(H,ioWritable)
    else if H = StdErrorHandle then Check(Code,'stderr')
    else Check(Code,'stdout');
  end;
end;

procedure TExStdIO.WriteBytes(const Data: array of Byte; Count: Integer);
begin
  if (Count < 0) or (Count > Length(Data)) then raise ERangeError.Create('Invalid byte count');
  if Count = 0 then Exit;
  if FOut = nil then Send(StdOutputHandle,Data[0],Count)
  else if FOut.IsTty then Send(FOut.TerminalFD,Data[0],Count,FOut)
  else Check(FOut.Write(Data,Count),FRedirect.Output);
end;

procedure TExStdIO.Write(const Text: UTF8String);
var Bytes: TBytes;
begin
  if Text = '' then Exit;
  if FOut = nil then Send(StdOutputHandle,Text[1],Length(Text))
  else
  begin
    SetLength(Bytes,Length(Text));
    Move(Text[1],Bytes[0],Length(Bytes));
    WriteBytes(Bytes,Length(Bytes));
  end;
end;

procedure TExStdIO.WriteLn(const Text: UTF8String);
begin
  Write(Text + #10);
end;

procedure TExStdIO.Error(const Text: UTF8String);
begin
  if Text <> '' then Send(StdErrorHandle,Text[1],Length(Text));
end;
end.
