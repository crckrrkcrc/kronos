unit ExProgramsethost;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { sethost }
  var
    v1: ICell; { r }
  begin
    Result := nil;
    v1 := Scalar('INTEGER');
    if Unary('NOT',H.Call('tskArgs.number',[TextValue(#104),v1])).V.Truth then begin
      Builtin('HALT',[Num(1)]);
    end;
    v1.V.Put(H.Call('ip.sethost',[v1]));
    if Binary('#',v1,H.Lookup('defErrors.ok')).V.Truth then begin
      Builtin('HALT',[v1]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['defErrors.ok','ip.sethost','tskArgs.number']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
