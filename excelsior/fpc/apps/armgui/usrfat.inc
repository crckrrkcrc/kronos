{$mode objfpc}{$H+}{$B-}{$J-}
{$define MEDIA_WRITE}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO
     {$ifdef FAT_BROWSER}, ExArmClock, osKernel{$endif};

procedure Run;
{$I usrtextio.inc}
{$I usrmedia.inc}
const
  EOC=$FFFF;
  MaxCluster=65525;
type
  TEntry=array[0..31] of Byte;
  TShortName=array[0..12] of AnsiChar;
  TDirItem=record
    Name: TShortName;
    Offset,First,Size,Attr: Integer;
    LongName: Boolean
  end;
  TAction=(Extract,Overwrite,AddFile,MakeDir,Remove);
var
  Boot:TBlock;
  Table:array[0..131071] of Byte;
  Reverse:array[0..MaxCluster] of Word;
  Chain:array[0..MaxCluster] of Word;
  Visited:array[0..8191] of Byte;
  Cache,Input:TChunk;
  FATPos,FATBytes,Root,RootCount,DataStart,ClusterShift,ClusterSize,Last,Mask,CacheAt: Integer;
  ChainLen,TransferSize,Parent,FreeSlot,LastDir,Extension: Integer;
  Target:TDirItem;
  Slot:TEntry;
  Local,Path:TName;
  Action:TAction;
  FAT12,Found,HaveLongName:Boolean;

  procedure FailDOS(Code: Integer);
  begin
    Print('MSDOS error '); Number(Code); Error('')
  end;

  procedure BadDisk;
  begin
    FailDOS(copyBadFS)
  end;

  procedure Mount;
  var I,N,Sectors,PerCluster,Count,Pos: Integer;
  begin
    ReadImage(0,512,@Boot);
    PerCluster:=Boot[13];
    Sectors:=GetWord(@Boot[19]);
    if Sectors=0 then begin
      if GetWord(@Boot[34])>1 then BadDisk;
      Sectors:=GetWord(@Boot[32])+GetWord(@Boot[34])*65536
    end;
    FATPos:=GetWord(@Boot[14])*512;
    FATBytes:=GetWord(@Boot[22])*512;
    RootCount:=GetWord(@Boot[17]);
    if (GetWord(@Boot[11])<>512) or (PerCluster=0) or
       (PerCluster and (PerCluster-1)<>0) or (Boot[16]<>2) or (RootCount=0) or
       (RootCount and 15<>0) or (FATPos=0) or (FATBytes=0) or
       (FATBytes>Length(Table)) or (Sectors>ImageSize shr 9) then BadDisk;
    Root:=FATPos+2*FATBytes;
    DataStart:=Root+RootCount*32;
    ClusterShift:=9;
    while PerCluster>1 do begin Inc(ClusterShift); PerCluster:=PerCluster shr 1 end;
    ClusterSize:=1 shl ClusterShift;
    if Sectors*512<=DataStart then BadDisk;
    Count:=(Sectors*512-DataStart) shr ClusterShift;
    Last:=Count+1;
    FAT12:=Count<4085;
    if FAT12 then begin Mask:=$FFF; N:=Last+Last div 2+2 end
    else begin Mask:=$FFFF; N:=Last*2+2 end;
    if (Last>MaxCluster) or (N>FATBytes) then BadDisk;
    ReadImage(FATPos,FATBytes,@Table);
    if Writable then begin
      Pos:=0;
      while Pos<FATBytes do begin
        N:=FATBytes-Pos;
        if N>copyChunk then N:=copyChunk;
        ReadImage(FATPos+FATBytes+Pos,N,@Cache);
        for I:=0 to N-1 do if Cache[I]<>Table[Pos+I] then BadDisk;
        Inc(Pos,N)
      end
    end;
    CacheAt:=-1
  end;

  function FAT(C: Integer): Integer;
  begin
    if (C<2) or (C>Last) then BadDisk;
    if FAT12 then begin
      Result:=GetWord(@Table[C+C div 2]);
      if Odd(C) then Result:=Result shr 4 else Result:=Result and $FFF
    end else Result:=GetWord(@Table[C*2])
  end;

  procedure Link(C,Next: Integer);
  var P:PByte;
  begin
    if (C<2) or (C>Last) then BadDisk;
    if FAT12 then begin
      P:=@Table[C+C div 2];
      if Odd(C) then PutWord(P,(GetWord(P) and 15) or (Next shl 4))
      else PutWord(P,(GetWord(P) and $F000) or (Next and $FFF))
    end else PutWord(@Table[2*C],Next)
  end;

  function Cluster(C: Integer): Integer;
  begin
    if (C<2) or (C>Last) then BadDisk;
    Result:=DataStart+((C-2) shl ClusterShift)
  end;

  procedure UseCluster(C: Integer);
  var B: Byte;
  begin
    if (C<2) or (C>Last) or (C>=Mask-15) then BadDisk;
    B:=1 shl (C and 7);
    if (Visited[C shr 3] and B)<>0 then BadDisk;
    Visited[C shr 3]:=Visited[C shr 3] or B
  end;

  procedure StartWalk;
  var I: Integer;
  begin
    for I:=0 to High(Visited) do Visited[I]:=0
  end;

  procedure BuildChain(C,Size: Integer; Directory: Boolean);
  begin
    StartWalk;
    ChainLen:=0;
    if (Size=0) and not Directory then begin
      if C<>0 then BadDisk;
      Exit
    end;
    repeat
      UseCluster(C);
      Chain[ChainLen]:=C; Inc(ChainLen);
      C:=FAT(C)
    until C>=Mask-7;
    if not Directory and (ChainLen<>(Size+ClusterSize-1) shr ClusterShift) then BadDisk
  end;

  function Allocate: Integer;
  begin
    Result:=2;
    while (Result<=Last) and (Result<Mask-15) and (FAT(Result)<>0) do Inc(Result);
    if (Result>Last) or (Result>=Mask-15) then FailDOS(copyNoSpace);
    Link(Result,EOC)
  end;

  procedure Reserve(Size: Integer);
  var C,Search: Integer;
  begin
    ChainLen:=0;
    Search:=2;
    while Size>0 do begin
      while (Search<=Last) and (Search<Mask-15) and (FAT(Search)<>0) do Inc(Search);
      if (Search>Last) or (Search>=Mask-15) then FailDOS(copyNoSpace);
      C:=Search; Inc(Search);
      if ChainLen>0 then Link(Chain[ChainLen-1],C);
      Chain[ChainLen]:=C; Inc(ChainLen);
      Link(C,EOC);
      Dec(Size,ClusterSize)
    end
  end;

  procedure Fetch(Addr: Integer; var E: TEntry);
  var I,N: Integer;
  begin
    if (Addr<0) or (Addr>ImageSize-32) or ((Addr and 31)<>0) then BadDisk;
    if (Addr<CacheAt) or (CacheAt<0) or (Addr>=CacheAt+copyChunk) then begin
      CacheAt:=Addr and not (copyChunk-1);
      N:=ImageSize-CacheAt;
      if N>copyChunk then N:=copyChunk;
      ReadImage(CacheAt,N,@Cache)
    end;
    for I:=0 to 31 do E[I]:=Cache[Addr-CacheAt+I]
  end;

  procedure Decode(var Item:TDirItem; const E:TEntry; Pos:Integer);
  var I,J: Integer;
      C: AnsiChar;
      ExtensionStarted: Boolean;
  begin
    J:=0; ExtensionStarted:=False;
    for I:=0 to 10 do begin
      C:=Chr(E[I]);
      if C=' ' then Continue;
      if I>=8 then begin
        if J=0 then BadDisk;
        if not ExtensionStarted then begin
          ExtensionStarted:=True;
          Item.Name[J]:='.'; Inc(J)
        end
      end;
      if (C<' ') or (C in ['/','\',':','*','?']) then BadDisk;
      Item.Name[J]:=C; Inc(J);
      Item.Name[J]:=#0
    end;
    if J=0 then BadDisk;
    Item.Attr:=E[11];
    Item.Offset:=Pos;
    Item.LongName:=HaveLongName;
    Item.First:=GetWord(@E[26]);
    if (E[31]>2) or (GetWord(@E[20])<>0) then BadDisk;
    Item.Size:=GetWord(@E[28])+(GetWord(@E[30]) shl 16);
    if Item.Size>ImageSize then BadDisk
  end;

  function NextPart(var P:PAnsiChar; out Name:TShortName):Boolean;
  var J,Dot:Integer;
      C:AnsiChar;
  begin
    J:=0; Dot:=-1;
    while not (P^ in [#0,'/']) do begin
      C:=P^; Inc(P);
      if C in ['a'..'z'] then Dec(C,32);
      if C='.' then begin
        if (J=0) or (Dot>=0) then FailDOS(copyBadName);
        Dot:=J
      end else if not (C in ['A'..'Z','0'..'9','-','_']) or
                  ((Dot<0) and (J>=8)) or ((Dot>=0) and (J-Dot>3)) then FailDOS(copyBadName);
      Name[J]:=C; Inc(J)
    end;
    if (J=0) or (Dot=J-1) then FailDOS(copyBadName);
    Name[J]:=#0; Result:=P^=#0;
    if not Result then Inc(P)
  end;

  procedure Encode(var E:TEntry; Name:PAnsiChar);
  var I:Integer;
  begin
    for I:=0 to 31 do E[I]:=0;
    for I:=0 to 10 do E[I]:=32;
    I:=0;
    while Name^<>#0 do begin
      if Name^='.' then I:=8 else begin
        if I>10 then FailDOS(copyBadName);
        E[I]:=Ord(Name^); Inc(I)
      end;
      Inc(Name)
    end
  end;

  {$ifdef FAT_BROWSER}
  {$I usrfatpanel.inc}
  {$endif}

  procedure Scan(Dir: Integer; Name:PAnsiChar);
  var C,EntryCount,I,At: Integer;
      Item:TDirItem;
      E:TEntry;
  begin
    Found:=False; FreeSlot:=-1; LastDir:=0; HaveLongName:=False;
    StartWalk; C:=Dir;
    repeat
      if C=0 then begin At:=Root; EntryCount:=RootCount end
      else begin
        UseCluster(C);
        At:=Cluster(C); EntryCount:=ClusterSize shr 5; LastDir:=C
      end;
      for I:=0 to EntryCount-1 do begin
        Fetch(At,E);
        if (E[0]=0) or (E[0]=$E5) then begin
          if (FreeSlot<0) and not HaveLongName then FreeSlot:=At;
          if E[0]=0 then Exit
        end else if (E[11] and 8)=0 then begin
          Decode(Item,E,At);
          if Name=nil then begin
            {$ifdef FAT_BROWSER}Collect(Item,E);{$endif}
          end else if Equal(@Item.Name,Name) then begin
            Found:=True; Target:=Item; Slot:=E; Exit
          end
        end;
        HaveLongName:=(E[0]<>$E5) and (E[11]=$0F);
        Inc(At,32)
      end;
      if C=0 then Exit;
      C:=FAT(C)
    until C>=Mask-7
  end;

  procedure FindPath(P:PAnsiChar);
  var Name:TShortName;
      Done:Boolean;
  begin
    Parent:=0;
    repeat
      Done:=NextPart(P,Name);
      Scan(Parent,@Name);
      if Done then Break;
      if not Found then FailDOS(copyMissing);
      if (Target.Attr and 16)=0 then FailDOS(copyNotDir);
      Parent:=Target.First;
      if Parent<2 then BadDisk
    until False;
    if Action in [AddFile,MakeDir] then begin
      if Found then FailDOS(copyDuplicate);
      if FreeSlot<0 then begin
        if LastDir=0 then FailDOS(copyNoSpace);
        Extension:=Allocate;
        Link(LastDir,Extension);
        FreeSlot:=Cluster(Extension)
      end;
      Encode(Slot,@Name);
      Target.Offset:=FreeSlot;
      Target.First:=0;
      Target.Size:=0;
      Target.Attr:=0
    end else if not Found then FailDOS(copyMissing)
  end;

  procedure CheckEmpty;
  var I,J:Integer;
      E:TEntry;
  begin
    for I:=0 to ChainLen-1 do begin
      for J:=0 to (ClusterSize shr 5)-1 do begin
        Fetch(Cluster(Chain[I])+J*32,E);
        if E[0]=0 then Exit;
        if (E[0]<>$E5) and not ((E[0]=46) and ((E[1]=32) or ((E[1]=46) and (E[2]=32)))) then FailDOS(130)
      end
    end
  end;

  procedure EditPage(var Page:TChunk; Pos,N:Integer);
  var I,J,C,A,B,Start,Stop,Base,SourcePos: Integer;

    procedure Overlay(Start,Length:Integer; Data:PByte);
    var L,H,K:Integer;
    begin
      L:=Start; if L<Pos then L:=Pos;
      H:=Start+Length; if H>Pos+N then H:=Pos+N;
      for K:=L to H-1 do Page[K-Pos]:=Data[K-Start]
    end;

  begin
    Overlay(FATPos,FATBytes,@Table);
    Overlay(FATPos+FATBytes,FATBytes,@Table);
    if Extension<>0 then begin
      A:=Cluster(Extension);
      for I:=0 to N-1 do if (Pos+I>=A) and (Pos+I<A+ClusterSize) then Page[I]:=0
    end;
    Overlay(Target.Offset,32,@Slot);
    if Action=MakeDir then begin
      A:=Cluster(Target.First);
      for I:=0 to N-1 do if (Pos+I>=A) and (Pos+I<A+ClusterSize) then begin
        J:=Pos+I-A;
        if (J=0) or (J=32) or (J=33) then Page[I]:=46
        else if ((J and 31)<11) and (J<64) then Page[I]:=32
        else if (J=11) or (J=43) then Page[I]:=16
        else if J=26 then Page[I]:=Byte(Target.First)
        else if J=27 then Page[I]:=Byte(Target.First shr 8)
        else if J=58 then Page[I]:=Byte(Parent)
        else if J=59 then Page[I]:=Byte(Parent shr 8)
        else Page[I]:=0
      end
    end;
    if not (Action in [AddFile,Overwrite]) then Exit;
    Start:=Pos; if Start<DataStart then Start:=DataStart;
    Stop:=Pos+N;
    while Start<Stop do begin
      C:=((Start-DataStart) shr ClusterShift)+2;
      if C>Last then Break;
      Base:=Cluster(C);
      B:=Base+ClusterSize; if B>Stop then B:=Stop;
      if Visited[C shr 3] and (1 shl (C and 7))<>0 then begin
        I:=Reverse[C];
        SourcePos:=(I shl ClusterShift)+(Start-Base);
        A:=B-Start;
        if A>TransferSize-SourcePos then A:=TransferSize-SourcePos;
        if A>0 then begin
          ReadBytes(@Local,SourcePos,@Input,A);
          for J:=0 to A-1 do Page[Start-Pos+J]:=Input[J]
        end;
        if Action=AddFile then begin
          if A<0 then A:=0;
          for J:=Start+A to B-1 do Page[J-Pos]:=0
        end
      end;
      Start:=B
    end
  end;

  procedure Transfer;
  var I,J,N,Pos,C:Integer;
  begin
    if (Action<>Extract) and ((Target.Attr and 5<>0) or Target.LongName) then FailDOS(145);
    if (Action<>Remove) and (Target.Attr and 16<>0) then FailDOS(160);
    case Action of
      Remove: begin
        BuildChain(Target.First,Target.Size,Target.Attr and 16<>0);
        if Target.Attr and 16<>0 then CheckEmpty;
        for I:=0 to ChainLen-1 do Link(Chain[I],0);
        Slot[0]:=$E5
      end;
      MakeDir: begin
        Target.First:=Allocate;
        Slot[11]:=16; PutWord(@Slot[26],Target.First)
      end;
      Extract: begin
        BuildChain(Target.First,Target.Size,False);
        TransferSize:=Target.Size;
        if TransferSize>16*1024*1024 then FailDOS(copyTooLarge);
        Service(cmCanCreate,@Local);
        Service(cmResize,nil,TransferSize);
        Pos:=0;
        while Pos<TransferSize do begin
          N:=TransferSize-Pos;
          if N>ClusterSize then N:=ClusterSize;
          J:=Cluster(Chain[Pos shr ClusterShift]);
          while N>0 do begin
            I:=N; if I>copyChunk then I:=copyChunk;
            ReadImage(J,I,@Input); WriteBytes(@Input,I,Pos);
            Inc(Pos,I); Inc(J,I); Dec(N,I)
          end
        end;
        Service(cmCreate)
      end;
      AddFile,Overwrite: begin
        if not Stat(@Local) then Check(copyMissing,@Local);
        TransferSize:=Req.Size;
        if Req.Directory or Req.Special or (Cardinal(TransferSize)>Cardinal(ImageSize)) then FailDOS(copyBadParam);
        if Action=Overwrite then begin
          if TransferSize<>Target.Size then FailDOS(copyBadParam);
          BuildChain(Target.First,Target.Size,False)
        end else begin
          Reserve(TransferSize);
          if ChainLen<>0 then PutWord(@Slot[26],Chain[0]);
          Slot[11]:=32;
          PutWord(@Slot[28],TransferSize); PutWord(@Slot[30],TransferSize shr 16)
        end;
        { Invert the cluster list for sequential writes of a fragmented file. }
        StartWalk;
        for I:=0 to ChainLen-1 do begin
          C:=Chain[I]; UseCluster(C);
          Reverse[C]:=I
        end
      end
    end;
    if Action<>Extract then begin
      CommitImage; CacheAt:=-1;
      {$ifdef FAT_BROWSER}
      if VirtualDisk then Service(cmPrepare,@ImagePath);
      {$endif}
    end;
    if Action in [MakeDir,Remove] then Print('MSDOS OK'#10)
    else begin Print('MSDOS '); Number(TransferSize); Print(' bytes'#10) end
  end;

  procedure Command;
  var I,Flags:Integer;
      Default:PAnsiChar;
      N:Integer;
  begin
    Action:=Extract; Flags:=0;
    if Flag('m') then begin Action:=MakeDir; Inc(Flags) end;
    if Flag('d') then begin Action:=Remove; Inc(Flags) end;
    if Flag('c') then begin Action:=AddFile; Inc(Flags) end;
    if Flag('w') then begin Action:=Overwrite; Inc(Flags) end;
    I:=0;
    if tskArgs.ArgumentValue('image',Default,N) then Default:='/dev/fd0'
    else begin
      Default:=WordAt(0); Inc(I)
    end;
    if Flag('h') or (Flags>1) or (tskArgs.WordCount<>I+1+Ord(not (Action in [MakeDir,Remove]))) then begin
      Print('usage: msdos.137.pas [-w|-c] device path localfile OR [-m|-d] device path'#10+
            '       image=file can replace device'#10);
      Exit
    end;
    if not OpenImage(Default,Action<>Extract) then Error('no such device');
    Extension:=0;
    Mount;
    FindPath(WordAt(I));
    if not (Action in [MakeDir,Remove]) then Save(Local,WordAt(I+1));
    Transfer
  end;

{$ifdef FAT_BROWSER}
{$I usrfatbrowse.inc}
{$endif}
begin
  {$ifdef FAT_BROWSER}
  Browse
  {$else}
  Command
  {$endif}
end;

begin
  Run
end.
