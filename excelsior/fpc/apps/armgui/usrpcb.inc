{ Legacy pedModel boards. Data slots point to the first word of the
  corresponding on-disk record. Type, signal and chip identifiers in
  the file are opaque numbers, not addresses in this command. }
const
  PCBHeader=334; PCBTypes=145; PCBNets=789; PCBChips=666;
  MaxPCBTypes=256;
  MaxPCBNets=2048;
  MaxPCBChips=1024;
  {$ifdef ConvertPCB}
  PCBWords=36000;
  {$else}
  PCBWords=44000;
  {$endif}

var
  P: array[0..PCBWords-1] of LongInt;
  Used,TypeCount,NetCount,ChipCount: Integer;
  Types: array[0..MaxPCBTypes-1] of Integer;
  Nets: array[0..MaxPCBNets-1] of Integer;
  Chips: array[0..MaxPCBChips-1] of Integer;
  NetBase,ChipBase: Integer;

function PCBName(Pos: Integer): PAnsiChar;
begin
  Result:=PAnsiChar(@P[Pos])
end;

function PCBType(Id: Integer): Integer;
var I: Integer;
begin
  for I:=0 to TypeCount-1 do
    if P[Types[I]+5]=Id then Exit(Types[I]);
  Bad; Result:=0
end;

function PCBNet(Id: Integer): Integer;
var I: Integer;
begin
  for I:=0 to NetCount-1 do
    if P[Nets[I]+5]=Id then Exit(Nets[I]);
  Bad; Result:=0
end;

function PadOf(T,No: Integer): Integer;
var I: Integer;
begin
  if Cardinal(No)>=Cardinal(P[T+10]) then Bad;
  Result:=T+11;
  for I:=0 to No-1 do Inc(Result,4+P[Result+3]*3)
end;

function PCBSkip(AtWord,N,Width: Integer): Integer;
begin
  if (N<0) or (N>Length(P)) or (AtWord>Used) or (N*Width>Used-AtWord) then Bad;
  Result:=AtWord+N*Width
end;

procedure PCBIndex(BlockPadded:Boolean=False);
var I,J,T,A,N,Id,Cursor: Integer;

  procedure Require(Count: Integer);
  begin
    if Count>Used-Cursor then Bad
  end;

begin
  Cursor:=0; Require(10);
  if (P[0]<>PCBHeader) or (P[8]<>PCBTypes) then Bad;
  TypeCount:=P[9]; Cursor:=10;
  if Cardinal(TypeCount)>Length(Types) then Bad;
  for I:=0 to TypeCount-1 do begin
    Require(11);
    T:=Cursor; Types[I]:=T;

    for J:=0 to I-1 do if P[Types[J]+5]=P[T+5] then Bad;
    N:=P[T+10];
    if (Cardinal(N)>256) or (P[T]<>10+N*5) then Bad;
    Inc(Cursor,11);
    for J:=0 to N-1 do begin
      Require(4);
      Cursor:=PCBSkip(Cursor+4,P[Cursor+3],3)
    end
  end;
  Require(2); NetBase:=Cursor;
  if P[Cursor]<>PCBNets then Bad;
  NetCount:=P[Cursor+1]; Inc(Cursor,2);
  if Cardinal(NetCount)>Length(Nets) then Bad;
  for I:=0 to NetCount-1 do begin
    Require(9);
    Nets[I]:=Cursor;

    for J:=0 to I-1 do if P[Nets[J]+5]=P[Cursor+5] then Bad;
    Cursor:=PCBSkip(Cursor+9,P[Cursor+8],3)
  end;
  Require(2); ChipBase:=Cursor;
  if P[Cursor]<>PCBChips then Bad;
  ChipCount:=P[Cursor+1]; Inc(Cursor,2);
  if Cardinal(ChipCount)>Length(Chips) then Bad;
  for I:=0 to ChipCount-1 do begin
    Require(10); A:=Cursor; Chips[I]:=A;

    T:=PCBType(P[A+5]); N:=P[A+9];
    if (N<>P[T+10]) or (P[A]<>9+3*N) then Bad;
    Cursor:=PCBSkip(A+10,N,1);
    for J:=0 to N-1 do begin
      Id:=P[A+10+J];
      PCBNet(Id)
    end
  end;
  if Cursor<>Used then begin
    { cds/pedModel.WrModel flushes the complete last 4096-byte buffer.
      Its tail may contain bytes from the preceding block. }
    if not BlockPadded or (Used<>((Cursor+1023) and not 1023)) then Bad;
    Used:=Cursor
  end
end;

procedure PCBLoad(Path: PAnsiChar);
begin
  Used:=ReadWords(Path,@P,Length(P));
  PCBIndex
end;

{ Rotate two adjacent record ranges in place. }
procedure RotatePCB(A,B,C: Integer);
  procedure Flip(L,H: Integer);
  var Tmp: Integer;
  begin
    while L<H do begin
      Tmp:=P[L]; P[L]:=P[H]; P[H]:=Tmp;
      Inc(L); Dec(H)
    end
  end;
begin
  if (A<0) or (A>B) or (B>C) or (C>Used) then Bad;
  Flip(A,B-1); Flip(B,C-1); Flip(A,C-1)
end;

procedure PCBSave(Path: PAnsiChar);
begin
  PCBIndex;
  StoreWords(Path,@P,Used)
end;
