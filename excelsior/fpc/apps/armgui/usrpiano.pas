program UsrPiano;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, StdIO;

{$I usrlabtam.inc}

{ The manual Labtam keyboard from tools/game_sources.py. The period
  controls the length of the indicator above the panel. }
const
  Keys: array[0..11] of AnsiChar = 'awsedftgyhuj';
  Period: array[0..11] of Integer =
    (7643,7214,6809,6427,6066,5726,5404,5101,4815,4545,4289,4049);

procedure Draw(var Panel: TPanel; Selected: Integer);
var I,X,Y,Column: Integer;
    Ink: Byte;
begin
  for I:=0 to High(Keys) do begin
    Column:=32+64*I;
    for Y:=64 to 230 do begin
      if (I in [1,3,6,8,10]) and (Y>160) then Ink:=0 else Ink:=1;
      if I=Selected then Ink:=Ink or 2;
      for X:=Column to Column+31 do Panel.Pixels[Y,X]:=Ink
    end
  end;
  Terminal.Gui(guiIndexedFrame,Width,Height,@Panel)
end;

procedure Run;
var Panel: TPanel;
    Octave,I,Key,Value: Integer;
begin
  OpenPanel(Panel);
  StdIO.WriteString('Piano: visual indicator only. No audio device.'#10);
  ClearPanel(Panel);
  Octave:=2;
  Draw(Panel,-1);
  repeat
    Key:=ReadKey(-1);
    case Key of
      -1,27: Exit;
      Ord('+'): if Octave<3 then Inc(Octave);
      Ord('-'): if Octave> -1 then Dec(Octave);
    else
      for I:=0 to High(Keys) do
        if Key=Ord(Keys[I]) then begin
          Value:=Period[I];
          if Octave>1 then Value:=Value shr (Octave-1)
          else Value:=Value shl (1-Octave);
          Terminal.Gui(guiShowTone,Value,0,nil);
          Draw(Panel,I);
          Break
        end
    end
  until False
end;

begin
  Run
end.
