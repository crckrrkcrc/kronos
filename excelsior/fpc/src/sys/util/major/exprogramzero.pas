unit ExProgramzero;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { zero }
  var
    v1: ICell; { buf }
    v2: ICell; { i }
    v3: ICell; { f }
    v4: ICell; { s }
    v5: ICell; { u }
    tmp6: Integer;
    tmp7: Integer;
  begin
    Result := nil;
    v1 := Vector(Num(4095).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v2 := Scalar('INTEGER');
    v3 := H.NewValue('BIO.FILE');
    v4 := Scalar('INTEGER');
    v5 := Scalar('INTEGER');
    H.Call('BIO.create',[v3,TextValue(''),TextValue(#119),Num(0)]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    v2.V.Put(Num(0));
    tmp6 := Builtin('HIGH',[v1]).V.N;
    tmp7 := Num(1).V.N;
    while InLoop(v2,tmp6,tmp7) do begin
      ExCheckpoint;
      v1.V.Item(v2.V.N).V.Put(Character(0));
      Advance(v2,tmp7);
    end;
    v2.V.Put(Num(0));
    while True do begin
      ExCheckpoint;
      H.Call('BIO.write',[v3,Builtin('ADR',[v1]),Builtin('BYTES',[v1])]);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        Break;
      end;
      Builtin('INC',[v2,Builtin('BYTES',[v1])]);
      if Binary('=',Binary('*',Binary('MOD',v2,Num(16)),Builtin('BYTES',[v1])),Num(0)).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#37#53#100#75#32#32#32#92#114),Binary('DIV',v2,Num(1024))]);
      end;
    end;
    H.Call('StdIO.print',[TextValue(#92#110)]);
    H.Call('BIO.close',[v3]);
    Builtin('HALT',[H.Lookup('BIO.error')]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.close','BIO.create','BIO.done','BIO.error','BIO.write','StdIO.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
