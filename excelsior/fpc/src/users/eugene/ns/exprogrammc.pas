unit ExProgrammc;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { mc }
  var
    v1: ICell; { sou }
    v2: ICell; { cpu }
    v3: ICell; { opts }
    v4: ICell; { sopts }
    v5: ICell; { text }
    v6: ICell; { super }
    v7: ICell; { errs }
    v8: ICell; { errlim }
    v9: ICell; { line }
    v10: ICell; { LINE }
    v11: ICell; { time }
    v12: ICell; { TIME }
    v13: ICell; { iotime }
    v14: ICell; { IOTIME }
    v15: ICell; { files }
    v16: ICell; { code }
    v17: ICell; { info }
    v59: ICell; { sym }
    v60: ICell; { out }
    v61: ICell; { txt }
    v62: ICell; { i }
    tmp63: Integer;
    tmp64: Integer;
    function proc18(const A: array of ICell): ICell; { show_err_ln }
    var
      v19: ICell; { l }
      v20: ICell; { c }
      v21: ICell; { source }
      v22: ICell; { s }
      v23: ICell; { i }
    begin
      Result := nil;
      CheckCount(A,3);
      v19 := A[0].V.Clone;
      v20 := A[1].V.Clone;
      v21 := A[2];
      v22 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v23 := Scalar('INTEGER');
      H.Call('Strings.copy',[v22,v21]);
      v23.V.Put(Num(0));
      while Bool(Binary('<',v23,Num(71)).V.Truth and Binary('#',v22.V.Item(v23.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v23]);
      end;
      v22.V.Item(Binary('+',v23,Num(1)).V.N).V.Put(Character(0));
      while Binary('>',v23,v20).V.Truth do begin
        ExCheckpoint;
        v22.V.Item(v23.V.N).V.Put(v22.V.Item(Binary('-',v23,Num(1)).V.N));
        Builtin('DEC',[v23]);
      end;
      v22.V.Item(v23.V.N).V.Put(TextValue(#36));
      H.Call('StdIO.print',[TextValue(#37#52#100#58#32#37#45#55#50#46#55#50#115#92#110),v19,v22]);
    end;
    function proc24(const A: array of ICell): ICell; { stop }
    var
      v25: ICell; { text }
    begin
      Result := nil;
      CheckCount(A,1);
      v25 := A[0].V.Clone;
      StoreValue(v25.V.Deref.V.Field('done'),Bool(False));
    end;
    function proc26(const A: array of ICell): ICell; { error }
    var
      v27: ICell; { l }
      v28: ICell; { c }
      v29: ICell; { s }
      v30: ICell; { format }
      v31: ICell; { arg }
    begin
      Result := nil;
      CheckCount(A,5);
      v27 := A[0].V.Clone;
      v28 := A[1].V.Clone;
      v29 := A[2];
      v30 := A[3];
      v31 := A[4];
      if Binary('<',v7,v8).V.Truth then begin
        Builtin('INC',[v7]);
        if H.Call('tskEnv.ipr',[]).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#34#37#115#34#58#32),v1]);
        end;
        if Binary('=',v29,TextValue('')).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#37#52#100#44#37#100#58#32),v27,v28]);
        end;
        H.Call('StdIO.print',[v30,v31]);
        H.Call('StdIO.print',[TextValue(#92#110)]);
        if Binary('#',v29,TextValue('')).V.Truth then begin
          proc18([v27,v28,v29]);
        end;
        if Binary('=',v7,v8).V.Truth then begin
          StoreValue(v5.V.Deref.V.Field('doio'),Callback(@proc24));
          H.Call('StdIO.print',[TextValue(#243#204#201#219#203#207#205#32#205#206#207#199#207#32#207#219#201#194#207#203#92#110)]);
          if H.Call('tskArgs.flag',[TextValue(#43),TextValue(#100)]).V.Truth then begin
            Builtin('HALT',[Num(1)]);
          end;
        end;
      end;
    end;
    function proc32(const A: array of ICell): ICell; { print }
    var
      v33: ICell; { format }
      v34: ICell; { arg }
    begin
      Result := nil;
      CheckCount(A,2);
      v33 := A[0];
      v34 := A[1];
      H.Call('Terminal.print',[v33,v34]);
      H.Call('Terminal.print',[TextValue(#92#110)]);
    end;
    function proc35(const A: array of ICell): ICell; { result }
    begin
      Result := nil;
      CheckCount(A,0);
      Builtin('INC',[v12,v11]);
      Builtin('INC',[v14,v13]);
      Builtin('INC',[v10,v9]);
      Builtin('INC',[v15]);
      Builtin('INC',[v16,H.Lookup('mcPars.code')]);
      v11.V.Put(Binary('DIV',v11,Num(1000)));
      v13.V.Put(Binary('DIV',v13,Num(1000)));
      if Binary('>',v7,Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#101#114#114#111#114#115#58#32#37#100#32#32#108#105#110#101#115#32#37#100#32#32#32#116#105#109#101#32#32#37#36#50#100#99#112#32#43#32#37#36#50#100#105#111#92#110),v7,v9,v11,v13]);
      end
      else begin
        if Binary('=',v11,Num(0)).V.Truth then begin
          v11.V.Put(Num(1));
          Builtin('DEC',[v13]);
        end;
        H.Call('Terminal.print',[TextValue(#108#105#110#101#115#32#37#100#32#32#32#116#105#109#101#32#32#37#36#50#100#99#112#32#43#32#37#36#50#100#105#111#32#32),v9,v11,v13]);
        if Binary('=',H.Lookup('mcPars.unit'),H.Lookup('coolDefs.def')).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#32#32#32#34#37#115#46#37#115#34),H.Lookup('mcPars.name'),TextValue(#115#121#109)]);
        end
        else begin
          H.Call('Terminal.print',[TextValue(#32#32#32#34#37#115#46#37#115#34#32#37#100#32#119#111#114#100#115),H.Lookup('mcPars.name'),TextValue(#99#111#100),H.Lookup('mcPars.code')]);
        end;
        H.Call('Terminal.print',[TextValue(#92#110)]);
      end;
    end;
    function proc36(const A: array of ICell): ICell; { total }
    begin
      Result := nil;
      CheckCount(A,0);
      v12.V.Put(Binary('DIV',v12,Num(1000)));
      v14.V.Put(Binary('DIV',v14,Num(1000)));
      if Binary('<=',v12,Num(0)).V.Truth then begin
        v12.V.Put(Num(1));
      end;
      H.Call('Terminal.print',[TextValue(#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#92#110)]);
      H.Call('Terminal.print',[TextValue(#102#105#108#101#115#32#37#100#32#32#108#105#110#101#115#32#37#100#32#32#116#105#109#101#32#99#112#117#37#36#50#100#58#37#36#50#100#32#32#105#111#37#36#50#100#58#37#36#50#100#32#32#115#112#101#101#100#32#37#100#32#108#47#109),v15,v10,Binary('DIV',v12,Num(60)),Binary('MOD',v12,Num(60)),Binary('DIV',v14,Num(60)),Binary('MOD',v14,Num(60)),Binary('DIV',Binary('*',v10,Num(60)),v12)]);
      if Binary('>',v16,Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#32#32#99#111#100#101#32#37#100#32#119#111#114#100#115),v16]);
      end;
      H.Call('Terminal.print',[TextValue(#92#110)]);
    end;
    function proc37(const A: array of ICell): ICell; { ini }
    var
      v38: ICell; { xxxx }
      v39: ICell; { name }
      v40: ICell; { unit }
      v41: ICell; { print }
    begin
      Result := nil;
      CheckCount(A,4);
      v38 := A[0];
      v39 := A[1];
      v40 := A[2].V.Clone;
      v41 := A[3].V.Clone;
      if Binary('=',v40,H.Lookup('coolDefs.code')).V.Truth then begin
        v11.V.Put(Binary('-',H.Call('Time.sys_time',[H.Lookup('Time.milisec')]),v11));
      end;
      H.Call('coolIO.ini',[v38,v39,v40,v41]);
      if Bool(Binary('=',v40,H.Lookup('coolDefs.sym_in')).V.Truth and Unary('NOT',H.Call('tskEnv.ipr',[])).V.Truth).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#92#114)]);
        H.Call('Terminal.erase_line',[Num(0)]);
        H.Call('Terminal.print',[TextValue(#37#115#46#115#121#109#92#114),v39]);
      end;
    end;
    function proc42(const A: array of ICell): ICell; { exi }
    var
      v43: ICell; { x }
    begin
      Result := nil;
      CheckCount(A,1);
      v43 := A[0];
      if Binary('=',v43.V.Deref.V.Field('kind'),H.Lookup('coolDefs.sym_in')).V.Truth then begin
        v11.V.Put(H.Call('Time.sys_time',[H.Lookup('Time.milisec')]));
      end;
      H.Call('coolIO.exi',[v43]);
    end;
    function proc44(const A: array of ICell): ICell; { get_str }
    var
      v45: ICell; { text }
    begin
      Result := nil;
      CheckCount(A,1);
      v45 := A[0].V.Clone;
      v6.V.Invoke([v45]);
      Builtin('INC',[v9]);
      if Binary('=',Binary('MOD',v9,Num(64)),Num(0)).V.Truth then begin
        if Unary('NOT',H.Call('tskEnv.ipr',[])).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#92#114)]);
          H.Call('Terminal.erase_line',[Num(0)]);
          H.Call('Terminal.print',[TextValue(#37#100#92#114),v9]);
        end;
        if Binary('>',v7,Num(0)).V.Truth then begin
          H.Call('Strings.print',[v17,TextValue(#42#37#100#42#32#37#115#32#32#37#100),v7,v1,v9]);
        end
        else begin
          H.Call('Strings.print',[v17,TextValue(#37#115#32#32#37#100),v1,v9]);
        end;
        H.Call('tskEnv.put_str',[H.Lookup('tskEnv.info'),v17,Bool(True)]);
      end;
    end;
    function proc46(const A: array of ICell): ICell; { parser }
    begin
      Result := nil;
      CheckCount(A,0);
      v7.V.Put(Num(0));
      v9.V.Put(Num(0));
      v6.V.Put(v5.V.Deref.V.Field('doio'));
      if Unary('NOT',H.Call('tskEnv.ipr',[])).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#115#32#91#37#100#44#37#115#93#32#34#37#115#34#92#110),H.Lookup('mcPars.vers'),v2,v4,v1]);
      end;
      H.Call('Strings.print',[v17,TextValue(#37#115#32#32#37#100),v1,v9]);
      H.Call('tskEnv.put_str',[H.Lookup('tskEnv.info'),v17,Bool(True)]);
      StoreValue(v5.V.Deref.V.Field('doio'),Callback(@proc44));
      v13.V.Put(H.Call('Time.sys_time',[H.Lookup('Time.milisec')]));
      v11.V.Put(v13);
      H.Call('mcPars.compile',[v5,Callback(@proc37),Callback(@proc42),Callback(@proc26),Callback(@proc32),v3,v2]);
      H.Call('pcSystem.release',[]);
      v11.V.Put(Binary('-',H.Call('Time.sys_time',[H.Lookup('Time.milisec')]),v11));
      v13.V.Put(Binary('-',Binary('-',H.Call('Time.sys_time',[H.Lookup('Time.milisec')]),v13),v11));
      if Unary('NOT',H.Call('tskEnv.ipr',[])).V.Truth then begin
        proc35([]);
      end;
    end;
    function proc47(const A: array of ICell): ICell; { extension }
    var
      v48: ICell; { s }
      v49: ICell; { n }
    begin
      Result := nil;
      CheckCount(A,1);
      v48 := A[0];
      v49 := Scalar('INTEGER');
      v49.V.Put(Binary('-',H.Call('Strings.len',[v48]),Num(1)));
      while Bool(Bool(Binary('>',v49,Num(0)).V.Truth and Binary('#',v48.V.Item(v49.V.N),TextValue(#46)).V.Truth).V.Truth and Binary('#',v48.V.Item(v49.V.N),TextValue(#47)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('DEC',[v49]);
      end;
      if Bool(Binary('>',v49,Num(0)).V.Truth and Binary('=',v48.V.Item(v49.V.N),TextValue(#46)).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('Strings.app',[v48,TextValue(#46#109)]);
    end;
    function proc50(const A: array of ICell): ICell; { set_opts }
    var
      v51: ICell; { x }
      v52: ICell; { i }
      v53: ICell; { c }
      v54: ICell; { s }
      tmp55: Integer;
      tmp56: Integer;
      tmp57: Integer;
      tmp58: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      v51 := Scalar('STRING');
      v52 := Scalar('INTEGER');
      v53 := Scalar('CHAR');
      v54 := Scalar('CHAR');
      v3.V.Put(H.Lookup('mcPars.opts'));
      if H.Call('tskArgs.string',[TextValue(#109#120#70#76#65#71#83),v51]).V.Truth then begin
        v52.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          if Bool(Binary('>=',v52,Builtin('HIGH',[v51])).V.Truth or Binary('=',v51.V.Item(v52.V.N),Character(0)).V.Truth).V.Truth then begin
            Break;
          end;
          v53.V.Put(Builtin('CAP',[v51.V.Item(v52.V.N)]));
          Builtin('INC',[v52]);
          v54.V.Put(v51.V.Item(v52.V.N));
          Builtin('INC',[v52]);
          if Bool(Binary('<',v53,TextValue(#65)).V.Truth or Binary('>',v53,TextValue(#90)).V.Truth).V.Truth then begin
            Break;
          end;
          if Binary('=',v54,TextValue(#43)).V.Truth then begin
            Builtin('INCL',[v3,Binary('-',Builtin('ORD',[v53]),Builtin('ORD',[TextValue(#65)]))]);
          end
          else
          if Binary('=',v54,TextValue(#45)).V.Truth then begin
            Builtin('EXCL',[v3,Binary('-',Builtin('ORD',[v53]),Builtin('ORD',[TextValue(#65)]))]);
          end
          else begin
            Break;
          end;
        end;
      end;
      v53.V.Put(TextValue(#97));
      tmp55 := TextValue(#122).V.N;
      tmp56 := Num(1).V.N;
      while InLoop(v53,tmp55,tmp56) do begin
        ExCheckpoint;
        if H.Call('tskArgs.flag',[TextValue(#45),v53]).V.Truth then begin
          Builtin('EXCL',[v3,Binary('-',Builtin('ORD',[v53]),Builtin('ORD',[TextValue(#97)]))]);
        end
        else
        if H.Call('tskArgs.flag',[TextValue(#43),v53]).V.Truth then begin
          Builtin('INCL',[v3,Binary('-',Builtin('ORD',[v53]),Builtin('ORD',[TextValue(#97)]))]);
        end;
        Advance(v53,tmp56);
      end;
      v52.V.Put(Num(0));
      v53.V.Put(TextValue(#65));
      tmp57 := TextValue(#90).V.N;
      tmp58 := Num(1).V.N;
      while InLoop(v53,tmp57,tmp58) do begin
        ExCheckpoint;
        if Binary('IN',Binary('-',Builtin('ORD',[v53]),Builtin('ORD',[TextValue(#65)])),v3).V.Truth then begin
          v4.V.Item(v52.V.N).V.Put(v53);
          Builtin('INC',[v52]);
        end;
        Advance(v53,tmp58);
      end;
      v4.V.Item(v52.V.N).V.Put(Character(0));
    end;
  begin
    Result := nil;
    v1 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v2 := Scalar('INTEGER');
    v3 := Scalar('BITSET');
    v4 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v5 := H.NewValue('coolDefs.io_ptr');
    v6 := Scalar('PROC');
    v7 := Scalar('INTEGER');
    v8 := Scalar('INTEGER');
    v9 := Scalar('INTEGER');
    v10 := Scalar('INTEGER');
    v11 := Scalar('INTEGER');
    v12 := Scalar('INTEGER');
    v13 := Scalar('INTEGER');
    v14 := Scalar('INTEGER');
    v15 := Scalar('INTEGER');
    v16 := Scalar('INTEGER');
    v17 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v59 := Scalar('STRING');
    v60 := Scalar('STRING');
    v61 := Scalar('STRING');
    v62 := Scalar('INTEGER');
    v10.V.Put(Num(0));
    v12.V.Put(Num(0));
    v14.V.Put(Num(0));
    v16.V.Put(Num(0));
    v15.V.Put(Num(0));
    if H.Call('tskArgs.string',[H.Lookup('tskEnv.sym'),v59]).V.Truth then begin
    end;
    if H.Call('tskArgs.string',[TextValue(#109#120#79#85#84),v60]).V.Truth then begin
    end;
    if H.Call('tskArgs.string',[TextValue(#109#120#84#69#88#84),v61]).V.Truth then begin
    end;
    H.Call('coolIO.set',[v61,v59,v60,Callback(@proc32)]);
    if Unary('NOT',H.Call('tskArgs.number',[TextValue(#109#120#69#82#82#76#73#77),v8])).V.Truth then begin
      v8.V.Put(Num(8));
    end;
    if Unary('NOT',H.Call('tskArgs.number',[TextValue(#109#120#67#80#85),v2])).V.Truth then begin
      v2.V.Put(H.Lookup('mcPars.cpu'));
    end;
    proc50([]);
    v62.V.Put(Num(0));
    tmp63 := Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N;
    tmp64 := Num(1).V.N;
    while InLoop(v62,tmp63,tmp64) do begin
      ExCheckpoint;
      H.Call('Strings.copy',[v1,H.Lookup('tskArgs.words').V.Item(v62.V.N)]);
      proc47([v1]);
      H.Call('coolIO.ini',[v5,v1,H.Lookup('coolDefs.text'),Callback(@proc32)]);
      if v5.V.Deref.V.Field('done').V.Truth then begin
        proc46([]);
        H.Call('coolIO.exi',[v5]);
      end;
      Advance(v62,tmp64);
    end;
    if Bool(Unary('NOT',H.Call('tskEnv.ipr',[])).V.Truth and Binary('>',v15,Num(1)).V.Truth).V.Truth then begin
      proc36([]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['StdIO.print','Strings.app','Strings.copy','Strings.len','Strings.print','Terminal.erase_line','Terminal.print','Time.milisec','Time.sys_time','coolDefs.PRINT','coolDefs.code','coolDefs.def','coolDefs.io_ptr','coolDefs.sym_in','coolDefs.text','coolIO.exi','coolIO.ini','coolIO.set','mcPars.code','mcPars.compile','mcPars.cpu','mcPars.name','mcPars.opts','mcPars.unit','mcPars.vers','pcSystem.release','tskArgs.flag','tskArgs.number','tskArgs.string','tskArgs.words','tskEnv.info','tskEnv.ipr','tskEnv.put_str','tskEnv.sym']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
