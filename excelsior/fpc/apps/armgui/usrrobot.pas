program UsrRobot;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, StdIO, tskArgs, ExArmCopy, ExArmLegacy, BIO, UsrFileIO;

{ Both robot.m and r2.m from users/leo/game use the same boards, rule
  editor and picture file. ROBOT_PAIR adds a second table and a helper. }
const
  TileWidth=32;
  TileHeight=16;
  Side=16;
  {$ifdef ROBOT_PAIR}
    Tables=2;
    TopLevel=29;
    BestFile='.r2.best';
  {$else}
    Tables=1;
    TopLevel=59;
    BestFile='.robot.best';
  {$endif}

{$I usrtiles.inc}
{$I usrfirstnumber.inc}

type
  TPiece=(Empty,Wall,Robot,Frog,Cursor,
          ArrowUp,ArrowLeft,ArrowRight,ArrowDown,
          WallUp,WallLeft,WallRight,WallDown,Star,Mark,Son);
  TPictures=array[TPiece] of TTile;
  TBoard=array[0..Side-1,0..Side-1] of TPiece;
  TRobot=record
    Row,Col,Dir: Integer
  end;
  TRules=array[0..Tables-1,0..63] of Byte;
  TBest=record
    Name: TPlayerName;
    Steps: LongInt;
    Rules: TRules
  end;
  TRecords=array[0..TopLevel] of TBest;

function Pictures(var Tiles: TPictures): Boolean;
var Source: TGameText;
    X,Y: Integer;
begin
  if not LoadText(Source,'.robot.pict') then begin
    StdIO.WriteString('Missing .robot.pict');
    Exit(False)
  end;
  for Y:=0 to TileHeight-1 do
    for X:=0 to TileWidth-1 do Tiles[Empty][Y,X]:=0;
  ReadTile(Source,Tiles[Wall]);
  ReadTile(Source,Tiles[Robot]);
  ReadTile(Source,Tiles[Frog]);
  ReadTile(Source,Tiles[Cursor]);
  ReadTile(Source,Tiles[ArrowRight]);
  Mirror(Tiles[ArrowLeft],Tiles[ArrowRight]);
  ReadTile(Source,Tiles[ArrowUp]);
  Flip(Tiles[ArrowDown],Tiles[ArrowUp]);
  ReadTile(Source,Tiles[WallRight]);
  Mirror(Tiles[WallLeft],Tiles[WallRight]);
  ReadTile(Source,Tiles[WallUp]);
  Flip(Tiles[WallDown],Tiles[WallUp]);
  ReadTile(Source,Tiles[Star]);
  {$ifdef ROBOT_PAIR}
    ReadTile(Source,Tiles[Mark]);
    ReadTile(Source,Tiles[Son]);
  {$endif}
  Result:=True
end;

function LoadBoard(Level: Integer; var Field: TBoard; out Start: TRobot;
                   out Frogs: Integer): Boolean;
const Files: array[1..3] of PAnsiChar=('.robot.1','.robot.2','.robot.3');
var Source: TGameText;
    Line: TGameLine;
    R,C: Integer;
    Item: TPiece;
begin
  if not LoadText(Source,Files[Level]) then begin
    StdIO.WriteString('Missing '); StdIO.WriteString(Files[Level]);
    Exit(False)
  end;
  for R:=0 to Side-1 do
    for C:=0 to Side-1 do Field[R,C]:=Empty;
  Frogs:=0;
  Start.Dir:=-1;
  for R:=0 to Side-1 do begin
    if not NextLine(Source,Line) or (Line[0]=#0) then Break;
    for C:=0 to Side-1 do begin
      case Line[C] of
        #0: Break;
        #$FB: Item:=Wall; { KOI8-R capital SHA }
        '@': Item:=Frog;
        'A': Item:=ArrowUp;
        '<': Item:=ArrowLeft;
        '>': Item:=ArrowRight;
        'V': Item:=ArrowDown;
        else Item:=Empty
      end;
      Field[R,C]:=Item;
      if Item=Frog then Inc(Frogs);
      if Item in [ArrowUp..ArrowDown] then begin
        Start.Row:=R; Start.Col:=C; Start.Dir:=Ord(Item)-Ord(ArrowUp)
      end
    end
  end;
  if Start.Dir<0 then StdIO.Fail('No starting arrow: ',Files[Level]);
  Result:=True
end;

procedure DrawBoard(var Panel: TPanel; const Tiles: TPictures; const Field: TBoard);
var R,C: Integer;
begin
  for R:=0 to Side-1 do
    for C:=0 to Side-1 do
      DrawTile(Panel,Tiles[Field[R,C]],C*TileWidth,R*TileHeight)
end;

{ Each rule is addressed by the four wall bits and the incoming direction.
  The editor groups the possible arrivals of each wall mask around a star. }
function RuleAt(R,C: Integer): Integer;
const Layout: PAnsiChar =
  '    7    '+
  '   315   '+
  '   264   '+
  ' 31 0 15 '+
  'd2b0 0b4f'+
  ' ca 0 ae '+
  '   264   '+
  '   cae   '+
  '    g    ';
var Ch: AnsiChar;
    Mask: Integer;
begin
  Ch:=Layout[R*9+C];
  if Ch=' ' then Exit(-1);
  if Ch<='7' then Mask:=Ord(Ch)-Ord('0') else Mask:=Ord(Ch)-Ord('a')+8;
  Result:=(Mask shl 2)+Ord(R>C)+2*Ord(R+C>8)
end;

procedure Overlay(var Panel: TPanel; const Tile: TTile; Row,Col: Integer);
var X,Y,Left,Top: Integer;
begin
  Left:=(Side+Col)*TileWidth;
  Top:=Row*TileHeight;
  for Y:=0 to TileHeight-1 do
    for X:=0 to TileWidth-1 do
      Panel.Pixels[Top+Y,Left+X]:=Panel.Pixels[Top+Y,Left+X] xor Tile[Y,X]
end;

procedure DrawRule(var Panel: TPanel; const Tiles: TPictures; Row,Col,Index,Code: Integer);
var Dir: Integer;
begin
  DrawTile(Panel,Tiles[Empty],(Side+Col)*TileWidth,Row*TileHeight);
  for Dir:=0 to 3 do
    if (Index and (4 shl Dir))<>0 then Overlay(Panel,Tiles[TPiece(Ord(WallUp)+Dir)],Row,Col);
  Overlay(Panel,Tiles[TPiece(Ord(ArrowUp)+(Code and 3))],Row,Col);
  {$ifdef ROBOT_PAIR}
    if (Code and 4)<>0 then Overlay(Panel,Tiles[Mark],Row,Col);
  {$endif}
end;

procedure DrawRules(var Panel: TPanel; const Tiles: TPictures; const Rules: TRules);
var Page,R,C,Index: Integer;
begin
  for Page:=0 to High(Rules) do begin
    for R:=0 to 8 do for C:=0 to 8 do begin
      Index:=RuleAt(R,C);
      if Index>=0 then DrawRule(Panel,Tiles,Page*9+R,C,Index,Rules[Page,Index])
    end;
    DrawTile(Panel,Tiles[Star],(Side+4)*TileWidth,(Page*9+4)*TileHeight)
  end
end;

function Edit(var Panel: TPanel; const Tiles: TPictures; var Rules: TRules): Integer;
var Row,Col,Page,Key,Index,Direction: Integer;
begin
  Row:=4; Col:=4; Page:=0;
  repeat
    Overlay(Panel,Tiles[Cursor],Row+9*Page,Col);
    Terminal.Gui(guiIndexedFrame,Width,Height,@Panel);
    Key:=ReadKey(-1);
    Overlay(Panel,Tiles[Cursor],Row+9*Page,Col);
    Index:=RuleAt(Row,Col);
    case Key of
      -1,27: Exit(-2);
      128: if Row>0 then Dec(Row);
      129: if Row<8 then Inc(Row);
      130: if Col<8 then Inc(Col);
      131: if Col>0 then Dec(Col);
      {$ifdef ROBOT_PAIR}
        132,133: Page:=1-Page;
        Ord('*'): if Index>=0 then begin
          Rules[Page,Index]:=Rules[Page,Index] xor 4;
          Overlay(Panel,Tiles[Mark],Row+9*Page,Col)
        end;
      {$endif}
      Ord('5'): if Index>=0 then begin
        Direction:=Rules[Page,Index] and 3;
        repeat
          Direction:=(Direction+1) and 3
        until (Index and (4 shl Direction))=0;
        Rules[Page,Index]:=(Rules[Page,Index] and 4) or Direction;
        DrawRule(Panel,Tiles,Page*9+Row,Col,Index,Rules[Page,Index])
      end;
      Ord('+'): Exit(1);
      Ord('-'): Exit(-1);
      Ord(' '): Exit(0)
    end
  until False
end;

function Blocked(const Field: TBoard; Row,Col: Integer): Boolean;
begin
  Result:=(Cardinal(Row)>=Side) or (Cardinal(Col)>=Side) or (Field[Row,Col]=Wall)
end;

function Advance(var Player: TRobot; const Field: TBoard): Boolean;
const DR: array[0..3] of Integer=(-1,0,0,1);
      DC: array[0..3] of Integer=(0,-1,1,0);
begin
  Inc(Player.Row,DR[Player.Dir]);
  Inc(Player.Col,DC[Player.Dir]);
  Result:=not Blocked(Field,Player.Row,Player.Col)
end;

function RunRules(var Panel: TPanel; const Tiles: TPictures; var Field: TBoard;
                  const Rules: TRules; const Start: TRobot; Frogs: Integer): Integer;
var Main: TRobot;
    {$ifdef ROBOT_PAIR}
    Helper: TRobot;
    {$endif}
    Steps,Key: Integer;

  procedure Put(Piece: TPiece; const P: TRobot);
  begin
    DrawTile(Panel,Tiles[Piece],P.Col*TileWidth,P.Row*TileHeight)
  end;

  procedure Eat(const P: TRobot);
  begin
    if Field[P.Row,P.Col]=Frog then begin
      Field[P.Row,P.Col]:=Empty;
      Dec(Frogs)
    end
  end;

  function Step(Page: Integer; var P: TRobot): Boolean;
  var Index,Code: Integer;
  begin
    Index:=P.Dir;
    if Blocked(Field,P.Row-1,P.Col) then Inc(Index,4);
    if Blocked(Field,P.Row,P.Col-1) then Inc(Index,8);
    if Blocked(Field,P.Row,P.Col+1) then Inc(Index,16);
    if Blocked(Field,P.Row+1,P.Col) then Inc(Index,32);
    Code:=Rules[Page,Index];
    {$ifdef ROBOT_PAIR}
      { A marked main rule starts the helper with the incoming direction.
        A marked helper rule turns it into a frog and ends its only run. }
      if (Code and 4)<>0 then begin
        if Page=1 then begin
          P.Dir:=-2;
          Field[P.Row,P.Col]:=Frog;
          Put(Frog,P);
          Inc(Frogs);
          Exit(True)
        end;
        if Helper.Dir=-1 then Helper:=P
      end;
      Put(Field[P.Row,P.Col],P);
    {$else}
      Put(Empty,P);
    {$endif}
    P.Dir:=Code and 3;
    if not Advance(P,Field) then Exit(False);
    if Page=0 then Put(Robot,P) else Put(Son,P);
    {$ifdef ROBOT_PAIR}
      Eat(P);
    {$endif}
    Result:=True
  end;

begin
  Main:=Start;
  {$ifdef ROBOT_PAIR} Helper.Dir:=-1; {$endif}
  if not Advance(Main,Field) then Exit(0);
  Put(Robot,Main);
  Steps:=1;
  repeat
    Terminal.Gui(guiIndexedFrame,Width,Height,@Panel);
    {$ifndef ROBOT_PAIR}
      Eat(Main);
      if (Field[Main.Row,Main.Col]=TPiece(Ord(ArrowUp)+Start.Dir)) and (Frogs=0) then
        Exit(Steps);
    {$endif}
    Key:=ReadKey(100);
    {$ifndef ROBOT_PAIR}
      { guiPoll permits at most 100 ms per call. }
      if Key=0 then Key:=ReadKey(100);
    {$endif}
    if Key<0 then Exit(-1);
    if Key<>0 then Exit(0);
    {$ifdef ROBOT_PAIR}
      if (Helper.Dir>=0) and not Step(1,Helper) then Exit(0);
    {$endif}
    if not Step(0,Main) then Exit(0);
    Inc(Steps);
    {$ifdef ROBOT_PAIR}
      if (Main.Row=Start.Row) and (Main.Col=Start.Col) and
         (Frogs=0) and (Helper.Dir<0) then Exit(Steps);
    {$endif}
  until False
end;

procedure RecordResult(Level,Steps: Integer; var Rules: TRules; out Quit: Boolean);
var Scores: TRecords;
    Saved: TBest;
    Better: Boolean;
    I,J: Integer;
begin
  Quit:=False;
  StdIO.WriteString('Level '); Number(Level,2);
  StdIO.WriteString(': Your result '); Number(Steps,4); StdIO.WriteString(' steps. ');
  LoadBest(BestFile,@Scores,SizeOf(Scores));
  Saved:=Scores[Level];
  {$ifdef ROBOT_PAIR}
    Better:=Steps<Saved.Steps;
  {$else}
    { The original Robot keeps the longest walk. R2 minimises the count. }
    Better:=Steps>Saved.Steps;
  {$endif}
  if (Saved.Name[0]=#0) or Better then begin
    DefaultPlayer(Scores[Level].Name);
    Scores[Level].Steps:=Steps;
    Scores[Level].Rules:=Rules;
    SaveBest(BestFile,@Scores,SizeOf(Scores));
    StdIO.WriteString(' - Champion!'#10)
  end else begin
    StdIO.WriteString(' Champion '); PrintPlayer(Saved.Name);
    StdIO.WriteString(', '); Number(Saved.Steps,4);
    StdIO.WriteString(' steps. Show program? [y/n]'#10);
    if YesNo('Show program? [y/n]',Quit) then begin
      { A record may have been imported from another disk. Reject invalid
        arrows and avoid indexing tile memory with unchecked rule bytes. }
      for I:=0 to High(Rules) do for J:=0 to 63 do
        if Saved.Rules[I,J]>=4*Tables then begin
          Caption('Invalid program');
          Exit
        end;
      Rules:=Saved.Rules
    end
  end
end;

procedure Play;
var Panel: TPanel;
    Tiles: TPictures;
    Field: TBoard;
    Rules: TRules;
    Start: TRobot;
    Level,Change,Frogs,Steps,I,J: Integer;
    Quit: Boolean;
begin
  OpenTiles(Panel,tilesRobot);
  if not Pictures(Tiles) then Exit;
  Level:=FirstNumber(1);
  if (Level<1) or (Level>3) then Level:=1;
  repeat
    ClearPanel(Panel);
    for I:=0 to High(Rules) do
      for J:=0 to 63 do Rules[I,J]:=3-(J and 3);
    repeat
      if not LoadBoard(Level,Field,Start,Frogs) then Exit;
      DrawBoard(Panel,Tiles,Field);
      DrawRules(Panel,Tiles,Rules);
      Change:=Edit(Panel,Tiles,Rules);
      if Change=-2 then Exit;
      if Change<>0 then Break;
      Steps:=RunRules(Panel,Tiles,Field,Rules,Start,Frogs);
      if Steps<0 then Exit;
      if Steps>0 then begin
        RecordResult(Level,Steps,Rules,Quit);
        if Quit then Exit
      end
    until False;
    Inc(Level,Change);
    if Level>3 then Level:=1 else if Level<1 then Level:=3
  until False
end;

begin
  Play
end.
