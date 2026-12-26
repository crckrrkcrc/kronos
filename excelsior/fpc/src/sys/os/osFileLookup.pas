unit osFileLookup;
{$mode objfpc}{$H+}{$B-}
interface

uses SysUtils, osKernel, ExWordArena, osFileSystem, osFiles;

type
  { osLoader.LOOKUP for an ordered set of open directories on the current system.
    The caller owns the directories and the filesystem. }
  TFileLookup = class
  private
    kernel: TKernel;
    files: TFiles;
    directories: array of TFile;
  public
    class function open_program(table: TFileTable; const paths: array of string;
      const fileName: string; out path: string; out h: TExHandle): Cardinal; static;
    constructor Create(k: TKernel; fs: TFiles; const dirs: array of TFile);
    function lookup(task: task_ptr; const name: string; var image: TBytes;
                    var G: ADDRESS; var tags: Cardinal): Integer;
  end;

implementation
uses ExFileTypes, osLoader, ExCodeFormat, ExDefErrors, ExUsers;

class function TFileLookup.open_program(table: TFileTable; const paths: array of string;
    const fileName: string; out path: string; out h: TExHandle): Cardinal;
var dir: string; protection: Cardinal;
begin
  h := 0;
  path := fileName;
  if fileName='' then Exit(K_bad_name);
  Result := K_no_entry;
  if fileName[1]='/' then Result := table.Open(path,h)
  else for dir in paths do begin
    path := XDDirectoryPrefix(dir)+fileName;
    Result := table.Open(path,h);
    if (Result<>K_no_entry) and (Result<>K_sec_vio) then Break;
  end;
  if Result<>K_ok then Exit;
  Result := table.Protection(h,protection);
  if (Result=K_ok) and not CanExecute(table.User,protection) then Result := K_sec_vio;
  if Result<>K_ok then begin
    table.Close(h);
    h := 0;
  end;
end;

constructor TFileLookup.Create(k: TKernel; fs: TFiles; const dirs: array of TFile);
begin
  inherited Create;
  kernel := k; files := fs;
  SetLength(directories,Length(dirs));
  if Length(dirs)>0 then Move(dirs[0],directories[0],SizeOf(TFile)*Length(dirs));
end;

function TFileLookup.lookup(task: task_ptr; const name: string; var image: TBytes;
                            var G: ADDRESS; var tags: Cardinal): Integer;
const chunk = 4096;
var h,dir: TFile; size,protection,status: Cardinal;
    buf: ADDRESS; offset,count: Integer;
begin
  image := nil; G := 0; tags := 0;
  if (task=nil) or (task.magic<>osKernel.MAGIC) then Exit(bad_desc);
  status := K_no_entry;
  for dir in directories do begin
    status := files.open(dir,h,name+'.cod',0);
    if status<>K_no_entry then Break;
  end;
  if status<>K_ok then Exit(LongInt(status));
  try
    if files.isdir(h) then Exit(K_is_dir);
    protection := 0; size := 0;
    files.getattr(h,a_pro,protection);
    if not CanExecute(Word(task.user),protection) then Exit(K_sec_vio);
    files.getattr(h,a_eof,size);
    if (size<64) or (size>MaxGraphBytes) or (size mod 4<>0) then Exit(K_inconsistency);
    kernel.memory.ALLOCATE(task.area,buf,chunk div 4);
    if buf=0 then Exit(no_memory);
    try
      SetLength(image,size);
      offset := 0;
      while offset<Integer(size) do begin
        count := Integer(size)-offset;
        if count>chunk then count := chunk;
        status := files.read(h,offset,buf,0,count);
        if status<>K_ok then Exit(LongInt(status));
        if count=0 then Exit(K_inconsistency);
        kernel.memory.ReadBytes(buf,0,image[offset],count);
        Inc(offset,count);
      end;
      tags := new_code; Result := ok;
    finally kernel.memory.DEALLOCATE(task.area,buf,chunk div 4) end;
  finally files.close(h) end;
end;
end.
