program ExBCAD;
{$mode objfpc}{$H+}
uses cthreads, BaseUnix, ExBIO, Classes, SysUtils, Math, ExKernel, ExLoader, ExFileSystem, ExCode, ExUsers, ExDefErrors, ExFonts, ExValues,
  ExScreen, ExPmWM, ExPmCrs, ExSDLGraph;

type
  TCADWindow = class
    Screen: TGraphScreen;
    Desktop: TDesktop;
    Host: TSDLGraph;
    NextFrame: QWord;
    Frames,InitialInk: Integer;
    Smoke,Pending,Paint: Boolean;
    Kernel: TExKernel;
    Folder: string;
    Script: TStringList;
    function CreateDrawing(F: TExBIO; const Path: UTF8String): Cardinal;
    procedure SaveDrawing(const Path: UTF8String; const Data: TBytes; Count: Integer);
    procedure LoadDrawings(T: TExTask);
    function LineInk: Integer;
    procedure PrintView;
    procedure DispatchGUI;
    constructor Create;
    destructor Destroy; override;
    function Poll(const Memory: array of LongInt; Bitmap,Palette,CursorBase,Timeout: Integer;
                  out DX,DY,Keys,Key: Integer): Boolean;
  end;

var Window: TCADWindow;

constructor TCADWindow.Create;
begin
  inherited Create;
  Smoke:=ParamStr(3)='--smoke';
  if ParamStr(3)='--test' then begin
    Script:=TStringList.Create;
    Script.LoadFromFile(ParamStr(5));
    Folder:=ParamStr(4);
  end else if ParamStr(3)='--drawings' then begin
    Folder:=ParamStr(4);
    if Folder='' then raise Exception.Create('Missing drawing directory');
  end else if not Smoke then Folder:='drawings';
  if Folder<>'' then begin
    Folder:=IncludeTrailingPathDelimiter(ExpandFileName(Folder));
    if not ForceDirectories(Folder) then raise Exception.Create('Cannot create '+Folder);
  end;
  Screen:=TGraphScreen.Create;
  Desktop:=TDesktop.Create(Screen);
  Host:=TSDLGraph.Create(Desktop,True);
  Desktop.Cursor.Mouse.Pump:=nil;
end;

destructor TCADWindow.Destroy;
begin
  Script.Free; Host.Free; Desktop.Free; Screen.Free;
  inherited Destroy;
end;

function DrawingName(const Name: string): Boolean;
var Ext: string;
begin
  Ext:=ExtractFileExt(Name);
  Result:=(Length(Name)<=31) and (Name<>'') and (Name[1]<>'.') and
          (ExtractFileName(Name)=Name) and ((Ext='.bdf') or (Ext='.mcr') or (Ext='.plt'));
end;

procedure TCADWindow.LoadDrawings(T: TExTask);
var Entry: TSearchRec; Data: TBytes; Code: Cardinal; Info: Stat;
begin
  if Folder='' then Exit;
  if FindFirst(Folder+'*',faAnyFile,Entry)<>0 then Exit;
  try
    repeat
      if not DrawingName(Entry.Name) then Continue;
      if (fpLStat(Folder+Entry.Name,Info)<>0) or not fpS_IsReg(Info.st_mode) then Continue;
      with TFileStream.Create(Folder+Entry.Name,fmOpenRead) do
      try
        SetLength(Data,Size);
        if Size>0 then ReadBuffer(Data[0],Size);
      finally Free end;
      Code:=T.Files.CreateData(Entry.Name,Data,Length(Data));
      if Code<>K_ok then raise Exception.CreateFmt('%s: %d',[Entry.Name,Code]);
    until FindNext(Entry)<>0;
  finally FindClose(Entry) end;
end;

function TCADWindow.CreateDrawing(F: TExBIO; const Path: UTF8String): Cardinal;
var GuestPath: string;
begin
  if Path='' then Exit(K_bad_name);
  GuestPath:=Path;
  if Path[1]<>'/' then GuestPath:='/drawings/'+Path;
  GuestPath:=ExpandFileName(GuestPath);
  if (ExtractFilePath(GuestPath)<>'/drawings/') or not DrawingName(ExtractFileName(GuestPath)) then
    Exit(K_bad_name);
  Result:=F.OpenRedirect(GuestPath,'w');
  if Result=K_ok then F.OnCommit:=@SaveDrawing;
end;

procedure TCADWindow.SaveDrawing(const Path: UTF8String; const Data: TBytes; Count: Integer);
var Name,Temp: string; FD: THandle;
begin
  if Folder='' then Exit;
  Name:=ExtractFileName(Path);
  Temp:=GetTempFileName(Folder,'cad');
  FD:=fpOpen(Temp,O_WRONLY or O_CREAT or O_EXCL,&600);
  if FD<0 then RaiseLastOSError;
  try
    try
      with THandleStream.Create(FD) do
      try
        if Count>0 then WriteBuffer(Data[0],Count);
      finally Free end;
    finally FileClose(FD) end;
    if not RenameFile(Temp,Folder+Name) then RaiseLastOSError;
  except
    DeleteFile(Temp);
    raise;
  end;
  WriteLn('Saved ',Folder,Name,' (',Count,' bytes)');
end;

function TCADWindow.LineInk: Integer;
var X,Y: Integer;
begin
  Result:=0;
  for X:=112 to 147 do for Y:=302 to 318 do
    if Desktop.Display.Pixel(X,Y) and 7=2 then Inc(Result);
end;

{ Print the visible workspace, excluding the top menu bar. Coalesce each
  scanline into runs so the file needs no installed fonts or external data. }
procedure TCADWindow.PrintView;
const ViewHeight=336;
var lines: TStringList; x,y,start,color,n: Integer; name,s: string; data: TBytes;
begin
  if Folder='' then Exit;
  n:=1;
  repeat
    name:='view-'+IntToStr(n)+'.svg'; Inc(n)
  until not FileExists(Folder+name);
  lines:=TStringList.Create;
  try
    lines.Add('<svg xmlns="http://www.w3.org/2000/svg" width="270mm" height="189mm" viewBox="0 0 480 336" shape-rendering="crispEdges">');
    lines.Add('<rect width="480" height="336" fill="white"/>');
    for y:=ViewHeight-1 downto 0 do begin
      x:=0;
      while x<480 do begin
        color:=Desktop.Display.Pixel(x,y);
        start:=x;
        repeat Inc(x) until (x=480) or (Desktop.Display.Pixel(x,y)<>color);
        if color<>0 then
          lines.Add(Format('<path data-ink="%d" d="M%d %dh%dv1H%dz"/>',
            [color,start,ViewHeight-1-y,x-start,start]))
      end
    end;
    lines.Add('</svg>');
    s:=lines.Text; SetLength(data,Length(s)); Move(s[1],data[0],Length(s));
    SaveDrawing(name,data,Length(data))
  finally lines.Free end
end;

procedure TCADWindow.DispatchGUI;
var Ink,I,J: Integer; Args: TStringArray;
begin
  Pending:=False;
  if Paint then begin
    Host.Present; Inc(Frames);
    if Script<>nil then begin
      Args:=Script.Values[IntToStr(Frames)].Split([' ']);
      if Length(Args)>0 then case Args[0] of
        'print': Host.PushKey($40000043);
        'key': Host.Key:=StrToInt(Args[1]);
        'down','up','click': begin
          I:=StrToInt(Args[1]); J:=StrToInt(Args[2]);
          if Args[0]<>'up' then Host.PushClick(I,J,True);
          if Args[0]<>'down' then Host.PushClick(I,J,False);
        end;
        'stop': begin WriteLn('finished'); Host.Quit:=True end;
        'ink': WriteLn(Frames,' ink ',LineInk);
      end;
    end;
    NextFrame:=GetTickCount64+25;
    if Smoke then begin
      case Frames of
        1: begin Host.PushClick(70,350,True); Host.PushClick(70,350,False) end;
        30: begin Host.PushClick(90,318,True); Host.PushClick(90,318,False) end;
        50: Host.PushClick(50,268,True);
        60: Host.PushClick(50,268,False);
        70: Host.PushClick(85,283,True);
        80: Host.PushClick(85,283,False);
        95: begin
          Ink:=LineInk;
          if Ink<30 then raise Exception.CreateFmt('Line missing (%d pixels)',[Ink]);
          WriteLn('BCAD Picture > Line OK (',Ink,' green pixels)');
          Host.Quit:=True;
        end;
      end;
    end;
  end;
  if Smoke or (Script<>nil) then Host.Pump(0) else Host.Pump(4);
  if Host.PrintRequested then begin
    Host.PrintRequested:=False;
    try PrintView except on E: Exception do WriteLn(StdErr,'BCAD: ',E.Message) end
  end;
end;

function TCADWindow.Poll(const Memory: array of LongInt; Bitmap,Palette,CursorBase,Timeout: Integer;
                          out DX,DY,Keys,Key: Integer): Boolean;
var I,J,P,Ink: Integer; C: ICell; E: TMouseEvent;
begin
  Key:=0; Keys:=-1; DX:=0; DY:=0;
  Paint:=(Script<>nil) or Smoke or (GetTickCount64>=NextFrame);
  if Paint then begin
    Ink:=0;
    for I:=0 to 3 do begin
      P:=Memory[Bitmap+6+I];
      if (P<=0) or (P>Length(Memory)-8192) then raise Exception.Create('Invalid BCAD plane');
      for J:=(512-360)*16 to 8191 do begin
        Desktop.Display.Planes[I].V.Item(J).V.N:=Memory[P+J];
        if (J mod 16<15) and (Memory[P+J]<>0) then Inc(Ink);
      end;
    end;
    for I:=0 to 15 do begin
      C:=Desktop.Palette.V.Item(I);
      C.V.Field('r').V.N:=Memory[Palette+I*3];
      C.V.Field('g').V.N:=Memory[Palette+I*3+1];
      C.V.Field('b').V.N:=Memory[Palette+I*3+2];
    end;
    if Smoke or (Script<>nil) then begin
      if Frames=0 then InitialInk:=Ink;
      if (Frames=18) and (Ink<InitialInk+200) then raise Exception.Create('BCAD menu missing');
    end;
  end;
  if Memory[CursorBase+4]<>0 then begin
    Desktop.Cursor.X:=Memory[CursorBase+6]; Desktop.Cursor.Y:=Memory[CursorBase+7];
  end;
  { AppKit requires SDL on the main thread. Yield this guest task to
    the outer scheduler before presenting or reading host events. }
  Pending:=True;
  Kernel.Delay(1);
  Key:=Host.Key; Host.Key:=0;
  if not Desktop.Cursor.Mouse.Pop(E) then Exit(not Host.Quit);
  DX:=E.DX; DY:=E.DY; Keys:=E.Keys;
  Inc(Desktop.Cursor.X,DX); Inc(Desktop.Cursor.Y,DY);
  Result:=not Host.Quit;
end;

procedure RunCAD(T: TExTask);
const Names: array[0..5] of string = ('PM.fnt','bcPM.fnt','bcDesk1.fnt','bcDesk2.fnt','bcSpec.fnt','bcMain.plf');
var Font: ICell; Name,Source: string; Data: TBytes; Graph: TCodeGraph; Code: Cardinal;
begin
  if (T.Files.MakeDir('/drawings',False,$FA0)<>K_ok) or (T.Files.ChDir('/drawings')<>K_ok) then
    raise Exception.Create('Cannot open guest drawing directory');
  Window.LoadDrawings(T);
  for Name in Names do begin
    Source:=IncludeTrailingPathDelimiter(ParamStr(2));
    if Name='PM.fnt' then Source:=Source+'../../sys/graph/';
    with TFileStream.Create(Source+LowerCase(Name),fmOpenRead) do
    try
      SetLength(Data,Size); ReadBuffer(Data[0],Size);
    finally Free end;
    { The shipped bcSpec has dimensions for missing glyph 14 (base -1).
      Clear the dimensions in the guest copy before Fonts.unpack. }
    if Name='bcSpec.fnt' then begin
      Font:=DecodeFont(Data);
      if Font=nil then raise Exception.Create('Invalid bcSpec.fnt');
      FontOf(Font).ClearAbsentCells;
      Data:=FontOf(Font).Encode;
    end;
    Code:=T.Files.CreateData(Name,Data,Length(Data));
    if Code<>K_ok then raise Exception.CreateFmt('%s: %d',[Name,Code]);
  end;
  T.Env.Put('FNT','.'); T.Env.Put('CPD','mou0');
  Graph:=TCodeGraph.Create(T.Files,T.Env,nil,nil);
  Graph.CreateOutput:=@Window.CreateDrawing;
  Graph.GraphPump:=@Window.Poll;
  try Graph.ExecuteStatic(T,'bcad') finally Graph.Free end;
end;

var K: TExKernel; L: TExLoader;
begin
  {$ifdef Darwin}
  SetExceptionMask([exInvalidOp,exDenormalized,exZeroDivide,exOverflow,exUnderflow,exPrecision]);
  {$endif}
  Window:=TCADWindow.Create;
  K:=TExKernel.Create;
  try
    L:=TExLoader.Create;
    try
      L.Volume:=TXDFileSystem.Create(ParamStr(1),True);
      L.User:=PackUser(2,0,True);
      L.RegisterModule('bcad',[],0,nil,nil,@RunCAD);
      L.Start(K,'bcad');
    finally L.Free end;
    Window.Kernel:=K;
    while K.Step do if Window.Pending then Window.DispatchGUI;
    if K.LiveCount<>0 then raise Exception.Create('BCAD blocked');
    if Window.Smoke and (Window.Frames<95) then raise Exception.Create('BCAD stopped before the drawing test');
  finally K.Free; Window.Free end;
end.
