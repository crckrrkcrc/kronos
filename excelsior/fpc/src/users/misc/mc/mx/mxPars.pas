unit mxPars;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { mxPars }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v9: ICell;
    v108: ICell;
    v258: ICell;
    function p4(const A: array of ICell): ICell; { CheckGet }
    var
      v5: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v5:=A[0].V.Clone;
      if ArcBinary('#',H.Lookup('mxScan.sy'),v5).V.Truth then begin
        H.Call('mxScan.expc',[v5]);
      end;
      H.Call('mxScan.GetSy',[]);
    end;
    function p6(const A: array of ICell): ICell; { SkipTo }
    var
      v7: ICell;
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v7:=A[0];
      v8:=Scalar('INTEGER');
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.end')).V.Truth then begin
          Exit;
        end;
        v8.V.Put(Num(0));
        while Bool(ArcBinary('<=',v8,Builtin('HIGH',[v7])).V.Truth and ArcBinary('#',v7.V.Item(v8.V.N),H.Lookup('mxScan.sy')).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v8]);
        end;
        if ArcBinary('<=',v8,Builtin('HIGH',[v7])).V.Truth then begin
          Exit;
        end;
        H.Call('mxScan.GetSy',[]);
      end;
    end;
    function p10(const A:array of ICell):ICell; forward;
    function p11(const A: array of ICell): ICell; { qualident }
    var
      v12: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v12:=A[0];
      if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
        H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
        v12.V.Put(H.Lookup('mxObj.Ilg'));
        Exit;
      end;
      v12.V.Put(H.Call('mxObj.Vis',[H.Lookup('mxScan.Id')]));
      H.Call('mxScan.GetSy',[]);
      while Bool(ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.period')).V.Truth and ArcBinary('=',v12.V.Deref.V.Field('mode'),H.Lookup('mxObj.modul')).V.Truth).V.Truth do begin
        ExCheckpoint;
        H.Call('mxScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
          H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
          Exit;
        end;
        v12.V.Put(H.Call('mxObj.VisInScope',[v12.V.Deref.V.Field('head'),H.Lookup('mxScan.Id')]));
        H.Call('mxScan.GetSy',[]);
      end;
    end;
    function p13(const A: array of ICell): ICell; { vis_in_with? }
    var
      v14: ICell;
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v14:=A[0];
      v15:=H.NewValue('mxObj.ObjPtr');
      v15.V.Put(v9);
      while ArcBinary('#',v15,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if Bool(ArcBinary('=',v15.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.rec')).V.Truth and H.Call('mxObj.VisInScope?',[v15.V.Deref.V.Field('type').V.Deref.V.Field('head'),H.Lookup('mxScan.Id'),v14]).V.Truth).V.Truth then begin
          v14.V.Put(v15);
          Exit(Bool(True).V.Clone);
        end;
        v15.V.Put(v15.V.Deref.V.Field('next'));
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p16(const A: array of ICell): ICell; { designator }
    var
      v17: ICell;
      v18: ICell;
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v17:=A[0];
      v18:=H.NewValue('mxGen.ObjPtr');
      v19:=H.NewValue('mxObj.ObjPtr');
      if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
        H.Call('mxScan.err',[Num(27)]);
        p10([v17]);
        H.Call('mxGen.genObj',[v17,H.Lookup('mxObj.Ilg')]);
        Exit;
      end;
      if Bool(ArcBinary('#',v9,Scalar('ADDRESS')).V.Truth and p13([v19]).V.Truth).V.Truth then begin
        H.Call('mxGen.genObj',[v17,v19]);
        H.Call('mxGen.access',[v17,H.Lookup('mxScan.Id')]);
        H.Call('mxScan.GetSy',[]);
      end
      else begin
        p11([v19]);
        H.Call('mxGen.genObj',[v17,v19]);
      end;
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.bar')).V.Truth then begin
          H.Call('mxGen.deref',[v17]);
          H.Call('mxScan.GetSy',[]);
        end
        else
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.period')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
            Exit;
          end;
          H.Call('mxGen.access',[v17,H.Lookup('mxScan.Id')]);
          H.Call('mxScan.GetSy',[]);
        end
        else
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lbr')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          H.Call('mxGen.index0',[v17]);
          p10([v18]);
          H.Call('mxGen.index1',[v17,v18]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
            H.Lookup('mxScan.sy').V.Put(H.Lookup('mxScan.lbr'));
          end
          else begin
            p4([H.Lookup('mxScan.rbr')]);
          end;
        end
        else begin
          Exit;
        end;
      end;
    end;
    function p20(const A: array of ICell): ICell; { sProcCall }
    var
      v21: ICell;
      v22: ICell;
      tmp23: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v21:=A[0].V.Clone;
      v22:=A[1].V.Clone;
      H.Call('mxGen.enterStandardCall',[v22]);
      if ArcBinary('=',v21,H.Lookup('mxGen._halt')).V.Truth then begin
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lpar')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rpar')).V.Truth then begin
            p10([v22]);
            H.Call('mxGen.standard_param',[v22]);
          end;
          p4([H.Lookup('mxScan.rpar')]);
        end;
      end
      else begin
        p4([H.Lookup('mxScan.lpar')]);
        tmp23 := v21.V.Clone;
        if Matches(tmp23,H.Lookup('mxGen._inc'),nil) or Matches(tmp23,H.Lookup('mxGen._dec'),nil) or Matches(tmp23,H.Lookup('mxGen._new'),nil) then begin
          p16([v22]);
          H.Call('mxGen.standard_param',[v22]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            p10([v22]);
            H.Call('mxGen.standard_param',[v22]);
          end;
        end else
        if Matches(tmp23,H.Lookup('mxGen._incl'),nil) or Matches(tmp23,H.Lookup('mxGen._excl'),nil) or Matches(tmp23,H.Lookup('mxGen._resize'),nil) then begin
          p16([v22]);
          H.Call('mxGen.standard_param',[v22]);
          p4([H.Lookup('mxScan.coma')]);
          p10([v22]);
          H.Call('mxGen.standard_param',[v22]);
        end else
        if Matches(tmp23,H.Lookup('mxGen._assert'),nil) then begin
          p10([v22]);
          H.Call('mxGen.standard_param',[v22]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            p10([v22]);
            H.Call('mxGen.standard_param',[v22]);
          end;
        end else
        if Matches(tmp23,H.Lookup('mxGen._dispose'),nil) then begin
          p16([v22]);
          H.Call('mxGen.standard_param',[v22]);
        end else
        begin
          Builtin('ASSERT',[Bool(False)]);
        end;
        p4([H.Lookup('mxScan.rpar')]);
      end;
      H.Call('mxGen.exitStandardCall',[v22]);
    end;
    function p24(const A: array of ICell): ICell; { sFuncCall }
    var
      v25: ICell;
      v26: ICell;
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v25:=A[0].V.Clone;
      v26:=A[1];
      v27:=AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxGen._min'),nil),H.Lookup('mxGen._max'),nil);
      v28:=AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxGen._adr'),nil),H.Lookup('mxGen._size'),nil),H.Lookup('mxGen._bytes'),nil),H.Lookup('mxGen._bits'),nil),H.Lookup('mxGen._high'),nil),H.Lookup('mxGen._len'),nil);
      v29:=AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxGen._odd'),nil),H.Lookup('mxGen._ord'),nil),H.Lookup('mxGen._abs'),nil),H.Lookup('mxGen._cap'),nil),H.Lookup('mxGen._chr'),nil),H.Lookup('mxGen._float'),nil),H.Lookup('mxGen._trunc'),nil);
      v30:=H.NewValue('mxGen.ObjPtr');
      v31:=H.NewValue('mxObj.ObjPtr');
      p4([H.Lookup('mxScan.lpar')]);
      H.Call('mxGen.enterStandardCall',[v26]);
      if ArcBinary('IN',v25,v29).V.Truth then begin
        p10([v30]);
        H.Call('mxGen.standard_param',[v30]);
      end
      else
      if ArcBinary('IN',v25,v28).V.Truth then begin
        p16([v30]);
        H.Call('mxGen.standard_param',[v30]);
      end
      else
      if ArcBinary('IN',v25,v27).V.Truth then begin
        p11([v31]);
        H.Call('mxGen.genObj',[v30,v31]);
        H.Call('mxGen.standard_param',[v30]);
      end
      else
      if ArcBinary('=',v25,H.Lookup('mxGen._ref')).V.Truth then begin
        p16([v30]);
        H.Call('mxGen.standard_param',[v30]);
        p4([H.Lookup('mxScan.coma')]);
        p11([v31]);
        H.Call('mxGen.genObj',[v30,v31]);
        H.Call('mxGen.standard_param',[v30]);
      end
      else begin
        Builtin('ASSERT',[Bool(False)]);
      end;
      H.Call('mxGen.exitStandardCall',[v26]);
      p4([H.Lookup('mxScan.rpar')]);
    end;
    function p32(const A: array of ICell): ICell; { parmlist }
    var
      v33: ICell;
      v38: ICell;
      v39: ICell;
      function p34(const A: array of ICell): ICell; { sequence }
      var
        v35: ICell;
        v36: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v35:=A[0].V.Clone;
        v36:=H.NewValue('mxGen.ObjPtr');
        H.Call('mxGen.enter_seq',[]);
        while True do begin
          ExCheckpoint;
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rpar')).V.Truth then begin
            Break;
          end;
          if ArcBinary('IN',H.Lookup('mxObj.varpar'),v35.V.Deref.V.Field('tags')).V.Truth then begin
            p16([v36]);
          end
          else begin
            p10([v36]);
          end;
          H.Call('mxGen.seq_param',[v36,v35]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
          end
          else begin
            Break;
          end;
        end;
        H.Call('mxGen.end_seq',[]);
      end;
      function p37(const A: array of ICell): ICell; { empty_list }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('=',v33,Scalar('ADDRESS')).V.Truth then begin
          Exit;
        end;
        if ArcBinary('IN',H.Lookup('mxObj.seqpar'),v33.V.Deref.V.Field('tags')).V.Truth then begin
          H.Call('mxGen.enter_seq',[]);
          H.Call('mxGen.end_seq',[]);
        end
        else begin
          H.Call('mxScan.err',[Num(49)]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v33:=A[0].V.Clone;
      v38:=Scalar('BOOLEAN');
      v39:=H.NewValue('mxGen.ObjPtr');
      if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lpar')).V.Truth then begin
        p37([]);
        Exit;
      end
      else begin
        H.Call('mxScan.GetSy',[]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rpar')).V.Truth then begin
          p37([]);
          H.Call('mxScan.GetSy',[]);
          Exit;
        end;
      end;
      v38.V.Put(Bool(True));
      while True do begin
        ExCheckpoint;
        if Bool(v38.V.Truth and ArcBinary('=',v33,Scalar('ADDRESS')).V.Truth).V.Truth then begin
          H.Call('mxScan.err',[Num(49)]);
          v38.V.Put(Bool(False));
        end;
        if ArcUnary('NOT',v38).V.Truth then begin
          p10([v39]);
        end
        else
        if ArcBinary('IN',H.Lookup('mxObj.seqpar'),v33.V.Deref.V.Field('tags')).V.Truth then begin
          p34([v33]);
          p4([H.Lookup('mxScan.rpar')]);
          Exit;
        end
        else begin
          if ArcBinary('IN',H.Lookup('mxObj.varpar'),v33.V.Deref.V.Field('tags')).V.Truth then begin
            p16([v39]);
          end
          else begin
            p10([v39]);
          end;
          H.Call('mxGen.param',[v39,v33]);
        end;
        if v38.V.Truth then begin
          v33.V.Put(v33.V.Deref.V.Field('next'));
        end;
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
        end
        else begin
          Break;
        end;
      end;
      if v38.V.Truth then begin
        p37([]);
      end;
      p4([H.Lookup('mxScan.rpar')]);
    end;
    function p40(const A: array of ICell): ICell; { skip_parms }
    var
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v41:=H.NewValue('mxGen.ObjPtr');
      if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lpar')).V.Truth then begin
        Exit;
      end;
      H.Call('mxScan.GetSy',[]);
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rpar')).V.Truth then begin
          Break;
        end;
        p10([v41]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
        end
        else begin
          Break;
        end;
      end;
      H.Call('mxScan.GetSy',[]);
    end;
    function p42(const A: array of ICell): ICell; { ProcCall }
    var
      v43: ICell;
      v44: ICell;
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v43:=A[0].V.Clone;
      v44:=H.NewValue('mxObj.TypePtr');
      v45:=Scalar('INTEGER');
      if H.Call('mxGen.standard_proc',[v43,v45]).V.Truth then begin
        if ArcBinary('<',v45,Num(0)).V.Truth then begin
          p20([v45,v43]);
        end
        else begin
          H.Call('mxScan.err',[Num(46)]);
          p24([v45,v43]);
        end;
        Exit;
      end;
      H.Call('mxGen.get_type',[v43,v44]);
      if ArcBinary('#',v44.V.Deref.V.Field('mode'),H.Lookup('mxObj.proctype')).V.Truth then begin
        if ArcBinary('=',v44.V.Deref.V.Field('mode'),H.Lookup('mxObj.functype')).V.Truth then begin
          H.Call('mxScan.err',[Num(46)]);
        end
        else
        if ArcBinary('#',v44.V.Deref.V.Field('mode'),H.Lookup('mxObj.invtype')).V.Truth then begin
          H.Call('mxScan.err',[Num(35)]);
        end;
        p40([]);
        Exit;
      end;
      H.Call('mxGen.enterProcCall',[v43]);
      p32([v44.V.Deref.V.Field('plist')]);
      H.Call('mxGen.exitProcCall',[v43]);
    end;
    function p46(const A: array of ICell): ICell; { FuncCall }
    var
      v47: ICell;
      v48: ICell;
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v47:=A[0];
      v48:=H.NewValue('mxObj.TypePtr');
      v49:=Scalar('INTEGER');
      if H.Call('mxGen.standard_proc',[v47,v49]).V.Truth then begin
        if ArcBinary('>=',v49,Num(0)).V.Truth then begin
          p24([v49,v47]);
        end
        else begin
          H.Call('mxScan.err',[Num(39)]);
          p20([v49,v47]);
          H.Call('mxGen.genObj',[v47,H.Lookup('mxObj.Ilg')]);
        end;
        Exit;
      end;
      H.Call('mxGen.get_type',[v47,v48]);
      if ArcBinary('#',v48.V.Deref.V.Field('mode'),H.Lookup('mxObj.functype')).V.Truth then begin
        if ArcBinary('=',v48.V.Deref.V.Field('mode'),H.Lookup('mxObj.proctype')).V.Truth then begin
          H.Call('mxScan.err',[Num(39)]);
        end
        else
        if ArcBinary('#',v48.V.Deref.V.Field('mode'),H.Lookup('mxObj.invtype')).V.Truth then begin
          H.Call('mxScan.err',[Num(50)]);
        end;
        p40([]);
        Exit;
      end;
      H.Call('mxGen.enterProcCall',[v47]);
      p32([v48.V.Deref.V.Field('plist')]);
      H.Call('mxGen.exitProcCall',[v47]);
    end;
    function p50(const A: array of ICell): ICell; { Factor }
    var
      v51: ICell;
      v64: ICell;
      tmp65: ICell;
      function p52(const A: array of ICell): ICell; { set }
      var
        v53: ICell;
        v54: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v53:=H.NewValue('mxGen.ObjPtr');
        v54:=H.NewValue('mxGen.ObjPtr');
        H.Call('mxGen.enterset',[v51]);
        H.Call('mxScan.GetSy',[]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rbrace')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          H.Call('mxGen.exitset',[v51]);
          Exit;
        end;
        while True do begin
          ExCheckpoint;
          p10([v53]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.range')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            p10([v54]);
            H.Call('mxGen.setrange',[v51,v53,v54]);
          end
          else begin
            H.Call('mxGen.setelem',[v51,v53]);
          end;
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rbrace')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            Break;
          end;
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
          end
          else begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.rbrace')]);
            Break;
          end;
        end;
        H.Call('mxGen.exitset',[v51]);
      end;
      function p55(const A: array of ICell): ICell; { open_array }
      var
        v56: ICell;
        v57: ICell;
        v58: ICell;
        v59: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v56:=A[0].V.Clone;
        v57:=H.NewValue('mxObj.TypePtr');
        v58:=H.NewValue('mxGen.ObjPtr');
        v59:=Scalar('INTEGER');
        if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lbrace')).V.Truth then begin
          H.Call('mxScan.expc',[H.Lookup('mxScan.lbrace')]);
          H.Call('mxGen.genObj',[v51,H.Lookup('mxObj.Ilg')]);
          Exit;
        end;
        H.Call('mxScan.GetSy',[]);
        H.Call('mxGen.create_open_array',[v51,v56]);
        v59.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          p10([v58]);
          Builtin('INC',[v59]);
          H.Call('mxGen.app_elem',[v51,v58]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rbrace')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            Break;
          end;
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
          end
          else begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.rbrace')]);
            Break;
          end;
        end;
        v57.V.Put(H.Call('mxObj.MakeRange',[H.Lookup('mxObj.intp'),Num(0),ArcBinary('-',v59,Num(1))]));
        v57.V.Put(H.Call('mxObj.MakeArr',[v57,v56]));
        H.Call('mxGen.close_open_array',[v51,v57]);
      end;
      function p60(const A: array of ICell): ICell; { string }
      var
        v61: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v61:=H.NewValue('mxObj.TypePtr');
        v61.V.Put(H.Call('mxObj.MakeRange',[H.Lookup('mxObj.intp'),Num(0),ArcBinary('-',H.Lookup('mxScan.sLen'),Num(1))]));
        v61.V.Put(H.Call('mxObj.MakeArr',[v61,H.Lookup('mxObj.charp')]));
        H.Call('mxGen.gen_string',[v51,v61,H.Lookup('mxScan.sVal'),H.Lookup('mxScan.sLen')]);
      end;
      function p62(const A: array of ICell): ICell; { iden }
      var
        v63: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v63:=H.NewValue('mxGen.ObjPtr');
        p16([v51]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lpar')).V.Truth then begin
          if H.Call('mxGen.type?',[v51]).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            p10([v63]);
            p4([H.Lookup('mxScan.rpar')]);
            H.Call('mxGen.typetransfer',[v51,v63]);
          end
          else begin
            p46([v51]);
          end;
        end
        else
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lbrace')).V.Truth then begin
          p52([]);
        end
        else begin
          H.Call('mxGen.load_value',[v51]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v51:=A[0];
      v64:=H.NewValue('mxObj.ObjPtr');
      tmp65 := H.Lookup('mxScan.sy').V.Clone;
      if Matches(tmp65,H.Lookup('mxScan.intval'),nil) then begin
        H.Call('mxGen.gen_const',[v51,H.Lookup('mxObj.intp'),H.Lookup('mxScan.cVal')]);
        H.Call('mxScan.GetSy',[]);
      end else
      if Matches(tmp65,H.Lookup('mxScan.charval'),nil) then begin
        H.Call('mxGen.gen_const',[v51,H.Lookup('mxObj.charp'),H.Lookup('mxScan.cVal')]);
        H.Call('mxScan.GetSy',[]);
      end else
      if Matches(tmp65,H.Lookup('mxScan.realval'),nil) then begin
        H.Call('mxGen.gen_const',[v51,H.Lookup('mxObj.realp'),H.Lookup('mxScan.cVal')]);
        H.Call('mxScan.GetSy',[]);
      end else
      if Matches(tmp65,H.Lookup('mxScan.string'),nil) then begin
        p60([]);
        H.Call('mxScan.GetSy',[]);
      end else
      if Matches(tmp65,H.Lookup('mxScan.lpar'),nil) then begin
        H.Call('mxScan.GetSy',[]);
        p10([v51]);
        p4([H.Lookup('mxScan.rpar')]);
      end else
      if Matches(tmp65,H.Lookup('mxScan.ident'),nil) then begin
        p62([]);
      end else
      if Matches(tmp65,H.Lookup('mxScan.lbrace'),nil) then begin
        H.Call('mxGen.genObj',[v51,H.Lookup('mxObj.bitsetp').V.Deref.V.Field('obj')]);
        p52([]);
      end else
      if Matches(tmp65,H.Lookup('mxScan.not'),nil) then begin
        H.Call('mxScan.GetSy',[]);
        p50([v51]);
        H.Call('mxGen.applyNOT',[v51]);
      end else
      if Matches(tmp65,H.Lookup('mxScan.array'),nil) then begin
        H.Call('mxScan.GetSy',[]);
        p4([H.Lookup('mxScan.of')]);
        p11([v64]);
        H.Call('mxObj.chkType',[v64]);
        p55([v64.V.Deref.V.Field('type')]);
      end else
      begin
        H.Call('mxScan.err',[Num(26)]);
        p6([SequenceOf([H.Lookup('mxScan.rpar'),H.Lookup('mxScan.semic')])]);
        H.Call('mxGen.genObj',[v51,H.Lookup('mxObj.Ilg')]);
      end;
    end;
    function p66(const A: array of ICell): ICell; { Cond }
    var
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v67:=A[0];
      v68:=A[1].V.Clone;
      v69:=A[2].V.Clone;
      v70:=H.NewValue('mxGen.ObjPtr');
      H.Call('mxGen.entercond',[v67,ArcBinary('=',v68,H.Lookup('mxScan.and'))]);
      H.Call('mxScan.GetSy',[]);
      v69.V.Invoke([v70]);
      if ArcBinary('=',H.Lookup('mxScan.sy'),v68).V.Truth then begin
        p66([v70,v68,v69]);
      end;
      v67.V.Put(H.Call('mxGen.exitcond',[v70]));
    end;
    function p71(const A: array of ICell): ICell; { Term }
    var
      v72: ICell;
      v73: ICell;
      v74: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v72:=A[0];
      v73:=H.NewValue('mxGen.ObjPtr');
      v74:=Scalar('INTEGER');
      p50([v72]);
      while True do begin
        ExCheckpoint;
        v74.V.Put(H.Lookup('mxScan.sy'));
        if ArcBinary('IN',v74,H.Lookup('mxScan.Multiplop')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          p50([v73]);
          H.Call('mxGen.apply',[v72,v73,v74]);
        end
        else
        if ArcBinary('=',v74,H.Lookup('mxScan.and')).V.Truth then begin
          p66([v72,H.Lookup('mxScan.and'),Callback(@p50)]);
        end
        else begin
          Exit;
        end;
      end;
    end;
    function p75(const A: array of ICell): ICell; { Simple }
    var
      v76: ICell;
      v77: ICell;
      v78: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v76:=A[0];
      v77:=H.NewValue('mxGen.ObjPtr');
      v78:=Scalar('INTEGER');
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.plus')).V.Truth then begin
        H.Call('mxScan.GetSy',[]);
        p71([v76]);
      end
      else
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.minus')).V.Truth then begin
        H.Call('mxScan.GetSy',[]);
        p71([v76]);
        H.Call('mxGen.applyNEG',[v76]);
      end
      else begin
        p71([v76]);
      end;
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.or')).V.Truth then begin
          p66([v76,H.Lookup('mxScan.or'),Callback(@p71)]);
        end
        else begin
          v78.V.Put(H.Lookup('mxScan.sy'));
          if Bool(ArcBinary('=',v78,H.Lookup('mxScan.plus')).V.Truth or ArcBinary('=',v78,H.Lookup('mxScan.minus')).V.Truth).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            p71([v77]);
            H.Call('mxGen.apply',[v76,v77,v78]);
          end
          else begin
            Exit;
          end;
        end;
      end;
    end;
    function p10(const A: array of ICell): ICell; { Expr }
    var
      v79: ICell;
      v80: ICell;
      v81: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v79:=A[0];
      v80:=H.NewValue('mxGen.ObjPtr');
      v81:=Scalar('INTEGER');
      p75([v79]);
      while True do begin
        ExCheckpoint;
        if ArcBinary('IN',H.Lookup('mxScan.sy'),H.Lookup('mxScan.Relation')).V.Truth then begin
          v81.V.Put(H.Lookup('mxScan.sy'));
          H.Call('mxScan.GetSy',[]);
          p75([v80]);
          H.Call('mxGen.apply',[v79,v80,v81]);
        end
        else begin
          Exit;
        end;
      end;
    end;
    function p82(const A: array of ICell): ICell; { ConstExpr }
    var
      v83: ICell;
      v84: ICell;
      v85: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v83:=A[0];
      v84:=A[1];
      v85:=H.NewValue('mxGen.ObjPtr');
      p10([v85]);
      H.Call('mxGen.constexpr',[v85,v83,v84]);
    end;
    function p86(const A: array of ICell): ICell; { StatSeq }
    var
      v106: ICell;
      tmp107: ICell;
      function p87(const A: array of ICell): ICell; { ident }
      var
        v88: ICell;
        v89: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v88:=H.NewValue('mxGen.ObjPtr');
        v89:=H.NewValue('mxGen.ObjPtr');
        p16([v88]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.becomes')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          H.Call('mxGen.assign0',[v88]);
          p10([v89]);
          H.Call('mxGen.assign1',[v88,v89]);
        end
        else begin
          p42([v88]);
        end;
      end;
      function p90(const A: array of ICell): ICell; { if }
      var
        v91: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v91:=H.NewValue('mxGen.ObjPtr');
        p10([v91]);
        H.Call('mxGen.if',[v91]);
        p4([H.Lookup('mxScan.then')]);
        p86([]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.else')).V.Truth then begin
          H.Call('mxGen.else',[]);
          H.Call('mxScan.GetSy',[]);
          p86([]);
        end
        else
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.elsif')).V.Truth then begin
          H.Call('mxGen.else',[]);
          H.Call('mxScan.GetSy',[]);
          p90([]);
        end;
        H.Call('mxGen.endif',[]);
      end;
      function p92(const A: array of ICell): ICell; { with }
      var
        v93: ICell;
        v94: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v93:=H.NewValue('mxObj.ObjPtr');
        v94:=H.NewValue('mxGen.ObjPtr');
        H.Call('mxScan.GetSy',[]);
        p16([v94]);
        H.Call('mxObj.NewObj',[v93,H.Lookup('mxObj.vari')]);
        StoreValue(v93.V.Deref.V.Field('next'),v9);
        v9.V.Put(v93);
        H.Call('mxGen.enterwith',[v94,v93]);
        p4([H.Lookup('mxScan.do')]);
        p86([]);
        p4([H.Lookup('mxScan.end')]);
        H.Call('mxGen.endwith',[v93]);
        Builtin('ASSERT',[ArcBinary('=',v93,v9)]);
        v9.V.Put(v9.V.Deref.V.Field('next'));
        H.Call('mxPars.STORAGE.DISPOSE.coolSystem.DISPOSE',[v93]);
      end;
      function p95(const A: array of ICell): ICell; { return }
      var
        v96: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v96:=H.NewValue('mxGen.ObjPtr');
        H.Call('mxScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('mxObj.CurBlock').V.Deref.V.Field('mode'),H.Lookup('mxObj.proc')).V.Truth then begin
          H.Call('mxScan.err',[Num(53)]);
          Exit;
        end;
        if ArcBinary('#',H.Lookup('mxObj.CurBlock').V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.functype')).V.Truth then begin
          H.Call('mxGen.return',[]);
        end
        else begin
          p10([v96]);
          H.Call('mxGen.freturn',[v96,H.Lookup('mxObj.CurBlock').V.Deref.V.Field('type').V.Deref.V.Field('base')]);
        end;
      end;
      function p97(const A: array of ICell): ICell; { for }
      var
        v98: ICell;
        v99: ICell;
        v100: ICell;
        v101: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v98:=H.NewValue('mxGen.ObjPtr');
        v99:=H.NewValue('mxObj.ObjPtr');
        v100:=H.NewValue('mxObj.ObjPtr');
        v101:=Scalar('INTEGER');
        H.Call('mxScan.GetSy',[]);
        v101.V.Put(H.Lookup('mxScan.Id'));
        if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
          H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
          v101.V.Put(H.Lookup('mxScan.DmId'));
        end;
        v99.V.Put(H.Call('mxObj.Vis',[v101]));
        if ArcBinary('#',v99.V.Deref.V.Field('mode'),H.Lookup('mxObj.vari')).V.Truth then begin
          if ArcBinary('#',v99.V.Deref.V.Field('mode'),H.Lookup('mxObj.inv')).V.Truth then begin
            H.Call('mxScan.err',[Num(27)]);
          end;
        end
        else begin
          if ArcBinary('IN',H.Lookup('mxObj.RO'),v99.V.Deref.V.Field('tags')).V.Truth then begin
            H.Call('mxScan.err',[Num(76)]);
          end;
          if ArcBinary('IN',H.Lookup('mxObj.varpar'),v99.V.Deref.V.Field('tags')).V.Truth then begin
            H.Call('mxScan.err',[Num(75)]);
          end;
        end;
        Builtin('INCL',[v99.V.Deref.V.Field('tags'),H.Lookup('mxObj.RO')]);
        H.Call('mxGen.enterfor',[v99]);
        H.Call('mxScan.GetSy',[]);
        p4([H.Lookup('mxScan.becomes')]);
        p10([v98]);
        H.Call('mxGen.for_from',[v98]);
        p4([H.Lookup('mxScan.to')]);
        p10([v98]);
        H.Call('mxGen.for_to',[v98]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.by')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          p10([v98]);
          H.Call('mxGen.for_step',[v98]);
        end;
        H.Call('mxGen.for_do',[]);
        p4([H.Lookup('mxScan.do')]);
        p86([]);
        H.Call('mxGen.endfor',[]);
        p4([H.Lookup('mxScan.end')]);
        Builtin('EXCL',[v99.V.Deref.V.Field('tags'),H.Lookup('mxObj.RO')]);
      end;
      function p102(const A: array of ICell): ICell; { case }
      var
        v103: ICell;
        v104: ICell;
        function p105(const A: array of ICell): ICell; { Variant }
        begin
          Result:=nil;
          CheckCount(A,0);
          while True do begin
            ExCheckpoint;
            p10([v103]);
            if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.range')).V.Truth then begin
              H.Call('mxScan.GetSy',[]);
              p10([v104]);
              H.Call('mxGen.caserange',[v103,v104]);
            end
            else begin
              H.Call('mxGen.caselabel',[v103]);
            end;
            if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
              H.Call('mxScan.GetSy',[]);
            end
            else begin
              if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.colon')).V.Truth then begin
                H.Call('mxScan.expc',[H.Lookup('mxScan.colon')]);
              end;
              Break;
            end;
          end;
          H.Call('mxScan.GetSy',[]);
          p86([]);
          if Bool(ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.else')).V.Truth and ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.end')).V.Truth).V.Truth then begin
            p4([H.Lookup('mxScan.sep')]);
          end;
          H.Call('mxGen.exitvariant',[]);
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
        v103:=H.NewValue('mxGen.ObjPtr');
        v104:=H.NewValue('mxGen.ObjPtr');
        H.Call('mxScan.GetSy',[]);
        p10([v103]);
        p4([H.Lookup('mxScan.of')]);
        H.Call('mxGen.entercase',[v103]);
        while Bool(ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.end')).V.Truth and ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.else')).V.Truth).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.sep')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
          end
          else begin
            p105([]);
          end;
        end;
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.else')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          H.Call('mxGen.elsecase',[]);
          p86([]);
        end;
        p4([H.Lookup('mxScan.end')]);
        H.Call('mxGen.endcase',[]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v106:=H.NewValue('mxGen.ObjPtr');
      while True do begin
        ExCheckpoint;
        if ArcBinary('IN',H.Lookup('mxScan.sy'),H.Lookup('mxScan.StatTerm')).V.Truth then begin
          Exit;
        end;
        tmp107 := H.Lookup('mxScan.sy').V.Clone;
        if Matches(tmp107,H.Lookup('mxScan.ident'),nil) then begin
          p87([]);
        end else
        if Matches(tmp107,H.Lookup('mxScan.if'),nil) then begin
          H.Call('mxScan.GetSy',[]);
          p90([]);
          p4([H.Lookup('mxScan.end')]);
        end else
        if Matches(tmp107,H.Lookup('mxScan.while'),nil) then begin
          H.Call('mxGen.enterwhile',[]);
          H.Call('mxScan.GetSy',[]);
          p10([v106]);
          H.Call('mxGen.do',[v106]);
          p4([H.Lookup('mxScan.do')]);
          p86([]);
          H.Call('mxGen.endwhile',[]);
          p4([H.Lookup('mxScan.end')]);
        end else
        if Matches(tmp107,H.Lookup('mxScan.repeat'),nil) then begin
          H.Call('mxGen.repeat',[]);
          H.Call('mxScan.GetSy',[]);
          p86([]);
          p4([H.Lookup('mxScan.until')]);
          p10([v106]);
          H.Call('mxGen.until',[v106]);
        end else
        if Matches(tmp107,H.Lookup('mxScan.loop'),nil) then begin
          H.Call('mxGen.enterloop',[]);
          H.Call('mxScan.GetSy',[]);
          p86([]);
          H.Call('mxGen.endloop',[]);
          p4([H.Lookup('mxScan.end')]);
        end else
        if Matches(tmp107,H.Lookup('mxScan.exit'),nil) then begin
          H.Call('mxScan.GetSy',[]);
          H.Call('mxGen.exitloop',[]);
        end else
        if Matches(tmp107,H.Lookup('mxScan.return'),nil) then begin
          p95([]);
        end else
        if Matches(tmp107,H.Lookup('mxScan.for'),nil) then begin
          p97([]);
        end else
        if Matches(tmp107,H.Lookup('mxScan.with'),nil) then begin
          p92([]);
        end else
        if Matches(tmp107,H.Lookup('mxScan.case'),nil) then begin
          p102([]);
        end else
        if Matches(tmp107,H.Lookup('mxScan.rol'),nil) then begin
          H.Call('mxScan.GetSy',[]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            H.Call('mxGen.mark',[H.Lookup('mxScan.Id')]);
            H.Call('mxScan.GetSy',[]);
          end
          else begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
          end;
        end else
        if Matches(tmp107,H.Lookup('mxScan.ror'),nil) then begin
          H.Call('mxScan.GetSy',[]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            H.Call('mxGen.goto',[H.Lookup('mxScan.Id')]);
            H.Call('mxScan.GetSy',[]);
          end
          else begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
          end;
        end else
        if Matches(tmp107,H.Lookup('mxScan.semic'),nil) then begin
        end else
        begin
          H.Call('mxScan.err',[Num(35)]);
          p6([SequenceOf([H.Lookup('mxScan.semic'),H.Lookup('mxScan.else'),H.Lookup('mxScan.elsif'),H.Lookup('mxScan.until'),H.Lookup('mxScan.sep')])]);
        end;
        if ArcBinary('IN',H.Lookup('mxScan.sy'),H.Lookup('mxScan.StatTerm')).V.Truth then begin
          Exit;
        end
        else begin
          p4([H.Lookup('mxScan.semic')]);
        end;
      end;
    end;
    function p109(const A: array of ICell): ICell; { checkFWD }
    var
      v110: ICell;
      v111: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v110:=H.NewValue('mxObj.TypePtr');
      v111:=H.NewValue('mxObj.ObjPtr');
      while H.Call('coolSystem.pop',[v108,v110]).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v110.V.Deref.V.Field('mode'),H.Lookup('mxObj.ptr')).V.Truth then begin
          Builtin('ASSERT',[ArcBinary('>=',v110.V.Deref.V.Field('tid'),Num(0))]);
          v111.V.Put(H.Call('mxObj.Vis',[v110.V.Deref.V.Field('tid')]));
          H.Call('mxObj.chkType',[v111]);
          StoreValue(v110.V.Deref.V.Field('base'),v111.V.Deref.V.Field('type'));
          StoreValue(v110.V.Deref.V.Field('tid'),ArcUnary('-',Num(1)));
        end
        else begin
          Builtin('ASSERT',[ArcBinary('=',v110.V.Deref.V.Field('mode'),H.Lookup('mxObj.invtype'))]);
        end;
      end;
      H.Call('coolSystem.clear',[v108]);
    end;
    function p112(const A: array of ICell): ICell; { IdList }
    var
      v113: ICell;
      v114: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v113:=A[0];
      v114:=A[1].V.Clone;
      if ArcBinary('=',H.Lookup('mxScan.sy'),v114).V.Truth then begin
        H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
        H.Call('mxScan.GetSy',[]);
        Exit;
      end;
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
          H.Call('coolSystem.push',[v113,H.Lookup('mxScan.Id')]);
        end;
        p4([H.Lookup('mxScan.ident')]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
        end
        else
        if ArcBinary('=',H.Lookup('mxScan.sy'),v114).V.Truth then begin
          Break;
        end
        else
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
          H.Call('mxScan.expc',[H.Lookup('mxScan.coma')]);
        end
        else begin
          Break;
        end;
      end;
      if ArcBinary('#',H.Lookup('mxScan.sy'),v114).V.Truth then begin
        H.Call('mxScan.expc',[v114]);
      end;
    end;
    function p115(const A: array of ICell): ICell; { FormalType }
    var
      v116: ICell;
      v117: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v116:=H.NewValue('mxObj.ObjPtr');
      v117:=Scalar('BOOLEAN');
      v117.V.Put(ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.array')));
      if v117.V.Truth then begin
        H.Call('mxScan.GetSy',[]);
        p4([H.Lookup('mxScan.of')]);
      end;
      p11([v116]);
      H.Call('mxObj.chkType',[v116]);
      if v117.V.Truth then begin
        Exit(H.Call('mxObj.MakeFlx',[v116.V.Deref.V.Field('type')]).V.Clone);
      end
      else begin
        Exit(v116.V.Deref.V.Field('type').V.Clone);
      end;
    end;
    function p118(const A: array of ICell): ICell; { function? }
    var
      v119: ICell;
      v120: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v119:=A[0].V.Clone;
      v120:=H.NewValue('mxObj.ObjPtr');
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.colon')).V.Truth then begin
        H.Call('mxScan.GetSy',[]);
        p11([v120]);
        H.Call('mxObj.chkType',[v120]);
        H.Call('mxObj.chkSimple',[v120.V.Deref.V.Field('type')]);
        H.Call('mxObj.FuncType',[v119,v120.V.Deref.V.Field('type')]);
      end
      else begin
        H.Call('mxObj.ProcType',[v119]);
      end;
    end;
    function p121(const A: array of ICell): ICell; { TypeConstr }
    var
      v161: ICell;
      v162: ICell;
      tmp163: ICell;
      function p122(const A: array of ICell): ICell; { Range }
      var
        v123: ICell;
        v124: ICell;
        v125: ICell;
        v126: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v123:=H.NewValue('mxObj.TypePtr');
        v124:=H.NewValue('mxObj.TypePtr');
        v125:=Scalar('INTEGER');
        v126:=Scalar('INTEGER');
        p82([v125,v123]);
        p4([H.Lookup('mxScan.range')]);
        p82([v126,v124]);
        H.Call('mxObj.TypeCmp',[v123,v124]);
        p4([H.Lookup('mxScan.rbr')]);
        Exit(H.Call('mxObj.MakeRange',[v123,v125,v126]).V.Clone);
      end;
      function p127(const A: array of ICell): ICell; { Enum }
      var
        v128: ICell;
        v129: ICell;
        v130: ICell;
        v131: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v128:=H.NewValue('mxObj.TypePtr');
        v129:=Scalar('INTEGER');
        v130:=H.NewValue('mxObj.ObjPtr');
        v131:=H.NewValue('mxObj.ObjPtr');
        v128.V.Put(H.Call('mxObj.MakeEnum',[]));
        v129.V.Put(Num(0));
        v131.V.Put(Scalar('ADDRESS'));
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rpar')).V.Truth then begin
          H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
          H.Call('mxScan.GetSy',[]);
          Exit(v128.V.Clone);
        end;
        while True do begin
          ExCheckpoint;
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            v130.V.Put(H.Call('mxObj.AppEnum',[v128,v129]));
            if ArcBinary('=',v131,Scalar('ADDRESS')).V.Truth then begin
              StoreValue(v128.V.Deref.V.Field('list'),v130);
            end
            else begin
              StoreValue(v131.V.Deref.V.Field('list'),v130);
            end;
            v131.V.Put(v130);
            H.Call('mxObj.Dcl',[H.Lookup('mxScan.Id'),v130]);
            Builtin('INC',[v129]);
          end;
          p4([H.Lookup('mxScan.ident')]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
          end
          else
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rpar')).V.Truth then begin
            Break;
          end
          else
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.coma')]);
          end
          else begin
            Break;
          end;
        end;
        p4([H.Lookup('mxScan.rpar')]);
        Exit(v128.V.Clone);
      end;
      function p132(const A: array of ICell): ICell; { Array }
      var
        v133: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v133:=H.NewValue('mxObj.TypePtr');
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.of')).V.Truth then begin
          H.Call('mxScan.err',[Num(38)]);
          H.Call('mxScan.GetSy',[]);
          v133.V.Put(p121([]));
          Exit(H.Lookup('mxObj.Any').V.Clone);
        end;
        v133.V.Put(p121([]));
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
          H.Lookup('mxScan.sy').V.Put(H.Lookup('mxScan.array'));
        end
        else begin
          p4([H.Lookup('mxScan.of')]);
        end;
        Exit(H.Call('mxObj.MakeArr',[v133,p121([])]).V.Clone);
      end;
      function p134(const A: array of ICell): ICell; { Pointer }
      var
        v135: ICell;
        v136: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v135:=H.NewValue('mxObj.TypePtr');
        v136:=H.NewValue('mxObj.ObjPtr');
        p4([H.Lookup('mxScan.to')]);
        if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
          Exit(H.Call('mxObj.MakePtr',[p121([])]).V.Clone);
        end;
        if H.Call('mxObj.Vis?',[H.Lookup('mxScan.Id'),v136]).V.Truth then begin
          p11([v136]);
          H.Call('mxObj.chkType',[v136]);
          v135.V.Put(v136.V.Deref.V.Field('type'));
          if ArcBinary('=',v136.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
            H.Call('mxScan.err',[Num(38)]);
            v135.V.Put(H.Lookup('mxObj.Any'));
          end;
          Exit(H.Call('mxObj.MakePtr',[v135]).V.Clone);
        end
        else begin
          v135.V.Put(H.Call('mxObj.MakeFwdPtr',[H.Lookup('mxScan.Id')]));
          H.Call('mxScan.GetSy',[]);
          H.Call('coolSystem.push',[v108,v135]);
          Exit(v135.V.Clone);
        end;
      end;
      function p137(const A: array of ICell): ICell; { Record }
      var
        v138: ICell;
        v139: ICell;
        function p140(const A:array of ICell):ICell; forward;
        function p141(const A: array of ICell): ICell; { SimpleFields }
        var
          v142: ICell;
          v143: ICell;
          v144: ICell;
          v145: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v142:=H.NewValue('mxObj.TypePtr');
          v143:=Scalar('INTEGER');
          v144:=Scalar('INTEGER');
          v145:=H.NewValue('coolSystem.QUEUE');
          H.Call('coolSystem.fifo',[v145]);
          p112([v145,H.Lookup('mxScan.colon')]);
          H.Call('mxScan.GetSy',[]);
          v142.V.Put(p121([]));
          v144.V.Put(H.Call('mxObj.tsize',[v142]));
          while H.Call('coolSystem.pop',[v145,v143]).V.Truth do begin
            ExCheckpoint;
            H.Call('mxObj.AppField',[v138,v143,v142,v139]);
            Builtin('INC',[v139,v144]);
          end;
          H.Call('coolSystem.clear',[v145]);
        end;
        function p146(const A: array of ICell): ICell; { VariantPart }
        var
          v147: ICell;
          v151: ICell;
          v152: ICell;
          v153: ICell;
          v154: ICell;
          function p148(const A: array of ICell): ICell; { Variant }
          var
            v149: ICell;
            v150: ICell;
          begin
            Result:=nil;
            CheckCount(A,0);
            v149:=H.NewValue('mxObj.TypePtr');
            v150:=Scalar('INTEGER');
            if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.else')).V.Truth then begin
              H.Call('mxScan.GetSy',[]);
            end
            else begin
              while ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.colon')).V.Truth do begin
                ExCheckpoint;
                p82([v150,v149]);
                H.Call('mxObj.TypeCmp',[v149,v147]);
                if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.range')).V.Truth then begin
                  H.Call('mxScan.GetSy',[]);
                  p82([v150,v149]);
                  H.Call('mxObj.TypeCmp',[v149,v147]);
                end;
                if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.colon')).V.Truth then begin
                  p4([H.Lookup('mxScan.coma')]);
                end;
              end;
              H.Call('mxScan.GetSy',[]);
            end;
            p140([]);
            if ArcUnary('NOT',ArcBinary('IN',H.Lookup('mxScan.sy'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxScan.else'),nil),H.Lookup('mxScan.end'),nil))).V.Truth then begin
              p4([H.Lookup('mxScan.sep')]);
            end;
          end;
        begin
          Result:=nil;
          CheckCount(A,0);
          v147:=H.NewValue('mxObj.TypePtr');
          v151:=Scalar('INTEGER');
          v152:=Scalar('INTEGER');
          v153:=Scalar('INTEGER');
          v154:=H.NewValue('mxObj.ObjPtr');
          p4([H.Lookup('mxScan.case')]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.colon')).V.Truth then begin
            v153.V.Put(H.Lookup('mxScan.DmId'));
          end
          else
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
            p6([SequenceOf([H.Lookup('mxScan.end')])]);
            Exit;
          end
          else begin
            v153.V.Put(H.Lookup('mxScan.Id'));
            H.Call('mxScan.GetSy',[]);
          end;
          p4([H.Lookup('mxScan.colon')]);
          p11([v154]);
          H.Call('mxObj.chkType',[v154]);
          v147.V.Put(v154.V.Deref.V.Field('type'));
          H.Call('mxObj.chkScalar',[v147]);
          if ArcBinary('#',v153,H.Lookup('mxScan.DmId')).V.Truth then begin
            H.Call('mxObj.AppField',[v138,v153,v147,v139]);
            Builtin('INC',[v139]);
          end;
          v151.V.Put(v139);
          v152.V.Put(v139);
          p4([H.Lookup('mxScan.of')]);
          while ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.end')).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.sep')).V.Truth then begin
              H.Call('mxScan.GetSy',[]);
            end
            else begin
              p148([]);
              if ArcBinary('>',v139,v152).V.Truth then begin
                v152.V.Put(v139);
              end;
              v139.V.Put(v151);
            end;
          end;
          v139.V.Put(v152);
          H.Call('mxScan.GetSy',[]);
        end;
        function p140(const A: array of ICell): ICell; { FieldList }
        begin
          Result:=nil;
          CheckCount(A,0);
          while True do begin
            ExCheckpoint;
            if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
              p141([]);
            end
            else
            if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.case')).V.Truth then begin
              p146([]);
            end
            else
            if ArcBinary('IN',H.Lookup('mxScan.sy'),AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxScan.end'),nil),H.Lookup('mxScan.sep'),nil),H.Lookup('mxScan.else'),nil)).V.Truth then begin
              Break;
            end
            else
            if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.semic')).V.Truth then begin
              H.Call('mxScan.expc',[H.Lookup('mxScan.end')]);
              p6([SequenceOf([H.Lookup('mxScan.end')])]);
              H.Call('mxScan.GetSy',[]);
              Break;
            end;
            if ArcUnary('NOT',ArcBinary('IN',H.Lookup('mxScan.sy'),AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxScan.end'),nil),H.Lookup('mxScan.sep'),nil),H.Lookup('mxScan.else'),nil))).V.Truth then begin
              p4([H.Lookup('mxScan.semic')]);
            end;
          end;
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
        v138:=H.NewValue('mxObj.TypePtr');
        v139:=Scalar('INTEGER');
        v138.V.Put(H.Call('mxObj.MakeRec',[]));
        v139.V.Put(Num(0));
        p140([]);
        p4([H.Lookup('mxScan.end')]);
        Exit(v138.V.Clone);
      end;
      function p155(const A: array of ICell): ICell; { procType }
      var
        v156: ICell;
        v157: ICell;
        v158: ICell;
        v159: ICell;
        v160: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v156:=H.NewValue('mxObj.TypePtr');
        v157:=H.NewValue('mxObj.TypePtr');
        v158:=Scalar('BITSET');
        v159:=H.NewValue('mxObj.ObjPtr');
        v160:=H.NewValue('mxObj.ObjPtr');
        v156.V.Put(H.Call('mxObj.MakeProcType',[]));
        if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lpar')).V.Truth then begin
          H.Call('mxObj.ProcType',[v156]);
          Exit(v156.V.Clone);
        end;
        H.Call('mxScan.GetSy',[]);
        while True do begin
          ExCheckpoint;
          v158.V.Put(Scalar('BITSET'));
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.var')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            Builtin('INCL',[v158,H.Lookup('mxObj.varpar')]);
          end
          else
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.val')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            H.Call('mxScan.err',[Num(70)]);
          end
          else
          if Bool(ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth and ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.array')).V.Truth).V.Truth then begin
            Break;
          end;
          v157.V.Put(p115([]));
          v160.V.Put(H.Call('mxObj.AppParm',[v156,H.Lookup('mxScan.DmId'),v157,v158]));
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rpar')).V.Truth then begin
            p4([H.Lookup('mxScan.coma')]);
          end;
        end;
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.seq')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          v158.V.Put(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.seqpar'),nil),H.Lookup('mxObj.RO'),nil));
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.var')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            v158.V.Put(ArcBinary('/',v158,AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.varpar'),nil),H.Lookup('mxObj.RO'),nil)));
          end;
          p11([v159]);
          H.Call('mxObj.chkType',[v159]);
          v160.V.Put(H.Call('mxObj.AppParm',[v156,H.Lookup('mxScan.DmId'),H.Call('mxObj.MakeFlx',[v159.V.Deref.V.Field('type')]),v158]));
        end;
        p4([H.Lookup('mxScan.rpar')]);
        p118([v156]);
        H.Call('mxGen.scanParms',[v156.V.Deref.V.Field('plist')]);
        Exit(v156.V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v161:=H.NewValue('mxObj.ObjPtr');
      v162:=Scalar('INTEGER');
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
        p11([v161]);
        H.Call('mxObj.chkType',[v161]);
        Exit(v161.V.Deref.V.Field('type').V.Clone);
      end;
      v162.V.Put(H.Lookup('mxScan.sy'));
      H.Call('mxScan.GetSy',[]);
      tmp163 := v162.V.Clone;
      if Matches(tmp163,H.Lookup('mxScan.lbr'),nil) then begin
        Exit(p122([]).V.Clone);
      end else
      if Matches(tmp163,H.Lookup('mxScan.lpar'),nil) then begin
        Exit(p127([]).V.Clone);
      end else
      if Matches(tmp163,H.Lookup('mxScan.set'),nil) then begin
        p4([H.Lookup('mxScan.of')]);
        Exit(H.Call('mxObj.MakeSet',[p121([])]).V.Clone);
      end else
      if Matches(tmp163,H.Lookup('mxScan.procedure'),nil) then begin
        Exit(p155([]).V.Clone);
      end else
      if Matches(tmp163,H.Lookup('mxScan.record'),nil) then begin
        Exit(p137([]).V.Clone);
      end else
      if Matches(tmp163,H.Lookup('mxScan.array'),nil) then begin
        Exit(p132([]).V.Clone);
      end else
      if Matches(tmp163,H.Lookup('mxScan.dynarr'),nil) then begin
        p4([H.Lookup('mxScan.of')]);
        Exit(H.Call('mxObj.MakeDynArr',[p121([]),Num(1)]).V.Clone);
      end else
      if Matches(tmp163,H.Lookup('mxScan.pointer'),nil) then begin
        Exit(p134([]).V.Clone);
      end else
      begin
        H.Call('mxScan.err',[Num(19)]);
      end;
      Exit(H.Lookup('mxObj.Any').V.Clone);
    end;
    function p164(const A: array of ICell): ICell; { importlist }
    var
      v165: ICell;
      v166: ICell;
      v167: ICell;
      v168: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v165:=A[0].V.Clone;
      v166:=Scalar('INTEGER');
      v167:=H.NewValue('mxObj.ObjPtr');
      v168:=Scalar('BOOLEAN');
      while Bool(ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.import')).V.Truth or ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.from')).V.Truth).V.Truth do begin
        ExCheckpoint;
        v168.V.Put(ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.from')));
        if v168.V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
            v167.V.Put(H.Lookup('mxObj.Ilg'));
          end
          else begin
            v167.V.Put(v165.V.Invoke([H.Lookup('mxScan.Id')]));
            H.Call('mxScan.GetSy',[]);
            if ArcBinary('#',v167.V.Deref.V.Field('mode'),H.Lookup('mxObj.modul')).V.Truth then begin
              H.Call('mxScan.err_id',[Num(42),v167.V.Deref.V.Field('id')]);
              v167.V.Put(H.Lookup('mxObj.Ilg'));
            end;
          end;
        end;
        p4([H.Lookup('mxScan.import')]);
        while True do begin
          ExCheckpoint;
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            v166.V.Put(H.Lookup('mxScan.Id'));
            H.Call('mxScan.GetSy',[]);
            if v168.V.Truth then begin
              H.Call('mxObj.FromImport',[v167,v166]);
            end
            else
            if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.colon')).V.Truth then begin
              H.Call('mxScan.GetSy',[]);
              if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
                H.Call('mxObj.Import',[v165.V.Invoke([H.Lookup('mxScan.Id')]),v166]);
              end;
              p4([H.Lookup('mxScan.ident')]);
            end
            else begin
              H.Call('mxObj.Import',[v165.V.Invoke([v166]),v166]);
            end;
          end
          else begin
            p4([H.Lookup('mxScan.ident')]);
          end;
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
          end
          else
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.semic')).V.Truth then begin
            Break;
          end
          else
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.coma')]);
          end
          else begin
            Break;
          end;
        end;
        p4([H.Lookup('mxScan.semic')]);
      end;
    end;
    function p169(const A: array of ICell): ICell; { conflict }
    var
      v170: ICell;
      v171: ICell;
      v172: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v170:=A[0].V.Clone;
      v171:=A[1].V.Clone;
      v172:=Scalar('INTEGER');
      if Bool(Bool(Bool(ArcBinary('=',v170.V.Deref.V.Field('mode'),H.Lookup('mxObj.proc')).V.Truth and ArcBinary('IN',H.Lookup('mxObj.forward'),v170.V.Deref.V.Field('tags')).V.Truth).V.Truth and ArcBinary('=',v171.V.Deref.V.Field('mode'),H.Lookup('mxObj.proc')).V.Truth).V.Truth and ArcUnary('NOT',ArcBinary('IN',H.Lookup('mxObj.duplicate'),v171.V.Deref.V.Field('tags'))).V.Truth).V.Truth then begin
        v172.V.Put(H.Call('mxObj.ProcCmp?',[v171.V.Deref.V.Field('type'),v170.V.Deref.V.Field('type')]));
        if ArcBinary('#',v172,Num(0)).V.Truth then begin
          H.Call('mxScan.err_id',[v172,v170.V.Deref.V.Field('id')]);
        end;
        Builtin('EXCL',[v170.V.Deref.V.Field('tags'),H.Lookup('mxObj.forward')]);
        H.Call('mxGen.ProcEqu',[v171,v170]);
      end
      else
      if Bool(Bool(ArcBinary('=',v171.V.Deref.V.Field('mode'),H.Lookup('mxObj.typ')).V.Truth and ArcBinary('=',v170.V.Deref.V.Field('mode'),H.Lookup('mxObj.typ')).V.Truth).V.Truth and ArcBinary('=',v170.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.hidden')).V.Truth).V.Truth then begin
        if ArcBinary('#',H.Lookup('mxObj.CurBlock'),v1).V.Truth then begin
          H.Call('mxScan.err',[Num(68)]);
          Exit;
        end;
        H.Call('mxObj.set_hidden',[v170.V.Deref.V.Field('type'),v171.V.Deref.V.Field('type')]);
      end
      else begin
        H.Call('mxScan.err_id',[Num(47),v171.V.Deref.V.Field('id')]);
      end;
    end;
    function p173(const A: array of ICell): ICell; { IniSTORAGE }
    var
      v179: ICell;
      v180: ICell;
      function p174(const A: array of ICell): ICell; { new }
      var
        v175: ICell;
        v176: ICell;
        v177: ICell;
        v178: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v175:=A[0].V.Clone;
        v176:=A[1].V.Clone;
        v177:=A[2].V.Clone;
        v178:=H.NewValue('mxObj.ObjPtr');
        H.Call('mxObj.NewObj',[v178,H.Lookup('mxObj.std_proc')]);
        StoreValue(v178.V.Deref.V.Field('no'),v175);
        StoreValue(v178.V.Deref.V.Field('type'),v176);
        StoreValue(v178.V.Deref.V.Field('tags'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.penetrate'),nil),H.Lookup('mxObj.forward'),nil));
        H.Call('mxObj.DclInScope',[H.Lookup('mxObj.SuperProc').V.Deref.V.Field('head'),H.Call('mxScan.str_id',[v177]),v178]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v179:=H.NewValue('mxObj.TypePtr');
      v180:=H.NewValue('mxObj.ObjPtr');
      v179.V.Put(H.Call('mxObj.MakeProcType',[]));
      v180.V.Put(H.Call('mxObj.AppParm',[v179,H.Lookup('mxScan.DmId'),H.Lookup('mxObj.addrp'),AddRange(Scalar('BITSET'),H.Lookup('mxObj.varpar'),nil)]));
      v180.V.Put(H.Call('mxObj.AppParm',[v179,H.Lookup('mxScan.DmId'),H.Lookup('mxObj.intp'),Scalar('BITSET')]));
      H.Call('mxObj.ProcType',[v179]);
      H.Call('mxGen.scanParms',[v179.V.Deref.V.Field('plist')]);
      p174([H.Lookup('mxGen._new'),v179,TextValue(#78#69#87)]);
      p174([H.Lookup('mxGen._dispose'),v179,TextValue(#68#73#83#80#79#83#69)]);
      v179.V.Put(H.Call('mxObj.MakeProcType',[]));
      v180.V.Put(H.Call('mxObj.AppParm',[v179,H.Lookup('mxScan.DmId'),H.Lookup('mxObj.addrp'),AddRange(Scalar('BITSET'),H.Lookup('mxObj.varpar'),nil)]));
      v180.V.Put(H.Call('mxObj.AppParm',[v179,H.Lookup('mxScan.DmId'),H.Lookup('mxObj.intp'),AddRange(Scalar('BITSET'),H.Lookup('mxObj.varpar'),nil)]));
      v180.V.Put(H.Call('mxObj.AppParm',[v179,H.Lookup('mxScan.DmId'),H.Lookup('mxObj.intp'),Scalar('BITSET')]));
      v180.V.Put(H.Call('mxObj.AppParm',[v179,H.Lookup('mxScan.DmId'),H.Lookup('mxObj.intp'),Scalar('BITSET')]));
      H.Call('mxObj.ProcType',[v179]);
      H.Call('mxGen.scanParms',[v179.V.Deref.V.Field('plist')]);
      p174([H.Lookup('mxGen._resize'),v179,TextValue(#82#69#83#73#90#69)]);
    end;
    function p181(const A: array of ICell): ICell; { compare }
    var
      v182: ICell;
      v183: ICell;
      v184: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v182:=A[0].V.Clone;
      v183:=A[1].V.Clone;
      v184:=Scalar('INTEGER');
      if Bool(ArcBinary('=',v182.V.Deref.V.Field('mode'),H.Lookup('mxObj.inv')).V.Truth or ArcBinary('=',v183.V.Deref.V.Field('mode'),H.Lookup('mxObj.inv')).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(ArcBinary('#',v183.V.Deref.V.Field('mode'),H.Lookup('mxObj.proc')).V.Truth and Bool(ArcBinary('#',v183.V.Deref.V.Field('mode'),H.Lookup('mxObj.vari')).V.Truth or ArcBinary('#',v183.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.proctype')).V.Truth).V.Truth).V.Truth then begin
        H.Call('mxScan.err_id',[Num(50),v183.V.Deref.V.Field('id')]);
        Exit;
      end;
      v184.V.Put(H.Call('mxObj.ProcCmp?',[v182.V.Deref.V.Field('type'),v183.V.Deref.V.Field('type')]));
      if ArcBinary('#',v184,Num(0)).V.Truth then begin
        H.Call('mxScan.err_id',[v184,v183.V.Deref.V.Field('id')]);
      end
      else begin
        if ArcUnary('NOT',ArcBinary('IN',H.Lookup('mxObj.forward'),v182.V.Deref.V.Field('tags'))).V.Truth then begin
          H.Call('mxScan.err_id',[Num(15),v182.V.Deref.V.Field('id')]);
        end;
        Builtin('EXCL',[v182.V.Deref.V.Field('tags'),H.Lookup('mxObj.forward')]);
        if ArcBinary('=',v183.V.Deref.V.Field('mode'),H.Lookup('mxObj.vari')).V.Truth then begin
          Builtin('INCL',[v182.V.Deref.V.Field('tags'),H.Lookup('mxObj.varpar')]);
        end;
        StoreValue(v182.V.Deref.V.Field('scope'),v183.V.Deref.V.Field('scope'));
        StoreValue(v182.V.Deref.V.Field('addr'),v183.V.Deref.V.Field('addr'));
      end;
    end;
    function p185(const A: array of ICell): ICell; { compare_storage }
    var
      v186: ICell;
      function p187(const A: array of ICell): ICell; { check }
      var
        v188: ICell;
        v189: ICell;
        v190: ICell;
        v191: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v188:=A[0].V.Clone;
        v189:=A[1].V.Clone;
        v190:=H.NewValue('mxObj.ObjPtr');
        v191:=H.NewValue('mxObj.ObjPtr');
        if ArcUnary('NOT',H.Call('mxObj.VisInScope?',[H.Lookup('mxObj.SuperProc').V.Deref.V.Field('head'),H.Call('mxScan.str_id',[v188]),v190])).V.Truth then begin
          Builtin('ASSERT',[Bool(False)]);
        end;
        if ArcUnary('NOT',H.Call('mxObj.VisInScope?',[v186.V.Deref.V.Field('head'),H.Call('mxScan.str_id',[v189]),v191])).V.Truth then begin
          Exit;
        end;
        p181([v190,v191]);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v186:=A[0].V.Clone;
      if ArcBinary('#',v186.V.Deref.V.Field('mode'),H.Lookup('mxObj.modul')).V.Truth then begin
        H.Call('mxScan.err',[Num(42)]);
        Exit;
      end;
      p187([TextValue(#78#69#87),TextValue(#65#76#76#79#67#65#84#69)]);
      p187([TextValue(#68#73#83#80#79#83#69),TextValue(#68#69#65#76#76#79#67#65#84#69)]);
      p187([TextValue(#82#69#83#73#90#69),TextValue(#82#69#65#76#76#79#67#65#84#69)]);
    end;
    function p192(const A: array of ICell): ICell; { rts_list }
    var
      v193: ICell;
      v194: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v193:=H.NewValue('mxObj.ObjPtr');
      v194:=H.NewValue('mxObj.ObjPtr');
      Builtin('ASSERT',[ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.with'))]);
      H.Call('mxScan.GetSy',[]);
      if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
        H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
        Exit;
      end;
      if ArcBinary('#',H.Call('mxScan.str_id',[TextValue(#83#84#79#82#65#71#69)]),H.Lookup('mxScan.Id')).V.Truth then begin
        H.Call('mxScan.err_id',[Num(14),H.Lookup('mxScan.Id')]);
      end;
      H.Call('mxScan.GetSy',[]);
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lpar')).V.Truth then begin
        H.Call('mxScan.GetSy',[]);
        while True do begin
          ExCheckpoint;
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
            Break;
          end;
          v194.V.Put(H.Call('mxObj.VisInScope',[H.Lookup('mxObj.SuperProc').V.Deref.V.Field('head'),H.Lookup('mxScan.Id')]));
          H.Call('mxScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.colon')).V.Truth then begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.colon')]);
            Break;
          end;
          H.Call('mxScan.GetSy',[]);
          p11([v193]);
          p181([v194,v193]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.semic')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
          end
          else begin
            Break;
          end;
        end;
        p4([H.Lookup('mxScan.rpar')]);
      end
      else
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.colon')).V.Truth then begin
        H.Call('mxScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
          H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
        end
        else begin
          v193.V.Put(H.Call('mxObj.Vis',[H.Lookup('mxScan.Id')]));
          H.Call('mxScan.GetSy',[]);
          p185([v193]);
        end;
      end
      else begin
        H.Call('mxScan.err',[Num(36)]);
      end;
      p4([H.Lookup('mxScan.semic')]);
    end;
    function p195(const A: array of ICell): ICell; { Block }
    var
      v249: ICell;
      tmp250: ICell;
      function p196(const A: array of ICell): ICell; { ConstDcl }
      var
        v197: ICell;
        v198: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v197:=H.NewValue('mxObj.ObjPtr');
        v198:=H.NewValue('mxGen.ObjPtr');
        Builtin('ASSERT',[ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.const'))]);
        H.Call('mxScan.GetSy',[]);
        while ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth do begin
          ExCheckpoint;
          H.Call('mxObj.NewObj',[v197,H.Lookup('mxObj.cons')]);
          H.Call('mxObj.Dcl',[H.Lookup('mxScan.Id'),v197]);
          H.Call('mxScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.equ')).V.Truth then begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.equ')]);
            Exit;
          end;
          H.Call('mxScan.GetSy',[]);
          Builtin('INCL',[v197.V.Deref.V.Field('tags'),H.Lookup('mxObj.undefined')]);
          p10([v198]);
          H.Call('mxGen.const_dcl',[v198,v197]);
          Builtin('EXCL',[v197.V.Deref.V.Field('tags'),H.Lookup('mxObj.undefined')]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.semic')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
          end
          else
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.semic')]);
          end
          else begin
            p4([H.Lookup('mxScan.semic')]);
            Exit;
          end;
        end;
      end;
      function p199(const A: array of ICell): ICell; { VarDcl }
      var
        v200: ICell;
        function p201(const A: array of ICell): ICell; { VarDclList }
        var
          v202: ICell;
          v203: ICell;
          v204: ICell;
          v205: ICell;
          v206: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v202:=H.NewValue('coolSystem.QUEUE');
          v203:=Scalar('INTEGER');
          v204:=H.NewValue('mxObj.ObjPtr');
          v205:=Scalar('BITSET');
          v206:=H.NewValue('mxObj.TypePtr');
          Builtin('ASSERT',[ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident'))]);
          H.Call('coolSystem.fifo',[v202]);
          p112([v202,H.Lookup('mxScan.colon')]);
          H.Call('mxScan.GetSy',[]);
          if v200.V.Truth then begin
            v205.V.Put(AddRange(Scalar('BITSET'),H.Lookup('mxObj.RO'),nil));
          end
          else begin
            v205.V.Put(Scalar('BITSET'));
          end;
          v206.V.Put(p121([]));
          while H.Call('coolSystem.pop',[v202,v203]).V.Truth do begin
            ExCheckpoint;
            H.Call('mxObj.NewObj',[v204,H.Lookup('mxObj.vari')]);
            StoreValue(v204.V.Deref.V.Field('type'),v206);
            StoreValue(v204.V.Deref.V.Field('tags'),v205);
            H.Call('mxObj.Dcl',[v203,v204]);
            H.Call('mxGen.dclVar',[v204]);
          end;
          H.Call('coolSystem.clear',[v202]);
        end;
      begin
        Result:=nil;
        CheckCount(A,1);
        v200:=A[0].V.Clone;
        H.Call('mxScan.GetSy',[]);
        while ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth do begin
          ExCheckpoint;
          p201([]);
          p4([H.Lookup('mxScan.semic')]);
        end;
      end;
      function p207(const A: array of ICell): ICell; { TypeDcl }
      var
        v208: ICell;
        v209: ICell;
        v210: ICell;
        v211: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v208:=Scalar('INTEGER');
        v209:=H.NewValue('mxObj.ObjPtr');
        v210:=H.NewValue('mxObj.ObjPtr');
        v211:=H.NewValue('mxObj.TypePtr');
        Builtin('ASSERT',[ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.type'))]);
        H.Call('mxScan.GetSy',[]);
        while ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth do begin
          ExCheckpoint;
          v208.V.Put(H.Lookup('mxScan.Id'));
          H.Call('mxScan.GetSy',[]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.equ')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            if H.Call('mxObj.VisInScope?',[H.Lookup('mxObj.CurBlock').V.Deref.V.Field('head'),v208,v210]).V.Truth then begin
              if Bool(ArcBinary('=',v210.V.Deref.V.Field('mode'),H.Lookup('mxObj.typ')).V.Truth and ArcBinary('=',v210.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.hidden')).V.Truth).V.Truth then begin
                if ArcBinary('#',H.Lookup('mxObj.CurBlock'),v1).V.Truth then begin
                  H.Call('mxScan.err',[Num(68)]);
                end;
                H.Call('mxObj.set_hidden',[v210.V.Deref.V.Field('type'),p121([])]);
              end
              else begin
                H.Call('mxScan.err_id',[Num(15),v208]);
                v211.V.Put(p121([]));
              end;
            end
            else begin
              H.Call('mxObj.NewObj',[v209,H.Lookup('mxObj.typ')]);
              H.Call('mxObj.Dcl',[v208,v209]);
              StoreValue(v209.V.Deref.V.Field('scope'),Num(0));
              Builtin('INCL',[v209.V.Deref.V.Field('tags'),H.Lookup('mxObj.undefined')]);
              StoreValue(v209.V.Deref.V.Field('type'),p121([]));
              Builtin('EXCL',[v209.V.Deref.V.Field('tags'),H.Lookup('mxObj.undefined')]);
              if ArcBinary('=',v209.V.Deref.V.Field('type').V.Deref.V.Field('obj'),Scalar('ADDRESS')).V.Truth then begin
                StoreValue(v209.V.Deref.V.Field('type').V.Deref.V.Field('obj'),v209);
              end;
            end;
          end
          else
          if Bool(ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.semic')).V.Truth and ArcBinary('=',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.def')).V.Truth).V.Truth then begin
            H.Call('mxObj.NewObj',[v209,H.Lookup('mxObj.typ')]);
            StoreValue(v209.V.Deref.V.Field('type'),H.Call('mxObj.MakeHidden',[Num(1)]));
            StoreValue(v209.V.Deref.V.Field('scope'),Num(0));
            H.Call('mxObj.Dcl',[v208,v209]);
            if ArcBinary('=',v209.V.Deref.V.Field('type').V.Deref.V.Field('obj'),Scalar('ADDRESS')).V.Truth then begin
              StoreValue(v209.V.Deref.V.Field('type').V.Deref.V.Field('obj'),v209);
            end;
          end
          else begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.equ')]);
          end;
          p4([H.Lookup('mxScan.semic')]);
        end;
      end;
      function p212(const A: array of ICell): ICell; { ModuleDcl }
      var
        v213: ICell;
        v214: ICell;
        v215: ICell;
        v216: ICell;
        v217: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v213:=Scalar('INTEGER');
        v214:=Scalar('INTEGER');
        v215:=H.NewValue('coolSystem.QUEUE');
        v216:=H.NewValue('mxObj.ObjPtr');
        v217:=Scalar('BITSET');
        Builtin('ASSERT',[ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.module'))]);
        H.Call('mxScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
          H.Call('mxScan.Fault',[Num(8),TextValue('')]);
        end;
        v214.V.Put(H.Lookup('mxScan.Id'));
        H.Call('mxScan.GetSy',[]);
        p4([H.Lookup('mxScan.semic')]);
        H.Call('mxObj.NewObj',[v216,H.Lookup('mxObj.modul')]);
        StoreValue(v216.V.Deref.V.Field('addr'),v2);
        Builtin('INC',[v2]);
        H.Call('mxObj.Dcl',[v214,v216]);
        H.Call('mxObj.EnterBlock',[v216]);
        p164([H.Lookup('mxObj.VisOut')]);
        H.Call('coolSystem.fifo',[v215]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.export')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.qualified')).V.Truth then begin
            Builtin('INCL',[v216.V.Deref.V.Field('tags'),H.Lookup('mxObj.qualified')]);
            H.Call('mxScan.GetSy',[]);
          end;
          p112([v215,H.Lookup('mxScan.semic')]);
          H.Call('mxScan.GetSy',[]);
        end;
        p195([]);
        v217.V.Put(H.Lookup('mxScan.opts'));
        Builtin('INCL',[H.Lookup('mxScan.opts'),ArcBinary('-',Builtin('ORD',[TextValue(#65)]),Builtin('ORD',[TextValue(#65)]))]);
        while H.Call('coolSystem.pop',[v215,v213]).V.Truth do begin
          ExCheckpoint;
          H.Call('mxObj.Export',[v213]);
        end;
        H.Call('coolSystem.clear',[v215]);
        H.Call('mxObj.ExitModule',[Callback(@p169)]);
        H.Lookup('mxScan.opts').V.Put(v217);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
          if ArcBinary('#',H.Lookup('mxScan.Id'),v214).V.Truth then begin
            H.Call('mxScan.err',[Num(8)]);
          end;
          H.Call('mxScan.GetSy',[]);
        end
        else begin
          H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
        end;
        p4([H.Lookup('mxScan.semic')]);
      end;
      function p218(const A: array of ICell): ICell; { proc_comp }
      var
        v219: ICell;
        v220: ICell;
        v221: ICell;
        v222: ICell;
        v223: ICell;
        v224: ICell;
        v225: ICell;
        v226: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v219:=A[0].V.Clone;
        v220:=H.NewValue('mxObj.ObjPtr');
        v221:=Scalar('BOOLEAN');
        v222:=H.NewValue('mxObj.ObjPtr');
        v223:=Scalar('BITSET');
        v224:=Scalar('INTEGER');
        v225:=H.NewValue('coolSystem.QUEUE');
        v226:=Scalar('BOOLEAN');
        if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lpar')).V.Truth then begin
          if ArcBinary('#',v219.V.Deref.V.Field('plist'),Scalar('ADDRESS')).V.Truth then begin
            H.Call('mxScan.err',[Num(49)]);
          end;
          Exit;
        end;
        v222.V.Put(v219.V.Deref.V.Field('plist'));
        H.Call('mxScan.GetSy',[]);
        H.Call('coolSystem.fifo',[v225]);
        while True do begin
          ExCheckpoint;
          v223.V.Put(Scalar('BITSET'));
          v226.V.Put(Bool(False));
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.var')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            Builtin('INCL',[v223,H.Lookup('mxObj.varpar')]);
          end
          else
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.val')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            v226.V.Put(Bool(True));
          end
          else
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            Break;
          end;
          p112([v225,H.Lookup('mxScan.colon')]);
          H.Call('mxScan.GetSy',[]);
          v221.V.Put(ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.array')));
          if v221.V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            p4([H.Lookup('mxScan.of')]);
          end;
          p11([v220]);
          H.Call('mxObj.chkType',[v220]);
          while Bool(ArcBinary('#',v222,Scalar('ADDRESS')).V.Truth and H.Call('coolSystem.pop',[v225,v224]).V.Truth).V.Truth do begin
            ExCheckpoint;
            if v221.V.Truth then begin
              if ArcBinary('#',v222.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
                H.Call('mxScan.err_id',[Num(21),v224]);
              end
              else begin
                H.Call('mxObj.TypeCmp',[v222.V.Deref.V.Field('type').V.Deref.V.Field('base'),v220.V.Deref.V.Field('type')]);
                StoreValue(v222.V.Deref.V.Field('type').V.Deref.V.Field('base'),v220.V.Deref.V.Field('type'));
              end;
            end
            else begin
              H.Call('mxObj.TypeCmp',[v222.V.Deref.V.Field('type'),v220.V.Deref.V.Field('type')]);
              StoreValue(v222.V.Deref.V.Field('type'),v220.V.Deref.V.Field('type'));
            end;
            if ArcBinary('#',v223,ArcBinary('*',v222.V.Deref.V.Field('tags'),AddRange(Scalar('BITSET'),H.Lookup('mxObj.varpar'),nil))).V.Truth then begin
              H.Call('mxScan.err_id',[Num(21),v224]);
            end;
            StoreValue(v222.V.Deref.V.Field('id'),v224);
            if v226.V.Truth then begin
              Builtin('INCL',[v222.V.Deref.V.Field('tags'),H.Lookup('mxObj.RO')]);
            end;
            v222.V.Put(v222.V.Deref.V.Field('next'));
          end;
          if Bool(ArcBinary('=',v222,Scalar('ADDRESS')).V.Truth and H.Call('coolSystem.pop',[v225,v224]).V.Truth).V.Truth then begin
            H.Call('mxScan.err_id',[Num(49),v224]);
          end;
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rpar')).V.Truth then begin
            p4([H.Lookup('mxScan.semic')]);
          end;
        end;
        H.Call('coolSystem.clear',[v225]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.seq')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          v223.V.Put(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.seqpar'),nil),H.Lookup('mxObj.RO'),nil));
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.var')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            v223.V.Put(ArcBinary('/',v223,AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.varpar'),nil),H.Lookup('mxObj.RO'),nil)));
          end;
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            StoreValue(v222.V.Deref.V.Field('id'),H.Lookup('mxScan.Id'));
          end
          else begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
          end;
          H.Call('mxScan.GetSy',[]);
          p4([H.Lookup('mxScan.colon')]);
          p11([v220]);
          H.Call('mxObj.chkType',[v220]);
          if ArcBinary('=',v222,Scalar('ADDRESS')).V.Truth then begin
            H.Call('mxScan.err',[Num(49)]);
          end
          else begin
            if ArcBinary('#',v222.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
              H.Call('mxScan.err_id',[Num(21),v222.V.Deref.V.Field('id')]);
            end
            else begin
              H.Call('mxObj.TypeCmp',[v222.V.Deref.V.Field('type').V.Deref.V.Field('base'),v220.V.Deref.V.Field('type')]);
              StoreValue(v222.V.Deref.V.Field('type').V.Deref.V.Field('base'),v220.V.Deref.V.Field('type'));
            end;
            if ArcBinary('#',v222.V.Deref.V.Field('tags'),v223).V.Truth then begin
              H.Call('mxScan.err_id',[Num(21),v222.V.Deref.V.Field('id')]);
            end;
            v222.V.Put(v222.V.Deref.V.Field('next'));
          end;
        end;
        p4([H.Lookup('mxScan.rpar')]);
        if ArcBinary('#',v222,Scalar('ADDRESS')).V.Truth then begin
          H.Call('mxScan.err',[Num(49)]);
        end;
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.colon')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          p11([v220]);
          H.Call('mxObj.chkType',[v220]);
          H.Call('mxObj.chkSimple',[v220.V.Deref.V.Field('type')]);
          if ArcBinary('=',v219.V.Deref.V.Field('mode'),H.Lookup('mxObj.functype')).V.Truth then begin
            H.Call('mxObj.TypeCmp',[v219.V.Deref.V.Field('base'),v220.V.Deref.V.Field('type')]);
            StoreValue(v219.V.Deref.V.Field('base'),v220.V.Deref.V.Field('type'));
          end
          else begin
            H.Call('mxScan.err',[Num(21)]);
          end;
        end
        else
        if ArcBinary('#',v219.V.Deref.V.Field('mode'),H.Lookup('mxObj.proctype')).V.Truth then begin
          H.Call('mxScan.err',[Num(21)]);
        end;
      end;
      function p227(const A: array of ICell): ICell; { headType }
      var
        v228: ICell;
        v229: ICell;
        v230: ICell;
        v231: ICell;
        v232: ICell;
        v233: ICell;
        v234: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v228:=H.NewValue('mxObj.TypePtr');
        v229:=H.NewValue('mxObj.TypePtr');
        v230:=Scalar('BITSET');
        v231:=H.NewValue('mxObj.ObjPtr');
        v232:=H.NewValue('mxObj.ObjPtr');
        v233:=H.NewValue('coolSystem.QUEUE');
        v234:=Scalar('INTEGER');
        v228.V.Put(H.Call('mxObj.MakeProcType',[]));
        if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lpar')).V.Truth then begin
          H.Call('mxObj.ProcType',[v228]);
          Exit(v228.V.Clone);
        end;
        H.Call('mxScan.GetSy',[]);
        H.Call('coolSystem.fifo',[v233]);
        while True do begin
          ExCheckpoint;
          v230.V.Put(Scalar('BITSET'));
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.var')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            Builtin('INCL',[v230,H.Lookup('mxObj.varpar')]);
          end
          else
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.val')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            if ArcBinary('=',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.def')).V.Truth then begin
              H.Call('mxScan.err',[Num(37)]);
            end
            else begin
              Builtin('INCL',[v230,H.Lookup('mxObj.RO')]);
            end;
          end
          else
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            Break;
          end;
          p112([v233,H.Lookup('mxScan.colon')]);
          H.Call('mxScan.GetSy',[]);
          v229.V.Put(p115([]));
          while H.Call('coolSystem.pop',[v233,v234]).V.Truth do begin
            ExCheckpoint;
            v232.V.Put(H.Call('mxObj.AppParm',[v228,v234,v229,v230]));
          end;
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rpar')).V.Truth then begin
            p4([H.Lookup('mxScan.semic')]);
          end;
        end;
        H.Call('coolSystem.clear',[v233]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.seq')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          v230.V.Put(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.seqpar'),nil),H.Lookup('mxObj.RO'),nil));
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.var')).V.Truth then begin
            H.Call('mxScan.GetSy',[]);
            v230.V.Put(ArcBinary('/',v230,AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.varpar'),nil),H.Lookup('mxObj.RO'),nil)));
          end;
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
            v234.V.Put(H.Lookup('mxScan.DmId'));
          end
          else begin
            v234.V.Put(H.Lookup('mxScan.Id'));
          end;
          H.Call('mxScan.GetSy',[]);
          p4([H.Lookup('mxScan.colon')]);
          p11([v231]);
          H.Call('mxObj.chkType',[v231]);
          v232.V.Put(H.Call('mxObj.AppParm',[v228,v234,H.Call('mxObj.MakeFlx',[v231.V.Deref.V.Field('type')]),v230]));
        end;
        p4([H.Lookup('mxScan.rpar')]);
        p118([v228]);
        H.Call('mxGen.scanParms',[v228.V.Deref.V.Field('plist')]);
        Exit(v228.V.Clone);
      end;
      function p235(const A: array of ICell): ICell; { ProcHead }
      var
        v236: ICell;
        v237: ICell;
        v238: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v236:=A[0];
        v237:=Scalar('BOOLEAN');
        v238:=Scalar('INTEGER');
        Builtin('ASSERT',[ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.procedure'))]);
        H.Call('mxScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
          H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
          v238.V.Put(H.Lookup('mxScan.DmId'));
        end
        else begin
          v238.V.Put(H.Lookup('mxScan.Id'));
        end;
        H.Call('mxScan.GetSy',[]);
        v237.V.Put(Bool(H.Call('mxObj.VisInScope?',[H.Lookup('mxObj.CurBlock').V.Deref.V.Field('head'),v238,v236]).V.Truth and ArcBinary('IN',H.Lookup('mxObj.forward'),v236.V.Deref.V.Field('tags')).V.Truth));
        if v237.V.Truth then begin
          p218([v236.V.Deref.V.Field('type')]);
        end
        else begin
          H.Call('mxObj.NewObj',[v236,H.Lookup('mxObj.proc')]);
          StoreValue(v236.V.Deref.V.Field('type'),p227([]));
          H.Call('mxObj.Dcl',[v238,v236]);
        end;
        p4([H.Lookup('mxScan.semic')]);
        if Bool(ArcUnary('NOT',v237).V.Truth and ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.code')).V.Truth).V.Truth then begin
          H.Call('mxGen.dclProc',[v236]);
        end;
      end;
      function p239(const A: array of ICell): ICell; { CodeProc }
      var
        v240: ICell;
        v241: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v240:=A[0].V.Clone;
        v241:=H.NewValue('mxGen.ObjPtr');
        Builtin('INCL',[v240.V.Deref.V.Field('tags'),H.Lookup('mxObj.code_proc')]);
        H.Call('mxGen.enterCodeProc',[v240]);
        while ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.end')).V.Truth do begin
          ExCheckpoint;
          p10([v241]);
          if Bool(ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.semic')).V.Truth or ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.rpar')).V.Truth).V.Truth then begin
            H.Call('mxScan.err',[Num(26)]);
            H.Call('mxScan.GetSy',[]);
          end;
          H.Call('mxGen.code_expr',[v240,v241]);
        end;
        H.Call('mxScan.GetSy',[]);
        H.Call('mxGen.exitCodeProc',[v240]);
      end;
      function p242(const A: array of ICell): ICell; { dclParms }
      var
        v243: ICell;
        v244: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v243:=A[0].V.Clone;
        v244:=H.NewValue('mxObj.ObjPtr');
        while Bool(ArcBinary('#',v243,Scalar('ADDRESS')).V.Truth and ArcBinary('>=',v243.V.Deref.V.Field('id'),Num(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          H.Call('mxObj.NewObj',[v244,H.Lookup('mxObj.vari')]);
          StoreValue(v244.V.Deref.V.Field('type'),v243.V.Deref.V.Field('type'));
          StoreValue(v244.V.Deref.V.Field('tags'),v243.V.Deref.V.Field('tags'));
          H.Call('mxGen.dclParm',[v244,v243]);
          H.Call('mxObj.Dcl',[v243.V.Deref.V.Field('id'),v244]);
          v243.V.Put(v243.V.Deref.V.Field('next'));
        end;
      end;
      function p245(const A: array of ICell): ICell; { ProcDcl }
      var
        v246: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v246:=H.NewValue('mxObj.ObjPtr');
        p235([v246]);
        if ArcBinary('=',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.def')).V.Truth then begin
          Exit;
        end;
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.forward')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          p4([H.Lookup('mxScan.semic')]);
          if ArcBinary('IN',H.Lookup('mxObj.forward'),v246.V.Deref.V.Field('tags')).V.Truth then begin
            H.Call('mxScan.err',[Num(63)]);
          end;
          Builtin('INCL',[v246.V.Deref.V.Field('tags'),H.Lookup('mxObj.forward')]);
          Exit;
        end
        else
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.code')).V.Truth then begin
          if ArcBinary('IN',H.Lookup('mxObj.forward'),v246.V.Deref.V.Field('tags')).V.Truth then begin
            H.Call('mxScan.err',[Num(15)]);
          end;
          H.Call('mxScan.GetSy',[]);
          p239([v246]);
        end
        else begin
          Builtin('EXCL',[v246.V.Deref.V.Field('tags'),H.Lookup('mxObj.forward')]);
          H.Call('mxObj.EnterBlock',[v246]);
          H.Call('mxGen.enterProc',[v246]);
          p242([v246.V.Deref.V.Field('type').V.Deref.V.Field('plist')]);
          p195([]);
          H.Call('mxGen.exitProc',[v246,H.Lookup('mxSym.put_xpos')]);
          H.Call('mxObj.ExitProc',[]);
        end;
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
          if Bool(ArcBinary('#',v246.V.Deref.V.Field('id'),H.Lookup('mxScan.DmId')).V.Truth and ArcBinary('#',v246.V.Deref.V.Field('id'),H.Lookup('mxScan.Id')).V.Truth).V.Truth then begin
            H.Call('mxScan.err_id',[Num(8),v246.V.Deref.V.Field('id')]);
          end;
          H.Call('mxScan.GetSy',[]);
        end
        else begin
          H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
        end;
        p4([H.Lookup('mxScan.semic')]);
      end;
      function p247(const A: array of ICell): ICell; { checkFWDproc }
      var
        v248: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v248:=H.NewValue('mxObj.ObjPtr');
        v248.V.Put(H.Call('mxObj.locals',[]));
        while ArcBinary('#',v248,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if Bool(Bool(ArcBinary('=',v248.V.Deref.V.Field('mode'),H.Lookup('mxObj.proc')).V.Truth and ArcBinary('IN',H.Lookup('mxObj.forward'),v248.V.Deref.V.Field('tags')).V.Truth).V.Truth and ArcUnary('NOT',ArcBinary('IN',H.Lookup('mxObj.duplicate'),v248.V.Deref.V.Field('tags'))).V.Truth).V.Truth then begin
            H.Call('mxScan.err_id',[Num(58),v248.V.Deref.V.Field('id')]);
          end;
          v248.V.Put(v248.V.Deref.V.Field('next'));
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v249:=Scalar('BITSET');
      H.Call('coolSystem.fifo',[v108]);
      while True do begin
        ExCheckpoint;
        tmp250 := H.Lookup('mxScan.sy').V.Clone;
        if Matches(tmp250,H.Lookup('mxScan.const'),nil) then begin
          p196([]);
        end else
        if Matches(tmp250,H.Lookup('mxScan.var'),nil) then begin
          p199([Bool(False)]);
        end else
        if Matches(tmp250,H.Lookup('mxScan.val'),nil) then begin
          if ArcBinary('#',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.def')).V.Truth then begin
            H.Call('mxScan.err',[Num(77)]);
          end;
          p199([Bool(True)]);
        end else
        if Matches(tmp250,H.Lookup('mxScan.type'),nil) then begin
          p207([]);
        end else
        if Matches(tmp250,H.Lookup('mxScan.module'),nil) then begin
          p109([]);
          p212([]);
          H.Call('coolSystem.fifo',[v108]);
        end else
        if Matches(tmp250,H.Lookup('mxScan.procedure'),nil) then begin
          p109([]);
          p245([]);
          H.Call('coolSystem.fifo',[v108]);
        end else
        if Matches(tmp250,H.Lookup('mxScan.with'),nil) then begin
          if ArcBinary('=',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.def')).V.Truth then begin
            H.Call('mxScan.err',[Num(37)]);
          end;
          if ArcBinary('#',H.Lookup('mxObj.CurBlock'),v1).V.Truth then begin
            H.Call('mxScan.err',[Num(68)]);
          end;
          p192([]);
        end else
        if Matches(tmp250,H.Lookup('mxScan.begin'),nil) or Matches(tmp250,H.Lookup('mxScan.end'),nil) then begin
          p109([]);
          Break;
        end else
        begin
          H.Call('mxScan.err',[Num(36)]);
          H.Call('mxScan.GetSy',[]);
        end;
      end;
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.begin')).V.Truth then begin
        H.Call('mxScan.GetSy',[]);
        if ArcBinary('=',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.def')).V.Truth then begin
          H.Call('mxScan.err',[Num(37)]);
        end;
        if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.end')).V.Truth then begin
          p86([]);
        end;
      end;
      p4([H.Lookup('mxScan.end')]);
      if ArcBinary('#',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.def')).V.Truth then begin
        v249.V.Put(H.Lookup('mxScan.opts'));
        Builtin('INCL',[H.Lookup('mxScan.opts'),ArcBinary('-',Builtin('ORD',[TextValue(#65)]),Builtin('ORD',[TextValue(#65)]))]);
        p247([]);
        H.Lookup('mxScan.opts').V.Put(v249);
      end;
      if Bool(ArcBinary('#',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.def')).V.Truth and ArcBinary('=',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth).V.Truth then begin
        H.Call('mxSym.outscope',[]);
      end;
    end;
    function p251(const A: array of ICell): ICell; { external }
    var
      v252: ICell;
      v253: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v252:=A[0].V.Clone;
      v253:=H.NewValue('mxObj.ObjPtr');
      if Bool(H.Call('mxObj.VisInScope?',[H.Lookup('mxObj.SuperProc').V.Deref.V.Field('head'),v252,v253]).V.Truth and ArcBinary('IN',H.Lookup('mxObj.complete'),v253.V.Deref.V.Field('tags')).V.Truth).V.Truth then begin
        Exit(v253.V.Clone);
      end;
      H.Call('mxSym.getsym',[v252]);
      Exit(H.Call('mxObj.VisInScope',[H.Lookup('mxObj.SuperProc').V.Deref.V.Field('head'),v252]).V.Clone);
    end;
    function p254(const A: array of ICell): ICell; { compilationUnit }
    var
      v255: ICell;
      v256: ICell;
      v257: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v255:=Scalar('INTEGER');
      v256:=Scalar('INTEGER');
      v257:=Scalar('INTEGER');
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.definition')).V.Truth then begin
        H.Call('mxScan.GetSy',[]);
        H.Lookup('mxPars.unit').V.Put(H.Lookup('coolDefs.def'));
      end
      else
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.implementation')).V.Truth then begin
        H.Call('mxScan.GetSy',[]);
        H.Lookup('mxPars.unit').V.Put(H.Lookup('coolDefs.imp'));
      end
      else begin
        H.Lookup('mxPars.unit').V.Put(H.Lookup('coolDefs.main'));
      end;
      if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.module')).V.Truth then begin
        H.Call('mxScan.Fault',[Num(6),TextValue('')]);
        Exit;
      end;
      H.Call('mxScan.GetSy',[]);
      if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
        H.Call('mxScan.Fault',[Num(6),TextValue('')]);
        Exit;
      end;
      H.Call('mxObj.NewObj',[v1,H.Lookup('mxObj.modul')]);
      StoreValue(v1.V.Deref.V.Field('addr'),Num(0));
      v2.V.Put(Num(1));
      H.Call('mxObj.Dcl',[H.Lookup('mxScan.Id'),v1]);
      H.Call('mxScan.id_str',[H.Lookup('mxScan.Id'),H.Lookup('mxPars.name')]);
      H.Call('mxSym.Ini',[]);
      H.Call('mxGen.Ini',[H.Lookup('mxPars.name'),H.Lookup('mxPars.cpu')]);
      H.Call('mxScan.GetSy',[]);
      v257.V.Put(Num(0));
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lbr')).V.Truth then begin
        H.Call('mxScan.GetSy',[]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.intval')).V.Truth then begin
          v257.V.Put(H.Lookup('mxScan.cVal'));
          H.Call('mxScan.GetSy',[]);
        end;
        p4([H.Lookup('mxScan.rbr')]);
      end;
      p4([H.Lookup('mxScan.semic')]);
      H.Call('mxObj.EnterBlock',[v1]);
      v255.V.Put(H.Call('coolSystem.time',[]));
      v256.V.Put(ArcUnary('-',Num(1)));
      if ArcBinary('=',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.imp')).V.Truth then begin
        StoreValue(v1.V.Deref.V.Field('head').V.Deref.V.Field('ctime'),ArcUnary('-',Num(1)));
        H.Call('mxSym.getsym',[v1.V.Deref.V.Field('id')]);
        v256.V.Put(v255);
        v255.V.Put(v1.V.Deref.V.Field('head').V.Deref.V.Field('ctime'));
      end
      else
      if ArcBinary('=',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.main')).V.Truth then begin
        StoreValue(v1.V.Deref.V.Field('head').V.Deref.V.Field('ctime'),v255);
        v256.V.Put(v255);
      end;
      p164([Callback(@p251)]);
      if ArcBinary('#',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.def')).V.Truth then begin
        H.Call('mxSym.createsym',[H.Lookup('mxPars.name'),H.Lookup('mxPars.unit'),v255,v256]);
      end;
      p195([]);
      if ArcBinary('=',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.def')).V.Truth then begin
        H.Call('mxSym.createsym',[H.Lookup('mxPars.name'),H.Lookup('mxPars.unit'),v255,v256]);
        if ArcBinary('=',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
          H.Call('mxSym.outscope',[]);
        end;
      end;
      H.Call('mxObj.ExitModule',[Callback(@p169)]);
      if Bool(ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth or ArcBinary('#',H.Lookup('mxScan.Id'),v1.V.Deref.V.Field('id')).V.Truth).V.Truth then begin
        H.Call('mxScan.err',[Num(8)]);
      end
      else begin
        H.Call('mxScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.period')).V.Truth then begin
          H.Call('mxScan.expc',[H.Lookup('mxScan.period')]);
        end;
      end;
      if Bool(Bool(ArcUnary('NOT',H.Lookup('mxScan.fault')).V.Truth and ArcBinary('=',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth).V.Truth and ArcBinary('#',H.Lookup('mxPars.unit'),H.Lookup('coolDefs.def')).V.Truth).V.Truth then begin
        H.Call('mxGen.GenCode',[H.Lookup('mxPars.name'),H.Lookup('mxSym.put_xpos'),v255,v256,v257,H.Lookup('mxPars.code')]);
      end;
      H.Call('mxSym.closesym',[]);
      H.Call('mxGen.Exi',[]);
      H.Call('mxSym.Exi',[]);
    end;
    function p259(const A: array of ICell): ICell; { IniSTANDARD }
    var
      v260: ICell;
      function p261(const A: array of ICell): ICell; { type0 }
      var
        v262: ICell;
        v263: ICell;
        v264: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v262:=A[0].V.Clone;
        v263:=A[1].V.Clone;
        v264:=H.NewValue('mxObj.ObjPtr');
        H.Call('mxObj.NewObj',[v264,H.Lookup('mxObj.typ')]);
        StoreValue(v264.V.Deref.V.Field('type'),v262);
        StoreValue(v264.V.Deref.V.Field('scope'),Num(0));
        H.Call('mxObj.Dcl',[H.Call('mxScan.str_id',[v263]),v264]);
        if ArcBinary('=',v264.V.Deref.V.Field('type').V.Deref.V.Field('obj'),Scalar('ADDRESS')).V.Truth then begin
          StoreValue(v264.V.Deref.V.Field('type').V.Deref.V.Field('obj'),v264);
        end;
        if v260.V.Truth then begin
          Builtin('INCL',[v264.V.Deref.V.Field('tags'),H.Lookup('mxObj.penetrate')]);
        end;
      end;
      function p265(const A: array of ICell): ICell; { type }
      var
        v266: ICell;
        v267: ICell;
        v268: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v266:=A[0];
        v267:=A[1].V.Clone;
        v268:=A[2].V.Clone;
        H.Call('mxObj.NewType',[v266,v267]);
        p261([v266,v268]);
      end;
      function p269(const A: array of ICell): ICell; { proc }
      var
        v270: ICell;
        v271: ICell;
        v272: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v270:=A[0].V.Clone;
        v271:=A[1].V.Clone;
        v272:=H.NewValue('mxObj.ObjPtr');
        H.Call('mxObj.NewObj',[v272,H.Lookup('mxObj.std_proc')]);
        StoreValue(v272.V.Deref.V.Field('no'),v271);
        StoreValue(v272.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
        if v260.V.Truth then begin
          Builtin('INCL',[v272.V.Deref.V.Field('tags'),H.Lookup('mxObj.penetrate')]);
        end;
        H.Call('mxObj.Dcl',[H.Call('mxScan.str_id',[v270]),v272]);
      end;
      function p273(const A: array of ICell): ICell; { const }
      var
        v274: ICell;
        v275: ICell;
        v276: ICell;
        v277: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v274:=A[0].V.Clone;
        v275:=A[1].V.Clone;
        v276:=A[2].V.Clone;
        v277:=H.NewValue('mxObj.ObjPtr');
        H.Call('mxObj.NewObj',[v277,H.Lookup('mxObj.cons')]);
        StoreValue(v277.V.Deref.V.Field('type'),v276);
        StoreValue(v277.V.Deref.V.Field('addr'),v275);
        StoreValue(v277.V.Deref.V.Field('tags'),AddRange(Scalar('BITSET'),H.Lookup('mxObj.penetrate'),nil));
        H.Call('mxObj.Dcl',[H.Call('mxScan.str_id',[v274]),v277]);
      end;
      function p278(const A: array of ICell): ICell; { IniSYSTEM }
      var
        v279: ICell;
        v280: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v279:=H.NewValue('mxObj.ObjPtr');
        v280:=H.NewValue('mxObj.ObjPtr');
        H.Call('mxObj.NewObj',[v279,H.Lookup('mxObj.modul')]);
        StoreValue(v279.V.Deref.V.Field('tags'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.qualified'),nil),H.Lookup('mxObj.complete'),nil));
        H.Call('mxObj.Dcl',[H.Call('mxScan.str_id',[TextValue(#83#89#83#84#69#77)]),v279]);
        H.Call('mxObj.EnterBlock',[v279]);
        p265([H.Lookup('mxObj.wordp'),H.Lookup('mxObj.word'),TextValue(#87#79#82#68)]);
        p265([H.Lookup('mxObj.addrp'),H.Lookup('mxObj.addr'),TextValue(#65#68#68#82#69#83#83)]);
        p269([TextValue(#65#68#82),H.Lookup('mxGen._adr')]);
        v280.V.Put(v279.V.Deref.V.Field('head').V.Deref.V.Field('locals'));
        while ArcBinary('#',v280,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          H.Call('mxObj.Export',[v280.V.Deref.V.Field('id')]);
          v280.V.Put(v280.V.Deref.V.Field('next'));
        end;
        H.Call('mxObj.ExitModule',[Callback(@p169)]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v260:=Scalar('BOOLEAN');
      v260.V.Put(Bool(True));
      p265([H.Lookup('mxObj.intp'),H.Lookup('mxObj.int'),TextValue(#73#78#84#69#71#69#82)]);
      p265([H.Lookup('mxObj.charp'),H.Lookup('mxObj.char'),TextValue(#67#72#65#82)]);
      p265([H.Lookup('mxObj.procp'),H.Lookup('mxObj.proctype'),TextValue(#80#82#79#67)]);
      StoreValue(H.Lookup('mxObj.procp').V.Deref.V.Field('base'),Scalar('ADDRESS'));
      StoreValue(H.Lookup('mxObj.procp').V.Deref.V.Field('plist'),Scalar('ADDRESS'));
      p265([H.Lookup('mxObj.realp'),H.Lookup('mxObj.real'),TextValue(#82#69#65#76)]);
      p265([H.Lookup('mxObj.bitsetp'),H.Lookup('mxObj.bitset'),TextValue(#66#73#84#83#69#84)]);
      StoreValue(H.Lookup('mxObj.bitsetp').V.Deref.V.Field('base'),H.Lookup('mxObj.intp'));
      p265([H.Lookup('mxObj.boolp'),H.Lookup('mxObj.bool'),TextValue(#66#79#79#76#69#65#78)]);
      p273([TextValue(#70#65#76#83#69),Num(0),H.Lookup('mxObj.boolp')]);
      p273([TextValue(#84#82#85#69),Num(1),H.Lookup('mxObj.boolp')]);
      v260.V.Put(Bool(False));
      p278([]);
      v260.V.Put(Bool(True));
      H.Lookup('mxObj.stringp').V.Put(H.Call('mxObj.MakeDynArr',[H.Lookup('mxObj.charp'),Num(1)]));
      p261([H.Lookup('mxObj.stringp'),TextValue(#83#84#82#73#78#71)]);
      p273([TextValue(#78#73#76),CastTo(Scalar('INTEGER'),Scalar('ADDRESS')),H.Lookup('mxObj.addrp')]);
      p269([TextValue(#65#66#83),H.Lookup('mxGen._abs')]);
      p269([TextValue(#79#68#68),H.Lookup('mxGen._odd')]);
      p269([TextValue(#79#82#68),H.Lookup('mxGen._ord')]);
      p269([TextValue(#83#73#90#69),H.Lookup('mxGen._size')]);
      p269([TextValue(#66#89#84#69#83),H.Lookup('mxGen._bytes')]);
      p269([TextValue(#66#73#84#83),H.Lookup('mxGen._bits')]);
      p269([TextValue(#70#76#79#65#84),H.Lookup('mxGen._float')]);
      p269([TextValue(#84#82#85#78#67),H.Lookup('mxGen._trunc')]);
      p269([TextValue(#67#65#80),H.Lookup('mxGen._cap')]);
      p269([TextValue(#67#72#82),H.Lookup('mxGen._chr')]);
      p269([TextValue(#77#73#78),H.Lookup('mxGen._min')]);
      p269([TextValue(#77#65#88),H.Lookup('mxGen._max')]);
      p269([TextValue(#72#73#71#72),H.Lookup('mxGen._high')]);
      p269([TextValue(#82#69#70),H.Lookup('mxGen._ref')]);
      p269([TextValue(#76#69#78),H.Lookup('mxGen._len')]);
      p269([TextValue(#73#78#67),H.Lookup('mxGen._inc')]);
      p269([TextValue(#68#69#67),H.Lookup('mxGen._dec')]);
      p269([TextValue(#73#78#67#76),H.Lookup('mxGen._incl')]);
      p269([TextValue(#69#88#67#76),H.Lookup('mxGen._excl')]);
      p269([TextValue(#72#65#76#84),H.Lookup('mxGen._halt')]);
      p269([TextValue(#65#83#83#69#82#84),H.Lookup('mxGen._assert')]);
    end;
    function p281(const A: array of ICell): ICell; { compile }
    var
      v282: ICell;
      v283: ICell;
      v284: ICell;
      v285: ICell;
      v286: ICell;
      v287: ICell;
      v288: ICell;
      v289: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v282:=A[0].V.Clone;
      v283:=A[1].V.Clone;
      v284:=A[2].V.Clone;
      v285:=A[3].V.Clone;
      v286:=A[4].V.Clone;
      v287:=A[5].V.Clone;
      v288:=A[6].V.Clone;
      v289:=AddRange(AddRange(Scalar('BITSET'),ArcBinary('-',Builtin('ORD',[TextValue(#70)]),Builtin('ORD',[TextValue(#65)])),nil),ArcBinary('-',Builtin('ORD',[TextValue(#68)]),Builtin('ORD',[TextValue(#65)])),nil);
      H.Lookup('coolSystem.ini').V.Put(v283);
      H.Lookup('coolSystem.exi').V.Put(v284);
      H.Lookup('coolSystem.error').V.Put(v285);
      H.Lookup('coolSystem.print').V.Put(v286);
      H.Lookup('mxScan.opts').V.Put(v287);
      H.Lookup('mxPars.name').V.Item(Num(0).V.N).V.Put(Character(0));
      H.Lookup('mxPars.code').V.Put(Num(0));
      if ArcBinary('IN',v288,AddRange(Scalar('BITSET'),Num(0),Num(2))).V.Truth then begin
        H.Lookup('mxPars.cpu').V.Put(v288);
      end
      else begin
        H.Lookup('mxPars.cpu').V.Put(v3);
      end;
      H.Call('mxScan.Ini',[v282]);
      H.Call('mxObj.Ini',[]);
      p259([]);
      p173([]);
      v9.V.Put(Scalar('ADDRESS'));
      v258.V.Put(ArcBinary('=',ArcBinary('*',v289,H.Lookup('mxScan.opts')),Scalar('BITSET')));
      p254([]);
      v258.V.Put(Bool(True));
      H.Call('mxObj.Exi',[]);
      H.Call('mxScan.Exi',[]);
    end;
    function p290(const A: array of ICell): ICell; { get_import }
    var
      v291: ICell;
      v292: ICell;
      v293: ICell;
      v294: ICell;
      v295: ICell;
      v296: ICell;
      v297: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v291:=A[0].V.Clone;
      v292:=A[1].V.Clone;
      v293:=A[2].V.Clone;
      v294:=A[3].V.Clone;
      v295:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v296:=Scalar('BOOLEAN');
      v297:=Scalar('INTEGER');
      H.Lookup('coolSystem.error').V.Put(v292);
      H.Lookup('coolSystem.print').V.Put(v293);
      H.Lookup('mxScan.opts').V.Put(H.Lookup('mxPars.opts'));
      v295.V.Item(Num(0).V.N).V.Put(Character(0));
      H.Lookup('mxPars.code').V.Put(Num(0));
      H.Call('mxScan.Ini',[v291]);
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.definition')).V.Truth then begin
        H.Lookup('mxPars.unit').V.Put(H.Lookup('coolDefs.def'));
        H.Call('mxScan.GetSy',[]);
      end
      else
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.implementation')).V.Truth then begin
        H.Lookup('mxPars.unit').V.Put(H.Lookup('coolDefs.imp'));
        H.Call('mxScan.GetSy',[]);
      end
      else begin
        H.Lookup('mxPars.unit').V.Put(H.Lookup('coolDefs.main'));
      end;
      if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.module')).V.Truth then begin
        H.Call('mxScan.Fault',[Num(6),TextValue('')]);
        Exit;
      end;
      H.Call('mxScan.GetSy',[]);
      if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
        H.Call('mxScan.Fault',[Num(6),TextValue('')]);
        Exit;
      end;
      H.Call('mxScan.id_str',[H.Lookup('mxScan.Id'),v295]);
      H.Call('mxScan.GetSy',[]);
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.lbr')).V.Truth then begin
        H.Call('mxScan.GetSy',[]);
        if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.intval')).V.Truth then begin
          H.Call('mxScan.GetSy',[]);
        end;
        p4([H.Lookup('mxScan.rbr')]);
      end;
      p4([H.Lookup('mxScan.semic')]);
      while Bool(ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.import')).V.Truth or ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.from')).V.Truth).V.Truth do begin
        ExCheckpoint;
        v296.V.Put(ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.from')));
        if v296.V.Truth then begin
          H.Call('mxScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            H.Call('mxScan.expc',[H.Lookup('mxScan.ident')]);
          end
          else begin
            H.Call('mxScan.id_str',[H.Lookup('mxScan.Id'),v295]);
            v294.V.Invoke([v295]);
            H.Call('mxScan.GetSy',[]);
          end;
        end;
        p4([H.Lookup('mxScan.import')]);
        while True do begin
          ExCheckpoint;
          if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
            v297.V.Put(H.Lookup('mxScan.Id'));
            H.Call('mxScan.GetSy',[]);
            if v296.V.Truth then begin
            end
            else
            if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.colon')).V.Truth then begin
              H.Call('mxScan.GetSy',[]);
              if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
                H.Call('mxScan.id_str',[H.Lookup('mxScan.Id'),v295]);
                v294.V.Invoke([v295]);
              end;
              p4([H.Lookup('mxScan.ident')]);
            end
            else begin
              H.Call('mxScan.id_str',[v297,v295]);
              v294.V.Invoke([v295]);
            end;
          end
          else begin
            p4([H.Lookup('mxScan.ident')]);
          end;
          if ArcBinary('#',H.Lookup('mxScan.sy'),H.Lookup('mxScan.coma')).V.Truth then begin
            Break;
          end;
          H.Call('mxScan.GetSy',[]);
        end;
        p4([H.Lookup('mxScan.semic')]);
      end;
      H.Call('mxScan.Exi',[]);
    end;
    function p298(const A: array of ICell): ICell; { fault }
    var
      v299: ICell;
      v300: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v299:=A[0].V.Clone;
      v300:=A[1];
      H.Call('mxScan.Fault',[Num(0),v299,v300]);
    end;
    function p301(const A: array of ICell): ICell; { final }
    var
      v302: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v302:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      if v258.V.Truth then begin
        Exit;
      end;
      H.Call('coolSystem.xprint',[TextValue(#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#92#110)]);
      H.Call('coolSystem.xprint',[TextValue(#116#101#120#116#112#111#115#61#37#100#46#37#100#32#32#32#32),H.Lookup('mxScan.line'),H.Lookup('mxScan.col')]);
      if ArcBinary('=',H.Lookup('mxScan.sy'),H.Lookup('mxScan.ident')).V.Truth then begin
        H.Call('mxScan.id_str',[H.Lookup('mxScan.Id'),v302]);
        H.Call('coolSystem.xprint',[TextValue(#115#121#61#34#37#115#34),v302]);
      end
      else begin
        H.Call('mxScan.vis_sym',[H.Lookup('mxScan.sy'),v302]);
        H.Call('coolSystem.xprint',[TextValue(#115#121#61#37#115#32#91#37#100#93),v302,H.Lookup('mxScan.sy')]);
      end;
      H.Call('coolSystem.xprint',[TextValue(#92#110#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#92#110)]);
    end;
  begin
    Result:=nil;
    v1:=H.NewValue('mxObj.ObjPtr');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v9:=H.NewValue('mxObj.ObjPtr');
    v108:=H.NewValue('coolSystem.QUEUE');
    v258:=Scalar('BOOLEAN');
    H.Lookup('mxPars.vers').V.Put(TextValue(#77#111#100#117#108#97#32#88#32#32#118#48#46#57#53#32#40#115#121#109#52#41#32#47#49#56#45#79#99#116#45#57#48#47));
    H.Lookup('mxPars.gen_opts').V.Put(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),ArcBinary('-',Builtin('ORD',[TextValue(#87)]),Builtin('ORD',[TextValue(#65)])),nil),ArcBinary('-',Builtin('ORD',[TextValue(#78)]),Builtin('ORD',[TextValue(#65)])),nil),ArcBinary('-',Builtin('ORD',[TextValue(#84)]),Builtin('ORD',[TextValue(#65)])),nil),ArcBinary('-',Builtin('ORD',[TextValue(#82)]),Builtin('ORD',[TextValue(#65)])),nil),ArcBinary('-',Builtin('ORD',[TextValue(#73)]),Builtin('ORD',[TextValue(#65)])),nil));
    v3.V.Put(H.Call('mxGen.cpu',[]));
    H.Lookup('mxPars.cpu').V.Put(v3);
    H.Lookup('mxPars.opts').V.Put(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),ArcBinary('-',Builtin('ORD',[TextValue(#84)]),Builtin('ORD',[TextValue(#65)])),nil),ArcBinary('-',Builtin('ORD',[TextValue(#82)]),Builtin('ORD',[TextValue(#65)])),nil),ArcBinary('-',Builtin('ORD',[TextValue(#73)]),Builtin('ORD',[TextValue(#65)])),nil),ArcBinary('-',Builtin('ORD',[TextValue(#78)]),Builtin('ORD',[TextValue(#65)])),nil));
    H.Lookup('mxPars.unit').V.Put(ArcUnary('-',Num(1)));
    H.Lookup('mxPars.code').V.Put(Num(0));
    H.Call('coolSystem.final',[Callback(@p301)]);
    v258.V.Put(Bool(True));
    if Entry='CheckGet' then Exit(p4(Args));
    if Entry='SkipTo' then Exit(p6(Args));
    if Entry='Expr' then Exit(p10(Args));
    if Entry='qualident' then Exit(p11(Args));
    if Entry='vis_in_with?' then Exit(p13(Args));
    if Entry='designator' then Exit(p16(Args));
    if Entry='sProcCall' then Exit(p20(Args));
    if Entry='sFuncCall' then Exit(p24(Args));
    if Entry='parmlist' then Exit(p32(Args));
    if Entry='skip_parms' then Exit(p40(Args));
    if Entry='ProcCall' then Exit(p42(Args));
    if Entry='FuncCall' then Exit(p46(Args));
    if Entry='Factor' then Exit(p50(Args));
    if Entry='Cond' then Exit(p66(Args));
    if Entry='Term' then Exit(p71(Args));
    if Entry='Simple' then Exit(p75(Args));
    if Entry='ConstExpr' then Exit(p82(Args));
    if Entry='StatSeq' then Exit(p86(Args));
    if Entry='checkFWD' then Exit(p109(Args));
    if Entry='IdList' then Exit(p112(Args));
    if Entry='FormalType' then Exit(p115(Args));
    if Entry='function?' then Exit(p118(Args));
    if Entry='TypeConstr' then Exit(p121(Args));
    if Entry='importlist' then Exit(p164(Args));
    if Entry='conflict' then Exit(p169(Args));
    if Entry='IniSTORAGE' then Exit(p173(Args));
    if Entry='compare' then Exit(p181(Args));
    if Entry='compare_storage' then Exit(p185(Args));
    if Entry='rts_list' then Exit(p192(Args));
    if Entry='Block' then Exit(p195(Args));
    if Entry='external' then Exit(p251(Args));
    if Entry='compilationUnit' then Exit(p254(Args));
    if Entry='IniSTANDARD' then Exit(p259(Args));
    if Entry='compile' then Exit(p281(Args));
    if Entry='get_import' then Exit(p290(Args));
    if Entry='fault' then Exit(p298(Args));
    if Entry='final' then Exit(p301(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['coolDefs.ERROR']);
  H.Require(['coolDefs.EXI']);
  H.Require(['coolDefs.INI']);
  H.Require(['coolDefs.PRINT']);
  H.Require(['coolDefs.def']);
  H.Require(['coolDefs.imp']);
  H.Require(['coolDefs.io_ptr']);
  H.Require(['coolDefs.main']);
  H.Require(['coolSystem.QUEUE']);
  H.Require(['coolSystem.clear']);
  H.Require(['coolSystem.error']);
  H.Require(['coolSystem.exi']);
  H.Require(['coolSystem.fifo']);
  H.Require(['coolSystem.final']);
  H.Require(['coolSystem.ini']);
  H.Require(['coolSystem.pop']);
  H.Require(['coolSystem.print']);
  H.Require(['coolSystem.push']);
  H.Require(['coolSystem.time']);
  H.Require(['coolSystem.xprint']);
  H.Require(['mxGen.Exi']);
  H.Require(['mxGen.GenCode']);
  H.Require(['mxGen.Ini']);
  H.Require(['mxGen.ObjPtr']);
  H.Require(['mxGen.ProcEqu']);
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
  H.Require(['mxGen.access']);
  H.Require(['mxGen.app_elem']);
  H.Require(['mxGen.apply']);
  H.Require(['mxGen.applyNEG']);
  H.Require(['mxGen.applyNOT']);
  H.Require(['mxGen.assign0']);
  H.Require(['mxGen.assign1']);
  H.Require(['mxGen.caselabel']);
  H.Require(['mxGen.caserange']);
  H.Require(['mxGen.close_open_array']);
  H.Require(['mxGen.code_expr']);
  H.Require(['mxGen.const_dcl']);
  H.Require(['mxGen.constexpr']);
  H.Require(['mxGen.cpu']);
  H.Require(['mxGen.create_open_array']);
  H.Require(['mxGen.dclParm']);
  H.Require(['mxGen.dclProc']);
  H.Require(['mxGen.dclVar']);
  H.Require(['mxGen.deref']);
  H.Require(['mxGen.do']);
  H.Require(['mxGen.else']);
  H.Require(['mxGen.elsecase']);
  H.Require(['mxGen.end_seq']);
  H.Require(['mxGen.endcase']);
  H.Require(['mxGen.endfor']);
  H.Require(['mxGen.endif']);
  H.Require(['mxGen.endloop']);
  H.Require(['mxGen.endwhile']);
  H.Require(['mxGen.endwith']);
  H.Require(['mxGen.enterCodeProc']);
  H.Require(['mxGen.enterProc']);
  H.Require(['mxGen.enterProcCall']);
  H.Require(['mxGen.enterStandardCall']);
  H.Require(['mxGen.enter_seq']);
  H.Require(['mxGen.entercase']);
  H.Require(['mxGen.entercond']);
  H.Require(['mxGen.enterfor']);
  H.Require(['mxGen.enterloop']);
  H.Require(['mxGen.enterset']);
  H.Require(['mxGen.enterwhile']);
  H.Require(['mxGen.enterwith']);
  H.Require(['mxGen.exitCodeProc']);
  H.Require(['mxGen.exitProc']);
  H.Require(['mxGen.exitProcCall']);
  H.Require(['mxGen.exitStandardCall']);
  H.Require(['mxGen.exitcond']);
  H.Require(['mxGen.exitloop']);
  H.Require(['mxGen.exitset']);
  H.Require(['mxGen.exitvariant']);
  H.Require(['mxGen.for_do']);
  H.Require(['mxGen.for_from']);
  H.Require(['mxGen.for_step']);
  H.Require(['mxGen.for_to']);
  H.Require(['mxGen.freturn']);
  H.Require(['mxGen.genObj']);
  H.Require(['mxGen.gen_const']);
  H.Require(['mxGen.gen_string']);
  H.Require(['mxGen.get_type']);
  H.Require(['mxGen.goto']);
  H.Require(['mxGen.if']);
  H.Require(['mxGen.index0']);
  H.Require(['mxGen.index1']);
  H.Require(['mxGen.load_value']);
  H.Require(['mxGen.mark']);
  H.Require(['mxGen.param']);
  H.Require(['mxGen.repeat']);
  H.Require(['mxGen.return']);
  H.Require(['mxGen.scanParms']);
  H.Require(['mxGen.seq_param']);
  H.Require(['mxGen.setelem']);
  H.Require(['mxGen.setrange']);
  H.Require(['mxGen.standard_param']);
  H.Require(['mxGen.standard_proc']);
  H.Require(['mxGen.type?']);
  H.Require(['mxGen.typetransfer']);
  H.Require(['mxGen.until']);
  H.Require(['mxObj.Any']);
  H.Require(['mxObj.AppEnum']);
  H.Require(['mxObj.AppField']);
  H.Require(['mxObj.AppParm']);
  H.Require(['mxObj.CurBlock']);
  H.Require(['mxObj.Dcl']);
  H.Require(['mxObj.DclInScope']);
  H.Require(['mxObj.EnterBlock']);
  H.Require(['mxObj.Exi']);
  H.Require(['mxObj.ExitModule']);
  H.Require(['mxObj.ExitProc']);
  H.Require(['mxObj.Export']);
  H.Require(['mxObj.FromImport']);
  H.Require(['mxObj.FuncType']);
  H.Require(['mxObj.Ilg']);
  H.Require(['mxObj.Import']);
  H.Require(['mxObj.Ini']);
  H.Require(['mxObj.MakeArr']);
  H.Require(['mxObj.MakeDynArr']);
  H.Require(['mxObj.MakeEnum']);
  H.Require(['mxObj.MakeFlx']);
  H.Require(['mxObj.MakeFwdPtr']);
  H.Require(['mxObj.MakeHidden']);
  H.Require(['mxObj.MakeProcType']);
  H.Require(['mxObj.MakePtr']);
  H.Require(['mxObj.MakeRange']);
  H.Require(['mxObj.MakeRec']);
  H.Require(['mxObj.MakeSet']);
  H.Require(['mxObj.NewObj']);
  H.Require(['mxObj.NewType']);
  H.Require(['mxObj.ObjPtr']);
  H.Require(['mxObj.ProcCmp?']);
  H.Require(['mxObj.ProcType']);
  H.Require(['mxObj.RO']);
  H.Require(['mxObj.SuperProc']);
  H.Require(['mxObj.TypeCmp']);
  H.Require(['mxObj.TypeMode']);
  H.Require(['mxObj.TypePtr']);
  H.Require(['mxObj.Vis']);
  H.Require(['mxObj.Vis?']);
  H.Require(['mxObj.VisInScope']);
  H.Require(['mxObj.VisInScope?']);
  H.Require(['mxObj.VisOut']);
  H.Require(['mxObj.addr']);
  H.Require(['mxObj.addrp']);
  H.Require(['mxObj.bitset']);
  H.Require(['mxObj.bitsetp']);
  H.Require(['mxObj.bool']);
  H.Require(['mxObj.boolp']);
  H.Require(['mxObj.char']);
  H.Require(['mxObj.charp']);
  H.Require(['mxObj.chkScalar']);
  H.Require(['mxObj.chkSimple']);
  H.Require(['mxObj.chkType']);
  H.Require(['mxObj.code_proc']);
  H.Require(['mxObj.complete']);
  H.Require(['mxObj.cons']);
  H.Require(['mxObj.duplicate']);
  H.Require(['mxObj.farr']);
  H.Require(['mxObj.forward']);
  H.Require(['mxObj.functype']);
  H.Require(['mxObj.hidden']);
  H.Require(['mxObj.int']);
  H.Require(['mxObj.intp']);
  H.Require(['mxObj.inv']);
  H.Require(['mxObj.invtype']);
  H.Require(['mxObj.locals']);
  H.Require(['mxObj.modul']);
  H.Require(['mxObj.penetrate']);
  H.Require(['mxObj.proc']);
  H.Require(['mxObj.procp']);
  H.Require(['mxObj.proctype']);
  H.Require(['mxObj.ptr']);
  H.Require(['mxObj.qualified']);
  H.Require(['mxObj.real']);
  H.Require(['mxObj.realp']);
  H.Require(['mxObj.rec']);
  H.Require(['mxObj.seqpar']);
  H.Require(['mxObj.set_hidden']);
  H.Require(['mxObj.std_proc']);
  H.Require(['mxObj.stringp']);
  H.Require(['mxObj.tsize']);
  H.Require(['mxObj.typ']);
  H.Require(['mxObj.undefined']);
  H.Require(['mxObj.vari']);
  H.Require(['mxObj.varpar']);
  H.Require(['mxObj.word']);
  H.Require(['mxObj.wordp']);
  H.Require(['mxPars.ONE_MODULE']);
  H.Require(['mxPars.STORAGE.DISPOSE.coolSystem.DISPOSE']);
  H.Require(['mxPars.code']);
  H.Require(['mxPars.cpu']);
  H.Require(['mxPars.gen_opts']);
  H.Require(['mxPars.name']);
  H.Require(['mxPars.opts']);
  H.Require(['mxPars.unit']);
  H.Require(['mxPars.vers']);
  H.Require(['mxScan.DmId']);
  H.Require(['mxScan.Exi']);
  H.Require(['mxScan.Fault']);
  H.Require(['mxScan.GetSy']);
  H.Require(['mxScan.Id']);
  H.Require(['mxScan.Ini']);
  H.Require(['mxScan.Multiplop']);
  H.Require(['mxScan.Relation']);
  H.Require(['mxScan.StatTerm']);
  H.Require(['mxScan.and']);
  H.Require(['mxScan.array']);
  H.Require(['mxScan.bar']);
  H.Require(['mxScan.becomes']);
  H.Require(['mxScan.begin']);
  H.Require(['mxScan.by']);
  H.Require(['mxScan.cVal']);
  H.Require(['mxScan.case']);
  H.Require(['mxScan.charval']);
  H.Require(['mxScan.code']);
  H.Require(['mxScan.col']);
  H.Require(['mxScan.colon']);
  H.Require(['mxScan.coma']);
  H.Require(['mxScan.const']);
  H.Require(['mxScan.definition']);
  H.Require(['mxScan.do']);
  H.Require(['mxScan.dynarr']);
  H.Require(['mxScan.else']);
  H.Require(['mxScan.elsif']);
  H.Require(['mxScan.end']);
  H.Require(['mxScan.equ']);
  H.Require(['mxScan.err']);
  H.Require(['mxScan.err_id']);
  H.Require(['mxScan.exit']);
  H.Require(['mxScan.expc']);
  H.Require(['mxScan.export']);
  H.Require(['mxScan.fault']);
  H.Require(['mxScan.for']);
  H.Require(['mxScan.forward']);
  H.Require(['mxScan.from']);
  H.Require(['mxScan.id_str']);
  H.Require(['mxScan.ident']);
  H.Require(['mxScan.if']);
  H.Require(['mxScan.implementation']);
  H.Require(['mxScan.import']);
  H.Require(['mxScan.intval']);
  H.Require(['mxScan.lbr']);
  H.Require(['mxScan.lbrace']);
  H.Require(['mxScan.line']);
  H.Require(['mxScan.loop']);
  H.Require(['mxScan.lpar']);
  H.Require(['mxScan.minus']);
  H.Require(['mxScan.module']);
  H.Require(['mxScan.noErrors']);
  H.Require(['mxScan.not']);
  H.Require(['mxScan.of']);
  H.Require(['mxScan.opts']);
  H.Require(['mxScan.or']);
  H.Require(['mxScan.period']);
  H.Require(['mxScan.plus']);
  H.Require(['mxScan.pointer']);
  H.Require(['mxScan.procedure']);
  H.Require(['mxScan.qualified']);
  H.Require(['mxScan.range']);
  H.Require(['mxScan.rbr']);
  H.Require(['mxScan.rbrace']);
  H.Require(['mxScan.realval']);
  H.Require(['mxScan.record']);
  H.Require(['mxScan.repeat']);
  H.Require(['mxScan.return']);
  H.Require(['mxScan.rol']);
  H.Require(['mxScan.ror']);
  H.Require(['mxScan.rpar']);
  H.Require(['mxScan.sLen']);
  H.Require(['mxScan.sVal']);
  H.Require(['mxScan.semic']);
  H.Require(['mxScan.sep']);
  H.Require(['mxScan.seq']);
  H.Require(['mxScan.set']);
  H.Require(['mxScan.str_id']);
  H.Require(['mxScan.string']);
  H.Require(['mxScan.sy']);
  H.Require(['mxScan.then']);
  H.Require(['mxScan.to']);
  H.Require(['mxScan.type']);
  H.Require(['mxScan.until']);
  H.Require(['mxScan.val']);
  H.Require(['mxScan.var']);
  H.Require(['mxScan.vis_sym']);
  H.Require(['mxScan.while']);
  H.Require(['mxScan.with']);
  H.Require(['mxSym.Exi']);
  H.Require(['mxSym.Ini']);
  H.Require(['mxSym.closesym']);
  H.Require(['mxSym.createsym']);
  H.Require(['mxSym.getsym']);
  H.Require(['mxSym.outscope']);
  H.Require(['mxSym.put_xpos']);
  Result:=Main([]);
end;
end.
