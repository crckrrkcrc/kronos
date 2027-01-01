program UsrWM;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmClock, UsrFileIO, StdIO, tskArgs, BIO, osKernel;

{ WordMaker 2 stores NUL-terminated lines, including a final empty line.
  Reuse Ex's line index and staged writer. Smaller buffers leave room
  for the previous line, search and block operations on the task stack. }
procedure Run;
const
  MaxLine=255;
  MaxRows=16384;
  MaxText=304*1024;
  MenuRows=8;
  White=#27'[37m';
  Green=#27'[32m';
  KeyUp=128; KeyDown=129; KeyRight=130; KeyLeft=131;
  PageUp=132; PageDown=133; Home=134; Last=135;
  Delete=136; Insert=137;
type
  TLine=array[0..MaxLine] of AnsiChar;
  TPath=array[0..255] of AnsiChar;
  TMark=record Row,Col: Integer end;
var
  TextData: array[0..MaxText-1] of AnsiChar;
  Start: array[0..MaxRows] of Integer;
  Rows,Size,Y,X,Top,Left: Integer;
  EOL: AnsiChar;
  Check: TCopyRequest;
  Path: TPath;
  Modified,InsertMode,Done,Menu,MenuDirty,PastEnd: Boolean;
  First,Final: TMark;
  LastLine,Pattern,Replacement,Info: TLine;
  PrevRow,KeyCode,Margin,Height: Integer;
  Width,StatusRow,PathWidth: Integer;
  Output: array[0..8191] of AnsiChar;
  Cursor: Integer;

  {$I usrexstore.inc}

  procedure Flush;
  begin
    if Cursor>0 then StdIO.WriteString(@Output,Cursor);
    Cursor:=0;
    BIO.CopyOp(cmFlush,0,nil)
  end;

  procedure Put(C: AnsiChar);
  begin
    if Cursor=Length(Output) then Flush;
    Output[Cursor]:=C; Inc(Cursor)
  end;

  procedure Print(S: PAnsiChar);
  begin
    while S^<>#0 do begin Put(S^); Inc(S) end
  end;

  procedure Digits(N: Integer);
  var S: array[0..9] of AnsiChar;
      Q,I: Integer;
  begin
    I:=Length(S);
    repeat
      Q:=N div 10;
      Dec(I); S[I]:=Chr(Ord('0')+N-Q*10);
      N:=Q
    until N=0;
    while I<Length(S) do begin Put(S[I]); Inc(I) end
  end;

  procedure Go(Row,Col: Integer);
  begin
    Print(#27'['); Digits(Row+1); Put(';'); Digits(Col+1); Put('H')
  end;

  function Key: Integer;
  begin
    Flush;
    Result:=osKernel.ClockOp(clkReadKey,clkEditorKey,nil);
    if Result<0 then Done:=True
  end;

  { WMUtil.BigMTxt reserves eight rows. Prefix menus list the commands
    available in this editor and accept the next letter without Ctrl. }
  procedure DrawMenu(Prefix: Integer);
  var Row: Integer;

    procedure Item(S: PAnsiChar);
    begin
      Go(Row,0); Print(S); Print(#27'[K'); Inc(Row)
    end;

  begin
    Row:=0;
    Print(White);
    case Prefix of
      11: begin
        Item('                   < < <     B L O C K  M E N U      > > >');
        Item('  [-Saving Files-]     : [-Block Operations-]    : [-File Operations-]');
        Item('  S Save and resume    : B Begin    K End        : R Read file');
        Item('  D Save and finish    : H Hide marks            : W Write block');
        Item('  X Save and exit      : C Copy     Y Delete');
        Item('  Q Abandon file       : V Move')
      end;
      17: begin
        Item('                   < < <     Q U I C K   M E N U     > > >');
        Item('  [- Cursor Movement -]    : [-Delete-]          : [-Search-]');
        Item('  S Line start  D Line end : Y To end of line    : F Find text');
        Item('  E Top screen  X Bottom   :                     : A Find and replace');
        Item('  R Top file    C End file');
        Item('  B Top block   K End block')
      end;
      28: begin
        Item('                   < < <   O N S C R E E N   M E N U   > > >');
        Item('  [- Formatting -]');
        Item('  C Centre line');
        Item('  R Set right margin at cursor')
      end;
    else
      Item('                   < < <      M A I N    M E N U     > > >');
      Item('  [- Cursor Movement -]   : [-Delete-]    : [-Miscellaneous-]   : [-Menus-]');
      Item(' ^S Left     ^D Right     : ^G Character  : ^I Tab   ^B Reform  :');
      Item(' ^A Prev word ^F Next word: BS Char left  : ^V Insert on/off    : ^K Block');
      Item(' ^E Line up  ^X Line down : ^T Word right : ^L Repeat find      : ^Q Quick');
      Item('      [--Scrolling--]     : ^Y Line       : Enter Split line    : ^\ Onscreen');
      Item(' ^Z Up       ^W Down      : [---Help---]  : ^U Undo last line   :');
      Item(' ^C Next     ^R Prev page : ^J Menu on/off: ^QF Find ^QA Replace: ^KX Save/exit')
    end;
    if Prefix<>0 then begin
      while Row<MenuRows-1 do Item('');
      Item('  Space returns to Main Menu')
    end;
    MenuDirty:=Prefix<>0
  end;

  function Letter(Prefix: Integer): Integer;
  begin
    if Menu then begin
      Print(#27'[?25l'); DrawMenu(Prefix)
    end;
    Result:=Key;
    if Result in [65..90,97..122] then Result:=Result and 31
  end;

  procedure Show(S: PAnsiChar);
  var Request: TCopyRequest;
  begin
    Request.Source:=S;
    BIO.CopyOp(cmDecode,0,@Request);
    Print(Request.Target)
  end;

  procedure ScreenSize;
  var Columns,Lines: Integer;
  begin
    Columns:=osKernel.ClockOp(clkIsTty,ttyColumns,nil);
    Lines:=osKernel.ClockOp(clkIsTty,ttyRows,nil);
    if (Columns<80) or (Lines<24) then begin
      Columns:=80; Lines:=24
    end;
    { Leave the last cell free to avoid wrapping into the following row. }
    Width:=Columns-1;
    if Width>MaxLine then Width:=MaxLine;
    StatusRow:=Lines-1;
    PathWidth:=Width-50  { longest status prefix, including line and column }
  end;

  procedure StatusLine;
  begin
    Go(StatusRow,0); Print(White); Print(#27'[K'#27'[?25h')
  end;

  procedure FileLabel;
  var N: Integer;
  begin
    N:=Span(@Path);
    if N>PathWidth then begin
      Print('...'); Print(@Path[N-PathWidth+3])
    end else Print(@Path)
  end;

  function Ask(Prompt: PAnsiChar; out Name: TLine): Boolean;
  var N,K,Available,Offset: Integer;
  begin
    Available:=Width-Span(Prompt);
    N:=0;
    repeat
      Offset:=N-Available;
      if Offset<0 then Offset:=0;
      Name[N]:=#0;
      StatusLine; Print(Prompt); Print(@Name[Offset]);
      K:=Key;
      case K of
        -1,27: Exit(False);
        10,13: Break;
        8: if N>0 then Dec(N);
        32..126,160..255: if N<MaxLine then begin
          Name[N]:=Chr(K); Inc(N)
        end
      end
    until False;
    Result:=True
  end;

  function Confirm(Prompt: PAnsiChar): Boolean;
  var K: Integer;
  begin
    StatusLine; Print(Prompt);
    repeat K:=Key until (K in [27,89,121,78,110]) or (K<0);
    Result:=K in [89,121]
  end;

  procedure Paint;
  var I,J,N,A: Integer;
      Line: TLine;
  begin
    if Menu then A:=MenuRows else A:=0;
    Height:=StatusRow-A;
    if Y<Top then Top:=Y;
    if Y>=Top+Height then Top:=Y-Height+1;
    if X<Left then Left:=X and not 7;
    if X>=Left+Width then Left:=X-Width+1;
    Print(#27'[?25l');
    if Menu and MenuDirty then DrawMenu(0);
    Print(Green);
    for I:=Top to Top+Height-1 do begin
      Go(I-Top+A,0);
      if (First.Row>=0) and (I>=First.Row) and (I<=Final.Row) then Print(#27'[7m');
      N:=LineSize(I)-Left;
      if N>Width then N:=Width;
      if N>0 then begin
        for J:=0 to N-1 do begin
          Line[J]:=At(I,Left+J);
          if Line[J]<#32 then Line[J]:=' '
        end;
        Line[N]:=#0; Show(@Line)
      end;
      Print(#27'[K'#27'[27m')
    end;
    StatusLine;
    if Info[0]<>#0 then Print(@Info)
    else begin
      Print('WordMaker 2  Line '); Digits(Y+1); Print('  Col '); Digits(X+1);
      if InsertMode then Print('  INS') else Print('  OVR');
      Print('  <1  >'); Digits(Margin);
      if Modified then Put('*') else Put(' ');
      Print('  ');
      FileLabel
    end;
    Go(Y-Top+A,X-Left); Print(#27'[?25h'); Flush
  end;

  procedure Mark(var M: TMark);
  begin M.Row:=Y; M.Col:=X end;

  procedure Jump(const M: TMark);
  begin
    if (M.Row>=0) and (M.Row<Rows) then begin X:=M.Col; Y:=M.Row end
  end;

  procedure Touch;
  begin
    if PrevRow<>Y then begin
      PrevRow:=Y; Fetch(Y,LastLine)
    end
  end;

  procedure WriteOne(C: AnsiChar);
  var S: TLine;
      I,N: Integer;
  begin
    Fetch(Y,S); N:=LineSize(Y);
    if (X>=MaxLine) or (InsertMode and (N=MaxLine)) then begin
      CopyText(@Info,'Line longer than 255',Length(Info)); Exit
    end;
    while N<X do begin S[N]:=' '; Inc(N) end;
    if InsertMode then begin
      for I:=N downto X+1 do S[I]:=S[I-1];
      Inc(N)
    end else if X=N then Inc(N);
    S[X]:=C; S[N]:=#0; SetLine(Y,S); Inc(X)
  end;

  procedure Remove(A,B: Integer);
  var S: TLine;
      I,N: Integer;
  begin
    N:=LineSize(Y);
    if B>N then B:=N;
    if (A<0) or (A>=B) then Exit;
    Fetch(Y,S);
    for I:=B to N do S[A+I-B]:=S[I];
    SetLine(Y,S)
  end;

  procedure Split;
  var S: TLine;
      I,N: Integer;
  begin
    N:=LineSize(Y); Fetch(Y,S);
    if X>N then X:=N;
    for I:=X to N-1 do S[I-X]:=S[I];
    S[N-X]:=#0; AddLine(Y+1,S);
    Fetch(Y,S); S[X]:=#0; SetLine(Y,S); Inc(Y); X:=0;
    PrevRow:=-1
  end;

  procedure Erase;
  var I,N,M: Integer;
      S: TLine;
  begin
    N:=LineSize(Y);
    if X<N then begin Remove(X,X+1); Exit end;
    if Y+1>=Rows then Exit;
    M:=LineSize(Y+1);
    if X+M>MaxLine then Exit;
    Fetch(Y,S);
    for I:=N to X-1 do S[I]:=' ';
    for I:=0 to M-1 do S[X+I]:=At(Y+1,I);
    S[X+M]:=#0;
    EraseLine(Y+1); SetLine(Y,S)
  end;

  procedure Back;
  begin
    if X>0 then begin Dec(X); Remove(X,X+1) end
    else if Y>0 then begin Dec(Y); X:=LineSize(Y); Erase end
  end;

  procedure Save;
  var Req: TCopyRequest;
      Backup: TPath;
      Pos,N: Integer;
      Block: array[0..4095] of Byte;
  begin
    Req.Source:=@Path;
    N:=BIO.CopyOp(cmStat,0,@Req);
    if (N<>copyMissing) and (N<>0) then BIO.CopyOp(cmCheck,N,@Req);
    if (N=0) and tskArgs.HasFlag('-','b') then begin
      Pos:=Span(@Path);
      if Pos+2>High(Backup) then StdIO.Fail('file name too long');
      CopyText(@Backup,@Path,Length(Backup));
      Backup[Pos]:='.'; Backup[Pos+1]:='b'; Backup[Pos+2]:=#0;
      Req.Source:=@Backup;
      BIO.CopyOp(cmBeginReplace,Req.Size,@Req);
      Req.Offset:=0;
      while Req.Offset<Req.Size do begin
        N:=Req.Size-Req.Offset;
        if N>Length(Block) then N:=Length(Block);
        ReadAt(@Path,Req.Offset,@Block,N);
        Req.Count:=N; Req.Data:=@Block; BIO.CopyOp(cmWrite,0,@Req);
        Inc(Req.Offset,N)
      end;
      BIO.CopyOp(cmCommitReplace,0,@Req)
    end;
    if Rows=0 then begin LastLine[0]:=#0; AddLine(0,LastLine) end;
    EOL:=#0; Store(@Path,0,Rows-1,False);
    Modified:=False
  end;

  procedure BlockAction(K: Integer);
  var A,B,N,I,Dest: Integer;
      S: TLine;
  begin
    case K of
      2: Mark(First);
      11: Mark(Final);
      8: begin First.Row:=-1; Final.Row:=-1 end;
      4,19,24: begin Save; Done:=K<>19 end;
      17: Done:=(not Modified) or Confirm('Abandon changes? (Y/N)');
      18: if Ask('Read file: ',S) and (S[0]<>#0) then Load(@S,True);
      3,22,23,25: begin
        A:=First.Row; B:=Final.Row;
        if (A<0) or (B<A) or (B>=Rows) then begin
          CopyText(@Info,'No block marked',Length(Info)); Exit
        end;
        if K=23 then begin
          if Ask('Write block: ',S) and (S[0]<>#0) then Store(@S,A,B,False);
          Exit
        end;
        N:=B-A+1; Dest:=Y;
        if PastEnd then Dest:=Rows;
        if K<>25 then begin
          if (Dest>=A) and (Dest<=B) then Exit;
          if (Rows+N>MaxRows) or (Start[B+1]-Start[A]>MaxText-Size) then NoRoom;
          for I:=0 to N-1 do begin
            Fetch(A+I+Ord(Dest<A)*I,S); AddLine(Dest+I,S)
          end;
          if Dest<A then Inc(A,N)
        end;
        if K<>3 then begin
          for I:=1 to N do EraseLine(A);
          if Dest>A then Dec(Dest,N)
        end;
        if K=25 then begin First.Row:=-1; Final.Row:=-1; Y:=A end
        else begin First.Row:=Dest; Final.Row:=Dest+N-1; Y:=Dest end;
        X:=0; PrevRow:=-1
      end
    end
  end;

  procedure Find(K: Integer);
  var N,I,J,L: Integer;
      S: TLine;
  begin
    if K<>12 then begin
      if not Ask('Find: ',Pattern) or (Pattern[0]=#0) then Exit;
      Replacement[0]:=#0;
      if (K=1) and not Ask('Replace with: ',Replacement) then Exit;
      if not Ask('Options: ',S) then Exit
    end;
    N:=Span(@Pattern);
    if N=0 then Exit;
    for I:=Y to Rows-1 do begin
      if I<>Y then X:=0;
      for J:=X to LineSize(I)-N do begin
        L:=0;
        while (L<N) and (At(I,J+L)=Pattern[L]) do Inc(L);
        if L=N then begin
          X:=J; Y:=I;
          if (K=1) and (LineSize(Y)+Span(@Replacement)-N<=MaxLine) then begin
            Remove(X,X+N); L:=0; InsertMode:=True;
            while Replacement[L]<>#0 do begin WriteOne(Replacement[L]); Inc(L) end
          end else Inc(X,N);
          Exit
        end
      end
    end;
    CopyText(@Info,'Not found',Length(Info))
  end;

  procedure Quick(K: Integer);
  begin
    case K of
      1,6: Find(K);
      2: Jump(First);
      11: Jump(Final);
      3: begin Y:=Rows-1; X:=LineSize(Y) end;
      4: X:=LineSize(Y);
      5: Y:=Top;
      18: begin X:=0; Y:=0 end;
      19: X:=0;
      24: Y:=Top+Height-1;
      25: Remove(X,LineSize(Y))
    end
  end;

  procedure Reflow;
  var S: TLine;
      I,N,A,B: Integer;
  begin
    if LineSize(Y)=0 then Exit;
    Fetch(Y,S); I:=0;
    while (I<LineSize(Y)) and (S[I]=' ') do Inc(I);
    if I=LineSize(Y) then Exit;
    if LineSize(Y)-I+4<=MaxLine then begin
      if I<=4 then for B:=LineSize(Y) downto I do S[B-I+4]:=S[B]
      else for B:=I to LineSize(Y) do S[B-I+4]:=S[B];
      for B:=0 to 3 do S[B]:=' ';
      SetLine(Y,S)
    end;
    while Y+1<Rows do begin
      N:=LineSize(Y);
      if (N=0) or (At(Y,N-1)<>#6) or (N+LineSize(Y+1)>MaxLine) then Break;
      Fetch(Y,S); S[N-1]:=' ';
      for I:=0 to LineSize(Y+1)-1 do S[N+I]:=At(Y+1,I);
      S[N+LineSize(Y+1)]:=#0; EraseLine(Y+1); SetLine(Y,S)
    end;
    repeat
      N:=LineSize(Y);
      if N<=Margin then Break;
      A:=Margin;
      while (A>0) and (At(Y,A)<>' ') do Dec(A);
      if A=0 then Break;
      B:=A+1;
      while (B<N) and (At(Y,B)=' ') do Inc(B);
      Fetch(Y,S);
      for I:=B to N do S[I-B]:=S[I];
      AddLine(Y+1,S);
      Fetch(Y,S); S[A]:=#6; S[A+1]:=#0; SetLine(Y,S); Inc(Y)
    until False;
    X:=0
  end;

  procedure Process(K: Integer);
  var S: TLine;
      I: Integer;
  begin
    case K of
      -1: Done:=True;
      1: begin
        while (X>0) and (At(Y,X-1)=' ') do Dec(X);
        while (X>0) and (At(Y,X-1)<>' ') do Dec(X)
      end;
      2: Reflow;
      3,133: Inc(Y,Height-1);
      4,130: Inc(X);
      5,128: Dec(Y);
      6: begin
        while (X<LineSize(Y)) and (At(Y,X)<>' ') do Inc(X);
        while (X<LineSize(Y)) and (At(Y,X)=' ') do Inc(X)
      end;
      7,136: Erase;
      8: Back;
      9: repeat WriteOne(' ') until (X and 7=0) or (X>=MaxLine) or (LineSize(Y)=MaxLine);
      10: begin Menu:=not Menu; MenuDirty:=True end;
      11: BlockAction(Letter(K));
      12: Find(12);
      13: Split;
      17: Quick(Letter(K));
      18,132: Dec(Y,Height-1);
      19,131: if X>0 then Dec(X) else if Y>0 then begin Dec(Y); X:=LineSize(Y) end;
      20: begin
        I:=X;
        while (I<LineSize(Y)) and (At(Y,I)<>' ') do Inc(I);
        while (I<LineSize(Y)) and (At(Y,I)=' ') do Inc(I);
        Remove(X,I)
      end;
      21: if PrevRow=Y then begin SetLine(Y,LastLine); X:=0 end;
      22,137: InsertMode:=not InsertMode;
      23: if Top>0 then Dec(Top);
      24,129: begin Inc(Y); PastEnd:=Y=Rows end;
      25: begin EraseLine(Y); X:=0; PrevRow:=-1 end;
      26: Inc(Top);
      28: case Letter(K) of
        3: begin
          Fetch(Y,S); I:=0;
          while (I<MaxLine) and (S[I]=' ') do Inc(I);
          if I<Span(@S) then begin
            X:=(Margin-Span(@S)+I) div 2; if X<0 then X:=0;
            Remove(0,I);
            I:=X; X:=0; while X<I do WriteOne(' ')
          end
        end;
        18: if X>0 then Margin:=X+1
      end;
      134: X:=0;
      135: X:=LineSize(Y);
      32..126,160..255: WriteOne(Chr(K))
    end
  end;

begin
  PastEnd:=False; Cursor:=0; Top:=0; Left:=0; X:=0; Y:=0; Rows:=0; Size:=0; Start[0]:=0;
  PrevRow:=-1; First.Row:=-1; Final.Row:=-1; Pattern[0]:=#0;
  Info[0]:=#0; Done:=False; InsertMode:=True; Menu:=True; MenuDirty:=True; Margin:=65;
  ScreenSize;
  if tskArgs.WordCount>0 then begin
    if Span(tskArgs.WordAt(0))>=Length(Path) then StdIO.Fail('file name too long');
    CopyText(@Path,tskArgs.WordAt(0),Length(Path))
  end;
  osKernel.ClockOp(clkStyle,2,nil);
  Print(#27'[40m'#27'[37m'#27'[2J'#27'[HWordMaker 2');
  if tskArgs.WordCount=0 then begin
    if not Ask('File name: ',Path) or (Path[0]=#0) then Done:=True
  end;
  if not Done then Load(@Path,False);
  if (Rows=0) and not Done then begin
    Check.Source:=@Path;
    if BIO.CopyOp(cmStat,0,@Check)=copyMissing then begin
      StatusLine; FileLabel; Print('  Create new file? (Y/N)');
      KeyCode:=Key;
      if not (KeyCode in [89,121]) then Done:=True
    end
  end;
  EOL:=#0;
  while not Done do begin
    if Rows=0 then begin LastLine[0]:=#0; AddLine(0,LastLine); Modified:=False end;
    if X<0 then X:=0;
    if X>MaxLine then X:=MaxLine;
    if Y<0 then Y:=0;
    if Y>=Rows then Y:=Rows-1;
    Touch; Paint;
    KeyCode:=Key; Info[0]:=#0;
    if KeyCode<>11 then PastEnd:=False;
    Process(KeyCode)
  end;
  Print(#27'[0m'#27'[?25h');
  Go(StatusRow-2,0); Print(#27'[J');
  if Rows>0 then Print('Edited.'#10);
  osKernel.ClockOp(clkStyle,0,nil);
  Flush
end;

begin
  Run
end.
