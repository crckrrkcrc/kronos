program UsrTetris;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, StdIO, ExArmCopy, ExArmLegacy, BIO, UsrFileIO, tskArgs;

{ Pascal port of users/leo/game/tetris.m (Sem, 10-Dec-88, KRONOS).
  The game, games and misc/games copies use the same coordinates and records. }
{$I usrgamevideo.inc}
{$I usrlegacy.inc}

const
  Cols=10;
  Rows=24;
  LeftEdge=300;
  BestName='tetris.best';
type
  TPoint=record X,Y: Integer end;
  TShape=array[0..3] of TPoint;
  TLine=array[0..Cols-1] of Boolean;
  TEntry=record
    Name: array[0..15] of AnsiChar;
    Score: Integer
  end;
  TScores=array[0..9] of TEntry;

const
  { The source stores twice the pivot and tile coordinates. Rotation
    about a half-cell pivot uses floor division even for negative values. }
  Pieces: array[0..6] of TShape=(
    ((X:0;Y:0),(X:2;Y:0),(X:4;Y:0),(X:6;Y:0)),
    ((X:0;Y:0),(X:2;Y:0),(X:4;Y:0),(X:4;Y:2)),
    ((X:0;Y:0),(X:2;Y:0),(X:4;Y:0),(X:0;Y:2)),
    ((X:0;Y:0),(X:2;Y:0),(X:4;Y:0),(X:2;Y:2)),
    ((X:0;Y:0),(X:2;Y:0),(X:0;Y:2),(X:2;Y:2)),
    ((X:0;Y:0),(X:2;Y:0),(X:2;Y:2),(X:4;Y:2)),
    ((X:0;Y:2),(X:2;Y:2),(X:2;Y:0),(X:4;Y:0)));
  Centre: array[0..6] of TPoint=(
    (X:3;Y:1),(X:2;Y:0),(X:2;Y:0),(X:2;Y:0),(X:1;Y:1),(X:1;Y:1),(X:1;Y:1));

procedure Run;
var Panel: TPanel;
    Font: TBitmapFont;
    Best: TScores;
    Field: array[0..Rows-1] of TLine;
    Rng: TGenerator;
    X,Y,Kind,Angle,Score,Pending: Integer;
    Quit: Boolean;

  procedure Print(X,Y: Integer; const Text: ShortString);
  begin
    PutText(Panel,Font,X,Height-Y-12,2,Text)
  end;

  { Do not consume the next key during a multi-frame slide. }
  function Key(Delay: Integer): Integer;
  var Ch: Integer;
  begin
    Ch:=ReadKey(Delay);
    if Ch<0 then Quit:=True;
    if (Ch<>0) and (Pending=0) then Pending:=Ch;
    Result:=Pending;
    Pending:=0
  end;

  procedure Pause(Ms: Integer);
  var Ch: Integer;
  begin
    while (Ms>0) and not Quit do begin
      if Ms>100 then Ch:=ReadKey(100) else Ch:=ReadKey(Ms);
      if Ch<0 then Quit:=True
      else if (Ch<>0) and (Pending=0) then Pending:=Ch;
      Dec(Ms,100)
    end
  end;

  procedure Rect(X,Y,W,H,Colour: Integer);
  var I,J: Integer;
  begin
    for J:=Y to Y+H-1 do
      for I:=X to X+W-1 do Panel.Pixels[J,I]:=Colour
  end;

  function Location(I,A: Integer): TPoint;
  var DX,DY: Integer;
  begin
    DX:=Pieces[Kind,I].X-Centre[Kind].X;
    DY:=Pieces[Kind,I].Y-Centre[Kind].Y;
    case A of
      0: Result:=Pieces[Kind,I];
      1: begin Result.X:=-DY+Centre[Kind].X; Result.Y:=DX+Centre[Kind].Y end;
      2: begin Result.X:=-DX+Centre[Kind].X; Result.Y:=-DY+Centre[Kind].Y end;
      3: begin Result.X:=DY+Centre[Kind].X; Result.Y:=-DX+Centre[Kind].Y end
    end
  end;

  function Fits(Col,Row,A: Integer): Boolean;
  var I: Integer;
      P: TPoint;
  begin
    for I:=0 to 3 do begin
      P:=Location(I,A);
      Inc(P.X,2*Col); Inc(P.Y,2*Row);
      if (Cardinal(P.X)>=2*Cols) or (Cardinal(P.Y)>=2*Rows)
         or Field[P.Y div 2,P.X div 2] then Exit(False)
    end;
    Result:=True
  end;

  procedure Draw(DX,DY,Colour: Integer);
  var I: Integer;
      P: TPoint;
  begin
    for I:=0 to 3 do begin
      P:=Location(I,Angle);
      Rect(LeftEdge+(X+P.X div 2)*20+DX,(Y+P.Y div 2)*10+DY,20,10,Colour)
    end
  end;

  procedure Slide(StepX,StepY: Integer);
  var I: Integer;
  begin
    if not Fits(X+StepX,Y+StepY,Angle) then Exit;
    for I:=1 to 10 do begin
      Draw((I-1)*StepX*2,(I-1)*StepY,0);
      Draw(I*StepX*2,I*StepY,1);
      Display(Panel);
      Pause(20);
      if Quit then Exit
    end;
    Inc(X,StepX); Inc(Y,StepY)
  end;

  procedure Fall;
  var I,K,Dist: Integer;
      P: TPoint;
  begin
    repeat
      K:=Key(0);
      if Quit then Exit;
      case K of
        Ord('7'): Slide(-1,0);
        Ord('8'): if Fits(X,Y,(Angle+3) and 3) then begin
          Draw(0,0,0);
          Angle:=(Angle+3) and 3;
          Draw(0,0,1);
          Display(Panel)
        end;
        Ord('9'): Slide(1,0);
        Ord(' '): begin
          Dist:=0;
          while Fits(X,Y+Dist+1,Angle) do Inc(Dist);
          Draw(0,0,0);
          Inc(Y,Dist); Inc(Score,Dist);
          Draw(0,0,1);
          Display(Panel)
        end;
        Ord('p'): repeat K:=Key(-1) until Quit or (K=Ord('p'));
        else if Fits(X,Y+1,Angle) then Slide(0,1) else Break
      end
    until Quit;
    if Quit then Exit;
    for I:=0 to 3 do begin
      P:=Location(I,Angle);
      Field[Y+P.Y div 2,X+P.X div 2]:=True
    end
  end;

  procedure ClearLines;
  var I,J,N: Integer;
  begin
    for J:=0 to Rows-1 do begin
      N:=0;
      while (N<Cols) and Field[J,N] do Inc(N);
      if N<Cols then Continue;
      for I:=J downto 1 do Field[I]:=Field[I-1];
      for I:=0 to Cols-1 do Field[0,I]:=False;
      for I:=J*10+9 downto 10 do for N:=LeftEdge to LeftEdge+Cols*20-1 do Panel.Pixels[I,N]:=Panel.Pixels[I-10,N];
      Rect(LeftEdge,0,Cols*20,10,0);
      Inc(Score,10)
    end
  end;

  function NameLength(const Entry: TEntry): Integer;
  begin
    Result:=0;
    while (Result<15) and (Entry.Name[Result]<>#0) do Inc(Result)
  end;

  procedure Champion;
  var I,J,K: Integer;
      Name: ShortString;
      Entry: TEntry;
  begin
    Print(200,276,'Congratulations! You have best result.');
    Print(200,288,'Please, enter your name:');
    Name:='';
    repeat
      Display(Panel);
      K:=Key(-1);
      if Quit or (K=13) then Break;
      if (K in [Ord('A')..Ord('Z'),Ord('a')..Ord('z')]) then begin
        Inc(Name[0]); Name[Length(Name)]:=Chr(K);
        Print(450,288,Name)
      end
    until Length(Name)=15;
    Print(200,276,'                                      ');
    Print(200,288,'                                        ');
    if Quit or (Length(Name)=0) then Exit;
    I:=0;
    while (I<Length(Best)) and (Best[I].Score>=Score) do Inc(I);
    if I=Length(Best) then Exit;
    for J:=High(Best) downto I+1 do Best[J]:=Best[J-1];
    Entry:=Best[I];
    for J:=1 to Length(Name) do Entry.Name[J-1]:=Name[J];
    Entry.Name[Length(Name)]:=#0;
    Entry.Score:=Score;
    Best[I]:=Entry;
    CheckIO(Stream(lgUpdate,0,PAnsiChar(BestName)),BestName);
    WriteBlock(@Best,SizeOf(Best),BestName);
    CheckIO(Stream(lgClose),BestName)
  end;

  procedure Summary;
  var I,J: Integer;
      Text: ShortString;
  begin
    Print(20,0,'The best is:');
    for I:=0 to High(Best) do begin
      Text:='';
      for J:=0 to 14 do
        if J<15-NameLength(Best[I]) then Text[J+1]:=' '
        else Text[J+1]:=Best[I].Name[J-15+NameLength(Best[I])];
      Text[0]:=#16; Text[16]:=' ';
      Print(0,I*12+14,Text);
      Print(160,I*12+14,Decimal(Best[I].Score,4))
    end;
    for I:=0 to 7 do begin
      Print(300,280,'  Game OVER   ');
      Display(Panel);
      Pause(300);
      if Quit then Exit;
      Print(300,280,'              ');
      Display(Panel);
      Pause(200);
      if Quit then Exit
    end
  end;

  procedure Play;
  var I,J: Integer;
  begin
    ClearPanel(Panel);
    for I:=0 to High(Field) do
      for J:=0 to Cols-1 do Field[I,J]:=False;
    Rect(290,0,10,250,2);
    Rect(500,0,10,250,2);
    Rect(300,240,200,10,2);
    Print(600,20,'score');
    Score:=0;
    repeat
      Print(660,20,Decimal(Score,5));
      Angle:=0; X:=3; Y:=2; Kind:=Remainder(NextValue(Rng),7);
      if not Fits(X,Y,Angle) then Break;
      Draw(0,0,1);
      Display(Panel);
      Fall;
      if Quit then Exit;
      ClearLines
    until False;
    if Score>Best[High(Best)].Score then Champion;
    if not Quit then Summary
  end;

var K: Integer;
begin
  BeginVideo(Panel,Font,tilesTetris);
  ReadAt(BestName,0,@Best,SizeOf(Best));
  Seed(Rng);
  Quit:=False; Pending:=0;
  repeat
    Print(300,280,'Are you ready?');
    Display(Panel);
    repeat K:=Key(-1) until Quit or (K=Ord('y'));
    if Quit then Exit;
    Play
  until Quit
end;

begin
  Run
end.
