unit ExRpiSK;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;

procedure Run(T: TExTask);

implementation
uses SysUtils, ExBIO, ExStdIO, ExFsWalk, ExTime;

{ src/users/misc/mc/kr/sk.m reads the coSym.d stream and krSym.d access
  descriptors. All words in these files are little-endian 32-bit values. }
procedure Dump(T: TExTask; const Data: TBytes; const Path: string);
const
  Magic = $4D5953FF;
  Version = 5;
  TypeNames: array[$20..$2D] of string = ('enumtype','range','array','openarr',
    'pointer','record','set','proctype','functype','hidden','linkage','dynarr','class','newrange');
var Pos,TypeNo,ImportNo,Tag,N,I,Offset,Vers,Line,Column,ProcNo,PC: Integer;
    S,Name: string;

  procedure Invalid(const Reason: string);
  begin
    raise ECommandError.CreateFmt('%s at byte %d: %s',[Path,Pos,Reason])
  end;

  function ReadByte: Integer;
  begin
    if Pos>=Length(Data) then Invalid('truncated symbol file');
    Result:=Data[Pos];
    Inc(Pos)
  end;

  function ReadWord: Integer;
  begin
    Result:=ReadByte;
    Inc(Result,ReadByte shl 8)
  end;

  function ReadInt: LongInt;
  var Raw: LongWord;
  begin
    if Length(Data)-Pos<4 then Invalid('truncated word');
    Move(Data[Pos],Raw,4);
    Inc(Pos,4);
    Result:=LongInt(LEtoN(Raw))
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

  function Identifier: string;
  var Start: Integer;
  begin
    Start:=Pos;
    while ReadByte<>0 do if Pos-Start>255 then Invalid('identifier too long');
    SetString(Result,PAnsiChar(@Data[Start]),Pos-Start-1);
    Result:=DecodePath(Result)
  end;

  function Base: string;
  var Code: Integer;
  begin
    Code:=PackedInt;
    case Code of
      1: Result:='ADDR';
      2: Result:='WORD';
      3: Result:='INT';
      4: Result:='CHAR';
      5: Result:='REAL';
      6: Result:='BOOL';
      7: Result:='BITS';
      31: Result:='NAN'
    else Result:=IntToHex(Code,3) end
  end;

  function Flags: string;
  var Mask: Cardinal; Bit: Integer;
  begin
    Mask:=Cardinal(PackedInt);
    Result:='{';
    for Bit:=0 to 31 do if Mask and (Cardinal(1) shl Bit)<>0 then begin
      if Length(Result)>1 then Result+=',';
      case Bit of
        0: Result+='var';
        1: Result+='seq';
        2: Result+='RO'
      else Result+=IntToStr(Bit) end
    end;
    Result+='} '
  end;

  function AccessSize: Integer;
  begin
    Result:=PackedInt;
    if (Result<0) or (Result>Length(Data)-Pos) then Invalid('invalid access size')
  end;

  function Value: string;
  const Mode: array[0..11] of string=('loc','loc^','glo','glo^','str','imm',
    'rel','abs','xw','xb','xt','stk');
  var Kind,Level,Number,Disp: Integer;
  begin
    Kind:=ReadInt; Level:=ReadInt; Number:=ReadInt; Disp:=ReadInt;
    if (Kind<0) or (Kind>High(Mode)) then Invalid('invalid address mode');
    Result:=' [ '+Mode[Kind]+' ';
    case Kind of
      0,2,4: Result+=Format('%d,%d',[Level,Disp div 32]);
      1,3: Result+=Format('%d,%d,%d',[Level,Number,Disp div 32]);
      5: Result+=IntToStr(Number);
      7: Result+=Format('%d,%d',[Number,Disp])
    else Result+=IntToStr(Disp div 32) end;
    Result+=' ] '
  end;

  function Access(Size: Integer): string;
  var Count,ModuleNo,Level,Disp,Locals: Integer;
  begin
    Count:=AccessSize;
    if Count<>Size then begin
      Inc(Pos,Count);
      Exit(Format('[ *** %d *** ]',[Count]))
    end;
    if Tag=$35 then begin
      ModuleNo:=ReadInt; Level:=ReadInt; Disp:=ReadInt; Locals:=ReadInt;
      Exit(Format('[ mod=%d lev=%d disp=%d loc_sz=%d ] ',[ModuleNo,Level,Disp,Locals]))
    end;
    Result:=Value;
    if Size=32 then Result+=Value
  end;

  procedure CompilationUnit;
  var Count,Procs,Globals,Pool,Code,Groups,J,Last: Integer;
  begin
    Count:=AccessSize;
    if Count<20 then begin
      T.IO.WriteLn(Format('     [ *** %d *** ]',[Count]));
      Inc(Pos,Count);
      Exit
    end;
    Last:=Pos+Count;
    Procs:=ReadInt; Globals:=ReadInt; Pool:=ReadInt; Code:=ReadInt; Groups:=ReadInt;
    T.IO.WriteLn(Format('     [ prc=%d str=%d ini=%d mg=%d glo_sz=%d tail=%d ]',
      [Procs,Pool,Code,Groups,Globals,Count-20]));
    if Pos=Last then Exit;
    if (Pool<0) or (Code<0) or (Groups<0) or ((Last-Pos) mod 4<>0) or
       (Int64(Pool)+(Int64(Code)+3) div 4+2*Int64(Groups)>(Last-Pos) div 4) then
      Invalid('invalid compilation unit lengths');
    T.IO.Write('     POOL: ');
    for J:=1 to Pool do T.IO.Write(' '+IntToHex(ReadInt,8));
    if Code>0 then begin
      T.IO.Write(#10'     CODE: ');
      for J:=1 to (Code+3) div 4 do T.IO.Write(' '+IntToHex(ReadInt,8))
    end;
    if Groups>0 then begin
      T.IO.Write(#10'     MGLO: ');
      for J:=1 to Groups do begin
        T.IO.Write(' '+IntToStr(ReadInt));
        T.IO.Write(','+IntToStr(ReadInt)+' ')
      end
    end;
    T.IO.WriteLn('');
    Pos:=Last
  end;

  procedure ImportModule(First: Boolean);
  var Language,Prefix: string;
      Stamp,Kind,Size,Y,M,D,H,Mn,Sec: Integer;
  begin
    Name:=Identifier;
    Language:=Identifier;
    Stamp:=PackedInt;
    Kind:=ReadByte;
    if First then case Kind of
      0: Prefix:='DEFINITION ';
      1: Prefix:='IMPLEMENTATION ';
      2: Prefix:=''
    else Prefix:=IntToStr(Kind)+' ' end
    else begin
      Prefix:=IntToHex(ImportNo,3)+'  IMPORT ';
      Inc(ImportNo);
      case Kind of
        0: Prefix+='def ';
        1: Prefix+='imp ';
        2: Prefix+='prog '
      else Prefix+='*'+IntToStr(Kind)+'* ' end
    end;
    if First then Prefix+='MODULE ';
    S:=Format('%-31s',[Prefix+Name+'; ']);
    Size:=AccessSize;
    if Size=8 then begin
      ReadInt;
      S+='[ '+IntToStr(ReadInt)+' ] '
    end else begin
      S+=Format('[ *** %d *** ]',[Size]);
      Inc(Pos,Size)
    end;
    ExTime.Unpack(Stamp,Y,M,D,H,Mn,Sec);
    T.IO.WriteLn(S+Format('(* %s. %.2d-%.2d-%.2d %.2d:%.2d.%.2d *)',
      [Language,D,M,Y mod 100,H,Mn,Sec]))
  end;

  procedure Declaration;
  var LabelText: string;
  begin
    Name:=Identifier;
    case Tag of
      $30: LabelText:='const';
      $33: LabelText:='enum';
      $34: LabelText:='var';
      $35: LabelText:='proc';
      $36: LabelText:='type';
      $37: LabelText:='module';
      $40: LabelText:='parm';
      $41: LabelText:='field';
      $42: LabelText:='method';
    end;
    S+=Format('%-10s',[LabelText]);
    if Tag<>$37 then S+='type ='+Base+' ';
    case Tag of
      $30,$33,$36,$37: S+='modno='+IntToStr(PackedInt);
      $34,$40: S+=Flags;
      $35: S+='pno  ='+IntToStr(PackedInt)
    end;
    if not (Tag in [$36,$37]) then S+=Access(16);
    if Length(S)<55 then S+=StringOfChar(' ',55-Length(S));
    S+=''''+Name+''''
  end;

begin
  Pos:=0;
  if ReadInt<>Magic then Invalid('invalid symbol header');
  Vers:=ReadInt;
  Offset:=ReadInt;
  if (Offset<20) or (Offset>=Length(Data)) then Invalid('invalid symbol offset');
  Pos:=Offset;
  if ReadByte<>$50 then Invalid('missing module header');
  if Vers<>Version then T.IO.WriteLn(Format('WARNING: version %d, expected %d',[Vers,Version]))
  else T.IO.WriteLn('symbol version: '+IntToStr(Vers));
  TypeNo:=32; ImportNo:=1;
  ImportModule(True);
  repeat
    Tag:=ReadByte;
    S:='     ';
    case Tag of
      $20..$29,$2B..$2D: begin
        S:=IntToHex(TypeNo,3)+Format('  %-10s',[TypeNames[Tag]]);
        Inc(TypeNo);
        if Tag=$22 then S+='index='+IntToHex(PackedInt,3)+'  ';
        if Tag in [$21..$23,$25,$26,$28,$2B..$2D] then S+='base ='+Base+' ';
        if Tag in [$21,$2D] then S+=Access(32);
        if Tag=$2B then S+='dim  ='+IntToStr(PackedInt)
      end;
      $2A: begin
        S+='linkage   ptr='+IntToHex(PackedInt,3);
        S+='  base ='+Base
      end;
      $30,$33..$37,$40..$42: Declaration;
      $50: begin ImportModule(False); Continue end;
      $51: begin N:=AccessSize; Inc(Pos,N); S+='strange  '+IntToStr(N) end;
      $52: begin
        N:=ReadByte;
        S+='options ['+IntToStr(N)+']: ';
        for I:=1 to N do S+=' '+IntToHex(PackedInt,8)
      end;
      $53: begin
        ProcNo:=PackedInt; PC:=PackedInt; Line:=ReadWord; Column:=ReadByte;
        if T.Args.Flag('-','x') then Continue;
        S+=Format('xpos      code=[%.3x,%.4x]  text=[%4d,%2d]',[ProcNo,PC,Line,Column])
      end;
      $54: S+='endmod    modno='+IntToStr(PackedInt);
      $55: S+='endproc   pno  ='+IntToStr(PackedInt);
      $56: begin
        T.IO.WriteLn(S+'end_CU');
        CompilationUnit;
        Continue
      end;
      $57: S+='packed';
      $FD: Exit
    else Invalid('unknown symbol tag '+IntToHex(Tag,2)) end;
    T.IO.WriteLn(S)
  until False
end;

procedure ReadSymbols(T: TExTask; out Data: TBytes; out Name: string);
const MaxSymbols = 4*1024*1024;
var F: TExBIO; Paths: TExPaths; Key,Found: string;
begin
  if T.Args.Flag('-','r') then Key:='REF' else Key:='SYM';
  Name:=T.Args.Words[0]+'.'+LowerCase(Key);
  Paths:=TExPaths.Create(T.Files);
  try
    if Paths.GetPaths(T.Env,Key)<>0 then Paths.OpenPaths('.');
    F:=TExBIO.Create(T.Files);
    try
      Check(Paths.Lookup(F,Name,'r',Found),Name);
      if F.IsDirectory or (F.Eof<20) or (F.Eof>MaxSymbols) then
        raise ECommandError.Create('Invalid symbol file size: '+Name);
      SetLength(Data,F.Eof);
      Check(F.Read(Data,Length(Data)),Name);
      if F.IoLen<>Length(Data) then raise ECommandError.Create('Short read: '+Name);
      Check(F.Close,Name)
    finally F.Free end
  finally Paths.Free end;
end;

procedure Run(T: TExTask);
var Data: TBytes; Name: string;
begin
  if (Length(T.Args.Words)=0) or T.Args.Flag('-','h') then begin
    T.IO.WriteLn('usage: sk.pas MODULE [-r] [-x]');
    Exit
  end;
  ReadSymbols(T,Data,Name);
  Dump(T,Data,Name)
end;
end.
