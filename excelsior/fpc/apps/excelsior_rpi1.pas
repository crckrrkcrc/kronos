program Excelsior_RPi1;
{$mode objfpc}{$H+}
uses {$ifdef EX_QEMU}ExQemuSD,{$endif} RaspberryPi, GlobalConst, Platform, Threads, SysUtils,
     osKernel, osLoader, osBoot, osFileSystem, ExCommand, ExPrograms, ExSession, ExTerminal;

const
  DiskImage = 'C:\xd1.dsk';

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
    BootShell(DiskImage,'',@startShell,False{$ifdef EX_RPI_CAD},nil,True{$endif});
    WriteLn('Excelsior stopped');
  except
    on E: Exception do WriteLn('Excelsior failed: ',E.ClassName,': ',E.Message);
  end;
  ThreadHalt(0);
end.
