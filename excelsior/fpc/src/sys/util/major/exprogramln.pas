unit ExProgramln;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { ln }
  var
    v1: ICell; { qry }
    v2: ICell; { exi }
    v3: ICell; { exc }
    v4: ICell; { ign }
    v5: ICell; { hid }
    v6: ICell; { vis }
    v7: ICell; { sys }
    v8: ICell; { w_aft }
    v9: ICell; { w_bef }
    v10: ICell; { c_aft }
    v11: ICell; { c_bef }
    v12: ICell; { tt }
    v13: ICell; { tree }
    v14: ICell; { patt }
    v15: ICell; { home }
    v16: ICell; { todir }
    v17: ICell; { toname }
    v18: ICell; { all }
    v19: ICell; { skip }
    v20: ICell; { OPEN }
    v21: ICell; { CLOSE }
    v40: ICell; { op_err }
    v88: ICell; { i }
    tmp89: Integer;
    tmp90: Integer;
    function proc22(const A: array of ICell): ICell; { _error }
    var
      v23: ICell; { ec }
      v24: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,2);
      v23 := A[0].V.Clone;
      v24 := A[1];
      H.Call('Terminal.perror',[v23,TextValue(#34#37#115#34#32#37#37#115#92#110),v24]);
      Builtin('HALT',[]);
    end;
    function proc25(const A: array of ICell): ICell; { fw_check }
    var
      v26: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,1);
      v26 := A[0];
      if H.Lookup('fsWalk.done').V.Truth then begin
        Exit;
      end;
      if Binary('#',H.Lookup('fsWalk.error'),H.Lookup('defErrors.bad_parm')).V.Truth then begin
        proc22([H.Lookup('fsWalk.error'),v26]);
      end
      else begin
        H.Call('Terminal.perror',[H.Lookup('fsWalk.error'),TextValue(#34#37#115#34#92#110#37#42#99#94#32#37#37#115#92#110),v26,Binary('+',H.Lookup('fsWalk.pos'),Num(1)),TextValue(#32)]);
      end;
      Builtin('HALT',[]);
    end;
    function proc27(const A: array of ICell): ICell; { check }
    var
      v28: ICell; { fmt }
      v29: ICell; { args }
    begin
      Result := nil;
      CheckCount(A,2);
      v28 := A[0];
      v29 := A[1];
      if H.Lookup('BIO.done').V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),v28,v29]);
      Builtin('HALT',[]);
    end;
    function proc30(const A: array of ICell): ICell; { _print_df }
    var
      v31: ICell; { len }
      v32: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,2);
      v31 := A[0].V.Clone;
      v32 := A[1];
      if Binary('=',v17,TextValue(#47#0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#47#37#45#42#115),v31,v32]);
      end
      else
      if Binary('=',v17,TextValue(#46#0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#45#42#115),v31,v32]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#115#47#37#45#42#115),v17,v31,v32]);
      end;
    end;
    function proc33(const A: array of ICell): ICell; { push_info }
    var
      v34: ICell; { name }
      v35: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v34 := A[0];
      v35 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      if Binary('=',v17,TextValue(#47#0)).V.Truth then begin
        H.Call('Strings.print',[v35,TextValue(#47#37#115),v34]);
      end
      else
      if Binary('=',v17,TextValue(#46#0)).V.Truth then begin
        H.Call('Strings.print',[v35,TextValue(#37#115),v34]);
      end
      else begin
        H.Call('Strings.print',[v35,TextValue(#37#115#47#37#115),v17,v34]);
      end;
      H.Call('tskEnv.put_str',[H.Lookup('tskEnv.info'),v35,Bool(True)]);
    end;
    function proc36(const A: array of ICell): ICell; { query }
    var
      v37: ICell; { name }
      v38: ICell; { ch }
      v39: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,1);
      v37 := A[0];
      v38 := Scalar('CHAR');
      v39 := Scalar('CHAR');
      if Bool(Unary('NOT',v1).V.Truth or Unary('NOT',v12).V.Truth).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      if Binary('<',H.Call('Strings.len',[v37]),Num(16)).V.Truth then begin
        proc30([Num(16),v37]);
      end
      else begin
        proc30([Num(32),v37]);
      end;
      H.Call('Terminal.print',[TextValue(#63)]);
      while True do begin
        ExCheckpoint;
        H.Call('Keyboard.read',[v38]);
        v39.V.Put(Builtin('CAP',[v38]));
        if Bool(Bool(Bool(Bool(Bool(Binary('=',v39,TextValue(#89)).V.Truth or Binary('=',v39,TextValue(#78)).V.Truth).V.Truth or Binary('=',v39,TextValue(#81)).V.Truth).V.Truth or Binary('=',v39,TextValue(#65)).V.Truth).V.Truth or Binary('=',v39,TextValue(#73)).V.Truth).V.Truth or Binary('=',v38,H.Lookup('Keyboard.can')).V.Truth).V.Truth then begin
          Break;
        end;
        H.Call('Keyboard.bell',[Num(1)]);
      end;
      if Binary('=',v38,H.Lookup('Keyboard.can')).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#94#88#92#110)]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#99#92#110),v38]);
      end;
      if Binary('=',v39,TextValue(#81)).V.Truth then begin
        Builtin('HALT',[]);
      end;
      if Binary('=',v39,TextValue(#73)).V.Truth then begin
        v19.V.Put(Bool(True));
      end;
      if Binary('=',v38,TextValue(#65)).V.Truth then begin
        v1.V.Put(Bool(False));
      end;
      if Binary('=',v38,H.Lookup('Keyboard.can')).V.Truth then begin
        v1.V.Put(Bool(False));
        v12.V.Put(Bool(False));
      end;
      if Binary('=',v38,TextValue(#97)).V.Truth then begin
        v18.V.Put(Bool(True));
      end;
      Exit(Bool(Bool(Binary('=',v39,TextValue(#89)).V.Truth or Binary('=',v39,TextValue(#65)).V.Truth).V.Truth or Binary('=',v38,H.Lookup('Keyboard.can')).V.Truth).V.Clone);
    end;
    function proc41(const A: array of ICell): ICell; { open_dir }
    var
      v42: ICell; { dir }
      v43: ICell; { path }
    begin
      Result := nil;
      CheckCount(A,2);
      v42 := A[0];
      v43 := A[1];
      H.Call('BIO.open',[v42,v43,TextValue(#109)]);
      proc27([v40,SequenceOf([v20,v43])]);
      if Binary('=',Binary('*',H.Lookup('BIO.is_dir'),H.Call('BIO.kind',[v42])),Scalar('BITSET')).V.Truth then begin
        proc22([H.Lookup('defErrors.not_dir'),v43]);
      end;
    end;
    function proc44(const A: array of ICell): ICell; { open_to }
    var
      v45: ICell; { to }
      v46: ICell; { make }
    begin
      Result := nil;
      CheckCount(A,2);
      v45 := A[0];
      v46 := A[1].V.Clone;
      if Binary('#',v16,H.Lookup('BIO.null')).V.Truth then begin
        v45.V.Put(v16);
        v17.V.Put(v15);
        Exit;
      end;
      H.Call('fsWalk.substitute',[v13,v15,v17]);
      if Binary('=',v17,TextValue('')).V.Truth then begin
        proc22([H.Lookup('defErrors.bad_name'),v15]);
      end;
      proc41([v45,v17]);
    end;
    function proc47(const A: array of ICell): ICell; { close_to }
    var
      v48: ICell; { to }
    begin
      Result := nil;
      CheckCount(A,1);
      v48 := A[0];
      if Binary('#',v16,H.Lookup('BIO.null')).V.Truth then begin
        v48.V.Put(H.Lookup('BIO.null'));
        Exit;
      end;
      if Binary('=',v48,H.Lookup('BIO.null')).V.Truth then begin
        Exit;
      end;
      H.Call('BIO.close',[v48]);
      proc27([v40,SequenceOf([v21,v17])]);
    end;
    function proc49(const A: array of ICell): ICell; { link }
    var
      v50: ICell; { from }
      v51: ICell; { to }
      v52: ICell; { sname }
      v53: ICell; { dname }
      v54: ICell; { cmas }
      v55: ICell; { o_mode }
      v56: ICell; { sf }
      v57: ICell; { df }
      v60: ICell; { ct }
      v61: ICell; { wt }
      function proc58(const A: array of ICell): ICell; { _try_open }
      begin
        Result := nil;
        CheckCount(A,0);
        if Binary('=',v51,H.Lookup('BIO.null')).V.Truth then begin
          Exit;
        end;
        H.Call('BIO.fopen',[v51,v57,v53,TextValue('')]);
        if Bool(Unary('NOT',H.Lookup('BIO.done')).V.Truth and Binary('#',H.Lookup('BIO.error'),H.Lookup('defErrors.no_entry')).V.Truth).V.Truth then begin
          proc27([v40,SequenceOf([v20,v53])]);
        end;
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          v57.V.Put(H.Lookup('BIO.null'));
          Exit;
        end;
        if Binary('#',Binary('*',H.Lookup('BIO.is_dir'),H.Call('BIO.kind',[v57])),Scalar('BITSET')).V.Truth then begin
          proc22([H.Lookup('defErrors.is_dir'),v53]);
        end;
      end;
      function proc59(const A: array of ICell): ICell; { _close }
      begin
        Result := nil;
        CheckCount(A,0);
        if Binary('#',v56,H.Lookup('BIO.null')).V.Truth then begin
          H.Call('BIO.close',[v56]);
          proc27([v40,SequenceOf([v21,v52])]);
        end;
      end;
    begin
      Result := nil;
      CheckCount(A,6);
      v50 := A[0].V.Clone;
      v51 := A[1];
      v52 := A[2];
      v53 := A[3];
      v54 := A[4];
      v55 := A[5].V.Clone;
      v56 := H.NewValue('BIO.FILE');
      v57 := H.NewValue('BIO.FILE');
      v60 := Scalar('INTEGER');
      v61 := Scalar('INTEGER');
      H.Call('BIO.fopen',[v50,v56,v52,TextValue('')]);
      proc27([v40,SequenceOf([v20,v52])]);
      if Binary('#',Binary('*',Binary('+',H.Lookup('BIO.is_tty'),H.Lookup('BIO.is_spec')),H.Call('BIO.kind',[v56])),Scalar('BITSET')).V.Truth then begin
        proc22([H.Lookup('defErrors.unsuitable'),v52]);
      end;
      if Binary('#',Binary('*',H.Lookup('BIO.is_dir'),H.Call('BIO.kind',[v56])),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      if Bool(Bool(v2.V.Truth or v3.V.Truth).V.Truth and Binary('=',v51,H.Lookup('BIO.null')).V.Truth).V.Truth then begin
        proc44([v51,Bool(False)]);
      end
      else begin
        H.Call('fsWalk.substitute',[v13,v15,v17]);
      end;
      if Bool(v2.V.Truth or v3.V.Truth).V.Truth then begin
        proc58([]);
        if Bool(Bool(v3.V.Truth and Binary('#',v57,H.Lookup('BIO.null')).V.Truth).V.Truth or Bool(v2.V.Truth and Binary('=',v57,H.Lookup('BIO.null')).V.Truth).V.Truth).V.Truth then begin
          proc59([]);
          Exit;
        end;
        if Binary('#',v57,H.Lookup('BIO.null')).V.Truth then begin
          H.Call('BIO.close',[v57]);
          v57.V.Put(H.Lookup('BIO.null'));
          proc27([v40,SequenceOf([v21,v53])]);
        end;
      end;
      H.Call('BIO.get_attr',[v56,H.Lookup('BIO.a_wtime'),v61]);
      proc27([v40,SequenceOf([TextValue(#103#101#116#95#119#116#105#109#101),v52])]);
      H.Call('BIO.get_attr',[v56,H.Lookup('BIO.a_ctime'),v60]);
      proc27([v40,SequenceOf([TextValue(#103#101#116#95#99#116#105#109#101),v52])]);
      if Bool(Bool(Bool(Binary('<',v61,v8).V.Truth or Binary('>',v61,v9).V.Truth).V.Truth or Binary('<',v60,v10).V.Truth).V.Truth or Binary('>',v60,v11).V.Truth).V.Truth then begin
        proc59([]);
        Exit;
      end;
      if H.Call('tskEnv.ipr',[]).V.Truth then begin
        v1.V.Put(Bool(False));
        v12.V.Put(Bool(False));
      end;
      if Unary('NOT',v18).V.Truth then begin
        if Bool(v1.V.Truth and Unary('NOT',proc36([v53])).V.Truth).V.Truth then begin
          proc59([]);
          Exit;
        end;
      end;
      if Bool(v12.V.Truth and Bool(v18.V.Truth or Unary('NOT',v1).V.Truth).V.Truth).V.Truth then begin
        proc30([Num(0),v53]);
        H.Call('Terminal.print',[TextValue(#92#110)]);
      end;
      proc33([v53]);
      if Binary('=',v51,H.Lookup('BIO.null')).V.Truth then begin
        proc44([v51,Bool(True)]);
      end;
      H.Call('BIO.flink',[v51,v56,v53,v54]);
      proc27([v40,SequenceOf([TextValue(#108#105#110#107),v52])]);
      proc59([]);
    end;
    function proc62(const A: array of ICell): ICell; { link_tree }
    var
      v63: ICell; { pat }
      v64: ICell; { to }
      v65: ICell; { mode }
      v66: ICell; { cmask }
      v67: ICell; { sname }
      v68: ICell; { dname }
    begin
      Result := nil;
      CheckCount(A,1);
      v63 := A[0];
      v64 := H.NewValue('BIO.FILE');
      v65 := Scalar('BITSET');
      v66 := Vector(Num(3).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v67 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v68 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      H.Call('fsWalk.walk',[v13,v63,Bool(False)]);
      proc25([v63]);
      while H.Call('fsWalk.next_dir',[v13]).V.Truth do begin
        ExCheckpoint;
        proc25([v63]);
        v64.V.Put(H.Lookup('BIO.null'));
        v18.V.Put(Unary('NOT',v1));
        v19.V.Put(Bool(False));
        H.Call('fsWalk.substitute',[v13,v15,v17]);
        if Binary('=',v17,TextValue('')).V.Truth then begin
          proc22([H.Lookup('defErrors.bad_name'),v15]);
        end;
        H.Call('BIO.open',[v64,v17,TextValue(#109)]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          v64.V.Put(H.Lookup('BIO.null'));
        end;
        while Bool(Unary('NOT',v19).V.Truth and H.Call('fsWalk.next_entry',[v13,v67,v65]).V.Truth).V.Truth do begin
          ExCheckpoint;
          if Bool(Bool(Binary('#',v67,TextValue(#46#46)).V.Truth and Binary('=',Binary('*',H.Lookup('BIO.e_esc'),v65),Scalar('BITSET')).V.Truth).V.Truth and Binary('=',v7,Binary('#',Binary('*',H.Lookup('BIO.e_sys'),v65),Scalar('BITSET'))).V.Truth).V.Truth then begin
            proc25([v67]);
            v66.V.Put(TextValue(''));
            if Bool(Unary('NOT',v6).V.Truth and Bool(v5.V.Truth or Binary('#',Binary('*',v65,H.Lookup('BIO.e_hidden')),Scalar('BITSET')).V.Truth).V.Truth).V.Truth then begin
              v66.V.Put(TextValue(#104));
            end;
            if Binary('=',v14,TextValue('')).V.Truth then begin
              H.Call('Strings.copy',[v68,v67]);
            end
            else begin
              H.Call('fsWalk.substitute',[v13,v14,v68]);
              if Binary('=',v68,TextValue('')).V.Truth then begin
                proc22([H.Lookup('defErrors.bad_name'),v14]);
              end;
            end;
            proc49([H.Call('fsWalk.dir',[v13]),v64,v67,v68,v66,v65]);
          end;
        end;
        proc25([v63]);
        proc47([v64]);
      end;
      proc25([v63]);
      H.Call('fsWalk.dispose',[v13]);
    end;
    function proc69(const A: array of ICell): ICell; { isconst }
    var
      v70: ICell; { s }
      v72: ICell; { i }
      v73: ICell; { ch }
      v74: ICell; { c }
      tmp75: Integer;
      tmp76: Integer;
      function proc71(const A: array of ICell): ICell; { err }
      begin
        Result := nil;
        CheckCount(A,0);
        H.Call('StdIO.print',[TextValue(#105#108#108#101#103#97#108#32#117#115#101#32#111#102#32#36#32#115#105#103#110#92#110)]);
        Builtin('HALT',[Num(1)]);
      end;
    begin
      Result := nil;
      CheckCount(A,1);
      v70 := A[0];
      v72 := Scalar('INTEGER');
      v73 := Scalar('CHAR');
      v74 := Scalar('CHAR');
      v72.V.Put(Num(0));
      tmp75 := Builtin('HIGH',[v70]).V.N;
      tmp76 := Num(1).V.N;
      while InLoop(v72,tmp75,tmp76) do begin
        ExCheckpoint;
        v73.V.Put(v70.V.Item(v72.V.N));
        if Binary('=',v73,Character(0)).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        if Binary('=',v73,TextValue(#36)).V.Truth then begin
          if Bool(Binary('=',v72,Num(0)).V.Truth or Binary('#',v70.V.Item(Binary('-',v72,Num(1)).V.N),TextValue(#92)).V.Truth).V.Truth then begin
            if Binary('>',Binary('+',v72,Num(1)),Builtin('HIGH',[v70])).V.Truth then begin
              proc71([]);
            end;
            v74.V.Put(v70.V.Item(Binary('+',v72,Num(1)).V.N));
            if Bool(Bool(Binary('#',v74,TextValue(#64)).V.Truth and Binary('#',v74,TextValue(#46)).V.Truth).V.Truth and Unary('NOT',Binary('IN',Binary('-',Builtin('ORD',[v74]),Builtin('ORD',[TextValue(#48)])),AddRange(Scalar('BITSET'),Num(0),Num(9)))).V.Truth).V.Truth then begin
              proc71([]);
            end;
            Exit(Bool(False).V.Clone);
          end;
        end;
        Advance(v72,tmp76);
      end;
      Exit(Bool(True).V.Clone);
    end;
    function proc77(const A: array of ICell): ICell; { set_home }
    var
      v78: ICell; { path }
      v79: ICell; { d }
      v80: ICell; { l }
      v81: ICell; { hisc }
      v82: ICell; { pisc }
      v83: ICell; { prim }
    begin
      Result := nil;
      CheckCount(A,1);
      v78 := A[0];
      v79 := H.NewValue('BIO.FILE');
      v80 := Scalar('INTEGER');
      v81 := Scalar('BOOLEAN');
      v82 := Scalar('BOOLEAN');
      v83 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v80.V.Put(H.Call('Strings.len',[v78]));
      if Binary('>=',Binary('+',v80,Num(3)),Builtin('HIGH',[v83])).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#116#111#111#32#108#111#110#103#32#97#114#103#92#110)]);
        Builtin('HALT',[Num(1)]);
      end;
      H.Call('Strings.copy',[v83,v78]);
      if Bool(Binary('>',v80,Num(0)).V.Truth and Binary('=',v83.V.Item(Binary('-',v80,Num(1)).V.N),TextValue(#47)).V.Truth).V.Truth then begin
        H.Call('Strings.app',[v83,TextValue(#36#46)]);
      end;
      H.Call('Strings.copy',[v15,v83]);
      H.Call('BIO.splitpathname',[v15,v14]);
      proc27([v40,SequenceOf([TextValue(#115#112#108#105#116#112#97#116#104),v15])]);
      if Binary('=',v15,TextValue('')).V.Truth then begin
        v15.V.Put(TextValue(#46));
      end;
      v81.V.Put(proc69([v15]));
      v82.V.Put(proc69([v14]));
      v16.V.Put(H.Lookup('BIO.null'));
      if Unary('NOT',v81).V.Truth then begin
        Exit;
      end;
      v17.V.Put(v15);
      proc41([v16,v15]);
      if Bool(Binary('=',v16,H.Lookup('BIO.null')).V.Truth or Unary('NOT',v82).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('BIO.fopen',[v16,v79,v14,TextValue(#109)]);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        Exit;
      end;
      if Binary('#',Binary('*',H.Lookup('BIO.is_dir'),H.Call('BIO.kind',[v79])),Scalar('BITSET')).V.Truth then begin
        H.Call('BIO.close',[v16]);
        v16.V.Put(v79);
        v15.V.Put(v83);
        v14.V.Put(TextValue(''));
        v17.V.Put(v15);
        Exit;
      end;
      H.Call('BIO.close',[v79]);
    end;
    function proc84(const A: array of ICell): ICell; { pusage }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#32#34#108#110#34#32#32#32#102#105#108#101#115#32#108#105#110#107#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#32#32#32#40#99#41#32#75#82#79#78#79#83#92#110#117#115#97#103#101#58#92#110#32#32#32#32#108#110#32#91#45#113#111#120#121#93#32#91#43#72#124#45#72#93#32#123#32#115#111#117#114#99#101#95#116#114#101#101#32#125#32#100#101#115#116#95#116#114#101#101#32#91#116#105#109#101#115#93#92#110#32#32#32#32#108#110#32#91#45#113#111#120#121#93#32#91#43#72#124#45#72#93#32#32#32#115#111#117#114#99#101#95#116#114#101#101#32#91#116#105#109#101#115#93#92#110#116#105#109#101#115#58#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#32#91#97#102#116#101#114#61#116#105#109#101#93#32#91#98#101#102#111#114#101#61#116#105#109#101#93#32#91#99#97#102#116#101#114#61#116#105#109#101#93#32#91#99#98#101#102#111#114#101#61#116#105#109#101#93#92#110#32#32#32#32#116#105#109#101#32#61#32#91#100#100#47#109#109#47#121#121#44#93#91#104#104#58#109#109#91#46#115#93#93#92#110#32#32#32#32#32#32#32#32#32#124#32#91#121#121#35#100#100#35#109#109#44#93#91#104#104#58#109#109#91#46#115#93#93#92#110)]);
      H.Call('StdIO.print',[TextValue(#113#117#101#114#121#58#92#110#32#32#32#32#32#32#32#40#121#124#110#124#113#124#97#124#65#124#105#124#94#88#41#32#61#32#40#89#101#115#124#78#111#124#81#117#105#116#124#97#108#108#124#65#108#108#124#115#107#73#112#124#73#80#82#41#92#110#92#110#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#78#101#100#44#32#74#97#110#32#49#55#32#57#48#92#110)]);
    end;
    function proc85(const A: array of ICell): ICell; { flags }
    var
      v86: ICell; { s }
      v87: ICell; { max }
    begin
      Result := nil;
      CheckCount(A,0);
      v86 := Scalar('STRING');
      v87 := Builtin('MAX',[Scalar('INTEGER')]);
      v1.V.Put(Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#113)])));
      v2.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#111)]));
      v3.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#120)]));
      v5.V.Put(H.Call('tskArgs.flag',[TextValue(#43),TextValue(#72)]));
      v6.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#72)]));
      v7.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#121)]));
      if Bool(v3.V.Truth and v2.V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#105#110#118#97#108#105#100#32#102#108#97#103#39#115#32#99#111#109#98#105#110#97#116#105#111#110#32#45#111#32#45#120#92#110)]);
        Builtin('HALT',[Num(1)]);
      end;
      if Bool(v6.V.Truth and v5.V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#105#110#118#97#108#105#100#32#102#108#97#103#39#115#32#99#111#109#98#105#110#97#116#105#111#110#32#43#72#32#45#72#92#110)]);
        Builtin('HALT',[Num(1)]);
      end;
      if H.Call('tskArgs.string',[TextValue(#97#102#116#101#114),v86]).V.Truth then begin
        H.Call('Time.scan_date',[v8,v86,Bool(False)]);
      end
      else begin
        v8.V.Put(Num(0));
      end;
      if H.Call('tskArgs.string',[TextValue(#98#101#102#111#114#101),v86]).V.Truth then begin
        H.Call('Time.scan_date',[v9,v86,Bool(True)]);
      end
      else begin
        v9.V.Put(v87);
      end;
      if H.Call('tskArgs.string',[TextValue(#99#97#102#116#101#114),v86]).V.Truth then begin
        H.Call('Time.scan_date',[v10,v86,Bool(False)]);
      end
      else begin
        v10.V.Put(Num(0));
      end;
      if H.Call('tskArgs.string',[TextValue(#99#98#101#102#111#114#101),v86]).V.Truth then begin
        H.Call('Time.scan_date',[v11,v86,Bool(True)]);
      end
      else begin
        v11.V.Put(v87);
      end;
      if Bool(Bool(Bool(Binary('<',v11,Num(0)).V.Truth or Binary('<',v10,Num(0)).V.Truth).V.Truth or Binary('<',v9,Num(0)).V.Truth).V.Truth or Binary('<',v8,Num(0)).V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#105#108#108#101#103#97#108#32#116#105#109#101#32#115#112#101#99#105#102#105#99#97#116#105#111#110#92#110)]);
        Builtin('HALT',[Num(1)]);
      end;
      if Bool(Binary('<',v11,v10).V.Truth or Binary('<',v9,v8).V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#105#110#118#97#108#105#100#32#116#105#109#101#32#114#97#110#103#101)]);
        Builtin('HALT',[Num(1)]);
      end;
      if H.Call('tskEnv.ipr',[]).V.Truth then begin
        v1.V.Put(Bool(False));
        v12.V.Put(Bool(False));
      end;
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
    v8 := Scalar('INTEGER');
    v9 := Scalar('INTEGER');
    v10 := Scalar('INTEGER');
    v11 := Scalar('INTEGER');
    v12 := Scalar('BOOLEAN');
    v13 := H.NewValue('fsWalk.TREE');
    v14 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v15 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v16 := H.NewValue('BIO.FILE');
    v17 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v18 := Scalar('BOOLEAN');
    v19 := Scalar('BOOLEAN');
    v20 := TextValue(#111#112#101#110);
    v21 := TextValue(#99#108#111#115#101);
    v40 := TextValue(#37#115#40#34#37#115#34#41#32#37#37#115#92#110);
    v88 := Scalar('INTEGER');
    v12.V.Put(H.Call('StdIO.is_tty',[H.Lookup('StdIO.out')]));
    if Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      proc84([]);
      Builtin('HALT',[]);
    end;
    proc85([]);
    if Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(1)).V.Truth then begin
      proc77([TextValue(#46)]);
      proc62([H.Lookup('tskArgs.words').V.Item(Num(0).V.N)]);
    end
    else begin
      proc77([H.Lookup('tskArgs.words').V.Item(Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N)]);
      v88.V.Put(Num(0));
      tmp89 := Binary('-',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(1)).V.N;
      tmp90 := Num(1).V.N;
      while InLoop(v88,tmp89,tmp90) do begin
        ExCheckpoint;
        proc62([H.Lookup('tskArgs.words').V.Item(v88.V.N)]);
        Advance(v88,tmp90);
      end;
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.a_ctime','BIO.a_wtime','BIO.close','BIO.done','BIO.e_esc','BIO.e_hidden','BIO.e_sys','BIO.error','BIO.flink','BIO.fopen','BIO.get_attr','BIO.is_dir','BIO.is_spec','BIO.is_tty','BIO.kind','BIO.null','BIO.open','BIO.splitpathname','Keyboard.bell','Keyboard.can','Keyboard.read','StdIO.is_tty','StdIO.out','StdIO.print','Strings.app','Strings.copy','Strings.len','Strings.print','Terminal.perror','Terminal.print','Time.scan_date','defErrors.bad_name','defErrors.bad_parm','defErrors.is_dir','defErrors.no_entry','defErrors.not_dir','defErrors.unsuitable','fsWalk.TREE','fsWalk.dir','fsWalk.dispose','fsWalk.done','fsWalk.error','fsWalk.next_dir','fsWalk.next_entry','fsWalk.pos','fsWalk.substitute','fsWalk.walk','tskArgs.flag','tskArgs.string','tskArgs.words','tskEnv.info','tskEnv.ipr','tskEnv.put_str']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
