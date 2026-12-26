unit ExFileTypes;
{$mode objfpc}{$H+}
interface
uses SysUtils;
const MaxFileBytes = 32*1024*1024;
type
  TNodeKind = (nkFile, nkDirectory, nkEscape);
  TFileNode = record
    Name: UTF8String;
    SortKey,DeviceRef: RawByteString;
    Device: Integer;
    Number, Generation, Size, Mode, Protection, Links, Created, Modified: Cardinal;
    Kind: TNodeKind;
    Hidden,IsSystem,DosNames: Boolean;
  end;
  TDirectory = array of TFileNode;
  TChangeKind = (ckMkdir, ckCopy, ckMove, ckRemove, ckLink, ckRename, ckProtect, ckTimes, ckNode, ckCreate, ckInstall, ckRewrite, ckDiscard, ckPatch, ckExtend, ckCut, ckSetEOF);
  TMediaOp = (mediaRead, mediaPrepare, mediaWrite);
  TCopyOption = (coInPlace, coVerify, coCreated, coModified, coRights, coHidden, coOnlyExisting, coExclusive);
  TCopyOptions = set of TCopyOption;
  TFileChange = record
    Kind: TChangeKind;
    Source: TFileNode;
    { Native EXC directory edits are staged together with inode updates. }
    SrcRows,DstRows: TBytes;
    Replaced: TFileNode;
    FromDir, ToDir, Protection: Cardinal;
    NewName: UTF8String;
    Hidden,Unlinked: Boolean;
    Applied: Boolean; { Published in cache even if a subsequent flush fails. }
    CopyOptions: TCopyOptions;
    Created,Modified: Cardinal;
    Data: TBytes;
    DataSize,Position: Integer;
  end;
const
  SortReverse=1; SortDirsFirst=2; SortName=4;

function EntryMode(const Item: TFileNode): Cardinal;
procedure SortEntries(var Entries: TDirectory; Kind: Integer; Prepend: Boolean=False);

function XDDirectoryPrefix(const Dir: string): string;

implementation
uses Classes;

function XDDirectoryPrefix(const Dir: string): string;
begin
  { Excelsior paths use '/' on every host, including Ultibo. }
  Result := Dir;
  if (Dir<>'') and (Dir[Length(Dir)]<>'/') then Result := Dir+'/';
end;

type PEntry = ^TFileNode;

function EntryMode(const Item: TFileNode): Cardinal;
begin
  Result := Ord(Item.Kind=nkDirectory) or (Ord(Item.Hidden) shl 1) or
            (Ord(Item.Kind=nkEscape) shl 2) or (Ord(Item.IsSystem) shl 3);
end;

function ByName(A,B: Pointer): Integer;
begin
  if PEntry(A)^.SortKey<PEntry(B)^.SortKey then Exit(-1);
  if PEntry(A)^.SortKey>PEntry(B)^.SortKey then Exit(1);
  Result := 0;
end;

function ByDir(A,B: Pointer): Integer;
begin
  Result := Ord(PEntry(B)^.Kind=nkDirectory)-Ord(PEntry(A)^.Kind=nkDirectory);
  if Result=0 then Result := ByName(A,B);
end;

function ByDirReverse(A,B: Pointer): Integer;
begin
  Result := Ord(PEntry(B)^.Kind=nkDirectory)-Ord(PEntry(A)^.Kind=nkDirectory);
  if Result=0 then Result := ByName(B,A);
end;

procedure SortEntries(var Entries: TDirectory; Kind: Integer; Prepend: Boolean);
var Order: TList;
    Sorted: TDirectory;
    I,J: Integer;
begin
  if (Length(Entries)<2) or (Kind and SortName=0) then Exit;
  Order := TList.Create;
  try
    for I := 0 to High(Entries) do Order.Add(@Entries[I]);
    if Kind and SortDirsFirst=0 then
    begin
      Order.Sort(@ByName);
      if Kind and SortReverse<>0 then Prepend := not Prepend;
    end
    else if Kind and SortReverse<>0 then Order.Sort(@ByDirReverse)
    else Order.Sort(@ByDir);
    SetLength(Sorted,Length(Entries));
    for I := 0 to High(Entries) do
    begin
      if Prepend then J := High(Entries)-I else J := I;
      Sorted[J] := PEntry(Order[I])^;
    end;
    Entries := Sorted;
  finally Order.Free end;
end;
end.
