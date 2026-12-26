program TestXDDriver;
{$mode objfpc}{$H+}
uses Classes, SysUtils, ExXDDriver, ExFileSystem, ExFiles, ExBIO, ExDefErrors, ExUsers;

procedure Check(OK: Boolean; const Msg: string);
begin
  if not OK then raise Exception.Create(Msg);
end;

procedure Probe;
var Disk: TXDFileSystem;
    V: IExVolume;
    Files,Guest: TExFiles;
    F: TExBIO;
    R: TXDRequest;
    B: array[0..1023] of Byte;
    I: Integer;

  procedure Request(Op: Integer; Expected: Cardinal);
  begin
    R.Op := Op;
    R.Res := not Expected;
    Check((F.DoIO(R,B)=Expected) and (R.Res=Expected),'request '+IntToStr(Op));
  end;

begin
  Check(SizeOf(R)=56,'request variant layout');
  for I := 0 to 7 do Check(XDNumber('xd'+IntToStr(I))=I,'unit number');
  Check((XDNumber('xd8')=-1) and (XDNumber('xd00')=-1),'unit limits');
  Disk := TXDFileSystem.Create(ParamStr(1));
  V := Disk;
  { A failed optional image must not reserve the device or leave a partial disk. }
  try
    Disk.AddDevice('xd7',ParamStr(3),'',True);
    Check(False,'missing medium accepted');
  except on EFOpenError do ; end;
  Disk.AddDevice('xd7',ParamStr(2),ParamStr(3),True);
  Disk.AddDevice('xd0',ParamStr(2),'',True);
  Disk.AddDevice('xd3',ParamStr(1),'');
  Files := TExFiles.Create(V);
  Guest := TExFiles.Create(V,PackUser(3,3,False));
  F := TExBIO.Create(Files);
  try
    R := Default(TXDRequest);
    Request(rqNop,K_bad_desc);
    Check(Guest.DoIO('xd7',R,B)=K_sec_vio,'guest');
    Check(F.OpenDevice('xd3','r')=K_unsuitable,'filesystem isolation');
    Check(F.OpenDevice('xd1','r')=K_no_entry,'absent unit');
    Check(F.OpenDevice('xd0','w')=K_write_pro,'protected');
    Check((Files.RawDeviceKey('xd7')<>nil) and
          (Files.RawDeviceKey('xd7')=Files.RawDeviceKey('/dev/xd7')) and
          (Files.RawDeviceKey('xd7')<>Files.RawDeviceKey('xd0')),'device lock keys');
    Check(F.OpenDevice('xd0','Xdc')=K_ok,'available mode');
    Request(rqWrite,K_sec_vio);
    Request(rqGetSpec,K_ok);
    Check(F.Close=K_ok,'close available mode');
    Check(F.OpenDevice('xd0','r')=K_ok,'read only');
    Request(rqWrite,K_sec_vio);
    Request(rqGetSpec,K_ok);
    Check((R.Drn=0) and (R.DMode and xdWriteProtected<>0),'protection flag');
    Check(F.Close=K_ok,'close');
    Check(F.Open('/dev/xd7','mc')=K_ok,'open');
    Request(rqGetSpec,K_ok);
    Check((R.Drn=7) and (R.DSecs=16) and (R.SSC=9) and (R.SecSize=512) and
          (R.DMode=5) and (R.MinSec=-1) and (R.ResSec=0) and (F.Eof=8192),'spec');
    for I in [rqMount,rqNop,rqSeek,rqPowerOff,rqSetSpec,rqFormat,rqUnmount] do Request(I,K_ok);
    Request(15,K_inv_op);
    R.Ofs := High(Integer);
    R.Len := 1;
    Request(rqRead,K_io_error);
    R.Ofs := 15;
    R.Len := 2;
    Request(rqWrite,K_io_error);
    R.Ofs := -1;
    Request(rqWrite,K_bad_parm);
    R.Ofs := 0;
    R.Len := High(Integer);
    Request(rqWrite,K_bad_parm);
    R.Len := 0;
    Request(rqRead,K_ok);
    R.Ofs := 1;
    R.Len := 2;
    Request(rqRead,K_ok);
    Check((B[0]=1) and (B[512]=2) and (F.Position=0),'sector offset');
    FillChar(B,SizeOf(B),$A5);
    R.Ofs := 14;
    Request(rqWrite,K_ok);
    Check(F.Seek(511,0)=K_ok,'seek');
    Check((F.Write(B,3)=K_ok) and (F.IoLen=3),'cross-sector write');
    Check((F.Seek(510,0)=K_ok) and (F.Read(B,5)=K_ok) and (B[0]=0) and
          (B[1]=$A5) and (B[3]=$A5) and (B[4]=1),'read-modify-write');
    Check((F.Seek(-1,2)=K_ok) and (F.Write(B,2)=K_no_space) and
          (F.Read(B,2)=K_no_data) and (F.IoLen=1) and (B[0]=$A5),'end');
    Check((F.Cut(0)=K_ok) and (F.Eof=8192) and (F.Position=8192),'fixed size');
    Check(F.Close=K_ok,'close fixed device');
    Check(Files.DiskStats.SectorsWritten=4,'sector accounting');
    Disk.SaveDevices;
  finally F.Free; Guest.Free; Files.Free end;
end;

begin Probe end.
