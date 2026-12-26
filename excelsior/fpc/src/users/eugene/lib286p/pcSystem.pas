unit pcSystem;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { pcSystem }
  var
    v26: ICell;
    v27: ICell;
    v28: ICell;
    v29: ICell;
    v30: ICell;
    function p1(const A: array of ICell): ICell; { xprint }
    var
      v2: ICell;
      v3: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v2:=A[0].V.Clone;
      v3:=A[1];
      H.Call('Terminal.print',[v2,v3]);
    end;
    function p4(const A: array of ICell): ICell; { time }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(H.Call('Time.time',[]).V.Clone);
    end;
    function p5(const A: array of ICell): ICell; { app_time }
    var
      v6: ICell;
      v7: ICell;
      v8: ICell;
      v9: ICell;
      v10: ICell;
      v11: ICell;
      v12: ICell;
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v6:=A[0];
      v7:=A[1].V.Clone;
      v8:=Scalar('INTEGER');
      v9:=Scalar('INTEGER');
      v10:=Scalar('INTEGER');
      v11:=Scalar('INTEGER');
      v12:=Scalar('INTEGER');
      v13:=Scalar('INTEGER');
      H.Call('Time.unpack',[v7,v8,v9,v10,v11,v12,v13]);
      H.Call('Strings.append',[v6,TextValue(#37#36#50#100#45#37#36#50#100#45#37#36#50#100#32#32#37#36#50#100#58#37#36#50#100#46#37#36#50#100),v10,v9,ArcBinary('DIV',v8,Num(100)),v11,v12,v13]);
    end;
    function p14(const A: array of ICell): ICell; { append }
    var
      v15: ICell;
      v16: ICell;
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v15:=A[0];
      v16:=A[1].V.Clone;
      v17:=A[2];
      H.Call('Strings.append',[v15,v16,v17]);
    end;
    function p18(const A: array of ICell): ICell; { sprint }
    var
      v19: ICell;
      v20: ICell;
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v19:=A[0];
      v20:=A[1].V.Clone;
      v21:=A[2];
      H.Call('Strings.print',[v19,v20,v21]);
    end;
    function p22(const A: array of ICell): ICell; { err_msg }
    var
      v23: ICell;
      v24: ICell;
      tmp25: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v23:=A[0].V.Clone;
      v24:=A[1];
      tmp25 := v23.V.Clone;
      if Matches(tmp25,H.Lookup('coErrors.blank'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue('')]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.unexpc_eof'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#85#110#101#120#112#101#99#116#101#100#32#101#110#100#32#111#102#32#116#101#120#116)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ill_num'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#39#104#39#32#101#120#112#101#99#116#101#100#32#97#102#116#101#114#32#104#101#120#97#100#101#99#105#109#97#108#32#110#117#109#98#101#114)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ill_string'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#84#111#111#32#108#111#110#103#32#115#116#114#105#110#103)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ill_char'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#108#108#101#103#97#108#32#99#104#97#114)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ill_range'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#110#118#97#108#105#100#32#114#97#110#103#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ill_comment'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#110#118#97#108#105#100#32#99#111#109#109#101#110#116#32#102#114#111#109#32#108#105#110#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ill_type'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#110#118#97#108#105#100#32#116#121#112#101#32#99#111#110#115#116#114#117#99#116#111#114)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ill_expr'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#110#118#97#108#105#100#32#101#120#112#114#101#115#115#105#111#110)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ill_decl'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#110#118#97#108#105#100#32#100#101#99#108#97#114#97#116#105#111#110)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ill_header'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#110#118#97#108#105#100#32#109#111#100#117#108#101#32#104#101#97#100#101#114)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ident'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#100#101#110#116#105#102#105#101#114#32#101#120#112#101#99#116#101#100)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.symbol'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#69#120#112#101#99#116#101#100#32#115#121#109#98#111#108)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.block_name'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#66#108#111#99#107#32#110#97#109#101#32#101#120#112#101#99#116#101#100)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.invisible'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#85#110#100#101#99#108#97#114#101#100#32#111#98#106#101#99#116)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.duplicate'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#65#108#114#101#97#100#121#32#100#101#99#108#97#114#101#100#32#111#98#106#101#99#116)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.recursive'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#82#101#99#117#114#115#105#118#101#32#111#98#106#101#99#116#32#100#101#99#108#97#114#97#116#105#111#110)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ill_export'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#69#120#112#111#114#116#32#105#109#112#111#115#115#105#98#108#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.dup_forward'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#68#117#112#108#105#99#97#116#101#32#102#111#114#119#97#114#100)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.type'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#84#121#112#101#32#101#120#112#101#99#116#101#100)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.scalar'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#77#117#115#116#32#98#101#32#115#99#97#108#97#114#32#116#121#112#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.simple'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#77#117#115#116#32#98#101#32#115#105#109#112#108#101#32#116#121#112#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.incompatible'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#84#121#112#101#115#32#105#110#99#111#109#112#97#116#105#98#108#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.type_transfer'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#108#108#101#103#97#108#32#116#121#112#101#32#116#114#97#110#115#102#101#114)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ill_hidden'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#108#108#101#103#97#108#32#114#101#97#108#105#122#97#116#105#111#110#32#111#102#32#104#105#100#100#101#110#32#116#121#112#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.val_in_type'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#86#65#76#32#110#111#116#32#97#108#108#111#119#101#100#32#105#110#32#112#114#111#99#101#100#117#114#101#32#116#121#112#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.parm_quan'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#78#117#109#98#101#114#32#111#102#32#112#97#114#97#109#101#116#101#114#115#32#109#105#115#109#97#116#99#104)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.parm_spec'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#108#108#101#103#97#108#32#112#97#114#97#109#101#116#101#114#32#115#112#101#99#105#102#105#99#97#116#105#111#110)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.huge_type'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#84#121#112#101#32#115#105#122#101#32#105#115#32#116#111#111#32#108#97#114#103#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.variable'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#77#117#115#116#32#98#101#32#118#97#114#105#97#98#108#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.procedure'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#77#117#115#116#32#98#101#32#112#114#111#99#101#100#117#114#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.module'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#77#117#115#116#32#98#101#32#109#111#100#117#108#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.array'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#77#117#115#116#32#98#101#32#97#114#114#97#121)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.record'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#77#117#115#116#32#98#101#32#114#101#99#111#114#100)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.pointer'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#77#117#115#116#32#98#101#32#112#111#105#110#116#101#114)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.set'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#77#117#115#116#32#98#101#32#83#69#84)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.no_address'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#72#97#115#32#110#111#32#97#100#100#114#101#115#115)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.no_value'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#72#97#115#32#110#111#32#118#97#108#117#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.not_in_def'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#78#111#116#32#97#108#108#111#119#101#100#32#105#110#32#100#101#102#105#110#105#116#105#111#110#32#109#111#100#117#108#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.only_in_def'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#65#108#108#111#119#101#100#32#105#110#32#100#101#102#105#110#105#116#105#111#110#32#109#111#100#117#108#101#32#111#110#108#121)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.only_in_cu'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#65#108#108#111#119#101#100#32#97#116#32#108#101#118#101#108#32#48#32#111#110#108#121)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.proc_call'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#80#114#111#99#101#100#117#114#101#32#99#97#108#108#32#105#110#32#101#120#112#114#101#115#115#105#111#110)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.func_call'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#70#117#110#99#116#105#111#110#32#99#97#108#108#32#105#110#115#116#101#97#100#32#115#116#97#116#101#109#101#110#116)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.bounds_check'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#110#100#101#120#32#111#117#116#32#111#102#32#114#97#110#103#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.dup_label'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#83#117#99#104#32#108#97#98#101#108#32#97#108#114#101#97#100#121#32#101#120#105#115#116)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.ill_exit'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#69#88#73#84#32#111#117#116#115#105#122#101#32#76#79#79#80)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.readonly'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#65#115#115#105#103#110#32#116#111#32#114#101#97#100#32#111#110#108#121#32#118#97#114#105#97#98#108#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.empty_case'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#101#109#112#116#121#32#67#65#83#69)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.loop_var'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#77#117#115#116#32#98#101#32#108#111#99#97#108#32#118#97#114#105#97#98#108#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.const_expr'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#77#117#115#116#32#98#101#32#99#111#110#115#116#97#110#116#32#101#120#112#114#101#115#115#105#111#110)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.overflow'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#79#118#101#114#102#108#111#119#32#105#110#32#99#111#110#115#116#97#110#116#32#101#120#112#114#101#115#115#105#111#110)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.statement'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#77#117#115#116#32#98#101#32#115#116#97#116#101#109#101#110#116)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.unimpl_proc'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#85#110#114#101#97#108#105#122#101#100#32#112#114#111#99#101#100#117#114#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.no_RTS'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#110#118#105#115#105#98#108#101#32#82#84#83#32#112#114#111#99#101#100#117#114#101)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.sym_header'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#110#118#97#108#105#100#32#115#121#109#46#32#102#105#108#101#32#104#101#97#100#101#114)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.sym_vers'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#110#118#97#108#105#100#32#115#121#109#46#32#102#105#108#101#32#118#101#114#115#105#111#110)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.sym_data'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#110#118#97#108#105#100#32#115#121#109#46#32#102#105#108#101#32#100#97#116#97)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.sym_language'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#73#110#118#97#108#105#100#32#115#121#109#46#32#102#105#108#101#32#100#97#116#97)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.sym_times'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#86#101#114#115#105#111#110#32#99#111#110#102#108#105#99#116)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.restriction'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#82#101#115#116#114#105#99#116#105#111#110#32#111#102#32#99#111#109#112#105#108#101#114)]);
      end else
      if Matches(tmp25,H.Lookup('coErrors.unimplement'),nil) then begin
        H.Call('Strings.copy',[v24,TextValue(#85#110#105#109#112#108#101#109#101#110#116#101#100)]);
      end else
      begin
        H.Call('Strings.print',[v24,TextValue(#85#110#100#101#102#105#110#101#100#32#101#114#114#111#114#32#37#100),v23]);
      end;
    end;
    function p31(const A: array of ICell): ICell; { alloc }
    var
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
      tmp40: Integer;
      tmp41: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v32:=A[0];
      v33:=A[1].V.Clone;
      v34:=Scalar('ADDRESS');
      v35:=Scalar('ADDRESS');
      v36:=Scalar('ADDRESS');
      v37:=Scalar('INTEGER');
      v38:=Scalar('INTEGER');
      v39:=Scalar('INTEGER');
      if ArcBinary('<=',v33,Builtin('HIGH',[v26])).V.Truth then begin
        v37.V.Put(Num(32));
        Builtin('INC',[v27.V.Item(v33.V.N),v37]);
      end
      else begin
        v37.V.Put(Num(1));
      end;
      v39.V.Put(ArcBinary('+',ArcBinary('*',v33,v37),Builtin('SIZE',[v36.V.Deref])));
      H.Call('Heap.ALLOCATE',[v36,v39]);
      StoreValue(v36.V.Deref.V.Field('size'),v39);
      StoreValue(v36.V.Deref.V.Field('next'),v28);
      v28.V.Put(v36);
      v32.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),v36),Builtin('SIZE',[v36.V.Deref])));
      if ArcBinary('<=',v33,Builtin('HIGH',[v26])).V.Truth then begin
        v35.V.Put(Scalar('ADDRESS'));
        v34.V.Put(ArcBinary('+',v32,v33));
        v38.V.Put(Num(0));
        tmp40 := ArcBinary('-',v37,Num(2)).V.N;
        tmp41 := Num(1).V.N;
        while InLoop(v38,tmp40,tmp41) do begin
          ExCheckpoint;
          StoreValue(v34.V.Deref.V.Field('next'),v35);
          v35.V.Put(v34);
          v34.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),v34),v33));
          Advance(v38,tmp41);
        end;
        v26.V.Item(v33.V.N).V.Put(v35);
      end;
    end;
    function p42(const A: array of ICell): ICell; { ALLOCATE }
    var
      v43: ICell;
      v44: ICell;
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v43:=A[0];
      v44:=A[1].V.Clone;
      v45:=Scalar('ADDRESS');
      if Bool(ArcBinary('<=',v44,Builtin('HIGH',[v26])).V.Truth and ArcBinary('#',v26.V.Item(v44.V.N),Scalar('ADDRESS')).V.Truth).V.Truth then begin
        v45.V.Put(v26.V.Item(v44.V.N));
        v26.V.Item(v44.V.N).V.Put(v45.V.Deref.V.Field('next'));
        v43.V.Put(v45);
      end
      else begin
        p31([v43,v44]);
      end;
      H.Call('lowLevel._zero',[v43,v44]);
    end;
    function p46(const A: array of ICell): ICell; { DEALLOCATE }
    var
      v47: ICell;
      v48: ICell;
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v47:=A[0];
      v48:=A[1].V.Clone;
      v49:=Scalar('ADDRESS');
      if Bool(ArcBinary('=',v47,Scalar('ADDRESS')).V.Truth or ArcBinary('<=',v48,Num(0)).V.Truth).V.Truth then begin
        Exit;
      end;
      if ArcBinary('<=',v48,Builtin('HIGH',[v26])).V.Truth then begin
        v49.V.Put(v47);
        StoreValue(v49.V.Deref.V.Field('next'),v26.V.Item(v48.V.N));
        v26.V.Item(v48.V.N).V.Put(v49);
      end;
      v47.V.Put(Scalar('ADDRESS'));
    end;
    function p50(const A: array of ICell): ICell; { REALLOCATE }
    var
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v51:=A[0];
      v52:=A[1];
      v53:=A[2].V.Clone;
      v54:=A[3].V.Clone;
      v55:=Scalar('ADDRESS');
      v56:=Scalar('INTEGER');
      v57:=Scalar('INTEGER');
      v56.V.Put(ArcBinary('*',v53,v54));
      if ArcBinary('=',v53,Num(0)).V.Truth then begin
        if ArcBinary('<',v52,Num(0)).V.Truth then begin
          v51.V.Put(Scalar('ADDRESS'));
          Exit;
        end;
        Builtin('ASSERT',[ArcBinary('#',v51,Scalar('ADDRESS'))]);
        v55.V.Put(ArcBinary('-',v51,Builtin('SIZE',[v55.V.Deref])));
        StoreValue(v55.V.Deref.V.Field('l').V.Deref.V.Field('r'),v55.V.Deref.V.Field('r'));
        StoreValue(v55.V.Deref.V.Field('r').V.Deref.V.Field('l'),v55.V.Deref.V.Field('l'));
        H.Call('Heap.DEALLOCATE',[v55,ArcBinary('+',v55.V.Deref.V.Field('size'),Builtin('SIZE',[v55.V.Deref]))]);
        v51.V.Put(Scalar('ADDRESS'));
        v52.V.Put(ArcUnary('-',Num(1)));
      end
      else
      if ArcBinary('<',v52,Num(0)).V.Truth then begin
        if ArcBinary('=',v53,Num(0)).V.Truth then begin
          v51.V.Put(Scalar('ADDRESS'));
          Exit;
        end;
        H.Call('Heap.ALLOCATE',[v51,ArcBinary('+',Builtin('SIZE',[v55.V.Deref]),v56)]);
        v55.V.Put(v51);
        v51.V.Put(ArcBinary('+',v51,Builtin('SIZE',[v55.V.Deref])));
        v52.V.Put(ArcBinary('-',v53,Num(1)));
        StoreValue(v55.V.Deref.V.Field('size'),v56);
        StoreValue(v55.V.Deref.V.Field('l'),v29);
        StoreValue(v55.V.Deref.V.Field('r'),v29.V.Deref.V.Field('r'));
        StoreValue(v55.V.Deref.V.Field('l').V.Deref.V.Field('r'),v55);
        StoreValue(v55.V.Deref.V.Field('r').V.Deref.V.Field('l'),v55);
      end
      else begin
        v55.V.Put(ArcBinary('-',v51,Builtin('SIZE',[v55.V.Deref])));
        if ArcBinary('>=',v55.V.Deref.V.Field('size'),v56).V.Truth then begin
          v52.V.Put(ArcBinary('-',v53,Num(1)));
          Exit;
        end;
        v57.V.Put(ArcBinary('-',ArcBinary('+',v55.V.Deref.V.Field('size'),Builtin('SIZE',[v55.V.Deref])),Num(1)));
        H.Call('Heap.REALLOCATE',[v55,v57,ArcBinary('+',v56,Builtin('SIZE',[v55.V.Deref])),Num(1)]);
        StoreValue(v55.V.Deref.V.Field('size'),v56);
        StoreValue(v55.V.Deref.V.Field('l').V.Deref.V.Field('r'),v55);
        StoreValue(v55.V.Deref.V.Field('r').V.Deref.V.Field('l'),v55);
        v51.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),v55),Builtin('SIZE',[v55.V.Deref])));
        v52.V.Put(ArcBinary('-',v53,Num(1)));
      end;
    end;
    function p58(const A: array of ICell): ICell; { ini_heap }
    var
      v59: ICell;
      tmp60: Integer;
      tmp61: Integer;
      tmp62: Integer;
      tmp63: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v59:=Scalar('INTEGER');
      v29.V.Put(H.Call('pcSystem.REF',[v30,Scalar('ADDRESS')]));
      StoreValue(v29.V.Deref.V.Field('l'),v29);
      StoreValue(v29.V.Deref.V.Field('r'),v29);
      StoreValue(v29.V.Deref.V.Field('size'),ArcUnary('-',Num(1)));
      v28.V.Put(Scalar('ADDRESS'));
      v59.V.Put(Num(0));
      tmp60 := Builtin('HIGH',[v26]).V.N;
      tmp61 := Num(1).V.N;
      while InLoop(v59,tmp60,tmp61) do begin
        ExCheckpoint;
        v26.V.Item(v59.V.N).V.Put(Scalar('ADDRESS'));
        Advance(v59,tmp61);
      end;
      v59.V.Put(Num(0));
      tmp62 := Builtin('HIGH',[v27]).V.N;
      tmp63 := Num(1).V.N;
      while InLoop(v59,tmp62,tmp63) do begin
        ExCheckpoint;
        v27.V.Item(v59.V.N).V.Put(Num(0));
        Advance(v59,tmp63);
      end;
    end;
    function p64(const A: array of ICell): ICell; { release }
    var
      v65: ICell;
      v66: ICell;
      v67: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v65:=Scalar('ADDRESS');
      v66:=Scalar('ADDRESS');
      v67:=Scalar('ADDRESS');
      while ArcBinary('#',v28,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        v65.V.Put(v28);
        v28.V.Put(v28.V.Deref.V.Field('next'));
        H.Call('Heap.DEALLOCATE',[v65,v65.V.Deref.V.Field('size')]);
      end;
      v66.V.Put(v29.V.Deref.V.Field('r'));
      while ArcBinary('#',v66,v29).V.Truth do begin
        ExCheckpoint;
        v67.V.Put(v66);
        v66.V.Put(v66.V.Deref.V.Field('r'));
        H.Call('Heap.DEALLOCATE',[v67,ArcBinary('+',v67.V.Deref.V.Field('size'),Builtin('SIZE',[v67.V.Deref]))]);
      end;
      p58([]);
    end;
    function p68(const A: array of ICell): ICell; { open }
    var
      v69: ICell;
      v70: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v69:=A[0];
      v70:=A[1].V.Clone;
      H.Call('pcSystem.STORAGE.NEW.pcSystem.ALLOCATE',[v69]);
      StoreValue(v69.V.Deref.V.Field('head'),Scalar('ADDRESS'));
      StoreValue(v69.V.Deref.V.Field('tail'),Scalar('ADDRESS'));
      StoreValue(v69.V.Deref.V.Field('fifo'),v70);
    end;
    function p71(const A: array of ICell): ICell; { lifo }
    var
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v72:=A[0];
      p68([v72,Bool(False)]);
    end;
    function p73(const A: array of ICell): ICell; { fifo }
    var
      v74: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v74:=A[0];
      p68([v74,Bool(True)]);
    end;
    function p75(const A: array of ICell): ICell; { clear }
    var
      v76: ICell;
      v77: ICell;
      v78: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v76:=A[0];
      v77:=Scalar('ADDRESS');
      v78:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('#',v76,Scalar('ADDRESS'))]);
      if ArcBinary('#',v76.V.Deref.V.Field('head'),Scalar('ADDRESS')).V.Truth then begin
        v77.V.Put(v76.V.Deref.V.Field('head'));
        while ArcBinary('#',v77,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          v78.V.Put(v77);
          v77.V.Put(v77.V.Deref.V.Field('next'));
          H.Call('pcSystem.STORAGE.DISPOSE.pcSystem.DEALLOCATE',[v78]);
        end;
      end;
      H.Call('pcSystem.STORAGE.DISPOSE.pcSystem.DEALLOCATE',[v76]);
    end;
    function p79(const A: array of ICell): ICell; { push }
    var
      v80: ICell;
      v81: ICell;
      v82: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v80:=A[0].V.Clone;
      v81:=A[1].V.Clone;
      v82:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('#',v80,Scalar('ADDRESS'))]);
      H.Call('pcSystem.STORAGE.NEW.pcSystem.ALLOCATE',[v82]);
      StoreValue(v82.V.Deref.V.Field('info'),v81);
      StoreValue(v82.V.Deref.V.Field('next'),Scalar('ADDRESS'));
      if ArcBinary('=',v80.V.Deref.V.Field('head'),Scalar('ADDRESS')).V.Truth then begin
        StoreValue(v80.V.Deref.V.Field('head'),v82);
        StoreValue(v80.V.Deref.V.Field('tail'),v82);
      end
      else
      if v80.V.Deref.V.Field('fifo').V.Truth then begin
        StoreValue(v80.V.Deref.V.Field('tail').V.Deref.V.Field('next'),v82);
        StoreValue(v80.V.Deref.V.Field('tail'),v82);
      end
      else begin
        StoreValue(v82.V.Deref.V.Field('next'),v80.V.Deref.V.Field('head'));
        StoreValue(v80.V.Deref.V.Field('head'),v82);
      end;
    end;
    function p83(const A: array of ICell): ICell; { pop }
    var
      v84: ICell;
      v85: ICell;
      v86: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v84:=A[0].V.Clone;
      v85:=A[1];
      v86:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('#',v84,Scalar('ADDRESS'))]);
      if ArcBinary('=',v84.V.Deref.V.Field('head'),Scalar('ADDRESS')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v86.V.Put(v84.V.Deref.V.Field('head'));
      v85.V.Put(v86.V.Deref.V.Field('info'));
      StoreValue(v84.V.Deref.V.Field('head'),v86.V.Deref.V.Field('next'));
      H.Call('pcSystem.STORAGE.DISPOSE.pcSystem.DEALLOCATE',[v86]);
      Exit(Bool(True).V.Clone);
    end;
    function p87(const A: array of ICell): ICell; { show }
    var
      v88: ICell;
      tmp89: Integer;
      tmp90: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v88:=Scalar('INTEGER');
      v88.V.Put(Num(0));
      tmp89 := Builtin('HIGH',[v27]).V.N;
      tmp90 := Num(1).V.N;
      while InLoop(v88,tmp89,tmp90) do begin
        ExCheckpoint;
        if ArcBinary('#',v27.V.Item(v88.V.N),Num(0)).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#37#51#100#58#32#37#100#92#110),v88,v27.V.Item(v88.V.N)]);
        end;
        Advance(v88,tmp90);
      end;
    end;
    function p91(const A: array of ICell): ICell; { final }
    var
      v92: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v92:=A[0].V.Clone;
    end;
    function p93(const A: array of ICell): ICell; { unimplemented }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('ASSERT',[Bool(False),Num(81)]);
    end;
  begin
    Result:=nil;
    v26:=ArcVector(Num(0),Num(31),Scalar('ADDRESS'));
    v27:=ArcVector(Num(0),Num(31),Scalar('INTEGER'));
    v28:=Scalar('ADDRESS');
    v29:=Scalar('ADDRESS');
    v30:=ArcRecord(['l','r','size'],[Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('INTEGER')]);
    H.Lookup('pcSystem.ini').V.Put(CastTo(Scalar('WORD'),Callback(@p93)));
    H.Lookup('pcSystem.exi').V.Put(CastTo(Scalar('WORD'),Callback(@p93)));
    H.Lookup('pcSystem.error').V.Put(CastTo(Scalar('WORD'),Callback(@p93)));
    H.Lookup('pcSystem.print').V.Put(CastTo(Scalar('WORD'),Callback(@p93)));
    p58([]);
    if Entry='xprint' then Exit(p1(Args));
    if Entry='time' then Exit(p4(Args));
    if Entry='app_time' then Exit(p5(Args));
    if Entry='append' then Exit(p14(Args));
    if Entry='sprint' then Exit(p18(Args));
    if Entry='err_msg' then Exit(p22(Args));
    if Entry='alloc' then Exit(p31(Args));
    if Entry='ALLOCATE' then Exit(p42(Args));
    if Entry='DEALLOCATE' then Exit(p46(Args));
    if Entry='REALLOCATE' then Exit(p50(Args));
    if Entry='ini_heap' then Exit(p58(Args));
    if Entry='release' then Exit(p64(Args));
    if Entry='open' then Exit(p68(Args));
    if Entry='lifo' then Exit(p71(Args));
    if Entry='fifo' then Exit(p73(Args));
    if Entry='clear' then Exit(p75(Args));
    if Entry='push' then Exit(p79(Args));
    if Entry='pop' then Exit(p83(Args));
    if Entry='show' then Exit(p87(Args));
    if Entry='final' then Exit(p91(Args));
    if Entry='unimplemented' then Exit(p93(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Heap.ALLOCATE']);
  H.Require(['Heap.DEALLOCATE']);
  H.Require(['Heap.REALLOCATE']);
  H.Require(['Strings.append']);
  H.Require(['Strings.copy']);
  H.Require(['Strings.print']);
  H.Require(['Terminal.print']);
  H.Require(['Time.time']);
  H.Require(['Time.unpack']);
  H.Require(['coErrors.T']);
  H.Require(['coErrors.array']);
  H.Require(['coErrors.blank']);
  H.Require(['coErrors.block_name']);
  H.Require(['coErrors.bounds_check']);
  H.Require(['coErrors.const_expr']);
  H.Require(['coErrors.dup_forward']);
  H.Require(['coErrors.dup_label']);
  H.Require(['coErrors.duplicate']);
  H.Require(['coErrors.empty_case']);
  H.Require(['coErrors.func_call']);
  H.Require(['coErrors.huge_type']);
  H.Require(['coErrors.ident']);
  H.Require(['coErrors.ill_char']);
  H.Require(['coErrors.ill_comment']);
  H.Require(['coErrors.ill_decl']);
  H.Require(['coErrors.ill_exit']);
  H.Require(['coErrors.ill_export']);
  H.Require(['coErrors.ill_expr']);
  H.Require(['coErrors.ill_header']);
  H.Require(['coErrors.ill_hidden']);
  H.Require(['coErrors.ill_num']);
  H.Require(['coErrors.ill_range']);
  H.Require(['coErrors.ill_string']);
  H.Require(['coErrors.ill_type']);
  H.Require(['coErrors.incompatible']);
  H.Require(['coErrors.invisible']);
  H.Require(['coErrors.loop_var']);
  H.Require(['coErrors.module']);
  H.Require(['coErrors.no_RTS']);
  H.Require(['coErrors.no_address']);
  H.Require(['coErrors.no_value']);
  H.Require(['coErrors.not_in_def']);
  H.Require(['coErrors.only_in_cu']);
  H.Require(['coErrors.only_in_def']);
  H.Require(['coErrors.overflow']);
  H.Require(['coErrors.parm_quan']);
  H.Require(['coErrors.parm_spec']);
  H.Require(['coErrors.pointer']);
  H.Require(['coErrors.proc_call']);
  H.Require(['coErrors.procedure']);
  H.Require(['coErrors.readonly']);
  H.Require(['coErrors.record']);
  H.Require(['coErrors.recursive']);
  H.Require(['coErrors.restriction']);
  H.Require(['coErrors.scalar']);
  H.Require(['coErrors.set']);
  H.Require(['coErrors.simple']);
  H.Require(['coErrors.statement']);
  H.Require(['coErrors.sym_data']);
  H.Require(['coErrors.sym_header']);
  H.Require(['coErrors.sym_language']);
  H.Require(['coErrors.sym_times']);
  H.Require(['coErrors.sym_vers']);
  H.Require(['coErrors.symbol']);
  H.Require(['coErrors.type']);
  H.Require(['coErrors.type_transfer']);
  H.Require(['coErrors.unexpc_eof']);
  H.Require(['coErrors.unimpl_proc']);
  H.Require(['coErrors.unimplement']);
  H.Require(['coErrors.val_in_type']);
  H.Require(['coErrors.variable']);
  H.Require(['lowLevel._zero']);
  H.Require(['pcSystem.REF']);
  H.Require(['pcSystem.STORAGE.DISPOSE.pcSystem.DEALLOCATE']);
  H.Require(['pcSystem.STORAGE.NEW.pcSystem.ALLOCATE']);
  H.Require(['pcSystem.dyn_rec']);
  H.Require(['pcSystem.error']);
  H.Require(['pcSystem.exi']);
  H.Require(['pcSystem.ini']);
  H.Require(['pcSystem.node']);
  H.Require(['pcSystem.node_rec']);
  H.Require(['pcSystem.print']);
  H.Require(['pcSystem.queue']);
  H.Require(['pcSystem.slot_rec']);
  Result:=Main([]);
end;
end.
