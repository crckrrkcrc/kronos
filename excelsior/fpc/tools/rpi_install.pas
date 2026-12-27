program RpiInstall;
{$mode objfpc}{$H+}
uses Classes, SysUtils, osFileSystem, ExFiles, ExFileTypes, ExStdIO, ExDefErrors;

{ A set protection bit denies access. All three classes can read and execute,
  and only a privileged task can write the installed root-owned file. }
const ProgramMask = $0222;

function Unchanged(Files: TExFiles; const Path: string; const Data: TBytes): Boolean;
var H: TExHandle;
    Old: TBytes;
    N: Integer;
begin
  N := Length(Data);
  SetLength(Old,N);
  Check(Files.Open(Path,H),Path);
  try
    Check(Files.Read(H,0,Old,0,N),Path);
    Result := (N = Length(Data)) and CompareMem(@Old[0],@Data[0],N);
  finally
    Files.Close(H);
  end;
end;

procedure Install(Files: TExFiles; const Folder,Name: string);
var Path: string;
    Source: TFileStream;
    Data: TBytes;
    Node: TFileNode;
    I: Integer;
begin
  if (Length(Name) <= 4) or (Length(Name) > 31) then
    raise ECommandError.Create('Invalid program name: ' + Name);
  for I := 1 to Length(Name) do
    if not (Name[I] in ['a'..'z','A'..'Z','0'..'9','-','_','.']) then
      raise ECommandError.Create('Invalid program name: ' + Name);
  Source := TFileStream.Create(Folder+Name,fmOpenRead or fmShareDenyWrite);
  try
    if (Source.Size <= 0) or (Source.Size > MaxFileBytes) then
      raise ECommandError.Create('Invalid program size: ' + Name);
    SetLength(Data,Source.Size);
    Source.ReadBuffer(Data[0],Length(Data));
  finally
    Source.Free;
  end;

  Path := '/bin/' + Name;
  case Files.Stat(Path,Node) of
    K_no_entry: ;
    K_ok:
      begin
        if (Node.Kind <> nkFile) or Node.IsSystem or (Node.Protection shr 16 <> 0) then
          raise ECommandError.Create('Cannot replace ' + Path);
        if (Node.Protection = ProgramMask) and not Node.Hidden and
           (Node.Size = Cardinal(Length(Data))) and Unchanged(Files,Path,Data) then Exit;
        { Replace the directory entry. Other hard links retain their data. }
        Check(Files.Change(ckRemove,Path,''),Path);
      end;
  else
    raise ECommandError.Create('Cannot inspect ' + Path);
  end;
  Check(Files.CreateData(Path,Data,Length(Data),False,-1,-1,ProgramMask),Path);
end;

procedure InstallDisk(const Input,Output,Directory: string);
var Volume: TExcVolume;
    Files: TExFiles;
    Search: TSearchRec;
    Names: TStringList;
    Folder,Name: string;
    Status: Integer;
    Node: TFileNode;
begin
  Folder := IncludeTrailingPathDelimiter(Directory);
  Names := TStringList.Create;
  try
    Status := FindFirst(Folder+'*.arm',faAnyFile,Search);
    try
      while Status = 0 do
      begin
        if Search.Attr and faDirectory = 0 then Names.Add(Search.Name);
        Status := FindNext(Search);
      end;
    finally
      FindClose(Search);
    end;
    if Names.Count = 0 then raise ECommandError.Create('No *.arm programs in ' + Directory);
    Names.Sort;
    Volume := TExcVolume.Create(Input,True);
    Files := TExFiles.Create(Volume);
    try
      Files.SetPrivilege(True);
      Status := Files.Stat('/bin',Node);
      if Status = K_no_entry then Check(Files.MakeDir('/bin',False,ProgramMask),'/bin')
      else Check(Status,'/bin');
      for Name in Names do Install(Files,Folder,Name);
      Volume.SaveNew(Output);
    finally
      Files.Free;
    end;
  finally
    Names.Free;
  end;
end;

begin
  if ParamCount <> 3 then
  begin
    WriteLn(StdErr,'Usage: rpi_install INPUT.dsk NEW.dsk DIRECTORY');
    Halt(2);
  end;
  InstallDisk(ParamStr(1),ParamStr(2),ParamStr(3));
end.
