unit ExXD;
{$mode objfpc}{$H+}
interface
uses Classes, SysUtils, ExFileTypes, ExXDImage, osFileSystem;

{ Compatibility names for XD utilities and existing callers. }
type
  EXDError = osFileSystem.EXDError;
  EXDInvalidInode = osFileSystem.EXDInvalidInode;
  EXDNoData = osFileSystem.EXDNoData;
  EXDNoSpace = osFileSystem.EXDNoSpace;
  EXDNoInodes = osFileSystem.EXDNoInodes;
  EXDTooLarge = osFileSystem.EXDTooLarge;
  EXDDuplicate = osFileSystem.EXDDuplicate;
  EXDBusy = osFileSystem.EXDBusy;
  EXDNotFound = osFileSystem.EXDNotFound;
  EXDNotDirectory = osFileSystem.EXDNotDirectory;
  EXDBadPath = osFileSystem.EXDBadPath;
  PCashItem = osFileSystem.PCashItem;
  TCashItem = osFileSystem.TCashItem;
  TBlockCache = osFileSystem.TBlockCache;
  TXDVolume = osFileSystem.TExcDisk;
  TXDKind = TNodeKind;
  TXDEntry = TFileNode;
  TXDList = TDirectory;
const
  xdFile = nkFile;
  xdDirectory = nkDirectory;
  xdEscape = nkEscape;
procedure SaveNewImage(Stream: TStream; const Path: string);
function DecodeKOI8(const Data: TBytes; Start, Count: SizeInt): UTF8String;

implementation

procedure SaveNewImage(Stream: TStream; const Path: string);
begin ExXDImage.SaveNewImage(Stream,Path) end;

function DecodeKOI8(const Data: TBytes; Start, Count: SizeInt): UTF8String;
begin Result := osFileSystem.DecodeKOI8(Data,Start,Count) end;
end.
