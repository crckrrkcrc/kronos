program RpiSeed;
{$mode objfpc}{$H+}
uses SysUtils, osFileSystem, ExFiles, ExFileTypes, ExUsers, ExStdIO, ExDefErrors,
     ExFonts, ExValues;

{$I exrpiresources.inc}

procedure SeedDisk(const Source,Target: string);
var Volume: TExcVolume;
    Files: TExFiles;
begin
  Volume:=TExcVolume.Create(Source,True);
  Files:=TExFiles.Create(Volume);
  try
    Files.SetPrivilege(True);
    InstallResources(Files,'',0);
    InstallResources(Files,'ped',0);
    InstallResources(Files,'fonts',0);
    Volume.SaveNew(Target)
  finally
    Files.Free
  end
end;

begin
  if ParamCount<>2 then begin
    WriteLn(StdErr,'Usage: rpi_seed input.dsk new.dsk');
    Halt(2)
  end;
  SeedDisk(ParamStr(1),ParamStr(2))
end.
