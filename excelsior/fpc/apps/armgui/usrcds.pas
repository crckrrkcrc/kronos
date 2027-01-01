program UsrCds;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO, Terminal;

{$define CDS_PANEL}
{$I usredpanel.inc}
{$I usrpcbfile.inc}

procedure Run;
{$define ConvertPCB}
{$I usrpcb.inc}
{$I usrpcbedit.inc}
{$I usrcdsconvert.inc}
var
  Stem:TLabel16;
  Source,Path:TBoardPath;
  Active,Quit:Boolean;
  Operation:AnsiChar;
  Tool,Layer,Scale,CentreX,CentreY,CursorX,CursorY,BeginX,BeginY,Selected:Integer;

  procedure SetName(S:PAnsiChar);
  var I:Integer;
  begin
    I:=0;
    while (I<15) and (S[I]>#32) and (S[I]<>'.') do begin
      Stem[I]:=S[I]; Inc(I)
    end;
    Stem[I]:=#0;
    if Stem[0]=#0 then LabelCopy(@Stem,'tmp');
    PathOf(@Stem,'.pcb',Path)
  end;

  procedure NewBoard;
  var I:Integer;
  begin
    Used:=14;
    for I:=0 to Used-1 do P[I]:=0;
    P[0]:=PCBHeader; LabelCopy(PCBName(1),@Stem);
    P[7]:=3; P[8]:=PCBTypes; P[10]:=PCBNets; P[12]:=PCBChips;
    PCBIndex
  end;

  procedure ReadBoard;
  begin
    Used:=ReadWords(@Path,@P,Length(P));
    PCBIndex(True)
  end;

  procedure SaveBoard;
  var I,N:Integer;
  begin
    PCBIndex; N:=(Used+1023) and not 1023;
    if N>Length(P) then Limit;
    for I:=Used to N-1 do P[I]:=0;
    StoreWords(@Path,@P,N);
    Text('CDS write '); Text(@Path); Text(#10)
  end;

  procedure AddNet;
  var A:Integer;
  begin
    if NetCount>=Length(Nets) then Limit;
    A:=ChipBase; Gap(A,0,9);
    LabelCopy(PCBName(A+1),'new');
    P[A+5]:=-A; P[A+6]:=0;
    Inc(P[NetBase+1]);
    PCBIndex;
    Selected:=NetCount-1
  end;

  procedure InsertTrack(X,Y:Integer);
  var I,U,V,F,A:Integer;
  begin
    if Selected<0 then AddNet;
    if Cardinal(Selected)>=Cardinal(NetCount) then Exit;
    if (Cardinal(X)>32767-Tool) or (Cardinal(Y)>32767-Tool) or
       (Cardinal(BeginX)>32767-Tool) or (Cardinal(BeginY)>32767-Tool) then Exit;
    U:=BeginX; V:=BeginY; F:=(Tool shl 20) or (Layer shl 12);
    if (U>X)=(V>Y) then F:=F or 2;
    if U>X then begin A:=U; U:=X; X:=A end;
    if V>Y then begin A:=V; V:=Y; Y:=A end;
    I:=Nets[Selected];
    A:=I+9+P[I+8]*3;
    ResizeCopper(I+8,P[I+8]+1);
    P[A]:=(U-Tool+32768) or ((V-Tool+32768) shl 16);
    P[A+1]:=(X+Tool+32768) or ((Y+Tool+32768) shl 16);
    P[A+2]:=F
  end;

  procedure Desktop;
  var Screen:TFrame;
      Event:TGuiInput;
      MouseX,MouseY,Old,Choice,Focus:Integer;
      Route,Dirty,Grid,Menu:Boolean;
      Name:TBoardPath;

    function SignedScale(V:Integer):Integer;
    begin
      if V<0 then Result:=-((-V) shr Scale) else Result:=V shr Scale
    end;

    procedure Segment(X0,Y0,X1,Y1,Ink:Integer);
    var DX,DY,SX,SY,Err,E:Integer;
    begin
      DX:=Abs(X1-X0); DY:=-Abs(Y1-Y0);
      if X0<X1 then SX:=1 else SX:=-1;
      if Y0<Y1 then SY:=1 else SY:=-1;
      Err:=DX+DY;
      repeat
        if (Y0>18) and (Y0<Height-17) then Dot(Screen,X0,Y0,Ink);
        if (X0=X1) and (Y0=Y1) then Exit;
        E:=2*Err;
        if E>=DY then begin Inc(Err,DY); Inc(X0,SX) end;
        if E<=DX then begin Inc(Err,DX); Inc(Y0,SY) end
      until False
    end;

    procedure Picture;
    var I,J,F,U,V,A,B,X0,Y0,X1,Y1,Colour,Radius:Integer;
    begin
      if Grid then
        for I:=0 to (Width div 12) do
          for J:=2 to (Height div 12)-2 do Dot(Screen,I*12,J*12,2);
      for I:=0 to NetCount-1 do begin
        A:=Nets[I]+9;
        for J:=1 to P[A-1] do begin
          U:=P[A]; V:=P[A+1]; F:=P[A+2]; Inc(A,3);
          if F shr 12 and Layer=0 then Continue;
          Radius:=F shr 20;
          X0:=SignedScale((U and 65535)-32768+Radius-CentreX)+Width div 2;
          X1:=SignedScale((V and 65535)-32768-Radius-CentreX)+Width div 2;
          Y0:=SignedScale((U shr 16)-32768+Radius-CentreY)+Height div 2;
          Y1:=SignedScale((V shr 16)-32768-Radius-CentreY)+Height div 2;
          if F and 2=0 then begin B:=Y1; Y1:=Y0; Y0:=B end;
          if (X0<0) and (X1<0) or (X0>=Width) and (X1>=Width) then Continue;
          if (Y0<18) and (Y1<18) or (Y0>=Height-17) and (Y1>=Height-17) then Continue;
          if Selected=I then Colour:=15 else if F and $1000<>0 then Colour:=4 else Colour:=8;
          Segment(X0,Y0,X1,Y1,Colour)
        end
      end;
      for I:=0 to ChipCount-1 do begin
        A:=Chips[I];
        if (Cardinal(P[A+6])>65535) or (Cardinal(P[A+7])>65535) then Continue;
        B:=PCBType(P[A+5]);
        X0:=SignedScale(P[A+6]-CentreX)+Width div 2;
        Y0:=SignedScale(P[A+7]-CentreY)+Height div 2;
        if (Cardinal(P[B+6])<=65535) and (Cardinal(P[B+7])<=65535) then
          Border(Screen,X0,Y0,P[B+6] shr Scale+1,P[B+7] shr Scale+1,3)
      end;
      if Route then Segment(SignedScale(BeginX-CentreX)+Width div 2,
                            SignedScale(BeginY-CentreY)+Height div 2,MouseX,MouseY,12)
    end;

    procedure Paint;
    begin
      Box(Screen,0,0,Width,Height,0);
      if Active then Picture;
      Box(Screen,0,Height-17,Width,17,2);
      if Active then begin
        Caption(Screen,6,Height-12,3,@Stem);
        Caption(Screen,98,Height-12,3,'TYPES      NETS      CHIPS');
        ShowNumber(Screen,130,Height-12,TypeCount);
        ShowNumber(Screen,176,Height-12,NetCount);
        ShowNumber(Screen,232,Height-12,ChipCount);
        if Selected>=0 then Caption(Screen,288,Height-12,3,PCBName(Nets[Selected]+1));
        Caption(Screen,0,5,3,'S SAVE  T TRACK  N NET  L LAYER  G GRID  D DELETE   M MENU   Q QUIT')
      end;
      if Menu then begin
        Box(Screen,100,100,142,112,2);
        Border(Screen,100,100,142,112,3);
        Caption(Screen,109,200,3,'CDS');
        Box(Screen,101,181-Choice*15,140,14,1);
        Caption(Screen,109,186,3,'R READ PCB');
        Caption(Screen,109,171,3,'N CREATE PCB');
        Caption(Screen,109,156,3,'Q QUIT');
        Caption(Screen,109,141,3,'Z MAGNIFY');
        Caption(Screen,109,126,3,'P COLOURS');
        Caption(Screen,109,111,3,'F READ MDL');
        if Focus<>0 then begin
          Box(Screen,80,74,320,20,2);
          Caption(Screen,85,81,3,'MODEL NAME'); Caption(Screen,151,81,3,@Name)
        end
      end;
      Publish(Screen,MouseX,MouseY)
    end;

    procedure Choose(N:Integer);
    begin
      Choice:=N;
      case N of
        0,1,5: begin Focus:=N+1; Name[0]:=#0 end;
        2: Quit:=True;
        3: begin if Scale>0 then Dec(Scale); Menu:=False end;
        4: begin
          Screen.Colours[4]:=Screen.Colours[4] xor $00999999;
          Screen.Colours[8]:=Screen.Colours[8] xor $00555555
        end
      end
    end;

    procedure MenuKey(K:Integer);
    var N:Integer;
    begin
      if Focus<>0 then begin
        N:=0; while Name[N]<>#0 do Inc(N);
        case K of
          27: Focus:=0;
          8,127: if N>0 then Name[N-1]:=#0;
          10,13: begin
            if N>0 then begin
              PathOf(@Name,'',Source); Operation:=' ';
              case Focus of
                1: Operation:='r';
                2: Operation:='n';
                6: Operation:='f'
              end;
              Exit
            end;
            Focus:=0
          end;
          32..126: if N<15 then begin Name[N]:=Chr(K); Name[N+1]:=#0 end
        end
      end else case K of
        128: if Choice>0 then Dec(Choice) else Choice:=5;
        129: if Choice<5 then Inc(Choice) else Choice:=0;
        10,13: Choose(Choice);
        Ord('r'): Choose(0);
        Ord('n'): Choose(1);
        Ord('q'): Choose(2);
        Ord('z'): Choose(3);
        Ord('p'): Choose(4);
        Ord('f'): Choose(5);
        0: if (Old=0) and (Event.Buttons<>0) and (MouseX>=100) and (MouseX<242)
             and (MouseY>=106) and (MouseY<196) then begin
          N:=195-MouseY; Choice:=0;
          while N>=15 do begin Dec(N,15); Inc(Choice) end;
          Choose(Choice)
        end
      end
    end;

    procedure BoardKey(K:Integer);
    var I:Integer;
    begin
      CursorX:=CentreX+((MouseX-Width div 2) shl Scale);
      CursorY:=CentreY+((MouseY-Height div 2) shl Scale);
      case K of
        Ord('q'): Quit:=True;
        Ord('s'),19: SaveBoard;
        Ord('m'): Menu:=True;
        Ord('g'): Grid:=not Grid;
        Ord('l'): if Layer=3 then Layer:=1 else Inc(Layer);
        Ord('n'): AddNet;
        Ord(']'): if Selected<NetCount-1 then Inc(Selected);
        Ord('['): if Selected>0 then Dec(Selected);
        Ord('+'),Ord('='): if Scale>0 then Dec(Scale);
        Ord('-'): if Scale<7 then Inc(Scale);
        128: Inc(CentreY,12 shl Scale);
        129: Dec(CentreY,12 shl Scale);
        130: Inc(CentreX,12 shl Scale);
        131: Dec(CentreX,12 shl Scale);
        Ord('d'),136: if Selected>=0 then begin
          I:=Nets[Selected]+8;
          if P[I]>0 then ResizeCopper(I,P[I]-1)
        end;
        0,13,32,Ord('t'): if (K<>0) or ((Old=0) and (Event.Buttons<>0)) then begin
          if Event.Buttons and 2<>0 then Route:=False
          else begin
            if Route then InsertTrack(CursorX,CursorY)
            else begin BeginX:=CursorX; BeginY:=CursorY end;
            Route:=not Route
          end
        end
      end;
      if CentreX<0 then CentreX:=0 else if CentreX>65535 then CentreX:=65535;
      if CentreY<0 then CentreY:=0 else if CentreY>65535 then CentreY:=65535
    end;

  begin
    OpenDesktop(Screen);
    Menu:=not Active; Dirty:=True; Choice:=0;
    Old:=0; Route:=False; Grid:=True; Focus:=0;
    MouseX:=Width div 2; MouseY:=Height div 2;
    Operation:=#0;
    repeat
      if Dirty then Paint;
      Dirty:=False;
      if not Input(MouseX,MouseY,Event) then begin Quit:=True; Exit end;
      if (Event.DX<>0) or (Event.DY<>0) or (Event.Buttons<>Old) or (Event.Key<>0) then begin
        Dirty:=True;
        if Menu then MenuKey(Event.Key) else BoardKey(Event.Key);
        Old:=Event.Buttons
      end
    until Quit or (Operation<>#0);
    if not Quit then Terminal.Gui(guiClosePanel,0,0,nil)
  end;

begin
  Active:=False; Quit:=False; Operation:=#0; Tool:=4; Layer:=3;
  if tskArgs.WordCount>0 then begin
    PathOf(tskArgs.WordAt(0),'',Source);
    if tskArgs.HasFlag('-','m') then Operation:='f'
    else if tskArgs.HasFlag('-','n') then Operation:='n' else Operation:='r'
  end;
  repeat
    if Operation<>#0 then begin
      SetName(@Source);
      case Operation of
        'f': ConvertModel(@Stem);
        'n': NewBoard;
        'r': ReadBoard
      end;
      Text('CDS model '); Text(@Stem); Text(#10);
      Text('read '); Number(TypeCount); Text(' types, '); Number(NetCount); Text(' signals, ');
      Number(ChipCount); Text(' chips'#10);
      Scale:=4;
      if (Cardinal(P[5])>65535) or (Cardinal(P[6])>65535) then Bad;
      CentreX:=P[5] shr 1; CentreY:=P[6] shr 1;
      Selected:=-1;
      if NetCount>0 then Selected:=0;
      Active:=True
    end;
    Desktop
  until Quit
end;

begin
  Run
end.
