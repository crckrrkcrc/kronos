program UsrT197;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, StdIO, UsrFileIO;

{ users/bCad/t.m, test the 3D View joystick. }
procedure Run;
{$I usrbcadpanel.inc}
var
  X,Y,U,V: Integer;
  Dirty: Boolean;

  procedure Draw;
  var I,Ink: Integer;
  begin
    Bar(0,0,W-1,H-1,Blue);
    Bevel(100,100,349,249);
    for I:=0 to 1 do begin
      if I=0 then Ink:=White else Ink:=Black;
      Ring(175-I,175+I,50,Ink);
      Ring(175-I,175+I,25,Ink);
      Stroke(175-I,120,175-I,230,Ink);
      Stroke(121-I,175+I,231-I,175+I,Ink)
    end;
    Caption(210,234,Black,'3D View');
    Caption(232,168,Black,'X'); Caption(171,231,Black,'Y');
    Stroke(175,175,175+X,175+Y,White);
    Stroke(170+X,175+Y,180+X,175+Y,Grey);
    Stroke(175+X,170+Y,175+X,180+Y,Grey);
    Terminal.Gui(guiIndexedFrame,W,H,@Screen)
  end;

begin
  OpenDesktop;
  X:=0; Y:=0; Dirty:=True;
  repeat
    if Dirty then Draw;
    if not Input then Break;
    U:=X; V:=Y;
    case KeyCode of
      128: Inc(V);
      129: Dec(V);
      130: Inc(U);
      131: Dec(U);
      13: begin
        Number(X,1,False); StdIO.WriteString(' ');
        Number(Y,1,False); StdIO.WriteString(' '#10)
      end;
    else Inc(U,EventDX); Dec(V,EventDY)
    end;
    Dirty:=(U*U+V*V<=2500) and ((U<>X) or (V<>Y));
    if Dirty then begin X:=U; Y:=V end
  until False
end;

begin
  Run
end.
