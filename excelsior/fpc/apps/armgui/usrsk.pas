unit UsrSK;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmFile, ExArmGrammar, ExArmCopy, ExArmClock, UsrFileIO;

{ src/users/misc/mc/kr/sk.m. Decode little-endian coSym.d records and
  krSym.d access descriptors in user mode. Only the current page is resident. }
const
  Magic=$4D5953FF;
  Version=5;
  MaxSymbols=4*1024*1024;
  TypeNames: array[$20..$2D] of PAnsiChar=('enumtype','range','array','openarr',
    'pointer','record','set','proctype','functype','hidden','linkage','dynarr','class','newrange');
  Mode: array[0..11] of PAnsiChar=('loc','loc^','glo','glo^','str','imm',
    'rel','abs','xw','xb','xt','stk');
type
  TIdentifier = array[0..3*255] of AnsiChar;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Path: TFilePath;
    Request: TArmFileRequest;
    Page: array[0..MaxTransfer div 4-1] of Cardinal;
    Size,Pos,Start,Stop,TypeNo,ImportNo,Tag,Offset,Vers,Line,Column,ProcNo,PC: Integer;
    Name: TIdentifier;
    HidePositions: Boolean;
  {$I usrgrammaroutput.inc}

  procedure Invalid(Reason: PAnsiChar; Code: Integer=-1);
  begin
    Used:=0;
    Text(' at byte '); Decimal(Pos); Text(': '); Text(Reason);
    if Code>=0 then begin
      Put(' '); Put('0123456789ABCDEF'[1+(Code shr 4)]); Put('0123456789ABCDEF'[1+(Code and 15)])
    end;
    Put(#0);
    Api.Fail(Api.Context,Path,@Output)
  end;

  function ReadByte: Integer;
  begin
    if Pos>=Size then Invalid('truncated symbol file');
    while Pos>=Stop do begin
      Start:=Stop;
      Stop:=Size;
      if Stop-Start>MaxTransfer then Stop:=Start+MaxTransfer;
      Request.Buffer:=@Page;
      Request.Count:=Stop-Start;
      if Api.FileOp(Api.Context,agRead,0,@Request)<>Request.Count then
        Api.Fail(Api.Context,'Short read: ',Path)
    end;
    Result:=PByte(@Page)[Pos-Start];
    Inc(Pos)
  end;

  function ReadWord: Integer;
  begin
    Result:=ReadByte;
    Inc(Result,ReadByte shl 8)
  end;

  function ReadInt: LongInt;
  var V: Cardinal;
  begin
    if Size-Pos<4 then Invalid('truncated word');
    V:=ReadWord;
    Result:=LongInt(V or (Cardinal(ReadWord) shl 16))
  end;

  function PackedInt: LongInt;
  var Prefix: Integer;
  begin
    Prefix:=ReadByte;
    case Prefix of
      0: Result:=ReadByte;
      1: Result:=-ReadByte;
      2: Result:=ReadWord;
      3: Result:=ReadInt;
      4..7: Invalid('reserved integer encoding')
    else Result:=Prefix-128 end
  end;

  procedure Identifier(out Dest: TIdentifier);
  var Raw: array[0..255] of AnsiChar;
      R: TCopyRequest;
      J: Integer;
  begin
    J:=0;
    repeat
      Raw[J]:=Chr(ReadByte);
      if Raw[J]=#0 then Break;
      if J=High(Raw) then Invalid('identifier too long');
      Inc(J)
    until False;
    R.Source:=@Raw;
    Api.CopyOp(Api.Context,cmDecode,0,@R);
    J:=0;
    while R.Target[J]<>#0 do begin
      if J=High(Dest) then Invalid('identifier too long');
      Dest[J]:=R.Target[J];
      Inc(J)
    end;
    Dest[J]:=#0
  end;

  procedure Hex(Value: Cardinal; Width: Integer);
  var Shift: Integer;
  begin
    Shift:=28;
    while (Shift>(Width-1)*4) and (Value shr Shift=0) do Dec(Shift,4);
    while Shift>=0 do begin
      Put('0123456789ABCDEF'[1+((Value shr Shift) and 15)]);
      Dec(Shift,4)
    end
  end;

  procedure Pad(Width: Integer);
  begin
    while Used<Width do Put(' ')
  end;

  procedure Base;
  var Code: Integer;
  begin
    Code:=PackedInt;
    case Code of
      1: Text('ADDR');
      2: Text('WORD');
      3: Text('INT');
      4: Text('CHAR');
      5: Text('REAL');
      6: Text('BOOL');
      7: Text('BITS');
      31: Text('NAN')
    else Hex(Code,3) end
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
    Text('} ')
  end;

  function AccessSize: Integer;
  begin
    Result:=PackedInt;
    if (Result<0) or (Result>Size-Pos) then Invalid('invalid access size')
  end;

  procedure Value;
  var Kind,Level,Number,Disp,Words: Integer;
  begin
    Kind:=ReadInt; Level:=ReadInt; Number:=ReadInt; Disp:=ReadInt;
    if (Kind<0) or (Kind>High(Mode)) then Invalid('invalid address mode');
    Text(' [ '); Text(Mode[Kind]); Put(' ');
    if Disp>=0 then Words:=Disp shr 5 else Words:=-LongInt((Cardinal(0)-Cardinal(Disp)) shr 5);
    case Kind of
      0,2,4: begin Decimal(Level); Put(','); Decimal(Words) end;
      1,3: begin Decimal(Level); Put(','); Decimal(Number); Put(','); Decimal(Words) end;
      5: Decimal(Number);
      7: begin Decimal(Number); Put(','); Decimal(Disp) end
    else Decimal(Words) end;
    Text(' ] ')
  end;

  procedure UnexpectedSize(Count: Integer);
  begin
    Text('[ *** '); Decimal(Count); Text(' *** ]');
    Inc(Pos,Count)
  end;

  procedure Access(Expected: Integer);
  var Count: Integer;
  begin
    Count:=AccessSize;
    if Count<>Expected then begin UnexpectedSize(Count); Exit end;
    if Tag=$35 then begin
      Text('[ mod='); Decimal(ReadInt); Text(' lev='); Decimal(ReadInt);
      Text(' disp='); Decimal(ReadInt); Text(' loc_sz='); Decimal(ReadInt); Text(' ] ');
      Exit
    end;
    Value;
    if Expected=32 then Value
  end;

  procedure CompilationUnit;
  var Count,Procs,Globals,Pool,Code,Groups,J,Last,Words,CodeWords: Integer;
  begin
    Count:=AccessSize;
    Text('     ');
    if Count<20 then begin UnexpectedSize(Count); EndLine; Exit end;
    Last:=Pos+Count;
    Procs:=ReadInt; Globals:=ReadInt; Pool:=ReadInt; Code:=ReadInt; Groups:=ReadInt;
    Text('[ prc='); Decimal(Procs); Text(' str='); Decimal(Pool);
    Text(' ini='); Decimal(Code); Text(' mg='); Decimal(Groups);
    Text(' glo_sz='); Decimal(Globals); Text(' tail='); Decimal(Count-20); Text(' ]'); EndLine;
    if Pos=Last then Exit;
    { Compare against the remaining words before adding attacker-supplied
      lengths. The rounded byte count of the code fits in a Cardinal. }
    Words:=(Last-Pos) shr 2;
    CodeWords:=(Cardinal(Code)+3) shr 2;
    if (Pool<0) or (Code<0) or (Groups<0) or ((Last-Pos) and 3<>0) or
       (Pool>Words) or (CodeWords>Words-Pool) or (Groups>(Words-Pool-CodeWords) shr 1) then
      Invalid('invalid compilation unit lengths');
    Text('     POOL: ');
    for J:=1 to Pool do begin Put(' '); Hex(ReadInt,8) end;
    if Code>0 then begin
      Text(#10'     CODE: ');
      for J:=1 to CodeWords do begin Put(' '); Hex(ReadInt,8) end
    end;
    if Groups>0 then begin
      Text(#10'     MGLO: ');
      for J:=1 to Groups do begin
        Put(' '); Decimal(ReadInt); Put(','); Decimal(ReadInt); Put(' ')
      end
    end;
    EndLine;
    Pos:=Last
  end;

  procedure ImportModule(First: Boolean);
  var Language: TIdentifier;
      Stamp,Kind,Count: Integer;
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
      Hex(ImportNo,3); Text('  IMPORT ');
      Inc(ImportNo);
      case Kind of
        0: Text('def ');
        1: Text('imp ');
        2: Text('prog ')
      else Put('*'); Decimal(Kind); Text('* ') end
    end;
    if First then Text('MODULE ');
    Text(Name); Text('; '); Pad(31);
    Count:=AccessSize;
    if Count=8 then begin
      ReadInt;
      Text('[ '); Decimal(ReadInt); Text(' ] ')
    end else UnexpectedSize(Count);
    Api.ClockOp(Api.Context,clkUnpack,Stamp,@Date);
    Text('(* '); Text(Language); Text('. ');
    Decimal(Date.Day,2,'0'); Put('-'); Decimal(Date.Month,2,'0'); Put('-');
    Decimal(Date.Year-(Cardinal(Date.Year) div 100)*100,2,'0'); Put(' '); Decimal(Date.Hour,2,'0');
    Put(':'); Decimal(Date.Minute,2,'0'); Put('.'); Decimal(Date.Second,2,'0');
    Text(' *)'); EndLine
  end;

  procedure Declaration;
  begin
    Identifier(Name);
    case Tag of
      $30: Text('const');
      $33: Text('enum');
      $34: Text('var');
      $35: Text('proc');
      $36: Text('type');
      $37: Text('module');
      $40: Text('parm');
      $41: Text('field');
      $42: Text('method');
    end;
    Pad(15);
    if Tag<>$37 then begin Text('type ='); Base; Put(' ') end;
    case Tag of
      $30,$33,$36,$37: begin Text('modno='); Decimal(PackedInt) end;
      $34,$40: Flags;
      $35: begin Text('pno  ='); Decimal(PackedInt) end
    end;
    if not (Tag in [$36,$37]) then Access(16);
    Pad(55); Put(#39); Text(Name); Put(#39)
  end;

  procedure Dump;
  var I,N: Integer;
  begin
    Pos:=0; Start:=0; Stop:=0;
    if ReadInt<>Magic then Invalid('invalid symbol header');
    Vers:=ReadInt;
    Offset:=ReadInt;
    if (Offset<20) or (Offset>=Size) then Invalid('invalid symbol offset');
    Pos:=Offset;
    if ReadByte<>$50 then Invalid('missing module header');
    if Vers<>Version then begin
      Text('WARNING: version '); Decimal(Vers); Text(', expected ')
    end else Text('symbol version: ');
    Decimal(Version); EndLine;
    TypeNo:=32; ImportNo:=1;
    ImportModule(True);
    repeat
      Tag:=ReadByte;
      case Tag of
        $20..$29,$2B..$2D: begin
          Hex(TypeNo,3); Text('  '); Text(TypeNames[Tag]); Pad(15);
          Inc(TypeNo);
          if Tag=$22 then begin Text('index='); Hex(PackedInt,3); Text('  ') end;
          if Tag in [$21..$23,$25,$26,$28,$2B..$2D] then begin Text('base ='); Base; Put(' ') end;
          if Tag in [$21,$2D] then Access(32);
          if Tag=$2B then begin Text('dim  ='); Decimal(PackedInt) end
        end;
        $2A: begin
          Text('     linkage   ptr='); Hex(PackedInt,3);
          Text('  base ='); Base
        end;
        $30,$33..$37,$40..$42: begin Text('     '); Declaration end;
        $50: begin ImportModule(False); Continue end;
        $51: begin N:=AccessSize; Inc(Pos,N); Text('     strange  '); Decimal(N) end;
        $52: begin
          N:=ReadByte;
          Text('     options ['); Decimal(N); Text(']: ');
          for I:=1 to N do begin Put(' '); Hex(PackedInt,8) end
        end;
        $53: begin
          ProcNo:=PackedInt; PC:=PackedInt; Line:=ReadWord; Column:=ReadByte;
          if HidePositions then Continue;
          Text('     xpos      code=['); Hex(ProcNo,3); Put(','); Hex(PC,4);
          Text(']  text=['); Decimal(Line,4); Put(','); Decimal(Column,2); Put(']')
        end;
        $54: begin Text('     endmod    modno='); Decimal(PackedInt) end;
        $55: begin Text('     endproc   pno  ='); Decimal(PackedInt) end;
        $56: begin
          Text('     end_CU'); EndLine;
          CompilationUnit;
          Continue
        end;
        $57: Text('     packed');
        $FD: Exit
      else Invalid('unknown symbol tag ',Tag) end;
      EndLine
    until False
  end;

begin
  if (Api.WordCount=0) or Api.HasFlag(Api.Context,'-','h') then begin
    Api.Write(Api.Context,'usage: sk.pas MODULE [-r] [-x]'#10,-1);
    Exit
  end;
  if Api.HasFlag(Api.Context,'-','r') then begin
    WithSuffix(Api,Api.Words[0],'.ref',Path);
    Request.Buffer:=PAnsiChar('REF')
  end else begin
    WithSuffix(Api,Api.Words[0],'.sym',Path);
    Request.Buffer:=PAnsiChar('SYM')
  end;
  Request.Path:=@Path; Request.Count:=0;
  Size:=Api.FileOp(Api.Context,agFind,0,@Request);
  if (Size<20) or (Size>MaxSymbols) then Api.Fail(Api.Context,'Invalid symbol file size: ',Path);
  Used:=0;
  HidePositions:=Api.HasFlag(Api.Context,'-','x');
  Dump;
  Api.FileOp(Api.Context,agClose,0,nil)
end;
end.
