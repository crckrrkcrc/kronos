program UsrGrep;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, BIO, osFiles;

procedure Run;
const Block=16384;
{$I usrtextio.inc}
var
  Needle,Replacement,Model,FromPath,ToPath,Leaf: TName;
  M,N,Sep,First,Last,CreatedAfter,CreatedBefore,Index,Final,Status: Integer;
  Entries,Changes,Files: Integer;
  Replace,Query,FileQuery,ShowHits,ShowChanges,Skip,All,IsDir,Binary,AllMatches: Boolean;
  Text: PAnsiChar;

  procedure Settle;
  begin
    if (tskArgs.WordCount=0) or Flag('h') or not tskArgs.ArgumentValue('p',Text,M) then begin
      Print(' "grep"   Global REPlace pattern utility program    (c) KRONOS'#10+
        'search:'#10'  grep [-qdoxmbap] {source_tree} p=SEARCH_PATT [times] [sep=number]'#10+
        'replace:'#10'  grep [-qdoxmbaprc] {source_tree} [dest_tree] PATTs [times] [sep=number]'#10+
        'PATTs = p=SEARCH_PATT r=REPLACE_PATT'#10#10'times:'#10+
        '  [after=time] [before=time] [cafter=time] [cbefore=time]'#10+
        '  time = [dd/mm/yy,][hh:mm[.s]]  (Europian style)'#10+
        '       | [yy#dd#mm,][hh:mm[.s]]  (American style)'#10+
        'query:'#10'      (y|n|q|a|A|i|^X) = (Yes|No|Quit|all|All|skIp|IPR)'#10#10+
        '                                    Hady, Nov 23 1990'#10);
      BIO.CopyOp(cmStop,0,nil); Exit
    end;
    Save(Needle,Text);
    M:=Span(@Needle);
    if M=0 then Error('empty pattern');
    Replace:=tskArgs.ArgumentValue('r',Text,N);
    if Replace then Save(Replacement,Text) else Replacement[0]:=#0;
    N:=Span(@Replacement);
    if not tskArgs.ArgumentNumber('sep',Sep) then Sep:=30;
    Sep:=Sep and 255;
    First:=Limit('after',False); Last:=Limit('before',True);
    CreatedAfter:=Limit('cafter',False); CreatedBefore:=Limit('cbefore',True);
    if (First>Last) or (CreatedAfter>CreatedBefore) then Error('invalid time range');
    if Flag('x') and Flag('o') then Error('invalid flag''s combination -o -x');
    Binary:=Flag('b'); AllMatches:=Flag('a');
    ShowHits:=Flag('p'); ShowChanges:=Replace and Flag('c');
    Query:=not Flag('r') and (Service(cmInteractive)<>0) and (Service(cmIpr)=0);
    FileQuery:=not Flag('q') and (Service(cmInteractive)<>0) and (Service(cmIpr)=0);
    Final:=tskArgs.WordCount-1;
    Model[0]:=#0; IsDir:=False;
    if Final>0 then begin
      Save(Model,WordAt(Final)); Dec(Final);
      IsDir:=Flag('d') or (Stat(@Model) and Req.Directory);
      if IsDir and not Stat(@Model) then Check(Service(cmMakeDir,@Model),@Model)
    end
  end;

  procedure Process;
  var
    Window: array[0..Block+8191] of AnsiChar;
    Left: array[0..30] of AnsiChar;
    Output: array[0..copyChunk-1] of AnsiChar;
    SkipTable: array[0..255] of Integer;
    Len,Offset,Used,Pos,EndPos,OutPos,Written,Found,Edited,Line,I,J,Changed: Integer;
    NewSize,Pending: Integer;
    Exists,FirstMatch,Take,SkipRepl,AllRepl,RecordAnswers: Boolean;
    Choices: array[0..131071] of Byte;

    procedure FlushOutput;
    begin
      if Pending=0 then Exit;
      WriteBytes(@Output,Pending,Written);
      Inc(Written,Pending); Pending:=0
    end;

    procedure Transfer(Data: PAnsiChar; Count: Integer);
    var Part,I: Integer;
    begin
      if Count>16*1024*1024-OutPos then Error('grep: result too large');
      Inc(OutPos,Count);
      if Written<0 then Exit;
      while Count>0 do begin
        Part:=Length(Output)-Pending;
        if Part>Count then Part:=Count;
        for I:=0 to Part-1 do Output[Pending+I]:=Data[I];
        Inc(Pending,Part); Inc(Data,Part); Dec(Count,Part);
        if Pending=Length(Output) then FlushOutput
      end
    end;

    procedure Show;
    var L,K,A: Integer;
        Snippet: array[0..60] of AnsiChar;

      procedure Add(Ch: AnsiChar);
      begin
        if Ch in [#0..#31,#127..#191] then Ch:='_';
        Snippet[L]:=Ch; Inc(L)
      end;
    begin
      if FirstMatch then begin
        Print(@FromPath);
        K:=Span(@Leaf);
        if K<32 then StdIO.WriteString('                                ',32-K);
        Print(#10); FirstMatch:=False
      end;
      if Binary then Print('    ')
      else begin
        Print('line ');
        if Line=-1 then Print('  -1')
        else begin
          if Line<1000 then Print(' ');
          if Line<100 then Print(' ');
          if Line<10 then Print(' ');
          StdIO.WriteNumber(Line)
        end;
        Print(': ')
      end;
      L:=0; K:=Pos;
      while (K>0) and (K>Pos-Length(Left)) and (Ord(Window[K-1])<>Sep) do Dec(K);
      if (K=0) and (Offset>0) and (Pos<Length(Left)) then begin
        A:=High(Left);
        while (A>=Pos) and (Ord(Left[A])<>Sep) do Dec(A);
        while A<High(Left) do begin
          Inc(A); Add(Left[A])
        end
      end;
      if Replace and Take then begin
        if L>0 then StdIO.WriteString(@Snippet,L);
        StdIO.WriteString(@Replacement,N); K:=Pos+M; Inc(L,N);
        A:=L
      end else A:=0;
      while (K<Used) and (L<61) and (Binary or (Ord(Window[K])<>Sep)) do begin
        Add(Window[K]); Inc(K)
      end;
      if L>A then StdIO.WriteString(@Snippet[A],L-A);
      if L>=61 then Print('...');
      Print(#10)
    end;

    function Decision: Boolean;
    var Ch: Integer;
    begin
      if SkipRepl then Exit(False);
      if AllRepl or not Query then Exit(True);
      Show;
      Print('  replace: '); Print(@Replacement); Print(' ?'); Service(cmFlush);
      repeat
        Ch:=Service(cmReadKey,nil,1);
        if (Ch<0) or (Ch=Ord('q')) then Service(cmStop,nil,1)
      until Chr(Ch) in ['y','n','a','A','i',#24];
      Print(#10);
      if Ch=Ord('a') then AllRepl:=True;
      if Ch=Ord('i') then SkipRepl:=True;
      if Ch in [Ord('A'),24] then Query:=False;
      Result:=Chr(Ch) in ['y','a','A',#24]
    end;

    { Keep up to M-1 bytes for the next search, so a match can cross an
      input block boundary. Replay recorded answers only after sizing. }
    procedure Pass;
    var EndSearch,Start,Step,I: Integer;
    begin
      Offset:=0; OutPos:=0; Found:=0; Line:=-1; FirstMatch:=True;
      while Offset<Len do begin
        Used:=Len-Offset;
        if Used>SizeOf(Window) then Used:=SizeOf(Window);
        ReadBytes(@FromPath,Offset,@Window,Used);
        if Used=Len-Offset then EndSearch:=Used else EndSearch:=Block;
        Pos:=0; Start:=0;
        while (Pos<EndSearch) and (Pos<=Used-M) do begin
          J:=M-1;
          while (J>=0) and (Window[Pos+J]=Needle[J]) do Dec(J);
          if J>=0 then begin
            Step:=J-SkipTable[Ord(Window[Pos+J])];
            if Step<1 then Step:=1;
            Inc(Pos,Step); Continue
          end;
          if Written<0 then begin
            while Start<Pos do begin
              if Ord(Window[Start])=Sep then Inc(Line);
              Inc(Start)
            end;
            if not Replace then Show
          end;
          if Replace then begin
            Transfer(@Window[EndPos],Pos-EndPos);
            if Written<0 then begin
              Take:=Decision;
              if Take then begin
                Inc(Edited);
                if AllRepl or not Query then begin
                  I:=Line; Inc(Line); Show; Line:=I
                end
              end;
              if RecordAnswers then begin
                if Found>=Length(Choices)*8 then Error('grep: too many interactive matches');
                if Take then Choices[Found shr 3]:=Choices[Found shr 3] or (1 shl (Found and 7))
              end
            end else begin
              if RecordAnswers and (Found>=Length(Choices)*8) then Error('grep: input changed');
              Take:=not RecordAnswers or
              (Choices[Found shr 3] and (1 shl (Found and 7))<>0);
            end;
            if Take then Transfer(@Replacement,N) else Transfer(@Window[Pos],M);
            EndPos:=Pos+M
          end;
          Inc(Found);
          if not Replace and not AllMatches then Exit;
          Inc(Pos,M)
        end;
        if EndPos>EndSearch then EndSearch:=EndPos;
        if Pos>EndSearch then EndSearch:=Pos;
        if EndSearch>Used then EndSearch:=Used;
        if Replace then Transfer(@Window[EndPos],EndSearch-EndPos);
        while Start<EndSearch do begin
          if Ord(Window[Start])=Sep then Inc(Line);
          Inc(Start)
        end;
        if EndSearch>=Length(Left) then
          for I:=0 to High(Left) do Left[I]:=Window[EndSearch-Length(Left)+I];
        Inc(Offset,EndSearch);
        EndPos:=0
      end
    end;

  begin
    if (Req.Mode and 13)<>0 then Exit;
    Save(FromPath,Req.Source); Save(Leaf,Req.Name);
    Check(Service(cmStat,@FromPath),@FromPath);
    if (Req.Modified<First) or (Req.Modified>Last) or
       (Req.Created<CreatedAfter) or (Req.Created>CreatedBefore) then Exit;
    Len:=Req.Size; Changed:=Req.Modified;
    if Replace then begin
      if Model[0]=#0 then Save(ToPath,@FromPath)
      else if IsDir then Join(ToPath,@Model,@Leaf)
      else begin
        Service(cmSubstitute,@Model); Save(ToPath,Req.Target)
      end;
      Exists:=Stat(@ToPath);
      if (Flag('o') and not Exists) or (Flag('x') and Exists) or
         (Flag('m') and Exists and (Req.Modified>=Changed)) then Exit;
      if Exists and Equal(@FromPath,@ToPath) then begin
        Service(cmStop,nil,1); Exit
      end;
      if Exists and (Req.Directory or Req.Special) then StdIO.Fail('invalid destination: ',@ToPath)
    end;
    if FileQuery and not All then begin
      Print(@FromPath); if not Ask(' ?') then Exit
    end;
    for I:=0 to 255 do SkipTable[I]:=-1;
    for I:=0 to M-1 do SkipTable[Ord(Needle[I])]:=I;
    RecordAnswers:=Replace and Query;
    if RecordAnswers then for I:=0 to High(Choices) do Choices[I]:=0;
    Take:=False; Edited:=0; Written:=-1; EndPos:=0; AllRepl:=False; SkipRepl:=False;
    Pass;
    if Replace then begin
      NewSize:=OutPos;
      if not Equal(@FromPath,@ToPath) or (Edited<>0) then begin
        Service(cmBeginReplace,@ToPath,NewSize);
        Written:=0; Pending:=0; EndPos:=0;
        Pass;
        FlushOutput;
        Service(cmCommitReplace)
      end
    end;
    Inc(Entries,Found); Inc(Changes,Edited); Inc(Files);
    if ShowHits or ShowChanges then begin
      Print('       ');
      if ShowHits then begin Print(' entries '); StdIO.WriteNumber(Found) end;
      if ShowChanges then begin Print(' replaces '); StdIO.WriteNumber(Edited) end;
      Print(#10)
    end
  end;

begin
  Settle;
  Entries:=0; Changes:=0; Files:=0;
  for Index:=0 to Final do begin
    Check(Service(cmStart,WordAt(Index),1),WordAt(Index));
    repeat
      Status:=Service(cmAdvance);
      if Status<>1 then Break;
      All:=False; Skip:=False;
      while not Skip and (Service(cmNext)=1) do Process
    until False;
    Check(Status,WordAt(Index))
  end;
  if ShowHits or ShowChanges then begin
    Print('Total :');
    if ShowHits then begin Print(' entries '); StdIO.WriteNumber(Entries) end;
    if ShowChanges then begin Print(' replaces '); StdIO.WriteNumber(Changes) end;
    Print(' in '); StdIO.WriteNumber(Files); Print(' files'#10)
  end
end;
begin
  Run
end.
