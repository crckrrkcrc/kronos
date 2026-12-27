{$mode objfpc}{$H+}{$B-}
{$if defined(ultibo) or defined(EX_RPI_BARE)}
unit ExDesktop;
interface
procedure ShowDesktop;
implementation
{$else}
program ExDesktop;
{$endif}
uses SysUtils, Math, ExValues, ExScreen, ExBMG, ExFonts, ExPmWM, {$if defined(ultibo) or defined(EX_RPI_BARE)}ExRpiGraph{$else}ExSDLGraph{$endif};

var Screen: TGraphScreen; D: TDesktop; Host: {$if defined(ultibo) or defined(EX_RPI_BARE)}TRpiGraph{$else}TSDLGraph{$endif};
    Win,Font: ICell;

procedure Draw;
var B: TBrush; R: TBox; I: Integer;
begin
  R:=GetBox(Win.V.Deref);
  if not D.Surface(Win,B.Map) then Exit;
  B.Bind(Win.V.Deref.V.Field('inner'));
  B.Color:=4; B.Rect(0,0,R.W,R.H,False);
  B.Color:=12; B.Tile(B.Clip,12,12,nil);
  B.Color:=11; B.Back:=4;
  B.Text(14,R.H-48,FontOf(Font),'EXCELSIOR    /    KRONOS');
  B.Color:=15;
  B.Text(14,R.H-70,FontOf(Font),'BMG   pmWnd   pmWM   pmCrs');
  B.Text(14,12,FontOf(Font),'Top left icon opens the window menu');
  if D.WMCall('pressed',[Win,Num(1)]).V.Truth then B.Color:=10 else B.Color:=14;
  for I:=0 to 5 do B.Ellipse(R.W div 2-4,R.H div 2-26,26+I*10,51-I*7,False);
  D.Changed(Win,B.Map);
end;

procedure Step;
begin
  D.WMCall('monitor',[]);
  if D.WMValue('resized').V.Truth or (D.WMValue('abutton').V.N=1) then Draw;
  D.Cursor.Toggle(True);
  Host.Present;
end;

{$if not defined(ultibo) and not defined(EX_RPI_BARE)}
procedure Click(X,Y: Integer; Down: Boolean);
var I: Integer;
begin
  Host.PushClick(X,Y,Down);
  for I:=1 to 100 do begin
    if Host.Pump(10) then Step;
    if Odd(D.Cursor.Mouse.State.V.Field('keys').V.N)=Down then Exit;
  end;
  raise Exception.Create('SDL mouse timeout');
end;

{$endif}
procedure Run;
begin
  Win:=Scalar('pmWnd.WINDOW'); Font:=DefaultFont;
  D.WMCall('new',[Win]);
  D.Call('resize',[Win,Num(340),Num(250)]);
  D.Call('move',[Win,Num(70),Num(55)]);
  D.WMCall('button',[Win,Num(1),Num(0),Num(22),Num(-14),Num(84),Num(13)]);
  D.WMCall('buttoncolors',[Win,Num(1),Num(0),Num(1),Num(7)]);
  D.WMCall('print',[Win,Num(1),Font],'CHANGE COLOR');
  D.Call('open',[Win]); Draw;
  D.Cursor.Toggle(True); Host.Present;
  {$if not defined(ultibo) and not defined(EX_RPI_BARE)}
  if ParamStr(1)='--smoke' then begin
    Click(110,298,True);
    if not D.WMCall('pressed',[Win,Num(1)]).V.Truth then raise Exception.Create('Button state');
    Click(110,298,False);
    Click(77,298,True); Click(77,298,False);
    Click(92,298,True); Click(92,298,False);
    Click(90,320,True); Click(90,320,False);
    if (GetBox(Win.V.Deref).X<>90) or (GetBox(Win.V.Deref).Y<>70) then raise Exception.Create('Move');
    D.WMCall('disable',[Win]);
    Click(97,312,True); Click(97,312,False);
    Click(127,312,True); Click(127,312,False);
    Click(360,285,True);
    if not D.WMValue('resized').V.Truth or (D.WMValue('resizeW').V.N<>270) or
       (D.WMValue('resizeH').V.N<>215) or (GetBox(Win.V.Deref).W<>340) then
      raise Exception.Create('Disabled resize notification');
    Click(360,285,False);
    D.WMCall('enable',[Win]);
    Click(97,312,True); Click(97,312,False);
    Click(157,312,True);
    if not Win.V.Deref.V.Field('closed').V.Truth then raise Exception.Create('Close');
    WriteLn('SDL mouse, button, menu, move, resize notification and close OK');
  end else
  {$endif}
    while not Host.Quit and not Win.V.Deref.V.Field('closed').V.Truth do
      if Host.Pump(30) then Step{$if not defined(ultibo) and not defined(EX_RPI_BARE)} else Host.Present{$endif};
  D.Cursor.Toggle(False);
  D.WMCall('dispose',[Win]);
end;

{$if defined(ultibo) or defined(EX_RPI_BARE)}
procedure ShowDesktop;
{$endif}
begin
  {$ifdef Darwin}
  SetExceptionMask([exInvalidOp,exDenormalized,exZeroDivide,exOverflow,exUnderflow,exPrecision]);
  {$endif}
  {$if defined(ultibo) or defined(EX_RPI_BARE)}if Screen<>nil then Exit;{$endif}
  Screen:=TGraphScreen.Create;
  try
    D:=TDesktop.Create(Screen);
    try
      Host:={$if defined(ultibo) or defined(EX_RPI_BARE)}TRpiGraph.CreateDesktop(D){$else}TSDLGraph.Create(D){$endif};
      try Run finally Host.Free end;
    finally D.Free end;
  finally
    Screen.Free;
    {$if defined(ultibo) or defined(EX_RPI_BARE)}Screen:=nil;{$endif}
  end;
{$if defined(ultibo) or defined(EX_RPI_BARE)}end;{$endif}
end.
