unit ExProgramns;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { ns }
  var
    v22: ICell; { start }
    v23: ICell; { f }
    v24: ICell; { l }
    v25: ICell; { p }
    v26: ICell; { nm }
    function proc1(const A: array of ICell): ICell; { io_chk }
    begin
      Result := nil;
      CheckCount(A,0);
      Builtin('ASSERT',[H.Lookup('BIO.done')]);
    end;
    function proc2(const A: array of ICell): ICell; { load }
    var
      v3: ICell; { w }
      v4: ICell; { addr }
      v5: ICell; { sou }
      v6: ICell; { eof }
    begin
      Result := nil;
      CheckCount(A,2);
      v3 := A[0];
      v4 := A[1].V.Clone;
      v5 := H.NewValue('BIO.FILE');
      v6 := Scalar('INTEGER');
      H.Call('BIO.open',[v5,v3,TextValue(#114)]);
      proc1([]);
      v6.V.Put(H.Call('BIO.eof',[v5]));
      Builtin('ASSERT',[Binary('<',v6,Builtin('HIGH',[H.Lookup('ns_bcb.buffer')]))]);
      H.Call('BIO.read',[v5,H.Lookup('ns_bcb.buffer').V.Field('ADR'),v6]);
      proc1([]);
      H.Call('BIO.close',[v5]);
      proc1([]);
      H.Call('Terminal.print',[TextValue(#109#111#118#101#40#37#104#44#37#104#44#37#104#41#92#110),v4,H.Lookup('ns_bcb.buf_ma'),v6]);
      H.Call('ns_bcb.move',[v4,H.Lookup('ns_bcb.buf_ma'),v6]);
    end;
    function proc7(const A: array of ICell): ICell; { exec }
    var
      v8: ICell; { pc }
      v9: ICell; { res }
      v10: ICell; { time }
    begin
      Result := nil;
      CheckCount(A,1);
      v8 := A[0].V.Clone;
      v9 := Scalar('INTEGER');
      v10 := Scalar('INTEGER');
      H.Call('Terminal.print',[TextValue(#99#97#108#108#32#37#36#56#104#92#110),v8]);
      H.Call('ns_bcb.call',[v8,v9,v10]);
      H.Call('Terminal.print',[TextValue(#114#101#115#32#32#37#36#56#104#92#110),v9]);
      H.Call('Terminal.print',[TextValue(#101#120#101#99#117#116#105#111#110#32#116#105#109#101#58#32#37#100#32#109#105#108#105#115#101#99#111#110#100#115#92#110),v10]);
    end;
    function proc11(const A: array of ICell): ICell; { write }
    var
      v12: ICell; { w }
      v13: ICell; { from }
      v14: ICell; { len }
      v15: ICell; { out }
    begin
      Result := nil;
      CheckCount(A,3);
      v12 := A[0];
      v13 := A[1].V.Clone;
      v14 := A[2].V.Clone;
      v15 := H.NewValue('BIO.FILE');
      Builtin('ASSERT',[Binary('<',v14,Builtin('HIGH',[H.Lookup('ns_bcb.buffer')]))]);
      H.Call('Terminal.print',[TextValue(#109#111#118#101#40#37#104#44#37#104#44#37#104#41#92#110),H.Lookup('ns_bcb.buf_ma'),v13,v14]);
      H.Call('ns_bcb.move',[H.Lookup('ns_bcb.buf_ma'),v13,v14]);
      H.Call('BIO.create',[v15,v12,TextValue(#119),Num(0)]);
      proc1([]);
      H.Call('BIO.write',[v15,H.Lookup('ns_bcb.buffer').V.Field('ADR'),v14]);
      proc1([]);
      H.Call('BIO.close',[v15]);
      proc1([]);
    end;
    function proc16(const A: array of ICell): ICell; { prt_word }
    var
      v17: ICell; { n }
      v18: ICell; { mbus }
      v19: ICell; { i }
      tmp20: Integer;
      tmp21: Integer;
    begin
      Result := nil;
      CheckCount(A,1);
      v17 := A[0].V.Clone;
      v18 := Scalar('ADDRESS');
      v19 := Scalar('INTEGER');
      if Bool(Binary('<',v17,Num(0)).V.Truth or Binary('>',v17,Num(1048575)).V.Truth).V.Truth then begin
        Exit;
      end;
      v18.V.Put(Builtin('ADDRESS',[Num(15728640)]));
      H.Call('Terminal.print',[TextValue(#109#98#117#115#32#37#36#56#104#104#32#61#32),v17]);
      v19.V.Put(Num(3));
      tmp20 := Num(0).V.N;
      tmp21 := Unary('-',Num(1)).V.N;
      while InLoop(v19,tmp20,tmp21) do begin
        ExCheckpoint;
        H.Call('Terminal.print',[TextValue(#37#36#50#104),v18.V.Deref.V.Item(Binary('+',v17,v19).V.N)]);
        Advance(v19,tmp21);
      end;
      H.Call('Terminal.print',[TextValue(#92#110)]);
    end;
  begin
    Result := nil;
    v22 := Num(4096);
    v23 := Scalar('INTEGER');
    v24 := Scalar('INTEGER');
    v25 := Scalar('INTEGER');
    v26 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    if Binary('>=',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      H.Call('Strings.print',[v26,TextValue(#37#115#46#101#120#101),H.Lookup('tskArgs.words').V.Item(Num(0).V.N)]);
    end
    else begin
      v26.V.Put(TextValue(''));
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#102)]).V.Truth then begin
      StoreValue(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('free'),Bool(True));
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#118)]).V.Truth then begin
      H.Call('ns_bcb.vis_bcb',[]);
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#110#115#32#45#86#105#115#32#45#76#111#97#100#32#45#101#88#101#99#32#45#87#114#105#116#101#32#119#111#114#100#32#102#61#60#102#114#111#109#62#32#108#61#60#108#101#110#62#92#110)]);
      Builtin('HALT',[]);
    end;
    v23.V.Put(v22);
    v24.V.Put(Num(1));
    if Unary('NOT',H.Call('tskArgs.number',[TextValue(#108),v24])).V.Truth then begin
      v24.V.Put(Num(1));
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#108)]).V.Truth then begin
      proc2([v26,v23]);
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#120)]).V.Truth then begin
      proc7([v23]);
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#119)]).V.Truth then begin
      proc11([v26,v23,v24]);
    end;
    if H.Call('tskArgs.number',[TextValue(#112),v25]).V.Truth then begin
      proc16([v25]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.close','BIO.create','BIO.done','BIO.eof','BIO.open','BIO.read','BIO.write','Strings.print','Terminal.print','ns_bcb.bcb','ns_bcb.buf_ma','ns_bcb.buffer','ns_bcb.call','ns_bcb.move','ns_bcb.vis_bcb','tskArgs.flag','tskArgs.number','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
