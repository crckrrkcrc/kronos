unit ExProgramrm;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { rm }
  var
    v1: ICell; { dirs }
    v2: ICell; { qry }
    v3: ICell; { vrbs }
    v4: ICell; { TREE }
    v5: ICell; { all }
    v6: ICell; { skip }
    v7: ICell; { tchk }
    v8: ICell; { sys }
    v9: ICell; { dev }
    v10: ICell; { w_aft }
    v11: ICell; { w_bef }
    v12: ICell; { c_aft }
    v13: ICell; { c_bef }
    v14: ICell; { dname }
    v15: ICell; { op_err }
    v53: ICell; { i }
    tmp54: Integer;
    tmp55: Integer;
    function proc16(const A: array of ICell): ICell; { fw_error }
    var
      v17: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,1);
      v17 := A[0];
      if Binary('#',H.Lookup('fsWalk.error'),H.Lookup('defErrors.bad_parm')).V.Truth then begin
        H.Call('Terminal.perror',[H.Lookup('fsWalk.error'),TextValue(#34#37#115#34#32#37#37#115#92#110),v17]);
      end
      else begin
        H.Call('Terminal.perror',[H.Lookup('fsWalk.error'),TextValue(#34#37#115#34#92#110#37#42#99#94#32#37#37#115#92#110),v17,Binary('+',H.Lookup('fsWalk.pos'),Num(1)),TextValue(#32)]);
      end;
    end;
    function proc18(const A: array of ICell): ICell; { bio_error }
    var
      v19: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,1);
      v19 := A[0];
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#34#37#115#34#32#37#37#115#92#110),v19]);
    end;
    function proc20(const A: array of ICell): ICell; { check }
    var
      v21: ICell; { fmt }
      v22: ICell; { args }
    begin
      Result := nil;
      CheckCount(A,2);
      v21 := A[0];
      v22 := A[1];
      if H.Lookup('BIO.done').V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),v21,v22]);
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    function proc23(const A: array of ICell): ICell; { print }
    var
      v24: ICell; { len }
      v25: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,2);
      v24 := A[0].V.Clone;
      v25 := A[1];
      if Binary('=',v14,TextValue(#47#0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#47#37#45#42#115),v24,v25]);
      end
      else
      if Binary('=',v14,TextValue(#46#0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#45#42#115),v24,v25]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#115#47#37#45#42#115),v14,v24,v25]);
      end;
    end;
    function proc26(const A: array of ICell): ICell; { ALL }
    var
      v27: ICell; { ch }
      v28: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,0);
      v27 := Scalar('CHAR');
      v28 := Scalar('CHAR');
      H.Call('Terminal.print',[TextValue(#65#108#108#32#102#105#108#101#115#32#97#116#32#65#108#108#32#100#105#114#101#99#116#111#114#105#101#115#59#32#97#114#101#32#121#111#117#32#114#101#97#108#121#32#115#117#114#101#63)]);
      while True do begin
        ExCheckpoint;
        H.Call('Keyboard.read',[v27]);
        v28.V.Put(Builtin('CAP',[v27]));
        if Binary('=',v28,TextValue(#78)).V.Truth then begin
          v2.V.Put(Bool(True));
          Break;
        end;
        if Binary('=',v28,TextValue(#89)).V.Truth then begin
          v2.V.Put(Bool(False));
          Break;
        end;
        H.Call('Keyboard.bell',[Num(1)]);
      end;
      H.Call('Terminal.print',[TextValue(#37#99#92#110),v27]);
    end;
    function proc29(const A: array of ICell): ICell; { query }
    var
      v30: ICell; { name }
      v31: ICell; { ch }
      v32: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,1);
      v30 := A[0];
      v31 := Scalar('CHAR');
      v32 := Scalar('CHAR');
      if v5.V.Truth then begin
        if v3.V.Truth then begin
          proc23([H.Call('Strings.len',[v30]),v30]);
          H.Call('Terminal.print',[TextValue(#92#110)]);
        end;
        Exit(Bool(True).V.Clone);
      end;
      if Binary('<',H.Call('Strings.len',[v30]),Num(16)).V.Truth then begin
        proc23([Num(16),v30]);
      end
      else begin
        proc23([Num(32),v30]);
      end;
      H.Call('Terminal.print',[TextValue(#63)]);
      while True do begin
        ExCheckpoint;
        H.Call('Keyboard.read',[v31]);
        v32.V.Put(Builtin('CAP',[v31]));
        if Bool(Bool(Bool(Bool(Bool(Binary('=',v32,TextValue(#89)).V.Truth or Binary('=',v32,TextValue(#78)).V.Truth).V.Truth or Binary('=',v32,TextValue(#81)).V.Truth).V.Truth or Binary('=',v32,TextValue(#65)).V.Truth).V.Truth or Binary('=',v32,TextValue(#73)).V.Truth).V.Truth or Binary('=',v31,H.Lookup('Keyboard.can')).V.Truth).V.Truth then begin
          Break;
        end;
        H.Call('Keyboard.bell',[Num(1)]);
      end;
      if Binary('=',v31,H.Lookup('Keyboard.can')).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#94#88#92#110)]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#99#92#110),v31]);
      end;
      if Binary('=',v32,TextValue(#81)).V.Truth then begin
        Builtin('HALT',[]);
      end;
      if Binary('=',v32,TextValue(#73)).V.Truth then begin
        v6.V.Put(Bool(True));
      end;
      if Binary('=',v31,TextValue(#65)).V.Truth then begin
        proc26([]);
      end;
      if Bool(Binary('=',v31,H.Lookup('Keyboard.can')).V.Truth and v2.V.Truth).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#114#101#109#111#118#101#32#115#116#111#112#112#101#100#59#32#97#118#97#105#108#97#98#108#101#32#111#110#108#121#32#119#105#116#104#32#45#113#32#102#108#97#103#92#110)]);
        Builtin('HALT',[]);
      end;
      if Binary('=',v31,H.Lookup('Keyboard.can')).V.Truth then begin
        v3.V.Put(Bool(False));
      end;
      if Binary('=',v31,TextValue(#97)).V.Truth then begin
        v5.V.Put(Bool(True));
      end;
      Exit(Bool(Bool(Binary('=',v32,TextValue(#89)).V.Truth or Binary('=',v32,TextValue(#65)).V.Truth).V.Truth or Binary('=',v31,H.Lookup('Keyboard.can')).V.Truth).V.Clone);
    end;
    function proc33(const A: array of ICell): ICell; { out_of_time }
    var
      v34: ICell; { f }
      v35: ICell; { name }
      v36: ICell; { t }
    begin
      Result := nil;
      CheckCount(A,2);
      v34 := A[0].V.Clone;
      v35 := A[1];
      v36 := Scalar('INTEGER');
      H.Call('BIO.get_attr',[v34,H.Lookup('BIO.a_wtime'),v36]);
      proc20([v15,SequenceOf([TextValue(#103#101#116#95#119#116#105#109#101),v35])]);
      if Bool(Binary('<',v36,v10).V.Truth or Binary('>',v36,v11).V.Truth).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      H.Call('BIO.get_attr',[v34,H.Lookup('BIO.a_ctime'),v36]);
      proc20([v15,SequenceOf([TextValue(#103#101#116#95#99#116#105#109#101),v35])]);
      if Bool(Binary('<',v36,v12).V.Truth or Binary('>',v36,v13).V.Truth).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function proc37(const A: array of ICell): ICell; { rm_one }
    var
      v38: ICell; { dir }
      v39: ICell; { name }
      v40: ICell; { f }
      v41: ICell; { pass }
    begin
      Result := nil;
      CheckCount(A,2);
      v38 := A[0].V.Clone;
      v39 := A[1];
      v40 := H.NewValue('BIO.FILE');
      v41 := Scalar('BOOLEAN');
      if v1.V.Truth then begin
        H.Call('BIO.fopen',[v38,v40,v39,TextValue('')]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          Exit;
        end;
        v41.V.Put(Bool(Binary('=',Binary('*',H.Lookup('BIO.is_dir'),H.Call('BIO.kind',[v40])),Scalar('BITSET')).V.Truth or Binary('#',H.Call('BIO.eof',[v40]),Num(64)).V.Truth));
        if v41.V.Truth then begin
          H.Call('BIO.close',[v40]);
          Exit;
        end;
        if proc33([v40,v39]).V.Truth then begin
          H.Call('BIO.close',[v40]);
          Exit;
        end;
        H.Call('BIO.close',[v40]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          Exit;
        end;
      end
      else
      if v7.V.Truth then begin
        H.Call('BIO.fopen',[v38,v40,v39,TextValue('')]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          Exit;
        end;
        if proc33([v40,v39]).V.Truth then begin
          Exit;
        end;
        H.Call('BIO.close',[v40]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          Exit;
        end;
      end;
      if H.Call('tskEnv.ipr',[]).V.Truth then begin
        v2.V.Put(Bool(False));
        v3.V.Put(Bool(False));
      end;
      if v2.V.Truth then begin
        if Unary('NOT',proc29([v39])).V.Truth then begin
          Exit;
        end;
      end
      else
      if v3.V.Truth then begin
        proc23([H.Call('Strings.len',[v39]),v39]);
        H.Call('Terminal.print',[TextValue(#92#110)]);
      end;
      H.Call('BIO.funlink',[v38,v39]);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        proc18([v39]);
      end;
    end;
    function proc42(const A: array of ICell): ICell; { rm_tree }
    var
      v43: ICell; { patt }
      v44: ICell; { dir }
      v45: ICell; { mode }
      v46: ICell; { tree }
      v47: ICell; { name }
      v48: ICell; { len }
    begin
      Result := nil;
      CheckCount(A,1);
      v43 := A[0];
      v44 := H.NewValue('BIO.FILE');
      v45 := Scalar('BITSET');
      v46 := H.NewValue('fsWalk.TREE');
      v47 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v48 := Scalar('INTEGER');
      v48.V.Put(H.Call('Strings.len',[v43]));
      H.Call('fsWalk.walk',[v46,v43,Bool(False)]);
      if Unary('NOT',H.Lookup('fsWalk.done')).V.Truth then begin
        proc16([v43]);
        Builtin('HALT',[H.Lookup('fsWalk.error')]);
      end;
      while H.Call('fsWalk.next_dir',[v46]).V.Truth do begin
        ExCheckpoint;
        if Unary('NOT',H.Lookup('fsWalk.done')).V.Truth then begin
          proc16([v43]);
        end;
        H.Call('fsWalk.dpath',[v46,v14]);
        v5.V.Put(Bool(False));
        v6.V.Put(Bool(False));
        v44.V.Put(H.Call('fsWalk.dir',[v46]));
        while Bool(H.Call('fsWalk.next_entry',[v46,v47,v45]).V.Truth and Unary('NOT',v6).V.Truth).V.Truth do begin
          ExCheckpoint;
          if Unary('NOT',H.Lookup('fsWalk.done')).V.Truth then begin
            proc16([v47]);
          end;
          if Bool(Bool(Bool(Binary('#',v47,TextValue(#46#46)).V.Truth and Bool(v4.V.Truth or Binary('=',v1,Binary('#',Binary('*',H.Lookup('BIO.e_dir'),v45),Scalar('BITSET'))).V.Truth).V.Truth).V.Truth and Binary('=',v8,Binary('#',Binary('*',H.Lookup('BIO.e_sys'),v45),Scalar('BITSET'))).V.Truth).V.Truth and Binary('=',v9,Binary('#',Binary('*',H.Lookup('BIO.e_esc'),v45),Scalar('BITSET'))).V.Truth).V.Truth then begin
            proc37([v44,v47]);
          end;
        end;
        if Unary('NOT',H.Lookup('fsWalk.done')).V.Truth then begin
          proc16([v43]);
        end;
      end;
      if Unary('NOT',H.Lookup('fsWalk.done')).V.Truth then begin
        proc16([v43]);
      end;
      H.Call('fsWalk.dispose',[v46]);
    end;
    function proc49(const A: array of ICell): ICell; { flags }
    var
      v50: ICell; { max }
      v51: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,0);
      v50 := Builtin('MAX',[Scalar('INTEGER')]);
      v51 := Scalar('STRING');
      v1.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#100)]));
      v2.V.Put(Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#113)])));
      v3.V.Put(Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#108)])));
      v8.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#121)]));
      v9.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#122)]));
      v4.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#84)]));
      if H.Call('tskArgs.string',[TextValue(#97#102#116#101#114),v51]).V.Truth then begin
        H.Call('Time.scan_date',[v10,v51,Bool(False)]);
      end
      else begin
        v10.V.Put(Num(0));
      end;
      if H.Call('tskArgs.string',[TextValue(#98#101#102#111#114#101),v51]).V.Truth then begin
        H.Call('Time.scan_date',[v11,v51,Bool(True)]);
      end
      else begin
        v11.V.Put(v50);
      end;
      if H.Call('tskArgs.string',[TextValue(#99#97#102#116#101#114),v51]).V.Truth then begin
        H.Call('Time.scan_date',[v12,v51,Bool(False)]);
      end
      else begin
        v12.V.Put(Num(0));
      end;
      if H.Call('tskArgs.string',[TextValue(#99#98#101#102#111#114#101),v51]).V.Truth then begin
        H.Call('Time.scan_date',[v13,v51,Bool(True)]);
      end
      else begin
        v13.V.Put(v50);
      end;
      if Bool(Bool(Bool(Binary('<',v13,Num(0)).V.Truth or Binary('<',v12,Num(0)).V.Truth).V.Truth or Binary('<',v11,Num(0)).V.Truth).V.Truth or Binary('<',v10,Num(0)).V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#105#108#108#101#103#97#108#32#116#105#109#101#32#115#112#101#99#105#102#105#99#97#116#105#111#110#92#110)]);
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
      v7.V.Put(Bool(Bool(Bool(Binary('#',v10,Num(0)).V.Truth or Binary('#',v12,Num(0)).V.Truth).V.Truth or Binary('#',v11,v50).V.Truth).V.Truth or Binary('#',v13,v50).V.Truth));
      if Bool(Binary('<',v13,v12).V.Truth or Binary('<',v11,v10).V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#105#110#118#97#108#105#100#32#116#105#109#101#32#114#97#110#103#101)]);
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
      if Bool(H.Call('tskEnv.ipr',[]).V.Truth and v2.V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#92#110#114#109#58#32#45#113#32#107#101#121#32#99#97#110#32#110#111#116#32#98#101#32#111#109#109#105#116#101#100#32#105#110#32#105#110#100#101#112#101#110#100#101#110#116#32#114#117#110#32#109#111#100#101#92#110)]);
        Builtin('HALT',[]);
      end;
      if H.Call('tskEnv.ipr',[]).V.Truth then begin
        v3.V.Put(Bool(False));
      end;
    end;
    function proc52(const A: array of ICell): ICell; { pusage }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#34#114#109#34#32#32#114#101#109#111#118#101#32#102#105#108#101#115#32#116#114#101#101#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#40#99#41#32#75#82#79#78#79#83#92#110#117#115#97#103#101#58#92#110#32#32#32#114#109#32#91#45#113#84#100#121#122#108#93#32#123#102#105#108#101#95#116#114#101#101#125#32#91#116#105#109#101#115#93#92#110#116#105#109#101#115#58#92#110#32#32#32#32#91#97#102#116#101#114#61#116#105#109#101#93#32#91#98#101#102#111#114#101#61#116#105#109#101#93#32#91#99#97#102#116#101#114#61#116#105#109#101#93#32#91#99#98#101#102#111#114#101#61#116#105#109#101#93#92#110#32#32#32#32#116#105#109#101#32#61#32#91#100#100#47#109#109#47#121#121#44#93#91#104#104#58#109#109#91#46#115#93#93#92#110#32#32#32#32#32#32#32#32#32#124#32#91#121#121#35#100#100#35#109#109#44#93#91#104#104#58#109#109#91#46#115#93#93#92#110)]);
      H.Call('StdIO.print',[TextValue(#113#117#101#114#121#58#92#110#32#32#32#32#32#32#32#40#121#124#110#124#113#124#97#124#65#124#105#124#94#88#41#32#61#32#40#89#101#115#124#78#111#124#81#117#105#116#124#97#108#108#124#65#108#108#124#115#107#73#112#124#73#80#82#41#92#110#92#110#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#76#101#111#112#111#108#100#44#32#68#101#99#32#49#56#32#56#57#92#110)]);
    end;
  begin
    Result := nil;
    v1 := Scalar('BOOLEAN');
    v2 := Scalar('BOOLEAN');
    v3 := Scalar('BOOLEAN');
    v4 := Scalar('BOOLEAN');
    v5 := Scalar('BOOLEAN');
    v6 := Scalar('BOOLEAN');
    v7 := Scalar('BOOLEAN');
    v8 := Scalar('BOOLEAN');
    v9 := Scalar('BOOLEAN');
    v10 := Scalar('INTEGER');
    v11 := Scalar('INTEGER');
    v12 := Scalar('INTEGER');
    v13 := Scalar('INTEGER');
    v14 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v15 := TextValue(#37#115#40#34#37#115#34#41#32#37#37#115#92#110);
    v53 := Scalar('INTEGER');
    if Bool(Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth or H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth).V.Truth then begin
      proc52([]);
      Builtin('HALT',[]);
    end;
    proc49([]);
    v53.V.Put(Num(0));
    tmp54 := Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N;
    tmp55 := Num(1).V.N;
    while InLoop(v53,tmp54,tmp55) do begin
      ExCheckpoint;
      proc42([H.Lookup('tskArgs.words').V.Item(v53.V.N)]);
      Advance(v53,tmp55);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.a_ctime','BIO.a_wtime','BIO.close','BIO.done','BIO.e_dir','BIO.e_esc','BIO.e_sys','BIO.eof','BIO.error','BIO.fopen','BIO.funlink','BIO.get_attr','BIO.is_dir','BIO.kind','Keyboard.bell','Keyboard.can','Keyboard.read','StdIO.print','Strings.len','Terminal.perror','Terminal.print','Time.scan_date','defErrors.bad_parm','fsWalk.TREE','fsWalk.dir','fsWalk.dispose','fsWalk.done','fsWalk.dpath','fsWalk.error','fsWalk.next_dir','fsWalk.next_entry','fsWalk.pos','fsWalk.walk','tskArgs.flag','tskArgs.string','tskArgs.words','tskEnv.ipr']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
