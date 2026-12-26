unit ExProgramSC5IO;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { SC5IO }
  var
    v1: ICell; { name }
    v11: ICell; { ch }
    function proc2(const A: array of ICell): ICell; { halt }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('SIOmBUS.stop',[]);
      if Binary('#',H.Call('osFiles.remove_driver',[v1]),Num(0)).V.Truth then begin
      end;
    end;
    function proc3(const A: array of ICell): ICell; { install }
    var
      v4: ICell; { p }
      v5: ICell; { nl }
      v6: ICell; { xon }
      v7: ICell; { r }
      v8: ICell; { i }
      v9: ICell; { j }
      function proc10(const A: array of ICell): ICell; { skip }
      begin
        Result := nil;
        CheckCount(A,0);
        while Bool(Bool(Binary('<=',v8,Builtin('HIGH',[v4])).V.Truth and Binary('#',v4.V.Item(v8.V.N),Character(0)).V.Truth).V.Truth and Binary('=',v4.V.Item(v8.V.N),TextValue(#32)).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v8]);
        end;
      end;
    begin
      Result := nil;
      CheckCount(A,0);
      v4 := Scalar('STRING');
      v5 := Scalar('BOOLEAN');
      v6 := Scalar('BOOLEAN');
      v7 := Scalar('INTEGER');
      v8 := Scalar('INTEGER');
      v9 := Scalar('INTEGER');
      H.Call('tskEnv.get_str',[H.Lookup('tskEnv.args'),v4]);
      if Unary('NOT',H.Lookup('tskEnv.done')).V.Truth then begin
        Builtin('HALT',[H.Lookup('tskEnv.error')]);
      end;
      v8.V.Put(Num(0));
      v9.V.Put(Num(0));
      proc10([]);
      while Bool(Bool(Bool(Binary('<=',v8,Builtin('HIGH',[v4])).V.Truth and Binary('#',v4.V.Item(v8.V.N),Character(0)).V.Truth).V.Truth and Binary('#',v4.V.Item(v8.V.N),TextValue(#32)).V.Truth).V.Truth and Binary('<',v9,Builtin('HIGH',[v1])).V.Truth).V.Truth do begin
        ExCheckpoint;
        v1.V.Item(v9.V.N).V.Put(v4.V.Item(v8.V.N));
        Builtin('INC',[v8]);
        Builtin('INC',[v9]);
      end;
      v1.V.Item(v9.V.N).V.Put(Character(0));
      if Binary('=',v9,Num(0)).V.Truth then begin
        Builtin('HALT',[H.Lookup('defErrors.bad_name')]);
      end;
      proc10([]);
      if Bool(Bool(Binary('<=',v8,Builtin('HIGH',[v4])).V.Truth and Binary('>=',v4.V.Item(v8.V.N),TextValue(#48)).V.Truth).V.Truth and Binary('<=',v4.V.Item(v8.V.N),TextValue(#57)).V.Truth).V.Truth then begin
        v9.V.Put(Binary('-',Builtin('ORD',[v4.V.Item(v8.V.N)]),Builtin('ORD',[TextValue(#48)])));
      end
      else begin
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
      proc10([]);
      if Bool(Binary('<=',v8,Builtin('HIGH',[v4])).V.Truth and Binary('>=',v4.V.Item(v8.V.N),TextValue(#45)).V.Truth).V.Truth then begin
        Builtin('INC',[v8]);
        v6.V.Put(Bool(Binary('<=',v8,Builtin('HIGH',[v4])).V.Truth and Binary('>=',v4.V.Item(v8.V.N),TextValue(#120)).V.Truth));
        v5.V.Put(Bool(Binary('<=',v8,Builtin('HIGH',[v4])).V.Truth and Binary('>=',v4.V.Item(v8.V.N),TextValue(#110)).V.Truth));
        if Bool(v6.V.Truth or v5.V.Truth).V.Truth then begin
          Builtin('INC',[v8]);
        end;
        v6.V.Put(Bool(Bool(Binary('<=',v8,Builtin('HIGH',[v4])).V.Truth and Binary('>=',v4.V.Item(v8.V.N),TextValue(#120)).V.Truth).V.Truth or v6.V.Truth));
        v5.V.Put(Bool(Bool(Binary('<=',v8,Builtin('HIGH',[v4])).V.Truth and Binary('>=',v4.V.Item(v8.V.N),TextValue(#110)).V.Truth).V.Truth or v5.V.Truth));
      end;
      v7.V.Put(H.Call('SIOmBUS.init',[v9]));
      if Binary('#',v7,H.Lookup('defErrors.ok')).V.Truth then begin
        Builtin('HALT',[v7]);
      end;
      v7.V.Put(H.Call('osFiles.define_driver',[v1,TextValue(''),Num(0),H.Lookup('osFiles.tty'),H.Lookup('SIOmBUS.doio')]));
      if Binary('#',v7,H.Lookup('defErrors.ok')).V.Truth then begin
        Builtin('HALT',[v7]);
      end;
      H.Lookup('SIOmBUS.raw_out').V.Put(Unary('NOT',v5));
      if v6.V.Truth then begin
        H.Lookup('SIOmBUS.xon').V.Put(Character(17));
        H.Lookup('SIOmBUS.xoff').V.Put(Character(19));
      end
      else begin
        H.Lookup('SIOmBUS.xon').V.Put(Character(0));
        H.Lookup('SIOmBUS.xoff').V.Put(Character(0));
      end;
    end;
  begin
    Result := nil;
    v1 := Vector(Num(7).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v11 := Scalar('CHAR');
    try
      v1.V.Put(TextValue(''));
      H.Call('tskEnv.final',[Callback(@proc2)]);
      proc3([]);
      H.Call('tskEnv.become_ipr',[]);
      while True do begin
        ExCheckpoint;
        H.Call('SIOmBUS.get',[v11]);
        H.Call('SIOmBUS.put',[v11]);
      end;
    finally
      H.RunFinals;
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['SIOmBUS.doio','SIOmBUS.get','SIOmBUS.init','SIOmBUS.put','SIOmBUS.raw_out','SIOmBUS.stop','SIOmBUS.xoff','SIOmBUS.xon','defErrors.bad_name','defErrors.bad_parm','defErrors.ok','osFiles.define_driver','osFiles.remove_driver','osFiles.tty','tskEnv.args','tskEnv.become_ipr','tskEnv.done','tskEnv.error','tskEnv.final','tskEnv.get_str']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
