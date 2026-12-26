unit tester;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { tester }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v8: ICell;
    v9: ICell;
    v10: ICell;
    v11: ICell;
    v12: ICell;
    v13: ICell;
    v14: ICell;
    v15: ICell;
    v16: ICell;
    v17: ICell;
    v18: ICell;
    v19: ICell;
    v20: ICell;
    v21: ICell;
    v58: ICell;
    v86: ICell;
    v87: ICell;
    v88: ICell;
    v89: ICell;
    tmp90: Integer;
    tmp91: Integer;
    function p22(const A: array of ICell): ICell; { show_err_ln }
    var
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v23:=A[0].V.Clone;
      v24:=A[1].V.Clone;
      v25:=A[2].V.Clone;
      v26:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v27:=Scalar('INTEGER');
      H.Call('Strings.copy',[v26,v25]);
      v27.V.Put(Num(0));
      while Bool(ArcBinary('<',v27,Num(71)).V.Truth and ArcBinary('#',v26.V.Item(v27.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v27]);
      end;
      v26.V.Item(ArcBinary('+',v27,Num(1)).V.N).V.Put(Character(0));
      while ArcBinary('>',v27,v24).V.Truth do begin
        ExCheckpoint;
        v26.V.Item(v27.V.N).V.Put(v26.V.Item(ArcBinary('-',v27,Num(1)).V.N));
        Builtin('DEC',[v27]);
      end;
      v26.V.Item(v27.V.N).V.Put(TextValue(#36));
      H.Call('StdIO.print',[TextValue(#37#52#100#58#32#37#45#55#50#46#55#50#115#92#110),v23,v26]);
    end;
    function p28(const A: array of ICell): ICell; { stop }
    var
      v29: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v29:=A[0].V.Clone;
      StoreValue(v29.V.Deref.V.Field('done'),Bool(False));
    end;
    function p30(const A: array of ICell): ICell; { error }
    var
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v31:=A[0].V.Clone;
      v32:=A[1].V.Clone;
      v33:=A[2].V.Clone;
      v34:=A[3].V.Clone;
      v35:=A[4];
      if ArcBinary('<',v13,v14).V.Truth then begin
        Builtin('INC',[v13]);
        if ArcBinary('=',v33,TextValue('')).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#37#115#32#37#52#100#44#37#100#58#32),H.Lookup('mcPars.name'),ArcBinary('+',v21,v31),v32]);
        end;
        H.Call('StdIO.print',[v34,v35]);
        H.Call('StdIO.print',[TextValue(#92#110)]);
        if ArcBinary('#',v33,TextValue('')).V.Truth then begin
          p22([ArcBinary('+',v21,v31),v32,v33]);
        end;
        if ArcBinary('=',v13,v14).V.Truth then begin
          StoreValue(v5.V.Deref.V.Field('doio'),Callback(@p28));
          H.Call('StdIO.print',[TextValue(#243#204#201#219#203#207#205#32#205#206#207#199#207#32#207#219#201#194#207#203#92#110)]);
          if H.Call('tskArgs.flag',[TextValue(#43),TextValue(#100)]).V.Truth then begin
            Builtin('HALT',[Num(1)]);
          end;
        end;
      end;
    end;
    function p36(const A: array of ICell): ICell; { print }
    var
      v37: ICell;
      v38: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v37:=A[0].V.Clone;
      v38:=A[1];
      H.Call('Terminal.print',[v37,v38]);
      H.Call('Terminal.print',[TextValue(#92#110)]);
    end;
    function p39(const A: array of ICell): ICell; { result }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('INC',[v16,ArcBinary('-',v15,v21)]);
      Builtin('INC',[v18]);
      Builtin('INC',[v19,H.Lookup('mcPars.code')]);
      H.Call('StdIO.print',[TextValue(#34#37#115#34#58#32#32#101#114#114#111#114#115#58#32#37#100#32#32#108#105#110#101#115#32#37#100#92#110),H.Lookup('mcPars.name'),v13,ArcBinary('-',v15,v21)]);
    end;
    function p40(const A: array of ICell): ICell; { total }
    begin
      Result:=nil;
      CheckCount(A,0);
      v17.V.Put(ArcBinary('DIV',v17,Num(1000)));
      if ArcBinary('<=',v17,Num(0)).V.Truth then begin
        v17.V.Put(Num(1));
      end;
      H.Call('Terminal.print',[TextValue(#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#92#110)]);
      H.Call('Terminal.print',[TextValue(#102#105#108#101#115#32#37#100#32#32#108#105#110#101#115#32#37#100#32#32#116#105#109#101#32#37#36#50#100#58#37#36#50#100#32#32#115#112#101#101#100#32#37#100#32#108#47#109#92#110),v18,v16,ArcBinary('DIV',v17,Num(60)),ArcBinary('MOD',v17,Num(60)),ArcBinary('DIV',ArcBinary('*',v16,Num(60)),v17)]);
    end;
    function p41(const A: array of ICell): ICell; { null }
    var
      v42: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v42:=A[0].V.Clone;
      StoreValue(v42.V.Deref.V.Field('done'),Bool(True));
    end;
    function p43(const A: array of ICell): ICell; { ini }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v44:=A[0];
      v45:=A[1].V.Clone;
      v46:=A[2].V.Clone;
      v47:=A[3].V.Clone;
      if Bool(ArcBinary('=',v46,H.Lookup('coolDefs.ref')).V.Truth or Bool(ArcUnary('NOT',v9).V.Truth and ArcBinary('=',v46,H.Lookup('coolDefs.code')).V.Truth).V.Truth).V.Truth then begin
        H.Call('tester.STORAGE.NEW.Heap.NEW',[v44]);
        H.Call('tester.STORAGE.NEW.Heap.NEW',[v44.V.Deref.V.Field('buf')]);
        StoreValue(v44.V.Deref.V.Field('doio'),Callback(@p41));
        StoreValue(v44.V.Deref.V.Field('exts'),Scalar('ADDRESS'));
        StoreValue(v44.V.Deref.V.Field('kind'),v46);
        StoreValue(v44.V.Deref.V.Field('print'),v47);
        StoreValue(v44.V.Deref.V.Field('done'),Bool(True));
        Exit;
      end;
      H.Call('coolIO.ini',[v44,v45,v46,v47]);
    end;
    function p48(const A: array of ICell): ICell; { get_str }
    var
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v49:=A[0].V.Clone;
      v6.V.Invoke([v49]);
      if ArcBinary('=',v49.V.Deref.V.Field('buf').V.Item(Num(0).V.N),TextValue(#64)).V.Truth then begin
        StoreValue(v49.V.Deref.V.Field('done'),Bool(False));
        Exit;
      end;
      if v11.V.Truth then begin
        H.Call('StdIO.print',[TextValue(#37#115#92#110),v49.V.Deref.V.Field('buf')]);
      end;
      Builtin('INC',[v15]);
      if ArcBinary('=',ArcBinary('MOD',v15,Num(64)),Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#92#114)]);
        H.Call('Terminal.erase_line',[Num(0)]);
        H.Call('Terminal.print',[TextValue(#37#100#92#114),v15]);
      end;
    end;
    function p50(const A: array of ICell): ICell; { set_tags }
    var
      v51: ICell;
      v52: ICell;
      tmp53: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v51:=A[0].V.Clone;
      v52:=Scalar('INTEGER');
      v20.V.Put(Scalar('BITSET'));
      v52.V.Put(Num(1));
      while True do begin
        ExCheckpoint;
        tmp53 := v51.V.Item(v52.V.N).V.Clone;
        if Matches(tmp53,TextValue(#99),nil) then begin
          Builtin('INCL',[v20,Num(0)]);
        end else
        if Matches(tmp53,TextValue(#120),nil) then begin
          Builtin('INCL',[v20,Num(1)]);
        end else
        if Matches(tmp53,Character(0),nil) then begin
          Break;
        end else
        begin
          Break;
        end;
        Builtin('INC',[v52]);
      end;
    end;
    function p54(const A: array of ICell): ICell; { append }
    var
      v55: ICell;
      v56: ICell;
      v57: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v55:=A[0];
      v56:=A[1].V.Clone;
      v57:=Scalar('ADDRESS');
      H.Call('tester.STORAGE.NEW.Heap.NEW',[v57]);
      StoreValue(v57.V.Deref.V.Field('no'),v56);
      StoreValue(v57.V.Deref.V.Field('line'),v15);
      H.Call('Strings.copy',[v57.V.Deref.V.Field('name'),H.Lookup('mcPars.name')]);
      StoreValue(v57.V.Deref.V.Field('next'),v55);
      v55.V.Put(v57);
    end;
    function p59(const A: array of ICell): ICell; { copy }
    var
      v60: ICell;
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v60:=H.NewValue('BIO.FILE');
      v61:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      H.Call('BIO.open',[v60,v58,TextValue(#114)]);
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        Exit;
      end;
      while True do begin
        ExCheckpoint;
        H.Call('BIO.getstr',[v60,v61,Num(0)]);
        if ArcBinary('=',H.Lookup('BIO.iolen'),Num(0)).V.Truth then begin
          Break;
        end;
        H.Call('StdIO.print',[TextValue(#37#115#92#110),v61]);
      end;
      H.Call('BIO.close',[v60]);
    end;
    function p62(const A: array of ICell): ICell; { execute }
    var
      v63: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v63:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      if ArcUnary('NOT',v9).V.Truth then begin
        Exit;
      end;
      H.Call('Strings.print',[v63,TextValue(#37#115#46#99#111#100#32#62#37#115),H.Lookup('mcPars.name'),v58]);
      H.Call('myShell.system',[v63,H.Lookup('StdIO.print')]);
      H.Call('StdIO.print',[TextValue(#92#110)]);
      if ArcBinary('#',ArcBinary('IN',Num(1),v20),ArcBinary('=',H.Lookup('myShell.result'),Num(0))).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#42#42#42#32#101#120#101#99#117#116#105#111#110#32#42#42#42#92#110)]);
        p54([v7,H.Lookup('myShell.result')]);
      end;
      p59([]);
    end;
    function p64(const A: array of ICell): ICell; { memory }
    var
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v65:=A[0].V.Clone;
      v66:=Scalar('INTEGER');
      v67:=Scalar('INTEGER');
      v68:=Scalar('INTEGER');
      H.Call('Heap.statistics',[v66,v67,v68]);
      H.Call('StdIO.print',[TextValue(#37#115#32#111#115#61#37#100#32#102#114#101#101#61#37#100#32#117#115#101#114#61#37#100#92#110),v65,v66,v67,v68]);
    end;
    function p69(const A: array of ICell): ICell; { compile }
    var
      v70: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v70:=Scalar('INTEGER');
      while True do begin
        ExCheckpoint;
        v5.V.Deref.V.Field('doio').V.Invoke([v5]).V.Invoke([]);
        if ArcUnary('NOT',v5.V.Deref.V.Field('done')).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        if ArcBinary('=',v5.V.Deref.V.Field('buf').V.Item(Num(0).V.N),TextValue(#36)).V.Truth then begin
          Break;
        end;
      end;
      p50([v5.V.Deref.V.Field('buf')]);
      v13.V.Put(Num(0));
      v21.V.Put(v15);
      H.Call('StdIO.print',[TextValue(#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#92#110)]);
      if v10.V.Truth then begin
        p64([TextValue(#62#62#62)]);
      end;
      H.Call('pcGen.Ini',[]);
      if Bool(ArcUnary('NOT',v12).V.Truth and H.Call('Exceptions.traps',[v70]).V.Truth).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#34#37#115#34#58#32#42#42#42#32#99#111#109#112#105#108#97#116#105#111#110#32#97#98#111#114#116#101#100#32#37#104#32#42#42#42#92#110),H.Lookup('mcPars.name'),v70]);
        if Bool(ArcBinary('#',v70,Num(77)).V.Truth or ArcBinary('IN',Num(0),v20).V.Truth).V.Truth then begin
          p54([v8,ArcUnary('-',v70)]);
        end;
        H.Call('pcGen.Exi',[]);
        H.Call('pcSystem.release',[]);
        Exit(Bool(True).V.Clone);
      end;
      H.Call('mcPars.compile',[v5,Callback(@p43),H.Lookup('coolIO.exi'),Callback(@p30),Callback(@p36),v3,v2]);
      H.Call('pcGen.Exi',[]);
      H.Call('pcSystem.release',[]);
      if v10.V.Truth then begin
        p64([TextValue(#60#60#60)]);
      end;
      p39([]);
      if ArcBinary('#',ArcBinary('IN',Num(0),v20),ArcBinary('=',v13,Num(0))).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#42#42#42#32#99#111#109#112#105#108#97#116#105#111#110#32#42#42#42#92#110)]);
        p54([v8,v13]);
      end
      else
      if Bool(ArcBinary('=',H.Lookup('mcPars.unit'),H.Lookup('coolDefs.main')).V.Truth and ArcBinary('IN',Num(0),v20).V.Truth).V.Truth then begin
        p62([]);
      end;
      Exit(Bool(True).V.Clone);
    end;
    function p71(const A: array of ICell): ICell; { results }
    var
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v72:=Scalar('ADDRESS');
      H.Call('StdIO.print',[TextValue(#92#110#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#92#110)]);
      while ArcBinary('#',v8,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v8.V.Deref.V.Field('no'),Num(0)).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#37#48#52#100#58#32#37#45#49#54#115#32#207#219#201#194#203#193#32#206#197#32#207#194#206#193#210#213#214#197#206#193#92#110),v8.V.Deref.V.Field('line'),v8.V.Deref.V.Field('name')]);
        end
        else
        if ArcBinary('<',v8.V.Deref.V.Field('no'),Num(0)).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#37#48#52#100#58#32#37#45#49#54#115#32#210#193#218#215#193#204#58#32#37#104#92#110),v8.V.Deref.V.Field('line'),v8.V.Deref.V.Field('name'),ArcUnary('-',v8.V.Deref.V.Field('no'))]);
        end
        else begin
          H.Call('StdIO.print',[TextValue(#37#48#52#100#58#32#37#45#49#54#115#32#207#194#206#193#210#213#214#197#206#193#32#204#201#219#206#209#209#32#207#219#201#194#203#193#32#40#101#114#114#115#61#37#100#41#92#110),v8.V.Deref.V.Field('line'),v8.V.Deref.V.Field('name'),v8.V.Deref.V.Field('no')]);
        end;
        v72.V.Put(v8);
        v8.V.Put(v8.V.Deref.V.Field('next'));
        H.Call('tester.STORAGE.DISPOSE.Heap.DISPOSE',[v72]);
      end;
      while ArcBinary('#',v7,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v7.V.Deref.V.Field('no'),Num(0)).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#37#48#52#100#58#32#37#45#49#54#115#32#207#219#201#194#203#193#32#201#211#208#207#204#206#197#206#201#209#32#206#197#32#207#194#206#193#210#213#214#197#206#193#92#110),v7.V.Deref.V.Field('line'),v7.V.Deref.V.Field('name')]);
        end
        else begin
          H.Call('StdIO.perror',[v7.V.Deref.V.Field('no'),TextValue(#37#48#52#100#58#32#37#45#49#54#115#32#37#115#92#110),v7.V.Deref.V.Field('line'),v7.V.Deref.V.Field('name')]);
        end;
        v72.V.Put(v7);
        v7.V.Put(v7.V.Deref.V.Field('next'));
        H.Call('tester.STORAGE.DISPOSE.Heap.DISPOSE',[v72]);
      end;
    end;
    function p73(const A: array of ICell): ICell; { parser }
    begin
      Result:=nil;
      CheckCount(A,0);
      v15.V.Put(Num(0));
      v6.V.Put(v5.V.Deref.V.Field('doio'));
      H.Call('Terminal.print',[TextValue(#84#69#83#84#69#82#58#32#37#115#32#91#37#100#44#37#115#93#32#34#37#115#34#92#110),H.Lookup('mcPars.vers'),v2,v4,v1]);
      StoreValue(v5.V.Deref.V.Field('doio'),Callback(@p48));
      v17.V.Put(H.Call('Time.sys_time',[H.Lookup('Time.milisec')]));
      repeat
        ExCheckpoint;
      until ArcUnary('NOT',p69([])).V.Truth;
      v17.V.Put(ArcBinary('-',H.Call('Time.sys_time',[H.Lookup('Time.milisec')]),v17));
      H.Call('myShell.system',[TextValue(#114#109#32#84#42#46#99#111#100#124#84#42#46#114#101#102#124#84#42#46#115#121#109#32#45#113#118),H.Lookup('StdIO.print')]);
      p71([]);
    end;
    function p74(const A: array of ICell): ICell; { extension }
    var
      v75: ICell;
      v76: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v75:=A[0];
      v76:=Scalar('INTEGER');
      v76.V.Put(ArcBinary('-',H.Call('Strings.len',[v75]),Num(1)));
      while Bool(Bool(ArcBinary('>',v76,Num(0)).V.Truth and ArcBinary('#',v75.V.Item(v76.V.N),TextValue(#46)).V.Truth).V.Truth and ArcBinary('#',v75.V.Item(v76.V.N),TextValue(#47)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('DEC',[v76]);
      end;
      if Bool(ArcBinary('>',v76,Num(0)).V.Truth and ArcBinary('=',v75.V.Item(v76.V.N),TextValue(#46)).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('Strings.app',[v75,TextValue(#46#109)]);
    end;
    function p77(const A: array of ICell): ICell; { set_opts }
    var
      v78: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
      tmp82: Integer;
      tmp83: Integer;
      tmp84: Integer;
      tmp85: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v78:=Scalar('STRING');
      v79:=Scalar('INTEGER');
      v80:=Scalar('CHAR');
      v81:=Scalar('CHAR');
      v3.V.Put(H.Lookup('mcPars.opts'));
      if H.Call('tskArgs.string',[TextValue(#109#120#70#76#65#71#83),v78]).V.Truth then begin
        v79.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          if Bool(ArcBinary('>=',v79,Builtin('HIGH',[v78])).V.Truth or ArcBinary('=',v78.V.Item(v79.V.N),Character(0)).V.Truth).V.Truth then begin
            Break;
          end;
          v80.V.Put(Builtin('CAP',[v78.V.Item(v79.V.N)]));
          Builtin('INC',[v79]);
          v81.V.Put(v78.V.Item(v79.V.N));
          Builtin('INC',[v79]);
          if Bool(ArcBinary('<',v80,TextValue(#65)).V.Truth or ArcBinary('>',v80,TextValue(#90)).V.Truth).V.Truth then begin
            Break;
          end;
          if ArcBinary('=',v81,TextValue(#43)).V.Truth then begin
            Builtin('INCL',[v3,ArcBinary('-',Builtin('ORD',[v80]),Builtin('ORD',[TextValue(#65)]))]);
          end
          else
          if ArcBinary('=',v81,TextValue(#45)).V.Truth then begin
            Builtin('EXCL',[v3,ArcBinary('-',Builtin('ORD',[v80]),Builtin('ORD',[TextValue(#65)]))]);
          end
          else begin
            Break;
          end;
        end;
      end;
      v80.V.Put(TextValue(#97));
      tmp82 := TextValue(#122).V.N;
      tmp83 := Num(1).V.N;
      while InLoop(v80,tmp82,tmp83) do begin
        ExCheckpoint;
        if H.Call('tskArgs.flag',[TextValue(#45),v80]).V.Truth then begin
          Builtin('EXCL',[v3,ArcBinary('-',Builtin('ORD',[v80]),Builtin('ORD',[TextValue(#97)]))]);
        end
        else
        if H.Call('tskArgs.flag',[TextValue(#43),v80]).V.Truth then begin
          Builtin('INCL',[v3,ArcBinary('-',Builtin('ORD',[v80]),Builtin('ORD',[TextValue(#97)]))]);
        end;
        Advance(v80,tmp83);
      end;
      v79.V.Put(Num(0));
      v80.V.Put(TextValue(#65));
      tmp84 := TextValue(#90).V.N;
      tmp85 := Num(1).V.N;
      while InLoop(v80,tmp84,tmp85) do begin
        ExCheckpoint;
        if ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v80]),Builtin('ORD',[TextValue(#65)])),v3).V.Truth then begin
          v4.V.Item(v79.V.N).V.Put(v80);
          Builtin('INC',[v79]);
        end;
        Advance(v80,tmp85);
      end;
      v4.V.Item(v79.V.N).V.Put(Character(0));
    end;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v2:=Scalar('INTEGER');
    v3:=Scalar('BITSET');
    v4:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
    v5:=H.NewValue('coolDefs.io_ptr');
    v6:=Scalar('PROC');
    v7:=Scalar('ADDRESS');
    v8:=Scalar('ADDRESS');
    v9:=Scalar('BOOLEAN');
    v10:=Scalar('BOOLEAN');
    v11:=Scalar('BOOLEAN');
    v12:=Scalar('BOOLEAN');
    v13:=Scalar('INTEGER');
    v14:=Scalar('INTEGER');
    v15:=Scalar('INTEGER');
    v16:=Scalar('INTEGER');
    v17:=Scalar('INTEGER');
    v18:=Scalar('INTEGER');
    v19:=Scalar('INTEGER');
    v20:=Scalar('BITSET');
    v21:=Scalar('INTEGER');
    v58:=TextValue(#116#109#112);
    v86:=Scalar('INTEGER');
    v87:=Scalar('STRING');
    v88:=Scalar('STRING');
    v89:=Scalar('STRING');
    H.Call('BIO.check_io',[Bool(True)]);
    v16.V.Put(Num(0));
    v17.V.Put(Num(0));
    v19.V.Put(Num(0));
    v18.V.Put(Num(0));
    v7.V.Put(Scalar('ADDRESS'));
    v8.V.Put(Scalar('ADDRESS'));
    v9.V.Put(ArcUnary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#88)])));
    v10.V.Put(H.Call('tskArgs.flag',[TextValue(#43),TextValue(#77)]));
    v11.V.Put(H.Call('tskArgs.flag',[TextValue(#43),TextValue(#84)]));
    v12.V.Put(H.Call('tskArgs.flag',[TextValue(#43),TextValue(#70)]));
    if H.Call('tskArgs.string',[H.Lookup('tskEnv.sym'),v87]).V.Truth then begin
    end;
    if H.Call('tskArgs.string',[TextValue(#109#120#79#85#84),v89]).V.Truth then begin
    end;
    if H.Call('tskArgs.string',[TextValue(#109#120#84#69#88#84),v88]).V.Truth then begin
    end;
    H.Call('coolIO.set',[v88,v87,v89,Callback(@p36)]);
    v14.V.Put(Num(99));
    if ArcUnary('NOT',H.Call('tskArgs.number',[TextValue(#109#120#67#80#85),v2])).V.Truth then begin
      v2.V.Put(H.Lookup('mcPars.cpu'));
    end;
    p77([]);
    v86.V.Put(Num(0));
    tmp90 := Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N;
    tmp91 := Num(1).V.N;
    while InLoop(v86,tmp90,tmp91) do begin
      ExCheckpoint;
      H.Call('Strings.copy',[v1,H.Lookup('tskArgs.words').V.Item(v86.V.N)]);
      p74([v1]);
      H.Call('coolIO.ini',[v5,v1,H.Lookup('coolDefs.text'),Callback(@p36)]);
      if v5.V.Deref.V.Field('done').V.Truth then begin
        p73([]);
        H.Call('coolIO.exi',[v5]);
      end;
      Advance(v86,tmp91);
    end;
    p40([]);
    if Entry='show_err_ln' then Exit(p22(Args));
    if Entry='stop' then Exit(p28(Args));
    if Entry='error' then Exit(p30(Args));
    if Entry='print' then Exit(p36(Args));
    if Entry='result' then Exit(p39(Args));
    if Entry='total' then Exit(p40(Args));
    if Entry='null' then Exit(p41(Args));
    if Entry='ini' then Exit(p43(Args));
    if Entry='get_str' then Exit(p48(Args));
    if Entry='set_tags' then Exit(p50(Args));
    if Entry='append' then Exit(p54(Args));
    if Entry='copy' then Exit(p59(Args));
    if Entry='execute' then Exit(p62(Args));
    if Entry='memory' then Exit(p64(Args));
    if Entry='compile' then Exit(p69(Args));
    if Entry='results' then Exit(p71(Args));
    if Entry='parser' then Exit(p73(Args));
    if Entry='extension' then Exit(p74(Args));
    if Entry='set_opts' then Exit(p77(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['BIO.FILE']);
  H.Require(['BIO.check_io']);
  H.Require(['BIO.close']);
  H.Require(['BIO.done']);
  H.Require(['BIO.getstr']);
  H.Require(['BIO.iolen']);
  H.Require(['BIO.open']);
  H.Require(['Exceptions.traps']);
  H.Require(['Heap.statistics']);
  H.Require(['StdIO.perror']);
  H.Require(['StdIO.print']);
  H.Require(['Strings.app']);
  H.Require(['Strings.copy']);
  H.Require(['Strings.len']);
  H.Require(['Strings.print']);
  H.Require(['Terminal.erase_line']);
  H.Require(['Terminal.print']);
  H.Require(['Time.milisec']);
  H.Require(['Time.sys_time']);
  H.Require(['coolDefs.PRINT']);
  H.Require(['coolDefs.code']);
  H.Require(['coolDefs.io_ptr']);
  H.Require(['coolDefs.main']);
  H.Require(['coolDefs.ref']);
  H.Require(['coolDefs.text']);
  H.Require(['coolIO.exi']);
  H.Require(['coolIO.ini']);
  H.Require(['coolIO.set']);
  H.Require(['mcPars.code']);
  H.Require(['mcPars.compile']);
  H.Require(['mcPars.cpu']);
  H.Require(['mcPars.name']);
  H.Require(['mcPars.opts']);
  H.Require(['mcPars.unit']);
  H.Require(['mcPars.vers']);
  H.Require(['myShell.result']);
  H.Require(['myShell.system']);
  H.Require(['pcGen.Exi']);
  H.Require(['pcGen.Ini']);
  H.Require(['pcSystem.release']);
  H.Require(['tester.STORAGE.DISPOSE.Heap.DISPOSE']);
  H.Require(['tester.STORAGE.NEW.Heap.NEW']);
  H.Require(['tester.info_rec']);
  H.Require(['tskArgs.flag']);
  H.Require(['tskArgs.number']);
  H.Require(['tskArgs.string']);
  H.Require(['tskArgs.words']);
  H.Require(['tskEnv.sym']);
  Result:=Main([]);
end;
end.
