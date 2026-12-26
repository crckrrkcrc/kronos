unit ExProgramfind;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { find }
  var
    v1: ICell; { dev }
    v2: ICell; { sys }
    v3: ICell; { dir }
    v4: ICell; { qry }
    v5: ICell; { vrb }
    v6: ICell; { com }
    v7: ICell; { tms }
    v8: ICell; { fls }
    v9: ICell; { w_aft }
    v10: ICell; { w_bef }
    v11: ICell; { user }
    v12: ICell; { c_aft }
    v13: ICell; { c_bef }
    v14: ICell; { group }
    v15: ICell; { cmd }
    v16: ICell; { tree }
    v17: ICell; { all }
    v18: ICell; { skip }
    v19: ICell; { OPEN }
    v20: ICell; { CLOSE }
    v46: ICell; { op_err }
    v100: ICell; { i }
    tmp101: Integer;
    tmp102: Integer;
    function proc21(const A: array of ICell): ICell; { _error }
    var
      v22: ICell; { ec }
      v23: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,2);
      v22 := A[0].V.Clone;
      v23 := A[1];
      H.Call('Terminal.perror',[v22,TextValue(#34#37#115#34#32#37#37#115#92#110),v23]);
      Builtin('HALT',[]);
    end;
    function proc24(const A: array of ICell): ICell; { _warning }
    var
      v25: ICell; { ec }
      v26: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,2);
      v25 := A[0].V.Clone;
      v26 := A[1];
      H.Call('Terminal.perror',[v25,TextValue(#34#37#115#34#32#37#37#115#92#110),v26]);
    end;
    function proc27(const A: array of ICell): ICell; { fw_check }
    var
      v28: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,1);
      v28 := A[0];
      if H.Lookup('fsWalk.done').V.Truth then begin
        Exit;
      end;
      if Binary('#',H.Lookup('fsWalk.error'),H.Lookup('defErrors.bad_parm')).V.Truth then begin
        proc21([H.Lookup('fsWalk.error'),v28]);
      end
      else begin
        H.Call('Terminal.perror',[H.Lookup('fsWalk.error'),TextValue(#34#37#115#34#92#110#37#42#99#94#32#37#37#115#92#110),v28,Binary('+',H.Lookup('fsWalk.pos'),Num(1)),TextValue(#32)]);
      end;
      Builtin('HALT',[]);
    end;
    function proc29(const A: array of ICell): ICell; { check }
    var
      v30: ICell; { fmt }
      v31: ICell; { args }
    begin
      Result := nil;
      CheckCount(A,2);
      v30 := A[0];
      v31 := A[1];
      if H.Lookup('BIO.done').V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),v30,v31]);
      Builtin('HALT',[]);
    end;
    function proc32(const A: array of ICell): ICell; { push_info }
    var
      v33: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,1);
      v33 := A[0];
      H.Call('tskEnv.put_str',[H.Lookup('tskEnv.info'),v33,Bool(True)]);
    end;
    function proc34(const A: array of ICell): ICell; { in? }
    var
      v35: ICell; { s }
      v36: ICell; { c }
      v37: ICell; { i }
    begin
      Result := nil;
      CheckCount(A,2);
      v35 := A[0];
      v36 := A[1].V.Clone;
      v37 := Scalar('INTEGER');
      v37.V.Put(Num(0));
      while Bool(Binary('<=',v37,Builtin('HIGH',[v35])).V.Truth and Binary('#',v35.V.Item(v37.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        if Binary('=',Builtin('CAP',[v35.V.Item(v37.V.N)]),v36).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        Builtin('INC',[v37]);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function proc38(const A: array of ICell): ICell; { excl }
    var
      v39: ICell; { s }
      v40: ICell; { c }
      v41: ICell; { i }
    begin
      Result := nil;
      CheckCount(A,2);
      v39 := A[0];
      v40 := A[1].V.Clone;
      v41 := Scalar('INTEGER');
      v41.V.Put(Num(0));
      while Bool(Binary('<=',v41,Builtin('HIGH',[v39])).V.Truth and Binary('#',v39.V.Item(v41.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        if Binary('=',Builtin('CAP',[v39.V.Item(v41.V.N)]),v40).V.Truth then begin
          v39.V.Item(v41.V.N).V.Put(TextValue(#32));
        end;
        Builtin('INC',[v41]);
      end;
    end;
    function proc42(const A: array of ICell): ICell; { query }
    var
      v43: ICell; { name }
      v44: ICell; { ch }
      v45: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,1);
      v43 := A[0];
      v44 := Scalar('CHAR');
      v45 := Scalar('CHAR');
      if Bool(Unary('NOT',v4).V.Truth or Unary('NOT',proc34([v5,TextValue(#64)])).V.Truth).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      if Binary('<',H.Call('Strings.len',[v43]),Num(16)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#45#49#54#115),v43]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#45#51#50#115),v43]);
      end;
      H.Call('Terminal.print',[TextValue(#63)]);
      while True do begin
        ExCheckpoint;
        H.Call('Keyboard.read',[v44]);
        v45.V.Put(Builtin('CAP',[v44]));
        if Bool(Bool(Bool(Bool(Bool(Binary('=',v45,TextValue(#89)).V.Truth or Binary('=',v45,TextValue(#78)).V.Truth).V.Truth or Binary('=',v45,TextValue(#81)).V.Truth).V.Truth or Binary('=',v44,H.Lookup('Keyboard.can')).V.Truth).V.Truth or Binary('=',v45,TextValue(#65)).V.Truth).V.Truth or Binary('=',v45,TextValue(#73)).V.Truth).V.Truth then begin
          Break;
        end;
        H.Call('Keyboard.bell',[Num(1)]);
      end;
      if Binary('=',v44,H.Lookup('Keyboard.can')).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#94#88#92#110)]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#99#92#110),v44]);
      end;
      if Binary('=',v45,TextValue(#81)).V.Truth then begin
        Builtin('HALT',[]);
      end;
      if Binary('=',v45,TextValue(#73)).V.Truth then begin
        v18.V.Put(Bool(True));
      end;
      if Binary('=',v44,TextValue(#65)).V.Truth then begin
        v4.V.Put(Bool(False));
      end;
      if Binary('=',v44,TextValue(#97)).V.Truth then begin
        v17.V.Put(Bool(True));
      end;
      if Binary('=',v44,H.Lookup('Keyboard.can')).V.Truth then begin
        v4.V.Put(Bool(False));
        proc38([v5,TextValue(#64)]);
      end;
      Exit(Bool(Bool(Binary('=',v45,TextValue(#89)).V.Truth or Binary('=',v45,TextValue(#65)).V.Truth).V.Truth or Binary('=',v44,H.Lookup('Keyboard.can')).V.Truth).V.Clone);
    end;
    function proc47(const A: array of ICell): ICell; { process }
    var
      v48: ICell; { nm }
      v49: ICell; { cm }
      v50: ICell; { j }
      v51: ICell; { i }
      v52: ICell; { len }
      tmp60: Integer;
      tmp61: Integer;
      function proc53(const A: array of ICell): ICell; { app }
      var
        v54: ICell; { s }
        v55: ICell; { l }
        v56: ICell; { i }
        v57: ICell; { h }
        tmp58: Integer;
        tmp59: Integer;
      begin
        Result := nil;
        CheckCount(A,2);
        v54 := A[0];
        v55 := A[1].V.Clone;
        v56 := Scalar('INTEGER');
        v57 := Scalar('INTEGER');
        v57.V.Put(Binary('+',Builtin('HIGH',[v49]),Num(1)));
        Builtin('RESIZE',[v49,Binary('+',v57,v55)]);
        v56.V.Put(Num(0));
        tmp58 := Binary('-',v55,Num(1)).V.N;
        tmp59 := Num(1).V.N;
        while InLoop(v56,tmp58,tmp59) do begin
          ExCheckpoint;
          v49.V.Item(Binary('+',v57,v56).V.N).V.Put(v54.V.Item(v56.V.N));
          Advance(v56,tmp59);
        end;
      end;
    begin
      Result := nil;
      CheckCount(A,1);
      v48 := A[0];
      v49 := Scalar('STRING');
      v50 := Scalar('INTEGER');
      v51 := Scalar('INTEGER');
      v52 := Scalar('INTEGER');
      v52.V.Put(H.Call('Strings.len',[v48]));
      Builtin('NEW',[v49]);
      v51.V.Put(Num(0));
      tmp60 := Builtin('HIGH',[v15]).V.N;
      tmp61 := Num(1).V.N;
      while InLoop(v51,tmp60,tmp61) do begin
        ExCheckpoint;
        if Binary('<',Builtin('HIGH',[v15.V.Item(v51.V.N)]),Num(0)).V.Truth then begin
          proc53([v48,v52]);
        end
        else begin
          proc53([v15.V.Item(v51.V.N),Binary('+',Builtin('HIGH',[v15.V.Item(v51.V.N)]),Num(1))]);
        end;
        Advance(v51,tmp61);
      end;
      proc53([Vector(1,Character(0)),Num(1)]);
      proc32([v49]);
      if Unary('NOT',v17).V.Truth then begin
        if Unary('NOT',proc42([v49])).V.Truth then begin
          Builtin('DISPOSE',[v49]);
          Exit;
        end;
      end;
      if Bool(proc34([v5,TextValue(#64)]).V.Truth and Bool(v17.V.Truth or Unary('NOT',v4).V.Truth).V.Truth).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#115#92#110),v49]);
      end;
      H.Call('Shell.system',[v49,TextValue('')]);
      Builtin('DISPOSE',[v49]);
    end;
    function proc62(const A: array of ICell): ICell; { find }
    var
      v63: ICell; { ct }
      v64: ICell; { wt }
      v65: ICell; { f }
      v66: ICell; { name }
      function proc67(const A: array of ICell): ICell; { ctim }
      var
        v68: ICell; { f }
        v69: ICell; { name }
        v70: ICell; { t }
      begin
        Result := nil;
        CheckCount(A,2);
        v68 := A[0].V.Clone;
        v69 := A[1];
        v70 := Scalar('INTEGER');
        H.Call('BIO.get_attr',[v68,H.Lookup('BIO.a_ctime'),v70]);
        proc29([v46,SequenceOf([TextValue(#103#101#116#95#99#116#105#109#101),v69])]);
        Exit(v70.V.Clone);
      end;
      function proc71(const A: array of ICell): ICell; { wtim }
      var
        v72: ICell; { f }
        v73: ICell; { name }
        v74: ICell; { t }
      begin
        Result := nil;
        CheckCount(A,2);
        v72 := A[0].V.Clone;
        v73 := A[1];
        v74 := Scalar('INTEGER');
        H.Call('BIO.get_attr',[v72,H.Lookup('BIO.a_wtime'),v74]);
        proc29([v46,SequenceOf([TextValue(#103#101#116#95#119#116#105#109#101),v73])]);
        Exit(v74.V.Clone);
      end;
    begin
      Result := nil;
      CheckCount(A,0);
      v63 := Scalar('INTEGER');
      v64 := Scalar('INTEGER');
      v65 := H.NewValue('BIO.FILE');
      v66 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      H.Call('fsWalk.fpath',[v16,v66]);
      if v7.V.Truth then begin
        H.Call('BIO.open',[v65,v66,TextValue('')]);
        proc29([v46,SequenceOf([v19,v66])]);
        v64.V.Put(proc71([v65,v66]));
        v63.V.Put(proc67([v65,v66]));
        H.Call('BIO.purge',[v65]);
        if Bool(Bool(Bool(Binary('<',v64,v9).V.Truth or Binary('>',v64,v10).V.Truth).V.Truth or Binary('<',v63,v12).V.Truth).V.Truth or Binary('>',v63,v13).V.Truth).V.Truth then begin
          Exit;
        end;
      end;
      if H.Call('tskEnv.ipr',[]).V.Truth then begin
        if Unary('NOT',v6).V.Truth then begin
          Builtin('HALT',[]);
        end;
        v4.V.Put(Bool(False));
        v5.V.Put(TextValue(''));
      end;
      if v6.V.Truth then begin
        proc47([v66]);
      end
      else begin
        H.Call('StdIO.print',[TextValue(#37#115#92#110),v66]);
      end;
    end;
    function proc75(const A: array of ICell): ICell; { find_tree }
    var
      v76: ICell; { pat }
      v77: ICell; { do }
      v78: ICell; { name }
      v79: ICell; { mode }
    begin
      Result := nil;
      CheckCount(A,1);
      v76 := A[0];
      v77 := Scalar('BOOLEAN');
      v78 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v79 := Scalar('BITSET');
      H.Call('fsWalk.walk',[v16,v76,Bool(False)]);
      proc27([v76]);
      while H.Call('fsWalk.next_dir',[v16]).V.Truth do begin
        ExCheckpoint;
        v17.V.Put(Unary('NOT',v4));
        v18.V.Put(Bool(False));
        while Bool(Unary('NOT',v18).V.Truth and H.Call('fsWalk.next_entry',[v16,v78,v79]).V.Truth).V.Truth do begin
          ExCheckpoint;
          proc27([v78]);
          v77.V.Put(Bool(Binary('#',v78,TextValue(#46#46)).V.Truth and Bool(Bool(Bool(Bool(v8.V.Truth and Binary('=',Binary('*',v79,Binary('+',Binary('+',H.Lookup('BIO.e_dir'),H.Lookup('BIO.e_sys')),H.Lookup('BIO.e_esc'))),Scalar('BITSET')).V.Truth).V.Truth or Bool(v3.V.Truth and Binary('#',Binary('*',v79,H.Lookup('BIO.e_dir')),Scalar('BITSET')).V.Truth).V.Truth).V.Truth or Bool(v1.V.Truth and Binary('#',Binary('*',v79,H.Lookup('BIO.e_esc')),Scalar('BITSET')).V.Truth).V.Truth).V.Truth or Bool(v2.V.Truth and Binary('#',Binary('*',v79,H.Lookup('BIO.e_sys')),Scalar('BITSET')).V.Truth).V.Truth).V.Truth));
          if v77.V.Truth then begin
            proc62([]);
          end;
        end;
      end;
      proc27([v76]);
      H.Call('fsWalk.dispose',[v16]);
    end;
    function proc80(const A: array of ICell): ICell; { help }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#34#102#105#110#100#34#32#32#102#105#110#100#32#38#32#112#114#111#99#101#115#115#105#110#103#32#102#105#108#101#115#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#40#99#41#32#75#82#79#78#79#83#92#110#117#115#97#103#101#58#92#110#32#32#32#102#105#110#100#32#91#45#113#118#102#100#122#121#93#32#123#102#105#108#101#95#116#114#101#101#125#32#91#116#105#109#101#115#93#32#91#99#109#100#61#99#111#109#109#97#110#100#93#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#116#105#109#101#115#58#92#110#32#32#32#32#32#32#91#97#102#116#101#114#61#116#105#109#101#93#32#91#98#101#102#111#114#101#61#116#105#109#101#93#32#91#99#97#102#116#101#114#61#116#105#109#101#93#32#91#99#98#101#102#111#114#101#61#116#105#109#101#93#92#110#32#32#32#32#32#32#116#105#109#101#32#61#32#91#100#100#47#109#109#47#121#121#44#93#91#104#104#58#109#109#91#46#115#93#93#92#110#32#32#32#32#32#32#32#32#32#32#32#124#32#91#121#121#35#100#100#35#109#109#44#93#91#104#104#58#109#109#91#46#115#93#93#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#99#111#109#109#97#110#100#58#92#110#32#32#32#32#32#32#97#110#121#32#115#116#114#105#110#103#32#99#111#110#116#97#105#110#105#110#103#32#115#111#109#101#32#116#105#109#101#115#32#34#37#115#34#92#110#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#45#113#32#32#110#111#32#113#117#101#114#121#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#118#32#32#110#111#32#109#101#115#115#97#103#101#115#32#38#32#113#117#101#114#121#92#110#32#32#32#45#102#32#32#110#111#32#99#111#110#118#101#110#116#105#111#110#97#108#32#102#105#108#101#115#32#32#32#45#100#32#32#110#111#32#100#105#114#101#99#116#111#114#105#101#115#92#110#32#32#32#45#122#32#32#110#111#32#110#111#100#101#115#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#121#32#32#110#111#32#115#121#115#116#101#109#32#102#105#108#101#115#92#110#92#110#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#76#101#103#44#32#78#111#118#32#50#50#32#57#48#92#110)]);
    end;
    function proc81(const A: array of ICell): ICell; { pars }
    var
      v82: ICell; { s }
      v83: ICell; { f }
      v84: ICell; { t }
      v85: ICell; { c }
      function proc86(const A: array of ICell): ICell; { app }
      var
        v87: ICell; { f }
        v88: ICell; { t }
        v89: ICell; { i }
        v90: ICell; { j }
        tmp91: Integer;
        tmp92: Integer;
      begin
        Result := nil;
        CheckCount(A,2);
        v87 := A[0].V.Clone;
        v88 := A[1].V.Clone;
        v89 := Scalar('INTEGER');
        v90 := Scalar('INTEGER');
        v89.V.Put(Binary('+',Builtin('HIGH',[v15]),Num(1)));
        Builtin('RESIZE',[v15,Binary('+',v89,Num(1))]);
        Builtin('NEW',[v15.V.Item(v89.V.N)]);
        if Binary('<',v88,v87).V.Truth then begin
          Exit;
        end;
        Builtin('NEW',[v15.V.Item(v89.V.N),Binary('+',Binary('-',v88,v87),Num(1))]);
        v90.V.Put(v87);
        tmp91 := v88.V.N;
        tmp92 := Num(1).V.N;
        while InLoop(v90,tmp91,tmp92) do begin
          ExCheckpoint;
          v15.V.Item(v89.V.N).V.Item(Binary('-',v90,v87).V.N).V.Put(v82.V.Item(v90.V.N));
          Advance(v90,tmp92);
        end;
      end;
    begin
      Result := nil;
      CheckCount(A,1);
      v82 := A[0];
      v83 := Scalar('INTEGER');
      v84 := Scalar('INTEGER');
      v85 := Scalar('BOOLEAN');
      v85.V.Put(Bool(False));
      v83.V.Put(Num(0));
      v84.V.Put(Num(0));
      Builtin('NEW',[v15]);
      while Bool(Binary('<=',v84,Builtin('HIGH',[v82])).V.Truth and Binary('#',v82.V.Item(v84.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        if Binary('=',v82.V.Item(v84.V.N),TextValue(#37)).V.Truth then begin
          if Bool(Binary('<',v84,Builtin('HIGH',[v82])).V.Truth and Binary('=',v82.V.Item(Binary('+',v84,Num(1)).V.N),TextValue(#115)).V.Truth).V.Truth then begin
            if Binary('>',v84,v83).V.Truth then begin
              proc86([v83,Binary('-',v84,Num(1))]);
            end;
            proc86([Num(1),Num(0)]);
            v85.V.Put(Bool(True));
            Builtin('INC',[v84]);
            v83.V.Put(Binary('+',v84,Num(1)));
          end;
        end;
        Builtin('INC',[v84]);
      end;
      if Binary('>',v84,v83).V.Truth then begin
        proc86([v83,Binary('-',v84,Num(1))]);
      end;
      if Unary('NOT',v85).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#67#111#109#109#97#110#100#32#115#116#114#105#110#103#32#119#105#116#104#111#117#116#32#34#37#37#115#34#92#110)]);
        Builtin('HALT',[Num(1)]);
      end;
    end;
    function proc93(const A: array of ICell): ICell; { flags }
    var
      v94: ICell; { max }
      v95: ICell; { s }
      function proc96(const A: array of ICell): ICell; { date }
      var
        v97: ICell; { t }
        v98: ICell; { night }
      begin
        Result := nil;
        CheckCount(A,2);
        v97 := A[0];
        v98 := A[1].V.Clone;
        H.Call('Time.scan_date',[v97,v95,v98]);
        if Binary('>=',v97,Num(0)).V.Truth then begin
          v7.V.Put(Bool(True));
          Exit;
        end;
        H.Call('StdIO.print',[TextValue(#105#108#108#101#103#97#108#32#116#105#109#101#32#115#112#101#99#105#102#105#99#97#116#105#111#110#92#110)]);
        Builtin('HALT',[Num(1)]);
      end;
    begin
      Result := nil;
      CheckCount(A,0);
      v94 := Builtin('MAX',[Scalar('INTEGER')]);
      v95 := Scalar('STRING');
      v4.V.Put(Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#113)])));
      v8.V.Put(Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#102)])));
      v3.V.Put(Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#100)])));
      v2.V.Put(Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#121)])));
      v1.V.Put(Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#122)])));
      H.Call('Shell.get_echo',[v5]);
      if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#118)]).V.Truth then begin
        proc38([v5,TextValue(#64)]);
      end;
      v7.V.Put(Bool(False));
      if H.Call('tskArgs.string',[TextValue(#97#102#116#101#114),v95]).V.Truth then begin
        proc96([v9,Bool(False)]);
      end
      else begin
        v9.V.Put(Num(0));
      end;
      if H.Call('tskArgs.string',[TextValue(#98#101#102#111#114#101),v95]).V.Truth then begin
        proc96([v10,Bool(True)]);
      end
      else begin
        v10.V.Put(v94);
      end;
      if H.Call('tskArgs.string',[TextValue(#99#97#102#116#101#114),v95]).V.Truth then begin
        proc96([v12,Bool(False)]);
      end
      else begin
        v12.V.Put(Num(0));
      end;
      if H.Call('tskArgs.string',[TextValue(#99#98#101#102#111#114#101),v95]).V.Truth then begin
        proc96([v13,Bool(True)]);
      end
      else begin
        v13.V.Put(v94);
      end;
      if Bool(Binary('<',v13,v12).V.Truth or Binary('<',v10,v9).V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#105#110#118#97#108#105#100#32#116#105#109#101#32#114#97#110#103#101)]);
        Builtin('HALT',[]);
      end;
      v6.V.Put(H.Call('tskArgs.string',[TextValue(#99#109#100),v95]));
      if v6.V.Truth then begin
        proc81([v95]);
      end;
    end;
    function proc99(const A: array of ICell): ICell; { init }
    begin
      Result := nil;
      CheckCount(A,0);
      proc93([]);
      if Unary('NOT',H.Call('tskEnv.ipr',[])).V.Truth then begin
        Exit;
      end;
      if Unary('NOT',v6).V.Truth then begin
        Builtin('HALT',[]);
      end;
      v4.V.Put(Bool(False));
      v5.V.Put(TextValue(''));
    end;
  begin
    Result := nil;
    v1 := Scalar('BOOLEAN');
    v2 := Scalar('BOOLEAN');
    v3 := Scalar('BOOLEAN');
    v4 := Scalar('BOOLEAN');
    v5 := Vector(Num(7).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v6 := Scalar('BOOLEAN');
    v7 := Scalar('BOOLEAN');
    v8 := Scalar('BOOLEAN');
    v9 := Scalar('INTEGER');
    v10 := Scalar('INTEGER');
    v11 := Scalar('INTEGER');
    v12 := Scalar('INTEGER');
    v13 := Scalar('INTEGER');
    v14 := Scalar('INTEGER');
    v15 := Vector(0-(0),Scalar('STRING'),0);
    v16 := H.NewValue('fsWalk.TREE');
    v17 := Scalar('BOOLEAN');
    v18 := Scalar('BOOLEAN');
    v19 := TextValue(#111#112#101#110);
    v20 := TextValue(#99#108#111#115#101);
    v46 := TextValue(#37#115#40#34#37#115#34#41#32#37#37#115#92#110);
    v100 := Scalar('INTEGER');
    proc99([]);
    if Bool(Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth or H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth).V.Truth then begin
      proc80([]);
      Builtin('HALT',[]);
    end;
    v100.V.Put(Num(0));
    tmp101 := Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N;
    tmp102 := Num(1).V.N;
    while InLoop(v100,tmp101,tmp102) do begin
      ExCheckpoint;
      proc75([H.Lookup('tskArgs.words').V.Item(v100.V.N)]);
      Advance(v100,tmp102);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.a_ctime','BIO.a_wtime','BIO.done','BIO.e_dir','BIO.e_esc','BIO.e_sys','BIO.error','BIO.get_attr','BIO.open','BIO.purge','Keyboard.bell','Keyboard.can','Keyboard.read','Shell.get_echo','Shell.system','StdIO.print','Strings.len','Terminal.perror','Terminal.print','Time.scan_date','defErrors.bad_parm','fsWalk.TREE','fsWalk.dispose','fsWalk.done','fsWalk.error','fsWalk.fpath','fsWalk.next_dir','fsWalk.next_entry','fsWalk.pos','fsWalk.walk','tskArgs.flag','tskArgs.string','tskArgs.words','tskEnv.info','tskEnv.ipr','tskEnv.put_str']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
