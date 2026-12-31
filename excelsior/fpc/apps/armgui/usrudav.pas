program UsrUdav;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, StdIO, tskArgs, ExArmCopy, ExArmLegacy, BIO, UsrFileIO;

const
  Prefix: array[0..5] of AnsiChar = '.udav.';
  Best = '.udav.best';
type
  TFish = (Empty,Wall,Gate,HeadUp,HeadDown,HeadLeft,HeadRight,
           TailUp,TailDown,TailLeft,TailRight,Horizontal,Vertical,
           TopLeft,BottomLeft,TopRight,BottomRight,Frog,Stone,Poison);

function Symbol(C: AnsiChar): TFish;
begin
  case C of
    #251: Result:=Wall;
    '=': Result:=Gate;
    'q': Result:=TopLeft;
    'd': Result:=BottomLeft;
    'p': Result:=TopRight;
    'b': Result:=BottomRight;
    '-': Result:=Horizontal;
    '|': Result:=Vertical;
    'U': Result:=TailUp;
    #240: Result:=TailDown;   { KOI8-R capital PE }
    '[': Result:=TailRight;
    ']': Result:=TailLeft;
    'A': Result:=HeadUp;
    'V': Result:=HeadDown;
    '>': Result:=HeadRight;
    '<': Result:=HeadLeft;
    '@': Result:=Frog;
    'O': Result:=Stone;
    'x': Result:=Poison;
    else Result:=Empty
  end
end;

{$I usrmaze.inc}

const
  { Head and tail store the direction of travel. A bend stores the
    difference between outgoing and incoming direction, in either sense. }
  Turn: array[TFish] of Integer = (
    0,0,0,Up,Down,Left,Right,Up,Down,Left,Right,0,0,
    Left-Up,Left-Down,Right-Up,Right-Down,0,0,0);

function Pictures(var Tiles: TTiles): Boolean;
var Source: TGameText;
    X,Y: Integer;
begin
  for Y:=0 to TileHeight-1 do
    for X:=0 to TileWidth-1 do Tiles[Empty][Y,X]:=0;
  if not LoadText(Source,'.udav.pict') then Exit(False);
  ReadTile(Source,Tiles[Wall]);
  ReadTile(Source,Tiles[Gate]);
  ReadTile(Source,Tiles[HeadRight]);
  Mirror(Tiles[HeadLeft],Tiles[HeadRight]);
  ReadTile(Source,Tiles[HeadUp]);
  Flip(Tiles[HeadDown],Tiles[HeadUp]);
  ReadTile(Source,Tiles[TailRight]);
  Mirror(Tiles[TailLeft],Tiles[TailRight]);
  ReadTile(Source,Tiles[TailUp]);
  Flip(Tiles[TailDown],Tiles[TailUp]);
  ReadTile(Source,Tiles[Horizontal]);
  ReadTile(Source,Tiles[Vertical]);
  ReadTile(Source,Tiles[TopLeft]);
  Flip(Tiles[BottomLeft],Tiles[TopLeft]);
  Mirror(Tiles[TopRight],Tiles[TopLeft]);
  Mirror(Tiles[BottomRight],Tiles[BottomLeft]);
  ReadTile(Source,Tiles[Frog]);
  ReadTile(Source,Tiles[Stone]);
  ReadTile(Source,Tiles[Poison]);
  Result:=True
end;

procedure Run;
var Panel: TPanel;
    Board: TBoard;
    Tiles: TTiles;
    Level,Head,Tail,Frogs,Door,Steps,Key,Delta: Integer;

  procedure Put(Pos: Integer; Kind: TFish);
  begin
    Board[Pos]:=Kind;
    Draw(Panel,Tiles,Kind,Pos)
  end;

  function Start: Boolean;
  var I: Integer;
  begin
    if not LoadBoard(Board,Level) then Exit(False);
    Head:=-1;
    Tail:=-1;
    Door:=-1;
    Frogs:=0;
    for I:=0 to High(Board) do
      case Board[I] of
        HeadUp..HeadRight: Head:=I;
        TailUp..TailRight: Tail:=I;
        Frog: Inc(Frogs);
        Gate: begin Door:=I; Board[I]:=Wall end
      end;
    if (Head<0) or (Tail<0) or (Door<0) then Exit(False);
    ShowBoard(Panel,Tiles,Board);
    Steps:=0;
    Terminal.Gui(guiIndexedFrame,Width,Height,@Panel);
    Result:=True
  end;

  function AdvanceTail: Boolean;
  var Dir: Integer;
      F: TFish;
  begin
    Dir:=Turn[Board[Tail]];
    if not Adjacent(Tail,Dir) then Exit(False);
    Put(Tail,Empty);
    Inc(Tail,Dir);
    Inc(Dir,Turn[Board[Tail]]);
    for F:=TailUp to TailRight do
      if Turn[F]=Dir then begin
        Put(Tail,F);
        Exit(True)
      end;
    Result:=False
  end;

  function Advance(Dir: Integer): Boolean;
  var Next,Trace,F: TFish;
      Change: Integer;
  begin
    if not Adjacent(Head,Dir) then Exit(True);
    Next:=Board[Head+Dir];
    if not (Next in [Empty,Gate,Frog,Stone,Poison]) then Exit(True);
    if (Next=Stone) and (not Adjacent(Head+Dir,Dir) or (Board[Head+2*Dir]<>Empty)) then Exit(True);
    Change:=Dir-Turn[Board[Head]];
    if Change=0 then begin
      if (Dir=Left) or (Dir=Right) then Trace:=Horizontal else Trace:=Vertical
    end else begin
      Trace:=TopLeft;
      while (Trace<BottomRight) and (Turn[Trace]<>Change) do Inc(Trace);
      if Turn[Trace]<>Change then Exit(True)
    end;
    Put(Head,Trace);
    Inc(Head,Dir);
    for F:=HeadUp to HeadRight do if Turn[F]=Dir then Put(Head,F);
    if Next=Poison then Exit(False);
    if Next=Stone then Put(Head+Dir,Stone);
    if Next=Frog then begin
      Dec(Frogs);
      if Frogs=0 then Put(Door,Gate)
    end else if not AdvanceTail then Exit(False);
    Inc(Steps);
    Terminal.Gui(guiIndexedFrame,Width,Height,@Panel);
    Result:=True
  end;

  function RecordScore: Boolean;
  var Scores: TRecords;
      Better: Boolean;
  begin
    ShowResult(Level,Steps);
    LoadBest(Best,@Scores,SizeOf(Scores));
    Better:=(Scores[Level].Name[0]=#0) or (Steps<Scores[Level].Steps);
    if Better then begin
      DefaultPlayer(Scores[Level].Name);
      Scores[Level].Steps:=Steps
    end;
    Champion(Level,Scores[Level]);
    Result:=ReadKey(-1)>=0;
    if Better and Result then SaveBest(Best,@Scores,SizeOf(Scores))
  end;

begin
  OpenTiles(Panel,tilesUdav);
  if not Pictures(Tiles) then Exit;
  Level:=FirstNumber(0);
  if (Level<0) or (Level>9) or (Level in [7,8]) then Level:=0;
  while Start do begin
    repeat
      Key:=ReadKey(-1);
      case Key of
        -1: Exit;
        Ord(' '): Break;
        Ord('+'): begin
          Inc(Level);
          if Level=7 then Level:=9 else if Level=10 then Level:=0;
          Break
        end;
        Ord('-'): begin
          Dec(Level);
          if Level=8 then Level:=6 else if Level<0 then Level:=9;
          Break
        end
      end;
      Delta:=Direction(Key);
      if Delta=0 then Continue;
      if not Advance(Delta) then Break;
      if Head=Door then begin
        if not RecordScore then Exit;
        Break
      end
    until False
  end
end;

begin
  Run
end.
