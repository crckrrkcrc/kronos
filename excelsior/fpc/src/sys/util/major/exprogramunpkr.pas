unit ExProgramunpkr;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { unpkr }
  var
    v13: ICell; { pkr }
    v14: ICell; { dst }
    function proc1(const A: array of ICell): ICell; { pusage }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#117#110#112#107#114#32#112#107#114#95#102#105#108#101#32#100#101#115#116#105#110#97#116#105#111#110#95#102#105#108#101#92#110)]);
    end;
    function proc2(const A: array of ICell): ICell; { check_io }
    var
      v3: ICell; { i }
    begin
      Result := nil;
      CheckCount(A,1);
      v3 := A[0].V.Clone;
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#92#110#34#37#115#34#32#37#37#115#32#34#37#115#34#92#110),H.Lookup('tskArgs.words').V.Item(v3.V.N),H.Lookup('BIO.ename')]);
        Builtin('HALT',[]);
      end;
    end;
    function proc4(const A: array of ICell): ICell; { copy }
    var
      v5: ICell; { p }
      v6: ICell; { d }
      v7: ICell; { buf }
      v8: ICell; { lab }
      v9: ICell; { size }
      v10: ICell; { no }
      v11: ICell; { disks }
      v12: ICell; { l }
    begin
      Result := nil;
      CheckCount(A,2);
      v5 := A[0].V.Clone;
      v6 := A[1].V.Clone;
      v7 := Vector(Num(4095).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v8 := Vector(Num(3).V.N+1-(Num(0).V.N),Scalar('INTEGER'),Num(0).V.N);
      v9 := Scalar('INTEGER');
      v10 := Scalar('INTEGER');
      v11 := Scalar('INTEGER');
      v12 := Scalar('INTEGER');
      H.Call('BIO.seek',[v5,Binary('-',Num(4096),Builtin('BYTES',[v8])),Num(0)]);
      proc2([Num(0)]);
      H.Call('BIO.get',[v5,v8,Builtin('BYTES',[v8])]);
      proc2([Num(0)]);
      v9.V.Put(v8.V.Item(Num(0).V.N));
      v10.V.Put(Binary('MOD',v8.V.Item(Num(1).V.N),Num(256)));
      v11.V.Put(Binary('DIV',Binary('MOD',v8.V.Item(Num(1).V.N),Num(65536)),Num(256)));
      H.Call('Terminal.print',[TextValue(#84#104#105#115#32#105#115#32#100#105#115#107#32#37#100#32#91#37#100#93#46#32#73#116#32#104#97#115#32#37#100#32#98#121#116#101#115#32#111#102#32#112#107#114#32#100#97#116#97#92#110),v10,v11,v9]);
      H.Call('BIO.extend',[v6,Binary('+',H.Call('BIO.pos',[v6]),v9)]);
      proc2([Num(1)]);
      while Binary('>',v9,Num(0)).V.Truth do begin
        ExCheckpoint;
        if Binary('>',v9,Builtin('BYTES',[v7])).V.Truth then begin
          v12.V.Put(Builtin('BYTES',[v7]));
        end
        else begin
          v12.V.Put(v9);
        end;
        H.Call('BIO.get',[v5,v7,v12]);
        proc2([Num(0)]);
        H.Call('BIO.put',[v6,v7,v12]);
        proc2([Num(1)]);
        Builtin('DEC',[v9,v12]);
      end;
    end;
  begin
    Result := nil;
    v13 := H.NewValue('BIO.FILE');
    v14 := H.NewValue('BIO.FILE');
    if Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      proc1([]);
      Builtin('HALT',[]);
    end;
    H.Call('BIO.open',[v13,H.Lookup('tskArgs.words').V.Item(Num(0).V.N),TextValue(#114)]);
    proc2([Num(0)]);
    H.Call('BIO.create',[v14,H.Lookup('tskArgs.words').V.Item(Num(1).V.N),TextValue(#119),Num(0)]);
    proc2([Num(1)]);
    proc4([v13,v14]);
    H.Call('BIO.close',[v13]);
    H.Call('BIO.close',[v14]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.close','BIO.create','BIO.done','BIO.ename','BIO.error','BIO.extend','BIO.get','BIO.open','BIO.pos','BIO.put','BIO.seek','Terminal.perror','Terminal.print','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
