unit ExFiles;
{$mode objfpc}{$H+}
interface
uses osFileSystem;

{ Compatibility names for the host shell, BIO and loader. }
type
  TExHandle = osFileSystem.TExHandle;
  TFileKey = osFileSystem.TFileKey;
  TResizeKind = osFileSystem.TResizeKind;
  TOpenState = osFileSystem.TOpenState;
  IExVolume = osFileSystem.IExVolume;
  TChangeNotify = osFileSystem.TChangeNotify;
  TExFiles = osFileSystem.TFileTable;

const
  rsEOF = osFileSystem.rsEOF;
  rsCut = osFileSystem.rsCut;
  rsExtend = osFileSystem.rsExtend;

function CopyFileName(const Source: RawByteString; Capacity: Integer; out Name: RawByteString): Cardinal;

implementation

function CopyFileName(const Source: RawByteString; Capacity: Integer; out Name: RawByteString): Cardinal;
begin
  Result := osFileSystem.CopyFileName(Source,Capacity,Name);
end;
end.
