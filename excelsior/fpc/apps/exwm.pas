program ExWM;
{$mode objfpc}{$H+}
uses {$ifdef unix}cthreads,{$endif} SysUtils, ExKernel, ExLoader, ExFileSystem, ExFiles, ExUsers, ExOptionalApps;

var K: TExKernel; L: TExLoader; Disk: TXDFileSystem; Args: TStringArray;
    Target: string; I: Integer;
begin
  try
    if ParamCount<3 then raise Exception.Create('usage: exwm SOURCE.dsk TARGET.dsk DOCUMENT [-b]');
    Target:=ParamStr(2);
    if FileExists(Target) or DirectoryExists(Target) then raise Exception.Create('Destination exists: '+Target);
    K:=TExKernel.Create(clockHost);
    L:=TExLoader.Create;
    try
      Disk:=TXDFileSystem.Create(ParamStr(1),True);
      L.Volume:=Disk;
      L.User:=PackUser(2,0,True);
      RegisterOptional(L);
      SetLength(Args,ParamCount-2);
      for I:=3 to ParamCount do Args[I-3]:=ParamStr(I);
      L.Start(K,'wm.789.pas',0,nil,Args);
      K.Run;
      if K.LiveCount<>0 then raise Exception.Create('WordMaker blocked');
      if ExitCode=0 then begin
        Disk.SaveNew(Target);
        WriteLn('Saved volume ',Target)
      end
    finally K.Free; L.Free end
  except on E: Exception do begin WriteLn(StdErr,E.Message); ExitCode:=1 end end
end.
