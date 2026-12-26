unit ExSVGPlotter;
{$mode objfpc}{$H+}
interface
uses ExValues;
type
  TSVGPlotter = class
  private
    X,Y,Left,Bottom,Right,Top: Int64;
    Paths: string;
    procedure IncludePoint(A,B: Int64);
  public
    procedure Draw(const Name: string; const A: array of ICell);
    function Document: string;
  end;
implementation
uses SysUtils;

procedure TSVGPlotter.IncludePoint(A,B: Int64);
begin
  if A<Left then Left:=A;
  if A>Right then Right:=A;
  if B<Bottom then Bottom:=B;
  if B>Top then Top:=B
end;

procedure TSVGPlotter.Draw(const Name: string; const A: array of ICell);
var X1,Y1,X2,Y2,R: Int64;
begin
  case Name of
    'Plotter.reset': begin
      Paths:=''; X:=0; Y:=0; Left:=0; Bottom:=0; Right:=0; Top:=0
    end;
    'Plotter.origin': begin X:=A[0].V.N; Y:=A[1].V.N end;
    'Plotter.line': begin
      X1:=X+A[0].V.N; Y1:=Y+A[1].V.N; X2:=X+A[2].V.N; Y2:=Y+A[3].V.N;
      IncludePoint(X1,Y1); IncludePoint(X2,Y2);
      Paths+=Format('<line x1="%d" y1="%d" x2="%d" y2="%d"/>',[X1,Y1,X2,Y2])+#10
    end;
    'Plotter.circ': begin
      X1:=X+A[0].V.N; Y1:=Y+A[1].V.N; R:=A[2].V.N;
      if R<0 then raise EMxFault.Create('negative circle radius');
      IncludePoint(X1-R,Y1-R); IncludePoint(X1+R,Y1+R);
      Paths+=Format('<circle cx="%d" cy="%d" r="%d"/>',[X1,Y1,R])+#10
    end;
  end
end;

function TSVGPlotter.Document: string;
begin
  Result:=Format('<svg xmlns="http://www.w3.org/2000/svg" viewBox="%d %d %d %d">',
    [Left-2,-Top-2,Right-Left+4,Top-Bottom+4])+#10+
    '<g transform="scale(1,-1)" fill="none" stroke="black">'+#10+Paths+'</g></svg>'
end;
end.
