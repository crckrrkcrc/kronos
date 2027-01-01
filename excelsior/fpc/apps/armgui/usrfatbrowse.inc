  function Key:Integer;
  begin
    Service(cmFlush);
    Result:=osKernel.ClockOp(clkReadKey,clkEditorKey,nil)
  end;

  function Dialog(Message:PAnsiChar):Boolean;
  var K:Integer;
  begin
    Print(Message); Print(' [y/N] ');
    K:=Key; Print(#10); Result:=(K=Ord('Y')) or (K=Ord('y'))
  end;

  function EnterName(Prompt:PAnsiChar; var Answer:TName):Boolean;
  var K,L:Integer;
  begin
    L:=0; Print(Prompt);
    repeat
      K:=Key;
      if (K<0) or (K=27) then Exit(False);
      if K in [10,13] then Break;
      if K=8 then begin
        if L>0 then begin Print(#8' '#8); Dec(L) end
      end else if (K>32) and (K<127) and (L<255) then begin
        Answer[L]:=Chr(K); StdIO.WriteString(@Answer[L],1); Inc(L)
      end
    until False;
    Answer[L]:=#0; Print(#10); Result:=L>0
  end;

  procedure RefreshPanels;
  var I,J,Code,First:Integer;
  begin
    with Windows[0] do begin
      Last:=-1; First:=0;
      if Folder[0]<>#0 then begin
        Action:=Extract; FindPath(@Folder);
        if Target.Attr and 16=0 then FailDOS(copyNotDir);
        First:=Target.First;
        Last:=0;
        Entries[0].Name[0]:='.'; Entries[0].Name[1]:='.'; Entries[0].Name[2]:=#0;
        Entries[0].Attr:=16; Entries[0].Size:=0; Entries[0].Marked:=False
      end;
      Scan(First,nil)
    end;
    with Windows[1] do begin
      Last:=-1;
      Save(Path,@Folder); Append(Path,'/*');
      Code:=Service(cmStart,@Path);
      if Code=0 then begin
        Code:=Service(cmAdvance);
        if Code=1 then begin
          while Service(cmNext)=1 do begin
            if Equal(Req.Name,'.') then Continue;
            if not Hidden and (Req.Mode and 2<>0) and not Equal(Req.Name,'..') then Continue;
            if (Last=High(Entries)) or (Span(Req.Name)>255) then Error('Excelsior directory too large');
            Inc(Last);
            for J:=0 to Span(Req.Name) do Entries[Last].Name[J]:=Req.Name[J];
            Entries[Last].Marked:=False;
            Entries[Last].Attr:=Ord(Req.Mode and 1<>0)*16;
            Entries[Last].Size:=0
          end;
          Code:=0
        end
      end;
      Check(Code,@Path)
    end;
    for I:=0 to 1 do with Windows[I] do begin
      if Cursor>Last then Cursor:=Last;
      if Cursor<0 then Cursor:=0
    end
  end;

  procedure Draw;
  var I,J,K,Pad:Integer;
  begin
    Print(#27'[2J'#27'[H');
    {$ifdef SINGLE_FLOPPY}
    Print(' MSFLX ');
    {$else}
    Print(' MS/EX ');
    {$endif}
    Print(@ImagePath); Print('  /'); Print(@Windows[0].Folder);
    Print('     Excelsior '); Print(@Windows[1].Folder); Print(#10);
    for I:=0 to 1 do with Windows[I] do begin
      if Cursor<Start then Start:=Cursor;
      if Cursor>Start+15 then Start:=Cursor-15
    end;
    for J:=0 to 15 do begin
      for I:=0 to 1 do with Windows[I] do begin
        K:=Start+J;
        if (K=Cursor) and (Side=I) then Print('>') else Print(' ');
        if K<=Last then begin
          if Entries[K].Marked then Print('*') else Print(' ');
          Pad:=Span(@Entries[K].Name);
          if Pad>24 then Pad:=24;
          StdIO.WriteString(@Entries[K].Name,Pad);
          if Entries[K].Attr and 16<>0 then begin Print('/'); Inc(Pad) end;
          while Pad<25 do begin Print(' '); Inc(Pad) end;
          if I=0 then begin
            if ShowTime then begin
              Number(Entries[K].Time shr 11,2); Print(':');
              Number((Entries[K].Time shr 5) and 63,2); Print('    ')
            end else Number(Entries[K].Size,9)
          end
        end else Print('                                   ');
        if I=0 then Print(' | ')
      end;
      Print(#10)
    end;
    Print('Tab pane   Arrows select   Enter open   Ins mark   * all   - reset'#10);
    {$ifdef SINGLE_FLOPPY}
    Print('C copy  D delete  T time  X Excelsior  . change path  Esc exit'#10)
    {$else}
    Print('F1 help   F2 hidden  F5 copy  F7 new dir  F8 delete  F10 quit'#10)
    {$endif}
  end;

  procedure SetFolder(Which:Integer; Name:PAnsiChar);
  var N:Integer;
  begin
    with Windows[Which] do begin
      if Equal(Name,'..') then begin
        N:=Span(@Folder);
        while (N>0) and (Folder[N-1]<>'/') do Dec(N);
        if N>0 then Dec(N);
        Folder[N]:=#0;
        if (N=0) and (Which=1) then begin Folder[0]:='/'; Folder[1]:=#0 end
      end else begin
        if Folder[0]=#0 then Save(Path,Name) else Join(Path,@Folder,Name);
        if Span(@Path)>High(Folder) then Error('path too long');
        for N:=0 to Span(@Path) do Folder[N]:=Path[N]
      end;
      Cursor:=0; Start:=0
    end
  end;

  procedure Operate(What:TAction);
  var I,MarkedCount:Integer;
      Answer:TName;
      P:PAnsiChar;
  begin
    if What=MakeDir then begin
      if not EnterName('New directory: ',Answer) then Exit;
      if Side=1 then begin
        Join(Local,@Windows[1].Folder,@Answer);
        Check(Service(cmMakeDir,@Local),@Local)
      end else begin
        if Windows[0].Folder[0]=#0 then Save(Path,@Answer)
        else Join(Path,@Windows[0].Folder,@Answer);
        Action:=MakeDir; Extension:=0;
        FindPath(@Path); Transfer
      end;
      Exit
    end;
    with Windows[Side] do begin
      if Last<0 then Exit;
      MarkedCount:=0;
      for I:=0 to Last do if Entries[I].Marked then Inc(MarkedCount);
      if What=Remove then begin
        if not Dialog('Delete selected files?') then Exit
      end else if not Dialog('Copy selected files?') then Exit;
      for I:=0 to Last do begin
        if ((MarkedCount>0) and not Entries[I].Marked) or
           ((MarkedCount=0) and (I<>Cursor)) then Continue;
        P:=@Entries[I].Name;
        if Equal(P,'..') or Equal(P,'.') then Continue;
        Join(Local,@Windows[1].Folder,P);
        if (Side=1) and (What=Remove) then begin
          if SameFile(@Local,@ImagePath) then Error('image is open');
          Check(Service(cmUnlink,@Local),@Local);
          Continue
        end;
        if (What<>Remove) and (Entries[I].Attr and 16<>0) then begin
          Print('Select a regular file'#10); Continue
        end;
        if Windows[0].Folder[0]=#0 then Save(Path,P) else Join(Path,@Windows[0].Folder,P);
        Action:=What; Extension:=0;
        if (Side=1) and (What=Extract) then Action:=AddFile;
        FindPath(@Path); Transfer
      end
    end
  end;

  procedure Browse;
  var I,J,K:Integer;
      Default:PAnsiChar;
      Answer:TName;
  begin
    if Flag('h') or (tskArgs.WordCount>1) then begin
      {$ifdef SINGLE_FLOPPY}
      Print('usage: msflx.pas device | image=file   Esc exits.'#10);
      {$else}
      {$ifdef EUGENE_MSEX}
      Print('usage: msex.336.pas [device] [image=file]   F10 exits.'#10);
      {$else}
      Print('usage: msex.pas [device] [image=file]   F10 exits.'#10);
      {$endif}
      {$endif}
      Exit
    end;
    Default:='/dev/fd0';
    if tskArgs.WordCount>0 then Default:=WordAt(0);
    if not OpenImage(Default,True) then Error('missing image');
    Side:=0; Hidden:=False; ShowTime:=False;
    for I:=0 to 1 do begin
      Windows[I].Cursor:=0; Windows[I].Start:=0; Windows[I].Folder[0]:=#0
    end;
    Windows[1].Folder[0]:='.'; Windows[1].Folder[1]:=#0;
    Extension:=0; Mount; RefreshPanels;
    repeat
      Draw;
      K:=Key;
      if K<0 then Break;
      {$ifdef SINGLE_FLOPPY}
      if K=27 then Break;
      {$else}
      if (K=153) or (K=48) or (K=Ord('q')) or (K=Ord('Q')) then begin
        if Dialog('Quit?') then Break;
        Continue
      end;
      {$endif}
      with Windows[Side] do case K of
        9,130,131,27,88,120:Side:=1-Side;
        128:if Cursor>0 then Dec(Cursor);
        129:if Cursor<Last then Inc(Cursor);
        132:begin Dec(Cursor,14); if Cursor<0 then Cursor:=0 end;
        133:begin Inc(Cursor,14); if Cursor>Last then Cursor:=Last; if Cursor<0 then Cursor:=0 end;
        134:Cursor:=0;
        135:if Last>=0 then Cursor:=Last;
        137,32:if Last>=0 then begin
          Entries[Cursor].Marked:=not Entries[Cursor].Marked;
          if Cursor<Last then Inc(Cursor)
        end;
        42,45:for J:=0 to Last do Entries[J].Marked:=(K=42) and (Entries[J].Attr and 16=0);
        10,13,139,159:if (Last>=0) and (Entries[Cursor].Attr and 16<>0) then begin
          SetFolder(Side,@Entries[Cursor].Name); RefreshPanels
        end;
        144:begin Print('Copy between the DOS and Excelsior panels. Press any key.'#10); Key end;
        145:begin Hidden:=not Hidden; RefreshPanels end;
        84,116:ShowTime:=not ShowTime;
        46:if EnterName('Excelsior folder: ',Answer) then begin
          if Span(@Answer)>High(Windows[1].Folder) then Error('path too long');
          for I:=0 to Span(@Answer) do Windows[1].Folder[I]:=Answer[I];
          Windows[1].Cursor:=0; RefreshPanels
        end;
        147,148,67,99:begin Operate(Extract); RefreshPanels end;
        150:begin Operate(MakeDir); RefreshPanels end;
        151,68,100:begin Operate(Remove); RefreshPanels end
      end
    until False;
    Print(#10)
  end;
