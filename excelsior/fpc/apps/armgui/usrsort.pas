program UsrSort;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, BIO, tskArgs, StdIO;

procedure Usage;
begin
  StdIO.WriteString('  "sort"  file sorting utility program (c) KRONOS'#10+
    'usage:'#10+
    '   sort [-haA] [+h] file_name'#10+
    'writes sorted file to standard output'#10+
    '    -a   lexical order sorting'#10+
    '    -A   lexical order sorting;'#10+
    '         small and capital letters are equal'#10+
    '    +h   heap  sorting'#10+
    '   else  quick sorting'#10+
    '                                   Ned, Dec 13 90'#10)
end;

procedure Run;
const
  { Sorts.m: the 32 lower-case Russian letters in KOI8-R alphabetic order.
    The upper-case codes are 32 higher. The two forms of yo keep their ranks. }
  Alphabet: array[0..31] of Byte=(
    193,194,215,199,196,197,214,218,201,202,203,204,205,206,207,208,
    210,211,212,213,198,200,195,222,219,221,223,217,216,220,192,209);
var
  { Pointers grow from the front and zero-terminated text from the back.
    Leave room in the 512 KiB user stack for input and quicksort calls. }
  Lines: array[0..448*1024 div SizeOf(PAnsiChar)-1] of PAnsiChar;
  Rank: array[0..255] of Byte;
  Used,I: Integer;
  Request: TCopyRequest;

  procedure SetOrder;
  var K: Integer;
      Fold: Boolean;
  begin
    for K:=0 to High(Rank) do Rank[K]:=K;
    Fold:=tskArgs.HasFlag('-','A');
    if not Fold and not tskArgs.HasFlag('-','a') then Exit;
    if Fold then
      for K:=Ord('a') to Ord('z') do Rank[K]:=K-32;
    for K:=0 to High(Alphabet) do begin
      Rank[Alphabet[K]+32]:=192+K;
      if Fold then Rank[Alphabet[K]]:=192+K else Rank[Alphabet[K]]:=224+K
    end
  end;

  procedure ReadLines;
  var Input: array[0..4095] of Byte;
      Line: array[0..256] of AnsiChar;
      Pos,Available,N,Free,Status: Integer;

    procedure SaveLine;
    var Start,Size,J: Integer;
    begin
      Line[N]:=#0;
      { Strings.len stops at the first zero even if BIO read more bytes. }
      Size:=0;
      while Line[Size]<>#0 do Inc(Size);
      Start:=0;
      while Line[Start]=' ' do Inc(Start);
      Size:=Size-Start+1;
      Dec(Free,Size);
      if Free<(Used+1)*SizeOf(PAnsiChar) then StdIO.Fail('sort: too much text');
      Lines[Used]:=PAnsiChar(@Lines)+Free;
      for J:=0 to Size-1 do Lines[Used][J]:=Line[Start+J];
      Inc(Used);
      N:=0
    end;

  begin
    Used:=0;
    Free:=SizeOf(Lines);
    Request.Source:=tskArgs.WordAt(0);
    Status:=BIO.CopyOp(cmStat,0,@Request);
    if Status<>0 then BIO.CopyOp(cmCheck,Status,@Request);
    BIO.OpenInput(Request.Source);
    N:=0;
    repeat
      Available:=BIO.ReadInput(@Input,SizeOf(Input));
      for Pos:=0 to Available-1 do
        if Input[Pos] in [10,30] then SaveLine
        else begin
          Line[N]:=AnsiChar(Input[Pos]);
          Inc(N);
          { BIO.getstr returns a full 256-byte record without consuming
            the next byte. An immediately following separator is an empty line. }
          if N=High(Line) then SaveLine
        end
    until Available=0;
    if N>0 then SaveLine;
    BIO.CloseInput
  end;

  function Compare(A,B: PAnsiChar): Integer;
  begin
    while (A^<>#0) and (Rank[Ord(A^)]=Rank[Ord(B^)]) do begin Inc(A); Inc(B) end;
    Result:=Rank[Ord(A^)]-Rank[Ord(B^)]
  end;

  procedure Swap(A,B: Integer);
  var Temp: PAnsiChar;
  begin
    Temp:=Lines[A]; Lines[A]:=Lines[B]; Lines[B]:=Temp
  end;

  procedure Quick(Left,Right: Integer);
  var L,R: Integer;
      Pivot: PAnsiChar;
  begin
    while Left<Right do begin
      L:=Left;
      R:=Right;
      { The pointer stays valid when the middle element changes position. }
      Pivot:=Lines[(Left+Right) shr 1];
      repeat
        while Compare(Lines[L],Pivot)<0 do Inc(L);
        while Compare(Pivot,Lines[R])<0 do Dec(R);
        if L<=R then begin
          Swap(L,R);
          Inc(L); Dec(R)
        end
      until L>R;
      { Recurse only into the smaller partition to bound stack depth. }
      if R-Left<Right-L then begin
        if Left<R then Quick(Left,R);
        Left:=L
      end else begin
        if L<Right then Quick(L,Right);
        Right:=R
      end
    end
  end;

  procedure Heap;
  var Root,Limit: Integer;

    procedure Sift(Parent: Integer);
    var Child: Integer;
    begin
      while Parent<Limit shr 1 do begin
        Child:=2*Parent+1;
        if (Child+1<Limit) and (Compare(Lines[Child],Lines[Child+1])<0) then Inc(Child);
        if Compare(Lines[Parent],Lines[Child])>=0 then Exit;
        Swap(Parent,Child);
        Parent:=Child
      end
    end;

  begin
    Limit:=Used;
    for Root:=(Limit shr 1)-1 downto 0 do Sift(Root);
    while Limit>1 do begin
      Dec(Limit);
      Swap(0,Limit);
      Sift(0)
    end
  end;

begin
  if tskArgs.HasFlag('-','h') or (tskArgs.WordCount=0) then begin
    Usage;
    Exit
  end;
  SetOrder;
  ReadLines;
  if tskArgs.HasFlag('+','h') then Heap else Quick(0,Used-1);
  for I:=0 to Used-1 do begin
    Request.Source:=Lines[I];
    BIO.CopyOp(cmDecode,0,@Request);
    StdIO.WriteString(Request.Target);
    StdIO.WriteString(#10,1)
  end
end;

begin
  Run
end.
