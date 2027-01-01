procedure Run;
const
  {$ifdef PKR}Compressed=True;{$else}Compressed=False;{$endif}
  PkrMagic=$574C6B70;
  {$ifdef PKR}
  Extension='.pkr';
  {$else}
  Extension='.kar';
  {$endif}
{$I usrtextio.inc}
type
  TBlock=array[0..4095] of Byte;
  TMember=record
    Name: array[0..255] of AnsiChar;
    Size,Offset,When,Attributes: Integer;
    Folder: Boolean
  end;
var
  Directory: array[0..98303] of Byte;
  Input,Output: TBlock;
  Archive,Scratch: TName;
  ReadPath: PAnsiChar;
  Size,IndexSize,ScanPos,Groups,Total,EntryNo,GroupFiles,DataEnd,Position,
    Consumed,Remains,InPos,InCount,Buffered,Alignment: Integer;
  List,Query: Boolean;

  procedure Bad;
  begin
    StdIO.Fail('bad archive: ',@Archive)
  end;

  procedure Seek(Pos: Integer);
  var Status: Integer;
  begin
    if (Pos<0) or (Pos>copyMaxBytes) then Bad;
    if Buffered>0 then begin
      if BIO.FileOp(lgWrite,Buffered,@Output)<>Buffered then Error('archive write error');
      Buffered:=0
    end;
    Status:=BIO.FileOp(lgSeek,Pos,nil);
    Check(Status,@Archive);
    Position:=Pos
  end;

  procedure Emit(B: Byte);
  begin
    if Position>=copyMaxBytes then Error('archive is too large');
    if Buffered=SizeOf(Output) then Seek(Position);
    Output[Buffered]:=B; Inc(Buffered); Inc(Position)
  end;

  procedure DWord(V: Cardinal);
  begin
    Emit(Byte(V)); Emit(Byte(V shr 8)); Emit(Byte(V shr 16)); Emit(Byte(V shr 24))
  end;

  procedure Mark(At: Integer; V: Cardinal);
  begin
    if (At<0) or (At>Length(Directory)-4) then Bad;
    Directory[At]:=Byte(V); Directory[At+1]:=Byte(V shr 8);
    Directory[At+2]:=Byte(V shr 16); Directory[At+3]:=Byte(V shr 24)
  end;

  procedure Add(V: Cardinal);
  begin
    Mark(IndexSize,V); Inc(IndexSize,4)
  end;

  procedure ResetInput(Path: PAnsiChar; Offset,N: Integer);
  begin
    ReadPath:=Path; Consumed:=0; Remains:=N;
    InPos:=Offset; InCount:=0
  end;

  function GetByte: Integer;
  begin
    if Remains<=0 then Bad;
    if ReadPath=nil then Result:=Directory[Consumed]
    else begin
      if InCount=0 then begin
        InCount:=Remains;
        if InCount>Length(Input) then InCount:=Length(Input);
        ReadBytes(ReadPath,InPos,@Input,InCount);
        Inc(InPos,InCount)
      end;
      Result:=Input[Consumed and High(Input)];
      Dec(InCount)
    end;
    Inc(Consumed); Dec(Remains)
  end;

  function GetWord32: Cardinal;
  begin
    Result:=GetByte;
    Result:=Result or (Cardinal(GetByte) shl 8);
    Result:=Result or (Cardinal(GetByte) shl 16);
    Result:=Result or (Cardinal(GetByte) shl 24)
  end;

  function GetAt(At: Integer): Integer;
  begin
    if (At<0) or (At>IndexSize-4) then Bad;
    Result:=Integer(Cardinal(Directory[At]) or (Cardinal(Directory[At+1]) shl 8) or
      (Cardinal(Directory[At+2]) shl 16) or (Cardinal(Directory[At+3]) shl 24))
  end;

  function Get: Integer;
  begin
    Result:=GetAt(ScanPos); Inc(ScanPos,4)
  end;

  function Base(S: PAnsiChar): PAnsiChar;
  begin
    Result:=S;
    while S^<>#0 do begin
      if S^='/' then Result:=S+1;
      Inc(S)
    end
  end;

  function Safe(S: PAnsiChar): Boolean;
  var Tail: PAnsiChar;
  begin
    if S^=#0 then Exit(False);
    if S^='/' then Inc(S);
    repeat
      Tail:=S;
      while not (S^ in [#0,'/']) do begin
        if (S^<#32) or (S^ in ['\',':']) then Exit(False);
        Inc(S)
      end;
      if (S=Tail) or ((S-Tail=2) and (Tail[0]='.') and (Tail[1]='.')) or
         (S-Tail>31) then Exit(False);
      if S^=#0 then Exit(True);
      Inc(S)
    until False
  end;

  procedure NameIn(S: PAnsiChar; Terminated: Boolean);
  var I,N: Integer;
  begin
    N:=Span(S)+Ord(Terminated);
    if (N>255) or (N=0) or (IndexSize>=Length(Directory)-N) then Error('archive directory too large');
    Directory[IndexSize]:=N; Inc(IndexSize);
    for I:=0 to N-1 do begin Directory[IndexSize]:=Ord(S[I]); Inc(IndexSize) end
  end;

  procedure NameOut(var E: TMember; Terminated: Boolean);
  var N,I: Integer;
  begin
    if ScanPos>=IndexSize then Bad;
    N:=Directory[ScanPos]; Inc(ScanPos);
    if (N<=Ord(Terminated)) or (N>IndexSize-ScanPos) then Bad;
    if Terminated and (Directory[ScanPos+N-1]<>0) then Bad;
    for I:=0 to N-1-Ord(Terminated) do begin
      if Directory[ScanPos+I]=0 then Bad;
      E.Name[I]:=Chr(Directory[ScanPos+I])
    end;
    E.Name[N-Ord(Terminated)]:=#0; Inc(ScanPos,N);
    if not Safe(@E.Name) then Bad
  end;

  procedure Blank(N: Integer);
  begin
    while N>0 do begin Print(' '); Dec(N) end
  end;

  procedure Amount(N: Integer; Width: Integer=10; Pad: Integer=3);
  var D,V,P: Integer;
  begin
    if N<0 then Bad;
    D:=1; V:=N;
    while V>=10 do begin Inc(D); V:=KronosDivide(V,10,kdDiv) end;
    if D<Pad then D:=Pad;
    Blank(Width-D-KronosDivide(D-1,3,kdDiv));
    P:=1;
    while P<=KronosDivide(N,10,kdDiv) do P:=P*10;
    while D>0 do begin
      if P>0 then begin StdIO.WriteNumber(KronosDivide(N,P,kdDiv)); N:=KronosDivide(N,P,kdMod); P:=KronosDivide(P,10,kdDiv) end
      else Print('0');
      Dec(D);
      if (D>0) and (KronosDivide(D,3,kdMod)=0) then Print(',')
    end
  end;

  procedure Stamp(Value: Integer);
  var D: TArmDate;
    procedure Two(V: Integer);
    begin
      if V<10 then Print('0'); StdIO.WriteNumber(V)
    end;
  begin
    osKernel.ClockOp(clkUnpack,Value,@D);
    Two(D.Day); Print('/'); Two(D.Month); Print('/'); Two(KronosDivide(D.Year,100,kdMod));
    Print('  '); Two(D.Hour); Print(':'); Two(D.Minute); Print('.'); Two(D.Second)
  end;

  function QueryFile(Name: PAnsiChar): Boolean;
  begin
    if not Query then Exit(True);
    Print(Name); Result:=Ask(' ?')
  end;

  procedure Absolute(var Dir: TName; Name: PAnsiChar);
  var Cwd: PAnsiChar; N: Integer;
  begin
    if Flag('r') or (Name[0]='/') then Save(Dir,Name)
    else begin
      if not tskEnv.GetEnv('CD',Cwd,N) then Cwd:='/';
      Join(Dir,Cwd,Name)
    end
  end;

  procedure GroupHeader(const Dir: TName; Count,Width,Mode,Pos: Integer);
  begin
    {$ifdef PKR}
    Add(PkrMagic); Add($FFFFFFFF); Add(Width); Add(1); Add(2);
    Add(0); Add(0); Add(Mode); Add(0); Add(0)
    {$else}
    Add(Mode); Add(Count)
    {$endif};
    Add(0); Add(0); Add(0); Add(0);
    NameIn(@Dir,{$ifdef KAR}True{$else}False{$endif})
  end;

  procedure FileEntry(Name: PAnsiChar; Mode: Integer);
  var K: Integer;
  begin
    {$ifdef PKR}
    Add(PkrMagic); Add(Position); Add(Req.Size); Add(Mode); Add(1);
    Add(0); Add(0); Add(0); Add(Req.Created); Add(Req.Modified)
    {$else}
    Add(Mode); Add(0); Add(Req.Modified); Add(Req.Size)
    {$endif};
    for K:=1 to 4 do Add(0);
    {$ifdef KAR}Add(0);{$endif}
    NameIn(Name,{$ifdef KAR}True{$else}False{$endif})
  end;

  {$ifdef PKR}
  {$I usrlzw.inc}
  {$endif}

  procedure RawCopy(Name: PAnsiChar; Offset,Count: Integer);
  var N: Integer;
  begin
    while Count>0 do begin
      N:=Count; if N>Length(Input) then N:=Length(Input);
      ReadBytes(Name,Offset,@Input,N);
      if BIO.FileOp(lgWrite,N,@Input)<>N then Error('archive: write failed');
      Inc(Position,N); Inc(Offset,N); Dec(Count,N)
    end
  end;

  function StreamAt(Pos: Integer): Integer;
  begin
    if (Pos<0) or (Pos>IndexSize) then Bad;
    Result:=Pos
  end;

  procedure StartOutput;
  begin
    Check(BIO.FileOp(lgCreate,0,PAnsiChar('')),@Archive);
    Position:=0; Buffered:=0
  end;

  procedure FinishOutput(Name: PAnsiChar);
  begin
    Seek(Position);
    Check(BIO.FileOp(lgSetSize,Position,nil),Name);
    Check(BIO.FileOp(lgPublish,0,Name),Name)
  end;

  procedure NextFile(var E: TMember);
  var K: Integer;
  begin
    {$ifdef PKR}
    if Get<>PkrMagic then Bad;
    E.Offset:=Get; E.Size:=Get;
    Get; E.Folder:=(Get and 2)<>0;
    Get; Get; E.Attributes:=Get; Get; E.When:=Get;
    for K:=0 to 3 do Get;
    NameOut(E,False)
    {$else}
    Get; E.Attributes:=Get; E.When:=Get; E.Size:=Get;
    for K:=0 to 3 do Get;
    E.Offset:=Get; E.Folder:=False;
    NameOut(E,True);
    if (Base(@E.Name)<>@E.Name[0]) or Equal(@E.Name,'.') then Bad
    {$endif};
    if (E.Size<0) or (E.Size>copyMaxBytes) then Bad
  end;

  procedure CreateDir(Path: PAnsiChar);
  var I: Integer; Part: TName;
  begin
    I:=0;
    while Path[I]<>#0 do begin
      while (Path[I]<>#0) and (Path[I]<>'/') do Inc(I);
      if Path[I]=#0 then Break;
      if (I=0) or ((I=1) and (Path[0]='.')) then begin Inc(I); Continue end;
      if I>High(Part) then Bad;
      if Path[I]<>#0 then begin
        Save(Part,Path); Part[I]:=#0;
        if not Stat(@Part) then Check(Service(cmMakeDir,@Part),@Part)
        else if not Req.Directory then Error('archive: destination is not a directory');
        Inc(I)
      end
    end
  end;

  procedure Restore(var E: TMember; Name: PAnsiChar);
  var Current: Boolean;
  begin
    if Flag('T') or (not Compressed and not Flag('d')) then CreateDir(Name);
    Current:=Stat(Name);
    if Current and (Req.Directory or Req.Special) then Error('archive: unsuitable destination');
    if Current and not Compressed and not Flag('t') and (Req.Modified>=E.When) then Exit;
    if not QueryFile(Name) then Exit;
    StartOutput;
    {$ifdef PKR}
    UnpackStream(E.Offset,DataEnd,E.Size,False);
    {$else}
    RawCopy(@Archive,E.Offset,E.Size);
    {$endif}
    if SameFile(@Archive,Name) then Bad;
    FinishOutput(Name);
    Print(Name); Print(' '); Amount(E.Size); Print(' '#10)
  end;

  procedure ReadDirectory(Apply: Boolean);
  var I,J,F,Width,MinOffset,Pos: Integer;
      Parent,FileEntry: TMember;
      Path: TName;
  begin
    ScanPos:=0;
    {$ifdef KAR}
    if (Get<>$616B5669) or (Get<>$020072) then Bad;
    ScanPos:=24; F:=Get; J:=Get; ScanPos:=48;
    Groups:=Get; Alignment:=Get;
    if (Groups<0) or (Groups>IndexSize div 24) or (Alignment<0) or (Alignment>4096) then Bad;
    if Apply then begin
      if List then Print('LIST "') else Print('RESTORE from "');
      Print(@Archive); Print('" #'); StdIO.WriteNumber(J);
      Print(' ('); Stamp(F); Print(')'#10)
    end;
    {$endif}
    I:=0; GroupFiles:=0; Width:=0; MinOffset:=DataEnd;
    while {$ifdef KAR}I<Groups{$else}ScanPos<IndexSize{$endif} do begin
      {$ifdef KAR}
      Get; GroupFiles:=Get;
      if (GroupFiles<=0) or (GroupFiles>IndexSize div 38) then Bad;
      ScanPos:=StreamAt(ScanPos+16); NameOut(Parent,True);
      if Apply and List then begin Print(@Parent.Name); Print('/'#10) end;
      {$endif}
      repeat
        NextFile(FileEntry);
        with FileEntry do begin
          {$ifdef PKR}
          if Folder then begin
            Width:=Size;
            if Width>4096 then Bad;
            if Apply and List then begin Print('       dir  '); Print(@Name); Print(#10) end;
            if Apply and not List and not Flag('T') then begin Print(@Name); Print('/'#10) end;
            Continue
          end;
          if (Offset<4) or (Offset>DataEnd-12) then Bad;
          if Flag('T') then Save(Path,@Name) else Save(Path,Base(@Name));
          {$else}
          if (Offset<52) or (Offset>DataEnd-Size) then Bad;
          if Offset<MinOffset then MinOffset:=Offset;
          if Flag('d') then Save(Path,@Name) else Join(Path,@Parent.Name,@Name);
          {$endif}
          { Stored names often start with "/.". Resolve them below the
            requested extraction directory, including names from other disks. }
          if Path[0]='/' then Save(Path,@Path[1]);
          if not Safe(@Path) or Equal(@Path,'.') or (Path[0]='/') then Bad;
          if not List and SameFile(@Archive,@Path) then Bad;
          if Apply then begin
            if List then begin
              {$ifdef KAR}
              Print('  '); Print(@Name); Blank(32-Span(@Name)); Print(' ');
              Amount(Size); Print('  '); Stamp(When); Print(#10)
              {$else}
              Amount(Size); Print('  '); Print(@Name); Print(#10)
              {$endif}
            end else Restore(FileEntry,@Path)
          end
        end;
        Dec(GroupFiles)
      until GroupFiles<=0;
      Inc(I)
    end;
    {$ifdef KAR}
    if ScanPos>MinOffset then Bad
    {$endif}
  end;

  procedure Extract;
  begin
    Check(Service(cmStat,@Archive),@Archive); Size:=Req.Size;
    DataEnd:=Size;
    if Size<4 then Bad;
    if not List and not Flag('q') and (Service(cmInteractive)=0) then
      Error('archive: use -q for unattended restore');
    {$ifdef PKR}
    ResetInput(@Archive,0,4); DataEnd:=GetWord32;
    if (DataEnd<4) or (DataEnd>Size-12) then Bad;
    Position:=0; Buffered:=0;
    UnpackStream(DataEnd,Size,Length(Directory),True);
    IndexSize:=Position;
    {$else}
    IndexSize:=Size; if IndexSize>Length(Directory) then IndexSize:=Length(Directory);
    ReadBytes(@Archive,0,@Directory,IndexSize);
    {$endif}
    ReadDirectory(False);
    ReadDirectory(True)
  end;

  function Rounded(N: Integer): Integer;
  var A: Cardinal;
  begin
    if Alignment<=1 then Exit(N);
    A:=KronosDivide(N+Alignment-1,Alignment,kdDiv);
    if A>Cardinal(KronosDivide(copyMaxBytes,Alignment,kdDiv)) then Error('archive too large');
    Result:=A*Cardinal(Alignment)
  end;

  procedure CreateArchive;
  var
    Dir,FileName,Item: TName;
    Start,Count,Width,Pos,EndOfDir,Code,ArgNo,Stamp,Created,Written,NameLen,
      K,MaxWidth,Offset,Padding,Mode,Bytes,At,PackPos: Integer;
    FromTime,ToTime: Integer;
    Selected,FirstInDir,Existing: Boolean;
    Body: TMember;

    procedure Gather(Pattern: PAnsiChar);
    begin
      Check(Service(cmStart,Pattern),Pattern);
      repeat
        Code:=Service(cmAdvance);
        if Code<>1 then Break;
        Absolute(Dir,Req.Source);
        FirstInDir:=True; Count:=0; MaxWidth:=0; Written:=0;
        Start:=IndexSize;
        while Service(cmNext)=1 do begin
          if Req.Mode and 13<>0 then Continue;
          Mode:=Req.Mode;
          Save(FileName,Req.Source); Save(Item,Req.Name);
          if Existing and SameFile(@FileName,@Archive) then Continue;
          Check(Service(cmStat,@FileName),@FileName);
          if (Req.Modified<FromTime) or (Req.Modified>ToTime) or Req.Directory or Req.Special then Continue;
          if (Span(@Item)>31) or (Span(@Dir)>254) then Error('archive name too long');
          {$ifdef KAR}
          if Req.Size>=8 then begin
            ReadBytes(@FileName,0,@Input,8);
            if (PCardinal(@Input)^=$616B5669) and (PCardinal(@Input[4])^=$020072) then Continue
          end;
          {$endif}
          if not QueryFile(@FileName) then Continue;
          if FirstInDir then begin
            FirstInDir:=False; Inc(Groups);
            GroupHeader(Dir,0,0,0,0);
            Print(@Dir); Print(#10)
          end;
          if Span(@Item)>MaxWidth then MaxWidth:=Span(@Item);
          Inc(Count); Inc(Total);
          {$ifdef PKR}
          Join(FileName,@Dir,@Item);
          Print(@FileName); Print(' '); Amount(Req.Size);
          FileEntry(@FileName,Mode);
          PackPos:=Position;
          PackStream(@FileName,Req.Size);
          Inc(Written,Position-PackPos);
          if Position-PackPos>=Req.Size then Print(' stored'#10)
          else begin Print(' '); StdIO.WriteNumber(KronosDivide((Position-PackPos)*100,Req.Size,kdDiv)); Print('%'#10) end
          {$else}
          Print('save  '); Print(@Item); Print(#10);
          FileEntry(@Item,Mode)
          {$endif}
        end;
        if Count>0 then begin
          {$ifdef KAR}
          Mark(Start+4,Count)
          {$else}
          Mark(Start+8,MaxWidth+Span(@Dir)+1);
          Print(@Dir); Print('/  T O T A L '); Amount(Written);
          Print(' bytes in '); StdIO.WriteNumber(Count); Print(' files'#10)
          {$endif}
        end
      until False;
      Check(Code,Pattern)
    end;

  begin
    Existing:=Stat(@Archive);
    if Existing then begin
      if Req.Directory or Req.Special then Bad;
      if Query then begin Print(@Archive); if not Ask(' Rewrite? ') then Exit end
      else if not Flag('q') then Error('archive exists, -q required')
    end;
    FromTime:=Limit('after',False); ToTime:=Limit('before',True);
    if FromTime>ToTime then Error('illegal time interval');
    StartOutput; Total:=0; IndexSize:=0; Groups:=0;
    {$ifdef KAR}
    if not tskArgs.ArgumentNumber('allign',Alignment) then Alignment:=0;
    if (Alignment<0) or (Alignment>4096) then Error('invalid allign');
    Print('SAVE to "'); Print(@Archive); Print('"'#10);
    Add($616B5669); Add($020072);
    for K:=0 to 3 do Add(0);
    Add(osKernel.ClockOp(clkTime,0,nil)); for K:=0 to 4 do Add(0);
    Add(0); Add(Alignment);
    Gather(WordAt(0));
    if Total=0 then begin Check(BIO.FileOp(lgClose,0,nil),@Archive); Exit end;
    Mark(48,Groups);
    Seek(Rounded(IndexSize));
    ScanPos:=56;
    for ArgNo:=1 to Groups do begin
      Get; Count:=Get; Inc(ScanPos,16); NameOut(Body,True);
      Save(Dir,@Body.Name);
      for K:=1 to Count do begin
        At:=ScanPos; NextFile(Body);
        Join(FileName,@Dir,@Body.Name);
        Mark(At+32,Position);
        RawCopy(@FileName,0,Body.Size);
        Seek(Rounded(Position))
      end
    end;
    Bytes:=Position;
    Seek(0); if BIO.FileOp(lgWrite,IndexSize,@Directory)<>IndexSize then Error('archive directory write failed');
    Seek(Bytes)
    {$else}
    DWord(0);
    for ArgNo:=1 to tskArgs.WordCount-1 do Gather(WordAt(ArgNo));
    if Total=0 then begin Check(BIO.FileOp(lgClose,0,nil),@Archive); Exit end;
    Bytes:=Position;
    Seek(0); DWord(Bytes); Seek(Bytes);
    PackStream(nil,IndexSize);
    Print(#10'Archive "'); Print(@Archive); Print('" '); Amount(Position);
    Print(' bytes in '); StdIO.WriteNumber(Total); Print(' files'#10)
    {$endif};
    FinishOutput(@Archive)
  end;

  function HasExt(Name,Ext: PAnsiChar): Boolean;
  begin
    Result:=(Span(Name)>=Span(Ext)) and Equal(Name+Span(Name)-Span(Ext),Ext)
  end;

  function IsKar: Boolean;
  var Magic: array[0..1] of Cardinal;
  begin
    if not Stat(@Archive) or (Req.Size<8) then Exit(False);
    ReadBytes(@Archive,0,@Magic,8);
    Result:=(Magic[0]=$616B5669) and (Magic[1]=$020072)
  end;

begin
  if (tskArgs.WordCount=0) or Flag('h') then begin
    {$ifdef PKR}
    Print('  "pkr"  packing & archiving utility program (c) KRONOS'#10+
      'usage:'#10'   pkr [-qr] archive pattern ... [after=time] [before=time]'#10+
      '   pkr [-qlT] archive'#10+
      '   -q   skip confirmation prompts'#10+
      '   -r   store relative paths and keep source files'#10+
      '   -l   list the archive without restoring files'#10+
      '   -T   restore the directory tree under the current directory'#10)
    {$else}
    Print('   "kar"  archives backup and restore utility program (c) KRONOS'#10+
      'usage:'#10'    kar [-qr] pattern [archive] [allign=N] [after=time] [before=time]'#10+
      '    kar [-qldt] archive'#10+
      '     -q skip confirmation prompts'#10+
      '     -r store relative paths and keep source files'#10+
      '     -l list the archive without restoring files'#10+
      '     -d restore files to the current directory'#10+
      '     -t restore even if the existing file is more recent'#10)
    {$endif};
    Exit
  end;
  Query:=not Flag('q') and (Service(cmInteractive)<>0) and (Service(cmIpr)=0);
  List:=Flag('l');
  Save(Archive,WordAt(0));
  {$ifdef PKR}
  if not HasExt(@Archive,Extension) then Append(Archive,Extension);
  if tskArgs.WordCount=1 then Extract else CreateArchive
  {$else}
  if (tskArgs.WordCount=1) and (HasExt(@Archive,Extension) or IsKar) then begin Extract; Exit end;
  Append(Archive,Extension);
  if (tskArgs.WordCount=1) and (List or IsKar) then begin Extract; Exit end;
  if tskArgs.WordCount>1 then Save(Archive,WordAt(1))
  else begin
    Save(Archive,Base(WordAt(0)));
    if (Archive[0]=#0) or (Archive[0] in ['*','?']) then Error('kar: destination name required')
  end;
  Append(Archive,Extension); CreateArchive
  {$endif}
end;

begin
  Run
end.
