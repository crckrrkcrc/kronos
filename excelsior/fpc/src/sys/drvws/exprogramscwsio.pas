unit ExProgramSCwsIO;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { SCwsIO }
  var
    v16: ICell; { chan }
    v17: ICell; { tno }
    function proc1(const A: array of ICell): ICell; { init }
    var
      v2: ICell; { chan }
      v3: ICell; { tno }
      v4: ICell; { r }
      v5: ICell; { i }
      v6: ICell; { tt_name }
      v7: ICell; { kb_name }
    begin
      Result := nil;
      CheckCount(A,2);
      v2 := A[0].V.Clone;
      v3 := A[1].V.Clone;
      v4 := Scalar('INTEGER');
      v5 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v6 := Vector(Num(7).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v7 := Vector(Num(7).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v4.V.Put(H.Call('SIOws.init',[v2,Binary('+',Binary('+',H.Lookup('SIOws.x16'),H.Lookup('SIOws.stop1')),H.Lookup('SIOws.bits8'))]));
      Builtin('ASSERT',[Binary('=',v4,H.Lookup('defErrors.ok')),v4]);
      v6.V.Put(TextValue(#115#99#111#48));
      v6.V.Item(Num(3).V.N).V.Put(Builtin('CHAR',[Binary('+',Builtin('ORD',[TextValue(#48)]),v3)]));
      v7.V.Put(TextValue(#115#99#105#48));
      v7.V.Item(Num(3).V.N).V.Put(Builtin('CHAR',[Binary('+',Builtin('ORD',[TextValue(#48)]),v3)]));
      v5.V.Put(TextValue(''));
      H.Call('Strings.app',[v5,v6]);
      H.Call('Strings.app',[v5,TextValue(#32)]);
      H.Call('Strings.app',[v5,v7]);
      H.Call('tskEnv.put_str',[H.Lookup('tskEnv.info'),v5,Bool(True)]);
      v4.V.Put(H.Call('osFiles.define_driver',[v6,TextValue(''),Num(0),H.Lookup('osFiles.tty'),H.Lookup('SIOws.doio')]));
      Builtin('ASSERT',[Binary('=',v4,H.Lookup('defErrors.ok')),v4]);
      v4.V.Put(H.Call('osFiles.define_driver',[v7,TextValue(''),Num(0),H.Lookup('osFiles.tty'),H.Lookup('SIOws.doio')]));
      Builtin('ASSERT',[Binary('=',v4,H.Lookup('defErrors.ok')),v4]);
    end;
    function proc8(const A: array of ICell): ICell; { parms }
    var
      v9: ICell; { chan }
      v10: ICell; { tno }
      v12: ICell; { pos }
      v13: ICell; { ps }
      v14: ICell; { done }
      function proc11(const A: array of ICell): ICell; { default }
      begin
        Result := nil;
        CheckCount(A,0);
        v10.V.Put(Num(1));
        v9.V.Put(Num(1));
      end;
    begin
      Result := nil;
      CheckCount(A,2);
      v9 := A[0];
      v10 := A[1];
      v12 := Scalar('INTEGER');
      v13 := Scalar('STRING');
      v14 := Scalar('BOOLEAN');
      H.Call('tskEnv.get_str',[H.Lookup('tskEnv.args'),v13]);
      if Unary('NOT',H.Lookup('tskEnv.done')).V.Truth then begin
        proc11([]);
        Exit;
      end;
      v12.V.Put(Num(0));
      v14.V.Put(Bool(True));
      H.Call('Strings.iscan',[v10,v13,v12,v14]);
      if Unary('NOT',v14).V.Truth then begin
        proc11([]);
        Exit;
      end;
      H.Call('Strings.iscan',[v9,v13,v12,v14]);
      if Unary('NOT',v14).V.Truth then begin
        proc11([]);
        Exit;
      end;
    end;
    function proc15(const A: array of ICell): ICell; { mon }
    begin
      Result := nil;
      CheckCount(A,0);
      while True do begin
        ExCheckpoint;
        H.Call('SIOws.put',[H.Call('SIOws.get',[])]);
      end;
    end;
  begin
    Result := nil;
    v16 := Scalar('INTEGER');
    v17 := Scalar('INTEGER');
    try
      proc8([v16,v17]);
      proc1([v16,v17]);
      H.Call('tskEnv.become_ipr',[]);
      H.Call('SIOws.monitor',[Callback(@proc15)]);
    finally
      H.RunFinals;
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['SIOws.bits8','SIOws.doio','SIOws.get','SIOws.init','SIOws.monitor','SIOws.put','SIOws.stop1','SIOws.x16','Strings.app','Strings.iscan','defErrors.ok','osFiles.define_driver','osFiles.tty','tskEnv.args','tskEnv.become_ipr','tskEnv.done','tskEnv.get_str','tskEnv.info','tskEnv.put_str']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
