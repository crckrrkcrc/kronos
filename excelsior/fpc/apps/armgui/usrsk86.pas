program UsrSK86;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmFile, ExArmGrammar, ExArmCopy, ExArmClock, UsrFileIO, StdIO, tskArgs, BIO, osKernel;

{ eugene/m86a/sk86.m. Unlike sk, this reads inSym.d access records:
  the range has two bounds, and the compilation unit stores byte sizes. }
const
  Magic=$4D5953FF;
  Version=5;
  { m86/inSym.d adds a constant flag after the static link. }
  ProcBytes={$ifdef SKOLD}32{$else}28{$endif};
  TypeNames: array[$20..$2D] of PAnsiChar=('enumtype','range','array','openarr',
    'pointer','record','set','proctype','functype','hidden','linkage','dynarr','class','new range');
type
  TIdentifier = array[0..3*255] of AnsiChar;

procedure Run;
var Path: TFilePath;
    Request: TArmFileRequest;
    Page: array[0..MaxTransfer div 4-1] of Cardinal;
    {$ifndef SK286}RequestError: TCopyRequest;{$endif}
    Size,Pos,Start,Stop,TypeNo,ImportNo,Tag,Offset,Vers: Integer;
    Name: TIdentifier;
    HidePositions: Boolean;
  {$I usrgrammaroutput.inc}

  procedure Invalid(Reason: PAnsiChar);
  begin
    Used:=0;
    Text(' at byte '); Decimal(Pos); Text(': '); Text(Reason); Put(#0);
    StdIO.Fail(Path,@Output)
  end;

  {$I usrsymbols.inc}

  procedure NewLine;
  begin
    EndLine;
    Text('     ')
  end;

  procedure TagName(S: PAnsiChar);
  var I: Integer;
  begin
    I:=0;
    while (I<8) and (S[I]<>#0) do begin Put(S[I]); Inc(I) end;
    while I<10 do begin Put(' '); Inc(I) end
  end;

  procedure Attribute(S: PAnsiChar);
  begin
    Text(S); Put('='); Decimal(PackedInt,3); Text('  ')
  end;

  procedure Base;
  var Code: Integer;
  begin
    Code:=PackedInt;
    case Code of
      1: Text('ADDR  ');
      2: Text('WORD  ');
      3: Text('INT   ');
      4: Text('CHAR  ');
      5: Text('REAL  ');
      6: Text('BOOL  ');
      7: Text('BITS  ');
      9: Text('u INT ');
      31: Text('NAN   ')
    else
      if Cardinal(Code)<16 then Put(' ');
      Hex(Code,1); Text('h   ')
    end
  end;

  procedure Flags;
  var Mask: Cardinal;
      Bit: Integer;
      Comma: Boolean;
  begin
    Mask:=Cardinal(PackedInt);
    Put('{');
    Comma:=False;
    for Bit:=0 to 31 do if Mask and (Cardinal(1) shl Bit)<>0 then begin
      if Comma then Put(',');
      case Bit of
        0: Text('var');
        1: Text('seq');
        2: Text('RO')
      else Decimal(Bit) end;
      Comma:=True
    end;
    Text('}  ')
  end;

  function AccessSize: Integer;
  begin
    Result:=PackedInt;
    if (Result<0) or (Result>Size-Pos) then Invalid('invalid access size')
  end;

  procedure Value;
  var Mode,N,Disp,Level: Integer;
  begin
    Mode:=ReadInt; N:=ReadInt; Disp:=ReadInt; Level:=ReadInt;
    Text(' [ ');
    case Mode of
      3: begin Text('imm  '); Hex(N,8) end;
      4: begin Text('abs  '); Decimal(N); Put('['); Decimal(Disp); Put(']') end;
      5,6,8,10: begin
        case Mode of
          6: Text('str  ');
          10: Text('glo^ ')
        else Text('glo  ') end;
        Text('ds[');
        if Mode=10 then begin Decimal(N); Text('][') end;
        Decimal(Disp); Put(']');
        if Mode=8 then begin Text(', imm '); Decimal(N) end
      end;
      7,9,11: begin
        if Mode=11 then Text('loc^ ') else Text('loc  ');
        Text('ss[bp');
        if Mode=11 then begin
          if N>=0 then Put('+');
          Decimal(N); Text('][')
        end else if Disp>=0 then Put('+');
        Decimal(Disp); Text('], lvl '); Decimal(Level);
        if Mode=9 then begin Text(', imm '); Decimal(N) end
      end;
      12..15: begin
        case Mode of
          12: Text('prm2 ');
          13: Text('prm4 ');
          14: Text('prm8 ');
          15: begin Text('prm^ '); Decimal(N); Put(',') end
        end;
        Decimal(Disp); Text(', lvl '); Decimal(Level)
      end
    else Text('***** '); Decimal(Mode); Text(' *****') end;
    Text(' ] ')
  end;

  procedure Access(Expected: Integer);
  var Count,Sign,Disp: Integer;
  begin
    Count:=AccessSize;
    if Count<>Expected then begin
      Text('[ *** '); Decimal(Count); Text(' *** ]'); Inc(Pos,Count);
      Exit
    end;
    case Count of
      12: begin
        ReadInt;
        Text('[ no ');
        Disp:=ReadInt;
        Decimal(ReadInt,2); Text(', ofs '); Decimal(Disp,4); Put(']')
      end;
      16: Value;
      40: begin
        Value; Value; Sign:=ReadInt;
        Text(' [ sz='); Decimal(ReadInt); Text(', sg='); Decimal(Sign); Text(' ]')
      end;
      ProcBytes: begin
        NewLine;
        Text('[ mod='); Decimal(ReadInt); Text(' ofs='); Decimal(ReadInt);
        Text(' lev='); Decimal(ReadInt); Text(' no='); Decimal(ReadInt);
        Text(' loc_sz='); Decimal(ReadInt); Text(' export='); Decimal(ReadInt);
        Text(' slink='); Decimal(ReadInt); Text(' ] ');
        {$ifdef SKOLD}ReadInt{$endif}
      end
    end
  end;

  procedure CompilationUnit;
  var Count,Procs,Globals,Code,Groups,J,Last: Integer;
  begin
    NewLine;
    Count:=AccessSize;
    if Count<16 then begin
      Text('[ *** '); Decimal(Count); Text(' *** ]'); Inc(Pos,Count);
      Exit
    end;
    Last:=Pos+Count;
    Procs:=ReadInt; Globals:=ReadInt; Code:=ReadInt; Groups:=ReadInt;
    Text('[ prc='); Decimal(Procs); Text(' glo='); Decimal(Globals);
    Text(' ini='); Decimal(Code); Text(' mg='); Decimal(Groups);
    Text(' tail='); Decimal(Count-16); Text(' ]');
    if Pos=Last then Exit;
    if (Globals<0) or (Code<0) or (Groups<0) or
       (Globals>Last-Pos) or (Code>Last-Pos-Globals) or
       (Groups>(Last-Pos-Globals-Code) shr 3) then Invalid('invalid compilation unit lengths');
    NewLine; Text('GLOBALS: ');
    for J:=1 to Globals do begin Put(' '); Hex(ReadByte,2) end;
    if Code>0 then begin
      NewLine; Text('CODE: ');
      for J:=1 to Code do begin Put(' '); Hex(ReadByte,2) end
    end;
    if Groups>0 then begin
      NewLine; Text('MGLO: ');
      for J:=1 to Groups do begin
        Put(' '); Decimal(ReadWord); Inc(Pos,2); Put(','); Decimal(ReadWord); Inc(Pos,2); Put(' ')
      end
    end;
    Pos:=Last
  end;

  procedure ImportModule(First: Boolean);
  var Language: TIdentifier;
      Stamp,Kind: Integer;
      Date: TArmDate;
  begin
    Identifier(Name);
    Identifier(Language);
    Stamp:=PackedInt;
    Kind:=ReadByte;
    if First then case Kind of
      0: Text('DEFINITION ');
      1: Text('IMPLEMENTATION ');
      2: ;
    else Decimal(Kind); Put(' ') end
    else begin
      Hex(ImportNo,2); Text('h  IMPORT ');
      Inc(ImportNo);
      case Kind of
        0: Text('def ');
        1: Text('imp ');
        2: Text('prog ')
      else Put('*'); Decimal(Kind); Text('* ') end
    end;
    if First then Text('MODULE ');
    Text(Name); Text('; ');
    Access(12);
    osKernel.ClockOp(clkUnpack,Stamp,@Date);
    Text('(* '); Text(Language); Text('. ');
    Decimal(Date.Day,2,'0'); Put('-'); Decimal(Date.Month,2,'0'); Put('-');
    Decimal(Date.Year-(Cardinal(Date.Year) div 100)*100,2,'0'); Put(' '); Decimal(Date.Hour,2,'0');
    Put(':'); Decimal(Date.Minute,2,'0'); Put('.'); Decimal(Date.Second,2,'0');
    Text(' *)')
  end;

  procedure Declaration;
  begin
    Identifier(Name);
    case Tag of
      $30: TagName('const');
      $33: TagName('enum');
      $34: TagName('var');
      $35: TagName('proc');
      $36: TagName('type');
      $37: TagName('module');
      $40: TagName('parm');
      $41: TagName('field')
    end;
    if Tag<>$37 then begin Text('type ='); Base end;
    case Tag of
      $30,$33,$36,$37: Attribute('modno');
      $34,$40: Flags;
      $35: Attribute('pno  ')
    end;
    case Tag of
      $30,$33,$34,$40,$41: Access(16);
      $35: Access(ProcBytes)
    end;
    Pad(55); Put(#39); Text(Name); Put(#39)
  end;

  procedure Dump;
  var I,N,ProcNo,PC,Line,Column: Integer;
      NewRecord: Boolean;
  begin
    TypeNo:=32; ImportNo:=1;
    ImportModule(True);
    NewRecord:=True;
    repeat
      Tag:=ReadByte;
      if Tag=$52 then begin
        N:=ReadByte;
        NewLine; Text('options ['); Decimal(N); Text(']: '); NewLine;
        for I:=1 to N do begin Put(' '); Hex(PackedInt,8); Put(' ') end;
        Tag:=ReadByte
      end;
      if NewRecord then NewLine;
      NewRecord:=True;
      case Tag of
        $20..$29,$2B,$2D: begin
          Used:=0;
          Hex(TypeNo,2); Text('h  '); TagName(TypeNames[Tag]);
          Inc(TypeNo);
          if Tag=$22 then begin Text('index='); Hex(PackedInt,2); Text('h ') end;
          if Tag in [$21..$23,$25,$26,$28,$2B,$2D] then begin Text('base ='); Base end;
          if Tag in [$20,$21,$22,$26,$2D] then Access(40);
          if Tag=$2B then Attribute('dim  ')
        end;
        $2A: begin
          TagName('linkage'); Text('ptr='); Hex(PackedInt,2); Text('h  base ='); Base
        end;
        $30,$33..$37,$40,$41: Declaration;
        $50: begin Used:=0; ImportModule(False) end;
        $53: begin
          ProcNo:=PackedInt; PC:=PackedInt; Line:=ReadWord; Column:=ReadByte;
          if HidePositions then begin NewRecord:=False; Continue end;
          TagName('xpos'); Text('code=['); Hex(ProcNo,2); Text('h,'); Hex(PC,3);
          Text('h]  text=['); Decimal(Line,4); Put(','); Decimal(Column,2); Put(']')
        end;
        $54: begin TagName('endmod'); Attribute('modno') end;
        $55: begin TagName('endproc'); Attribute('pno  ') end;
        $56: begin TagName('end_CU'); CompilationUnit end;
        $57: TagName('packed');
        $FD: Exit
      else
        Used:=0;
        Text('Некорректный тег в симфайле: '); Hex(Tag,1); Put('h'); EndLine;
        Exit
      end
    until False
  end;

  procedure BadHeader;
  begin
    Text('Некорректный заголовок симфайла '); Text(Path); EndLine
  end;

  procedure ListSymbols;
  begin
    Pos:=0; Start:=0; Stop:=0;
    if (Size<20) or (ReadInt<>Magic) then begin BadHeader; Exit end;
    Vers:=ReadInt;
    Offset:=ReadInt;
    if Vers<>Version then begin
      Text('ПРЕДУПРЕЖДЕНИЕ: Некорректная версия симфайла '); Text(Path);
      Text(' ('); Decimal(Vers); Text(' вместо ')
    end else Text('версия симфайла: ');
    Decimal(Version);
    if Vers<>Version then Put(')');
    EndLine;
    if (Offset<20) or (Offset>=Size) then begin BadHeader; Exit end;
    Pos:=Offset;
    if ReadByte<>$50 then begin BadHeader; Exit end;
    Dump;
    Used:=0;
    EndLine
  end;

begin
  if tskArgs.WordCount=0 then Exit;
  if tskArgs.HasFlag('-','r') then begin
    WithSuffix(tskArgs.WordAt(0),'.ref',Path);
    Request.Buffer:=PAnsiChar('REF')
  end else begin
    WithSuffix(tskArgs.WordAt(0),'.sym',Path);
    Request.Buffer:=PAnsiChar('SYM')
  end;
  Request.Path:=@Path; Request.Count:=0;
  Size:=BIO.FileOp(agTryFind,0,@Request);
  Used:=0;
  if Size<0 then begin
    {$ifdef SK286}
    Text('IO error, '); Text(Path);
    EndLine;
    {$else}
    Text(Path); Put(' '); Put(#0);
    RequestError.Source:=@Output; RequestError.Target:='';
    BIO.CopyOp(cmFileError,-Size,@RequestError);
    {$endif}
    Exit
  end;
  HidePositions:=tskArgs.HasFlag('-','x');
  ListSymbols;
  BIO.FileOp(agClose,0,nil)
end;

begin
  Run
end.
