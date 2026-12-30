program UsrPerc;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, tskArgs, osKernel;

{$I usrlabtam.inc}

{$I usrfirstnumber.inc}

function OpenPath(var Seed: Cardinal; Chance: Integer): Boolean;
var Sample: Cardinal;
begin
  { A private xorshift32 stream. Reject the upper part of the 14-bit
    interval to give every probability step the same weight. }
  repeat
    Seed:=Seed xor (Seed shl 13);
    Seed:=Seed xor (Seed shr 17);
    Seed:=Seed xor (Seed shl 5);
    Sample:=Seed and $3FFF
  until Sample<10000;
  Result:=Sample<Cardinal(Chance)
end;

procedure Run;
var Panel: TPanel;
    Active: array[0..Width-1] of Boolean;
    Row: array[0..Width-1] of Byte;
    Seed: Cardinal;
    X,Y,First,Chance,Key,Lines: Integer;
    Empty: Boolean;

  procedure Advance;
  var I: Integer;
  begin
    { Only alternate sites are updated, so the two neighbours on the
      opposite parity still describe the preceding row. }
    Empty:=True;
    for I:=0 to High(Row) do Row[I]:=0;
    X:=First;
    while X<Width-1 do begin
      Active[X]:=(Active[X-1] and OpenPath(Seed,Chance)) or
                 (Active[X+1] and OpenPath(Seed,Chance));
      if Active[X] then begin
        Row[X]:=2;
        Empty:=False
      end;
      Inc(X,2)
    end;
    if Active[First] and (First>1) then Dec(First) else Inc(First)
  end;

begin
  Chance:=FirstNumber(6350);
  if (Chance<0) or (Chance>10000) then Chance:=6350;
  OpenPanel(Panel);
  Seed:=ClockMs;
  if Seed=0 then Seed:=1;
  repeat
    ClearPanel(Panel);
    for X:=0 to Width-1 do begin
      Active[X]:=False;
      Row[X]:=0
    end;
    X:=250;
    while X<=Width-250 do begin
      Active[X]:=True;
      Row[X]:=2;
      Inc(X,2)
    end;
    First:=249;
    repeat
      Y:=0;
      Lines:=0;
      repeat
        for X:=0 to Width-1 do Panel.Pixels[Y,X]:=Row[X];
        Inc(Y);
        Inc(Lines);
        if Lines=11 then begin
          Lines:=0;
          Terminal.Gui(guiIndexedFrame,Width,Height,@Panel);
          Key:=ReadKey(16);
          if (Key<0) or (Key=27) then Exit
        end;
        Advance
      until Empty or (Y=Height)
    until Y<Height;
    Terminal.Gui(guiIndexedFrame,Width,Height,@Panel);
    Key:=ReadKey(-1)
  until (Key<0) or (Key=27)
end;

begin
  Run
end.
