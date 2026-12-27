unit UsrXonix;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmGui, Xonix, ExUserMath;

{ Xonix uses the embedded FPC remainder helper with a positive constant
  divisor. The ordinary RTL path depends on privileged exception state. }
function GameRemainder(Divisor,Dividend: LongInt): LongInt; public name 'fpc_mod_longint';
begin
  Result:=KronosDivide(Dividend,Divisor,kdRem)
end;

const
  Width = Cls*8;
  Height = Lns*4;
  {$I ../xonixsprites.inc}

type
  TPicture = array[0..Height*Width-1] of Cardinal;

procedure Draw(const Api: TArmApi; const Game: TGame; var Pixels: TPicture);
var
  L,C,X,Y: Integer;
  F: TFish;
  Title: array[0..95] of AnsiChar;
  N: Integer;

  procedure Text(P: PAnsiChar);
  begin
    while P^<>#0 do begin
      Title[N]:=P^;
      Inc(P); Inc(N)
    end
  end;

  procedure Number(Value: Cardinal);
  var Power: Cardinal;
  begin
    Power:=1000000000;
    while (Power>1) and (Power>Value) do Power:=Power div 10;
    repeat
      Title[N]:='0';
      while Value>=Power do begin
        Inc(Title[N]); Dec(Value,Power)
      end;
      Inc(N); Power:=Power div 10
    until Power=0
  end;

begin
  for L:=1 to Lns do
    for C:=1 to Cls do begin
      F:=Game.Screen[L*Dw+C];
      for Y:=0 to 3 do
        for X:=0 to 7 do
          if Pict[F][Y*8+X+1]='*' then
            Pixels[((Lns-L)*4+Y)*Width+(C-1)*8+X]:=$FFFFFFFF
          else
            Pixels[((Lns-L)*4+Y)*Width+(C-1)*8+X]:=$FF000000;
    end;
  Api.Gui(guiFrame,Width,Height,@Pixels);
  N:=0;
  Text('Xonix | ');
  case Game.Phase of
    header: Text('Press a key to start | Arrows: move | 5: stop | Esc: quit');
    playing: begin
      Text('Life '); Number(Game.Life);
      Text('   Full '); Number(Game.Full); Text(' / '); Number(Enough);
      Text('   Total '); Number(Game.Total); Text('   Level '); Number(Game.Level)
    end;
    nextRound: begin
      Text('Captured '); Number(Game.Full); Text(' | Press a key for next round')
    end;
    gameOver: begin
      Text('Game over | Total '); Number(Game.Total); Text(' | Press a key to restart')
    end
  end;
  Api.Gui(guiCaption,N,0,@Title)
end;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Game: TGame;
    Pixels: TPicture;
    Event: TGuiInput;
    Key: TKey;
    Deadline: QWord;
begin
  Api.Gui(guiGame,Width,Height,nil);
  Game.Init;
  Game.Advance(noKey,0);
  Draw(Api,Game,Pixels);
  Key:=noKey;
  Deadline:=0;
  while Api.Gui(guiPoll,3,0,@Event)>=0 do begin
    if Deadline=0 then Deadline:=Event.Time+15*TickMs;
    case Event.Key of
      27: Exit;
      0: ;
      128: Key:=keyUp;
      129: Key:=keyDown;
      130: Key:=keyRight;
      131: Key:=keyLeft;
      Ord('5'): Key:=stop;
      Ord('+'),Ord('='): Key:=plus;
      Ord('-'): Key:=minus;
      else Key:=other
    end;
    if (Event.Time>=Deadline) or ((Game.Phase<>playing) and (Key<>noKey)) then begin
      Game.Advance(Key,Event.Time);
      Key:=noKey;
      Draw(Api,Game,Pixels);
      if Game.Phase=playing then Deadline:=Event.Time+2*TickMs
      else Deadline:=Event.Time+15*TickMs
    end
  end
end;
end.
