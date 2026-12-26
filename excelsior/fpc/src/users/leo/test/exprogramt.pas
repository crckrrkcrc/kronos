unit ExProgramt;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { t }
  var
    v1: ICell; { s1 }
    v2: ICell; { s2 }
  begin
    Result := nil;
    v1 := Vector(Num(10).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v2 := Vector(Num(10).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v1.V.Put(TextValue(#65#66#67));
    v2.V.Put(TextValue(#68#69#70));
    if Binary('>',v1,v2).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#34#65#66#67#34#32#62#32#34#68#69#70#34#63#33#92#110)]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Terminal.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
