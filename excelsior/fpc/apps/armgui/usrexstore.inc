{ Each logical line in TextData ends with NUL. The last index entry is a
  sentinel, including when a file contains no lines. The caller's stack
  holds the index and character data, and no guest pointer survives Run. }
function Span(S: PAnsiChar): Integer;
begin
  Result:=0;
  while S[Result]<>#0 do Inc(Result)
end;

procedure CopyText(Dst,Src: PAnsiChar; Capacity: Integer);
var I: Integer;
begin
  I:=0;
  while (I<Capacity-1) and (Src[I]<>#0) do begin Dst[I]:=Src[I]; Inc(I) end;
  Dst[I]:=#0
end;

function LineSize(Line: Integer): Integer;
begin
  if Cardinal(Line)>=Cardinal(Rows) then Exit(0);
  Result:=Start[Line+1]-Start[Line]-1
end;

function At(Line,Col: Integer): AnsiChar;
begin
  if Cardinal(Col)>=Cardinal(LineSize(Line)) then Exit(' ');
  Result:=TextData[Start[Line]+Col]
end;

procedure Fetch(Line: Integer; out S: TLine);
var I,N: Integer;
begin
  N:=LineSize(Line);
  for I:=0 to N-1 do S[I]:=TextData[Start[Line]+I];
  S[N]:=#0
end;

procedure NoRoom;
begin
  StdIO.Fail('NO ROOM IN EDITOR',nil)
end;

procedure Resize(Pos,Remove,Add: Integer);
var I,D: Integer;
begin
  D:=Add-Remove;
  if (Pos<0) or (Add<0) or (Remove<0) or (Pos>Size-Remove) then
    StdIO.Fail('invalid text position',nil);
  if D>Length(TextData)-Size then NoRoom;
  if D>0 then
    for I:=Size-1 downto Pos+Remove do TextData[I+D]:=TextData[I]
  else if D<0 then
    for I:=Pos+Remove to Size-1 do TextData[I+D]:=TextData[I];
  Inc(Size,D)
end;

procedure AddLine(Line: Integer; const S: TLine);
var I,N,Offset: Integer;
begin
  if (Line<0) or (Line>Rows) or (Rows=MaxRows) then NoRoom;
  Offset:=Start[Line]; N:=Span(@S)+1;
  Resize(Offset,0,N);
  for I:=Rows downto Line do Start[I+1]:=Start[I]+N;
  Inc(Rows);
  for I:=0 to N-1 do TextData[Offset+I]:=S[I];
  Modified:=True
end;

procedure Ensure(Line: Integer);
var Empty: TLine;
begin
  Empty[0]:=#0;
  while Line>=Rows do AddLine(Rows,Empty)
end;

procedure SetLine(Line: Integer; const S: TLine);
var I,N,Old: Integer;
begin
  Ensure(Line);
  Old:=LineSize(Line); N:=Span(@S);
  Resize(Start[Line],Old,N);
  for I:=Line+1 to Rows do Inc(Start[I],N-Old);
  for I:=0 to N do TextData[Start[Line]+I]:=S[I];
  Modified:=True
end;

procedure EraseLine(Line: Integer);
var I,N: Integer;
begin
  if Cardinal(Line)>=Cardinal(Rows) then Exit;
  N:=LineSize(Line)+1;
  Resize(Start[Line],N,0);
  Dec(Rows);
  for I:=Line to Rows do Start[I]:=Start[I+1]-N;
  Modified:=True
end;

procedure Load(Name: PAnsiChar; Inserting: Boolean);
var Request: TCopyRequest;
    Page: array[0..4095] of AnsiChar;
    Line: TLine;
    Offset,N,J,Len,Where: Integer;
    C,Sep: AnsiChar;
    Wrapped: Boolean;

  procedure Append;
  begin
    Line[Len]:=#0; AddLine(Where,Line);
    Inc(Where); Len:=0
  end;

begin
  Request.Source:=Name;
  N:=BIO.CopyOp(cmStat,0,@Request);
  if (N<>copyMissing) and (N<>0) then BIO.CopyOp(cmCheck,N,@Request);
  if (N=0) and (Request.Directory or Request.Special or (Cardinal(Request.Size)>MaxText)) then
    StdIO.Fail('cannot edit ',Name);
  if not Inserting then begin
    Start[0]:=0; Rows:=0; Size:=0; Top:=0; Left:=0; X:=0; Y:=0;
    Modified:=False;
    if N=copyMissing then begin
      if tskArgs.HasFlag('-','x') then EOL:=#10 else EOL:=#30;
      Exit
    end
  end else if N=copyMissing then BIO.CopyOp(cmCheck,N,@Request);
  Wrapped:=False; Where:=Y; Sep:=#30; Offset:=0; Len:=0;
  while Offset<Request.Size do begin
    N:=Request.Size-Offset;
    if N>Length(Page) then N:=Length(Page);
    UsrFileIO.ReadAt(Name,Offset,@Page,N);
    Inc(Offset,N);
    for J:=0 to N-1 do begin
      C:=Page[J];
      case C of
        #0,#10,#30: begin Sep:=C; if not Wrapped then Append end;
        #9: repeat
          Line[Len]:=' '; Inc(Len)
        until (Len and 7=0) or (Len=MaxLine);
        #32..#126,#160..#255: begin Line[Len]:=C; Inc(Len) end
      end;
      Wrapped:=Len=MaxLine;
      if Wrapped then Append
    end
  end;
  if Len>0 then Append;
  if not Inserting then begin EOL:=Sep; Modified:=False end
end;

{ cmBeginReplace stages the complete output. Each source and destination
  buffer passed through the call must be word-aligned, even for one byte. }
procedure Store(Name: PAnsiChar; First,Last: Integer; Append: Boolean);
var Request: TCopyRequest;
    Page: array[0..4095] of AnsiChar;
    I,N,Old,From,Bytes: Integer;
    LF: AnsiChar;

  procedure Send;
  begin
    if N=0 then Exit;
    Request.Count:=N; Request.Data:=@Page;
    BIO.CopyOp(cmWrite,0,@Request);
    Inc(Request.Offset,N); N:=0
  end;

begin
  if Name^=#0 then begin StdIO.WriteString('NO OUTPUT FILE NAME'); Exit end;
  if (First<0) or (Last<First) or (Last>=Rows) then begin
    if (Rows=0) and (First=0) then Last:=-1 else Exit
  end;
  LF:=EOL;
  if tskArgs.HasFlag('-','l') and tskArgs.HasFlag('-','f') then LF:=#10;
  if tskArgs.HasFlag('-','n') and tskArgs.HasFlag('-','l') then LF:=#30;
  From:=Start[First]; Bytes:=Start[Last+1]-From;
  Request.Source:=Name; Old:=0;
  if Append then Old:=UsrFileIO.FileSize(Name,16*1024*1024-Bytes);
  BIO.CopyOp(cmBeginReplace,Old+Bytes,@Request);
  Request.Offset:=0; N:=0;
  while Request.Offset<Old do begin
    N:=Old-Request.Offset;
    if N>SizeOf(Page) then N:=SizeOf(Page);
    ReadAt(Name,Request.Offset,@Page,N); Send
  end;
  for I:=From to From+Bytes-1 do begin
    if TextData[I]=#0 then Page[N]:=LF else Page[N]:=TextData[I];
    Inc(N);
    if N=Length(Page) then Send
  end;
  Send;
  BIO.CopyOp(cmCommitReplace,0,@Request)
end;
