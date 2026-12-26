unit ExProgrammv;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { mv }
  var
    v1: ICell; { qry }
    v2: ICell; { exi }
    v3: ICell; { exc }
    v4: ICell; { ign }
    v5: ICell; { dir }
    v6: ICell; { hid }
    v7: ICell; { vis }
    v8: ICell; { sys }
    v9: ICell; { w_aft }
    v10: ICell; { w_bef }
    v11: ICell; { c_aft }
    v12: ICell; { c_bef }
    v13: ICell; { tt }
    v14: ICell; { tree }
    v15: ICell; { patt }
    v16: ICell; { home }
    v17: ICell; { todir }
    v18: ICell; { toname }
    v19: ICell; { all }
    v20: ICell; { skip }
    v21: ICell; { OPEN }
    v22: ICell; { CLOSE }
    v41: ICell; { op_err }
    v98: ICell; { i }
    tmp99: Integer;
    tmp100: Integer;
    function proc23(const A: array of ICell): ICell; { _error }
    var
      v24: ICell; { ec }
      v25: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,2);
      v24 := A[0].V.Clone;
      v25 := A[1];
      H.Call('Terminal.perror',[v24,TextValue(#34#37#115#34#32#37#37#115#92#110),v25]);
      Builtin('HALT',[v24]);
    end;
    function proc26(const A: array of ICell): ICell; { fw_check }
    var
      v27: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,1);
      v27 := A[0];
      if H.Lookup('fsWalk.done').V.Truth then begin
        Exit;
      end;
      if Binary('#',H.Lookup('fsWalk.error'),H.Lookup('defErrors.bad_parm')).V.Truth then begin
        proc23([H.Lookup('fsWalk.error'),v27]);
      end
      else begin
        H.Call('Terminal.perror',[H.Lookup('fsWalk.error'),TextValue(#92#114#34#37#115#34#92#110#37#42#99#94#32#37#37#115#92#110),v27,Binary('+',H.Lookup('fsWalk.pos'),Num(1)),TextValue(#32)]);
      end;
      Builtin('HALT',[H.Lookup('fsWalk.error')]);
    end;
    function proc28(const A: array of ICell): ICell; { check }
    var
      v29: ICell; { fmt }
      v30: ICell; { args }
    begin
      Result := nil;
      CheckCount(A,2);
      v29 := A[0];
      v30 := A[1];
      if H.Lookup('BIO.done').V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),v29,v30]);
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    function proc31(const A: array of ICell): ICell; { _print_df }
    var
      v32: ICell; { len }
      v33: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,2);
      v32 := A[0].V.Clone;
      v33 := A[1];
      if Binary('=',v18,TextValue(#47#0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#47#37#45#42#115),v32,v33]);
      end
      else
      if Binary('=',v18,TextValue(#46#0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#45#42#115),v32,v33]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#115#47#37#45#42#115),v18,v32,v33]);
      end;
    end;
    function proc34(const A: array of ICell): ICell; { push_info }
    var
      v35: ICell; { name }
      v36: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v35 := A[0];
      v36 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      if Binary('=',v18,TextValue(#47#0)).V.Truth then begin
        H.Call('Strings.print',[v36,TextValue(#47#37#115),v35]);
      end
      else
      if Binary('=',v18,TextValue(#46#0)).V.Truth then begin
        H.Call('Strings.print',[v36,TextValue(#37#115),v35]);
      end
      else begin
        H.Call('Strings.print',[v36,TextValue(#37#115#47#37#115),v18,v35]);
      end;
      H.Call('tskEnv.put_str',[H.Lookup('tskEnv.info'),v36,Bool(True)]);
    end;
    function proc37(const A: array of ICell): ICell; { query }
    var
      v38: ICell; { name }
      v39: ICell; { ch }
      v40: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,1);
      v38 := A[0];
      v39 := Scalar('CHAR');
      v40 := Scalar('CHAR');
      if Bool(Unary('NOT',v1).V.Truth or Unary('NOT',v13).V.Truth).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      if Binary('<',H.Call('Strings.len',[v38]),Num(16)).V.Truth then begin
        proc31([Num(16),v38]);
      end
      else begin
        proc31([Num(32),v38]);
      end;
      H.Call('Terminal.print',[TextValue(#63)]);
      while True do begin
        ExCheckpoint;
        H.Call('Keyboard.read',[v39]);
        v40.V.Put(Builtin('CAP',[v39]));
        if Bool(Bool(Bool(Bool(Bool(Binary('=',v40,TextValue(#89)).V.Truth or Binary('=',v40,TextValue(#78)).V.Truth).V.Truth or Binary('=',v40,TextValue(#81)).V.Truth).V.Truth or Binary('=',v40,TextValue(#65)).V.Truth).V.Truth or Binary('=',v40,TextValue(#73)).V.Truth).V.Truth or Binary('=',v39,H.Lookup('Keyboard.can')).V.Truth).V.Truth then begin
          Break;
        end;
        H.Call('Keyboard.bell',[Num(1)]);
      end;
      if Binary('=',v39,H.Lookup('Keyboard.can')).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#94#88#92#110)]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#99#92#110),v39]);
      end;
      if Binary('=',v40,TextValue(#81)).V.Truth then begin
        Builtin('HALT',[]);
      end;
      if Binary('=',v40,TextValue(#73)).V.Truth then begin
        v20.V.Put(Bool(True));
      end;
      if Binary('=',v39,TextValue(#65)).V.Truth then begin
        v1.V.Put(Bool(False));
      end;
      if Binary('=',v39,H.Lookup('Keyboard.can')).V.Truth then begin
        v1.V.Put(Bool(False));
        v13.V.Put(Bool(False));
      end;
      if Binary('=',v39,TextValue(#97)).V.Truth then begin
        v19.V.Put(Bool(True));
      end;
      Exit(Bool(Bool(Binary('=',v40,TextValue(#89)).V.Truth or Binary('=',v40,TextValue(#65)).V.Truth).V.Truth or Binary('=',v39,H.Lookup('Keyboard.can')).V.Truth).V.Clone);
    end;
    function proc42(const A: array of ICell): ICell; { open_dir }
    var
      v43: ICell; { dir }
      v44: ICell; { path }
    begin
      Result := nil;
      CheckCount(A,2);
      v43 := A[0];
      v44 := A[1];
      H.Call('BIO.open',[v43,v44,TextValue(#109)]);
      proc28([v41,SequenceOf([v21,v44])]);
      if Binary('=',Binary('*',H.Lookup('BIO.is_dir'),H.Call('BIO.kind',[v43])),Scalar('BITSET')).V.Truth then begin
        proc23([H.Lookup('defErrors.not_dir'),v44]);
      end;
    end;
    function proc45(const A: array of ICell): ICell; { open_to }
    var
      v46: ICell; { to }
      v47: ICell; { make }
    begin
      Result := nil;
      CheckCount(A,2);
      v46 := A[0];
      v47 := A[1].V.Clone;
      if Binary('#',v17,H.Lookup('BIO.null')).V.Truth then begin
        v46.V.Put(v17);
        v18.V.Put(v16);
        Exit;
      end;
      H.Call('fsWalk.substitute',[v14,v16,v18]);
      if Binary('=',v18,TextValue('')).V.Truth then begin
        proc23([H.Lookup('defErrors.bad_name'),v16]);
      end;
      proc42([v46,v18]);
    end;
    function proc48(const A: array of ICell): ICell; { close_to }
    var
      v49: ICell; { to }
    begin
      Result := nil;
      CheckCount(A,1);
      v49 := A[0];
      if Binary('#',v17,H.Lookup('BIO.null')).V.Truth then begin
        v49.V.Put(H.Lookup('BIO.null'));
        Exit;
      end;
      if Binary('=',v49,H.Lookup('BIO.null')).V.Truth then begin
        Exit;
      end;
      H.Call('BIO.close',[v49]);
      proc28([v41,SequenceOf([v22,v18])]);
    end;
    function proc50(const A: array of ICell): ICell; { relink }
    var
      v51: ICell; { from }
      v52: ICell; { sname }
      v53: ICell; { to }
      v54: ICell; { sf }
      v55: ICell; { dname }
      v56: ICell; { cmas }
      v57: ICell; { o_mode }
      v58: ICell; { o_mas }
    begin
      Result := nil;
      CheckCount(A,7);
      v51 := A[0].V.Clone;
      v52 := A[1];
      v53 := A[2];
      v54 := A[3];
      v55 := A[4].V.Clone;
      v56 := A[5].V.Clone;
      v57 := A[6].V.Clone;
      v58 := Vector(Num(3).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      H.Call('BIO.funlink',[v51,v52]);
      proc28([v41,SequenceOf([TextValue(#117#110#108#105#110#107),v52])]);
      H.Call('BIO.flink',[v53,v54,v55,v56]);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        H.Call('Terminal.perror',[H.Lookup('BIO.error'),v41,TextValue(#108#105#110#107),v55]);
        if Binary('#',Binary('*',H.Lookup('BIO.e_hidden'),v57),Scalar('BITSET')).V.Truth then begin
          v58.V.Put(TextValue(#104));
        end
        else begin
          v58.V.Put(TextValue(''));
        end;
        H.Call('BIO.flink',[v51,v54,v52,v58]);
        proc28([v41,SequenceOf([TextValue(#108#105#110#107),v52])]);
      end;
    end;
    function proc59(const A: array of ICell): ICell; { move }
    var
      v60: ICell; { from }
      v61: ICell; { to }
      v62: ICell; { sname }
      v63: ICell; { dname }
      v64: ICell; { cmas }
      v65: ICell; { o_mode }
      v66: ICell; { sf }
      v67: ICell; { df }
      v70: ICell; { ct }
      v71: ICell; { wt }
      function proc68(const A: array of ICell): ICell; { _try_open }
      begin
        Result := nil;
        CheckCount(A,0);
        if Binary('=',v61,H.Lookup('BIO.null')).V.Truth then begin
          Exit;
        end;
        H.Call('BIO.fopen',[v61,v67,v63,TextValue('')]);
        if Bool(Unary('NOT',H.Lookup('BIO.done')).V.Truth and Binary('#',H.Lookup('BIO.error'),H.Lookup('defErrors.no_entry')).V.Truth).V.Truth then begin
          proc28([v41,SequenceOf([v21,v63])]);
        end;
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          v67.V.Put(H.Lookup('BIO.null'));
          Exit;
        end;
        if Binary('#',Binary('*',H.Lookup('BIO.is_dir'),H.Call('BIO.kind',[v67])),Scalar('BITSET')).V.Truth then begin
          proc23([H.Lookup('defErrors.is_dir'),v63]);
        end;
      end;
      function proc69(const A: array of ICell): ICell; { _close }
      begin
        Result := nil;
        CheckCount(A,0);
        if Binary('#',v66,H.Lookup('BIO.null')).V.Truth then begin
          H.Call('BIO.close',[v66]);
          proc28([v41,SequenceOf([v22,v62])]);
        end;
      end;
    begin
      Result := nil;
      CheckCount(A,6);
      v60 := A[0].V.Clone;
      v61 := A[1];
      v62 := A[2];
      v63 := A[3];
      v64 := A[4];
      v65 := A[5].V.Clone;
      v66 := H.NewValue('BIO.FILE');
      v67 := H.NewValue('BIO.FILE');
      v70 := Scalar('INTEGER');
      v71 := Scalar('INTEGER');
      H.Call('BIO.fopen',[v60,v66,v62,TextValue('')]);
      proc28([v41,SequenceOf([v21,v62])]);
      if Binary('#',Binary('*',Binary('+',H.Lookup('BIO.is_tty'),H.Lookup('BIO.is_spec')),H.Call('BIO.kind',[v66])),Scalar('BITSET')).V.Truth then begin
        proc23([H.Lookup('defErrors.unsuitable'),v62]);
      end;
      if Bool(Binary('#',Binary('*',H.Lookup('BIO.is_dir'),H.Call('BIO.kind',[v66])),Scalar('BITSET')).V.Truth and Unary('NOT',v5).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(Bool(v2.V.Truth or v3.V.Truth).V.Truth and Binary('=',v61,H.Lookup('BIO.null')).V.Truth).V.Truth then begin
        proc45([v61,Bool(False)]);
      end
      else begin
        H.Call('fsWalk.substitute',[v14,v16,v18]);
      end;
      if Bool(v2.V.Truth or v3.V.Truth).V.Truth then begin
        proc68([]);
        if Bool(Bool(v3.V.Truth and Binary('#',v67,H.Lookup('BIO.null')).V.Truth).V.Truth or Bool(v2.V.Truth and Binary('=',v67,H.Lookup('BIO.null')).V.Truth).V.Truth).V.Truth then begin
          proc69([]);
          Exit;
        end;
        if Binary('#',v67,H.Lookup('BIO.null')).V.Truth then begin
          H.Call('BIO.close',[v67]);
          v67.V.Put(H.Lookup('BIO.null'));
          proc28([v41,SequenceOf([v22,v63])]);
        end;
      end;
      H.Call('BIO.get_attr',[v66,H.Lookup('BIO.a_wtime'),v71]);
      proc28([v41,SequenceOf([TextValue(#103#101#116#95#119#116#105#109#101),v62])]);
      H.Call('BIO.get_attr',[v66,H.Lookup('BIO.a_ctime'),v70]);
      proc28([v41,SequenceOf([TextValue(#103#101#116#95#99#116#105#109#101),v62])]);
      if Bool(Bool(Bool(Binary('<',v71,v9).V.Truth or Binary('>',v71,v10).V.Truth).V.Truth or Binary('<',v70,v11).V.Truth).V.Truth or Binary('>',v70,v12).V.Truth).V.Truth then begin
        proc69([]);
        Exit;
      end;
      if H.Call('tskEnv.ipr',[]).V.Truth then begin
        v1.V.Put(Bool(False));
        v13.V.Put(Bool(False));
      end;
      if Unary('NOT',v19).V.Truth then begin
        if Bool(v1.V.Truth and Unary('NOT',proc37([v63])).V.Truth).V.Truth then begin
          proc69([]);
          Exit;
        end;
      end;
      if Bool(v13.V.Truth and Bool(v19.V.Truth or Unary('NOT',v1).V.Truth).V.Truth).V.Truth then begin
        proc31([Num(0),v63]);
        H.Call('Terminal.print',[TextValue(#92#110)]);
      end;
      proc34([v63]);
      if Binary('=',v61,H.Lookup('BIO.null')).V.Truth then begin
        proc45([v61,Bool(True)]);
      end;
      if Binary('#',Binary('*',H.Lookup('BIO.is_dir'),H.Call('BIO.kind',[v66])),Scalar('BITSET')).V.Truth then begin
        H.Call('BIO.fmvdir',[v60,v61,v62,v63,Bool(False)]);
        proc28([v41,SequenceOf([TextValue(#109#111#118#101#95#100#105#114),v62])]);
      end
      else begin
        proc50([v60,v62,v61,v66,v63,v64,v65]);
      end;
      proc69([]);
    end;
    function proc72(const A: array of ICell): ICell; { move_tree }
    var
      v73: ICell; { pat }
      v74: ICell; { to }
      v75: ICell; { mode }
      v76: ICell; { cmask }
      v77: ICell; { sname }
      v78: ICell; { dname }
    begin
      Result := nil;
      CheckCount(A,1);
      v73 := A[0];
      v74 := H.NewValue('BIO.FILE');
      v75 := Scalar('BITSET');
      v76 := Vector(Num(3).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v77 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v78 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      H.Call('fsWalk.walk',[v14,v73,Bool(False)]);
      proc26([v73]);
      while H.Call('fsWalk.next_dir',[v14]).V.Truth do begin
        ExCheckpoint;
        proc26([v73]);
        v74.V.Put(H.Lookup('BIO.null'));
        v19.V.Put(Unary('NOT',v1));
        v20.V.Put(Bool(False));
        H.Call('fsWalk.substitute',[v14,v16,v18]);
        if Binary('=',v18,TextValue('')).V.Truth then begin
          proc23([H.Lookup('defErrors.bad_name'),v16]);
        end;
        H.Call('BIO.open',[v74,v18,TextValue(#109)]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          v74.V.Put(H.Lookup('BIO.null'));
        end;
        while Bool(Unary('NOT',v20).V.Truth and H.Call('fsWalk.next_entry',[v14,v77,v75]).V.Truth).V.Truth do begin
          ExCheckpoint;
          if Bool(Bool(Binary('#',v77,TextValue(#46#46)).V.Truth and Binary('=',Binary('*',H.Lookup('BIO.e_esc'),v75),Scalar('BITSET')).V.Truth).V.Truth and Binary('=',v8,Binary('#',Binary('*',H.Lookup('BIO.e_sys'),v75),Scalar('BITSET'))).V.Truth).V.Truth then begin
            proc26([v77]);
            v76.V.Put(TextValue(''));
            if Bool(Unary('NOT',v7).V.Truth and Bool(v6.V.Truth or Binary('#',Binary('*',v75,H.Lookup('BIO.e_hidden')),Scalar('BITSET')).V.Truth).V.Truth).V.Truth then begin
              v76.V.Put(TextValue(#104));
            end;
            if Binary('=',v15,TextValue('')).V.Truth then begin
              H.Call('Strings.copy',[v78,v77]);
            end
            else begin
              H.Call('fsWalk.substitute',[v14,v15,v78]);
              if Binary('=',v78,TextValue('')).V.Truth then begin
                proc23([H.Lookup('defErrors.bad_name'),v15]);
              end;
            end;
            proc59([H.Call('fsWalk.dir',[v14]),v74,v77,v78,v76,v75]);
          end;
        end;
        proc26([v73]);
        proc48([v74]);
      end;
      proc26([v73]);
      H.Call('fsWalk.dispose',[v14]);
    end;
    function proc79(const A: array of ICell): ICell; { isconst }
    var
      v80: ICell; { s }
      v82: ICell; { i }
      v83: ICell; { ch }
      v84: ICell; { c }
      tmp85: Integer;
      tmp86: Integer;
      function proc81(const A: array of ICell): ICell; { error }
      begin
        Result := nil;
        CheckCount(A,0);
        H.Call('Terminal.print',[TextValue(#105#108#108#101#103#97#108#32#117#115#101#32#111#102#32#36#32#115#105#103#110#92#110)]);
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
    begin
      Result := nil;
      CheckCount(A,1);
      v80 := A[0];
      v82 := Scalar('INTEGER');
      v83 := Scalar('CHAR');
      v84 := Scalar('CHAR');
      v82.V.Put(Num(0));
      tmp85 := Builtin('HIGH',[v80]).V.N;
      tmp86 := Num(1).V.N;
      while InLoop(v82,tmp85,tmp86) do begin
        ExCheckpoint;
        v83.V.Put(v80.V.Item(v82.V.N));
        if Binary('=',v83,Character(0)).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        if Binary('=',v83,TextValue(#36)).V.Truth then begin
          if Bool(Binary('=',v82,Num(0)).V.Truth or Binary('#',v80.V.Item(Binary('-',v82,Num(1)).V.N),TextValue(#92)).V.Truth).V.Truth then begin
            if Binary('>',Binary('+',v82,Num(1)),Builtin('HIGH',[v80])).V.Truth then begin
              proc81([]);
            end;
            v84.V.Put(v80.V.Item(Binary('+',v82,Num(1)).V.N));
            if Bool(Bool(Binary('#',v84,TextValue(#64)).V.Truth and Binary('#',v84,TextValue(#46)).V.Truth).V.Truth and Unary('NOT',Binary('IN',Binary('-',Builtin('ORD',[v84]),Builtin('ORD',[TextValue(#48)])),AddRange(Scalar('BITSET'),Num(0),Num(9)))).V.Truth).V.Truth then begin
              proc81([]);
            end;
            Exit(Bool(False).V.Clone);
          end;
        end;
        Advance(v82,tmp86);
      end;
      Exit(Bool(True).V.Clone);
    end;
    function proc87(const A: array of ICell): ICell; { set_home }
    var
      v88: ICell; { path }
      v89: ICell; { d }
      v90: ICell; { l }
      v91: ICell; { hisc }
      v92: ICell; { pisc }
      v93: ICell; { prim }
    begin
      Result := nil;
      CheckCount(A,1);
      v88 := A[0];
      v89 := H.NewValue('BIO.FILE');
      v90 := Scalar('INTEGER');
      v91 := Scalar('BOOLEAN');
      v92 := Scalar('BOOLEAN');
      v93 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v90.V.Put(H.Call('Strings.len',[v88]));
      if Binary('>=',Binary('+',v90,Num(3)),Builtin('HIGH',[v93])).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#116#111#111#32#108#111#110#103#32#97#114#103#92#110)]);
        Builtin('HALT',[H.Lookup('defErrors.too_large')]);
      end;
      H.Call('Strings.copy',[v93,v88]);
      if Bool(Binary('>',v90,Num(0)).V.Truth and Binary('=',v93.V.Item(Binary('-',v90,Num(1)).V.N),TextValue(#47)).V.Truth).V.Truth then begin
        H.Call('Strings.app',[v93,TextValue(#36#46)]);
      end;
      H.Call('Strings.copy',[v16,v93]);
      H.Call('BIO.splitpathname',[v16,v15]);
      proc28([v41,SequenceOf([TextValue(#115#112#108#105#116#112#97#116#104),v16])]);
      if Binary('=',v16,TextValue('')).V.Truth then begin
        v16.V.Put(TextValue(#46));
      end;
      v91.V.Put(proc79([v16]));
      v92.V.Put(proc79([v15]));
      v17.V.Put(H.Lookup('BIO.null'));
      if Unary('NOT',v91).V.Truth then begin
        Exit;
      end;
      v18.V.Put(v16);
      proc42([v17,v16]);
      if Bool(Binary('=',v17,H.Lookup('BIO.null')).V.Truth or Unary('NOT',v92).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('BIO.fopen',[v17,v89,v15,TextValue(#109)]);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        Exit;
      end;
      if Binary('#',Binary('*',H.Lookup('BIO.is_dir'),H.Call('BIO.kind',[v89])),Scalar('BITSET')).V.Truth then begin
        H.Call('BIO.close',[v17]);
        v17.V.Put(v89);
        v16.V.Put(v93);
        v15.V.Put(TextValue(''));
        v18.V.Put(v16);
        Exit;
      end;
      H.Call('BIO.close',[v89]);
    end;
    function proc94(const A: array of ICell): ICell; { pusage }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#32#34#109#118#34#32#32#32#102#105#108#101#115#32#109#111#118#101#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#32#32#32#40#99#41#32#75#82#79#78#79#83#92#110#117#115#97#103#101#58#92#110#32#32#32#32#109#118#32#91#45#113#111#120#100#121#93#32#91#43#72#124#45#72#93#32#123#32#115#111#117#114#99#101#95#116#114#101#101#32#125#32#100#101#115#116#95#116#114#101#101#32#91#116#105#109#101#115#93#92#110#32#32#32#32#109#118#32#91#45#113#111#120#100#121#93#32#91#43#72#124#45#72#93#32#32#32#115#111#117#114#99#101#95#116#114#101#101#32#91#116#105#109#101#115#93#92#110#116#105#109#101#115#58#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#32#91#97#102#116#101#114#61#116#105#109#101#93#32#91#98#101#102#111#114#101#61#116#105#109#101#93#32#91#99#97#102#116#101#114#61#116#105#109#101#93#32#91#99#98#101#102#111#114#101#61#116#105#109#101#93#92#110#32#32#32#32#116#105#109#101#32#61#32#91#100#100#47#109#109#47#121#121#44#93#91#104#104#58#109#109#91#46#115#93#93#92#110#32#32#32#32#32#32#32#32#32#124#32#91#121#121#35#100#100#35#109#109#44#93#91#104#104#58#109#109#91#46#115#93#93#92#110)]);
      H.Call('StdIO.print',[TextValue(#113#117#101#114#121#58#92#110#32#32#32#32#32#32#32#40#121#124#110#124#113#124#97#124#65#124#105#124#94#88#41#32#61#32#40#89#101#115#124#78#111#124#81#117#105#116#124#97#108#108#124#65#108#108#124#115#107#73#112#124#73#80#82#41#92#110#92#110#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#78#101#100#44#32#74#97#110#32#49#55#32#57#48#92#110)]);
    end;
    function proc95(const A: array of ICell): ICell; { flags }
    var
      v96: ICell; { s }
      v97: ICell; { max }
    begin
      Result := nil;
      CheckCount(A,0);
      v96 := Scalar('STRING');
      v97 := Builtin('MAX',[Scalar('INTEGER')]);
      v1.V.Put(Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#113)])));
      v2.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#111)]));
      v3.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#120)]));
      v6.V.Put(H.Call('tskArgs.flag',[TextValue(#43),TextValue(#72)]));
      v7.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#72)]));
      v5.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#100)]));
      v8.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#121)]));
      if Bool(v3.V.Truth and v2.V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#105#110#118#97#108#105#100#32#102#108#97#103#39#115#32#99#111#109#98#105#110#97#116#105#111#110#32#45#111#32#45#120#92#110)]);
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
      if Bool(v7.V.Truth and v6.V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#105#110#118#97#108#105#100#32#102#108#97#103#39#115#32#99#111#109#98#105#110#97#116#105#111#110#32#43#72#32#45#72#92#110)]);
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
      if H.Call('tskArgs.string',[TextValue(#97#102#116#101#114),v96]).V.Truth then begin
        H.Call('Time.scan_date',[v9,v96,Bool(False)]);
      end
      else begin
        v9.V.Put(Num(0));
      end;
      if H.Call('tskArgs.string',[TextValue(#98#101#102#111#114#101),v96]).V.Truth then begin
        H.Call('Time.scan_date',[v10,v96,Bool(True)]);
      end
      else begin
        v10.V.Put(v97);
      end;
      if H.Call('tskArgs.string',[TextValue(#99#97#102#116#101#114),v96]).V.Truth then begin
        H.Call('Time.scan_date',[v11,v96,Bool(False)]);
      end
      else begin
        v11.V.Put(Num(0));
      end;
      if H.Call('tskArgs.string',[TextValue(#99#98#101#102#111#114#101),v96]).V.Truth then begin
        H.Call('Time.scan_date',[v12,v96,Bool(True)]);
      end
      else begin
        v12.V.Put(v97);
      end;
      if Bool(Bool(Bool(Binary('<',v12,Num(0)).V.Truth or Binary('<',v11,Num(0)).V.Truth).V.Truth or Binary('<',v10,Num(0)).V.Truth).V.Truth or Binary('<',v9,Num(0)).V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#105#108#108#101#103#97#108#32#116#105#109#101#32#115#112#101#99#105#102#105#99#97#116#105#111#110#92#110)]);
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
      if Bool(Binary('<',v12,v11).V.Truth or Binary('<',v10,v9).V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#105#110#118#97#108#105#100#32#116#105#109#101#32#114#97#110#103#101)]);
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
      if H.Call('tskEnv.ipr',[]).V.Truth then begin
        v1.V.Put(Bool(False));
        v13.V.Put(Bool(False));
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
    v8 := Scalar('BOOLEAN');
    v9 := Scalar('INTEGER');
    v10 := Scalar('INTEGER');
    v11 := Scalar('INTEGER');
    v12 := Scalar('INTEGER');
    v13 := Scalar('BOOLEAN');
    v14 := H.NewValue('fsWalk.TREE');
    v15 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v16 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v17 := H.NewValue('BIO.FILE');
    v18 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v19 := Scalar('BOOLEAN');
    v20 := Scalar('BOOLEAN');
    v21 := TextValue(#111#112#101#110);
    v22 := TextValue(#99#108#111#115#101);
    v41 := TextValue(#37#115#40#34#37#115#34#41#32#37#37#115#92#110);
    v98 := Scalar('INTEGER');
    v13.V.Put(H.Call('StdIO.is_tty',[H.Lookup('StdIO.out')]));
    if Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      proc94([]);
      Builtin('HALT',[]);
    end;
    proc95([]);
    if Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(1)).V.Truth then begin
      proc87([TextValue(#46)]);
      proc72([H.Lookup('tskArgs.words').V.Item(Num(0).V.N)]);
    end
    else begin
      proc87([H.Lookup('tskArgs.words').V.Item(Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N)]);
      v98.V.Put(Num(0));
      tmp99 := Binary('-',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(1)).V.N;
      tmp100 := Num(1).V.N;
      while InLoop(v98,tmp99,tmp100) do begin
        ExCheckpoint;
        proc72([H.Lookup('tskArgs.words').V.Item(v98.V.N)]);
        Advance(v98,tmp100);
      end;
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.a_ctime','BIO.a_wtime','BIO.close','BIO.done','BIO.e_esc','BIO.e_hidden','BIO.e_sys','BIO.error','BIO.flink','BIO.fmvdir','BIO.fopen','BIO.funlink','BIO.get_attr','BIO.is_dir','BIO.is_spec','BIO.is_tty','BIO.kind','BIO.null','BIO.open','BIO.splitpathname','Keyboard.bell','Keyboard.can','Keyboard.read','StdIO.is_tty','StdIO.out','StdIO.print','Strings.app','Strings.copy','Strings.len','Strings.print','Terminal.perror','Terminal.print','Time.scan_date','defErrors.bad_name','defErrors.bad_parm','defErrors.is_dir','defErrors.no_entry','defErrors.not_dir','defErrors.too_large','defErrors.unsuitable','fsWalk.TREE','fsWalk.dir','fsWalk.dispose','fsWalk.done','fsWalk.error','fsWalk.next_dir','fsWalk.next_entry','fsWalk.pos','fsWalk.substitute','fsWalk.walk','tskArgs.flag','tskArgs.string','tskArgs.words','tskEnv.info','tskEnv.ipr','tskEnv.put_str']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
