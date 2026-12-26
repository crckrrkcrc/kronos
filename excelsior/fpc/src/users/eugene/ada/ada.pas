unit ada;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { ada }
  var
    v1: ICell;
    v2: ICell;
    v317: ICell;
    function p3(const A: array of ICell): ICell; { calculate }
    var
      v4: ICell;
      v5: ICell;
      v6: ICell;
      v7: ICell;
      v8: ICell;
      v9: ICell;
      tmp10: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v4:=A[0].V.Clone;
      v5:=H.NewValue('adaTable.item');
      v6:=H.NewValue('adaTable.item');
      v7:=H.NewValue('adaTable.item');
      v8:=H.NewValue('adaTable.item');
      v9:=Scalar('INTEGER');
      if ArcBinary('#',H.Call('adaLex.error_cnt',[]),Num(0)).V.Truth then begin
        Exit(v4.V.Clone);
      end;
      if ArcBinary('=',v4.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_operator')).V.Truth then begin
        if ArcBinary('=',v4.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.procedure')).V.Truth then begin
          if Bool(Bool(ArcBinary('=',v4.V.Deref.V.Field('op_dw_no'),Num(0)).V.Truth or ArcBinary('=',v4.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),Scalar('ADDRESS')).V.Truth).V.Truth or ArcBinary('#',v4.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N).V.Deref.V.Field('md'),H.Lookup('adaTable.cl_func')).V.Truth).V.Truth then begin
            Exit(v4.V.Clone);
          end;
          v6.V.Put(v4.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N));
          if ArcBinary('=',v6.V.Deref.V.Field('fu_rl'),Num(1)).V.Truth then begin
            if ArcBinary('=',v4.V.Deref.V.Field('op_dw_no'),Num(3)).V.Truth then begin
              v7.V.Put(p3([v4.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N)]));
              v8.V.Put(p3([v4.V.Deref.V.Field('op_dw').V.Item(Num(2).V.N)]));
              if Bool(Bool(Bool(ArcBinary('#',v7.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_var')).V.Truth or ArcBinary('#',v8.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_var')).V.Truth).V.Truth or ArcBinary('#',v7.V.Deref.V.Field('va_rl'),Num(1)).V.Truth).V.Truth or ArcBinary('#',v8.V.Deref.V.Field('va_rl'),Num(1)).V.Truth).V.Truth then begin
                Exit(v4.V.Clone);
              end;
              tmp10 := v6.V.Deref.V.Field('fu_val0').V.Clone;
              if Matches(tmp10,Num(1),nil) then begin
                v9.V.Put(ArcBinary('+',v7.V.Deref.V.Field('va_val0'),v8.V.Deref.V.Field('va_val0')));
              end else
              if Matches(tmp10,Num(2),nil) then begin
                v9.V.Put(ArcBinary('-',v7.V.Deref.V.Field('va_val0'),v8.V.Deref.V.Field('va_val0')));
              end else
              if Matches(tmp10,Num(3),nil) then begin
                v9.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v7.V.Deref.V.Field('va_val0')),CastTo(Scalar('BITSET'),v8.V.Deref.V.Field('va_val0')))));
              end else
              if Matches(tmp10,Num(4),nil) then begin
                v9.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),v7.V.Deref.V.Field('va_val0')),CastTo(Scalar('BITSET'),v8.V.Deref.V.Field('va_val0')))));
              end else
              if Matches(tmp10,Num(5),nil) then begin
                v9.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('/',CastTo(Scalar('BITSET'),v7.V.Deref.V.Field('va_val0')),CastTo(Scalar('BITSET'),v8.V.Deref.V.Field('va_val0')))));
              end else
              raise EMxFault.Create('CASE range');
              v5.V.Put(H.Call('adaTable.def_item',[H.Lookup('adaTable.cl_var')]));
              StoreValue(v5.V.Deref.V.Field('va_type'),v6.V.Deref.V.Field('fu_type'));
              StoreValue(v5.V.Deref.V.Field('va_rl'),Num(1));
              StoreValue(v5.V.Deref.V.Field('va_val0'),v9);
              Exit(v5.V.Clone);
            end
            else begin
              Exit(v4.V.Clone);
            end;
          end
          else
          if ArcBinary('=',v6.V.Deref.V.Field('fu_rl'),Num(2)).V.Truth then begin
            v5.V.Put(H.Call('adaTable.def_item',[H.Lookup('adaTable.cl_var')]));
            StoreValue(v5.V.Deref.V.Field('va_type'),v6.V.Deref.V.Field('fu_type'));
            StoreValue(v5.V.Deref.V.Field('va_rl'),Num(1));
            StoreValue(v5.V.Deref.V.Field('va_val0'),v6.V.Deref.V.Field('fu_val1'));
            Exit(v5.V.Clone);
          end
          else begin
            Exit(v4.V.Clone);
          end;
        end
        else
        if ArcBinary('=',v4.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.int_number')).V.Truth then begin
          v5.V.Put(H.Call('adaTable.def_item',[H.Lookup('adaTable.cl_var')]));
          StoreValue(v5.V.Deref.V.Field('va_type'),v2.V.Deref.V.Field('pa_uni_int'));
          StoreValue(v5.V.Deref.V.Field('va_rl'),Num(1));
          StoreValue(v5.V.Deref.V.Field('va_val0'),v4.V.Deref.V.Field('op_val0'));
          Exit(v5.V.Clone);
        end
        else begin
          Exit(v4.V.Clone);
        end;
      end
      else begin
        Exit(v4.V.Clone);
      end;
    end;
    function p11(const A: array of ICell): ICell; { size? }
    var
      v12: ICell;
      v13: ICell;
      v14: ICell;
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v12:=A[0].V.Clone;
      v13:=A[1].V.Clone;
      v14:=A[2];
      v15:=A[3];
      v14.V.Put(ArcBinary('<',v12,Num(0)));
      if v14.V.Truth then begin
        v15.V.Put(Num(1));
        while Bool(ArcBinary('>=',v13,Num(1)).V.Truth or ArcBinary('>',ArcUnary('-',v12),Num(1)).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v15]);
          v13.V.Put(ArcBinary('DIV',v13,Num(2)));
          v12.V.Put(ArcBinary('DIV',v12,Num(2)));
        end;
      end
      else begin
        v15.V.Put(Num(0));
        while ArcBinary('>=',v13,Num(1)).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v15]);
          v13.V.Put(ArcBinary('DIV',v13,Num(2)));
        end;
      end;
    end;
    function p16(const A: array of ICell): ICell; { packed_subtype_size }
    var
      v17: ICell;
      v18: ICell;
      v19: ICell;
      v20: ICell;
      v21: ICell;
      tmp22: ICell;
      tmp23: Integer;
      tmp24: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v17:=A[0].V.Clone;
      v18:=H.NewValue('adaTable.item');
      v19:=H.NewValue('adaTable.item');
      v20:=Scalar('INTEGER');
      v21:=Scalar('INTEGER');
      if ArcBinary('=',v17,Scalar('ADDRESS')).V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      Builtin('ASSERT',[ArcBinary('=',v17.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_subtype'))]);
      if ArcBinary('=',v17.V.Deref.V.Field('su_type'),Scalar('ADDRESS')).V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      if ArcBinary('=',v17.V.Deref.V.Field('su_type').V.Deref.V.Field('ty_type'),Scalar('ADDRESS')).V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      v18.V.Put(v17.V.Deref.V.Field('su_type').V.Deref.V.Field('ty_type'));
      tmp22 := v18.V.Deref.V.Field('md').V.Clone;
      if Matches(tmp22,H.Lookup('adaTable.cl_integer'),nil) then begin
        Exit(v18.V.Deref.V.Field('in_bits').V.Clone);
      end else
      if Matches(tmp22,H.Lookup('adaTable.cl_enumeration'),nil) then begin
        Exit(v18.V.Deref.V.Field('en_bits').V.Clone);
      end else
      if Matches(tmp22,H.Lookup('adaTable.cl_record'),nil) then begin
        Exit(v18.V.Deref.V.Field('re_bits').V.Clone);
      end else
      if Matches(tmp22,H.Lookup('adaTable.cl_array'),nil) then begin
        v20.V.Put(Num(1));
        v21.V.Put(Num(0));
        tmp23 := ArcBinary('-',v18.V.Deref.V.Field('ar_index_no'),Num(1)).V.N;
        tmp24 := Num(1).V.N;
        while InLoop(v21,tmp23,tmp24) do begin
          ExCheckpoint;
          v19.V.Put(v17.V.Deref.V.Field('su_descr').V.Item(v21.V.N));
          if ArcBinary('=',v19,Scalar('ADDRESS')).V.Truth then begin
            Exit(Num(0).V.Clone);
          end;
          Builtin('ASSERT',[ArcBinary('=',v19.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_subtype'))]);
          v20.V.Put(ArcBinary('*',ArcBinary('+',ArcBinary('-',v19.V.Deref.V.Field('su_last'),v19.V.Deref.V.Field('su_first')),Num(1)),v20));
          if ArcBinary('<',v20,Num(0)).V.Truth then begin
            v20.V.Put(Num(0));
          end;
          Advance(v21,tmp24);
        end;
        Exit(ArcBinary('*',v20,v18.V.Deref.V.Field('ar_elembits')).V.Clone);
      end else
      begin
        Exit(Num(32).V.Clone);
      end;
    end;
    function p25(const A: array of ICell): ICell; { subtype_size }
    var
      v26: ICell;
      v27: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v26:=A[0].V.Clone;
      v27:=Scalar('INTEGER');
      v27.V.Put(p16([v26]));
      if ArcBinary('=',v27,Num(0)).V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      if ArcBinary('<=',v27,Num(8)).V.Truth then begin
        Exit(Num(8).V.Clone);
      end;
      if ArcBinary('<=',v27,Num(16)).V.Truth then begin
        Exit(Num(16).V.Clone);
      end;
      Exit(ArcBinary('+',v27,ArcBinary('MOD',ArcBinary('-',Num(32),v27),Num(32))).V.Clone);
    end;
    function p28(const A: array of ICell): ICell; { check_semicolon }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.semicolon')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#199#196#197#32#34#59#34#32#63)]);
        while ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.semicolon')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.eot')).V.Truth then begin
            Exit;
          end;
          if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth then begin
            Exit;
          end;
          H.Call('adaLex.next',[]);
        end;
      end;
      H.Call('adaLex.next',[]);
    end;
    function p29(const A:array of ICell):ICell; forward;
    function p30(const A:array of ICell):ICell; forward;
    function p31(const A:array of ICell):ICell; forward;
    function p32(const A:array of ICell):ICell; forward;
    function p33(const A: array of ICell): ICell; { constant_expression }
    var
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v34:=A[0].V.Clone;
      v35:=A[1].V.Clone;
      v36:=A[2].V.Clone;
      v37:=H.NewValue('adaTable.item');
      v38:=H.NewValue('adaTable.item');
      v37.V.Put(v35);
      v38.V.Put(p31([v34,v35]));
      H.Call('adaType.do_expression',[v38,v36]);
      v38.V.Put(p3([v38]));
      StoreValue(v37.V.Deref.V.Field('host_nxt'),Scalar('ADDRESS'));
      Exit(v38.V.Clone);
    end;
    function p39(const A: array of ICell): ICell; { type_mark }
    var
      v40: ICell;
      v41: ICell;
      v42: ICell;
      v43: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v40:=A[0].V.Clone;
      v41:=A[1].V.Clone;
      v42:=A[2].V.Clone;
      v43:=A[3];
      if ArcBinary('=',v40,Scalar('ADDRESS')).V.Truth then begin
        v41.V.Put(H.Lookup('adaLex.lex_pos'));
        v40.V.Put(p33([v42,v43,Scalar('ADDRESS')]));
      end;
      if ArcBinary('#',v40.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_subtype')).V.Truth then begin
        H.Call('adaLex.error',[v41,TextValue(#109#117#115#116#32#98#101#32#115#117#98#116#121#112#101)]);
        v40.V.Put(v2.V.Deref.V.Field('pa_uni_int'));
      end;
      Exit(v40.V.Clone);
    end;
    function p44(const A: array of ICell): ICell; { idents_list }
    var
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v45:=A[0].V.Clone;
      v46:=A[1];
      v47:=A[2];
      v48:=A[3].V.Clone;
      v46.V.Put(Scalar('ADDRESS'));
      while True do begin
        ExCheckpoint;
        if Bool(ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth and Bool(ArcBinary('#',v48,H.Lookup('adaTable.cl_func')).V.Truth or ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.char')).V.Truth).V.Truth).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#211#209#32#201#196#197#206#212#201#198#201#203#193#212#207#210)]);
          H.Lookup('adaLex.val').V.Field('str').V.Put(TextValue(#63#63#63));
          H.Lookup('adaLex.val').V.Field('len').V.Put(Num(3));
          H.Lookup('adaLex.sy').V.Put(H.Lookup('adaLex.ident'));
        end;
        H.Call('adaTable.new_name_item',[v48,v45,v47]);
        if ArcBinary('=',v46,Scalar('ADDRESS')).V.Truth then begin
          v46.V.Put(v47);
        end;
        H.Call('adaLex.next',[]);
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.comma')).V.Truth then begin
          Break;
        end;
        H.Call('adaLex.next',[]);
      end;
    end;
    function p49(const A: array of ICell): ICell; { spec_parm }
    var
      v50: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v50:=A[0].V.Clone;
      v51:=A[1];
      v52:=A[2];
      v53:=Scalar('BOOLEAN');
      v54:=Scalar('BOOLEAN');
      v55:=H.NewValue('adaTable.item');
      v56:=H.NewValue('adaTable.item');
      v57:=Scalar('INTEGER');
      p44([v50,v56,v51,H.Lookup('adaTable.cl_prm')]);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.colon')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#34#58#34)]);
      end
      else begin
        H.Call('adaLex.next',[]);
      end;
      if Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.in')).V.Truth and ArcBinary('=',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.out')).V.Truth).V.Truth then begin
        v53.V.Put(Bool(True));
        v54.V.Put(Bool(True));
        H.Call('adaLex.next',[]);
        H.Call('adaLex.next',[]);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.in')).V.Truth then begin
        v53.V.Put(Bool(True));
        v54.V.Put(Bool(False));
        H.Call('adaLex.next',[]);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.out')).V.Truth then begin
        v53.V.Put(Bool(False));
        v54.V.Put(Bool(True));
        H.Call('adaLex.next',[]);
      end
      else begin
        v53.V.Put(Bool(True));
        v54.V.Put(Bool(False));
      end;
      v55.V.Put(p39([Scalar('ADDRESS'),Num(0),v50,v51]));
      v57.V.Put(p25([v55]));
      StoreValue(v52.V.Deref,v56);
      while True do begin
        ExCheckpoint;
        Builtin('ASSERT',[ArcBinary('#',v56,Scalar('ADDRESS'))]);
        StoreValue(v56.V.Deref.V.Field('pr_type'),v55);
        StoreValue(v56.V.Deref.V.Field('pr_in'),v53);
        StoreValue(v56.V.Deref.V.Field('pr_out'),v54);
        StoreValue(v56.V.Deref.V.Field('pr_bits'),v57);
        Builtin('INC',[v1]);
        if ArcBinary('=',v56,v51).V.Truth then begin
          Break;
        end;
        StoreValue(v56.V.Deref.V.Field('pr_nxt'),v56.V.Deref.V.Field('host_nxt'));
        v56.V.Put(v56.V.Deref.V.Field('host_nxt'));
      end;
      v52.V.Put(Builtin('ADR',[v56.V.Deref.V.Field('pr_nxt')]));
    end;
    function p58(const A: array of ICell): ICell; { formal_parms }
    var
      v59: ICell;
      v60: ICell;
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v59:=A[0].V.Clone;
      v60:=H.NewValue('adaTable.item');
      v61:=Scalar('ADDRESS');
      H.Call('adaLex.next',[]);
      v60.V.Put(Scalar('ADDRESS'));
      v61.V.Put(Builtin('ADR',[v59.V.Deref.V.Field('fu_prm')]));
      while True do begin
        ExCheckpoint;
        p49([v59,v60,v61]);
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.semicolon')).V.Truth then begin
          Break;
        end;
        H.Call('adaLex.next',[]);
      end;
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.right_parenthesis')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#199#196#197#32#34#41#34#32#63)]);
        while ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.right_parenthesis')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.eot')).V.Truth then begin
            Exit;
          end;
          H.Call('adaLex.next',[]);
        end;
      end;
      H.Call('adaLex.next',[]);
    end;
    function p62(const A: array of ICell): ICell; { spec_procedure }
    var
      v63: ICell;
      v64: ICell;
      v65: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v63:=A[0].V.Clone;
      v64:=A[1];
      v65:=H.NewValue('adaLex.lex_elem');
      v65.V.Put(H.Lookup('adaLex.sy'));
      H.Call('adaLex.next',[]);
      if Bool(ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.string')).V.Truth and ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#211#209#32#201#196#197#206#212#201#198#201#203#193#212#207#210)]);
        Exit;
      end;
      H.Call('adaTable.new_name_item',[H.Lookup('adaTable.cl_func'),v63,v64]);
      H.Call('adaLex.next',[]);
      v1.V.Put(Num(0));
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.left_parenthesis')).V.Truth then begin
        p58([v64]);
      end;
      if ArcBinary('=',v65,H.Lookup('adaLex.function')).V.Truth then begin
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.return')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#82#69#84#85#82#78)]);
          Exit;
        end;
        H.Call('adaLex.next',[]);
        StoreValue(v64.V.Deref.V.Field('fu_type'),p39([Scalar('ADDRESS'),Num(0),v63,v64]));
      end;
      StoreValue(v64.V.Deref.V.Field('fu_prm_no'),v1);
    end;
    function p66(const A: array of ICell): ICell; { def_procedure }
    var
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
      v71: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v67:=A[0].V.Clone;
      v68:=A[1];
      v69:=H.NewValue('adaTable.item');
      v70:=H.NewValue('adaTable.item');
      v71:=Scalar('INTEGER');
      p62([v67,v68]);
      v69.V.Put(v68);
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.is')).V.Truth then begin
        H.Call('adaLex.next',[]);
        v70.V.Put(v69.V.Deref.V.Field('fu_list'));
        if ArcBinary('#',v70,Scalar('ADDRESS')).V.Truth then begin
          while ArcBinary('#',v70.V.Deref.V.Field('host_nxt'),Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            v70.V.Put(v70.V.Deref.V.Field('host_nxt'));
          end;
        end;
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.constant')).V.Truth then begin
          v71.V.Put(Num(0));
          StoreValue(v69.V.Deref.V.Field('fu_rl'),Num(1));
          H.Call('adaLex.next',[]);
          if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.int_number')).V.Truth then begin
            H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#195#197#204#207#197#32#222#201#211#204#207)]);
          end
          else begin
            StoreValue(v69.V.Deref.V.Field('fu_val0'),H.Lookup('adaLex.val').V.Field('int'));
            H.Call('adaLex.next',[]);
          end;
          StoreValue(v69.V.Deref.V.Field('fu_rl'),Num(1));
        end
        else begin
          v71.V.Put(Num(1));
          if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.begin')).V.Truth then begin
            p30([v69,v70]);
          end;
          if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.begin')).V.Truth then begin
            H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#66#69#71#73#78#32#208#210#207#195#197#196#213#210#217#32#37#115#37#46),v69.V.Deref.V.Field('nm').V.Deref.V.Field('str')]);
          end;
          H.Call('adaLex.next',[]);
          p29([v69,v70]);
        end;
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#69#78#68#32#208#210#207#195#197#196#213#210#217#32#37#115#37#46),v69.V.Deref.V.Field('nm').V.Deref.V.Field('str')]);
        end;
        H.Call('adaLex.next',[]);
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth then begin
          if ArcBinary('#',v69.V.Deref.V.Field('nm'),H.Call('adaTable.find',[])).V.Truth then begin
            H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#69#78#68#32#208#210#207#195#197#196#213#210#217#32#37#115#37#46),v69.V.Deref.V.Field('nm').V.Deref.V.Field('str')]);
          end;
          H.Call('adaLex.next',[]);
        end;
        p28([]);
        Exit(v71.V.Clone);
      end
      else begin
        p28([]);
        Exit(Num(0).V.Clone);
      end;
    end;
    function p72(const A: array of ICell): ICell; { integer_type_definition }
    var
      v73: ICell;
      v74: ICell;
      v75: ICell;
      v78: ICell;
      v79: ICell;
      v80: ICell;
      function p76(const A: array of ICell): ICell; { expr? }
      var
        v77: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v77:=A[0];
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.plus')).V.Truth then begin
          v77.V.Put(Num(1));
          H.Call('adaLex.next',[]);
        end
        else
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.minus')).V.Truth then begin
          v77.V.Put(ArcUnary('-',Num(1)));
          H.Call('adaLex.next',[]);
        end
        else begin
          v77.V.Put(Num(1));
        end;
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.int_number')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#195#197#204#207#197#32#222#201#211#204#207)]);
          Exit(Bool(False).V.Clone);
        end;
        v77.V.Put(ArcBinary('*',v77,H.Lookup('adaLex.val').V.Field('int')));
        H.Call('adaLex.next',[]);
        Exit(Bool(True).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v73:=A[0].V.Clone;
      v74:=A[1].V.Clone;
      v75:=A[2];
      v78:=Scalar('INTEGER');
      v79:=Scalar('INTEGER');
      v80:=Scalar('INTEGER');
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_integer'),v73.V.Deref.V.Field('host'),v75]);
      StoreValue(v73.V.Deref.V.Field('ty_type'),v75);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.range')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#82#65#78#71#69)]);
        Exit;
      end;
      H.Call('adaLex.next',[]);
      v78.V.Put(Builtin('MIN',[Scalar('INTEGER')]));
      v79.V.Put(Builtin('MAX',[Scalar('INTEGER')]));
      v80.V.Put(H.Lookup('adaLex.lex_pos'));
      if p76([v78]).V.Truth then begin
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.double_dot')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#34#46#46#34)]);
        end
        else begin
          H.Call('adaLex.next',[]);
          if p76([v79]).V.Truth then begin
          end;
        end;
      end;
      if ArcBinary('>',v78,v79).V.Truth then begin
        H.Call('adaLex.error',[v80,TextValue(#203#210#201#215#207#202#32#196#201#193#208#193#218#207#206)]);
        v78.V.Put(v79);
      end;
      p11([v78,v79,v75.V.Deref.V.Field('in_signed'),v75.V.Deref.V.Field('in_bits')]);
      StoreValue(v75.V.Deref.V.Field('in_universal'),Bool(False));
      StoreValue(v74.V.Deref.V.Field('su_first'),v78);
      StoreValue(v74.V.Deref.V.Field('su_last'),v79);
    end;
    function p81(const A: array of ICell): ICell; { enumeration_type_definition }
    var
      v82: ICell;
      v83: ICell;
      v84: ICell;
      v85: ICell;
      v86: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v82:=A[0].V.Clone;
      v83:=A[1].V.Clone;
      v84:=A[2];
      v85:=Scalar('INTEGER');
      v86:=H.NewValue('adaTable.item');
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_enumeration'),v82.V.Deref.V.Field('host'),v84]);
      StoreValue(v82.V.Deref.V.Field('ty_type'),v84);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.left_parenthesis')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#34#40#34)]);
        Exit;
      end;
      H.Call('adaLex.next',[]);
      p44([v82.V.Deref.V.Field('host'),v86,v84,H.Lookup('adaTable.cl_func')]);
      v85.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        Builtin('ASSERT',[ArcBinary('#',v86,Scalar('ADDRESS'))]);
        StoreValue(v86.V.Deref.V.Field('fu_type'),v83);
        StoreValue(v86.V.Deref.V.Field('fu_rl'),Num(2));
        StoreValue(v86.V.Deref.V.Field('fu_val0'),v85);
        StoreValue(v86.V.Deref.V.Field('fu_val1'),v85);
        if ArcBinary('=',v86,v84).V.Truth then begin
          Break;
        end;
        v86.V.Put(v86.V.Deref.V.Field('host_nxt'));
        Builtin('INC',[v85]);
      end;
      p11([Num(0),v85,v82.V.Deref.V.Field('ty_type').V.Deref.V.Field('en_signed'),v82.V.Deref.V.Field('ty_type').V.Deref.V.Field('en_bits')]);
      StoreValue(v83.V.Deref.V.Field('su_first'),Num(0));
      StoreValue(v83.V.Deref.V.Field('su_last'),v85);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.right_parenthesis')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#34#41#34)]);
      end
      else begin
        H.Call('adaLex.next',[]);
      end;
    end;
    function p87(const A: array of ICell): ICell; { derived_type_definition }
    var
      v88: ICell;
      v89: ICell;
      v90: ICell;
      v91: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v88:=A[0].V.Clone;
      v89:=A[1].V.Clone;
      v90:=A[2];
      v91:=H.NewValue('adaTable.item');
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.new')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#78#69#87)]);
        Exit;
      end;
      H.Call('adaLex.next',[]);
      v91.V.Put(p32([Scalar('ADDRESS'),Num(0),v88.V.Deref.V.Field('host'),v90,Bool(False)]));
      Builtin('ASSERT',[ArcBinary('#',v91,Scalar('ADDRESS'))]);
      Builtin('ASSERT',[ArcBinary('#',v91.V.Deref.V.Field('su_type'),Scalar('ADDRESS'))]);
      Builtin('ASSERT',[ArcBinary('#',v91.V.Deref.V.Field('su_type').V.Deref.V.Field('ty_type'),Scalar('ADDRESS'))]);
      StoreValue(v88.V.Deref.V.Field('ty_type'),v91.V.Deref.V.Field('su_type').V.Deref.V.Field('ty_type'));
      StoreValue(v89.V.Deref.V.Field('su_first'),v91.V.Deref.V.Field('su_first'));
      StoreValue(v89.V.Deref.V.Field('su_last'),v91.V.Deref.V.Field('su_last'));
    end;
    function p92(const A: array of ICell): ICell; { discrete_type? }
    var
      v93: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v93:=A[0].V.Clone;
      Exit(Bool(Bool(Bool(Bool(ArcBinary('#',v93,Scalar('ADDRESS')).V.Truth and ArcBinary('=',v93.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_subtype')).V.Truth).V.Truth and ArcBinary('#',v93.V.Deref.V.Field('su_type'),Scalar('ADDRESS')).V.Truth).V.Truth and ArcBinary('#',v93.V.Deref.V.Field('su_type').V.Deref.V.Field('ty_type'),Scalar('ADDRESS')).V.Truth).V.Truth and ArcBinary('IN',v93.V.Deref.V.Field('su_type').V.Deref.V.Field('ty_type').V.Deref.V.Field('md'),H.Lookup('adaTable.discrete_type')).V.Truth).V.Clone);
    end;
    function p94(const A: array of ICell): ICell; { type_range }
    var
      v95: ICell;
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v99: ICell;
      v100: ICell;
      v101: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v95:=A[0].V.Clone;
      v96:=A[1].V.Clone;
      v97:=A[2].V.Clone;
      v98:=A[3].V.Clone;
      v99:=A[4];
      v100:=H.NewValue('adaTable.item');
      v101:=H.NewValue('adaTable.item');
      if ArcBinary('=',v96,Scalar('ADDRESS')).V.Truth then begin
        v97.V.Put(H.Lookup('adaLex.lex_pos'));
        v96.V.Put(p33([v98,v99,v95]));
      end;
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.double_dot')).V.Truth then begin
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_subtype'),v98,v99]);
        v101.V.Put(v99);
        if ArcBinary('#',H.Call('adaLex.error_cnt',[]),Num(0)).V.Truth then begin
        end
        else
        if Bool(ArcBinary('#',v96.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_var')).V.Truth or ArcBinary('#',v96.V.Deref.V.Field('va_rl'),Num(1)).V.Truth).V.Truth then begin
          H.Call('adaLex.error',[v97,TextValue(#109#117#115#116#32#98#101#32#99#111#110#115#116#97#110#116#32#101#120#112#114#101#115#115#105#111#110)]);
        end
        else
        if ArcUnary('NOT',p92([v96.V.Deref.V.Field('va_type')])).V.Truth then begin
          H.Call('adaLex.error',[v97,TextValue(#109#117#115#116#32#98#101#32#100#105#115#99#114#101#116#101#32#115#117#98#116#121#112#101)]);
        end
        else begin
          if ArcBinary('=',v95,Scalar('ADDRESS')).V.Truth then begin
            v95.V.Put(v96.V.Deref.V.Field('va_type'));
          end;
          if ArcBinary('>',v95.V.Deref.V.Field('su_first'),v96.V.Deref.V.Field('va_val0')).V.Truth then begin
            H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#196#201#193#208#193#218#207#206#32#196#207#204#214#197#206#32#194#217#212#216#32#215#204#207#214#197#206#206#217#205)]);
          end
          else begin
            StoreValue(v101.V.Deref.V.Field('su_type'),v95.V.Deref.V.Field('su_type'));
            StoreValue(v101.V.Deref.V.Field('su_first'),v96.V.Deref.V.Field('va_val0'));
          end;
        end;
        H.Call('adaLex.next',[]);
        v97.V.Put(H.Lookup('adaLex.lex_pos'));
        v100.V.Put(p33([v98,v99,v95]));
        if ArcBinary('#',H.Call('adaLex.error_cnt',[]),Num(0)).V.Truth then begin
        end
        else
        if Bool(ArcBinary('#',v100.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_var')).V.Truth or ArcBinary('#',v100.V.Deref.V.Field('va_rl'),Num(1)).V.Truth).V.Truth then begin
          H.Call('adaLex.error',[v97,TextValue(#109#117#115#116#32#98#101#32#99#111#110#115#116#97#110#116#32#101#120#112#114#101#115#115#105#111#110)]);
        end
        else
        if ArcUnary('NOT',p92([v100.V.Deref.V.Field('va_type')])).V.Truth then begin
          H.Call('adaLex.error',[v97,TextValue(#109#117#115#116#32#98#101#32#100#105#115#99#114#101#116#101#32#115#117#98#116#121#112#101)]);
        end
        else
        if ArcBinary('<',v95.V.Deref.V.Field('su_last'),v96.V.Deref.V.Field('va_val0')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#196#201#193#208#193#218#207#206#32#196#207#204#214#197#206#32#194#217#212#216#32#215#204#207#214#197#206#206#217#205)]);
        end
        else begin
          StoreValue(v101.V.Deref.V.Field('su_last'),v100.V.Deref.V.Field('va_val0'));
        end;
      end
      else
      if Bool(ArcBinary('=',v96.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_operator')).V.Truth and ArcBinary('=',v96.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.range')).V.Truth).V.Truth then begin
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_subtype'),v98,v99]);
        v101.V.Put(v99);
        v100.V.Put(v96.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N));
        v96.V.Put(v96.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N));
        if ArcBinary('#',H.Call('adaLex.error_cnt',[]),Num(0)).V.Truth then begin
        end
        else
        if Bool(ArcBinary('#',v96.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_var')).V.Truth or ArcBinary('#',v96.V.Deref.V.Field('va_rl'),Num(1)).V.Truth).V.Truth then begin
          H.Call('adaLex.error',[v97,TextValue(#109#117#115#116#32#98#101#32#99#111#110#115#116#97#110#116#32#101#120#112#114#101#115#115#105#111#110)]);
        end
        else
        if ArcUnary('NOT',p92([v96.V.Deref.V.Field('va_type')])).V.Truth then begin
          H.Call('adaLex.error',[v97,TextValue(#109#117#115#116#32#98#101#32#100#105#115#99#114#101#116#101#32#115#117#98#116#121#112#101)]);
        end
        else begin
          if ArcBinary('=',v95,Scalar('ADDRESS')).V.Truth then begin
            v95.V.Put(v96.V.Deref.V.Field('va_type'));
          end;
          if ArcBinary('>',v95.V.Deref.V.Field('su_first'),v96.V.Deref.V.Field('va_val0')).V.Truth then begin
            H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#196#201#193#208#193#218#207#206#32#196#207#204#214#197#206#32#194#217#212#216#32#215#204#207#214#197#206#206#217#205)]);
          end
          else begin
            StoreValue(v101.V.Deref.V.Field('su_type'),v95.V.Deref.V.Field('su_type'));
            StoreValue(v101.V.Deref.V.Field('su_first'),v96.V.Deref.V.Field('va_val0'));
          end;
        end;
        if ArcBinary('#',H.Call('adaLex.error_cnt',[]),Num(0)).V.Truth then begin
        end
        else
        if Bool(ArcBinary('#',v100.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_var')).V.Truth or ArcBinary('#',v100.V.Deref.V.Field('va_rl'),Num(1)).V.Truth).V.Truth then begin
          H.Call('adaLex.error',[v97,TextValue(#109#117#115#116#32#98#101#32#99#111#110#115#116#97#110#116#32#101#120#112#114#101#115#115#105#111#110)]);
        end
        else
        if ArcUnary('NOT',p92([v100.V.Deref.V.Field('va_type')])).V.Truth then begin
          H.Call('adaLex.error',[v97,TextValue(#109#117#115#116#32#98#101#32#100#105#115#99#114#101#116#101#32#115#117#98#116#121#112#101)]);
        end
        else
        if ArcBinary('<',v95.V.Deref.V.Field('su_last'),v96.V.Deref.V.Field('va_val0')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#196#201#193#208#193#218#207#206#32#196#207#204#214#197#206#32#194#217#212#216#32#215#204#207#214#197#206#206#217#205)]);
        end
        else begin
          StoreValue(v101.V.Deref.V.Field('su_last'),v100.V.Deref.V.Field('va_val0'));
        end;
      end
      else begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#105#115#32#105#116#32#114#97#110#103#101#63)]);
        v101.V.Put(v95);
      end;
      Exit(v101.V.Clone);
    end;
    function p102(const A: array of ICell): ICell; { type_discrete_range }
    var
      v103: ICell;
      v104: ICell;
      v105: ICell;
      v106: ICell;
      v107: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v103:=A[0].V.Clone;
      v104:=A[1].V.Clone;
      v105:=A[2].V.Clone;
      v106:=A[3].V.Clone;
      v107:=A[4];
      if ArcBinary('=',v104,Scalar('ADDRESS')).V.Truth then begin
        v105.V.Put(H.Lookup('adaLex.lex_pos'));
        v104.V.Put(p33([v106,v107,v103]));
      end;
      if ArcBinary('=',v104.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_subtype')).V.Truth then begin
        Exit(p32([v104,v105,v106,v107,Bool(False)]).V.Clone);
      end
      else begin
        Exit(p94([v103,v104,v105,v106,v107]).V.Clone);
      end;
    end;
    function p108(const A: array of ICell): ICell; { array_type_definition }
    var
      v109: ICell;
      v110: ICell;
      v111: ICell;
      v112: ICell;
      v113: ICell;
      v114: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v109:=A[0].V.Clone;
      v110:=A[1].V.Clone;
      v111:=A[2];
      v112:=H.NewValue('adaTable.item');
      v113:=H.NewValue('adaTable.item');
      v114:=Scalar('INTEGER');
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_array'),v109.V.Deref.V.Field('host'),v111]);
      StoreValue(v109.V.Deref.V.Field('ty_type'),v111);
      StoreValue(v109.V.Deref.V.Field('ty_type').V.Deref.V.Field('ar_index_no'),Num(0));
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.array')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#65#82#82#65#89)]);
        Exit;
      end;
      H.Call('adaLex.next',[]);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.left_parenthesis')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#34#40#34)]);
        Exit;
      end;
      H.Call('adaLex.next',[]);
      while True do begin
        ExCheckpoint;
        v114.V.Put(H.Lookup('adaLex.lex_pos'));
        v113.V.Put(p33([v109.V.Deref.V.Field('host'),v111,Scalar('ADDRESS')]));
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.range')).V.Truth then begin
          H.Call('adaLex.next',[]);
          if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.box')).V.Truth then begin
            H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#34#60#62#34#32#101#120#112#101#99#116#101#100)]);
          end
          else begin
            H.Call('adaLex.next',[]);
          end;
          if ArcBinary('#',H.Call('adaLex.error_cnt',[]),Num(0)).V.Truth then begin
          end
          else
          if ArcUnary('NOT',p92([v113])).V.Truth then begin
            H.Call('adaLex.error',[v114,TextValue(#109#117#115#116#32#98#101#32#100#105#115#99#114#101#116#101#32#115#117#98#116#121#112#101)]);
          end
          else begin
            StoreValue(v109.V.Deref.V.Field('ty_type').V.Deref.V.Field('ar_index').V.Item(v109.V.Deref.V.Field('ty_type').V.Deref.V.Field('ar_index_no').V.N),v113);
          end;
        end
        else begin
          v113.V.Put(p102([Scalar('ADDRESS'),v113,v114,v109.V.Deref.V.Field('host'),v111]));
          StoreValue(v109.V.Deref.V.Field('ty_type').V.Deref.V.Field('ar_index').V.Item(v109.V.Deref.V.Field('ty_type').V.Deref.V.Field('ar_index_no').V.N),v113);
          StoreValue(v110.V.Deref.V.Field('su_descr').V.Item(v109.V.Deref.V.Field('ty_type').V.Deref.V.Field('ar_index_no').V.N),v113);
        end;
        Builtin('INC',[v109.V.Deref.V.Field('ty_type').V.Deref.V.Field('ar_index_no')]);
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.comma')).V.Truth then begin
          Break;
        end;
        H.Call('adaLex.next',[]);
      end;
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.right_parenthesis')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#34#41#34)]);
        Exit;
      end;
      H.Call('adaLex.next',[]);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.of')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#79#70)]);
      end
      else begin
        H.Call('adaLex.next',[]);
      end;
      v112.V.Put(p32([Scalar('ADDRESS'),Num(0),v109.V.Deref.V.Field('host'),v111,Bool(False)]));
      Builtin('ASSERT',[ArcBinary('#',v112,Scalar('ADDRESS'))]);
      Builtin('ASSERT',[ArcBinary('#',v112.V.Deref.V.Field('su_type'),Scalar('ADDRESS'))]);
      Builtin('ASSERT',[ArcBinary('#',v112.V.Deref.V.Field('su_type').V.Deref.V.Field('ty_type'),Scalar('ADDRESS'))]);
      StoreValue(v109.V.Deref.V.Field('ty_type').V.Deref.V.Field('ar_elemtp'),v112);
      StoreValue(v109.V.Deref.V.Field('ty_type').V.Deref.V.Field('ar_elembits'),p25([v112]));
      StoreValue(v110.V.Deref.V.Field('su_last'),v109.V.Deref.V.Field('ty_type').V.Deref.V.Field('ar_index_no'));
    end;
    function p115(const A: array of ICell): ICell; { record_type_definition }
    var
      v116: ICell;
      v117: ICell;
      v118: ICell;
      v119: ICell;
      v120: ICell;
      v121: ICell;
      v122: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v116:=A[0].V.Clone;
      v117:=A[1].V.Clone;
      v118:=A[2];
      v119:=Scalar('INTEGER');
      v120:=Scalar('ADDRESS');
      v121:=H.NewValue('adaTable.item');
      v122:=H.NewValue('adaTable.item');
      Builtin('ASSERT',[ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.record'))]);
      H.Call('adaLex.next',[]);
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_record'),v116.V.Deref.V.Field('host'),v118]);
      StoreValue(v116.V.Deref.V.Field('ty_type'),v118);
      StoreValue(v116.V.Deref.V.Field('ty_type').V.Deref.V.Field('re_descr_no'),Num(0));
      v120.V.Put(Builtin('ADR',[v116.V.Deref.V.Field('ty_type').V.Deref.V.Field('re_fields')]));
      v119.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        p44([v116.V.Deref.V.Field('host'),v121,v118,H.Lookup('adaTable.cl_field')]);
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.colon')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#208#210#207#208#213#221#197#206#207#32#34#58#34)]);
        end
        else begin
          H.Call('adaLex.next',[]);
        end;
        StoreValue(v120.V.Deref,v121);
        v122.V.Put(p39([Scalar('ADDRESS'),Num(0),v116.V.Deref.V.Field('host'),v118]));
        while True do begin
          ExCheckpoint;
          StoreValue(v121.V.Deref.V.Field('fi_type'),v122);
          StoreValue(v121.V.Deref.V.Field('fi_bits'),p25([v122]));
          if ArcBinary('>',v121.V.Deref.V.Field('fi_bits'),Num(16)).V.Truth then begin
            Builtin('INC',[v119,ArcBinary('MOD',ArcBinary('-',Num(32),v119),Num(32))]);
            Builtin('INC',[v121.V.Deref.V.Field('fi_bits'),ArcBinary('MOD',ArcBinary('-',Num(32),v121.V.Deref.V.Field('fi_bits')),Num(32))]);
          end
          else
          if ArcBinary('>',v121.V.Deref.V.Field('fi_bits'),Num(8)).V.Truth then begin
            Builtin('INC',[v119,ArcBinary('MOD',ArcBinary('-',Num(16),v119),Num(16))]);
            Builtin('INC',[v121.V.Deref.V.Field('fi_bits'),ArcBinary('MOD',ArcBinary('-',Num(16),v121.V.Deref.V.Field('fi_bits')),Num(16))]);
          end;
          StoreValue(v121.V.Deref.V.Field('fi_offs'),v119);
          StoreValue(v121.V.Deref.V.Field('fi_descr'),ArcUnary('-',Num(1)));
          StoreValue(v121.V.Deref.V.Field('fi_case'),ArcUnary('-',Num(1)));
          Builtin('INC',[v119,v121.V.Deref.V.Field('fi_bits')]);
          if ArcBinary('=',v121,v118).V.Truth then begin
            Break;
          end;
          StoreValue(v121.V.Deref.V.Field('fi_nxt'),v121.V.Deref.V.Field('host_nxt'));
          v121.V.Put(v121.V.Deref.V.Field('host_nxt'));
        end;
        p28([]);
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth then begin
          Break;
        end;
        v120.V.Put(Builtin('ADR',[v118.V.Deref.V.Field('fi_nxt')]));
      end;
      StoreValue(v116.V.Deref.V.Field('ty_type').V.Deref.V.Field('re_bits'),v119);
      if Bool(ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth or ArcBinary('#',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.record')).V.Truth).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#69#78#68#32#82#69#67#79#82#68)]);
      end
      else begin
        H.Call('adaLex.next',[]);
        H.Call('adaLex.next',[]);
      end;
    end;
    function p123(const A: array of ICell): ICell; { access_type_definition }
    var
      v124: ICell;
      v125: ICell;
      v126: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v124:=A[0].V.Clone;
      v125:=A[1].V.Clone;
      v126:=A[2];
      Builtin('ASSERT',[ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.access'))]);
      H.Call('adaLex.next',[]);
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_access'),v124.V.Deref.V.Field('host'),v126]);
      StoreValue(v124.V.Deref.V.Field('ty_type'),v126);
      StoreValue(v124.V.Deref.V.Field('ty_type').V.Deref.V.Field('ac_type'),p39([Scalar('ADDRESS'),Num(0),v124.V.Deref.V.Field('host'),v126]));
    end;
    function p127(const A: array of ICell): ICell; { type_definition }
    var
      v128: ICell;
      v129: ICell;
      v130: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v128:=A[0].V.Clone;
      v129:=A[1].V.Clone;
      v130:=A[2];
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.left_parenthesis')).V.Truth then begin
        p81([v128,v129,v130]);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.range')).V.Truth then begin
        p72([v128,v129,v130]);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.new')).V.Truth then begin
        p87([v128,v129,v130]);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.array')).V.Truth then begin
        p108([v128,v129,v130]);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.record')).V.Truth then begin
        p115([v128,v129,v130]);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.access')).V.Truth then begin
        p123([v128,v129,v130]);
      end
      else begin
        StoreValue(v128.V.Deref.V.Field('ty_type'),v2.V.Deref.V.Field('pa_uni_int'));
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#116#121#112#101#32#100#101#102#105#110#105#116#105#111#110#32#101#120#112#101#99#116#101#100)]);
        while Bool(ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.semicolon')).V.Truth and ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.eot')).V.Truth).V.Truth do begin
          ExCheckpoint;
          H.Call('adaLex.next',[]);
        end;
      end;
    end;
    function p32(const A: array of ICell): ICell; { subtype_indication }
    var
      v131: ICell;
      v132: ICell;
      v133: ICell;
      v134: ICell;
      v135: ICell;
      v136: ICell;
      v137: ICell;
      v138: ICell;
      v139: ICell;
      v140: ICell;
      tmp141: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v131:=A[0].V.Clone;
      v132:=A[1].V.Clone;
      v133:=A[2].V.Clone;
      v134:=A[3];
      v135:=A[4].V.Clone;
      v136:=H.NewValue('adaTable.item');
      v137:=H.NewValue('adaTable.item');
      v138:=H.NewValue('adaTable.item');
      v139:=H.NewValue('adaTable.item');
      v140:=Scalar('INTEGER');
      v136.V.Put(p39([v131,v132,v133,v134]));
      v137.V.Put(v136);
      if ArcBinary('#',v136,Scalar('ADDRESS')).V.Truth then begin
        tmp141 := v136.V.Deref.V.Field('su_type').V.Deref.V.Field('ty_type').V.Deref.V.Field('md').V.Clone;
        if Matches(tmp141,H.Lookup('adaTable.cl_integer'),nil) then begin
          if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.range')).V.Truth then begin
            H.Call('adaLex.next',[]);
            v137.V.Put(p94([v136,Scalar('ADDRESS'),Num(0),v133,v134]));
          end;
        end else
        if Matches(tmp141,H.Lookup('adaTable.cl_float'),nil) then begin
        end else
        if Matches(tmp141,H.Lookup('adaTable.cl_array'),nil) then begin
          if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.left_parenthesis')).V.Truth then begin
            H.Call('adaLex.next',[]);
            H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_subtype'),v133,v134]);
            v137.V.Put(v134);
            StoreValue(v137.V.Deref.V.Field('su_type'),v136.V.Deref.V.Field('su_type'));
            StoreValue(v137.V.Deref.V.Field('su_descr'),v136.V.Deref.V.Field('su_descr'));
            StoreValue(v137.V.Deref.V.Field('su_first'),v136.V.Deref.V.Field('su_first'));
            StoreValue(v137.V.Deref.V.Field('su_last'),v136.V.Deref.V.Field('su_last'));
            v140.V.Put(Num(0));
            while True do begin
              ExCheckpoint;
              while Bool(ArcBinary('<',v140,v137.V.Deref.V.Field('su_last')).V.Truth and ArcBinary('#',v137.V.Deref.V.Field('su_descr').V.Item(v140.V.N),Scalar('ADDRESS')).V.Truth).V.Truth do begin
                ExCheckpoint;
                Builtin('INC',[v140]);
              end;
              if ArcBinary('>=',v140,v137.V.Deref.V.Field('su_last')).V.Truth then begin
                H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#212#201#208#32#213#214#197#32#207#199#210#193#206#201#222#197#206)]);
                Break;
              end;
              v132.V.Put(H.Lookup('adaLex.lex_pos'));
              v139.V.Put(v137.V.Deref.V.Field('su_type').V.Deref.V.Field('ty_type').V.Deref.V.Field('ar_index').V.Item(v140.V.N));
              StoreValue(v137.V.Deref.V.Field('su_descr').V.Item(v140.V.N),p102([v139,Scalar('ADDRESS'),Num(0),v133,v134]));
              if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.comma')).V.Truth then begin
                Break;
              end;
              H.Call('adaLex.next',[]);
              Builtin('INC',[v140]);
            end;
            if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.right_parenthesis')).V.Truth then begin
              H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#34#41#34#32#101#120#112#101#99#116#101#100)]);
            end
            else begin
              H.Call('adaLex.next',[]);
            end;
          end;
        end else
        if Matches(tmp141,H.Lookup('adaTable.cl_record'),nil) then begin
        end else
        begin
        end;
        if Bool(v135.V.Truth and ArcBinary('=',v137,v136).V.Truth).V.Truth then begin
          H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_subtype'),v133,v134]);
          v137.V.Put(v134);
          StoreValue(v137.V.Deref.V.Field('su_type'),v136.V.Deref.V.Field('su_type'));
          StoreValue(v137.V.Deref.V.Field('su_descr'),v136.V.Deref.V.Field('su_descr'));
          StoreValue(v137.V.Deref.V.Field('su_first'),v136.V.Deref.V.Field('su_first'));
          StoreValue(v137.V.Deref.V.Field('su_last'),v136.V.Deref.V.Field('su_last'));
        end;
      end;
      Exit(v137.V.Clone);
    end;
    function p142(const A: array of ICell): ICell; { subtype_declaration }
    var
      v143: ICell;
      v144: ICell;
      v145: ICell;
      v146: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v143:=A[0].V.Clone;
      v144:=A[1];
      v145:=H.NewValue('adaTable.item');
      v146:=H.NewValue('adaTable.name');
      Builtin('ASSERT',[ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.subtype'))]);
      H.Call('adaLex.next',[]);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#211#209#32#201#196#197#206#212#201#198#201#203#193#212#207#210)]);
      end
      else begin
        v146.V.Put(H.Call('adaTable.def_name',[]));
        H.Call('adaLex.next',[]);
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.is')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#73#83)]);
        end
        else begin
          H.Call('adaLex.next',[]);
          v145.V.Put(p32([Scalar('ADDRESS'),Num(0),v143,v144,Bool(True)]));
          H.Call('adaTable.tie_item',[v146,v145]);
        end;
      end;
      p28([]);
    end;
    function p147(const A: array of ICell): ICell; { def_type }
    var
      v148: ICell;
      v149: ICell;
      v150: ICell;
      v151: ICell;
      v152: ICell;
      v153: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v148:=A[0].V.Clone;
      v149:=A[1];
      v150:=H.NewValue('adaTable.item');
      v151:=H.NewValue('adaTable.item');
      v152:=H.NewValue('adaTable.item');
      v153:=H.NewValue('adaTable.name');
      Builtin('ASSERT',[ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.type'))]);
      H.Call('adaLex.next',[]);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#211#209#32#201#196#197#206#212#201#198#201#203#193#212#207#210)]);
      end
      else begin
        v151.V.Put(Scalar('ADDRESS'));
        v153.V.Put(H.Call('adaTable.find',[]));
        if ArcBinary('#',v153,Scalar('ADDRESS')).V.Truth then begin
          v152.V.Put(v153.V.Deref.V.Field('obj'));
          while Bool(ArcBinary('#',v152,Scalar('ADDRESS')).V.Truth and ArcBinary('=',v151,Scalar('ADDRESS')).V.Truth).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('=',v152.V.Deref.V.Field('host'),v148).V.Truth then begin
              v151.V.Put(v152);
            end;
            v152.V.Put(v152.V.Deref.V.Field('nm_fwd'));
          end;
        end;
        if Bool(Bool(ArcBinary('=',v151,Scalar('ADDRESS')).V.Truth or ArcBinary('=',v151.V.Deref.V.Field('su_type'),Scalar('ADDRESS')).V.Truth).V.Truth or ArcBinary('#',v151.V.Deref.V.Field('su_type').V.Deref.V.Field('ty_type'),Scalar('ADDRESS')).V.Truth).V.Truth then begin
          H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_type'),v148,v149]);
          v150.V.Put(v149);
          H.Call('adaTable.new_name_item',[H.Lookup('adaTable.cl_subtype'),v148,v149]);
          v151.V.Put(v149);
          StoreValue(v151.V.Deref.V.Field('su_type'),v150);
          H.Call('adaLex.next',[]);
          if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.is')).V.Truth then begin
            H.Call('adaLex.next',[]);
            p127([v150,v151,v149]);
          end;
        end
        else begin
          v150.V.Put(v151.V.Deref.V.Field('su_type'));
          H.Call('adaLex.next',[]);
          if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.is')).V.Truth then begin
            H.Call('adaLex.next',[]);
            p127([v150,v151,v149]);
          end
          else begin
            H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#73#83)]);
          end;
        end;
      end;
      p28([]);
    end;
    function p154(const A: array of ICell): ICell; { def_object_or_number }
    var
      v155: ICell;
      v156: ICell;
      v157: ICell;
      v158: ICell;
      v159: ICell;
      v160: ICell;
      v161: ICell;
      v162: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v155:=A[0].V.Clone;
      v156:=A[1];
      v157:=Scalar('BOOLEAN');
      v158:=Scalar('INTEGER');
      v159:=Scalar('INTEGER');
      v160:=Scalar('INTEGER');
      v161:=H.NewValue('adaTable.item');
      v162:=H.NewValue('adaTable.item');
      v157.V.Put(Bool(False));
      v158.V.Put(Num(0));
      v159.V.Put(Num(0));
      v160.V.Put(Num(0));
      v161.V.Put(Scalar('ADDRESS'));
      p44([v155,v162,v156,H.Lookup('adaTable.cl_var')]);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.colon')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#34#58#34)]);
      end
      else begin
        H.Call('adaLex.next',[]);
      end;
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.constant')).V.Truth then begin
        H.Call('adaLex.next',[]);
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.assign')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#34#58#61#34)]);
        end
        else begin
          H.Call('adaLex.next',[]);
        end;
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.int_number')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#222#201#211#204#207)]);
        end;
        v158.V.Put(H.Lookup('adaLex.val').V.Field('int'));
        v160.V.Put(Num(1));
        v159.V.Put(Num(32));
        v157.V.Put(Bool(True));
        v161.V.Put(v2.V.Deref.V.Field('pa_uni_int'));
        H.Call('adaLex.next',[]);
      end
      else begin
        v161.V.Put(p39([Scalar('ADDRESS'),Num(0),v155,v156]));
        v159.V.Put(p25([v161]));
      end;
      while True do begin
        ExCheckpoint;
        Builtin('ASSERT',[ArcBinary('#',v162,Scalar('ADDRESS'))]);
        StoreValue(v162.V.Deref.V.Field('va_type'),v161);
        StoreValue(v162.V.Deref.V.Field('va_const'),v157);
        StoreValue(v162.V.Deref.V.Field('va_val0'),v158);
        StoreValue(v162.V.Deref.V.Field('va_sz'),v159);
        StoreValue(v162.V.Deref.V.Field('va_rl'),v160);
        if ArcBinary('=',v162,v156).V.Truth then begin
          Break;
        end;
        v162.V.Put(v162.V.Deref.V.Field('host_nxt'));
      end;
      p28([]);
    end;
    function p163(const A: array of ICell): ICell; { main_dcl_item }
    var
      v164: ICell;
      v165: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v164:=A[0].V.Clone;
      v165:=A[1];
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.type')).V.Truth then begin
        p147([v164,v165]);
        Exit(Num(0).V.Clone);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.subtype')).V.Truth then begin
        p142([v164,v165]);
        Exit(Num(0).V.Clone);
      end
      else
      if Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.procedure')).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.function')).V.Truth).V.Truth then begin
        Exit(p66([v164,v165]).V.Clone);
      end
      else begin
        p154([v164,v165]);
        Exit(Num(0).V.Clone);
      end;
    end;
    function p166(const A: array of ICell): ICell; { make_uni_types }
    var
      v167: ICell;
      v168: ICell;
      v169: ICell;
      v170: ICell;
      v171: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v167:=A[0].V.Clone;
      v168:=A[1];
      v169:=H.NewValue('adaTable.item');
      v170:=H.NewValue('adaTable.item');
      v171:=H.NewValue('adaTable.item');
      H.Lookup('adaLex.sy').V.Put(H.Lookup('adaLex.ident'));
      H.Lookup('adaLex.val').V.Field('str').V.Put(TextValue(#85#78#73#86#69#82#83#65#76#95#73#78#84#69#71#69#82));
      H.Lookup('adaLex.val').V.Field('len').V.Put(Num(17));
      H.Call('adaTable.new_name_item',[H.Lookup('adaTable.cl_subtype'),v167,v168]);
      v169.V.Put(v168);
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_type'),v167,v168]);
      v170.V.Put(v168);
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_integer'),v167,v168]);
      v171.V.Put(v168);
      StoreValue(v169.V.Deref.V.Field('su_type'),v170);
      StoreValue(v170.V.Deref.V.Field('ty_type'),v171);
      StoreValue(v169.V.Deref.V.Field('su_first'),Builtin('MIN',[Scalar('INTEGER')]));
      StoreValue(v169.V.Deref.V.Field('su_last'),Builtin('MAX',[Scalar('INTEGER')]));
      StoreValue(v171.V.Deref.V.Field('in_bits'),Num(32));
      StoreValue(v171.V.Deref.V.Field('in_signed'),Bool(True));
      StoreValue(v171.V.Deref.V.Field('in_universal'),Bool(True));
      StoreValue(v167.V.Deref.V.Field('pa_uni_int'),v169);
      H.Lookup('adaLex.val').V.Field('str').V.Put(TextValue(#85#78#73#86#69#82#83#65#76#95#65#67#67#69#83#83));
      H.Lookup('adaLex.val').V.Field('len').V.Put(Num(16));
      H.Call('adaTable.new_name_item',[H.Lookup('adaTable.cl_subtype'),v167,v168]);
      v169.V.Put(v168);
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_type'),v167,v168]);
      v170.V.Put(v168);
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_access'),v167,v168]);
      v171.V.Put(v168);
      StoreValue(v169.V.Deref.V.Field('su_type'),v170);
      StoreValue(v170.V.Deref.V.Field('ty_type'),v171);
      StoreValue(v171.V.Deref.V.Field('ac_type'),v167.V.Deref.V.Field('pa_uni_int'));
      StoreValue(v171.V.Deref.V.Field('ac_universal'),Bool(True));
      StoreValue(v167.V.Deref.V.Field('pa_uni_acc'),v169);
    end;
    function p172(const A: array of ICell): ICell; { package }
    var
      v173: ICell;
      v174: ICell;
      v175: ICell;
      v176: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v173:=A[0].V.Clone;
      v174:=A[1];
      v175:=H.NewValue('adaTable.item');
      v176:=Scalar('INTEGER');
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.package')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#80#65#67#75#65#71#69#37#46)]);
      end;
      H.Call('adaLex.next',[]);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#211#209#32#201#196#197#206#212#201#198#201#203#193#212#207#210#37#46)]);
      end;
      H.Call('adaTable.new_name_item',[H.Lookup('adaTable.cl_pack'),v173,v174]);
      v2.V.Put(v174);
      H.Call('adaLex.next',[]);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.is')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#73#83#37#46)]);
      end;
      v175.V.Put(Scalar('ADDRESS'));
      p166([v174,v175]);
      H.Call('adaLex.next',[]);
      while ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth do begin
        ExCheckpoint;
        v176.V.Put(H.Lookup('adaLex.lex_pos'));
        if ArcBinary('=',p163([v174,v175]),Num(1)).V.Truth then begin
          H.Call('adaLex.error',[v176,TextValue(#212#193#203#207#197#32#207#208#201#211#193#206#201#197#32#206#197#32#196#207#208#213#211#212#201#205#207#32#215#32#207#208#210#197#196#197#204#209#192#221#197#202#32#222#193#211#212#201#32#208#193#203#197#212#193#37#46)]);
        end;
      end;
      H.Call('adaLex.next',[]);
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth then begin
        if ArcBinary('#',H.Lookup('adaLex.val').V.Field('str'),v174.V.Deref.V.Field('nm').V.Deref.V.Field('str')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#201#205#209#32#208#193#203#197#212#193#32#40#37#115#41#37#46),v174.V.Deref.V.Field('nm').V.Deref.V.Field('str')]);
        end;
        H.Call('adaLex.next',[]);
      end;
      p28([]);
    end;
    function p177(const A: array of ICell): ICell; { if_statement }
    var
      v178: ICell;
      v179: ICell;
      v180: ICell;
      v181: ICell;
      v182: ICell;
      v183: ICell;
      v184: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v178:=A[0].V.Clone;
      v179:=A[1];
      v180:=H.NewValue('adaTable.item');
      v181:=H.NewValue('adaTable.item');
      v182:=H.NewValue('adaTable.item');
      v183:=H.NewValue('adaTable.item');
      v184:=Scalar('INTEGER');
      Builtin('ASSERT',[ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.if'))]);
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v178,v179]);
      v182.V.Put(v179);
      v180.V.Put(Scalar('ADDRESS'));
      H.Call('adaLex.next',[]);
      v184.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v182,v180]);
        v183.V.Put(v180);
        v181.V.Put(Scalar('ADDRESS'));
        StoreValue(v182.V.Deref.V.Field('op_dw').V.Item(v184.V.N),v183);
        Builtin('INC',[v184]);
        StoreValue(v183.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.then'));
        StoreValue(v183.V.Deref.V.Field('op_dw_no'),Num(1));
        StoreValue(v183.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),p31([v182,v180]));
        StoreValue(v183.V.Deref.V.Field('lex_pos'),H.Lookup('adaLex.lex_pos'));
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.then')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#84#72#69#78#32#101#120#112#101#99#116#101#100)]);
        end
        else begin
          H.Call('adaLex.next',[]);
        end;
        p29([v183,v181]);
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.elsif')).V.Truth then begin
          Break;
        end;
        H.Call('adaLex.next',[]);
      end;
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.else')).V.Truth then begin
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v182,v180]);
        v183.V.Put(v180);
        v181.V.Put(Scalar('ADDRESS'));
        StoreValue(v182.V.Deref.V.Field('op_dw').V.Item(v184.V.N),v183);
        Builtin('INC',[v184]);
        StoreValue(v183.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.then'));
        StoreValue(v183.V.Deref.V.Field('op_dw_no'),Num(0));
        H.Call('adaLex.next',[]);
        p29([v183,v181]);
      end;
      if Bool(ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth or ArcBinary('#',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.if')).V.Truth).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#69#78#68#32#73#70#32#101#120#112#101#99#116#101#100)]);
      end
      else begin
        H.Call('adaLex.next',[]);
        H.Call('adaLex.next',[]);
      end;
      StoreValue(v182.V.Deref.V.Field('op_dw_no'),v184);
      p28([]);
    end;
    function p185(const A: array of ICell): ICell; { loop_statement }
    var
      v186: ICell;
      v187: ICell;
      v188: ICell;
      v189: ICell;
      v190: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v186:=A[0].V.Clone;
      v187:=A[1];
      v188:=H.NewValue('adaTable.item');
      v189:=H.NewValue('adaTable.item');
      v190:=H.NewValue('adaTable.item');
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v186,v187]);
      v188.V.Put(v187);
      v189.V.Put(Scalar('ADDRESS'));
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.while')).V.Truth then begin
        StoreValue(v188.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.while'));
        StoreValue(v188.V.Deref.V.Field('op_dw_no'),Num(1));
        H.Call('adaLex.next',[]);
        StoreValue(v188.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),p31([v188,v189]));
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.for')).V.Truth then begin
        H.Call('adaLex.next',[]);
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#105#100#101#110#116#32#101#120#112#101#99#116#101#100)]);
        end
        else begin
          H.Call('adaTable.new_name_item',[H.Lookup('adaTable.cl_var'),v188,v189]);
          v190.V.Put(v189);
          StoreValue(v190.V.Deref.V.Field('va_sz'),Num(32));
          StoreValue(v190.V.Deref.V.Field('va_rl'),Num(4));
          StoreValue(v188.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.for'));
          StoreValue(v188.V.Deref.V.Field('op_dw_no'),Num(1));
          StoreValue(v188.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),v190);
          H.Call('adaLex.next',[]);
          if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.in')).V.Truth then begin
            H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#73#78#32#101#120#112#101#99#116#101#100)]);
          end
          else begin
            H.Call('adaLex.next',[]);
          end;
          StoreValue(v190.V.Deref.V.Field('va_type'),p102([Scalar('ADDRESS'),Scalar('ADDRESS'),Num(0),v188,v189]));
        end;
      end
      else begin
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v186,v187]);
        v188.V.Put(v187);
        v189.V.Put(Scalar('ADDRESS'));
        StoreValue(v188.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.loop'));
      end;
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.loop')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#76#79#79#80#32#101#120#112#101#99#116#101#100)]);
      end
      else begin
        H.Call('adaLex.next',[]);
      end;
      p29([v188,v189]);
      if Bool(ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth or ArcBinary('#',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.loop')).V.Truth).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#69#78#68#32#76#79#79#80#32#101#120#112#101#99#116#101#100)]);
      end
      else begin
        H.Call('adaLex.next',[]);
        H.Call('adaLex.next',[]);
      end;
      p28([]);
    end;
    function p191(const A: array of ICell): ICell; { case_select }
    var
      v192: ICell;
      v193: ICell;
      v194: ICell;
      v195: ICell;
      v196: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v192:=A[0].V.Clone;
      v193:=A[1];
      v194:=A[2].V.Clone;
      v195:=H.NewValue('adaTable.item');
      v196:=H.NewValue('adaTable.item');
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.when')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#87#72#69#78#32#101#120#112#101#99#116#101#100)]);
      end
      else begin
        H.Call('adaLex.next',[]);
      end;
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v192,v193]);
      v195.V.Put(v193);
      v196.V.Put(Scalar('ADDRESS'));
      StoreValue(v192.V.Deref.V.Field('op_dw').V.Item(v194.V.N),v195);
      StoreValue(v195.V.Deref.V.Field('op_dw_no'),Num(1));
      StoreValue(v195.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),p33([v192,v193,Scalar('ADDRESS')]));
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.arrow')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#34#61#62#34#32#101#120#112#101#99#116#101#100)]);
      end
      else begin
        H.Call('adaLex.next',[]);
      end;
      p29([v195,v196]);
    end;
    function p197(const A: array of ICell): ICell; { case_statement }
    var
      v198: ICell;
      v199: ICell;
      v200: ICell;
      v201: ICell;
      v202: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v198:=A[0].V.Clone;
      v199:=A[1].V.Clone;
      v200:=Scalar('INTEGER');
      v201:=H.NewValue('adaTable.item');
      v202:=H.NewValue('adaTable.item');
      Builtin('ASSERT',[ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.case'))]);
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v198,v199]);
      v201.V.Put(v199);
      v202.V.Put(Scalar('ADDRESS'));
      H.Call('adaLex.next',[]);
      StoreValue(v201.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),p31([v201,v202]));
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.is')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#73#83#32#101#120#112#101#99#116#101#100)]);
      end
      else begin
        H.Call('adaLex.next',[]);
      end;
      v200.V.Put(Num(1));
      repeat
        ExCheckpoint;
        p191([v201,v202,v200]);
        Builtin('INC',[v200]);
      until ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth;
      StoreValue(v201.V.Deref.V.Field('op_dw_no'),v200);
      if ArcBinary('#',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.case')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#69#78#68#32#67#65#83#69#32#101#120#112#101#99#116#101#100)]);
      end
      else begin
        H.Call('adaLex.next',[]);
        H.Call('adaLex.next',[]);
      end;
      p28([]);
    end;
    function p203(const A: array of ICell): ICell; { block_operator }
    var
      v204: ICell;
      v205: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v204:=A[0].V.Clone;
      v205:=A[1];
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.if')).V.Truth then begin
        p177([v204,v205]);
      end
      else
      if Bool(Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.while')).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.for')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.loop')).V.Truth).V.Truth then begin
        p185([v204,v205]);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.case')).V.Truth then begin
        p197([v204,v205]);
      end
      else begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#206#197#32#210#197#193#204#201#218#207#215#193#206#207)]);
        p28([]);
      end;
    end;
    function p206(const A: array of ICell): ICell; { proc_or_pack? }
    var
      v207: ICell;
      v208: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v207:=A[0].V.Clone;
      v208:=H.NewValue('adaTable.item');
      v208.V.Put(v207);
      while True do begin
        ExCheckpoint;
        Builtin('ASSERT',[ArcBinary('#',v208,Scalar('ADDRESS'))]);
        if Bool(ArcBinary('=',v208.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_func')).V.Truth or ArcBinary('=',v208.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_pack')).V.Truth).V.Truth then begin
          Exit(v208.V.Clone);
        end;
        v208.V.Put(v208.V.Deref.V.Field('host'));
      end;
    end;
    function p209(const A: array of ICell): ICell; { param_assign }
    var
      v210: ICell;
      v211: ICell;
      v212: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v210:=A[0].V.Clone;
      v211:=A[1].V.Clone;
      v212:=A[2];
      StoreValue(v210.V.Deref.V.Field('op_dw').V.Item(v210.V.Deref.V.Field('op_dw_no').V.N),p31([v211,v212]));
      Builtin('INC',[v210.V.Deref.V.Field('op_dw_no')]);
    end;
    function p213(const A: array of ICell): ICell; { fact_param_partition }
    var
      v214: ICell;
      v215: ICell;
      v216: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v214:=A[0].V.Clone;
      v215:=A[1].V.Clone;
      v216:=A[2];
      Builtin('ASSERT',[ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.left_parenthesis'))]);
      H.Call('adaLex.next',[]);
      while True do begin
        ExCheckpoint;
        p209([v214,v215,v216]);
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.comma')).V.Truth then begin
          Break;
        end;
        H.Call('adaLex.next',[]);
      end;
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.right_parenthesis')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#34#41#34)]);
      end
      else begin
        H.Call('adaLex.next',[]);
      end;
    end;
    function p217(const A: array of ICell): ICell; { object_name }
    var
      v218: ICell;
      v219: ICell;
      v222: ICell;
      v227: ICell;
      v228: ICell;
      v229: ICell;
      v230: ICell;
      function p220(const A: array of ICell): ICell; { oper_sign }
      var
        tmp221: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.string')).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        tmp221 := H.Lookup('adaLex.val').V.Field('str').V.Item(Num(0).V.N).V.Clone;
        if Matches(tmp221,TextValue(#65),nil) then begin
          Exit(Bool(ArcBinary('=',H.Lookup('adaLex.val').V.Field('str'),TextValue(#65#78#68)).V.Truth or ArcBinary('=',H.Lookup('adaLex.val').V.Field('str'),TextValue(#65#66#83)).V.Truth).V.Clone);
        end else
        if Matches(tmp221,TextValue(#79),nil) then begin
          Exit(ArcBinary('=',H.Lookup('adaLex.val').V.Field('str'),TextValue(#79#82)).V.Clone);
        end else
        if Matches(tmp221,TextValue(#88),nil) then begin
          Exit(ArcBinary('=',H.Lookup('adaLex.val').V.Field('str'),TextValue(#88#79#82)).V.Clone);
        end else
        if Matches(tmp221,TextValue(#47),nil) then begin
          Exit(Bool(ArcBinary('=',H.Lookup('adaLex.val').V.Field('str'),TextValue(#47#61)).V.Truth or ArcBinary('=',H.Lookup('adaLex.val').V.Field('str').V.Item(Num(1).V.N),Character(0)).V.Truth).V.Clone);
        end else
        if Matches(tmp221,TextValue(#60),nil) then begin
          Exit(Bool(ArcBinary('=',H.Lookup('adaLex.val').V.Field('str').V.Item(Num(1).V.N),Character(0)).V.Truth or ArcBinary('=',H.Lookup('adaLex.val').V.Field('str'),TextValue(#60#61)).V.Truth).V.Clone);
        end else
        if Matches(tmp221,TextValue(#62),nil) then begin
          Exit(Bool(ArcBinary('=',H.Lookup('adaLex.val').V.Field('str').V.Item(Num(1).V.N),Character(0)).V.Truth or ArcBinary('=',H.Lookup('adaLex.val').V.Field('str'),TextValue(#62#61)).V.Truth).V.Clone);
        end else
        if Matches(tmp221,TextValue(#43),nil) or Matches(tmp221,TextValue(#45),nil) or Matches(tmp221,TextValue(#38),nil) or Matches(tmp221,TextValue(#61),nil) then begin
          Exit(ArcBinary('=',H.Lookup('adaLex.val').V.Field('str').V.Item(Num(1).V.N),Character(0)).V.Clone);
        end else
        if Matches(tmp221,TextValue(#42),nil) then begin
          Exit(Bool(ArcBinary('=',H.Lookup('adaLex.val').V.Field('str').V.Item(Num(1).V.N),Character(0)).V.Truth or ArcBinary('=',H.Lookup('adaLex.val').V.Field('str'),TextValue(#42#42)).V.Truth).V.Clone);
        end else
        if Matches(tmp221,TextValue(#77),nil) then begin
          Exit(ArcBinary('=',H.Lookup('adaLex.val').V.Field('str'),TextValue(#77#79#68)).V.Clone);
        end else
        if Matches(tmp221,TextValue(#82),nil) then begin
          Exit(ArcBinary('=',H.Lookup('adaLex.val').V.Field('str'),TextValue(#82#69#77)).V.Clone);
        end else
        if Matches(tmp221,TextValue(#78),nil) then begin
          Exit(ArcBinary('=',H.Lookup('adaLex.val').V.Field('str'),TextValue(#78#79#84)).V.Clone);
        end else
        begin
          Exit(Bool(False).V.Clone);
        end;
      end;
      function p223(const A: array of ICell): ICell; { array? }
      var
        v224: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v224:=A[0].V.Clone;
        if ArcBinary('=',v224.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_var')).V.Truth then begin
          v224.V.Put(v224.V.Deref.V.Field('va_type'));
        end
        else
        if ArcBinary('=',v224.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_prm')).V.Truth then begin
          v224.V.Put(v224.V.Deref.V.Field('pr_type'));
        end;
        if Bool(ArcBinary('=',v224,Scalar('ADDRESS')).V.Truth or ArcBinary('#',v224.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_subtype')).V.Truth).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        v224.V.Put(v224.V.Deref.V.Field('su_type'));
        if Bool(ArcBinary('=',v224,Scalar('ADDRESS')).V.Truth or ArcBinary('#',v224.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_type')).V.Truth).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        v224.V.Put(v224.V.Deref.V.Field('ty_type'));
        if ArcBinary('=',v224,Scalar('ADDRESS')).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        if ArcBinary('=',v224.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_array')).V.Truth then begin
          v222.V.Put(v224.V.Deref.V.Field('ar_elemtp'));
          Exit(Bool(True).V.Clone);
        end;
        if ArcBinary('=',v224.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_access')).V.Truth then begin
          Exit(p223([v224.V.Deref.V.Field('ac_type')]).V.Clone);
        end;
        Exit(Bool(False).V.Clone);
      end;
      function p225(const A: array of ICell): ICell; { var? }
      var
        v226: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v226:=A[0].V.Clone;
        Exit(Bool(ArcBinary('=',v226.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_var')).V.Truth or ArcBinary('=',v226.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_prm')).V.Truth).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v218:=A[0].V.Clone;
      v219:=A[1];
      v222:=H.NewValue('adaTable.item');
      v227:=H.NewValue('adaTable.item');
      v228:=Scalar('BOOLEAN');
      v229:=Scalar('BOOLEAN');
      v230:=H.NewValue('adaTable.name');
      v228.V.Put(Bool(False));
      if Bool(Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.char')).V.Truth).V.Truth or Bool(Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.string')).V.Truth and ArcBinary('=',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.left_parenthesis')).V.Truth).V.Truth and p220([]).V.Truth).V.Truth).V.Truth then begin
        v227.V.Put(H.Call('adaTable.find_extended',[v218,v230]));
        if Bool(ArcBinary('=',v230,Scalar('ADDRESS')).V.Truth or ArcBinary('=',v227,Scalar('ADDRESS')).V.Truth).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#206#197#32#207#208#201#211#193#206#206#217#202#32#201#196#197#206#212#201#198#201#203#193#212#207#210)]);
          H.Call('adaLex.next',[]);
          Exit(v227.V.Clone);
        end;
        H.Call('adaLex.next',[]);
        v228.V.Put(Bool(ArcBinary('=',v227.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_func')).V.Truth and ArcBinary('#',v227.V.Deref.V.Field('fu_type'),Scalar('ADDRESS')).V.Truth));
        v229.V.Put(Bool(p225([v227]).V.Truth and p223([v227]).V.Truth));
      end
      else begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#211#209#32#201#196#197#206#212#201#198#201#203#193#212#207#210)]);
        Exit(Scalar('ADDRESS').V.Clone);
      end;
      if v228.V.Truth then begin
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v218,v219]);
        StoreValue(v219.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),v227);
        v227.V.Put(v219);
        StoreValue(v227.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.procedure'));
        StoreValue(v227.V.Deref.V.Field('op_dw_no'),Num(1));
      end;
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.left_parenthesis')).V.Truth then begin
          if v228.V.Truth then begin
            v228.V.Put(Bool(False));
            p213([v227,v218,v219]);
          end
          else
          if v229.V.Truth then begin
            v229.V.Put(p223([v222]));
            H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v218,v219]);
            StoreValue(v219.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),v227);
            v227.V.Put(v219);
            StoreValue(v227.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.array'));
            StoreValue(v227.V.Deref.V.Field('op_dw_no'),Num(1));
            H.Call('adaLex.next',[]);
            while True do begin
              ExCheckpoint;
              StoreValue(v227.V.Deref.V.Field('op_dw').V.Item(v227.V.Deref.V.Field('op_dw_no').V.N),p31([v218,v219]));
              Builtin('INC',[v227.V.Deref.V.Field('op_dw_no')]);
              if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.comma')).V.Truth then begin
                Break;
              end;
              H.Call('adaLex.next',[]);
            end;
            if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.right_parenthesis')).V.Truth then begin
              H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#41)]);
            end
            else begin
              H.Call('adaLex.next',[]);
            end;
          end
          else begin
            Exit(v227.V.Clone);
          end;
        end
        else
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.point')).V.Truth then begin
          H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v218,v219]);
          StoreValue(v219.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),v227);
          v227.V.Put(v219);
          StoreValue(v227.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.sy'));
          StoreValue(v227.V.Deref.V.Field('op_dw_no'),Num(2));
          StoreValue(v227.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),Scalar('ADDRESS'));
          H.Call('adaLex.next',[]);
          if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.all')).V.Truth then begin
            H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v218,v219]);
            StoreValue(v227.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),v219);
            StoreValue(v219.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.sy'));
            StoreValue(v219.V.Deref.V.Field('op_dw_no'),Num(1));
            H.Call('adaLex.next',[]);
          end
          else begin
            if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth then begin
              H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#211#209#32#201#196#197#206#212#201#198#201#203#193#212#207#210#32#208#207#204#209#32#218#193#208#201#211#201)]);
              Exit(v227.V.Clone);
            end;
            v230.V.Put(H.Call('adaTable.find',[]));
            if ArcBinary('=',v230,Scalar('ADDRESS')).V.Truth then begin
              H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#206#197#32#207#208#201#211#193#206#206#217#202#32#201#196#197#206#212#201#198#201#203#193#212#207#210)]);
              H.Call('adaLex.next',[]);
              Exit(v227.V.Clone);
            end;
            StoreValue(v227.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),v230.V.Deref.V.Field('obj'));
            H.Call('adaLex.next',[]);
          end;
        end
        else
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.apostrophe')).V.Truth then begin
          Builtin('HALT',[Num(1)]);
        end
        else begin
          Break;
        end;
      end;
      Exit(v227.V.Clone);
    end;
    function p231(const A: array of ICell): ICell; { string_literal }
    var
      v232: ICell;
      v233: ICell;
      v234: ICell;
      v235: ICell;
      v236: ICell;
      v237: ICell;
      v238: ICell;
      tmp239: Integer;
      tmp240: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v232:=A[0].V.Clone;
      v233:=A[1];
      v234:=H.NewValue('adaTable.name');
      v235:=H.NewValue('adaTable.item');
      v236:=H.NewValue('adaTable.item');
      v237:=Scalar('INTEGER');
      v238:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v232,v233]);
      v235.V.Put(v233);
      StoreValue(v235.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.left_parenthesis'));
      StoreValue(v235.V.Deref.V.Field('op_dw_no'),ArcBinary('+',H.Lookup('adaLex.val').V.Field('len'),Num(1)));
      v238.V.Put(TextValue(#39#32#39));
      v237.V.Put(Num(0));
      tmp239 := ArcBinary('-',H.Lookup('adaLex.val').V.Field('len'),Num(1)).V.N;
      tmp240 := Num(1).V.N;
      while InLoop(v237,tmp239,tmp240) do begin
        ExCheckpoint;
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v232,v233]);
        v236.V.Put(v233);
        StoreValue(v236.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.procedure'));
        StoreValue(v236.V.Deref.V.Field('op_dw_no'),Num(1));
        StoreValue(v235.V.Deref.V.Field('op_dw').V.Item(ArcBinary('+',v237,Num(1)).V.N),v236);
        v238.V.Item(Num(1).V.N).V.Put(H.Lookup('adaLex.val').V.Field('str').V.Item(v237.V.N));
        v234.V.Put(H.Call('adaTable.find_nm',[v238]));
        if ArcBinary('=',v234,Scalar('ADDRESS')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#206#197#32#207#208#201#211#193#206#32#37#115),v238]);
        end
        else begin
          StoreValue(v236.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),H.Call('adaTable.find_vis',[v234,v232]));
          if ArcBinary('=',v236.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),Scalar('ADDRESS')).V.Truth then begin
            H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#206#197#32#215#201#196#197#206#32#37#115),v238]);
          end;
        end;
        Advance(v237,tmp240);
      end;
      StoreValue(v235.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),Scalar('ADDRESS'));
      H.Call('adaLex.next',[]);
      Exit(v235.V.Clone);
    end;
    function p241(const A: array of ICell): ICell; { primary }
    var
      v242: ICell;
      v243: ICell;
      v244: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v242:=A[0].V.Clone;
      v243:=A[1];
      v244:=H.NewValue('adaTable.item');
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.int_number')).V.Truth then begin
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v242,v243]);
        v244.V.Put(v243);
        StoreValue(v244.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.sy'));
        StoreValue(v244.V.Deref.V.Field('op_dw_no'),Num(0));
        StoreValue(v244.V.Deref.V.Field('op_val0'),H.Lookup('adaLex.val').V.Field('int'));
        H.Call('adaLex.next',[]);
        Exit(v244.V.Clone);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.null')).V.Truth then begin
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v242,v243]);
        v244.V.Put(v243);
        StoreValue(v244.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.sy'));
        StoreValue(v244.V.Deref.V.Field('op_dw_no'),Num(0));
        H.Call('adaLex.next',[]);
        Exit(v244.V.Clone);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.string')).V.Truth then begin
        Exit(p231([v242,v243]).V.Clone);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.left_parenthesis')).V.Truth then begin
        H.Call('adaLex.next',[]);
        v244.V.Put(p31([v242,v243]));
        if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.right_parenthesis')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#34#41#34)]);
        end
        else begin
          H.Call('adaLex.next',[]);
        end;
        Exit(v244.V.Clone);
      end
      else begin
        Exit(p217([v242,v243]).V.Clone);
      end;
    end;
    function p245(const A: array of ICell): ICell; { factor }
    var
      v246: ICell;
      v247: ICell;
      v248: ICell;
      v249: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v246:=A[0].V.Clone;
      v247:=A[1];
      v248:=H.NewValue('adaTable.item');
      v249:=H.NewValue('adaTable.item');
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.abs')).V.Truth then begin
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v246,v247]);
        v248.V.Put(v247);
        StoreValue(v248.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.procedure'));
        StoreValue(v248.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),H.Call('adaTable.find_vis',[H.Call('adaTable.find_nm',[TextValue(#97#98#115)]),v246]));
        if ArcBinary('=',v248.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),Scalar('ADDRESS')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#208#197#210#193#195#201#209#32#206#197#32#207#208#201#211#193#206#193)]);
        end;
        StoreValue(v248.V.Deref.V.Field('op_dw_no'),Num(2));
        H.Call('adaLex.next',[]);
        StoreValue(v248.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),p241([v246,v247]));
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.not')).V.Truth then begin
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v246,v247]);
        v248.V.Put(v247);
        StoreValue(v248.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.procedure'));
        StoreValue(v248.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),H.Call('adaTable.find_vis',[H.Call('adaTable.find_nm',[TextValue(#110#111#116)]),v246]));
        if ArcBinary('=',v248.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),Scalar('ADDRESS')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#208#197#210#193#195#201#209#32#206#197#32#207#208#201#211#193#206#193)]);
        end;
        StoreValue(v248.V.Deref.V.Field('op_dw_no'),Num(2));
        H.Call('adaLex.next',[]);
        StoreValue(v248.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),p241([v246,v247]));
      end
      else begin
        v248.V.Put(p241([v246,v247]));
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.double_star')).V.Truth then begin
          v249.V.Put(v248);
          H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v246,v247]);
          v248.V.Put(v247);
          StoreValue(v248.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.procedure'));
          StoreValue(v248.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),H.Call('adaTable.find_vis',[H.Call('adaTable.find_nm',[TextValue(#42#42)]),v246]));
          if ArcBinary('=',v248.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),Scalar('ADDRESS')).V.Truth then begin
            H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#208#197#210#193#195#201#209#32#206#197#32#207#208#201#211#193#206#193)]);
          end;
          StoreValue(v248.V.Deref.V.Field('op_dw_no'),Num(3));
          H.Call('adaLex.next',[]);
          StoreValue(v248.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),v249);
          StoreValue(v248.V.Deref.V.Field('op_dw').V.Item(Num(2).V.N),p241([v246,v247]));
        end;
      end;
      Exit(v248.V.Clone);
    end;
    function p250(const A: array of ICell): ICell; { term }
    var
      v251: ICell;
      v252: ICell;
      v253: ICell;
      function p254(const A: array of ICell): ICell; { right_part }
      var
        v255: ICell;
        v256: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v255:=A[0].V.Clone;
        v256:=H.NewValue('adaTable.item');
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v251,v252]);
        v256.V.Put(v252);
        StoreValue(v256.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.procedure'));
        StoreValue(v256.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),H.Call('adaTable.find_vis',[H.Call('adaTable.find_nm',[v255]),v251]));
        if ArcBinary('=',v256.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),Scalar('ADDRESS')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#208#197#210#193#195#201#209#32#34#37#115#34#32#206#197#32#207#208#201#211#193#206#193),v255]);
        end;
        H.Call('adaLex.next',[]);
        StoreValue(v256.V.Deref.V.Field('op_dw_no'),Num(3));
        StoreValue(v256.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),v253);
        StoreValue(v256.V.Deref.V.Field('op_dw').V.Item(Num(2).V.N),p245([v251,v252]));
        Exit(v256.V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v251:=A[0].V.Clone;
      v252:=A[1];
      v253:=H.NewValue('adaTable.item');
      v253.V.Put(p245([v251,v252]));
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.star')).V.Truth then begin
          v253.V.Put(p254([TextValue(#42#0)]));
        end
        else
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.slash')).V.Truth then begin
          v253.V.Put(p254([TextValue(#47#0)]));
        end
        else
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.mod')).V.Truth then begin
          v253.V.Put(p254([TextValue(#109#111#100)]));
        end
        else
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.rem')).V.Truth then begin
          v253.V.Put(p254([TextValue(#114#101#109)]));
        end
        else begin
          Exit(v253.V.Clone);
        end;
      end;
    end;
    function p257(const A: array of ICell): ICell; { simple_expression }
    var
      v258: ICell;
      v259: ICell;
      v260: ICell;
      function p261(const A: array of ICell): ICell; { right_part }
      var
        v262: ICell;
        v263: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v262:=A[0].V.Clone;
        v263:=H.NewValue('adaTable.item');
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v258,v259]);
        v263.V.Put(v259);
        StoreValue(v263.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.procedure'));
        H.Lookup('adaLex.val').V.Field('str').V.Item(Num(0).V.N).V.Put(v262);
        H.Lookup('adaLex.val').V.Field('str').V.Item(Num(1).V.N).V.Put(Character(0));
        H.Lookup('adaLex.val').V.Field('len').V.Put(Num(1));
        StoreValue(v263.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),H.Call('adaTable.find_vis',[H.Call('adaTable.find',[]),v258]));
        if ArcBinary('=',v263.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),Scalar('ADDRESS')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#208#197#210#193#195#201#209#32#206#197#32#207#208#201#211#193#206#193)]);
        end;
        H.Call('adaLex.next',[]);
        if ArcBinary('=',v260,Scalar('ADDRESS')).V.Truth then begin
          StoreValue(v263.V.Deref.V.Field('op_dw_no'),Num(2));
          StoreValue(v263.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),p250([v258,v259]));
        end
        else begin
          StoreValue(v263.V.Deref.V.Field('op_dw_no'),Num(3));
          StoreValue(v263.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),v260);
          StoreValue(v263.V.Deref.V.Field('op_dw').V.Item(Num(2).V.N),p250([v258,v259]));
        end;
        Exit(v263.V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v258:=A[0].V.Clone;
      v259:=A[1];
      v260:=H.NewValue('adaTable.item');
      v260.V.Put(Scalar('ADDRESS'));
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.plus')).V.Truth then begin
        v260.V.Put(p261([TextValue(#43)]));
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.minus')).V.Truth then begin
        v260.V.Put(p261([TextValue(#45)]));
      end
      else begin
        v260.V.Put(p250([v258,v259]));
      end;
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.plus')).V.Truth then begin
          v260.V.Put(p261([TextValue(#43)]));
        end
        else
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.minus')).V.Truth then begin
          v260.V.Put(p261([TextValue(#45)]));
        end
        else
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ampersand')).V.Truth then begin
          v260.V.Put(p261([TextValue(#38)]));
        end
        else begin
          Exit(v260.V.Clone);
        end;
      end;
    end;
    function p264(const A: array of ICell): ICell; { relation }
    var
      v265: ICell;
      v266: ICell;
      v267: ICell;
      v272: ICell;
      tmp273: ICell;
      function p268(const A: array of ICell): ICell; { right_part }
      var
        v269: ICell;
        v270: ICell;
        v271: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v269:=A[0].V.Clone;
        v270:=H.NewValue('adaTable.item');
        v271:=Scalar('INTEGER');
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v265,v266]);
        v270.V.Put(v266);
        StoreValue(v270.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.procedure'));
        v271.V.Put(Num(0));
        while ArcBinary('#',v269.V.Item(v271.V.N),Character(0)).V.Truth do begin
          ExCheckpoint;
          H.Lookup('adaLex.val').V.Field('str').V.Item(v271.V.N).V.Put(v269.V.Item(v271.V.N));
          Builtin('INC',[v271]);
        end;
        H.Lookup('adaLex.val').V.Field('str').V.Item(v271.V.N).V.Put(Character(0));
        H.Lookup('adaLex.val').V.Field('len').V.Put(v271);
        StoreValue(v270.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),H.Call('adaTable.find_vis',[H.Call('adaTable.find',[]),v265]));
        if ArcBinary('=',v270.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),Scalar('ADDRESS')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#208#197#210#193#195#201#209#32#206#197#32#207#208#201#211#193#206#193)]);
        end;
        StoreValue(v270.V.Deref.V.Field('op_dw_no'),Num(3));
        StoreValue(v270.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),v267);
        H.Call('adaLex.next',[]);
        StoreValue(v270.V.Deref.V.Field('op_dw').V.Item(Num(2).V.N),p257([v265,v266]));
        Exit(v270.V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v265:=A[0].V.Clone;
      v266:=A[1];
      v267:=H.NewValue('adaTable.item');
      v272:=H.NewValue('adaTable.item');
      v267.V.Put(p257([v265,v266]));
      tmp273 := H.Lookup('adaLex.sy').V.Clone;
      if Matches(tmp273,H.Lookup('adaLex.equal'),nil) then begin
        Exit(p268([TextValue(#61#0)]).V.Clone);
      end else
      if Matches(tmp273,H.Lookup('adaLex.inequality'),nil) then begin
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v265,v266]);
        v272.V.Put(v266);
        StoreValue(v272.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.procedure'));
        H.Lookup('adaLex.val').V.Field('str').V.Put(TextValue(#110#111#116));
        H.Lookup('adaLex.val').V.Field('len').V.Put(Num(3));
        StoreValue(v272.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),H.Call('adaTable.find_vis',[H.Call('adaTable.find',[]),v265]));
        if ArcBinary('=',v272.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),Scalar('ADDRESS')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#208#197#210#193#195#201#209#32#206#197#32#207#208#201#211#193#206#193)]);
        end;
        StoreValue(v272.V.Deref.V.Field('op_dw_no'),Num(2));
        StoreValue(v272.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),p268([TextValue(#61#0)]));
        Exit(v272.V.Clone);
      end else
      if Matches(tmp273,H.Lookup('adaLex.less'),nil) then begin
        Exit(p268([TextValue(#60#0)]).V.Clone);
      end else
      if Matches(tmp273,H.Lookup('adaLex.less_equal'),nil) then begin
        Exit(p268([TextValue(#60#61)]).V.Clone);
      end else
      if Matches(tmp273,H.Lookup('adaLex.greater'),nil) then begin
        Exit(p268([TextValue(#62#0)]).V.Clone);
      end else
      if Matches(tmp273,H.Lookup('adaLex.greater_equal'),nil) then begin
        Exit(p268([TextValue(#62#61)]).V.Clone);
      end else
      begin
        Exit(v267.V.Clone);
      end;
    end;
    function p31(const A: array of ICell): ICell; { expression }
    var
      v274: ICell;
      v275: ICell;
      v276: ICell;
      function p277(const A: array of ICell): ICell; { right_part }
      var
        v278: ICell;
        v279: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v278:=A[0].V.Clone;
        v279:=H.NewValue('adaTable.item');
        H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v274,v275]);
        v279.V.Put(v275);
        StoreValue(v279.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.procedure'));
        StoreValue(v279.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),H.Call('adaTable.find_vis',[H.Call('adaTable.find_nm',[v278]),v274]));
        if ArcBinary('=',v279.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),Scalar('ADDRESS')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#208#197#210#193#195#201#209#32#34#37#115#34#32#206#197#32#207#208#201#211#193#206#193),v278]);
        end;
        StoreValue(v279.V.Deref.V.Field('op_dw_no'),Num(3));
        StoreValue(v279.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),v276);
        H.Call('adaLex.next',[]);
        StoreValue(v279.V.Deref.V.Field('op_dw').V.Item(Num(2).V.N),p264([v274,v275]));
        Exit(v279.V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v274:=A[0].V.Clone;
      v275:=A[1];
      v276:=H.NewValue('adaTable.item');
      v276.V.Put(p264([v274,v275]));
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.and')).V.Truth then begin
        repeat
          ExCheckpoint;
          v276.V.Put(p277([TextValue(#97#110#100)]));
        until ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth;
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.or')).V.Truth then begin
        repeat
          ExCheckpoint;
          v276.V.Put(p277([TextValue(#111#114)]));
        until ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.or')).V.Truth;
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.xor')).V.Truth then begin
        repeat
          ExCheckpoint;
          v276.V.Put(p277([TextValue(#120#111#114)]));
        until ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.xor')).V.Truth;
      end;
      Exit(v276.V.Clone);
    end;
    function p280(const A: array of ICell): ICell; { call_or_assign }
    var
      v281: ICell;
      v282: ICell;
      v283: ICell;
      v284: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v281:=A[0].V.Clone;
      v282:=A[1];
      v283:=H.NewValue('adaTable.item');
      v284:=H.NewValue('adaTable.item');
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v281,v282]);
      v283.V.Put(v282);
      v284.V.Put(Scalar('ADDRESS'));
      StoreValue(v283.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),p217([v283,v284]));
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.assign')).V.Truth then begin
        StoreValue(v283.V.Deref.V.Field('op_dw_no'),Num(2));
        StoreValue(v283.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.sy'));
        StoreValue(v283.V.Deref.V.Field('lex_pos'),H.Lookup('adaLex.lex_pos'));
        H.Call('adaLex.next',[]);
        StoreValue(v283.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),p31([v283,v284]));
      end
      else begin
        StoreValue(v283.V.Deref.V.Field('op_dw_no'),Num(1));
        StoreValue(v283.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.procedure'));
        if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.left_parenthesis')).V.Truth then begin
          p213([v283,v283,v284]);
        end;
      end;
      p28([]);
    end;
    function p285(const A: array of ICell): ICell; { operator_return }
    var
      v286: ICell;
      v287: ICell;
      v288: ICell;
      v289: ICell;
      v290: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v286:=A[0].V.Clone;
      v287:=A[1];
      v288:=H.NewValue('adaTable.item');
      v289:=H.NewValue('adaTable.item');
      v290:=H.NewValue('adaTable.item');
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v286,v287]);
      v288.V.Put(v287);
      StoreValue(v288.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.sy'));
      StoreValue(v288.V.Deref.V.Field('op_dw_no'),Num(1));
      v289.V.Put(p206([v286]));
      StoreValue(v288.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),v289);
      H.Call('adaLex.next',[]);
      if ArcBinary('=',v289.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_pack')).V.Truth then begin
        H.Call('adaLex.error',[v287.V.Deref.V.Field('lex_pos'),TextValue(#205#207#214#206#207#32#201#211#208#207#204#216#218#207#215#193#212#216#32#212#207#204#216#203#207#32#215#206#213#212#210#201#32#208#210#207#195#197#196#213#210#217)]);
      end
      else
      if ArcBinary('#',v289.V.Deref.V.Field('fu_type'),Scalar('ADDRESS')).V.Truth then begin
        StoreValue(v288.V.Deref.V.Field('op_dw_no'),Num(2));
        v290.V.Put(Scalar('ADDRESS'));
        StoreValue(v288.V.Deref.V.Field('op_dw').V.Item(Num(1).V.N),p31([v288,v290]));
      end;
      p28([]);
    end;
    function p291(const A: array of ICell): ICell; { exit_statement }
    var
      v292: ICell;
      v293: ICell;
      v294: ICell;
      v295: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v292:=A[0].V.Clone;
      v293:=A[1];
      v294:=H.NewValue('adaTable.item');
      v295:=H.NewValue('adaTable.item');
      Builtin('ASSERT',[ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.exit'))]);
      H.Call('adaTable.new_item',[H.Lookup('adaTable.cl_operator'),v292,v293]);
      v294.V.Put(v293);
      StoreValue(v294.V.Deref.V.Field('op_dw_no'),Num(1));
      H.Call('adaLex.next',[]);
      v295.V.Put(v292);
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',v295,Scalar('ADDRESS')).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#205#207#214#206#207#32#201#211#208#207#204#216#218#207#215#193#212#216#32#212#207#204#216#203#207#32#215#206#213#212#210#201#32#195#201#203#204#193)]);
          Break;
        end
        else
        if Bool(ArcBinary('=',v295.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_operator')).V.Truth and Bool(Bool(ArcBinary('=',v295.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.loop')).V.Truth or ArcBinary('=',v295.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.for')).V.Truth).V.Truth or ArcBinary('=',v295.V.Deref.V.Field('op_lex'),H.Lookup('adaLex.while')).V.Truth).V.Truth).V.Truth then begin
          Break;
        end;
        v295.V.Put(v295.V.Deref.V.Field('host'));
      end;
      StoreValue(v294.V.Deref.V.Field('op_dw').V.Item(Num(0).V.N),v295);
      p28([]);
    end;
    function p296(const A: array of ICell): ICell; { simple_operator }
    var
      v297: ICell;
      v298: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v297:=A[0].V.Clone;
      v298:=A[1];
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.null')).V.Truth then begin
        H.Call('adaLex.next',[]);
        p28([]);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.return')).V.Truth then begin
        p285([v297,v298]);
      end
      else
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.exit')).V.Truth then begin
        p291([v297,v298]);
      end
      else begin
        p280([v297,v298]);
      end;
    end;
    function p299(const A: array of ICell): ICell; { operator }
    var
      v300: ICell;
      v301: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v300:=A[0].V.Clone;
      v301:=A[1];
      if Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.if')).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.case')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.accept')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.select')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.while')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.for')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.loop')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.declare')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.begin')).V.Truth).V.Truth or Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth and ArcBinary('=',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.colon')).V.Truth).V.Truth).V.Truth then begin
        p203([v300,v301]);
      end
      else begin
        p296([v300,v301]);
      end;
    end;
    function p29(const A: array of ICell): ICell; { operators_sequence }
    var
      v302: ICell;
      v303: ICell;
      v304: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v302:=A[0].V.Clone;
      v303:=A[1];
      v304:=Scalar('INTEGER');
      v304.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        if Bool(Bool(Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.else')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.elsif')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.when')).V.Truth).V.Truth then begin
          Break;
        end;
        p299([v302,v303]);
        Builtin('INC',[v304]);
      end;
      if ArcBinary('=',v304,Num(0)).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#196#207#204#214#197#206#32#194#217#212#216#32#200#207#212#209#32#194#217#32#207#196#201#206#32#207#208#197#210#193#212#207#210)]);
      end;
    end;
    function p305(const A:array of ICell):ICell; forward;
    function p306(const A: array of ICell): ICell; { additional_dcl_item }
    var
      v307: ICell;
      v308: ICell;
      v309: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v307:=A[0].V.Clone;
      v308:=A[1];
      v309:=Scalar('INTEGER');
      if Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.package')).V.Truth and ArcBinary('#',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.body')).V.Truth).V.Truth then begin
        p172([v307,v308]);
      end
      else
      if Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.package')).V.Truth and ArcBinary('=',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.body')).V.Truth).V.Truth then begin
        p305([v307,v308]);
      end
      else
      if Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.procedure')).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.function')).V.Truth).V.Truth then begin
        v309.V.Put(p66([v307,v308]));
      end
      else begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#203#193#203#207#197#45#206#201#194#213#196#216#32#207#208#201#211#193#206#201#197#37#46)]);
      end;
    end;
    function p30(const A: array of ICell): ICell; { declaration_partition }
    var
      v310: ICell;
      v311: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v310:=A[0].V.Clone;
      v311:=A[1];
      while True do begin
        ExCheckpoint;
        if Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.begin')).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth).V.Truth then begin
          Break;
        end;
        if ArcBinary('=',p163([v310,v311]),Num(1)).V.Truth then begin
          Break;
        end;
      end;
      while True do begin
        ExCheckpoint;
        if Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.begin')).V.Truth or ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth).V.Truth then begin
          Break;
        end;
        p306([v310,v311]);
      end;
    end;
    function p305(const A: array of ICell): ICell; { package_body }
    var
      v312: ICell;
      v313: ICell;
      v314: ICell;
      v315: ICell;
      v316: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v312:=A[0].V.Clone;
      v313:=A[1];
      v314:=H.NewValue('adaTable.item');
      v315:=H.NewValue('adaTable.item');
      v316:=H.NewValue('adaTable.item');
      Builtin('ASSERT',[Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.package')).V.Truth and ArcBinary('=',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.body')).V.Truth)]);
      H.Call('adaLex.next',[]);
      H.Call('adaLex.next',[]);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#201#205#209#32#208#193#203#197#212#193#37#46)]);
      end;
      v314.V.Put(H.Call('adaTable.find_vis',[H.Call('adaTable.find',[]),v312]));
      if ArcBinary('=',v314,Scalar('ADDRESS')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#208#193#203#197#212#32#206#197#32#207#208#201#211#193#206#37#46)]);
      end;
      if ArcBinary('#',v314.V.Deref.V.Field('md'),H.Lookup('adaTable.cl_pack')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#220#212#207#32#206#197#32#208#193#203#197#212#37#46)]);
      end;
      H.Call('adaLex.next',[]);
      v2.V.Put(v314);
      v315.V.Put(v314.V.Deref.V.Field('pa_list'));
      if ArcBinary('#',v315,Scalar('ADDRESS')).V.Truth then begin
        while ArcBinary('#',v315.V.Deref.V.Field('host_nxt'),Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          v315.V.Put(v315.V.Deref.V.Field('host_nxt'));
        end;
      end;
      v316.V.Put(v315);
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.is')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#73#83#37#46)]);
      end;
      H.Call('adaLex.next',[]);
      if Bool(ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.begin')).V.Truth and ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth).V.Truth then begin
        p30([v314,v315]);
      end;
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.begin')).V.Truth then begin
        H.Call('adaLex.next',[]);
        p29([v314,v315]);
      end;
      if ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.end')).V.Truth then begin
        H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#69#78#68#32#208#193#203#197#212#193#32#37#115#37#46),v314.V.Deref.V.Field('nm').V.Deref.V.Field('str')]);
      end;
      H.Call('adaLex.next',[]);
      if ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.ident')).V.Truth then begin
        if ArcBinary('#',v314.V.Deref.V.Field('nm'),H.Call('adaTable.find',[])).V.Truth then begin
          H.Call('adaLex.error',[H.Lookup('adaLex.lex_pos'),TextValue(#207#214#201#196#193#204#207#211#216#32#69#78#68#32#208#193#203#197#212#193#32#37#115#37#46),v314.V.Deref.V.Field('nm').V.Deref.V.Field('str')]);
        end;
        H.Call('adaLex.next',[]);
      end;
      p28([]);
      if Bool(ArcBinary('=',v314.V.Deref.V.Field('pa_priv'),Scalar('ADDRESS')).V.Truth and ArcBinary('#',v316,Scalar('ADDRESS')).V.Truth).V.Truth then begin
        StoreValue(v314.V.Deref.V.Field('pa_priv'),v316.V.Deref.V.Field('host_nxt'));
      end;
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=H.NewValue('adaTable.item');
    v317:=H.NewValue('adaTable.item');
    H.Call('adaLex.next',[]);
    H.Call('adaLex.next',[]);
    while ArcBinary('#',H.Lookup('adaLex.sy'),H.Lookup('adaLex.eot')).V.Truth do begin
      ExCheckpoint;
      if Bool(ArcBinary('=',H.Lookup('adaLex.sy'),H.Lookup('adaLex.package')).V.Truth and ArcBinary('=',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.body')).V.Truth).V.Truth then begin
        p305([Scalar('ADDRESS'),v317]);
        if ArcBinary('=',H.Call('adaLex.error_cnt',[]),Num(0)).V.Truth then begin
          H.Call('adaType.do_package',[v317]);
          H.Call('Terminal.print',[TextValue(#91#32#37#115#32#93#32#86#97#114#105#97#98#108#101#115#32#97#108#108#111#99#97#116#105#111#110#46#46#46#92#110),v317.V.Deref.V.Field('nm').V.Deref.V.Field('str')]);
          H.Call('adaMem.do_package',[v317,Bool(True)]);
        end;
        if ArcBinary('=',H.Call('adaLex.error_cnt',[]),Num(0)).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#91#32#37#115#32#93#32#67#111#100#101#32#103#101#110#101#114#97#116#105#111#110#46#46#46#92#110),v317.V.Deref.V.Field('nm').V.Deref.V.Field('str')]);
          H.Call('adaGen.do_package',[v317]);
          if H.Call('Args.Flag?',[TextValue(#116)]).V.Truth then begin
            H.Call('adaDebug.print_item',[v317]);
          end;
        end;
      end
      else begin
        p172([Scalar('ADDRESS'),v317]);
        if ArcBinary('=',H.Call('adaLex.error_cnt',[]),Num(0)).V.Truth then begin
          H.Call('adaType.do_package',[v317]);
          H.Call('Terminal.print',[TextValue(#91#32#37#115#32#93#32#86#97#114#105#97#98#108#101#115#32#97#108#108#111#99#97#116#105#111#110#46#46#46#92#110),v317.V.Deref.V.Field('nm').V.Deref.V.Field('str')]);
          H.Call('adaMem.do_package',[v317,Bool(False)]);
        end;
      end;
    end;
    H.Call('adaLex.put_errors',[]);
    if Entry='calculate' then Exit(p3(Args));
    if Entry='size?' then Exit(p11(Args));
    if Entry='packed_subtype_size' then Exit(p16(Args));
    if Entry='subtype_size' then Exit(p25(Args));
    if Entry='check_semicolon' then Exit(p28(Args));
    if Entry='operators_sequence' then Exit(p29(Args));
    if Entry='declaration_partition' then Exit(p30(Args));
    if Entry='expression' then Exit(p31(Args));
    if Entry='subtype_indication' then Exit(p32(Args));
    if Entry='constant_expression' then Exit(p33(Args));
    if Entry='type_mark' then Exit(p39(Args));
    if Entry='idents_list' then Exit(p44(Args));
    if Entry='spec_parm' then Exit(p49(Args));
    if Entry='formal_parms' then Exit(p58(Args));
    if Entry='spec_procedure' then Exit(p62(Args));
    if Entry='def_procedure' then Exit(p66(Args));
    if Entry='integer_type_definition' then Exit(p72(Args));
    if Entry='enumeration_type_definition' then Exit(p81(Args));
    if Entry='derived_type_definition' then Exit(p87(Args));
    if Entry='discrete_type?' then Exit(p92(Args));
    if Entry='type_range' then Exit(p94(Args));
    if Entry='type_discrete_range' then Exit(p102(Args));
    if Entry='array_type_definition' then Exit(p108(Args));
    if Entry='record_type_definition' then Exit(p115(Args));
    if Entry='access_type_definition' then Exit(p123(Args));
    if Entry='type_definition' then Exit(p127(Args));
    if Entry='subtype_declaration' then Exit(p142(Args));
    if Entry='def_type' then Exit(p147(Args));
    if Entry='def_object_or_number' then Exit(p154(Args));
    if Entry='main_dcl_item' then Exit(p163(Args));
    if Entry='make_uni_types' then Exit(p166(Args));
    if Entry='package' then Exit(p172(Args));
    if Entry='if_statement' then Exit(p177(Args));
    if Entry='loop_statement' then Exit(p185(Args));
    if Entry='case_select' then Exit(p191(Args));
    if Entry='case_statement' then Exit(p197(Args));
    if Entry='block_operator' then Exit(p203(Args));
    if Entry='proc_or_pack?' then Exit(p206(Args));
    if Entry='param_assign' then Exit(p209(Args));
    if Entry='fact_param_partition' then Exit(p213(Args));
    if Entry='object_name' then Exit(p217(Args));
    if Entry='string_literal' then Exit(p231(Args));
    if Entry='primary' then Exit(p241(Args));
    if Entry='factor' then Exit(p245(Args));
    if Entry='term' then Exit(p250(Args));
    if Entry='simple_expression' then Exit(p257(Args));
    if Entry='relation' then Exit(p264(Args));
    if Entry='call_or_assign' then Exit(p280(Args));
    if Entry='operator_return' then Exit(p285(Args));
    if Entry='exit_statement' then Exit(p291(Args));
    if Entry='simple_operator' then Exit(p296(Args));
    if Entry='operator' then Exit(p299(Args));
    if Entry='package_body' then Exit(p305(Args));
    if Entry='additional_dcl_item' then Exit(p306(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Args.Flag?']);
  H.Require(['Terminal.print']);
  H.Require(['adaDebug.print_item']);
  H.Require(['adaGen.do_package']);
  H.Require(['adaLex.abs']);
  H.Require(['adaLex.accept']);
  H.Require(['adaLex.access']);
  H.Require(['adaLex.all']);
  H.Require(['adaLex.ampersand']);
  H.Require(['adaLex.and']);
  H.Require(['adaLex.apostrophe']);
  H.Require(['adaLex.array']);
  H.Require(['adaLex.arrow']);
  H.Require(['adaLex.assign']);
  H.Require(['adaLex.begin']);
  H.Require(['adaLex.body']);
  H.Require(['adaLex.box']);
  H.Require(['adaLex.case']);
  H.Require(['adaLex.char']);
  H.Require(['adaLex.colon']);
  H.Require(['adaLex.comma']);
  H.Require(['adaLex.constant']);
  H.Require(['adaLex.declare']);
  H.Require(['adaLex.double_dot']);
  H.Require(['adaLex.double_star']);
  H.Require(['adaLex.else']);
  H.Require(['adaLex.elsif']);
  H.Require(['adaLex.end']);
  H.Require(['adaLex.eot']);
  H.Require(['adaLex.equal']);
  H.Require(['adaLex.error']);
  H.Require(['adaLex.error_cnt']);
  H.Require(['adaLex.exit']);
  H.Require(['adaLex.for']);
  H.Require(['adaLex.function']);
  H.Require(['adaLex.greater']);
  H.Require(['adaLex.greater_equal']);
  H.Require(['adaLex.ident']);
  H.Require(['adaLex.if']);
  H.Require(['adaLex.in']);
  H.Require(['adaLex.inequality']);
  H.Require(['adaLex.int_number']);
  H.Require(['adaLex.is']);
  H.Require(['adaLex.left_parenthesis']);
  H.Require(['adaLex.less']);
  H.Require(['adaLex.less_equal']);
  H.Require(['adaLex.lex_elem']);
  H.Require(['adaLex.lex_pos']);
  H.Require(['adaLex.loop']);
  H.Require(['adaLex.minus']);
  H.Require(['adaLex.mod']);
  H.Require(['adaLex.new']);
  H.Require(['adaLex.next']);
  H.Require(['adaLex.next_sy']);
  H.Require(['adaLex.not']);
  H.Require(['adaLex.null']);
  H.Require(['adaLex.of']);
  H.Require(['adaLex.or']);
  H.Require(['adaLex.out']);
  H.Require(['adaLex.package']);
  H.Require(['adaLex.plus']);
  H.Require(['adaLex.point']);
  H.Require(['adaLex.procedure']);
  H.Require(['adaLex.put_errors']);
  H.Require(['adaLex.range']);
  H.Require(['adaLex.record']);
  H.Require(['adaLex.rem']);
  H.Require(['adaLex.return']);
  H.Require(['adaLex.right_parenthesis']);
  H.Require(['adaLex.select']);
  H.Require(['adaLex.semicolon']);
  H.Require(['adaLex.slash']);
  H.Require(['adaLex.star']);
  H.Require(['adaLex.string']);
  H.Require(['adaLex.subtype']);
  H.Require(['adaLex.sy']);
  H.Require(['adaLex.then']);
  H.Require(['adaLex.type']);
  H.Require(['adaLex.val']);
  H.Require(['adaLex.when']);
  H.Require(['adaLex.while']);
  H.Require(['adaLex.xor']);
  H.Require(['adaMem.do_package']);
  H.Require(['adaTable.cl_access']);
  H.Require(['adaTable.cl_array']);
  H.Require(['adaTable.cl_enumeration']);
  H.Require(['adaTable.cl_field']);
  H.Require(['adaTable.cl_float']);
  H.Require(['adaTable.cl_func']);
  H.Require(['adaTable.cl_integer']);
  H.Require(['adaTable.cl_operator']);
  H.Require(['adaTable.cl_pack']);
  H.Require(['adaTable.cl_prm']);
  H.Require(['adaTable.cl_record']);
  H.Require(['adaTable.cl_subtype']);
  H.Require(['adaTable.cl_type']);
  H.Require(['adaTable.cl_var']);
  H.Require(['adaTable.class']);
  H.Require(['adaTable.def_item']);
  H.Require(['adaTable.def_name']);
  H.Require(['adaTable.discrete_type']);
  H.Require(['adaTable.find']);
  H.Require(['adaTable.find_extended']);
  H.Require(['adaTable.find_nm']);
  H.Require(['adaTable.find_vis']);
  H.Require(['adaTable.item']);
  H.Require(['adaTable.name']);
  H.Require(['adaTable.new_item']);
  H.Require(['adaTable.new_name_item']);
  H.Require(['adaTable.tie_item']);
  H.Require(['adaType.do_expression']);
  H.Require(['adaType.do_package']);
  Result:=Main([]);
end;
end.
