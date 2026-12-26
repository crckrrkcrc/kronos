unit ExProgrammou;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { mou }
  var
    v13: ICell; { m }
    function proc1(const A: array of ICell): ICell; { pusage }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#32#32#32#34#109#111#117#34#32#32#100#101#118#105#99#101#32#109#111#117#110#116#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#32#40#99#41#32#75#82#79#78#79#83#92#110#117#115#97#103#101#58#92#110#32#32#32#32#109#111#117#32#102#105#108#101#95#110#97#109#101#32#91#100#101#118#95#110#97#109#101#93#32#91#45#119#114#97#49#50#93#92#110#32#32#32#32#32#32#109#111#117#110#116#32#100#101#118#105#99#101#32#34#100#101#118#95#110#97#109#101#34#32#116#111#32#100#105#114#101#99#116#111#114#121#32#34#102#105#108#101#95#110#97#109#101#34#92#110#32#32#32#32#32#32#111#114#32#117#110#109#111#117#110#116#32#100#105#114#101#99#116#111#114#121#32#34#100#101#118#95#110#97#109#101#34#92#110#92#110#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#76#101#103#44#32#65#112#114#32#49#50#32#57#48#92#110)]);
      Builtin('HALT',[]);
    end;
    function proc2(const A: array of ICell): ICell; { unmount }
    var
      v3: ICell; { dir }
      v4: ICell; { how }
    begin
      Result := nil;
      CheckCount(A,2);
      v3 := A[0].V.Clone;
      v4 := A[1].V.Clone;
      H.Call('BIO.unmount',[v3,v4]);
      if H.Lookup('BIO.done').V.Truth then begin
        H.Call('Terminal.print',[TextValue(#34#37#115#34#32#105#115#32#114#101#108#101#97#115#101#100#92#110),v3]);
      end
      else begin
        if Bool(Binary('=',v4,Num(1)).V.Truth and Binary('=',H.Lookup('BIO.error'),H.Lookup('defErrors.busy')).V.Truth).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#34#37#115#34#32#105#115#32#114#101#108#101#97#115#101#100#44#32#98#117#116#32#105#116#32#119#97#115#32#98#117#115#121#92#110),v3]);
        end
        else begin
          H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#99#97#110#39#116#32#117#110#109#111#117#110#116#32#34#37#115#34#58#32#37#37#115#92#110),v3]);
        end;
      end;
    end;
    function proc5(const A: array of ICell): ICell; { mount }
    var
      v6: ICell; { dir }
      v7: ICell; { dev }
      v8: ICell; { ro }
      v9: ICell; { label }
      v10: ICell; { fs }
      v11: ICell; { i }
      function proc12(const A: array of ICell): ICell; { ready }
      begin
        Result := nil;
        CheckCount(A,0);
        if Bool(Binary('#',v9,TextValue(#85#76)).V.Truth and Binary('#',v9,TextValue('')).V.Truth).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#34#37#115#34#32#91#37#115#93#32#109#111#117#110#116#101#100#32#97#116#32#34#37#115#34#92#110),v7,v9,v6]);
        end
        else begin
          H.Call('Terminal.print',[TextValue(#34#37#115#34#32#109#111#117#110#116#101#100#32#97#116#32#34#37#115#34#92#110),v7,v6]);
        end;
      end;
    begin
      Result := nil;
      CheckCount(A,3);
      v6 := A[0].V.Clone;
      v7 := A[1].V.Clone;
      v8 := A[2].V.Clone;
      v9 := Vector(Num(15).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v10 := Scalar('STRING');
      v11 := Scalar('INTEGER');
      v9.V.Put(TextValue(#69#88#67));
      if H.Call('tskArgs.string',[TextValue(#102#115),v10]).V.Truth then begin
        if Binary('>',Builtin('HIGH',[v10]),Num(7)).V.Truth then begin
          H.Call('Terminal.perror',[H.Lookup('defErrors.too_large'),TextValue(#70#105#108#101#32#83#121#115#116#101#109#32#110#97#109#101#32#37#37#115#92#110)]);
          Builtin('HALT',[H.Lookup('defErrors.too_large')]);
        end;
        v9.V.Put(v10);
      end;
      if Binary('<=',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(1)).V.Truth then begin
        H.Call('BIO.mount',[v6,v7,TextValue(''),v9,v8]);
      end
      else begin
        H.Call('BIO.mount',[v6,v7,H.Lookup('tskArgs.words').V.Item(Num(2).V.N),v9,v8]);
      end;
      if H.Lookup('BIO.done').V.Truth then begin
        proc12([]);
        Exit;
      end;
      if Bool(Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#97)])).V.Truth or Binary('#',H.Lookup('BIO.error'),H.Lookup('defErrors.busy')).V.Truth).V.Truth then begin
        H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#67#97#110#39#116#32#109#111#117#110#116#32#34#37#115#34#32#97#116#32#34#37#115#34#58#32#37#37#115#92#110),v7,v6]);
        Builtin('HALT',[H.Lookup('BIO.error')]);
      end;
      H.Call('BIO.unmount',[v6,Num(2)]);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#67#97#110#39#116#32#117#110#109#111#117#110#116#32#34#37#115#34#32#97#116#32#34#37#115#34#58#32#37#37#115#92#110),v7,v6]);
        Builtin('HALT',[H.Lookup('BIO.error')]);
      end;
      if Binary('<=',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(1)).V.Truth then begin
        H.Call('BIO.mount',[v6,v7,TextValue(''),v9,v8]);
      end
      else begin
        H.Call('BIO.mount',[v6,v7,H.Lookup('tskArgs.words').V.Item(Num(2).V.N),v9,v8]);
      end;
      if H.Lookup('BIO.done').V.Truth then begin
        proc12([]);
        Exit;
      end;
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#67#97#110#39#116#32#109#111#117#110#116#32#34#37#115#34#32#97#116#32#34#37#115#34#58#32#37#37#115#92#110),v7,v6]);
    end;
  begin
    Result := nil;
    v13 := Scalar('INTEGER');
    if Bool(Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth or H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth).V.Truth then begin
      proc1([]);
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#114)]).V.Truth then begin
      v13.V.Put(Num(0));
      if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#49)]).V.Truth then begin
        v13.V.Put(Num(1));
      end;
      if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#50)]).V.Truth then begin
        v13.V.Put(Num(2));
      end;
      proc2([H.Lookup('tskArgs.words').V.Item(Num(0).V.N),v13]);
    end
    else begin
      if Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(1)).V.Truth then begin
        proc1([]);
      end;
      proc5([H.Lookup('tskArgs.words').V.Item(Num(0).V.N),H.Lookup('tskArgs.words').V.Item(Num(1).V.N),H.Call('tskArgs.flag',[TextValue(#45),TextValue(#119)])]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.done','BIO.error','BIO.mount','BIO.unmount','Terminal.perror','Terminal.print','defErrors.busy','defErrors.too_large','tskArgs.flag','tskArgs.string','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
