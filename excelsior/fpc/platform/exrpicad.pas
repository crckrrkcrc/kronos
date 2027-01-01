unit ExRpiCAD;
{$mode objfpc}{$H+}
interface
uses ExLoader, ExCode;

procedure RegisterRpiApps(Loader: TExLoader);
{$ifdef EX_BARE_GUI}
procedure CheckForeground(T: TExTask);
procedure PrepareResources(T: TExTask; const Folder: string; Number: Integer=0);
function InstallExampleBatch(T: TExTask; First,Limit: Integer): Integer;
{$else}
procedure RunGraph(T: TExTask; G: TCodeGraph; const ModuleName: string; Number: Integer);
{$endif}

procedure RunCAD(T: TExTask);

implementation
uses SysUtils, ExFiles, ExFileTypes, ExUsers, ExStdIO, ExDefErrors, ExFonts, ExValues, ExRpiDrawings{$ifndef EX_BARE_GUI}, ExRpiGraph, PlayXonix, ExDesktop, ExPed{$endif};

{$I exrpiresources.inc}

{$ifdef EX_BARE_GUI}
function InstallExampleBatch(T: TExTask; First,Limit: Integer): Integer;
begin
  Result:=InstallResourceRange(T.Files,'',0,First,Limit)
end;
{$else}
procedure RunExamples(T: TExTask);
begin
  InstallResources(T.Files,'',0);
  T.IO.WriteLn('Examples ready. Use cd /graph')
end;
{$endif}

procedure RequireForeground(T: TExTask);
begin
  if T.Background then raise ECommandError.Create('Graphics requires the foreground')
end;

procedure PrepareResources(T: TExTask; const Folder: string; Number: Integer{$ifndef EX_BARE_GUI}=0{$endif});
var Code: Cardinal;
begin
  RequireForeground(T);
  InstallResources(T.Files,Folder,Number);
  if Folder='' then Code:=T.Files.ChDir('/graph')
  else Code:=T.Files.ChDir('/graph/'+Folder);
  if Code<>K_ok then raise ECommandError.CreateFmt('/graph: %d',[Code]);
  T.Env.Put('CD',T.Files.Cwd);
  T.Env.Put('FNT','.');
  T.Env.Put('ETC','.');
  T.Env.Put('CPD','mou0')
end;

procedure CheckForeground(T: TExTask);
{$ifdef EX_BARE_GUI}var Name: string;{$endif}
begin
  RequireForeground(T);
  {$ifdef EX_BARE_GUI}
  { RunCAD has already printed the startup line before installing fonts. }
  if T.Env.Get('NAME',Name) and (Name='bcad') then Exit;
  {$endif}
  T.IO.WriteLn('F12 returns to the shell.')
end;

{$ifndef EX_BARE_GUI}
procedure RunGraph(T: TExTask; G: TCodeGraph; const ModuleName: string; Number: Integer);
var Host: TRpiGraph; Folder: string;
begin
  CheckForeground(T);
  Folder:='';
  case Number of
    726,727,728,731,734,738,742,746,749,759: Folder:='ped';
    195,196,475,476,795,796,797: Folder:='fonts'
  end;
  PrepareResources(T,Folder,Number);
  Host:=TRpiGraph.Create;
  try
    Host.Vector:=(Number=749) or (Number=759);
    Host.OriginAtZero:=((Number>=726) and (Number<=728)) or (Number=816);
    case Number of
      731,734,738,742,746,749,759,797: G.LegacyPump:=@Host.ReadLegacy;
      else G.GraphPump:=@Host.Poll
    end;
    if (Number=799) or (Number=801) or (Number=803) then begin
      T.IO.WriteLn('Piano: visual indicator only. No audio device.');
      G.GameTone:=@Host.ShowTone
    end;
    try
      G.ExecuteStatic(T,ModuleName,Number)
    finally
      G.GraphPump:=nil;
      G.LegacyPump:=nil;
      G.GameTone:=nil
    end
  finally Host.Free end
end;

procedure RunPed(T: TExTask);
var Model: string;
begin
  Model:='mbus';
  if Length(T.Args.Words)>0 then Model:=T.Args.Words[0];
  CheckForeground(T);
  if Length(T.Args.Words)=0 then PrepareResources(T,'');
  ExPed.EditBoard(T.Files,Model);
end;

procedure RunDesktop(T: TExTask);
begin
  CheckForeground(T);
  ExDesktop.ShowDesktop
end;

procedure RunXonix(T: TExTask);
begin
  CheckForeground(T);
  PlayXonix.StartGame
end;

{$endif}
procedure RegisterRpiApps(Loader: TExLoader);
begin
  {$ifndef EX_BARE_GUI}
  Loader.RegisterModule('examples',[],0,nil,nil,@RunExamples);
  Loader.RegisterModule('xonix',[],0,nil,nil,@RunXonix);
  Loader.RegisterModule('desktop',[],0,nil,nil,@RunDesktop);
  Loader.RegisterModule('ped',[],0,nil,nil,@RunPed);
  {$endif}
end;

procedure RunCAD(T: TExTask);
var
  {$ifndef EX_BARE_GUI}G: TRpiGraph;{$endif}
  D: TRpiDrawings;
  Graph: TCodeGraph;

  procedure InstallFont(const Name: string; const Bytes: array of Byte);
  var Data,Existing: TBytes;
      H: TExHandle;
      Node: TFileNode;
      Count: Integer;
      Font: ICell;
      Code: Cardinal;
  begin
    { The shipped bcSpec has dimensions for missing glyph 14 (base -1).
      Match the hosted editor's correction before the guest unpacks it. }
    if Name='bcSpec.fnt' then begin
      Font:=DecodeFont(Bytes);
      if Font=nil then raise ECommandError.Create('Invalid bcSpec.fnt');
      FontOf(Font).ClearAbsentCells;
      Data:=FontOf(Font).Encode;
    end else begin
      SetLength(Data,Length(Bytes));
      Move(Bytes[0],Data[0],Length(Bytes));
    end;
    Code:=T.Files.CreateData(Name,Data,Length(Data));
    if Code=K_duplicate then begin
      Code:=T.Files.Open(Name,H);
      if Code=K_is_dir then raise ECommandError.Create('Conflicting font: '+Name);
      if Code=K_ok then
      try
        Code:=T.Files.Describe(H,Node);
        if Code=K_ok then begin
          if (Node.Kind<>nkFile) or (Node.Size<>Cardinal(Length(Data))) then
            raise ECommandError.Create('Conflicting font: '+Name);
          Count:=Length(Data);
          SetLength(Existing,Count);
          Code:=T.Files.Read(H,0,Existing,0,Count);
          if (Code=K_ok) and ((Count<>Length(Data)) or
             not CompareMem(@Existing[0],@Data[0],Length(Data))) then
            raise ECommandError.Create('Conflicting font: '+Name);
        end;
      finally T.Files.Close(H) end;
    end;
    if Code<>K_ok then
      raise ECommandError.CreateFmt('%s: %d',[Name,Code]);
  end;

begin
  if T.Background then raise ECommandError.Create('bcad requires the foreground');
  T.IO.WriteLn('Starting bCad... F12 returns to the shell.');
  D:=TRpiDrawings.Create;
  try
    D.Prepare(T);
    T.Env.Put('CD',T.Files.Cwd);
    {$I rpicadfonts.inc}
    T.Env.Put('FNT','.');
    T.Env.Put('CPD','mou0');
    Graph:=TCodeGraph.Create(T.Files,T.Env,nil,nil);
    try
      {$ifdef EX_BARE_GUI}
      Graph.ExecuteArmCLI(T,'bcad');
      {$else}
      Graph.CreateOutput:=@D.CreateDrawing;
      G:=TRpiGraph.Create;
      try
        Graph.GraphPump:=@G.Poll;
        Graph.ExecuteStatic(T,'bcad');
      finally G.Free end;
      {$endif}
    finally Graph.Free end;
  finally D.Free end;
end;

end.
