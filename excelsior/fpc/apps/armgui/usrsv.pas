program UsrSV;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmFile, ExArmGrammar, ExArmCopy, ExArmClock, UsrFileIO, StdIO, tskArgs, BIO, osKernel;

{ sys/util/mx/sv.m uses the third revision of coolSym.d. Its objects
  carry packed offsets in place of the access records read by sk. }
const
  Magic=$4D5953FF;
  Version=3;
  TypeNames: array[$20..$2B] of PAnsiChar=('enumtype','range','array','openarr',
    'pointer','record','set','proctype','functype','hidden','linkage','dynarr');
  ObjectNames: array[$30..$37] of PAnsiChar=('const','struct','sconst','enum','var','proc','type','module');
type
  TIdentifier=array[0..3*255] of AnsiChar;

procedure Run;
var Path: TFilePath;
    Request: TArmFileRequest;
    Failure: TCopyRequest;
    Page: array[0..MaxTransfer div 4-1] of Cardinal;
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

  procedure LabelField(S: PAnsiChar);
  var I: Integer;
  begin
    I:=0;
    while (I<8) and (S[I]<>#0) do begin Put(S[I]); Inc(I) end;
    while I<10 do begin Put(' '); Inc(I) end
  end;

  procedure Attribute(S: PAnsiChar);
  var I: Integer;
  begin
    I:=0;
    while (I<5) and (S[I]<>#0) do begin Put(S[I]); Inc(I) end;
    while I<5 do begin Put(' '); Inc(I) end;
    Put('=')
  end;

  procedure IntegerField(S: PAnsiChar);
  begin
    Attribute(S); Decimal(PackedInt,3); Text('  ')
  end;

  procedure TypeField(S: PAnsiChar);
  var Code: Integer;
  begin
    Attribute(S);
    Code:=PackedInt;
    case Code of
      1: Text('ADDR  ');
      2: Text('WORD  ');
      3: Text('INT   ');
      4: Text('CHAR  ');
      5: Text('REAL  ');
      6: Text('BOOL  ');
      7: Text('BITS  ');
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
    Put('{'); Comma:=False;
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

  procedure ModuleLine(First: Boolean);
  var Language: TIdentifier;
      Stamp,Kind: Integer;
      Date: TArmDate;
  begin
    Used:=0;
    Identifier(Name); Identifier(Language);
    Stamp:=PackedInt; Kind:=ReadByte;
    if First then begin
      case Kind of
        0: Text('DEFINITION ');
        1: Text('IMPLEMENTATION ');
        2: ;
      else Decimal(Kind); Put(' ') end;
      Text('MODULE ')
    end else begin
      Hex(ImportNo,2); Text('h  IMPORT '); Inc(ImportNo);
      case Kind of
        0: Text('def ');
        1: Text('imp ');
        2: Text('prog ')
      else Put('*'); Decimal(Kind); Text('* ') end
    end;
    Text(Name); Text('; '); Pad(31);
    Text('(* ['); Decimal(PackedInt); Text('] '); Text(Language); Text('. ');
    osKernel.ClockOp(clkUnpack,Stamp,@Date);
    Decimal(Date.Day,2,'0'); Put('-'); Decimal(Date.Month,2,'0'); Put('-');
    Decimal(Date.Year-(Cardinal(Date.Year) div 100)*100,2,'0'); Put(' ');
    Decimal(Date.Hour,2,'0'); Put(':'); Decimal(Date.Minute,2,'0');
    Put('.'); Decimal(Date.Second,2,'0'); Text(' *)')
  end;

  procedure ObjectLine;
  var Bytes: Integer;
  begin
    Identifier(Name);
    case Tag of
      $40: LabelField('parm');
      $41: LabelField('field')
    else LabelField(ObjectNames[Tag]) end;
    if Tag<>$37 then TypeField('type');
    case Tag of
      $30: IntegerField('val');
      $31,$32,$34,$35: begin
        Put('['); Decimal(PackedInt); Put(','); Decimal(PackedInt); Text(']  ');
        if Tag=$31 then begin
          Bytes:=PackedInt;
          Put('('); Decimal(Bytes); Text(' bytes)');
          if Bytes>Size-Pos then Invalid('truncated structure');
          if Bytes>0 then Inc(Pos,Bytes)
        end else if Tag=$34 then Flags
      end;
      $33,$36,$37: begin
        IntegerField('modno');
        if Tag=$33 then IntegerField('val')
      end;
      $40: begin Put('['); Decimal(PackedInt); Text(']  '); Flags end;
      $41: IntegerField('ofs')
    end;
    Pad(55); Put(''''); Text(Name); Put('''')
  end;

  procedure Listing;
  var NewLine: Boolean;
      N,I,ProcNo,PC,Line,Column: Integer;
  begin
    TypeNo:=32; ImportNo:=1;
    ModuleLine(True); NewLine:=True;
    repeat
      Tag:=ReadByte;
      if Tag=$52 then begin
        N:=ReadByte;
        EndLine; Text('options ['); Decimal(N); Text(']: '); EndLine;
        for I:=1 to N do begin Put(' '); Hex(PackedInt,8); Put(' ') end;
        Tag:=ReadByte
      end;
      if NewLine then begin EndLine; Text('     ') end;
      NewLine:=True;
      case Tag of
        $20..$29,$2B: begin
          Used:=0; Hex(TypeNo,2); Text('h  '); Inc(TypeNo);
          LabelField(TypeNames[Tag]);
          if Tag=$22 then begin Text('index='); Hex(PackedInt,2); Text('h  ') end;
          if Tag in [$21..$23,$25,$26,$28,$2B] then TypeField('base');
          case Tag of
            $21: begin IntegerField('min'); IntegerField('max') end;
            $25,$29: IntegerField('size');
            $2B: IntegerField('dim')
          end
        end;
        $2A: begin
          LabelField('linkage'); Text('ptr='); Hex(PackedInt,2); Text('h  '); TypeField('base')
        end;
        $30..$37,$40,$41: ObjectLine;
        $50: ModuleLine(False);
        $53: begin
          ProcNo:=PackedInt; PC:=PackedInt; Line:=ReadWord; Column:=ReadByte;
          if HidePositions then begin NewLine:=False; Continue end;
          LabelField('xpos'); Text('code=['); Hex(ProcNo,2); Text('h,'); Hex(PC,3);
          Text('h]  text=['); Decimal(Line,4); Put(','); Decimal(Column,2); Put(']')
        end;
        $54: begin LabelField('endmod'); IntegerField('modno') end;
        $55: begin LabelField('endproc'); IntegerField('pno') end;
        $56: begin LabelField('end_CU'); IntegerField('procs'); IntegerField('vars') end;
      else
        Used:=0;
        if Tag<>$FD then begin
          Text('Некорректный тег в симфайле: '); Hex(Tag,1); Put('h'); EndLine
        end;
        EndLine;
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
      Text(' ('); Decimal(Vers); Text(' вместо '); Decimal(Version); Put(')')
    end else Text('версия симфайла: 0'); { sv prints its zero-initialised local, not head.version }
    EndLine;
    if (Offset<20) or (Offset>=Size) then begin BadHeader; Exit end;
    Pos:=Offset;
    if ReadByte<>$50 then begin BadHeader; Exit end;
    Listing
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
    Text(Path); Put(' '); Put(#0);
    Failure.Source:=@Output; Failure.Target:='';
    BIO.CopyOp(cmFileError,-Size,@Failure);
    Exit
  end;
  HidePositions:=tskArgs.HasFlag('-','x');
  ListSymbols;
  BIO.FileOp(agClose,0,nil)
end;

begin
  Run
end.
