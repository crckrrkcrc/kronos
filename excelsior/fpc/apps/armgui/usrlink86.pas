program UsrLink86;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmFile, ExArmGrammar, ExArmCopy, ExArmLegacy, ExArmClock,
     StdIO, tskArgs, tskEnv, BIO, osKernel;

{ m86a, m86o and mx86 link.m all produce the same defCode (MX) image.
  Offsets in this file are in words, except at the BIO boundary. }
const
  HeaderWords=16;
  FirstModule=24;
  PageWords=MaxTransfer div 4;
  MaxWords=copyMaxBytes div 4;
  MaxInputs=96*1024*1024;
  { MX entry point and relocation loop embedded in the resulting .cod. }
  Startup: array[0..44] of Cardinal=(
    $000000AE,$00000008,$341308C9,$00153513,$B56134B5,
    $89101035,$642536B5,$6039B588,$E409143A,$1AA2002A,
    $60292613,$2638B588,$70886028,$14E40914,$181FE50A,
    $88652526,$3A6039B5,$2AE40914,$181AA200,$88602926,
    $60282438,$37890289,$70602728,$14E40914,$1D1FE50A,
    $88662526,$3A6039B5,$2AE40914,$151AA200,$88602926,
    $E4091438,$C8602928,$E4091470,$1FE50A14,$6725261A,
    $6039B588,$E409143A,$1AA2002A,$60292614,$E83BB588,
    $A413C8CE,$E40914B1,$1FE50A14,$000D1CA19,$FFFFFFCA);

type
  TName=array[0..79] of AnsiChar;
  TPath=array[0..255] of AnsiChar;
  TModule=record
    Name: TName;
    FirstPage,Words,Base,Strings,Code,Globals,FirstImport,Imports,Multi: Integer
  end;
  TImport=record
    Name: TName;
    Stamp,Target: Integer
  end;
  TMulti=record
    Offset,Words: Integer
  end;

procedure Text(S: PAnsiChar);
begin
  StdIO.WriteString(S)
end;

procedure Bad;
begin
  StdIO.Fail('invalid code file')
end;

procedure IOError(Status: Integer; Path: PAnsiChar);
begin
  Text('IO error, file "'); Text(Path); Text('", ');
  if Status=copyMissing then Text('file not found.'#10)
  else begin
    Text('error '); StdIO.WriteNumber(Status); Text('.'#10)
  end;
  BIO.CopyOp(cmStop,$50,nil)
end;

function Equal(A,B: PAnsiChar): Boolean;
begin
  while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
  Result:=A^=B^
end;

function NameSize(const Name: TName): Integer;
begin
  Result:=0;
  while Name[Result]<>#0 do Inc(Result)
end;

procedure SetName(Text: PAnsiChar; out Name: TName; Limit: Integer);
var R: TCopyRequest;
    I: Integer;
begin
  R.Source:=Text;
  BIO.CopyOp(cmEncode,0,@R);
  I:=0;
  while (I<Limit) and (R.Target[I]<>#0) do begin
    Name[I]:=R.Target[I]; Inc(I)
  end;
  if (I=0) or ((I=High(Name)) and (R.Target[I]<>#0)) then Bad;
  while I<=High(Name) do begin Name[I]:=#0; Inc(I) end
end;

procedure PathFor(const Name: TName; out Path: TPath);
var R: TCopyRequest;
    I: Integer;
begin
  R.Source:=@Name;
  BIO.CopyOp(cmDecode,0,@R);
  I:=0;
  while R.Target[I]<>#0 do begin
    if I>=High(Path)-4 then Bad;
    Path[I]:=R.Target[I]; Inc(I)
  end;
  Path[I]:='.'; Path[I+1]:='c'; Path[I+2]:='o'; Path[I+3]:='d'; Path[I+4]:=#0
end;

procedure ListName(const Name: TName; Width: Integer);
var R: TCopyRequest;
    N: Integer;
begin
  R.Source:=@Name;
  BIO.CopyOp(cmDecode,0,@R);
  Text(R.Target);
  N:=NameSize(Name);
  if Width>N then StdIO.WriteString('                    ',Width-N)
end;

{ In quiet mode the original tests the local file first. The subsequent
  lookup of each selected module goes through the BIN search path. }
function IncludeModule(const Name: TName; var Path: TPath): Boolean;
var R: TCopyRequest;
    Key: Integer;
begin
  PathFor(Name,Path);
  if tskArgs.HasFlag('-','q') then begin
    R.Source:=@Path;
    Exit((BIO.CopyOp(cmStat,0,@R)=0) and not R.Directory)
  end;
  ListName(Name,20); Text(' ? ');
  BIO.CopyOp(cmFlush,0,nil);
  repeat
    Key:=BIO.CopyOp(cmReadKey,1,nil);
    case Key of
      -1: StdIO.Fail('end of input');
      Ord('y'),Ord('Y'): begin Text('y'#10); Exit(True) end;
      Ord('n'),Ord('N'): begin Text('n'#10); Exit(False) end
    end
  until False
end;

procedure Run;
var
  Modules: array[0..99] of TModule;
  Unbound: array[0..99] of TImport;
  { Every import generates either one internal relocation or one external
    reference. The two tables have independent limits of 1000 entries. }
  Dependencies: array[0..1999] of TImport;
  Init: array[0..99] of Integer;
  Reloc,References: array[0..999] of Integer;
  Large: array[0..999] of TMulti;
  Page: array[0..PageWords-1] of Integer;
  PageCount,Cached,InputBytes,Count,ExtCount,ImportCount,InitCount: Integer;
  RelCount,RefCount,MultiCount,Stack,Position,I,Size: Integer;
  OutputName,InputName: TName;
  Output: TPath;
  Arg: PAnsiChar;
  Header: array[0..FirstModule-1] of Integer;
  {$I usrlegacy.inc}

  { Freeze the file before following its imports. Task-private pages are
    numbered consecutively and shared by all recursive calls. }
  procedure ReadModule(var M: TModule; const Path: TPath);
  var R: TArmFileRequest;
      N,Left: Integer;
  begin
    R.Path:=@Path; R.Buffer:=PAnsiChar('BIN'); R.Count:=0;
    Left:=BIO.FileOp(agTryFind,0,@R);
    if Left<0 then IOError(-Left,@Path);
    if (Left<4*HeaderWords) or (Left>MaxInputs-InputBytes) or ((Left and 3)<>0) then Bad;
    M.Words:=Left shr 2;
    M.FirstPage:=PageCount;
    Inc(InputBytes,Left);
    R.Buffer:=@Page;
    while Left>0 do begin
      R.Count:=Left;
      if R.Count>SizeOf(Page) then R.Count:=SizeOf(Page);
      N:=BIO.FileOp(agRead,0,@R);
      if N<>R.Count then IOError(copyNoData,@Path);
      if BIO.FileOp(agSave,0,@R)<>PageCount then Bad;
      Inc(PageCount);
      Dec(Left,N)
    end;
    BIO.FileOp(agClose,0,nil);
    Cached:=-1
  end;

  procedure Fetch(const M: TModule; Index: Integer);
  var Id,N: Integer;
      R: TArmFileRequest;
  begin
    if Cardinal(Index)>=Cardinal(M.Words) then Bad;
    Id:=M.FirstPage+(Index div PageWords);
    if Id=Cached then Exit;
    R.Path:=nil; R.Buffer:=@Page; R.Count:=SizeOf(Page);
    N:=M.Words-(Index and not (PageWords-1));
    if N>PageWords then N:=PageWords;
    if BIO.FileOp(agFetch,Id,@R)<>4*N then Bad;
    Cached:=Id
  end;

  function WordAt(const M: TModule; Index: Integer): Integer;
  begin
    Fetch(M,Index);
    Result:=Page[Index and (PageWords-1)]
  end;

  { One trailing zero is mandatory even when the name fills a whole word. }
  procedure ReadName(const M: TModule; var Pos: Integer; Limit: Integer; out Name: TName);
  var I,J,WordValue: Integer;
  begin
    for I:=0 to High(Name) do begin
      if (I and 3)=0 then begin
        if Pos>=Limit then Bad;
        WordValue:=WordAt(M,Pos); Inc(Pos)
      end;
      Name[I]:=Chr(WordValue and 255);
      if Name[I]=#0 then begin
        if I=0 then Bad;
        { External names are emitted as whole words. Keep the spare bytes
          zero even when a short name follows a longer import. }
        for J:=I+1 to (I or 3) do Name[J]:=#0;
        Exit
      end;
      WordValue:=Integer(Cardinal(WordValue) shr 8)
    end;
    Bad
  end;

  procedure Parse(var M: TModule; Stamp: Integer);
  var P,J,Defined: Integer;
  begin
    Defined:=WordAt(M,1);
    if Stamp<>0 then begin
      if Defined<>Stamp then begin
        Text('Time conflict in module "'); ListName(M.Name,0); Text('".'#10);
        BIO.CopyOp(cmStop,0,nil)
      end
    end else if Defined<>WordAt(M,2) then begin
      Text('I can link program modules only.'#10);
      BIO.CopyOp(cmStop,0,nil)
    end;
    M.Strings:=WordAt(M,3);
    M.Code:=WordAt(M,4);
    M.Globals:=WordAt(M,7);
    M.Imports:=WordAt(M,8)-1;
    M.Multi:=WordAt(M,10);
    if (M.Strings<1) or (M.Strings>M.Words-HeaderWords) or
       (M.Code<0) or (M.Code>M.Words-HeaderWords-M.Strings) or
       (M.Imports<0) or (M.Imports>Length(Dependencies)-ImportCount) or
       (M.Globals<M.Imports+3) or (M.Globals>MaxWords) or
       (M.Multi<0) or (M.Multi>Length(Large)-MultiCount) then Bad;
    P:=HeaderWords;
    ReadName(M,P,HeaderWords+M.Strings,M.Name);
    P:=HeaderWords+M.Strings+M.Code;
    if M.Multi>(M.Words-P) shr 1 then Bad;
    Inc(P,2*M.Multi);
    M.FirstImport:=ImportCount;
    for J:=1 to M.Imports do begin
      Dependencies[ImportCount].Stamp:=WordAt(M,P); Inc(P);
      ReadName(M,P,M.Words,Dependencies[ImportCount].Name);
      Inc(ImportCount)
    end;
    if M.Code+M.Strings+M.Globals+1>MaxWords-Position then Bad;
    Inc(Position,1+M.Strings+M.Globals+M.Code)
  end;

  procedure AddRelocation(Offset: Integer);
  begin
    if RelCount=Length(Reloc) then Bad;
    Reloc[RelCount]:=Offset; Inc(RelCount)
  end;

  { Module addresses are assigned on entry. Registering them before
    recursion also resolves back edges. Relocation and startup tables
    follow the reverse-import postorder of write_module in link.m. }
  procedure FinishModule(Id: Integer);
  var I,P,K,A,N: Integer;
  begin
    with Modules[Id] do begin
      AddRelocation(Base);
      P:=Base+1+Strings;
      for I:=FirstImport to FirstImport+Imports-1 do begin
        if Dependencies[I].Target<0 then begin
          if RefCount=Length(References) then Bad;
          References[RefCount]:=P; Inc(RefCount)
        end else AddRelocation(P);
        Inc(P)
      end;
      AddRelocation(P);
      AddRelocation(P+1);
      AddRelocation(P+2);
      K:=HeaderWords+Strings+Code;
      for I:=1 to Multi do begin
        if MultiCount=Length(Large) then Bad;
        A:=WordAt(Modules[Id],K); N:=WordAt(Modules[Id],K+1); Inc(K,2);
        if (A<2) or (A>=Globals-Imports-1) or (N<0) or (Stack>High(LongInt)-N) then Bad;
        Large[MultiCount].Offset:=P+A;
        Large[MultiCount].Words:=N;
        Inc(MultiCount); Inc(Stack,N)
      end
    end;
    Init[InitCount]:=Id; Inc(InitCount)
  end;

  { Internal targets are DFT addresses. A complemented index names an
    unresolved module in the reverse-ordered external table. }
  function Visit(const Name: TName; Stamp: Integer): Integer;
  var Id,J: Integer;
      Path: TPath;
  begin
    for J:=0 to Count-1 do
      if Equal(@Modules[J].Name,@Name) then Exit(Modules[J].Base);
    for J:=0 to ExtCount-1 do
      if Equal(@Unbound[J].Name,@Name) then Exit(not J);
    if not IncludeModule(Name,Path) then begin
      if ExtCount=Length(Unbound) then Bad;
      Unbound[ExtCount].Name:=Name;
      Unbound[ExtCount].Stamp:=Stamp;
      Result:=not ExtCount; Inc(ExtCount);
      Exit
    end;
    if Count=Length(Modules) then Bad;
    Id:=Count; Inc(Count);
    Modules[Id].Name:=Name;
    Modules[Id].Base:=Position;
    ReadModule(Modules[Id],Path);
    Parse(Modules[Id],Stamp);
    with Modules[Id] do begin
      for J:=FirstImport+Imports-1 downto FirstImport do
        Dependencies[J].Target:=Visit(Dependencies[J].Name,Dependencies[J].Stamp)
    end;
    FinishModule(Id);
    Result:=Modules[Id].Base
  end;

  procedure Emit(Data: Pointer; Words: Integer);
  begin
    if (Words<0) or (Words>MaxWords-Position) or (Words>PageWords) then Bad;
    WriteBlock(Data,Words*4,@Output);
    Inc(Position,Words)
  end;

  procedure EmitWord(Value: Integer);
  begin
    Emit(@Value,1)
  end;

  procedure EmitRange(const M: TModule; Index,Count: Integer);
  var Offset,N: Integer;
  begin
    while Count>0 do begin
      Fetch(M,Index);
      Offset:=Index and (PageWords-1);
      N:=PageWords-Offset;
      if N>Count then N:=Count;
      Emit(@Page[Offset],N);
      Inc(Index,N); Dec(Count,N)
    end
  end;

  procedure EmitModule(const M: TModule);
  var J,Target,Left,N: Integer;
  begin
    if Position<>M.Base then Bad;
    EmitWord(M.Base+1+M.Strings+M.Imports+1);
    EmitRange(M,HeaderWords,M.Strings);
    for J:=M.FirstImport to M.FirstImport+M.Imports-1 do begin
      Target:=Dependencies[J].Target;
      if Target<0 then Target:=not Target;
      EmitWord(Target)
    end;
    EmitWord(M.Base);
    EmitWord(M.Base+1+M.Strings+M.Globals);
    EmitWord(M.Base+1);
    Left:=M.Globals-M.Imports-3;
    if Left>0 then begin
      for J:=0 to High(Page) do Page[J]:=0;
      Cached:=-1;
      while Left>0 do begin
        N:=Left;
        if N>PageWords then N:=PageWords;
        Emit(@Page,N); Dec(Left,N)
      end
    end;
    EmitRange(M,HeaderWords+M.Strings,M.Code)
  end;

  procedure WriteTables;
  var J,K,Column: Integer;
  begin
    Column:=0;
    Text('   --- Init oder:'#10);
    for J:=0 to InitCount-1 do begin
      K:=Init[J];
      Init[J]:=Modules[K].Base;
      if (Column=4) or (J=InitCount-1) then begin
        ListName(Modules[K].Name,0); Text(#10); Column:=0
      end else begin
        ListName(Modules[K].Name,15); Text(' '); Inc(Column)
      end
    end;
    if Position<>Header[20] then Bad;
    EmitWord(RelCount); Emit(@Reloc,RelCount);
    EmitWord(RefCount); Emit(@References,RefCount);
    EmitWord(MultiCount); Emit(@Large,MultiCount*2);
    EmitWord(InitCount); Emit(@Init,InitCount)
  end;

  procedure WriteExternals;
  var J,Col,N: Integer;
  begin
    Text('   --- External modules:'#10);
    Col:=0;
    for J:=ExtCount-1 downto 0 do begin
      EmitWord(Unbound[J].Stamp);
      N:=(NameSize(Unbound[J].Name) shr 2)+1;
      Emit(@Unbound[J].Name,N);
      if (Col=4) or (J=0) then begin
        ListName(Unbound[J].Name,0); Text(#10); Col:=0
      end else begin
        ListName(Unbound[J].Name,15); Text(' '); Inc(Col)
      end
    end
  end;

  procedure PrepareHeader;
  var J,W: Integer;
  begin
    for J:=0 to High(Header) do Header[J]:=0;
    Header[0]:=$102;
    Header[1]:=osKernel.ClockOp(clkTime,0,nil);
    Header[2]:=Header[1];
    Header[20]:=Position;
    Header[21]:=Header[20]+1+RelCount;
    Header[22]:=Header[21]+1+RefCount;
    Header[23]:=Header[22]+1+2*MultiCount;
    W:=Header[23]+1+InitCount;
    if W>MaxWords-Length(Startup) then Bad;
    Header[3]:=W-HeaderWords;
    Header[4]:=Length(Startup);
    Header[5]:=Stack;
    Header[7]:=3+ExtCount;
    Header[8]:=1+ExtCount;
    Header[9]:=2;
    Header[12]:=$786D; { mx }
    for J:=0 to 15 do PByte(@Header[HeaderWords])[J]:=Ord(OutputName[J])
  end;

begin
  if tskArgs.WordCount<>1 then begin
    Text('link <module name> out=<output name> [stk=<Kbytes>]'#10);
    Exit
  end;
  if not tskEnv.GetEnv('BIN',Arg,Size) then IOError(copyMissing,'BIN');
  if not tskArgs.ArgumentValue('out',Arg,Size) then begin
    Text('"out=<ouput name>" expected.'#10);
    Exit
  end;
  { The string pool reserves 16 bytes including the terminator. }
  SetName(Arg,OutputName,High(OutputName));
  if NameSize(OutputName)>15 then begin
    Text('Output name too long.'#10);
    Exit
  end;
  PathFor(OutputName,Output);
  if not tskArgs.ArgumentNumber('stk',Stack) then Stack:=2000
  else begin
    if (Stack<0) or (Stack>High(LongInt) shr 8) then StdIO.Fail('invalid stack size');
    Stack:=Stack shl 8
  end;
  SetName(tskArgs.WordAt(0),InputName,High(InputName));
  Count:=0; ExtCount:=0; ImportCount:=0; InitCount:=0;
  RelCount:=0; RefCount:=0; MultiCount:=0;
  InputBytes:=0; PageCount:=0; Cached:=-1;
  Position:=FirstModule;
  Visit(InputName,0);
  PrepareHeader;

  { All positions are now known. Emit in one pass into a private file and
    publish only after the full linker image has been successfully written. }
  CheckIO(Stream(lgCreate,0,PAnsiChar('')),@Output);
  Position:=0;
  Emit(@Header,Length(Header));
  for I:=0 to Count-1 do EmitModule(Modules[I]);
  WriteTables;
  Emit(@Startup,Length(Startup));
  WriteExternals;
  CheckIO(Stream(lgPublish,0,@Output),@Output)
end;

begin
  Run
end.
