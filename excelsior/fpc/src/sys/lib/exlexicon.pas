unit ExLexicon;
{$mode objfpc}{$H+}{$B-}
interface
uses ExFiles;

type
  { A lexicon device is backed by a text file on XD. }
  TLexicon = class
  private
    FLoaded,FOpen: Boolean;
    FError: Cardinal;
    FEntries: array of record
      Code: Cardinal;
      Text: RawByteString;
    end;
    function Done: Boolean;
  public
    procedure Open(Files: TExFiles; const Name: string);
    procedure ChangeSysMsg(Source: TLexicon);
    procedure Close;
    procedure LoadText(const Data: RawByteString);
    function Get(Code: Cardinal): RawByteString;
    procedure Dispose(var Data: RawByteString);
    function Sprint(Code: Cardinal; const Fmt: RawByteString; const Args: array of const): RawByteString;
    function PError(Code: Cardinal; const Fmt: RawByteString; const Args: array of const): RawByteString;
    function MessageFor(Files: TExFiles; Code: Cardinal): RawByteString;
    property Error: Cardinal read FError;
    property IsOpen: Boolean read FOpen;
    property Success: Boolean read Done;
  end;

implementation
uses SysUtils, ExFormats, ExDefErrors;

function TLexicon.Done: Boolean;
begin Result := FError=K_ok end;

procedure TLexicon.ChangeSysMsg(Source: TLexicon);
begin
  if Source=Self then Exit;
  Close;
  if Source=nil then Exit;
  FEntries := Copy(Source.FEntries);
  FOpen := Source.FOpen;
  FError := Source.FError;
end;

procedure TLexicon.Close;
begin
  FEntries := nil;
  FOpen := False;
  FLoaded := True;
  FError := K_ok;
end;

procedure TLexicon.LoadText(const Data: RawByteString);
var I,P,N,Base,Digit: Integer;
    Code: QWord;
begin
  Close;
  FError := K_inconsistency;
  I := 1;
  N := 0;
  while I<=Length(Data) do
  begin
    if Data[I] in [#10,#13,#30] then begin Inc(I); Continue end;
    P := I;
    while (I<=Length(Data)) and (Data[I] in ['0'..'9','a'..'f','A'..'F']) do Inc(I);
    if P=I then Exit;
    Base := 10;
    if (I<=Length(Data)) and (Data[I] in ['h','H']) then Base := 16;
    Code := 0;
    while P<I do
    begin
      Digit := Pos(UpCase(Data[P]),'0123456789ABCDEF')-1;
      if Digit>=Base then Exit;
      Code := Code*Base+Digit;
      if Code>High(Cardinal) then Exit;
      Inc(P);
    end;
    if Base=16 then Inc(I);
    if (I>Length(Data)) or (Data[I]<>' ') then Exit;
    Inc(I);
    P := I;
    while (I<=Length(Data)) and not (Data[I] in [#10,#13,#30]) do Inc(I);
    if N=Length(FEntries) then SetLength(FEntries,N*2+16);
    FEntries[N].Code := Code;
    FEntries[N].Text := Copy(Data,P,I-P);
    Inc(N);
  end;
  SetLength(FEntries,N);
  FOpen := True;
  FError := K_ok;
end;

procedure TLexicon.Open(Files: TExFiles; const Name: string);
var H: TExHandle;
    N: Integer;
    Bytes: TBytes;
    Data: RawByteString;

  procedure ReadCatalog;
  var Converted: RawByteString;
      RoundTrip: UTF8String;
  begin
    { Hosted echo writes UTF-8 with LF. Preserve native Kronos catalogs
      and only convert host text that round-trips through KOI8-R. }
    if (Pos(#10,Data)>0) and (Pos(#30,Data)=0) then begin
      Converted:=Data;
      SetCodePage(Converted,CP_UTF8,False);
      SetCodePage(Converted,20866,True);
      RoundTrip:=UTF8Encode(UnicodeString(Converted));
      if (Length(RoundTrip)=Length(Data)) and
         CompareMem(Pointer(RoundTrip),Pointer(Data),Length(Data)) then begin
        SetCodePage(Converted,DefaultSystemCodePage,False);
        Data:=Converted
      end
    end;
    LoadText(Data)
  end;

begin
  Close;
  if Files.ReadMessages(Name,Data) then begin ReadCatalog; Exit end;
  FError := Files.Open(Name,H);
  if not Done then Exit;
  try
    FError := Files.Size(H,N);
    if not Done then Exit;
    if N>1024*1024 then begin FError := K_too_large; Exit end;
    if N<=0 then begin FError := K_no_data; Exit end;
    SetLength(Bytes,N);
    FError := Files.Read(H,0,Bytes,0,N);
    if not Done then Exit;
    SetString(Data,PAnsiChar(@Bytes[0]),N);
    ReadCatalog;
  finally
    Files.Close(H);
  end;
end;

function TLexicon.Get(Code: Cardinal): RawByteString;
var I: Integer;
begin
  if FOpen then
  begin
    for I := 0 to High(FEntries) do
      if FEntries[I].Code=Code then
      begin
        FError := K_ok;
        Exit(FEntries[I].Text);
      end;
    FError := K_no_entry;
  end
  else if Done then FError := K_bad_desc;
  Result := IntToHex(Code,4)+'h';
end;

procedure TLexicon.Dispose(var Data: RawByteString);
begin Data := '' end;

function TLexicon.Sprint(Code: Cardinal; const Fmt: RawByteString; const Args: array of const): RawByteString;
begin Result := FormatBytes(FormatBytes(Fmt,Args),[Get(Code)]) end;

function TLexicon.PError(Code: Cardinal; const Fmt: RawByteString; const Args: array of const): RawByteString;
var I: Integer;
    Text: RawByteString;
begin
  if not FOpen then Exit(FormatBytes(' NO ERRORS HANDLER, error: %04#h\n',[LongInt(Code)]));
  if ((Code and $80000000)=0) or ((Code and $7FFFFF00)=0) then Exit(Sprint(Code,Fmt,Args));
  Text := '';
  for I := 8 to 30 do
    if Code and (Cardinal(1) shl I)<>0 then
    begin
      if Text<>'' then Text += ', ';
      Text += Get((Code and $800000FF) or (Cardinal(1) shl I));
    end;
  Result := FormatBytes(FormatBytes(Fmt,Args),[Text]);
end;

function TLexicon.MessageFor(Files: TExFiles; Code: Cardinal): RawByteString;
begin
  if not FLoaded then Open(Files,'/etc/SYSERR.ENG');
  Result := Get(Code);
  if not Done then Result := 'defErrors ' + IntToStr(Int64(Code));
end;
end.
