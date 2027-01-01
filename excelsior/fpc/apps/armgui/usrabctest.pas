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

  {$I usrabcwords.inc}

  {$I usrabcwrite.inc}

  {$I usrabcindex.inc}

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

  {$I usrabcdate.inc}

  {$I usrabcmerge.inc}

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
