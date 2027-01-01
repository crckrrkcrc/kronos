program UsrEx;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmClock, UsrFileIO, StdIO, tskArgs, BIO, osKernel;

{ sys/util/ex/ex.m. The keyboard, viewport, command line and macros all
  belong to the editing task. ClockOp decodes one Kronos Keyboard key. }
procedure Run;
const
  MaxLine=255;
  MaxRows=16384;
  MaxText=304*1024;
  Height=23;
  Width=79;
  KeyUp=128; KeyDown=129; KeyRight=130; KeyLeft=131;
  PageUp=132; PageDown=133; Home=134; Last=135;
  Delete=136; Insert=137; BackTab=138; NewLine=139;
  F1=144; F2=145; F3=146; F4=147; F5=148;
  F6=149; F7=150; F8=151; F9=152; F10=153;
  Gold=1; Bronze=2; Silver=3;
  MaxMacro=128;
  MaxFrames=16;
type
  TLine=array[0..MaxLine] of AnsiChar;
  TPath=array[0..255] of AnsiChar;
  TMark=record Row,Col: Integer end;
  TMacro=record
    Count: Integer;
    Data: array[0..MaxMacro-1] of Byte
  end;
  TPlayback=record
    Id,Index: Integer
  end;
var
  TextData: array[0..MaxText-1] of AnsiChar;
  Start: array[0..MaxRows] of Integer;
  Rows,Size,Y,X,Top,Left: Integer;
  EOL: AnsiChar;
  FileName: TPath;
  Modified,InsertMode,Alarm,Quit: Boolean;
  TabSize,RightMargin: Integer;

  Action,DirtyFrom,DirtyUntil,Recording,Depth,UndoRow,UndoCol: Integer;
  First,Final: TMark;
  SavedRow,I: Integer;
  LastLine,Previous,Deleted,Search,Message: TLine;
  Replay: array[0..MaxFrames-1] of TPlayback;
  Programs: array[0..511] of TMacro;
  Macro: TMacro;
  Rectangular,Refresh,OldLine: Boolean;
  Buffer: array[0..8191] of AnsiChar;
  Cursor: Integer;


  {$I usrexstore.inc}

  procedure Flush;
  begin
    if Cursor>0 then StdIO.WriteString(@Buffer,Cursor);
    Cursor:=0;
    BIO.CopyOp(cmFlush,0,nil)
  end;

  procedure Put(C: AnsiChar);
  begin
    if Cursor=Length(Buffer) then Flush;
    Buffer[Cursor]:=C; Inc(Cursor)
  end;

  procedure Text(S: PAnsiChar);
  begin
    while S^<>#0 do begin Put(S^); Inc(S) end
  end;

  procedure Digits(N,Places: Integer; Padding: AnsiChar='0');
  var V: array[0..9] of AnsiChar;
      Q,L: Integer;
  begin
    L:=0;
    repeat
      Q:=Cardinal(N) div 10;
      V[L]:=Chr(Ord('0')+N-Q*10);
      N:=Q; Inc(L)
    until N=0;
    while Places>L do begin Put(Padding); Dec(Places) end;
    while L>0 do begin Dec(L); Put(V[L]) end
  end;

  procedure Position(Row,Column: Integer);
  begin
    Text(#27'['); Digits(Row+1,1); Put(';'); Digits(Column+1,1); Put('H')
  end;

  procedure Notice(S: PAnsiChar);
  begin
    CopyText(@Message,S,Width);
    if Alarm and (S^<>#0) then Put(#7)
  end;

  procedure ClearMark;
  begin
    First.Row:=-1; Final.Row:=-1; Refresh:=True
  end;

  procedure Mark(Which: Integer);
  begin
    if Which<>1 then begin First.Row:=Y; First.Col:=X end;
    if Which<>0 then begin Final.Row:=Y; Final.Col:=X end;
    Refresh:=True
  end;

  function Frame: Boolean;
  begin
    Result:=(First.Row>=0) and (Final.Row>=First.Row) and (Final.Row<Rows);
    if not Result then Notice('NO BEGIN/END MARKS')
  end;

  procedure Dirty(A,B: Integer);
  begin
    if A<DirtyFrom then DirtyFrom:=A;
    if B>DirtyUntil then DirtyUntil:=B
  end;

  procedure Status;
  var I,N: Integer;
      Clock: TArmDate;
  begin
    Position(23,0);
    Text(#27'[37m'#27'[40m');
    if Message[0]<>#0 then begin
      Text(@Message); N:=Span(@Message);
      while N<Width do begin Put(' '); Inc(N) end
    end else begin
      Text('<<< SCREEN '); Digits(Y-Top,2); Put(':'); Digits(X,3);
      if InsertMode then Text('  INS on ') else Text('  INS off');
      if Alarm then Text('  BELL on ') else Text('  BELL off');
      osKernel.ClockOp(clkUnpack,osKernel.ClockOp(clkTime,0,nil),@Clock);
      I:=Clock.Hour;
      if I>=12 then Dec(I,12);
      Text('    '); Digits(I,2,' '); Put(':'); Digits(Clock.Minute,2);
      if Clock.Hour<12 then Text(' a.m. ') else Text(' p.m. ');
      Digits(Y,5); Text(' FILE ');
      I:=0;
      while (I<13) and (FileName[I]<>#0) do begin Put(FileName[I]); Inc(I) end;
      while I<13 do begin Put(' '); Inc(I) end;
      Text(' >>>')
    end;
    Text(#27'[0m')
  end;

  procedure Paint(Line: Integer);
  var I,N: Integer;
      R: TCopyRequest;
      Raw: array[0..Width] of AnsiChar;
      Marked: Boolean;
  begin
    Position(Line-Top,0);
    N:=LineSize(Line)-Left;
    if N>Width then N:=Width;
    if N>0 then begin
      Marked:=(First.Row>=0) and (Line>=First.Row) and (Line<=Final.Row);
      if Marked then Text(#27'[7m');
      for I:=0 to N-1 do Raw[I]:=TextData[Start[Line]+Left+I];
      Raw[N]:=#0; R.Source:=@Raw;
      BIO.CopyOp(cmDecode,0,@R);
      Text(R.Target);
      if Marked then Text(#27'[0m')
    end;
    Text(#27'[K')
  end;

  procedure Present;
  var I: Integer;
  begin
    if X<0 then X:=0;
    if X>MaxLine-1 then X:=MaxLine-1;
    if Y<0 then Y:=0;
    if Y>Rows then Y:=Rows;
    if Y<Top then begin Top:=Y; Refresh:=True end;
    if Y>=Top+Height then begin Top:=Y-Height+1; Refresh:=True end;
    if X<Left then begin Left:=X and not 7; Refresh:=True end;
    if X>=Left+Width then begin Left:=(X-Width+8) and not 7; Refresh:=True end;
    Text(#27'[?25l');
    if Refresh then Dirty(Top,Top+Height-1);
    for I:=Top to Top+Height-1 do
      if (I>=DirtyFrom) and (I<=DirtyUntil) then Paint(I);
    Refresh:=False; DirtyFrom:=MaxRows; DirtyUntil:=-1;
    Status;
    Position(Y-Top,X-Left);
    Text(#27'[?25h'); Flush
  end;

  function Key: Integer;
  begin
    while Depth>0 do with Replay[Depth-1] do begin
      if Index<Programs[Id].Count then begin
        Result:=Programs[Id].Data[Index]; Inc(Index);
        Exit
      end;
      Dec(Depth)
    end;
    Flush;
    Result:=osKernel.ClockOp(clkReadKey,clkTextKey,nil);
    if Result<0 then begin Quit:=True; Exit(-1) end;
    if Recording<>0 then begin
      if Macro.Count=MaxMacro then begin Notice('MACRO TOO LONG'); Recording:=0 end
      else begin Macro.Data[Macro.Count]:=Result; Inc(Macro.Count) end
    end
  end;

  procedure NameMacro(IsGold: Boolean);
  var K,Slot,I: Integer;
  begin
    if Recording=0 then begin Notice('NO MACRO'); Exit end;
    Recording:=0;
    Position(23,0); Text(#27'[7mMACRO KEY -> '#27'[0m'#27'[K');
    K:=Key;
    if (K<32) or (K>255) then Exit;
    Slot:=K+256*Ord(IsGold);
    if Macro.Count>=2 then Dec(Macro.Count,2);
    Programs[Slot].Count:=Macro.Count;
    for I:=0 to Macro.Count-1 do Programs[Slot].Data[I]:=Macro.Data[I];
    Notice('')
  end;

  procedure Play(K: Integer; IsGold: Boolean);
  var I,Slot: Integer;
  begin
    if (K<0) or (K>255) then Exit;
    Slot:=K+256*Ord(IsGold);
    if Programs[Slot].Count=0 then begin Notice('UNDEFINED MACRO'); Exit end;
    if Depth=Length(Replay) then begin Notice('MACRO NESTING'); Exit end;
    for I:=0 to Depth-1 do if Replay[I].Id=Slot then begin Notice('RECURSIVE MACRO'); Exit end;
    Replay[Depth].Id:=Slot; Replay[Depth].Index:=0; Inc(Depth)
  end;

  procedure Split(WithReturn: Boolean);
  var A,B: TLine;
      I,N: Integer;
  begin
    if Y>=Rows then Exit;
    Fetch(Y,A); N:=LineSize(Y);
    for I:=0 to N-1 do
      if I<X then B[I]:=' ' else B[I]:=A[I];
    if X>=N then N:=0;
    B[N]:=#0;
    if X<N then A[X]:=#0;
    SetLine(Y,A); AddLine(Y+1,B);
    if WithReturn then begin
      Inc(Y); X:=0;
      while (X<N) and (B[X]=' ') do Inc(X);
      if X=N then X:=0;
      I:=X;
      while (I<N) and (B[I]=' ') do Inc(I);
      if X<N then begin
        for I:=0 to N-X do B[I]:=B[X+I];
        SetLine(Y,B); X:=0
      end
    end;
    Dirty(Y-1,Y+Height)
  end;

  procedure PutChar(C: AnsiChar; Ins: Boolean);
  var S: TLine;
      I,N: Integer;
  begin
    if (X<0) or (X>=MaxLine) then begin Notice('LINE TOO LONG'); Exit end;
    Fetch(Y,S); N:=LineSize(Y);
    if Ins and (N=MaxLine) then begin
      while (N>0) and (S[N-1]=' ') do Dec(N);
      if N<MaxLine then begin
        S[N]:=#0; SetLine(Y,S)
      end else if X=0 then begin
        S[0]:=#0; AddLine(Y,S); Refresh:=True
      end else Split(True);
      N:=LineSize(Y); Fetch(Y,S)
    end;
    while N<X do begin S[N]:=' '; Inc(N) end;
    if Ins then begin
      for I:=N downto X+1 do S[I]:=S[I-1];
      Inc(N)
    end else if X=N then Inc(N);
    S[X]:=C; S[N]:=#0;
    SetLine(Y,S); Inc(X);
    Dirty(Y,Y)
  end;

  procedure Cut(A,B: Integer);
  var S: TLine;
      N,I: Integer;
  begin
    N:=LineSize(Y);
    if B>N then B:=N;
    if (A<0) or (A>=B) then Exit;
    Fetch(Y,S);
    for I:=B to N do S[A+I-B]:=S[I];
    SetLine(Y,S);
    Dirty(Y,Y)
  end;

  procedure DeleteLine;
  begin
    if Y>=Rows then Exit;
    Fetch(Y,Deleted); UndoRow:=Y; UndoCol:=X;
    EraseLine(Y); Dirty(Y,Y+Height)
  end;

  procedure Undo;
  begin
    if (UndoRow<0) or (UndoRow>Rows) then Exit;
    Y:=UndoRow; X:=UndoCol; UndoRow:=-1;
    AddLine(Y,Deleted); Refresh:=True
  end;

  procedure Duplicate;
  var S: TLine; N,J: Integer;
  begin
    if Y>=Rows then Exit;
    Fetch(Y,S); N:=LineSize(Y);
    if N<=X then S[0]:=#0 else for J:=0 to X-1 do S[J]:=' ';
    AddLine(Y+1,S); Inc(Y);
    Dirty(Y-1,Y+Height)
  end;

  procedure ShiftLine(D: Integer);
  var A,B: TLine;
  begin
    if (Y>=Rows) or (Y+D<0) or (Y+D>=Rows) then Exit;
    Fetch(Y,A); Fetch(Y+D,B);
    SetLine(Y,B); SetLine(Y+D,A); Inc(Y,D); Refresh:=True
  end;

  procedure AtWord(Right,DeleteWord,Skip: Boolean);
  var L,N: Integer;
  begin
    L:=X; N:=LineSize(Y);
    if Right then begin
      while (X<N) and (At(Y,X)=' ') do Inc(X);
      while (X<N) and (At(Y,X)<>' ') do Inc(X);
      if Skip then while (X<N) and (At(Y,X)=' ') do Inc(X);
      if DeleteWord then begin Cut(L,X); X:=L end
    end else begin
      while (X>0) and (At(Y,X-1)=' ') do Dec(X);
      while (X>0) and (At(Y,X-1)<>' ') do Dec(X);
      if DeleteWord then Cut(X,L)
    end
  end;

  procedure JoinPrevious;
  var A,B: TLine;
      N,I,M: Integer;
  begin
    if Y=0 then Exit;
    Fetch(Y,B); Dec(Y);
    Fetch(Y,A); N:=LineSize(Y); M:=Span(@B);
    if N+M>MaxLine then begin Inc(Y); Notice('LINE TOO LONG'); Exit end;
    for I:=0 to M do A[N+I]:=B[I];
    EraseLine(Y+1); SetLine(Y,A); X:=N; Refresh:=True
  end;

  procedure ScrollTo(Point: TMark);
  begin
    if Point.Row<0 then begin Notice('NO BEGIN/END MARKS'); Exit end;
    X:=Point.Col; Y:=Point.Row
  end;

  procedure FrameCommand(What: AnsiChar);
  var I,J,L,N,V,VaryCol,FirstCol,EndCol: Integer;
      S: TLine;
  begin
    if not Frame then Exit;
    N:=Final.Row-First.Row+1;
    if (What in ['I','M']) and (Rows+N>MaxRows) then NoRoom;
    if (What in ['I','M','O']) and (Y>=First.Row) and (Y<=Final.Row) then begin
      Notice('OVERLAPPED BLOCK'); Exit
    end;
    L:=First.Row; V:=Y; VaryCol:=X;
    FirstCol:=First.Col; EndCol:=Final.Col+1;
    if Rectangular and (FirstCol>=EndCol) then begin Notice('INVALID RECTANGLE'); Exit end;
    if What in ['I','M','O'] then begin
      for I:=0 to N-1 do begin
        Fetch(L+I,S);
        if Rectangular then begin
          Y:=V+I; X:=VaryCol;
          if Y>=MaxRows then NoRoom;
          for J:=FirstCol to EndCol-1 do
            if X<MaxLine then PutChar(At(L+I,J),What<>'O')
        end else if What='O' then SetLine(V+I,S)
        else begin AddLine(V+I,S); if V<L then Inc(L) end
      end
    end;
    if What in ['D','M','C'] then begin
      for I:=L+N-1 downto L do begin
        if Rectangular then begin
          Y:=I;
          if What='C' then begin
            Fetch(I,S);
            for J:=FirstCol to EndCol-1 do if J<LineSize(I) then S[J]:=' ';
            SetLine(I,S)
          end else Cut(FirstCol,EndCol)
        end else if What='C' then begin S[0]:=#0; SetLine(I,S) end
        else EraseLine(I)
      end;
      if (V>L) and (not Rectangular) and (What<>'C') then Dec(V,N);
      ClearMark
    end;
    X:=VaryCol; Y:=V; Refresh:=True
  end;

  procedure FindNext(FromTop,Replace: Boolean; Replacement: PAnsiChar);
  var A,B,I,J,N,R: Integer;
      S: TLine;
  begin
    N:=Span(@Search);
    if N=0 then begin Notice('EMPTY PATTERN'); Exit end;
    if FromTop then begin A:=0; B:=0 end
    else begin A:=Y; B:=X+1 end;
    while A<Rows do begin
      while B+N<=LineSize(A) do begin
        I:=0;
        while (I<N) and (At(A,B+I)=Search[I]) do Inc(I);
        if I=N then begin
          Y:=A; X:=B;
          if Replace then begin
            R:=Span(Replacement);
            if LineSize(Y)-N+R>MaxLine then begin Notice('LINE TOO LONG'); Exit end;
            Fetch(Y,S);
            if R>N then for J:=LineSize(Y) downto X+N do S[J+R-N]:=S[J]
            else for J:=X+N to LineSize(Y) do S[J+R-N]:=S[J];
            for J:=0 to R-1 do S[X+J]:=Replacement[J];
            SetLine(Y,S); Dirty(Y,Y)
          end;
          Exit
        end;
        Inc(B)
      end;
      Inc(A); B:=0
    end;
    Notice('NOT FOUND')
  end;

  function Prompt(LabelText: PAnsiChar; out Answer: TLine): Boolean;
  var N,K: Integer;
  begin
    Position(Height,0); Text(#27'[0m'#27'[K'); Text(LabelText); N:=0;
    repeat
      K:=Key;
      case K of
        -1,3,27: begin Refresh:=True; Exit(False) end;
        10,13: Break;
        8,127: if N>0 then begin Dec(N); Text(#8' '#8) end;
        32..126,160..255: if N<High(Answer) then begin
          Answer[N]:=Chr(K); Inc(N); Put(Chr(K))
        end
      end
    until False;
    Answer[N]:=#0; Refresh:=True;
    Result:=True
  end;

  function Character(C: AnsiChar): AnsiChar;
  begin
    if (C>='a') and (C<='z') then Result:=Chr(Ord(C)-32) else Result:=C
  end;

  function Parse(var P: PAnsiChar; Default: Integer): Integer;
  var V,Sign: Integer;
  begin
    Sign:=0;
    if P^='+' then begin Sign:=1; Inc(P) end
    else if P^='-' then begin Sign:=-1; Inc(P) end;
    if not (P^ in ['0'..'9']) then Exit(Default);
    V:=0;
    while P^ in ['0'..'9'] do begin
      if V<MaxRows then V:=V*10+Ord(P^)-48;
      Inc(P)
    end;
    if Sign<>0 then V:=Default+V*Sign;
    Result:=V
  end;

  procedure SaveMain;
  begin
    if FileName[0]=#0 then begin Notice('NO OUTPUT FILE NAME'); Exit end;
    if not Modified then Exit;
    Position(23,0); Text(#27'[0mWRITING'#27'[K'); Flush;
    Store(@FileName,0,Rows-1,False);
    Modified:=False;
    Refresh:=True
  end;

  procedure Command;
  var Typed: TLine;
      P,Q: PAnsiChar;
      Op,Separator: AnsiChar;
      FromTop,Append: Boolean;
      I: Integer;
  begin
    if not Prompt('>>> ',Typed) then Exit;
    if Typed[0]=#0 then CopyText(@Typed,@Previous,Length(Typed))
    else CopyText(@Previous,@Typed,Length(Previous));
    P:=@Typed; FromTop:=False;
    while P^ in [' ','$','#','=','!'] do begin
      if P^='!' then FromTop:=True;
      if P^ in ['#','='] then Rectangular:=True;
      Inc(P)
    end;
    if P^=#0 then Exit;
    Op:=Character(P^);
    if (Op in ['+','-','0'..'9','.']) and ((Op<>'.') or (P[1]<>#0)) then begin
      Y:=Parse(P,Y);
      if P^='.' then begin Inc(P); X:=Parse(P,X) end;
      Refresh:=True; Exit
    end;
    Inc(P);
    while P^=' ' do Inc(P);
    case Op of
      '[': Mark(0);
      ']': Mark(1);
      '.': Mark(2);
      '/': ClearMark;
      'J': if P^=']' then ScrollTo(Final) else ScrollTo(First);
      'C','D','I','M','O': FrameCommand(Op);
      'S': begin CopyText(@FileName,P,Length(FileName)); Modified:=True end;
      'W': SaveMain;
      'G': if P^<>#0 then begin
        if Modified then begin
          if not Prompt('SAVE FILE? ',LastLine) then Exit;
          case Character(LastLine[0]) of
            'Y': begin SaveMain; if Modified then Exit end;
            'N': ;
          else Exit
          end
        end;
        CopyText(@FileName,P,Length(FileName)); Load(@FileName,False);
        ClearMark; UndoRow:=-1; OldLine:=False
      end;
      '<': if P^<>#0 then begin Ensure(Y); Load(P,True); Refresh:=True end;
      '>': if Frame then begin
        Append:=P^='>';
        if Append then Inc(P);
        while P^=' ' do Inc(P);
        Store(P,First.Row,Final.Row,Append)
      end;
      'N': FindNext(False,False,nil);
      'F','R': begin
        Separator:=P^;
        if Separator=#0 then Exit;
        Inc(P); Q:=P;
        while (Q^<>#0) and (Q^<>Separator) do Inc(Q);
        if Q^<>#0 then begin Q^:=#0; Inc(Q) end;
        CopyText(@Search,P,Length(Search));
        P:=Q;
        while (Q^<>#0) and (Q^<>Separator) do Inc(Q);
        Q^:=#0;
        FindNext(FromTop,Op='R',P)
      end;
      'E','P': begin
        if Op='E' then CopyText(@Search,'END ',Length(Search))
        else CopyText(@Search,'PROCEDURE ',Length(Search));
        I:=Span(@Search);
        CopyText(@Search[I],P,Length(Search)-I);
        FindNext(FromTop,False,nil)
      end
    else Notice('ILLEGAL COMMAND')
    end
  end;

  procedure Centre;
  var S: TLine;
      I,J,N,P: Integer;
  begin
    if Y>=Rows then Exit;
    Fetch(Y,S); N:=LineSize(Y); I:=0;
    while (I<N) and (S[I]=' ') do Inc(I);
    while (N>I) and (S[N-1]=' ') do Dec(N);
    N:=N-I; P:=(Width-N) div 2;
    if P<0 then P:=0;
    if P>I then for J:=N-1 downto 0 do S[P+J]:=S[I+J]
    else for J:=0 to N-1 do S[P+J]:=S[I+J];
    for J:=0 to P-1 do S[J]:=' ';
    S[P+N]:=#0; X:=P;
    SetLine(Y,S); Dirty(Y,Y)
  end;

  procedure FormatParagraph;
  var I,LastRow,P,J,Space: Integer;
      S: TLine;
  begin
    if (Y>=Rows) or (LineSize(Y)=0) then Exit;
    LastRow:=Y;
    while (LastRow+1<Rows) and (LineSize(LastRow+1)>0) do Inc(LastRow);
    I:=Y;
    while I<=LastRow do begin
      Fetch(I,S); P:=LineSize(I);
      if P>RightMargin then begin
        Space:=RightMargin;
        while (Space>0) and (S[Space]<>' ') do Dec(Space);
        if Space=0 then Space:=RightMargin;
        Y:=I; X:=Space;
        Split(True); Inc(LastRow); Inc(I);
        Continue
      end;
      if I=LastRow then Break;
      J:=0;
      while (J<LineSize(I+1)) and (At(I+1,J)=' ') do Inc(J);
      Space:=J;
      while (Space<LineSize(I+1)) and (At(I+1,Space)<>' ') and
            (P+Space-J<RightMargin-1) do Inc(Space);
      if (Space=J) or ((Space<LineSize(I+1)) and (At(I+1,Space)<>' ')) then begin Inc(I); Continue end;
      S[P]:=' '; Inc(P);
      while J<Space do begin S[P]:=At(I+1,J); Inc(J); Inc(P) end;
      S[P]:=#0; SetLine(I,S);
      Y:=I+1; Cut(0,Space);
      if LineSize(Y)=0 then begin EraseLine(Y); Dec(LastRow) end
    end;
    Y:=I; X:=0; Refresh:=True
  end;

  procedure CurrentTime;
  var D: TArmDate;
      Saved,I: Integer;
  begin
    osKernel.ClockOp(clkUnpack,osKernel.ClockOp(clkTime,0,nil),@D);
    Saved:=Cursor;
    Text(' '); Digits(D.Day,2); Put('-'); Digits(D.Month,2); Put('-');
    Digits(D.Year,4); Put(' '); Digits(D.Hour,2); Put(':'); Digits(D.Minute,2);
    for I:=Saved to Cursor-1 do PutChar(Buffer[I],True);
    Cursor:=Saved
  end;

  procedure Setup;
  var Answer: TLine;
      P: PAnsiChar;
      Value: Integer;
  begin
    repeat
      if not Prompt('SETUP  7 INS   8 BELL   T TAB   R RIGHT MARGIN   0 EXIT > ',Answer) then Exit;
      case Character(Answer[0]) of
        #0,'0': Exit;
        '7': InsertMode:=not InsertMode;
        '8': Alarm:=not Alarm;
        'T','R': begin
          if not Prompt('VALUE > ',LastLine) then Continue;
          P:=@LastLine;
          Value:=Parse(P,0);
          if (Value<1) or (Value>MaxLine) then begin Notice('OUT OF RANGE'); Exit end;
          if Character(Answer[0])='T' then TabSize:=Value else RightMargin:=Value
        end
      end
    until False
  end;

  procedure Special(Prefix,K: Integer);
  var S: TLine;
  begin
    if K<0 then Exit;
    case Prefix of
      Gold: case K of
        PageUp: begin Y:=0; X:=0 end;
        PageDown: begin
          if Rows>0 then Y:=Rows-1 else Y:=0;
          X:=LineSize(Y)
        end;
        KeyLeft: X:=0;
        KeyRight: X:=LineSize(Y);
        KeyUp: AtWord(False,False,True);
        KeyDown: AtWord(True,False,True);
        Delete: AtWord(True,True,True);
        8: AtWord(False,True,True);
        F7: if Y>0 then begin Fetch(Y-1,S); SetLine(Y,S); Dirty(Y,Y) end;
        F4: begin DeleteLine; JoinPrevious end;
        F3: Split(True);
        F1: Command;
        F2: Undo;
        F10: Setup;
        Ord('{'): begin Recording:=1; Macro.Count:=0; Notice('G O L D') end;
        Ord('}'): NameMacro(True);
        Ord('&'): CurrentTime
      else Play(K,True)
      end;
      Bronze: case K of
        F1: if OldLine then begin SetLine(Y,LastLine); Dirty(Y,Y) end;
        KeyLeft,KeyUp: AtWord(False,False,True);
        KeyRight,KeyDown: AtWord(True,False,False);
        Delete: AtWord(True,True,False);
        8: AtWord(False,True,False);
        Ord('{'): begin Recording:=2; Macro.Count:=0; Notice('B R O N Z E') end;
        Ord('}'): NameMacro(False)
      else Play(K,False)
      end;
      Silver: case K of
        KeyUp: ScrollTo(First);
        KeyDown: ScrollTo(Final);
        Ord('['): Mark(0);
        Ord(']'): Mark(1);
        Ord('.'): Mark(2);
        Ord('/'): ClearMark;
        KeyRight: FindNext(False,False,nil);
        Ord('w'),Ord('W'): SaveMain;
        Ord('@'),Ord('1'): FormatParagraph;
        Ord('!'),Ord('2'): Centre;
        Ord('<'),Ord('('): Left:=X;
        Ord('>'),Ord(')'): begin Left:=0; X:=0 end;
        Ord('+'): Refresh:=True;
        Ord('-'): ClearMark
      else Notice('UNDEFINED KEY')
      end
    end
  end;

  procedure Tabulate(ForwardTab: Boolean);
  var Stop: Integer;
  begin
    Stop:=0;
    while Stop<X do Inc(Stop,TabSize);
    if ForwardTab then begin
      if Stop=X then Inc(Stop,TabSize)
    end else if Stop>0 then Dec(Stop,TabSize);
    X:=Stop
  end;

  procedure Process(K: Integer);
  var C: AnsiChar;
  begin
    if K<0 then begin Quit:=True; Exit end;
    case K of
      5: begin
        if FileName[0]=#0 then begin Notice('NO OUTPUT FILE NAME'); Exit end;
        SaveMain; Quit:=True
      end;
      7: Alarm:=not Alarm;
      8: if X>0 then begin Dec(X); Cut(X,X+1) end;
      9: Tabulate(True);
      10: begin Cut(X,LineSize(Y)); X:=0; Inc(Y) end;
      13: if InsertMode then Split(True) else X:=0;
      23: JoinPrevious;
      4: Split(False);
      26: InsertMode:=not InsertMode;
      30,NewLine: begin X:=0; Inc(Y) end;
      27: begin
        Depth:=0; Recording:=0;
        Notice('BREAK')
      end;
      KeyUp: Dec(Y);
      KeyDown: Inc(Y);
      KeyRight: Inc(X);
      KeyLeft: if X>0 then Dec(X) else begin
        if Y>0 then Dec(Y);
        X:=LineSize(Y)
      end;
      BackTab: Tabulate(False);
      Home: begin X:=0; Dec(Y) end;
      Last: X:=LineSize(Y);
      PageUp: begin Dec(Y,Height-1); Dec(Top,Height-1); if Top<0 then Top:=0; Refresh:=True end;
      PageDown: begin
        if Y+Height>Rows then Y:=Rows else Inc(Y,Height-1);
        Top:=Y; Refresh:=True
      end;
      Delete: Cut(X,X+1);
      Insert: begin PutChar(' ',True); Dec(X) end;
      F1: Special(Gold,Key);
      F2: Special(Bronze,Key);
      F3: Split(False);
      F4: DeleteLine;
      F5: ShiftLine(-1);
      F6: ShiftLine(1);
      F7: Duplicate;
      F8: Cut(X,LineSize(Y));
      F9: Command;
      F10: Special(Silver,Key);
      32..126,160..255: begin
        C:=Chr(K);
        PutChar(C,InsertMode)
      end
    end
  end;

begin
  Cursor:=0; Depth:=0; Recording:=0; Macro.Count:=0;
  for I:=0 to High(Programs) do Programs[I].Count:=0;
  First.Row:=-1; Final.Row:=-1; Rectangular:=False;
  Left:=0; Top:=0; X:=0; Y:=0; UndoRow:=-1;
  Message[0]:=#0; Previous[0]:=#0; Search[0]:=#0;
  DirtyFrom:=0; DirtyUntil:=Height;
  TabSize:=8; RightMargin:=64;
  Quit:=False; Refresh:=True; InsertMode:=True; Alarm:=True; OldLine:=False;
  if tskArgs.WordCount>0 then CopyText(@FileName,tskArgs.WordAt(0),Length(FileName))
  else FileName[0]:=#0;
  if FileName[0]<>#0 then begin
    Text(#27'[H'#27'[2JREADING'); Flush; Load(@FileName,False)
  end else begin Rows:=0; Size:=0; Start[0]:=0; Modified:=False; EOL:=#30 end;
  if tskArgs.HasFlag('-','w') then FileName[0]:=#0;
  osKernel.ClockOp(clkStyle,2,nil);
  Text(#27'[H'#27'[2J');
  repeat
    if (not OldLine) or (SavedRow<>Y) then begin
      Fetch(Y,LastLine); SavedRow:=Y; OldLine:=True
    end;
    if X<0 then X:=0;
    if X>=MaxLine then X:=MaxLine-1;
    if Y<0 then Y:=0;
    if Y>Rows then Y:=Rows;
    if Depth=0 then Present;
    Action:=Key;
    Message[0]:=#0;
    Process(Action)
  until Quit;
  Text(#27'[0m'#27'[?25h'#27'[22;1H'#27'[J');
  osKernel.ClockOp(clkStyle,0,nil);
  Flush
end;

begin
  Run
end.
