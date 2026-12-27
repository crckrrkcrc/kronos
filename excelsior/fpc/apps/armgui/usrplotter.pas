unit UsrPlotter;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi;

{ Both p.m examples draw on an SVG plotter with the origin at (0,0).
  Bound the drawing before emitting its viewBox, as in ExSVGPlotter. }
procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const X1=0; Y1=0; X2=200; Y2=200; CX=100; CY=100; Radius=80;
      Name={$ifdef LEO_PLOT}'plotter_leo.pas'{$else}'plotter.pas'{$endif};
  procedure Write(Text: PAnsiChar);
  begin Api.Write(Api.Context,Text,-1) end;
  procedure Number(N: LongInt);
  begin
    if N<0 then begin Write('-'); N:=-N end;
    Api.WriteNumber(Api.Context,N)
  end;
begin
  if (Api.Argc=1) and (Api.Argv[0][0]='-') and (Api.Argv[0][1]='h') and
     (Api.Argv[0][2]=#0) then begin
    Write('usage: '+Name+' Redirect SVG plot to a file with >drawing.svg.'#10);
    Exit
  end;
  Write('<svg xmlns="http://www.w3.org/2000/svg" viewBox="');
  Number(X1-2); Write(' '); Number(-Y2-2); Write(' ');
  Number(X2-X1+4); Write(' '); Number(Y2-Y1+4);
  Write('">'#10'<g transform="scale(1,-1)" fill="none" stroke="black">'#10);
  Write('<line x1="'); Number(X1); Write('" y1="'); Number(Y1);
  Write('" x2="'); Number(X2); Write('" y2="'); Number(Y2); Write('"/>'#10);
  Write('<circle cx="'); Number(CX); Write('" cy="'); Number(CY);
  Write('" r="'); Number(Radius); Write('"/>'#10'</g></svg>'#10)
end;
end.
