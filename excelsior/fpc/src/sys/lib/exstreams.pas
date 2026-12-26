unit ExStreams;
{$mode objfpc}{$H+}
interface
uses ExStdIO, ExFiles, ExBIO, ExLexicon, ExKronos;

type
  { StdIO.d, borrowing the streams already opened by TExTask. }
  TStandardStreams = class
  private
    FIO: TExStdIO;
    FFiles: TExFiles;
    Lexicon: TLexicon;
    FError, FLastError: Cardinal;
    FCount: Integer;
    function GetDone: Boolean;
    function Next(out Ch: AnsiChar): Boolean;
  public
    const EndOfFile = #28;
    constructor Create(IO: TExStdIO; Files: TExFiles);
    destructor Destroy; override;
    property SysMsg: TLexicon read Lexicon;
    property Done: Boolean read GetDone;
    property Error: Cardinal read FLastError;
    property IoLen: Integer read FCount;
    function IsTTY(F: TExBIO): Boolean;
    procedure Read(out Ch: AnsiChar);
    procedure ReadString(var S: array of AnsiChar);
    procedure Write(Ch: AnsiChar);
    procedure WriteString(const S: RawByteString);
    procedure WriteLn;
    procedure Print(const Fmt: array of TExChar; const Args: array of const);
    procedure PError(Code: Cardinal; const Fmt: array of TExChar; const Args: array of const);
    procedure WriteText(const S: RawByteString);
    procedure WriteError(Code: Cardinal; const S: RawByteString);
  end;

implementation
uses SysUtils, ExDefErrors, ExMxRuntime;

constructor TStandardStreams.Create(IO: TExStdIO; Files: TExFiles);
begin
  inherited Create;
  FIO := IO;
  FFiles := Files;
  Lexicon := TLexicon.Create;
end;

destructor TStandardStreams.Destroy;
begin
  Lexicon.Free;
  inherited;
end;

function TStandardStreams.GetDone: Boolean;
begin Result := FError=K_ok end;

function TStandardStreams.IsTTY(F: TExBIO): Boolean;
begin
  FError := K_ok;
  Result := (F<>nil) and F.IsTty;
end;

function TStandardStreams.Next(out Ch: AnsiChar): Boolean;
var B: array[0..0] of Byte;
begin
  Ch := EndOfFile;
  try
    Result := FIO.Read(B)=1;
    if Result then
    begin
      Ch := AnsiChar(B[0]);
      Inc(FCount);
    end;
  except
    on E: EStreamFailure do begin FError := E.Code; FLastError := FError; Result := False end;
  end;
end;

procedure TStandardStreams.Read(out Ch: AnsiChar);
begin
  FCount := 0;
  FError := K_ok;
  if not Next(Ch) and Done then begin FError := K_no_data; FLastError := FError end;
end;

procedure TStandardStreams.ReadString(var S: array of AnsiChar);
var Ch: AnsiChar;
    I: Integer;
begin
  FError := K_ok;
  FCount := 0;
  I := 0;
  while I<Length(S) do
  begin
    if not Next(Ch) or (Ch in [#10,#30]) then Break;
    S[I] := Ch;
    Inc(I);
  end;
  if I<Length(S) then
    if FCount=0 then S[I] := EndOfFile else S[I] := #0;
end;

procedure TStandardStreams.WriteText(const S: RawByteString);
var Bytes: TBytes;
begin
  FError := K_ok;
  FCount := 0;
  if S='' then Exit;
  SetLength(Bytes,Length(S));
  Move(S[1],Bytes[0],Length(S));
  try
    FIO.WriteBytes(Bytes,Length(Bytes));
    FCount := Length(Bytes);
  except
    on E: EStreamFailure do begin FError := E.Code; FLastError := FError end;
  end;
end;

procedure TStandardStreams.Write(Ch: AnsiChar);
begin WriteText(Ch) end;

procedure TStandardStreams.WriteString(const S: RawByteString);
var I: Integer;
begin
  I := Pos(#0,S);
  if I=0 then WriteText(S) else WriteText(Copy(S,1,I-1));
end;

procedure TStandardStreams.WriteLn;
var Previous: Integer;
begin
  Previous := FCount;
  if (FIO.Output<>nil) and not FIO.Output.IsTty then Write(#30) else Write(#10);
  FCount := Previous;
end;

procedure TStandardStreams.Print(const Fmt: array of TExChar; const Args: array of const);
begin WriteText(Render(Fmt,Args)) end;

procedure TStandardStreams.WriteError(Code: Cardinal; const S: RawByteString);
begin WriteString(StringReplace(S,'%s',Lexicon.MessageFor(FFiles,Code),[])) end;

procedure TStandardStreams.PError(Code: Cardinal; const Fmt: array of TExChar; const Args: array of const);
begin WriteError(Code,Render(Fmt,Args)) end;
end.
