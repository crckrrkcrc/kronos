unit ExProgramSCqIO;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { SCqIO }
  var
    v1: ICell; { ok }
    v21: ICell; { r }
    v22: ICell; { csr }
    v23: ICell; { trap }
    v24: ICell; { tno }
    function proc2(const A: array of ICell): ICell; { doio }
    var
      v3: ICell; { r }
      v4: ICell; { buf }
      tmp5: ICell;
    begin
      Result := nil;
      CheckCount(A,1);
      v3 := A[0];
      v4 := Vector(0-(0),Scalar('WORD'),0);
      v3.V.Field('res').V.Put(v1);
      tmp5 := Binary('MOD',v3.V.Field('op'),Num(256)).V.Clone;
      if Matches(tmp5,H.Lookup('defRequest.CONTROL'),nil) then begin
      end else
      if Matches(tmp5,H.Lookup('defRequest.LOCK'),nil) then begin
      end else
      if Matches(tmp5,H.Lookup('defRequest.UNLOCK'),nil) then begin
      end else
      begin
        H.Call('SIOqBUS.doio',[v3]);
      end;
    end;
    function proc6(const A: array of ICell): ICell; { init }
    var
      v7: ICell; { csr }
      v8: ICell; { trap }
      v9: ICell; { tno }
      v10: ICell; { r }
      v11: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,3);
      v7 := A[0].V.Clone;
      v8 := A[1].V.Clone;
      v9 := A[2].V.Clone;
      v10 := Scalar('INTEGER');
      v11 := Vector(Num(3).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v10.V.Put(H.Call('SIOqBUS.init',[v7,v8]));
      if Binary('#',v10,v1).V.Truth then begin
        Builtin('HALT',[v10]);
      end;
      H.Call('tskEnv.final',[H.Lookup('SIOqBUS.stop')]);
      v11.V.Put(TextValue(#115#105#48));
      v11.V.Item(Num(2).V.N).V.Put(Builtin('CHAR',[Binary('+',Builtin('ORD',[TextValue(#48)]),v9)]));
      v10.V.Put(H.Call('osFiles.define_driver',[v11,TextValue(''),v9,H.Lookup('osFiles.tty'),Callback(@proc2)]));
      if Binary('#',v10,v1).V.Truth then begin
        Builtin('HALT',[v10]);
      end;
    end;
    function proc12(const A: array of ICell): ICell; { parms }
    var
      v13: ICell; { csr }
      v14: ICell; { trap }
      v15: ICell; { tno }
      v17: ICell; { pos }
      v18: ICell; { ps }
      v19: ICell; { done }
      function proc16(const A: array of ICell): ICell; { default }
      begin
        Result := nil;
        CheckCount(A,0);
        v15.V.Put(Num(0));
        v13.V.Put(Num(65392));
        v14.V.Put(Num(48));
      end;
    begin
      Result := nil;
      CheckCount(A,3);
      v13 := A[0];
      v14 := A[1];
      v15 := A[2];
      v17 := Scalar('INTEGER');
      v18 := Scalar('STRING');
      v19 := Scalar('BOOLEAN');
      H.Call('tskEnv.get_str',[H.Lookup('tskEnv.args'),v18]);
      if Unary('NOT',H.Lookup('tskEnv.done')).V.Truth then begin
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
      v17.V.Put(Num(0));
      H.Call('Strings.iscan',[v15,v18,v17,v19]);
      if Unary('NOT',v19).V.Truth then begin
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
      H.Call('Strings.iscan',[v13,v18,v17,v19]);
      if Unary('NOT',v19).V.Truth then begin
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
      H.Call('Strings.iscan',[v14,v18,v17,v19]);
      if Unary('NOT',v19).V.Truth then begin
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
    end;
    function proc20(const A: array of ICell): ICell; { monitor }
    begin
      Result := nil;
      CheckCount(A,0);
      while True do begin
        ExCheckpoint;
        H.Call('SIOqBUS.put',[H.Call('SIOqBUS.get',[])]);
      end;
    end;
  begin
    Result := nil;
    v1 := H.Lookup('defErrors.ok');
    v21 := Scalar('INTEGER');
    v22 := Scalar('INTEGER');
    v23 := Scalar('INTEGER');
    v24 := Scalar('INTEGER');
    try
      proc12([v22,v23,v24]);
      proc6([v22,v23,v24]);
      H.Call('SIOqBUS.monitor',[Callback(@proc20)]);
    finally
      H.RunFinals;
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['SIOqBUS.doio','SIOqBUS.get','SIOqBUS.init','SIOqBUS.monitor','SIOqBUS.put','SIOqBUS.stop','Strings.iscan','defErrors.bad_parm','defErrors.ok','defRequest.CONTROL','defRequest.LOCK','defRequest.REQUEST','defRequest.UNLOCK','osFiles.define_driver','osFiles.tty','tskEnv.args','tskEnv.done','tskEnv.final','tskEnv.get_str']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
