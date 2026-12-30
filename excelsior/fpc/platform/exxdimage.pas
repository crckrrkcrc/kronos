unit ExXDImage;
{$mode objfpc}{$H+}
interface
uses Classes, SysUtils, osBlockDevice;

type
  TXDImage = class(TInterfacedObject,IBlockDevice)
  private
    source: TStream;
    overlay: array of TBytes;
  public
    constructor Create(const path: string);
    constructor CreateOwned(stream: TStream);
    destructor Destroy; override;
    function GetSize: Int64;
    procedure ReadAt(offset: Int64; var buf; count: Integer);
    procedure Reserve(page: Cardinal; const original: TBytes);
    procedure WriteSectors(page: Cardinal; first,count: Integer; const buf);
    procedure Replace(const image: TBytes);
    procedure SaveNew(const path: string);
  end;

procedure SaveNewImage(Stream: TStream; const Path: string);

implementation
{$if defined(windows)}
uses Windows;
{$elseif not defined(ultibo) and not defined(EX_RPI_BARE)}
uses BaseUnix, Unix;
{$endif}

constructor TXDImage.Create(const path: string);
begin
  inherited Create;
  source := TFileStream.Create(path,fmOpenRead or fmShareDenyWrite);
end;

constructor TXDImage.CreateOwned(stream: TStream);
begin
  inherited Create;
  if stream=nil then raise EBlockDevice.Create('Missing XD image stream');
  source := stream;
end;

destructor TXDImage.Destroy;
begin
  source.Free;
  inherited Destroy;
end;

function TXDImage.GetSize: Int64;
begin Result := source.Size end;

procedure TXDImage.ReadAt(offset: Int64; var buf; count: Integer);
var page: Int64; pos: Integer;
begin
  page := offset div PageBytes;
  pos := offset mod PageBytes;
  if (offset<0) or (count<1) or (count>PageBytes-pos) then
    raise EBlockDevice.Create('Invalid XD page read');
  if (page<Length(overlay)) and (overlay[page]<>nil) then
    Move(overlay[page][pos],buf,count)
  else begin
    source.Position := offset;
    source.ReadBuffer(buf,count);
  end;
end;

procedure TXDImage.Reserve(page: Cardinal; const original: TBytes);
begin
  if overlay=nil then SetLength(overlay,GetSize div PageBytes);
  if (page>=Length(overlay)) or (Length(original)<>PageBytes) then
    raise EBlockDevice.Create('Invalid XD backing page');
  if overlay[page]=nil then overlay[page] := original;
end;

procedure TXDImage.WriteSectors(page: Cardinal; first,count: Integer; const buf);
begin
  if (page>=Length(overlay)) or (overlay[page]=nil) or (first<0) or
     (first>=8) or (count<1) or (count>8-first) then
    raise EBlockDevice.Create('Invalid XD sector write');
  Move(buf,overlay[page][first*512],count*512);
end;

procedure TXDImage.Replace(const image: TBytes);
var next: TBytesStream;
begin
  if Length(image)<>GetSize then raise EBlockDevice.Create('Invalid XD replacement size');
  next := TBytesStream.Create(image);
  source.Free;
  source := next;
  overlay := nil;
end;

procedure PublishImage(Stream: TStream; const Path: string; const overlay: array of TBytes);
{$if defined(ultibo) or defined(EX_RPI_BARE)}
begin
  raise EBlockDevice.Create('Saving XD images is unavailable on Raspberry Pi');
end;
{$else}
var Temp: string;
    Handle: THandle;
    Output: THandleStream;
    Guid: TGuid;
    i: Integer;
begin
  if CreateGUID(Guid) <> 0 then raise EBlockDevice.Create('Cannot name temporary image');
  Temp := Path + '.' + GUIDToString(Guid);
  {$ifdef windows}
  Handle := CreateFile(PChar(Temp),GENERIC_WRITE,0,nil,CREATE_NEW,FILE_ATTRIBUTE_NORMAL,0);
  if Handle = INVALID_HANDLE_VALUE then RaiseLastOSError;
  {$else}
  Handle := fpOpen(PChar(Temp), O_CREAT or O_EXCL or O_WRONLY, &600);
  if Handle < 0 then RaiseLastOSError;
  {$endif}
  try
    try
      Output := THandleStream.Create(Handle);
      try
        Stream.Position := 0;
        Output.CopyFrom(Stream,Stream.Size);
        for i:=0 to High(overlay) do
          if overlay[i]<>nil then begin
            Output.Position := Int64(i)*PageBytes;
            Output.WriteBuffer(overlay[i][0],PageBytes);
          end;
        {$ifdef windows}
        if not FlushFileBuffers(Handle) then RaiseLastOSError;
        {$else}
        if fpFsync(Handle) <> 0 then RaiseLastOSError;
        {$endif}
      finally
        Output.Free;
      end;
    finally
      FileClose(Handle);
    end;
    { Atomic publish without replacing an existing path. }
    {$ifdef windows}
    if not MoveFile(PChar(Temp),PChar(Path)) then RaiseLastOSError;
    {$else}
    if fpLink(PChar(Temp),PChar(Path)) <> 0 then RaiseLastOSError;
    {$endif}
  finally
    SysUtils.DeleteFile(Temp);
  end;
end;

{$endif}

procedure SaveNewImage(Stream: TStream; const Path: string);
{$if defined(ultibo) or defined(EX_RPI_BARE)}
var Temp: string; F: TFileStream;
begin
  Temp:=Path+'.part';
  if FileExists(Path) or DirectoryExists(Path) or FileExists(Temp) or DirectoryExists(Temp) then
    raise EBlockDevice.Create('Image already exists: '+Path);
  F:=TFileStream.Create(Temp,fmCreate);
  try
    Stream.Position:=0;
    F.CopyFrom(Stream,Stream.Size)
  finally F.Free end;
  if FileExists(Path) or not RenameFile(Temp,Path) then
    raise EBlockDevice.Create('Cannot publish image: '+Path)
end;
{$else}
begin
  PublishImage(Stream,Path,[]);
end;
{$endif}

procedure TXDImage.SaveNew(const path: string);
begin
  PublishImage(source,path,overlay);
end;
end.
