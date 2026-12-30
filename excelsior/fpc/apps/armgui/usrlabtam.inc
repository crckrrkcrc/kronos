{ The 800 by 300 Labtam screen has two planes. Its low and high bits
  select the same colours as TRpiGraph.PresentPanel. }
const
  Width = 800;
  Height = 300;
  LabColours: TGuiPalette = (
    $FF101820,$FFE7C480,$FF619B9D,$FFFFFFFF,
    0,0,0,0,0,0,0,0,0,0,0,0);

type
  TPanel = record
    Palette: TGuiPalette;
    Pixels: array[0..Height-1,0..Width-1] of Byte;
  end;

procedure ClearPanel(var Panel: TPanel);
var X,Y: Integer;
begin
  for Y:=0 to Height-1 do
    for X:=0 to Width-1 do Panel.Pixels[Y,X]:=0
end;

procedure OpenPanel(var Panel: TPanel);
begin
  Terminal.Gui(guiGame,Width,Height,nil);
  Panel.Palette:=LabColours
end;

{ Negative delay waits for a key. F12 closes the session and returns -1. }
function ReadKey(Delay: Integer): Integer;
var Event: TGuiInput;
    Wait: Integer;
begin
  if Delay<0 then Wait:=16 else Wait:=Delay;
  repeat
    if Terminal.Gui(guiPoll,Wait,0,@Event)<0 then Exit(-1)
  until (Event.Key<>0) or (Delay>=0);
  Result:=Event.Key
end;
