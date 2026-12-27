unit UsrDesktop;
{$mode objfpc}{$H+}{$J-}
interface
implementation
uses ExArmApi, ExArmGui;

const
  Window: TGuiWindow = (
    X:70; Y:55; W:340; H:250; ButtonX:22; ButtonY:-14; ButtonW:84; ButtonH:13;
    LabelText:'CHANGE COLOR');

procedure Draw(const Api: TArmApi);
var Surface: TGuiSurface;
    I,Color: Integer;
begin
  if Api.Gui(guiSurface,0,0,@Surface)=0 then Exit;
  Api.Gui(guiPattern,4,12,nil);
  Api.Gui(guiLabel,Surface.Height-48,11,PAnsiChar('EXCELSIOR    /    KRONOS'));
  Api.Gui(guiLabel,Surface.Height-70,15,PAnsiChar('BMG   pmWnd   pmWM   pmCrs'));
  Api.Gui(guiLabel,12,15,PAnsiChar('Top left icon opens the window menu'));
  if Surface.Pressed<>0 then Color:=10 else Color:=14;
  Api.Gui(guiInk,Color,0,nil);
  for I:=0 to 5 do Api.Gui(guiEllipse,26+I*10,51-I*7,nil);
end;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var State: Integer;
begin
  Api.Gui(guiWindow,0,0,@Window);
  Draw(Api);
  Api.Gui(guiPresent,0,0,nil);
  repeat
    State:=Api.Gui(guiMonitor,30,0,nil);
    if State<0 then Exit;
    if State>0 then begin
      if State=2 then Draw(Api);
      Api.Gui(guiPresent,0,0,nil)
    end
  until False
end;
end.
