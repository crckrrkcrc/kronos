program UsrKc;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmClock, StdIO, tskArgs, tskEnv, BIO, osKernel, SysUtils;

procedure Run;
{$I usrtextio.inc}
const
  { The bare GUI console has 99 columns and 37 rows. Leave the last row
    available for diagnostics and the cursor after a dialog. }
  PanelWidth=49;
  FileRows=31;
  InnerWidth=PanelWidth-2;
  ScreenWidth=2*PanelWidth+1;
  StatusRow=FileRows+4;
  PromptRow=StatusRow+1;
  Border=#27'[40m'#27'[37m';
  Normal=#27'[44m'#27'[37m';
  Folder=#27'[44m'#27'[36m';
  Selection=#27'[41m'#27'[37m';
  ActiveTitle=#27'[43m'#27'[30m';
  ClearScreen=#27'[2J'#27'[H';
  SortName=0; SortExtension=1; Unsorted=2;
type
  TEntry=record
    Name: array[0..255] of AnsiChar;
    Directory: Boolean
  end;
  TPanel=record
    Path: TName;
    Entries: array[0..511] of TEntry;
    Selected,Last,First,Painted,Order: Integer;
    Active: Boolean
  end;
  PPanel=^TPanel;
var
  Storage: array[0..1] of TPanel;
  Panels: array[0..1] of PPanel;
  Side,K: Integer;
  Source,Dest,Answer: TName;
  ShowClock: Boolean;

  procedure Go(Row,Col: Integer);
  begin
    Print(#27'['); StdIO.WriteNumber(Row);
    Print(';'); StdIO.WriteNumber(Col); Print('H')
  end;

  { One UTF-8 character occupies one terminal cell. Keep a complete suffix
    for paths and a complete prefix for file names, including the marker. }
  procedure Field(S: PAnsiChar; Width: Integer; Tail: Boolean=False; Pad: AnsiChar=' ');
  var Buf: array[0..4*ScreenWidth-1] of AnsiChar;
      I,N,B,Cells: Integer;
  begin
    if Tail then begin
      I:=Span(S); Cells:=Width;
      while (I>0) and (Cells>0) do begin
        Dec(I);
        if (Byte(S[I]) and $C0)<>$80 then Dec(Cells)
      end;
      Inc(S,I)
    end;
    N:=0; Cells:=0;
    while (S^<>#0) and (Cells<Width) do begin
      case Byte(S^) of
        32..126: B:=1;
        $C2..$DF: B:=2;
        $E0..$EF: B:=3;
        $F0..$F4: B:=4;
      else B:=0 end;
      for I:=1 to B-1 do
        if (Byte(S[I]) and $C0)<>$80 then begin B:=0; Break end;
      if B=0 then begin Buf[N]:='?'; Inc(N); Inc(S) end
      else begin
        for I:=0 to B-1 do Buf[N+I]:=S[I];
        Inc(S,B); Inc(N,B)
      end;
      Inc(Cells)
    end;
    while Cells<Width do begin Buf[N]:=Pad; Inc(N); Inc(Cells) end;
    StdIO.WriteString(@Buf,N)
  end;

  function Key: Integer;
  begin
    Service(cmFlush);
    Result:=osKernel.ClockOp(clkReadKey,clkEditorKey,nil)
  end;

  procedure Report(Code: Integer; Path: PAnsiChar);
  begin
    if Code<>0 then Service(cmDiagnostic,Path,Code)
  end;

  function ReadName(Prompt: PAnsiChar): Boolean;
  var N,C,From: Integer;
  begin
    Print(#27'[?25h'); N:=0;
    repeat
      From:=N-(ScreenWidth-Span(Prompt)-2);
      if From<0 then From:=0;
      Answer[N]:=#0;
      Print(#13); Print(Prompt); Print(@Answer[From]); Print(#27'[K');
      C:=Key;
      if (C<0) or (C=27) or (C=10) or (C=13) then Break;
      if C in [8,127] then begin
        if N>0 then Dec(N)
      end else if (C>=32) and (C<128) and (N<255) then begin
        Answer[N]:=Chr(C); Inc(N)
      end
    until False;
    Print(#27'[?25l');
    Result:=(N>0) and (C in [10,13])
  end;

  function Confirm(Prompt: PAnsiChar; DefaultYes: Boolean=True): Boolean;
  var C: Integer;
  begin
    Print(Prompt); C:=Key;
    Result:=(DefaultYes and ((C=13) or (C=10))) or (C=Ord('y')) or (C=Ord('Y'))
  end;

  procedure Notice(Message: PAnsiChar);
  begin
    Go(PromptRow,1); Print(Border); Print(#27'[J');
    Print(Message); Print('  Press a key'); Key
  end;

  function Compare(A,B: PAnsiChar): Integer;
  begin
    while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
    Result:=Ord(A^)-Ord(B^)
  end;

  function Extension(Name: PAnsiChar): PAnsiChar;
  begin
    Result:=nil;
    while Name^<>#0 do begin
      if Name^='.' then Result:=Name+1;
      Inc(Name)
    end;
    if Result=nil then Result:=Name
  end;

  function Before(const A,B: TEntry; Order: Integer): Boolean;
  var Diff: Integer;
  begin
    if A.Directory<>B.Directory then Exit(A.Directory);
    if Order=SortExtension then begin
      Diff:=Compare(Extension(@A.Name),Extension(@B.Name));
      if Diff<>0 then Exit(Diff<0)
    end;
    Result:=Compare(@A.Name,@B.Name)<0
  end;

  { Keep ".." at the top. Unsorted preserves the disk order. }
  procedure Sort(var P: TPanel);
  var I,J: Integer;
      Item: TEntry;
  begin
    if P.Order=Unsorted then Exit;
    for I:=2 to P.Last do begin
      Item:=P.Entries[I]; J:=I;
      while (J>1) and Before(Item,P.Entries[J-1],P.Order) do begin
        P.Entries[J]:=P.Entries[J-1]; Dec(J)
      end;
      P.Entries[J]:=Item
    end
  end;

  procedure Refresh(var P: TPanel);
  var Pattern: TName;
      Code,I: Integer;
      Previous: TEntry;
  begin
    if P.Selected>0 then Previous:=P.Entries[P.Selected];
    Join(Pattern,@P.Path,'*');
    P.Last:=0;
    P.Entries[0].Name[0]:='.'; P.Entries[0].Name[1]:='.'; P.Entries[0].Name[2]:=#0;
    P.Entries[0].Directory:=True;
    Code:=Service(cmStart,@Pattern);
    if Code=0 then begin
      Code:=Service(cmAdvance);
      if Code=1 then begin
        while Service(cmNext)=1 do begin
          if Equal(Req.Name,'.') or Equal(Req.Name,'..') then Continue;
          if (P.Last=High(P.Entries)) or (Span(Req.Name)>255) then begin
            Print('Directory too large'#10); Break
          end;
          Inc(P.Last);
          with P.Entries[P.Last] do begin
            Directory:=Req.Mode and 1<>0;
            for I:=0 to Span(Req.Name) do Name[I]:=Req.Name[I]
          end
        end;
        Code:=0
      end
    end;
    Report(Code,@P.Path);
    Sort(P);
    if P.Selected>0 then
      for I:=1 to P.Last do
        if Equal(@P.Entries[I].Name,@Previous.Name) then begin
          P.Selected:=I; Break
        end;
    if P.Selected>P.Last then P.Selected:=P.Last;
    P.Painted:=-1
  end;

  procedure DrawPanel(Index: Integer);
  var X,Y,OldFirst,J: Integer;
      Focus,AllRows: Boolean;
  begin
    X:=1+Index*(PanelWidth+1);
    Focus:=Index=Side;
    with Panels[Index]^ do begin
      OldFirst:=First;
      if First>Last-FileRows+1 then First:=Last-FileRows+1;
      if First<0 then First:=0;
      if Selected<First then First:=Selected;
      if Selected>=First+FileRows then First:=Selected-FileRows+1;
      AllRows:=(Painted<0) or (First<>OldFirst);
      if not AllRows and (Active=Focus) and (Painted=Selected) then Exit;
      if AllRows or (Active<>Focus) then begin
        Go(2,X); Print(Border); Print('+');
        if Focus then Print(ActiveTitle);
        Print('-'); Field(@Path,InnerWidth-2,True,'-'); Print('-');
        Print(Border); Print('+')
      end;
      for Y:=0 to FileRows-1 do begin
        J:=First+Y;
        if not AllRows and (J<>Selected) and (J<>Painted) then Continue;
        Go(3+Y,X); Print(Border); Print('|');
        if Focus and (J=Selected) then Print(Selection)
        else if (J<=Last) and Entries[J].Directory then Print(Folder)
        else Print(Normal);
        if J>Last then Field('',InnerWidth)
        else begin
          if J=Selected then Print('> ') else Print('  ');
          if Entries[J].Directory then Print('/') else Print(' ');
          Field(@Entries[J].Name,InnerWidth-3)
        end;
        Print(Border); Print('|')
      end;
      if AllRows then begin
        Go(3+FileRows,X); Print(Border); Print('+');
        Field('',InnerWidth,False,'-'); Print('+')
      end;
      Painted:=Selected;
      Active:=Focus
    end;
  end;

  procedure Screen;
  begin
    Print(#27'[?25l'#27'[40m'#27'[2J'#27'[H'#27'[33m Kronos Commander ');
    Print(#27'[37mTab Panel  Enter Open  3 View  4 Edit  5 Cp 6 Mv 7 Mkdir 8 Del  9 Menu  0 Quit');
    Panels[0]^.Painted:=-1;
    Panels[1]^.Painted:=-1
  end;

  procedure Show;
  var Clock: TArmDate;

    procedure TwoDigits(Value: Integer);
    begin
      if Value<10 then Print('0');
      StdIO.WriteNumber(Value)
    end;

  begin
    DrawPanel(0); DrawPanel(1);
    Go(StatusRow,1);
    Print(#27'[36m ');
    with Panels[Side]^ do
      if ShowClock then begin
        Field(@Entries[Selected].Name,ScreenWidth-8);
        osKernel.ClockOp(clkUnpack,osKernel.ClockOp(clkTime,0,nil),@Clock);
        Print(' '); TwoDigits(Clock.Hour); Print(':'); TwoDigits(Clock.Minute)
      end else Field(@Entries[Selected].Name,ScreenWidth-2);
    Go(PromptRow,1); Print(#27'[37m'#27'[J')
  end;

  procedure View;
  var Buf: array[0..4095] of Byte;
      Pos,N,I,Rows: Integer;
  begin
    if Service(cmStat,@Source)<>0 then Exit;
    Print(Normal); Print(ClearScreen);
    Pos:=0; Rows:=0;
    while Pos<Req.Size do begin
      N:=Req.Size-Pos; if N>Length(Buf) then N:=Length(Buf);
      ReadBytes(@Source,Pos,@Buf,N); Inc(Pos,N);
      for I:=0 to N-1 do begin
        { WordMaker separates lines with NUL. }
        if Buf[I] in [0,10,30] then begin
          Print(#10); Inc(Rows);
          if Rows>=20 then begin
            if Key in [27,113] then Exit;
            Rows:=0
          end
        end else if (Buf[I]>=32) and (Buf[I]<127) then StdIO.WriteString(@Buf[I],1)
      end
    end;
    Print(#10'Press a key'); Key
  end;

  procedure Edit;
  const Prefix='ex.pas -- "';
  var Command: array[0..Length(Prefix)+2*255+1] of AnsiChar;
      N,I,Code: Integer;
  begin
    { ex has a 256-byte path including the terminator. NextCommand expands
      $ even inside quotes. SplitCommand then removes backslash escapes. }
    if (Source[0]<>'/') or (Span(@Source)>255) then begin
      Notice('Editor needs an absolute path of at most 255 bytes.'); Exit
    end;
    N:=Length(Prefix);
    for I:=0 to N-1 do Command[I]:=Prefix[I+1];
    I:=0;
    while Source[I]<>#0 do begin
      if Source[I] in [#1..#31,#127] then begin
        Notice('Control character in file name.'); Exit
      end;
      if Source[I] in ['\','"','$'] then begin Command[N]:='\'; Inc(N) end;
      Command[N]:=Source[I]; Inc(N); Inc(I)
    end;
    Command[N]:='"'; Command[N+1]:=#0;
    Print(#27'[0m'#27'[?25h'); Print(ClearScreen); Service(cmFlush);
    osKernel.ClockOp(clkStyle,0,nil);
    Code:=Service(cmCommand,@Command);
    osKernel.ClockOp(clkStyle,2,nil);
    if Code<>0 then Notice('Cannot edit file.');
    Screen
  end;

  procedure Act;
  var Code,N: Integer;
  begin
    with Panels[Side]^ do begin
      Join(Source,@Path,@Entries[Selected].Name);
      if K=55 then begin
        if not ReadName('Create the directory: ') then Exit;
        Join(Dest,@Path,@Answer);
        Report(Service(cmMakeDir,@Dest),@Dest)
      end else if K=52 then begin
        if Entries[Selected].Directory then Notice('Select a file.') else Edit
      end else if (K=13) or (K=10) or (K=51) then begin
        if Entries[Selected].Directory then begin
          if Selected=0 then begin
            N:=Span(@Path);
            while (N>1) and (Path[N-1]<>'/') do Dec(N);
            if N>1 then Dec(N);
            Path[N]:=#0
          end else Save(Path,@Source);
          Selected:=0
        end else begin View; Screen end
      end else if Selected>0 then begin
        if K=56 then begin
          Field(@Source,ScreenWidth-18,True);
          if Confirm(' Delete? [y/N] ',False) then Report(Service(cmUnlink,@Source),@Source)
        end else if (K=53) or (K=54) then begin
          if Entries[Selected].Directory then begin Print('Select a file'#10); Exit end;
          Join(Dest,@Panels[1-Side]^.Path,@Entries[Selected].Name);
          Field(@Dest,ScreenWidth-19,True);
          if not Confirm(' Continue? [Y/n] ') then Exit;
          Req.Owner:=-1; Req.Flags:=copyExclusive or copyVerify; Req.Target:=@Dest;
          Code:=Service(cmTransfer,@Source);
          Report(Code,@Dest);
          if (Code=0) and Req.Copied and (K=54) then Report(Service(cmUnlink,@Source),@Source)
        end
      end
    end
  end;

  { Keep the ARM preferences separate from the archived KC.SETUP.
    KCA, version, left order, right order, active panel, clock. }
  procedure Setup(Writing: Boolean);
  const FilePart='KC.ARM.SETUP';
  var Home: PAnsiChar;
      Words: array[0..1] of Cardinal;
      Data: array[0..7] of Byte absolute Words;
      N,Status: Integer;
  begin
    if not tskEnv.GetEnv('HOME',Home,N) or (N=0) then Home:=SysUtils.GetCurrentDir;
    if Span(Home)>High(Dest)-Length(FilePart)-1 then begin
      if Writing then Notice('Setup path too long.');
      Exit
    end;
    Join(Dest,Home,FilePart);
    Status:=Service(cmStat,@Dest);
    if Status=copyMissing then begin
      if not Writing then Exit;
      Status:=Service(cmTryCreate,@Dest)
    end else if Status=0 then begin
      if Req.Directory or Req.Special or (Req.Size<>SizeOf(Data)) then Status:=copyBadParam
      else begin
        Req.Offset:=0; Req.Count:=SizeOf(Data); Req.Data:=@Data;
        if (Service(cmTryRead,@Dest)<>SizeOf(Data)) or
           (Data[0]<>Ord('K')) or (Data[1]<>Ord('C')) or (Data[2]<>Ord('A')) or
           (Data[3]<>1) or (Data[4]>Unsorted) or (Data[5]>Unsorted) or
           (Data[6]>1) or (Data[7]>1) then Status:=copyBadParam
        else if not Writing then begin
          Panels[0]^.Order:=Data[4]; Panels[1]^.Order:=Data[5];
          Side:=Data[6]; ShowClock:=Data[7]<>0;
          Exit
        end
      end
    end;
    if Status<>0 then begin
      if Writing then Notice(#27'[41mCannot save KC.ARM.SETUP.');
      Exit
    end;
    Data[0]:=Ord('K'); Data[1]:=Ord('C'); Data[2]:=Ord('A'); Data[3]:=1;
    Data[4]:=Panels[0]^.Order; Data[5]:=Panels[1]^.Order;
    Data[6]:=Side; Data[7]:=Ord(ShowClock);
    SaveFile(@Dest,@Data,SizeOf(Data));
    Notice('Setup saved')
  end;

  procedure SwapPanels;
  var P: PPanel;
  begin
    P:=Panels[0]; Panels[0]:=Panels[1]; Panels[1]:=P;
    Side:=1-Side;
    Panels[0]^.Painted:=-1; Panels[1]^.Painted:=-1
  end;

  function Menu: Integer;
  const
    Titles: array[0..4] of PAnsiChar=('< Left >','< Files >','< Commands >','< Options >','< Right >');
    PanelItems: array[0..3] of PAnsiChar=('Name','Extension','Unsorted','Re-read');
    Files: array[0..7] of PAnsiChar=('Help             1','View             3','Edit             4',
      'Copy             5','Move             6','Make directory   7','Delete           8','Quit             0');
    Shortcuts: array[0..7] of AnsiChar=('1','3','4','5','6','7','8','0');
    Commands: array[0..1] of PAnsiChar=('Swap panels Ctrl-U','Re-read');
    Options: array[0..1] of PAnsiChar=('Clock','Save setup');
    Counts: array[0..4] of Integer=(Length(PanelItems),Length(Files),
      Length(Commands),Length(Options),Length(PanelItems));
    TabWidth=14;
    PopupWidth=20;
  var Group,Item,C,I,X: Integer;
      LabelText: PAnsiChar;
      Checked: Boolean;
  begin
    Result:=0; Group:=0; Item:=0;
    repeat
      Go(1,1);
      for I:=0 to High(Titles) do begin
        if I=Group then Print(ActiveTitle) else Print(Border);
        Field(Titles[I],TabWidth)
      end;
      Print(Border); Print(#27'[K');
      X:=1+Group*TabWidth;
      Go(2,X); Print('+'); Field('',PopupWidth,False,'-'); Print('+');
      for I:=0 to Counts[Group]-1 do begin
        Go(3+I,X); Print('|');
        Checked:=False;
        case Group of
          0,4: begin
            LabelText:=PanelItems[I];
            Checked:=I=Panels[Group div 4]^.Order
          end;
          1: LabelText:=Files[I];
          2: LabelText:=Commands[I];
          3: begin LabelText:=Options[I]; Checked:=(I=0) and ShowClock end
        end;
        if I=Item then Print(Selection) else Print(Normal);
        if Checked then Print('* ') else Print('  ');
        Field(LabelText,PopupWidth-2);
        Print(Border); Print('|')
      end;
      Go(3+Counts[Group],X); Print('+'); Field('',PopupWidth,False,'-'); Print('+');
      C:=Key;
      case C of
        -1,27: Break;
        128: if Item=0 then Item:=Counts[Group]-1 else Dec(Item);
        129: if Item+1=Counts[Group] then Item:=0 else Inc(Item);
        130,131,9: begin
          if C=131 then Dec(Group) else Inc(Group);
          if Group<0 then Group:=High(Titles);
          if Group>High(Titles) then Group:=0;
          Item:=0; Screen; Show
        end;
        10,13: begin
          case Group of
            0,4: begin
              if Item<=Unsorted then Panels[Group div 4]^.Order:=Item;
              Refresh(Panels[Group div 4]^)
            end;
            1: Result:=Ord(Shortcuts[Item]);
            2: if Item=0 then SwapPanels else begin
              Refresh(Panels[0]^); Refresh(Panels[1]^)
            end;
            3: if Item=0 then ShowClock:=not ShowClock else Setup(True)
          end;
          Break
        end
      end
    until False;
    Screen; Show
  end;

begin
  Panels[0]:=@Storage[0]; Panels[1]:=@Storage[1];
  Save(Panels[0]^.Path,SysUtils.GetCurrentDir);
  Save(Panels[1]^.Path,@Panels[0]^.Path);
  Panels[0]^.Selected:=0; Panels[1]^.Selected:=0; Side:=0;
  Panels[0]^.First:=0; Panels[1]^.First:=0;
  Panels[0]^.Order:=Unsorted; Panels[1]^.Order:=Unsorted; ShowClock:=False;
  if not Flag('p') then Setup(False);
  Refresh(Panels[0]^); Refresh(Panels[1]^);
  osKernel.ClockOp(clkStyle,2,nil);
  Screen;
  repeat
    Show; K:=Key;
    if K<0 then Break;
    if K=57 then K:=Menu;
    case K of
      9: Side:=1-Side;
      21: SwapPanels;
      128: if Panels[Side]^.Selected>0 then Dec(Panels[Side]^.Selected);
      129: if Panels[Side]^.Selected<Panels[Side]^.Last then Inc(Panels[Side]^.Selected);
      134: Panels[Side]^.Selected:=0;
      135: Panels[Side]^.Selected:=Panels[Side]^.Last;
      49: Notice('Tab switch  9 menu  Arrows select  Enter open  3 view  4 edit  Ctrl-E save and exit ex.');
      48,27: if Confirm('Do you want to quit the commander? [Y/n] ') then Break;
      10,13,51,52,53,54,55,56: begin
        if (K in [10,13,51]) and not Panels[Side]^.Entries[Panels[Side]^.Selected].Directory then begin
          Act; Continue
        end;
        Act; Refresh(Panels[0]^); Refresh(Panels[1]^)
      end
    end
  until False;
  Print(#27'[0m'); Print(ClearScreen); Print(#27'[?25h');
  Service(cmFlush);
  osKernel.ClockOp(clkStyle,0,nil)
end;

begin
  Run
end.
