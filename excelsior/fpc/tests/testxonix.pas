program TestXonix;
{$mode objfpc}{$H+}{$C+}
uses Xonix;

var G: TGame; I,P: Integer;

procedure Start;
begin
  G.Init;
  for I := 1 to 400 do G.Advance(noKey,0);
  Assert(G.Phase=header);
  G.Advance(other,0);
  Assert((G.Life=4) and (G.Level=5) and (G.Xonum=3));
  Assert((G.Me.Pos=Dw+1) and (G.Screen[G.Me.Pos]=man));
  Assert((G.Field[0]=inv) and (G.Field[2*Dw+2]=ful) and (G.Field[3*Dw+3]=emp));
end;

begin
  Start;
  G.Xonum := 0;
  G.Advance(keyLeft,40);
  Assert((G.Me.Pos=Dw+1) and (G.Me.MovH=0));
  G.Advance(keyRight,80);
  G.Advance(noKey,120);
  G.Advance(keyUp,160);
  G.Advance(noKey,200);
  G.Advance(noKey,240);
  Assert((G.Me.Pos=4*Dw+3) and (G.Field[G.Me.Pos]=tra));
  G.Advance(keyDown,280);
  Assert((G.Life=3) and (G.Me.Pos=Dw+1) and (G.Field[3*Dw+3]=emp));

  { Two occupied regions separated by a vertical cut. }
  Start;
  G.Xonum := 2;
  G.Xonx[0].Pos := 20*Dw+10;
  G.Xonx[1].Pos := 20*Dw+80;
  for I := 3 to Lns-2 do G.Field[I*Dw+50] := tra;
  G.Territory;
  Assert(G.Full=Lns-4);
  G.Xonum := 1;
  G.Territory;
  Assert(G.Full=(Lns-4)*(Cls-2-50+1));
  Assert((G.Field[20*Dw+80]=ful) and (G.Field[20*Dw+10]=emp));

  Start;
  G.Xonum := 1;
  P := G.Xonx[0].Pos+G.Xonx[0].MovH+G.Xonx[0].MovV;
  G.Field[P] := tra;
  G.Advance(noKey,40);
  Assert((G.Life=3) and (G.Field[P]=emp));
  G.Advance(noKey,DogTime-1);
  Assert(G.Donum=0);
  G.Advance(noKey,DogTime);
  Assert(G.Donum=1);
  G.Dogs[0].Pos := 2*Dw+2;
  G.Dogs[0].MovH := Le;
  G.Dogs[0].MovV := Up;
  G.Life := 1;
  G.Full := 27;
  G.Advance(noKey,DogTime+40);
  Assert((G.Phase=gameOver) and (G.Total=27));
  G.Advance(other,DogTime+80);
  Assert(G.Phase=header);

  { Close a cut against the border, then acknowledge the next round. }
  Start;
  G.Xonum := 1;
  G.Xonx[0].Pos := 10*Dw+90;
  for I := 3 to Lns-2 do G.Field[I*Dw+85] := tra;
  G.Me.Pos := (Lns-2)*Dw+85;
  G.Advance(keyUp,40);
  Assert((G.Phase=nextRound) and (G.Full=83*(Lns-4)));
  G.Advance(noKey,80);
  Assert(G.Phase=nextRound);
  G.Advance(other,120);
  Assert((G.Xonum=2) and (G.Life=5) and (G.Total=83*(Lns-4)) and (G.Full=0));
  WriteLn('Xonix movement, collision, territory, timer and rounds OK');
end.
