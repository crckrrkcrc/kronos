program TestDirs;
{$mode objfpc}{$H+}
uses cthreads, SysUtils, ExKernel, ExLoader, ExFileSystem, ExFiles, ExFileTypes,
     ExUsers, ExDefErrors;

procedure Check(Ok: Boolean; const Msg: string);
begin
  if not Ok then raise Exception.Create(Msg);
end;

procedure Probe(U,G: Integer; Privileged: Boolean);
var Code: TUserCode;
    A,B: Integer;
    P: Boolean;
    Expected: string;
begin
  Code := PackUser(U,G,Privileged);
  UnpackUser(Code,A,B,P);
  ReadLn(Expected);
  Check(Expected = Format('%d %d %d %d %d',[Code,A,B,Ord(P),Ord(SuperUser(Code))]),
        'Users VM mismatch');
end;

procedure Worker(T: TExTask);
var Dir,F: TExHandle;
    Items: TDirectory;
    Buf: array[0..1] of Byte;
    N: Integer;
    Path: string;
begin
  Check(T.Files.Cwd = '/','starting directory');
  if T.Arg = 1 then Path := '/left' else Path := '/right';
  Check(T.Files.ChDir(Path) = K_ok,'chdir');
  Check(T.Files.OpenDir('.',Dir) = K_ok,'open current');
  T.Kernel.Delay(0);
  Check(T.Files.Cwd = Path,'shared working directory');
  Check(T.Files.ChDir('item') = K_not_dir,'regular file as directory');
  Check(T.Files.ChDir('absent') = K_no_entry,'missing directory');
  Check(T.Files.Cwd = Path,'changed on error');
  Check(T.Files.Open('./item',F) = K_ok,'relative open');
  Check(T.Files.ReadDir(F,Items) = K_not_dir,'file read as directory');
  N := 1;
  Check(T.Files.Read(Dir,0,Buf,0,N) = K_is_dir,'directory read as file');
  Check(T.Files.ChDir('.././..') = K_ok,'parent');
  Check(T.Files.Cwd = '/','escaped volume');
  Check(T.Files.ReadDir(Dir,Items) = K_ok,'old directory');
  Check((Length(Items) = 1) and (Items[0].Name = 'item'),'old listing');
  Check(T.Files.Read(F,0,Buf,0,N) = K_ok,'old file');
  Check(Buf[0] = T.Arg,'wrong file');
  Check(T.Files.Close(Dir) = K_ok,'close dir');
  Check(T.Files.ReadDir(Dir,Items) = K_bad_desc,'stale directory');
  Check(T.Files.Close(F) = K_ok,'close file');
  if T.Arg = 1 then
  begin
    Check(T.Files.Open('private',F) = K_ok,'owner denied');
    Check(T.Files.Open('group',F) = K_sec_vio,'owner fell back to group');
    Check(T.Files.ChDir('locked') = K_ok,'owner directory');
  end
  else
  begin
    Check(T.Files.Open('private',F) = K_sec_vio,'group read private');
    Check(T.Files.Open('group',F) = K_ok,'group denied');
    Check(T.Files.Open('locked/../private',F) = K_sec_vio,'skipped restricted parent');
    Check(T.Files.Open('locked/public',F) = K_sec_vio,'entered restricted directory');
    Check(T.Files.ChDir('locked') = K_sec_vio,'restricted chdir');
    Check(T.Files.Cwd = '/','failed chdir');
  end;
end;

var K: TExKernel;
    L: TExLoader;
begin
  Probe(0,0,False); Probe(0,3,False); Probe(7,3,False);
  Probe(127,127,True); Probe(131,130,False);
  Check(EOF,'extra Users VM rows');
  Check(not CanRead(PackUser(8,4,False),$07030400),'others read denied');
  Check(CanRead(PackUser(8,4,False),$07030044),'others read allowed');
  Check(CanRead(PackUser(8,4,True),$07030444),'privilege');
  Check(CanRead(0,$07030444),'zero privilege');
  Check(Rights($c421) = 'purw-r-x-wx','protection display');
  K := TExKernel.Create;
  try
    L := TExLoader.Create;
    try
      L.Volume := TXDFileSystem.Create(ParamStr(1));
      L.RegisterModule('dirs',[],0,nil,nil,@Worker);
      L.User := PackUser(7,3,False);
      L.Start(K,'dirs',1);
      L.User := PackUser(8,3,False);
      L.Start(K,'dirs',2);
    finally
      L.Free;
    end;
    K.Run;
    Check(K.LiveCount = 0,'live tasks');
  finally
    K.Free;
  end;
  WriteLn('Directories, task identities, rights and 5 Users VM rows OK');
end.
