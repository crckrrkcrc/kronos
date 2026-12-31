program UsrAbcTest;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmFile, ExArmArchive, ExArmCopy, ExArmLegacy, ExArmClock, ExArmGrammar,
     UsrFileIO, StdIO, tskArgs, BIO, osKernel;

{ Both monitors work on dicFile's seven-word binary tree. arOpen checks
  the tree and supplies the original, sorted entries. Edits use private
  agSave blocks. A negative source means a changed or inserted entry. }
const
  Path='vvv.abc';
  Age=4*60*60;
  {$ifdef ABC_MISC}
  CreatePrompt='Dictionary not found, create?';
  Suggest='Not found words compared with "';
  NewWord='not found, enter translation:';
  PagePrompt='---------------- press any key for continue ';
  {$else}
  CreatePrompt='Dictionary not found, create?';
  Suggest='Not found words compared with "';
  NewWord='not found, enter translation:';
  PagePrompt='---------------- press any key for continue ';
  {$endif}
type
  TLine=array[0..255] of AnsiChar;
  TNode=record
    Left,Right,KeyAt,KeyWords,TextAt,TextWords,Stamp: LongInt;
  end;
  TSlot=record
    Source,Stamp,Offset: Integer;
  end;

{$I ../../platform/exrpidictbudget.inc}

procedure Run;
var Map: array[0..27299] of TSlot;
    SourceTimes: array[0..27299] of Integer;
    Pattern: TLine;
    Count,Found,Index,Original,Now: Integer;
    Item,Removed: TArmEntry;
    RemovedTime: Integer;
    R: TCopyRequest;
    Dirty,SkipOutput,Recent,Standard: Boolean;
    {$I usrlegacy.inc}

  procedure Print(S: PAnsiChar);
  begin
    StdIO.WriteString(S)
  end;

  procedure BadData;
  begin
    StdIO.Fail('Invalid dictionary: ',Path)
  end;

  function LengthOf(S: PAnsiChar): Integer;
  begin
    Result:=0;
    while S[Result]<>#0 do Inc(Result)
  end;

  procedure CopyText(S: PAnsiChar; Dest: PAnsiChar);
  var I: Integer;
  begin
    I:=0;
    while S[I]<>#0 do begin
      if I=255 then StdIO.Fail('Dictionary entry too long',nil);
      Dest[I]:=S[I]; Inc(I)
    end;
    Dest[I]:=#0
  end;

  procedure Encode(S: PAnsiChar; Dest: PAnsiChar);
  var Req: TCopyRequest;
  begin
    Req.Source:=S;
    BIO.CopyOp(cmEncode,0,@Req);
    CopyText(Req.Target,Dest)
  end;

  procedure Decoded(S: PAnsiChar);
  var Req: TCopyRequest;
  begin
    Req.Source:=S;
    BIO.CopyOp(cmDecode,0,@Req);
    Print(Req.Target)
  end;

  function Compare(A,B: PAnsiChar): Integer;
  begin
    while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
    Result:=Ord(A^)-Ord(B^)
  end;

  function ReadKey: Integer;
  begin
    BIO.CopyOp(cmFlush,0,nil);
    Result:=BIO.CopyOp(cmReadKey,1,nil)
  end;

  function Confirm(Prompt: PAnsiChar): Boolean;
  var K: Integer;
  begin
    Print(Prompt);
    repeat
      K:=ReadKey;
      if (K<0) or (K=27) then Exit(False)
    until K in [Ord('y'),Ord('n')];
    if K=Ord('y') then Print('y'#10) else Print('n'#10);
    Result:=K=Ord('y')
  end;

  function ReadLine(Prompt: PAnsiChar; out Dest: TLine): Boolean;
  var Raw: array[0..767] of AnsiChar;
      Key,N,J: Integer;
  begin
    Print(Prompt); N:=0;
    repeat
      Key:=ReadKey;
      case Key of
        -1,3,27: Exit(False);
        10,13: Break;
        8,127: if N>0 then begin
          Dec(N);
          while (N>0) and ((Ord(Raw[N]) and $C0)=$80) do Dec(N);
          Print(#8' '#8)
        end;
        32..126,128..255: if N<High(Raw) then begin
          Raw[N]:=Chr(Key); StdIO.WriteString(@Raw[N],1); Inc(N)
        end
      end
    until False;
    while (N>0) and (Raw[N-1]=' ') do Dec(N);
    Raw[N]:=#0;
    J:=0;
    while Raw[J]=' ' do Inc(J);
    Encode(@Raw[J],@Dest);
    Print(#10);
    Result:=True
  end;

  procedure FetchEdit(Block: Integer; out E: TArmEntry);
  var Req: TArmFileRequest;
  begin
    Req.Path:=nil; Req.Buffer:=@E; Req.Count:=SizeOf(E);
    if BIO.FileOp(agFetch,Block,@Req)<>SizeOf(E) then BadData
  end;

  procedure Fetch(I: Integer; out E: TArmEntry);
  var Ref: Integer;
  begin
    if Cardinal(I)>=Cardinal(Count) then BadData;
    Ref:=Map[I].Source;
    if Ref>=0 then BIO.FileOp(arEntry,Ref,@E)
    else FetchEdit(-Ref-1,E)
  end;

  { arEntry carries the original bytes. Recover the stamps in the same
    in-order walk. Skip deleted nodes and cap both depth and visit count. }
  procedure Stamps(FileName: PAnsiChar; Expected: Integer; Input: Boolean);
  var
      Page: array[0..4095] of Integer;
      Base,Limit,Size,Stack,Visits,Node,At: Integer;

    function Field(P: Integer): Integer;
    begin
      if Cardinal(P)>=Cardinal(Size) then BadData;
      if (P<Base) or (P>=Limit) then begin
        Base:=P and not High(Page);
        Limit:=Size;
        if Limit-Base>Length(Page) then Limit:=Base+Length(Page);
        ReadAt(FileName,Base*4,@Page,(Limit-Base)*4)
      end;
      Result:=Page[P-Base]
    end;

  begin
    Size:=FileSize(FileName) shr 2;
    Base:=0; Limit:=0; Stack:=0; Visits:=0; Node:=0; At:=0;
    if Cardinal(Expected)>Length(Map) then BadData;
    if Size=0 then begin
      if Expected<>0 then BadData;
      Exit
    end;
    repeat
      if (Cardinal(Node)>Cardinal(Size-7)) or (Size<7) or
         (Stack=Length(Map)) or (Visits>=Size) then BadData;
      Map[Stack].Offset:=Node; Inc(Stack); Inc(Visits);
      Node:=Field(Node);
      if Node<>0 then Continue;
      repeat
        Dec(Stack); Node:=Map[Stack].Offset;
        if Field(Node+5)<>0 then begin
          if At>=Expected then BadData;
          if Input then SourceTimes[At]:=Field(Node+6)
          else Map[At].Stamp:=Field(Node+6);
          Inc(At)
        end;
        Node:=Field(Node+1)
      until (Node<>0) or (Stack=0)
    until Node=0;
    if At<>Expected then BadData
  end;

  procedure Save;
  var Buffer: array[0..16383] of Byte;
      Position,Used,EntryCost,FileBytes: Integer;
      Deleting: Boolean;
      I: Integer;

    procedure Drain;
    begin
      WriteBlock(@Buffer,Used,Path); Used:=0
    end;

    procedure Bytes(Data: PByte; N: Integer);
    begin
      if Used+N>Length(Buffer) then Drain;
      while N>0 do begin Buffer[Used]:=Data^; Inc(Data); Inc(Used); Dec(N) end
    end;

    function Words(Value: PAnsiChar): Integer;
    begin
      Result:=(LengthOf(Value) shr 2)+1
    end;

    { Only the local, balanced layout is recursive. Child links are word
      offsets, with zero used exclusively for missing children. }
    function Layout(L,H: Integer): Integer;
    var Mid: Integer;
    begin
      if L>H then Exit(0);
      Mid:=(L+H) shr 1;
      if not Deleting then Fetch(Mid,Item);
      if not Deleting then Inc(EntryCost,DictionaryEntryCost(LengthOf(@Item.Key),LengthOf(@Item.Value)));
      Result:=Position;
      Map[Mid].Offset:=Position;
      Inc(Position,7+Words(@Item.Key)+Words(@Item.Value));
      Layout(L,Mid-1);
      Layout(Mid+1,H)
    end;

    procedure StringData(S: PAnsiChar);
    var N: Integer;
        Zero: Integer;
    begin
      Zero:=0; N:=LengthOf(S);
      Bytes(PByte(S),N); Bytes(@Zero,4-(N and 3))
    end;

    procedure Emit(L,H: Integer);
    var Mid: Integer;
        Node: TNode;
    begin
      if L>H then Exit;
      Mid:=(L+H) shr 1;
      if not Deleting then Fetch(Mid,Item);
      Node.Left:=0; Node.Right:=0;
      if L<Mid then Node.Left:=Map[(L+Mid-1) shr 1].Offset;
      if H>Mid then Node.Right:=Map[(Mid+1+H) shr 1].Offset;
      Node.KeyAt:=Map[Mid].Offset+7;
      Node.KeyWords:=Words(@Item.Key);
      Node.TextAt:=Node.KeyAt+Node.KeyWords;
      if Deleting then Node.TextWords:=0 else Node.TextWords:=Words(@Item.Value);
      Node.Stamp:=Map[Mid].Stamp;
      Bytes(@Node,SizeOf(Node)); StringData(@Item.Key); StringData(@Item.Value);
      Emit(L,Mid-1);
      Emit(Mid+1,H)
    end;

  begin
    if not Dirty then Exit;
    { dicFile.remove leaves a tombstone at the root of an otherwise empty
      dictionary. Preserve its original strings and modification time. }
    Deleting:=Count=0;
    if Deleting then begin
      for I:=0 to High(Item.Key) do begin
        Item.Key[I]:=Removed.Key[I]; Item.Value[I]:=Removed.Value[I]
      end;
      Map[0].Stamp:=RemovedTime;
      Count:=1
    end;
    Position:=0; Used:=0; EntryCost:=0;
    Layout(0,Count-1);
    FileBytes:=(Position*4+4095) and not 4095;
    if DictionaryIndexCost(FileBytes)+EntryCost>DictionaryBudget then
      StdIO.Fail('dictionary too large',Path);
    CheckIO(Stream(lgCreate,0,PAnsiChar('')),Path);
    CheckIO(Stream(lgReserve,FileBytes),Path);
    Emit(0,Count-1);
    Position:=Position*4;
    while Position and 4095<>0 do begin
      if Used=Length(Buffer) then Drain;
      Buffer[Used]:=0; Inc(Used); Inc(Position)
    end;
    Drain;
    if Deleting then Count:=0;
    CheckIO(Stream(lgPublish,0,PAnsiChar(Path)),Path);
    Dirty:=False
  end;

  function Locate(Key: PAnsiChar; out Position: Integer): Boolean;
  var L,H,M: Integer;
      Candidate: TArmEntry;
  begin
    L:=0; H:=Count;
    while L<H do begin
      M:=(L+H) shr 1;
      Fetch(M,Candidate);
      if Compare(@Candidate.Key,Key)<0 then L:=M+1 else H:=M
    end;
    Position:=L;
    if L=Count then Exit(False);
    Fetch(L,Candidate);
    Result:=Compare(@Candidate.Key,Key)=0
  end;

  procedure Change(const Entry: TArmEntry; At,Stamp: Integer; Exists: Boolean);
  var J: Integer;
      Req: TArmFileRequest;
  begin
    if not Exists then begin
      if Count=Length(Map) then StdIO.Fail('dictionary too large',nil);
      for J:=Count downto At+1 do Map[J]:=Map[J-1];
      Inc(Count)
    end;
    Req.Path:=nil; Req.Buffer:=@Entry; Req.Count:=SizeOf(Entry);
    Map[At].Source:=-1-BIO.FileOp(agSave,0,@Req);
    Map[At].Stamp:=Stamp;
    Dirty:=True
  end;

  function Match(Pattern,Word: PAnsiChar): Boolean;
  var Star,Retry: PAnsiChar;
  begin
    Star:=nil; Retry:=nil;
    while Word^<>#0 do begin
      if Pattern^='*' then begin
        Inc(Pattern); Star:=Pattern; Retry:=Word
      end else if Pattern^=Word^ then begin Inc(Word); Inc(Pattern) end
      else if Star<>nil then begin Inc(Retry); Word:=Retry; Pattern:=Star end
      else Exit(False)
    end;
    while Pattern^='*' do Inc(Pattern);
    Result:=Pattern^=#0
  end;

  function Show(const Entry: TArmEntry; Stamp: Integer): Boolean;
  var Line: TLine;
      P,Space,J: Integer;

    procedure Prefix;
    begin
      P:=0;
      while P<13 do begin Line[P]:=' '; Inc(P) end;
      Line[11]:='|'; P:=13
    end;

    procedure Append(C: AnsiChar);
    var I,Tail,Finish: Integer;
    begin
      if P>=79 then begin
        if Space<30 then begin Line[P]:='-'; Inc(P); Tail:=P end
        else Tail:=Space+1;
        Finish:=P;
        if Space>=30 then Line[Space]:=#0 else Line[P]:=#0;
        Decoded(@Line); Print(#10);
        if Standard then P:=0 else Prefix;
        for I:=Tail to Finish-1 do begin Line[P]:=Line[I]; Inc(P) end;
        Space:=-1;
        for I:=0 to P-1 do if Line[I]=' ' then Space:=I
      end;
      if C=' ' then Space:=P;
      Line[P]:=C; Inc(P)
    end;

  begin
    Result:=False;
    if Recent and (Stamp<Now-Age) then Exit;
    Inc(Found);
    if SkipOutput then Exit;
    P:=0; Space:=-1;
    if Standard then begin Append(' '); Append(' ') end;
    J:=0;
    while Entry.Key[J]<>#0 do begin Append(Entry.Key[J]); Inc(J) end;
    while J<10 do begin Append(' '); Inc(J) end;
    Append(' '); Append('='); Append(' ');
    J:=0;
    while Entry.Value[J]<>#0 do begin Append(Entry.Value[J]); Inc(J) end;
    Line[P]:=#0;
    Decoded(@Line);
    if Standard then Print('$');
    Print(#10);
    if (not Standard) and (Found and 15=0) then begin
      Print(PagePrompt);
      J:=ReadKey;
      Print(#13'                                            '#13);
      if (J<0) or (J=3) then Exit(True);
      Print(#10'                         * * * * * *'#10#10)
    end
  end;

  procedure Search(Pattern: PAnsiChar);
  var I: Integer;
  begin
    for I:=0 to Count-1 do begin
      Fetch(I,Item);
      if Match(Pattern,@Item.Key) and Show(Item,Map[I].Stamp) then Exit
    end
  end;

  procedure WordCommand(Key: PAnsiChar; Delete,Edit: Boolean);
  var At,J: Integer;
      Exists: Boolean;
      Value: TLine;
  begin
    if Delete or Edit then begin
      if not Locate(Key,At) then begin
        Print('Word "'); Decoded(Key); Print('" not found.'#10);
        Exit
      end;
      if not Edit then begin
        Print('Delete word "'); Decoded(Key); Print('", are you sure?');
        if Confirm('') then begin
          Fetch(At,Removed); RemovedTime:=Map[At].Stamp;
          Dec(Count);
          for J:=At to Count-1 do Map[J]:=Map[J+1];
          Dirty:=True
        end;
        Exit
      end;
      Print('Enter new translation:'#10)
    end else begin
      Found:=0;
      Search(Key);
      if Found<>0 then Exit;
      J:=0;
      while (Key[J]<>#0) and (Key[J]<>'*') do Inc(J);
      if Key[J]='*' then begin Print(Suggest); Decoded(Key); Print('".'#10); Exit end;
      Print('Word "'); Decoded(Key); Print('" '); Print(NewWord); Print(#10)
    end;
    if not ReadLine('',Value) or (Value[0]=#0) then Exit;
    Exists:=Locate(Key,At);
    CopyText(Key,@Item.Key); CopyText(@Value,@Item.Value);
    Change(Item,At,osKernel.ClockOp(clkTime,0,nil),Exists)
  end;

  procedure Monitor;
  var Command: TLine;
      I,At: Integer;
      Quit,Edit,Delete: Boolean;
  begin
    repeat
      if not ReadLine('ABC> ',Command) then Exit;
      Quit:=False; Edit:=False; Delete:=False;
      I:=0;
      while Command[I]<>#0 do begin
        if Command[I]<>'/' then begin Inc(I); Continue end;
        Command[I]:=' '; Inc(I);
        while not (Command[I] in [' ',#0]) do begin
          case Command[I] of
            'q': Quit:=True;
            'd': Delete:=True;
            'e': Edit:=True
          else Print('Illegal key "'); StdIO.WriteString(@Command[I],1); Print('".'#10) end;
          Command[I]:=' '; Inc(I)
        end
      end;
      I:=0;
      repeat
        while Command[I]=' ' do Inc(I);
        At:=I;
        while not (Command[I] in [' ',#0]) do Inc(I);
        if At<I then begin
          if Command[I]=' ' then begin Command[I]:=#0; Inc(I) end;
          WordCommand(@Command[At],Delete,Edit)
        end
      until Command[I]=#0;
      Save
    until Quit
  end;

  procedure DateText(Stamp: Integer);
  const Months:PAnsiChar='JanFebMarAprMayJunJulAugSepOctNovDec';
  var D: TArmDate;
      {$I usrgrammaroutput.inc}
  begin
    osKernel.ClockOp(clkUnpack,Stamp,@D);
    Used:=0;
    Decimal(D.Day,2); Put('-');
    Flush;
    if D.Month in [1..12] then StdIO.WriteString(@Months[(D.Month-1)*3],3);
    Put('-'); Decimal(D.Year-1900,2,'0'); Put(' '); Decimal(D.Hour,2);
    Put(':'); Decimal(D.Minute,2,'0'); Put('.'); Decimal(D.Second,2,'0');
    EndLine
  end;

  procedure Merge(FileName: PAnsiChar);
  var Incoming,Previous: TArmEntry;
      InputCount,Added,I,At,J,BaseCount: Integer;
      Pending: TSlot;
      InputPath: array[0..255] of AnsiChar;
      Existing,Take: Boolean;
  begin
    if LengthOf(FileName)>High(InputPath) then StdIO.Fail('dictionary name too long',FileName);
    CopyText(FileName,@InputPath);
    J:=LengthOf(@InputPath);
    while (J>0) and not (InputPath[J-1] in ['.','/']) do Dec(J);
    if (J>0) and (InputPath[J-1]='.') then Dec(J) else J:=LengthOf(@InputPath);
    if J+4>High(InputPath) then StdIO.Fail('dictionary name too long',FileName);
    CopyText('.abc',@InputPath[J]);
    R.Source:=@InputPath;
    if BIO.CopyOp(cmStat,0,@R)=copyMissing then begin
      Print('Dictionary '); Print(FileName); Print(' not found.'#10);
      Exit
    end;
    InputCount:=BIO.FileOp(arSource,0,FileName);
    Stamps(@InputPath,InputCount,True);
    BaseCount:=Count; Added:=0; At:=0;
    for I:=0 to InputCount-1 do begin
      BIO.FileOp(arInput,I,@Incoming);
      while At<BaseCount do begin
        Fetch(At,Previous);
        if Compare(@Previous.Key,@Incoming.Key)>=0 then Break;
        Inc(At)
      end;
      Existing:=False;
      if At<BaseCount then Existing:=Compare(@Previous.Key,@Incoming.Key)=0;
      Take:=True;
      if Existing then begin
        Fetch(At,Previous);
        Take:=Compare(@Previous.Value,@Incoming.Value)<>0;
        if Take then begin
          Print(#27'[H'#27'[J'); Found:=0;
          DateText(Map[At].Stamp);
          Show(Previous,Map[At].Stamp);
          Print(#10); DateText(SourceTimes[I]); Show(Incoming,SourceTimes[I]);
          Take:=not Confirm(#10'  Do you want first translation?')
        end
      end;
      if Take then begin
        if Existing then Change(Incoming,At,SourceTimes[I],True)
        else begin
          Change(Incoming,Count,SourceTimes[I],False);
          Map[Count-1].Offset:=At
        end;
        Inc(Added); Number(Added); Print(#13)
      end
    end;
    { Assign final positions before moving either sorted run. }
    At:=0;
    for I:=BaseCount to Count-1 do begin
      while At<Map[I].Offset do begin
        Map[At].Offset:=At+I-BaseCount;
        Inc(At)
      end;
      Map[I].Offset:=At+I-BaseCount
    end;
    while At<BaseCount do begin
      Map[At].Offset:=At+Count-BaseCount;
      Inc(At)
    end;
    for I:=0 to Count-1 do
      while Map[I].Offset<>I do begin
        J:=Map[I].Offset;
        Pending:=Map[J];
        Map[J]:=Map[I];
        Map[I]:=Pending
      end;
    { Keep the original snapshot alive until the monitor is closed.
      Changed entries reside in the task's private block store. }
    for I:=0 to Original-1 do BIO.FileOp(arKeep,I,nil);
    BIO.FileOp(arFinish,0,nil);
    Save;
    Print(FileName); Print(' '); Number(Added,4); Print(' words'#10)
  end;

  procedure Help;
  begin
    {$ifdef ABC_MISC}
    Print('abc -m {dictionary name}'#10'   пополнение словоря из других словарей'#10+
          'abc -mo {dictionary name}'#10'   пополнение словоря из словарей старого формата'#10+
          'abc -s <pattern>'#10'   распечатка словаря'#10+
          'abc -si <pattern>'#10'   подсчет количества словарных статей'#10#10+
          '   вызов без ключей - переход в монитор'#10'   команды монитора:'#10+
          '     \q выход'#10'     <pattern>\e редактирование статьи'#10+
          '     <pattern>\d удаление статьи'#10)
    {$else}
    Print('abc -m {dictionary name}'#10'   пополнение словоря из других словарей'#10+
          'abc -mo {dictionary name}'#10'   пополнение словоря из словарей старого формата'#10+
          'abc -s <pattern>'#10'   распечатка словаря'#10+
          'abc -si <pattern>'#10'   подсчет количества словарных статей'#10#10+
          '   вызов без ключей - переход в монитор'#10'   команды монитора:'#10+
          '     \q выход'#10'     <pattern>\e редактирование статьи'#10+
          '     <pattern>\d удаление статьи'#10)
    {$endif}
  end;

begin
  if tskArgs.HasFlag('-','h') then begin Help; Exit end;
  R.Source:=Path;
  if BIO.CopyOp(cmStat,0,@R)=copyMissing then begin
    if not Confirm(CreatePrompt) then Exit;
    CreateFile(Path,@Item,0)
  end;
  Original:=BIO.FileOp(arOpen,0,nil);
  Count:=Original;
  if Cardinal(Count)>Length(Map) then BadData;
  for Index:=0 to Count-1 do Map[Index].Source:=Index;
  Now:=osKernel.ClockOp(clkTime,0,nil);
  Dirty:=False; SkipOutput:=False; Recent:=False; Standard:=False;
  if tskArgs.HasFlag('-','m') then begin
    if tskArgs.HasFlag('-','o') or tskArgs.HasFlag('-','t') then begin
      BIO.CopyOp(cmStop,$50,nil); Exit
    end;
    Stamps(Path,Count,False);
    for Index:=0 to tskArgs.WordCount-1 do Merge(tskArgs.WordAt(Index))
  end else if tskArgs.HasFlag('-','s') then begin
    SkipOutput:=tskArgs.HasFlag('-','i');
    Recent:=tskArgs.HasFlag('-','l');
    Standard:=tskArgs.HasFlag('-','t');
    if Recent then Stamps(Path,Count,False);
    Found:=0;
    for Index:=0 to tskArgs.WordCount-1 do begin
      Encode(tskArgs.WordAt(Index),@Pattern);
      Search(@Pattern)
    end;
    Number(Found,4); Print(' words'#10)
  end else begin
    Stamps(Path,Count,False);
    Monitor
  end
end;

begin
  Run
end.
