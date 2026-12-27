unit Diff;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy;

type
  TBlock = array[0..copyReadChunk-1] of Byte;
  TPath = array[0..8191] of AnsiChar;

function LengthOf(S: PAnsiChar): Integer;
begin
  Result := 0;
  while S[Result]<>#0 do Inc(Result)
end;

procedure CopyBytes(Dest,Source: PAnsiChar; Count: Integer);
var I: Integer;
begin
  for I:=0 to Count-1 do Dest[I] := Source[I]
end;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const
  Hex: array[0..15] of AnsiChar = '0123456789ABCDEF';
  IOFailure = LongInt($80000001);
var
  Request: TCopyRequest;
  Left,Right: TBlock;
  Joined,Prefix,Suffix: TPath;
  Line: array[0..95] of AnsiChar;
  Used,Differences,Rows: Integer;
  Output: array[0..16383] of AnsiChar;
  Pending: Integer;
  Wait,Log,Terminal: Boolean;

  function Op(Code: Integer; Value: Integer=0): Integer;
  begin
    Result := Api.CopyOp(Api.Context,Code,Value,@Request)
  end;

  procedure Text(S: PAnsiChar);
  begin
    Api.Write(Api.Context,S,-1)
  end;

  procedure FlushRows;
  begin
    if Pending>0 then Api.Write(Api.Context,@Output,Pending);
    Pending := 0
  end;

  procedure Error(Path,Name: PAnsiChar; Code: Integer);
  var N,M: Integer;
  begin
    N := LengthOf(Path);
    M := LengthOf(Name);
    if (N>High(Prefix)-3) or (M>High(Suffix)-3) then Api.Fail(Api.Context,'path too long',nil);
    Prefix[0] := '"';
    CopyBytes(@Prefix[1],Path,N);
    Prefix[N+1] := '"'; Prefix[N+2] := ' '; Prefix[N+3] := #0;
    Suffix[0] := ' '; Suffix[1] := '"';
    CopyBytes(@Suffix[2],Name,M);
    Suffix[M+2] := '"'; Suffix[M+3] := #0;
    Request.Source := Prefix;
    Request.Target := Suffix;
    FlushRows; Op(cmFileError,Code)
  end;

  function Size(Path: PAnsiChar; out Bytes: Integer; out Directory: Boolean): Boolean;
  var Code: Integer;
  begin
    Request.Source := Path;
    Code := Op(cmStat);
    if Code<>0 then begin Error(Path,Path,Code); Exit(False) end;
    Bytes := Request.Size;
    Directory := Request.Directory;
    if (Bytes<0) or (Bytes>copyMaxBytes) then begin Error(Path,Path,copyTooLarge); Exit(False) end;
    Result := True
  end;

  function ReadBlock(Path: PAnsiChar; var Block: TBlock; Offset,N: Integer): Boolean;
  var Count: Integer;
  begin
    Request.Source := Path;
    Request.Offset := Offset;
    Request.Count := N;
    Request.Data := @Block;
    Count := Op(cmTryRead);
    if Count=N then Exit(True);
    if Count<0 then Error(Path,Path,Request.Mode)
    else Error(Path,Path,IOFailure);
    Result := False
  end;

  procedure Header(Path: PAnsiChar; Bytes,Width: Integer);
  var N: Integer;
  begin
    Text('[');
    N := Bytes;
    while N>=10 do begin N := N div 10; Dec(Width) end;
    while Width>1 do begin Text(' '); Dec(Width) end;
    Api.WriteNumber(Api.Context,Bytes);
    Text('] '); Text(Path); Text(#10)
  end;

  procedure Put(C: AnsiChar);
  begin
    Line[Used] := C; Inc(Used)
  end;

  procedure Spaces(N: Integer);
  begin
    while N>0 do begin Put(' '); Dec(N) end
  end;

  procedure HexNumber(Value: Cardinal; Width: Integer);
  begin
    if Value shr 20<>0 then begin
      Width := 6;
      if Value shr 24<>0 then Width := 7
    end;
    while Width>0 do begin
      Dec(Width); Put(Hex[(Value shr (Width*4)) and 15])
    end
  end;

  procedure Column(const Data,Other: TBlock; First,N,Width: Integer);
  var I: Integer;
  begin
    for I:=First to First+N-1 do begin
      HexNumber(Data[I],2);
      if Data[I]<>Other[I] then Put('.') else Put(' ')
    end;
    Spaces((Width-N)*3);
    Put('|');
    for I:=First to First+N-1 do
      if Data[I] and 127>=32 then Put(AnsiChar(Data[I])) else Put('_');
    Spaces(Width-N)
  end;

  procedure RowStart(Address: Integer);
  begin
    Used := 0;
    HexNumber(Address,5);
    Put(':'); Put(' ')
  end;

  procedure RowEnd;
  var I: Integer;
  begin
    Put(#10);
    if Terminal then Api.Write(Api.Context,@Line,Used)
    else begin
      if Pending+Used>Length(Output) then FlushRows;
      for I:=0 to Used-1 do Output[Pending+I] := Line[I];
      Inc(Pending,Used)
    end
  end;

  procedure Compare;
  var A,B,Base: PAnsiChar;
      Eof,OtherSize,Offset,Count,J,K,N,Diffs: Integer;
      Directory: Boolean;
  begin
    A := Api.Words[0];
    B := Api.Words[1];
    if not Size(A,Eof,Directory) then Exit;
    Header(A,Eof,6);
    if not Size(B,OtherSize,Directory) then Exit;
    if Directory then begin
      Base := A;
      for J:=0 to LengthOf(A)-1 do if A[J]='/' then Base := @A[J+1];
      N := LengthOf(B);
      if N+1+LengthOf(Base)>High(Joined) then Api.Fail(Api.Context,'path too long',nil);
      CopyBytes(@Joined[0],B,N);
      Joined[N] := '/';
      CopyBytes(@Joined[N+1],Base,LengthOf(Base)+1);
      B := Joined;
      if not Size(B,OtherSize,Directory) then Exit
    end;
    Header(B,OtherSize,6);
    if OtherSize<Eof then Eof := OtherSize;
    Differences := 0;
    Offset := 0;
    while Offset<Eof do begin
      Count := Eof-Offset;
      if Count>copyReadChunk then Count := copyReadChunk;
      if not ReadBlock(A,Left,Offset,Count) then Exit;
      if not ReadBlock(B,Right,Offset,Count) then Exit;
      J := 0;
      while J<Count do begin
        N := Count-J;
        if N>8 then N := 8;
        Diffs := 0;
        for K:=J to J+N-1 do if Left[K]<>Right[K] then Inc(Diffs);
        if Log or (Diffs>0) then begin
          Inc(Differences,Diffs);
          RowStart(Offset+J);
          Column(Left,Right,J,N,8);
          Put(' ');
          if Diffs=0 then Put('|') else Put('#');
          Put(' ');
          Column(Right,Left,J,N,8);
          RowEnd
        end;
        Inc(J,N)
      end;
      Inc(Offset,Count)
    end;
    FlushRows;
    if Differences>0 then begin
      Api.WriteNumber(Api.Context,Differences);
      Text(' differences'#10)
    end
  end;

  procedure Dump;
  var Path: PAnsiChar;
      Offset,Eof,J,N,Count,Key: LongInt;
      Directory: Boolean;
  begin
    Path := Api.Words[0];
    if not Size(Path,Eof,Directory) then Exit;
    Header(Path,Eof,0);
    if not Api.ArgumentNumber(Api.Context,'ofs',Offset) then Offset := 0;
    if Offset<0 then begin Error(Path,Path,copyBadParam); Exit end;
    Rows := 0;
    while Offset<Eof do begin
      Count := Eof-Offset;
      if Count>copyReadChunk then Count := copyReadChunk;
      if not ReadBlock(Path,Left,Offset,Count) then Exit;
      J := 0;
      while J<Count do begin
        N := Count-J;
        if N>16 then N := 16;
        RowStart(Offset+J);
        Column(Left,Left,J,N,16);
        Put('|'); RowEnd;
        Inc(J,N); Inc(Rows);
        if Wait and (Rows=16) then begin
          Rows := 0;
          FlushRows;
          Text('... PRESS A KEY'); Op(cmFlush);
          Key := Op(cmReadKey,1);
          Text(#13);
          if Terminal then Text(#27'[0K');
          Text(#10);
          if (Key=27) or (Key<0) then Exit
        end
      end;
      Inc(Offset,Count)
    end
  end;

begin
  if (Api.WordCount=0) or Api.HasFlag(Api.Context,'-','h') then begin
    Text('   "diff"   dump & compare files utility program   (c) KRONOS'#10+
         'dump:'#10'    diff  file_name [ofs=number] [-hw]'#10+
         'compare:'#10'    diff  file_name1 file_name2 [-hl]'#10+
         '                                     Ned, 19-Dec-89'#10);
    Exit
  end;
  Wait := Api.HasFlag(Api.Context,'-','w');
  Log := Api.HasFlag(Api.Context,'-','l');
  Pending := 0;
  Terminal := Op(cmInteractive)<>0;
  if Terminal then begin Text(#27'[?25l'); Op(cmFlush) end;
  if Api.WordCount>1 then Compare else Dump;
  FlushRows;
  if Terminal then Text(#27'[?25h')
end;
end.
