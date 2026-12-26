unit ExRpiCAD;
{$mode objfpc}{$H+}
interface
uses ExLoader;

procedure RunCAD(T: TExTask);

implementation
uses SysUtils, ExFiles, ExFileTypes, ExStdIO, ExCode, ExDefErrors, ExFonts, ExValues, ExRpiGraph, ExRpiDrawings;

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
