unit ExRpiArchive;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;

procedure RegisterArchiveApps(Loader: TExLoader);

implementation
uses SysUtils, ExFiles, ExFileTypes, ExStdIO, ExDefErrors, ExFsWalk, ExTime, ExKronos,
  ExCodeFormat, ExExCal, ExExMem;

procedure Calculator(T: TExTask);
var Editor: TEditorMemory;
    Line: UTF8String;
    S: RawByteString;
    Word: string;
begin
  if (Length(T.Args.Raw)=0) or ((Length(T.Args.Raw)=1) and (T.Args.Raw[0]='-h')) then begin
    T.IO.WriteLn('usage: excal.pas EXPRESSION');
    Exit
  end;
  Line:='';
  for Word in T.Args.Raw do begin
    if Line<>'' then Line:=Line+' ';
    Line:=Line+Word
  end;
  S:=EncodePath(Line);
  if Length(S)>255 then raise ECommandError.Create('expression longer than 255 bytes');
  Editor:=TEditorMemory.Create;
  try
    Editor.Put(S);
    if not ExExCal.Calculate(Editor) then raise ECommandError.Create('invalid expression');
    T.IO.WriteLn(DecodePath(Editor.Get))
  finally Editor.Free end
end;

{$ifndef EX_BARE_GUI}
procedure Statistics(T: TExTask);
var Name: string; Blocks,FreeBlocks,Files,FreeFiles: Cardinal;
begin
  if T.Args.Flag('-','h') or (Length(T.Args.Words)>1) then begin
    T.IO.WriteLn('usage: stat.pas [mounted directory]');
    Exit
  end;
  Name:='.';
  if Length(T.Args.Words)=1 then Name:=T.Args.Words[0];
  Check(T.Files.VolumeUsage(Name,Blocks,FreeBlocks,Files,FreeFiles),Name);
  T.IO.WriteLn(Format('Max # of blocks: %d, used/free %d/%d',[Blocks,Blocks-FreeBlocks,FreeBlocks]));
  T.IO.WriteLn(Format('Max # of files:  %d, used/free %d/%d',[Files,Files-FreeFiles,FreeFiles]))
end;

{$endif}

{$I exrpilint.inc}

{$ifndef EX_BARE_GUI}
{ In src/users/eugene/m86o/re.m, Main opens the .obj file and closes it
  immediately. Its disassembly procedures have no caller in this revision. }
procedure CheckObject(T: TExTask);
var H: TExHandle; Path: string;
begin
  if Length(T.Args.Words)<>1 then begin T.IO.WriteLn('re <code file name>'); Exit end;
  Path:=T.Args.Words[0]+'.obj';
  Check(T.Files.Open(Path,H),Path);
  Check(T.Files.Close(H),Path)
end;

{$endif}

function ReadData(T: TExTask; const Path: string; MaxSize: Integer=MaxFileBytes): TBytes;
var H: TExHandle; N: Integer;
begin
  Result:=nil;
  Check(T.Files.Open(Path,H),Path);
  try
    Check(T.Files.Size(H,N),Path);
    if (N<0) or (N>MaxSize) then Check(K_too_large,Path);
    SetLength(Result,N);
    if N>0 then begin
      Check(T.Files.Read(H,0,Result,0,N),Path);
      if N<>Length(Result) then Check(K_io_error,Path);
    end;
  finally T.Files.Close(H) end
end;

{$ifndef EX_BARE_GUI}
{ src/users/eugene/i41/rom.m writes complemented words in reverse order
  separated by all-ones fill. Byte opcodes are from sys/cool/visCode.m. }
procedure MakeROM(T: TExTask);
const
  JFL=$19; LGW=$21; NOP=$CB; LIW=$12; ADD=$88; SGW=$31; JBL=$1D;
var Data,Output: TBytes;
    Stem: string;
    Strings,Code,Entry: Cardinal;
    I,Offset: Integer;

  procedure Put(Value: Cardinal);
  begin
    Value:=NtoLE(not Value);
    Move(Value,Output[Offset],4);
    Dec(Offset,8)
  end;

begin
  if T.Args.Flag('-','h') or (Length(T.Args.Words)<>1) then begin
    T.IO.WriteLn('usage: rom.i41.pas NAME   convert NAME.cod to NAME.rom');
    Exit
  end;
  Stem:=T.Args.Words[0];
  Data:=ReadData(T,Stem+'.cod',8192);
  if (Length(Data)<68) or (Length(Data) mod 4<>0) then raise ECommandError.Create('invalid code size');
  Strings:=WordAt(Data,3);
  Code:=WordAt(Data,4);
  if (Strings>2032) or (Code=0) or (Code>2032-Strings) or (16+Strings+Code>Length(Data) div 4) then
    raise ECommandError.Create('invalid code layout');
  Entry:=WordAt(Data,16+Strings);
  if Entry>=Code*4 then raise ECommandError.Create('invalid entry point');
  SetLength(Output,16384);
  FillChar(Output[0],Length(Output),$FF);
  Offset:=Length(Output)-8;
  Put(JFL or (((Code+Strings)*4-3) shl 8));
  for I:=17+Strings to 15+Strings+Code do Put(WordAt(Data,I));
  for I:=16 to 15+Integer(Strings) do Put(WordAt(Data,I));
  Put(LGW or (NOP shl 16) or (Cardinal(LIW) shl 24));
  Put(Code);
  Put(ADD or (SGW shl 8) or (1 shl 16) or (Cardinal(JBL) shl 24));
  Put((Code+Strings+3)*4+2-Entry);
  Check(T.Files.CreateData(Stem+'.rom',Output,Length(Output)),Stem+'.rom')
end;

{$endif}

procedure BadData;
begin
  raise ECommandError.Create('invalid dictionary')
end;

function Field(const Data: TBytes; Offset: Integer): Integer;
begin
  if (Offset<0) or (Offset>Length(Data)-4) then BadData;
  Move(Data[Offset],Result,4)
end;

{ dicFile.m uses word offsets into a binary tree of seven-word nodes.
  Keep a bounded, iterative walk for user-supplied trees. }
function TextAt(const Data: TBytes; Pos,Words: Integer): RawByteString;
var N: Integer;
begin
  if (Words<0) or (Words>64) or (Pos<0) or (Pos>Length(Data) div 4-Words) then BadData;
  N:=0;
  while (N<Words*4) and (Data[Pos*4+N]<>0) do Inc(N);
  if N=Words*4 then BadData;
  SetString(Result,PAnsiChar(@Data[Pos*4]),N)
end;

type
  TEntry = record Key,Value: RawByteString end;
  TEntries = array of TEntry;

const DictionaryBudget=16*1024*1024;

procedure Reserve(var Budget: Integer; Amount: Integer);
begin
  if (Amount<0) or (Amount>Budget) then Check(K_too_large,'dictionary');
  Dec(Budget,Amount)
end;

function Entries(T: TExTask; const Name: string; Legacy: Boolean; Budget: Integer): TEntries;
const Roots = 117;  { vocVoc.dummy = 164b }
var Index,Keys,Translations,Seen: TBytes;
    Pending: array of Integer;
    N,I,Node,Count: Integer;
    Item: TEntry;

  function Load(const Ext: string): TBytes;
  begin
    Result:=ReadData(T,Name+Ext,Budget);
    Reserve(Budget,Length(Result))
  end;

  function LegacyText(const Data: TBytes; Pos,Limit: Integer): RawByteString;
  var L: Integer;
  begin
    if (Pos<0) or (Pos>=Length(Data)) then BadData;
    L:=0;
    while (Pos+L<Length(Data)) and (Data[Pos+L]<>30) do begin
      if L>=Limit then BadData;
      Inc(L)
    end;
    if Pos+L>=Length(Data) then BadData;
    SetString(Result,PAnsiChar(@Data[Pos]),L)
  end;

  procedure Push(P: Integer);
  begin
    if P=0 then Exit;
    if not Legacy then begin
      if (P<0) or (P>Length(Index) div 4-7) then BadData;
      P:=P*4
    end else if (P<Roots*4) or (P>Length(Index)-16) or (P mod 4<>0) then BadData;
    if Seen[P div 4]<>0 then BadData;
    if N=Length(Pending) then SetLength(Pending,N*2+32);
    Pending[N]:=P;
    Inc(N);
    Seen[P div 4]:=1
  end;

begin
  Result:=nil;
  Pending:=nil;
  N:=0; Count:=0;
  if Legacy then begin
    Index:=Load('.x');
    Keys:=Load('.r');
    Translations:=Load('.t');
  end else Index:=Load('.abc');
  if Length(Index) mod 4<>0 then BadData;
  { Reserve space for the visit map and a growing stack, including relocation. }
  Reserve(Budget,Length(Index) div 4+Length(Index)*3+256);
  SetLength(Seen,Length(Index) div 4);
  if Legacy then begin
    for I:=Roots-1 downto 0 do Push(Field(Index,I*4))
  end else if Length(Index)>0 then begin
    if Length(Index)<28 then BadData;
    SetLength(Pending,32);
    Pending[0]:=0; N:=1; Seen[0]:=1
  end;
  while N>0 do begin
    ExCheckpoint;
    Node:=Pending[N-1];
    if Seen[Node div 4]=1 then begin
      Seen[Node div 4]:=2;
      Push(Field(Index,Node));
      Continue
    end;
    Dec(N);
    Push(Field(Index,Node+4));
    { Even a repeated reference to one legacy string creates a fresh copy.
      Include string headers, entry storage and the array growth peak. }
    Reserve(Budget,2*256+128+4*SizeOf(TEntry));
    if Legacy then begin
      if Field(Index,Node+12)<0 then Continue;
      Item.Key:=LegacyText(Keys,Field(Index,Node+8),79);
      Item.Value:=LegacyText(Translations,Field(Index,Node+12),255)
    end else begin
      if Field(Index,Node+20)=0 then Continue;
      Item.Key:=TextAt(Index,Field(Index,Node+8),Field(Index,Node+12));
      Item.Value:=TextAt(Index,Field(Index,Node+16),Field(Index,Node+20));
    end;
    if (Item.Key='') or ((not Legacy) and (Count>0) and (Item.Key<=Result[Count-1].Key)) then BadData;
    if Count=Length(Result) then SetLength(Result,Count*2+32);
    Result[Count]:=Item; Inc(Count)
  end;
  SetLength(Result,Count)
end;

function Footprint(const List: TEntries): Integer;
var E: TEntry;
begin
  Result:=0;
  for E in List do Inc(Result,SizeOf(TEntry)+128+Length(E.Key)+Length(E.Value))
end;

function EncodeDictionary(const List: TEntries; Stamp: Integer): TBytes;
var Data: TBytes; Size,I: Integer;

  function Add(Lo,Hi: Integer): Integer;
  var Mid,Offset: Integer;
      Node: array[0..6] of Integer;
  begin
    if Lo>Hi then Exit(0);
    Mid:=(Lo+Hi) div 2;
    Offset:=Size;
    Result:=Offset div 4;
    Inc(Size,SizeOf(Node));
    Node[2]:=Size div 4;
    Node[3]:=Length(List[Mid].Key) div 4+1;
    Move(List[Mid].Key[1],Data[Size],Length(List[Mid].Key));
    Inc(Size,Node[3]*4);
    Node[4]:=Size div 4;
    Node[5]:=Length(List[Mid].Value) div 4+1;
    if List[Mid].Value<>'' then Move(List[Mid].Value[1],Data[Size],Length(List[Mid].Value));
    Inc(Size,Node[5]*4);
    Node[6]:=Stamp;
    Node[0]:=Add(Lo,Mid-1);
    Node[1]:=Add(Mid+1,Hi);
    Move(Node,Data[Offset],SizeOf(Node))
  end;

begin
  Size:=0;
  for I:=0 to High(List) do begin
    Inc(Size,28+4*(2+Length(List[I].Key) div 4+Length(List[I].Value) div 4));
    if Size>MaxFileBytes then Check(K_too_large,'vvv.abc')
  end;
  SetLength(Data,Size);
  Size:=0;
  Add(0,High(List));
  Result:=Data
end;

procedure Dictionary(T: TExTask);
const Path = 'vvv.abc';
var List,Source: TEntries;
    Name: string;
    Entry: TEntry;
    Key: RawByteString;
    Old: Boolean;
    At,Count,Used,Budget: Integer;
    Merged: TEntries;
    H: TExHandle;
    Data: TBytes;
    Answer: array[0..0] of Byte;

  procedure Append(const Value: TEntry);
  begin
    Merged[Used]:=Value;
    Inc(Used)
  end;

  procedure Add;
  begin
    while (At<Length(List)) and (List[At].Key<Entry.Key) do begin
      Append(List[At]); Inc(At)
    end;
    if (At<Length(List)) and (List[At].Key=Entry.Key) then begin
      Append(List[At]); Inc(At);
      if Old then begin
        if Merged[Used-1].Value=Entry.Value then Exit;
        T.IO.WriteLn(DecodePath(Entry.Key));
        T.IO.WriteLn('  '+DecodePath(Merged[Used-1].Value));
        T.IO.WriteLn('  '+DecodePath(Entry.Value));
        T.IO.Write('     first?');
        repeat
          if T.IO.Read(Answer)=0 then raise ECommandError.Create('missing answer')
        until Answer[0] in [Ord('y'),Ord('n')];
        T.IO.WriteLn('');
        if Answer[0]=Ord('y') then Exit
      end;
      Merged[Used-1].Value:=Entry.Value
    end else Append(Entry);
    Inc(Count)
  end;

begin
  if T.Args.Flag('-','h') then begin
    T.Env.Get('NAME',Name);
    T.IO.WriteLn('usage: '+Name+' -c | -m [-o] NAME ... | PATTERN');
    Exit
  end;
  if T.Args.Flag('-','c') then begin
    Check(T.Files.CreateData(Path,nil,0),Path);
    Exit
  end;
  List:=Entries(T,'vvv',False,DictionaryBudget);
  if T.Args.Flag('-','m') then begin
    Old:=T.Args.Flag('-','o');
    for Name in T.Args.Words do begin
      Count:=0; At:=0; Used:=0;
      Budget:=DictionaryBudget-Footprint(List);
      Reserve(Budget,Length(List)*SizeOf(TEntry));
      Source:=Entries(T,ChangeFileExt(Name,''),Old,Budget);
      Reserve(Budget,Footprint(Source)+Length(Source)*SizeOf(TEntry));
      SetLength(Merged,Length(List)+Length(Source));
      for Entry in Source do begin
        ExCheckpoint;
        if (Used>0) and (Entry.Key<=Merged[Used-1].Key) then BadData;
        Add
      end;
      while At<Length(List) do begin Append(List[At]); Inc(At) end;
      SetLength(Merged,Used);
      List:=Merged; Merged:=nil; Source:=nil;
      T.IO.WriteLn(Format('%8s %4d words',[Name,Count]))
    end;
    if Length(T.Args.Words)=0 then Exit;
    if Footprint(List)>DictionaryBudget div 2 then Check(K_too_large,Path);
    Data:=EncodeDictionary(List,ExTime.SysTime(T.Kernel,tuSec));
    Check(T.Files.OpenWriter(Path,H),Path);
    try Check(T.Files.Rewrite(H,Data,Length(Data)),Path)
    finally T.Files.Close(H) end
  end else if Length(T.Args.Words)>0 then begin
    Key:=EncodePath(T.Args.Words[0]);
    for Entry in List do
      if Matches(Key,Entry.Key) then T.IO.WriteLn(DecodePath(Entry.Key)+' = '+DecodePath(Entry.Value))
  end
end;

procedure RegisterArchiveApps(Loader: TExLoader);
begin
  Loader.RegisterModule('excal.pas',[],0,nil,nil,@Calculator);
  Loader.RegisterModule('abc_t.pas',[],0,nil,nil,@Dictionary);
  Loader.RegisterModule('abc_old_t.pas',[],0,nil,nil,@Dictionary);
  {$ifndef EX_BARE_GUI}
  Loader.RegisterModule('re.m86o.pas',[],0,nil,nil,@CheckObject);
  Loader.RegisterModule('stat.pas',[],0,nil,nil,@Statistics);
  Loader.RegisterModule('rom.i41.pas',[],0,nil,nil,@MakeROM);
  {$endif}
  Loader.RegisterModule('lint.pas',[],0,nil,nil,@ExtractLint)
end;

end.
