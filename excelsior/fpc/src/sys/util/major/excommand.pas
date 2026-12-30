unit ExCommand;
{$mode objfpc}{$H+}
interface
uses SysUtils, osKernel, osLoader, ExFiles, ExLoader, ExAccounts, ExStdIO, ExFileSystem;

type
  TDeviceList = array of record
    Name,Image,SaveAs: string;
    Raw: Boolean;
  end;
  TRegisterPrograms = procedure(Loader: TExLoader);

procedure AttachDevices(Disk: TXDFileSystem; const SaveAs: string; const Devices: TDeviceList);
procedure RunMounted(const Volume: IExVolume; const Name: string; Main: TModuleProc;
                     const Tokens: TStringArray; RegisterPrograms: TRegisterPrograms;
                     User: Word; const AsUser: UTF8String; kernel: TKernel; loader: TLoader);
function Arguments(First: Integer): TStringArray;
procedure RunCommand(const Name: string; Main: TModuleProc; const Tokens: TStringArray;
                     const AsUser: UTF8String; const SaveAs: string = '';
                     RegisterPrograms: TRegisterPrograms = nil; Devices: TDeviceList = nil);
function Accounts: TAccounts;
function CheckRootPassword(const Password: RawByteString): Boolean;

implementation
uses {$if defined(unix) and not defined(ultibo) and not defined(EX_RPI_BARE)}BaseUnix,{$endif} ExKernel;

var Directory: TAccounts;
    Mounted: IExVolume;

function Arguments(First: Integer): TStringArray;
var I: Integer;
begin
  Result := nil;
  SetLength(Result,ParamCount-First+1);
  for I := First to ParamCount do Result[I-First] := ParamStr(I);
end;

function Accounts: TAccounts;
begin
  if Directory = nil then
    try
      Directory := TAccounts.Create(Mounted);
    except
      on E: Exception do raise ECommandError.Create(E.Message);
    end;
  Result := Directory;
end;

function CheckRootPassword(const Password: RawByteString): Boolean;
var Files: TExFiles;
    Secret,Command: RawByteString;
begin
  Files := TExFiles.Create(Mounted);
  try
    try
      Result := Accounts.LoginFields(Files,0,Secret,Command) and (Secret = Password);
    except
      on E: Exception do raise ECommandError.Create(E.Message);
    end;
  finally
    if Length(Secret) > 0 then FillChar(Secret[1],Length(Secret),0);
    Files.Free;
  end;
end;

procedure RunMounted(const Volume: IExVolume; const Name: string; Main: TModuleProc;
                     const Tokens: TStringArray; RegisterPrograms: TRegisterPrograms;
                     User: Word; const AsUser: UTF8String; kernel: TKernel; loader: TLoader);
var K: TExKernel;
    L: TExLoader;
    {$if defined(unix) and not defined(ultibo) and not defined(EX_RPI_BARE)}PreviousPipe: SignalHandler;{$endif}
begin
  K := TExKernel.Create(clockHost);
  try
    if kernel<>nil then K.Attach(kernel,loader);
    L := TExLoader.Create;
    try
      L.Volume := Volume;
      L.User := User;
      Mounted := L.Volume;
      if AsUser <> '' then L.User := Accounts.Find(AsUser);
      if Assigned(RegisterPrograms) then RegisterPrograms(L);
      L.RegisterModule(Name,[],0,nil,nil,Main);
      L.Start(K,Name,0,nil,Tokens);
      {$if defined(windows) or defined(ultibo) or defined(EX_RPI_BARE)}
      K.Run;
      {$else}
      { A closed consumer is a command error, including for a child task. }
      PreviousPipe := fpSignal(SIGPIPE,SignalHandler(SIG_IGN));
      try
        K.Run;
      finally
        fpSignal(SIGPIPE,PreviousPipe);
      end;
      {$endif}
    finally
      FreeAndNil(Directory);
      Mounted := nil;
      L.Free;
    end;
  finally
    K.Free;
  end;
end;

procedure AttachDevices(Disk: TXDFileSystem; const SaveAs: string; const Devices: TDeviceList);
var I,J: Integer;
begin
  for I := 0 to High(Devices) do
  begin
    if Devices[I].SaveAs <> '' then
    begin
      if FileExists(Devices[I].SaveAs) or DirectoryExists(Devices[I].SaveAs) then
        raise ECommandError.Create('Destination exists: '+Devices[I].SaveAs);
      if (SaveAs <> '') and (ExpandFileName(SaveAs) = ExpandFileName(Devices[I].SaveAs)) then
        raise ECommandError.Create('Duplicate destination: '+SaveAs);
      for J := 0 to I-1 do
        if (Devices[J].SaveAs <> '') and
           (ExpandFileName(Devices[J].SaveAs) = ExpandFileName(Devices[I].SaveAs)) then
          raise ECommandError.Create('Duplicate destination: '+Devices[I].SaveAs);
    end;
    Disk.AddDevice(Devices[I].Name,Devices[I].Image,Devices[I].SaveAs,Devices[I].Raw);
  end;
end;

procedure RunCommand(const Name: string; Main: TModuleProc; const Tokens: TStringArray;
                     const AsUser: UTF8String; const SaveAs: string;
                     RegisterPrograms: TRegisterPrograms; Devices: TDeviceList);
var Disk: TXDFileSystem; Volume: IExVolume;
begin
  if (SaveAs <> '') and (FileExists(SaveAs) or DirectoryExists(SaveAs)) then
    raise ECommandError.Create('Destination exists: ' + SaveAs);
  Disk := TXDFileSystem.Create(ParamStr(1),SaveAs <> '');
  Volume := Disk;
  AttachDevices(Disk,SaveAs,Devices);
  RunMounted(Volume,Name,Main,Tokens,RegisterPrograms,0,AsUser,nil,nil);
  if ExitCode=0 then begin
    if SaveAs<>'' then Disk.SaveNew(SaveAs);
    Disk.SaveDevices;
  end;
end;
end.
