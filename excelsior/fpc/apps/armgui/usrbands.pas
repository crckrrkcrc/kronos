program UsrBands;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, StdIO;

const
  Width = 480;
  Height = 360;
  { Screen's four planes select red, green, blue and intensity. }
  Colours: TGuiPalette = (
    $FF000000,$FFAA0000,$FF00AA00,$FFAAAA00,
    $FF0000AA,$FFAA00AA,$FF00AAAA,$FFAAAAAA,
    $FF555555,$FFFF0000,$FF00FF00,$FFFFFF00,
    $FF0000FF,$FFFF00FF,$FF00FFFF,$FFFFFFFF);

type
  TPanel = record
    Palette: TGuiPalette;
    Pixels: array[0..Height-1,0..Width-1] of Byte;
  end;

{ Each of the four corners emits a fan of lines in BMG.or mode.
  The major axis is always horizontal. Mirror each line at the centre. }
procedure Fan(var Panel: TPanel; FromY,ToY: Integer; Ink: Byte);
var X,Y,Step,Delta,Error: Integer;
begin
  Y:=FromY;
  Step:=1;
  Delta:=ToY-FromY;
  if Delta<0 then begin Step:=-1; Delta:=-Delta end;
  Error:=(Width-1) shr 1;
  for X:=0 to Width-1 do begin
    Panel.Pixels[Height-1-Y,X]:=Panel.Pixels[Height-1-Y,X] or Ink;
    Panel.Pixels[Height-1-Y,Width-1-X]:=Panel.Pixels[Height-1-Y,Width-1-X] or Ink;
    Inc(Error,Delta);
    if Error>=Width-1 then begin
      Dec(Error,Width-1);
      Inc(Y,Step)
    end
  end
end;

procedure Run;
var Panel: TPanel;
    Input: TGuiInput;
    X,Y,Colour,Next: Integer;
begin
  Terminal.Gui(guiGame,Width,Height,nil);
  Panel.Palette:=Colours;
  for Y:=0 to Height-1 do
    for X:=0 to Width-1 do Panel.Pixels[Y,X]:=0;
  for Y:=0 to Height-1 do begin
    Colour:=(Y+1) and 15;
    Fan(Panel,0,Y,Colour);
    Fan(Panel,Height-1,Y,Colour)
  end;
  { In t.m the BMG.rep dots cover the lines before the keyboard read.
    Screen uses a bottom-left origin, unlike Labtam. }
  Colour:=0;
  Next:=21;
  for Y:=0 to Height-1 do begin
    if Y=Next then begin
      Colour:=(Colour+1) and 15;
      Inc(Next,22);
      StdIO.WriteString('y=');
      StdIO.WriteNumber(Y);
      StdIO.WriteString(' color=');
      StdIO.WriteNumber(Colour);
      StdIO.WriteString(#10)
    end;
    for X:=0 to Width-1 do Panel.Pixels[Height-1-Y,X]:=Colour
  end;
  Terminal.Gui(guiIndexedFrame,Width,Height,@Panel);
  repeat
    if Terminal.Gui(guiPoll,16,0,@Input)<0 then Exit
  until Input.Key<>0
end;

begin
  Run
end.
