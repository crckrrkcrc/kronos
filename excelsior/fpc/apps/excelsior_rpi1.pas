program Excelsior_RPi1;
{$mode objfpc}{$H+}
uses {$ifdef EX_QEMU}ExQemuSD,{$endif} RaspberryPi, GlobalConst, Platform, Threads, SysUtils, Classes,
     osKernel, osLoader, osBoot, osFileSystem, ExCommand, ExPrograms, ExSession, ExTerminal;

const
  DiskImage = 'C:\xd1.dsk';

procedure AttachImages(Disk: TExcVolume);
  procedure Attach(const Name,Path: string; Raw: Boolean; const SaveAs: string = '');
  begin
    if not FileExists(Path) then Exit;
    try
      { No destination image means the device is write-protected. }
      if (SaveAs<>'') and (FileExists(SaveAs) or DirectoryExists(SaveAs) or
          FileExists(SaveAs+'.part') or DirectoryExists(SaveAs+'.part')) then begin
        Disk.AddDevice(Name,Path,'',Raw)
      end else Disk.AddDevice(Name,Path,SaveAs,Raw);
    except
      on E: EStreamError do WriteLn('Cannot open ',Path,': ',E.Message);
      on E: EXDError do WriteLn('Cannot mount ',Path,': ',E.Message);
    end;
  end;
begin
  Attach('xd2','C:\xd2.dsk',False);
  Attach('fd0','C:\fd0.img',True);
  Attach('dk0','C:\dk0.img',True);
  Attach('arc0','C:\arc0.img',True,'C:\arc0.out');
  Attach('dk5','C:\dk5.img',True,'C:\dk5.out');
  Attach('dos0','C:\dos0.img',True,'C:\dos0.out');
end;

procedure startShell(const volume: IExVolume; user: Word; kernel: TKernel; loader: TLoader);
begin
  RunMounted(volume,'shell',@Shell,nil,@RegisterPrograms,user,'',kernel,loader);
end;

var Started: QWord;
    {$ifndef EX_RPI_UART}Dots: Integer;{$endif}
begin
  SetMultiByteConversionCodePage(CP_UTF8);
  OpenTerminal;
  try
    Write('Excelsior RPi1, waiting for ',DiskImage);
    {$ifdef EX_RPI_UART}
    WriteLn;
    {$else}
    Flush(Output);
    Dots := 0;
    {$endif}
    Started := GetTickCount64;
    while not FileExists(DiskImage) do begin
      if GetTickCount64-Started >= 15000 then
        raise Exception.Create('Cannot find '+DiskImage);
      {$ifndef EX_RPI_UART}
      if GetTickCount64-Started >= QWord(Dots+1)*1000 then
      begin
        Inc(Dots);
        Write('.');
        Flush(Output);
      end;
      {$endif}
      Sleep(100);
    end;
    {$ifndef EX_RPI_UART}
    WriteLn(' starting shell');
    {$endif}
    BootShell(DiskImage,'',@startShell,False,@AttachImages,{$ifdef EX_RPI_CAD}True{$else}False{$endif});
    WriteLn('Excelsior stopped');
  except
    on E: Exception do WriteLn('Excelsior failed: ',E.ClassName,': ',E.Message);
  end;
  ThreadHalt(0);
end.
