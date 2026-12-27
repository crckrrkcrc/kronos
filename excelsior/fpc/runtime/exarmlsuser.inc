{ The upper 512 KiB of a user task's private section holds its stack.
  Directory order grows upwards in this arena, names and attributes down.
  No allocation or pointer from the privileged RTL crosses an SVC. }
type
  TListStyle = (lsSimple, lsMx, lsOld);
  TListArena = array[0..448*1024-1] of Byte;
  PListEntry = ^TListEntry;
  TListEntry = record
    Name: PAnsiChar;
    Mode: Cardinal;
    Index: Integer;
    Attr: ^TListAttrs;
  end;
  PEntryOrder = ^TEntryOrder;
  TEntryOrder = array[0..SizeOf(TListArena) div SizeOf(Pointer)-1] of PListEntry;

function TextLength(P: PAnsiChar): Integer;
begin
  Result := 0;
  while P[Result]<>#0 do Inc(Result)
end;

function SaveName(const Api: TArmApi; Text: PAnsiChar; LowBound: PtrUInt;
                  var Top: PtrUInt): PAnsiChar;
var N,I: Integer;
begin
  N := TextLength(Text);
  if Top<LowBound+PtrUInt(N+1) then Api.Fail(Api.Context,'ls: directory too large',nil);
  Top := (Top-PtrUInt(N+1)) and not PtrUInt(3);
  Result := PAnsiChar(Top);
  for I:=0 to N do Result[I] := Text[I]
end;

function AddEntry(const Api: TArmApi; Order: PEntryOrder; var Top: PtrUInt;
                  Index: Integer; Name: PAnsiChar): PListEntry;
var Lower: PtrUInt;
begin
  Lower := PtrUInt(Order)+PtrUInt(Index+1)*SizeOf(Pointer);
  if Top<Lower+SizeOf(TListEntry) then Api.Fail(Api.Context,'ls: directory too large',nil);
  Dec(Top,SizeOf(TListEntry));
  Result := PListEntry(Top);
  Result^.Name := SaveName(Api,Name,Lower,Top);
  Result^.Attr := nil;
  Order^[Index] := Result
end;

function CompareEntries(A,B: PListEntry; ByTime: Boolean; Style: TListStyle): Integer;
var I: Integer;
begin
  if ByTime then begin
    if A^.Attr^.Stamp>B^.Attr^.Stamp then Exit(-1);
    Exit(Ord(A^.Attr^.Stamp<B^.Attr^.Stamp))
  end;
  Result := Integer(B^.Mode and 1)-Integer(A^.Mode and 1);
  if Result<>0 then begin
    if Style=lsOld then Result := -Result;
    Exit
  end;
  I := 0;
  while (A^.Name[I]<>#0) and (A^.Name[I]=B^.Name[I]) do Inc(I);
  Result := Ord(A^.Name[I])-Ord(B^.Name[I]);
  if Style<>lsSimple then Result := -Result
end;

{ Use the original MX midpoint partition so equal dates remain in the
  same order. Tail iteration bounds the user stack even for a skewed tree. }
procedure SortEntries(Order: PEntryOrder; Left,Right: Integer; ByTime: Boolean; Style: TListStyle);
var I,J: Integer;
    Pivot,Temp: PListEntry;
begin
  while Left<Right do begin
    I := Left;
    J := Right;
    Pivot := Order^[(I+J) shr 1];
    repeat
      while CompareEntries(Order^[I],Pivot,ByTime,Style)<0 do Inc(I);
      while CompareEntries(Pivot,Order^[J],ByTime,Style)<0 do Dec(J);
      if I<=J then begin
        Temp := Order^[I];
        Order^[I] := Order^[J];
        Order^[J] := Temp;
        Inc(I);
        Dec(J)
      end
    until I>J;
    if J-Left<Right-I then begin
      if Left<J then SortEntries(Order,Left,J,ByTime,Style);
      Left := I
    end else begin
      if I<Right then SortEntries(Order,I,Right,ByTime,Style);
      Right := J
    end
  end
end;

procedure ListTree(const Api: TArmApi);
var
  Data: TListArena;
  Order: PEntryOrder;
  Line: array[0..1023] of AnsiChar;
  Used,After,Before,NowYear: Integer;
  Directories,FileCount,Volume: Integer;
  All,Reverse,ByTime,One,Full,Creation,Inode,Names,Invisible,Seconds,
    Dirs,FilesOnly,NoSort,Detailed,TTY: Boolean;
  Style: TListStyle;
  I: Integer;
  Command: PAnsiChar;
  Today: TListDate;

  function Service(Op: Integer; Value: Integer=0; Buffer: Pointer=nil): Integer;
  begin
    Result := Api.ListMx(Api.Context,Op,Value,Buffer)
  end;

  function Flag(Letter: AnsiChar): Boolean;
  begin
    Result := Api.HasFlag(Api.Context,'-',Letter)
  end;

  procedure Flush;
  begin
    if Used<>0 then Service(lmWrite,Used,@Line[0]);
    Used := 0
  end;

  procedure Emit(C: AnsiChar);
  begin
    Line[Used] := C;
    Inc(Used);
    if (Used=SizeOf(Line)) or (C=#10) then Flush
  end;

  procedure Text(P: PAnsiChar; MaxLen: Integer=High(Integer));
  begin
    while (MaxLen>0) and (P^<>#0) do begin Emit(P^); Inc(P); Dec(MaxLen) end
  end;

  procedure Spaces(N: Integer);
  begin
    while N>0 do begin Emit(' '); Dec(N) end
  end;

  procedure Number(N: Cardinal; Width: Integer=0; Pad: AnsiChar=' ');
  var Digits: array[0..9] of AnsiChar;
      U: Integer;
      Q: Cardinal;
  begin
    U := 0;
    repeat
      Q := N div 10;
      Digits[U] := AnsiChar(48+N-Q*10);
      Inc(U);
      N := Q
    until N=0;
    while Width>U do begin Emit(Pad); Dec(Width) end;
    while U>0 do begin Dec(U); Emit(Digits[U]) end
  end;

  procedure SizeText(Bytes: Integer; Aligned: Boolean);
  begin
    if Bytes>=1000000 then begin
      Number(Bytes div 1000000,2); Emit(',');
      Number(Bytes div 1000-(Bytes div 1000000)*1000,3,'0'); Emit(',')
    end else if Bytes>=1000 then begin
      if Aligned then Spaces(3);
      Number(Bytes div 1000,3); Emit(',')
    end else if Aligned then Spaces(7);
    Number(Bytes-(Bytes div 1000)*1000,3,'0'); Emit(' ')
  end;

  function Plural(N: Integer): Boolean;
  begin
    Result := (N-(N div 100)*100=11) or (N-(N div 10)*10<>1)
  end;

  procedure Summary(Bytes,Files: Integer);
  begin
    SizeText(Bytes,False);
    Text('byte'); if Plural(Bytes) then Emit('s');
    Text(' in '); Number(Files); Text(' file'); if Plural(Files) then Emit('s');
    Text(' on ')
  end;

  procedure Account(Op,Id: Integer);
  var S: PAnsiChar;
  begin
    S := PAnsiChar(Service(Op,Id));
    if S<>nil then begin Text(S); Spaces(5-TextLength(S)) end
    else begin Emit(' '); Number(Id,3,'0'); Emit(' ') end;
    Emit(' ')
  end;

  procedure Details(const A: TListAttrs);
  var Rights: array[0..11] of AnsiChar;
      K,J: Integer;
      Date: TListDate;
      Bits: Cardinal;
      Symbol,Months: PAnsiChar;
  begin
    if A.Error<>0 then begin Text(PAnsiChar(Service(lmError,A.Error))); Exit end;
    Symbol := 'purwxrwxrwx ';
    Months := 'Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec ';
    for K:=0 to 11 do Rights[K] := Symbol[K];
    Bits := A.Protection;
    case A.Kind of
      1: begin Rights[0]:='T'; Rights[1]:='T' end;
      2: begin Rights[0]:='D'; Rights[1]:='K' end;
      3: begin Rights[0]:='S'; Rights[1]:='P' end;
    else
      if Bits and $4000=0 then Rights[0]:='-';
      if Bits and $8000=0 then Rights[1]:='-'
    end;
    for J:=0 to 2 do begin
      for K:=0 to 2 do if Bits and (1 shl K)<>0 then Rights[4+J*3-K]:='-';
      Bits := Bits shr 4
    end;
    for K:=0 to 11 do Emit(Rights[K]);
    Number(A.Links,2); Emit(' ');
    if Names then begin Account(lmUser,A.UserId); Account(lmGroup,A.GroupId) end;
    SizeText(A.Bytes,True);
    Service(lmCalendar,A.Stamp,@Date);
    Emit(' '); Text(Months+(Date.Month-1)*4,3);
    Emit(' '); Number(Date.Day,2);
    if Seconds then begin
      Emit(' '); Number(Date.Year-1900,2,'0'); Spaces(2);
      Number(Date.Hour,2); Emit(':'); Number(Date.Minute,2,'0');
      Emit('.'); Number(Date.Second,2,'0')
    end else if Date.Year<>NowYear then begin
      Spaces(3); Number(Date.Year,4)
    end else begin
      Spaces(2); Number(Date.Hour,2); Emit(':'); Number(Date.Minute,2,'0')
    end;
    Emit(' ');
    if Inode and (A.Inode>=0) then begin
      Text(' i'); Number(A.Inode); K := 10; J := 1;
      while K<=A.Inode do begin Inc(J); if K>High(Integer) div 10 then Break; K:=K*10 end;
      Spaces(5-J)
    end;
    Spaces(2)
  end;

  procedure Directory(Path: PAnsiChar);
  var Prefix,Name: PAnsiChar;
      Top,Lower: PtrUInt;
      Mode: Cardinal;
      E,Temp: PListEntry;
      N,Hidden,Width,Offset,Column,Limit,Count,Pos,J,MaxName,Files,Bytes,Op: Integer;
      Visible,IsDir: Boolean;
  begin
    Top := PtrUInt(@Data)+SizeOf(Data);
    Lower := PtrUInt(@Data);
    { lmEntry reuses the service text buffer. Keep the directory name for
      the header, file prefix and the final volume line. }
    Path := SaveName(Api,Path,Lower,Top);
    Prefix := Path;
    Count := 0; Hidden := 0;
    repeat
      Name := PAnsiChar(Service(lmEntry,0,@Mode));
      if Name=nil then Break;
      IsDir := Mode and 1<>0;
      if (Dirs and not IsDir) or (FilesOnly and IsDir) then Continue;
      Visible := All or ((Mode and 2<>0)=Invisible);
      if not Visible then begin
        if (Name[0]<>'.') or (Name[1]<>'.') or (Name[2]<>#0) then Inc(Hidden);
        Continue
      end;
      E := AddEntry(Api,Order,Top,Count,Name);
      E^.Mode := Mode;
      Inc(Count)
    until False;
    if Count+Hidden=0 then Exit;
    if Count>0 then Inc(Directories);
    { ls.mx prepends each item, then filters by date, then partitions. }
    J := Count-1;
    N := 0;
    while N<J do begin
      Temp := Order^[N]; Order^[N] := Order^[J]; Order^[J] := Temp;
      Inc(N); Dec(J)
    end;
    MaxName := 0;
    Lower := PtrUInt(Order)+SizeUInt(Count)*SizeOf(Pointer);
    if Creation then Op := lmCreated else Op := lmAttr;
    J := 0;
    for N:=0 to Count-1 do begin
      E := Order^[N];
      if Detailed then begin
        if Top<Lower+SizeOf(TListAttrs) then Api.Fail(Api.Context,'ls: directory too large',nil);
        Dec(Top,SizeOf(TListAttrs));
        E^.Attr := Pointer(Top);
        Service(Op,PtrInt(E^.Name),E^.Attr);
        if (E^.Attr^.Stamp<After) or (E^.Attr^.Stamp>Before) then begin
          Inc(Top,SizeOf(TListAttrs));
          Continue
        end
      end;
      Order^[J] := E;
      Inc(J);
      if TextLength(E^.Name)>MaxName then MaxName := TextLength(E^.Name)
    end;
    Count := J;
    if (Count>1) and not NoSort then SortEntries(Order,0,Count-1,ByTime,Style);
    if MaxName<16 then Width := 17 else Width := 33;
    Offset := 0; Column := 0; Files := 0; Bytes := 0;
    if (Prefix[0]='.') and (Prefix[1]=#0) then Prefix := '';
    if Prefix^<>#0 then begin
      Offset := TextLength(Prefix);
      if (Prefix[0]<>'/') or (Prefix[1]<>#0) then Inc(Offset)
    end;
    Limit := 80-Ord(TTY);
    if not (Detailed or Full) then begin
      Text(Prefix); if Offset>TextLength(Prefix) then Emit('/');
      Emit(#10);
      Prefix := ''
    end;
    for N:=0 to Count-1 do begin
      if Reverse then Pos := Count-1-N else Pos := N;
      E := Order^[Pos];
      IsDir := E^.Mode and 1<>0;
      if Detailed then begin
        Details(E^.Attr^);
        if (E^.Attr^.Error=0) and ((E^.Name[0]<>'.') or (E^.Name[1]<>'.') or (E^.Name[2]<>#0)) then begin
          Inc(Files);
          if E^.Mode and 4=0 then Inc(Bytes,E^.Attr^.Bytes)
        end
      end;
      if Detailed or One or Full then begin
    if Full or Detailed then begin
          Text(Prefix); if Offset>TextLength(Prefix) then Emit('/');
        end;
        J := TextLength(E^.Name)+Ord(IsDir);
        if not Detailed and (J+Offset>=Limit) then J := Limit-1-Offset;
        Text(E^.Name,J);
        if IsDir and (J>TextLength(E^.Name)) then Emit('/');
        Emit(#10)
      end else begin
        if TTY and (Column>0) and (Column+Width>=80) then begin Column:=0; Emit(#10) end;
        if Column=0 then begin Spaces(Offset); Column:=Offset end;
        J := TextLength(E^.Name)+Ord(IsDir);
        if J>=Width then J:=Width-1;
        Text(E^.Name,J);
        if IsDir and (J>TextLength(E^.Name)) then Emit('/');
        Spaces(Width-J);
        Inc(Column,Width);
        if Column+16>=Limit then begin Emit(#10); Column:=0 end
      end
    end;
    if Column>0 then Emit(#10);
    Inc(Volume,Bytes); Inc(FileCount,Files);
    if Detailed then begin
      Summary(Bytes,Files);
      Text(Path); if (Path[0]<>'/') or (Path[1]<>#0) then Emit('/');
      if Hidden>0 then begin
        Text('  ('); Number(Hidden); Emit(' ');
        if not Invisible then Text('in');
        Text('visible file'); if Hidden<>1 then Emit('s'); Emit(')')
      end;
      Text(#10#10)
    end
  end;

  procedure Tree(WordIndex: Integer);
  var Path: PAnsiChar;
  begin
    Service(lmStart,WordIndex);
    Directories:=0; FileCount:=0; Volume:=0;
    repeat
      Path := PAnsiChar(Service(lmDirectory));
      if Path=nil then Break;
      Directory(Path)
    until False;
    Service(lmFinish);
    if Detailed and (Directories>1) and (Volume>0) then begin
      Text('TOTAL '); Summary(Volume,FileCount); Number(Directories); Text(' director');
      if Plural(Directories) then Text('ies') else Emit('y');
      Emit(#10)
    end
  end;

  function DateLimit(Op,Missing: Integer): Integer;
  begin
    Result := Service(Op);
    if Result=Low(Integer) then Exit(Missing);
    if Result<0 then begin
      Text('illegal time specification'#10);
      Service(lmStop)
    end;
    Detailed := True
  end;

begin
  Used := 0;
  if Flag('h') then begin
      Text('  "ls"  list files tree utility program (c) KRONOS'#10'usage:'#10'   ls [-lart1fciuvynDF] {file_tree} [times]'#10);
    Text('times:'#10'    [after=time] [before=time]'#10'    time = [dd/mm/yy,][hh:mm[.s]]'#10'         | [yy#dd#mm,][hh:mm[.s]]'#10#10'                                   Leopold, Mar 1 90'#10);
    Exit
  end;
  Order := PEntryOrder(@Data);
  TTY := Service(lmIsTty)<>0;
  All := Flag('a');
  ByTime := Flag('t');
  { In major/#/ls.m both directory grouping and the final scan direction
    differ. The latter is observable even with -s and equal timestamps. }
  Style := lsMx;
  if Api.GetEnv(Api.Context,'NAME',Command,I) and (I=9) and StartsWith(Command,'oldls.pas') then
    Style := lsOld;
  Reverse := Flag('r') xor (Style=lsOld) xor (ByTime and not Flag('s'));
  One := Flag('1');
  Full := Flag('f');
  Creation := Flag('c');
  Inode := Flag('i');
  Names := Flag('u');
  Invisible := Flag('v') and not All;
  Seconds := Flag('y');
  Dirs := Flag('D');
  FilesOnly := Flag('F');
  NoSort := Flag('s');
  if Dirs and FilesOnly then begin
    Text('illegal flag combination -D & -F'#10);
    Service(lmStop)
  end;
  Detailed := Flag('l') or ByTime or Names;
  After := DateLimit(lmAfter,0);
  Before := DateLimit(lmBefore,High(Integer));
  if Before<After then begin
    Text('degenerated time range');
    Flush;
    Service(lmStop)
  end;
  if Detailed then begin
    Service(lmCalendar,Service(lmClock),@Today);
    NowYear := Today.Year
  end;
  if Api.WordCount=0 then Tree(-1)
  else for I:=0 to Api.WordCount-1 do Tree(I);
  Flush
end;
