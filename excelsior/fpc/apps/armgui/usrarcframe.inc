{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, BIO;

{ Like the offline netdrv adapter, consume the request in the first
  sector. The short reply header leaves 492 bytes in each ARC frame. }
procedure Run;
const
  Sector=512;
  Payload=508;
  Part=Payload-16;
  MaxTransfer=64*1024;
  MaxFrames=(MaxTransfer+Part-1) div Part;
  Arc='/dev/arc0';
  {$ifdef ARC_CHANNELS}
  DefaultDisk='/dev/dos0';
  {$else}
  DefaultDisk='/dev/dk5';
  {$endif}
type
  TPacket=record
    Src,Dst: Byte;
    Len: Word;
    Body: array[0..Payload-1] of Byte
  end;
  TInput=record
    Op,Xid,Offset,Position,Count,Total: LongInt
  end;
  TOutput=record
    Xid,Position,Count,Total: LongInt
  end;
{$I usrtextio.inc}
var
  Frames,Disk,Output: TName;
  Packet: TPacket;
  Replies: array[0..MaxFrames-1] of TPacket;
  R: TInput;
  Data: array[0..MaxTransfer div 4-1] of Cardinal;
  Staging: array[0..copyChunk div 4-1] of Cardinal;
  FrameSize,DiskSize,Sender,Channel,Used: Integer;
  FromFile,FileDisk,HasChannel: Boolean;

  function Option(Key,Default: PAnsiChar; out Path: TName): Boolean;
  var S: PAnsiChar;
      N: Integer;
  begin
    Result:=tskArgs.ArgumentValue(Key,S,N);
    if not Result then S:=Default;
    if S^=#0 then Error('empty image path');
    Save(Path,S)
  end;

  procedure Transfer(Op,Medium,Offset,N: Integer; Buffer: Pointer);
  begin
    while N>0 do begin
      Req.Count:=N;
      if Req.Count>copyChunk then Req.Count:=copyChunk;
      Req.Offset:=Offset;
      Req.Data:=Buffer;
      Service(Op,nil,Medium);
      Inc(Offset,Req.Count);
      Inc(Buffer,Req.Count);
      Dec(N,Req.Count)
    end
  end;

  {$ifndef ARC_ECHO}
  procedure CheckPaths;
  begin
    if FromFile and FileDisk and
       (SameFile(@Disk,@Output) or SameFile(@Disk,@Frames)) then
      Error('separate disk and frame images required')
  end;
  {$endif}

  procedure Send;
  var Path: PAnsiChar;
      Bytes: Integer;
  begin
    Bytes:=Used*Sector;
    if FromFile then begin
      Path:=@Output;
      if Output[0]=#0 then Path:=@Frames;
      {$ifndef ARC_ECHO}CheckPaths;{$endif}
      SaveFile(Path,@Replies,Bytes)
    end else begin
      if Bytes>FrameSize then Error('arc0 reply exceeds the image');
      Service(cmPrepare,Arc);
      if Req.Size<>FrameSize then Error('arc0 changed');
      Transfer(cmWrite,1,0,Bytes,@Replies);
      Service(cmWriteDevice)
    end
  end;

  function ReadPacket(Offset: Integer): Boolean;
  begin
    if (Offset<0) or (Offset>FrameSize-Sector) then Exit(False);
    if FromFile then ReadBytes(@Frames,Offset,@Packet,Sector)
    else Transfer(cmRead,1,Offset,Sector,@Packet);
    if (Packet.Len=0) or (Packet.Len>Payload) then Error('invalid frame length');
    Result:=True
  end;

  {$ifndef ARC_ECHO}
  procedure Reply(Length: Integer);
  var Pos,N,J: Integer;
      F: ^TPacket;
      Header: ^TOutput;
  begin
    Pos:=0; Used:=0;
    repeat
      N:=Length-Pos; if N>Part then N:=Part;
      F:=@Replies[Used]; Inc(Used);
      F^.Src:=200; F^.Dst:=Channel; F^.Len:=16+N;
      Header:=@F^.Body;
      Header^.Xid:=R.Xid; Header^.Position:=Pos;
      Header^.Count:=N; Header^.Total:=Length;
      for J:=0 to N-1 do F^.Body[16+J]:=PByte(@Data)[Pos+J];
      for J:=16+N to High(F^.Body) do F^.Body[J]:=0;
      Inc(Pos,N)
    until Pos=Length;
    Send
  end;

  procedure CollectWrite;
  var H: ^TInput;
      Posn,SectorNo,J: Integer;
  begin
    Posn:=0; SectorNo:=0;
    repeat
      H:=@Packet.Body;
      if (Packet.Len<SizeOf(R)) or (H^.Op<>2) or (H^.Xid<>R.Xid) or
         (H^.Offset<>R.Offset) or (H^.Total<>R.Total) or (H^.Position<>Posn) or
         (H^.Count<>Packet.Len-SizeOf(R)) or (H^.Count>R.Total-Posn) or
         ((H^.Count=0) and (R.Total<>0)) or (Packet.Src<>Sender) then Error('invalid write frame');
      for J:=0 to H^.Count-1 do PByte(@Data)[Posn+J]:=Packet.Body[SizeOf(R)+J];
      Inc(Posn,H^.Count);
      if Posn=R.Total then Break;
      Inc(SectorNo);
      if not ReadPacket(SectorNo*Sector) then Error('incomplete write request')
    until False
  end;

  procedure StoreImage;
  var Posn,N,A,B,J: Integer;
  begin
    if DiskSize>16*1024*1024 then Error('image too large');
    Service(cmBeginReplace,@Disk,DiskSize);
    Posn:=0;
    while Posn<DiskSize do begin
      N:=DiskSize-Posn; if N>copyChunk then N:=copyChunk;
      ReadBytes(@Disk,Posn,@Staging,N);
      A:=R.Offset; if A<Posn then A:=Posn;
      B:=R.Offset+R.Total; if B>Posn+N then B:=Posn+N;
      for J:=A to B-1 do PByte(@Staging)[J-Posn]:=PByte(@Data)[J-R.Offset];
      WriteBytes(@Staging,N,Posn);
      Inc(Posn,N)
    end;
    CheckPaths;
    Service(cmCommitReplace)
  end;

  procedure Serve;
  var J: Integer;
  begin
    if Packet.Len<SizeOf(R) then Error('short disk request');
    for J:=0 to SizeOf(R)-1 do PByte(@R)[J]:=Packet.Body[J];
    {$ifdef ARC_CHANNELS}
    if not HasChannel then begin
      Channel:=Packet.Src;
      if not (Channel in [1,3,5,7,8]) then Error('no such channel')
    end;
    {$endif}
    {$ifdef ARC_CHANNELS}
    if Packet.Src<>Channel then Error('invalid channel');
    {$endif}
    if (R.Position<>0) or (R.Total<0) or (R.Total>MaxTransfer) or
       (R.Offset<0) or (R.Count<0) then Error('invalid disk request');
    if (R.Op=2) then CollectWrite
    else if Packet.Len<>SizeOf(R) then Error('unexpected frame body');
    if FileDisk then begin
      if not Stat(@Disk) then Check(copyMissing,@Disk);
      DiskSize:=Req.Size
    end else begin
      if R.Op=2 then Service(cmPrepare,@Disk) else Service(cmReadDevice,@Disk);
      DiskSize:=Req.Size
    end;
    {$ifdef ARC_CHANNELS}
    if R.Op=3 then begin
      Data[0]:=12; Data[1]:=970; Data[2]:=14; Data[3]:=12*970*14;
      Reply(16); Exit
    end;
    {$endif}
    if R.Offset>DiskSize-R.Total then Error('disk request exceeds image');
    case R.Op of
      1: begin
        if FileDisk then ReadBytes(@Disk,R.Offset,@Data,R.Total)
        else Transfer(cmRead,1,R.Offset,R.Total,@Data);
        Reply(R.Total)
      end;
      2: begin
        if FileDisk then StoreImage
        else begin
          Transfer(cmWrite,1,R.Offset,R.Total,@Data);
          Service(cmWriteDevice)
        end;
        Reply(0)
      end
    else Error('unknown disk request') end
  end;
  {$endif}

begin
  if Flag('h') then begin
    {$ifdef ARC_ECHO}
    Print('usage: ipecho.140.pas [frame=REQUEST out=REPLY]'#10);
    {$else}
    {$ifdef ARC_CHANNELS}
    Print('usage: pcn.145.pas [c=CHANNEL] [frame=REQUEST out=REPLY] [disk=IMAGE]'#10);
    {$else}
    Print('usage: pc.144.pas [frame=REQUEST out=REPLY] [disk=IMAGE]'#10);
    {$endif}
    {$endif}
    Exit
  end;
  FromFile:=Option('frame',Arc,Frames);
  Output[0]:=#0;
  if FromFile then begin
    Option('out',@Frames,Output);
    if not Stat(@Frames) then Check(copyMissing,@Frames);
    FrameSize:=Req.Size
  end else begin
    if Service(cmReadDevice,Arc,1)=copyMissing then Exit;
    FrameSize:=Req.Size
  end;
  if (FrameSize<Sector) or ((FrameSize and (Sector-1))<>0) then Error('invalid frame size');
  if not ReadPacket(0) then Error('missing frame');
  {$ifdef ARC_ECHO}
  Replies[0].Src:=200;
  Replies[0].Dst:=Packet.Src;
  Replies[0].Len:=Packet.Len;
  for Used:=0 to High(Packet.Body) do
    if Used<Packet.Len then Replies[0].Body[Used]:=Packet.Body[Used] else Replies[0].Body[Used]:=0;
  Used:=1;
  Send
  {$else}
  Sender:=Packet.Src;
  FileDisk:=Option('disk',DefaultDisk,Disk);
  CheckPaths;
  {$ifdef ARC_CHANNELS}
  HasChannel:=tskArgs.ArgumentNumber('c',Channel);
  if HasChannel and ((Channel<0) or (Channel>255)) then Error('invalid channel');
  {$else}
  Channel:=4;
  {$endif}
  Serve
  {$endif}
end;

begin
  Run
end.
