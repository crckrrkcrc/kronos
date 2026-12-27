unit Xonix;
{ Dima, 10-Apr-88 (c) KRONOS. Typed port of src/users/leo/game/xonix.m. }
{$mode objfpc}{$H+}{$B-}
interface

const
  Lns = 70;
  Cls = 100;
  Dw = Cls+2;
  Up = -Dw;
  Le = -1;
  Ri = 1;
  MaxOnx = 10;
  MaxDog = 3;
  Enough = Lns*Cls*3 div 4;
  DogTime = 60000;
  TickMs = 20;  { osKernel.frequency = 50 Hz }

type
  TFish = (inv, emp, ful, tra, wav, man, xon, dog, xxx, ooo, nnn, iii);
  TField = array[0..(Lns+2)*Dw-1] of TFish;
  TInfo = record
    Pos, MovH, MovV: Integer;
  end;
  TMove = (ok, killed, returned);
  TPhase = (header, playing, nextRound, gameOver);
  TKey = (noKey, keyUp, keyDown, keyLeft, keyRight, stop, plus, minus, other);
  TGame = object
    Field, Screen: TField;
    Me: TInfo;
    Xonx: array[0..MaxOnx-1] of TInfo;
    Dogs: array[0..MaxDog-1] of TInfo;
    Letters: array[0..4] of TInfo;
    Xonum, Donum, Life, Level, Total, Full: Integer;
    Phase: TPhase;
    DogAt: QWord;
    procedure Init;
    procedure Advance(Key: TKey; NowMs: QWord);
    procedure Territory;
  private
    A, B: Integer;
    function NextRandom: Integer;
    procedure Dir(var I: TInfo);
    procedure IniField;
    procedure IniMan;
    procedure StartRound(NowMs: QWord);
    procedure MoveLetters;
    procedure ReadMove(Key: TKey);
    function Next(const I: TInfo): TFish;
    procedure Bounce(var I: TInfo);
    procedure Step(var I: TInfo; F, Trace: TFish);
    function MoveXon(var I: TInfo): TMove;
    function MoveDog(var I: TInfo): TMove;
    function MoveMe: TMove;
    procedure TraceOff;
  end;

implementation

{ Random.m keeps two 15-bit values. Keep them local to each game. }
function TGame.NextRandom: Integer;
begin
  Result := ((A+B) mod 32768)*2;
  if Result>32767 then Dec(Result,32767);
  A := B;
  B := Result;
end;

procedure TGame.Dir(var I: TInfo);
begin
  I.MovH := Le+2*Ri*Integer(Ord(Odd(NextRandom)));
  I.MovV := Up+2*Dw*Integer(Ord(Odd(NextRandom)));
end;

procedure TGame.IniField;
var L, C, P: Integer;
begin
  for L := 0 to Lns+1 do
    for C := 0 to Cls+1 do begin
      P := L*Dw+C;
      if (L=0) or (C=0) or (L>Lns) or (C>Cls) then Field[P] := inv
      else if (L<=2) or (C<=2) or (L>=Lns-1) or (C>=Cls-1) then Field[P] := ful
      else Field[P] := emp;
    end;
  Screen := Field;
end;

procedure TGame.IniMan;
begin
  Me.Pos := Dw+Ri;
  Me.MovV := 0;
  Me.MovH := 0;
  Screen[Me.Pos] := man;
end;

procedure TGame.Init;
var I: Integer;
begin
  A := 30000;
  B := 17000;
  Life := 4;
  Xonum := 3;
  Donum := 0;
  Level := 5;
  Total := 0;
  Full := 0;
  Phase := header;
  IniField;
  for I := 0 to High(Letters) do begin
    Letters[I].Pos := Dw*(7-I)+Ri*(3+I);
    Letters[I].MovV := Dw;
    Letters[I].MovH := Ri;
  end;
end;

procedure TGame.StartRound(NowMs: QWord);
var I: Integer;
begin
  IniField;
  IniMan;
  for I := 0 to Xonum-1 do begin
    repeat
      Xonx[I].Pos := NextRandom mod Length(Field);
    until Field[Xonx[I].Pos]=emp;
    Dir(Xonx[I]);
    Screen[Xonx[I].Pos] := xon;
  end;
  Full := 0;
  Donum := 0;
  DogAt := NowMs+DogTime;
  Phase := playing;
end;

function TGame.Next(const I: TInfo): TFish;
begin
  Result := Field[I.Pos+I.MovH+I.MovV];
end;

procedure TGame.Bounce(var I: TInfo);
var F1, F2: Boolean;
begin
  F1 := Field[I.Pos+I.MovH]=ful;
  F2 := Field[I.Pos+I.MovV]=ful;
  if F1 or not F2 then I.MovH := -I.MovH;
  if F2 or not F1 then I.MovV := -I.MovV;
end;

procedure TGame.MoveLetters;
{$push}{$J-}
const Fishes: array[0..4] of TFish = (xxx,ooo,nnn,iii,xxx);
{$pop}
var I: Integer;
begin
  for I := 0 to High(Letters) do begin
    while Next(Letters[I])<>emp do Bounce(Letters[I]);
    with Letters[I] do Inc(Pos,MovH+MovV);
    Screen[Letters[I].Pos] := Fishes[I];
  end;
end;

procedure TGame.Step(var I: TInfo; F, Trace: TFish);
begin
  Screen[I.Pos] := Trace;
  Inc(I.Pos,I.MovH+I.MovV);
  Screen[I.Pos] := F;
end;

function TGame.MoveXon(var I: TInfo): TMove;
begin
  case Next(I) of
    emp: Step(I,xon,emp);
    tra: Exit(killed);
    ful: Bounce(I);
  end;
  Result := ok;
end;

function TGame.MoveDog(var I: TInfo): TMove;
var F1, F2: Boolean;
begin
  { A diagonal step can always be retraced on the next turn. }
  while Next(I)<>ful do begin
    F1 := Field[I.Pos+I.MovH-I.MovV]=ful;
    F2 := Field[I.Pos+I.MovV-I.MovH]=ful;
    if F2 or not F1 then I.MovH := -I.MovH;
    if F1 or not F2 then I.MovV := -I.MovV;
  end;
  Step(I,dog,ful);
  if I.Pos=Me.Pos then Result := killed else Result := ok;
end;

procedure TGame.ReadMove(Key: TKey);
begin
  { videoGames uses a bottom-left origin. }
  case Key of
    keyUp:    begin Me.MovV := Dw; Me.MovH := 0 end;
    keyDown:  begin Me.MovV := Up; Me.MovH := 0 end;
    keyLeft:  begin Me.MovV := 0; Me.MovH := Le end;
    keyRight: begin Me.MovV := 0; Me.MovH := Ri end;
    stop:     begin Me.MovV := 0; Me.MovH := 0 end;
    plus: if Level<9 then Inc(Level);
    minus: if Level>0 then Dec(Level);
  end;
end;

function TGame.MoveMe: TMove;
var F1, F2: TFish;
begin
  Result := ok;
  if Me.MovV=Me.MovH then Exit;
  F1 := Field[Me.Pos];
  F2 := Next(Me);
  case F2 of
    inv: ReadMove(stop);
    tra: Exit(killed);
    emp: begin
      Step(Me,tra,F1);
      Field[Me.Pos] := tra;
    end;
    ful: begin
      Step(Me,man,F1);
      if F1=tra then begin
        ReadMove(stop);
        Result := returned;
      end;
    end;
  end;
end;

procedure TGame.Territory;
var
  W: array[0..Lns*Cls-1] of Integer;
  Count, X, P: Integer;

  procedure Visit(N: Integer);
  begin
    if Field[N]<>emp then Exit;
    Field[N] := wav;
    W[Count] := N;
    Inc(Count);
  end;

begin
  { Mark all open cells reachable from any xon before painting. }
  Count := 0;
  for X := 0 to Xonum-1 do Visit(Xonx[X].Pos);
  while Count>0 do begin
    Dec(Count);
    P := W[Count];
    Visit(P+Up);
    Visit(P+Dw);
    Visit(P+Le);
    Visit(P+Ri);
  end;
  for P := 0 to High(Field) do
    case Field[P] of
      wav: Field[P] := emp;
      emp,tra: begin
        Field[P] := ful;
        Screen[P] := ful;
        Inc(Full);
      end;
    end;
end;

procedure TGame.TraceOff;
var P: Integer;
begin
  for P := 0 to High(Field) do
    if Field[P]=tra then begin
      Field[P] := emp;
      Screen[P] := emp;
    end;
  IniMan;
end;

procedure TGame.Advance(Key: TKey; NowMs: QWord);
var I: Integer; LifeOut: Boolean;
begin
  case Phase of
    header: begin
      if Key=noKey then begin MoveLetters; Exit end;
      StartRound(NowMs);
    end;
    nextRound: begin
      if Key=noKey then Exit;
      Inc(Total,Full);
      Inc(Life);
      if Xonum<MaxOnx then Inc(Xonum);
      StartRound(NowMs);
      Exit;
    end;
    gameOver: begin
      if Key<>noKey then Init;
      Exit;
    end;
  end;
  LifeOut := False;
  for I := 0 to Xonum-1 do
    if MoveXon(Xonx[I])=killed then begin
      LifeOut := True;
      TraceOff;
    end;
  for I := 0 to Donum-1 do
    if MoveDog(Dogs[I])=killed then LifeOut := True;
  if not LifeOut and (NowMs>=DogAt) then begin
    if Donum=MaxDog then LifeOut := True
    else begin
      Dogs[Donum].Pos := Dw+Cls div 2;
      Dir(Dogs[Donum]);
      Screen[Dogs[Donum].Pos] := dog;
      Inc(Donum);
      DogAt := NowMs+DogTime;
    end;
  end;
  if not LifeOut then begin
    ReadMove(Key);
    case MoveMe of
      returned: Territory;
      killed: begin LifeOut := True; TraceOff end;
    end;
  end;
  if LifeOut then begin
    Dec(Life);
    for I := 0 to Donum-1 do Screen[Dogs[I].Pos] := ful;
    Donum := 0;
    if Life=0 then begin
      Inc(Total,Full);
      Phase := gameOver;
      Exit;
    end;
  end;
  if Full>=Enough then Phase := nextRound;
end;
end.
