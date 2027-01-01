program Excelsior_RPi1;
{$mode objfpc}{$H+}
{$if defined(CPUARM) and (defined(ULTIBO) or defined(EX_RPI_BARE)) and not defined(EX_RPI_THREAD_CONTEXT)}
{$define EX_RPI_TIMER}
{$endif}
{$if defined(EX_RPI_BARE) and not defined(EX_BARE_SD)}
{$define EX_BOOT_RAM}
{$endif}
uses {$ifdef EX_RPI_BARE}BootRPi, ExRpiBoot, ExBareTLS, ExRpiDrivers, ExBareMemory,{$endif}
     {$ifdef EX_RPI_TIMER}ExRpiTimer,{$endif}
     {$ifndef EX_RPI_BARE}
     {$ifdef EX_QEMU}ExQemuSD,{$endif} RaspberryPi, Ultibo, GlobalConst, Platform, Threads,
     {$endif}
     SysUtils, Classes,
     {$ifdef EX_RPI_TEST_CONTEXT}TestRpiContext,{$endif}
     osKernel, osLoader, osBoot, osFileSystem, osBlockDevice, {$ifdef EX_BOOT_RAM}ExRpiRam,{$else}ExRpiSD,{$endif}
     ExCommand, ExPrograms, ExSession, ExTerminal;

{$ifndef EX_RPI_BARE}
procedure AttachImages(Disk: TExcVolume);
var Started: QWord;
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
  { Ultibo can publish the SD device before it mounts the optional FAT drive. }
  Started := GetTickCount64;
  while DiskSize(Ultibo.DRIVE_C)<=0 do begin
    if GetTickCount64-Started>=5000 then Exit;
    Sleep(100);
  end;
  Attach('xd2','C:\xd2.dsk',False);
  Attach('fd0','C:\fd0.img',True);
  Attach('dk0','C:\dk0.img',True);
  Attach('arc0','C:\arc0.img',True,'C:\arc0.out');
  Attach('dk5','C:\dk5.img',True,'C:\dk5.out');
  Attach('dos0','C:\dos0.img',True,'C:\dos0.out');
end;
{$endif}

procedure startShell(const volume: IExVolume; user: Word; kernel: TKernel; loader: TLoader);
begin
  {$if defined(EX_RPI_BARE) and defined(EX_RPI_LOGIN)}
  RunMounted(volume,'login',@Login,nil,@RegisterLoginPrograms,user,'',kernel,loader);
  {$else}
  RunMounted(volume,'shell',@Shell,nil,@RegisterPrograms,user,'',kernel,loader);
  {$endif}
end;

{$ifdef EX_RPI_BARE}
var
  MainTop: Byte; external name '__ex_main_top';

procedure BootBare(const Device: IBlockDevice; Writable: Boolean);
var Ports: TBootPorts;
    AvailableStart: PtrUInt;
begin
  {$ifdef EX_BOOT_RAM}
  AvailableStart := ImageAddress+PtrUInt(Device.Size);
  {$else}
  AvailableStart := PtrUInt(@MainTop);
  {$endif}
  InitBoardMemory(AvailableStart);
  {$ifdef EX_RPI_TEST_CONTEXT}CheckUpperHeap(AvailableStart);{$endif}
  Ports := TRpiDrivers.Create;
  try BootShellDevice(Device,@startShell,nil,Writable,Ports)
  finally Ports.Free end;
end;
{$endif}

{$ifdef EX_BOOT_RAM}
procedure BootRAM;
var Device: IBlockDevice;
begin
  WriteLn('Excelsior RPi1, booting XD1 from RAM');
  Device := OpenRamXD1;
  {$ifdef EX_RPI_TEST_CONTEXT}CheckRamXD1(Device);{$endif}
  BootBare(Device,False);
end;
{$else}
procedure BootSD;
var Device: IBlockDevice; HasFat, Writable: Boolean;
    {$ifndef EX_BARE_SD}Attach: TAttachDevices;{$endif}
begin
  WriteLn('Excelsior RPi1, booting XD1 from SD');
  Device := OpenXDDevice({$if defined(EX_RPI_CAD) or defined(EX_BARE_SD)}True{$else}False{$endif},HasFat,Writable);
  {$ifdef EX_BARE_SD}
  BootBare(Device,Writable);
  {$else}
  if HasFat then Attach := @AttachImages else Attach := nil;
  BootShellDevice(Device,@startShell,Attach,Writable);
  {$endif}
end;
{$endif}

begin
  SetMultiByteConversionCodePage(CP_UTF8);
  OpenTerminal;
  try
    {$ifdef EX_RPI_TIMER}
    StartRpiTimer;
    try
    {$endif}
    {$ifdef EX_RPI_TEST_CONTEXT}
    TestRpiContext.CheckRpiContexts;
    {$endif}
    {$ifdef EX_BOOT_RAM}
    BootRAM;
    {$else}
    BootSD;
    {$endif}
    WriteLn('Excelsior stopped');
    {$ifdef EX_RPI_TIMER}
    finally
      StopRpiTimer;
    end;
    {$endif}
  except
    on E: Exception do WriteLn('Excelsior failed: ',E.ClassName,': ',E.Message);
  end;
  {$ifndef EX_RPI_BARE}ThreadHalt(0);{$endif}
end.
