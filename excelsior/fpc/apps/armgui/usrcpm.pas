program UsrCpm;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, BIO;

procedure Run;
{$I usrtextio.inc}
{$I usrmedia.inc}
const
  Order: array[0..7] of Byte=(0,3,6,1,4,7,2,5);
type
  TExtent=packed record
    User: Byte;
    Name: array[0..10] of Byte;
    Extent,Spare,HighExtent,Records: Byte;
    Blocks: array[0..7] of Word
  end;
  TFile=record
    Name: array[0..12] of AnsiChar;
    User: Byte;
    Parts: array[0..31] of Integer
  end;
var
  Directory: array[0..127] of TExtent;
  Files: array[0..127] of TFile;
  Sector: array[0..255] of Cardinal;
  Count,I,J,Part,Block,S,Bytes,Total,Index: Integer;
  Entry: ^TExtent;
  Name: TName;

  function SectorAt(Logical: Integer): Integer;
  begin
    Result:=((Logical and not 7)+Order[Logical and 7])*1024;
    if Result>ImageSize-1024 then Error('IO error.')
  end;

  procedure Decode;
  var K,L: Integer;
      Extension: Boolean;
      C: AnsiChar;
  begin
    L:=0; Extension:=False;
    for K:=0 to 10 do begin
      C:=Chr(Entry^.Name[K] and 127);
      if C=' ' then Continue;
      if (C<'!') or (C in ['/','\',':','*','?','.']) then Error('bad CP/M name');
      if (K>=8) and (L=0) then Error('empty CP/M name');
      if (K>=8) and not Extension then begin
        Extension:=True;
        Name[L]:='.'; Inc(L)
      end;
      Name[L]:=C; Inc(L);
      Name[L]:=#0
    end;
    if L=0 then Error('empty CP/M name')
  end;

begin
  if Flag('h') or not OpenImage('/dev/dk0',False) then begin
    Print('usage: cpm.250.pas [image=file]  Extract CP/M files from /dev/dk0 into the current directory.'#10);
    Exit
  end;
  for I:=0 to 3 do ReadImage(SectorAt(I),1024,@Directory[I*32]);
  Count:=0;
  for I:=0 to High(Directory) do begin
    Entry:=@Directory[I];
    if Entry^.User>15 then Continue;
    Decode;
    Index:=0;
    while (Index<Count) and
      ((Files[Index].User<>Entry^.User) or not Equal(@Files[Index].Name,@Name)) do Inc(Index);
    if Index=Count then begin
      for J:=0 to Span(@Name) do Files[Index].Name[J]:=Name[J];
      Files[Index].User:=Entry^.User;
      for J:=0 to 31 do Files[Index].Parts[J]:=-1;
      Inc(Count)
    end;
    Part:=Entry^.Extent;
    if (Part>31) or (Entry^.HighExtent<>0) or (Files[Index].Parts[Part]<>-1) or
       (Entry^.Records>128) then Error('bad CP/M extent');
    Files[Index].Parts[Part]:=I
  end;
  { All CP/M user areas share the destination directory. Check the
    complete name set before extracting any extents. }
  for Index:=0 to Count-1 do begin
    for J:=0 to Index-1 do
      if Equal(@Files[J].Name,@Files[Index].Name) then Check(copyDuplicate,@Files[Index].Name);
    Service(cmCanCreate,@Files[Index].Name)
  end;
  for Index:=0 to Count-1 do begin
    Total:=0;
    for Part:=0 to 31 do begin
      I:=Files[Index].Parts[Part];
      if I<0 then Continue;
      if Total<>Part*16384 then Error('missing CP/M extent');
      Inc(Total,Directory[I].Records*128)
    end;
    Print(@Files[Index].Name); Print(#10);
    Service(cmCanCreate,@Files[Index].Name);
    Service(cmResize,nil,Total);
    Bytes:=0;
    while Bytes<Total do begin
      Entry:=@Directory[Files[Index].Parts[Bytes shr 14]];
      Block:=Entry^.Blocks[(Bytes shr 11) and 7];
      if Block<2 then Error('invalid CP/M block');
      S:=Total-Bytes;
      if S>1024 then S:=1024;
      ReadImage(SectorAt(Block*2+((Bytes shr 10) and 1)),S,@Sector);
      WriteBytes(@Sector,S,Bytes);
      Inc(Bytes,S)
    end;
    Service(cmCreate)
  end
end;

begin
  Run
end.
