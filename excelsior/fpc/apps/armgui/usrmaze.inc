{ The archived Cave and Udav boards use 50 by 35 cells, beginning
  five scan lines below the top of the Labtam panel. }
const
  TileWidth=16;
  TileHeight=8;
  Columns=50;
  Rows=35;
  Up=-Columns;
  Down=Columns;
  Left=-1;
  Right=1;

{$I usrtiles.inc}
{$I usrfirstnumber.inc}

type
  TBoard = array[0..Columns*Rows-1] of TFish;
  TTiles = array[TFish] of TTile;
  TRecordEntry = record
    Name: TPlayerName;
    Steps: LongInt;
    {$ifdef CaveGame}
    Date: LongInt;
    {$endif}
  end;
  TRecords = array[0..59] of TRecordEntry;

function Direction(Key: Integer): Integer;
begin
  case Key of
    128: Result:=Up;
    129: Result:=Down;
    130: Result:=Right;
    131: Result:=Left;
    else Result:=0
  end
end;

function Adjacent(Pos,Delta: Integer): Boolean;
var Column: Integer;
begin
  Column:=Pos-Pos div Columns*Columns;
  Result:=(Pos+Delta>=0) and (Pos+Delta<Columns*Rows) and
          ((Delta<>Right) or (Column<Columns-1)) and
          ((Delta<>Left) or (Column>0))
end;

function LoadBoard(var Board: TBoard; Level: Integer): Boolean;
var Source: TGameText;
    Line: TGameLine;
    Path: array[0..15] of AnsiChar;
    I,X,Y: Integer;
begin
  for I:=0 to 5 do Path[I]:=Prefix[I];
  if Level>=10 then begin
    Path[6]:=Chr(48+Level div 10);
    Path[7]:=Chr(48+Level-Level div 10*10);
    Path[8]:=#0
  end else begin
    Path[6]:=Chr(48+Level);
    Path[7]:=#0
  end;
  if not LoadText(Source,@Path) then Exit(False);
  for I:=0 to High(Board) do Board[I]:=Empty;
  for Y:=0 to Rows-1 do begin
    if not NextLine(Source,Line) or (Line[0]=#0) then Break;
    X:=0;
    while (X<Columns) and (Line[X]<>#0) do begin
      Board[Y*Columns+X]:=Symbol(Line[X]);
      Inc(X)
    end
  end;
  Result:=True
end;

procedure Draw(var Panel: TPanel; const Tiles: TTiles; Kind: TFish; Pos: Integer);
var Row: Integer;
begin
  Row:=Pos div Columns;
  DrawTile(Panel,Tiles[Kind],(Pos-Row*Columns)*TileWidth,Row*TileHeight+5)
end;

procedure ShowBoard(var Panel: TPanel; const Tiles: TTiles; const Board: TBoard);
var I: Integer;
begin
  ClearPanel(Panel);
  for I:=0 to High(Board) do
    if Board[I]<>Empty then Draw(Panel,Tiles,Board[I],I)
end;

procedure ShowResult(Level,Steps: Integer);
begin
  StdIO.WriteString('Level ');
  Number(Level,2);
  StdIO.WriteString(': Your result ');
  Number(Steps,4);
  StdIO.WriteString(' steps'#10)
end;

procedure Champion(Level: Integer; const Entry: TRecordEntry);
begin
  StdIO.WriteString('Level ');
  Number(Level,2);
  StdIO.WriteString(': Champion ');
  PrintPlayer(Entry.Name);
  StdIO.WriteString(', ');
  Number(Entry.Steps,4);
  StdIO.WriteString(' steps')
end;