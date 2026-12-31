{ Shared ModelIO and pedModel disk operations. The two formats use
  little-endian 32-bit words. Stack buffers must be word-aligned for BIO. }
type
  TBoardPath = array[0..255] of AnsiChar;
  TLabel16 = array[0..15] of AnsiChar;

procedure Text(S: PAnsiChar);
begin
  StdIO.WriteString(S)
end;

procedure Bad;
begin
  StdIO.Fail('Invalid board model')
end;

procedure Limit;
begin
  StdIO.Fail('Board model too large')
end;

function Matches(A,B: PAnsiChar): Boolean;
begin
  while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
  Result:=A^=B^
end;

procedure LabelCopy(Dst,Src: PAnsiChar);
var I: Integer;
begin
  I:=0;
  while (I<16) and (Src[I]<>#0) do begin Dst[I]:=Src[I]; Inc(I) end;
  while I<=15 do begin Dst[I]:=#0; Inc(I) end
end;

procedure Field(Name: PAnsiChar; Width: Integer=0; Left: Boolean=False);
var N,I: Integer; R: TCopyRequest; Raw: array[0..16] of AnsiChar;
  procedure Pad;
  begin
    if Width>0 then StdIO.WriteString('                 ',Width)
  end;
begin
  N:=0;
  while (N<16) and (Name[N]<>#0) do Inc(N);
  for I:=0 to N-1 do Raw[I]:=Name[I];
  Raw[N]:=#0;
  Dec(Width,N);
  if not Left then Pad;
  R.Source:=@Raw;
  BIO.CopyOp(cmDecode,0,@R);
  Text(R.Target);
  if Left then Pad
end;

procedure PathOf(Stem,Suffix: PAnsiChar; var Path: TBoardPath);
var I: Integer; R: TCopyRequest;
begin
  I:=0;
  while Stem^<>#0 do begin
    if I>=High(Path)-5 then StdIO.Fail('path too long');
    Path[I]:=Stem^; Inc(I); Inc(Stem)
  end;
  while Suffix^<>#0 do begin
    if I>=High(Path) then StdIO.Fail('path too long');
    Path[I]:=Suffix^; Inc(I); Inc(Suffix)
  end;
  Path[I]:=#0;
  R.Source:=@Path;
  BIO.CopyOp(cmDecode,0,@R);
  I:=0;
  while R.Target[I]<>#0 do begin
    if I>=High(Path) then StdIO.Fail('path too long');
    Path[I]:=R.Target[I]; Inc(I)
  end;
  Path[I]:=#0
end;

function ReadWords(Path: PAnsiChar; Dest: PInteger; Capacity: Integer): Integer;
var Offset,Count: Integer;
begin
  Result:=UsrFileIO.FileSize(Path,Capacity*4);
  if Result and 3<>0 then Bad;
  Offset:=0;
  while Offset<Result do begin
    Count:=Result-Offset;
    if Count>copyReadChunk then Count:=copyReadChunk;
    ReadAt(Path,Offset,Dest,Count);
    Inc(Dest,Count div 4); Inc(Offset,Count)
  end;
  Result:=Result div 4
end;

procedure StoreWords(Path: PAnsiChar; Source: PInteger; Count: Integer);
var R: TCopyRequest;
begin
  R.Source:=Path;
  BIO.CopyOp(cmBeginReplace,Count*4,@R);
  R.Offset:=0;
  R.Data:=Source;
  while Count>0 do begin
    R.Count:=Count*4;
    if R.Count>copyChunk then R.Count:=copyChunk;
    BIO.CopyOp(cmWrite,0,@R);
    Inc(R.Offset,R.Count); Inc(R.Data,R.Count); Dec(Count,R.Count div 4)
  end;
  BIO.CopyOp(cmCommitReplace,0,@R)
end;
