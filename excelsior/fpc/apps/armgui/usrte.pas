program UsrTE;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO, Terminal;
{$I usredpanel.inc}
{$I usrpcbfile.inc}

{ teModel writes its frame followed by the internal then the external
  workspace. Layer counts are stored at the end in reverse workspace
  order. Keep the text records byte-for-byte, including string padding. }
procedure Run;
const
  HeaderWords=4;
  TableWords=12;
  LastWord=32767;
  MaxCoord=$00FFFFFF;
type
  TWords=array[0..LastWord] of Integer;
  TIndex=record First,Second,Text,After:Integer end;
var
  Screen:TFrame;
  Words:TWords;
  Plans:array[0..1] of TIndex;
  FileName:TBoardPath;
  Used,Footer,View,Kind,X,Y,StartX,StartY,PanX,PanY,Zoom,Old,Selection:Integer;
  MouseX,MouseY,Grid:Integer;
  Drawing,Changed,Dirty,Close,ShowGrid:Boolean;
  Event:TGuiInput;

  procedure Check;
  var I,J,K,L,N,Size:Integer;

    procedure Coordinate(P:Integer);
    begin
      if (Words[P]<-MaxCoord) or (Words[P]>MaxCoord) then Bad
    end;

  begin
    if Used<HeaderWords+TableWords then Bad;
    Footer:=Used-TableWords;
    for I:=0 to 3 do Coordinate(I);
    K:=HeaderWords;
    for I:=0 to 1 do begin
      L:=Footer+6*(1-I);
      if (Words[L+5]<>6) or (Words[L+3]<>0) or (Words[L+4]<>0) then Bad;
      Plans[I].First:=K;
      for J:=0 to 1 do begin
        if J=1 then Plans[I].Second:=K;
        N:=Words[L+J];
        if (N<0) or (N>(Footer-K) div 5) then Bad;
        while N>0 do begin
          if Cardinal(Words[K]-1)>6 then Bad;
          Coordinate(K+1); Coordinate(K+2); Coordinate(K+3); Coordinate(K+4);
          if (Words[K+1]>Words[K+3]) or (Words[K+2]>Words[K+4]) then Bad;
          Inc(K,5); Dec(N)
        end
      end;
      Plans[I].Text:=K;
      N:=Words[L+2];
      if (N<0) or (N>(Footer-K) div 8) then Bad;
      while N>0 do begin
        if K>Footer-8 then Bad;
        Size:=Words[K+4];
        if (Size<0) or (Size>(Footer-K-8)*4) then Bad;
        Coordinate(K); Coordinate(K+1); Coordinate(K+2); Coordinate(K+3);
        Inc(K,8+(Size+3) shr 2); Dec(N)
      end;
      Plans[I].After:=K
    end;
    if K<>Footer then Bad
  end;

  procedure Empty;
  var J:Integer;
  begin
    Used:=HeaderWords+TableWords;
    for J:=0 to Used-1 do Words[J]:=0;
    Words[Used-1]:=6; Words[Used-7]:=6;
    Check; Changed:=False; Selection:=-1
  end;

  procedure ReadModel;
  begin
    Used:=ReadWords(@FileName,@Words,Length(Words)); Check; Changed:=False; Selection:=-1
  end;

  procedure WriteModel;
  begin
    Check; StoreWords(@FileName,@Words,Used); Changed:=False
  end;

  function LayerPos(Layer:Integer): Integer;
  begin
    Result:=Footer+6*(1-View)+Layer
  end;

  procedure EditBlock(P,Delete,Add,Layer:Integer);
  var I,J,D:Integer;
  begin
    if (P<HeaderWords) or (Delete<0) or (P>Footer-Delete) then Bad;
    D:=Add-Delete;
    if D>Length(Words)-Used then Limit;
    if D>0 then for I:=Used-1 downto P+Delete do Words[I+D]:=Words[I]
    else for I:=P+Delete to Used-1 do Words[I+D]:=Words[I];
    Inc(Used,D); Inc(Footer,D);
    J:=LayerPos(Layer);
    if Add>0 then Inc(Words[J]) else Dec(Words[J]);
    for I:=P to P+Add-1 do Words[I]:=0;
    Changed:=True; Selection:=-1
  end;

  procedure Rectangle;
  var P,I,J,Layer:Integer;
  begin
    Layer:=Ord(Kind=4);
    if Layer=0 then P:=Plans[View].Second else P:=Plans[View].Text;
    EditBlock(P,0,5,Layer);
    Words[P]:=Kind;
    I:=StartX; J:=StartY;
    if I>X then begin Words[P+1]:=X; Words[P+3]:=I end
    else begin Words[P+1]:=I; Words[P+3]:=X end;
    if J>Y then begin Words[P+2]:=Y; Words[P+4]:=J end
    else begin Words[P+2]:=J; Words[P+4]:=Y end;
    Check; Selection:=P
  end;

  procedure AtPoint;
  var P:Integer;
  begin
    Selection:=-1;
    P:=Plans[View].First;
    while P<Plans[View].Text do begin
      if (X>=Words[P+1]) and (Y>=Words[P+2]) and
         (X<=Words[P+3]) and (Y<=Words[P+4]) then Selection:=P;
      Inc(P,5)
    end
  end;

  procedure Remove;
  begin
    if Selection<0 then AtPoint;
    if Selection<0 then Exit;
    EditBlock(Selection,5,0,Ord(Selection>=Plans[View].Second));
    Check
  end;

  procedure Paint;
  const Ink:array[0..7] of Byte=(0,1,2,3,1,2,1,3);
  var P,I,J,X0,Y0,W,H,Colour:Integer;
      LabelText:array[0..79] of AnsiChar;
      Next:PAnsiChar;
  begin
    Box(Screen,0,0,Width,Height,0);
    if ShowGrid then
      for I:=0 to (Width shr 3)-1 do
        for J:=2 to (Height shr 3)-3 do Dot(Screen,I*8,J*8,2);
    P:=Plans[View].First;
    while P<Plans[View].Text do begin
      X0:=(Words[P+1]-PanX) shl Zoom; Y0:=(Words[P+2]-PanY) shl Zoom;
      W:=(Words[P+3]-Words[P+1]+1) shl Zoom;
      H:=(Words[P+4]-Words[P+2]+1) shl Zoom;
      Colour:=Ink[Words[P]];
      Box(Screen,X0,Y0,W,H,Colour);
      if P=Selection then Border(Screen,X0,Y0,W,H,3);
      Inc(P,5)
    end;
    while P<Plans[View].After do begin
      X0:=(Words[P]-PanX) shl Zoom; Y0:=(Words[P+1]-PanY) shl Zoom;
      I:=Words[P+4]; Next:=@Words[P+5]; J:=0;
      while (J<I) and (J<High(LabelText)) and (Next[J]<>#0) do begin
        LabelText[J]:=Next[J]; Inc(J)
      end;
      LabelText[J]:=#0; Caption(Screen,X0,Y0,3,@LabelText);
      Inc(P,8+(I+3) shr 2)
    end;
    if Drawing then begin
      X0:=(StartX-PanX) shl Zoom; Y0:=(StartY-PanY) shl Zoom;
      W:=MouseX-X0; H:=MouseY-Y0;
      if W<0 then begin Inc(X0,W); W:=-W end;
      if H<0 then begin Inc(Y0,H); H:=-H end;
      Border(Screen,X0,Y0,W+1,H+1,3)
    end;
    Box(Screen,0,0,Width,16,2);
    Caption(Screen,4,6,3,'N NEW   R READ   S WRITE   V VIEW   G GRID   SPACE BOX   D DELETE   Q QUIT');
    Box(Screen,0,Height-15,Width,15,2);
    Caption(Screen,5,Height-10,3,'TILE EDITOR'); Caption(Screen,84,Height-10,3,@FileName);
    Caption(Screen,390,Height-10,3,'LAYER   VIEW   ZOOM   BOXES');
    ShowNumber(Screen,418,Height-10,Kind);
    ShowNumber(Screen,456,Height-10,View);
    ShowNumber(Screen,487,Height-10,1 shl Zoom);
    ShowNumber(Screen,532,Height-10,(Plans[View].Text-Plans[View].First) div 5);
    if Changed then Caption(Screen,588,Height-10,3,'EDITED');
    Publish(Screen,MouseX,MouseY)
  end;

  function AskName:Boolean;
  var N:Integer;
      Name:TBoardPath;
  begin
    N:=0;
    repeat
      Name[N]:=#0;
      Box(Screen,172,140,432,25,2); Caption(Screen,178,150,3,'FILE');
      Caption(Screen,216,150,3,@Name); Publish(Screen,MouseX,MouseY);
      if not Input(MouseX,MouseY,Event) then Exit(False);
      case Event.Key of
        10,13: if N>0 then begin PathOf(@Name,'',FileName); Exit(True) end;
        8,127: if N>0 then Dec(N);
        32..126: if N<63 then begin Name[N]:=Chr(Event.Key); Inc(N) end
      end
    until False
  end;

  procedure Command(K:Integer);
  begin
    X:=PanX+(MouseX shr Zoom);
    Y:=PanY+(MouseY shr Zoom);
    case K of
      Ord('q'),Ord('Q'): Close:=True;
      Ord('g'): ShowGrid:=not ShowGrid;
      Ord('s'),19: WriteModel;
      Ord('w'): if AskName then WriteModel;
      Ord('r'): if not Changed and AskName then ReadModel;
      Ord('n'): if not Changed and AskName then Empty;
      Ord('v'): begin View:=1-View; Selection:=-1; Drawing:=False end;
      Ord('1')..Ord('7'): Kind:=K-Ord('0');
      Ord('+'),Ord('='): if Zoom<4 then Inc(Zoom);
      Ord('-'): if Zoom>0 then Dec(Zoom);
      128: Inc(PanY,16);
      129: Dec(PanY,16);
      130: Inc(PanX,16);
      131: Dec(PanX,16);
      Ord('d'),136: Remove;
      0,13,32: if (K<>0) or ((Old=0) and (Event.Buttons<>0)) then begin
        if Event.Buttons and 2<>0 then begin Drawing:=False; AtPoint end
        else begin
          if Drawing then Rectangle
          else begin StartX:=X; StartY:=Y end;
          Drawing:=not Drawing
        end
      end
    end;
    if PanX<0 then PanX:=0 else if PanX>1048575 then PanX:=1048575;
    if PanY<0 then PanY:=0 else if PanY>1048575 then PanY:=1048575
  end;

begin
  Empty;
  if tskArgs.WordCount>0 then begin
    PathOf(tskArgs.WordAt(0),'',FileName); ReadModel
  end else PathOf('noname','',FileName);
  X:=0; Y:=0; PanX:=0; PanY:=0; Zoom:=0; MouseX:=Width div 2; MouseY:=Height div 2;
  Old:=0; Kind:=1; View:=0; Drawing:=False; Changed:=False; Close:=False; Dirty:=True;
  ShowGrid:=True;
  OpenDesktop(Screen);
  repeat
    if Dirty then Paint;
    Dirty:=False;
    if not Input(MouseX,MouseY,Event) then Exit;
    if (Event.DX<>0) or (Event.DY<>0) or (Event.Buttons<>Old) or (Event.Key<>0) then begin
      Dirty:=True; Command(Event.Key); Old:=Event.Buttons
    end
  until Close
end;

begin
  Run
end.
