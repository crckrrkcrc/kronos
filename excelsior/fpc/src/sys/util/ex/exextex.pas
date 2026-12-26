unit ExExTex;
{$mode objfpc}{$H+}{$B-}
interface
type
  { One byte per editor column, as in exMem. Line indices are zero based. }
  TExLines = array of RawByteString;
procedure Centre(var Line: RawByteString; C0,C1: Integer);
procedure Form(var Lines: TExLines; Par,L0,C0: Integer; var L1,C1: Integer);

implementation
uses SysUtils;

function Letter(C: AnsiChar): Boolean;
begin Result := (Ord(C)>=$C0) or (C in ['a'..'z']) end;

procedure Centre(var Line: RawByteString; C0,C1: Integer);
var I,J,W: Integer;
begin
  if (C0<0) or (C1<C0) or (C1>254) then raise ERangeError.Create('exTex.centre');
  I := 1;
  J := Length(Line);
  while (I<=J) and (Line[I]=' ') do Inc(I);
  while (J>0) and (Line[J]=' ') do Dec(J);
  W := J-I+1;
  if (W<0) or (W>C1-C0+1) then Exit;
  Line := StringOfChar(' ',C0+(C1-C0+1-W) div 2)+Copy(Line,I,W);
end;

procedure Form(var Lines: TExLines; Par,L0,C0: Integer; var L1,C1: Integer);
var
  Output: TExLines;
  Buffer,WordText,S: RawByteString;
  Margin,Width,Words,Used,L,I,J,NextColumn,EndColumn: Integer;

  procedure Flush(Last: Boolean);
  var Extra,Gaps,K,GapIndex: Integer;
      Row: RawByteString;
  begin
    if Words=0 then Exit;
    Row := StringOfChar(' ',Margin);
    Gaps := Words-1;
    GapIndex := 0;
    Extra := Width-Length(Buffer);
    if Last or (Gaps=0) then Row := Row+Buffer
    else
      for K := 1 to Length(Buffer) do
      begin
        Row := Row+Buffer[K];
        if Buffer[K]=' ' then
        begin
          Row := Row+StringOfChar(' ',Extra div Gaps+Ord(GapIndex<Extra mod Gaps));
          Inc(GapIndex);
        end;
      end;
    if Used=Length(Output) then SetLength(Output,Used*2+8);
    Output[Used] := Row;
    Inc(Used);
    if Last then EndColumn := Length(Row);
    Margin := C0;
    Width := C1-C0+1;
    Words := 0;
    Buffer := '';
  end;

  procedure AppendWord(const W: RawByteString);
  var P,N: Integer;
  begin
    if (Words>0) and (Length(Buffer)+1+Length(W)>Width) and
       (Length(W)<=Width) then Flush(False);
    if Words>0 then Buffer := Buffer+' ';
    P := 1;
    while P<=Length(W) do
    begin
      N := Width-Length(Buffer);
      Buffer := Buffer+Copy(W,P,N);
      Inc(P,N);
      Inc(Words);
      if Length(Buffer)=Width then Flush(False);
    end;
  end;

begin
  if (L0<0) or (L1<L0) or (L1>High(Lines)) or (C0<0) or (Par<0) or
     (C1<C0) or (C1<Par) or (C1>254) then raise ERangeError.Create('exTex.form');
  EndColumn := C1;
  Margin := Par;
  Width := C1-Par+1;
  Words := 0;
  Used := 0;
  NextColumn := 1;
  for L := L0 to L1 do
  begin
    S := Lines[L];
    I := NextColumn;
    NextColumn := 1;
    while I<=Length(S) do
    begin
      while (I<=Length(S)) and (S[I]=' ') do Inc(I);
      if I>Length(S) then Break;
      J := I;
      while (I<=Length(S)) and (S[I]<>' ') do Inc(I);
      WordText := Copy(S,J,I-J);
      while (I<=Length(S)) and (S[I]=' ') do Inc(I);
      J := Length(WordText);
      if (I>Length(S)) and (J>2) and (WordText[J]='-') and
         Letter(WordText[J-1]) and (L<L1) then
      begin
        while (NextColumn<=Length(Lines[L+1])) and (Lines[L+1][NextColumn]=' ') do Inc(NextColumn);
        if (NextColumn<=Length(Lines[L+1])) and Letter(Lines[L+1][NextColumn]) then
        begin
          SetLength(WordText,J-1);
          J := NextColumn;
          while (NextColumn<=Length(Lines[L+1])) and (Lines[L+1][NextColumn]<>' ') do Inc(NextColumn);
          WordText := WordText+Copy(Lines[L+1],J,NextColumn-J);
        end;
      end;
      AppendWord(WordText);
    end;
  end;
  Flush(True);
  Delete(Lines,L0,L1-L0+1);
  SetLength(Output,Used);
  if Used>0 then Insert(Output,Lines,L0);
  L1 := L0+Used-1;
  C1 := EndColumn;
end;
end.
