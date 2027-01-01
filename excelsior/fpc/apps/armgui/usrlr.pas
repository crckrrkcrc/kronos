program UsrLR;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, StdIO, tskArgs, UsrFileIO;

{ Pascal port of users/leo/game/lr.m (06-Feb-90, KRONOS). The level
  coordinates are column-major. One cell takes six horizontal steps
  and five vertical steps. }
{$I usrgamevideo.inc}

const
  Cols=26; Rows=16;
  CellW=24; CellH=11;
  X0=70; Y0=220;
  Air=0; Wall=1; Stone=2; Ladder=3; Pole=4; Hole=5; Door=6; Box=7; Pit=17;

type
  TDirection=(Idle,Up,Down,Left,Right,Fall,DigLeft,DigRight);
  TPlayer=record
    X,Y: Integer;
    Dir,Wanted: TDirection;
    Time: Integer;
    Digging,Spawning,Guard,Carrying: Boolean
  end;
  THole=record
    X,Y,Time: Integer
  end;
  TBoard=array[0..Cols-1,0..Rows-1] of Byte;
  TSpriteSet=record
    Width,Height,Reserved: Integer;
    Lines: array[0..128,0..CellH-1] of Cardinal
  end;
  TState=record
    Panel: TPanel;
    Font: TBitmapFont;
    Sprites: TSpriteSet;
    Board: TBoard;
    Hero: TPlayer;
    Enemies: array[0..5] of TPlayer;
    Holes: array[0..15] of THole;
    EnemyCount,HoleCount,Boxes,NextKey: Integer;
    First,Slow,Quit: Boolean;
    Random: TGenerator
  end;

function Col(X: Integer): Integer; inline;
begin
  Result:=Quotient(X,6)
end;

function Row(Y: Integer): Integer; inline;
begin
  Result:=Quotient(Y,5)
end;

function Tile(const S: TState; X,Y: Integer): Integer;
begin
  if (Cardinal(X)>=Cols) or (Cardinal(Y)>=Rows) then Exit(Stone);
  Result:=S.Board[X,Y]
end;

{ Archive sprites are 12 by 11, doubled horizontally when displayed.
  OR and BIC operate independently on both planes. }
procedure Blit(var S: TState; X,Y,Index,Plane: Integer; Paint: Boolean);
var I,J,T: Integer;
    Bits: Cardinal;
begin
  if (X<0) or (Y<0) or (X>Width-CellW) or (Y>Height-CellH) then Exit;
  for I:=0 to CellH-1 do begin
    Bits:=S.Sprites.Lines[Index,I];
    T:=Height-Y-CellH+I;
    for J:=X to X+CellW-1 do begin
      if Odd(Bits) then
        if Paint then S.Panel.Pixels[T,J]:=S.Panel.Pixels[T,J] or Plane
        else S.Panel.Pixels[T,J]:=S.Panel.Pixels[T,J] and not Plane;
      if Odd(J-X) then Bits:=Bits shr 1
    end
  end
end;

procedure Cell(var S: TState; X,Y: Integer; Paint: Boolean);
var A,B: Integer;
begin
  A:=X0+X*CellW; B:=Y0-Y*CellH;
  case Tile(S,X,Y) of
    Wall,Hole: Blit(S,A,B,12,2,Paint);
    Stone: Blit(S,A,B,13,2,Paint);
    Ladder: Blit(S,A,B,14,1,Paint);
    Pole: Blit(S,A,B,15,1,Paint);
    Box: begin Blit(S,A,B,28,1,Paint); Blit(S,A,B,29,2,Paint) end
  end
end;

procedure Position(const A: TPlayer; out X,Y: Integer);
begin
  X:=X0+Col(A.X)*CellW+Integer(Remainder(A.X,6))*4;
  Y:=Y0-Row(A.Y)*CellH-Integer(Remainder(A.Y,5))*2
end;

procedure Actor(var S: TState; const A: TPlayer; Paint: Boolean);
var X,Y,Base,Phase,I,J: Integer;

  procedure Restore(C,R: Integer);
  var T: Integer;
  begin
    T:=Tile(S,C,R);
    if (T=Box) or (A.Guard and (T in [Pole,Ladder])) then Cell(S,C,R,True)
  end;

begin
  if S.Slow and not Paint then begin
    Display(S.Panel);
    I:=ReadKey(40);
    if I<0 then S.Quit:=True else if (I<>0) and (S.NextKey=0) then S.NextKey:=I
  end;
  Position(A,X,Y);
  Phase:=Remainder(A.X,6);
  case A.Dir of
    Left,Right: begin
      if A.Dir=Left then begin Dec(X,(A.X and 1)*2); Base:=6 end
      else begin Inc(X,(A.X and 1)*2); Base:=0 end;
      if Tile(S,Col(A.X+3),Row(A.Y+3))=Pole then Inc(Base,16);
      Blit(S,X,Y,Base+Phase,2,Paint);
      if A.Guard then Blit(S,X,Y,Base+Phase+48,1,Paint)
    end;
    Up,Down,Fall: begin
      if A.Dir=Fall then Base:=37 else Base:=32+Integer(Remainder(A.Y,5));
      Blit(S,X,Y,Base,2,Paint);
      if A.Guard then Blit(S,X,Y,Base+48,1,Paint)
    end
  end;
  I:=Col(A.X); J:=Row(A.Y);
  Restore(I,J);
  if (Col(A.X+5)<>I) or (Row(A.Y+4)<>J) then Restore(Col(A.X+5),Row(A.Y+4))
end;

procedure Fire(var S: TState; Paint: Boolean);
var X,Y,Sign,Pic,K: Integer;
begin
  Position(S.Hero,X,Y);
  K:=S.Hero.Time;
  if S.Hero.Dir=DigRight then begin Sign:=1; Pic:=39 end
  else begin Sign:=-1; Pic:=43 end;
  Blit(S,X,Y,Ord(Sign<0)*16,2,Paint);
  Inc(X,Sign*CellW);
  if K<2 then begin
    Blit(S,X,Y,Pic+2*K,1,Paint);
    Blit(S,X,Y,Pic+2*K+1,2,Paint)
  end else if K<4 then Blit(S,X,Y,78+K-2,2,Paint);
  Blit(S,X,Y-CellH,96+K,1,Paint);
  Blit(S,X,Y-CellH,112+K,2,Paint)
end;

procedure SetPlayer(var S: TState; var A: TPlayer; D: TDirection; X,Y: Integer);
begin
  Actor(S,A,False);
  if Cardinal(Y)<Rows*5 then A.Y:=Y;
  if Cardinal(X)<Cols*6 then A.X:=X;
  A.Dir:=D;
  Actor(S,A,True)
end;

{ D is between 1 and 26. The freestanding user RTL has no variable
  division helper and the archive generator yields a 15-bit number. }
function ChoosePlace(V,D: Integer): Integer;
var I: Integer;
begin
  Result:=0;
  for I:=14 downto 0 do begin
    Result:=2*Result+((V shr I) and 1);
    if Result>=D then Dec(Result,D)
  end
end;

procedure Respawn(var S: TState; var A: TPlayer);
var Place: array[0..Cols-1] of Byte;
    I,J,N: Integer;
begin
  for J:=0 to Rows-1 do begin
    N:=0;
    for I:=0 to Cols-1 do
      if S.Board[I,J]=Air then begin Place[N]:=I; Inc(N) end;
    if N>0 then begin
      A.Y:=J*5; A.X:=Place[ChoosePlace(NextValue(S.Random),N)]*6;
      A.Spawning:=True; A.Time:=20;
      Exit
    end
  end;
  S.Quit:=True
end;

function Repair(var S: TState): Boolean;
const Pictures: array[0..2] of Integer=(12,60,61);
var I,J,X,Y: Integer;
begin
  I:=0;
  while I<S.HoleCount do begin
    X:=S.Holes[I].X; Y:=S.Holes[I].Y;
    if (S.Holes[I].Time<48) and (S.Holes[I].Time and 15=0) then
      Blit(S,X0+X*CellW,Y0-Y*CellH,Pictures[S.Holes[I].Time shr 4],2,True);
    if S.Holes[I].Time=0 then begin
      S.Board[X,Y]:=Wall; Cell(S,X,Y,True);
      if (Col(S.Hero.X+3)=X) and (Row(S.Hero.Y+3)=Y) then Exit(True);
      for J:=0 to S.EnemyCount-1 do
        if (Col(S.Enemies[J].X+3)=X) and (Row(S.Enemies[J].Y+3)=Y) then begin
          Actor(S,S.Enemies[J],False);
          Cell(S,X,Y,True);
          Respawn(S,S.Enemies[J])
        end;
      Dec(S.HoleCount);
      for J:=I to S.HoleCount-1 do S.Holes[J]:=S.Holes[J+1]
    end else begin
      Dec(S.Holes[I].Time);
      Inc(I)
    end
  end;
  Result:=False
end;

function FallingGuard(const S: TState; X,Y: Integer): Boolean;
var I: Integer;
begin
  for I:=0 to S.EnemyCount-1 do
    if (S.Enemies[I].Dir=Fall) and (Col(S.Enemies[I].X+3)=X) and (Row(S.Enemies[I].Y+3)=Y) then Exit(True);
  Result:=False
end;

{ A fall can end at a pole or ladder even when there is no floor.
  The original fall test treats pits differently from ordinary movement. }
function Direction(const S: TState; D: TDirection; X,Y: Integer;
                   Falling: Boolean=False; Human: Boolean=False): TDirection;
var F,B,N,Side: Integer;
    Loose: Boolean;
begin
  F:=Tile(S,X,Y);
  if FallingGuard(S,X,Y+1) then B:=Stone else B:=Tile(S,X,Y+1);
  Loose:=F in [Air,Box,Door];
  if Falling then
    Loose:=Loose or (F=Hole) or (Human and (F=Pit)) or
      ((D=Down) and (F<>Ladder)) or ((D in [Left,Right]) and not (F in [Pole,Ladder]))
  else Loose:=Loose or (F=Pit) or ((F=Pole) and (D=Down));
  if Loose and not (B in [Stone,Wall,Ladder]) then Exit(Fall);
  case D of
    Left,Right: begin
      if Falling then Exit(D);
      if D=Left then N:=Tile(S,X-1,Y) else N:=Tile(S,X+1,Y);
      if not (N in [Stone,Wall,Hole]) then Exit(D)
    end;
    Down: if not (B in [Stone,Wall]) then Exit(Down);
    Up: if (F=Ladder) and (Falling or not (Tile(S,X,Y-1) in [Stone,Wall,Hole])) then Exit(Up);
    DigLeft,DigRight: begin
      if D=DigLeft then Side:=X-1 else Side:=X+1;
      if (Tile(S,Side,Y) in [Air,Door,Pit]) and (Tile(S,Side,Y+1)=Wall) and
         (S.HoleCount<Length(S.Holes)) then Exit(D)
    end;
    else Exit(D)
  end;
  Result:=Idle
end;

procedure Animate(var S: TState; var A: TPlayer);
var X,Y,K: Integer;
begin
  if A.Digging then begin
    Fire(S,False);
    if A.Time<5 then begin
      Inc(A.Time); Fire(S,True)
    end else begin
      X:=Col(A.X); Y:=Row(A.Y)+1;
      if A.Dir=DigLeft then Dec(X) else Inc(X);
      if (S.HoleCount<Length(S.Holes)) and (Tile(S,X,Y)=Wall) then begin
        S.Holes[S.HoleCount].X:=X;
        S.Holes[S.HoleCount].Y:=Y;
        S.Holes[S.HoleCount].Time:=100;
        Inc(S.HoleCount);
        Cell(S,X,Y,False);
        S.Board[X,Y]:=Pit
      end;
      if A.Dir=DigLeft then SetPlayer(S,A,Left,A.X,A.Y)
      else SetPlayer(S,A,Right,A.X,A.Y);
      A.Digging:=False
    end
  end else if A.Spawning then begin
    if (A.Time<12) and (A.Time and 3=0) then begin
      if A.Time=8 then K:=62 else K:=63;
      Blit(S,X0+Col(A.X)*CellW,Y0-Row(A.Y)*CellH,K,2,A.Time>0);
      if A.Time=0 then begin
        A.Dir:=Fall;
        A.Wanted:=Idle;
        Actor(S,A,True);
        A.Spawning:=False
      end
    end;
    Dec(A.Time)
  end
end;

procedure Advance(var S: TState; var A: TPlayer);
var D: TDirection;
    X,Y: Integer;
    Centre,Near: Boolean;

  procedure StartDig;
  begin
    A.Time:=0;
    SetPlayer(S,A,D,A.X,A.Y);
    A.Digging:=True;
    A.Wanted:=Idle
  end;

begin
  if A.Digging or A.Spawning then begin Animate(S,A); Exit end;
  X:=Col(A.X+3); Y:=Row(A.Y+3);
  Centre:=(Remainder(A.X,6)=0) and (Remainder(A.Y,5)=0);
  Near:=(Remainder(A.X,6) in [0,1,5]) and (Remainder(A.Y,5) in [0,1,4]);
  if A.Dir<>Fall then begin
    if A.Wanted=Idle then Exit;
    if A.Dir<>A.Wanted then begin
      if (A.Dir in [Left,Right,Up,Down]) and (A.Wanted in [Left,Right,Up,Down]) and
         ((A.Dir in [Left,Right])=(A.Wanted in [Left,Right])) then begin
        SetPlayer(S,A,A.Wanted,A.X,A.Y);
        Exit
      end;
      if Near then begin
        D:=Direction(S,A.Wanted,X,Y);
        if D=Fall then begin SetPlayer(S,A,Fall,X*6,Y*5); Exit end;
        if D in [DigLeft,DigRight] then begin
          if Centre then begin StartDig; Exit end
        end else if D=A.Wanted then SetPlayer(S,A,D,X*6,Y*5)
        else begin A.Wanted:=Idle; Exit end
      end
    end
  end else if Remainder(A.Y,5)=0 then begin
    D:=Direction(S,A.Wanted,Col(A.X),Row(A.Y),True,False);
    if D=Idle then begin A.Wanted:=Idle; Exit end;
    if D<>Fall then begin
      if D in [DigLeft,DigRight] then StartDig else SetPlayer(S,A,D,A.X,A.Y);
      Exit
    end
  end;
  if Near then begin
    if (A.Dir=Fall) and (Remainder(A.Y,5)=0) then begin
      D:=Direction(S,A.Wanted,X,Y,True,False);
      if D=Idle then Exit;
      if D<>Fall then begin SetPlayer(S,A,D,X*6,Y*5); Exit end
    end else begin
      D:=Direction(S,A.Dir,X,Y);
      if D<>A.Dir then begin
        if D=Fall then SetPlayer(S,A,Fall,X*6,Y*5)
        else if (D=Idle) and Centre then begin A.Wanted:=Idle; Exit end
      end
    end
  end;
  case A.Dir of
    Left: SetPlayer(S,A,A.Dir,A.X-1,A.Y);
    Right: SetPlayer(S,A,A.Dir,A.X+1,A.Y);
    Up: SetPlayer(S,A,A.Dir,A.X,A.Y-1);
    Down,Fall: SetPlayer(S,A,A.Dir,A.X,A.Y+1)
  end
end;

procedure Chase(var S: TState; var G: TPlayer; Index: Integer);
var X,Y,DX,DY,Count,I: Integer;
    Can: array[Up..Right] of Boolean;
    D: TDirection;

  function Closer(M: TDirection): Boolean;
  begin
    case M of
      Up: Result:=DY<0;
      Down: Result:=DY>0;
      Left: Result:=DX<0;
      Right: Result:=DX>0;
      else Result:=False
    end
  end;

  function Turn(M: TDirection): TDirection;
  begin
    if not Closer(M) then
      case M of
        Up,Down: begin
          if Can[Left] and Closer(Left) then Exit(Left);
          if Can[Right] and Closer(Right) then Exit(Right)
        end;
        Left,Right: begin
          if Can[Up] and Closer(Up) then Exit(Up);
          if Can[Down] and Closer(Down) then Exit(Down)
        end
      end;
    Result:=M
  end;

  function Choose(M: TDirection): TDirection;
  const Order: array[0..3] of TDirection=(Down,Up,Right,Left);
  var J: Integer;
  begin
    Result:=Turn(M);
    if Result<>M then Exit;
    for J:=0 to 3 do
      if Can[Order[J]] and Closer(Order[J]) then Exit(Order[J]);
    for J:=1 to 16 do begin
      Result:=Order[(NextValue(S.Random)+Index) and 3];
      if Can[Result] then Exit
    end;
    Result:=Idle
  end;

begin
  X:=Col(G.X+3); Y:=Row(G.Y+3);
  DX:=Col(S.Hero.X+3)-X; DY:=Row(S.Hero.Y+3)-Y;
  Count:=0;
  for D:=Up to Right do begin
    Can[D]:=Direction(S,D,X,Y)<>Idle;
    if Can[D] then Inc(Count)
  end;
  if (Tile(S,X,Y)=Box) and not G.Carrying then begin
    Cell(S,X,Y,False);
    S.Board[X,Y]:=Air;
    G.Carrying:=True
  end;
  if (Tile(S,X,Y)=Pit) and not (G.Dir in [Left,Right]) then begin
    G.Wanted:=Idle;
    if G.Time=0 then begin
      G.Time:=50;
      if G.Carrying and (Y>0) then begin
        G.Carrying:=False;
        S.Board[X,Y-1]:=Box;
        Cell(S,X,Y-1,True)
      end
    end else if G.Time=1 then begin
      if Tile(S,X,Y-1) in [Air,Door,Box] then begin
        G.Wanted:=Choose(Up); G.Time:=0;
        if G.Wanted=Left then I:=X-1 else I:=X+1;
        SetPlayer(S,G,G.Wanted,I*6,(Y-1)*5)
      end else G.Time:=5
    end else Dec(G.Time)
  end else if Count=0 then G.Wanted:=Idle
  else if (G.Wanted=Idle) or (Direction(S,G.Dir,X,Y)=Idle) then G.Wanted:=Choose(G.Dir)
  else if (Count=2) and (DY=0) and not Closer(G.Dir) and
      (Odd(NextValue(S.Random))=Odd(Index)) then G.Wanted:=Choose(G.Dir)
  else if Count>2 then G.Wanted:=Turn(G.Dir)
  else G.Wanted:=G.Dir;
  if G.Wanted=Fall then begin G.Time:=0; G.Wanted:=Idle end
end;

function MoveGuards(var S: TState): Boolean;
var I,DX,X,Y: Integer;
    A: TPlayer;
begin
  for I:=0 to S.EnemyCount-1 do begin
    Advance(S,S.Enemies[I]);
    DX:=S.Hero.X-S.Enemies[I].X;
    if Abs(DX)+Abs(S.Hero.Y-S.Enemies[I].Y)<5 then Exit(True);
    if S.Hero.Digging and (S.Hero.Y=S.Enemies[I].Y) and (Abs(DX)<9)
        and ((DX>0)=(S.Hero.Dir=DigLeft)) then begin
      A:=S.Hero;
      Fire(S,False);
      X:=Col(A.X); Y:=Row(A.Y);
      if A.Dir=DigLeft then Dec(X) else Inc(X);
      if (Cardinal(X)<Cols) and (Y<Rows-1) then begin
        S.Board[X,Y+1]:=Wall; Cell(S,X,Y+1,True)
      end;
      S.Hero.Digging:=False;
      if (A.Wanted<>A.Dir) and (Direction(S,A.Wanted,Col(A.X),Y)<>Idle)
      then S.Hero.Dir:=A.Wanted
      else begin S.Hero.Dir:=Left; S.Hero.Wanted:=Idle end;
      Actor(S,S.Hero,True)
    end
  end;
  Result:=False
end;

function Collect(var S: TState): Boolean;
var X,Y: Integer;
begin
  X:=Col(S.Hero.X); Y:=Row(S.Hero.Y);
  if (Remainder(S.Hero.X,6)=0) and (Remainder(S.Hero.Y,5)=0) and (Tile(S,X,Y)=Box) then begin
    Cell(S,X,Y,False);
    S.Board[X,Y]:=Air;
    Dec(S.Boxes)
  end;
  if (S.Boxes=0) and S.First then begin
    S.First:=False;
    for X:=0 to Cols-1 do for Y:=0 to Rows-1 do
      if S.Board[X,Y]=Door then begin S.Board[X,Y]:=Ladder; Cell(S,X,Y,True) end
  end;
  Result:=S.Hero.Y+S.Boxes=0
end;

procedure LoadLevel(var S: TState; Level: Integer);
const
  Heading: ShortString=#245' '#242' '#239' '#247' '#229' '#238' '#248;
var Data: array[0..511] of Byte;
    I,J: Integer;
    Text: ShortString;

  procedure Spawn(var A: TPlayer; Offset: Integer; Guard: Boolean);
  begin
    if (Data[Offset]>=Cols) or (Data[Offset+1]>=Rows) then StdIO.Fail('bad lr.dat position');
    A.X:=Data[Offset]*6;
    A.Y:=Data[Offset+1]*5;
    A.Wanted:=Idle;
    A.Guard:=Guard;
    if Guard then A.Dir:=Left else A.Dir:=Right;
    A.Spawning:=False; A.Digging:=False; A.Carrying:=False; A.Time:=0
  end;

  procedure Frame(Offset: Integer);
  var L,R,T,B,K: Integer;
  begin
    L:=X0-Offset; R:=X0+Cols*CellW+Offset-1;
    T:=Height-1-Y0-CellH-Offset;
    B:=Height-1-Y0+(Rows-1)*CellH+Offset;
    for K:=L to R do begin S.Panel.Pixels[T,K]:=2; S.Panel.Pixels[B,K]:=2 end;
    for K:=T to B do begin S.Panel.Pixels[K,L]:=2; S.Panel.Pixels[K,R]:=2 end
  end;

begin
  ReadAt('lr.dat',Level*SizeOf(Data),@Data,SizeOf(Data));
  for I:=0 to Cols-1 do for J:=0 to Rows-1 do begin
    S.Board[I,J]:=Data[I*Rows+J];
    if S.Board[I,J]>Box then S.Board[I,J]:=Air
  end;
  S.Boxes:=Data[417];
  S.EnemyCount:=Data[419];
  if S.EnemyCount>Length(S.Enemies) then StdIO.Fail('bad lr.dat player count');
  Spawn(S.Hero,420,False);
  for I:=0 to S.EnemyCount-1 do Spawn(S.Enemies[I],422+I*2,True);
  S.First:=True;
  S.HoleCount:=0;
  ClearPanel(S.Panel);
  PutText(S.Panel,S.Font,322,241,2,Heading);
  Text:=Decimal(Level+1,0);
  PutText(S.Panel,S.Font,482,241,3,Text);
  Frame(1); Frame(4);
  for I:=0 to Cols-1 do for J:=0 to Rows-1 do Cell(S,I,J,True);
  Actor(S,S.Hero,True);
  for I:=0 to S.EnemyCount-1 do Actor(S,S.Enemies[I],True);
  Display(S.Panel)
end;

procedure Play(var S: TState; var Level: Integer);
var K,I,Tick: Integer;
    Visible: Boolean;
begin
  K:=0;
  Visible:=True;
  repeat
    K:=ReadKey(70);
    if K<0 then begin S.Quit:=True; Exit end;
    if K=0 then begin
      K:=ReadKey(70);
      Visible:=not Visible;
      Actor(S,S.Hero,Visible);
      Display(S.Panel)
    end
  until K<>0;
  if not Visible then Actor(S,S.Hero,True);
  Tick:=0;
  repeat
    if K<0 then begin S.Quit:=True; Exit end;
    case K of
      Ord('8'),128: S.Hero.Wanted:=Up;
      Ord('2'),129: S.Hero.Wanted:=Down;
      Ord('4'),131: S.Hero.Wanted:=Left;
      Ord('6'),130: S.Hero.Wanted:=Right;
      Ord('7'),2,137,135,134: S.Hero.Wanted:=DigLeft;
      Ord('9'),136,132,133: S.Hero.Wanted:=DigRight;
      Ord('+'): begin Level:=Remainder(Level+1,150); Exit end;
      Ord('-'): begin Level:=Remainder(Level+149,150); Exit end;
      27: Exit;
      Ord('r'),Ord('R'): begin
        for I:=0 to Cols-1 do begin
          Cell(S,I,0,True)
        end
      end;
      else if K<>0 then S.Hero.Wanted:=Idle
    end;
    Advance(S,S.Hero);
    if Collect(S) then begin Inc(Level); Exit end;
    if not Odd(Tick) then
      for I:=0 to S.EnemyCount-1 do Chase(S,S.Enemies[I],I)
    else if MoveGuards(S) or Repair(S) then Exit;
    Inc(Tick);
    Display(S.Panel);
    if S.NextKey<>0 then begin K:=S.NextKey; S.NextKey:=0 end
    else K:=ReadKey(30)
  until S.Quit
end;

procedure Run;
var S: TState;
    I,K,Level: Integer;
begin
  BeginVideo(S.Panel,S.Font,tilesLR);
  ReadAt('lr.bmf',0,@S.Sprites,SizeOf(S.Sprites));
  if (S.Sprites.Width<>12) or (S.Sprites.Height<>11) then StdIO.Fail('bad lr.bmf');
  S.NextKey:=0; S.Quit:=False; S.Slow:=tskArgs.HasFlag('+','s');
  if tskArgs.ArgumentNumber('level',Level) then begin
    if Level<=0 then Level:=1;
    Dec(Level)
  end else Level:=0;
  Seed(S.Random);
  for I:=0 to 128 do NextValue(S.Random);
  repeat
    Level:=Remainder(Level,150);
    LoadLevel(S,Level);
    Play(S,Level);
    repeat
      if S.Quit then Exit;
      K:=ReadKey(80);
      if K<=0 then Break;
      if K=Ord('+') then Level:=Remainder(Level+1,150)
      else if K=Ord('-') then Level:=Remainder(Level+149,150)
      else Break
    until False;
    if K<0 then Exit
  until False
end;

begin
  Run
end.
