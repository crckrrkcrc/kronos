unit ExRpiDrawings;
{$mode objfpc}{$H+}{$B-}
interface
uses SysUtils, ExLoader, ExBIO;

type
  TRpiDrawings = class
  private
    procedure SaveDrawing(const Path: UTF8String; const Data: TBytes; Count: Integer);
  public
    procedure Prepare(T: TExTask);
    function CreateDrawing(F: TExBIO; const Path: UTF8String): Cardinal;
  end;

implementation
uses Classes, ExFiles, ExFileTypes, ExDefErrors{$ifdef ultibo}, FileSystem{$endif};

const
  GuestDir = '/drawings/';
  CardDir = 'C:\drawings\';

function DrawingName(const Name: string): Boolean;
var Ext: string; C: Char;
begin
  if (Length(Name)<5) or (Length(Name)>31) or (Name[1] in ['.',' ']) then Exit(False);
  for C in Name do
    if C in [#0..' ','/','\',':','*','?','"','<','>','|'] then Exit(False);
  Ext:=LowerCase(ExtractFileExt(Name));
  Result:=(Ext='.bdf') or (Ext='.mcr') or (Ext='.plt');
end;

procedure TRpiDrawings.Prepare(T: TExTask);
var Entry: TSearchRec; Data: TBytes; Code: Cardinal; H: TExHandle; Name: string;
begin
  Code:=T.Files.MakeDir('/drawings',False,$FA0);
  if Code in [K_ok,K_duplicate] then Code:=T.Files.ChDir('/drawings');
  if Code<>K_ok then raise Exception.CreateFmt('/drawings: %d',[Code]);
  if not DirectoryExists(ExcludeTrailingPathDelimiter(CardDir)) and
     not CreateDir(ExcludeTrailingPathDelimiter(CardDir)) then
    raise Exception.Create('Cannot create '+CardDir);
  if FindFirst(CardDir+'*',faAnyFile,Entry)<>0 then Exit;
  try
    repeat
      if ((Entry.Attr and faDirectory)<>0) or not DrawingName(Entry.Name) then Continue;
      with TFileStream.Create(CardDir+Entry.Name,fmOpenRead) do
      try
        if (Size<0) or (Size>MaxFileBytes) then raise Exception.Create('Invalid drawing size');
        SetLength(Data,Size);
        if Size>0 then ReadBuffer(Data[0],Size);
      finally Free end;
      Name:=LowerCase(Entry.Name);
      Code:=T.Files.OpenWriter(Name,H);
      if Code=K_no_entry then Code:=T.Files.CreateData(Name,Data,Length(Data))
      else if Code=K_ok then
      try
        Code:=T.Files.Rewrite(H,Data,Length(Data));
      finally T.Files.Close(H) end;
      if Code<>K_ok then raise Exception.CreateFmt('%s: %d',[Name,Code]);
    until FindNext(Entry)<>0;
  finally FindClose(Entry) end;
end;

function TRpiDrawings.CreateDrawing(F: TExBIO; const Path: UTF8String): Cardinal;
var Name: string;
begin
  Name:=Path;
  if Copy(Name,1,Length(GuestDir))=GuestDir then Delete(Name,1,Length(GuestDir));
  { The bCad file chooser joins the current directory and './name'. }
  if Copy(Name,1,2)='./' then Delete(Name,1,2);
  if not DrawingName(Name) then Exit(K_bad_name);
  Result:=F.OpenRedirect(GuestDir+LowerCase(Name),'w');
  if Result=K_ok then F.OnCommit:=@SaveDrawing;
end;

procedure TRpiDrawings.SaveDrawing(const Path: UTF8String; const Data: TBytes; Count: Integer);
var Name,Target,Temp,Backup: string; Replacing: Boolean;
begin
  Name:=Copy(Path,Length(GuestDir)+1,MaxInt);
  if (Copy(Path,1,Length(GuestDir))<>GuestDir) or not DrawingName(Name) or
     (Count<0) or (Count>Length(Data)) then raise Exception.Create('Invalid drawing');
  Target:=CardDir+Name;
  Temp:=Target+'.tmp';
  Backup:=Target+'.bak';
  if FileExists(Temp) or FileExists(Backup) then
    raise Exception.Create('Check unfinished save of '+Target);
  try
    with TFileStream.Create(Temp,fmCreate) do
    try
      if Count>0 then WriteBuffer(Data[0],Count);
      {$ifdef ultibo}
      if not FSFileFlush(Handle) then raise Exception.Create('Cannot flush '+Temp);
      {$endif}
    finally Free end;
    { FAT refuses to rename over another file. Keep the old copy until publication. }
    Replacing:=FileExists(Target);
    if Replacing and not RenameFile(Target,Backup) then
      raise Exception.Create('Cannot back up '+Target);
    if not RenameFile(Temp,Target) then begin
      if Replacing and not RenameFile(Backup,Target) then
        raise Exception.Create('Previous drawing retained in '+Backup);
      raise Exception.Create('Cannot save '+Target);
    end;
    if Replacing and not DeleteFile(Backup) then
      raise Exception.Create('Cannot remove '+Backup);
  finally
    if FileExists(Temp) then DeleteFile(Temp);
  end;
end;
end.
