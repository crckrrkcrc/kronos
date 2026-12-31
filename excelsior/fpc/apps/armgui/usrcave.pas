program UsrCave;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, StdIO, tskArgs, ExArmCopy, ExArmLegacy, BIO,
     UsrFileIO, ExArmClock, osKernel;

const
  Prefix: array[0..5] of AnsiChar = '.cave.';
  Best = '.cave.best';
type
  TFish = (Empty,Wall,Target,HeadUp,HeadDown,HeadLeft,HeadRight,Stone,Marked);

function Symbol(C: AnsiChar): TFish;
begin
  case C of
    #251: Result:=Wall;
    'A': Result:=HeadUp;
    'V': Result:=HeadDown;
    '<': Result:=HeadLeft;
    '>': Result:=HeadRight;
    'O': Result:=Stone;
    '.': Result:=Target;
    '@': Result:=Marked;
    else Result:=Empty
  end
end;

{$define CaveGame}
{$I usrmaze.inc}

function Pictures(var Tiles: TTiles): Boolean;
var Source: TGameText;
    X,Y: Integer;
begin
  for Y:=0 to TileHeight-1 do
    for X:=0 to TileWidth-1 do Tiles[Empty][Y,X]:=0;
  if not LoadText(Source,'.cave.pict') then Exit(False);
  ReadTile(Source,Tiles[Wall]);
  ReadTile(Source,Tiles[HeadRight]);
  Mirror(Tiles[HeadLeft],Tiles[HeadRight]);
  ReadTile(Source,Tiles[HeadUp]);
  Flip(Tiles[HeadDown],Tiles[HeadUp]);
  ReadTile(Source,Tiles[Stone]);
  ReadTile(Source,Tiles[Target]);
  ReadTile(Source,Tiles[Marked]);
  Result:=True
end;

type
  TMacro = record
    Count: Integer;
    Moves: array[0..255] of ShortInt;
  end;

procedure Run;
var Panel: TPanel;
    Board: TBoard;
    Tiles: TTiles;
    Macros: array[0..25] of TMacro;
    Reading,Writing,Index,Level,Steps,Stones,Head,Delta: Integer;
    Quit: Boolean;

  procedure ClearMacros;
  var I: Integer;
  begin
    Reading:=-1;
    Writing:=-1;
    for I:=0 to High(Macros) do Macros[I].Count:=0;
    Caption('')
  end;

  function Start: Boolean;
  var I: Integer;
  begin
    if not LoadBoard(Board,Level) then Exit(False);
    Head:=-1;
    Stones:=0;
    for I:=0 to High(Board) do
      if Board[I]=Stone then Inc(Stones)
      else if Board[I] in [HeadUp..HeadRight] then Head:=I;
    if Head<0 then Exit(False);
    ShowBoard(Panel,Tiles,Board);
    { The player hides the floor, including a target left by a push. }
    Board[Head]:=Empty;
    Steps:=0;
    Terminal.Gui(guiIndexedFrame,Width,Height,@Panel);
    Result:=True
  end;

  function MovePlayer(Dir: Integer): Boolean;
  var Next,Dest: Integer;
      Facing: TFish;
  begin
    if not Adjacent(Head,Dir) then Exit(False);
    Next:=Head+Dir;
    if Board[Next]=Wall then Exit(False);
    if Board[Next] in [Stone,Marked] then begin
      if not Adjacent(Next,Dir) then Exit(False);
      Dest:=Next+Dir;
      if not (Board[Dest] in [Empty,Target]) then Exit(False);
      if Board[Next]=Marked then begin
        Board[Next]:=Target;
        Inc(Stones)
      end else Board[Next]:=Empty;
      if Board[Dest]=Target then begin
        Board[Dest]:=Marked;
        Dec(Stones)
      end else Board[Dest]:=Stone;
      Draw(Panel,Tiles,Board[Dest],Dest)
    end;
    Draw(Panel,Tiles,Board[Head],Head);
    Head:=Next;
    case Dir of
      Up: Facing:=HeadUp;
      Down: Facing:=HeadDown;
      Left: Facing:=HeadLeft;
      else Facing:=HeadRight
    end;
    Draw(Panel,Tiles,Facing,Head);
    Inc(Steps);
    Number(Steps,5);
    StdIO.WriteString(#13);
    Terminal.Gui(guiIndexedFrame,Width,Height,@Panel);
    Result:=True
  end;

  function NextMove: Integer;
  var Ch: Integer;
      LabelText: array[0..8] of AnsiChar;
  begin
    if (Reading>=0) and (Reading<>Writing) and (Index<Macros[Reading].Count) then begin
      { A long macro still gives the user a chance to close the panel. }
      if ReadKey(0)<0 then begin Quit:=True; Exit(0) end;
      Result:=Macros[Reading].Moves[Index];
      Inc(Index);
      Exit
    end;
    Reading:=-1;
    Ch:=ReadKey(-1);
    case Ch of
      -1: Quit:=True;
      Ord('['): begin
        Ch:=ReadKey(-1);
        if Ch<0 then Quit:=True
        else if (Ch>=Ord('a')) and (Ch<=Ord('z')) then begin
          Writing:=Ch-Ord('a');
          Macros[Writing].Count:=0;
          LabelText:='MACRO:  ';
          LabelText[7]:=Chr(Ch);
          Caption(@LabelText)
        end
      end;
      Ord(']'): begin Writing:=-1; Caption('') end;
      Ord('+'),Ord('-'): begin
        Level:=23-Level;
        ClearMacros;
        Exit(0)
      end;
      Ord(' '): Exit(0);
      Ord('a')..Ord('z'): begin Reading:=Ch-Ord('a'); Index:=0 end
    end;
    Result:=Direction(Ch);
    if (Result=0) and not Quit then Result:=1+Columns
  end;

  function RecordScore: Boolean;
  var Scores: TRecords;
  begin
    ShowResult(Level,Steps);
    LoadBest(Best,@Scores,SizeOf(Scores));
    if (Scores[Level].Name[0]=#0) or (Steps<Scores[Level].Steps) then begin
      DefaultPlayer(Scores[Level].Name);
      Scores[Level].Steps:=Steps;
      Scores[Level].Date:=osKernel.ClockOp(clkTime,0,nil);
      SaveBest(Best,@Scores,SizeOf(Scores))
    end;
    Champion(Level,Scores[Level]);
    Result:=ReadKey(-1)>=0
  end;

begin
  OpenTiles(Panel,tilesCave);
  if not Pictures(Tiles) then Exit;
  Level:=FirstNumber(1);
  if Level<>22 then Level:=1;
  ClearMacros;
  Quit:=False;
  while Start do begin
    repeat
      Delta:=NextMove;
      if Quit then Exit;
      if Delta=0 then Break;
      if (Delta<>1+Columns) and MovePlayer(Delta) and (Writing>=0) then
        with Macros[Writing] do begin
          if Count=Length(Moves) then Writing:=-1
          else begin Moves[Count]:=Delta; Inc(Count) end
        end;
      if Stones=0 then begin
        if not RecordScore then Exit;
        Break
      end
    until False
  end
end;

begin
  Run
end.