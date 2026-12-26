unit ExProgramchmode;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { chmode }
  var
    v2: ICell; { PRO }
    v3: ICell; { user }
    v4: ICell; { dname }
    v5: ICell; { chu }
    v6: ICell; { chpro }
    v7: ICell; { incl }
    v8: ICell; { excl }
    v9: ICell; { dirs }
    v10: ICell; { qry }
    v11: ICell; { vrbs }
    v12: ICell; { TREE }
    v13: ICell; { all }
    v14: ICell; { skip }
    v15: ICell; { setp }
    v42: ICell; { PATT }
    v95: ICell; { x }
    v96: ICell; { i }
    tmp97: Integer;
    tmp98: Integer;
    function proc1(const A: array of ICell): ICell; { help }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#34#99#104#109#111#100#101#34#32#32#99#104#97#110#103#101#32#102#105#108#101#32#112#114#111#116#101#99#116#105#111#110#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#32#40#99#41#32#75#82#79#78#79#83#92#110)]);
      H.Call('StdIO.print',[TextValue(#114#117#110#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#99#104#109#111#100#101#32#32#116#114#101#101#32#91#34#112#114#111#61#34#112#114#111#48#32#124#32#123#112#114#111#49#125#93#32#91#45#100#113#118#84#93#32#91#32#34#111#119#110#101#114#61#34#117#115#101#114#32#93#92#110)]);
      H.Call('StdIO.print',[TextValue(#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#112#114#111#48#32#61#32#80#32#85#32#82#32#87#32#88#32#82#32#87#32#88#32#82#32#87#32#88#32#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#80#32#32#32#32#61#32#40#34#80#34#32#124#32#34#112#34#32#124#32#34#45#34#32#124#32#34#43#34#41#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#85#32#32#32#32#61#32#40#34#85#34#32#124#32#34#117#34#32#124#32#34#45#34#32#124#32#34#43#34#41#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#82#32#32#32#32#61#32#40#34#82#34#32#124#32#34#114#34#32#124#32#34#45#34#32#124#32#34#43#34#41#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#87#32#32#32#32#61#32#40#34#87#34#32#124#32#34#119#34#32#124#32#34#45#34#32#124#32#34#43#34#41#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#88#32#32#32#32#61#32#40#34#88#34#32#124#32#34#120#34#32#124#32#34#45#34#32#124#32#34#43#34#41#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#112#114#111#49#32#61#32#40#34#111#34#124#34#97#34#124#34#103#34#41#32#123#40#34#43#34#124#34#45#34#41#32#40#34#114#34#124#34#119#34#124#34#120#34#124#34#112#34#124#34#117#34#41#125#92#110)]);
      H.Call('StdIO.print',[TextValue(#92#110)]);
      H.Call('StdIO.print',[TextValue(#113#117#101#114#121#58#92#110#32#32#32#32#32#32#32#40#121#124#110#124#113#124#97#124#65#124#105#124#94#88#41#32#61#32#40#89#101#115#124#78#111#124#81#117#105#116#124#97#108#108#124#65#108#108#124#115#107#73#112#124#73#80#82#41#92#110#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#76#101#103#44#32#50#56#45#77#97#114#45#57#48#92#110)]);
      Builtin('HALT',[]);
    end;
    function proc16(const A: array of ICell): ICell; { cap }
    var
      v17: ICell; { ch }
    begin
      Result := nil;
      CheckCount(A,1);
      v17 := A[0].V.Clone;
      if Bool(Binary('>=',v17,Character(97)).V.Truth and Binary('<=',v17,Character(122)).V.Truth).V.Truth then begin
        Exit(Builtin('CHAR',[Binary('-',Builtin('ORD',[v17]),Num(32))]).V.Clone);
      end;
      if Bool(Binary('>=',v17,Character(192)).V.Truth and Binary('<=',v17,Character(223)).V.Truth).V.Truth then begin
        Exit(Builtin('CHAR',[Binary('+',Builtin('ORD',[v17]),Num(32))]).V.Clone);
      end;
      Exit(v17.V.Clone);
    end;
    function proc18(const A: array of ICell): ICell; { chk }
    var
      v19: ICell; { op }
      v20: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,2);
      v19 := A[0];
      v20 := A[1];
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#37#115#40#34#37#115#34#41#58#32#37#37#115#92#110),v19,v20]);
        Builtin('HALT',[H.Lookup('BIO.error')]);
      end;
    end;
    function proc21(const A: array of ICell): ICell; { fw_error }
    var
      v22: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,1);
      v22 := A[0];
      if Binary('#',H.Lookup('fsWalk.error'),H.Lookup('defErrors.bad_parm')).V.Truth then begin
        H.Call('Terminal.perror',[H.Lookup('fsWalk.error'),TextValue(#34#37#115#34#32#37#37#115#92#110),v22]);
      end
      else begin
        H.Call('Terminal.perror',[H.Lookup('fsWalk.error'),TextValue(#34#37#115#34#92#110#37#42#99#94#32#37#37#115#92#110),v22,Binary('+',H.Lookup('fsWalk.pos'),Num(1)),TextValue(#32)]);
      end;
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
      if Binary('=',v4,TextValue(#47#0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#47#37#45#42#115),v24,v25]);
      end
      else
      if Binary('=',v4,TextValue(#46#0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#45#42#115),v24,v25]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#115#47#37#45#42#115),v4,v24,v25]);
      end;
    end;
    function proc26(const A: array of ICell): ICell; { push_info }
    var
      v27: ICell; { name }
      v28: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v27 := A[0];
      v28 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      if Binary('=',v4,TextValue(#47#0)).V.Truth then begin
        H.Call('Strings.print',[v28,TextValue(#47#37#115),v27]);
      end
      else
      if Binary('=',v4,TextValue(#46#0)).V.Truth then begin
        H.Call('Strings.print',[v28,TextValue(#37#115),v27]);
      end
      else begin
        H.Call('Strings.print',[v28,TextValue(#37#115#47#37#115),v4,v27]);
      end;
      H.Call('tskEnv.put_str',[H.Lookup('tskEnv.info'),v28,Bool(True)]);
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
        v32.V.Put(proc16([v31]));
        if Bool(Bool(Bool(Bool(Bool(Binary('=',v32,TextValue(#89)).V.Truth or Binary('=',v32,TextValue(#78)).V.Truth).V.Truth or Binary('=',v32,TextValue(#81)).V.Truth).V.Truth or Binary('=',v32,TextValue(#65)).V.Truth).V.Truth or Binary('=',v32,TextValue(#73)).V.Truth).V.Truth or Binary('=',v31,H.Lookup('Keyboard.can')).V.Truth).V.Truth then begin
          Break;
        end;
        H.Call('Keyboard.bell',[Num(1)]);
      end;
      if Binary('=',v31,H.Lookup('Keyboard.can')).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#94#88#92#110)]);
      end
      else begin
        H.Call('Terminal.Write',[v31]);
      end;
      if Binary('=',v32,TextValue(#81)).V.Truth then begin
        Builtin('HALT',[]);
      end;
      if Binary('=',v32,TextValue(#73)).V.Truth then begin
        v14.V.Put(Bool(True));
        Exit(Bool(False).V.Clone);
      end;
      if Binary('=',v32,TextValue(#78)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if Binary('=',v31,TextValue(#65)).V.Truth then begin
        v10.V.Put(Bool(False));
      end;
      if Binary('=',v31,H.Lookup('Keyboard.can')).V.Truth then begin
        v10.V.Put(Bool(False));
        v11.V.Put(Bool(False));
      end;
      if Binary('=',v31,TextValue(#97)).V.Truth then begin
        v13.V.Put(Bool(True));
      end;
      Exit(Bool(True).V.Clone);
    end;
    function proc33(const A: array of ICell): ICell; { unpack_pro }
    var
      v34: ICell; { s }
      v35: ICell; { p }
      v36: ICell; { i }
      v37: ICell; { j }
      tmp38: Integer;
      tmp39: Integer;
      tmp40: Integer;
      tmp41: Integer;
    begin
      Result := nil;
      CheckCount(A,2);
      v34 := A[0];
      v35 := A[1].V.Clone;
      v36 := Scalar('INTEGER');
      v37 := Scalar('INTEGER');
      v34.V.Put(TextValue(#112#117#114#119#120#114#119#120#114#119#120));
      if Binary('=',Binary('*',v35,H.Lookup('BIO.run_priv')),Scalar('BITSET')).V.Truth then begin
        v34.V.Item(Num(0).V.N).V.Put(TextValue(#45));
      end;
      if Binary('=',Binary('*',v35,H.Lookup('BIO.run_uid')),Scalar('BITSET')).V.Truth then begin
        v34.V.Item(Num(1).V.N).V.Put(TextValue(#45));
      end;
      v37.V.Put(Num(0));
      tmp38 := Num(2).V.N;
      tmp39 := Num(1).V.N;
      while InLoop(v37,tmp38,tmp39) do begin
        ExCheckpoint;
        v36.V.Put(Num(0));
        tmp40 := Num(2).V.N;
        tmp41 := Num(1).V.N;
        while InLoop(v36,tmp40,tmp41) do begin
          ExCheckpoint;
          if Binary('IN',v36,v35).V.Truth then begin
            v34.V.Item(Binary('-',Binary('+',Binary('+',Binary('*',v37,Num(3)),Num(2)),Num(2)),v36).V.N).V.Put(TextValue(#45));
          end;
          Advance(v36,tmp41);
        end;
        v35.V.Put(Binary('>>',v35,Num(4)));
        Advance(v37,tmp39);
      end;
    end;
    function proc43(const A: array of ICell): ICell; { pars_I }
    var
      v44: ICell; { pro }
      v45: ICell; { w }
      v46: ICell; { i }
      v47: ICell; { j }
      v48: ICell; { set }
      v49: ICell; { run }
      v50: ICell; { len }
      v51: ICell; { pos }
      tmp53: Integer;
      tmp54: Integer;
      tmp55: Integer;
      tmp56: Integer;
      tmp57: ICell;
      function proc52(const A: array of ICell): ICell; { ilg }
      begin
        Result := nil;
        CheckCount(A,0);
        H.Call('Terminal.print',[TextValue(#32#32#73#108#108#101#103#97#108#32#115#112#101#99#105#102#105#99#97#116#105#111#110#32#32#32#32#32#32#32#32#32#32#32#58#32#34#37#115#34#92#110#32#32#109#117#115#116#32#98#101#32#34#37#99#34#32#111#114#32#34#37#99#34#32#111#114#32#34#45#34#32#111#114#32#34#43#34#58#32#32#37#42#99#92#110),v45,v42.V.Item(v51.V.N),proc16([v42.V.Item(v51.V.N)]),Binary('+',v51,Num(1)),TextValue(#94)]);
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
    begin
      Result := nil;
      CheckCount(A,2);
      v44 := A[0];
      v45 := A[1].V.Clone;
      v46 := Scalar('INTEGER');
      v47 := Scalar('INTEGER');
      v48 := Scalar('BITSET');
      v49 := Scalar('BITSET');
      v50 := Scalar('INTEGER');
      v51 := Scalar('INTEGER');
      v50.V.Put(Num(0));
      while Bool(Binary('<=',v50,Builtin('HIGH',[v45])).V.Truth and Binary('#',v45.V.Item(v50.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v50]);
      end;
      if Binary('<',v50,Num(11)).V.Truth then begin
        v51.V.Put(v50);
        proc52([]);
      end;
      v48.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(11)));
      v49.V.Put(Scalar('BITSET'));
      v51.V.Put(Num(0));
      if Bool(Binary('=',proc16([v45.V.Item(v51.V.N)]),proc16([v42.V.Item(v51.V.N)])).V.Truth or Binary('=',v45.V.Item(v51.V.N),TextValue(#43)).V.Truth).V.Truth then begin
        v49.V.Put(Binary('+',v49,H.Lookup('BIO.run_priv')));
      end
      else
      if Binary('#',v45.V.Item(v51.V.N),TextValue(#45)).V.Truth then begin
        proc52([]);
      end;
      Builtin('INC',[v51]);
      if Bool(Binary('=',proc16([v45.V.Item(v51.V.N)]),proc16([v42.V.Item(v51.V.N)])).V.Truth or Binary('=',v45.V.Item(v51.V.N),TextValue(#43)).V.Truth).V.Truth then begin
        v49.V.Put(Binary('+',v49,H.Lookup('BIO.run_uid')));
      end
      else
      if Binary('#',v45.V.Item(v51.V.N),TextValue(#45)).V.Truth then begin
        proc52([]);
      end;
      Builtin('INC',[v51]);
      v46.V.Put(Num(0));
      tmp53 := Num(2).V.N;
      tmp54 := Num(1).V.N;
      while InLoop(v46,tmp53,tmp54) do begin
        ExCheckpoint;
        v47.V.Put(Num(0));
        tmp55 := Num(2).V.N;
        tmp56 := Num(1).V.N;
        while InLoop(v47,tmp55,tmp56) do begin
          ExCheckpoint;
          tmp57 := v47.V.Clone;
          if Matches(tmp57,Num(0),nil) then begin
            if Bool(Binary('=',proc16([v45.V.Item(v51.V.N)]),proc16([v42.V.Item(v51.V.N)])).V.Truth or Binary('=',v45.V.Item(v51.V.N),TextValue(#43)).V.Truth).V.Truth then begin
              v48.V.Put(Binary('-',v48,H.Lookup('BIO.own_read')));
            end
            else
            if Binary('#',v45.V.Item(v51.V.N),TextValue(#45)).V.Truth then begin
              proc52([]);
            end;
            Builtin('INC',[v51]);
          end else
          if Matches(tmp57,Num(1),nil) then begin
            if Bool(Binary('=',proc16([v45.V.Item(v51.V.N)]),proc16([v42.V.Item(v51.V.N)])).V.Truth or Binary('=',v45.V.Item(v51.V.N),TextValue(#43)).V.Truth).V.Truth then begin
              v48.V.Put(Binary('-',v48,H.Lookup('BIO.own_write')));
            end
            else
            if Binary('#',v45.V.Item(v51.V.N),TextValue(#45)).V.Truth then begin
              proc52([]);
            end;
            Builtin('INC',[v51]);
          end else
          if Matches(tmp57,Num(2),nil) then begin
            if Bool(Binary('=',proc16([v45.V.Item(v51.V.N)]),proc16([v42.V.Item(v51.V.N)])).V.Truth or Binary('=',v45.V.Item(v51.V.N),TextValue(#43)).V.Truth).V.Truth then begin
              v48.V.Put(Binary('-',v48,H.Lookup('BIO.own_exec')));
            end
            else
            if Binary('#',v45.V.Item(v51.V.N),TextValue(#45)).V.Truth then begin
              proc52([]);
            end;
            Builtin('INC',[v51]);
          end else
          raise EMxFault.Create('CASE range');
          Advance(v47,tmp56);
        end;
        v48.V.Put(Binary('>>',v48,Num(4)));
        Advance(v46,tmp54);
      end;
      v48.V.Put(Binary('<<',v48,Num(12)));
      v44.V.Put(Binary('+',v49,v48));
    end;
    function proc58(const A: array of ICell): ICell; { pars_II }
    var
      v59: ICell; { w }
      v60: ICell; { shift }
      v61: ICell; { i }
      v62: ICell; { len }
      v63: ICell; { x }
      tmp66: ICell;
      tmp67: ICell;
      function proc64(const A: array of ICell): ICell; { set }
      var
        v65: ICell; { y }
      begin
        Result := nil;
        CheckCount(A,1);
        v65 := A[0].V.Clone;
        if v63.V.Truth then begin
          v8.V.Put(Binary('-',v8,v65));
          v7.V.Put(Binary('+',v7,v65));
        end
        else begin
          v8.V.Put(Binary('+',v8,v65));
          v7.V.Put(Binary('-',v7,v65));
        end;
      end;
    begin
      Result := nil;
      CheckCount(A,1);
      v59 := A[0].V.Clone;
      v60 := Scalar('INTEGER');
      v61 := Scalar('INTEGER');
      v62 := Scalar('INTEGER');
      v63 := Scalar('BOOLEAN');
      v62.V.Put(H.Call('Strings.len',[v59]));
      if Binary('<',v62,Num(3)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if Bool(Binary('#',v59.V.Item(Num(1).V.N),TextValue(#45)).V.Truth and Binary('#',v59.V.Item(Num(1).V.N),TextValue(#43)).V.Truth).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      tmp66 := proc16([v59.V.Item(Num(0).V.N)]).V.Clone;
      if Matches(tmp66,TextValue(#65),nil) then begin
        v60.V.Put(Num(2));
      end else
      if Matches(tmp66,TextValue(#71),nil) then begin
        v60.V.Put(Num(1));
      end else
      if Matches(tmp66,TextValue(#79),nil) then begin
        v60.V.Put(Num(0));
      end else
      begin
        Exit(Bool(False).V.Clone);
      end;
      v61.V.Put(Num(1));
      while Binary('<',v61,v62).V.Truth do begin
        ExCheckpoint;
        tmp67 := proc16([v59.V.Item(v61.V.N)]).V.Clone;
        if Matches(tmp67,TextValue(#43),nil) then begin
          v63.V.Put(Bool(True));
        end else
        if Matches(tmp67,TextValue(#45),nil) then begin
          v63.V.Put(Bool(False));
        end else
        if Matches(tmp67,TextValue(#82),nil) then begin
          proc64([Binary('<<',H.Lookup('BIO.own_read'),Binary('*',v60,Num(4)))]);
        end else
        if Matches(tmp67,TextValue(#87),nil) then begin
          proc64([Binary('<<',H.Lookup('BIO.own_write'),Binary('*',v60,Num(4)))]);
        end else
        if Matches(tmp67,TextValue(#88),nil) then begin
          proc64([Binary('<<',H.Lookup('BIO.own_exec'),Binary('*',v60,Num(4)))]);
        end else
        if Matches(tmp67,TextValue(#80),nil) then begin
          proc64([H.Lookup('BIO.run_priv')]);
        end else
        if Matches(tmp67,TextValue(#85),nil) then begin
          proc64([H.Lookup('BIO.run_uid')]);
        end else
        begin
          Exit(Bool(False).V.Clone);
        end;
        Builtin('INC',[v61]);
      end;
      Exit(Bool(True).V.Clone);
    end;
    function proc68(const A: array of ICell): ICell; { chmode_one }
    var
      v69: ICell; { dir }
      v70: ICell; { name }
      v71: ICell; { f }
      v72: ICell; { i }
      v73: ICell; { ous }
      v74: ICell; { ogr }
      v75: ICell; { nus }
      v76: ICell; { ngr }
      v77: ICell; { old }
      v78: ICell; { new }
      v79: ICell; { gnew }
      v80: ICell; { unew }
      v81: ICell; { n }
      v82: ICell; { U }
      function proc83(const A: array of ICell): ICell; { get }
      var
        v84: ICell; { x }
        v85: ICell; { i }
      begin
        Result := nil;
        CheckCount(A,2);
        v84 := A[0];
        v85 := A[1].V.Clone;
        if v82.V.Field('done').V.Truth then begin
          H.Call('Strings.print',[v84,TextValue(#37#45#53#115),v82.V.Field('name')]);
        end
        else begin
          H.Call('Strings.print',[v84,TextValue(#32#37#48#51#100#32),v85]);
        end;
      end;
    begin
      Result := nil;
      CheckCount(A,2);
      v69 := A[0].V.Clone;
      v70 := A[1].V.Clone;
      v71 := H.NewValue('BIO.FILE');
      v72 := Scalar('INTEGER');
      v73 := Scalar('INTEGER');
      v74 := Scalar('INTEGER');
      v75 := Scalar('INTEGER');
      v76 := Scalar('INTEGER');
      v77 := Scalar('BITSET');
      v78 := Scalar('BITSET');
      v79 := Vector(Num(15).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v80 := Vector(Num(15).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v81 := Vector(Num(15).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v82 := H.NewValue('Users.USER');
      H.Call('BIO.fopen',[v69,v71,v70,TextValue('')]);
      proc18([TextValue(#111#112#101#110),v70]);
      H.Call('BIO.get_attr',[v71,H.Lookup('BIO.a_uid'),v73]);
      proc18([TextValue(#103#101#116#95#117#105#100),v70]);
      H.Call('BIO.get_attr',[v71,H.Lookup('BIO.a_gid'),v74]);
      proc18([TextValue(#103#101#116#95#103#105#100),v70]);
      H.Call('BIO.get_attr',[v71,H.Lookup('BIO.a_pro'),v77]);
      if v6.V.Truth then begin
        if v15.V.Truth then begin
          v78.V.Put(v2);
        end
        else begin
          v78.V.Put(Binary('+',Binary('*',Binary('+',H.Lookup('BIO.run_priv'),H.Lookup('BIO.run_uid')),Binary('-',Binary('+',v77,v7),v8)),Binary('*',Binary('/',Binary('+',H.Lookup('BIO.run_priv'),H.Lookup('BIO.run_uid')),AddRange(Scalar('BITSET'),Num(0),Num(31))),Binary('+',Binary('-',v77,v7),v8))));
        end;
      end
      else begin
        v78.V.Put(v77);
      end;
      if v5.V.Truth then begin
        v75.V.Put(v3.V.Field('usr'));
        v76.V.Put(v3.V.Field('gro'));
      end
      else begin
        v75.V.Put(v73);
        v76.V.Put(v74);
      end;
      if Bool(Bool(Binary('=',v77,v78).V.Truth and Binary('=',v73,v75).V.Truth).V.Truth and Binary('=',v74,v76).V.Truth).V.Truth then begin
        H.Call('BIO.close',[v71]);
        proc18([TextValue(#99#108#111#115#101),v70]);
        Exit;
      end;
      if H.Call('tskEnv.ipr',[]).V.Truth then begin
        v10.V.Put(Bool(False));
        v11.V.Put(Bool(False));
      end;
      if Bool(Unary('NOT',v13).V.Truth and v10.V.Truth).V.Truth then begin
        if proc29([v70]).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#92#114)]);
          H.Call('Terminal.erase_line',[Num(0)]);
        end
        else begin
          H.Call('Terminal.print',[TextValue(#92#110)]);
          H.Call('BIO.purge',[v71]);
          proc18([TextValue(#112#117#114#103#101),v70]);
          Exit;
        end;
      end;
      proc26([v70]);
      if Binary('#',v77,v78).V.Truth then begin
        H.Call('BIO.chaccess',[v71,v78]);
        proc18([TextValue(#99#104#97#110#103#101#95#109#111#100#101),v70]);
      end;
      if Bool(Binary('#',v73,v75).V.Truth or Binary('#',v74,v76).V.Truth).V.Truth then begin
        H.Call('BIO.chowner',[v71,v75,v76]);
        proc18([TextValue(#99#104#97#110#103#101#95#111#119#110#101#114),v70]);
      end;
      H.Call('BIO.close',[v71]);
      proc18([TextValue(#99#108#111#115#101),v70]);
      if H.Call('tskEnv.ipr',[]).V.Truth then begin
        Exit;
      end;
      proc33([v81,v78]);
      v82.V.Field('usr').V.Put(v75);
      H.Call('Users.get_user',[v82]);
      proc83([v80,v82.V.Field('usr')]);
      v82.V.Field('gro').V.Put(v76);
      H.Call('Users.get_group',[v82]);
      proc83([v79,v82.V.Field('gro')]);
      if H.Call('tskEnv.ipr',[]).V.Truth then begin
        Exit;
      end;
      if v11.V.Truth then begin
        H.Call('Terminal.print',[TextValue(#124#37#115#124#32#32#37#115#32#37#115#32#32),v81,v80,v79]);
        proc23([Num(1),v70]);
        H.Call('Terminal.print',[TextValue(#92#110)]);
      end;
    end;
    function proc86(const A: array of ICell): ICell; { chmode_tree }
    var
      v87: ICell; { patt }
      v88: ICell; { dir }
      v89: ICell; { mode }
      v90: ICell; { tree }
      v91: ICell; { name }
      v92: ICell; { len }
    begin
      Result := nil;
      CheckCount(A,1);
      v87 := A[0];
      v88 := H.NewValue('BIO.FILE');
      v89 := Scalar('BITSET');
      v90 := H.NewValue('fsWalk.TREE');
      v91 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v92 := Scalar('INTEGER');
      if Binary('=',v87,TextValue(#47#0)).V.Truth then begin
        if v9.V.Truth then begin
          v4.V.Put(TextValue(#46));
          proc68([H.Lookup('BIO.null'),v87]);
        end;
        Exit;
      end;
      v92.V.Put(H.Call('Strings.len',[v87]));
      H.Call('fsWalk.walk',[v90,v87,Bool(False)]);
      if Unary('NOT',H.Lookup('fsWalk.done')).V.Truth then begin
        proc21([v87]);
        Builtin('HALT',[H.Lookup('fsWalk.error')]);
      end;
      while H.Call('fsWalk.next_dir',[v90]).V.Truth do begin
        ExCheckpoint;
        if Unary('NOT',H.Lookup('fsWalk.done')).V.Truth then begin
          proc21([v87]);
        end;
        H.Call('fsWalk.dpath',[v90,v4]);
        v13.V.Put(Bool(False));
        v14.V.Put(Bool(False));
        v88.V.Put(H.Call('fsWalk.dir',[v90]));
        while Bool(H.Call('fsWalk.next_entry',[v90,v91,v89]).V.Truth and Unary('NOT',v14).V.Truth).V.Truth do begin
          ExCheckpoint;
          if Unary('NOT',H.Lookup('fsWalk.done')).V.Truth then begin
            proc21([v91]);
          end;
          if Bool(Bool(Binary('=',Binary('*',H.Lookup('BIO.e_esc'),v89),Scalar('BITSET')).V.Truth and Binary('#',v91,TextValue(#46#46)).V.Truth).V.Truth and Bool(v12.V.Truth or Binary('=',v9,Binary('#',Binary('*',H.Lookup('BIO.e_dir'),v89),Scalar('BITSET'))).V.Truth).V.Truth).V.Truth then begin
            proc68([v88,v91]);
          end;
        end;
        if Unary('NOT',H.Lookup('fsWalk.done')).V.Truth then begin
          proc21([v87]);
        end;
      end;
      if Unary('NOT',H.Lookup('fsWalk.done')).V.Truth then begin
        proc21([v87]);
      end;
      H.Call('fsWalk.dispose',[v90]);
    end;
    function proc93(const A: array of ICell): ICell; { flags }
    var
      v94: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,0);
      v94 := Scalar('STRING');
      v9.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#100)]));
      v10.V.Put(Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#113)])));
      v11.V.Put(Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#118)])));
      v12.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#84)]));
      if Bool(H.Call('tskEnv.ipr',[]).V.Truth and v10.V.Truth).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#92#110#114#109#58#32#45#113#32#107#101#121#32#99#97#110#32#110#111#116#32#98#101#32#111#109#109#105#116#101#100#32#105#110#32#105#110#100#101#112#101#110#100#101#110#116#32#114#117#110#32#109#111#100#101#92#110)]);
        Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
      end;
      if H.Call('tskEnv.ipr',[]).V.Truth then begin
        v11.V.Put(Bool(False));
      end;
    end;
  begin
    Result := nil;
    v2 := Scalar('BITSET');
    v3 := H.NewValue('Users.USER');
    v4 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v5 := Scalar('BOOLEAN');
    v6 := Scalar('BOOLEAN');
    v7 := Scalar('BITSET');
    v8 := Scalar('BITSET');
    v9 := Scalar('BOOLEAN');
    v10 := Scalar('BOOLEAN');
    v11 := Scalar('BOOLEAN');
    v12 := Scalar('BOOLEAN');
    v13 := Scalar('BOOLEAN');
    v14 := Scalar('BOOLEAN');
    v15 := Scalar('BOOLEAN');
    v42 := TextValue(#112#117#114#119#120#114#119#120#114#119#120);
    v95 := Scalar('STRING');
    v96 := Scalar('INTEGER');
    if Bool(Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth or H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth).V.Truth then begin
      proc1([]);
    end;
    v7.V.Put(Scalar('BITSET'));
    v8.V.Put(Scalar('BITSET'));
    v2.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(11)));
    v6.V.Put(H.Call('tskArgs.string',[TextValue(#112#114#111),v95]));
    if v6.V.Truth then begin
      v15.V.Put(Bool(True));
      proc43([v2,v95]);
    end
    else begin
      v15.V.Put(Bool(False));
      v96.V.Put(Num(0));
      v96.V.Put(Num(1));
      tmp97 := Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N;
      tmp98 := Num(1).V.N;
      while InLoop(v96,tmp97,tmp98) do begin
        ExCheckpoint;
        if proc58([H.Lookup('tskArgs.words').V.Item(v96.V.N)]).V.Truth then begin
          v6.V.Put(Bool(True));
        end;
        Advance(v96,tmp98);
      end;
    end;
    v3.V.Field('done').V.Put(Bool(False));
    v5.V.Put(Bool(False));
    if H.Call('tskArgs.string',[TextValue(#111#119#110#101#114),v95]).V.Truth then begin
      H.Call('Strings.copy',[v3.V.Field('name'),v95]);
      H.Call('Users.find',[v3]);
      if v3.V.Field('done').V.Truth then begin
        H.Call('Users.get_user',[v3]);
        v5.V.Put(Bool(True));
      end
      else begin
        H.Call('Terminal.print',[TextValue(#78#111#32#115#117#99#104#32#117#115#101#114#58#32#34#37#115#34#92#110),v95]);
        Builtin('HALT',[H.Lookup('defErrors.no_entry')]);
      end;
    end;
    proc93([]);
    if Bool(v6.V.Truth or v5.V.Truth).V.Truth then begin
      proc86([H.Lookup('tskArgs.words').V.Item(Num(0).V.N)]);
    end
    else begin
      proc1([]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.a_gid','BIO.a_pro','BIO.a_uid','BIO.chaccess','BIO.chowner','BIO.close','BIO.done','BIO.e_dir','BIO.e_esc','BIO.error','BIO.fopen','BIO.get_attr','BIO.null','BIO.own_exec','BIO.own_read','BIO.own_write','BIO.purge','BIO.run_priv','BIO.run_uid','Keyboard.bell','Keyboard.can','Keyboard.read','StdIO.print','Strings.copy','Strings.len','Strings.print','Terminal.Write','Terminal.erase_line','Terminal.perror','Terminal.print','Users.USER','Users.find','Users.get_group','Users.get_user','defErrors.bad_parm','defErrors.no_entry','fsWalk.TREE','fsWalk.dir','fsWalk.dispose','fsWalk.done','fsWalk.dpath','fsWalk.error','fsWalk.next_dir','fsWalk.next_entry','fsWalk.pos','fsWalk.walk','tskArgs.flag','tskArgs.string','tskArgs.words','tskEnv.info','tskEnv.ipr','tskEnv.put_str']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
