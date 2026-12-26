unit ExMxRuntime;
{$mode objfpc}{$H+}
interface
uses Classes, SysUtils, ExKronos, ExLoader, ExBIO;

type
  TMxString = array of TExChar;
  EMxStop = class(Exception);
  TMxRuntime = class
  protected
    Task: TExTask;
    Handles: TFPList;
    Bytes: TBytes;
    Diagnostic: string;
    function GetDone: Boolean;
  public
    Error: Cardinal;
    EnvDone: Boolean;
    constructor Create(ATask: TExTask);
    destructor Destroy; override;
    property Done: Boolean read GetDone;
    procedure Stop(Status: Int64);
    procedure GetStr(const Key: array of TExChar; out Value: TMxString);
    procedure MakeDir(const Path: string; Flag: Boolean);
    procedure Open(out F: TExBIO; const Path: string; Mode: TExChar);
    procedure Close(var F: TExBIO);
    function CurrentDir: TExBIO;
    procedure DiskUsage(F: TExBIO; out Available,Used: TExInteger);
    function StdOut: TExBIO;
    function IsTty(F: TExBIO): Boolean;
    function Eof(F: TExBIO): TExInteger;
    procedure Get(F: TExBIO; var Buf: array of TExChar; N: TExInteger);
    procedure Put(F: TExBIO; const Buf: array of TExChar; N: TExInteger);
    procedure GetCh(F: TExBIO; out Ch: TExChar);
    procedure PutCh(F: TExBIO; Ch: TExChar);
    procedure Print(const Fmt: array of TExChar; const Args: array of const);
    procedure PError(Code: Cardinal; const Fmt: array of TExChar; const Args: array of const);
  end;

function MxChars(const S: string): TMxString;
function Render(const Fmt: array of TExChar; const Args: array of const): string;

implementation
uses ExFormats, ExStdIO, ExFileTypes, ExDefErrors;

constructor TMxRuntime.Create(ATask: TExTask);
begin
  inherited Create;
  Task := ATask;
  Handles := TFPList.Create;
end;

destructor TMxRuntime.Destroy;
var I: Integer;
begin
  if Handles <> nil then
    for I := 0 to Handles.Count-1 do TExBIO(Handles[I]).Free;
  Handles.Free;
  inherited Destroy;
end;

function TMxRuntime.GetDone: Boolean;
begin
  Result := Error = K_ok;
end;

procedure TMxRuntime.Stop(Status: Int64);
begin
  if Status = 0 then raise EMxStop.Create('');
  if Diagnostic = '' then Diagnostic := 'HALT(' + IntToStr(Status) + ')';
  raise ECommandError.Create(Diagnostic);
end;

procedure TMxRuntime.GetStr(const Key: array of TExChar; out Value: TMxString);
var S: string;
begin
  EnvDone := Task.Env.Get(ExFormats.ByteStringOf(Key),S);
  if EnvDone then Value := MxChars(S) else Value := nil;
end;

function MxChars(const S: string): TMxString;
begin
  Result := nil;
  SetLength(Result,Length(S)+1);
  if S <> '' then Move(S[1],Result[0],Length(S));
end;

procedure TMxRuntime.MakeDir(const Path: string; Flag: Boolean);
begin
  if Flag then Error := K_bad_parm
  else Error := Task.Files.Change(ckMkdir,'',Path);
end;

procedure TMxRuntime.Open(out F: TExBIO; const Path: string; Mode: TExChar);
begin
  F := TExBIO.Create(Task.Files);
  Handles.Add(F);
  if Mode = #0 then Error := F.OpenDirectory(Path)
  else Error := F.Open(Path,Mode);
end;

function TMxRuntime.CurrentDir: TExBIO;
begin
  Open(Result,'.',#0);
end;

procedure TMxRuntime.DiskUsage(F: TExBIO; out Available,Used: TExInteger);
begin
  Error := F.DiskUsage(Available,Used);
end;

procedure TMxRuntime.Close(var F: TExBIO);
begin
  if Handles.Remove(F) < 0 then Error := K_bad_desc
  else
  begin
    try
      Error := F.Close;
    finally
      FreeAndNil(F);
    end;
  end;
end;

{ A host pipe has no BIO descriptor. }
function TMxRuntime.StdOut: TExBIO;
begin
  Result := Task.IO.Output;
end;

function TMxRuntime.IsTty(F: TExBIO): Boolean;
begin
  Result := (F <> nil) and F.IsTty;
end;

function TMxRuntime.Eof(F: TExBIO): TExInteger;
begin
  Result := 0;
  if F = nil then Error := K_bad_desc
  else if F.IsTty then Error := K_inv_op
  else begin Error := K_ok; Result := F.Eof end;
end;

procedure TMxRuntime.Get(F: TExBIO; var Buf: array of TExChar; N: TExInteger);
begin
  if F = nil then Error := K_bad_desc
  else if (N < 0) or (N > Length(Buf)) then Error := K_bad_parm
  else
  begin
    if Length(Bytes) < N then SetLength(Bytes,N);
    Error := ReadBIO(Task.Kernel,F,Bytes,N);
    if Done and (F.IoLen > 0) then Move(Bytes[0],Buf[0],F.IoLen);
  end;
end;

procedure TMxRuntime.Put(F: TExBIO; const Buf: array of TExChar; N: TExInteger);
begin
  if (N < 0) or (N > Length(Buf)) then Error := K_bad_parm
  else
  begin
    if Length(Bytes) < N then SetLength(Bytes,N);
    if N > 0 then Move(Buf[0],Bytes[0],N);
    if (F = nil) and (Task.IO.Output <> nil) then Error := K_bad_desc
    else if F <> Task.IO.Output then Error := F.Write(Bytes,N)
    else
    begin
      Task.IO.WriteBytes(Bytes,N);
      Error := K_ok;
      Task.Kernel.Delay(0);
    end;
  end;
end;

procedure TMxRuntime.GetCh(F: TExBIO; out Ch: TExChar);
var Buf: array[0..0] of TExChar;
begin
  Get(F,Buf,1);
  if Done then Ch := Buf[0];
end;

procedure TMxRuntime.PutCh(F: TExBIO; Ch: TExChar);
begin
  Put(F,[Ch],1);
end;

procedure Collect(Context: Pointer; const Data: array of TExChar; Start,Count: TExInteger);
var S: string;
begin
  if Count = 0 then Exit;
  SetString(S,@Data[Start],Count);
  PString(Context)^ := PString(Context)^ + S;
end;

function Render(const Fmt: array of TExChar; const Args: array of const): string;
begin
  Result := '';
  ExFormats.Format(@Result,@Collect,Fmt,Args);
  Result := StringReplace(Result,#30,#10,[rfReplaceAll]);
end;

procedure TMxRuntime.Print(const Fmt: array of TExChar; const Args: array of const);
begin
  Task.IO.Write(Render(Fmt,Args));
end;

procedure TMxRuntime.PError(Code: Cardinal; const Fmt: array of TExChar; const Args: array of const);
var Msg: string;
begin
  Msg := Trim(Render(Fmt,Args));
  if Copy(Msg,Length(Msg)-1,2) = '%s' then Delete(Msg,Length(Msg)-1,2);
  Diagnostic := FileDiagnostic(Code,TrimRight(Msg));
end;
end.
