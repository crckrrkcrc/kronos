program UsrDwnd;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExUserMath, ExArmGui, ExArmCopy, StdIO, BIO, UsrFileIO, Terminal, tskArgs;

procedure Desktop;
{$I usrbcadpanel.inc}
const
  MaxWindows=72;
  PlaneBytes=W*H div 8;
type
  TPane=record
    X,Y,Wide,Tall,Ink,Seed:Integer;
    Hidden:Boolean
  end;
var
  Wallpaper:array[0..PlaneBytes-1] of LongInt;
  Panes:array[0..MaxWindows-1] of TPane;
  Used,Counter,DragX,DragY:Integer;
  Zooming,Drag,Resizing:Boolean;

  procedure ReadPaper;
  var I,Offset,N:Integer;
      Req:TCopyRequest;
  begin
    Req.Source:='paper.raw';
    if BIO.CopyOp(cmStat,0,@Req)=copyMissing then begin
      for I:=0 to High(Wallpaper) do Wallpaper[I]:=0;
      for I:=0 to H-1 do
        if I and 7=0 then begin
          for Offset:=0 to 59 do PByte(@Wallpaper)[PlaneBytes*3+I*60+Offset]:=1
        end else if I and 7=4 then
          for Offset:=0 to 59 do PByte(@Wallpaper)[PlaneBytes*3+I*60+Offset]:=16;
      Exit
    end;
    if UsrFileIO.FileSize('paper.raw')<>SizeOf(Wallpaper) then StdIO.Fail('Bad paper.raw');
    Offset:=0;
    while Offset<SizeOf(Wallpaper) do begin
      N:=SizeOf(Wallpaper)-Offset;
      if N>copyReadChunk then N:=copyReadChunk;
      ReadAt('paper.raw',Offset,@PByte(@Wallpaper)[Offset],N);
      Inc(Offset,N)
    end
  end;

  procedure PaintBackground;
  var X,Y,Plane,Shift,Index,C:Integer;
  begin
    for Y:=0 to H-1 do for X:=0 to W-1 do begin
      C:=0; Index:=Y*60+(X shr 3); Shift:=X and 7;
      for Plane:=0 to 3 do
        C:=C or (((PByte(@Wallpaper)[Index+Plane*PlaneBytes] shr Shift) and 1) shl Plane);
      Pixel(X,Y,C)
    end
  end;

  procedure Button(X,Width:Integer; Name:PAnsiChar);
  begin
    Bevel(X,340,X+Width-1,357); Caption(X+3,341,Black,Name)
  end;

  procedure Window(Index:Integer);
  var I,J,K,R,DX,DY,Colour:Integer;
      Rand:Cardinal;
    function Random:Integer;
    begin
      Rand:=Rand*25173+13849;
      Result:=(Rand shr 16) and $7FFF
    end;
  begin
    with Panes[Index] do begin
      if Hidden then Exit;
      Bevel(X,Y,X+Wide-1,Y+Tall-1);
      Bar(X+2,Y+2,X+Wide-3,Y+Tall-18,Ink);
      if Index=Used-1 then Bar(X+2,Y+Tall-16,X+Wide-3,Y+Tall-3,Blue);
      Caption(X+4,Y+Tall-16,White,'+ - X');
      if Seed<>0 then begin
        Rand:=Seed;
        for K:=1 to 30 do begin
          DX:=KronosDivide(Random,Wide,kdMod);
          DY:=KronosDivide(Random,Tall-17,kdMod);
          R:=4+(Random and 7);
          Colour:=Random and 15;
          for J:=-R to R do for I:=-R to R do
            if (Sqr(I)+Sqr(J)>=Sqr(R-1)) and (Sqr(I)+Sqr(J)<=Sqr(R)) and
               (DX+I>=2) and (DY+J>=2) and (DX+I<Wide-2) and (DY+J<Tall-17) then
              Pixel(X+DX+I,Y+DY+J,Ink xor Colour)
        end
      end
    end
  end;

  procedure Zoom;
  var Loc:array[0..15,0..15] of Byte;
      I,J:Integer;
  begin
    for I:=0 to 15 do for J:=0 to 15 do
      Loc[I,J]:=Screen.Pixels[H-1-Limit(MouseY+I-8,0,H-1),Limit(MouseX+J-8,0,W-1)];
    Bevel(321,4,457,140);
    for I:=0 to 15 do for J:=0 to 15 do
      Bar(325+8*J,8+8*I,332+8*J,15+8*I,Loc[I,J]);
    Frame(389,72,396,79,Scarlet)
  end;

  procedure Draw;
  var I:Integer;
  begin
    PaintBackground;
    for I:=0 to Used-1 do Window(I);
    Button(0,40,'zoom'); Button(80,60,'open all');
    Button(160,54,'cascade'); Button(240,40,'quit');
    if Used=0 then Caption(3,3,White,'N / right click: new    C: cascade    +/-: scale    X: close');
    if Zooming then Zoom;
    Present
  end;

  procedure Place(var Pane:TPane; A,B:Integer);
  begin
    with Pane do begin
      X:=Limit(A,0,W-Wide); Y:=Limit(B,0,338-Tall)
    end
  end;

  procedure NewWindow;
  begin
    if Used=MaxWindows then Exit;
    with Panes[Used] do begin
      Wide:=90; Tall:=50; Hidden:=False;
      Ink:=(3+Counter) and 15; Seed:=0
    end;
    Place(Panes[Used],MouseX,MouseY);
    Inc(Counter); Inc(Used)
  end;

  procedure Cascade;
  var I:Integer;
  begin
    for I:=0 to Used-1 do if not Panes[I].Hidden then
      Place(Panes[I],I*3,330-10*I-Panes[I].Tall)
  end;

  procedure ResizeBy(DW,DH:Integer);
  begin
    with Panes[Used-1] do begin
      Wide:=Limit(Wide+DW,46,W);
      Tall:=Limit(Tall+DH,28,338);
      Place(Panes[Used-1],X,Y)
    end
  end;

  procedure Focus;
  var I,J:Integer;
      Temp:TPane;
  begin
    for I:=Used-1 downto 0 do with Panes[I] do
      if not Hidden and (MouseX>=X) and (MouseX<X+Wide) and
         (MouseY>=Y) and (MouseY<Y+Tall) then begin
        Temp:=Panes[I];
        for J:=I to Used-2 do Panes[J]:=Panes[J+1];
        Panes[Used-1]:=Temp;
        with Panes[Used-1] do begin
          DragX:=MouseX-X; DragY:=MouseY-Y;
          if DragY>=Tall-16 then begin
            if DragX<14 then ResizeBy(32,16)
            else if DragX<30 then ResizeBy(-32,-16)
            else if DragX<44 then Dec(Used)
            else Drag:=True
          end else if (DragX>=Wide-9) and (DragY<9) then Resizing:=True
          else Drag:=True
        end;
        Exit
      end
  end;

var K,I:Integer;
begin
  if tskArgs.HasFlag('-','h') then begin WriteString('usage: dwnd.831.pas [arguments]  F12 exits'#10); Exit end;
  ReadPaper;
  Used:=0; Counter:=0; Zooming:=False;
  Drag:=False; Resizing:=False;
  OpenDesktop;
  repeat
    Draw; if not Input then Break;
    K:=KeyCode;
    if K in [65..90] then Inc(K,32);
    if Released or (KeyCode<>0) then begin Drag:=False; Resizing:=False end;
    if Clicked then begin
      if (Buttons and 2)<>0 then K:=Ord('n')
      else if (Buttons and 4)<>0 then K:=Ord('r')
      else if MouseY>=340 then case MouseX of
        0..39: K:=Ord('z');
        80..139: K:=Ord('o');
        160..213: K:=Ord('c');
        240..279: K:=Ord('q')
      end else Focus
    end;
    if (K=27) or (K=Ord('q')) then Break;
    case K of
      Ord('n'): NewWindow;
      Ord('o'): for I:=0 to Used-1 do Panes[I].Hidden:=False;
      Ord('c'): Cascade;
      Ord('z'): Zooming:=not Zooming
    end;
    if Used>0 then with Panes[Used-1] do begin
      if Drag then Place(Panes[Used-1],MouseX-DragX,MouseY-DragY);
      if Resizing then ResizeBy(EventDX,EventDY);
      case K of
        Ord('x'): Dec(Used);
        Ord('i'): Hidden:=True;
        Ord('m'): Place(Panes[Used-1],MouseX,MouseY);
        Ord('r'): Seed:=Counter+1+Seed;
        Ord('+'),Ord('='): ResizeBy(32,16);
        Ord('-'): ResizeBy(-32,-16)
      end
    end
  until False
end;

begin
  Desktop
end.