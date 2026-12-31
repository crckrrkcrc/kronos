program UsrTile;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, osKernel;

{ users/eugene/ted/t.m and tal.m work on a grid aligned to 10 by 5
  pixel cells. Reconstruct the maximal horizontal runs after each batch.
  Two adjacent runs join vertically only if both endpoints coincide. }
{$I usrlabtam.inc}

const
  Cols=Width div 10;
  Rows=Height div 5;

type
  TField=array[0..Rows-1,0..Cols-1] of Byte;

function Draw(var Frame: TPanel; const Tiles: TField): Boolean;
var Y,Start,Finish,First,Last,I,J,C: Integer;

  function SameRun(R: Integer): Boolean;
  var K: Integer;
  begin
    if (R>=Rows) or ((First>0) and (Tiles[R,First-1]=C)) or
       ((Last<Cols) and (Tiles[R,Last]=C)) then Exit(False);
    for K:=First to Last-1 do if Tiles[R,K]<>C then Exit(False);
    Result:=True
  end;

begin
  ClearPanel(Frame);
  for Start:=0 to Rows-1 do begin
    First:=0;
    while First<Cols do begin
      C:=Tiles[Start,First];
      Last:=First+1;
      while (Last<Cols) and (Tiles[Start,Last]=C) do Inc(Last);
      if (Start=0) or not SameRun(Start-1) then begin
        Finish:=Start+1;
        while SameRun(Finish) do Inc(Finish);
        { tal.show uses complement mode for the south and west edges.
          The workspace is unbounded, so omit edges at the viewport limits. }
        for Y:=Start*5 to Finish*5-1 do begin
          I:=Height-1-Y;
          for J:=First*10 to Last*10-1 do begin
            Frame.Pixels[I,J]:=C;
            if (First>0) and (J=First*10) then Frame.Pixels[I,J]:=C xor 3;
            if (Start>0) and (Y=Start*5) then Frame.Pixels[I,J]:=Frame.Pixels[I,J] xor 3
          end
        end
      end;
      First:=Last
    end
  end;
  Terminal.Gui(guiIndexedFrame,Width,Height,@Frame);
  Result:=ReadKey(-1)>=0
end;

procedure Run;
var Frame: TPanel;
    Tiles: TField;
    Rng: Cardinal;
    X,Y,W,H,I,J,Colour,N: Integer;

  { @Random returned an integer in [0,High(Integer)). }
  function Pick(Limit: Cardinal): Integer;
  var A: Cardinal;
      Bit: Integer;
  begin
    Rng:=Rng xor (Rng shl 13);
    Rng:=Rng xor (Rng shr 17);
    Rng:=Rng xor (Rng shl 5);
    A:=Rng shr 1;
    Result:=0;
    { ARMv6 has no division instruction for a varying divisor. }
    for Bit:=30 downto 0 do begin
      Result:=2*Result+Integer((A shr Bit) and 1);
      if Cardinal(Result)>=Limit then Dec(Result,Limit)
    end
  end;

begin
  OpenPanel(Frame);
  for I:=0 to Rows-1 do for J:=0 to Cols-1 do Tiles[I,J]:=0;
  Rng:=osKernel.ClockMs or 1;
  while Draw(Frame,Tiles) do begin
    for N:=1 to 100 do begin
      W:=Pick(100)+30;
      H:=Pick(50)+15;
      X:=Pick(699-W-20)+10;
      Y:=Pick(199-H-5)+5;
      W:=Cardinal(W) div 10; H:=Cardinal(H) div 5;
      X:=Cardinal(X) div 10; Y:=Cardinal(Y) div 5;
      Colour:=Pick(4);
      for I:=Y to Y+H-1 do for J:=X to X+W-1 do Tiles[I,J]:=Colour
    end
  end
end;

begin
  Run
end.
