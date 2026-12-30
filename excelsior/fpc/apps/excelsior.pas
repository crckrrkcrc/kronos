program Excelsior;
{$mode objfpc}{$H+}
uses {$ifdef unix}cthreads,{$endif} {$ifdef EX_HOSTED_APPS}ExCode,{$endif} SysUtils, osKernel, osLoader, osBoot, osFileSystem, ExCommand, ExPrograms, ExSession;

{$define HOST_BOOT}
{$I shelloptions.inc}

procedure configure(disk: TExcVolume);
begin
  AttachDevices(disk,SaveAs,Devices)
end;

procedure startShell(const volume: IExVolume; user: Word; kernel: TKernel; loader: TLoader);
begin
  if LoginMode then RunMounted(volume,'login',@Login,nil,@RegisterLoginPrograms,user,'',kernel,loader)
  else if Original then RunMounted(volume,'shell',@MxShell,Tokens,@RegisterPrograms,user,AsUser,kernel,loader)
  else RunMounted(volume,'shell',@Shell,Tokens,@RegisterPrograms,user,AsUser,kernel,loader);
end;

begin
  ParseOptions;
  {$ifdef EX_HOSTED_APPS}ExCode.HostedTrace:=Trace;{$endif}
  try BootShell(ParamStr(1),saveAs,@startShell,trace,@configure)
  except
    on e: Exception do begin
      WriteLn(StdErr,'excelsior: ',e.Message);
      ExitCode := 1;
    end;
  end;
end.
