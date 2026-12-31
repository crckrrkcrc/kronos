program UsrL86;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmFile, ExArmGrammar, ExArmCopy, ExArmLegacy, UsrFileIO,
     StdIO, tskArgs, BIO;

{ m86a/l86.m and lvme.m share the MX86 object layout, import checks,
  procedure table and initialisation order. L86_OLD selects m86/l86.m. }
const
  {$ifdef L86_VME}
  Version=$303;
  Suffix='.vme';
  {$else}
  Version=$103;
  Suffix='.exe';
  StackBytes=16384;
  {$endif}
  SegmentSize=$10000;
  MaxInput=64*1024*1024;
type
  TName = array[0..63] of AnsiChar;
  TPath = array[0..260] of AnsiChar;
  TModule = record
    Name: TName;
    FirstPage,Size,Defined,Compiled,Globals,Code,Multi,Imports,Links,Procs: Integer;
    MultiAt,ProcAt,LinkAt,ImportAt,DataSegment,CodeSegment: Integer;
  end;
  TLarge = record
    Slot,Size: Integer;
  end;

function Same(A,B: PAnsiChar): Boolean;
begin
  while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
  Result:=A^=B^
end;

procedure Text(S: PAnsiChar);
begin
  StdIO.WriteString(S)
end;

procedure Stop;
begin
  BIO.CopyOp(cmStop,0,nil)
end;

procedure Invalid;
begin
  StdIO.Fail('invalid object file')
end;

procedure Run;
var
  Modules: array[0..99] of TModule;
  Init: array[0..99] of Integer;
  Large: array[0..999] of TLarge;
  Count,NInit,NMulti,NextSegment,FirstFree,Cached,PageSize,PageCount: Integer;
  Page: array[0..MaxTransfer-1] of Byte;
  Data: array[0..2*SegmentSize-1] of Byte;
  Targets: array[0..65534] of Byte;
  Output: TPath;
  {$ifndef L86_VME}
  Reloc: array[0..1023] of Cardinal;
  RelocCount,RelocPos,Used,HeaderBytes,InitBase,ImageSize,EndArea,ImagePages: Integer;
  Sum: Cardinal;
  {$endif}
  {$I usrlegacy.inc}

  procedure PathFor(const Name: TName; Ext: PAnsiChar; out Path: TPath);
  var R: TCopyRequest;
      N: Integer;
  begin
    R.Source:=@Name;
    BIO.CopyOp(cmDecode,0,@R);
    N:=0;
    while R.Target[N]<>#0 do begin
      if N>=High(Path)-4 then Invalid;
      Path[N]:=R.Target[N]; Inc(N)
    end;
    while Ext^<>#0 do begin Path[N]:=Ext^; Inc(N); Inc(Ext) end;
    Path[N]:=#0
  end;

  procedure PrintName(const Name: TName; Width: Integer=0);
  var R: TCopyRequest;
      N: Integer;
  begin
    R.Source:=@Name;
    BIO.CopyOp(cmDecode,0,@R);
    Text(R.Target);
    N:=0;
    while Name[N]<>#0 do Inc(N);
    if Width>N then StdIO.WriteString('                    ',Width-N)
  end;

  { Snapshot each input before descending into its dependencies. The page
    ids are contiguous, since no other operation stores blocks in this task. }
  procedure Snapshot(var M: TModule);
  var Path: TPath;
      R: TCopyRequest;
      B: TArmFileRequest;
      N,Status: Integer;
  begin
    PathFor(M.Name,'.obj',Path);
    R.Source:=@Path;
    Status:=BIO.CopyOp(cmStat,0,@R);
    if Status<>0 then begin
      if Status=copyMissing then Text(' NO ERRORS HANDLER, error: 08Fh'#10)
      else CheckIO(Status,@Path);
      Stop
    end;
    if R.Special or R.Directory or (R.Size<64) or (R.Size>$1000000) or
       (R.Size>MaxInput-FirstFree) then Invalid;
    M.Size:=R.Size;
    Inc(FirstFree,M.Size);
    M.FirstPage:=PageCount;
    R.Offset:=0;
    R.Data:=@Page;
    B.Path:=nil;
    B.Buffer:=@Page;
    while R.Offset<M.Size do begin
      R.Count:=M.Size-R.Offset;
      if R.Count>SizeOf(Page) then R.Count:=SizeOf(Page);
      N:=BIO.CopyOp(cmTryRead,0,@R);
      if N<0 then CheckIO(R.Mode,@Path);
      if N<>R.Count then CheckIO(copyNoData,@Path);
      B.Count:=N;
      if BIO.FileOp(agSave,0,@B)<>PageCount then Invalid;
      Inc(PageCount);
      Inc(R.Offset,N)
    end;
    Cached:=-1
  end;

  procedure Fetch(const M: TModule; Pos: Integer);
  var Id: Integer;
      R: TArmFileRequest;
  begin
    if Cardinal(Pos)>=Cardinal(M.Size) then Invalid;
    Id:=M.FirstPage+(Pos shr 16);
    if Id=Cached then Exit;
    R.Path:=nil; R.Buffer:=@Page; R.Count:=SizeOf(Page);
    PageSize:=BIO.FileOp(agFetch,Id,@R);
    if (PageSize<=0) or (PageSize>SizeOf(Page)) then Invalid;
    Cached:=Id
  end;

  function GetByte(const M: TModule; Pos: Integer): Integer;
  begin
    Fetch(M,Pos);
    Result:=Page[Pos and $FFFF]
  end;

  function GetWord(const M: TModule; Pos: Integer): Integer;
  begin
    Result:=GetByte(M,Pos) or (GetByte(M,Pos+1) shl 8)
  end;

  function GetInt(const M: TModule; Pos: Integer): Integer;
  begin
    Result:=GetWord(M,Pos) or (GetWord(M,Pos+2) shl 16)
  end;

  function AddressOfProc(const M: TModule; Proc: Integer): Integer;
  begin
    if Cardinal(Proc)>=Cardinal(M.Procs) then Invalid;
    Result:=GetWord(M,M.ProcAt+Proc*4)
  end;

  function TakeTable(var Pos: Integer; Items,Bytes,Limit: Integer): Integer;
  begin
    if (Items<0) or (Items>SegmentSize*256) or (Items*Bytes>Limit-Pos) then Invalid;
    Result:=Pos;
    Inc(Pos,Items*Bytes)
  end;

  procedure ReadHeader(var M: TModule);
  var P: Integer;
  begin
    Snapshot(M);
    if GetInt(M,0)<>Version then begin
      Text('Illegal code version: "'); PrintName(M.Name); Text('".'#10);
      Stop
    end;
    M.Defined:=GetInt(M,4);
    M.Compiled:=GetInt(M,8);
    M.Globals:=GetInt(M,16);
    M.Code:=GetInt(M,20);
    M.Multi:=GetInt(M,24);
    M.Imports:=GetInt(M,28);
    M.Links:=GetInt(M,40);
    M.Procs:=GetInt(M,44);
    if (Cardinal(M.Globals)>SegmentSize) or (M.Code<2) or
       (M.Code>SegmentSize) or (M.Multi<0) or (M.Multi>Length(Large)-NMulti) or
       (Cardinal(M.Imports)>Length(Targets)) or (M.Procs<1) then Invalid;
    P:=64+M.Globals+M.Code;
    if P>M.Size then Invalid;
    M.MultiAt:=TakeTable(P,M.Multi,8,M.Size);
    M.ProcAt:=TakeTable(P,M.Procs,4,M.Size);
    M.LinkAt:=TakeTable(P,M.Links,2,M.Size);
    M.ImportAt:=P;
    if M.Imports>(M.Size-P) div 9 then Invalid
  end;

  procedure CheckTime(const M: TModule; Stamp,Parent: Integer);
  begin
    if Parent<0 then begin
      if M.Defined<>M.Compiled then begin
        Text('Warning: "'); PrintName(M.Name); Text('" is not program module.'#10)
      end
    end else if M.Defined=M.Compiled then begin
      Text('Import from program module "'); PrintName(M.Name); Text('".'#10);
      Stop
    end else if M.Defined<>Stamp then begin
      { Keep the unmatched quote from the 1991 diagnostic. }
      Text('Version conflict, import from "'); PrintName(M.Name);
      Text(' to "'); PrintName(Modules[Parent].Name);
      Text('".'#10'Try to recompile "'); PrintName(Modules[Parent].Name);
      Text('.m".'#10);
      Stop
    end
  end;

  procedure GetImport(const M: TModule; var Pos: Integer;
                      out Stamp,Offset: Integer; out Name: TName);
  var K: Integer;
  begin
    Stamp:=GetInt(M,Pos);
    Offset:=GetInt(M,Pos+4);
    Inc(Pos,8);
    K:=0;
    repeat
      if K>High(Name) then Invalid;
      Name[K]:=Chr(GetByte(M,Pos));
      Inc(Pos);
      if Name[K]=#0 then Break;
      Inc(K)
    until False;
    if K=0 then Invalid
  end;

  function Find(const Name: TName): Integer;
  var I: Integer;
  begin
    for I:=0 to Count-1 do if Same(@Name,@Modules[I].Name) then Exit(I);
    Result:=-1
  end;

  { Discovery order assigns segments. DFS postorder gives the far calls
    for initialisers and visits each shared dependency exactly once. }
  procedure Visit(const Name: TName; Stamp,Parent: Integer);
  var Id,P,I,Time,Offset: Integer;
      Child: TName;
  begin
    Id:=Find(Name);
    if Id>=0 then begin CheckTime(Modules[Id],Stamp,Parent); Exit end;
    if Count=Length(Modules) then Invalid;
    Id:=Count;
    Inc(Count);
    Modules[Id].Name:=Name;
    ReadHeader(Modules[Id]);
    CheckTime(Modules[Id],Stamp,Parent);
    with Modules[Id] do begin
      PrintName(Name,20); Text(': '); Number(Code,5); Text(' code, ');
      Number(Globals,5); Text(' global;'#10);
      {$ifdef L86_VME}
      if Globals=0 then DataSegment:=0
      else begin DataSegment:=NextSegment; Inc(NextSegment) end;
      CodeSegment:=NextSegment;
      Inc(NextSegment);
      {$else}
      DataSegment:=(NextSegment+15) and not 15;
      CodeSegment:=(DataSegment+Globals+15) and not 15;
      NextSegment:=CodeSegment+Code;
      Inc(RelocCount,2+Links+Multi);
      {$endif}
      for I:=0 to Multi-1 do begin
        P:=GetInt(Modules[Id],MultiAt+I*8);
        if (P<0) or (P>Globals+Code-4) then Invalid;
        {$ifdef L86_VME}
        Large[NMulti].Slot:=NextSegment;
        {$else}
        Large[NMulti].Slot:=P;
        {$endif}
        Large[NMulti].Size:=GetInt(Modules[Id],MultiAt+I*8+4);
        if Large[NMulti].Size<0 then Invalid;
        Inc(NMulti);
        {$ifdef L86_VME}Inc(NextSegment);{$endif}
      end;
      P:=ImportAt;
      for I:=0 to Imports-1 do begin
        GetImport(Modules[Id],P,Time,Offset,Child);
        if Offset>=0 then begin
          if Offset>Globals+Code-2 then Invalid;
          {$ifndef L86_VME}Inc(RelocCount);{$endif}
        end;
        Visit(Child,Time,Id)
      end
    end;
    Init[NInit]:=Id;
    Inc(NInit)
  end;

  procedure OutputBlock(P: Pointer; N: Integer);
  begin
    WriteBlock(P,N,@Output)
  end;

  {$ifdef L86_VME}
  procedure Segment(Id,Kind,Size: Integer);
  var H: array[0..2] of Integer;
  begin
    H[0]:=Id;
    H[1]:=Kind;
    H[2]:=Size;
    OutputBlock(@H,SizeOf(H))
  end;
  {$else}

  { Keep the relocation table in the unlinked output. Flush complete
    batches into the header reservation, preserving the image cursor. }
  procedure FlushReloc;
  var Saved: Integer;
  begin
    if Used=0 then Exit;
    Saved:=Stream(lgPosition);
    CheckIO(Stream(lgSeek,RelocPos),@Output);
    OutputBlock(@Reloc,Used*4);
    Inc(RelocPos,Used*4);
    CheckIO(Stream(lgSeek,Saved),@Output);
    Used:=0
  end;

  procedure Item(Offset: Integer);
  var Value: Cardinal;
  begin
    if (Offset<0) or (Offset>ImageSize-2) or (RelocPos+Used*4>=HeaderBytes) then Invalid;
    Value:=(Cardinal(Offset and not $FFF) shl 12) or Cardinal(Offset and $FFF);
    Reloc[Used]:=Value;
    Inc(Sum,(Value and $FFFF)+(Value shr 16));
    Inc(Used);
    if Used=Length(Reloc) then FlushReloc
  end;

  procedure ImageBlock(P: PByte; N: Integer);
  var I: Integer;
  begin
    I:=0;
    while I+1<N do begin
      Inc(Sum,P[I]+P[I+1] shl 8);
      Inc(I,2)
    end;
    if I<N then Inc(Sum,P[I]);
    OutputBlock(P,N)
  end;

  procedure PadTo(Offset: Integer);
  var I,N: Integer;
      Padding: array[0..510] of Byte;
  begin
    N:=Offset-Stream(lgPosition);
    if (N<0) or (N>511) then Invalid;
    { The next module has already been loaded and relocated in Data. }
    for I:=0 to N-1 do Padding[I]:=0;
    OutputBlock(@Padding,N)
  end;

  procedure Layout;
  var I: Integer;
  begin
    if (RelocCount<0) or (RelocCount>$FFFF) then Invalid;
    InitBase:=(NextSegment+15) and not 15;
    ImageSize:=(InitBase+5*NInit+5+15) and not 15;
    EndArea:=ImageSize;
    for I:=0 to NMulti-1 do begin
      if Large[I].Size>$100000-EndArea then Invalid;
      Inc(EndArea,Large[I].Size)
    end;
    EndArea:=(EndArea+15) and not 15;
    if EndArea>$FFFF0 then Invalid;
    HeaderBytes:=(28+RelocCount*4+15) and not 15;
    ImagePages:=(ImageSize+HeaderBytes+511) shr 9;
    CheckIO(Stream(lgReserve,ImagePages*512),@Output);
    CheckIO(Stream(lgSetSize,HeaderBytes),@Output);
    CheckIO(Stream(lgSeek,HeaderBytes),@Output);
    Sum:=0;
    RelocPos:=28;
    Used:=0;
    for I:=0 to Count-1 do Item(Modules[I].CodeSegment)
  end;

  procedure Header;
  var H: array[0..13] of Word;
      I: Integer;
  begin
    H[0]:=$4D5A;
    { The original stores unused bytes in the last page, writes the
      padded relocation count only in the listing, and sums all words. }
    H[1]:=ImagePages*512-HeaderBytes-ImageSize;
    H[2]:=ImagePages;
    H[3]:=RelocCount;
    H[4]:=HeaderBytes shr 4;
    H[5]:=(EndArea-ImageSize+StackBytes) shr 4;
    H[6]:=H[5];
    H[7]:=EndArea shr 4;
    H[8]:=StackBytes;
    H[9]:=0;
    H[10]:=0;
    H[11]:=InitBase shr 4;
    H[12]:=28;
    H[13]:=0;
    for I:=0 to High(H) do Inc(Sum,H[I]);
    H[9]:=Word(Cardinal(0)-Sum);
    CheckIO(Stream(lgSeek,0),@Output);
    OutputBlock(@H,SizeOf(H))
  end;
  {$endif}

  function SegmentWord(S: Integer): Integer;
  begin
    {$ifdef L86_VME}
    Result:=S shl 3
    {$else}
    Result:=S shr 4
    {$endif}
  end;

  procedure PutWord(Pos,N: Integer);
  begin
    Data[Pos]:=Byte(N);
    Data[Pos+1]:=Byte(N shr 8)
  end;

  function DataWord(Pos: Integer): Integer;
  begin
    Result:=Data[Pos] or Data[Pos+1] shl 8
  end;

  procedure Initialisers;
  var I,P,T: Integer;
  begin
    P:=0;
    {$ifdef L86_VME}Segment(1,1,5*NInit+5);{$endif}
    for I:=0 to NInit-1 do begin
      T:=Init[I];
      Data[P]:=$9A;
      PutWord(P+1,AddressOfProc(Modules[T],0));
      {$ifndef L86_VME}Item(InitBase+P+3);{$endif}
      PutWord(P+3,SegmentWord(Modules[T].CodeSegment));
      Inc(P,5)
    end;
    Data[P]:=$B8;
    PutWord(P+1,$4C00);
    PutWord(P+3,$21CD);
    {$ifdef L86_VME}
    OutputBlock(@Data,P+5)
    {$else}
    ImageBlock(@Data,P+5);
    PadTo(ImagePages*512)
    {$endif}
  end;

  procedure LoadSegment(const M: TModule; Offset,Dest,N: Integer);
  var Chunk,Start,I: Integer;
  begin
    while N>0 do begin
      Fetch(M,Offset);
      Start:=Offset and $FFFF;
      Chunk:=PageSize-Start;
      if Chunk<1 then Invalid;
      if Chunk>N then Chunk:=N;
      for I:=0 to Chunk-1 do Data[Dest+I]:=Page[Start+I];
      Inc(Offset,Chunk); Inc(Dest,Chunk);
      Dec(N,Chunk)
    end
  end;

  procedure ModuleImage(Id: Integer; var LargeNo: Integer);
  var M: TModule;
      P,I,J,InBatch,Stamp,Offset,Target,Proc,Ref,AtCode: Integer;
      Fixups: array[0..255] of Word;
      Name: TName;

    procedure PatchLarge;
    var J,Location: Integer;
    begin
      for J:=0 to M.Multi-1 do begin
        Location:=GetInt(M,M.MultiAt+J*8);
        {$ifdef L86_VME}
        PutWord(Location,0);
        PutWord(Location+2,SegmentWord(M.CodeSegment+1+J));
        {$else}
        PutWord(Location,FirstFree and $7FFF);
        PutWord(Location+2,(FirstFree shr 15) shl 11);
        Large[LargeNo].Slot:=M.DataSegment+Location+2;
        Inc(FirstFree,Large[LargeNo].Size);
        {$endif}
        Inc(LargeNo)
      end
    end;

  begin
    M:=Modules[Id];
    {$ifdef L86_VME}
    AtCode:=M.Globals;
    {$else}
    AtCode:=M.CodeSegment-M.DataSegment;
    {$endif}
    LoadSegment(M,64,0,M.Globals);
    for I:=M.Globals to AtCode-1 do Data[I]:=0;
    LoadSegment(M,64+M.Globals,AtCode,M.Code);
    PutWord(AtCode,SegmentWord(M.DataSegment));
    {$ifdef L86_VME}PatchLarge;{$endif}
    P:=M.ImportAt;
    for I:=0 to M.Imports-1 do begin
      GetImport(M,P,Stamp,Offset,Name);
      Target:=Find(Name);
      if Target<0 then Invalid;
      Targets[I]:=Target;
      {$ifdef L86_OLD}
      { The older compiler always emitted a real global reference.
        A negative address must not overwrite the preceding segment. }
      if Offset<0 then Invalid;
      {$endif}
      if Offset>=0 then begin
        PutWord(Offset,SegmentWord(Modules[Target].DataSegment));
        {$ifndef L86_VME}Item(M.DataSegment+Offset);{$endif}
      end
    end;
    for I:=0 to M.Links-1 do begin
      { A procedure lookup may evict the object page containing the
        relocation list. Cache a batch of offsets before following links. }
      if (I and High(Fixups))=0 then begin
        InBatch:=M.Links-I;
        if InBatch>Length(Fixups) then InBatch:=Length(Fixups);
        for J:=0 to InBatch-1 do Fixups[J]:=GetWord(M,M.LinkAt+(I+J)*2)
      end;
      Offset:=Fixups[I and High(Fixups)];
      if Offset>AtCode+M.Code-4 then Invalid;
      Proc:=DataWord(Offset);
      Ref:=DataWord(Offset+2);
      if Ref>M.Imports then Invalid;
      if Ref=0 then Target:=Id else Target:=Targets[Ref-1];
      PutWord(Offset,AddressOfProc(Modules[Target],Proc));
      PutWord(Offset+2,SegmentWord(Modules[Target].CodeSegment));
      {$ifndef L86_VME}Item(M.DataSegment+Offset+2);{$endif}
    end;
    {$ifdef L86_VME}
    if M.Globals<>0 then begin
      Segment(M.DataSegment,0,M.Globals);
      OutputBlock(@Data,M.Globals)
    end;
    Segment(M.CodeSegment,1,M.Code);
    OutputBlock(@Data[AtCode],M.Code)
    {$else}
    PatchLarge;
    PadTo(HeaderBytes+M.DataSegment);
    ImageBlock(@Data,AtCode);
    ImageBlock(@Data[AtCode],M.Code)
    {$endif}
  end;

var Root: TName;
    R: TCopyRequest;
    I,J: Integer;
begin
  if tskArgs.WordCount<>1 then begin
    {$ifdef L86_VME}Text('lvme <code file name>'#10)
    {$else}Text('l86 <code file name>'#10){$endif};
    Exit
  end;
  R.Source:=tskArgs.WordAt(0);
  BIO.CopyOp(cmEncode,0,@R);
  I:=0;
  while R.Target[I]<>#0 do begin
    if I=High(Root) then Invalid;
    Root[I]:=R.Target[I];
    Inc(I)
  end;
  Root[I]:=#0;
  Count:=0; NInit:=0; NMulti:=0;
  Cached:=-1; PageCount:=0; FirstFree:=0;
  {$ifdef L86_VME}
  NextSegment:=2;
  {$else}
  NextSegment:=0; RelocCount:=0;
  {$endif}
  Visit(Root,0,-1);
  PathFor(Root,Suffix,Output);
  CheckIO(Stream(lgCreate,0,PAnsiChar('')),@Output);
  {$ifdef L86_VME}
  Initialisers;
  {$else}
  Layout;
  FirstFree:=ImageSize;
  {$endif}
  J:=0;
  for I:=0 to Count-1 do ModuleImage(I,J);
  {$ifdef L86_VME}
  for I:=0 to NMulti-1 do Segment(Large[I].Slot,2,Large[I].Size);
  J:=-1;
  OutputBlock(@J,4);
  {$else}
  PadTo(HeaderBytes+InitBase);
  Initialisers;
  for I:=0 to NMulti-1 do Item(Large[I].Slot);
  FlushReloc;
  if RelocPos<>28+4*RelocCount then Invalid;
  Header;
  {$endif}
  CheckIO(Stream(lgPublish,0,@Output),@Output);
  {$ifndef L86_VME}
  Text('-----------------------------'#10);
  Text('code                : '); Number(ImagePages*512-HeaderBytes,6); Text(' b'#10);
  Text('global data         : '); Number(EndArea-ImageSize,6); Text(' b'#10);
  Text('relocate table      : '); Number((HeaderBytes-28) shr 2,6); Text(' '#10)
  {$endif}
end;

begin
  Run
end.
