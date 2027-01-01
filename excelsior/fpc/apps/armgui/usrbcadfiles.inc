{ File selector shared by the draft and plotter font editors. Leave publication
  until the caller has written the entire validated document. }
type
  TFileName=array[0..31] of AnsiChar;
var
  Names: array[0..95] of TFileName;
  NameCount,Current,EntrySize: Integer;
  Entry: TFileName;
  Extension: PAnsiChar;

function TextSize(P: PAnsiChar): Integer;
begin
  Result:=0;
  while P[Result]<>#0 do Inc(Result)
end;

procedure SetName(var Dest: TFileName; P: PAnsiChar);
var I: Integer;
begin
  I:=0;
  while (I<High(Dest)) and (P[I]<>#0) do begin Dest[I]:=P[I]; Inc(I) end;
  Dest[I]:=#0
end;

function MatchesSuffix(P,Suffix: PAnsiChar): Boolean;
var N,I: Integer;
begin
  N:=TextSize(P)-TextSize(Suffix);
  if N<1 then Exit(False);
  for I:=0 to TextSize(Suffix)-1 do
    if P[N+I]<>Suffix[I] then Exit(False);
  Result:=True
end;

function CompleteName: Boolean;
var I,J: Integer;
begin
  I:=TextSize(@Entry);
  Result:=False;
  if (I=0) or (Entry[0]='.') then Exit;
  for J:=0 to I-1 do
    if Entry[J] in [#0..' ','/','\',':','*','?','"','<','>','|'] then Exit;
  if not MatchesSuffix(@Entry,Extension) then begin
    if I+TextSize(Extension)>High(Entry) then Exit;
    J:=0;
    repeat Entry[I]:=Extension[J]; Inc(I); Inc(J) until Extension[J-1]=#0
  end;
  Result:=True
end;

procedure ChooseFile(Suffix,Default: PAnsiChar);
var I,N: Integer;
    Item: TNode;
begin
  Extension:=Suffix;
  NameCount:=0;
  N:=osFiles.OpenDir('.',False);
  for I:=0 to N-1 do begin
    osFiles.ReadDir(I,False,Item);
    if not Item.Directory and (TextSize(Item.Name)<=High(Entry)) and
       MatchesSuffix(Item.Name,Suffix) then begin
      SetName(Names[NameCount],Item.Name);
      Inc(NameCount);
      if NameCount=Length(Names) then Break
    end
  end;
  Current:=-1;
  SetName(Entry,Default);
  EntrySize:=TextSize(@Entry)
end;

procedure FileList(Action: PAnsiChar);
var I,First: Integer;
begin
  Bevel(190,205,344,330);
  Caption(210,315,Black,Action);
  First:=Limit(Current-4,0,High(Names));
  for I:=First to NameCount-1 do begin
    if I>First+4 then Break;
    if I=Current then Bar(194,296-(I-First)*15,340,310-(I-First)*15,Grey);
    Caption(198,296-(I-First)*15,Black,@Names[I])
  end;
  Frame(194,208,340,225,White);
  Caption(197,210,Black,@Entry);
  Bar(197+6*EntrySize,209,201+6*EntrySize,209,Black)
end;

function FileKey(K: Integer): Boolean;
begin
  Result:=False;
  case K of
    135: Current:=NameCount;
    134: Current:=0;
    128: Current:=Limit(Current-1,0,NameCount);
    129: Current:=Limit(Current+1,0,NameCount);
    13: begin Result:=CompleteName; Exit end;
    8,136: begin
      if EntrySize>0 then Dec(EntrySize);
      Entry[EntrySize]:=#0; Exit
    end;
    33..126: begin
      if (EntrySize<High(Entry)) and not (Chr(K) in ['/','\',':','*','?','"','<','>','|']) then begin
        Entry[EntrySize]:=Chr(K); Inc(EntrySize); Entry[EntrySize]:=#0
      end;
      Exit
    end
    else Exit
  end;
  if (Current>=0) and (Current<NameCount) then SetName(Entry,@Names[Current]) else Entry[0]:=#0;
  EntrySize:=TextSize(@Entry)
end;

function LoadBuffer(Name: PAnsiChar; Data: Pointer; LimitBytes: Integer): Integer;
var Req: TCopyRequest;
    N,I: Integer;
begin
  Req.Source:=Name;
  if BIO.CopyOp(cmStat,0,@Req)<>0 then Exit(-1);
  if Cardinal(Req.Size)>Cardinal(LimitBytes) then Exit(-1);
  I:=0;
  while I<Req.Size do begin
    N:=Req.Size-I;
    if N>copyReadChunk then N:=copyReadChunk;
    Req.Data:=PByte(Data)+I; Req.Offset:=I; Req.Count:=N;
    if BIO.CopyOp(cmTryRead,0,@Req)<>N then Exit(-1);
    Inc(I,N)
  end;
  Result:=I
end;

function WriteBuffer(Name: PAnsiChar; Data: Pointer; Size: Integer): Boolean;
var I,N: Integer;
begin
  Result:=False;
  if BIO.FileOp(lgCreate,0,PAnsiChar(''))<>0 then Exit;
  if BIO.FileOp(lgReserve,Size,nil)=0 then begin
    I:=0;
    while I<Size do begin
      N:=Size-I;
      if N>copyReadChunk then N:=copyReadChunk;
      if BIO.FileOp(lgWrite,N,PByte(Data)+I)<>N then Break;
      Inc(I,N)
    end;
    if (I=Size) and (BIO.FileOp(lgPublish,0,Name)=0) then Exit(True)
  end;
  BIO.FileOp(lgClose,0,nil)
end;
