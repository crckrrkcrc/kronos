{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, UsrFileIO, StdIO, tskArgs, BIO;

{ XD superblock, inode references and directory entries use little-endian
  words. A set allocation bit denotes free space. Build the expected map
  separately so a malformed reference never leads to a partial repair. }
procedure Run;
const
  MaxBlocks=copyMaxBytes div 4096;
  MaxFiles=MaxBlocks*64;
  DirectoryMode=2;
  IndirectMode=4;
{$I usrtextio.inc}
{$I usrxdimage.inc}
type
  TBitmap=array[0..(MaxBlocks+MaxFiles) div 8-1] of Byte;
var
  FreeMap: TBitmap;
  Table,Indirect,Page: TPage;
  Errors,Changes,FreeBlocks,FreeNodes: Integer;
  Report: array[0..8191] of AnsiChar;
  Used: Integer;
  SaveReport,Verify: Boolean;

  procedure Message(S: PAnsiChar);
  begin
    Print(S);
    if not SaveReport then Exit;
    while S^<>#0 do begin
      if Used>=SizeOf(Report) then Error('report too long');
      Report[Used]:=S^; Inc(Used); Inc(S)
    end
  end;

  procedure Decimal(N: Integer);
  var S: array[0..12] of AnsiChar;
      J: Integer;
  begin
    J:=High(S); S[J]:=#0;
    repeat
      Dec(J); S[J]:=Chr(Ord('0')+N-(N div 10)*10); N:=N div 10
    until N=0;
    Message(@S[J])
  end;

  procedure Issue(Kind: PAnsiChar; Index: Integer; What: PAnsiChar);
  begin
    Inc(Errors);
    Message(Kind); Decimal(Index); Message(What); Message(#10)
  end;

  function FreeBit(Start,Index: Integer): Boolean;
  begin
    Result:=FreeMap[Start-XDMap+Index div 8] and (1 shl (Index and 7))<>0
  end;

  procedure Mark(Start,Index: Integer);
  begin
    FreeMap[Start-XDMap+Index div 8]:=FreeMap[Start-XDMap+Index div 8] and not (1 shl (Index and 7))
  end;

  function Own(Block,Owner: Integer): Boolean;
  begin
    if (Block<FirstData) or (Block>=Blocks) then begin
      Issue('inode ',Owner,' has an invalid block reference');
      Exit(False)
    end;
    if not FreeBit(XDMap,Block) then begin
      Issue('block ',Block,' has multiple references');
      Exit(False)
    end;
    Mark(XDMap,Block);
    Result:=True
  end;

  procedure ScanDirectory(Block,Size: Integer);
  var I,Id,Kind: Integer;
  begin
    ReadPage(Block,Page);
    for I:=0 to Size div 64-1 do begin
      Id:=Page[I*16+12]; Kind:=Page[I*16+13];
      if (Kind and 1<>0) or (Kind and 6=0) then Continue;
      if (Id<0) or (Id>=Inodes) then Issue('block ',Block,' has a bad directory entry')
      else if FreeBit(NodeMap,Id) then Issue('inode ',Id,' referenced but empty')
    end
  end;

  procedure ScanNode(Index,Slot: Integer);
  var Count,Offset,Length,Mode,Ref,I,N: Integer;
  begin
    Mode:=Table[Slot+8];
    Length:=Table[Slot+10];
    if (Length<0) or (Length>copyMaxBytes) or
       ((Mode and DirectoryMode<>0) and (Length and 63<>0)) then begin
      Issue('inode ',Index,' invalid size'); Exit
    end;
    Count:=(Length+XDPage-1) div XDPage;
    if (Mode and IndirectMode=0) and (Count>8) then begin
      Issue('inode ',Index,' indirect page expected'); Exit
    end;
    for I:=0 to Count-1 do begin
      Offset:=I and 1023;
      if Mode and IndirectMode<>0 then begin
        if Offset=0 then begin
          Ref:=Table[Slot+I div 1024];
          if not Own(Ref,Index) then Exit;
          ReadPage(Ref,Indirect)
        end;
        Ref:=Indirect[Offset]
      end else Ref:=Table[Slot+I];
      if not Own(Ref,Index) then Exit;
      if Mode and DirectoryMode<>0 then begin
        N:=Length-I*XDPage;
        if N>XDPage then N:=XDPage;
        ScanDirectory(Ref,N)
      end
    end
  end;

  procedure Walk;
  var I,Off: Integer;
  begin
    for I:=0 to SizeOf(FreeMap)-1 do FreeMap[I]:=255;
    for I:=0 to FirstData-1 do Mark(XDMap,I);
    { First count live nodes, independent of bitmap errors and directory order. }
    for I:=0 to Inodes-1 do begin
      if I and 63=0 then ReadPage(FirstInode+I div 64,Table);
      Off:=(I and 63)*16;
      if Table[Off+9]>0 then Mark(NodeMap,I)
      else if (I<3) or (Table[Off+9]<0) then Issue('inode ',I,' invalid links');
      if (I=0) and (Table[Off+8] and DirectoryMode=0) then Issue('inode ',0,' is not a directory')
    end;
    for I:=0 to Inodes-1 do begin
      if I and 63=0 then ReadPage(FirstInode+I div 64,Table);
      if not FreeBit(NodeMap,I) then ScanNode(I,(I and 63)*16)
    end
  end;

  procedure CompareMap(Start,Count: Integer; Kind: PAnsiChar);
  var I,Off,Previous,Mask: Integer;
      IsFree: Boolean;
  begin
    Previous:=-1;
    for I:=0 to Count-1 do begin
      Off:=Start+I div 8;
      if Off div XDPage<>Previous then begin
        Previous:=Off div XDPage; ReadPage(Previous,Page)
      end;
      Mask:=1 shl (I and 7);
      IsFree:=PByte(@Page)[Off and (XDPage-1)] and Mask<>0;
      if IsFree then begin
        if Start=XDMap then Inc(FreeBlocks) else Inc(FreeNodes)
      end;
      if IsFree=FreeBit(Start,I) then Continue;
      Inc(Changes);
      Message(Kind); Decimal(I);
      if IsFree then Message(' wrongly reported free, must be busy'#10)
      else Message(' wrongly reported used, must be free'#10)
    end
  end;

  { BAD.BLOCKS is inode 2. Existing bad sectors are counted, but deliberately
    skipped. Any other sector read failure aborts via ReadPage before a
    success report. A mounted image cannot discover new physical sectors. }
  procedure VerifyBlocks;
  var I,Failed,Offset,Count,Ref: Integer;
  begin
    ReadPage(FirstInode,Table);
    if (Table[42]<0) or (Table[42]>Blocks*XDPage) or (Table[42] and (XDPage-1)<>0) then
      Check(copyBadFS,@DiskPath);
    Count:=Table[42] div XDPage;
    if (Count>8) and (Table[40] and IndirectMode=0) then Check(copyBadFS,@DiskPath);
    for I:=0 to MaxBlocks div 8-1 do FreeMap[I]:=255;
    Failed:=0;
    for I:=0 to Count-1 do begin
      Offset:=I and 1023;
      if Table[40] and IndirectMode<>0 then begin
        if Offset=0 then begin
          Ref:=Table[32+I div 1024];
          if (Ref<FirstData) or (Ref>=Blocks) then Check(copyBadFS,@DiskPath);
          ReadPage(Ref,Indirect)
        end;
        Ref:=Indirect[Offset]
      end else Ref:=Table[32+I];
      if (Ref<FirstData) or (Ref>=Blocks) or not FreeBit(XDMap,Ref) then Check(copyBadFS,@DiskPath);
      Mark(XDMap,Ref);
      Inc(Failed)
    end;
    for I:=0 to Blocks-1 do if FreeBit(XDMap,I) then ReadPage(I,Page);
    Number(Blocks); Print(' tested,    '); Number(Failed); Print('/0     bad/busy'#10)
  end;

  procedure ReplaceMaps;
  var Part,Pos,EndMap,Last,Len,I: Integer;
  begin
    Part:=Ord(Device);
    if not Device then Service(cmBeginReplace,@DiskPath,Bytes);
    EndMap:=NodeMap+(Inodes+7) div 8;
    for Pos:=0 to (Bytes+XDPage-1) div XDPage-1 do begin
      if Device and ((Pos=0) or (Pos>=FirstInode)) then Continue;
      ReadPage(Pos,Page);
      Len:=Bytes-Pos*XDPage;
      if Len>XDPage then Len:=XDPage;
      Last:=Pos*XDPage+Len;
      if Last>EndMap then Last:=EndMap;
      I:=Pos*XDPage;
      if I<XDMap then I:=XDMap;
      while I<Last do begin
        if ((I<NodeMap) and (I<XDMap+(Blocks+7) div 8)) or (I>=NodeMap) then
          PByte(@Page)[I and (XDPage-1)]:=FreeMap[I-XDMap];
        Inc(I)
      end;
      Req.Data:=@Page; Req.Count:=Len; Req.Offset:=Pos*XDPage; Service(cmWrite,nil,Part)
    end;
    if Device then begin Service(cmWriteDevice); Service(cmVerify,nil,1) end
    else Service(cmCommitReplace)
  end;

begin
  if Flag('h') or (tskArgs.WordCount=0) then begin
    {$ifdef FSDB}
    Print('  "fsdb" File System DeBug  v0.100 (c)1991,1992 KRONOS'#10+
          'usage:'#10'  fsdb    [+W] disk  - check allocation maps and repair them with +W'#10+
          '  fsdb -v     disk  - read free blocks and count recorded bad blocks'#10+
          '  fsdb -m     disk  - summarize block and inode maps'#10+
          '                           Hady. February 8, 92.'#10);
    {$else}
    Print('  "fschk"  file system check utility programm (c) KRONOS'#10+
          'usage:'#10'  fschk  drv_name [ reports_file ] [+W] [-h]'#10+
          'samples:'#10'  "fschk /dev/dk0   " -- check file system at "/dev/dk0"'#10+
          '  "fschk /dev/dk0 +W" -- check & correct "/dev/dk0"'#10+
          '  "fschk /dev/dk0 /lost/errors" -- check "/dev/dk0";'#10+
          '                  writing reports to "/lost/errors"'#10+
          '                                      Hady Nov 23 90.'#10);
    {$endif}
    Exit
  end;
  Verify:=Flag('v');
  SaveReport:=tskArgs.WordCount=2;
  if tskArgs.WordCount>2 then Error('invalid report path');
  if SaveReport and Stat(WordAt(1)) then Error('report already exists');
  OpenDisk(WordAt(0),tskArgs.HasFlag('+','W'));
  Geometry;
  Errors:=0; Changes:=0; Used:=0; FreeBlocks:=0; FreeNodes:=0;
  Print('Device "'); Print(@DiskPath); Print('": blocks '); Number(Blocks); Print(', files '); Number(Inodes); Print(#10);
  if Verify then begin
    VerifyBlocks
  end else begin
    Walk;
    CompareMap(XDMap,Blocks,'block ');
    CompareMap(NodeMap,Inodes,'inode ');
    if Flag('m') then begin
      Print('free blocks: '); Number(FreeBlocks); Print(', free inodes: '); Number(FreeNodes); Print(#10);
      Print('inode table: '); Number(FirstInode); Print(', first data: '); Number(FirstData); Print(#10)
    end;
    if (Errors<>0) and Correction then Error('unsafe to repair maps');
    if Correction and (Changes<>0) then begin
      ReplaceMaps;
      Number(Changes); Print(' corrected'#10)
    end
  end;
  Service(cmClose);
  if SaveReport then begin
    Service(cmCanCreate,WordAt(1)); Service(cmResize,nil,Used);
    WriteBytes(@Report,Used,0); Service(cmCreate)
  end
end;

begin
  Run
end.
