unit ExProgramconfignet;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { confignet }
  var
    v1: ICell; { r }
    v2: ICell; { h }
  begin
    Result := nil;
    v1 := Scalar('INTEGER');
    v2 := Vector(Num(0).V.N+1-(Num(0).V.N),H.NewValue('ip.range'),Num(0).V.N);
    v2.V.Item(Num(0).V.N).V.Field('from').V.Put(Num(1));
    v2.V.Item(Num(0).V.N).V.Field('to').V.Put(Num(2));
    v1.V.Put(H.Call('ip.definedriver',[TextValue(#97#114#99#48),v2,Bool(False)]));
    if Binary('#',v1,H.Lookup('defErrors.ok')).V.Truth then begin
      Builtin('HALT',[v1]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['defErrors.ok','ip.definedriver','ip.range']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
