program UsrDesktop;
{$mode objfpc}{$H+}{$J-}
uses ExArmGui, Terminal;

const
  Window: TGuiWindow = (
    X:70; Y:55; W:340; H:250; ButtonX:22; ButtonY:-14; ButtonW:84; ButtonH:13;
    LabelText:'CHANGE COLOR');

procedure Draw;
var Surface: TGuiSurface;
    I,Color: Integer;
begin
  if Terminal.Gui(guiSurface,0,0,@Surface)=0 then Exit;
  Terminal.Gui(guiPattern,4,12,nil);
  Terminal.Gui(guiLabel,Surface.Height-48,11,PAnsiChar('EXCELSIOR    /    KRONOS'));
  Terminal.Gui(guiLabel,Surface.Height-70,15,PAnsiChar('BMG   pmWnd   pmWM   pmCrs'));
  Terminal.Gui(guiLabel,12,15,PAnsiChar('Top left icon opens the window menu'));
  if Surface.Pressed<>0 then Color:=10 else Color:=14;
  Terminal.Gui(guiInk,Color,0,nil);
  for I:=0 to 5 do Terminal.Gui(guiEllipse,26+I*10,51-I*7,nil);
end;

procedure Run;
var State: Integer;
begin
  Terminal.Gui(guiWindow,0,0,@Window);
  Draw;
  Terminal.Gui(guiPresent,0,0,nil);
  repeat
    State:=Terminal.Gui(guiMonitor,30,0,nil);
    if State<0 then Exit;
    if State>0 then begin
      if State=2 then Draw;
      Terminal.Gui(guiPresent,0,0,nil)
    end
  until False
end;

begin
  Run
end.
