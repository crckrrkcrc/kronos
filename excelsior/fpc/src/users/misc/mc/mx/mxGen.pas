unit mxGen;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { mxGen }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v8: ICell;
    v22: ICell;
    v23: ICell;
    v24: ICell;
    v95: ICell;
    v172: ICell;
    v173: ICell;
    v226: ICell;
    v227: ICell;
    v279: ICell;
    v280: ICell;
    v294: ICell;
    v295: ICell;
    v315: ICell;
    v316: ICell;
    v317: ICell;
    v318: ICell;
    v319: ICell;
    v320: ICell;
    v321: ICell;
    v366: ICell;
    v377: ICell;
    v433: ICell;
    v434: ICell;
    v478: ICell;
    v479: ICell;
    v517: ICell;
    v518: ICell;
    function p9(const A: array of ICell): ICell; { new_var }
    var
      v10: ICell;
      v11: ICell;
      v12: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v10:=A[0].V.Clone;
      v11:=A[1];
      v12:=Scalar('INTEGER');
      if ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
        H.Lookup('mxGen.local_no').V.Put(v1);
      end;
      if ArcBinary('>',ArcBinary('+',H.Lookup('mxGen.local_no'),v10),Num(255)).V.Truth then begin
        H.Call('mxScan.Fault',[Num(79),TextValue(#208#197#210#197#205#197#206#206#217#200)]);
        H.Lookup('mxGen.local_no').V.Put(v1);
      end;
      v11.V.Put(H.Lookup('mxGen.local_no'));
      Builtin('INC',[H.Lookup('mxGen.local_no'),v10]);
      v3.V.Put(H.Lookup('mxGen.local_no'));
    end;
    function p13(const A: array of ICell): ICell; { temp_var }
    var
      v14: ICell;
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v14:=A[0];
      v15:=Scalar('INTEGER');
      if Bool(ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth or ArcBinary('=',v3,H.Lookup('mxGen.local_no')).V.Truth).V.Truth then begin
        p9([Num(1),v14]);
      end
      else begin
        v14.V.Put(v3);
        Builtin('INC',[v3]);
      end;
    end;
    function p16(const A: array of ICell): ICell; { del_var }
    var
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v17:=A[0].V.Clone;
      if ArcBinary('=',v17,ArcBinary('-',v3,Num(1))).V.Truth then begin
        Builtin('DEC',[v3]);
      end;
    end;
    function p18(const A: array of ICell): ICell; { glo_alloc }
    var
      v19: ICell;
      v20: ICell;
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v19:=A[0].V.Clone;
      v20:=A[1].V.Clone;
      v21:=Scalar('ADDRESS');
      Builtin('INC',[v8]);
      H.Call('mxGen.STORAGE.NEW.coolSystem.NEW',[v21]);
      StoreValue(v21.V.Deref.V.Field('ofs'),v19);
      StoreValue(v21.V.Deref.V.Field('size'),v20);
      StoreValue(v21.V.Deref.V.Field('next'),v7);
      v7.V.Put(v21);
    end;
    function p25(const A: array of ICell): ICell; { loadconst }
    var
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v26:=A[0].V.Clone;
      if H.Call('mxObj.Simple?',[v26.V.Deref.V.Field('type')]).V.Truth then begin
        H.Call('mxCmd.li',[v26.V.Deref.V.Field('addr')]);
      end
      else begin
        H.Call('mxCmd.loadconst',[v26.V.Deref.V.Field('scope'),v26.V.Deref.V.Field('addr')]);
      end;
    end;
    function p27(const A: array of ICell): ICell; { gen_const }
    var
      v28: ICell;
      v29: ICell;
      v30: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v28:=A[0];
      v29:=A[1].V.Clone;
      v30:=A[2].V.Clone;
      H.Call('mxGen.STORAGE.NEW.coolSystem.NEW',[v28]);
      StoreValue(v28.V.Deref.V.Field('mode'),Num(2));
      StoreValue(v28.V.Deref.V.Field('tags'),Scalar('BITSET'));
      StoreValue(v28.V.Deref.V.Field('type'),v29);
      StoreValue(v28.V.Deref.V.Field('addr'),v30);
      StoreValue(v28.V.Deref.V.Field('scope'),Num(0));
      p25([v28]);
    end;
    function p31(const A: array of ICell): ICell; { gen_string }
    var
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v32:=A[0];
      v33:=A[1].V.Clone;
      v34:=A[2].V.Clone;
      v35:=A[3].V.Clone;
      v36:=Scalar('INTEGER');
      v36.V.Put(H.Call('mxCmd.app_str',[v34,v35]));
      p27([v32,v33,v36]);
    end;
    function p37(const A: array of ICell): ICell; { constexpr }
    var
      v38: ICell;
      v39: ICell;
      v40: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v38:=A[0].V.Clone;
      v39:=A[1];
      v40:=A[2];
      if ArcBinary('#',v38.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        if ArcBinary('#',v38.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
          H.Call('mxScan.err',[Num(25)]);
        end;
        v39.V.Put(Num(0));
        v40.V.Put(H.Lookup('mxObj.Any'));
      end
      else begin
        H.Call('mxCmd.pop_const',[]);
        v39.V.Put(v38.V.Deref.V.Field('addr'));
        v40.V.Put(v38.V.Deref.V.Field('type'));
      end;
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v38]);
    end;
    function p41(const A: array of ICell): ICell; { const_dcl }
    var
      v42: ICell;
      v43: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v42:=A[0].V.Clone;
      v43:=A[1].V.Clone;
      StoreValue(v43.V.Deref.V.Field('scope'),v42.V.Deref.V.Field('scope'));
      p37([v42,v43.V.Deref.V.Field('addr'),v43.V.Deref.V.Field('type')]);
    end;
    function p44(const A: array of ICell): ICell; { get_type }
    var
      v45: ICell;
      v46: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v45:=A[0].V.Clone;
      v46:=A[1];
      if ArcBinary('=',v45.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
        v46.V.Put(H.Lookup('mxObj.Any'));
      end
      else begin
        v46.V.Put(v45.V.Deref.V.Field('type'));
      end;
    end;
    function p47(const A: array of ICell): ICell; { type? }
    var
      v48: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v48:=A[0].V.Clone;
      Exit(ArcBinary('=',v48.V.Deref.V.Field('mode'),Num(1)).V.Clone);
    end;
    function p49(const A: array of ICell): ICell; { standard_proc }
    var
      v50: ICell;
      v51: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v50:=A[0].V.Clone;
      v51:=A[1];
      v51.V.Put(v50.V.Deref.V.Field('no'));
      Exit(ArcBinary('=',v50.V.Deref.V.Field('mode'),Num(4)).V.Clone);
    end;
    function p52(const A: array of ICell): ICell; { genObj }
    var
      v53: ICell;
      v54: ICell;
      tmp55: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v53:=A[0];
      v54:=A[1].V.Clone;
      H.Call('mxGen.STORAGE.NEW.coolSystem.NEW',[v53]);
      StoreValue(v53.V.Deref.V.Field('tags'),Scalar('BITSET'));
      StoreValue(v53.V.Deref.V.Field('type'),v54.V.Deref.V.Field('type'));
      StoreValue(v53.V.Deref.V.Field('addr'),v54.V.Deref.V.Field('addr'));
      StoreValue(v53.V.Deref.V.Field('scope'),v54.V.Deref.V.Field('scope'));
      tmp55 := v54.V.Deref.V.Field('mode').V.Clone;
      if Matches(tmp55,H.Lookup('mxObj.inv'),nil) then begin
        Builtin('ASSERT',[ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0))]);
      end else
      if Matches(tmp55,H.Lookup('mxObj.typ'),nil) then begin
        StoreValue(v53.V.Deref.V.Field('mode'),Num(1));
      end else
      if Matches(tmp55,H.Lookup('mxObj.cons'),nil) or Matches(tmp55,H.Lookup('mxObj.econs'),nil) then begin
        StoreValue(v53.V.Deref.V.Field('mode'),Num(2));
        p25([v53]);
      end else
      if Matches(tmp55,H.Lookup('mxObj.vari'),nil) then begin
        StoreValue(v53.V.Deref.V.Field('mode'),Num(5));
        StoreValue(v53.V.Deref.V.Field('tags'),v54.V.Deref.V.Field('tags'));
      end else
      if Matches(tmp55,H.Lookup('mxObj.proc'),nil) then begin
        StoreValue(v53.V.Deref.V.Field('mode'),Num(3));
        StoreValue(v53.V.Deref.V.Field('tags'),v54.V.Deref.V.Field('tags'));
      end else
      if Matches(tmp55,H.Lookup('mxObj.std_proc'),nil) then begin
        StoreValue(v53.V.Deref.V.Field('mode'),Num(4));
        StoreValue(v53.V.Deref.V.Field('no'),v54.V.Deref.V.Field('no'));
        StoreValue(v53.V.Deref.V.Field('tags'),v54.V.Deref.V.Field('tags'));
      end else
      if Matches(tmp55,H.Lookup('mxObj.field'),nil) then begin
        StoreValue(v53.V.Deref.V.Field('mode'),Num(6));
      end else
      if Matches(tmp55,H.Lookup('mxObj.modul'),nil) then begin
        StoreValue(v53.V.Deref.V.Field('mode'),Num(0));
        StoreValue(v53.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
        H.Call('mxScan.err',[Num(65)]);
      end else
      begin
        StoreValue(v53.V.Deref.V.Field('mode'),Num(0));
        StoreValue(v53.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
        Builtin('ASSERT',[Bool(False),Builtin('ORD',[v54.V.Deref.V.Field('mode')])]);
      end;
    end;
    function p56(const A: array of ICell): ICell; { load_var_val }
    var
      v57: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v57:=A[0].V.Clone;
      if ArcBinary('IN',v23,v57.V.Deref.V.Field('tags')).V.Truth then begin
        H.Call('mxCmd.loadadr',[v57.V.Deref.V.Field('scope'),v57.V.Deref.V.Field('addr')]);
      end
      else begin
        H.Call('mxCmd.loadword',[v57.V.Deref.V.Field('scope'),v57.V.Deref.V.Field('addr')]);
        if Bool(ArcBinary('IN',H.Lookup('mxObj.varpar'),v57.V.Deref.V.Field('tags')).V.Truth and H.Call('mxObj.Simple?',[v57.V.Deref.V.Field('type')]).V.Truth).V.Truth then begin
          H.Call('mxCmd.lsw',[Num(0)]);
        end;
      end;
      StoreValue(v57.V.Deref.V.Field('mode'),Num(7));
    end;
    function p58(const A: array of ICell): ICell; { var_adr }
    var
      v59: ICell;
      tmp60: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v59:=A[0].V.Clone;
      if ArcBinary('IN',H.Lookup('mxObj.RO'),v59.V.Deref.V.Field('tags')).V.Truth then begin
        H.Call('mxScan.err',[Num(29)]);
        StoreValue(v59.V.Deref.V.Field('mode'),Num(0));
        Exit;
      end;
      tmp60 := v59.V.Deref.V.Field('mode').V.Clone;
      if Matches(tmp60,Num(0),nil) then begin
        Exit;
      end else
      if Matches(tmp60,Num(5),nil) then begin
        if H.Call('mxObj.Simple?',[v59.V.Deref.V.Field('type')]).V.Truth then begin
          if ArcBinary('IN',H.Lookup('mxObj.varpar'),v59.V.Deref.V.Field('tags')).V.Truth then begin
            H.Call('mxCmd.loadword',[v59.V.Deref.V.Field('scope'),v59.V.Deref.V.Field('addr')]);
          end
          else begin
            H.Call('mxCmd.loadadr',[v59.V.Deref.V.Field('scope'),v59.V.Deref.V.Field('addr')]);
          end;
          StoreValue(v59.V.Deref.V.Field('mode'),Num(8));
        end
        else
        if ArcUnary('NOT',ArcBinary('IN',v23,v59.V.Deref.V.Field('tags'))).V.Truth then begin
          H.Call('mxCmd.loadword',[v59.V.Deref.V.Field('scope'),v59.V.Deref.V.Field('addr')]);
          StoreValue(v59.V.Deref.V.Field('mode'),Num(8));
        end
        else
        if ArcBinary('#',v59.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
          H.Call('mxCmd.loadadr',[v59.V.Deref.V.Field('scope'),v59.V.Deref.V.Field('addr')]);
          Builtin('EXCL',[v59.V.Deref.V.Field('tags'),v23]);
          StoreValue(v59.V.Deref.V.Field('mode'),Num(8));
        end;
      end else
      if Matches(tmp60,Num(9),nil) then begin
        if H.Call('mxObj.Char?',[v59.V.Deref.V.Field('type')]).V.Truth then begin
          H.Call('mxScan.err',[Num(29)]);
          StoreValue(v59.V.Deref.V.Field('mode'),Num(0));
          Exit;
        end;
        H.Call('mxCmd.lxa',[H.Call('mxObj.tsize',[v59.V.Deref.V.Field('type')])]);
        StoreValue(v59.V.Deref.V.Field('mode'),Num(8));
      end else
      if Matches(tmp60,Num(6),nil) then begin
        if ArcBinary('#',v59.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
          H.Call('mxCmd.cADD',[v59.V.Deref.V.Field('addr')]);
          StoreValue(v59.V.Deref.V.Field('mode'),Num(8));
        end;
      end else
      if Matches(tmp60,Num(8),nil) then begin
      end else
      begin
        H.Call('mxScan.err',[Num(29)]);
        StoreValue(v59.V.Deref.V.Field('mode'),Num(0));
      end;
    end;
    function p61(const A: array of ICell): ICell; { load_dynamic_pair }
    var
      v62: ICell;
      v63: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v62:=A[0].V.Clone;
      v63:=Scalar('INTEGER');
      if ArcBinary('IN',v23,v62.V.Deref.V.Field('tags')).V.Truth then begin
        Builtin('ASSERT',[ArcBinary('=',v62.V.Deref.V.Field('mode'),Num(5))]);
        H.Call('mxCmd.loadword',[v62.V.Deref.V.Field('scope'),v62.V.Deref.V.Field('addr')]);
        H.Call('mxCmd.loadword',[v62.V.Deref.V.Field('scope'),ArcBinary('+',v62.V.Deref.V.Field('addr'),Num(1))]);
        Builtin('EXCL',[v62.V.Deref.V.Field('tags'),v23]);
      end
      else begin
        v63.V.Put(Num(0));
        if ArcBinary('=',v62.V.Deref.V.Field('mode'),Num(5)).V.Truth then begin
          H.Call('mxCmd.loadword',[v62.V.Deref.V.Field('scope'),v62.V.Deref.V.Field('addr')]);
        end
        else
        if ArcBinary('=',v62.V.Deref.V.Field('mode'),Num(9)).V.Truth then begin
          H.Call('mxCmd.lxa',[v62.V.Deref.V.Field('type').V.Deref.V.Field('size')]);
        end
        else
        if ArcBinary('=',v62.V.Deref.V.Field('mode'),Num(6)).V.Truth then begin
          v63.V.Put(v62.V.Deref.V.Field('addr'));
        end
        else
        if ArcBinary('#',v62.V.Deref.V.Field('mode'),Num(8)).V.Truth then begin
          Builtin('ASSERT',[Bool(False)]);
        end;
        H.Call('mxCmd.copt',[]);
        H.Call('mxCmd.lsw',[v63]);
        H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
        H.Call('mxCmd.lsw',[ArcBinary('+',v63,Num(1))]);
      end;
      StoreValue(v62.V.Deref.V.Field('mode'),Num(10));
    end;
    function p64(const A: array of ICell): ICell; { load_dynamic_attr }
    var
      v65: ICell;
      v66: ICell;
      v67: ICell;
      tmp68: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v65:=A[0].V.Clone;
      v66:=A[1].V.Clone;
      v67:=Scalar('INTEGER');
      tmp68 := v65.V.Deref.V.Field('mode').V.Clone;
      if Matches(tmp68,Num(5),nil) then begin
        if ArcBinary('IN',v23,v65.V.Deref.V.Field('tags')).V.Truth then begin
          H.Call('mxCmd.loadword',[v65.V.Deref.V.Field('scope'),ArcBinary('+',v65.V.Deref.V.Field('addr'),v66)]);
          Builtin('EXCL',[v65.V.Deref.V.Field('tags'),v23]);
        end
        else begin
          p56([v65]);
          H.Call('mxCmd.lsw',[v66]);
        end;
      end else
      if Matches(tmp68,Num(9),nil) then begin
        H.Call('mxCmd.lxa',[v65.V.Deref.V.Field('type').V.Deref.V.Field('size')]);
        H.Call('mxCmd.lsw',[v66]);
      end else
      if Matches(tmp68,Num(6),nil) then begin
        H.Call('mxCmd.lsw',[ArcBinary('+',v65.V.Deref.V.Field('addr'),v66)]);
      end else
      if Matches(tmp68,Num(8),nil) then begin
        H.Call('mxCmd.lsw',[v66]);
      end else
      begin
        H.Call('mxScan.err',[Num(27)]);
        StoreValue(v65.V.Deref.V.Field('mode'),Num(0));
        Exit;
      end;
      StoreValue(v65.V.Deref.V.Field('mode'),Num(7));
      if ArcBinary('=',v66,Num(0)).V.Truth then begin
        StoreValue(v65.V.Deref.V.Field('type'),H.Lookup('mxObj.addrp'));
      end
      else begin
        StoreValue(v65.V.Deref.V.Field('type'),H.Lookup('mxObj.intp'));
      end;
    end;
    function p69(const A: array of ICell): ICell; { load_dynarr }
    var
      v70: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v70:=A[0].V.Clone;
      if ArcBinary('=',v70.V.Deref.V.Field('mode'),Num(5)).V.Truth then begin
        p56([v70]);
      end
      else
      if ArcBinary('=',v70.V.Deref.V.Field('mode'),Num(9)).V.Truth then begin
        H.Call('mxCmd.lxa',[v70.V.Deref.V.Field('type').V.Deref.V.Field('size')]);
      end
      else
      if ArcBinary('=',v70.V.Deref.V.Field('mode'),Num(6)).V.Truth then begin
        H.Call('mxCmd.cADD',[v70.V.Deref.V.Field('addr')]);
      end
      else
      if ArcBinary('=',v70.V.Deref.V.Field('mode'),Num(8)).V.Truth then begin
      end
      else
      if ArcBinary('#',v70.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
        H.Call('mxScan.err',[Num(27)]);
        StoreValue(v70.V.Deref.V.Field('mode'),Num(0));
      end;
    end;
    function p71(const A: array of ICell): ICell; { load_value }
    var
      v72: ICell;
      tmp73: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v72:=A[0].V.Clone;
      tmp73 := v72.V.Deref.V.Field('mode').V.Clone;
      if Matches(tmp73,Num(0),nil) then begin
        Exit;
      end else
      if Matches(tmp73,Num(7),nil) then begin
        Exit;
      end else
      if Matches(tmp73,Num(5),nil) then begin
        if ArcBinary('#',v72.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
          p56([v72]);
        end;
      end else
      if Matches(tmp73,Num(9),nil) then begin
        if H.Call('mxObj.Simple?',[v72.V.Deref.V.Field('type')]).V.Truth then begin
          if H.Call('mxObj.Char?',[v72.V.Deref.V.Field('type')]).V.Truth then begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.lxb')]);
          end
          else begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.lxw')]);
          end;
          H.Call('mxCmd.ePop',[]);
          StoreValue(v72.V.Deref.V.Field('mode'),Num(7));
        end
        else begin
          H.Call('mxCmd.lxa',[H.Call('mxObj.tsize',[v72.V.Deref.V.Field('type')])]);
          StoreValue(v72.V.Deref.V.Field('mode'),Num(8));
        end;
      end else
      if Matches(tmp73,Num(6),nil) then begin
        if H.Call('mxObj.Simple?',[v72.V.Deref.V.Field('type')]).V.Truth then begin
          if ArcBinary('<=',v72.V.Deref.V.Field('addr'),Num(255)).V.Truth then begin
            H.Call('mxCmd.lsw',[v72.V.Deref.V.Field('addr')]);
          end
          else begin
            H.Call('mxCmd.li',[v72.V.Deref.V.Field('addr')]);
            H.Call('mxCmd.c',[H.Lookup('defCodes.lxw')]);
            H.Call('mxCmd.ePop',[]);
          end;
          StoreValue(v72.V.Deref.V.Field('mode'),Num(7));
        end
        else
        if ArcBinary('#',v72.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
          H.Call('mxCmd.cADD',[v72.V.Deref.V.Field('addr')]);
          StoreValue(v72.V.Deref.V.Field('mode'),Num(8));
        end;
      end else
      if Matches(tmp73,Num(3),nil) then begin
        if Bool(ArcBinary('IN',H.Lookup('mxObj.code_proc'),v72.V.Deref.V.Field('tags')).V.Truth or ArcBinary('>',v72.V.Deref.V.Field('scope'),Num(0)).V.Truth).V.Truth then begin
          H.Call('mxScan.err',[Num(30)]);
          StoreValue(v72.V.Deref.V.Field('mode'),Num(0));
          Exit;
        end;
        H.Call('mxCmd.c',[H.Lookup('defCodes.lpc')]);
        H.Call('mxCmd.b',[ArcUnary('-',v72.V.Deref.V.Field('scope'))]);
        H.Call('mxCmd.b',[v72.V.Deref.V.Field('addr')]);
        H.Call('mxCmd.ePush',[]);
        StoreValue(v72.V.Deref.V.Field('mode'),Num(7));
      end else
      if Matches(tmp73,Num(8),nil) then begin
        if H.Call('mxObj.Simple?',[v72.V.Deref.V.Field('type')]).V.Truth then begin
          H.Call('mxCmd.lsw',[Num(0)]);
          StoreValue(v72.V.Deref.V.Field('mode'),Num(7));
        end;
      end else
      if Matches(tmp73,Num(2),nil) then begin
      end else
      begin
        H.Call('mxScan.err',[Num(30)]);
        StoreValue(v72.V.Deref.V.Field('mode'),Num(0));
      end;
    end;
    function p74(const A: array of ICell): ICell; { load_farr_high }
    var
      v75: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v75:=A[0].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',v75.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr'))]);
      H.Call('mxCmd.loadword',[v75.V.Deref.V.Field('scope'),ArcBinary('-',v75.V.Deref.V.Field('addr'),Num(1))]);
    end;
    function p76(const A: array of ICell): ICell; { eval_high }
    var
      v77: ICell;
      v78: ICell;
      v79: ICell;
      v80: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v77:=A[0].V.Clone;
      v78:=A[1].V.Clone;
      v79:=Scalar('INTEGER');
      v80:=Scalar('INTEGER');
      if ArcBinary('=',v77.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
        Exit;
      end;
      StoreValue(v77.V.Deref.V.Field('tags'),ArcBinary('-',v77.V.Deref.V.Field('tags'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.varpar'),nil),H.Lookup('mxObj.seqpar'),nil)));
      if ArcBinary('=',v77.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
        p74([v77]);
        StoreValue(v77.V.Deref.V.Field('type'),H.Lookup('mxObj.intp'));
        StoreValue(v77.V.Deref.V.Field('mode'),Num(7));
      end
      else
      if ArcBinary('=',v77.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
        p64([v77,Num(1)]);
      end
      else
      if ArcBinary('=',v77.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.arr')).V.Truth then begin
        H.Call('mxObj.LoHi',[v77.V.Deref.V.Field('type').V.Deref.V.Field('inx'),v79,v80]);
        if v78.V.Truth then begin
          Builtin('DEC',[v80,v79]);
        end;
        StoreValue(v77.V.Deref.V.Field('mode'),Num(2));
        StoreValue(v77.V.Deref.V.Field('scope'),Num(0));
        StoreValue(v77.V.Deref.V.Field('addr'),v80);
        StoreValue(v77.V.Deref.V.Field('type'),v77.V.Deref.V.Field('type').V.Deref.V.Field('inx'));
        H.Call('mxCmd.li',[v80]);
      end
      else begin
        H.Call('mxScan.err',[Num(28)]);
        StoreValue(v77.V.Deref.V.Field('mode'),Num(0));
      end;
    end;
    function p81(const A: array of ICell): ICell; { AllotVar }
    var
      v82: ICell;
      v83: ICell;
      v84: ICell;
      v85: ICell;
      v86: ICell;
      v87: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v82:=A[0].V.Clone;
      v83:=AddRange(AddRange(Scalar('BITSET'),ArcBinary('-',Builtin('ORD',[TextValue(#78)]),Builtin('ORD',[TextValue(#65)])),nil),ArcBinary('-',Builtin('ORD',[TextValue(#73)]),Builtin('ORD',[TextValue(#65)])),nil);
      v84:=AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.ptr'),nil),H.Lookup('mxObj.hidden'),nil);
      v85:=Scalar('INTEGER');
      v86:=Scalar('INTEGER');
      v87:=Scalar('INTEGER');
      if Bool(ArcBinary('IN',v82.V.Deref.V.Field('type').V.Deref.V.Field('mode'),v84).V.Truth and ArcBinary('#',ArcBinary('*',H.Lookup('mxScan.opts'),v83),Scalar('BITSET')).V.Truth).V.Truth then begin
        H.Call('mxCmd.li',[CastTo(Scalar('INTEGER'),Scalar('ADDRESS'))]);
        H.Call('mxCmd.storeword',[v82.V.Deref.V.Field('scope'),v82.V.Deref.V.Field('addr')]);
      end
      else
      if H.Call('mxObj.Simple?',[v82.V.Deref.V.Field('type')]).V.Truth then begin
        Exit;
      end
      else
      if Bool(ArcBinary('=',v82.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth and ArcBinary('#',ArcBinary('*',H.Lookup('mxScan.opts'),v83),Scalar('BITSET')).V.Truth).V.Truth then begin
        H.Call('mxCmd.li',[CastTo(Scalar('INTEGER'),Scalar('ADDRESS'))]);
        H.Call('mxCmd.storeword',[v82.V.Deref.V.Field('scope'),v82.V.Deref.V.Field('addr')]);
        H.Call('mxCmd.li',[ArcUnary('-',Num(1))]);
        H.Call('mxCmd.storeword',[v82.V.Deref.V.Field('scope'),ArcBinary('+',v82.V.Deref.V.Field('addr'),Num(1))]);
      end
      else
      if ArcBinary('IN',v23,v82.V.Deref.V.Field('tags')).V.Truth then begin
        Exit;
      end
      else begin
        v85.V.Put(H.Call('mxObj.tsize',[v82.V.Deref.V.Field('type')]));
        if ArcBinary('=',H.Lookup('mxCmd.curlevel'),Num(0)).V.Truth then begin
          p18([v82.V.Deref.V.Field('addr'),v85]);
        end
        else begin
          H.Call('mxCmd.alloc',[v85]);
          H.Call('mxCmd.storeword',[v82.V.Deref.V.Field('scope'),v82.V.Deref.V.Field('addr')]);
          Builtin('INC',[v4,v85]);
        end;
      end;
    end;
    function p88(const A: array of ICell): ICell; { copyParm }
    var
      v89: ICell;
      v90: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v89:=A[0].V.Clone;
      v90:=H.NewValue('mxObj.TypePtr');
      v90.V.Put(v89.V.Deref.V.Field('type'));
      if ArcBinary('=',v90.V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
        H.Call('mxCmd.copy_farr',[v89.V.Deref.V.Field('scope'),v89.V.Deref.V.Field('addr'),ArcBinary('-',v89.V.Deref.V.Field('addr'),Num(1)),H.Call('mxObj.Char?',[v90.V.Deref.V.Field('base')]),H.Call('mxObj.tsize',[v90.V.Deref.V.Field('base')])]);
      end
      else begin
        H.Call('mxCmd.copy_struct',[v89.V.Deref.V.Field('scope'),v89.V.Deref.V.Field('addr'),H.Call('mxObj.tsize',[v90])]);
      end;
    end;
    function p91(const A: array of ICell): ICell; { range_check0 }
    var
      v92: ICell;
      v93: ICell;
      v94: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v92:=A[0].V.Clone;
      v93:=A[1].V.Clone;
      v94:=A[2].V.Clone;
      if ArcBinary('=',v92.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        if Bool(ArcBinary('<',v92.V.Deref.V.Field('addr'),v93).V.Truth or ArcBinary('>',v92.V.Deref.V.Field('addr'),v94).V.Truth).V.Truth then begin
          H.Call('mxScan.err',[Num(44)]);
        end;
      end
      else
      if ArcBinary('IN',ArcBinary('-',Builtin('ORD',[TextValue(#82)]),Builtin('ORD',[TextValue(#65)])),H.Lookup('mxScan.opts')).V.Truth then begin
        if ArcBinary('#',v93,Num(0)).V.Truth then begin
          H.Call('mxCmd.li',[v93]);
          H.Call('mxCmd.li',[v94]);
          H.Call('mxCmd.c',[H.Lookup('defCodes.chk')]);
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.ePop',[]);
        end
        else begin
          H.Call('mxCmd.li',[v94]);
          H.Call('mxCmd.c',[H.Lookup('defCodes.chkz')]);
          H.Call('mxCmd.ePop',[]);
        end;
      end;
    end;
    function p96(const A: array of ICell): ICell; { range_check }
    var
      v97: ICell;
      v98: ICell;
      v99: ICell;
      v100: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v97:=A[0].V.Clone;
      v98:=A[1].V.Clone;
      v99:=Scalar('INTEGER');
      v100:=Scalar('INTEGER');
      if ArcBinary('IN',v97.V.Deref.V.Field('mode'),v95).V.Truth then begin
        H.Call('mxObj.LoHi',[v97,v99,v100]);
        p91([v98,v99,v100]);
      end;
    end;
    function p101(const A: array of ICell): ICell; { access }
    var
      v102: ICell;
      v103: ICell;
      v104: ICell;
      v105: ICell;
      tmp106: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v102:=A[0].V.Clone;
      v103:=A[1].V.Clone;
      v104:=Scalar('INTEGER');
      v105:=H.NewValue('mxObj.ObjPtr');
      if ArcBinary('=',v102.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
        StoreValue(v102.V.Deref.V.Field('type'),v102.V.Deref.V.Field('type').V.Deref.V.Field('desc'));
      end;
      if ArcBinary('#',v102.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.rec')).V.Truth then begin
        H.Call('mxScan.err',[Num(32)]);
        StoreValue(v102.V.Deref.V.Field('mode'),Num(0));
        Exit;
      end;
      v104.V.Put(Num(0));
      tmp106 := v102.V.Deref.V.Field('mode').V.Clone;
      if Matches(tmp106,Num(0),nil) then begin
        Exit;
      end else
      if Matches(tmp106,Num(5),nil) then begin
        if ArcUnary('NOT',ArcBinary('IN',v23,v102.V.Deref.V.Field('tags'))).V.Truth then begin
          p56([v102]);
        end;
      end else
      if Matches(tmp106,Num(9),nil) then begin
        H.Call('mxCmd.lxa',[H.Call('mxObj.tsize',[v102.V.Deref.V.Field('type')])]);
      end else
      if Matches(tmp106,Num(6),nil) then begin
        v104.V.Put(v102.V.Deref.V.Field('addr'));
      end else
      if Matches(tmp106,Num(7),nil) then begin
      end else
      if Matches(tmp106,Num(8),nil) then begin
      end else
      begin
        H.Call('mxScan.err',[Num(27)]);
        StoreValue(v102.V.Deref.V.Field('mode'),Num(0));
        Exit;
      end;
      v105.V.Put(H.Call('mxObj.VisInScope',[v102.V.Deref.V.Field('type').V.Deref.V.Field('head'),v103]));
      if ArcBinary('#',v105.V.Deref.V.Field('mode'),H.Lookup('mxObj.field')).V.Truth then begin
        StoreValue(v102.V.Deref.V.Field('mode'),Num(0));
        Exit;
      end;
      StoreValue(v102.V.Deref.V.Field('type'),v105.V.Deref.V.Field('type'));
      if ArcBinary('IN',v23,v102.V.Deref.V.Field('tags')).V.Truth then begin
        if ArcBinary('<=',ArcBinary('+',v102.V.Deref.V.Field('addr'),v105.V.Deref.V.Field('addr')),Num(255)).V.Truth then begin
          Builtin('INC',[v102.V.Deref.V.Field('addr'),v105.V.Deref.V.Field('addr')]);
          if H.Call('mxObj.Simple?',[v105.V.Deref.V.Field('type')]).V.Truth then begin
            Builtin('EXCL',[v102.V.Deref.V.Field('tags'),v23]);
          end;
          Exit;
        end;
      end;
      StoreValue(v102.V.Deref.V.Field('mode'),Num(6));
      StoreValue(v102.V.Deref.V.Field('addr'),ArcBinary('+',v105.V.Deref.V.Field('addr'),v104));
    end;
    function p107(const A: array of ICell): ICell; { deref }
    var
      v108: ICell;
      v109: ICell;
      tmp110: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v108:=A[0].V.Clone;
      v109:=H.NewValue('mxObj.TypePtr');
      v109.V.Put(v108.V.Deref.V.Field('type'));
      if ArcBinary('=',v109.V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
        if ArcUnary('NOT',ArcBinary('IN',ArcBinary('-',Builtin('ORD',[TextValue(#85)]),Builtin('ORD',[TextValue(#65)])),H.Lookup('mxScan.opts'))).V.Truth then begin
          H.Call('mxScan.err',[Num(57)]);
        end;
        StoreValue(v108.V.Deref.V.Field('type'),v109.V.Deref.V.Field('desc'));
        Exit;
      end;
      if ArcUnary('NOT',ArcBinary('IN',v109.V.Deref.V.Field('mode'),H.Lookup('mxObj.PTRs'))).V.Truth then begin
        H.Call('mxScan.err',[Num(21)]);
        StoreValue(v108.V.Deref.V.Field('mode'),Num(0));
      end;
      tmp110 := v108.V.Deref.V.Field('mode').V.Clone;
      if Matches(tmp110,Num(0),nil) then begin
        Exit;
      end else
      if Matches(tmp110,Num(5),nil) then begin
        p56([v108]);
      end else
      if Matches(tmp110,Num(9),nil) then begin
        H.Call('mxCmd.c',[H.Lookup('defCodes.lxw')]);
        H.Call('mxCmd.ePop',[]);
      end else
      if Matches(tmp110,Num(6),nil) then begin
        H.Call('mxCmd.lsw',[v108.V.Deref.V.Field('addr')]);
      end else
      if Matches(tmp110,Num(8),nil) then begin
        H.Call('mxCmd.lsw',[Num(0)]);
      end else
      begin
        H.Call('mxScan.err',[Num(27)]);
        StoreValue(v108.V.Deref.V.Field('mode'),Num(0));
        Exit;
      end;
      if ArcBinary('IN',ArcBinary('-',Builtin('ORD',[TextValue(#78)]),Builtin('ORD',[TextValue(#65)])),H.Lookup('mxScan.opts')).V.Truth then begin
        H.Call('mxCmd.check_nil',[]);
      end;
      StoreValue(v108.V.Deref.V.Field('mode'),Num(8));
      if ArcBinary('=',v109.V.Deref.V.Field('mode'),H.Lookup('mxObj.ptr')).V.Truth then begin
        StoreValue(v108.V.Deref.V.Field('type'),v109.V.Deref.V.Field('base'));
      end
      else begin
        StoreValue(v108.V.Deref.V.Field('type'),H.Lookup('mxObj.wordp'));
      end;
    end;
    function p111(const A: array of ICell): ICell; { index0 }
    var
      v112: ICell;
      v113: ICell;
      v114: ICell;
      tmp115: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v112:=A[0].V.Clone;
      v113:=Scalar('BOOLEAN');
      v114:=Scalar('INTEGER');
      if ArcUnary('NOT',ArcBinary('IN',v112.V.Deref.V.Field('type').V.Deref.V.Field('mode'),v22)).V.Truth then begin
        H.Call('mxScan.err',[Num(21)]);
        StoreValue(v112.V.Deref.V.Field('mode'),Num(0));
        Exit;
      end;
      v113.V.Put(ArcBinary('=',v112.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')));
      tmp115 := v112.V.Deref.V.Field('mode').V.Clone;
      if Matches(tmp115,Num(5),nil) then begin
        H.Call('mxCmd.loadword',[v112.V.Deref.V.Field('scope'),v112.V.Deref.V.Field('addr')]);
        StoreValue(v112.V.Deref.V.Field('mode'),Num(8));
      end else
      if Matches(tmp115,Num(9),nil) then begin
        H.Call('mxCmd.lxa',[H.Call('mxObj.tsize',[v112.V.Deref.V.Field('type')])]);
        StoreValue(v112.V.Deref.V.Field('mode'),Num(8));
      end else
      if Matches(tmp115,Num(6),nil) then begin
        if ArcUnary('NOT',v113).V.Truth then begin
          H.Call('mxCmd.cADD',[v112.V.Deref.V.Field('addr')]);
          StoreValue(v112.V.Deref.V.Field('mode'),Num(8));
        end;
      end else
      if Matches(tmp115,Num(8),nil) then begin
      end else
      if Matches(tmp115,Num(7),nil) then begin
        Builtin('ASSERT',[Bool(False)]);
      end else
      if Matches(tmp115,Num(2),nil) then begin
        Exit;
      end else
      begin
        H.Call('mxScan.err',[Num(27)]);
        StoreValue(v112.V.Deref.V.Field('mode'),Num(0));
      end;
      if ArcUnary('NOT',v113).V.Truth then begin
        Exit;
      end;
      if ArcUnary('NOT',ArcBinary('IN',v23,v112.V.Deref.V.Field('tags'))).V.Truth then begin
        if ArcBinary('=',v112.V.Deref.V.Field('mode'),Num(6)).V.Truth then begin
          v114.V.Put(v112.V.Deref.V.Field('addr'));
        end
        else begin
          v114.V.Put(Num(0));
        end;
        if ArcBinary('IN',ArcBinary('-',Builtin('ORD',[TextValue(#84)]),Builtin('ORD',[TextValue(#65)])),H.Lookup('mxScan.opts')).V.Truth then begin
          if ArcBinary('>=',H.Lookup('mxCmd.CPU'),Num(1)).V.Truth then begin
            H.Call('mxCmd.cADD',[v114]);
            Builtin('INCL',[v112.V.Deref.V.Field('tags'),v24]);
          end
          else begin
            H.Call('mxCmd.copt',[]);
            H.Call('mxCmd.lsw',[v114]);
            H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
            H.Call('mxCmd.lsw',[ArcBinary('+',v114,Num(1))]);
            StoreValue(v112.V.Deref.V.Field('mode'),Num(10));
          end;
        end
        else begin
          H.Call('mxCmd.lsw',[v114]);
          if ArcBinary('IN',ArcBinary('-',Builtin('ORD',[TextValue(#78)]),Builtin('ORD',[TextValue(#65)])),H.Lookup('mxScan.opts')).V.Truth then begin
            H.Call('mxCmd.check_nil',[]);
          end;
        end;
      end
      else
      if ArcBinary('IN',ArcBinary('-',Builtin('ORD',[TextValue(#78)]),Builtin('ORD',[TextValue(#65)])),H.Lookup('mxScan.opts')).V.Truth then begin
        H.Call('mxCmd.check_nil',[]);
      end;
    end;
    function p116(const A: array of ICell): ICell; { index1 }
    var
      v117: ICell;
      v118: ICell;
      function p119(const A: array of ICell): ICell; { const_pair }
      var
        v120: ICell;
        v121: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v120:=A[0].V.Clone;
        v121:=A[1].V.Clone;
        if ArcBinary('#',v117.V.Deref.V.Field('scope'),Num(0)).V.Truth then begin
          H.Call('mxScan.err',[Num(16)]);
        end;
        if ArcUnary('NOT',H.Call('mxObj.Simple?',[v120])).V.Truth then begin
          Builtin('INC',[v117.V.Deref.V.Field('addr'),ArcBinary('*',v121,H.Call('mxObj.tsize',[v120]))]);
          H.Call('mxCmd.lsta',[v117.V.Deref.V.Field('addr')]);
        end
        else begin
          if H.Call('mxObj.Char?',[v120]).V.Truth then begin
            StoreValue(v117.V.Deref.V.Field('addr'),H.Call('mxCmd.get_byte',[v117.V.Deref.V.Field('addr'),v121]));
          end
          else begin
            StoreValue(v117.V.Deref.V.Field('addr'),H.Call('mxCmd.get_word',[v117.V.Deref.V.Field('addr'),v121]));
          end;
          H.Call('mxCmd.li',[v117.V.Deref.V.Field('addr')]);
        end;
      end;
      function p122(const A: array of ICell): ICell; { const_index }
      var
        v123: ICell;
        v124: ICell;
        v125: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v123:=A[0].V.Clone;
        v124:=A[1].V.Clone;
        v125:=H.NewValue('mxObj.TypePtr');
        v125.V.Put(v123.V.Deref.V.Field('type').V.Deref.V.Field('base'));
        if H.Call('mxObj.Char?',[v125]).V.Truth then begin
          H.Call('mxCmd.li',[v124]);
          StoreValue(v123.V.Deref.V.Field('mode'),Num(9));
        end
        else begin
          StoreValue(v123.V.Deref.V.Field('mode'),Num(6));
          StoreValue(v123.V.Deref.V.Field('addr'),ArcBinary('*',H.Call('mxObj.tsize',[v125]),v124));
        end;
      end;
      function p126(const A: array of ICell): ICell; { arr_index }
      var
        v127: ICell;
        v128: ICell;
        v129: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v127:=Scalar('INTEGER');
        v128:=Scalar('INTEGER');
        v129:=H.NewValue('mxObj.TypePtr');
        v129.V.Put(v117.V.Deref.V.Field('type'));
        H.Call('mxObj.TypeCmp',[v118.V.Deref.V.Field('type'),v129.V.Deref.V.Field('inx')]);
        H.Call('mxObj.LoHi',[v129.V.Deref.V.Field('inx'),v127,v128]);
        if ArcBinary('=',v118.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
          if Bool(ArcBinary('<',v118.V.Deref.V.Field('addr'),v127).V.Truth or ArcBinary('>',v118.V.Deref.V.Field('addr'),v128).V.Truth).V.Truth then begin
            H.Call('mxScan.err',[Num(44)]);
          end;
        end;
        if Bool(ArcBinary('=',v117.V.Deref.V.Field('mode'),Num(2)).V.Truth and ArcBinary('=',v118.V.Deref.V.Field('mode'),Num(2)).V.Truth).V.Truth then begin
          H.Call('mxCmd.pop_const',[]);
          H.Call('mxCmd.pop_const',[]);
          p119([v129.V.Deref.V.Field('base'),ArcBinary('-',v118.V.Deref.V.Field('addr'),v127)]);
          Exit;
        end;
        if ArcBinary('=',v118.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
          H.Call('mxCmd.pop_const',[]);
          p122([v117,ArcBinary('-',v118.V.Deref.V.Field('addr'),v127)]);
        end
        else begin
          if ArcBinary('#',v127,Num(0)).V.Truth then begin
            H.Call('mxCmd.cADD',[ArcUnary('-',v127)]);
            Builtin('DEC',[v128,v127]);
          end;
          if ArcBinary('IN',ArcBinary('-',Builtin('ORD',[TextValue(#84)]),Builtin('ORD',[TextValue(#65)])),H.Lookup('mxScan.opts')).V.Truth then begin
            H.Call('mxCmd.li',[v128]);
            H.Call('mxCmd.c',[H.Lookup('defCodes.chkz')]);
            H.Call('mxCmd.ePop',[]);
          end;
          StoreValue(v117.V.Deref.V.Field('mode'),Num(9));
        end;
      end;
      function p130(const A: array of ICell): ICell; { farr_index }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('IN',ArcBinary('-',Builtin('ORD',[TextValue(#84)]),Builtin('ORD',[TextValue(#65)])),H.Lookup('mxScan.opts')).V.Truth then begin
          p74([v117]);
          H.Call('mxCmd.c',[H.Lookup('defCodes.chkz')]);
          H.Call('mxCmd.ePop',[]);
        end;
        StoreValue(v117.V.Deref.V.Field('mode'),Num(9));
        if ArcBinary('IN',H.Lookup('mxObj.seqpar'),v117.V.Deref.V.Field('tags')).V.Truth then begin
          Builtin('EXCL',[v117.V.Deref.V.Field('tags'),H.Lookup('mxObj.seqpar')]);
          if ArcBinary('IN',H.Lookup('mxObj.varpar'),v117.V.Deref.V.Field('tags')).V.Truth then begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.lxw')]);
            H.Call('mxCmd.ePop',[]);
            StoreValue(v117.V.Deref.V.Field('mode'),Num(8));
            Builtin('EXCL',[v117.V.Deref.V.Field('tags'),H.Lookup('mxObj.varpar')]);
          end
          else
          if ArcUnary('NOT',H.Call('mxObj.Simple?',[v117.V.Deref.V.Field('type').V.Deref.V.Field('base')])).V.Truth then begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.lxw')]);
            H.Call('mxCmd.ePop',[]);
            StoreValue(v117.V.Deref.V.Field('mode'),Num(7));
          end;
        end;
      end;
      function p131(const A: array of ICell): ICell; { dynarr_index }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('=',v117.V.Deref.V.Field('mode'),Num(10)).V.Truth then begin
          H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
          H.Call('mxCmd.c',[H.Lookup('defCodes.chkz')]);
          H.Call('mxCmd.ePop',[]);
        end
        else
        if ArcBinary('IN',v23,v117.V.Deref.V.Field('tags')).V.Truth then begin
          Builtin('EXCL',[v117.V.Deref.V.Field('tags'),v23]);
          if ArcBinary('IN',ArcBinary('-',Builtin('ORD',[TextValue(#84)]),Builtin('ORD',[TextValue(#65)])),H.Lookup('mxScan.opts')).V.Truth then begin
            H.Call('mxCmd.loadword',[v117.V.Deref.V.Field('scope'),ArcBinary('+',v117.V.Deref.V.Field('addr'),Num(1))]);
            H.Call('mxCmd.c',[H.Lookup('defCodes.chkz')]);
            H.Call('mxCmd.ePop',[]);
          end;
        end
        else
        if ArcBinary('IN',v24,v117.V.Deref.V.Field('tags')).V.Truth then begin
          H.Call('mxCmd.c',[H.Lookup('defCodes.pdx')]);
          Builtin('EXCL',[v117.V.Deref.V.Field('tags'),v24]);
        end;
        StoreValue(v117.V.Deref.V.Field('mode'),Num(9));
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v117:=A[0].V.Clone;
      v118:=A[1].V.Clone;
      if ArcBinary('=',v117.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v118]);
        Exit;
      end
      else
      if ArcBinary('=',v117.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.arr')).V.Truth then begin
        p126([]);
      end
      else
      if ArcBinary('=',v117.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
        H.Call('mxObj.TypeCmp',[v118.V.Deref.V.Field('type'),H.Lookup('mxObj.intp')]);
        p130([]);
      end
      else
      if ArcBinary('=',v117.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
        H.Call('mxObj.TypeCmp',[v118.V.Deref.V.Field('type'),H.Lookup('mxObj.intp')]);
        p131([]);
      end
      else begin
        H.Call('mxScan.err',[Num(21)]);
        StoreValue(v117.V.Deref.V.Field('mode'),Num(0));
      end;
      StoreValue(v117.V.Deref.V.Field('type'),v117.V.Deref.V.Field('type').V.Deref.V.Field('base'));
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v118]);
    end;
    function p132(const A: array of ICell): ICell; { assign0 }
    var
      v133: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v133:=A[0].V.Clone;
      if ArcBinary('IN',v133.V.Deref.V.Field('mode'),AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil),Num(1),nil),Num(3),nil),Num(7),nil)).V.Truth then begin
        if ArcBinary('#',v133.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
          H.Call('mxScan.err',[Num(27)]);
          StoreValue(v133.V.Deref.V.Field('mode'),Num(0));
        end;
        Exit;
      end;
      if ArcBinary('=',v133.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
        if ArcUnary('NOT',ArcBinary('IN',ArcBinary('-',Builtin('ORD',[TextValue(#88)]),Builtin('ORD',[TextValue(#65)])),H.Lookup('mxScan.opts'))).V.Truth then begin
          H.Call('mxScan.err',[Num(80)]);
        end;
      end;
      if ArcBinary('=',v133.V.Deref.V.Field('mode'),Num(5)).V.Truth then begin
        if ArcBinary('=',v133.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
          p61([v133]);
        end
        else
        if ArcBinary('IN',H.Lookup('mxObj.varpar'),v133.V.Deref.V.Field('tags')).V.Truth then begin
          H.Call('mxCmd.loadword',[v133.V.Deref.V.Field('scope'),v133.V.Deref.V.Field('addr')]);
          StoreValue(v133.V.Deref.V.Field('mode'),Num(8));
        end
        else
        if ArcUnary('NOT',H.Call('mxObj.Simple?',[v133.V.Deref.V.Field('type')])).V.Truth then begin
          if ArcBinary('IN',v23,v133.V.Deref.V.Field('tags')).V.Truth then begin
            H.Call('mxCmd.loadadr',[v133.V.Deref.V.Field('scope'),v133.V.Deref.V.Field('addr')]);
          end
          else begin
            H.Call('mxCmd.loadword',[v133.V.Deref.V.Field('scope'),v133.V.Deref.V.Field('addr')]);
          end;
          StoreValue(v133.V.Deref.V.Field('mode'),Num(8));
        end
        else begin
          if Bool(ArcBinary('>',v133.V.Deref.V.Field('scope'),Num(0)).V.Truth and ArcBinary('#',v133.V.Deref.V.Field('scope'),H.Lookup('mxCmd.curlevel')).V.Truth).V.Truth then begin
            if Bool(ArcBinary('<=',v133.V.Deref.V.Field('addr'),Num(0)).V.Truth or ArcBinary('>',v133.V.Deref.V.Field('addr'),Num(255)).V.Truth).V.Truth then begin
              H.Call('mxCmd.loadadr',[v133.V.Deref.V.Field('scope'),v133.V.Deref.V.Field('addr')]);
              StoreValue(v133.V.Deref.V.Field('mode'),Num(8));
            end
            else begin
              H.Call('mxCmd.getbase',[v133.V.Deref.V.Field('scope')]);
              StoreValue(v133.V.Deref.V.Field('mode'),Num(6));
            end;
          end;
        end;
      end
      else
      if ArcUnary('NOT',H.Call('mxObj.Simple?',[v133.V.Deref.V.Field('type')])).V.Truth then begin
        if ArcBinary('=',v133.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
          p61([v133]);
        end
        else begin
          p58([v133]);
        end;
      end
      else
      if Bool(ArcBinary('=',v133.V.Deref.V.Field('mode'),Num(6)).V.Truth and ArcBinary('>',v133.V.Deref.V.Field('addr'),Num(255)).V.Truth).V.Truth then begin
        H.Call('mxCmd.cADD',[v133.V.Deref.V.Field('addr')]);
        StoreValue(v133.V.Deref.V.Field('mode'),Num(8));
      end;
      if ArcBinary('IN',H.Lookup('mxObj.RO'),v133.V.Deref.V.Field('tags')).V.Truth then begin
        H.Call('mxScan.err',[Num(76)]);
      end;
    end;
    function p134(const A: array of ICell): ICell; { assign1 }
    var
      v135: ICell;
      v136: ICell;
      function p137(const A: array of ICell): ICell; { assign_simple }
      var
        v138: ICell;
        tmp139: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v138:=A[0].V.Clone;
        tmp139 := v138.V.Deref.V.Field('mode').V.Clone;
        if Matches(tmp139,Num(0),nil) then begin
        end else
        if Matches(tmp139,Num(8),nil) then begin
          H.Call('mxCmd.ssw',[Num(0)]);
        end else
        if Matches(tmp139,Num(5),nil) then begin
          H.Call('mxCmd.storeword',[v138.V.Deref.V.Field('scope'),v138.V.Deref.V.Field('addr')]);
        end else
        if Matches(tmp139,Num(6),nil) then begin
          H.Call('mxCmd.ssw',[v138.V.Deref.V.Field('addr')]);
        end else
        if Matches(tmp139,Num(9),nil) then begin
          if H.Call('mxObj.Char?',[v138.V.Deref.V.Field('type')]).V.Truth then begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.sxb')]);
          end
          else begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.sxw')]);
          end;
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.ePop',[]);
        end else
        begin
          H.Call('mxScan.err',[Num(27)]);
          StoreValue(v138.V.Deref.V.Field('mode'),Num(0));
        end;
      end;
      function p140(const A: array of ICell): ICell; { char_to_string }
      var
        v141: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v141:=A[0].V.Clone;
        if Bool(ArcBinary('IN',v141.V.Deref.V.Field('type').V.Deref.V.Field('mode'),v22).V.Truth and H.Call('mxObj.Char?',[v141.V.Deref.V.Field('type').V.Deref.V.Field('base')]).V.Truth).V.Truth then begin
          if ArcBinary('#',v141.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.arr')).V.Truth then begin
            if ArcBinary('=',v141.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
              H.Call('mxCmd.li',[Num(0)]);
              p74([v141]);
            end
            else
            if ArcBinary('=',v141.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
              H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
              H.Call('mxCmd.li',[Num(0)]);
              H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
            end;
            H.Call('mxCmd.c',[H.Lookup('defCodes.chkz')]);
            H.Call('mxCmd.ePop',[]);
            H.Call('mxCmd.c',[H.Lookup('defCodes.drop')]);
            H.Call('mxCmd.ePop',[]);
          end;
          H.Call('mxCmd.ssw',[Num(0)]);
        end
        else begin
          H.Call('mxScan.err',[Num(21)]);
        end;
      end;
      function p142(const A: array of ICell): ICell; { check }
      var
        v143: ICell;
        v144: ICell;
        v145: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v143:=A[0].V.Clone;
        v144:=A[1].V.Clone;
        v145:=Scalar('INTEGER');
        if H.Call('mxObj.Char?',[v143]).V.Truth then begin
          if v144.V.Truth then begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
          end;
          H.Call('mxCmd.c',[H.Lookup('defCodes.chkz')]);
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.cADD',[Num(4)]);
          H.Call('mxCmd.cDIV',[Num(4),Bool(False)]);
        end
        else begin
          H.Call('mxCmd.copt',[]);
          H.Call('mxCmd.c',[H.Lookup('defCodes.chk')]);
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.cADD',[Num(1)]);
          v145.V.Put(H.Call('mxObj.tsize',[v143]));
          if ArcBinary('>',v145,Num(1)).V.Truth then begin
            H.Call('mxCmd.cMUL',[v145]);
          end;
        end;
      end;
      function p146(const A: array of ICell): ICell; { assign_struct }
      var
        v147: ICell;
        v148: ICell;
        v149: ICell;
        v150: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v147:=A[0].V.Clone;
        v148:=A[1].V.Clone;
        v149:=H.NewValue('mxObj.TypePtr');
        v150:=Scalar('INTEGER');
        if H.Call('mxObj.Char?',[v148.V.Deref.V.Field('type')]).V.Truth then begin
          p140([v147]);
          Exit;
        end;
        H.Call('mxObj.AsgCmp',[v147.V.Deref.V.Field('type'),v148.V.Deref.V.Field('type')]);
        if ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
          Exit;
        end;
        if Bool(ArcBinary('IN',v147.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.DYNs')).V.Truth or ArcBinary('IN',v148.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.DYNs')).V.Truth).V.Truth then begin
          v149.V.Put(v147.V.Deref.V.Field('type').V.Deref.V.Field('base'));
          if ArcBinary('=',v148.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
            p61([v148]);
          end;
          if ArcBinary('=',v147.V.Deref.V.Field('mode'),Num(10)).V.Truth then begin
            if ArcBinary('=',v148.V.Deref.V.Field('mode'),Num(10)).V.Truth then begin
              H.Call('mxCmd.stot',[]);
              H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
              H.Call('mxCmd.lodt',[]);
              p142([v149,Bool(True)]);
            end
            else begin
              H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
              p76([v148,Bool(True)]);
              p142([v149,Bool(True)]);
            end;
          end
          else
          if ArcBinary('=',v148.V.Deref.V.Field('mode'),Num(10)).V.Truth then begin
            p76([v147,Bool(True)]);
            p142([v149,Bool(False)]);
          end
          else
          if Bool(ArcBinary('=',v147.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth or ArcBinary('=',v148.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth).V.Truth then begin
            p76([v148,Bool(True)]);
            p76([v147,Bool(True)]);
            p142([v149,Bool(False)]);
          end;
          H.Call('mxCmd.move',[]);
        end
        else begin
          v150.V.Put(H.Call('mxObj.tsize',[v148.V.Deref.V.Field('type')]));
          if ArcBinary('=',v150,Num(1)).V.Truth then begin
            H.Call('mxCmd.lsw',[Num(0)]);
            H.Call('mxCmd.ssw',[Num(0)]);
          end
          else begin
            H.Call('mxCmd.li',[v150]);
            H.Call('mxCmd.move',[]);
          end;
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v135:=A[0].V.Clone;
      v136:=A[1].V.Clone;
      if ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v135]);
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v136]);
        Exit;
      end;
      if H.Call('mxObj.Simple?',[v135.V.Deref.V.Field('type')]).V.Truth then begin
        H.Call('mxObj.AsgCmp',[v135.V.Deref.V.Field('type'),v136.V.Deref.V.Field('type')]);
        p96([v135.V.Deref.V.Field('type'),v136]);
        p137([v135]);
      end
      else begin
        p146([v135,v136]);
      end;
      H.Call('mxCmd.mark_pos',[]);
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v135]);
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v136]);
      if Bool(ArcBinary('=',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth and ArcBinary('#',H.Lookup('mxCmd.depth'),Num(0)).V.Truth).V.Truth then begin
        H.Call('coolSystem.xprint',[TextValue(#92#110#42#42#42#32#100#101#112#116#104#61#37#100#32#42#42#42#92#110),H.Lookup('mxCmd.depth')]);
        Builtin('ASSERT',[Bool(False)]);
      end;
    end;
    function p151(const A: array of ICell): ICell; { SetCmp }
    var
      v152: ICell;
      v153: ICell;
      v154: ICell;
      v155: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v152:=A[0].V.Clone;
      v153:=A[1].V.Clone;
      v154:=Scalar('INTEGER');
      v155:=Scalar('INTEGER');
      if ArcBinary('=',v152.V.Deref.V.Field('mode'),H.Lookup('mxObj.invtype')).V.Truth then begin
        H.Call('mxScan.err',[Num(52)]);
        Exit;
      end;
      H.Call('mxObj.TypeCmp',[v152.V.Deref.V.Field('base'),v153.V.Deref.V.Field('type')]);
      if ArcBinary('#',v153.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        Exit;
      end;
      if ArcBinary('=',v152.V.Deref.V.Field('mode'),H.Lookup('mxObj.settype')).V.Truth then begin
        H.Call('mxObj.LoHi',[v152.V.Deref.V.Field('base'),v154,v155]);
      end
      else begin
        v154.V.Put(Num(0));
        v155.V.Put(ArcBinary('-',H.Call('mxGen.BITS',[Scalar('BITSET')]),Num(1)));
      end;
      if Bool(ArcBinary('>',v153.V.Deref.V.Field('addr'),v155).V.Truth or ArcBinary('<',v153.V.Deref.V.Field('addr'),v154).V.Truth).V.Truth then begin
        H.Call('mxScan.err',[Num(44)]);
        StoreValue(v153.V.Deref.V.Field('addr'),v154);
      end;
    end;
    function p156(const A: array of ICell): ICell; { enterset }
    var
      v157: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v157:=A[0].V.Clone;
      if ArcBinary('#',v157.V.Deref.V.Field('mode'),Num(1)).V.Truth then begin
        if ArcBinary('=',v157.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
          H.Call('mxScan.err',[Num(19)]);
        end;
        StoreValue(v157.V.Deref.V.Field('mode'),Num(0));
        StoreValue(v157.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
        Exit;
      end;
      if ArcUnary('NOT',ArcBinary('IN',v157.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.SETs'))).V.Truth then begin
        StoreValue(v157.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
        H.Call('mxScan.err',[Num(52)]);
      end;
      StoreValue(v157.V.Deref.V.Field('mode'),Num(2));
      StoreValue(v157.V.Deref.V.Field('addr'),Num(0));
    end;
    function p158(const A: array of ICell): ICell; { setelem }
    var
      v159: ICell;
      v160: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v159:=A[0].V.Clone;
      v160:=A[1].V.Clone;
      if ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v160]);
        Exit;
      end;
      p151([v159.V.Deref.V.Field('type'),v160]);
      if ArcBinary('=',v160.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        H.Call('mxCmd.pop_const',[]);
        StoreValue(v159.V.Deref.V.Field('addr'),CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),v159.V.Deref.V.Field('addr')),AddRange(Scalar('BITSET'),v160.V.Deref.V.Field('addr'),nil))));
      end
      else begin
        H.Call('mxCmd.c',[H.Lookup('defCodes.bit')]);
        if ArcBinary('=',v159.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
          StoreValue(v159.V.Deref.V.Field('mode'),Num(7));
        end
        else begin
          H.Call('mxCmd.c',[H.Lookup('defCodes.or')]);
          H.Call('mxCmd.ePop',[]);
        end;
      end;
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v160]);
    end;
    function p161(const A: array of ICell): ICell; { setrange }
    var
      v162: ICell;
      v163: ICell;
      v164: ICell;
      v165: ICell;
      v166: ICell;
      v167: ICell;
      tmp168: Integer;
      tmp169: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v162:=A[0].V.Clone;
      v163:=A[1].V.Clone;
      v164:=A[2].V.Clone;
      v165:=ArcBinary('-',Builtin('ORD',[TextValue(#82)]),Builtin('ORD',[TextValue(#65)]));
      v166:=Scalar('INTEGER');
      v167:=Scalar('BITSET');
      if ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v163]);
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v164]);
        Exit;
      end;
      p151([v162.V.Deref.V.Field('type'),v163]);
      p151([v162.V.Deref.V.Field('type'),v164]);
      if Bool(ArcBinary('=',v163.V.Deref.V.Field('mode'),Num(2)).V.Truth and ArcBinary('=',v164.V.Deref.V.Field('mode'),Num(2)).V.Truth).V.Truth then begin
        if ArcBinary('>',v163.V.Deref.V.Field('addr'),v164.V.Deref.V.Field('addr')).V.Truth then begin
          H.Call('mxScan.err',[Num(9)]);
          Exit;
        end;
        H.Call('mxCmd.pop_const',[]);
        H.Call('mxCmd.pop_const',[]);
        v167.V.Put(CastTo(Scalar('BITSET'),v162.V.Deref.V.Field('addr')));
        v166.V.Put(v163.V.Deref.V.Field('addr'));
        tmp168 := v164.V.Deref.V.Field('addr').V.N;
        tmp169 := Num(1).V.N;
        while InLoop(v166,tmp168,tmp169) do begin
          ExCheckpoint;
          Builtin('INCL',[v167,v166]);
          Advance(v166,tmp169);
        end;
        StoreValue(v162.V.Deref.V.Field('addr'),CastTo(Scalar('INTEGER'),v167));
      end
      else begin
        if ArcBinary('#',v164.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
          if ArcBinary('IN',v165,H.Lookup('mxScan.opts')).V.Truth then begin
            H.Call('mxCmd.li',[Num(31)]);
            H.Call('mxCmd.c',[H.Lookup('defCodes.chkz')]);
            H.Call('mxCmd.ePop',[]);
          end;
          H.Call('mxCmd.copt',[]);
          H.Call('mxCmd.stot',[]);
        end;
        H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
        if Bool(ArcBinary('#',v163.V.Deref.V.Field('mode'),Num(2)).V.Truth and ArcBinary('IN',v165,H.Lookup('mxScan.opts')).V.Truth).V.Truth then begin
          H.Call('mxCmd.li',[Num(31)]);
          H.Call('mxCmd.c',[H.Lookup('defCodes.chkz')]);
          H.Call('mxCmd.ePop',[]);
        end;
        H.Call('mxCmd.bin_op',[H.Lookup('mxScan.minus'),Num(0)]);
        H.Call('mxCmd.copt',[]);
        H.Call('mxCmd.li',[Num(0)]);
        H.Call('mxCmd.bin_op',[H.Lookup('mxScan.geq'),Num(0)]);
        H.Call('mxCmd.li',[Num(1)]);
        H.Call('mxCmd.bin_op',[H.Lookup('mxScan.ror'),Num(0)]);
        H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
        H.Call('mxCmd.c',[H.Lookup('defCodes.shr')]);
        H.Call('mxCmd.ePop',[]);
        if ArcBinary('=',v164.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
          H.Call('mxCmd.li',[ArcBinary('-',Num(31),v164.V.Deref.V.Field('addr'))]);
        end
        else begin
          H.Call('mxCmd.li',[Num(31)]);
          H.Call('mxCmd.lodt',[]);
          H.Call('mxCmd.bin_op',[H.Lookup('mxScan.minus'),Num(0)]);
        end;
        H.Call('mxCmd.bin_op',[H.Lookup('mxScan.ror'),Num(0)]);
        if ArcBinary('=',v162.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
          StoreValue(v162.V.Deref.V.Field('mode'),Num(7));
        end
        else begin
          H.Call('mxCmd.c',[H.Lookup('defCodes.or')]);
          H.Call('mxCmd.ePop',[]);
        end;
      end;
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v163]);
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v164]);
    end;
    function p170(const A: array of ICell): ICell; { exitset }
    var
      v171: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v171:=A[0].V.Clone;
      if ArcBinary('=',v171.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
        Exit;
      end
      else
      if ArcBinary('=',v171.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        H.Call('mxCmd.li',[v171.V.Deref.V.Field('addr')]);
      end
      else begin
        Builtin('ASSERT',[ArcBinary('=',v171.V.Deref.V.Field('mode'),Num(7))]);
        if ArcBinary('#',v171.V.Deref.V.Field('addr'),Num(0)).V.Truth then begin
          H.Call('mxCmd.li',[v171.V.Deref.V.Field('addr')]);
          H.Call('mxCmd.c',[H.Lookup('defCodes.or')]);
          H.Call('mxCmd.ePop',[]);
        end;
      end;
    end;
    function p174(const A: array of ICell): ICell; { create_open_array }
    var
      v175: ICell;
      v176: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v175:=A[0];
      v176:=A[1].V.Clone;
      H.Call('mxObj.chkSimple',[v176]);
      if H.Call('mxObj.Char?',[v176]).V.Truth then begin
        v173.V.Put(Num(0));
      end;
      p27([v175,v176,H.Lookup('mxCmd.pool_ofs')]);
    end;
    function p177(const A: array of ICell): ICell; { close_open_array }
    var
      v178: ICell;
      v179: ICell;
      v180: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v178:=A[0].V.Clone;
      v179:=A[1].V.Clone;
      v180:=Scalar('ADDRESS');
      if Bool(H.Call('mxObj.Char?',[v178.V.Deref.V.Field('type')]).V.Truth and ArcBinary('#',v173,Num(0)).V.Truth).V.Truth then begin
        while ArcBinary('<=',v173,Builtin('HIGH',[v172])).V.Truth do begin
          ExCheckpoint;
          v172.V.Item(v173.V.N).V.Put(Character(0));
          Builtin('INC',[v173]);
        end;
        v180.V.Put(Builtin('ADR',[v172]));
        H.Call('mxCmd.app_word',[v180.V.Deref]);
      end;
      StoreValue(v178.V.Deref.V.Field('type'),v179);
    end;
    function p181(const A: array of ICell): ICell; { app_elem }
    var
      v182: ICell;
      v183: ICell;
      v184: ICell;
      v185: ICell;
      v186: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v182:=A[0].V.Clone;
      v183:=A[1].V.Clone;
      v184:=Scalar('ADDRESS');
      v185:=Scalar('INTEGER');
      v186:=H.NewValue('mxObj.TypePtr');
      p37([v183,v185,v186]);
      if ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
        Exit;
      end;
      H.Call('mxObj.AsgCmp',[v182.V.Deref.V.Field('type'),v186]);
      if H.Call('mxObj.Char?',[v182.V.Deref.V.Field('type')]).V.Truth then begin
        v172.V.Item(v173.V.N).V.Put(CastTo(Scalar('CHAR'),v185));
        Builtin('INC',[v173]);
        if ArcBinary('>',v173,Builtin('HIGH',[v172])).V.Truth then begin
          v184.V.Put(Builtin('ADR',[v172]));
          H.Call('mxCmd.app_word',[v184.V.Deref]);
          v173.V.Put(Num(0));
        end;
      end
      else begin
        H.Call('mxCmd.app_word',[v185]);
      end;
    end;
    function p187(const A: array of ICell): ICell; { constop }
    var
      v188: ICell;
      v189: ICell;
      v190: ICell;
      v206: ICell;
      v207: ICell;
      function p191(const A: array of ICell): ICell; { realop }
      var
        v192: ICell;
        v193: ICell;
        v194: ICell;
        tmp195: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v192:=A[0].V.Clone;
        v193:=A[1].V.Clone;
        v194:=A[2].V.Clone;
        tmp195 := v194.V.Clone;
        if Matches(tmp195,H.Lookup('mxScan.plus'),nil) then begin
          Exit(ArcBinary('+',v192,v193).V.Clone);
        end else
        if Matches(tmp195,H.Lookup('mxScan.minus'),nil) then begin
          Exit(ArcBinary('-',v192,v193).V.Clone);
        end else
        if Matches(tmp195,H.Lookup('mxScan.times'),nil) then begin
          Exit(ArcBinary('*',v192,v193).V.Clone);
        end else
        if Matches(tmp195,H.Lookup('mxScan.slash'),nil) then begin
          Exit(ArcBinary('/',v192,v193).V.Clone);
        end else
        if Matches(tmp195,H.Lookup('mxScan.leq'),nil) then begin
          Exit(ArcBinary('<=',v192,v193).V.Clone);
        end else
        if Matches(tmp195,H.Lookup('mxScan.geq'),nil) then begin
          Exit(ArcBinary('>=',v192,v193).V.Clone);
        end else
        if Matches(tmp195,H.Lookup('mxScan.lss'),nil) then begin
          Exit(ArcBinary('<',v192,v193).V.Clone);
        end else
        if Matches(tmp195,H.Lookup('mxScan.gtr'),nil) then begin
          Exit(ArcBinary('>',v192,v193).V.Clone);
        end else
        if Matches(tmp195,H.Lookup('mxScan.equ'),nil) then begin
          Exit(ArcBinary('=',v192,v193).V.Clone);
        end else
        if Matches(tmp195,H.Lookup('mxScan.neq'),nil) then begin
          Exit(ArcBinary('#',v192,v193).V.Clone);
        end else
        begin
          Builtin('ASSERT',[Bool(False)]);
        end;
      end;
      function p196(const A: array of ICell): ICell; { intop }
      var
        v197: ICell;
        v198: ICell;
        v199: ICell;
        tmp200: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v197:=A[0].V.Clone;
        v198:=A[1].V.Clone;
        v199:=A[2].V.Clone;
        tmp200 := v199.V.Clone;
        if Matches(tmp200,H.Lookup('mxScan.plus'),nil) then begin
          Exit(ArcBinary('+',v197,v198).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.minus'),nil) then begin
          Exit(ArcBinary('-',v197,v198).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.times'),nil) then begin
          Exit(ArcBinary('*',v197,v198).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.div'),nil) then begin
          Exit(ArcBinary('DIV',v197,v198).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.mod'),nil) then begin
          Exit(ArcBinary('MOD',v197,v198).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.slash'),nil) then begin
          Exit(H.Call('mxGen.TRUNC',[ArcBinary('/',H.Call('mxGen.FLOAT',[v197]),H.Call('mxGen.FLOAT',[v198]))]).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.rem'),nil) then begin
          Exit(ArcBinary('-',v197,ArcBinary('*',v198,H.Call('mxGen.TRUNC',[ArcBinary('/',H.Call('mxGen.FLOAT',[v197]),H.Call('mxGen.FLOAT',[v198]))]))).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.leq'),nil) then begin
          Exit(ArcBinary('<=',v197,v198).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.geq'),nil) then begin
          Exit(ArcBinary('>=',v197,v198).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.lss'),nil) then begin
          Exit(ArcBinary('<',v197,v198).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.gtr'),nil) then begin
          Exit(ArcBinary('>',v197,v198).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.equ'),nil) then begin
          Exit(ArcBinary('=',v197,v198).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.neq'),nil) then begin
          Exit(ArcBinary('#',v197,v198).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.rol'),nil) then begin
          Exit(ArcBinary('<<',v197,v198).V.Clone);
        end else
        if Matches(tmp200,H.Lookup('mxScan.ror'),nil) then begin
          Exit(ArcBinary('>>',v197,v198).V.Clone);
        end else
        begin
          Builtin('ASSERT',[Bool(False)]);
        end;
      end;
      function p201(const A: array of ICell): ICell; { setop }
      var
        v202: ICell;
        v203: ICell;
        v204: ICell;
        tmp205: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v202:=A[0].V.Clone;
        v203:=A[1].V.Clone;
        v204:=A[2].V.Clone;
        tmp205 := v204.V.Clone;
        if Matches(tmp205,H.Lookup('mxScan.in'),nil) then begin
          Exit(ArcBinary('IN',CastTo(Scalar('INTEGER'),v202),v203).V.Clone);
        end else
        if Matches(tmp205,H.Lookup('mxScan.plus'),nil) then begin
          Exit(ArcBinary('+',v202,v203).V.Clone);
        end else
        if Matches(tmp205,H.Lookup('mxScan.minus'),nil) then begin
          Exit(ArcBinary('-',v202,v203).V.Clone);
        end else
        if Matches(tmp205,H.Lookup('mxScan.times'),nil) then begin
          Exit(ArcBinary('*',v202,v203).V.Clone);
        end else
        if Matches(tmp205,H.Lookup('mxScan.slash'),nil) then begin
          Exit(ArcBinary('/',v202,v203).V.Clone);
        end else
        if Matches(tmp205,H.Lookup('mxScan.leq'),nil) then begin
          Exit(ArcBinary('<=',v202,v203).V.Clone);
        end else
        if Matches(tmp205,H.Lookup('mxScan.geq'),nil) then begin
          Exit(ArcBinary('>=',v202,v203).V.Clone);
        end else
        if Matches(tmp205,H.Lookup('mxScan.equ'),nil) then begin
          Exit(ArcBinary('=',v202,v203).V.Clone);
        end else
        if Matches(tmp205,H.Lookup('mxScan.neq'),nil) then begin
          Exit(ArcBinary('#',v202,v203).V.Clone);
        end else
        begin
          Builtin('ASSERT',[Bool(False)]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v188:=A[0].V.Clone;
      v189:=A[1].V.Clone;
      v190:=A[2].V.Clone;
      v206:=ArcBinary('+',ArcBinary('+',AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.bool'),nil),H.Lookup('mxObj.char'),nil),H.Lookup('mxObj.enum'),nil),H.Lookup('mxObj.INTs')),H.Lookup('mxObj.PROCs'));
      v207:=H.NewValue('mxObj.TypeMode');
      v207.V.Put(v189.V.Deref.V.Field('type').V.Deref.V.Field('mode'));
      H.Call('mxCmd.pop_const',[]);
      H.Call('mxCmd.pop_const',[]);
      H.Call('mxCmd.mask_overflow',[]);
      if ArcBinary('IN',v207,v206).V.Truth then begin
        StoreValue(v188.V.Deref.V.Field('addr'),p196([v188.V.Deref.V.Field('addr'),v189.V.Deref.V.Field('addr'),v190]));
      end
      else
      if ArcBinary('IN',v207,H.Lookup('mxObj.SETs')).V.Truth then begin
        StoreValue(v188.V.Deref.V.Field('addr'),p201([CastTo(Scalar('BITSET'),v188.V.Deref.V.Field('addr')),CastTo(Scalar('BITSET'),v189.V.Deref.V.Field('addr')),v190]));
      end
      else
      if ArcBinary('=',v207,H.Lookup('mxObj.real')).V.Truth then begin
        StoreValue(v188.V.Deref.V.Field('addr'),p191([CastTo(Scalar('REAL'),v188.V.Deref.V.Field('addr')),CastTo(Scalar('REAL'),v189.V.Deref.V.Field('addr')),v190]));
      end
      else begin
        H.Call('mxScan.err',[Num(16)]);
      end;
      if H.Call('mxCmd.check_overflow',[]).V.Truth then begin
        H.Call('mxScan.err',[Num(54)]);
      end;
      p25([v188]);
    end;
    function p208(const A: array of ICell): ICell; { relop }
    var
      v209: ICell;
      v210: ICell;
      v211: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v209:=A[0].V.Clone;
      v210:=A[1].V.Clone;
      v211:=A[2].V.Clone;
      if Bool(Bool(ArcBinary('=',v210.V.Deref.V.Field('mode'),Num(2)).V.Truth and ArcBinary('=',v210.V.Deref.V.Field('addr'),Num(0)).V.Truth).V.Truth and ArcBinary('IN',v211,AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxScan.equ'),nil),H.Lookup('mxScan.neq'),nil)).V.Truth).V.Truth then begin
        H.Call('mxCmd.pop_const',[]);
        H.Call('mxCmd.comp0',[v211]);
        Exit;
      end;
      H.Call('mxCmd.bin_op',[v211,Num(0)]);
    end;
    function p212(const A: array of ICell): ICell; { stringop }
    var
      v213: ICell;
      v214: ICell;
      v215: ICell;
      v218: ICell;
      function p216(const A: array of ICell): ICell; { load }
      var
        v217: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v217:=A[0].V.Clone;
        p64([v217,Num(0)]);
        if ArcBinary('IN',ArcBinary('-',Builtin('ORD',[TextValue(#78)]),Builtin('ORD',[TextValue(#65)])),H.Lookup('mxScan.opts')).V.Truth then begin
          H.Call('mxCmd.check_nil',[]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v213:=A[0].V.Clone;
      v214:=A[1].V.Clone;
      v215:=A[2].V.Clone;
      v218:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('INTEGER')),[H.Lookup('mxScan.equ'),H.Lookup('mxScan.neq'),ArcUnary('-',Num(1)),H.Lookup('mxScan.gtr'),H.Lookup('mxScan.lss'),H.Lookup('mxScan.geq'),H.Lookup('mxScan.leq')]);
      if ArcBinary('=',v213.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
        if ArcBinary('=',v214.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
          if ArcBinary('=',v213.V.Deref.V.Field('mode'),Num(5)).V.Truth then begin
            p216([v213]);
            if ArcBinary('#',v214.V.Deref.V.Field('mode'),Num(5)).V.Truth then begin
              H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
            end;
            p216([v214]);
          end
          else
          if ArcBinary('IN',v23,v214.V.Deref.V.Field('tags')).V.Truth then begin
            p216([v213]);
            p216([v214]);
          end
          else begin
            p216([v214]);
            H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
            p216([v213]);
            v215.V.Put(v218.V.Item(v215.V.N));
          end;
        end
        else begin
          if ArcBinary('#',v213.V.Deref.V.Field('mode'),Num(5)).V.Truth then begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
          end;
          p216([v213]);
          v215.V.Put(v218.V.Item(v215.V.N));
        end;
      end
      else
      if ArcBinary('=',v214.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
        p216([v214]);
      end;
      H.Call('mxCmd.string_cmp',[v215]);
    end;
    function p219(const A: array of ICell): ICell; { addop }
    var
      v220: ICell;
      v221: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v220:=A[0].V.Clone;
      v221:=A[1].V.Clone;
      if ArcBinary('=',v221.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        H.Call('mxCmd.pop_const',[]);
        H.Call('mxCmd.cADD',[v221.V.Deref.V.Field('addr')]);
      end
      else begin
        H.Call('mxCmd.bin_op',[H.Lookup('mxScan.plus'),Num(0)]);
      end;
      if ArcBinary('=',v221.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.addr')).V.Truth then begin
        StoreValue(v220.V.Deref.V.Field('type'),H.Lookup('mxObj.addrp'));
      end;
    end;
    function p222(const A: array of ICell): ICell; { intmul }
    var
      v223: ICell;
      v224: ICell;
      v225: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v223:=A[0].V.Clone;
      v224:=A[1].V.Clone;
      v225:=A[2].V.Clone;
      if ArcBinary('=',v224.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        H.Call('mxCmd.pop_const',[]);
        if ArcBinary('=',v225,H.Lookup('mxScan.times')).V.Truth then begin
          H.Call('mxCmd.cMUL',[v224.V.Deref.V.Field('addr')]);
        end
        else
        if ArcBinary('=',v225,H.Lookup('mxScan.div')).V.Truth then begin
          H.Call('mxCmd.cDIV',[v224.V.Deref.V.Field('addr'),Bool(False)]);
        end
        else
        if ArcBinary('=',v225,H.Lookup('mxScan.slash')).V.Truth then begin
          H.Call('mxCmd.cDIV',[v224.V.Deref.V.Field('addr'),Bool(True)]);
        end
        else
        if ArcBinary('=',v225,H.Lookup('mxScan.mod')).V.Truth then begin
          H.Call('mxCmd.cMOD',[v224.V.Deref.V.Field('addr'),Bool(False)]);
        end
        else
        if ArcBinary('=',v225,H.Lookup('mxScan.rem')).V.Truth then begin
          H.Call('mxCmd.cMOD',[v224.V.Deref.V.Field('addr'),Bool(True)]);
        end
        else begin
          Builtin('ASSERT',[Bool(False)]);
        end;
      end
      else begin
        H.Call('mxCmd.bin_op',[v225,Num(0)]);
      end;
    end;
    function p228(const A: array of ICell): ICell; { apply }
    var
      v229: ICell;
      v230: ICell;
      v231: ICell;
      v232: ICell;
      v233: ICell;
      v234: ICell;
      tmp235: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v229:=A[0].V.Clone;
      v230:=A[1].V.Clone;
      v231:=A[2].V.Clone;
      v232:=H.NewValue('mxObj.TypePtr');
      v233:=H.NewValue('mxObj.TypePtr');
      v234:=Scalar('BOOLEAN');
      if Bool(ArcBinary('=',v229.V.Deref.V.Field('mode'),Num(0)).V.Truth or ArcBinary('=',v230.V.Deref.V.Field('mode'),Num(0)).V.Truth).V.Truth then begin
        StoreValue(v229.V.Deref.V.Field('mode'),Num(0));
        StoreValue(v229.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v230]);
        Exit;
      end;
      v232.V.Put(v229.V.Deref.V.Field('type'));
      if ArcBinary('=',v232.V.Deref.V.Field('mode'),H.Lookup('mxObj.rang')).V.Truth then begin
        v232.V.Put(v232.V.Deref.V.Field('base'));
        StoreValue(v229.V.Deref.V.Field('type'),v232);
      end;
      v233.V.Put(v230.V.Deref.V.Field('type'));
      if ArcBinary('=',v233.V.Deref.V.Field('mode'),H.Lookup('mxObj.rang')).V.Truth then begin
        v233.V.Put(v233.V.Deref.V.Field('base'));
        StoreValue(v230.V.Deref.V.Field('type'),v233);
      end;
      v234.V.Put(Bool(ArcBinary('=',v229.V.Deref.V.Field('mode'),Num(2)).V.Truth and ArcBinary('=',v230.V.Deref.V.Field('mode'),Num(2)).V.Truth));
      tmp235 := v227.V.Item(ArcBinary('+',ArcBinary('*',Builtin('ORD',[v233.V.Deref.V.Field('mode')]),v226),v231).V.N).V.Clone;
      if Matches(tmp235,Character(0),nil) then begin
        H.Call('mxObj.TypeCmp',[v232,v233.V.Deref.V.Field('base')]);
        if v234.V.Truth then begin
          p187([v229,v230,v231]);
        end
        else begin
          H.Call('mxCmd.bin_op',[H.Lookup('mxScan.in'),Num(1)]);
        end;
        StoreValue(v229.V.Deref.V.Field('type'),H.Lookup('mxObj.boolp'));
      end else
      if Matches(tmp235,Character(1),nil) then begin
        H.Call('mxObj.chkSimple',[v232]);
        if v234.V.Truth then begin
          p187([v229,v230,v231]);
        end
        else begin
          H.Call('mxCmd.bin_op',[v231,Num(0)]);
        end;
        if ArcUnary('NOT',ArcBinary('IN',v232.V.Deref.V.Field('mode'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.int'),nil),H.Lookup('mxObj.bitset'),nil))).V.Truth then begin
          StoreValue(v229.V.Deref.V.Field('type'),H.Lookup('mxObj.wordp'));
        end;
      end else
      if Matches(tmp235,Character(2),nil) then begin
        if ArcBinary('=',v232,H.Lookup('mxObj.wordp')).V.Truth then begin
          H.Call('mxObj.chkSimple',[v233]);
        end
        else begin
          H.Call('mxObj.TypeCmp',[v232,v233]);
        end;
        if v234.V.Truth then begin
          p187([v229,v230,v231]);
        end
        else begin
          p208([v229,v230,v231]);
        end;
        StoreValue(v229.V.Deref.V.Field('type'),H.Lookup('mxObj.boolp'));
      end else
      if Matches(tmp235,Character(3),nil) then begin
        if ArcBinary('IN',v232.V.Deref.V.Field('mode'),v22).V.Truth then begin
          H.Call('mxObj.TypeCmp',[v232.V.Deref.V.Field('base'),H.Lookup('mxObj.charp')]);
          H.Call('mxObj.TypeCmp',[v233.V.Deref.V.Field('base'),H.Lookup('mxObj.charp')]);
          if v234.V.Truth then begin
            p187([v229,v230,v231]);
          end
          else begin
            p212([v229,v230,v231]);
          end;
          StoreValue(v229.V.Deref.V.Field('type'),H.Lookup('mxObj.boolp'));
        end
        else begin
          H.Call('mxScan.err',[Num(21)]);
          StoreValue(v229.V.Deref.V.Field('mode'),Num(0));
        end;
      end else
      if Matches(tmp235,Character(4),nil) then begin
        H.Call('mxObj.TypeCmp',[v232,v233]);
        if v234.V.Truth then begin
          p187([v229,v230,v231]);
        end
        else begin
          p222([v229,v230,v231]);
        end;
      end else
      if Matches(tmp235,Character(5),nil) then begin
        H.Call('mxObj.TypeCmp',[v232,v233]);
        if v234.V.Truth then begin
          p187([v229,v230,v231]);
        end
        else begin
          p219([v229,v230]);
        end;
      end else
      if Matches(tmp235,Character(6),nil) then begin
        H.Call('mxObj.ProcCmp',[v232,v233]);
        if v234.V.Truth then begin
          p187([v229,v230,v231]);
        end
        else begin
          p208([v229,v230,v231]);
        end;
        StoreValue(v229.V.Deref.V.Field('type'),H.Lookup('mxObj.boolp'));
      end else
      if Matches(tmp235,Character(7),nil) then begin
        H.Call('mxObj.TypeCmp',[v232,v233]);
        if v234.V.Truth then begin
          p187([v229,v230,v231]);
        end
        else begin
          H.Call('mxCmd.bin_op',[v231,Num(0)]);
        end;
      end else
      if Matches(tmp235,Character(8),nil) then begin
        H.Call('mxObj.TypeCmp',[v232,v233]);
        if v234.V.Truth then begin
          p187([v229,v230,v231]);
        end
        else begin
          H.Call('mxCmd.bin_op',[v231,Num(1)]);
        end;
      end else
      if Matches(tmp235,Character(9),nil) then begin
        H.Call('mxObj.TypeCmp',[v232,v233]);
        if v234.V.Truth then begin
          p187([v229,v230,v231]);
        end
        else begin
          H.Call('mxCmd.bin_op',[v231,Num(2)]);
        end;
      end else
      if Matches(tmp235,Character(10),nil) then begin
        H.Call('mxObj.TypeCmp',[v232,v233]);
        if v234.V.Truth then begin
          p187([v229,v230,v231]);
        end
        else begin
          H.Call('mxCmd.bin_op',[v231,Num(1)]);
        end;
        StoreValue(v229.V.Deref.V.Field('type'),H.Lookup('mxObj.boolp'));
      end else
      if Matches(tmp235,Character(11),nil) then begin
        H.Call('mxObj.TypeCmp',[v232,v233]);
        if v234.V.Truth then begin
          p187([v229,v230,v231]);
        end
        else begin
          H.Call('mxCmd.bin_op',[v231,Num(2)]);
        end;
        StoreValue(v229.V.Deref.V.Field('type'),H.Lookup('mxObj.boolp'));
      end else
      if Matches(tmp235,Character(12),nil) then begin
        H.Call('mxObj.chkSimple',[v232]);
        H.Call('mxObj.chkSimple',[v233]);
        if v234.V.Truth then begin
          p187([v229,v230,v231]);
        end
        else begin
          p208([v229,v230,v231]);
        end;
        StoreValue(v229.V.Deref.V.Field('type'),H.Lookup('mxObj.boolp'));
      end else
      if Matches(tmp235,Character(13),nil) then begin
        StoreValue(v229.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
      end else
      begin
        H.Call('mxScan.err',[Num(21)]);
        StoreValue(v229.V.Deref.V.Field('mode'),Num(0));
      end;
      if Bool(ArcUnary('NOT',v234).V.Truth and ArcBinary('#',v229.V.Deref.V.Field('mode'),Num(0)).V.Truth).V.Truth then begin
        StoreValue(v229.V.Deref.V.Field('mode'),Num(7));
      end;
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v230]);
    end;
    function p236(const A: array of ICell): ICell; { applyNOT }
    var
      v237: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v237:=A[0].V.Clone;
      if ArcBinary('=',v237.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
        Exit;
      end;
      H.Call('mxObj.TypeCmp',[v237.V.Deref.V.Field('type'),H.Lookup('mxObj.boolp')]);
      if ArcBinary('=',v237.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        H.Call('mxCmd.pop_const',[]);
        StoreValue(v237.V.Deref.V.Field('addr'),CastTo(Scalar('INTEGER'),ArcBinary('=',v237.V.Deref.V.Field('addr'),Num(0))));
        H.Call('mxCmd.li',[v237.V.Deref.V.Field('addr')]);
      end
      else begin
        H.Call('mxCmd.logical_not',[Bool(False)]);
      end;
    end;
    function p238(const A: array of ICell): ICell; { applyNEG }
    var
      v239: ICell;
      function p240(const A: array of ICell): ICell; { set_inverse }
      var
        v241: ICell;
        v242: ICell;
        v243: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v241:=Scalar('INTEGER');
        v242:=Scalar('INTEGER');
        v243:=Scalar('BITSET');
        if ArcBinary('=',v239.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.bitset')).V.Truth then begin
          v243.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(31)));
        end
        else begin
          H.Call('mxObj.LoHi',[v239.V.Deref.V.Field('type').V.Deref.V.Field('base'),v241,v242]);
          v243.V.Put(Scalar('BITSET'));
          while ArcBinary('<=',v241,v242).V.Truth do begin
            ExCheckpoint;
            Builtin('INCL',[v243,v241]);
            Builtin('INC',[v241]);
          end;
        end;
        if ArcBinary('=',v239.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
          H.Call('mxCmd.pop_const',[]);
          StoreValue(v239.V.Deref.V.Field('addr'),CastTo(Scalar('INTEGER'),ArcBinary('-',v243,CastTo(Scalar('BITSET'),v239.V.Deref.V.Field('addr')))));
          H.Call('mxCmd.li',[v239.V.Deref.V.Field('addr')]);
        end
        else begin
          H.Call('mxCmd.li',[CastTo(Scalar('INTEGER'),v243)]);
          H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
          H.Call('mxCmd.c',[H.Lookup('defCodes.bic')]);
          H.Call('mxCmd.ePop',[]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v239:=A[0].V.Clone;
      if ArcBinary('=',v239.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
        Exit;
      end;
      if ArcBinary('IN',v239.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.INTs')).V.Truth then begin
        if ArcBinary('=',v239.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
          H.Call('mxCmd.pop_const',[]);
          H.Call('mxCmd.mask_overflow',[]);
          StoreValue(v239.V.Deref.V.Field('addr'),ArcUnary('-',v239.V.Deref.V.Field('addr')));
          if H.Call('mxCmd.check_overflow',[]).V.Truth then begin
            H.Call('mxScan.err',[Num(54)]);
          end;
          H.Call('mxCmd.li',[v239.V.Deref.V.Field('addr')]);
        end
        else begin
          H.Call('mxCmd.c',[H.Lookup('defCodes.neg')]);
        end;
      end
      else
      if ArcBinary('=',v239.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.real')).V.Truth then begin
        if ArcBinary('=',v239.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
          H.Call('mxCmd.pop_const',[]);
          StoreValue(v239.V.Deref.V.Field('addr'),CastTo(Scalar('INTEGER'),ArcUnary('-',CastTo(Scalar('REAL'),v239.V.Deref.V.Field('addr')))));
          H.Call('mxCmd.li',[v239.V.Deref.V.Field('addr')]);
        end
        else begin
          H.Call('mxCmd.c',[H.Lookup('defCodes.fneg')]);
        end;
      end
      else
      if ArcBinary('IN',v239.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.SETs')).V.Truth then begin
        p240([]);
      end
      else begin
        H.Call('mxScan.err',[Num(21)]);
      end;
    end;
    function p244(const A: array of ICell): ICell; { typetransfer }
    var
      v245: ICell;
      v246: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v245:=A[0].V.Clone;
      v246:=A[1].V.Clone;
      if Bool(ArcBinary('=',v245.V.Deref.V.Field('mode'),Num(0)).V.Truth or ArcBinary('=',v246.V.Deref.V.Field('mode'),Num(0)).V.Truth).V.Truth then begin
        StoreValue(v245.V.Deref.V.Field('mode'),Num(0));
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v246]);
        Exit;
      end;
      if Bool(ArcBinary('=',v246.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth or ArcBinary('#',H.Call('mxObj.tsize',[v245.V.Deref.V.Field('type')]),H.Call('mxObj.tsize',[v246.V.Deref.V.Field('type')])).V.Truth).V.Truth then begin
        H.Call('mxScan.err',[Num(20)]);
      end;
      StoreValue(v246.V.Deref.V.Field('type'),v245.V.Deref.V.Field('type'));
      StoreValue(v245.V.Deref,v246.V.Deref);
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v246]);
    end;
    function p247(const A: array of ICell): ICell; { boolexpr }
    var
      v248: ICell;
      v249: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v248:=A[0];
      v249:=Scalar('INTEGER');
      H.Call('mxObj.TypeCmp',[v248.V.Deref.V.Field('type'),H.Lookup('mxObj.boolp')]);
      if ArcBinary('#',v248.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        v249.V.Put(Num(2));
        H.Call('mxCmd.ePop',[]);
      end
      else begin
        H.Call('mxCmd.pop_const',[]);
        v249.V.Put(Builtin('ORD',[ArcBinary('#',v248.V.Deref.V.Field('addr'),Num(0))]));
      end;
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v248]);
      Exit(v249.V.Clone);
    end;
    function p250(const A: array of ICell): ICell; { return }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.return',[]);
    end;
    function p251(const A: array of ICell): ICell; { freturn }
    var
      v252: ICell;
      v253: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v252:=A[0].V.Clone;
      v253:=A[1].V.Clone;
      H.Call('mxCmd.mark_pos',[]);
      H.Call('mxCmd.ePop',[]);
      H.Call('mxObj.AsgCmp',[v253,v252.V.Deref.V.Field('type')]);
      p96([v253,v252]);
      H.Call('mxCmd.return',[]);
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v252]);
    end;
    function p254(const A: array of ICell): ICell; { enterloop }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.enterloop',[]);
    end;
    function p255(const A: array of ICell): ICell; { endloop }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.endloop',[]);
    end;
    function p256(const A: array of ICell): ICell; { exitloop }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.exitloop',[]);
    end;
    function p257(const A: array of ICell): ICell; { enterwhile }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.enterwhile',[]);
    end;
    function p258(const A: array of ICell): ICell; { do }
    var
      v259: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v259:=A[0].V.Clone;
      H.Call('mxCmd.mark_pos',[]);
      H.Call('mxCmd.do',[p247([v259])]);
    end;
    function p260(const A: array of ICell): ICell; { endwhile }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.endwhile',[]);
    end;
    function p261(const A: array of ICell): ICell; { repeat }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.repeat',[]);
    end;
    function p262(const A: array of ICell): ICell; { until }
    var
      v263: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v263:=A[0].V.Clone;
      H.Call('mxCmd.mark_pos',[]);
      H.Call('mxCmd.until',[p247([v263])]);
    end;
    function p264(const A: array of ICell): ICell; { if }
    var
      v265: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v265:=A[0].V.Clone;
      H.Call('mxCmd.mark_pos',[]);
      H.Call('mxCmd.if',[p247([v265])]);
    end;
    function p266(const A: array of ICell): ICell; { else }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.else',[]);
    end;
    function p267(const A: array of ICell): ICell; { endif }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.endif',[]);
    end;
    function p268(const A: array of ICell): ICell; { entercond }
    var
      v269: ICell;
      v270: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v269:=A[0].V.Clone;
      v270:=A[1].V.Clone;
      H.Call('mxCmd.entercond',[p247([v269]),v270]);
    end;
    function p271(const A: array of ICell): ICell; { exitcond }
    var
      v272: ICell;
      v273: ICell;
      v274: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v272:=A[0].V.Clone;
      v273:=Scalar('ADDRESS');
      v274:=Scalar('INTEGER');
      H.Call('mxCmd.exitcond',[p247([v272]),v274]);
      H.Call('mxGen.STORAGE.NEW.coolSystem.NEW',[v273]);
      StoreValue(v273.V.Deref.V.Field('mode'),Num(7));
      StoreValue(v273.V.Deref.V.Field('type'),H.Lookup('mxObj.boolp'));
      if ArcBinary('#',v274,Num(2)).V.Truth then begin
        StoreValue(v273.V.Deref.V.Field('mode'),Num(2));
        StoreValue(v273.V.Deref.V.Field('addr'),v274);
      end;
      Exit(v273.V.Clone);
    end;
    function p275(const A: array of ICell): ICell; { mark }
    var
      v276: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v276:=A[0].V.Clone;
      H.Call('mxCmd.mark',[v276]);
    end;
    function p277(const A: array of ICell): ICell; { goto }
    var
      v278: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v278:=A[0].V.Clone;
      H.Call('mxCmd.goto',[v278]);
    end;
    function p281(const A: array of ICell): ICell; { enterfor }
    var
      v282: ICell;
      v283: ICell;
      v284: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v282:=A[0].V.Clone;
      v283:=Scalar('INTEGER');
      v284:=Scalar('INTEGER');
      H.Call('coolSystem.push',[v280,v279]);
      v279.V.Put(v282.V.Deref.V.Field('type'));
      v283.V.Put(v1);
      if ArcBinary('=',v282.V.Deref.V.Field('mode'),H.Lookup('mxObj.vari')).V.Truth then begin
        if ArcBinary('#',v282.V.Deref.V.Field('scope'),H.Lookup('mxCmd.curlevel')).V.Truth then begin
          H.Call('mxScan.err',[Num(40)]);
        end
        else begin
          H.Call('mxObj.chkScalar',[v282.V.Deref.V.Field('type')]);
          v283.V.Put(v282.V.Deref.V.Field('addr'));
        end;
      end;
      p13([v284]);
      H.Call('mxCmd.enterfor',[v283,v284]);
    end;
    function p285(const A: array of ICell): ICell; { for_from }
    var
      v286: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v286:=A[0].V.Clone;
      H.Call('mxObj.TypeCmp',[v286.V.Deref.V.Field('type'),v279]);
      H.Call('mxCmd.for_from',[ArcBinary('=',v286.V.Deref.V.Field('mode'),Num(2)),v286.V.Deref.V.Field('addr')]);
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v286]);
    end;
    function p287(const A: array of ICell): ICell; { for_to }
    var
      v288: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v288:=A[0].V.Clone;
      H.Call('mxObj.TypeCmp',[v288.V.Deref.V.Field('type'),v279]);
      H.Call('mxCmd.for_to',[ArcBinary('=',v288.V.Deref.V.Field('mode'),Num(2)),v288.V.Deref.V.Field('addr')]);
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v288]);
    end;
    function p289(const A: array of ICell): ICell; { for_step }
    var
      v290: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v290:=A[0].V.Clone;
      if ArcBinary('=',v290.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v290]);
        Exit;
      end;
      if ArcBinary('#',v290.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        H.Call('mxScan.err',[Num(34)]);
        Exit;
      end;
      if ArcBinary('#',v290.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.int')).V.Truth then begin
        H.Call('mxScan.err',[Num(21)]);
      end;
      H.Call('mxCmd.for_step',[v290.V.Deref.V.Field('addr')]);
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v290]);
    end;
    function p291(const A: array of ICell): ICell; { for_do }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.mark_pos',[]);
      H.Call('mxCmd.for_do',[]);
    end;
    function p292(const A: array of ICell): ICell; { endfor }
    var
      v293: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v293:=Scalar('INTEGER');
      H.Call('mxCmd.endfor',[v293]);
      p16([v293]);
      if ArcUnary('NOT',H.Call('coolSystem.pop',[v280,v279])).V.Truth then begin
        Builtin('ASSERT',[Bool(False)]);
      end;
    end;
    function p296(const A: array of ICell): ICell; { entercase }
    var
      v297: ICell;
      v298: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v297:=A[0].V.Clone;
      v298:=Scalar('INTEGER');
      if ArcBinary('#',v297.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        p9([Num(1),v298]);
      end;
      H.Call('mxCmd.entercase',[ArcBinary('=',v297.V.Deref.V.Field('mode'),Num(2)),v297.V.Deref.V.Field('addr'),v298]);
      H.Call('coolSystem.push',[v295,v294]);
      H.Call('mxObj.chkScalar',[v297.V.Deref.V.Field('type')]);
      v294.V.Put(v297.V.Deref.V.Field('type'));
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v297]);
    end;
    function p299(const A: array of ICell): ICell; { caselabel }
    var
      v300: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v300:=A[0].V.Clone;
      H.Call('mxObj.TypeCmp',[v294,v300.V.Deref.V.Field('type')]);
      p96([v294,v300]);
      if ArcBinary('#',v300.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        H.Call('mxScan.err',[Num(34)]);
      end
      else begin
        H.Call('mxCmd.caselabel',[v300.V.Deref.V.Field('addr')]);
      end;
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v300]);
    end;
    function p301(const A: array of ICell): ICell; { caserange }
    var
      v302: ICell;
      v303: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v302:=A[0].V.Clone;
      v303:=A[1].V.Clone;
      H.Call('mxObj.TypeCmp',[v294,v302.V.Deref.V.Field('type')]);
      p96([v294,v302]);
      H.Call('mxObj.TypeCmp',[v294,v303.V.Deref.V.Field('type')]);
      p96([v294,v303]);
      if Bool(Bool(ArcBinary('#',v302.V.Deref.V.Field('mode'),Num(2)).V.Truth or ArcBinary('#',v303.V.Deref.V.Field('mode'),Num(2)).V.Truth).V.Truth or ArcBinary('>',v302.V.Deref.V.Field('addr'),v303.V.Deref.V.Field('addr')).V.Truth).V.Truth then begin
        H.Call('mxScan.err',[Num(9)]);
      end
      else begin
        H.Call('mxCmd.caserange',[v302.V.Deref.V.Field('addr'),v303.V.Deref.V.Field('addr')]);
      end;
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v302]);
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v303]);
    end;
    function p304(const A: array of ICell): ICell; { exitvariant }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.exitvariant',[]);
    end;
    function p305(const A: array of ICell): ICell; { elsecase }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.elsecase',[]);
    end;
    function p306(const A: array of ICell): ICell; { endcase }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.endcase',[]);
      if ArcUnary('NOT',H.Call('coolSystem.pop',[v295,v294])).V.Truth then begin
        Builtin('ASSERT',[Bool(False)]);
      end;
    end;
    function p307(const A: array of ICell): ICell; { mark_pos }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxCmd.mark_pos',[]);
    end;
    function p308(const A: array of ICell): ICell; { ini_structs }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('coolSystem.lifo',[v280]);
      v279.V.Put(Scalar('ADDRESS'));
      H.Call('coolSystem.lifo',[v295]);
      v294.V.Put(Scalar('ADDRESS'));
    end;
    function p309(const A: array of ICell): ICell; { exi_structs }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('coolSystem.clear',[v280]);
      H.Call('coolSystem.clear',[v295]);
    end;
    function p310(const A: array of ICell): ICell; { enterwith }
    var
      v311: ICell;
      v312: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v311:=A[0].V.Clone;
      v312:=A[1].V.Clone;
      StoreValue(v312.V.Deref.V.Field('type'),v311.V.Deref.V.Field('type'));
      p13([v312.V.Deref.V.Field('addr')]);
      StoreValue(v312.V.Deref.V.Field('scope'),H.Lookup('mxCmd.curlevel'));
      if ArcBinary('IN',H.Lookup('mxObj.RO'),v311.V.Deref.V.Field('tags')).V.Truth then begin
        Builtin('INCL',[v312.V.Deref.V.Field('tags'),H.Lookup('mxObj.RO')]);
      end;
      if ArcBinary('#',v312.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.rec')).V.Truth then begin
        H.Call('mxScan.err',[Num(32)]);
        StoreValue(v312.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
      end
      else begin
        p71([v311]);
        H.Call('mxCmd.storeword',[v312.V.Deref.V.Field('scope'),v312.V.Deref.V.Field('addr')]);
      end;
      H.Call('mxCmd.mark_pos',[]);
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v311]);
    end;
    function p313(const A: array of ICell): ICell; { endwith }
    var
      v314: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v314:=A[0].V.Clone;
      p16([v314.V.Deref.V.Field('addr')]);
    end;
    function p322(const A: array of ICell): ICell; { enterProcCall }
    var
      v323: ICell;
      v331: ICell;
      function p324(const A: array of ICell): ICell; { set_attrs }
      var
        v325: ICell;
        v326: ICell;
        v327: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v325:=A[0].V.Clone;
        v326:=A[1].V.Clone;
        v327:=H.NewValue('mxObj.ObjPtr');
        StoreValue(v325.V.Deref.V.Field('proc'),v326);
        StoreValue(v325.V.Deref.V.Field('tags'),Scalar('BITSET'));
        StoreValue(v325.V.Deref.V.Field('pw'),Num(0));
        StoreValue(v325.V.Deref.V.Field('seq_co'),Num(0));
        v327.V.Put(v326.V.Deref.V.Field('type').V.Deref.V.Field('plist'));
        if ArcBinary('=',v327,Scalar('ADDRESS')).V.Truth then begin
          Exit;
        end;
        if ArcBinary('<=',v327.V.Deref.V.Field('addr'),Num(0)).V.Truth then begin
          Builtin('INCL',[v325.V.Deref.V.Field('tags'),v315]);
          while ArcBinary('<=',v327.V.Deref.V.Field('addr'),Num(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('=',v327.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
              Builtin('INC',[v325.V.Deref.V.Field('pw'),Num(2)]);
            end
            else begin
              Builtin('INC',[v325.V.Deref.V.Field('pw')]);
            end;
            v327.V.Put(v327.V.Deref.V.Field('next'));
          end;
        end;
        while ArcBinary('#',v327.V.Deref.V.Field('next'),Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          v327.V.Put(v327.V.Deref.V.Field('next'));
        end;
        if ArcBinary('IN',H.Lookup('mxObj.seqpar'),v327.V.Deref.V.Field('tags')).V.Truth then begin
          Builtin('INCL',[v325.V.Deref.V.Field('tags'),v316]);
          if H.Call('mxObj.Char?',[v327.V.Deref.V.Field('type').V.Deref.V.Field('base')]).V.Truth then begin
            Builtin('INCL',[v325.V.Deref.V.Field('tags'),v320]);
          end;
        end;
      end;
      function p328(const A: array of ICell): ICell; { formal_proc }
      var
        v329: ICell;
        v330: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v329:=A[0].V.Clone;
        v330:=A[1];
        if ArcBinary('#',ArcBinary('*',AddRange(AddRange(Scalar('BITSET'),v315,nil),v316,nil),v329.V.Deref.V.Field('tags')),Scalar('BITSET')).V.Truth then begin
          if ArcBinary('=',v323.V.Deref.V.Field('mode'),Num(5)).V.Truth then begin
            StoreValue(v329.V.Deref.V.Field('scope'),v323.V.Deref.V.Field('scope'));
            StoreValue(v329.V.Deref.V.Field('addr'),v323.V.Deref.V.Field('addr'));
          end
          else begin
            Builtin('INCL',[v329.V.Deref.V.Field('tags'),v319]);
            p71([v323]);
            p13([v329.V.Deref.V.Field('addr')]);
            StoreValue(v329.V.Deref.V.Field('scope'),H.Lookup('mxCmd.curlevel'));
            H.Call('mxCmd.storeword',[v329.V.Deref.V.Field('scope'),v329.V.Deref.V.Field('addr')]);
          end;
          v330.V.Put(H.Lookup('mxCmd.depth'));
          if ArcBinary('>',v330,Num(0)).V.Truth then begin
            H.Call('mxCmd.store',[]);
          end;
        end
        else begin
          p71([v323]);
          v330.V.Put(ArcBinary('-',H.Lookup('mxCmd.depth'),Num(1)));
          if ArcBinary('>',v330,Num(0)).V.Truth then begin
            H.Call('mxCmd.stofv',[]);
          end
          else begin
            H.Call('mxCmd.stot',[]);
          end;
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v323:=A[0].V.Clone;
      v331:=Scalar('ADDRESS');
      if ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
        Exit;
      end;
      H.Call('mxGen.STORAGE.NEW.coolSystem.NEW',[v331]);
      p324([v331,v323]);
      StoreValue(v331.V.Deref.V.Field('depth'),H.Lookup('mxCmd.depth'));
      if ArcBinary('#',v323.V.Deref.V.Field('mode'),Num(3)).V.Truth then begin
        p328([v331,v331.V.Deref.V.Field('depth')]);
      end
      else
      if Bool(ArcUnary('NOT',ArcBinary('IN',H.Lookup('mxObj.code_proc'),v323.V.Deref.V.Field('tags'))).V.Truth and ArcBinary('>',H.Lookup('mxCmd.depth'),Num(0)).V.Truth).V.Truth then begin
        H.Call('mxCmd.store',[]);
      end;
      if ArcBinary('<=',AddRange(AddRange(Scalar('BITSET'),v316,nil),v315,nil),v331.V.Deref.V.Field('tags')).V.Truth then begin
        H.Call('mxCmd.set_point',[v331.V.Deref.V.Field('point0')]);
      end;
      if Bool(ArcBinary('IN',v315,v331.V.Deref.V.Field('tags')).V.Truth and ArcBinary('>',v331.V.Deref.V.Field('pw'),Num(1)).V.Truth).V.Truth then begin
        H.Call('mxCmd.alloc',[v331.V.Deref.V.Field('pw')]);
        H.Call('mxCmd.copt',[]);
      end;
      StoreValue(v331.V.Deref.V.Field('next'),v321);
      v321.V.Put(v331);
    end;
    function p332(const A: array of ICell): ICell; { exitProcCall }
    var
      v333: ICell;
      v334: ICell;
      v335: ICell;
      v336: ICell;
      v337: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v333:=A[0];
      v334:=Scalar('ADDRESS');
      v335:=Scalar('BOOLEAN');
      v336:=Scalar('ADDRESS');
      v337:=Scalar('INTEGER');
      if ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
        p52([v333,H.Lookup('mxObj.Ilg')]);
        Exit;
      end;
      v336.V.Put(v321.V.Deref.V.Field('proc'));
      H.Call('mxCmd.set_depth',[Num(0)]);
      v335.V.Put(ArcBinary('IN',H.Lookup('mxObj.code_proc'),v336.V.Deref.V.Field('tags')));
      if v335.V.Truth then begin
        H.Call('mxCmd.insert_code_proc',[v336.V.Deref.V.Field('addr')]);
      end
      else
      if ArcBinary('=',v336.V.Deref.V.Field('mode'),Num(3)).V.Truth then begin
        H.Call('mxCmd.call',[v336.V.Deref.V.Field('scope'),v336.V.Deref.V.Field('addr')]);
      end
      else
      if ArcBinary('#',ArcBinary('*',AddRange(AddRange(Scalar('BITSET'),v315,nil),v316,nil),v321.V.Deref.V.Field('tags')),Scalar('BITSET')).V.Truth then begin
        H.Call('mxCmd.loadword',[v321.V.Deref.V.Field('scope'),v321.V.Deref.V.Field('addr')]);
        H.Call('mxCmd.stot',[]);
        H.Call('mxCmd.c',[H.Lookup('defCodes.cf')]);
        if ArcBinary('IN',v319,v321.V.Deref.V.Field('tags')).V.Truth then begin
          p16([v321.V.Deref.V.Field('addr')]);
        end;
      end
      else begin
        H.Call('mxCmd.c',[H.Lookup('defCodes.cf')]);
      end;
      v337.V.Put(ArcBinary('+',v321.V.Deref.V.Field('seq_co'),v321.V.Deref.V.Field('pw')));
      if ArcBinary('>',v337,Num(0)).V.Truth then begin
        H.Call('mxCmd.li',[v337]);
        H.Call('mxCmd.c',[H.Lookup('defCodes.decs')]);
        H.Call('mxCmd.ePop',[]);
      end;
      if ArcBinary('=',v336.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.functype')).V.Truth then begin
        H.Call('mxCmd.set_depth',[v321.V.Deref.V.Field('depth')]);
        if Bool(ArcBinary('#',H.Lookup('mxCmd.depth'),Num(0)).V.Truth and ArcUnary('NOT',v335).V.Truth).V.Truth then begin
          H.Call('mxCmd.lodfv',[]);
        end;
        H.Call('mxCmd.ePush',[]);
        H.Call('mxGen.STORAGE.NEW.coolSystem.NEW',[v333]);
        StoreValue(v333.V.Deref.V.Field('mode'),Num(7));
        StoreValue(v333.V.Deref.V.Field('tags'),Scalar('BITSET'));
        StoreValue(v333.V.Deref.V.Field('type'),v336.V.Deref.V.Field('type').V.Deref.V.Field('base'));
      end
      else begin
        H.Call('mxCmd.mark_pos',[]);
        Builtin('ASSERT',[ArcBinary('=',H.Lookup('mxCmd.depth'),Num(0))]);
        v333.V.Put(Scalar('ADDRESS'));
      end;
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v336]);
      v334.V.Put(v321);
      v321.V.Put(v321.V.Deref.V.Field('next'));
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v334]);
    end;
    function p338(const A: array of ICell): ICell; { string_cmp }
    var
      v339: ICell;
      v340: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v339:=A[0].V.Clone;
      v340:=A[1].V.Clone;
      if Bool(ArcBinary('#',v339.V.Deref.V.Field('mode'),H.Lookup('mxObj.arr')).V.Truth or ArcUnary('NOT',H.Call('mxObj.Char?',[v339.V.Deref.V.Field('base')])).V.Truth).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if Bool(ArcBinary('#',v340.V.Deref.V.Field('mode'),H.Lookup('mxObj.arr')).V.Truth or ArcUnary('NOT',H.Call('mxObj.Char?',[v340.V.Deref.V.Field('base')])).V.Truth).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if ArcBinary('>',v340.V.Deref.V.Field('size'),v339.V.Deref.V.Field('size')).V.Truth then begin
        H.Call('mxScan.err',[Num(21)]);
      end;
      Exit(Bool(True).V.Clone);
    end;
    function p341(const A: array of ICell): ICell; { param }
    var
      v342: ICell;
      v343: ICell;
      v362: ICell;
      v363: ICell;
      v364: ICell;
      v365: ICell;
      function p344(const A: array of ICell): ICell; { save }
      var
        v345: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v345:=A[0].V.Clone;
        if ArcBinary('=',v321.V.Deref.V.Field('pw'),Num(1)).V.Truth then begin
          H.Call('mxCmd.stot',[]);
        end
        else begin
          H.Call('mxCmd.ssw',[ArcBinary('-',ArcBinary('+',v321.V.Deref.V.Field('pw'),v345),Num(1))]);
          if ArcBinary('<',v345,ArcUnary('-',Num(1))).V.Truth then begin
            H.Call('mxCmd.copt',[]);
          end;
        end;
      end;
      function p346(const A: array of ICell): ICell; { save_high }
      var
        v347: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v347:=A[0].V.Clone;
        if ArcBinary('>',v347,Num(0)).V.Truth then begin
          Exit;
        end;
        H.Call('mxCmd.ssw',[ArcBinary('-',ArcBinary('+',v321.V.Deref.V.Field('pw'),v347),Num(2))]);
        if ArcBinary('<',v347,ArcUnary('-',Num(1))).V.Truth then begin
          H.Call('mxCmd.copt',[]);
        end;
      end;
      function p348(const A: array of ICell): ICell; { save_adr }
      var
        v349: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v349:=A[0].V.Clone;
        if ArcBinary('>',v349,Num(0)).V.Truth then begin
          Exit;
        end;
        H.Call('mxCmd.ssw',[ArcBinary('-',ArcBinary('+',v321.V.Deref.V.Field('pw'),v349),Num(1))]);
        if ArcBinary('<',v349,Num(0)).V.Truth then begin
          H.Call('mxCmd.copt',[]);
        end;
      end;
      function p350(const A: array of ICell): ICell; { char_to_string }
      var
        v351: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v351:=A[0].V.Clone;
        H.Call('mxCmd.lsta',[H.Lookup('mxCmd.pool_ofs')]);
        H.Call('mxCmd.app_word',[v342.V.Deref.V.Field('addr')]);
        if ArcBinary('=',v343.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
          p348([v351]);
          H.Call('mxCmd.li',[Num(1)]);
          p346([v351]);
        end
        else
        if ArcBinary('<=',v351,Num(0)).V.Truth then begin
          p344([v351]);
        end;
      end;
      function p352(const A: array of ICell): ICell; { eval_word_high }
      var
        v353: ICell;
        v354: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v353:=A[0].V.Clone;
        v354:=Scalar('INTEGER');
        if H.Call('mxObj.Char?',[v353]).V.Truth then begin
          H.Call('mxCmd.cADD',[Num(4)]);
          H.Call('mxCmd.cDIV',[Num(4),Bool(False)]);
          H.Call('mxCmd.cADD',[ArcUnary('-',Num(1))]);
        end
        else begin
          v354.V.Put(H.Call('mxObj.tsize',[v353]));
          if ArcBinary('#',v354,Num(1)).V.Truth then begin
            H.Call('mxCmd.cADD',[Num(1)]);
            H.Call('mxCmd.cMUL',[v354]);
            H.Call('mxCmd.cADD',[ArcUnary('-',Num(1))]);
          end;
        end;
      end;
      function p355(const A: array of ICell): ICell; { load_parm_high }
      var
        v356: ICell;
        v357: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v356:=A[0].V.Clone;
        v357:=A[1].V.Clone;
        if ArcBinary('=',v356.V.Deref.V.Field('base'),H.Lookup('mxObj.wordp')).V.Truth then begin
          if ArcBinary('=',v357.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
            p74([v357]);
            p352([v357.V.Deref.V.Field('type').V.Deref.V.Field('base')]);
          end
          else
          if ArcUnary('NOT',H.Call('mxObj.Simple?',[v357.V.Deref.V.Field('type')])).V.Truth then begin
            H.Call('mxCmd.li',[ArcBinary('-',H.Call('mxObj.tsize',[v357.V.Deref.V.Field('type')]),Num(1))]);
          end
          else begin
            H.Call('mxScan.err',[Num(21)]);
          end;
        end
        else
        if ArcBinary('IN',v357.V.Deref.V.Field('type').V.Deref.V.Field('mode'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.arr'),nil),H.Lookup('mxObj.farr'),nil)).V.Truth then begin
          H.Call('mxObj.TypeCmp',[v356.V.Deref.V.Field('base'),v357.V.Deref.V.Field('type').V.Deref.V.Field('base')]);
          p76([v357,Bool(True)]);
        end
        else begin
          H.Call('mxScan.err',[Num(21)]);
        end;
      end;
      function p358(const A: array of ICell): ICell; { dynamic_parm }
      var
        v359: ICell;
        v360: ICell;
        v361: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v359:=A[0].V.Clone;
        v360:=A[1].V.Clone;
        v361:=A[2].V.Clone;
        if ArcBinary('#',v360.V.Deref.V.Field('base'),H.Lookup('mxObj.wordp')).V.Truth then begin
          H.Call('mxObj.TypeCmp',[v360.V.Deref.V.Field('base'),v361.V.Deref.V.Field('type').V.Deref.V.Field('base')]);
        end;
        if ArcBinary('IN',v23,v361.V.Deref.V.Field('tags')).V.Truth then begin
          H.Call('mxCmd.loadword',[v361.V.Deref.V.Field('scope'),v361.V.Deref.V.Field('addr')]);
          p348([v359]);
          H.Call('mxCmd.loadword',[v361.V.Deref.V.Field('scope'),ArcBinary('+',v361.V.Deref.V.Field('addr'),Num(1))]);
        end
        else begin
          p61([v361]);
          if ArcBinary('<=',v359,Num(0)).V.Truth then begin
            H.Call('mxCmd.stot',[]);
            p348([v359]);
            H.Call('mxCmd.lodt',[]);
          end;
        end;
        if ArcBinary('=',v360.V.Deref.V.Field('base'),H.Lookup('mxObj.wordp')).V.Truth then begin
          p352([v361.V.Deref.V.Field('type').V.Deref.V.Field('base')]);
        end;
        p346([v359]);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v342:=A[0].V.Clone;
      v343:=A[1].V.Clone;
      v362:=ArcBinary('-',H.Lookup('mxObj.ARRs'),AddRange(Scalar('BITSET'),H.Lookup('mxObj.dynarr'),nil));
      v363:=Scalar('INTEGER');
      v364:=H.NewValue('mxObj.TypePtr');
      v365:=Scalar('BOOLEAN');
      if ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v342]);
        Exit;
      end;
      v363.V.Put(v343.V.Deref.V.Field('addr'));
      v364.V.Put(v343.V.Deref.V.Field('type'));
      v365.V.Put(ArcBinary('=',v342.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')));
      if ArcBinary('IN',H.Lookup('mxObj.varpar'),v343.V.Deref.V.Field('tags')).V.Truth then begin
        if ArcBinary('IN',H.Lookup('mxObj.RO'),v342.V.Deref.V.Field('tags')).V.Truth then begin
          H.Call('mxScan.err',[Num(29)]);
          H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v342]);
          Exit;
        end;
        if ArcBinary('=',v342.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
          H.Call('mxScan.err',[Num(27)]);
          H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v342]);
          Exit;
        end;
        if ArcUnary('NOT',v365).V.Truth then begin
          p58([v342]);
        end;
      end
      else
      if ArcBinary('=',v342.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
        if Bool(Bool(H.Call('mxObj.Char?',[v342.V.Deref.V.Field('type')]).V.Truth and ArcBinary('IN',v364.V.Deref.V.Field('mode'),v362).V.Truth).V.Truth and H.Call('mxObj.Char?',[v364.V.Deref.V.Field('base')]).V.Truth).V.Truth then begin
          H.Call('mxCmd.pop_const',[]);
          p350([v363]);
          H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v342]);
          Exit;
        end;
      end;
      if ArcBinary('=',v364.V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
        if v365.V.Truth then begin
          p358([v363,v364,v342]);
        end
        else begin
          p348([v363]);
          p355([v364,v342]);
          p346([v363]);
        end;
      end
      else begin
        if v365.V.Truth then begin
          p69([v342]);
        end;
        if ArcBinary('=',v364,H.Lookup('mxObj.wordp')).V.Truth then begin
          H.Call('mxObj.chkSimple',[v342.V.Deref.V.Field('type')]);
        end
        else
        if ArcBinary('=',v342.V.Deref.V.Field('type'),H.Lookup('mxObj.wordp')).V.Truth then begin
          H.Call('mxObj.chkSimple',[v364]);
        end
        else
        if Bool(ArcBinary('=',v364.V.Deref.V.Field('mode'),H.Lookup('mxObj.arr')).V.Truth and ArcBinary('=',v364.V.Deref.V.Field('base'),H.Lookup('mxObj.wordp')).V.Truth).V.Truth then begin
          if Bool(ArcBinary('=',v342.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth or ArcBinary('#',H.Call('mxObj.tsize',[v364]),H.Call('mxObj.tsize',[v342.V.Deref.V.Field('type')])).V.Truth).V.Truth then begin
            H.Call('mxScan.err',[Num(21)]);
          end;
        end
        else
        if ArcBinary('IN',v364.V.Deref.V.Field('mode'),H.Lookup('mxObj.PROCs')).V.Truth then begin
          H.Call('mxObj.ProcCmp',[v364,v342.V.Deref.V.Field('type')]);
        end
        else
        if ArcBinary('IN',H.Lookup('mxObj.varpar'),v343.V.Deref.V.Field('tags')).V.Truth then begin
          H.Call('mxObj.TypeCmp',[v364,v342.V.Deref.V.Field('type')]);
        end
        else
        if Bool(ArcBinary('=',v342.V.Deref.V.Field('mode'),Num(2)).V.Truth and p338([v364,v342.V.Deref.V.Field('type')]).V.Truth).V.Truth then begin
        end
        else begin
          H.Call('mxObj.TypeCmp',[v364,v342.V.Deref.V.Field('type')]);
        end;
        if ArcBinary('<=',v363,Num(0)).V.Truth then begin
          p344([v363]);
        end;
      end;
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v342]);
    end;
    function p367(const A: array of ICell): ICell; { enter_seq }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
        Exit;
      end;
      H.Call('mxCmd.set_point',[v321.V.Deref.V.Field('point1')]);
      StoreValue(v321.V.Deref.V.Field('sdepth'),H.Lookup('mxCmd.depth'));
      if Bool(ArcBinary('=',H.Lookup('mxCmd.depth'),Num(2)).V.Truth and ArcBinary('=',ArcBinary('*',v321.V.Deref.V.Field('tags'),AddRange(AddRange(Scalar('BITSET'),v315,nil),v320,nil)),Scalar('BITSET')).V.Truth).V.Truth then begin
        Builtin('INCL',[v321.V.Deref.V.Field('tags'),v317]);
        H.Call('mxCmd.ePush',[]);
      end
      else begin
        if ArcBinary('>',H.Lookup('mxCmd.depth'),v366).V.Truth then begin
          H.Call('mxCmd.set_depth',[Num(0)]);
        end;
        H.Call('mxCmd.ePush',[]);
        H.Call('mxCmd.ePush',[]);
      end;
    end;
    function p368(const A: array of ICell): ICell; { seq_param }
    var
      v369: ICell;
      v370: ICell;
      v371: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v369:=A[0].V.Clone;
      v370:=A[1].V.Clone;
      v371:=H.NewValue('mxObj.TypePtr');
      if ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v369]);
        Exit;
      end;
      v371.V.Put(v370.V.Deref.V.Field('type').V.Deref.V.Field('base'));
      if Bool(ArcBinary('IN',H.Lookup('mxObj.seqpar'),v369.V.Deref.V.Field('tags')).V.Truth and ArcBinary('=',v321.V.Deref.V.Field('seq_co'),Num(0)).V.Truth).V.Truth then begin
        Builtin('INCL',[v321.V.Deref.V.Field('tags'),v318]);
        H.Call('mxCmd.ePop',[]);
        H.Call('mxCmd.ePop',[]);
        if ArcBinary('IN',v371.V.Deref.V.Field('mode'),H.Lookup('mxObj.PROCs')).V.Truth then begin
          H.Call('mxObj.ProcCmp',[v369.V.Deref.V.Field('type').V.Deref.V.Field('base'),v371]);
        end
        else begin
          H.Call('mxObj.TypeCmp',[v369.V.Deref.V.Field('type').V.Deref.V.Field('base'),v371]);
        end;
        if ArcBinary('IN',H.Lookup('mxObj.varpar'),v370.V.Deref.V.Field('tags')).V.Truth then begin
          if ArcBinary('IN',H.Lookup('mxObj.varpar'),v369.V.Deref.V.Field('tags')).V.Truth then begin
            p58([v369]);
          end
          else begin
            H.Call('mxScan.err',[Num(21)]);
          end;
        end;
        p74([v369]);
      end
      else
      if ArcBinary('IN',v318,v321.V.Deref.V.Field('tags')).V.Truth then begin
        H.Call('mxScan.err',[Num(49)]);
      end
      else begin
        if ArcBinary('IN',H.Lookup('mxObj.varpar'),v370.V.Deref.V.Field('tags')).V.Truth then begin
          if ArcBinary('IN',H.Lookup('mxObj.RO'),v369.V.Deref.V.Field('tags')).V.Truth then begin
            H.Call('mxScan.err',[Num(29)]);
            H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v369]);
            Exit;
          end;
          if ArcBinary('=',v369.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
            H.Call('mxScan.err',[Num(27)]);
            H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v369]);
            Exit;
          end;
          if ArcBinary('#',v369.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
            p58([v369]);
          end;
        end;
        if ArcBinary('=',v371,H.Lookup('mxObj.wordp')).V.Truth then begin
          Builtin('ASSERT',[ArcBinary('#',v369.V.Deref.V.Field('mode'),Num(10))]);
          if ArcBinary('=',v369.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
            p64([v369,Num(0)]);
          end;
        end
        else begin
          if ArcBinary('=',v369.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
            p69([v369]);
          end;
          if ArcBinary('IN',v371.V.Deref.V.Field('mode'),H.Lookup('mxObj.PROCs')).V.Truth then begin
            H.Call('mxObj.ProcCmp',[v369.V.Deref.V.Field('type'),v371]);
          end
          else
          if Bool(ArcBinary('#',v369.V.Deref.V.Field('mode'),Num(2)).V.Truth or ArcUnary('NOT',p338([v371,v369.V.Deref.V.Field('type')])).V.Truth).V.Truth then begin
            H.Call('mxObj.TypeCmp',[v369.V.Deref.V.Field('type'),v371]);
          end;
        end;
        if ArcBinary('IN',v317,v321.V.Deref.V.Field('tags')).V.Truth then begin
          H.Call('mxCmd.stot',[]);
        end
        else
        if ArcBinary('IN',v320,v321.V.Deref.V.Field('tags')).V.Truth then begin
          H.Call('mxCmd.li',[v321.V.Deref.V.Field('seq_co')]);
          H.Call('mxCmd.c',[H.Lookup('defCodes.swap')]);
          H.Call('mxCmd.c',[H.Lookup('defCodes.sxb')]);
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.copt',[]);
        end
        else begin
          H.Call('mxCmd.ssw',[v321.V.Deref.V.Field('seq_co')]);
          H.Call('mxCmd.copt',[]);
        end;
        Builtin('INC',[v321.V.Deref.V.Field('seq_co')]);
      end;
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v369]);
    end;
    function p372(const A: array of ICell): ICell; { end_seq }
    var
      v373: ICell;
      v374: ICell;
      v375: ICell;
      v376: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v373:=Scalar('BOOLEAN');
      v374:=Scalar('INTEGER');
      v375:=Scalar('INTEGER');
      v376:=Scalar('INTEGER');
      if Bool(ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth or ArcBinary('IN',v318,v321.V.Deref.V.Field('tags')).V.Truth).V.Truth then begin
        Exit;
      end;
      if ArcBinary('=',v321.V.Deref.V.Field('seq_co'),Num(0)).V.Truth then begin
        H.Call('mxCmd.li',[CastTo(Scalar('INTEGER'),Scalar('ADDRESS'))]);
        H.Call('mxCmd.li',[ArcUnary('-',Num(1))]);
        Exit;
      end;
      v373.V.Put(ArcBinary('IN',v317,v321.V.Deref.V.Field('tags')));
      if ArcUnary('NOT',v373).V.Truth then begin
        H.Call('mxCmd.undo',[]);
        H.Call('mxCmd.ePop',[]);
      end;
      H.Call('mxCmd.mcode',[]);
      v374.V.Put(v321.V.Deref.V.Field('sdepth'));
      H.Call('mxCmd.set_depth',[Num(0)]);
      v376.V.Put(v321.V.Deref.V.Field('seq_co'));
      if ArcBinary('IN',v320,v321.V.Deref.V.Field('tags')).V.Truth then begin
        v376.V.Put(ArcBinary('DIV',ArcBinary('+',v376,Num(3)),Num(4)));
      end;
      if ArcBinary('IN',v315,v321.V.Deref.V.Field('tags')).V.Truth then begin
        p13([v375]);
        H.Call('mxCmd.alloc',[v376]);
        H.Call('mxCmd.storeword',[H.Lookup('mxCmd.curlevel'),v375]);
        H.Call('mxCmd.insert',[v321.V.Deref.V.Field('point0')]);
      end;
      H.Call('mxCmd.set_depth',[v374]);
      if ArcBinary('IN',v315,v321.V.Deref.V.Field('tags')).V.Truth then begin
        if ArcBinary('>',v374,v366).V.Truth then begin
          H.Call('mxCmd.store',[]);
        end;
        H.Call('mxCmd.loadword',[H.Lookup('mxCmd.curlevel'),v375]);
        H.Call('mxCmd.copt',[]);
        p16([v375]);
      end
      else
      if v373.V.Truth then begin
        H.Call('mxCmd.alloc',[Num(0)]);
      end
      else begin
        H.Call('mxCmd.alloc',[v376]);
        if ArcBinary('>',v374,v366).V.Truth then begin
          H.Call('mxCmd.stofv',[]);
          H.Call('mxCmd.lodt',[]);
        end;
        H.Call('mxCmd.copt',[]);
      end;
      H.Call('mxCmd.insert',[v321.V.Deref.V.Field('point1')]);
      if Bool(ArcUnary('NOT',v373).V.Truth and ArcBinary('>',v374,v366).V.Truth).V.Truth then begin
        H.Call('mxCmd.lodfv',[]);
      end;
      H.Call('mxCmd.set_depth',[ArcBinary('+',v374,Num(1))]);
      H.Call('mxCmd.li',[ArcBinary('-',v321.V.Deref.V.Field('seq_co'),Num(1))]);
      StoreValue(v321.V.Deref.V.Field('seq_co'),v376);
    end;
    function p378(const A: array of ICell): ICell; { enterStandardCall }
    var
      v379: ICell;
      v380: ICell;
      v381: ICell;
      v382: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v379:=A[0].V.Clone;
      v380:=AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxGen._size'),nil),H.Lookup('mxGen._bytes'),nil),H.Lookup('mxGen._bits'),nil),H.Lookup('mxGen._high'),nil),H.Lookup('mxGen._len'),nil);
      v381:=Scalar('ADDRESS');
      v382:=Scalar('INTEGER');
      Builtin('ASSERT',[ArcBinary('=',v379.V.Deref.V.Field('mode'),Num(4))]);
      H.Call('mxGen.STORAGE.NEW.coolSystem.NEW',[v381]);
      StoreValue(v381.V.Deref.V.Field('next'),v377);
      v377.V.Put(v381);
      StoreValue(v381.V.Deref.V.Field('proc'),v379);
      StoreValue(v381.V.Deref.V.Field('p1'),Scalar('ADDRESS'));
      StoreValue(v381.V.Deref.V.Field('p2'),Scalar('ADDRESS'));
      v382.V.Put(v379.V.Deref.V.Field('no'));
      if ArcBinary('=',v382,H.Lookup('mxGen._assert')).V.Truth then begin
        H.Call('mxCmd.mcode',[]);
      end;
      if Bool(ArcBinary('IN',v382,v380).V.Truth or ArcBinary('=',v382,H.Lookup('mxGen._assert')).V.Truth).V.Truth then begin
        H.Call('mxCmd.save_pos',[v381.V.Deref.V.Field('pos')]);
      end;
    end;
    function p383(const A: array of ICell): ICell; { standard_param }
    var
      v384: ICell;
      v385: ICell;
      v386: ICell;
      v387: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v384:=A[0].V.Clone;
      v385:=AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),ArcUnary('-',H.Lookup('mxGen._inc')),nil),ArcUnary('-',H.Lookup('mxGen._dec')),nil),ArcUnary('-',H.Lookup('mxGen._incl')),nil),ArcUnary('-',H.Lookup('mxGen._excl')),nil);
      v386:=AddRange(AddRange(AddRange(Scalar('BITSET'),ArcUnary('-',H.Lookup('mxGen._new')),nil),ArcUnary('-',H.Lookup('mxGen._dispose')),nil),ArcUnary('-',H.Lookup('mxGen._resize')),nil);
      v387:=Scalar('INTEGER');
      v387.V.Put(v377.V.Deref.V.Field('proc').V.Deref.V.Field('no'));
      if ArcBinary('=',v377.V.Deref.V.Field('p1'),Scalar('ADDRESS')).V.Truth then begin
        if ArcBinary('IN',ArcUnary('-',v387),v385).V.Truth then begin
          p58([v384]);
        end
        else
        if ArcBinary('IN',ArcUnary('-',v387),v386).V.Truth then begin
          if ArcBinary('=',v384.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
            if ArcBinary('IN',v23,v384.V.Deref.V.Field('tags')).V.Truth then begin
              H.Call('mxCmd.loadadr',[v384.V.Deref.V.Field('scope'),v384.V.Deref.V.Field('addr')]);
              H.Call('mxCmd.loadadr',[v384.V.Deref.V.Field('scope'),ArcBinary('+',v384.V.Deref.V.Field('addr'),Num(1))]);
            end
            else begin
              p69([v384]);
              H.Call('mxCmd.copt',[]);
              H.Call('mxCmd.cADD',[Num(1)]);
            end;
            if ArcBinary('=',v387,H.Lookup('mxGen._new')).V.Truth then begin
              H.Call('mxCmd.copt',[]);
              H.Call('mxCmd.li',[ArcUnary('-',Num(1))]);
              H.Call('mxCmd.ssw',[Num(0)]);
            end;
          end
          else begin
            p58([v384]);
          end;
        end
        else
        if ArcBinary('=',v387,H.Lookup('mxGen._assert')).V.Truth then begin
          if ArcBinary('=',v384.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
            H.Call('mxCmd.pop_const',[]);
          end
          else begin
            H.Call('mxCmd.logical_not',[Bool(True)]);
            H.Call('mxCmd.mark_pos',[]);
            H.Call('mxCmd.mcode',[]);
          end;
        end;
        StoreValue(v377.V.Deref.V.Field('p1'),v384);
      end
      else begin
        StoreValue(v377.V.Deref.V.Field('p2'),v384);
      end;
    end;
    function p388(const A: array of ICell): ICell; { exitStandardCall }
    var
      v389: ICell;
      v432: ICell;
      function p390(const A: array of ICell): ICell; { procs }
      var
        v391: ICell;
        v392: ICell;
        v393: ICell;
        tmp413: ICell;
        function p394(const A: array of ICell): ICell; { assert }
        var
          v395: ICell;
          v396: ICell;
          v397: ICell;
        begin
          Result:=nil;
          CheckCount(A,2);
          v395:=A[0].V.Clone;
          v396:=A[1].V.Clone;
          v397:=Scalar('INTEGER');
          H.Call('mxObj.TypeCmp',[v395.V.Deref.V.Field('type'),H.Lookup('mxObj.boolp')]);
          if ArcBinary('#',v396,Scalar('ADDRESS')).V.Truth then begin
            H.Call('mxObj.TypeCmp',[v396.V.Deref.V.Field('type'),H.Lookup('mxObj.intp')]);
          end;
          if ArcBinary('#',v395.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
            v397.V.Put(Num(2));
          end
          else begin
            v397.V.Put(Builtin('ORD',[ArcBinary('#',v395.V.Deref.V.Field('addr'),Num(0))]));
          end;
          if Bool(ArcBinary('=',v397,Num(1)).V.Truth and Bool(ArcBinary('=',v396,Scalar('ADDRESS')).V.Truth or ArcBinary('#',v396.V.Deref.V.Field('mode'),Num(2)).V.Truth).V.Truth).V.Truth then begin
            H.Call('mxCmd.resume',[v391.V.Deref.V.Field('pos')]);
          end;
          H.Call('mxCmd.assert',[v397,ArcBinary('=',v396,Scalar('ADDRESS'))]);
          H.Call('mxCmd.release',[v391.V.Deref.V.Field('pos')]);
        end;
        function p398(const A: array of ICell): ICell; { high_to_size }
        var
          v399: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v399:=A[0].V.Clone;
          if H.Call('mxObj.Char?',[v399]).V.Truth then begin
            H.Call('mxCmd.cADD',[Num(4)]);
            H.Call('mxCmd.cDIV',[Num(4),Bool(False)]);
          end
          else begin
            H.Call('mxCmd.cADD',[Num(1)]);
            H.Call('mxCmd.cMUL',[H.Call('mxObj.tsize',[v399])]);
          end;
        end;
        function p400(const A: array of ICell): ICell; { find_resize }
        var
          v401: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v401:=H.NewValue('mxObj.ObjPtr');
          if ArcUnary('NOT',H.Call('mxObj.VisInScope?',[H.Lookup('mxObj.SuperProc').V.Deref.V.Field('head'),H.Call('mxScan.str_id',[TextValue(#82#69#83#73#90#69)]),v401])).V.Truth then begin
            Builtin('ASSERT',[Bool(False)]);
          end;
          H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v391.V.Deref.V.Field('proc')]);
          p52([v391.V.Deref.V.Field('proc'),v401]);
        end;
        function p402(const A: array of ICell): ICell; { call }
        begin
          Result:=nil;
          CheckCount(A,0);
          if ArcBinary('IN',H.Lookup('mxObj.forward'),v391.V.Deref.V.Field('proc').V.Deref.V.Field('tags')).V.Truth then begin
            H.Call('mxScan.err',[Num(69)]);
          end
          else
          if ArcBinary('IN',H.Lookup('mxObj.varpar'),v391.V.Deref.V.Field('proc').V.Deref.V.Field('tags')).V.Truth then begin
            H.Call('mxCmd.loadword',[v391.V.Deref.V.Field('proc').V.Deref.V.Field('scope'),v391.V.Deref.V.Field('proc').V.Deref.V.Field('addr')]);
            H.Call('mxCmd.stot',[]);
            H.Call('mxCmd.c',[H.Lookup('defCodes.cf')]);
          end
          else begin
            H.Call('mxCmd.call',[v391.V.Deref.V.Field('proc').V.Deref.V.Field('scope'),v391.V.Deref.V.Field('proc').V.Deref.V.Field('addr')]);
          end;
        end;
        function p403(const A: array of ICell): ICell; { new_dynarr }
        var
          v404: ICell;
          v405: ICell;
        begin
          Result:=nil;
          CheckCount(A,2);
          v404:=A[0].V.Clone;
          v405:=A[1].V.Clone;
          if ArcBinary('=',v405,Scalar('ADDRESS')).V.Truth then begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.drop')]);
            H.Call('mxCmd.ePop',[]);
            H.Call('mxCmd.li',[CastTo(Scalar('INTEGER'),Scalar('ADDRESS'))]);
            H.Call('mxCmd.ssw',[Num(0)]);
          end
          else
          if Bool(ArcBinary('=',v405.V.Deref.V.Field('mode'),Num(2)).V.Truth and ArcBinary('=',v405.V.Deref.V.Field('addr'),Num(0)).V.Truth).V.Truth then begin
            H.Call('mxObj.TypeCmp',[v405.V.Deref.V.Field('type'),H.Lookup('mxObj.intp')]);
            H.Call('mxCmd.pop_const',[]);
            H.Call('mxCmd.c',[H.Lookup('defCodes.drop')]);
            H.Call('mxCmd.ePop',[]);
            H.Call('mxCmd.li',[CastTo(Scalar('INTEGER'),Scalar('ADDRESS'))]);
            H.Call('mxCmd.ssw',[Num(0)]);
          end
          else begin
            H.Call('mxObj.TypeCmp',[v405.V.Deref.V.Field('type'),H.Lookup('mxObj.intp')]);
            if H.Call('mxObj.Char?',[v404.V.Deref.V.Field('type').V.Deref.V.Field('base')]).V.Truth then begin
              H.Call('mxCmd.li',[Num(1)]);
            end
            else begin
              H.Call('mxCmd.li',[ArcBinary('*',H.Call('mxObj.tsize',[v404.V.Deref.V.Field('type').V.Deref.V.Field('base')]),Num(4))]);
            end;
            p400([]);
            p402([]);
            H.Call('mxCmd.ePop',[]);
            H.Call('mxCmd.ePop',[]);
            H.Call('mxCmd.ePop',[]);
            H.Call('mxCmd.ePop',[]);
          end;
        end;
        function p406(const A: array of ICell): ICell; { dispose_dynarr }
        var
          v407: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v407:=A[0].V.Clone;
          H.Call('mxCmd.li',[Num(0)]);
          if H.Call('mxObj.Char?',[v392.V.Deref.V.Field('type').V.Deref.V.Field('base')]).V.Truth then begin
            H.Call('mxCmd.li',[Num(1)]);
          end
          else begin
            H.Call('mxCmd.li',[ArcBinary('*',H.Call('mxObj.tsize',[v392.V.Deref.V.Field('type').V.Deref.V.Field('base')]),Num(4))]);
          end;
          p400([]);
          p402([]);
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.ePop',[]);
        end;
        function p408(const A: array of ICell): ICell; { check_bit }
        var
          v409: ICell;
          v410: ICell;
          v411: ICell;
          v412: ICell;
        begin
          Result:=nil;
          CheckCount(A,2);
          v409:=A[0].V.Clone;
          v410:=A[1].V.Clone;
          v411:=Scalar('INTEGER');
          v412:=Scalar('INTEGER');
          if ArcBinary('=',v409,H.Lookup('mxObj.bitsetp')).V.Truth then begin
            v411.V.Put(Num(0));
            v412.V.Put(Num(31));
          end
          else begin
            H.Call('mxObj.LoHi',[v409.V.Deref.V.Field('base'),v411,v412]);
          end;
          p91([v410,v411,v412]);
        end;
      begin
        Result:=nil;
        CheckCount(A,3);
        v391:=A[0].V.Clone;
        v392:=A[1].V.Clone;
        v393:=A[2].V.Clone;
        if Bool(ArcBinary('#',v392,Scalar('ADDRESS')).V.Truth and ArcBinary('=',v392.V.Deref.V.Field('mode'),Num(0)).V.Truth).V.Truth then begin
          Exit;
        end;
        tmp413 := v391.V.Deref.V.Field('proc').V.Deref.V.Field('no').V.Clone;
        if Matches(tmp413,H.Lookup('mxGen._inc'),nil) or Matches(tmp413,H.Lookup('mxGen._dec'),nil) then begin
          H.Call('mxObj.chkScalar',[v392.V.Deref.V.Field('type')]);
          if ArcBinary('#',v393,Scalar('ADDRESS')).V.Truth then begin
            H.Call('mxObj.TypeCmp',[v393.V.Deref.V.Field('type'),H.Lookup('mxObj.intp')]);
            H.Call('mxCmd.ePop',[]);
          end;
          if ArcBinary('=',v391.V.Deref.V.Field('proc').V.Deref.V.Field('no'),H.Lookup('mxGen._inc')).V.Truth then begin
            if ArcBinary('=',v393,Scalar('ADDRESS')).V.Truth then begin
              H.Call('mxCmd.c',[H.Lookup('defCodes.inc1')]);
            end
            else begin
              H.Call('mxCmd.c',[H.Lookup('defCodes.inc')]);
            end;
          end
          else
          if ArcBinary('=',v393,Scalar('ADDRESS')).V.Truth then begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.dec1')]);
          end
          else begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.dec')]);
          end;
          H.Call('mxCmd.ePop',[]);
        end else
        if Matches(tmp413,H.Lookup('mxGen._incl'),nil) or Matches(tmp413,H.Lookup('mxGen._excl'),nil) then begin
          if ArcUnary('NOT',ArcBinary('IN',v392.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.SETs'))).V.Truth then begin
            H.Call('mxScan.err',[Num(21)]);
          end
          else begin
            H.Call('mxObj.TypeCmp',[v392.V.Deref.V.Field('type').V.Deref.V.Field('base'),v393.V.Deref.V.Field('type')]);
            if ArcBinary('>=',H.Lookup('mxCmd.CPU'),Num(2)).V.Truth then begin
              p408([v392.V.Deref.V.Field('type'),v393]);
            end;
            if ArcBinary('=',v391.V.Deref.V.Field('proc').V.Deref.V.Field('no'),H.Lookup('mxGen._incl')).V.Truth then begin
              H.Call('mxCmd.c',[H.Lookup('defCodes.incl')]);
            end
            else begin
              H.Call('mxCmd.c',[H.Lookup('defCodes.excl')]);
            end;
          end;
          H.Call('mxCmd.ePop',[]);
          H.Call('mxCmd.ePop',[]);
        end else
        if Matches(tmp413,H.Lookup('mxGen._halt'),nil) then begin
          if ArcBinary('=',v392,Scalar('ADDRESS')).V.Truth then begin
            H.Call('mxCmd.raise',[Num(71)]);
          end
          else begin
            H.Call('mxCmd.ePop',[]);
            H.Call('mxCmd.raise',[Num(77)]);
          end;
        end else
        if Matches(tmp413,H.Lookup('mxGen._assert'),nil) then begin
          p394([v392,v393]);
        end else
        if Matches(tmp413,H.Lookup('mxGen._new'),nil) then begin
          if ArcBinary('=',v392.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.ptr')).V.Truth then begin
            H.Call('mxCmd.li',[H.Call('mxObj.tsize',[v392.V.Deref.V.Field('type').V.Deref.V.Field('base')])]);
            p402([]);
            H.Call('mxCmd.ePop',[]);
            H.Call('mxCmd.ePop',[]);
          end
          else
          if ArcBinary('=',v392.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
            p403([v392,v393]);
          end
          else begin
            H.Call('mxScan.err',[Num(21)]);
          end;
        end else
        if Matches(tmp413,H.Lookup('mxGen._dispose'),nil) then begin
          if ArcBinary('=',v392.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
            p406([v392]);
          end
          else
          if ArcBinary('=',v392.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.ptr')).V.Truth then begin
            H.Call('mxCmd.li',[H.Call('mxObj.tsize',[v392.V.Deref.V.Field('type').V.Deref.V.Field('base')])]);
            p402([]);
            H.Call('mxCmd.ePop',[]);
            H.Call('mxCmd.ePop',[]);
          end
          else begin
            H.Call('mxScan.err',[Num(21)]);
          end;
        end else
        if Matches(tmp413,H.Lookup('mxGen._resize'),nil) then begin
          if ArcBinary('=',v392.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
            H.Call('mxObj.TypeCmp',[v393.V.Deref.V.Field('type'),H.Lookup('mxObj.intp')]);
            if H.Call('mxObj.Char?',[v392.V.Deref.V.Field('type').V.Deref.V.Field('base')]).V.Truth then begin
              H.Call('mxCmd.li',[Num(1)]);
            end
            else begin
              H.Call('mxCmd.li',[ArcBinary('*',H.Call('mxObj.tsize',[v392.V.Deref.V.Field('type').V.Deref.V.Field('base')]),Num(4))]);
            end;
            p402([]);
            H.Call('mxCmd.ePop',[]);
            H.Call('mxCmd.ePop',[]);
            H.Call('mxCmd.ePop',[]);
            H.Call('mxCmd.ePop',[]);
          end
          else begin
            H.Call('mxScan.err',[Num(21)]);
          end;
        end else
        begin
          Builtin('ASSERT',[ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)),ArcBinary('+',Num(256),v391.V.Deref.V.Field('proc').V.Deref.V.Field('no'))]);
        end;
        if ArcBinary('#',v392,Scalar('ADDRESS')).V.Truth then begin
          H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v392]);
        end;
        if ArcBinary('#',v393,Scalar('ADDRESS')).V.Truth then begin
          H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v393]);
        end;
        H.Call('mxCmd.mark_pos',[]);
      end;
      function p414(const A: array of ICell): ICell; { funcs }
      var
        v415: ICell;
        v416: ICell;
        v417: ICell;
        v429: ICell;
        v430: ICell;
        tmp431: ICell;
        function p418(const A: array of ICell): ICell; { high }
        var
          v419: ICell;
          v420: ICell;
          v421: ICell;
          v422: ICell;
          v423: ICell;
        begin
          Result:=nil;
          CheckCount(A,3);
          v419:=A[0].V.Clone;
          v420:=A[1].V.Clone;
          v421:=A[2].V.Clone;
          v422:=Scalar('INTEGER');
          v423:=Scalar('INTEGER');
          if ArcBinary('=',v419.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
            Exit;
          end;
          if ArcBinary('=',v419.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.arr')).V.Truth then begin
            H.Call('mxObj.LoHi',[v419.V.Deref.V.Field('type').V.Deref.V.Field('inx'),v422,v423]);
            if ArcBinary('=',v419.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
              H.Call('mxCmd.pop_const',[]);
            end
            else
            if ArcBinary('#',v419.V.Deref.V.Field('mode'),Num(1)).V.Truth then begin
              p71([v419]);
              H.Call('mxCmd.ePop',[]);
              H.Call('mxCmd.resume',[v421]);
            end;
            StoreValue(v419.V.Deref.V.Field('mode'),Num(2));
            if v420.V.Truth then begin
              StoreValue(v419.V.Deref.V.Field('addr'),ArcBinary('+',ArcBinary('-',v423,v422),Num(1)));
            end
            else begin
              StoreValue(v419.V.Deref.V.Field('addr'),v423);
            end;
            StoreValue(v419.V.Deref.V.Field('type'),v419.V.Deref.V.Field('type').V.Deref.V.Field('inx'));
            H.Call('mxCmd.li',[v419.V.Deref.V.Field('addr')]);
          end
          else
          if ArcBinary('=',v419.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
            p74([v419]);
            if v420.V.Truth then begin
              H.Call('mxCmd.cADD',[Num(1)]);
            end;
            StoreValue(v419.V.Deref.V.Field('mode'),Num(7));
            StoreValue(v419.V.Deref.V.Field('type'),H.Lookup('mxObj.intp'));
            StoreValue(v419.V.Deref.V.Field('tags'),ArcBinary('-',v419.V.Deref.V.Field('tags'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.seqpar'),nil),H.Lookup('mxObj.varpar'),nil)));
          end
          else
          if ArcBinary('=',v419.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
            p64([v419,Num(1)]);
            if v420.V.Truth then begin
              H.Call('mxCmd.cADD',[Num(1)]);
            end;
          end
          else begin
            H.Call('mxScan.err',[Num(28)]);
            StoreValue(v419.V.Deref.V.Field('mode'),Num(0));
          end;
          H.Call('mxCmd.release',[v421]);
        end;
        function p424(const A: array of ICell): ICell; { size }
        var
          v425: ICell;
          v426: ICell;
          v427: ICell;
          v428: ICell;
        begin
          Result:=nil;
          CheckCount(A,3);
          v425:=A[0].V.Clone;
          v426:=A[1].V.Clone;
          v427:=A[2].V.Clone;
          v428:=H.NewValue('mxObj.TypePtr');
          if ArcBinary('=',v425.V.Deref.V.Field('mode'),Num(0)).V.Truth then begin
            H.Call('mxCmd.release',[v427]);
            Exit;
          end;
          if ArcUnary('NOT',ArcBinary('IN',v425.V.Deref.V.Field('type').V.Deref.V.Field('mode'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.farr'),nil),H.Lookup('mxObj.dynarr'),nil))).V.Truth then begin
            if ArcBinary('=',v425.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
              H.Call('mxCmd.pop_const',[]);
            end
            else
            if ArcBinary('#',v425.V.Deref.V.Field('mode'),Num(1)).V.Truth then begin
              p71([v425]);
              H.Call('mxCmd.ePop',[]);
              H.Call('mxCmd.resume',[v427]);
            end;
            StoreValue(v425.V.Deref.V.Field('mode'),Num(2));
            StoreValue(v425.V.Deref.V.Field('addr'),ArcBinary('*',H.Call('mxObj.tsize',[v425.V.Deref.V.Field('type')]),v426));
            StoreValue(v425.V.Deref.V.Field('type'),H.Lookup('mxObj.intp'));
            H.Call('mxCmd.li',[v425.V.Deref.V.Field('addr')]);
          end
          else
          if ArcBinary('=',v425.V.Deref.V.Field('mode'),Num(1)).V.Truth then begin
            H.Call('mxScan.err',[Num(38)]);
            StoreValue(v425.V.Deref.V.Field('mode'),Num(0));
          end
          else begin
            v428.V.Put(v425.V.Deref.V.Field('type').V.Deref.V.Field('base'));
            p76([v425,Bool(True)]);
            if H.Call('mxObj.Char?',[v428]).V.Truth then begin
              if ArcBinary('=',v426,Num(32)).V.Truth then begin
                H.Call('mxCmd.cADD',[Num(1)]);
                H.Call('mxCmd.cMUL',[Num(8)]);
              end
              else
              if ArcBinary('=',v426,Num(4)).V.Truth then begin
                H.Call('mxCmd.cADD',[Num(1)]);
              end
              else
              if ArcBinary('=',v426,Num(1)).V.Truth then begin
                H.Call('mxCmd.cADD',[Num(4)]);
                H.Call('mxCmd.cDIV',[Num(4),Bool(False)]);
              end
              else begin
                Builtin('ASSERT',[Bool(False)]);
              end;
            end
            else begin
              H.Call('mxCmd.cADD',[Num(1)]);
              H.Call('mxCmd.cMUL',[ArcBinary('*',H.Call('mxObj.tsize',[v428]),v426)]);
            end;
          end;
          H.Call('mxCmd.release',[v427]);
        end;
      begin
        Result:=nil;
        CheckCount(A,3);
        v415:=A[0].V.Clone;
        v416:=A[1].V.Clone;
        v417:=A[2].V.Clone;
        v429:=Scalar('INTEGER');
        v430:=Scalar('INTEGER');
        tmp431 := v415.V.Deref.V.Field('proc').V.Deref.V.Field('no').V.Clone;
        if Matches(tmp431,H.Lookup('mxGen._adr'),nil) then begin
          Builtin('EXCL',[v416.V.Deref.V.Field('tags'),H.Lookup('mxObj.RO')]);
          if ArcBinary('=',v416.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth then begin
            p64([v416,Num(0)]);
          end
          else begin
            p58([v416]);
          end;
          StoreValue(v416.V.Deref.V.Field('type'),H.Lookup('mxObj.addrp'));
          StoreValue(v416.V.Deref.V.Field('mode'),Num(7));
        end else
        if Matches(tmp431,H.Lookup('mxGen._ref'),nil) then begin
          if ArcBinary('#',v417.V.Deref.V.Field('mode'),Num(1)).V.Truth then begin
            H.Call('mxScan.err',[Num(19)]);
            StoreValue(v416.V.Deref.V.Field('mode'),Num(0));
            Exit;
          end;
          if ArcBinary('#',v417.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.ptr')).V.Truth then begin
            H.Call('mxScan.err',[Num(51)]);
            StoreValue(v416.V.Deref.V.Field('mode'),Num(0));
            Exit;
          end;
          H.Call('mxObj.TypeCmp',[v416.V.Deref.V.Field('type'),v417.V.Deref.V.Field('type').V.Deref.V.Field('base')]);
          p58([v416]);
          StoreValue(v416.V.Deref.V.Field('type'),v417.V.Deref.V.Field('type'));
        end else
        if Matches(tmp431,H.Lookup('mxGen._abs'),nil) then begin
          if ArcBinary('=',v416.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.real')).V.Truth then begin
            if ArcBinary('=',v416.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
              H.Call('mxCmd.pop_const',[]);
              StoreValue(v416.V.Deref.V.Field('addr'),CastTo(Scalar('INTEGER'),Builtin('ABS',[CastTo(Scalar('REAL'),v416.V.Deref.V.Field('addr'))])));
              H.Call('mxCmd.li',[v416.V.Deref.V.Field('addr')]);
            end
            else begin
              H.Call('mxCmd.c',[H.Lookup('defCodes.fabs')]);
            end;
          end
          else begin
            H.Call('mxObj.TypeCmp',[v416.V.Deref.V.Field('type'),H.Lookup('mxObj.intp')]);
            if ArcBinary('=',v416.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
              H.Call('mxCmd.pop_const',[]);
              StoreValue(v416.V.Deref.V.Field('addr'),Builtin('ABS',[v416.V.Deref.V.Field('addr')]));
              H.Call('mxCmd.li',[v416.V.Deref.V.Field('addr')]);
            end
            else begin
              H.Call('mxCmd.c',[H.Lookup('defCodes.abs')]);
            end;
          end;
          if ArcBinary('=',v416.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.rang')).V.Truth then begin
            StoreValue(v416.V.Deref.V.Field('type'),v416.V.Deref.V.Field('type').V.Deref.V.Field('base'));
          end;
        end else
        if Matches(tmp431,H.Lookup('mxGen._odd'),nil) then begin
          H.Call('mxObj.TypeCmp',[v416.V.Deref.V.Field('type'),H.Lookup('mxObj.intp')]);
          StoreValue(v416.V.Deref.V.Field('type'),H.Lookup('mxObj.boolp'));
          if ArcBinary('=',v416.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
            H.Call('mxCmd.pop_const',[]);
            StoreValue(v416.V.Deref.V.Field('addr'),CastTo(Scalar('INTEGER'),Builtin('ODD',[v416.V.Deref.V.Field('addr')])));
            H.Call('mxCmd.li',[v416.V.Deref.V.Field('addr')]);
          end
          else begin
            H.Call('mxCmd.li',[Num(1)]);
            H.Call('mxCmd.c',[H.Lookup('defCodes.and')]);
            H.Call('mxCmd.ePop',[]);
          end;
        end else
        if Matches(tmp431,H.Lookup('mxGen._ord'),nil) then begin
          H.Call('mxObj.chkScalar',[v416.V.Deref.V.Field('type')]);
          StoreValue(v416.V.Deref.V.Field('type'),H.Lookup('mxObj.intp'));
        end else
        if Matches(tmp431,H.Lookup('mxGen._chr'),nil) then begin
          H.Call('mxObj.chkScalar',[v416.V.Deref.V.Field('type')]);
          StoreValue(v416.V.Deref.V.Field('type'),H.Lookup('mxObj.charp'));
          if ArcBinary('=',v416.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
            if Bool(ArcBinary('<',v416.V.Deref.V.Field('addr'),Num(0)).V.Truth or ArcBinary('>',v416.V.Deref.V.Field('addr'),Num(255)).V.Truth).V.Truth then begin
              H.Call('mxScan.err',[Num(44)]);
            end;
          end
          else begin
            H.Call('mxCmd.li',[Num(255)]);
            H.Call('mxCmd.c',[H.Lookup('defCodes.chkz')]);
            H.Call('mxCmd.ePop',[]);
          end;
        end else
        if Matches(tmp431,H.Lookup('mxGen._cap'),nil) then begin
          H.Call('mxObj.TypeCmp',[v416.V.Deref.V.Field('type'),H.Lookup('mxObj.charp')]);
          StoreValue(v416.V.Deref.V.Field('type'),H.Lookup('mxObj.charp'));
          if ArcBinary('=',v416.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
            H.Call('mxCmd.pop_const',[]);
            StoreValue(v416.V.Deref.V.Field('addr'),CastTo(Scalar('INTEGER'),ArcBinary('-',CastTo(Scalar('BITSET'),v416.V.Deref.V.Field('addr')),AddRange(Scalar('BITSET'),Num(5),nil))));
            H.Call('mxCmd.li',[v416.V.Deref.V.Field('addr')]);
          end
          else begin
            H.Call('mxCmd.li',[CastTo(Scalar('INTEGER'),AddRange(Scalar('BITSET'),Num(5),nil))]);
            H.Call('mxCmd.c',[H.Lookup('defCodes.bic')]);
            H.Call('mxCmd.ePop',[]);
          end;
        end else
        if Matches(tmp431,H.Lookup('mxGen._float'),nil) then begin
          H.Call('mxObj.TypeCmp',[v416.V.Deref.V.Field('type'),H.Lookup('mxObj.intp')]);
          StoreValue(v416.V.Deref.V.Field('type'),H.Lookup('mxObj.realp'));
          if ArcBinary('=',v416.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
            H.Call('mxCmd.pop_const',[]);
            StoreValue(v416.V.Deref.V.Field('addr'),CastTo(Scalar('INTEGER'),H.Call('mxGen.FLOAT',[v416.V.Deref.V.Field('addr')])));
            H.Call('mxCmd.li',[v416.V.Deref.V.Field('addr')]);
          end
          else begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.ffct')]);
            H.Call('mxCmd.b',[Num(0)]);
          end;
        end else
        if Matches(tmp431,H.Lookup('mxGen._trunc'),nil) then begin
          H.Call('mxObj.TypeCmp',[v416.V.Deref.V.Field('type'),H.Lookup('mxObj.realp')]);
          StoreValue(v416.V.Deref.V.Field('type'),H.Lookup('mxObj.intp'));
          if ArcBinary('=',v416.V.Deref.V.Field('mode'),Num(2)).V.Truth then begin
            H.Call('mxCmd.pop_const',[]);
            StoreValue(v416.V.Deref.V.Field('addr'),H.Call('mxGen.TRUNC',[CastTo(Scalar('REAL'),v416.V.Deref.V.Field('addr'))]));
            H.Call('mxCmd.li',[v416.V.Deref.V.Field('addr')]);
          end
          else begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.ffct')]);
            H.Call('mxCmd.b',[Num(1)]);
          end;
        end else
        if Matches(tmp431,H.Lookup('mxGen._min'),nil) or Matches(tmp431,H.Lookup('mxGen._max'),nil) then begin
          if ArcBinary('#',v416.V.Deref.V.Field('mode'),Num(1)).V.Truth then begin
            H.Call('mxScan.err',[Num(22)]);
            StoreValue(v416.V.Deref.V.Field('mode'),Num(0));
            Exit;
          end;
          if ArcBinary('=',v416.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.bitset')).V.Truth then begin
            v429.V.Put(Num(0));
            v430.V.Put(Num(31));
          end
          else
          if ArcBinary('=',v416.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.settype')).V.Truth then begin
            H.Call('mxObj.LoHi',[v416.V.Deref.V.Field('type').V.Deref.V.Field('base'),v429,v430]);
          end
          else begin
            H.Call('mxObj.chkScalar',[v416.V.Deref.V.Field('type')]);
            H.Call('mxObj.LoHi',[v416.V.Deref.V.Field('type'),v429,v430]);
          end;
          if ArcBinary('=',v415.V.Deref.V.Field('proc').V.Deref.V.Field('no'),H.Lookup('mxGen._min')).V.Truth then begin
            StoreValue(v416.V.Deref.V.Field('addr'),v429);
          end
          else begin
            StoreValue(v416.V.Deref.V.Field('addr'),v430);
          end;
          StoreValue(v416.V.Deref.V.Field('mode'),Num(2));
          H.Call('mxCmd.li',[v416.V.Deref.V.Field('addr')]);
        end else
        if Matches(tmp431,H.Lookup('mxGen._high'),nil) then begin
          p418([v416,Bool(False),v415.V.Deref.V.Field('pos')]);
        end else
        if Matches(tmp431,H.Lookup('mxGen._len'),nil) then begin
          p418([v416,Bool(True),v415.V.Deref.V.Field('pos')]);
        end else
        if Matches(tmp431,H.Lookup('mxGen._size'),nil) then begin
          p424([v416,Num(1),v415.V.Deref.V.Field('pos')]);
        end else
        if Matches(tmp431,H.Lookup('mxGen._bytes'),nil) then begin
          p424([v416,Num(4),v415.V.Deref.V.Field('pos')]);
        end else
        if Matches(tmp431,H.Lookup('mxGen._bits'),nil) then begin
          p424([v416,Num(32),v415.V.Deref.V.Field('pos')]);
        end else
        begin
          Builtin('ASSERT',[ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)),ArcBinary('+',Num(256),v415.V.Deref.V.Field('proc').V.Deref.V.Field('no'))]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v389:=A[0];
      v432:=Scalar('ADDRESS');
      v432.V.Put(v377);
      v377.V.Put(v377.V.Deref.V.Field('next'));
      if ArcBinary('>=',v432.V.Deref.V.Field('proc').V.Deref.V.Field('no'),Num(0)).V.Truth then begin
        p414([v432,v432.V.Deref.V.Field('p1'),v432.V.Deref.V.Field('p2')]);
        v389.V.Put(v432.V.Deref.V.Field('p1'));
        if ArcBinary('#',v432.V.Deref.V.Field('p2'),Scalar('ADDRESS')).V.Truth then begin
          H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v432.V.Deref.V.Field('p2')]);
        end;
      end
      else begin
        p390([v432,v432.V.Deref.V.Field('p1'),v432.V.Deref.V.Field('p2')]);
        v389.V.Put(Scalar('ADDRESS'));
      end;
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v432.V.Deref.V.Field('proc')]);
      H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v432]);
    end;
    function p435(const A: array of ICell): ICell; { enterProc }
    var
      v436: ICell;
      v437: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v436:=A[0].V.Clone;
      v437:=Scalar('ADDRESS');
      H.Call('mxGen.STORAGE.NEW.coolSystem.NEW',[v437]);
      StoreValue(v437.V.Deref.V.Field('local_no'),H.Lookup('mxGen.local_no'));
      H.Lookup('mxGen.local_no').V.Put(v1);
      v3.V.Put(H.Lookup('mxGen.local_no'));
      StoreValue(v437.V.Deref.V.Field('on_stack'),v434);
      v434.V.Put(Num(0));
      StoreValue(v437.V.Deref.V.Field('locs_sum'),v4);
      v4.V.Put(Num(0));
      StoreValue(v437.V.Deref.V.Field('max_locs'),v5);
      v5.V.Put(Num(0));
      StoreValue(v437.V.Deref.V.Field('next'),v433);
      v433.V.Put(v437);
      H.Call('mxCmd.enter_proc',[]);
    end;
    function p438(const A: array of ICell): ICell; { exitProc }
    var
      v439: ICell;
      v440: ICell;
      function p441(const A: array of ICell): ICell; { proc_entry }
      var
        v442: ICell;
        v443: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v442:=Scalar('INTEGER');
        v443:=Scalar('INTEGER');
        v442.V.Put(ArcBinary('-',H.Lookup('mxGen.local_no'),v1));
        if Bool(ArcBinary('=',v434,Num(1)).V.Truth and ArcBinary('=',v442,Num(1)).V.Truth).V.Truth then begin
          H.Call('mxCmd.ePush',[]);
          H.Call('mxCmd.stot',[]);
        end
        else begin
          if ArcBinary('>',v434,Num(3)).V.Truth then begin
            H.Call('mxCmd.store',[]);
            Builtin('DEC',[v442,ArcBinary('+',v434,Num(1))]);
            v434.V.Put(Num(0));
          end;
          if ArcBinary('>',v442,Num(0)).V.Truth then begin
            H.Call('mxCmd.c',[H.Lookup('defCodes.entr')]);
            H.Call('mxCmd.b',[v442]);
          end;
          v443.V.Put(v1);
          while ArcBinary('>',v434,Num(0)).V.Truth do begin
            ExCheckpoint;
            H.Call('mxCmd.ePush',[]);
            H.Call('mxCmd.storeword',[H.Lookup('mxCmd.curlevel'),v443]);
            Builtin('INC',[v443]);
            Builtin('DEC',[v434]);
          end;
        end;
        H.Call('mxCmd.save_mcode',[]);
      end;
      function p444(const A: array of ICell): ICell; { restore_context }
      var
        v445: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v445:=Scalar('ADDRESS');
        H.Lookup('mxGen.local_no').V.Put(v433.V.Deref.V.Field('local_no'));
        v3.V.Put(H.Lookup('mxGen.local_no'));
        v434.V.Put(v433.V.Deref.V.Field('on_stack'));
        Builtin('INC',[v5,v4]);
        if ArcBinary('<',v5,v433.V.Deref.V.Field('max_locs')).V.Truth then begin
          v5.V.Put(v433.V.Deref.V.Field('max_locs'));
        end;
        v4.V.Put(v433.V.Deref.V.Field('locs_sum'));
        v445.V.Put(v433);
        v433.V.Put(v445.V.Deref.V.Field('next'));
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v445]);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v439:=A[0].V.Clone;
      v440:=A[1].V.Clone;
      if ArcBinary('=',v439.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.functype')).V.Truth then begin
        H.Call('mxCmd.raise',[Num(70)]);
      end;
      p250([]);
      StoreValue(v6.V.Item(v439.V.Deref.V.Field('addr').V.N),H.Call('mxCmd.out_code_pos',[]));
      p441([]);
      H.Call('mxCmd.exit_proc',[v439.V.Deref.V.Field('addr'),v6.V.Item(v439.V.Deref.V.Field('addr').V.N),v440]);
      p444([]);
      Builtin('ASSERT',[Bool(ArcBinary('=',H.Lookup('mxCmd.depth'),Num(0)).V.Truth or ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth),ArcBinary('+',Num(256),H.Lookup('mxCmd.depth'))]);
    end;
    function p446(const A: array of ICell): ICell; { ProcEqu }
    var
      v447: ICell;
      v448: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v447:=A[0].V.Clone;
      v448:=A[1].V.Clone;
      StoreValue(v6.V.Item(v448.V.Deref.V.Field('addr').V.N),v6.V.Item(v447.V.Deref.V.Field('addr').V.N));
    end;
    function p449(const A: array of ICell): ICell; { enterCodeProc }
    var
      v450: ICell;
      v451: ICell;
      v452: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v450:=A[0].V.Clone;
      v451:=H.NewValue('mxObj.ObjPtr');
      v452:=Scalar('INTEGER');
      Builtin('ASSERT',[ArcBinary('IN',H.Lookup('mxObj.code_proc'),v450.V.Deref.V.Field('tags'))]);
      v451.V.Put(v450.V.Deref.V.Field('type').V.Deref.V.Field('plist'));
      v452.V.Put(Num(0));
      while ArcBinary('#',v451,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v451.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
          Builtin('INC',[v452,Num(2)]);
        end
        else begin
          Builtin('INC',[v452]);
        end;
        if ArcBinary('>',v452,H.Lookup('mxCmd.eStackDepth')).V.Truth then begin
          H.Call('mxScan.err',[Num(71)]);
        end;
        StoreValue(v451.V.Deref.V.Field('addr'),Num(3));
        v451.V.Put(v451.V.Deref.V.Field('next'));
      end;
      H.Call('mxCmd.enter_code_proc',[v450.V.Deref.V.Field('addr')]);
    end;
    function p453(const A: array of ICell): ICell; { exitCodeProc }
    var
      v454: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v454:=A[0].V.Clone;
      Builtin('ASSERT',[ArcBinary('IN',H.Lookup('mxObj.code_proc'),v454.V.Deref.V.Field('tags'))]);
    end;
    function p455(const A: array of ICell): ICell; { code_expr }
    var
      v456: ICell;
      v457: ICell;
      v458: ICell;
      v459: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v456:=A[0].V.Clone;
      v457:=A[1].V.Clone;
      v458:=H.NewValue('mxObj.TypePtr');
      v459:=Scalar('INTEGER');
      p37([v457,v459,v458]);
      H.Call('mxObj.TypeCmp',[v458,H.Lookup('mxObj.intp')]);
      if Bool(ArcBinary('<',v459,Num(0)).V.Truth or ArcBinary('>',v459,Num(255)).V.Truth).V.Truth then begin
        H.Call('mxScan.err',[Num(48)]);
        Exit;
      end;
      H.Call('mxCmd.app_code_expr',[v456.V.Deref.V.Field('addr'),v459]);
    end;
    function p460(const A: array of ICell): ICell; { dclProc }
    var
      v461: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v461:=A[0].V.Clone;
      if ArcBinary('>',H.Lookup('mxGen.proc_no'),Num(255)).V.Truth then begin
        H.Call('mxScan.Fault',[Num(79),TextValue(#208#210#207#195#197#196#213#210)]);
        H.Lookup('mxGen.proc_no').V.Put(Num(0));
      end;
      StoreValue(v461.V.Deref.V.Field('scope'),H.Lookup('mxCmd.curlevel'));
      StoreValue(v461.V.Deref.V.Field('addr'),H.Lookup('mxGen.proc_no'));
      Builtin('INC',[H.Lookup('mxGen.proc_no')]);
    end;
    function p462(const A: array of ICell): ICell; { dclVar }
    var
      v463: ICell;
      v464: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v463:=A[0].V.Clone;
      v464:=H.NewValue('mxObj.TypePtr');
      v464.V.Put(v463.V.Deref.V.Field('type'));
      if Bool(ArcBinary('=',v464.V.Deref.V.Field('mode'),H.Lookup('mxObj.dynarr')).V.Truth or Bool(ArcBinary('=',v464.V.Deref.V.Field('mode'),H.Lookup('mxObj.rec')).V.Truth and ArcBinary('<=',v464.V.Deref.V.Field('size'),Num(2)).V.Truth).V.Truth).V.Truth then begin
        p9([v464.V.Deref.V.Field('size'),v463.V.Deref.V.Field('addr')]);
        Builtin('INCL',[v463.V.Deref.V.Field('tags'),v23]);
      end
      else begin
        p9([Num(1),v463.V.Deref.V.Field('addr')]);
      end;
      StoreValue(v463.V.Deref.V.Field('scope'),H.Lookup('mxCmd.curlevel'));
      p81([v463]);
    end;
    function p465(const A: array of ICell): ICell; { words }
    var
      v466: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v466:=A[0].V.Clone;
      if ArcBinary('=',v466.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
        Exit(Num(2).V.Clone);
      end
      else begin
        Exit(Num(1).V.Clone);
      end;
    end;
    function p467(const A: array of ICell): ICell; { scanParms }
    var
      v468: ICell;
      v469: ICell;
      v470: ICell;
      v471: ICell;
      v472: ICell;
      v473: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v468:=A[0].V.Clone;
      v469:=H.NewValue('coolSystem.QUEUE');
      v470:=Scalar('INTEGER');
      v471:=Scalar('INTEGER');
      v472:=Scalar('INTEGER');
      v473:=Scalar('INTEGER');
      H.Call('coolSystem.lifo',[v469]);
      while ArcBinary('#',v468,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        H.Call('coolSystem.push',[v469,v468]);
        v468.V.Put(v468.V.Deref.V.Field('next'));
      end;
      v472.V.Put(Num(0));
      v473.V.Put(v1);
      while True do begin
        ExCheckpoint;
        if ArcUnary('NOT',H.Call('coolSystem.pop',[v469,v468])).V.Truth then begin
          H.Call('coolSystem.clear',[v469]);
          Exit;
        end;
        v470.V.Put(p465([v468]));
        Builtin('INC',[v472,v470]);
        if ArcBinary('>',v472,Num(5)).V.Truth then begin
          Break;
        end;
        Builtin('INC',[v473,ArcBinary('-',v470,Num(1))]);
        StoreValue(v468.V.Deref.V.Field('addr'),v473);
        Builtin('INC',[v473]);
      end;
      Builtin('ASSERT',[ArcBinary('#',v468,Scalar('ADDRESS'))]);
      v471.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        StoreValue(v468.V.Deref.V.Field('addr'),ArcUnary('-',v471));
        Builtin('INC',[v471,v470]);
        if ArcBinary('>',v471,Num(256)).V.Truth then begin
          H.Call('mxScan.Fault',[Num(79),TextValue(#208#193#210#193#205#197#212#210#207#215)]);
          Break;
        end;
        if ArcUnary('NOT',H.Call('coolSystem.pop',[v469,v468])).V.Truth then begin
          Break;
        end;
        v470.V.Put(p465([v468]));
      end;
      H.Call('coolSystem.clear',[v469]);
    end;
    function p474(const A: array of ICell): ICell; { dclParm }
    var
      v475: ICell;
      v476: ICell;
      v477: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v475:=A[0].V.Clone;
      v476:=A[1].V.Clone;
      v477:=Scalar('INTEGER');
      if ArcBinary('>',v476.V.Deref.V.Field('addr'),Num(0)).V.Truth then begin
        v477.V.Put(p465([v476]));
        Builtin('INC',[H.Lookup('mxGen.local_no'),v477]);
        v3.V.Put(H.Lookup('mxGen.local_no'));
        Builtin('INC',[v434,v477]);
      end;
      StoreValue(v475.V.Deref.V.Field('scope'),H.Lookup('mxCmd.curlevel'));
      StoreValue(v475.V.Deref.V.Field('addr'),v476.V.Deref.V.Field('addr'));
      if Bool(ArcBinary('=',v476.V.Deref.V.Field('tags'),Scalar('BITSET')).V.Truth and ArcUnary('NOT',H.Call('mxObj.Simple?',[v475.V.Deref.V.Field('type')])).V.Truth).V.Truth then begin
        p88([v475]);
      end;
    end;
    function p480(const A: array of ICell): ICell; { append }
    var
      v481: ICell;
      v482: ICell;
      v483: ICell;
      tmp484: Integer;
      tmp485: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v481:=A[0].V.Clone;
      v482:=A[1].V.Clone;
      v483:=Scalar('INTEGER');
      v483.V.Put(Num(0));
      tmp484 := ArcBinary('-',v482,Num(1)).V.N;
      tmp485 := Num(1).V.N;
      while InLoop(v483,tmp484,tmp485) do begin
        ExCheckpoint;
        v478.V.Item(v479.V.N).V.Put(v481.V.Item(v483.V.N));
        Builtin('INC',[v479]);
        Advance(v483,tmp485);
      end;
    end;
    function p486(const A: array of ICell): ICell; { get_access }
    var
      v487: ICell;
      v488: ICell;
      v489: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v487:=A[0];
      v488:=H.NewValue('krSym.access_cu');
      v489:=Scalar('ADDRESS');
      v479.V.Put(Num(0));
      H.Call('mxCmd.save_mcode',[]);
      H.Call('mxGen.STORAGE.NEW.coolSystem.NEW',[v478,ArcBinary('+',ArcBinary('+',ArcBinary('+',Builtin('SIZE',[v488]),H.Lookup('mxCmd.pool_ofs')),ArcBinary('DIV',ArcBinary('+',H.Call('mxCmd.out_code_pos',[]),Num(3)),Num(4))),ArcBinary('*',v8,Num(2)))]);
      v488.V.Field('prc_sz').V.Put(H.Lookup('mxGen.proc_no'));
      v488.V.Field('glo_sz').V.Put(H.Lookup('mxGen.local_no'));
      v488.V.Field('mg_sz').V.Put(v8);
      v488.V.Field('ini_sz').V.Put(H.Call('mxCmd.out_code_pos',[]));
      v488.V.Field('str_sz').V.Put(H.Lookup('mxCmd.pool_ofs'));
      p480([v488,Builtin('SIZE',[v488])]);
      H.Call('mxCmd.write_pool',[Callback(@p480)]);
      H.Call('mxCmd.write_code',[Callback(@p480)]);
      v489.V.Put(v7);
      while ArcBinary('#',v489,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        p480([v489.V.Deref,Num(2)]);
        v489.V.Put(v489.V.Deref.V.Field('next'));
      end;
      StoreValue(v487.V.Deref,v478.V.Deref);
      H.Call('mxGen.STORAGE.NEW.coolSystem.NEW',[v478]);
    end;
    function p490(const A: array of ICell): ICell; { put_access }
    var
      v491: ICell;
      v492: ICell;
      v493: ICell;
      v494: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v491:=A[0].V.Clone;
      v492:=Scalar('ADDRESS');
      v493:=Scalar('INTEGER');
      v494:=Scalar('INTEGER');
      Builtin('ASSERT',[ArcBinary('>=',Builtin('SIZE',[v491]),Builtin('SIZE',[v492.V.Deref]))]);
      v492.V.Put(Builtin('ADR',[v491]));
      H.Call('mxGen.set_counts',[v492.V.Deref.V.Field('prc_sz'),v492.V.Deref.V.Field('glo_sz')]);
      v494.V.Put(ArcBinary('-',v492.V.Deref.V.Field('str_sz'),H.Lookup('mxCmd.pool_ofs')));
      v493.V.Put(ArcBinary('+',Builtin('SIZE',[v492.V.Deref]),H.Lookup('mxCmd.pool_ofs')));
      while ArcBinary('>',v494,Num(0)).V.Truth do begin
        ExCheckpoint;
        H.Call('mxCmd.app_word',[v491.V.Item(v493.V.N)]);
        Builtin('INC',[v493]);
        Builtin('DEC',[v494]);
      end;
    end;
    function p495(const A: array of ICell): ICell; { set_counts }
    var
      v496: ICell;
      v497: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v496:=A[0].V.Clone;
      v497:=A[1].V.Clone;
      H.Lookup('mxGen.proc_no').V.Put(v496);
      H.Lookup('mxGen.local_no').V.Put(v497);
      v3.V.Put(H.Lookup('mxGen.local_no'));
    end;
    function p498(const A: array of ICell): ICell; { extProc }
    var
      v499: ICell;
      v500: ICell;
      v501: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v499:=A[0].V.Clone;
      v500:=A[1].V.Clone;
      v501:=A[2].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',v499.V.Deref.V.Field('mode'),H.Lookup('mxObj.proc'))]);
      StoreValue(v499.V.Deref.V.Field('scope'),ArcUnary('-',v500));
      StoreValue(v499.V.Deref.V.Field('addr'),v501);
    end;
    function p502(const A: array of ICell): ICell; { extVar }
    var
      v503: ICell;
      v504: ICell;
      v505: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v503:=A[0].V.Clone;
      v504:=A[1].V.Clone;
      v505:=A[2].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',v503.V.Deref.V.Field('mode'),H.Lookup('mxObj.vari'))]);
      StoreValue(v503.V.Deref.V.Field('scope'),ArcUnary('-',v504));
      StoreValue(v503.V.Deref.V.Field('addr'),v505);
      if ArcBinary('=',v504,Num(0)).V.Truth then begin
        p81([v503]);
      end;
    end;
    function p506(const A: array of ICell): ICell; { extStruct }
    var
      v507: ICell;
      v508: ICell;
      v509: ICell;
      v510: ICell;
      v511: ICell;
      v512: ICell;
      v513: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v507:=A[0].V.Clone;
      v508:=A[1].V.Clone;
      v509:=A[2].V.Clone;
      v510:=A[3].V.Clone;
      v511:=A[4].V.Clone;
      v512:=Scalar('INTEGER');
      v513:=Scalar('INTEGER');
      StoreValue(v507.V.Deref.V.Field('scope'),ArcUnary('-',v508));
      StoreValue(v507.V.Deref.V.Field('addr'),v509);
      v513.V.Put(H.Call('mxObj.tsize',[v507.V.Deref.V.Field('type')]));
      if ArcBinary('#',v510,v513).V.Truth then begin
        Builtin('ASSERT',[ArcBinary('=',ArcBinary('MOD',v510,Num(4)),Num(0))]);
        v510.V.Put(ArcBinary('DIV',v510,Num(4)));
        Builtin('ASSERT',[ArcBinary('=',v510,v513)]);
      end;
      if ArcBinary('=',v508,Num(0)).V.Truth then begin
        H.Call('mxCmd.put_bytes',[v509,v510,v511]);
      end
      else begin
        v510.V.Put(ArcBinary('*',v510,Num(4)));
        while ArcBinary('>',v510,Num(0)).V.Truth do begin
          ExCheckpoint;
          v512.V.Put(v511.V.Invoke([]));
          Builtin('DEC',[v510]);
        end;
      end;
    end;
    function p514(const A: array of ICell): ICell; { get_struct }
    var
      v515: ICell;
      v516: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v515:=A[0].V.Clone;
      v516:=A[1].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',v515.V.Deref.V.Field('mode'),H.Lookup('mxObj.cons'))]);
      Builtin('ASSERT',[ArcBinary('=',v515.V.Deref.V.Field('scope'),Num(0))]);
      H.Call('mxCmd.iter_bytes',[v515.V.Deref.V.Field('addr'),H.Call('mxObj.tsize',[v515.V.Deref.V.Field('type')]),v516]);
    end;
    function p519(const A: array of ICell): ICell; { save_ext }
    var
      v520: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v520:=A[0].V.Clone;
      H.Call('coolSystem.push',[v518,v520]);
    end;
    function p521(const A: array of ICell): ICell; { write }
    var
      v522: ICell;
      v523: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v522:=A[0].V.Clone;
      v523:=A[1].V.Clone;
      StoreValue(v517.V.Deref.V.Field('buf').V.Field('ADR'),Builtin('ADR',[v522]));
      StoreValue(v517.V.Deref.V.Field('buf').V.Field('HIGH'),ArcBinary('-',Builtin('BYTES',[v522]),Num(1)));
      StoreValue(v517.V.Deref.V.Field('len'),ArcBinary('*',v523,Num(4)));
      v517.V.Deref.V.Field('doio').V.Invoke([v517]).V.Invoke([]);
    end;
    function p524(const A: array of ICell): ICell; { GenCode }
    var
      v525: ICell;
      v526: ICell;
      v527: ICell;
      v528: ICell;
      v529: ICell;
      v530: ICell;
      v545: ICell;
      v546: ICell;
      function p531(const A: array of ICell): ICell; { final }
      var
        v532: ICell;
        v533: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v532:=Scalar('INTEGER');
        v533:=Scalar('INTEGER');
        H.Call('mxCmd.li',[Num(0)]);
        p250([]);
        v6.V.Item(Num(0).V.N).V.Put(H.Call('mxCmd.out_code_pos',[]));
        H.Call('mxCmd.exit_proc',[Num(0),v6.V.Item(Num(0).V.N),v526]);
        H.Call('mxCmd.correct_case_tables',[H.Lookup('mxGen.proc_no')]);
      end;
      function p534(const A: array of ICell): ICell; { write_atrs }
      var
        v535: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v535:=ArcRecord(['vers','def_time','imp_time','str_size','code_size','min_stack','add_stack','glo_size','no_exts','no_proc','no_mg','unused__B','language','mod_tag','unused__E','unused__F'],[Scalar('BITSET'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),ArcVector(Num(0),Num(3),Scalar('CHAR')),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
        v535.V.Field('vers').V.Put(ArcBinary('+',CastTo(Scalar('BITSET'),Num(258)),ArcBinary('>>',CastTo(Scalar('BITSET'),H.Lookup('mxCmd.CPU')),Num(8))));
        v535.V.Field('def_time').V.Put(v527);
        v535.V.Field('imp_time').V.Put(v528);
        v535.V.Field('glo_size').V.Put(ArcBinary('+',H.Lookup('mxGen.local_no'),H.Lookup('mxObj.extNo')));
        v535.V.Field('min_stack').V.Put(Num(0));
        v535.V.Field('add_stack').V.Put(ArcBinary('+',v5,H.Lookup('mxScan.add_stk')));
        v535.V.Field('no_proc').V.Put(H.Lookup('mxGen.proc_no'));
        v535.V.Field('no_exts').V.Put(H.Lookup('mxObj.extNo'));
        v535.V.Field('str_size').V.Put(H.Lookup('mxCmd.pool_ofs'));
        v535.V.Field('code_size').V.Put(ArcBinary('+',v530,H.Lookup('mxGen.proc_no')));
        v535.V.Field('no_mg').V.Put(v8);
        v535.V.Field('unused__B').V.Put(Num(0));
        v535.V.Field('language').V.Put(TextValue(#109#120));
        v535.V.Field('mod_tag').V.Put(v529);
        v535.V.Field('unused__E').V.Put(Num(0));
        v535.V.Field('unused__F').V.Put(Num(0));
        p521([v535,Num(16)]);
      end;
      function p536(const A: array of ICell): ICell; { proc_table }
      var
        v537: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v537:=Scalar('INTEGER');
        v537.V.Put(Num(0));
        while ArcBinary('<',v537,H.Lookup('mxGen.proc_no')).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v6.V.Item(v537.V.N),ArcBinary('*',H.Lookup('mxGen.proc_no'),Num(4))]);
          Builtin('INC',[v537]);
        end;
      end;
      function p538(const A: array of ICell): ICell; { write_ext }
      var
        v539: ICell;
        v540: ICell;
        v541: ICell;
        v542: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v539:=A[0].V.Clone;
        v540:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
        v541:=Scalar('INTEGER');
        v542:=ArcVector(Num(0),Num(0),Scalar('INTEGER'));
        H.Call('mxScan.id_str',[v539.V.Deref.V.Field('id'),v540]);
        v541.V.Put(Num(0));
        while Bool(ArcBinary('<=',v541,Builtin('HIGH',[v540])).V.Truth and ArcBinary('#',v540.V.Item(v541.V.N),Character(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v541]);
        end;
        repeat
          ExCheckpoint;
          v540.V.Item(v541.V.N).V.Put(Character(0));
          Builtin('INC',[v541]);
        until ArcBinary('=',ArcBinary('MOD',v541,Num(4)),Num(0)).V.Truth;
        v542.V.Item(Num(0).V.N).V.Put(v539.V.Deref.V.Field('head').V.Deref.V.Field('ctime'));
        p521([v542,Num(1)]);
        p521([v540,ArcBinary('DIV',v541,Num(4))]);
      end;
      function p543(const A: array of ICell): ICell; { write_externals }
      var
        v544: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v544:=H.NewValue('mxObj.ObjPtr');
        H.Call('coolSystem.lifo',[v518]);
        H.Call('mxObj.iterModules',[Callback(@p519)]);
        while H.Call('coolSystem.pop',[v518,v544]).V.Truth do begin
          ExCheckpoint;
          p538([v544]);
        end;
        H.Call('coolSystem.clear',[v518]);
      end;
    begin
      Result:=nil;
      CheckCount(A,6);
      v525:=A[0].V.Clone;
      v526:=A[1].V.Clone;
      v527:=A[2].V.Clone;
      v528:=A[3].V.Clone;
      v529:=A[4].V.Clone;
      v530:=A[5];
      v545:=ArcVector(Num(0),Num(1),Scalar('INTEGER'));
      v546:=Scalar('ADDRESS');
      p531([]);
      p536([]);
      v530.V.Put(ArcBinary('DIV',ArcBinary('+',H.Call('mxCmd.out_code_pos',[]),Num(3)),Num(4)));
      H.Call('coolSystem.ini',[v517,v525,H.Lookup('coolDefs.code'),H.Lookup('mxScan.io_fault')]);
      if ArcUnary('NOT',v517.V.Deref.V.Field('done')).V.Truth then begin
        Exit;
      end;
      p534([]);
      H.Call('mxCmd.write_pool',[Callback(@p521)]);
      p521([v6,H.Lookup('mxGen.proc_no')]);
      H.Call('mxCmd.write_code',[Callback(@p521)]);
      while ArcBinary('#',v7,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        v546.V.Put(v7);
        v7.V.Put(v546.V.Deref.V.Field('next'));
        v545.V.Item(Num(0).V.N).V.Put(v546.V.Deref.V.Field('ofs'));
        v545.V.Item(Num(1).V.N).V.Put(v546.V.Deref.V.Field('size'));
        p521([v545,Builtin('SIZE',[v545])]);
      end;
      p543([]);
      H.Call('coolSystem.exi',[v517]);
    end;
    function p547(const A: array of ICell): ICell; { Ini }
    var
      v548: ICell;
      v549: ICell;
      v550: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v548:=A[0].V.Clone;
      v549:=A[1].V.Clone;
      v550:=Scalar('INTEGER');
      H.Lookup('mxCmd.CPU').V.Put(v549);
      H.Call('mxCmd.Ini',[]);
      H.Lookup('mxGen.proc_no').V.Put(Num(1));
      v5.V.Put(Num(0));
      v4.V.Put(Num(0));
      v7.V.Put(Scalar('ADDRESS'));
      v8.V.Put(Num(0));
      p308([]);
      v321.V.Put(Scalar('ADDRESS'));
      v377.V.Put(Scalar('ADDRESS'));
      v433.V.Put(Scalar('ADDRESS'));
      v434.V.Put(Num(0));
      H.Lookup('mxGen.local_no').V.Put(v2);
      v3.V.Put(H.Lookup('mxGen.local_no'));
      v550.V.Put(Num(0));
      while Bool(ArcBinary('<=',v550,Builtin('HIGH',[v548])).V.Truth and ArcBinary('#',v548.V.Item(v550.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v550]);
      end;
      Builtin('INC',[v550]);
      while Bool(ArcBinary('<=',v550,Builtin('HIGH',[v548])).V.Truth and ArcBinary('#',ArcBinary('MOD',v550,Num(4)),Num(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v548.V.Item(v550.V.N).V.Put(Character(0));
        Builtin('INC',[v550]);
      end;
      if ArcBinary('#',H.Call('mxCmd.app_str',[v548,v550]),Num(0)).V.Truth then begin
        Builtin('ASSERT',[Bool(False)]);
      end;
    end;
    function p551(const A: array of ICell): ICell; { Exi }
    var
      v552: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v552:=Scalar('ADDRESS');
      while ArcBinary('#',v7,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        v552.V.Put(v7);
        v7.V.Put(v552.V.Deref.V.Field('next'));
        H.Call('mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE',[v552]);
      end;
      p309([]);
      H.Call('mxCmd.Exi',[]);
    end;
    function p553(const A: array of ICell): ICell; { cpu }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(H.Lookup('mxCmd.CPU').V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Num(4);
    v2:=Num(2);
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=ArcVector(Num(0),Num(255),Scalar('INTEGER'));
    v7:=Scalar('ADDRESS');
    v8:=Scalar('INTEGER');
    v22:=ArcBinary('+',H.Lookup('mxObj.ARRs'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.invtype'),nil),H.Lookup('mxObj.dynarr'),nil));
    v23:=H.Lookup('mxObj.direct');
    v24:=ArcBinary('+',H.Lookup('mxObj.private'),Num(0));
    v95:=AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.rang'),nil),H.Lookup('mxObj.enum'),nil);
    v172:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
    v173:=Scalar('INTEGER');
    v226:=Num(16);
    v227:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(13),Character(13),Character(13),Character(13),Character(13),Character(13),Character(13),Character(13),Character(13),Character(13),Character(13),Character(13),Character(13),Character(13),Character(13),Character(13),Character(2),Character(2),Character(63),Character(2),Character(2),Character(2),Character(2),Character(4),Character(4),Character(4),Character(4),Character(7),Character(5),Character(1),Character(1),Character(4),Character(2),Character(2),Character(63),Character(2),Character(2),Character(2),Character(2),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(2),Character(2),Character(63),Character(2),Character(2),Character(2),Character(2),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(2),Character(2),Character(0),Character(63),Character(63),Character(10),Character(10),Character(8),Character(63),Character(63),Character(8),Character(8),Character(8),Character(63),Character(63),Character(63),Character(11),Character(11),Character(63),Character(11),Character(11),Character(11),Character(11),Character(9),Character(63),Character(63),Character(9),Character(9),Character(9),Character(63),Character(63),Character(63),Character(2),Character(2),Character(63),Character(2),Character(2),Character(2),Character(2),Character(4),Character(4),Character(4),Character(4),Character(7),Character(5),Character(1),Character(1),Character(4),Character(12),Character(12),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(2),Character(2),Character(63),Character(2),Character(2),Character(2),Character(2),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(2),Character(2),Character(63),Character(2),Character(2),Character(2),Character(2),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(2),Character(2),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(6),Character(6),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(6),Character(6),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(2),Character(2),Character(0),Character(63),Character(63),Character(10),Character(10),Character(8),Character(63),Character(63),Character(8),Character(8),Character(8),Character(63),Character(63),Character(63),Character(3),Character(3),Character(63),Character(3),Character(3),Character(3),Character(3),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(3),Character(3),Character(63),Character(3),Character(3),Character(3),Character(3),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(3),Character(3),Character(63),Character(3),Character(3),Character(3),Character(3),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63),Character(63)]);
    v279:=H.NewValue('mxObj.TypePtr');
    v280:=H.NewValue('coolSystem.QUEUE');
    v294:=H.NewValue('mxObj.TypePtr');
    v295:=H.NewValue('coolSystem.QUEUE');
    v315:=Num(0);
    v316:=Num(1);
    v317:=Num(2);
    v318:=Num(3);
    v319:=Num(4);
    v320:=Num(5);
    v321:=Scalar('ADDRESS');
    v366:=Num(1);
    v377:=Scalar('ADDRESS');
    v433:=Scalar('ADDRESS');
    v434:=Scalar('INTEGER');
    v478:=H.NewValue('mxGen.WORDs');
    v479:=Scalar('INTEGER');
    v517:=H.NewValue('coolDefs.io_ptr');
    v518:=H.NewValue('coolSystem.QUEUE');
    if Entry='new_var' then Exit(p9(Args));
    if Entry='temp_var' then Exit(p13(Args));
    if Entry='del_var' then Exit(p16(Args));
    if Entry='glo_alloc' then Exit(p18(Args));
    if Entry='loadconst' then Exit(p25(Args));
    if Entry='gen_const' then Exit(p27(Args));
    if Entry='gen_string' then Exit(p31(Args));
    if Entry='constexpr' then Exit(p37(Args));
    if Entry='const_dcl' then Exit(p41(Args));
    if Entry='get_type' then Exit(p44(Args));
    if Entry='type?' then Exit(p47(Args));
    if Entry='standard_proc' then Exit(p49(Args));
    if Entry='genObj' then Exit(p52(Args));
    if Entry='load_var_val' then Exit(p56(Args));
    if Entry='var_adr' then Exit(p58(Args));
    if Entry='load_dynamic_pair' then Exit(p61(Args));
    if Entry='load_dynamic_attr' then Exit(p64(Args));
    if Entry='load_dynarr' then Exit(p69(Args));
    if Entry='load_value' then Exit(p71(Args));
    if Entry='load_farr_high' then Exit(p74(Args));
    if Entry='eval_high' then Exit(p76(Args));
    if Entry='AllotVar' then Exit(p81(Args));
    if Entry='copyParm' then Exit(p88(Args));
    if Entry='range_check0' then Exit(p91(Args));
    if Entry='range_check' then Exit(p96(Args));
    if Entry='access' then Exit(p101(Args));
    if Entry='deref' then Exit(p107(Args));
    if Entry='index0' then Exit(p111(Args));
    if Entry='index1' then Exit(p116(Args));
    if Entry='assign0' then Exit(p132(Args));
    if Entry='assign1' then Exit(p134(Args));
    if Entry='SetCmp' then Exit(p151(Args));
    if Entry='enterset' then Exit(p156(Args));
    if Entry='setelem' then Exit(p158(Args));
    if Entry='setrange' then Exit(p161(Args));
    if Entry='exitset' then Exit(p170(Args));
    if Entry='create_open_array' then Exit(p174(Args));
    if Entry='close_open_array' then Exit(p177(Args));
    if Entry='app_elem' then Exit(p181(Args));
    if Entry='constop' then Exit(p187(Args));
    if Entry='relop' then Exit(p208(Args));
    if Entry='stringop' then Exit(p212(Args));
    if Entry='addop' then Exit(p219(Args));
    if Entry='intmul' then Exit(p222(Args));
    if Entry='apply' then Exit(p228(Args));
    if Entry='applyNOT' then Exit(p236(Args));
    if Entry='applyNEG' then Exit(p238(Args));
    if Entry='typetransfer' then Exit(p244(Args));
    if Entry='boolexpr' then Exit(p247(Args));
    if Entry='return' then Exit(p250(Args));
    if Entry='freturn' then Exit(p251(Args));
    if Entry='enterloop' then Exit(p254(Args));
    if Entry='endloop' then Exit(p255(Args));
    if Entry='exitloop' then Exit(p256(Args));
    if Entry='enterwhile' then Exit(p257(Args));
    if Entry='do' then Exit(p258(Args));
    if Entry='endwhile' then Exit(p260(Args));
    if Entry='repeat' then Exit(p261(Args));
    if Entry='until' then Exit(p262(Args));
    if Entry='if' then Exit(p264(Args));
    if Entry='else' then Exit(p266(Args));
    if Entry='endif' then Exit(p267(Args));
    if Entry='entercond' then Exit(p268(Args));
    if Entry='exitcond' then Exit(p271(Args));
    if Entry='mark' then Exit(p275(Args));
    if Entry='goto' then Exit(p277(Args));
    if Entry='enterfor' then Exit(p281(Args));
    if Entry='for_from' then Exit(p285(Args));
    if Entry='for_to' then Exit(p287(Args));
    if Entry='for_step' then Exit(p289(Args));
    if Entry='for_do' then Exit(p291(Args));
    if Entry='endfor' then Exit(p292(Args));
    if Entry='entercase' then Exit(p296(Args));
    if Entry='caselabel' then Exit(p299(Args));
    if Entry='caserange' then Exit(p301(Args));
    if Entry='exitvariant' then Exit(p304(Args));
    if Entry='elsecase' then Exit(p305(Args));
    if Entry='endcase' then Exit(p306(Args));
    if Entry='mark_pos' then Exit(p307(Args));
    if Entry='ini_structs' then Exit(p308(Args));
    if Entry='exi_structs' then Exit(p309(Args));
    if Entry='enterwith' then Exit(p310(Args));
    if Entry='endwith' then Exit(p313(Args));
    if Entry='enterProcCall' then Exit(p322(Args));
    if Entry='exitProcCall' then Exit(p332(Args));
    if Entry='string_cmp' then Exit(p338(Args));
    if Entry='param' then Exit(p341(Args));
    if Entry='enter_seq' then Exit(p367(Args));
    if Entry='seq_param' then Exit(p368(Args));
    if Entry='end_seq' then Exit(p372(Args));
    if Entry='enterStandardCall' then Exit(p378(Args));
    if Entry='standard_param' then Exit(p383(Args));
    if Entry='exitStandardCall' then Exit(p388(Args));
    if Entry='enterProc' then Exit(p435(Args));
    if Entry='exitProc' then Exit(p438(Args));
    if Entry='ProcEqu' then Exit(p446(Args));
    if Entry='enterCodeProc' then Exit(p449(Args));
    if Entry='exitCodeProc' then Exit(p453(Args));
    if Entry='code_expr' then Exit(p455(Args));
    if Entry='dclProc' then Exit(p460(Args));
    if Entry='dclVar' then Exit(p462(Args));
    if Entry='words' then Exit(p465(Args));
    if Entry='scanParms' then Exit(p467(Args));
    if Entry='dclParm' then Exit(p474(Args));
    if Entry='append' then Exit(p480(Args));
    if Entry='get_access' then Exit(p486(Args));
    if Entry='put_access' then Exit(p490(Args));
    if Entry='set_counts' then Exit(p495(Args));
    if Entry='extProc' then Exit(p498(Args));
    if Entry='extVar' then Exit(p502(Args));
    if Entry='extStruct' then Exit(p506(Args));
    if Entry='get_struct' then Exit(p514(Args));
    if Entry='save_ext' then Exit(p519(Args));
    if Entry='write' then Exit(p521(Args));
    if Entry='GenCode' then Exit(p524(Args));
    if Entry='Ini' then Exit(p547(Args));
    if Entry='Exi' then Exit(p551(Args));
    if Entry='cpu' then Exit(p553(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['coolDefs.code']);
  H.Require(['coolDefs.io_ptr']);
  H.Require(['coolSystem.QUEUE']);
  H.Require(['coolSystem.clear']);
  H.Require(['coolSystem.exi']);
  H.Require(['coolSystem.ini']);
  H.Require(['coolSystem.lifo']);
  H.Require(['coolSystem.pop']);
  H.Require(['coolSystem.push']);
  H.Require(['coolSystem.xprint']);
  H.Require(['defCodes.abs']);
  H.Require(['defCodes.and']);
  H.Require(['defCodes.bic']);
  H.Require(['defCodes.bit']);
  H.Require(['defCodes.cf']);
  H.Require(['defCodes.chk']);
  H.Require(['defCodes.chkz']);
  H.Require(['defCodes.dec']);
  H.Require(['defCodes.dec1']);
  H.Require(['defCodes.decs']);
  H.Require(['defCodes.drop']);
  H.Require(['defCodes.entr']);
  H.Require(['defCodes.excl']);
  H.Require(['defCodes.fabs']);
  H.Require(['defCodes.ffct']);
  H.Require(['defCodes.fneg']);
  H.Require(['defCodes.inc']);
  H.Require(['defCodes.inc1']);
  H.Require(['defCodes.incl']);
  H.Require(['defCodes.lpc']);
  H.Require(['defCodes.lxb']);
  H.Require(['defCodes.lxw']);
  H.Require(['defCodes.neg']);
  H.Require(['defCodes.or']);
  H.Require(['defCodes.pdx']);
  H.Require(['defCodes.shr']);
  H.Require(['defCodes.swap']);
  H.Require(['defCodes.sxb']);
  H.Require(['defCodes.sxw']);
  H.Require(['krSym.access_cu']);
  H.Require(['mxCmd.CPU']);
  H.Require(['mxCmd.Exi']);
  H.Require(['mxCmd.Ini']);
  H.Require(['mxCmd.POINT']);
  H.Require(['mxCmd.POSITION']);
  H.Require(['mxCmd.alloc']);
  H.Require(['mxCmd.app_code_expr']);
  H.Require(['mxCmd.app_str']);
  H.Require(['mxCmd.app_word']);
  H.Require(['mxCmd.assert']);
  H.Require(['mxCmd.b']);
  H.Require(['mxCmd.bin_op']);
  H.Require(['mxCmd.c']);
  H.Require(['mxCmd.cADD']);
  H.Require(['mxCmd.cDIV']);
  H.Require(['mxCmd.cMOD']);
  H.Require(['mxCmd.cMUL']);
  H.Require(['mxCmd.call']);
  H.Require(['mxCmd.caselabel']);
  H.Require(['mxCmd.caserange']);
  H.Require(['mxCmd.check_nil']);
  H.Require(['mxCmd.check_overflow']);
  H.Require(['mxCmd.comp0']);
  H.Require(['mxCmd.copt']);
  H.Require(['mxCmd.copy_farr']);
  H.Require(['mxCmd.copy_struct']);
  H.Require(['mxCmd.correct_case_tables']);
  H.Require(['mxCmd.curlevel']);
  H.Require(['mxCmd.depth']);
  H.Require(['mxCmd.do']);
  H.Require(['mxCmd.ePop']);
  H.Require(['mxCmd.ePush']);
  H.Require(['mxCmd.eStackDepth']);
  H.Require(['mxCmd.else']);
  H.Require(['mxCmd.elsecase']);
  H.Require(['mxCmd.endcase']);
  H.Require(['mxCmd.endfor']);
  H.Require(['mxCmd.endif']);
  H.Require(['mxCmd.endloop']);
  H.Require(['mxCmd.endwhile']);
  H.Require(['mxCmd.enter_code_proc']);
  H.Require(['mxCmd.enter_proc']);
  H.Require(['mxCmd.entercase']);
  H.Require(['mxCmd.entercond']);
  H.Require(['mxCmd.enterfor']);
  H.Require(['mxCmd.enterloop']);
  H.Require(['mxCmd.enterwhile']);
  H.Require(['mxCmd.exit_proc']);
  H.Require(['mxCmd.exitcond']);
  H.Require(['mxCmd.exitloop']);
  H.Require(['mxCmd.exitvariant']);
  H.Require(['mxCmd.for_do']);
  H.Require(['mxCmd.for_from']);
  H.Require(['mxCmd.for_step']);
  H.Require(['mxCmd.for_to']);
  H.Require(['mxCmd.get_byte']);
  H.Require(['mxCmd.get_word']);
  H.Require(['mxCmd.getbase']);
  H.Require(['mxCmd.goto']);
  H.Require(['mxCmd.if']);
  H.Require(['mxCmd.insert']);
  H.Require(['mxCmd.insert_code_proc']);
  H.Require(['mxCmd.iter_bytes']);
  H.Require(['mxCmd.li']);
  H.Require(['mxCmd.loadadr']);
  H.Require(['mxCmd.loadconst']);
  H.Require(['mxCmd.loadword']);
  H.Require(['mxCmd.lodfv']);
  H.Require(['mxCmd.lodt']);
  H.Require(['mxCmd.logical_not']);
  H.Require(['mxCmd.lsta']);
  H.Require(['mxCmd.lsw']);
  H.Require(['mxCmd.lxa']);
  H.Require(['mxCmd.mark']);
  H.Require(['mxCmd.mark_pos']);
  H.Require(['mxCmd.mask_overflow']);
  H.Require(['mxCmd.mcode']);
  H.Require(['mxCmd.move']);
  H.Require(['mxCmd.out_code_pos']);
  H.Require(['mxCmd.pool_ofs']);
  H.Require(['mxCmd.pop_const']);
  H.Require(['mxCmd.put_bytes']);
  H.Require(['mxCmd.raise']);
  H.Require(['mxCmd.release']);
  H.Require(['mxCmd.repeat']);
  H.Require(['mxCmd.resume']);
  H.Require(['mxCmd.return']);
  H.Require(['mxCmd.save_mcode']);
  H.Require(['mxCmd.save_pos']);
  H.Require(['mxCmd.set_depth']);
  H.Require(['mxCmd.set_point']);
  H.Require(['mxCmd.ssw']);
  H.Require(['mxCmd.stofv']);
  H.Require(['mxCmd.store']);
  H.Require(['mxCmd.storeword']);
  H.Require(['mxCmd.stot']);
  H.Require(['mxCmd.string_cmp']);
  H.Require(['mxCmd.undo']);
  H.Require(['mxCmd.until']);
  H.Require(['mxCmd.write_code']);
  H.Require(['mxCmd.write_pool']);
  H.Require(['mxGen.BITS']);
  H.Require(['mxGen.FLOAT']);
  H.Require(['mxGen.GET_BYTE']);
  H.Require(['mxGen.Obj']);
  H.Require(['mxGen.PUT_BYTE']);
  H.Require(['mxGen.PUT_XREF']);
  H.Require(['mxGen.STORAGE.DISPOSE.coolSystem.DISPOSE']);
  H.Require(['mxGen.STORAGE.NEW.coolSystem.NEW']);
  H.Require(['mxGen.TRUNC']);
  H.Require(['mxGen.WORDs']);
  H.Require(['mxGen._abs']);
  H.Require(['mxGen._adr']);
  H.Require(['mxGen._assert']);
  H.Require(['mxGen._bits']);
  H.Require(['mxGen._bytes']);
  H.Require(['mxGen._cap']);
  H.Require(['mxGen._chr']);
  H.Require(['mxGen._dec']);
  H.Require(['mxGen._dispose']);
  H.Require(['mxGen._excl']);
  H.Require(['mxGen._float']);
  H.Require(['mxGen._halt']);
  H.Require(['mxGen._high']);
  H.Require(['mxGen._inc']);
  H.Require(['mxGen._incl']);
  H.Require(['mxGen._len']);
  H.Require(['mxGen._max']);
  H.Require(['mxGen._min']);
  H.Require(['mxGen._new']);
  H.Require(['mxGen._odd']);
  H.Require(['mxGen._ord']);
  H.Require(['mxGen._ref']);
  H.Require(['mxGen._resize']);
  H.Require(['mxGen._size']);
  H.Require(['mxGen._trunc']);
  H.Require(['mxGen.call_rec']);
  H.Require(['mxGen.context_rec']);
  H.Require(['mxGen.global_rec']);
  H.Require(['mxGen.local_no']);
  H.Require(['mxGen.proc_no']);
  H.Require(['mxGen.scall_rec']);
  H.Require(['mxGen.set_counts']);
  H.Require(['mxObj.ARRs']);
  H.Require(['mxObj.Any']);
  H.Require(['mxObj.AsgCmp']);
  H.Require(['mxObj.Char?']);
  H.Require(['mxObj.DYNs']);
  H.Require(['mxObj.INTs']);
  H.Require(['mxObj.Ilg']);
  H.Require(['mxObj.LoHi']);
  H.Require(['mxObj.ObjPtr']);
  H.Require(['mxObj.PROCs']);
  H.Require(['mxObj.PTRs']);
  H.Require(['mxObj.ProcCmp']);
  H.Require(['mxObj.RO']);
  H.Require(['mxObj.SETs']);
  H.Require(['mxObj.Simple?']);
  H.Require(['mxObj.SuperProc']);
  H.Require(['mxObj.TypeCmp']);
  H.Require(['mxObj.TypeMode']);
  H.Require(['mxObj.TypePtr']);
  H.Require(['mxObj.VisInScope']);
  H.Require(['mxObj.VisInScope?']);
  H.Require(['mxObj.addr']);
  H.Require(['mxObj.addrp']);
  H.Require(['mxObj.arr']);
  H.Require(['mxObj.bitset']);
  H.Require(['mxObj.bitsetp']);
  H.Require(['mxObj.bool']);
  H.Require(['mxObj.boolp']);
  H.Require(['mxObj.char']);
  H.Require(['mxObj.charp']);
  H.Require(['mxObj.chkScalar']);
  H.Require(['mxObj.chkSimple']);
  H.Require(['mxObj.code_proc']);
  H.Require(['mxObj.cons']);
  H.Require(['mxObj.direct']);
  H.Require(['mxObj.dynarr']);
  H.Require(['mxObj.econs']);
  H.Require(['mxObj.enum']);
  H.Require(['mxObj.extNo']);
  H.Require(['mxObj.farr']);
  H.Require(['mxObj.field']);
  H.Require(['mxObj.forward']);
  H.Require(['mxObj.functype']);
  H.Require(['mxObj.hidden']);
  H.Require(['mxObj.int']);
  H.Require(['mxObj.intp']);
  H.Require(['mxObj.inv']);
  H.Require(['mxObj.invtype']);
  H.Require(['mxObj.iterModules']);
  H.Require(['mxObj.modul']);
  H.Require(['mxObj.private']);
  H.Require(['mxObj.proc']);
  H.Require(['mxObj.ptr']);
  H.Require(['mxObj.rang']);
  H.Require(['mxObj.real']);
  H.Require(['mxObj.realp']);
  H.Require(['mxObj.rec']);
  H.Require(['mxObj.seqpar']);
  H.Require(['mxObj.settype']);
  H.Require(['mxObj.std_proc']);
  H.Require(['mxObj.tsize']);
  H.Require(['mxObj.typ']);
  H.Require(['mxObj.vari']);
  H.Require(['mxObj.varpar']);
  H.Require(['mxObj.wordp']);
  H.Require(['mxScan.Fault']);
  H.Require(['mxScan.add_stk']);
  H.Require(['mxScan.div']);
  H.Require(['mxScan.equ']);
  H.Require(['mxScan.err']);
  H.Require(['mxScan.geq']);
  H.Require(['mxScan.gtr']);
  H.Require(['mxScan.id_str']);
  H.Require(['mxScan.in']);
  H.Require(['mxScan.io_fault']);
  H.Require(['mxScan.leq']);
  H.Require(['mxScan.lss']);
  H.Require(['mxScan.minus']);
  H.Require(['mxScan.mod']);
  H.Require(['mxScan.neq']);
  H.Require(['mxScan.noErrors']);
  H.Require(['mxScan.opts']);
  H.Require(['mxScan.plus']);
  H.Require(['mxScan.rem']);
  H.Require(['mxScan.rol']);
  H.Require(['mxScan.ror']);
  H.Require(['mxScan.slash']);
  H.Require(['mxScan.str_id']);
  H.Require(['mxScan.times']);
  Result:=Main([]);
end;
end.
