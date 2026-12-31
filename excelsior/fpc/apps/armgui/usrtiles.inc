{ Shared Labtam game resources. Define TileWidth and TileHeight before
  including this file. Keep the screen and file buffers in the caller. }
{$I usrlabtam.inc}
{$I usrlegacy.inc}

type
  TTile = array[0..TileHeight-1,0..TileWidth-1] of Byte;
  TPlayerName = array[0..15] of AnsiChar;
  TGameLine = array[0..255] of AnsiChar;
  TGameText = record
    Data: array[0..16383] of AnsiChar;
    Size,Pos: Integer;
  end;

{ The host stages the original XD files and selects /graph before the
  first picture lookup, including launches through a direct .cod path. }
procedure OpenTiles(var Panel: TPanel; Group: Integer);
begin
  Terminal.Gui(guiGameResources,Group,0,nil);
  Panel.Palette:=LabColours
end;

function LoadText(var Source: TGameText; Path: PAnsiChar): Boolean;
var Request: TCopyRequest;
begin
  Request.Source:=Path;
  if BIO.CopyOp(cmStat,0,@Request)<>0 then Exit(False);
  if (Request.Size<=0) or (Request.Size>Length(Source.Data)) then Exit(False);
  Request.Offset:=0;
  Request.Data:=@Source.Data;
  Request.Count:=Request.Size;
  Source.Pos:=0;
  Source.Size:=BIO.CopyOp(cmTryRead,0,@Request);
  Result:=Source.Size=Request.Count
end;

{ XD records end in RS. Keep empty rows between successive picture lines. }
function NextLine(var Source: TGameText; var Line: TGameLine): Boolean;
var N: Integer;
    C: AnsiChar;
begin
  Result:=Source.Pos<Source.Size;
  N:=0;
  while Source.Pos<Source.Size do begin
    C:=Source.Data[Source.Pos];
    Inc(Source.Pos);
    if C in [#10,#30] then Break;
    if (C<>#13) and (N<High(Line)) then begin
      Line[N]:=C;
      Inc(N)
    end
  end;
  Line[N]:=#0
end;

procedure ReadTile(var Source: TGameText; var Tile: TTile);
var Line: TGameLine;
    X,Y: Integer;
begin
  repeat
    if not NextLine(Source,Line) then StdIO.Fail('missing tile')
  until Line[0]<>'-';
  for Y:=0 to TileHeight-1 do begin
    if (Y>0) and not NextLine(Source,Line) then StdIO.Fail('short tile');
    X:=0;
    while (X<TileWidth) and (Line[X]<>#0) do begin
      case Line[X] of
        '.': Tile[Y,X]:=1;
        ':': Tile[Y,X]:=2;
        '*': Tile[Y,X]:=3;
      else Tile[Y,X]:=0
      end;
      Inc(X)
    end;
    while X<TileWidth do begin
      Tile[Y,X]:=0;
      Inc(X)
    end
  end
end;

procedure Mirror(var Dest: TTile; const Src: TTile);
var X,Y: Integer;
begin
  for Y:=0 to TileHeight-1 do
    for X:=0 to TileWidth-1 do Dest[Y,X]:=Src[Y,TileWidth-1-X]
end;

procedure Flip(var Dest: TTile; const Src: TTile);
var X,Y: Integer;
begin
  for Y:=0 to TileHeight-1 do
    for X:=0 to TileWidth-1 do Dest[Y,X]:=Src[TileHeight-1-Y,X]
end;

procedure DrawTile(var Panel: TPanel; const Tile: TTile; X,Y: Integer);
var I,J: Integer;
begin
  if (X<0) or (Y<0) or (X>Width-TileWidth) or (Y>Height-TileHeight) then Exit;
  for I:=0 to TileHeight-1 do
    for J:=0 to TileWidth-1 do Panel.Pixels[Y+I,X+J]:=Tile[I,J]
end;

procedure Caption(Text: PAnsiChar);
var N: Integer;
begin
  N:=0;
  while (N<96) and (Text[N]<>#0) do Inc(N);
  Terminal.Gui(guiCaption,N,0,Text)
end;

function YesNo(Prompt: PAnsiChar; out Quit: Boolean): Boolean;
var Key: Integer;
begin
  Caption(Prompt);
  Key:=ReadKey(-1);
  Quit:=Key<0;
  Result:=Key=Ord('y');
  if not Quit then Caption('')
end;

{ tools/game_sources.py fixes the name in the archived ARM releases. }
procedure DefaultPlayer(var Name: TPlayerName);
const Player: array[0..5] of AnsiChar = 'Player';
var I: Integer;
begin
  for I:=0 to High(Player) do Name[I]:=Player[I];
  for I:=Length(Player) to High(Name) do Name[I]:=#0
end;

procedure PrintPlayer(const Name: TPlayerName);
var R: TCopyRequest;
    Text: TPlayerName;
    N: Integer;
begin
  Text:=Name;
  Text[High(Text)]:=#0;
  N:=0;
  while Text[N]<>#0 do Inc(N);
  if N<8 then StdIO.WriteString('        ',8-N);
  R.Source:=@Text;
  BIO.CopyOp(cmDecode,0,@R);
  StdIO.WriteString(R.Target)
end;

{ Score records are native little-endian Kronos words. Respect the limit
  of one transfer and ignore any extension after the 60 original records. }
procedure LoadBest(Path: PAnsiChar; Data: Pointer; Size: Integer);
var R: TCopyRequest;
    N,I: Integer;
begin
  R.Source:=Path;
  N:=BIO.CopyOp(cmStat,0,@R);
  if N=copyMissing then N:=0
  else begin
    CheckIO(N,Path);
    R.Offset:=0;
    R.Data:=Data;
    R.Count:=Size;
    if R.Size<R.Count then R.Count:=R.Size;
    if R.Count>0 then begin
      N:=BIO.CopyOp(cmTryRead,0,@R);
      if N<0 then CheckIO(R.Mode,Path);
      if N<>R.Count then CheckIO(copyNoData,Path)
    end else N:=0
  end;
  for I:=N to Size-1 do PByte(Data)[I]:=0
end;

procedure SaveBest(Path: PAnsiChar; Data: Pointer; Size: Integer);
var Status: Integer;
begin
  Status:=Stream(lgUpdate,0,Path);
  if Status=copyMissing then Status:=Stream(lgCreate,0,Path);
  CheckIO(Status,Path);
  WriteBlock(Data,Size,Path);
  CheckIO(Stream(lgClose),Path)
end;
