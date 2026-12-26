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
    v1: ICell; { f }
    v2: ICell; { size }
  begin
    Result := nil;
    v1 := H.NewValue('BIO.FILE');
    v2 := Binary('*',Binary('*',Num(6),Num(1024)),Num(1024));
    H.Call('BIO.create',[v1,TextValue(#47#68#65#84#65#46#78#69#84),TextValue(#114#119),v2]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    H.Call('Terminal.print',[TextValue(#32#101#111#102#32#61#32#37#100#92#110),H.Call('BIO.eof',[v1])]);
    H.Call('BIO.end',[v1,v2]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    H.Call('Terminal.print',[TextValue(#32#101#111#102#32#61#32#37#100#92#110),H.Call('BIO.eof',[v1])]);
    H.Call('BIO.seek',[v1,Unary('-',Num(2)),Num(2)]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    H.Call('BIO.write',[v1,Builtin('ADR',[v1]),Num(2)]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    H.Call('BIO.close',[v1]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.close','BIO.create','BIO.done','BIO.end','BIO.eof','BIO.error','BIO.seek','BIO.write','Terminal.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
