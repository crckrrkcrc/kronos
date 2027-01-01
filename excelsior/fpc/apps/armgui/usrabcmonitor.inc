{ tools/abc_screen.inc adapts both archived ABC variants to the same
  dicFile monitor. A bounded sorted list represents abcBuf's queue. }
const
  Path='vvv.abc';
  Session='.ABC.SAVE';
  Signature='abc v2.5.0 /11-Mar-89/ (c) KRONOS';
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
    Count,Found,Index,Original,Used,Depth,Row: Integer;
    Item,Removed: TArmEntry;
    RemovedTime: Integer;
    R: TCopyRequest;
    Dirty,Done: Boolean;
    History: array[0..19] of TArmEntry;
    Marks: array[0..20] of AnsiChar;
    Queue: array[0..511,0..79] of AnsiChar;
    OutputName,Command,Pattern: TLine;

  {$I usrlegacy.inc}
  {$I usrabcwords.inc}
  {$I usrabcwrite.inc}
  {$I usrabcindex.inc}

  procedure Clear;
  begin
    Print(#27'[H'#27'[JABC   English / Russian    vvv.abc'#27'[24;1H'+
          'word  * % search    word/e edit   word/d delete   word/b buffer   /? help   /q'+
          #27'[3;1H');
    Found:=0; Row:=2
  end;

  procedure BadSession;
  begin
    StdIO.Fail('Cannot restore .ABC.SAVE')
  end;

  function Blocked(Name: PAnsiChar): Boolean;
  begin
    Result:=(Compare(Name,Path)=0) or (Compare(Name,Session)=0)
  end;

  procedure AddToQueue(S: PAnsiChar);
  var I,J: Integer;
  begin
    if S^=#0 then Exit;
    if LengthOf(S)>79 then begin Print('Maximum 79 characters'); Exit end;
    I:=0;
    while (I<Depth) and (Compare(@Queue[I],S)<0) do Inc(I);
    if (I<Depth) and (Compare(@Queue[I],S)=0) then Exit;
    if Depth=Length(Queue) then begin Print('Out of memory'); Exit end;
    for J:=Depth downto I+1 do Queue[J]:=Queue[J-1];
    CopyText(S,@Queue[I]); Inc(Depth);
    Print('Buffered '); Decoded(S)
  end;

  procedure Suspend;
  var State: array[0..53247] of AnsiChar;
      Pos,I: Integer;
    procedure Append(S: PAnsiChar);
    var N,J: Integer;
    begin
      N:=LengthOf(S);
      if N>=Length(State)-Pos then StdIO.Fail('Cannot write session');
      for J:=0 to N-1 do begin
        if S[J]=#30 then StdIO.Fail('Cannot write session');
        State[Pos]:=S[J]; Inc(Pos)
      end;
      State[Pos]:=#30; Inc(Pos)
    end;
  begin
    Pos:=0; Append(Signature); Append(@OutputName);
    for I:=0 to 19 do begin
      if I<Used then begin Append(@History[I].Key); Append(@History[I].Value) end
      else begin Append(''); Append(''); Marks[I]:=' ' end
    end;
    Marks[20]:=#0; Append(@Marks);
    for I:=0 to Depth-1 do Append(@Queue[I]);
    CreateFile(Session,@State,Pos); Done:=True
  end;

  procedure Resume;
  var State: array[0..53247] of AnsiChar;
      P,I,N: Integer;
      Field: TLine;
    procedure Next(Dest: PAnsiChar);
    var J: Integer;
    begin
      J:=0;
      while (P<N) and (State[P]<>#30) do begin
        if (State[P]=#0) or (J>=255) then BadSession;
        Dest[J]:=State[P]; Inc(J); Inc(P)
      end;
      if P=N then BadSession;
      Inc(P); Dest[J]:=#0
    end;
  begin
    R.Source:=Session;
    if BIO.CopyOp(cmStat,0,@R)=copyMissing then Exit;
    N:=FileSize(Session,SizeOf(State));
    P:=0; ReadAt(Session,0,@State,N);
    Next(@Field);
    if (Compare(@Field,Signature)<>0) and (Compare(@Field,'ABC-FPC-1')<>0) then BadSession;
    Next(@OutputName);
    if Blocked(@OutputName) then BadSession;
    if Compare(@Field,Signature)=0 then begin
      for I:=0 to 19 do begin
        Next(@History[I].Key); Next(@History[I].Value);
        if History[I].Key[0]<>#0 then Used:=I+1
      end;
      Next(@Field);
      if LengthOf(@Field)<>20 then BadSession;
      for I:=0 to 19 do Marks[I]:=Field[I]
    end;
    while P<N do begin
      Next(@Field);
      if (Field[0]=#0) or (LengthOf(@Field)>79) or (Depth=Length(Queue)) then BadSession;
      AddToQueue(@Field)
    end;
    if OutputName[0]<>#0 then FileSize(@OutputName,copyMaxBytes);
    R.Source:=Session;
    CheckIO(BIO.CopyOp(cmUnlink,0,@R),Session)
  end;

  procedure LogEntry(const Entry: TArmEntry);
  var Line: array[0..513] of AnsiChar;
      N,K,Old: Integer;
      Page: array[0..4095] of Byte;
  begin
    N:=LengthOf(@Entry.Key);
    for K:=0 to N-1 do Line[K]:=Entry.Key[K];
    Line[N]:=' '; Line[N+1]:='='; Line[N+2]:=' '; Inc(N,3);
    K:=0;
    while Entry.Value[K]<>#0 do begin Line[N]:=Entry.Value[K]; Inc(N); Inc(K) end;
    Line[N]:=#30; Inc(N);
    Old:=FileSize(@OutputName,copyMaxBytes-N);
    R.Source:=@OutputName; BIO.CopyOp(cmBeginReplace,Old+N,@R);
    R.Offset:=0;
    while R.Offset<Old do begin
      K:=Old-R.Offset;
      if K>Length(Page) then K:=Length(Page);
      ReadAt(@OutputName,R.Offset,@Page,K);
      R.Data:=@Page; R.Count:=K; BIO.CopyOp(cmWrite,0,@R);
      Inc(R.Offset,K)
    end;
    R.Data:=@Line; R.Count:=N;
    BIO.CopyOp(cmWrite,0,@R); BIO.CopyOp(cmCommitReplace,0,@R)
  end;

  function Show(const Entry: TArmEntry): Boolean;
  var I: Integer;
  begin
    if Row>=18 then begin
      Print(#27'[23;1HSpace: next page   Esc: stop');
      if ReadKey<>32 then Exit(True);
      Clear
    end;
    if Entry.Value[0]<>#0 then begin
      if Used=Length(History) then begin
        for I:=0 to 18 do begin History[I]:=History[I+1]; Marks[I]:=Marks[I+1] end;
        Dec(Used)
      end;
      History[Used]:=Entry; Marks[Used]:=' '; Inc(Used);
      if OutputName[0]<>#0 then LogEntry(Entry)
    end;
    Inc(Found); Inc(Row);
    Decoded(@Entry.Key); Print(' = '); Decoded(@Entry.Value); Print(#10);
    Result:=False
  end;

  procedure Missing;
  begin
    Print('Word not found. Use word/e to add it.')
  end;

  function Wild(Key: PAnsiChar): Boolean;
  begin
    while Key^<>#0 do begin
      if Key^ in ['*','%'] then Exit(True);
      Inc(Key)
    end;
    Result:=False
  end;

  procedure Lookup(Key: PAnsiChar);
  var At: Integer;
  begin
    if Wild(Key) then begin
      for At:=0 to Count-1 do begin
        Fetch(At,Item);
        if Match(Key,@Item.Key) and Show(Item) then Exit
      end;
      if Found=0 then Missing
    end else if Locate(Key,At) then begin
      Fetch(At,Item); Show(Item)
    end else Missing
  end;

  procedure Edit(Key: PAnsiChar; Op: AnsiChar);
  var At,J: Integer;
      Existing: Boolean;
      Translation: TLine;
  begin
    if Wild(Key) then begin Print('Enter one word'); Exit end;
    if Op='b' then begin AddToQueue(Key); Exit end;
    Existing:=Locate(Key,At);
    if Existing then Fetch(At,Item);
    if Op='e' then begin
      if Existing then begin Decoded(@Item.Key); Print(' = '); Decoded(@Item.Value) end;
      if not ReadLine(#27'[8;1HTranslation> ',Translation) or (Translation[0]=#0) then Exit;
      CopyText(Key,@Item.Key); CopyText(@Translation,@Item.Value);
      Change(Item,At,osKernel.ClockOp(clkTime,0,nil),Existing); Save;
      Clear; Lookup(Key)
    end else if Existing then begin
      Print('Delete '); Decoded(Key);
      if Confirm('? y/n ') then begin
        Fetch(At,Removed); RemovedTime:=Map[At].Stamp;
        Dec(Count);
        for J:=At to Count-1 do Map[J]:=Map[J+1];
        Dirty:=True; Save; Print('Deleted')
      end
    end else Missing
  end;

  procedure Process;
  var N,J: Integer;
  begin
    N:=LengthOf(@Command);
    if N=0 then Exit;
    if (N=2) and (Command[0]='/') then begin
      case Command[1] of
        'q': Done:=True;
        'r': for J:=0 to Used-1 do begin
          StdIO.WriteString(@Marks[J],1);
          Decoded(@History[J].Key); Print(' = '); Decoded(@History[J].Value); Print(#10)
        end;
        '?','h': Print('word/b   Keep a word for later lookup'#10+
          '/v       List buffered words in alphabetical order'#10+
          '/n       Translate the next buffered word'#10+
          '/r       Recall the last 20 translations'#10+
          'word/e   Add or replace a translation'#10+
          'word/d   Delete a word after confirmation'#10+
          '/q       Close dictionary and output file'#10+
          '/e       Save queue and output path, then exit'#10);
        '!': Print('Nested shell unavailable. Use /e to suspend and restart ABC to resume.');
        'e': Suspend;
        'v': begin
          for J:=0 to Depth-1 do begin
            CopyText(@Queue[J],@Item.Key); Item.Value[0]:=#0;
            if Show(Item) then Exit
          end;
          if Depth=0 then Print('Empty buffer')
        end;
        'n': if Depth=0 then Print('Empty buffer')
        else begin
          CopyText(@Queue[0],@Pattern);
          Dec(Depth);
          for J:=0 to Depth-1 do Queue[J]:=Queue[J+1];
          Lookup(@Pattern)
        end
        else Lookup(@Command)
      end
    end else if (N>2) and (Command[N-2]='/') and (Command[N-1] in ['e','d','b']) then begin
      Command[N-2]:=#0; Edit(@Command,Command[N-1])
    end else Lookup(@Command)
  end;

begin
  R.Source:=Path;
  if BIO.CopyOp(cmStat,0,@R)=copyMissing then StdIO.Fail('Missing vvv.abc');
  Original:=BIO.FileOp(arOpen,0,nil); Count:=Original;
  if Cardinal(Count)>Length(Map) then BadData;
  Stamps(Path,Count,False);
  for Index:=0 to Count-1 do Map[Index].Source:=Index;
  Used:=0; Depth:=0; Dirty:=False; Done:=False;
  OutputName[0]:=#0;
  if tskArgs.WordCount=0 then Resume else begin
    CopyText(tskArgs.WordAt(0),@OutputName);
    if Blocked(@OutputName) then StdIO.Fail('Invalid output file');
    CreateFile(@OutputName,@Item,0)
  end;
  Clear;
  while not Done do begin
    if not ReadLine(#27'[2;1H'#27'[KABC> ',Command) then Break;
    Clear; Process
  end;
  Print(#27'[24;1H'#27'[K')
end;

begin
  Run
end.
