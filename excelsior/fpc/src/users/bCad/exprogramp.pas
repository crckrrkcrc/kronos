unit ExProgramp;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { p }
  begin
    Result := nil;
    H.Call('Plotter.reset',[]);
    H.Call('Plotter.origin',[Num(0),Num(0)]);
    H.Call('Plotter.line',[Num(0),Num(0),Num(200),Num(200)]);
    H.Call('Plotter.circ',[Num(100),Num(100),Num(80)]);
    while True do begin
      ExCheckpoint;
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Plotter.circ','Plotter.line','Plotter.origin','Plotter.reset']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
