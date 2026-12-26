unit ExRpiCAD;
{$mode objfpc}{$H+}
interface
uses ExLoader, ExCode;

procedure RegisterRpiApps(Loader: TExLoader);
procedure RunGraph(T: TExTask; G: TCodeGraph; const ModuleName: string; Number: Integer);

procedure RunCAD(T: TExTask);

implementation
uses SysUtils, ExFiles, ExFileTypes, ExStdIO, ExDefErrors, ExFonts, ExValues, ExRpiGraph, ExRpiDrawings, PlayXonix, ExDesktop, ExPed;

procedure InstallResources(T: TExTask; const Folder: string; Number: Integer);
var Code: Cardinal;
  procedure EnsureDirectory(const Name: string);
  begin
    Code:=T.Files.MakeDir(Name,False,$FA0);
    if not (Code in [K_ok,K_duplicate]) then
      raise ECommandError.CreateFmt('%s: %d',[Name,Code]);
  end;

  function Needed(const Name: string): Boolean;
  begin
    if Name='FONT10.fnt' then Exit(True);
    { Plain ped stages the complete public examples disk in /graph. }
    case Number of
      0: Result:=True;
      699,700,701,702,711,712: Result:=Pos('.robot.',Name)=1;
      804,806,808: Result:=Pos('.cave.',Name)=1;
      805,807,809: Result:=Pos('.udav.',Name)=1;
      810,812,814: Result:=(Name='lr.bmf') or (Name='lr.dat');
      811,813,815: Result:=Name='tetris.best';
      816: Result:=(Name='te.setup') or (ExtractFileExt(Name)='.top');
      259,458: Result:=Name='sr71.objg1';
      268,479,505,798..803: Result:=False;
      831: Result:=(Name='paper.raw') or (ExtractFileExt(Name)='.fnt');
      else Result:=True
    end
  end;

  procedure Install(const Group,Name: string; const Bytes: array of Byte);
  var Data: TBytes;
      H: TExHandle;
      Path: string;
      Font: ICell;
  begin
    if Group<>'' then begin
      if Group<>Folder then Exit
    end else if Folder<>'' then begin
      if Folder='ped' then begin
        if not ((ExtractFileExt(Name)='.mdl') or (ExtractFileExt(Name)='.fnt') or
                (Name='ped.tools') or (Name='ped_p.bmf')) then Exit
      end else if not ((ExtractFileExt(Name)='.fnt') or (ExtractFileExt(Name)='.plf') or
                       (ExtractFileExt(Name)='.bmf')) or (Name='PM.fnt') then Exit
    end;
    if (Folder='') and not Needed(Name) then Exit;
    Path:='/graph/'+Name;
    if Folder<>'' then Path:='/graph/'+Folder+'/'+Name;
    Code:=T.Files.Open(Path,H);
    if Code=K_ok then begin T.Files.Close(H); Exit end;
    if Code<>K_no_entry then raise ECommandError.CreateFmt('%s: %d',[Path,Code]);
    if Name='bcSpec.fnt' then begin
      Font:=DecodeFont(Bytes);
      if Font=nil then raise ECommandError.Create('Invalid bcSpec.fnt');
      FontOf(Font).ClearAbsentCells;
      Data:=FontOf(Font).Encode
    end else begin
      SetLength(Data,Length(Bytes));
      Move(Bytes[0],Data[0],Length(Bytes))
    end;
    Code:=T.Files.CreateData(Path,Data,Length(Data));
    if Code<>K_ok then raise ECommandError.CreateFmt('%s: %d',[Path,Code])
  end;

  procedure Seed;
  {$I rpiassets.inc}

begin
  EnsureDirectory('/graph');
  if Folder<>'' then EnsureDirectory('/graph/'+Folder);
  Seed
end;

procedure RunExamples(T: TExTask);
begin
  InstallResources(T,'',0);
  T.IO.WriteLn('Examples ready. Use cd /graph')
end;

procedure PrepareResources(T: TExTask; const Folder: string; Number: Integer=0);
var Code: Cardinal;
begin
  InstallResources(T,Folder,Number);
  if Folder='' then Code:=T.Files.ChDir('/graph')
  else Code:=T.Files.ChDir('/graph/'+Folder);
  if Code<>K_ok then raise ECommandError.CreateFmt('/graph: %d',[Code]);
  T.Env.Put('CD',T.Files.Cwd);
  T.Env.Put('FNT','.');
  T.Env.Put('ETC','.');
  T.Env.Put('CPD','mou0')
end;

procedure CheckForeground(T: TExTask);
begin
  if T.Background then raise ECommandError.Create('Graphics requires the foreground');
  T.IO.WriteLn('F12 returns to the shell.')
end;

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

procedure RegisterRpiApps(Loader: TExLoader);
begin
  Loader.RegisterModule('examples',[],0,nil,nil,@RunExamples);
  Loader.RegisterModule('xonix',[],0,nil,nil,@RunXonix);
  Loader.RegisterModule('desktop',[],0,nil,nil,@RunDesktop);
  Loader.RegisterModule('ped',[],0,nil,nil,@RunPed)
end;

procedure RunCAD(T: TExTask);
var
  G: TRpiGraph;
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
      Graph.CreateOutput:=@D.CreateDrawing;
      G:=TRpiGraph.Create;
      try
        Graph.GraphPump:=@G.Poll;
        Graph.ExecuteStatic(T,'bcad');
      finally G.Free end;
    finally Graph.Free end;
  finally D.Free end;
end;

end.
