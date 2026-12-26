unit ExProgramm86;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { m86 }
  var
    v1: ICell; { sou }
    v2: ICell; { opts }
    v3: ICell; { sopts }
    v4: ICell; { text }
    v5: ICell; { super }
    v6: ICell; { errs }
    v7: ICell; { errlim }
    v8: ICell; { line }
    v9: ICell; { LINE }
    v10: ICell; { time }
    v11: ICell; { TIME }
    v12: ICell; { iotime }
    v13: ICell; { IOTIME }
    v14: ICell; { files }
    v15: ICell; { code }
    v58: ICell; { sym }
    v59: ICell; { out }
    v60: ICell; { txt }
    v61: ICell; { cpu }
    v62: ICell; { i }
    tmp63: Integer;
    tmp64: Integer;
    function proc16(const A: array of ICell): ICell; { show_err_ln }
    var
      v17: ICell; { l }
      v18: ICell; { c }
      v19: ICell; { source }
      v20: ICell; { s }
      v21: ICell; { i }
    begin
      Result := nil;
      CheckCount(A,3);
      v17 := A[0].V.Clone;
      v18 := A[1].V.Clone;
      v19 := A[2];
      v20 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v21 := Scalar('INTEGER');
      H.Call('Strings.copy',[v20,v19]);
      v21.V.Put(Num(0));
      while Bool(Binary('<',v21,Num(71)).V.Truth and Binary('#',v20.V.Item(v21.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v21]);
      end;
      v20.V.Item(Binary('+',v21,Num(1)).V.N).V.Put(Character(0));
      while Binary('>',v21,v18).V.Truth do begin
        ExCheckpoint;
        v20.V.Item(v21.V.N).V.Put(v20.V.Item(Binary('-',v21,Num(1)).V.N));
        Builtin('DEC',[v21]);
      end;
      v20.V.Item(v21.V.N).V.Put(TextValue(#36));
      H.Call('Terminal.print',[TextValue(#37#52#100#58#32#37#45#55#50#46#55#50#115#92#110),v17,v20]);
    end;
    function proc22(const A: array of ICell): ICell; { stop }
    var
      v23: ICell; { text }
    begin
      Result := nil;
      CheckCount(A,1);
      v23 := A[0].V.Clone;
      StoreValue(v23.V.Deref.V.Field('done'),Bool(False));
    end;
    function proc24(const A: array of ICell): ICell; { error }
    var
      v25: ICell; { l }
      v26: ICell; { c }
      v27: ICell; { s }
      v28: ICell; { format }
      v29: ICell; { arg }
    begin
      Result := nil;
      CheckCount(A,5);
      v25 := A[0].V.Clone;
      v26 := A[1].V.Clone;
      v27 := A[2];
      v28 := A[3];
      v29 := A[4];
      if Binary('<',v6,v7).V.Truth then begin
        Builtin('INC',[v6]);
        if Binary('=',v27,TextValue('')).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#37#52#100#44#37#100#58#32),v25,v26]);
        end;
        H.Call('Terminal.print',[v28,v29]);
        H.Call('Terminal.print',[TextValue(#92#110)]);
        if Binary('#',v27,TextValue('')).V.Truth then begin
          proc16([v25,v26,v27]);
        end;
        if Binary('=',v6,v7).V.Truth then begin
          StoreValue(v4.V.Deref.V.Field('doio'),Callback(@proc22));
          H.Call('Terminal.print',[TextValue(#84#111#111#32#109#97#110#121#32#101#114#114#111#114#115#46#92#110)]);
          if H.Call('tskArgs.flag',[TextValue(#43),TextValue(#100)]).V.Truth then begin
            Builtin('HALT',[Num(1)]);
          end;
        end;
      end;
    end;
    function proc30(const A: array of ICell): ICell; { print }
    var
      v31: ICell; { format }
      v32: ICell; { arg }
    begin
      Result := nil;
      CheckCount(A,2);
      v31 := A[0];
      v32 := A[1];
      H.Call('Terminal.print',[v31,v32]);
      H.Call('Terminal.print',[TextValue(#92#110)]);
    end;
    function proc33(const A: array of ICell): ICell; { result }
    begin
      Result := nil;
      CheckCount(A,0);
      Builtin('INC',[v11,v10]);
      Builtin('INC',[v13,v12]);
      Builtin('INC',[v9,v8]);
      Builtin('INC',[v14]);
      Builtin('INC',[v15,H.Lookup('mcPars.code')]);
      v10.V.Put(Binary('DIV',v10,Num(1000)));
      v12.V.Put(Binary('DIV',v12,Num(1000)));
      if Binary('>',v6,Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#101#114#114#111#114#115#58#32#37#100#32#32#108#105#110#101#115#32#37#100#32#32#32#116#105#109#101#32#32#37#36#50#100#99#112#32#43#32#37#36#50#100#105#111#92#110),v6,v8,v10,v12]);
      end
      else begin
        if Binary('=',v10,Num(0)).V.Truth then begin
          v10.V.Put(Num(1));
          Builtin('DEC',[v12]);
        end;
        H.Call('Terminal.print',[TextValue(#108#105#110#101#115#32#37#100#32#32#32#116#105#109#101#32#32#37#36#50#100#99#112#32#43#32#37#36#50#100#105#111#32#32),v8,v10,v12]);
        if Binary('=',H.Lookup('mcPars.unit'),H.Lookup('coolDefs.def')).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#32#32#32#34#37#115#46#37#115#34),H.Lookup('mcPars.name'),TextValue(#115#121#109)]);
        end
        else begin
          H.Call('Terminal.print',[TextValue(#32#32#32#34#37#115#46#37#115#34#32#37#100#32#98#121#116#101#115),H.Lookup('mcPars.name'),TextValue(#111#98#106),H.Lookup('mcPars.code')]);
        end;
        H.Call('Terminal.print',[TextValue(#92#110)]);
      end;
    end;
    function proc34(const A: array of ICell): ICell; { total }
    begin
      Result := nil;
      CheckCount(A,0);
      v11.V.Put(Binary('DIV',v11,Num(1000)));
      v13.V.Put(Binary('DIV',v13,Num(1000)));
      if Binary('<=',v11,Num(0)).V.Truth then begin
        v11.V.Put(Num(1));
      end;
      H.Call('Terminal.print',[TextValue(#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#92#110)]);
      H.Call('Terminal.print',[TextValue(#102#105#108#101#115#32#37#100#32#32#108#105#110#101#115#32#37#100#32#32#116#105#109#101#32#99#112#117#37#36#50#100#58#37#36#50#100#32#32#105#111#37#36#50#100#58#37#36#50#100#32#32#115#112#101#101#100#32#37#100#32#108#47#109),v14,v9,Binary('DIV',v11,Num(60)),Binary('MOD',v11,Num(60)),Binary('DIV',v13,Num(60)),Binary('MOD',v13,Num(60)),Binary('DIV',Binary('*',v9,Num(60)),v11)]);
      if Binary('>',v15,Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#32#32#99#111#100#101#32#37#100#32#98#121#116#101#115),v15]);
      end;
      H.Call('Terminal.print',[TextValue(#92#110)]);
    end;
    function proc35(const A: array of ICell): ICell; { ini }
    var
      v36: ICell; { xxxx }
      v37: ICell; { name }
      v38: ICell; { unit }
      v39: ICell; { print }
    begin
      Result := nil;
      CheckCount(A,4);
      v36 := A[0];
      v37 := A[1];
      v38 := A[2].V.Clone;
      v39 := A[3].V.Clone;
      if Binary('=',v38,H.Lookup('coolDefs.code')).V.Truth then begin
        v10.V.Put(Binary('-',H.Call('Time.sys_time',[H.Lookup('Time.milisec')]),v10));
      end;
      H.Call('coolIO.ini',[v36,v37,v38,v39]);
      if Binary('=',v38,H.Lookup('coolDefs.sym_in')).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#92#114)]);
        H.Call('Terminal.erase_line',[Num(0)]);
        H.Call('Terminal.print',[TextValue(#37#115#46#115#121#109#92#114),v37]);
      end;
    end;
    function proc40(const A: array of ICell): ICell; { exi }
    var
      v41: ICell; { x }
    begin
      Result := nil;
      CheckCount(A,1);
      v41 := A[0];
      if Binary('=',v41.V.Deref.V.Field('kind'),H.Lookup('coolDefs.sym_in')).V.Truth then begin
        v10.V.Put(H.Call('Time.sys_time',[H.Lookup('Time.milisec')]));
      end;
      H.Call('coolIO.exi',[v41]);
    end;
    function proc42(const A: array of ICell): ICell; { get_str }
    var
      v43: ICell; { text }
    begin
      Result := nil;
      CheckCount(A,1);
      v43 := A[0].V.Clone;
      v5.V.Invoke([v43]);
      Builtin('INC',[v8]);
      if Binary('=',Binary('MOD',v8,Num(64)),Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#92#114)]);
        H.Call('Terminal.erase_line',[Num(0)]);
        H.Call('Terminal.print',[TextValue(#37#100#92#114),v8]);
      end;
    end;
    function proc44(const A: array of ICell): ICell; { parser }
    begin
      Result := nil;
      CheckCount(A,0);
      v6.V.Put(Num(0));
      v8.V.Put(Num(0));
      v5.V.Put(v4.V.Deref.V.Field('doio'));
      if Binary('=',H.Lookup('pcTab.cpu_mode'),Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#115#32#91#37#100#44#37#115#93#32#34#37#115#34#92#110),H.Lookup('mcPars.vers'),Binary('+',Binary('*',H.Lookup('pcTab.cpu_type'),Num(100)),Num(86)),v3,v1]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#115#32#91#37#100#112#44#37#115#93#32#34#37#115#34#92#110),H.Lookup('mcPars.vers'),Binary('+',Binary('*',H.Lookup('pcTab.cpu_type'),Num(100)),Num(86)),v3,v1]);
      end;
      StoreValue(v4.V.Deref.V.Field('doio'),Callback(@proc42));
      v12.V.Put(H.Call('Time.sys_time',[H.Lookup('Time.milisec')]));
      v10.V.Put(v12);
      H.Call('mcPars.compile',[v4,Callback(@proc35),Callback(@proc40),Callback(@proc24),Callback(@proc30),v2]);
      H.Call('pcSystem.release',[]);
      v10.V.Put(Binary('-',H.Call('Time.sys_time',[H.Lookup('Time.milisec')]),v10));
      v12.V.Put(Binary('-',Binary('-',H.Call('Time.sys_time',[H.Lookup('Time.milisec')]),v12),v10));
      proc33([]);
    end;
    function proc45(const A: array of ICell): ICell; { extension }
    var
      v46: ICell; { s }
      v47: ICell; { n }
    begin
      Result := nil;
      CheckCount(A,1);
      v46 := A[0];
      v47 := Scalar('INTEGER');
      v47.V.Put(Binary('-',H.Call('Strings.len',[v46]),Num(1)));
      while Bool(Bool(Binary('>',v47,Num(0)).V.Truth and Binary('#',v46.V.Item(v47.V.N),TextValue(#46)).V.Truth).V.Truth and Binary('#',v46.V.Item(v47.V.N),TextValue(#47)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('DEC',[v47]);
      end;
      if Bool(Binary('>',v47,Num(0)).V.Truth and Binary('=',v46.V.Item(v47.V.N),TextValue(#46)).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('Strings.app',[v46,TextValue(#46#109)]);
    end;
    function proc48(const A: array of ICell): ICell; { set_opts }
    var
      v49: ICell; { x }
      v50: ICell; { i }
      v51: ICell; { c }
      v52: ICell; { s }
      tmp53: Integer;
      tmp54: Integer;
      tmp55: Integer;
      tmp56: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      v49 := Scalar('STRING');
      v50 := Scalar('INTEGER');
      v51 := Scalar('CHAR');
      v52 := Scalar('CHAR');
      v2.V.Put(H.Lookup('mcPars.opts'));
      if H.Call('tskArgs.string',[TextValue(#109#99#70#76#65#71#83),v49]).V.Truth then begin
        v50.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          if Bool(Binary('>=',v50,Builtin('HIGH',[v49])).V.Truth or Binary('=',v49.V.Item(v50.V.N),Character(0)).V.Truth).V.Truth then begin
            Break;
          end;
          v51.V.Put(Builtin('CAP',[v49.V.Item(v50.V.N)]));
          Builtin('INC',[v50]);
          v52.V.Put(v49.V.Item(v50.V.N));
          Builtin('INC',[v50]);
          if Bool(Binary('<',v51,TextValue(#65)).V.Truth or Binary('>',v51,TextValue(#90)).V.Truth).V.Truth then begin
            Break;
          end;
          if Binary('=',v52,TextValue(#43)).V.Truth then begin
            Builtin('INCL',[v2,Binary('-',Builtin('ORD',[v51]),Builtin('ORD',[TextValue(#65)]))]);
          end
          else
          if Binary('=',v52,TextValue(#45)).V.Truth then begin
            Builtin('EXCL',[v2,Binary('-',Builtin('ORD',[v51]),Builtin('ORD',[TextValue(#65)]))]);
          end
          else begin
            Break;
          end;
        end;
      end;
      v51.V.Put(TextValue(#97));
      tmp53 := TextValue(#122).V.N;
      tmp54 := Num(1).V.N;
      while InLoop(v51,tmp53,tmp54) do begin
        ExCheckpoint;
        if H.Call('tskArgs.flag',[TextValue(#45),v51]).V.Truth then begin
          Builtin('EXCL',[v2,Binary('-',Builtin('ORD',[v51]),Builtin('ORD',[TextValue(#97)]))]);
        end
        else
        if H.Call('tskArgs.flag',[TextValue(#43),v51]).V.Truth then begin
          Builtin('INCL',[v2,Binary('-',Builtin('ORD',[v51]),Builtin('ORD',[TextValue(#97)]))]);
        end;
        Advance(v51,tmp54);
      end;
      v50.V.Put(Num(0));
      v51.V.Put(TextValue(#65));
      tmp55 := TextValue(#90).V.N;
      tmp56 := Num(1).V.N;
      while InLoop(v51,tmp55,tmp56) do begin
        ExCheckpoint;
        if Binary('IN',Binary('-',Builtin('ORD',[v51]),Builtin('ORD',[TextValue(#65)])),v2).V.Truth then begin
          v3.V.Item(v50.V.N).V.Put(v51);
          Builtin('INC',[v50]);
        end;
        Advance(v51,tmp56);
      end;
      v3.V.Item(v50.V.N).V.Put(Character(0));
    end;
    function proc57(const A: array of ICell): ICell; { help }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#32#32#34#109#56#54#34#32#77#111#100#117#108#97#45#50#32#99#111#109#112#105#108#101#114#32#102#111#114#32#73#110#116#101#108#32#120#56#54#32#109#105#99#114#111#112#114#111#99#101#115#115#111#114#115#46#92#110)]);
      H.Call('Terminal.print',[TextValue(#117#115#97#103#101#58#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#109#56#54#32#60#102#105#108#101#32#110#97#109#101#62#32#91#60#107#101#121#115#62#93#92#110)]);
      H.Call('Terminal.print',[TextValue(#107#101#121#115#58#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#109#99#67#80#85#32#32#32#32#32#99#112#117#32#116#121#112#101#58#32#56#54#44#49#56#54#44#50#56#54#44#50#56#54#112#44#51#56#54#44#51#56#54#112#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#109#99#69#82#82#76#73#77#32#32#101#114#114#111#114#115#32#108#105#109#105#116#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#109#99#79#85#84#32#32#32#32#32#111#117#116#112#117#116#32#100#105#114#101#99#116#111#114#121#32#110#97#109#101#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#109#99#84#69#88#84#32#32#32#32#115#111#117#114#99#101#32#100#105#114#101#99#116#111#114#121#32#110#97#109#101#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#109#99#83#89#77#32#32#32#32#32#100#105#114#101#99#116#111#114#121#32#110#97#109#101#32#102#111#114#32#115#121#109#46#32#102#105#108#101#115#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#109#99#70#76#65#71#83#32#32#32#99#111#109#112#105#108#101#114#32#111#112#116#105#111#110#115#92#110)]);
    end;
  begin
    Result := nil;
    v1 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v2 := Scalar('BITSET');
    v3 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v4 := H.NewValue('coolDefs.io_ptr');
    v5 := Scalar('PROC');
    v6 := Scalar('INTEGER');
    v7 := Scalar('INTEGER');
    v8 := Scalar('INTEGER');
    v9 := Scalar('INTEGER');
    v10 := Scalar('INTEGER');
    v11 := Scalar('INTEGER');
    v12 := Scalar('INTEGER');
    v13 := Scalar('INTEGER');
    v14 := Scalar('INTEGER');
    v15 := Scalar('INTEGER');
    v58 := Scalar('STRING');
    v59 := Scalar('STRING');
    v60 := Scalar('STRING');
    v61 := Scalar('STRING');
    v62 := Scalar('INTEGER');
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth then begin
      proc57([]);
      Builtin('HALT',[]);
    end;
    v9.V.Put(Num(0));
    v11.V.Put(Num(0));
    v13.V.Put(Num(0));
    v15.V.Put(Num(0));
    v14.V.Put(Num(0));
    if H.Call('tskArgs.string',[TextValue(#109#99#83#89#77),v58]).V.Truth then begin
    end;
    if H.Call('tskArgs.string',[TextValue(#109#99#79#85#84),v59]).V.Truth then begin
    end;
    if H.Call('tskArgs.string',[TextValue(#109#99#84#69#88#84),v60]).V.Truth then begin
    end;
    H.Call('coolIO.set',[v60,v58,v59,Callback(@proc30)]);
    if Unary('NOT',H.Call('tskArgs.number',[TextValue(#109#99#69#82#82#76#73#77),v7])).V.Truth then begin
      v7.V.Put(Num(8));
    end;
    if H.Call('tskArgs.string',[TextValue(#109#99#67#80#85),v61]).V.Truth then begin
      if Binary('=',v61,TextValue(#56#54)).V.Truth then begin
        H.Lookup('pcTab.cpu_type').V.Put(Num(0));
        H.Lookup('pcTab.cpu_mode').V.Put(Num(0));
      end
      else
      if Binary('=',v61,TextValue(#49#56#54)).V.Truth then begin
        H.Lookup('pcTab.cpu_type').V.Put(Num(1));
        H.Lookup('pcTab.cpu_mode').V.Put(Num(0));
      end
      else
      if Binary('=',v61,TextValue(#50#56#54)).V.Truth then begin
        H.Lookup('pcTab.cpu_type').V.Put(Num(2));
        H.Lookup('pcTab.cpu_mode').V.Put(Num(0));
      end
      else
      if Binary('=',v61,TextValue(#50#56#54#112)).V.Truth then begin
        H.Lookup('pcTab.cpu_type').V.Put(Num(2));
        H.Lookup('pcTab.cpu_mode').V.Put(Num(1));
      end
      else
      if Binary('=',v61,TextValue(#51#56#54)).V.Truth then begin
        H.Lookup('pcTab.cpu_type').V.Put(Num(3));
        H.Lookup('pcTab.cpu_mode').V.Put(Num(0));
      end
      else
      if Binary('=',v61,TextValue(#51#56#54#112)).V.Truth then begin
        H.Lookup('pcTab.cpu_type').V.Put(Num(3));
        H.Lookup('pcTab.cpu_mode').V.Put(Num(1));
      end
      else begin
        H.Call('Terminal.print',[TextValue(#87#97#114#110#105#110#103#58#32#105#108#108#101#103#97#108#32#118#97#108#117#101#32#111#102#32#109#99#67#80#85#58#32#37#115#46#92#110),v61]);
      end;
    end;
    proc48([]);
    v62.V.Put(Num(0));
    tmp63 := Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N;
    tmp64 := Num(1).V.N;
    while InLoop(v62,tmp63,tmp64) do begin
      ExCheckpoint;
      H.Call('Strings.copy',[v1,H.Lookup('tskArgs.words').V.Item(v62.V.N)]);
      proc45([v1]);
      H.Call('coolIO.ini',[v4,v1,H.Lookup('coolDefs.text'),Callback(@proc30)]);
      if v4.V.Deref.V.Field('done').V.Truth then begin
        proc44([]);
        H.Call('coolIO.exi',[v4]);
      end;
      Advance(v62,tmp64);
    end;
    if Binary('>',v14,Num(1)).V.Truth then begin
      proc34([]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Strings.app','Strings.copy','Strings.len','Terminal.erase_line','Terminal.print','Time.milisec','Time.sys_time','coolDefs.PRINT','coolDefs.code','coolDefs.def','coolDefs.io_ptr','coolDefs.sym_in','coolDefs.text','coolIO.exi','coolIO.ini','coolIO.set','mcPars.code','mcPars.compile','mcPars.name','mcPars.opts','mcPars.unit','mcPars.vers','pcSystem.release','pcTab.cpu_mode','pcTab.cpu_type','tskArgs.flag','tskArgs.number','tskArgs.string','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
