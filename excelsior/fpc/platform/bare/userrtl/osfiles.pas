unit osFiles;
{$mode objfpc}{$H+}
interface

uses ExArmApi;

type
  TNode = TArmNode;
  TUsage = TArmUsage;

{ OpenDir returns a complete snapshot. ReadDir borrows text until the
  next OpenDir or ReadDir. Keep the original index after filtering. }
function OpenDir(Path: PAnsiChar; LongForm: LongBool): LongInt;
procedure ReadDir(Index: LongInt; Names: LongBool; out Node: TNode);
function Visible(const Node: TNode; All,Dirs,FilesOnly: Boolean): Boolean;
procedure DiskUsage(Path: PAnsiChar; Usage: PArmUsage);
function ListMx(Operation,Value: LongInt; Buffer: Pointer): LongInt;
procedure Copy(Source,Target: PAnsiChar);
procedure Move(Source,Target: PAnsiChar);
procedure Remove(Path: PAnsiChar);
procedure Mkdir(Path: PAnsiChar);

implementation

uses ExProgram;

function OpenDir(Path: PAnsiChar; LongForm: LongBool): LongInt;
begin
  with CurrentApi^ do Result := OpenDir(Context,Path,True,False,False,LongForm)
end;

procedure ReadDir(Index: LongInt; Names: LongBool; out Node: TNode);
begin
  with CurrentApi^ do ReadDir(Context,Index,Names,Node)
end;

function Visible(const Node: TNode; All,Dirs,FilesOnly: Boolean): Boolean;
begin
  Result := (All or not Node.Hidden) and (not Dirs or Node.Directory)
            and (not FilesOnly or not Node.Directory)
end;

procedure DiskUsage(Path: PAnsiChar; Usage: PArmUsage);
begin
  with CurrentApi^ do DiskUsage(Context,Path,Usage)
end;

function ListMx(Operation,Value: LongInt; Buffer: Pointer): LongInt;
begin
  with CurrentApi^ do Result := ListMx(Context,Operation,Value,Buffer)
end;

procedure Copy(Source,Target: PAnsiChar);
begin
  with CurrentApi^ do Change(Context,acCopy,Source,Target)
end;

procedure Move(Source,Target: PAnsiChar);
begin
  with CurrentApi^ do Change(Context,acMove,Source,Target)
end;

procedure Remove(Path: PAnsiChar);
begin
  with CurrentApi^ do Change(Context,acRemove,Path,nil)
end;

procedure Mkdir(Path: PAnsiChar);
begin
  with CurrentApi^ do Change(Context,acMkdir,Path,nil)
end;

end.
