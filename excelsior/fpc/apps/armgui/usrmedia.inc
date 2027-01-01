{ Shared buffered access to a virtual disk or a private image file.
  Commit an image sequentially, applying edits to a single page at a time.
  The original remains readable until cmCommitReplace. }
const
  SectorSize=512;
type
  TBlock=array[0..SectorSize-1] of Byte;
  TChunk=array[0..copyChunk-1] of Byte;
var
  ImagePath: TName;
  ImageSize: Integer;
  VirtualDisk,Writable: Boolean;

  function GetWord(P: PByte): Integer;
  begin
    Result:=P[0] or (Integer(P[1]) shl 8)
  end;

  procedure PutWord(P: PByte; W: Integer);
  begin
    P[0]:=Byte(W); P[1]:=Byte(W shr 8)
  end;

  function OpenImage(Default: PAnsiChar; Update: Boolean): Boolean;
  var P: PAnsiChar;
      N,Status: Integer;
  begin
    if not tskArgs.ArgumentValue('image',P,N) and
       not tskArgs.ArgumentValue('dx',P,N) then P:=Default;
    if P^=#0 then Error('empty image path');
    Save(ImagePath,P);
    VirtualDisk:=(P[0]='/') and (P[1]='d') and (P[2]='e') and (P[3]='v') and (P[4]='/');
    Writable:=Update;
    if VirtualDisk then begin
      Status:=Service(cmReadDevice,@ImagePath,1);
      if Status=copyMissing then Exit(False);
      Check(Status,@ImagePath);
      if Update then Service(cmPrepare,@ImagePath);
      ImageSize:=Req.Size
    end else begin
      if not Stat(@ImagePath) then Check(copyMissing,@ImagePath);
      if Req.Directory or Req.Special then Check(copyBadParam,@ImagePath);
      ImageSize:=Req.Size
    end;
    if (Cardinal(ImageSize)>copyMaxBytes) or
       (Update and not VirtualDisk and (ImageSize>16*1024*1024)) then Check(copyTooLarge,@ImagePath);
    if (ImageSize<SectorSize) or (ImageSize and (SectorSize-1)<>0) then Check(copyBadFS,@ImagePath);
    Result:=True
  end;

  procedure ReadImage(Pos,N: Integer; Data: Pointer);
  var Size: Integer;
  begin
    if (Pos<0) or (N<0) or (Pos>ImageSize-N) then Check(copyBadFS,@ImagePath);
    if not VirtualDisk then ReadBytes(@ImagePath,Pos,Data,N)
    else while N>0 do begin
      Size:=N;
      if Size>copyChunk then Size:=copyChunk;
      Req.Data:=Data; Req.Offset:=Pos; Req.Count:=Size;
      Service(cmRead,nil,1);
      Inc(Pos,Size); Inc(Data,Size); Dec(N,Size)
    end
  end;

  {$ifdef MEDIA_WRITE}
  procedure EditPage(var Page: TChunk; Pos,N: Integer); forward;

  procedure CommitImage;
  var Page: TChunk;
      Pos,N: Integer;
  begin
    if not Writable then Error('write-protected');
    if not VirtualDisk then Service(cmBeginReplace,@ImagePath,ImageSize);
    Pos:=0;
    while Pos<ImageSize do begin
      N:=ImageSize-Pos;
      if N>copyChunk then N:=copyChunk;
      ReadImage(Pos,N,@Page);
      EditPage(Page,Pos,N);
      if VirtualDisk then begin
        Req.Data:=@Page; Req.Offset:=Pos; Req.Count:=N;
        Service(cmWrite,nil,1)
      end else WriteBytes(@Page,N,Pos);
      Inc(Pos,N)
    end;
    if VirtualDisk then Service(cmWriteDevice) else Service(cmCommitReplace)
  end;
  {$endif}
