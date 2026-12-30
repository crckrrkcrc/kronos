program UsrLookup;
{$mode objfpc}{$H+}{$B-}{$J-}
uses UsrFileIO, ExArmArchive, ExArmCopy, StdIO, tskArgs, BIO;

{ dicFile.find treats only '*' as a wildcard. '%' selects the same
  dictionary walk but still matches a literal percent sign. }
function Matches(Pattern,Key: PAnsiChar): Boolean;
var Star,Retry: PAnsiChar;
begin
  Star:=nil;
  while Key^<>#0 do begin
    if Pattern^='*' then begin
      Inc(Pattern);
      Star:=Pattern;
      Retry:=Key
    end else if Pattern^=Key^ then begin
      Inc(Pattern); Inc(Key)
    end else begin
      if Star=nil then Exit(False);
      Inc(Retry);
      Key:=Retry;
      Pattern:=Star
    end
  end;
  while Pattern^='*' do Inc(Pattern);
  Result:=Pattern^=#0
end;

function Compare(A,B: PAnsiChar): Integer;
begin
  while (A^<>#0) and (A^<>'*') and (A^=B^) do begin Inc(A); Inc(B) end;
  if A^='*' then Exit(0);
  Result:=Ord(A^)-Ord(B^)
end;

procedure Decoded(Text: PAnsiChar);
var Request: TCopyRequest;
begin
  Request.Source:=Text;
  BIO.CopyOp(cmDecode,0,@Request);
  StdIO.WriteString(Request.Target)
end;

procedure Lookup(Word: PAnsiChar; Count: Integer);
var
  Entry: TArmEntry;
  I,Order: Integer;
  Pattern,Root: Boolean;

  Node: array[0..6] of LongInt;
  Stack: array[0..32767] of LongInt;
  Top,Pos,Remaining: Integer;
  Page: array[0..1,0..1023] of LongInt;
  Base,Limit: array[0..1] of Integer;
  Recent: Integer;

  procedure Bad;
  begin
    StdIO.Fail('invalid dictionary')
  end;

  procedure ReadWords(At,N: Integer; Dest: Pointer);
  var J: Integer;
  begin
    if (At<0) or (At>Count-N) then Bad;
    { Nodes and strings may occupy separate runs of the dictionary. }
    if (At<Base[Recent]) or (At+N>Limit[Recent]) then begin
      Recent:=1-Recent;
      if (At<Base[Recent]) or (At+N>Limit[Recent]) then begin
        Base[Recent]:=At and not 511;
        Limit[Recent]:=Base[Recent]+Length(Page[Recent]);
        if Limit[Recent]>Count then Limit[Recent]:=Count;
        ReadAt('vvv.abc',Base[Recent]*4,@Page[Recent],(Limit[Recent]-Base[Recent])*4)
      end
    end;
    for J:=0 to N-1 do PLongInt(Dest)[J]:=Page[Recent,At-Base[Recent]+J]
  end;

  procedure ReadText(At,N: Integer; Dest: PAnsiChar);
  var J: Integer;
  begin
    if (N<1) or (N>64) then Bad;
    ReadWords(At,N,Dest);
    for J:=0 to N*4-1 do if Dest[J]=#0 then Exit;
    Bad
  end;

  procedure Show;
  begin
    ReadText(Node[4],Node[5],@Entry.Value);
    Decoded(@Entry.Key);
    StdIO.WriteString(' = ');
    Decoded(@Entry.Value);
    StdIO.WriteString(#10)
  end;

begin
  Pattern:=False;
  I:=0;
  while Word[I]<>#0 do begin
    if Word[I] in ['*','%'] then Pattern:=True;
    Inc(I)
  end;
  Recent:=0;
  for I:=0 to 1 do begin Base[I]:=0; Limit[I]:=0 end;
  { The on-disk links and lengths are in 32-bit words. Keep only the
    current path and two pages, even for dictionaries larger than the heap. }
  Top:=0; Pos:=0; Remaining:=Count div 7;
  Root:=Count<>0;
  while (Pos<>0) or (Top<>0) or Root do begin
    if (Pos<>0) or Root then begin
      if (Remaining=0) or (Pos<0) or (Pos>Count-7) then Bad;
      Root:=False;
      Dec(Remaining);
      ReadWords(Pos,7,@Node);
      ReadText(Node[2],Node[3],@Entry.Key);
      { Only entries sharing the literal prefix can match in both subtrees. }
      Order:=Compare(Word,@Entry.Key);
      if Order<>0 then begin
        if Order<0 then Pos:=Node[0] else Pos:=Node[1];
        Continue
      end;
      if not Pattern then begin
        if Node[5]<>0 then begin Show; Exit end;
        Break
      end;
      if Top=Length(Stack) then Bad;
      Stack[Top]:=Pos; Inc(Top);
      Pos:=Node[0]
    end else begin
      Dec(Top);
      ReadWords(Stack[Top],7,@Node);
      ReadText(Node[2],Node[3],@Entry.Key);
      if (Node[5]<>0) and Matches(Word,@Entry.Key) then Show;
      Pos:=Node[1]
    end
  end;
  if Pattern then Exit;

  Decoded(Word);
  StdIO.WriteString(': ?'#10)
end;

{$ifdef ABC_FILTER}
procedure Scan(Line: PAnsiChar; Count: Integer);
var First: PAnsiChar;
    Ch: AnsiChar;
begin
  while Line^<>#0 do begin
    First:=Line;
    while Line^ in ['A'..'Z','a'..'z',#$C0..#$FF,'*','%'] do begin
      { In KOI8-R the upper-case Cyrillic letters follow the lower-case ones. }
      if Line^ in ['A'..'Z'] then Inc(Line^,32)
      else if Line^>=#$E0 then Dec(Line^,32);
      Inc(Line)
    end;
    Ch:=Line^;
    Line^:=#0;
    if Line<>First then Lookup(First,Count);
    if Ch=#0 then Exit;
    Inc(Line)
  end
end;
{$endif}

procedure Run;
var
  Request: TCopyRequest;
  Buffer: array[0..255] of AnsiChar;
  Count,I,N: Integer;
begin
  Request.Source:='vvv.abc';
  if BIO.CopyOp(cmStat,0,@Request)<>0 then begin
    StdIO.WriteString('Missing vvv.abc');
    BIO.CopyOp(cmStop,1,nil);
    Exit
  end;
  if (Request.Size and 3)<>0 then StdIO.Fail('invalid dictionary');
  Count:=Request.Size shr 2;
  for I:=0 to tskArgs.WordCount-1 do begin
    Request.Source:=tskArgs.WordAt(I);
    BIO.CopyOp(cmEncode,0,@Request);
    { cmDecode reuses the cmEncode buffer. Keep the entire argument locally. }
    N:=0;
    while (N<High(Buffer)) and (Request.Target[N]<>#0) do begin
      Buffer[N]:=Request.Target[N];
      Inc(N)
    end;
    Buffer[N]:=#0;
    {$ifdef ABC_FILTER}
    Scan(@Buffer,Count)
    {$else}
    Lookup(@Buffer,Count)
    {$endif}
  end
end;

begin
  Run
end.
