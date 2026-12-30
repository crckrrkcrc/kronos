program UsrF;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmFile, UsrFileIO, StdIO, tskArgs;

{ src/users/bCad/f.m and src/users/leo/bcad/f.m. PLF and MAIN use
  little-endian 32-bit words. MAIN stores word offsets for nonempty glyphs. }
const
  GlyphCount = 256;
  FirstStroke = 2+2*GlyphCount;
  EmptyAddress = $7FFFFF80;
  Items = 7;

procedure Run;
var Path: PAnsiChar;
    Page: array[0..MaxTransfer div 4-1] of Cardinal;
    Bounds: array[0..GlyphCount-1] of LongInt;
    Width,Height: Cardinal;
    Words,Start,Stop,Pos,Glyph,Last,Offset,I: LongInt;
    Line: array[0..2+Items*11] of AnsiChar;
    Used: Integer;

  function ReadWord: Cardinal;
  begin
    if (Pos<Start) or (Pos>=Stop) then begin
      Start:=Pos;
      Stop:=Words;
      if Stop-Start>Length(Page) then Stop:=Start+Length(Page);
      ReadAt(Path,Start*4,@Page,(Stop-Start)*4)
    end;
    Result:=Page[Pos-Start];
    Inc(Pos)
  end;

  procedure Flush;
  begin
    if Used<>0 then StdIO.WriteString(@Line,Used);
    Used:=0
  end;

  procedure Emit(Value: Cardinal);
  var Digit: Integer;
  begin
    if Used=Length(Line) then Flush;
    if Used=0 then begin
      Line[0]:=#10; Line[1]:=' '; Line[2]:=' ';
      Used:=3
    end;
    Line[Used]:='0';
    for Digit:=8 downto 1 do begin
      Line[Used+Digit]:='0123456789ABCDEF'[1+(Value and 15)];
      Value:=Value shr 4
    end;
    Line[Used+9]:='h'; Line[Used+10]:=',';
    Inc(Used,11)
  end;

begin
  Path:=tskArgs.WordAt(0);
  if Path=nil then Exit;
  Words:=UsrFileIO.FileSize(Path) div 4;
  { Reserve both dimensions, every HIGH and the trailing width table. }
  if Words<2+2*GlyphCount then StdIO.Fail('Invalid PLF: ',Path);
  Pos:=0; Start:=0; Stop:=0;
  Width:=ReadWord;
  Height:=ReadWord;
  for Glyph:=0 to High(Bounds) do begin
    Last:=LongInt(ReadWord);
    if (Last< -1) or (Last>=Words-Pos-(High(Bounds)-Glyph)-GlyphCount) then
      StdIO.Fail('Invalid PLF: ',Path);
    Bounds[Glyph]:=Last;
    Inc(Pos,Last+1)
  end;

  StdIO.WriteString('CONST MAIN = ARRAY OF INTEGER {');
  Used:=0;
  Emit(Width); Emit(Height); Flush;
  Offset:=FirstStroke;
  for Glyph:=0 to High(Bounds) do begin
    if Bounds[Glyph]<0 then Emit(EmptyAddress) else Emit(Offset);
    Emit(Cardinal(Bounds[Glyph]));
    Inc(Offset,Bounds[Glyph]+1)
  end;
  Flush;

  { Use only validated lengths on the second pass. }
  Pos:=2;
  for Glyph:=0 to High(Bounds) do begin
    Inc(Pos);
    for I:=0 to Bounds[Glyph] do Emit(ReadWord)
  end;
  Flush
end;

begin
  Run
end.
