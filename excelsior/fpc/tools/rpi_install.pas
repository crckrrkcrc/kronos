program RpiInstall;
{$mode objfpc}{$H+}
uses Classes, SysUtils, osFileSystem, ExFiles, ExFileTypes, ExStdIO, ExDefErrors, ExDefCode, ExArmFormat;

{ A set protection bit denies access. All three classes can read and execute,
  and only a privileged task can write the installed root-owned file. }
const ProgramMask = $0222;
      ArmDirectory = '/bin/arm';

function ArmPackage(const Data: TBytes): Boolean;
var Version: LongWord;
    Header: TArmHeader;
begin
  if Length(Data)<SizeOf(T_code_rec)+SizeOf(Header) then Exit(False);
  Move(Data[0],Version,SizeOf(Version));
  Move(Data[Length(Data)-SizeOf(Header)],Header,SizeOf(Header));
  Result := (LEtoN(Version)=ArmVersion) and (LEtoN(Header.Magic)=ArmMagic);
end;

function Unchanged(Files: TExFiles; const Path: string; Size: Cardinal; const Data: TBytes): Boolean;
var H: TExHandle;
    Old: TBytes;
    N: Integer;
begin
  if (Size=0) or (Size>MaxFileBytes) then
    raise ECommandError.Create('Cannot replace ' + Path);
  N := Size;
  SetLength(Old,N);
  Check(Files.Open(Path,H),Path);
  try
    Check(Files.Read(H,0,Old,0,N),Path);
    { Preserve unrelated files even if installed by root in this directory. }
    if (N<>Length(Old)) or not ArmPackage(Old) then
      raise ECommandError.Create('Cannot replace ' + Path);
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

  if not ArmPackage(Data) then raise ECommandError.Create('Not an ARM .cod file: ' + Name);
  Path := ArmDirectory + '/' + Name;
  case Files.Stat(Path,Node) of
    K_no_entry: ;
    K_ok:
      begin
        if (Node.Kind <> nkFile) or Node.IsSystem or (Node.Protection shr 16 <> 0) then
          raise ECommandError.Create('Cannot replace ' + Path);
        if Unchanged(Files,Path,Node.Size,Data) and (Node.Protection = ProgramMask) and
           not Node.Hidden then Exit;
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
    Status := FindFirst(Folder+'*.cod',faAnyFile,Search);
    try
      while Status = 0 do
      begin
        if Search.Attr and faDirectory = 0 then Names.Add(Search.Name);
        Status := FindNext(Search);
      end;
    finally
      FindClose(Search);
    end;
    if Names.Count = 0 then raise ECommandError.Create('No *.cod programs in ' + Directory);
    Names.Sort;
    Volume := TExcVolume.Create(Input,True);
    Files := TExFiles.Create(Volume);
    try
      Files.SetPrivilege(True);
      Status := Files.Stat('/bin',Node);
      if Status = K_no_entry then Check(Files.MakeDir('/bin',False,ProgramMask),'/bin')
      else Check(Status,'/bin');
      Status := Files.Stat(ArmDirectory,Node);
      if Status = K_no_entry then Check(Files.MakeDir(ArmDirectory,False,ProgramMask),ArmDirectory)
      else begin
        Check(Status,ArmDirectory);
        if (Node.Kind<>nkDirectory) or (Node.Protection shr 16<>0) or
           (Node.Protection and $0222<>$0222) then
          raise ECommandError.Create('Unsafe directory ' + ArmDirectory);
      end;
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
