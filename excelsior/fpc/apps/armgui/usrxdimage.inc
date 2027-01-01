{ Open a virtual medium or a named XD image. Never treat a device path as a
  writable file. Check the original file's access rights at commit time. }
const
  XDPage=4096;
  XDMap=XDPage+64;
type
  TPage=array[0..1023] of LongInt;
var
  DiskPath: TName;
  Device,Correction: Boolean;
  Bytes,Blocks,Inodes,NodeMap,FirstInode,FirstData: Integer;
  Header: TPage;

  procedure OpenDisk(Path: PAnsiChar; WriteAccess: Boolean);
  begin
    Save(DiskPath,Path);
    if (Path[0]<>'/') and not Stat(@DiskPath) then Join(DiskPath,'/dev',Path);
    Device:=(DiskPath[0]='/') and (DiskPath[1]='d') and (DiskPath[2]='e') and
            (DiskPath[3]='v') and (DiskPath[4]='/');
    Correction:=WriteAccess;
    if Device then begin
      if WriteAccess then Service(cmPrepare,@DiskPath) else Service(cmReadDevice,@DiskPath);
      Bytes:=Req.Size;
      if Cardinal(Bytes)>copyMaxBytes then Check(copyTooLarge,@DiskPath)
    end else begin
      if not Stat(@DiskPath) then Check(copyMissing,@DiskPath);
      if Req.Directory or Req.Special or (Cardinal(Req.Size)>copyMaxBytes) then Check(copyBadParam,@DiskPath);
      Bytes:=Req.Size;
      if WriteAccess and (Bytes>16*1024*1024) then Check(copyTooLarge,@DiskPath)
    end
  end;

  procedure ReadPage(N: Integer; var Page: TPage);
  var Size: Integer;
  begin
    if (N<0) or (N>=(Bytes+XDPage-1) div XDPage) then Check(copyBadFS,@DiskPath);
    Size:=Bytes-N*XDPage;
    if Size>XDPage then Size:=XDPage;
    if Device then begin
      Req.Data:=@Page; Req.Offset:=N*XDPage; Req.Count:=Size; Service(cmRead,nil,1)
    end else ReadAt(@DiskPath,N*XDPage,@Page,Size)
  end;

  procedure Geometry;
  begin
    if Bytes<3*XDPage then Check(copyBadFS,@DiskPath);
    ReadPage(1,Header);
    Inodes:=Header[4]; Blocks:=Header[5];
    if (Header[6]<>$00455843) or (Blocks<>Bytes div XDPage) or
       ((Bytes and (XDPage-1)<>0) and (Bytes and (XDPage-1)<>2048)) or
       (Inodes<3) or (Inodes>Blocks*64) then Check(copyBadFS,@DiskPath);
    NodeMap:=XDMap+(Blocks+31) div 32*4;
    FirstInode:=(NodeMap+(Inodes+31) div 32*4+XDPage-1) div XDPage;
    FirstData:=FirstInode+(Inodes+63) div 64;
    if FirstData>=Blocks then Check(copyBadFS,@DiskPath)
  end;
