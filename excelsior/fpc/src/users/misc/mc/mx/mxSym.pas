unit mxSym;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { mxSym }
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
    function p12(const A: array of ICell): ICell; { flush }
    begin
      Result:=nil;
      CheckCount(A,0);
      if H.Lookup('mxScan.fault').V.Truth then begin
        v5.V.Put(Num(0));
        Exit;
      end;
      Builtin('ASSERT',[v3.V.Deref.V.Field('done')]);
      StoreValue(v3.V.Deref.V.Field('buf').V.Deref,v4.V.Deref);
      StoreValue(v3.V.Deref.V.Field('len'),v5);
      v3.V.Deref.V.Field('doio').V.Invoke([v3]).V.Invoke([]);
      if ArcUnary('NOT',v3.V.Deref.V.Field('done')).V.Truth then begin
        H.Lookup('mxScan.fault').V.Put(Bool(True));
      end;
      v5.V.Put(Num(0));
    end;
    function p13(const A: array of ICell): ICell; { p }
    var
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v14:=A[0].V.Clone;
      if ArcBinary('>',v5,Builtin('HIGH',[v4])).V.Truth then begin
        p12([]);
      end;
      v4.V.Item(v5.V.N).V.Put(CastTo(Scalar('CHAR'),v14));
      Builtin('INC',[v5]);
    end;
    function p15(const A: array of ICell): ICell; { p2 }
    var
      v16: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v16:=A[0].V.Clone;
      p13([ArcBinary('MOD',v16,Num(256))]);
      p13([ArcBinary('DIV',v16,Num(256))]);
    end;
    function p17(const A: array of ICell): ICell; { p4 }
    var
      v18: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v18:=A[0].V.Clone;
      p15([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v18),AddRange(Scalar('BITSET'),Num(0),Num(15))))]);
      p15([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v18,Num(16))),AddRange(Scalar('BITSET'),Num(0),Num(15))))]);
    end;
    function p19(const A: array of ICell): ICell; { pX }
    var
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v20:=A[0].V.Clone;
      if Bool(ArcBinary('>=',v20,ArcUnary('-',Num(120))).V.Truth and ArcBinary('<=',v20,Num(127)).V.Truth).V.Truth then begin
        p13([ArcBinary('+',v20,Num(128))]);
      end
      else
      if Bool(ArcBinary('>=',v20,Num(0)).V.Truth and ArcBinary('<=',v20,Num(255)).V.Truth).V.Truth then begin
        p13([Num(0)]);
        p13([v20]);
      end
      else
      if Bool(ArcBinary('<=',v20,Num(0)).V.Truth and ArcBinary('>=',v20,ArcUnary('-',Num(255))).V.Truth).V.Truth then begin
        p13([Num(1)]);
        p13([ArcUnary('-',v20)]);
      end
      else
      if Bool(ArcBinary('>=',v20,Num(0)).V.Truth and ArcBinary('<',v20,Num(65535)).V.Truth).V.Truth then begin
        p13([Num(2)]);
        p15([v20]);
      end
      else begin
        p13([Num(3)]);
        p17([v20]);
      end;
    end;
    function p21(const A: array of ICell): ICell; { pName }
    var
      v22: ICell;
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v22:=A[0].V.Clone;
      v23:=Scalar('INTEGER');
      v23.V.Put(Num(0));
      while Bool(ArcBinary('<=',v23,Builtin('HIGH',[v22])).V.Truth and ArcBinary('#',v22.V.Item(v23.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        p13([Builtin('ORD',[v22.V.Item(v23.V.N)])]);
        Builtin('INC',[v23]);
      end;
      p13([Num(0)]);
    end;
    function p24(const A: array of ICell): ICell; { put }
    var
      v25: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v25:=A[0];
      if H.Lookup('mxScan.fault').V.Truth then begin
        Exit;
      end;
      StoreValue(v3.V.Deref.V.Field('buf').V.Deref.V.Field('ADR'),Builtin('ADR',[v25]));
      StoreValue(v3.V.Deref.V.Field('buf').V.Deref.V.Field('HIGH'),ArcBinary('-',Builtin('BYTES',[v25]),Num(1)));
      StoreValue(v3.V.Deref.V.Field('len'),Builtin('BYTES',[v25]));
      v3.V.Deref.V.Field('doio').V.Invoke([v3]).V.Invoke([]);
    end;
    function p26(const A: array of ICell): ICell; { access }
    var
      v27: ICell;
      v28: ICell;
      v29: ICell;
      tmp30: Integer;
      tmp31: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v27:=A[0];
      v28:=Scalar('STRING');
      v29:=Scalar('INTEGER');
      p19([Builtin('BYTES',[v27])]);
      StoreValue(v28.V.Deref.V.Field('ADR'),Builtin('ADR',[v27]));
      StoreValue(v28.V.Deref.V.Field('HIGH'),ArcBinary('-',Builtin('BYTES',[v27]),Num(1)));
      v29.V.Put(Num(0));
      tmp30 := Builtin('HIGH',[v28]).V.N;
      tmp31 := Num(1).V.N;
      while InLoop(v29,tmp30,tmp31) do begin
        ExCheckpoint;
        if ArcBinary('>',v5,Builtin('HIGH',[v4])).V.Truth then begin
          p12([]);
        end;
        v4.V.Item(v5.V.N).V.Put(v28.V.Item(v29.V.N));
        Builtin('INC',[v5]);
        Advance(v29,tmp31);
      end;
    end;
    function p32(const A: array of ICell): ICell; { put_header }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v33:=A[0].V.Clone;
      v34:=A[1].V.Clone;
      v35:=H.NewValue('coSym.header');
      v35.V.Field('magic').V.Put(H.Lookup('coSym.MAGIC'));
      v35.V.Field('vers').V.Put(H.Lookup('coSym.VERSION'));
      v35.V.Field('offset').V.Put(Builtin('BYTES',[v35]));
      v35.V.Field('def_time').V.Put(v33);
      v35.V.Field('imp_time').V.Put(v34);
      p24([v35]);
    end;
    function p36(const A: array of ICell): ICell; { access_cu }
    var
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v37:=H.NewValue('mxGen.WORDs');
      H.Call('mxSym.STORAGE.NEW.coolSystem.NEW',[v37]);
      H.Call('mxGen.get_access',[v37]);
      p26([v37]);
      H.Call('mxSym.STORAGE.DISPOSE.coolSystem.DISPOSE',[v37]);
    end;
    function p38(const A: array of ICell): ICell; { import }
    var
      v39: ICell;
      v40: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v39:=A[0].V.Clone;
      v40:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      Builtin('ASSERT',[ArcBinary('=',v39.V.Deref.V.Field('mode'),H.Lookup('mxObj.modul'))]);
      p13([H.Lookup('coSym.import')]);
      H.Call('mxScan.id_str',[v39.V.Deref.V.Field('id'),v40]);
      p21([v40]);
      p21([v1]);
      p19([v39.V.Deref.V.Field('head').V.Deref.V.Field('ctime')]);
      p13([H.Lookup('coSym.def')]);
      v11.V.Field('def_time').V.Put(v39.V.Deref.V.Field('head').V.Deref.V.Field('ctime'));
      v11.V.Field('offset').V.Put(v39.V.Deref.V.Field('head').V.Deref.V.Field('extno'));
      p26([v11]);
    end;
    function p41(const A: array of ICell): ICell; { createsym }
    var
      v42: ICell;
      v43: ICell;
      v44: ICell;
      v45: ICell;
      v46: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v42:=A[0].V.Clone;
      v43:=A[1].V.Clone;
      v44:=A[2].V.Clone;
      v45:=A[3].V.Clone;
      v46:=Scalar('INTEGER');
      v6.V.Put(Num(32));
      v7.V.Put(ArcBinary('=',v43,H.Lookup('coolDefs.def')));
      if v7.V.Truth then begin
        v46.V.Put(H.Lookup('coolDefs.sym_ou'));
      end
      else begin
        v46.V.Put(H.Lookup('coolDefs.ref'));
      end;
      H.Call('coolSystem.ini',[v3,v42,v46,H.Lookup('mxScan.io_fault')]);
      if ArcUnary('NOT',v3.V.Deref.V.Field('done')).V.Truth then begin
        H.Lookup('mxScan.fault').V.Put(Bool(True));
        Exit;
      end;
      H.Call('mxSym.STORAGE.NEW.coolSystem.NEW',[v4,Num(256)]);
      v5.V.Put(Num(0));
      p32([v44,v45]);
      if ArcUnary('NOT',v3.V.Deref.V.Field('done')).V.Truth then begin
        H.Lookup('mxScan.fault').V.Put(Bool(True));
        Exit;
      end;
      p13([H.Lookup('coSym.import')]);
      p21([v42]);
      p21([v1]);
      p19([v44]);
      if ArcBinary('=',v43,H.Lookup('coolDefs.def')).V.Truth then begin
        p13([H.Lookup('coSym.def')]);
      end
      else
      if ArcBinary('=',v43,H.Lookup('coolDefs.imp')).V.Truth then begin
        p13([H.Lookup('coSym.imp')]);
      end
      else
      if ArcBinary('=',v43,H.Lookup('coolDefs.main')).V.Truth then begin
        p13([H.Lookup('coSym.prog')]);
      end
      else begin
        Builtin('ASSERT',[Bool(False)]);
      end;
      v11.V.Field('def_time').V.Put(v44);
      v11.V.Field('offset').V.Put(Num(0));
      p26([v11]);
      H.Call('mxObj.iterModules',[Callback(@p38)]);
    end;
    function p47(const A: array of ICell): ICell; { closesym }
    begin
      Result:=nil;
      CheckCount(A,0);
      if Bool(H.Lookup('mxScan.fault').V.Truth or ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth).V.Truth then begin
        StoreValue(v3.V.Deref.V.Field('done'),Bool(False));
      end
      else begin
        p13([H.Lookup('coSym.end_CU')]);
        p36([]);
        p13([H.Lookup('coSym.eosf')]);
        if ArcBinary('>',v5,Num(0)).V.Truth then begin
          p12([]);
        end;
      end;
      H.Call('coolSystem.exi',[v3]);
      H.Call('mxSym.STORAGE.DISPOSE.coolSystem.DISPOSE',[v4]);
    end;
    function p48(const A: array of ICell): ICell; { put_xpos }
    var
      v49: ICell;
      v50: ICell;
      v51: ICell;
      v52: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v49:=A[0].V.Clone;
      v50:=A[1].V.Clone;
      v51:=A[2].V.Clone;
      v52:=A[3].V.Clone;
      p13([H.Lookup('coSym.xpos')]);
      p19([v49]);
      p19([v50]);
      p15([v51]);
      p13([v52]);
    end;
    function p53(const A: array of ICell): ICell; { outscope }
    var
      v54: ICell;
      v55: ICell;
      v94: ICell;
      v95: ICell;
      v96: ICell;
      v97: ICell;
      function p56(const A: array of ICell): ICell; { ident }
      var
        v57: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v57:=A[0].V.Clone;
        H.Call('mxScan.id_str',[v57,v55]);
        p21([v55]);
      end;
      function p58(const A: array of ICell): ICell; { get_kind }
      var
        v59: ICell;
        v60: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v59:=A[0].V.Clone;
        v60:=Scalar('BITSET');
        v60.V.Put(Scalar('BITSET'));
        if ArcBinary('IN',H.Lookup('mxObj.varpar'),v59).V.Truth then begin
          Builtin('INCL',[v60,H.Lookup('coSym.varparam')]);
        end;
        if ArcBinary('IN',H.Lookup('mxObj.seqpar'),v59).V.Truth then begin
          Builtin('INCL',[v60,H.Lookup('coSym.seqparam')]);
        end;
        if ArcBinary('IN',H.Lookup('mxObj.RO'),v59).V.Truth then begin
          Builtin('INCL',[v60,H.Lookup('coSym.readonly')]);
        end;
        Exit(CastTo(Scalar('INTEGER'),v60).V.Clone);
      end;
      function p61(const A: array of ICell): ICell; { var_access }
      var
        v62: ICell;
        v63: ICell;
        v64: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v62:=A[0].V.Clone;
        v63:=Scalar('BOOLEAN');
        v64:=Scalar('INTEGER');
        if ArcBinary('IN',v62.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.SimpleTypes')).V.Truth then begin
          v63.V.Put(ArcUnary('NOT',ArcBinary('IN',H.Lookup('mxObj.varpar'),v62.V.Deref.V.Field('tags'))));
        end
        else begin
          v63.V.Put(Bool(ArcBinary('=',v62.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth or ArcBinary('IN',H.Lookup('mxObj.direct'),v62.V.Deref.V.Field('tags')).V.Truth));
        end;
        if ArcBinary('=',v62.V.Deref.V.Field('mode'),H.Lookup('mxObj.param')).V.Truth then begin
          v8.V.Field('lvl').V.Put(Num(1));
        end
        else begin
          v8.V.Field('lvl').V.Put(v62.V.Deref.V.Field('scope'));
        end;
        v64.V.Put(v62.V.Deref.V.Field('addr'));
        if ArcBinary('=',v8.V.Field('lvl'),Num(0)).V.Truth then begin
          if v63.V.Truth then begin
            v8.V.Field('am').V.Put(H.Lookup('krSym.am_G'));
            v8.V.Field('disp').V.Put(ArcBinary('*',v64,Num(32)));
            v8.V.Field('no').V.Put(Num(0));
          end
          else begin
            v8.V.Field('am').V.Put(H.Lookup('krSym.am_aG'));
            v8.V.Field('disp').V.Put(Num(0));
            v8.V.Field('no').V.Put(v64);
          end;
        end
        else begin
          if ArcBinary('<=',v64,Num(0)).V.Truth then begin
            Builtin('DEC',[v64]);
          end;
          if v63.V.Truth then begin
            v8.V.Field('am').V.Put(H.Lookup('krSym.am_L'));
            v8.V.Field('disp').V.Put(ArcBinary('*',v64,Num(32)));
            v8.V.Field('no').V.Put(Num(0));
          end
          else begin
            v8.V.Field('am').V.Put(H.Lookup('krSym.am_aL'));
            v8.V.Field('disp').V.Put(Num(0));
            v8.V.Field('no').V.Put(v64);
          end;
        end;
        p26([v8]);
      end;
      function p65(const A: array of ICell): ICell; { outType }
      var
        v66: ICell;
        v83: ICell;
        v84: ICell;
        tmp85: ICell;
        function p67(const A: array of ICell): ICell; { outParms }
        var
          v68: ICell;
          v69: ICell;
          v70: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v68:=A[0].V.Clone;
          v69:=Scalar('INTEGER');
          v70:=H.NewValue('mxObj.ObjPtr');
          v70.V.Put(v68);
          while ArcBinary('#',v70,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            v69.V.Put(p65([v70.V.Deref.V.Field('type')]));
            v70.V.Put(v70.V.Deref.V.Field('next'));
          end;
          v8.V.Field('lvl').V.Put(Num(1));
          v70.V.Put(v68);
          while ArcBinary('#',v70,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            p13([H.Lookup('coSym.parm')]);
            p21([TextValue('')]);
            p19([v70.V.Deref.V.Field('type').V.Deref.V.Field('ref')]);
            p19([p58([v70.V.Deref.V.Field('tags')])]);
            p61([v70]);
            v70.V.Put(v70.V.Deref.V.Field('next'));
          end;
        end;
        function p71(const A: array of ICell): ICell; { outFields }
        var
          v72: ICell;
          v73: ICell;
          v74: ICell;
          v75: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v72:=A[0].V.Clone;
          v73:=Scalar('INTEGER');
          v74:=H.NewValue('mxObj.ObjPtr');
          v75:=H.NewValue('krSym.access');
          v74.V.Put(v72);
          while ArcBinary('#',v74,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            v73.V.Put(p65([v74.V.Deref.V.Field('type')]));
            v74.V.Put(v74.V.Deref.V.Field('next'));
          end;
          v8.V.Field('am').V.Put(H.Lookup('krSym.am_adr'));
          v8.V.Field('lvl').V.Put(Num(0));
          v8.V.Field('no').V.Put(Num(0));
          v74.V.Put(v72);
          while ArcBinary('#',v74,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            p13([H.Lookup('coSym.field')]);
            p56([v74.V.Deref.V.Field('id')]);
            p19([v74.V.Deref.V.Field('type').V.Deref.V.Field('ref')]);
            v8.V.Field('disp').V.Put(ArcBinary('*',v74.V.Deref.V.Field('addr'),Num(32)));
            p26([v8]);
            v74.V.Put(v74.V.Deref.V.Field('next'));
          end;
        end;
        function p76(const A: array of ICell): ICell; { outEnums }
        var
          v77: ICell;
          v78: ICell;
          v79: ICell;
          v80: ICell;
        begin
          Result:=nil;
          CheckCount(A,3);
          v77:=A[0].V.Clone;
          v78:=A[1].V.Clone;
          v79:=A[2].V.Clone;
          v80:=H.NewValue('krSym.access');
          v8.V.Field('am').V.Put(H.Lookup('krSym.am_imm'));
          v8.V.Field('lvl').V.Put(Num(0));
          v8.V.Field('disp').V.Put(Num(0));
          while ArcBinary('#',v77,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            p13([H.Lookup('coSym.enum')]);
            p56([v77.V.Deref.V.Field('id')]);
            p19([v78]);
            p19([v79]);
            v8.V.Field('no').V.Put(v77.V.Deref.V.Field('addr'));
            p26([v8]);
            v77.V.Put(v77.V.Deref.V.Field('list'));
          end;
        end;
        function p81(const A: array of ICell): ICell; { range }
        var
          v82: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v82:=A[0].V.Clone;
          v10.V.Field('l').V.Field('am').V.Put(H.Lookup('krSym.am_imm'));
          v10.V.Field('l').V.Field('lvl').V.Put(Num(0));
          v10.V.Field('l').V.Field('disp').V.Put(Num(0));
          v10.V.Field('l').V.Field('no').V.Put(v82.V.Deref.V.Field('min'));
          v10.V.Field('r').V.Field('am').V.Put(H.Lookup('krSym.am_imm'));
          v10.V.Field('r').V.Field('lvl').V.Put(Num(0));
          v10.V.Field('r').V.Field('disp').V.Put(Num(0));
          v10.V.Field('r').V.Field('no').V.Put(v82.V.Deref.V.Field('size'));
          p26([v10]);
        end;
      begin
        Result:=nil;
        CheckCount(A,1);
        v66:=A[0].V.Clone;
        v83:=Scalar('INTEGER');
        v84:=Scalar('INTEGER');
        if ArcBinary('>',v66.V.Deref.V.Field('ref'),Num(0)).V.Truth then begin
          Exit(v66.V.Deref.V.Field('ref').V.Clone);
        end;
        tmp85 := v66.V.Deref.V.Field('mode').V.Clone;
        if Matches(tmp85,H.Lookup('mxObj.enum'),nil) then begin
          p13([H.Lookup('coSym.enumtype')]);
        end else
        if Matches(tmp85,H.Lookup('mxObj.rec'),nil) then begin
          p71([v66.V.Deref.V.Field('head').V.Deref.V.Field('locals')]);
          p13([H.Lookup('coSym.record')]);
          p19([H.Lookup('coSym.nan')]);
        end else
        if Matches(tmp85,H.Lookup('mxObj.ptr'),nil) then begin
          H.Call('coolSystem.push',[v54,v66]);
          p13([H.Lookup('coSym.pointer')]);
        end else
        if Matches(tmp85,H.Lookup('mxObj.arr'),nil) then begin
          v84.V.Put(p65([v66.V.Deref.V.Field('inx')]));
          v83.V.Put(p65([v66.V.Deref.V.Field('base')]));
          if H.Call('mxObj.Char?',[v66.V.Deref.V.Field('base')]).V.Truth then begin
            p13([H.Lookup('coSym.packed')]);
          end;
          p13([H.Lookup('coSym.array')]);
          p19([v84]);
          p19([v83]);
        end else
        if Matches(tmp85,H.Lookup('mxObj.proctype'),nil) then begin
          p67([v66.V.Deref.V.Field('plist')]);
          p13([H.Lookup('coSym.proctype')]);
        end else
        if Matches(tmp85,H.Lookup('mxObj.functype'),nil) then begin
          v83.V.Put(p65([v66.V.Deref.V.Field('base')]));
          p67([v66.V.Deref.V.Field('plist')]);
          p13([H.Lookup('coSym.functype')]);
          p19([v83]);
        end else
        if Matches(tmp85,H.Lookup('mxObj.rang'),nil) then begin
          v83.V.Put(p65([v66.V.Deref.V.Field('base')]));
          p13([H.Lookup('coSym.range')]);
          p19([v83]);
          p81([v66]);
        end else
        if Matches(tmp85,H.Lookup('mxObj.farr'),nil) then begin
          v83.V.Put(p65([v66.V.Deref.V.Field('base')]));
          if H.Call('mxObj.Char?',[v66.V.Deref.V.Field('base')]).V.Truth then begin
            p13([H.Lookup('coSym.packed')]);
          end;
          p13([H.Lookup('coSym.openarr')]);
          p19([v83]);
        end else
        if Matches(tmp85,H.Lookup('mxObj.dynarr'),nil) then begin
          v83.V.Put(p65([v66.V.Deref.V.Field('base')]));
          if H.Call('mxObj.Char?',[v66.V.Deref.V.Field('base')]).V.Truth then begin
            p13([H.Lookup('coSym.packed')]);
          end;
          p13([H.Lookup('coSym.dynarr')]);
          p19([v83]);
          p19([ArcBinary('-',v66.V.Deref.V.Field('size'),Num(1))]);
        end else
        if Matches(tmp85,H.Lookup('mxObj.settype'),nil) then begin
          v83.V.Put(p65([v66.V.Deref.V.Field('base')]));
          p13([H.Lookup('coSym.set')]);
          p19([v83]);
        end else
        if Matches(tmp85,H.Lookup('mxObj.hidden'),nil) then begin
          p13([H.Lookup('coSym.hidden')]);
        end else
        begin
          Builtin('ASSERT',[Bool(False)]);
        end;
        if ArcBinary('#',v66.V.Deref.V.Field('obj'),Scalar('ADDRESS')).V.Truth then begin
          p13([H.Lookup('coSym.type')]);
          p56([v66.V.Deref.V.Field('obj').V.Deref.V.Field('id')]);
          p19([v6]);
          p19([v66.V.Deref.V.Field('obj').V.Deref.V.Field('scope')]);
        end;
        StoreValue(v66.V.Deref.V.Field('ref'),v6);
        Builtin('INC',[v6]);
        if ArcBinary('=',v66.V.Deref.V.Field('mode'),H.Lookup('mxObj.enum')).V.Truth then begin
          if ArcBinary('=',v66.V.Deref.V.Field('obj'),Scalar('ADDRESS')).V.Truth then begin
            v84.V.Put(Num(0));
          end
          else begin
            v84.V.Put(v66.V.Deref.V.Field('obj').V.Deref.V.Field('scope'));
          end;
          p76([v66.V.Deref.V.Field('list'),v66.V.Deref.V.Field('ref'),v84]);
        end;
        Exit(ArcBinary('-',v6,Num(1)).V.Clone);
      end;
      function p86(const A: array of ICell): ICell; { outObj }
      var
        v87: ICell;
        v92: ICell;
        tmp93: ICell;
        function p88(const A: array of ICell): ICell; { proc }
        var
          v89: ICell;
          v90: ICell;
          v91: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v89:=A[0].V.Clone;
          v90:=H.NewValue('mxObj.ObjPtr');
          v91:=Scalar('INTEGER');
          v91.V.Put(Num(3));
          v90.V.Put(v89.V.Deref.V.Field('type').V.Deref.V.Field('plist'));
          while ArcBinary('#',v90,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>',v90.V.Deref.V.Field('addr'),v91).V.Truth then begin
              v91.V.Put(v90.V.Deref.V.Field('addr'));
            end;
            v90.V.Put(v90.V.Deref.V.Field('next'));
          end;
          v9.V.Field('mod').V.Put(Num(0));
          v9.V.Field('lvl').V.Put(ArcBinary('+',v87.V.Deref.V.Field('scope'),Num(1)));
          v9.V.Field('disp').V.Put(v87.V.Deref.V.Field('addr'));
          v9.V.Field('loc_sz').V.Put(ArcBinary('+',v91,Num(1)));
          p26([v9]);
        end;
      begin
        Result:=nil;
        CheckCount(A,1);
        v87:=A[0].V.Clone;
        v92:=Scalar('INTEGER');
        tmp93 := v87.V.Deref.V.Field('mode').V.Clone;
        if Matches(tmp93,H.Lookup('mxObj.cons'),nil) then begin
          v92.V.Put(p65([v87.V.Deref.V.Field('type')]));
          p13([H.Lookup('coSym.const')]);
          p56([v87.V.Deref.V.Field('id')]);
          p19([v92]);
          p19([ArcUnary('-',v87.V.Deref.V.Field('scope'))]);
          if H.Call('mxObj.Simple?',[v87.V.Deref.V.Field('type')]).V.Truth then begin
            v8.V.Field('am').V.Put(H.Lookup('krSym.am_imm'));
            v8.V.Field('lvl').V.Put(Num(0));
            v8.V.Field('disp').V.Put(Num(0));
            v8.V.Field('no').V.Put(v87.V.Deref.V.Field('addr'));
          end
          else begin
            v8.V.Field('am').V.Put(H.Lookup('krSym.am_STR'));
            v8.V.Field('lvl').V.Put(ArcUnary('-',v87.V.Deref.V.Field('scope')));
            v8.V.Field('disp').V.Put(ArcBinary('*',v87.V.Deref.V.Field('addr'),Num(32)));
            v8.V.Field('no').V.Put(Num(0));
          end;
          p26([v8]);
        end else
        if Matches(tmp93,H.Lookup('mxObj.vari'),nil) then begin
          v92.V.Put(p65([v87.V.Deref.V.Field('type')]));
          p13([H.Lookup('coSym.var')]);
          p56([v87.V.Deref.V.Field('id')]);
          p19([v92]);
          p19([p58([v87.V.Deref.V.Field('tags')])]);
          p61([v87]);
        end else
        if Matches(tmp93,H.Lookup('mxObj.proc'),nil) then begin
          if ArcBinary('IN',H.Lookup('mxObj.code_proc'),v87.V.Deref.V.Field('tags')).V.Truth then begin
            Exit;
          end;
          v92.V.Put(p65([v87.V.Deref.V.Field('type')]));
          p13([H.Lookup('coSym.proc')]);
          p56([v87.V.Deref.V.Field('id')]);
          p19([v92]);
          p19([v87.V.Deref.V.Field('addr')]);
          p88([v87]);
        end else
        if Matches(tmp93,H.Lookup('mxObj.modul'),nil) then begin
          p13([H.Lookup('coSym.module')]);
          p56([v87.V.Deref.V.Field('id')]);
          p19([v87.V.Deref.V.Field('addr')]);
        end else
        if Matches(tmp93,H.Lookup('mxObj.field'),nil) then begin
        end else
        if Matches(tmp93,H.Lookup('mxObj.econs'),nil) then begin
        end else
        if Matches(tmp93,H.Lookup('mxObj.inv'),nil) then begin
          Builtin('ASSERT',[Bool(False)]);
        end else
        begin
          Builtin('ASSERT',[Bool(False)]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v54:=H.NewValue('coolSystem.QUEUE');
      v55:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v94:=H.NewValue('mxObj.ObjPtr');
      v95:=H.NewValue('mxObj.TypePtr');
      v96:=Scalar('INTEGER');
      v97:=H.NewValue('mxObj.header_ptr');
      if ArcBinary('#',H.Lookup('mxScan.noErrors'),Num(0)).V.Truth then begin
        Exit;
      end;
      H.Call('coolSystem.fifo',[v54]);
      v97.V.Put(H.Lookup('mxObj.CurBlock').V.Deref.V.Field('head'));
      v94.V.Put(v97.V.Deref.V.Field('locals'));
      while ArcBinary('#',v94,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if Bool(ArcBinary('=',v94.V.Deref.V.Field('mode'),H.Lookup('mxObj.typ')).V.Truth and ArcUnary('NOT',ArcBinary('IN',H.Lookup('mxObj.duplicate'),v94.V.Deref.V.Field('tags'))).V.Truth).V.Truth then begin
          v96.V.Put(p65([v94.V.Deref.V.Field('type')]));
          if ArcBinary('#',v94.V.Deref.V.Field('type').V.Deref.V.Field('obj'),v94).V.Truth then begin
            p13([H.Lookup('coSym.type')]);
            p56([v94.V.Deref.V.Field('id')]);
            p19([v96]);
            p19([v94.V.Deref.V.Field('scope')]);
          end;
        end;
        v94.V.Put(v94.V.Deref.V.Field('next'));
      end;
      v94.V.Put(v97.V.Deref.V.Field('locals'));
      while ArcBinary('#',v94,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if Bool(ArcBinary('#',v94.V.Deref.V.Field('mode'),H.Lookup('mxObj.typ')).V.Truth and ArcUnary('NOT',ArcBinary('IN',H.Lookup('mxObj.duplicate'),v94.V.Deref.V.Field('tags'))).V.Truth).V.Truth then begin
          p86([v94]);
        end;
        v94.V.Put(v94.V.Deref.V.Field('next'));
      end;
      while H.Call('coolSystem.pop',[v54,v95]).V.Truth do begin
        ExCheckpoint;
        v96.V.Put(p65([v95.V.Deref.V.Field('base')]));
        p13([H.Lookup('coSym.linkage')]);
        p19([v95.V.Deref.V.Field('ref')]);
        p19([v96]);
      end;
      H.Call('coolSystem.clear',[v54]);
      if ArcBinary('=',H.Lookup('mxObj.CurBlock').V.Deref.V.Field('mode'),H.Lookup('mxObj.proc')).V.Truth then begin
        p13([H.Lookup('coSym.endproc')]);
      end
      else
      if ArcBinary('=',H.Lookup('mxObj.CurBlock').V.Deref.V.Field('mode'),H.Lookup('mxObj.modul')).V.Truth then begin
        p13([H.Lookup('coSym.endmodule')]);
      end
      else begin
        Builtin('ASSERT',[Bool(False)]);
      end;
      p19([H.Lookup('mxObj.CurBlock').V.Deref.V.Field('addr')]);
    end;
    function p98(const A: array of ICell): ICell; { g }
    var
      v99: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v99:=A[0];
      v99.V.Put(Builtin('ORD',[v4.V.Item(v5.V.N)]));
      Builtin('INC',[v5]);
    end;
    function p100(const A: array of ICell): ICell; { get }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('INC',[v5]);
      Exit(Builtin('ORD',[v4.V.Item(ArcBinary('-',v5,Num(1)).V.N)]).V.Clone);
    end;
    function p101(const A: array of ICell): ICell; { g2 }
    var
      v102: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v102:=A[0];
      v102.V.Put(ArcBinary('+',Builtin('ORD',[v4.V.Item(v5.V.N)]),ArcBinary('*',Builtin('ORD',[v4.V.Item(ArcBinary('+',v5,Num(1)).V.N)]),Num(256))));
      Builtin('INC',[v5,Num(2)]);
    end;
    function p103(const A: array of ICell): ICell; { g4 }
    var
      v104: ICell;
      v105: ICell;
      v106: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v104:=A[0];
      v105:=Scalar('INTEGER');
      v106:=Scalar('INTEGER');
      p101([v106]);
      p101([v105]);
      v104.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),v106),CastTo(Scalar('BITSET'),ArcBinary('<<',v105,Num(16))))));
    end;
    function p107(const A: array of ICell): ICell; { gX }
    var
      v108: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v108:=A[0];
      v108.V.Put(Builtin('ORD',[v4.V.Item(v5.V.N)]));
      Builtin('INC',[v5]);
      if ArcBinary('>=',CastTo(Scalar('INTEGER'),v108),Num(8)).V.Truth then begin
        v108.V.Put(ArcBinary('-',CastTo(Scalar('INTEGER'),v108),Num(128)));
      end
      else
      if ArcBinary('=',CastTo(Scalar('INTEGER'),v108),Num(0)).V.Truth then begin
        p98([v108]);
      end
      else
      if ArcBinary('=',CastTo(Scalar('INTEGER'),v108),Num(1)).V.Truth then begin
        p98([v108]);
        v108.V.Put(ArcUnary('-',CastTo(Scalar('INTEGER'),v108)));
      end
      else
      if ArcBinary('=',CastTo(Scalar('INTEGER'),v108),Num(2)).V.Truth then begin
        p101([v108]);
      end
      else
      if ArcBinary('=',CastTo(Scalar('INTEGER'),v108),Num(3)).V.Truth then begin
        p103([v108]);
      end
      else begin
        Builtin('ASSERT',[Bool(False)]);
      end;
    end;
    function p109(const A: array of ICell): ICell; { gName }
    var
      v110: ICell;
      v111: ICell;
      v112: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v110:=A[0];
      v111:=Scalar('INTEGER');
      v112:=Scalar('CHAR');
      v111.V.Put(Num(0));
      v112.V.Put(v4.V.Item(v5.V.N));
      Builtin('INC',[v5]);
      while Bool(ArcBinary('<',v111,Builtin('HIGH',[v110])).V.Truth and ArcBinary('#',v112,Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v110.V.Item(v111.V.N).V.Put(v112);
        v112.V.Put(v4.V.Item(v5.V.N));
        Builtin('INC',[v5]);
        Builtin('INC',[v111]);
      end;
      Builtin('ASSERT',[ArcBinary('=',v112,Character(0))]);
      v110.V.Item(v111.V.N).V.Put(v112);
    end;
    function p113(const A: array of ICell): ICell; { read_sym }
    var
      v114: ICell;
      v115: ICell;
      v116: ICell;
      v117: ICell;
      v118: ICell;
      v119: ICell;
      v120: ICell;
      v185: ICell;
      v186: ICell;
      v187: ICell;
      v188: ICell;
      v189: ICell;
      v190: ICell;
      v191: ICell;
      v192: ICell;
      v193: ICell;
      v194: ICell;
      v195: ICell;
      v196: ICell;
      v197: ICell;
      v198: ICell;
      tmp199: ICell;
      function p121(const A: array of ICell): ICell; { clear_types }
      var
        v122: ICell;
        tmp123: Integer;
        tmp124: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v122:=Scalar('INTEGER');
        v122.V.Put(v119);
        tmp123 := Builtin('HIGH',[v118]).V.N;
        tmp124 := Num(1).V.N;
        while InLoop(v122,tmp123,tmp124) do begin
          ExCheckpoint;
          v118.V.Item(v122.V.N).V.Put(Scalar('ADDRESS'));
          Advance(v122,tmp124);
        end;
      end;
      function p125(const A: array of ICell): ICell; { newtype }
      var
        v126: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v126:=A[0].V.Clone;
        if ArcBinary('>',v119,Builtin('HIGH',[v118])).V.Truth then begin
          H.Call('mxSym.STORAGE.RESIZE.coolSystem.RESIZE',[v118,ArcBinary('+',Builtin('HIGH',[v118]),Num(129))]);
          p121([]);
        end;
        Builtin('ASSERT',[ArcBinary('=',v118.V.Item(v119.V.N),Scalar('ADDRESS'))]);
        StoreValue(v126.V.Deref.V.Field('ref'),v119);
        v118.V.Item(v119.V.N).V.Put(v126);
        Builtin('INC',[v119]);
      end;
      function p127(const A: array of ICell): ICell; { type? }
      var
        v128: ICell;
        v129: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v128:=A[0];
        v129:=Scalar('INTEGER');
        p107([v129]);
        v128.V.Put(v118.V.Item(v129.V.N));
        Builtin('ASSERT',[ArcBinary('#',v128,Scalar('ADDRESS'))]);
      end;
      function p130(const A: array of ICell): ICell; { module? }
      var
        v131: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v131:=A[0].V.Clone;
        Builtin('ASSERT',[ArcBinary('<',v131,v117)]);
        Exit(v116.V.Item(v131.V.N).V.Deref.V.Field('head').V.Deref.V.Field('extno').V.Clone);
      end;
      function p132(const A: array of ICell): ICell; { ini }
      var
        v133: ICell;
        tmp134: Integer;
        tmp135: Integer;
        tmp136: Integer;
        tmp137: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v133:=Scalar('INTEGER');
        v119.V.Put(Num(32));
        v117.V.Put(Num(0));
        H.Call('mxSym.STORAGE.NEW.coolSystem.NEW',[v116,Num(32)]);
        v133.V.Put(Num(0));
        tmp134 := Builtin('HIGH',[v116]).V.N;
        tmp135 := Num(1).V.N;
        while InLoop(v133,tmp134,tmp135) do begin
          ExCheckpoint;
          v116.V.Item(v133.V.N).V.Put(Scalar('ADDRESS'));
          Advance(v133,tmp135);
        end;
        H.Call('mxSym.STORAGE.NEW.coolSystem.NEW',[v118,Num(256)]);
        v133.V.Put(Num(0));
        tmp136 := Builtin('HIGH',[v118]).V.N;
        tmp137 := Num(1).V.N;
        while InLoop(v133,tmp136,tmp137) do begin
          ExCheckpoint;
          v118.V.Item(v133.V.N).V.Put(Scalar('ADDRESS'));
          Advance(v133,tmp137);
        end;
        v118.V.Item(H.Lookup('coolSym.addr').V.N).V.Put(H.Lookup('mxObj.addrp'));
        v118.V.Item(H.Lookup('coolSym.word').V.N).V.Put(H.Lookup('mxObj.wordp'));
        v118.V.Item(H.Lookup('coolSym.int').V.N).V.Put(H.Lookup('mxObj.intp'));
        v118.V.Item(H.Lookup('coolSym.char').V.N).V.Put(H.Lookup('mxObj.charp'));
        v118.V.Item(H.Lookup('coolSym.real').V.N).V.Put(H.Lookup('mxObj.realp'));
        v118.V.Item(H.Lookup('coolSym.bool').V.N).V.Put(H.Lookup('mxObj.boolp'));
        v118.V.Item(H.Lookup('coolSym.bitset').V.N).V.Put(H.Lookup('mxObj.bitsetp'));
        v118.V.Item(H.Lookup('coolSym.string').V.N).V.Put(H.Lookup('mxObj.stringp'));
      end;
      function p138(const A: array of ICell): ICell; { id? }
      begin
        Result:=nil;
        CheckCount(A,0);
        p109([v120]);
        Exit(H.Call('mxScan.str_id',[v120]).V.Clone);
      end;
      function p139(const A: array of ICell): ICell; { linkage }
      var
        v140: ICell;
        v141: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v140:=A[0].V.Clone;
        v141:=A[1].V.Clone;
        Builtin('ASSERT',[Bool(ArcBinary('=',v140.V.Deref.V.Field('mode'),H.Lookup('mxObj.ptr')).V.Truth and ArcBinary('=',v140.V.Deref.V.Field('tid'),H.Lookup('mxScan.DmId')).V.Truth)]);
        StoreValue(v140.V.Deref.V.Field('base'),v141);
      end;
      function p142(const A: array of ICell): ICell; { replace }
      var
        v143: ICell;
        v144: ICell;
        tmp151: ICell;
        function p145(const A: array of ICell): ICell; { Parms }
        var
          v146: ICell;
          v147: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v146:=A[0].V.Clone;
          v147:=H.NewValue('mxObj.ObjPtr');
          while ArcBinary('#',v146,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            v147.V.Put(v146);
            v146.V.Put(v146.V.Deref.V.Field('next'));
            H.Call('mxSym.STORAGE.DISPOSE.coolSystem.DISPOSE',[v147]);
          end;
        end;
        function p148(const A: array of ICell): ICell; { Fields }
        var
          v149: ICell;
          v150: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v149:=A[0].V.Clone;
          v150:=H.NewValue('mxObj.ObjPtr');
          while ArcBinary('#',v149,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            v150.V.Put(v149);
            v149.V.Put(v149.V.Deref.V.Field('next'));
            H.Call('mxObj.undoDcl',[v150]);
            H.Call('mxSym.STORAGE.DISPOSE.coolSystem.DISPOSE',[v150]);
          end;
        end;
      begin
        Result:=nil;
        CheckCount(A,2);
        v143:=A[0].V.Clone;
        v144:=A[1].V.Clone;
        if ArcBinary('=',v143,v144).V.Truth then begin
          Exit;
        end;
        StoreValue(v118.V.Item(v143.V.Deref.V.Field('ref').V.N),v144);
        tmp151 := v143.V.Deref.V.Field('mode').V.Clone;
        if Matches(tmp151,H.Lookup('mxObj.rec'),nil) then begin
          p148([v143.V.Deref.V.Field('head').V.Deref.V.Field('locals')]);
          H.Call('mxSym.STORAGE.DISPOSE.coolSystem.DISPOSE',[v143.V.Deref.V.Field('head')]);
        end else
        if Matches(tmp151,H.Lookup('mxObj.arr'),nil) then begin
          p142([v143.V.Deref.V.Field('inx'),v144.V.Deref.V.Field('inx')]);
          p142([v143.V.Deref.V.Field('base'),v144.V.Deref.V.Field('base')]);
        end else
        if Matches(tmp151,H.Lookup('mxObj.proctype'),nil) then begin
          p145([v143.V.Deref.V.Field('plist')]);
        end else
        if Matches(tmp151,H.Lookup('mxObj.functype'),nil) then begin
          p145([v143.V.Deref.V.Field('plist')]);
          p142([v143.V.Deref.V.Field('base'),v144.V.Deref.V.Field('base')]);
        end else
        if Matches(tmp151,H.Lookup('mxObj.rang'),nil) or Matches(tmp151,H.Lookup('mxObj.farr'),nil) or Matches(tmp151,H.Lookup('mxObj.dynarr'),nil) or Matches(tmp151,H.Lookup('mxObj.settype'),nil) then begin
          p142([v143.V.Deref.V.Field('base'),v144.V.Deref.V.Field('base')]);
        end else
        if Matches(tmp151,H.Lookup('mxObj.hidden'),nil) or Matches(tmp151,H.Lookup('mxObj.enum'),nil) or Matches(tmp151,H.Lookup('mxObj.ptr'),nil) then begin
        end else
        begin
          Builtin('ASSERT',[Bool(False)]);
        end;
        H.Call('mxObj.RemType',[v143]);
      end;
      function p152(const A: array of ICell): ICell; { declare }
      var
        v153: ICell;
        v154: ICell;
        v155: ICell;
        v156: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v153:=A[0];
        v154:=A[1].V.Clone;
        v155:=H.NewValue('mxObj.ObjPtr');
        v156:=H.NewValue('mxObj.ObjPtr');
        v155.V.Put(v116.V.Item(v154.V.N));
        Builtin('ASSERT',[ArcBinary('#',v155,Scalar('ADDRESS'))]);
        if H.Call('mxObj.VisInScope?',[v155.V.Deref.V.Field('head'),v153.V.Deref.V.Field('id'),v156]).V.Truth then begin
          Builtin('ASSERT',[ArcBinary('=',v153.V.Deref.V.Field('mode'),v156.V.Deref.V.Field('mode'))]);
          if ArcBinary('IN',v153.V.Deref.V.Field('mode'),AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.vari'),nil),H.Lookup('mxObj.cons'),nil),H.Lookup('mxObj.proc'),nil),H.Lookup('mxObj.typ'),nil)).V.Truth then begin
            p142([v153.V.Deref.V.Field('type'),v156.V.Deref.V.Field('type')]);
            H.Call('mxSym.STORAGE.DISPOSE.coolSystem.DISPOSE',[v153]);
          end;
        end
        else begin
          H.Call('mxObj.DclInScope',[v155.V.Deref.V.Field('head'),v153.V.Deref.V.Field('id'),v153]);
        end;
      end;
      function p157(const A: array of ICell): ICell; { exit }
      var
        v158: ICell;
        tmp159: Integer;
        tmp160: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v158:=Scalar('INTEGER');
        v158.V.Put(Num(32));
        tmp159 := ArcBinary('-',v119,Num(1)).V.N;
        tmp160 := Num(1).V.N;
        while InLoop(v158,tmp159,tmp160) do begin
          ExCheckpoint;
          StoreValue(v118.V.Item(v158.V.N).V.Deref.V.Field('ref'),ArcUnary('-',Num(1)));
          Advance(v158,tmp160);
        end;
        H.Call('mxSym.STORAGE.DISPOSE.coolSystem.DISPOSE',[v118]);
        H.Call('mxSym.STORAGE.DISPOSE.coolSystem.DISPOSE',[v116]);
      end;
      function p161(const A: array of ICell): ICell; { access_cu }
      var
        v162: ICell;
        v163: ICell;
        v164: ICell;
        tmp165: Integer;
        tmp166: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v162:=Scalar('STRING');
        v163:=Scalar('INTEGER');
        v164:=Scalar('INTEGER');
        p107([v163]);
        H.Call('mxSym.STORAGE.NEW.coolSystem.NEW',[v162,v163]);
        v164.V.Put(Num(0));
        tmp165 := ArcBinary('-',v163,Num(1)).V.N;
        tmp166 := Num(1).V.N;
        while InLoop(v164,tmp165,tmp166) do begin
          ExCheckpoint;
          v162.V.Item(v164.V.N).V.Put(v4.V.Item(v5.V.N));
          Builtin('INC',[v5]);
          Advance(v164,tmp166);
        end;
        H.Call('mxGen.put_access',[v162]);
        H.Call('mxSym.STORAGE.DISPOSE.coolSystem.DISPOSE',[v162]);
      end;
      function p167(const A: array of ICell): ICell; { access }
      var
        v168: ICell;
        v169: ICell;
        v170: ICell;
        v171: ICell;
        tmp172: Integer;
        tmp173: Integer;
      begin
        Result:=nil;
        CheckCount(A,1);
        v168:=A[0];
        v169:=Scalar('STRING');
        v170:=Scalar('INTEGER');
        v171:=Scalar('INTEGER');
        StoreValue(v169.V.Deref.V.Field('ADR'),Builtin('ADR',[v168]));
        StoreValue(v169.V.Deref.V.Field('HIGH'),ArcBinary('-',Builtin('BYTES',[v168]),Num(1)));
        p107([v170]);
        Builtin('ASSERT',[ArcBinary('=',v170,Builtin('BYTES',[v168]))]);
        v171.V.Put(Num(0));
        tmp172 := ArcBinary('-',v170,Num(1)).V.N;
        tmp173 := Num(1).V.N;
        while InLoop(v171,tmp172,tmp173) do begin
          ExCheckpoint;
          v169.V.Item(v171.V.N).V.Put(v4.V.Item(v5.V.N));
          Builtin('INC',[v5]);
          Advance(v171,tmp173);
        end;
      end;
      function p174(const A: array of ICell): ICell; { import }
      var
        v178: ICell;
        v179: ICell;
        v180: ICell;
        function p175(const A: array of ICell): ICell; { time_err }
        var
          v176: ICell;
          v177: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v176:=A[0].V.Clone;
          v177:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
          H.Call('coolSystem.sprint',[v177,TextValue(#240#210#201#200#207#196#201#212#197#32#208#207#211#204#197#32)]);
          H.Call('coolSystem.app_time',[v177,v176]);
          H.Call('mxScan.Fault',[Num(0),TextValue(#37#115),v177]);
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
        v178:=H.NewValue('mxObj.ObjPtr');
        v179:=Scalar('INTEGER');
        v180:=Scalar('INTEGER');
        H.Call('mxObj.lookupModule',[p138([]),v178]);
        if ArcBinary('#',v178.V.Deref.V.Field('mode'),H.Lookup('mxObj.modul')).V.Truth then begin
          Exit;
        end;
        if ArcBinary('>',v117,Builtin('HIGH',[v116])).V.Truth then begin
          H.Call('mxSym.STORAGE.RESIZE.coolSystem.RESIZE',[v116,ArcBinary('+',Builtin('HIGH',[v116]),Num(33))]);
        end;
        v116.V.Item(v117.V.N).V.Put(v178);
        Builtin('INC',[v117]);
        p109([v120]);
        if ArcBinary('#',v120,v1).V.Truth then begin
          H.Call('mxScan.Fault',[Num(62),TextValue(#45#45#32#37#115),v120]);
          Exit;
        end;
        p107([v179]);
        if ArcBinary('>',v179,H.Call('coolSystem.time',[])).V.Truth then begin
          p175([v179]);
          Exit;
        end;
        if Bool(ArcBinary('>=',v178.V.Deref.V.Field('head').V.Deref.V.Field('ctime'),Num(0)).V.Truth and ArcBinary('#',v178.V.Deref.V.Field('head').V.Deref.V.Field('ctime'),v179).V.Truth).V.Truth then begin
          H.Call('mxScan.id_str',[v178.V.Deref.V.Field('id'),v120]);
          H.Call('mxScan.Fault',[Num(78),TextValue(#37#115),v120]);
          Exit;
        end;
        StoreValue(v178.V.Deref.V.Field('head').V.Deref.V.Field('ctime'),v179);
        p98([v180]);
        if ArcBinary('#',v180,H.Lookup('coolSym.def')).V.Truth then begin
          H.Call('mxScan.Fault',[Num(61),TextValue('')]);
        end;
        if v114.V.Truth then begin
          p167([v11]);
        end
        else begin
          p107([v180]);
          Builtin('ASSERT',[ArcBinary('=',v180,ArcBinary('-',v117,Num(1)))]);
        end;
      end;
      function p181(const A: array of ICell): ICell; { set_kind }
      var
        v182: ICell;
        v183: ICell;
        v184: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v182:=A[0].V.Clone;
        v183:=A[1];
        v184:=Scalar('BITSET');
        v184.V.Put(CastTo(Scalar('BITSET'),v182));
        v183.V.Put(Scalar('BITSET'));
        if ArcBinary('IN',H.Lookup('coolSym.varparam'),v184).V.Truth then begin
          Builtin('INCL',[v183,H.Lookup('mxObj.varpar')]);
        end;
        if ArcBinary('IN',H.Lookup('coolSym.seqparam'),v184).V.Truth then begin
          Builtin('INCL',[v183,H.Lookup('mxObj.seqpar')]);
        end;
        if ArcBinary('IN',H.Lookup('coolSym.readonly'),v184).V.Truth then begin
          Builtin('INCL',[v183,H.Lookup('mxObj.RO')]);
        end;
        if ArcUnary('NOT',v114).V.Truth then begin
          if ArcBinary('IN',H.Lookup('coolSym.private'),v184).V.Truth then begin
            Builtin('INCL',[v183,H.Lookup('mxObj.direct')]);
          end;
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v114:=A[0].V.Clone;
      v115:=A[1];
      v116:=ArcVector(Num(0),Num(-1),H.NewValue('mxObj.ObjPtr'));
      v117:=Scalar('INTEGER');
      v118:=ArcVector(Num(0),Num(-1),H.NewValue('mxObj.TypePtr'));
      v119:=Scalar('INTEGER');
      v120:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v185:=Scalar('INTEGER');
      v186:=H.NewValue('mxObj.TypePtr');
      v187:=H.NewValue('mxObj.TypePtr');
      v188:=Scalar('INTEGER');
      v189:=H.NewValue('mxObj.ObjPtr');
      v190:=Scalar('INTEGER');
      v191:=Scalar('INTEGER');
      v192:=Scalar('INTEGER');
      v193:=Scalar('INTEGER');
      v194:=H.NewValue('mxObj.ObjPtr');
      v195:=H.NewValue('mxObj.TypePtr');
      v196:=H.NewValue('mxObj.TypePtr');
      v197:=H.NewValue('mxObj.TypePtr');
      v198:=H.NewValue('mxObj.ObjPtr');
      p132([]);
      v195.V.Put(Scalar('ADDRESS'));
      v196.V.Put(Scalar('ADDRESS'));
      v197.V.Put(Scalar('ADDRESS'));
      v198.V.Put(Scalar('ADDRESS'));
      while True do begin
        ExCheckpoint;
        v185.V.Put(Builtin('ORD',[v4.V.Item(v5.V.N)]));
        Builtin('INC',[v5]);
        tmp199 := v185.V.Clone;
        if Matches(tmp199,H.Lookup('coolSym.enumtype'),nil) then begin
          v195.V.Put(H.Call('mxObj.MakeEnum',[]));
          p125([v195]);
          v198.V.Put(Scalar('ADDRESS'));
        end else
        if Matches(tmp199,H.Lookup('coolSym.range'),nil) then begin
          p127([v186]);
          if v114.V.Truth then begin
            p167([v10]);
            v190.V.Put(v10.V.Field('l').V.Field('no'));
            v191.V.Put(v10.V.Field('r').V.Field('no'));
          end
          else begin
            p107([v190]);
            p107([v191]);
          end;
          p125([H.Call('mxObj.MakeRange',[v186,v190,v191])]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.array'),nil) then begin
          p127([v186]);
          p127([v187]);
          p125([H.Call('mxObj.MakeArr',[v186,v187])]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.openarr'),nil) then begin
          p127([v186]);
          p125([H.Call('mxObj.MakeFlx',[v186])]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.dynarr'),nil) then begin
          p127([v186]);
          p107([v190]);
          p125([H.Call('mxObj.MakeDynArr',[v186,v190])]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.pointer'),nil) then begin
          p125([H.Call('mxObj.MakeFwdPtr',[H.Lookup('mxScan.DmId')])]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.record'),nil) then begin
          if ArcBinary('=',v196,Scalar('ADDRESS')).V.Truth then begin
            v196.V.Put(H.Call('mxObj.MakeRec',[]));
          end;
          p107([v192]);
          Builtin('ASSERT',[ArcBinary('=',v192,H.Lookup('coolSym.nan'))]);
          if ArcUnary('NOT',v114).V.Truth then begin
            p107([v190]);
            if ArcBinary('#',v190,v196.V.Deref.V.Field('size')).V.Truth then begin
              Builtin('ASSERT',[Bool(False)]);
            end;
          end;
          p125([v196]);
          v196.V.Put(Scalar('ADDRESS'));
        end else
        if Matches(tmp199,H.Lookup('coolSym.set'),nil) then begin
          p127([v186]);
          p125([H.Call('mxObj.MakeSet',[v186])]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.proctype'),nil) then begin
          if ArcBinary('=',v197,Scalar('ADDRESS')).V.Truth then begin
            v197.V.Put(H.Call('mxObj.MakeProcType',[]));
          end;
          H.Call('mxObj.ProcType',[v197]);
          p125([v197]);
          v197.V.Put(Scalar('ADDRESS'));
        end else
        if Matches(tmp199,H.Lookup('coolSym.functype'),nil) then begin
          if ArcBinary('=',v197,Scalar('ADDRESS')).V.Truth then begin
            v197.V.Put(H.Call('mxObj.MakeProcType',[]));
          end;
          p127([v186]);
          H.Call('mxObj.FuncType',[v197,v186]);
          p125([v197]);
          v197.V.Put(Scalar('ADDRESS'));
        end else
        if Matches(tmp199,H.Lookup('coolSym.hidden'),nil) then begin
          if ArcUnary('NOT',v114).V.Truth then begin
            p107([v190]);
            Builtin('ASSERT',[ArcBinary('=',v190,Num(1))]);
          end;
          p125([H.Call('mxObj.MakeHidden',[Num(1)])]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.linkage'),nil) then begin
          p127([v186]);
          p127([v187]);
          p139([v186,v187]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.parm'),nil) then begin
          if ArcBinary('=',v197,Scalar('ADDRESS')).V.Truth then begin
            v197.V.Put(H.Call('mxObj.MakeProcType',[]));
          end;
          p98([v190]);
          Builtin('ASSERT',[ArcBinary('=',v190,Num(0))]);
          p127([v186]);
          v194.V.Put(H.Call('mxObj.AppParm',[v197,ArcUnary('-',Num(1)),v186,Scalar('BITSET')]));
          if ArcUnary('NOT',v114).V.Truth then begin
            p107([v194.V.Deref.V.Field('addr')]);
          end;
          p107([v190]);
          p181([v190,v194.V.Deref.V.Field('tags')]);
          if v114.V.Truth then begin
            p167([v8]);
            StoreValue(v194.V.Deref.V.Field('addr'),ArcBinary('DIV',v8.V.Field('disp'),Num(32)));
            if ArcBinary('<',v194.V.Deref.V.Field('addr'),Num(0)).V.Truth then begin
              Builtin('INC',[v194.V.Deref.V.Field('addr')]);
            end;
          end;
        end else
        if Matches(tmp199,H.Lookup('coolSym.field'),nil) then begin
          if ArcBinary('=',v196,Scalar('ADDRESS')).V.Truth then begin
            v196.V.Put(H.Call('mxObj.MakeRec',[]));
          end;
          v188.V.Put(p138([]));
          p127([v186]);
          if v114.V.Truth then begin
            p167([v8]);
            v190.V.Put(ArcBinary('DIV',v8.V.Field('disp'),Num(32)));
          end
          else begin
            p107([v190]);
          end;
          H.Call('mxObj.AppField',[v196,v188,v186,v190]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.enum'),nil) then begin
          v188.V.Put(p138([]));
          p127([v186]);
          p107([v193]);
          if v114.V.Truth then begin
            p167([v8]);
            v192.V.Put(v8.V.Field('no'));
          end
          else begin
            p107([v192]);
          end;
          if ArcBinary('=',v186,v195).V.Truth then begin
            v189.V.Put(H.Call('mxObj.AppEnum',[v195,v192]));
            if ArcBinary('=',v198,Scalar('ADDRESS')).V.Truth then begin
              StoreValue(v195.V.Deref.V.Field('list'),v189);
            end
            else begin
              StoreValue(v198.V.Deref.V.Field('list'),v189);
            end;
            v198.V.Put(v189);
            StoreValue(v189.V.Deref.V.Field('id'),v188);
            p152([v189,v193]);
          end;
        end else
        if Matches(tmp199,H.Lookup('coolSym.const'),nil) then begin
          v188.V.Put(p138([]));
          p127([v186]);
          H.Call('mxObj.NewObj',[v189,H.Lookup('mxObj.cons')]);
          StoreValue(v189.V.Deref.V.Field('id'),v188);
          StoreValue(v189.V.Deref.V.Field('type'),v186);
          if v114.V.Truth then begin
            p107([v190]);
            v193.V.Put(p130([v190]));
            p167([v8]);
            if H.Call('mxObj.Simple?',[v189.V.Deref.V.Field('type')]).V.Truth then begin
              Builtin('ASSERT',[ArcBinary('=',v8.V.Field('am'),H.Lookup('krSym.am_imm'))]);
              StoreValue(v189.V.Deref.V.Field('scope'),Num(0));
              StoreValue(v189.V.Deref.V.Field('addr'),v8.V.Field('no'));
            end
            else begin
              Builtin('ASSERT',[ArcBinary('=',v8.V.Field('am'),H.Lookup('krSym.am_STR'))]);
              StoreValue(v189.V.Deref.V.Field('scope'),ArcUnary('-',v193));
              StoreValue(v189.V.Deref.V.Field('addr'),ArcBinary('DIV',v8.V.Field('disp'),Num(32)));
            end;
          end
          else begin
            p107([v189.V.Deref.V.Field('addr')]);
          end;
          p152([v189,Num(0)]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.struct'),nil) then begin
          v188.V.Put(p138([]));
          p127([v186]);
          H.Call('mxObj.NewObj',[v189,H.Lookup('mxObj.cons')]);
          StoreValue(v189.V.Deref.V.Field('id'),v188);
          StoreValue(v189.V.Deref.V.Field('type'),v186);
          p107([v190]);
          v193.V.Put(p130([v190]));
          p107([v190]);
          p107([v191]);
          H.Call('mxGen.extStruct',[v189,v193,v190,v191,Callback(@p100)]);
          p152([v189,Num(0)]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.sconst'),nil) then begin
          v188.V.Put(p138([]));
          p127([v186]);
          H.Call('mxObj.NewObj',[v189,H.Lookup('mxObj.cons')]);
          StoreValue(v189.V.Deref.V.Field('id'),v188);
          StoreValue(v189.V.Deref.V.Field('type'),v186);
          p107([v190]);
          v193.V.Put(p130([v190]));
          p107([v190]);
          H.Call('mxGen.extStruct',[v189,v193,v190,Num(0),Callback(@p100)]);
          p152([v189,Num(0)]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.var'),nil) then begin
          v188.V.Put(p138([]));
          p127([v186]);
          H.Call('mxObj.NewObj',[v189,H.Lookup('mxObj.vari')]);
          StoreValue(v189.V.Deref.V.Field('id'),v188);
          StoreValue(v189.V.Deref.V.Field('type'),v186);
          if ArcUnary('NOT',v114).V.Truth then begin
            p107([v190]);
            Builtin('ASSERT',[ArcBinary('=',v190,Num(0))]);
            p107([v189.V.Deref.V.Field('addr')]);
          end;
          p107([v190]);
          p181([v190,v189.V.Deref.V.Field('tags')]);
          if v114.V.Truth then begin
            p167([v8]);
            Builtin('ASSERT',[ArcBinary('=',v8.V.Field('lvl'),Num(0))]);
            if ArcBinary('=',v8.V.Field('am'),H.Lookup('krSym.am_G')).V.Truth then begin
              StoreValue(v189.V.Deref.V.Field('addr'),ArcBinary('DIV',v8.V.Field('disp'),Num(32)));
              if ArcUnary('NOT',ArcBinary('IN',v189.V.Deref.V.Field('type').V.Deref.V.Field('mode'),v2)).V.Truth then begin
                Builtin('INCL',[v189.V.Deref.V.Field('tags'),H.Lookup('mxObj.direct')]);
              end;
            end
            else
            if ArcBinary('=',v8.V.Field('am'),H.Lookup('krSym.am_aG')).V.Truth then begin
              StoreValue(v189.V.Deref.V.Field('addr'),v8.V.Field('no'));
            end
            else begin
              Builtin('ASSERT',[Bool(False)]);
            end;
            if ArcBinary('<',v189.V.Deref.V.Field('addr'),Num(0)).V.Truth then begin
              Builtin('INC',[v189.V.Deref.V.Field('addr')]);
            end;
          end;
          v193.V.Put(p130([Num(0)]));
          if ArcBinary('=',v193,Num(0)).V.Truth then begin
            Builtin('EXCL',[v189.V.Deref.V.Field('tags'),H.Lookup('mxObj.RO')]);
          end;
          H.Call('mxGen.extVar',[v189,v193,v189.V.Deref.V.Field('addr')]);
          p152([v189,Num(0)]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.proc'),nil) then begin
          v188.V.Put(p138([]));
          p127([v186]);
          H.Call('mxObj.NewObj',[v189,H.Lookup('mxObj.proc')]);
          StoreValue(v189.V.Deref.V.Field('id'),v188);
          StoreValue(v189.V.Deref.V.Field('type'),v186);
          if v114.V.Truth then begin
            p107([v190]);
            p167([v9]);
            Builtin('ASSERT',[ArcBinary('=',v9.V.Field('mod'),Num(0))]);
            Builtin('ASSERT',[ArcBinary('=',v9.V.Field('lvl'),Num(1))]);
            v190.V.Put(v9.V.Field('disp'));
          end
          else begin
            p107([v190]);
            Builtin('ASSERT',[ArcBinary('=',v190,Num(0))]);
            p107([v190]);
          end;
          v193.V.Put(p130([Num(0)]));
          if ArcBinary('=',v193,Num(0)).V.Truth then begin
            Builtin('INCL',[v189.V.Deref.V.Field('tags'),H.Lookup('mxObj.forward')]);
          end;
          H.Call('mxGen.extProc',[v189,v193,v190]);
          p152([v189,Num(0)]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.type'),nil) then begin
          v188.V.Put(p138([]));
          p127([v186]);
          H.Call('mxObj.NewObj',[v189,H.Lookup('mxObj.typ')]);
          StoreValue(v189.V.Deref.V.Field('id'),v188);
          StoreValue(v189.V.Deref.V.Field('type'),v186);
          p107([v193]);
          StoreValue(v189.V.Deref.V.Field('scope'),p130([v193]));
          p152([v189,v193]);
          if Bool(ArcBinary('#',v189,Scalar('ADDRESS')).V.Truth and ArcBinary('=',v189.V.Deref.V.Field('type').V.Deref.V.Field('obj'),Scalar('ADDRESS')).V.Truth).V.Truth then begin
            StoreValue(v189.V.Deref.V.Field('type').V.Deref.V.Field('obj'),v189);
          end;
        end else
        if Matches(tmp199,H.Lookup('coolSym.import'),nil) then begin
          p174([]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.module'),nil) then begin
          Builtin('ASSERT',[Bool(False),Num(81)]);
        end else
        if Matches(tmp199,H.Lookup('coolSym.endmodule'),nil) then begin
          p107([v193]);
        end else
        if Matches(tmp199,H.Lookup('coSym.packed'),nil) then begin
        end else
        if Matches(tmp199,H.Lookup('coolSym.end_CU'),nil) then begin
          if ArcBinary('=',p130([Num(0)]),Num(0)).V.Truth then begin
            if v114.V.Truth then begin
              p161([]);
            end
            else begin
              p107([v190]);
              p107([v191]);
              H.Call('mxGen.set_counts',[v190,v191]);
            end;
          end;
          v115.V.Put(v116.V.Item(Num(0).V.N));
          p157([]);
          Exit;
        end else
        begin
          H.Call('mxScan.Fault',[Num(61),TextValue(#116#97#103#61#37#36#104),v185]);
          Exit;
        end;
      end;
    end;
    function p200(const A: array of ICell): ICell; { getsym }
    var
      v201: ICell;
      v202: ICell;
      v203: ICell;
      v204: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v201:=A[0].V.Clone;
      v202:=H.NewValue('mxObj.ObjPtr');
      v203:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v204:=Scalar('ADDRESS');
      v202.V.Put(Scalar('ADDRESS'));
      H.Call('mxScan.id_str',[v201,v203]);
      H.Call('coolSystem.ini',[v3,v203,H.Lookup('coolDefs.sym_in'),H.Lookup('mxScan.io_fault')]);
      if ArcUnary('NOT',v3.V.Deref.V.Field('done')).V.Truth then begin
        H.Lookup('mxScan.fault').V.Put(Bool(True));
        Exit;
      end;
      StoreValue(v4.V.Deref,v3.V.Deref.V.Field('buf').V.Deref);
      v204.V.Put(v4.V.Deref.V.Field('ADR'));
      if ArcBinary('=',v204.V.Deref.V.Field('magic'),H.Lookup('coolSym.MAGIC')).V.Truth then begin
        if Bool(ArcBinary('#',v204.V.Deref.V.Field('vers'),H.Lookup('coolSym.VERSION')).V.Truth and ArcBinary('#',v204.V.Deref.V.Field('vers'),H.Lookup('coSym.VERSION')).V.Truth).V.Truth then begin
          H.Call('mxScan.Fault',[Num(56),TextValue(#34#37#115#34),v203]);
        end
        else begin
          v5.V.Put(v204.V.Deref.V.Field('offset'));
          p113([ArcBinary('=',v204.V.Deref.V.Field('vers'),H.Lookup('coSym.VERSION')),v202]);
        end;
      end
      else begin
        H.Call('mxScan.Fault',[Num(55),TextValue(#34#37#115#34),v203]);
      end;
      H.Call('coolSystem.exi',[v3]);
      H.Call('mxSym.STORAGE.NEW.coolSystem.NEW',[v4]);
      if Bool(Bool(ArcBinary('=',v202,Scalar('ADDRESS')).V.Truth or ArcBinary('=',v202.V.Deref.V.Field('mode'),H.Lookup('mxObj.inv')).V.Truth).V.Truth or ArcBinary('#',v202.V.Deref.V.Field('id'),v201).V.Truth).V.Truth then begin
        H.Call('mxScan.Fault',[Num(61),TextValue(#34#37#115#34),v203]);
        Exit;
      end;
      Builtin('INCL',[v202.V.Deref.V.Field('tags'),H.Lookup('mxObj.complete')]);
    end;
    function p205(const A: array of ICell): ICell; { Ini }
    begin
      Result:=nil;
      CheckCount(A,0);
      StoreValue(H.Lookup('mxObj.addrp').V.Deref.V.Field('ref'),H.Lookup('coolSym.addr'));
      StoreValue(H.Lookup('mxObj.wordp').V.Deref.V.Field('ref'),H.Lookup('coolSym.word'));
      StoreValue(H.Lookup('mxObj.intp').V.Deref.V.Field('ref'),H.Lookup('coolSym.int'));
      StoreValue(H.Lookup('mxObj.charp').V.Deref.V.Field('ref'),H.Lookup('coolSym.char'));
      StoreValue(H.Lookup('mxObj.realp').V.Deref.V.Field('ref'),H.Lookup('coolSym.real'));
      StoreValue(H.Lookup('mxObj.boolp').V.Deref.V.Field('ref'),H.Lookup('coolSym.bool'));
      StoreValue(H.Lookup('mxObj.bitsetp').V.Deref.V.Field('ref'),H.Lookup('coolSym.bitset'));
      StoreValue(H.Lookup('mxObj.stringp').V.Deref.V.Field('ref'),H.Lookup('coolSym.string'));
    end;
    function p206(const A: array of ICell): ICell; { Exi }
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
  begin
    Result:=nil;
    v1:=TextValue(#77#111#100#117#108#97#45#88);
    v2:=ArcBinary('+',H.Lookup('mxObj.SimpleTypes'),AddRange(Scalar('BITSET'),H.Lookup('mxObj.farr'),nil));
    v3:=H.NewValue('coolDefs.io_ptr');
    v4:=Scalar('STRING');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('BOOLEAN');
    v8:=H.NewValue('krSym.access');
    v9:=H.NewValue('krSym.access_proc');
    v10:=H.NewValue('krSym.access_range');
    v11:=H.NewValue('krSym.access_import');
    H.Call('mxSym.STORAGE.NEW.coolSystem.NEW',[v4]);
    if Entry='flush' then Exit(p12(Args));
    if Entry='p' then Exit(p13(Args));
    if Entry='p2' then Exit(p15(Args));
    if Entry='p4' then Exit(p17(Args));
    if Entry='pX' then Exit(p19(Args));
    if Entry='pName' then Exit(p21(Args));
    if Entry='put' then Exit(p24(Args));
    if Entry='access' then Exit(p26(Args));
    if Entry='put_header' then Exit(p32(Args));
    if Entry='access_cu' then Exit(p36(Args));
    if Entry='import' then Exit(p38(Args));
    if Entry='createsym' then Exit(p41(Args));
    if Entry='closesym' then Exit(p47(Args));
    if Entry='put_xpos' then Exit(p48(Args));
    if Entry='outscope' then Exit(p53(Args));
    if Entry='g' then Exit(p98(Args));
    if Entry='get' then Exit(p100(Args));
    if Entry='g2' then Exit(p101(Args));
    if Entry='g4' then Exit(p103(Args));
    if Entry='gX' then Exit(p107(Args));
    if Entry='gName' then Exit(p109(Args));
    if Entry='read_sym' then Exit(p113(Args));
    if Entry='getsym' then Exit(p200(Args));
    if Entry='Ini' then Exit(p205(Args));
    if Entry='Exi' then Exit(p206(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['coSym.MAGIC']);
  H.Require(['coSym.VERSION']);
  H.Require(['coSym.array']);
  H.Require(['coSym.const']);
  H.Require(['coSym.def']);
  H.Require(['coSym.dynarr']);
  H.Require(['coSym.end_CU']);
  H.Require(['coSym.endmodule']);
  H.Require(['coSym.endproc']);
  H.Require(['coSym.enum']);
  H.Require(['coSym.enumtype']);
  H.Require(['coSym.eosf']);
  H.Require(['coSym.field']);
  H.Require(['coSym.functype']);
  H.Require(['coSym.header']);
  H.Require(['coSym.hidden']);
  H.Require(['coSym.imp']);
  H.Require(['coSym.import']);
  H.Require(['coSym.linkage']);
  H.Require(['coSym.module']);
  H.Require(['coSym.nan']);
  H.Require(['coSym.openarr']);
  H.Require(['coSym.packed']);
  H.Require(['coSym.parm']);
  H.Require(['coSym.pointer']);
  H.Require(['coSym.proc']);
  H.Require(['coSym.proctype']);
  H.Require(['coSym.prog']);
  H.Require(['coSym.range']);
  H.Require(['coSym.readonly']);
  H.Require(['coSym.record']);
  H.Require(['coSym.seqparam']);
  H.Require(['coSym.set']);
  H.Require(['coSym.type']);
  H.Require(['coSym.var']);
  H.Require(['coSym.varparam']);
  H.Require(['coSym.xpos']);
  H.Require(['coolDefs.def']);
  H.Require(['coolDefs.imp']);
  H.Require(['coolDefs.io_ptr']);
  H.Require(['coolDefs.main']);
  H.Require(['coolDefs.ref']);
  H.Require(['coolDefs.sym_in']);
  H.Require(['coolDefs.sym_ou']);
  H.Require(['coolSym.MAGIC']);
  H.Require(['coolSym.VERSION']);
  H.Require(['coolSym.addr']);
  H.Require(['coolSym.array']);
  H.Require(['coolSym.bitset']);
  H.Require(['coolSym.bool']);
  H.Require(['coolSym.char']);
  H.Require(['coolSym.const']);
  H.Require(['coolSym.def']);
  H.Require(['coolSym.dynarr']);
  H.Require(['coolSym.end_CU']);
  H.Require(['coolSym.endmodule']);
  H.Require(['coolSym.enum']);
  H.Require(['coolSym.enumtype']);
  H.Require(['coolSym.field']);
  H.Require(['coolSym.functype']);
  H.Require(['coolSym.header']);
  H.Require(['coolSym.hidden']);
  H.Require(['coolSym.import']);
  H.Require(['coolSym.int']);
  H.Require(['coolSym.linkage']);
  H.Require(['coolSym.module']);
  H.Require(['coolSym.nan']);
  H.Require(['coolSym.openarr']);
  H.Require(['coolSym.parm']);
  H.Require(['coolSym.pointer']);
  H.Require(['coolSym.private']);
  H.Require(['coolSym.proc']);
  H.Require(['coolSym.proctype']);
  H.Require(['coolSym.range']);
  H.Require(['coolSym.readonly']);
  H.Require(['coolSym.real']);
  H.Require(['coolSym.record']);
  H.Require(['coolSym.sconst']);
  H.Require(['coolSym.seqparam']);
  H.Require(['coolSym.set']);
  H.Require(['coolSym.string']);
  H.Require(['coolSym.struct']);
  H.Require(['coolSym.type']);
  H.Require(['coolSym.var']);
  H.Require(['coolSym.varparam']);
  H.Require(['coolSym.word']);
  H.Require(['coolSystem.QUEUE']);
  H.Require(['coolSystem.app_time']);
  H.Require(['coolSystem.clear']);
  H.Require(['coolSystem.exi']);
  H.Require(['coolSystem.fifo']);
  H.Require(['coolSystem.ini']);
  H.Require(['coolSystem.pop']);
  H.Require(['coolSystem.push']);
  H.Require(['coolSystem.sprint']);
  H.Require(['coolSystem.time']);
  H.Require(['krSym.access']);
  H.Require(['krSym.access_import']);
  H.Require(['krSym.access_proc']);
  H.Require(['krSym.access_range']);
  H.Require(['krSym.am_G']);
  H.Require(['krSym.am_L']);
  H.Require(['krSym.am_STR']);
  H.Require(['krSym.am_aG']);
  H.Require(['krSym.am_aL']);
  H.Require(['krSym.am_adr']);
  H.Require(['krSym.am_imm']);
  H.Require(['mxGen.WORDs']);
  H.Require(['mxGen.extProc']);
  H.Require(['mxGen.extStruct']);
  H.Require(['mxGen.extVar']);
  H.Require(['mxGen.get_access']);
  H.Require(['mxGen.put_access']);
  H.Require(['mxGen.set_counts']);
  H.Require(['mxObj.AppEnum']);
  H.Require(['mxObj.AppField']);
  H.Require(['mxObj.AppParm']);
  H.Require(['mxObj.Char?']);
  H.Require(['mxObj.CurBlock']);
  H.Require(['mxObj.DclInScope']);
  H.Require(['mxObj.FuncType']);
  H.Require(['mxObj.MakeArr']);
  H.Require(['mxObj.MakeDynArr']);
  H.Require(['mxObj.MakeEnum']);
  H.Require(['mxObj.MakeFlx']);
  H.Require(['mxObj.MakeFwdPtr']);
  H.Require(['mxObj.MakeHidden']);
  H.Require(['mxObj.MakeProcType']);
  H.Require(['mxObj.MakeRange']);
  H.Require(['mxObj.MakeRec']);
  H.Require(['mxObj.MakeSet']);
  H.Require(['mxObj.NewObj']);
  H.Require(['mxObj.ObjPtr']);
  H.Require(['mxObj.ProcType']);
  H.Require(['mxObj.RO']);
  H.Require(['mxObj.RemType']);
  H.Require(['mxObj.Simple?']);
  H.Require(['mxObj.SimpleTypes']);
  H.Require(['mxObj.TypePtr']);
  H.Require(['mxObj.VisInScope?']);
  H.Require(['mxObj.addrp']);
  H.Require(['mxObj.arr']);
  H.Require(['mxObj.bitsetp']);
  H.Require(['mxObj.boolp']);
  H.Require(['mxObj.charp']);
  H.Require(['mxObj.code_proc']);
  H.Require(['mxObj.complete']);
  H.Require(['mxObj.cons']);
  H.Require(['mxObj.direct']);
  H.Require(['mxObj.duplicate']);
  H.Require(['mxObj.dynarr']);
  H.Require(['mxObj.econs']);
  H.Require(['mxObj.enum']);
  H.Require(['mxObj.farr']);
  H.Require(['mxObj.field']);
  H.Require(['mxObj.forward']);
  H.Require(['mxObj.functype']);
  H.Require(['mxObj.header_ptr']);
  H.Require(['mxObj.hidden']);
  H.Require(['mxObj.intp']);
  H.Require(['mxObj.inv']);
  H.Require(['mxObj.iterModules']);
  H.Require(['mxObj.lookupModule']);
  H.Require(['mxObj.modul']);
  H.Require(['mxObj.param']);
  H.Require(['mxObj.proc']);
  H.Require(['mxObj.proctype']);
  H.Require(['mxObj.ptr']);
  H.Require(['mxObj.rang']);
  H.Require(['mxObj.realp']);
  H.Require(['mxObj.rec']);
  H.Require(['mxObj.seqpar']);
  H.Require(['mxObj.settype']);
  H.Require(['mxObj.stringp']);
  H.Require(['mxObj.typ']);
  H.Require(['mxObj.undoDcl']);
  H.Require(['mxObj.vari']);
  H.Require(['mxObj.varpar']);
  H.Require(['mxObj.wordp']);
  H.Require(['mxScan.DmId']);
  H.Require(['mxScan.Fault']);
  H.Require(['mxScan.fault']);
  H.Require(['mxScan.id_str']);
  H.Require(['mxScan.io_fault']);
  H.Require(['mxScan.noErrors']);
  H.Require(['mxScan.str_id']);
  H.Require(['mxSym.STORAGE.DISPOSE.coolSystem.DISPOSE']);
  H.Require(['mxSym.STORAGE.NEW.coolSystem.NEW']);
  H.Require(['mxSym.STORAGE.RESIZE.coolSystem.RESIZE']);
  Result:=Main([]);
end;
end.
