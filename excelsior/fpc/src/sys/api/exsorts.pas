unit ExSorts;
{$mode objfpc}{$modeswitch nestedprocvars}
interface
uses ExKronos;

type
  TIndexCompare = function(I,J: Integer): Integer is nested;
  TIndexSwap = procedure(I,J: Integer) is nested;
  TCompare = function(Context: TExWord; I, J: TExInteger): TExInteger;
  TSwap = procedure(Context: TExWord; I, J: TExInteger);
  TCompareWords = function(A, B: TExWord): TExInteger;

procedure Quick(Context: TExWord; Count: TExInteger; Compare: TCompare; Exchange: TSwap);
procedure QuickW(var A: array of TExWord; Count: TExInteger; Compare: TCompareWords);

procedure SortIndices(Count: Integer; UseHeap: Boolean; Compare: TIndexCompare; Exchange: TIndexSwap);

implementation
uses SysUtils;

procedure Quick(Context: TExWord; Count: TExInteger; Compare: TCompare; Exchange: TSwap);
  function Cmp(I,J: Integer): Integer;
  begin Result := Compare(Context,I,J) end;
  procedure Swap(I,J: Integer);
  begin Exchange(Context,I,J) end;
begin
  SortIndices(Count,False,@Cmp,@Swap);
end;

procedure SortIndices(Count: Integer; UseHeap: Boolean; Compare: TIndexCompare; Exchange: TIndexSwap);
  procedure Sift(Index,Limit: Integer);
  var Child: Integer;
  begin
    while Index<Limit div 2 do begin
      Child := 2*Index+1;
      if (Child+1<Limit) and (Compare(Child,Child+1)<0) then Inc(Child);
      if Compare(Index,Child)>=0 then Exit;
      Exchange(Index,Child);
      Index := Child;
    end;
  end;
  procedure Sort(L, R: TExInteger);
  var I, J, Pivot: TExInteger;
  begin
    I := L;
    J := R;
    Pivot := L + (R-L) div 2;
    repeat
      while Compare(I, Pivot) < 0 do Inc(I);
      while Compare(Pivot, J) < 0 do Dec(J);
      if I <= J then
      begin
        if I <> J then
        begin
          if Pivot = I then Pivot := J
          else if Pivot = J then Pivot := I;
          Exchange(I, J);
        end;
        Inc(I);
        Dec(J);
      end;
    until I > J;
    if L < J then Sort(L, J);
    if I < R then Sort(I, R);
  end;
var K: Integer;
begin
  if Count < 0 then raise ERangeError.Create('Negative sort length');
  if Count<2 then Exit;
  if UseHeap then begin
    for K := Count div 2-1 downto 0 do Sift(K,Count);
    for K := Count-1 downto 1 do begin Exchange(0,K); Sift(0,K) end;
  end else Sort(0,Count-1);
end;

procedure QuickW(var A: array of TExWord; Count: TExInteger; Compare: TCompareWords);
  procedure Sort(L, R: TExInteger);
  var I, J: TExInteger;
      Pivot, Temp: TExWord;
  begin
    I := L;
    J := R;
    Pivot := A[L + (R-L) div 2];
    repeat
      while Compare(A[I], Pivot) < 0 do Inc(I);
      while Compare(Pivot, A[J]) < 0 do Dec(J);
      if I <= J then
      begin
        Temp := A[I];
        A[I] := A[J];
        A[J] := Temp;
        Inc(I);
        Dec(J);
      end;
    until I > J;
    if L < J then Sort(L, J);
    if I < R then Sort(I, R);
  end;
begin
  if (Count < 0) or (Count > Length(A)) then raise ERangeError.Create('Invalid sort length');
  if Count > 0 then Sort(0, Count-1);
end;

end.
