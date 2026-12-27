program TestRuntimePorts;
{$mode objfpc}{$H+}{$B-}
uses cthreads, ExFileTypes, SysUtils, osKernel, osFiles, ExKernel, ExLoader, ExValues, ExXDDriver,
     ExFileSystem, ExUsers, ExDefErrors, ExProgramImports, ExRpiDrivers;

type TProbe = class
  Calls: Integer;
  procedure IO(var R: TXDRequest; var Data: array of Byte);
end;

procedure Check(OK: Boolean; const Msg: string);
begin
  if not OK then raise Exception.Create(Msg);
end;

procedure TProbe.IO(var R: TXDRequest; var Data: array of Byte);
begin
  Inc(Calls);
  Check(R.Pos=0,'unsliced position');
  if R.Drn=10 then begin
    Check((R.Len=-1) and (Length(Data)=12),'mouse size');
    if Calls=18 then begin R.Res := K_not_ready; Exit end;
    Data[0] := 254; Data[1] := 255; Data[2] := 255; Data[3] := 255;
    Data[4] := 253; Data[5] := 255; Data[6] := 255; Data[7] := 255;
    Data[8] := 5;
    Exit;
  end;
  if R.Drn=8 then begin
    Check((R.Op=rqRead) and (R.Len=6) and (Length(Data)=6),'key0 size');
    Data[0] := 75;
    R.Len := 1;
    Exit;
  end;
  Check((R.Drn=7) and (R.Buf=0),'port number or raw guest address');
  if (R.Op=rqWrite) and (R.Len=4) then begin
    R.Len := 2;
    R.Res := K_not_ready;
    Exit;
  end;
  case R.Op of
    rqRead: begin
      Check((R.Len=3) and (Length(Data)=3),'read length');
      Data[0] := 65;
      Data[1] := 66;
      R.Len := 2;
    end;
    rqWrite: Check((R.Len=2) and (Length(Data)=2) and (Data[0]=65) and (Data[1]=66),'write');
    rqReady: R.Len := 1;
    rqGetSpec: R.SecSize := 4;
  else R.Res := K_inv_op end;
end;

var Probe: TProbe;

procedure Run(T: TExTask);
var S: TImports; F,Other,R,A,B,N: ICell; Mem: array[0..3] of LongInt;
begin
  S := TaskServices(T);
  try
    F := Num(0);
    Other := Num(0);
    Check(S.Call('osFiles.open_dev',[Other,TextValue('xd1'),Num(0)]).V.N=K_busy,'mounted disk');
    Check(S.Call('osFiles.open_dev',[F,TextValue('tty0'),Num(0)]).V.N=K_ok,'open tty0');
    Check(S.Call('osFiles.reopen',[F]).V.N=K_ok,'reopen');
    Check(S.Call('osFiles.close',[F]).V.N=K_ok,'first close');
    R := S.NewValue('defRequest.REQUEST');
    R.V.Field('op').V.N := rqReady;
    Check((S.Call('osFiles.doio',[F,R]).V.N=K_ok) and (R.V.Field('len').V.N=1) and
          (R.V.Field('drn').V.N=7),'ready');
    R.V.Field('op').V.N := rqGetSpec;
    Check((S.Call('osFiles.doio',[F,R]).V.N=K_ok) and (R.V.Field('secsize').V.N=4),'spec');
    B := Vector(4,Character(90));
    A := Builtin('ADR',[B]);
    R.V.Field('op').V.N := rqRead;
    R.V.Field('buf').V.Put(A);
    R.V.Field('len').V.N := 5;
    Check(S.Call('osFiles.doio',[F,R]).V.N=K_bad_parm,'short cell array');
    R.V.Field('len').V.N := 3;
    Check((S.Call('osFiles.doio',[F,R]).V.N=K_ok) and (B.V.AsText='ABZZ') and
          (R.V.Field('len').V.N=2),'read extent');
    R.V.Field('op').V.N := rqWrite;
    Check(S.Call('osFiles.doio',[F,R]).V.N=K_ok,'write request');
    N := Num(3);
    Check((S.Call('osFiles.read',[F,Num(0),A,Num(1),N]).V.N=K_ok) and
          (N.V.N=2) and (B.V.AsText='AABZ'),'read offset');
    Check(S.Call('osFiles.write',[F,Num(0),A,Num(1),N]).V.N=K_ok,'write offset');
    Mem[3] := $12345678;
    R.V.Field('op').V.N := rqRead;
    R.V.Field('buf').V.N := 3;
    R.V.Field('len').V.N := 5;
    Check(GuestPortRequest(S,F.V.N,R,Mem) and (R.V.Field('res').V.N=K_bad_parm),'guest bounds');
    R.V.Field('len').V.N := 3;
    Check(GuestPortRequest(S,F.V.N,R,Mem) and (R.V.Field('res').V.N=K_ok) and
          (Mem[3]=$12344241),'partial guest read');
    B := Vector(4,Character(90));
    A := Builtin('ADR',[B]);
    R.V.Field('buf').V.Put(A);
    R.V.Field('pos').V.N := 1;
    R.V.Field('op').V.N := rqRead;
    R.V.Field('len').V.N := 3;
    Check((S.Call('osFiles.doio',[F,R]).V.N=K_ok) and (B.V.AsText='ZABZ'),'offset read');
    R.V.Field('op').V.N := rqWrite;
    Check(S.Call('osFiles.doio',[F,R]).V.N=K_ok,'offset write');
    R.V.Field('buf').V.N := 3;
    Mem[3] := $5A42415A;
    Check(GuestPortRequest(S,F.V.N,R,Mem) and (R.V.Field('res').V.N=K_ok),'guest write');
    Mem[3] := $5A5A5A5A;
    R.V.Field('op').V.N := rqRead;
    R.V.Field('len').V.N := 3;
    Check(GuestPortRequest(S,F.V.N,R,Mem) and (Mem[3]=$5A42415A),'guest offset read');
    R.V.Field('pos').V.N := High(Integer);
    Check(GuestPortRequest(S,F.V.N,R,Mem) and (R.V.Field('res').V.N=K_bad_parm),'guest offset');
    Check(S.Call('osFiles.open_dev',[Other,TextValue('key0'),Num(0)]).V.N=K_ok,'open key0');
    B := Vector(6,Character(90));
    A := Builtin('ADR',[B]);
    N := Num(1000);
    Check((S.Call('osFiles.read',[Other,Num(0),A,Num(0),N]).V.N=K_ok) and
          (N.V.N=1) and (B.V.AsText='KZZZZZ'),'key0 short read');
    R.V.Field('buf').V.Put(A);
    R.V.Field('pos').V.N := 0;
    R.V.Field('len').V.N := 1000;
    Check((S.Call('osFiles.doio',[Other,R]).V.N=K_ok) and (R.V.Field('len').V.N=1),'key0 doio');
    R.V.Field('op').V.N := rqWrite;
    Check(S.Call('osFiles.doio',[Other,R]).V.N=K_inv_op,'key0 write request');
    Check(S.Call('osFiles.write',[Other,Num(0),A,Num(0),N]).V.N=K_inv_op,'key0 write');
    R.V.Field('buf').V.N := 2;
    R.V.Field('pos').V.N := 1;
    R.V.Field('len').V.N := 1000;
    Check(GuestPortRequest(S,Other.V.N,R,Mem,True) and (R.V.Field('res').V.N=K_inv_op),'guest key write');
    Mem[2] := $12345678;
    R.V.Field('op').V.N := rqRead;
    R.V.Field('len').V.N := 1000;
    Check(GuestPortRequest(S,Other.V.N,R,Mem,True) and (Mem[2]=$12344B78) and
          (R.V.Field('len').V.N=1),'guest key read');
    R.V.Field('len').V.N := -1;
    Check(GuestPortRequest(S,Other.V.N,R,Mem,True) and (R.V.Field('res').V.N=K_bad_parm),'negative stream length');
    R.V.Field('len').V.N := MaxFileBytes+1;
    Check(GuestPortRequest(S,Other.V.N,R,Mem,True) and (R.V.Field('res').V.N=K_too_large),'large stream');
    R.V.Field('ofs').V.N := -1;
    Check(GuestPortRequest(S,Other.V.N,R,Mem,True) and (R.V.Field('res').V.N=K_bad_parm),'negative ofs');
    R.V.Field('ofs').V.N := 0;
    R.V.Field('pos').V.N := -1;
    Check(GuestPortRequest(S,Other.V.N,R,Mem,True) and (R.V.Field('res').V.N=K_bad_parm),'negative pos');
    Mem[2] := $42415A5A;
    R.V.Field('pos').V.N := 0;
    R.V.Field('op').V.N := rqWrite;
    R.V.Field('len').V.N := 4;
    Check(GuestPortRequest(S,F.V.N,R,Mem,True) and (R.V.Field('res').V.N=LongInt(K_not_ready)) and
          (R.V.Field('len').V.N=2),'partial guest write');
    R.V.Field('pos').V.N := 2;
    Check(GuestPortRequest(S,F.V.N,R,Mem,True) and (R.V.Field('res').V.N=K_ok),'retry suffix');
    Check(S.Call('osFiles.close',[Other]).V.N=K_ok,'close key0');
    Check(S.Call('osFiles.open_dev',[Other,TextValue('scr0'),Num(0)]).V.N=K_ok,'open scr0');
    N := Num(4);
    Check(S.Call('osFiles.write',[Other,Num(0),A,Num(1),N]).V.N=K_unsuitable,'screen geometry');
    Check(S.Call('osFiles.close',[Other]).V.N=K_ok,'close scr0');
    Check(S.Call('osFiles.open_dev',[Other,TextValue('mou0'),Num(0)]).V.N=K_ok,'open mouse');
    R.V.Field('op').V.N := rqRead;
    R.V.Field('pos').V.N := 0;
    R.V.Field('len').V.N := -1;
    R.V.Field('buf').V.Put(Builtin('ADR',[Vector(3,Num(0),1)]));
    Check(S.Call('osFiles.doio',[Other,R]).V.N=K_bad_parm,'one-based mouse array');
    B := Scalar('report');
    B.V.AddField('x',Num(0));
    B.V.AddField('y',Num(0));
    R.V.Field('buf').V.Put(Builtin('ADR',[B]));
    Check(S.Call('osFiles.doio',[Other,R]).V.N=K_bad_parm,'short mouse record');
    B.V.AddField('keys',Num(0));
    Check(S.Call('osFiles.doio',[Other,R]).V.N=K_bad_parm,'wrong mouse type');
    B.V.Item(2).V.Kind := 'BITSET';
    Check((S.Call('osFiles.doio',[Other,R]).V.N=K_ok) and (B.V.Item(0).V.N=-2) and
          (B.V.Item(1).V.N=-3) and (B.V.Item(2).V.N=5),'mouse report');
    B.V.Item(0).V.N := 42;
    Check((S.Call('osFiles.doio',[Other,R]).V.N=LongInt(K_not_ready)) and
          (B.V.Item(0).V.N=42) and (B.V.Item(1).V.N=-3) and (B.V.Item(2).V.N=5),'mouse pending');
    Check(S.Call('osFiles.close',[Other]).V.N=K_ok,'close mouse');
    Check(Probe.Calls=18,'invalid request reached the driver');
    Check(S.Call('osFiles.close',[F]).V.N=K_ok,'final close');
    Check(S.Call('osFiles.doio',[F,R]).V.N=K_bad_desc,'stale handle');
    Check(S.Call('osFiles.open_dev',[Other,TextValue('tty0'),Num(0)]).V.N=K_ok,'open again');
    Check(Other.V.N<>F.V.N,'recycled descriptor');
  finally S.Free end;
end;

var Kernel: TKernel; K: TExKernel; L: TExLoader; Volume: TXDFileSystem; Disk: osFiles.TFile;
begin
  Kernel := TKernel.Create;
  try
    RpiFiles := TFiles.Create(Kernel,nil);
    try
      Probe := TProbe.Create;
      try
        Check(RpiFiles.define_driver('xd1','',1,osFiles.disk,@Probe.IO)=K_ok,'define disk');
        Check(RpiFiles.open_dev(Disk,'xd1',0)=K_ok,'open disk');
        Check(RpiFiles.mountdev(Disk)=K_ok,'mount disk');
        Check(RpiFiles.define_driver('tty0','',7,osFiles.tty,@Probe.IO)=K_ok,'define tty0');
        Check(RpiFiles.define_driver('key0','',8,osFiles.tty,@Probe.IO)=K_ok,'define key0');
        Check(RpiFiles.define_driver('scr0','',9,osFiles.spec,@Probe.IO)=K_ok,'define scr0');
        Check(RpiFiles.define_driver('mou0','',10,osFiles.spec,@Probe.IO)=K_ok,'define mouse');
        K := TExKernel.Create;
        try
          L := TExLoader.Create;
          try
            Volume := TXDFileSystem.Create(ParamStr(1),False);
            L.Volume := Volume;
            L.User := PackUser(2,0,True);
            L.RegisterModule('ports',[],0,nil,nil,@Run);
            L.Start(K,'ports');
          finally L.Free end;
          K.Run;
        finally K.Free end;
        Check(RpiFiles.umountdev(Disk)=K_ok,'unmount disk');
        Check(RpiFiles.close(Disk)=K_ok,'close disk');
        Check(RpiFiles.remove_driver('mou0')=K_ok,'remove mouse');
        Check(RpiFiles.remove_driver('scr0')=K_ok,'remove scr0');
        Check(RpiFiles.remove_driver('key0')=K_ok,'remove key0');
        Check(RpiFiles.remove_driver('tty0')=K_ok,'remove terminal');
        Check(RpiFiles.remove_driver('xd1')=K_ok,'remove disk');
      finally Probe.Free end;
    finally FreeAndNil(RpiFiles) end;
  finally Kernel.Free end;
  WriteLn('Runtime ports OK');
end.
