{ Suffixes changed in ModelIO: the early CDS snapshots take the literal
  archive path, later PED snapshots take the model stem. }
procedure ModelPath(Stem: PAnsiChar; out Path: TBoardPath);
begin
  {$ifdef PED_CDS}
  PathOf(Stem,'',Path)
  {$else}
  PathOf(Stem,'.mdl',Path)
  {$endif}
end;

procedure LoadArtwork(Stem: PAnsiChar);
var Path: TBoardPath;
begin
  Nodes:=0; UsedWords:=0;
  ModelPath(Stem,Path);
  LoadModel(@Path,22)
end;

procedure SaveArtwork(Stem: PAnsiChar);
var Path: TBoardPath;
begin
  ModelPath(Stem,Path);
  WriteModel(@Path,False,{$ifdef PED_CDS}False{$else}True{$endif})
end;

function RootItem(Index: Integer): Integer;
begin
  Result:=ListItem(Obj[0]+1,Index)
end;
