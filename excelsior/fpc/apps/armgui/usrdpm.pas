program UsrDpm;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, ExArmGui, Terminal, osFiles;

procedure Demo;
{$I usrbcadpanel.inc}
const
  HotKeys:array[0..9] of Char=('p','m','g','r','d','s','x','z','b','q');
  Names:array[0..9] of PAnsiChar=('PopUp','Menu','debuG','Roller','Direx',
      'meSsage','diaboX','Zoom','Buttons','Quit');
  Alternatives:array[0..11] of PAnsiChar=('Window','Vindue','Venster','Ikkuna',
      'Fenetre','Fenster','Finestra','Vindu','Janela','Ventana','Fonster','Okoshko');
  Messages:array[0..5] of PAnsiChar=('Nice, nice, very nice','Hello World!',
      'Hello There!','Hello to Everybody!','Hello Friends!','Hello, I am Presentation Manager!');
type TEntry=array[0..53] of AnsiChar;
var
  Row,Panel,Count,Choice,LengthIn,Steps,MenuX,MenuY,ButtonMask:Integer;
  Buffer:TEntry;
  Selected:TEntry;
  Items:array[0..89] of TEntry;

  procedure Place(var Dest:TEntry; Source:PAnsiChar);
  var N:Integer;
  begin
    N:=0;
    while (N<High(Dest)) and (Source[N]<>#0) do begin
      Dest[N]:=Source[N]; Inc(N)
    end;
    Dest[N]:=#0
  end;

  procedure ListFiles;
  var I,Size:Integer;
      Entry:TNode;
  begin
    Count:=0; Size:=osFiles.OpenDir('.',False);
    for I:=0 to Size-1 do begin
      osFiles.ReadDir(I,False,Entry);
      Place(Items[Count],Entry.Name);
      Inc(Count);
      if Count=Length(Items) then Break
    end
  end;

  procedure PanelText(X,Y,Width,Height:Integer; Title:PAnsiChar);
  begin
    Bevel(X,Y,X+Width,Y+Height);
    Bar(X+2,Y+Height-16,X+Width-2,Y+Height-2,Blue);
    Caption(X+6,Y+Height-15,White,Title)
  end;

  procedure Controls;
  var I,X,Y,Start:Integer;
      ColourIndex:Cardinal;
  begin
    case Panel of
      -1: begin
        Caption(120,276,Yellow,'Presentation Manager',2);
        Caption(120,242,White,'Use arrow keys, mouse or the marked letter.');
        Caption(120,218,White,'Press Esc to close the selected control.')
      end;
      0,1,3,4: begin
        if Panel=0 then begin X:=MenuX; Y:=MenuY end
        else begin X:=125; Y:=70 end;
        PanelText(X,Y,146,194,Names[Panel]);
        Start:=Limit(Choice-9,0,Count);
        for I:=0 to 9 do if Start+I<Count then begin
          if Choice=Start+I then Bar(X+3,Y+160-16*I,X+143,Y+174-16*I,Cyan);
          Caption(X+6,Y+160-16*I,Black,@Items[Start+I])
        end
      end;
      2: begin
        PanelText(112,111,312,124,'Debugger');
        Caption(118,195,Black,'pmPUP.gopen(g)');
        Caption(118,175,Black,'pmPUP.gprint(g,"Hello World!")');
        Caption(118,155,Blue,'Hello World!');
        Caption(118,132,Black,'Type a key to trace it');
        if LengthIn>0 then Caption(118,115,Black,@Buffer)
      end;
      5: begin
        PanelText(112,155,310,64,'Message');
        Caption(120,178,Black,Messages[Steps]);
        Caption(120,159,Blue,'Press a key to continue')
      end;
      6: begin
        PanelText(115,136,344,75,'Dialog box');
        if Steps=0 then Caption(118,174,Black,'Enter text')
        else Caption(118,174,Black,'Are you really sure? Y/N');
        Bar(119,147,454,166,White); Caption(122,150,Black,@Buffer);
        if Steps=0 then Bar(122+6*LengthIn,148,126+6*LengthIn,149,Black)
      end;
      7: begin
        PanelText(132,70,201,218,'Zoom');
        for I:=0 to 23 do for X:=0 to 23 do begin
          Y:=Screen.Pixels[H-1-Limit(MouseY+I-12,0,H-1),Limit(MouseX+X-12,0,W-1)];
          Bar(137+8*X,75+8*I,144+8*X,82+8*I,Y)
        end
      end;
      8: begin
        PanelText(116,66,295,231,'Buttons');
        Caption(131,250,Black,'Toggle buttons with the mouse');
        for I:=0 to 17 do begin
          X:=130+25*(I shr 1); Y:=183+28*(I and 1);
          Bevel(X,Y,X+20,Y+20);
          if ButtonMask and (1 shl I)<>0 then Bar(X+2,Y+2,X+18,Y+18,Blue)
          else Frame(X+2,Y+2,X+18,Y+18,Grey)
        end;
        Caption(131,139,Black,'Space: advance the lit pair');
        Bevel(200,88,236,107); Caption(212,91,Black,'OK')
      end
    end;
    ColourIndex:=Cardinal(Steps*37+13) and 63;
    Screen.Palette[Pink]:=$FF000000 or ((ColourIndex and 3)*$550000) or
      (((ColourIndex shr 2) and 3)*$5500) or ((ColourIndex shr 4)*85)
  end;

  procedure Draw;
  var I,J,T:Integer;
  begin
    Bevel(0,0,W-1,H-1);
    Bar(8,8,425,331,Blue);
    for I:=0 to 41 do for J:=0 to 31 do
      if (I=J) or (I and 3=J and 3) then Pixel(10+I*10,10+J*10,Sky);
    PanelText(15,107,81,183,'MENU');
    for I:=0 to 9 do begin
      T:=257-I*16;
      if Row=I then Bar(17,T,94,T+15,Turquoise);
      Caption(21,T,Black,Names[I])
    end;
    PanelText(23,18,390,69,'Window for trace');
    Caption(29,48,Black,'pmPUP.mselect(m)'); Caption(29,28,Black,@Selected);
    Controls;
    Present
  end;

  procedure Launch(I:Integer);
  var J:Integer;
  begin
    MenuX:=Limit(MouseX,120,326); MenuY:=Limit(MouseY,65,136);
    if I<>0 then begin MenuX:=125; MenuY:=70 end;
    Row:=I; Panel:=I; Steps:=0; Choice:=0; LengthIn:=0; Buffer[0]:=#0;
    Place(Selected,Names[I]);
    case Panel of
      0,1: begin Count:=10; for J:=0 to 9 do Place(Items[J],Names[J]) end;
      3: begin Count:=12; for J:=0 to 11 do Place(Items[J],Alternatives[J]) end;
      4: ListFiles;
      8: ButtonMask:=$15555
    end
  end;

  procedure Select;
  begin
    if Choice<Count then begin
      Place(Selected,@Items[Choice]);
      if Panel in [0,1] then begin Launch(Choice); Exit end
    end;
    Panel:=-1
  end;

var K,I,N:Integer;
begin
  if tskArgs.HasFlag('-','h') then begin WriteString('usage: dpm.830.pas [arguments]  F12 exits'#10); Exit end;
  OpenDesktop;
  Panel:=-1; Row:=0; Count:=0; Choice:=0; ButtonMask:=0; Selected[0]:=#0; Steps:=0;
  repeat
    Draw; if not Input then Break;
    K:=KeyCode;
    if K=27 then begin
      if Panel=-1 then Break;
      Panel:=-1; Continue
    end;
    if (Panel<>6) and (K in [65..90]) then Inc(K,32);
    if Clicked and (MouseX>=15) and (MouseX<=96) and (MouseY>=113) and (MouseY<=272) then
      Launch((272-MouseY) div 16)
    else case Panel of
      -1: begin
        if (K=128) and (Row>0) then Dec(Row);
        if (K=129) and (Row<9) then Inc(Row);
        if K=13 then Launch(Row);
        for I:=0 to 9 do if K=Ord(HotKeys[I]) then Launch(I)
      end;
      0,1,3,4: begin
        if (K=128) and (Choice>0) then Dec(Choice);
        if (K=129) and (Choice+1<Count) then Inc(Choice);
        if (Count>0) and (MouseX>=MenuX) and (MouseX<=MenuX+146) and (MouseY>=MenuY+16) and (MouseY<=MenuY+174) and (KeyCode=0) then begin
          Choice:=Limit(Choice-9,0,Count)+(MenuY+174-MouseY) div 16;
          Choice:=Limit(Choice,0,Count-1);
          if Clicked then K:=13
        end;
        if K=13 then Select
      end;
      2,6: begin
        if K=13 then begin
          if (Steps=0) and (Panel=6) then Steps:=1
          else begin Place(Selected,@Buffer); Panel:=-1 end
        end else if Steps<>0 then begin
          if K in [89,121] then begin Place(Selected,@Buffer); Panel:=-1 end;
          if K in [78,110] then Steps:=0
        end else begin
          if (K=8) and (LengthIn>0) then Dec(LengthIn);
          if (K in [32..126]) and (LengthIn<High(Buffer)) then begin
            Buffer[LengthIn]:=Chr(K); Inc(LengthIn)
          end;
          Buffer[LengthIn]:=#0
        end
      end;
      5: if (K<>0) or Clicked then begin Inc(Steps); if Steps>5 then Panel:=-1 end;
      7: if Clicked or (K<>0) then Panel:=-1;
      8: begin
        if K=32 then begin
          ButtonMask:=(ButtonMask shl 1) and $3FFFF;
          if ButtonMask=0 then ButtonMask:=$15555
        end;
        if Clicked and (MouseY<115) then Panel:=-1
        else if Clicked and (MouseX>=130) and (MouseX<355) and (MouseY>=183) and (MouseY<239) then begin
          N:=2*((MouseX-130) div 25)+((MouseY-183) div 28);
          ButtonMask:=ButtonMask xor (1 shl N)
        end
      end
    end
  until Panel=9;
  if Panel<>9 then Exit;
  Bevel(30,140,445,220);
  Caption(54,181,Black,'All good wishes to PM users!');
  Caption(170,154,Blue,'T H E   E N D');
  Present; Input
end;

begin
  Demo
end.