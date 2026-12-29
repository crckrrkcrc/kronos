function InstallResourceRange(Files: TExFiles; const Folder: string; Number,First,Limit: Integer): Integer;
var Code: Cardinal;
    Entries: TDirectory;
    Dir: TExHandle;
    Count: Integer;
  procedure EnsureDirectory(const Name: string);
  begin
    Code:=Files.MakeDir(Name,False,$FA0);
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
      I: Integer;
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
    if First>0 then begin Dec(First); Exit end;
    if Count=Limit then Exit;
    Inc(Count);
    for I:=0 to High(Entries) do
      if (Entries[I].Kind=nkFile) and (Entries[I].Name=Name) and
         CanRead(Files.User,Entries[I].Protection) then Exit;
    Path:='/graph/'+Name;
    if Folder<>'' then Path:='/graph/'+Folder+'/'+Name;
    Code:=Files.Open(Path,H);
    if Code=K_ok then begin Files.Close(H); Exit end;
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
    Code:=Files.CreateData(Path,Data,Length(Data));
    if Code<>K_ok then raise ECommandError.CreateFmt('%s: %d',[Path,Code])
  end;

  procedure Seed;
  {$I rpiassets.inc}

begin
  if First=0 then begin
    EnsureDirectory('/graph');
    if Folder<>'' then EnsureDirectory('/graph/'+Folder)
  end;
  { Read the directory once per batch. Missing names and directories
    conflicting with a file still go through the ordinary path checks. }
  if (Folder='') and (Number=0) and (Files.OpenDir('/graph',Dir)=K_ok) then
    try
      Code:=Files.ReadDir(Dir,Entries);
      if Code<>K_ok then raise ECommandError.CreateFmt('/graph: %d',[Code]);
    finally Files.Close(Dir) end;
  Count:=0;
  Seed;
  if First>0 then Exit(-1);
  Result:=Count
end;

procedure InstallResources(Files: TExFiles; const Folder: string; Number: Integer);
begin
  InstallResourceRange(Files,Folder,Number,0,High(Integer))
end;
