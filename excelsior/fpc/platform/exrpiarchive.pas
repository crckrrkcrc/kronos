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

{$I exrpidictionary.inc}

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
