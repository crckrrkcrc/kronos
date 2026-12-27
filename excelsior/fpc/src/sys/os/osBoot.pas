unit osBoot;
{$mode objfpc}{$H+}
interface
uses SysUtils, osKernel, osFiles, osFileSystem, osLoader, ExWordArena, osBlockDevice;

type
  TAttachDevices = procedure(disk: TExcVolume);
  { The caller owns the drivers through teardown of the filesystem. Detach
    also runs if Attach raises after installing only a subset of the ports. }
  TBootPorts = class
    procedure Attach(files: TFiles); virtual; abstract;
    procedure Detach; virtual; abstract;
  end;
  TNativeShell = procedure(const volume: IExVolume; user: Word; kernel: TKernel; loader: TLoader);

procedure BootShell(const image,saveAs: string; entry: TNativeShell; trace: Boolean; attach: TAttachDevices = nil;
                    allowVolatileWrites: Boolean = False);
procedure BootShellDevice(const device: IBlockDevice; entry: TNativeShell; attach: TAttachDevices = nil;
                          allowWrites: Boolean = False; ports: TBootPorts = nil);

implementation
uses osFileLookup;

type
  TBoot = class
    kernel: TKernel;
    files: TFiles;
    loader: TLoader;
    volume: IExVolume;
    shell: TNativeShell;
    verbose,started: Boolean;
    modules: Integer;
    procedure log(const msg: string);
    procedure child(t: task_ptr; const name: string);
    procedure initialize(t: task_ptr; const name: string; frame: ADDRESS);
    procedure load(t: task_ptr);
    procedure run;
  end;

procedure check(code: Cardinal; const operation: string);
begin
  if code<>0 then raise Exception.CreateFmt('%s failed (%x)',[operation,Int64(code)]);
end;

procedure TBoot.log(const msg: string);
begin
  if verbose then begin
    WriteLn(StdErr,'[boot] ',msg);
    Flush(StdErr);
  end;
end;

procedure TBoot.child(t: task_ptr; const name: string);
begin
  log(Format('osLoader native %s task %d parent %d',[name,t.id,t.parent.id]));
end;

procedure TBoot.initialize(t: task_ptr; const name: string; frame: ADDRESS);
begin
  Inc(modules);
  { osLoader orders the imports. The linked program has a native entry
    point, and its libraries are compiled into the Pascal runtime. }
  if name<>'shell' then Exit;
  if started or (frame=0) or (t<>kernel.self_task) then
    raise Exception.Create('Invalid shell initialization');
  started := True;
  log(Format('osLoader linked %d modules, starting native shell in task %d',[modules,t.id]));
  shell(volume,Word(t.user),kernel,loader);
end;

procedure TBoot.load(t: task_ptr);
var root,bin,sys: osFiles.TFile; lookup: TFileLookup; msg: string; code: Integer;
begin
  root := files.root;
  if root=0 then raise Exception.Create('Cannot open root directory');
  try
    check(files.open(root,bin,'bin',0),'open /bin');
    try
      check(files.open(root,sys,'sys',0),'open /sys');
      try
        lookup := TFileLookup.Create(kernel,files,[bin,sys]);
        try
          code := loader.load(t,'shell',@lookup.lookup,msg);
          check(Cardinal(code),'load shell.cod ('+msg+')');
        finally lookup.Free end;
      finally files.close(sys) end;
    finally files.close(bin) end;
  finally files.close(root) end;
end;

procedure TBoot.run;
var t: task_ptr;
begin
  check(kernel.create_task(t,kernel.task0),'create shell task');
  try
    load(t);
    { system.run publishes private parameters before osLoader.run. }
    check(kernel.put_str(t,'ARGS','',True),'put_env("ARGS")');
    check(kernel.put_str(t,'NAME','shell',True),'put_env("NAME")');
    loader.OnInit := @initialize;
    loader.OnNative := @child;
    check(loader.run(t,4096),'prepare shell');
    kernel.send(t.inp[sig_start]^);
    while kernel.step do kernel.task_manager;
    if t.main.failure<>'' then raise Exception.Create(t.main.failure);
    if not started or (t.status<>killed) then raise Exception.Create('Incomplete shell task');
  finally
    if t.status<>killed then kernel.send(t.inp[sig_kill]^);
    kernel.close(t);
    kernel.dispatch;
  end;
  check(volume.FlushVolume,'flush root');
  log('shell stopped, root flushed');
end;

procedure RunShell(const device: IBlockDevice; const image,saveAs: string; entry: TNativeShell; trace: Boolean;
                   attach: TAttachDevices; allowWrites: Boolean; ports: TBootPorts);
var boot: TBoot; disk: TExcVolume; code: Cardinal; detail: string;
begin
  if not Assigned(entry) then raise Exception.Create('No native shell entry');
  if (saveAs<>'') and (FileExists(saveAs) or DirectoryExists(saveAs)) then
    raise Exception.Create('Destination exists: '+saveAs);
  boot := TBoot.Create;
  try
    boot.verbose := trace;
    boot.shell := entry;
    boot.kernel := TKernel.Create;
    boot.log('osKernel ready');
    if ports<>nil then begin
      boot.files := TFiles.Create(boot.kernel,nil);
      code := boot.files.open_block_root(image,device,allowWrites,boot.volume,detail);
      if detail<>'' then raise EXDError.Create(detail);
      check(code,'mount '+image);
      disk := boot.volume as TExcVolume;
    end else begin
      if device<>nil then disk := TExcVolume.Create(device,allowWrites,16,allowWrites)
      else disk := TExcVolume.Create(image,(saveAs<>'') or allowWrites);
      boot.volume := disk;
    end;
    if Assigned(attach) then attach(disk);
    if boot.files=nil then boot.files := TFiles.Create(boot.kernel,boot.volume);
    boot.log('osFileSystem mounted '+image);
    boot.loader := TLoader.Create(boot.kernel);
    try
      if ports<>nil then ports.Attach(boot.files);
      boot.run;
    finally
      if ports<>nil then ports.Detach;
    end;
    if ExitCode=0 then begin
      if saveAs<>'' then disk.SaveNew(saveAs);
      disk.SaveDevices
    end;
  finally
    boot.loader.Free;
    boot.files.Free;
    boot.kernel.Free;
    boot.Free;
  end;
end;

procedure BootShell(const image,saveAs: string; entry: TNativeShell; trace: Boolean; attach: TAttachDevices;
                    allowVolatileWrites: Boolean);
begin
  RunShell(nil,image,saveAs,entry,trace,attach,allowVolatileWrites,nil);
end;

procedure BootShellDevice(const device: IBlockDevice; entry: TNativeShell; attach: TAttachDevices;
                          allowWrites: Boolean; ports: TBootPorts);
begin
  if device=nil then raise EBlockDevice.Create('Missing boot device');
  RunShell(device,'xd1','',entry,False,attach,allowWrites,ports);
end;
end.
