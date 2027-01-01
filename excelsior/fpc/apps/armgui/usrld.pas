program UsrLD;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmClock, StdIO, tskArgs, BIO, osKernel;

procedure Run;
const
  HeaderOffset=4096;
  Signature=$455843;
  MaxBlocks=copyMaxBytes div HeaderOffset;
{$I usrtextio.inc}
var
  Disk,Path: PAnsiChar;
  I,Size: Integer;
  Header: array[0..6] of LongInt;
begin
  if Flag('h') or (tskArgs.WordCount<>2) then begin
    Print('usage: ld.81.pas NAME FILE [-c s=BLOCKS]  Start a file-backed disk. Create on a writable volume (6..8192 blocks of 4 KiB), then mkfs NAME before the first mount.'#10);
    Exit
  end;
  Disk:=WordAt(0); Path:=WordAt(1);
  if (Span(Disk)=0) or (Span(Disk)>7) then Check(copyBadName,Disk);
  if Flag('c') then begin
    if not tskArgs.ArgumentNumber('s',Size) or (Size<6) or (Size>MaxBlocks) then
      Error('expected s=6..8192');
    Service(cmCanCreate,Path);
    Service(cmResize,nil,HeaderOffset+SizeOf(Header));
    for I:=0 to 4 do Header[I]:=0;
    Header[5]:=Size;
    Header[6]:=Signature;
    WriteBytes(@Header,SizeOf(Header),HeaderOffset);
    Service(cmCreate)
  end else begin
    if not Stat(Path) then Check(copyMissing,Path);
    if Req.Size<HeaderOffset+SizeOf(Header) then Check(copyBadFS,Path);
    ReadBytes(Path,HeaderOffset,@Header,SizeOf(Header));
    if Header[6]<>Signature then Check(copyBadFS,Path);
    Size:=Header[5];
    if (Size<6) or (Size>MaxBlocks) or (Req.Size>Size*HeaderOffset) then Check(copyBadFS,Path)
  end;
  Req.Target:=Path;
  Check(Service(cmPublishDisk,Disk,Size*8),Disk);
  osKernel.ClockOp(clkDetach,0,nil);
  repeat osKernel.ClockOp(clkDelayMs,10000,nil) until False
end;

begin
  Run
end.
