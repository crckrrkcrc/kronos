unit libwindows6;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { libWindows }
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
    v22: ICell;
    v230: ICell;
    v231: ICell;
    v232: ICell;
    v233: ICell;
    tmp234: Integer;
    tmp235: Integer;
    function p23(const A: array of ICell): ICell; { MOVE }
    var
      v24: ICell;
      v25: ICell;
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v24:=A[0].V.Clone;
      v25:=A[1].V.Clone;
      v26:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p27(const A: array of ICell): ICell; { bblt }
    var
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v28:=A[0].V.Clone;
      v29:=A[1].V.Clone;
      v30:=A[2].V.Clone;
      v31:=A[3].V.Clone;
      v32:=A[4].V.Clone;
      Result:=H.Call('libWindows.CODE.bblt.d5a39fc43b',A);
    end;
    function p33(const A: array of ICell): ICell; { empty }
    var
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v34:=A[0].V.Clone;
      v35:=A[1].V.Clone;
      v36:=A[2].V.Clone;
      v37:=A[3].V.Clone;
    end;
    function p38(const A: array of ICell): ICell; { create }
    var
      v39: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v39:=A[0].V.Clone;
      v40:=A[1].V.Clone;
      v41:=Scalar('INTEGER');
      v42:=Scalar('INTEGER');
      v43:=H.NewValue('libWindows.window');
      v44:=H.NewValue('libCrash.trap');
      v42.V.Put(ArcBinary('DIV',ArcBinary('+',v39,Num(31)),Num(32)));
      v41.V.Put(ArcBinary('*',ArcBinary('*',v42,v40),H.Lookup('libWindows.lsno')));
      if H.Call('libCrash.enter',[v44]).V.Truth then begin
        if ArcBinary('#',v43,Scalar('ADDRESS')).V.Truth then begin
          H.Call('libWindows.STORAGE.DISPOSE.libHeap.DISPOSE',[v43]);
        end;
        H.Call('libCrash.re_raise',[v44]);
      end;
      H.Call('libWindows.STORAGE.NEW.libHeap.NEW',[v43]);
      H.Call('libHeap.ALLOCATE',[v43.V.Deref.V.Field('mem'),v41]);
      H.Call('libCrash.exit',[v44]);
      StoreValue(v43.V.Deref.V.Field('base'),v43.V.Deref.V.Field('mem'));
      StoreValue(v43.V.Deref.V.Field('x'),Num(0));
      StoreValue(v43.V.Deref.V.Field('y'),Num(0));
      StoreValue(v43.V.Deref.V.Field('sx'),v39);
      StoreValue(v43.V.Deref.V.Field('sy'),v40);
      StoreValue(v43.V.Deref.V.Field('wpl'),v42);
      StoreValue(v43.V.Deref.V.Field('wpp'),ArcBinary('*',v42,v40));
      StoreValue(v43.V.Deref.V.Field('open'),Bool(False));
      StoreValue(v43.V.Deref.V.Field('fwd'),v43);
      StoreValue(v43.V.Deref.V.Field('bck'),v43);
      StoreValue(v43.V.Deref.V.Field('mem').V.Deref,Num(0));
      p23([ArcBinary('+',v43.V.Deref.V.Field('mem'),Num(1)),v43.V.Deref.V.Field('mem'),ArcBinary('-',v41,Num(1))]);
      StoreValue(v43.V.Deref.V.Field('patt'),AddRange(Scalar('BITSET'),Num(0),Num(31)));
      StoreValue(v43.V.Deref.V.Field('mode'),Num(0));
      StoreValue(v43.V.Deref.V.Field('color'),Num(0));
      StoreValue(v43.V.Deref.V.Field('job'),Callback(@p33));
      StoreValue(v43.V.Deref.V.Field('info'),Scalar('ADDRESS'));
      StoreValue(v43.V.Deref.V.Field('W'),Num(0));
      StoreValue(v43.V.Deref.V.Field('E'),ArcBinary('-',v39,Num(1)));
      StoreValue(v43.V.Deref.V.Field('S'),Num(0));
      StoreValue(v43.V.Deref.V.Field('N'),ArcBinary('-',v40,Num(1)));
      StoreValue(v43.V.Deref.V.Field('ident'),v21);
      Builtin('INC',[v21]);
      Exit(v43.V.Clone);
    end;
    function p45(const A: array of ICell): ICell; { remove }
    var
      v46: ICell;
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v46:=A[0];
      v47:=Scalar('INTEGER');
      if ArcBinary('=',v46,Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      Builtin('ASSERT',[ArcBinary('#',v46.V.Deref.V.Field('mem'),Scalar('ADDRESS'))]);
      Builtin('ASSERT',[ArcBinary('=',v46.V.Deref.V.Field('wpp'),ArcBinary('*',v46.V.Deref.V.Field('wpl'),v46.V.Deref.V.Field('sy')))]);
      H.Call('libWindows.close',[v46]);
      v47.V.Put(ArcBinary('*',v46.V.Deref.V.Field('wpp'),H.Lookup('libWindows.lsno')));
      H.Call('libHeap.DEALLOCATE',[v46.V.Deref.V.Field('mem'),v47]);
      H.Call('libWindows.STORAGE.DISPOSE.libHeap.DISPOSE',[v46]);
    end;
    function p48(const A:array of ICell):ICell; forward;
    function p49(const A: array of ICell): ICell; { move }
    var
      v50: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      v60: ICell;
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v50:=A[0].V.Clone;
      v51:=A[1].V.Clone;
      v52:=A[2].V.Clone;
      v53:=A[3].V.Clone;
      v54:=A[4].V.Clone;
      v55:=Scalar('INTEGER');
      v56:=Scalar('INTEGER');
      v57:=Scalar('INTEGER');
      v58:=Scalar('INTEGER');
      v59:=Scalar('INTEGER');
      v60:=Scalar('ADDRESS');
      v61:=Scalar('ADDRESS');
      if ArcBinary('<',v51,Num(0)).V.Truth then begin
        Builtin('DEC',[v53,ArcUnary('-',v51)]);
        v51.V.Put(Num(0));
      end;
      if ArcBinary('<',v52,Num(0)).V.Truth then begin
        Builtin('DEC',[v54,ArcUnary('-',v52)]);
        v52.V.Put(Num(0));
      end;
      if ArcBinary('>',ArcBinary('+',v51,v53),v3).V.Truth then begin
        v53.V.Put(ArcBinary('-',v3,v51));
      end;
      if ArcBinary('>',ArcBinary('+',v52,v54),v4).V.Truth then begin
        v54.V.Put(ArcBinary('-',v4,v52));
      end;
      if Bool(ArcBinary('<=',v53,Num(0)).V.Truth or ArcBinary('<=',v54,Num(0)).V.Truth).V.Truth then begin
        Exit;
      end;
      v61.V.Put(ArcBinary('+',v9,ArcBinary('*',ArcBinary('-',ArcBinary('-',v4,v52),Num(1)),v5)));
      v60.V.Put(ArcBinary('+',v50.V.Deref.V.Field('mem'),ArcBinary('*',ArcBinary('-',ArcBinary('+',ArcBinary('-',v50.V.Deref.V.Field('sy'),v52),v50.V.Deref.V.Field('y')),Num(1)),v50.V.Deref.V.Field('wpl'))));
      v55.V.Put(v50.V.Deref.V.Field('wpp'));
      v56.V.Put(ArcBinary('+',v55,v55));
      v57.V.Put(ArcBinary('+',v56,v55));
      v59.V.Put(v54);
      v58.V.Put(ArcBinary('-',v51,v50.V.Deref.V.Field('x')));
      if ArcBinary('=',ArcBinary('+',ArcBinary('+',CastTo(Scalar('BITSET'),v58),CastTo(Scalar('BITSET'),v53)),ArcBinary('*',CastTo(Scalar('BITSET'),v51),AddRange(Scalar('BITSET'),Num(0),Num(4)))),Scalar('BITSET')).V.Truth then begin
        v61.V.Put(ArcBinary('+',v61,ArcBinary('DIV',v51,Num(32))));
        v60.V.Put(ArcBinary('+',v60,ArcBinary('DIV',v58,Num(32))));
        v53.V.Put(ArcBinary('DIV',v53,Num(32)));
        repeat
          ExCheckpoint;
          p23([v61,v60,v53]);
          p23([ArcBinary('+',v61,v6),ArcBinary('+',v60,v55),v53]);
          p23([ArcBinary('+',v61,v7),ArcBinary('+',v60,v56),v53]);
          p23([ArcBinary('+',v61,v8),ArcBinary('+',v60,v57),v53]);
          Builtin('DEC',[v59]);
          Builtin('DEC',[v61,v5]);
          Builtin('DEC',[v60,v50.V.Deref.V.Field('wpl')]);
        until ArcBinary('=',v59,Num(0)).V.Truth;
      end
      else begin
        repeat
          ExCheckpoint;
          p27([v61,v51,v60,v58,v53]);
          p27([ArcBinary('+',v61,v6),v51,ArcBinary('+',v60,v55),v58,v53]);
          p27([ArcBinary('+',v61,v7),v51,ArcBinary('+',v60,v56),v58,v53]);
          p27([ArcBinary('+',v61,v8),v51,ArcBinary('+',v60,v57),v58,v53]);
          Builtin('DEC',[v59]);
          Builtin('DEC',[v61,v5]);
          Builtin('DEC',[v60,v50.V.Deref.V.Field('wpl')]);
        until ArcBinary('=',v59,Num(0)).V.Truth;
      end;
    end;
    function p62(const A: array of ICell): ICell; { zero }
    var
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v63:=A[0].V.Clone;
      v64:=A[1].V.Clone;
      v65:=A[2].V.Clone;
      v66:=A[3].V.Clone;
      v67:=Scalar('INTEGER');
      v68:=Scalar('ADDRESS');
      if ArcBinary('<',v63,Num(0)).V.Truth then begin
        Builtin('DEC',[v65,ArcUnary('-',v63)]);
        v63.V.Put(Num(0));
      end;
      if ArcBinary('<',v64,Num(0)).V.Truth then begin
        Builtin('DEC',[v66,ArcUnary('-',v64)]);
        v64.V.Put(Num(0));
      end;
      if ArcBinary('>',ArcBinary('+',v63,v65),v3).V.Truth then begin
        v65.V.Put(ArcBinary('-',v3,v63));
      end;
      if ArcBinary('>',ArcBinary('+',v64,v66),v4).V.Truth then begin
        v66.V.Put(ArcBinary('-',v4,v64));
      end;
      if Bool(ArcBinary('<=',v65,Num(0)).V.Truth or ArcBinary('<=',v66,Num(0)).V.Truth).V.Truth then begin
        Exit;
      end;
      v68.V.Put(ArcBinary('+',v9,ArcBinary('*',ArcBinary('-',ArcBinary('-',v4,v64),Num(1)),v5)));
      v67.V.Put(v66);
      repeat
        ExCheckpoint;
        p27([v68,v63,v10,Num(0),v65]);
        p27([ArcBinary('+',v68,v6),v63,v10,Num(0),v65]);
        p27([ArcBinary('+',v68,v7),v63,v10,Num(0),v65]);
        if Builtin('ODD',[v64]).V.Truth then begin
          if ArcBinary('=',ArcBinary('MOD',v64,Num(4)),Num(3)).V.Truth then begin
            p27([ArcBinary('+',v68,v8),v63,v12,v63,v65]);
          end
          else begin
            p27([ArcBinary('+',v68,v8),v63,v12,ArcBinary('+',v63,Num(1)),v65]);
          end;
        end
        else begin
          p27([ArcBinary('+',v68,v8),v63,v10,Num(0),v65]);
        end;
        Builtin('DEC',[v67]);
        Builtin('DEC',[v68,v5]);
        Builtin('INC',[v64]);
      until ArcBinary('=',v67,Num(0)).V.Truth;
    end;
    function p69(const A: array of ICell): ICell; { ref_bx }
    var
      v70: ICell;
      v71: ICell;
      v72: ICell;
      v80: ICell;
      function p73(const A: array of ICell): ICell; { ref }
      var
        v74: ICell;
        v75: ICell;
        v76: ICell;
        v77: ICell;
        v78: ICell;
        v79: ICell;
      begin
        Result:=nil;
        CheckCount(A,5);
        v74:=A[0].V.Clone;
        v75:=A[1].V.Clone;
        v76:=A[2].V.Clone;
        v77:=A[3].V.Clone;
        v78:=A[4].V.Clone;
        v79:=Scalar('INTEGER');
        if ArcBinary('=',v74,v70).V.Truth then begin
          p49([v70,v75,v76,v77,v78]);
          Exit;
        end;
        if ArcBinary('>=',v75,ArcBinary('+',v74.V.Deref.V.Field('x'),v74.V.Deref.V.Field('sx'))).V.Truth then begin
          p73([v74.V.Deref.V.Field('fwd'),v75,v76,v77,v78]);
          Exit;
        end;
        if ArcBinary('>=',v76,ArcBinary('+',v74.V.Deref.V.Field('y'),v74.V.Deref.V.Field('sy'))).V.Truth then begin
          p73([v74.V.Deref.V.Field('fwd'),v75,v76,v77,v78]);
          Exit;
        end;
        if ArcBinary('<=',ArcBinary('+',v75,v77),v74.V.Deref.V.Field('x')).V.Truth then begin
          p73([v74.V.Deref.V.Field('fwd'),v75,v76,v77,v78]);
          Exit;
        end;
        if ArcBinary('<=',ArcBinary('+',v76,v78),v74.V.Deref.V.Field('y')).V.Truth then begin
          p73([v74.V.Deref.V.Field('fwd'),v75,v76,v77,v78]);
          Exit;
        end;
        if ArcBinary('>',v74.V.Deref.V.Field('y'),v76).V.Truth then begin
          p73([v74.V.Deref.V.Field('fwd'),v75,v76,v77,ArcBinary('-',v74.V.Deref.V.Field('y'),v76)]);
          Builtin('DEC',[v78,ArcBinary('-',v74.V.Deref.V.Field('y'),v76)]);
          v76.V.Put(v74.V.Deref.V.Field('y'));
        end;
        v79.V.Put(ArcBinary('-',ArcBinary('+',v74.V.Deref.V.Field('y'),v74.V.Deref.V.Field('sy')),v76));
        if ArcBinary('>',v79,v78).V.Truth then begin
          v79.V.Put(v78);
        end;
        if ArcBinary('<',v75,v74.V.Deref.V.Field('x')).V.Truth then begin
          p73([v74.V.Deref.V.Field('fwd'),v75,v76,ArcBinary('-',v74.V.Deref.V.Field('x'),v75),v79]);
        end;
        if ArcBinary('>',ArcBinary('+',v75,v77),ArcBinary('+',v74.V.Deref.V.Field('x'),v74.V.Deref.V.Field('sx'))).V.Truth then begin
          p73([v74.V.Deref.V.Field('fwd'),ArcBinary('+',v74.V.Deref.V.Field('x'),v74.V.Deref.V.Field('sx')),v76,ArcBinary('-',ArcBinary('-',ArcBinary('+',v75,v77),v74.V.Deref.V.Field('x')),v74.V.Deref.V.Field('sx')),v79]);
        end;
        Builtin('INC',[v76,v79]);
        Builtin('DEC',[v78,v79]);
        if ArcBinary('>',v78,Num(0)).V.Truth then begin
          p73([v74.V.Deref.V.Field('fwd'),v75,v76,v77,v78]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v70:=A[0].V.Clone;
      v71:=A[1].V.Clone;
      v72:=A[2].V.Clone;
      v80:=Scalar('BOOLEAN');
      if ArcUnary('NOT',v70.V.Deref.V.Field('open')).V.Truth then begin
        Exit;
      end;
      v80.V.Put(Bool(Bool(Bool(Bool(v16.V.Truth and ArcBinary('>',ArcBinary('+',v14,v1),v70.V.Deref.V.Field('x')).V.Truth).V.Truth and ArcBinary('<',v14,ArcBinary('+',v70.V.Deref.V.Field('x'),v70.V.Deref.V.Field('sx'))).V.Truth).V.Truth and ArcBinary('>=',v15,v70.V.Deref.V.Field('y')).V.Truth).V.Truth and ArcBinary('<',ArcBinary('+',ArcBinary('-',v15,v2),Num(1)),ArcBinary('+',v70.V.Deref.V.Field('y'),v70.V.Deref.V.Field('sy'))).V.Truth));
      if v80.V.Truth then begin
        H.Call('libWindows.del_crs',[]);
      end;
      p73([H.Lookup('libWindows.top'),v70.V.Deref.V.Field('x'),ArcBinary('+',v70.V.Deref.V.Field('y'),v71),v70.V.Deref.V.Field('sx'),v72]);
      if v80.V.Truth then begin
        p48([v14,v15]);
      end;
    end;
    function p81(const A: array of ICell): ICell; { ref_box }
    var
      v82: ICell;
      v83: ICell;
      v84: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v82:=A[0].V.Clone;
      v83:=A[1].V.Clone;
      v84:=A[2].V.Clone;
      H.Call('osKernel.acquire',[v18]);
      if ArcBinary('<',v83,Num(0)).V.Truth then begin
        v84.V.Put(ArcBinary('+',v84,v83));
        v83.V.Put(Num(0));
      end;
      if ArcBinary('>',ArcBinary('+',v83,v84),v82.V.Deref.V.Field('sy')).V.Truth then begin
        v84.V.Put(ArcBinary('-',v82.V.Deref.V.Field('sy'),v83));
      end;
      p69([v82,v83,v84]);
      H.Call('osKernel.release',[v18]);
    end;
    function p85(const A: array of ICell): ICell; { refresh }
    var
      v86: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v86:=A[0].V.Clone;
      H.Call('osKernel.acquire',[v18]);
      p69([v86,Num(0),v86.V.Deref.V.Field('sy')]);
      H.Call('osKernel.release',[v18]);
    end;
    function p87(const A: array of ICell): ICell; { open }
    var
      v88: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v88:=A[0].V.Clone;
      if Bool(ArcBinary('=',v88,Scalar('ADDRESS')).V.Truth or v88.V.Deref.V.Field('open').V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('osKernel.acquire',[v18]);
      if ArcBinary('#',H.Lookup('libWindows.top'),Scalar('ADDRESS')).V.Truth then begin
        StoreValue(v88.V.Deref.V.Field('fwd'),H.Lookup('libWindows.top'));
        StoreValue(v88.V.Deref.V.Field('bck'),H.Lookup('libWindows.top').V.Deref.V.Field('bck'));
        StoreValue(v88.V.Deref.V.Field('fwd').V.Deref.V.Field('bck'),v88);
        StoreValue(v88.V.Deref.V.Field('bck').V.Deref.V.Field('fwd'),v88);
      end;
      H.Lookup('libWindows.top').V.Put(v88);
      StoreValue(v88.V.Deref.V.Field('open'),Bool(True));
      p69([v88,Num(0),v88.V.Deref.V.Field('sy')]);
      H.Call('osKernel.release',[v18]);
    end;
    function p89(const A: array of ICell): ICell; { close }
    var
      v90: ICell;
      v101: ICell;
      function p91(const A: array of ICell): ICell; { ref }
      var
        v92: ICell;
        v93: ICell;
        v94: ICell;
        v95: ICell;
        v96: ICell;
        v97: ICell;
        v98: ICell;
        v99: ICell;
        v100: ICell;
      begin
        Result:=nil;
        CheckCount(A,5);
        v92:=A[0].V.Clone;
        v93:=A[1].V.Clone;
        v94:=A[2].V.Clone;
        v95:=A[3].V.Clone;
        v96:=A[4].V.Clone;
        v97:=Scalar('INTEGER');
        v98:=Scalar('INTEGER');
        v99:=Scalar('INTEGER');
        v100:=H.NewValue('libWindows.window');
        if ArcBinary('=',v92,Scalar('ADDRESS')).V.Truth then begin
          p62([v93,v94,v95,v96]);
          Exit;
        end;
        v100.V.Put(v92.V.Deref.V.Field('fwd'));
        if ArcBinary('=',v100,H.Lookup('libWindows.top')).V.Truth then begin
          v100.V.Put(Scalar('ADDRESS'));
        end;
        if ArcBinary('>=',v93,ArcBinary('+',v92.V.Deref.V.Field('x'),v92.V.Deref.V.Field('sx'))).V.Truth then begin
          p91([v100,v93,v94,v95,v96]);
          Exit;
        end;
        if ArcBinary('>=',v94,ArcBinary('+',v92.V.Deref.V.Field('y'),v92.V.Deref.V.Field('sy'))).V.Truth then begin
          p91([v100,v93,v94,v95,v96]);
          Exit;
        end;
        if ArcBinary('<=',ArcBinary('+',v93,v95),v92.V.Deref.V.Field('x')).V.Truth then begin
          p91([v100,v93,v94,v95,v96]);
          Exit;
        end;
        if ArcBinary('<=',ArcBinary('+',v94,v96),v92.V.Deref.V.Field('y')).V.Truth then begin
          p91([v100,v93,v94,v95,v96]);
          Exit;
        end;
        if ArcBinary('>',v92.V.Deref.V.Field('y'),v94).V.Truth then begin
          p91([v100,v93,v94,v95,ArcBinary('-',v92.V.Deref.V.Field('y'),v94)]);
          Builtin('DEC',[v96,ArcBinary('-',v92.V.Deref.V.Field('y'),v94)]);
          v94.V.Put(v92.V.Deref.V.Field('y'));
        end;
        v99.V.Put(ArcBinary('-',ArcBinary('+',v92.V.Deref.V.Field('y'),v92.V.Deref.V.Field('sy')),v94));
        if ArcBinary('>',v99,v96).V.Truth then begin
          v99.V.Put(v96);
        end;
        if ArcBinary('<',v93,v92.V.Deref.V.Field('x')).V.Truth then begin
          p91([v100,v93,v94,ArcBinary('-',v92.V.Deref.V.Field('x'),v93),v99]);
          v97.V.Put(v92.V.Deref.V.Field('x'));
        end
        else begin
          v97.V.Put(v93);
        end;
        if ArcBinary('>',ArcBinary('+',v93,v95),ArcBinary('+',v92.V.Deref.V.Field('x'),v92.V.Deref.V.Field('sx'))).V.Truth then begin
          p91([v100,ArcBinary('+',v92.V.Deref.V.Field('x'),v92.V.Deref.V.Field('sx')),v94,ArcBinary('-',ArcBinary('-',ArcBinary('+',v93,v95),v92.V.Deref.V.Field('x')),v92.V.Deref.V.Field('sx')),v99]);
          v98.V.Put(ArcBinary('+',v92.V.Deref.V.Field('x'),v92.V.Deref.V.Field('sx')));
        end
        else begin
          v98.V.Put(ArcBinary('+',v93,v95));
        end;
        p49([v92,v97,v94,ArcBinary('-',v98,v97),v99]);
        Builtin('INC',[v94,v99]);
        Builtin('DEC',[v96,v99]);
        if ArcBinary('>',v96,Num(0)).V.Truth then begin
          p91([v100,v93,v94,v95,v96]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v90:=A[0].V.Clone;
      v101:=Scalar('BOOLEAN');
      if Bool(ArcBinary('=',v90,Scalar('ADDRESS')).V.Truth or ArcUnary('NOT',v90.V.Deref.V.Field('open')).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('osKernel.acquire',[v18]);
      v101.V.Put(v16);
      H.Call('libWindows.del_crs',[]);
      if ArcBinary('=',v17,v90).V.Truth then begin
        v17.V.Put(Scalar('ADDRESS'));
      end;
      if ArcBinary('=',H.Lookup('libWindows.top'),v90).V.Truth then begin
        H.Lookup('libWindows.top').V.Put(H.Lookup('libWindows.top').V.Deref.V.Field('fwd'));
      end;
      if ArcBinary('=',H.Lookup('libWindows.top'),v90).V.Truth then begin
        H.Lookup('libWindows.top').V.Put(Scalar('ADDRESS'));
      end
      else begin
        StoreValue(v90.V.Deref.V.Field('fwd').V.Deref.V.Field('bck'),v90.V.Deref.V.Field('bck'));
        StoreValue(v90.V.Deref.V.Field('bck').V.Deref.V.Field('fwd'),v90.V.Deref.V.Field('fwd'));
      end;
      StoreValue(v90.V.Deref.V.Field('fwd'),v90);
      StoreValue(v90.V.Deref.V.Field('bck'),v90);
      p91([H.Lookup('libWindows.top'),v90.V.Deref.V.Field('x'),v90.V.Deref.V.Field('y'),v90.V.Deref.V.Field('sx'),v90.V.Deref.V.Field('sy')]);
      StoreValue(v90.V.Deref.V.Field('open'),Bool(False));
      if v101.V.Truth then begin
        p48([v14,v15]);
      end;
      H.Call('osKernel.release',[v18]);
    end;
    function p102(const A: array of ICell): ICell; { ontop }
    var
      v103: ICell;
      v104: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v103:=A[0].V.Clone;
      v104:=Scalar('BOOLEAN');
      if ArcUnary('NOT',v103.V.Deref.V.Field('open')).V.Truth then begin
        Exit;
      end;
      H.Call('osKernel.acquire',[v18]);
      if ArcBinary('#',H.Lookup('libWindows.top'),v103).V.Truth then begin
        v104.V.Put(v16);
        H.Call('libWindows.del_crs',[]);
        StoreValue(v103.V.Deref.V.Field('fwd').V.Deref.V.Field('bck'),v103.V.Deref.V.Field('bck'));
        StoreValue(v103.V.Deref.V.Field('bck').V.Deref.V.Field('fwd'),v103.V.Deref.V.Field('fwd'));
        StoreValue(v103.V.Deref.V.Field('fwd'),H.Lookup('libWindows.top'));
        StoreValue(v103.V.Deref.V.Field('bck'),H.Lookup('libWindows.top').V.Deref.V.Field('bck'));
        StoreValue(v103.V.Deref.V.Field('fwd').V.Deref.V.Field('bck'),v103);
        StoreValue(v103.V.Deref.V.Field('bck').V.Deref.V.Field('fwd'),v103);
        H.Lookup('libWindows.top').V.Put(v103);
        p69([v103,Num(0),v103.V.Deref.V.Field('sy')]);
        if v104.V.Truth then begin
          p48([v14,v15]);
        end;
      end;
      H.Call('osKernel.release',[v18]);
    end;
    function p105(const A: array of ICell): ICell; { ontop? }
    var
      v106: ICell;
      v107: ICell;
      v108: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v106:=A[0].V.Clone;
      v107:=Scalar('BOOLEAN');
      v108:=H.NewValue('libWindows.window');
      if ArcUnary('NOT',v106.V.Deref.V.Field('open')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      H.Call('osKernel.acquire',[v18]);
      v108.V.Put(H.Lookup('libWindows.top'));
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',v108,v106).V.Truth then begin
          v107.V.Put(Bool(True));
          Break;
        end;
        if Bool(Bool(Bool(ArcBinary('<',v108.V.Deref.V.Field('x'),ArcBinary('+',v106.V.Deref.V.Field('x'),v106.V.Deref.V.Field('sx'))).V.Truth and ArcBinary('>',ArcBinary('+',v108.V.Deref.V.Field('x'),v108.V.Deref.V.Field('sx')),v106.V.Deref.V.Field('x')).V.Truth).V.Truth and ArcBinary('<',v108.V.Deref.V.Field('y'),ArcBinary('+',v106.V.Deref.V.Field('y'),v106.V.Deref.V.Field('sy'))).V.Truth).V.Truth and ArcBinary('>',ArcBinary('+',v108.V.Deref.V.Field('y'),v108.V.Deref.V.Field('sy')),v106.V.Deref.V.Field('y')).V.Truth).V.Truth then begin
          v107.V.Put(Bool(False));
          Break;
        end;
        v108.V.Put(v108.V.Deref.V.Field('fwd'));
      end;
      H.Call('osKernel.release',[v18]);
      Exit(v107.V.Clone);
    end;
    function p109(const A: array of ICell): ICell; { onbottom }
    var
      v110: ICell;
      v121: ICell;
      function p111(const A: array of ICell): ICell; { ref }
      var
        v112: ICell;
        v113: ICell;
        v114: ICell;
        v115: ICell;
        v116: ICell;
        v117: ICell;
        v118: ICell;
        v119: ICell;
        v120: ICell;
      begin
        Result:=nil;
        CheckCount(A,5);
        v112:=A[0].V.Clone;
        v113:=A[1].V.Clone;
        v114:=A[2].V.Clone;
        v115:=A[3].V.Clone;
        v116:=A[4].V.Clone;
        v117:=Scalar('INTEGER');
        v118:=Scalar('INTEGER');
        v119:=Scalar('INTEGER');
        v120:=H.NewValue('libWindows.window');
        if ArcBinary('=',v112,v110).V.Truth then begin
          Exit;
        end;
        v120.V.Put(v112.V.Deref.V.Field('fwd'));
        if ArcBinary('>=',v113,ArcBinary('+',v112.V.Deref.V.Field('x'),v112.V.Deref.V.Field('sx'))).V.Truth then begin
          p111([v120,v113,v114,v115,v116]);
          Exit;
        end;
        if ArcBinary('>=',v114,ArcBinary('+',v112.V.Deref.V.Field('y'),v112.V.Deref.V.Field('sy'))).V.Truth then begin
          p111([v120,v113,v114,v115,v116]);
          Exit;
        end;
        if ArcBinary('<=',ArcBinary('+',v113,v115),v112.V.Deref.V.Field('x')).V.Truth then begin
          p111([v120,v113,v114,v115,v116]);
          Exit;
        end;
        if ArcBinary('<=',ArcBinary('+',v114,v116),v112.V.Deref.V.Field('y')).V.Truth then begin
          p111([v120,v113,v114,v115,v116]);
          Exit;
        end;
        if ArcBinary('>',v112.V.Deref.V.Field('y'),v114).V.Truth then begin
          p111([v120,v113,v114,v115,ArcBinary('-',v112.V.Deref.V.Field('y'),v114)]);
          Builtin('DEC',[v116,ArcBinary('-',v112.V.Deref.V.Field('y'),v114)]);
          v114.V.Put(v112.V.Deref.V.Field('y'));
        end;
        v119.V.Put(ArcBinary('-',ArcBinary('+',v112.V.Deref.V.Field('y'),v112.V.Deref.V.Field('sy')),v114));
        if ArcBinary('>',v119,v116).V.Truth then begin
          v119.V.Put(v116);
        end;
        if ArcBinary('<',v113,v112.V.Deref.V.Field('x')).V.Truth then begin
          p111([v120,v113,v114,ArcBinary('-',v112.V.Deref.V.Field('x'),v113),v119]);
          v117.V.Put(v112.V.Deref.V.Field('x'));
        end
        else begin
          v117.V.Put(v113);
        end;
        if ArcBinary('>',ArcBinary('+',v113,v115),ArcBinary('+',v112.V.Deref.V.Field('x'),v112.V.Deref.V.Field('sx'))).V.Truth then begin
          p111([v120,ArcBinary('+',v112.V.Deref.V.Field('x'),v112.V.Deref.V.Field('sx')),v114,ArcBinary('-',ArcBinary('-',ArcBinary('+',v113,v115),v112.V.Deref.V.Field('x')),v112.V.Deref.V.Field('sx')),v119]);
          v118.V.Put(ArcBinary('+',v112.V.Deref.V.Field('x'),v112.V.Deref.V.Field('sx')));
        end
        else begin
          v118.V.Put(ArcBinary('+',v113,v115));
        end;
        p49([v112,v117,v114,ArcBinary('-',v118,v117),v119]);
        Builtin('INC',[v114,v119]);
        Builtin('DEC',[v116,v119]);
        if ArcBinary('>',v116,Num(0)).V.Truth then begin
          p111([v120,v113,v114,v115,v116]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v110:=A[0].V.Clone;
      v121:=Scalar('BOOLEAN');
      if ArcUnary('NOT',v110.V.Deref.V.Field('open')).V.Truth then begin
        Exit;
      end;
      H.Call('osKernel.acquire',[v18]);
      if ArcBinary('#',H.Lookup('libWindows.top').V.Deref.V.Field('bck'),v110).V.Truth then begin
        v121.V.Put(v16);
        H.Call('libWindows.del_crs',[]);
        if ArcBinary('=',H.Lookup('libWindows.top'),v110).V.Truth then begin
          H.Lookup('libWindows.top').V.Put(H.Lookup('libWindows.top').V.Deref.V.Field('fwd'));
        end;
        Builtin('ASSERT',[ArcBinary('#',H.Lookup('libWindows.top'),v110)]);
        StoreValue(v110.V.Deref.V.Field('fwd').V.Deref.V.Field('bck'),v110.V.Deref.V.Field('bck'));
        StoreValue(v110.V.Deref.V.Field('bck').V.Deref.V.Field('fwd'),v110.V.Deref.V.Field('fwd'));
        StoreValue(v110.V.Deref.V.Field('fwd'),H.Lookup('libWindows.top'));
        StoreValue(v110.V.Deref.V.Field('bck'),H.Lookup('libWindows.top').V.Deref.V.Field('bck'));
        StoreValue(v110.V.Deref.V.Field('fwd').V.Deref.V.Field('bck'),v110);
        StoreValue(v110.V.Deref.V.Field('bck').V.Deref.V.Field('fwd'),v110);
        p111([H.Lookup('libWindows.top'),v110.V.Deref.V.Field('x'),v110.V.Deref.V.Field('y'),v110.V.Deref.V.Field('sx'),v110.V.Deref.V.Field('sy')]);
        if v121.V.Truth then begin
          p48([v14,v15]);
        end;
      end;
      H.Call('osKernel.release',[v18]);
    end;
    function p122(const A: array of ICell): ICell; { BBP }
    var
      v123: ICell;
      v124: ICell;
      v125: ICell;
      v126: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v123:=A[0].V.Clone;
      v124:=A[1].V.Clone;
      v125:=A[2].V.Clone;
      v126:=A[3].V.Clone;
      ArcFieldBits(A[0],A[1],A[2],A[3]);
    end;
    function p127(const A: array of ICell): ICell; { BBU }
    var
      v128: ICell;
      v129: ICell;
      v130: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v128:=A[0].V.Clone;
      v129:=A[1].V.Clone;
      v130:=A[2].V.Clone;
      Result:=ArcFieldBits(A[0],A[1],A[2],nil);
    end;
    function p48(const A: array of ICell): ICell; { drow_crs }
    var
      v131: ICell;
      v132: ICell;
      v133: ICell;
      v134: ICell;
      v135: ICell;
      tmp136: Integer;
      tmp137: Integer;
      tmp138: Integer;
      tmp139: Integer;
      tmp140: Integer;
      tmp141: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v131:=A[0].V.Clone;
      v132:=A[1].V.Clone;
      v133:=Scalar('INTEGER');
      v134:=Scalar('ADDRESS');
      v135:=Scalar('ADDRESS');
      if Bool(ArcBinary('<',v131,Num(0)).V.Truth or ArcBinary('>',v131,ArcBinary('-',v3,v1)).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(ArcBinary('<',v132,ArcBinary('-',Builtin('SIZE',[v19]),Num(1))).V.Truth or ArcBinary('>=',v132,v4).V.Truth).V.Truth then begin
        Exit;
      end;
      if ArcUnary('NOT',v16).V.Truth then begin
        v135.V.Put(ArcBinary('+',ArcBinary('+',v9,v6),ArcBinary('*',v5,ArcBinary('-',ArcBinary('-',v4,v132),Num(1)))));
        v133.V.Put(Num(0));
        tmp136 := Builtin('HIGH',[v19]).V.N;
        tmp137 := Num(1).V.N;
        while InLoop(v133,tmp136,tmp137) do begin
          ExCheckpoint;
          v20.V.Item(v133.V.N).V.Put(p127([v135,v131,v1]));
          p122([v135,v131,v1,ArcBinary('/',v20.V.Item(v133.V.N),v19.V.Item(v133.V.N))]);
          Builtin('INC',[v135,v5]);
          Advance(v133,tmp137);
        end;
      end
      else
      if ArcBinary('>=',v132,v15).V.Truth then begin
        if Bool(ArcBinary('=',v15,v132).V.Truth and ArcBinary('=',v14,v131).V.Truth).V.Truth then begin
          Exit;
        end;
        v134.V.Put(ArcBinary('+',ArcBinary('+',v9,v6),ArcBinary('*',v5,ArcBinary('-',ArcBinary('-',v4,v15),Num(1)))));
        v135.V.Put(ArcBinary('+',ArcBinary('+',v9,v6),ArcBinary('*',v5,ArcBinary('-',ArcBinary('-',v4,v132),Num(1)))));
        v133.V.Put(Num(0));
        tmp138 := Builtin('HIGH',[v19]).V.N;
        tmp139 := Num(1).V.N;
        while InLoop(v133,tmp138,tmp139) do begin
          ExCheckpoint;
          p122([v134,v14,v1,v20.V.Item(v133.V.N)]);
          Builtin('INC',[v134,v5]);
          v20.V.Item(v133.V.N).V.Put(p127([v135,v131,v1]));
          p122([v135,v131,v1,ArcBinary('/',v20.V.Item(v133.V.N),v19.V.Item(v133.V.N))]);
          Builtin('INC',[v135,v5]);
          Advance(v133,tmp139);
        end;
      end
      else begin
        v134.V.Put(ArcBinary('+',ArcBinary('+',v9,v6),ArcBinary('*',ArcBinary('+',ArcBinary('-',ArcBinary('-',v4,v15),Num(1)),Builtin('HIGH',[v19])),v5)));
        v135.V.Put(ArcBinary('+',ArcBinary('+',v9,v6),ArcBinary('*',ArcBinary('+',ArcBinary('-',ArcBinary('-',v4,v132),Num(1)),Builtin('HIGH',[v19])),v5)));
        v133.V.Put(Builtin('HIGH',[v19]));
        tmp140 := Num(0).V.N;
        tmp141 := ArcUnary('-',Num(1)).V.N;
        while InLoop(v133,tmp140,tmp141) do begin
          ExCheckpoint;
          p122([v134,v14,v1,v20.V.Item(v133.V.N)]);
          Builtin('DEC',[v134,v5]);
          v20.V.Item(v133.V.N).V.Put(p127([v135,v131,v1]));
          p122([v135,v131,v1,ArcBinary('/',v20.V.Item(v133.V.N),v19.V.Item(v133.V.N))]);
          Builtin('DEC',[v135,v5]);
          Advance(v133,tmp141);
        end;
      end;
      v16.V.Put(Bool(True));
      v14.V.Put(v131);
      v15.V.Put(v132);
    end;
    function p142(const A: array of ICell): ICell; { del_crs }
    var
      v143: ICell;
      v144: ICell;
      tmp145: Integer;
      tmp146: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v143:=Scalar('INTEGER');
      v144:=Scalar('ADDRESS');
      if v16.V.Truth then begin
        v144.V.Put(ArcBinary('+',ArcBinary('+',v9,v6),ArcBinary('*',ArcBinary('-',ArcBinary('-',v4,v15),Num(1)),v5)));
        v143.V.Put(Num(0));
        tmp145 := Builtin('HIGH',[v19]).V.N;
        tmp146 := Num(1).V.N;
        while InLoop(v143,tmp145,tmp146) do begin
          ExCheckpoint;
          p122([v144,v14,v1,v20.V.Item(v143.V.N)]);
          Builtin('INC',[v144,v5]);
          Advance(v143,tmp146);
        end;
        v16.V.Put(Bool(False));
      end;
    end;
    function p147(const A: array of ICell): ICell; { mouse_xy }
    var
      v148: ICell;
      v149: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v148:=A[0].V.Clone;
      v149:=A[1].V.Clone;
      if H.Lookup('MouseDrv.rel').V.Truth then begin
        Builtin('INC',[H.Lookup('libWindows.mouseX'),v148]);
        Builtin('INC',[H.Lookup('libWindows.mouseY'),v149]);
      end
      else begin
        H.Lookup('libWindows.mouseX').V.Put(v148);
        H.Lookup('libWindows.mouseY').V.Put(v149);
      end;
      if ArcBinary('<',H.Lookup('libWindows.mouseX'),Num(0)).V.Truth then begin
        H.Lookup('libWindows.mouseX').V.Put(Num(0));
      end;
      if ArcBinary('<',H.Lookup('libWindows.mouseY'),ArcBinary('-',Builtin('SIZE',[v19]),Num(1))).V.Truth then begin
        H.Lookup('libWindows.mouseY').V.Put(ArcBinary('-',Builtin('SIZE',[v19]),Num(1)));
      end;
      if ArcBinary('>',H.Lookup('libWindows.mouseX'),ArcBinary('-',v3,v1)).V.Truth then begin
        H.Lookup('libWindows.mouseX').V.Put(ArcBinary('-',v3,v1));
      end;
      if ArcBinary('>=',H.Lookup('libWindows.mouseY'),v4).V.Truth then begin
        H.Lookup('libWindows.mouseY').V.Put(ArcBinary('-',v4,Num(1)));
      end;
    end;
    function p150(const A: array of ICell): ICell; { job }
    var
      v158: ICell;
      v159: ICell;
      v160: ICell;
      v161: ICell;
      function p151(const A: array of ICell): ICell; { search }
      var
        v152: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v152:=H.NewValue('libWindows.window');
        v152.V.Put(H.Lookup('libWindows.top'));
        if ArcBinary('=',v152,Scalar('ADDRESS')).V.Truth then begin
          Exit(v152.V.Clone);
        end;
        repeat
          ExCheckpoint;
          if Bool(Bool(Bool(ArcBinary('<=',v152.V.Deref.V.Field('y'),H.Lookup('libWindows.mouseY')).V.Truth and ArcBinary('>',ArcBinary('+',v152.V.Deref.V.Field('y'),v152.V.Deref.V.Field('sy')),H.Lookup('libWindows.mouseY')).V.Truth).V.Truth and ArcBinary('<=',v152.V.Deref.V.Field('x'),H.Lookup('libWindows.mouseX')).V.Truth).V.Truth and ArcBinary('>',ArcBinary('+',v152.V.Deref.V.Field('x'),v152.V.Deref.V.Field('sx')),H.Lookup('libWindows.mouseX')).V.Truth).V.Truth then begin
            Exit(v152.V.Clone);
          end;
          v152.V.Put(v152.V.Deref.V.Field('fwd'));
        until ArcBinary('=',v152,H.Lookup('libWindows.top')).V.Truth;
        Exit(Scalar('ADDRESS').V.Clone);
      end;
      function p153(const A: array of ICell): ICell; { do_job }
      var
        v154: ICell;
        v155: ICell;
        v156: ICell;
        v157: ICell;
      begin
        Result:=nil;
        CheckCount(A,4);
        v154:=A[0].V.Clone;
        v155:=A[1].V.Clone;
        v156:=A[2].V.Clone;
        v157:=A[3].V.Clone;
        H.Call('osKernel.release',[v18]);
        v154.V.Deref.V.Field('job').V.Invoke([v154,v155,v156,v157]).V.Invoke([]);
        H.Call('osKernel.acquire',[v18]);
        Exit(p151([]).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v158:=Scalar('INTEGER');
      v159:=Scalar('INTEGER');
      v160:=Scalar('INTEGER');
      v161:=Scalar('CHAR');
      H.Call('osKernel.acquire',[v18]);
      v17.V.Put(p151([]));
      p48([H.Lookup('libWindows.mouseX'),H.Lookup('libWindows.mouseY')]);
      while True do begin
        ExCheckpoint;
        H.Call('osKernel.release',[v18]);
        H.Call('MouseDrv.wait',[]);
        H.Call('MouseDrv.first',[v158,v159,v161]);
        H.Call('MouseDrv.drop',[]);
        H.Call('osKernel.acquire',[v18]);
        if Bool(Bool(ArcBinary('#',v158,Num(0)).V.Truth or ArcBinary('#',v159,Num(0)).V.Truth).V.Truth or ArcUnary('NOT',H.Lookup('MouseDrv.rel')).V.Truth).V.Truth then begin
          p147([v158,v159]);
          if ArcBinary('=',v17,Scalar('ADDRESS')).V.Truth then begin
            v17.V.Put(p151([]));
          end
          else
          if ArcBinary('#',p151([]),v17).V.Truth then begin
            v17.V.Put(p153([v17,ArcUnary('-',Num(1000)),ArcUnary('-',Num(1000)),Character(0)]));
          end;
          if ArcBinary('#',v17,Scalar('ADDRESS')).V.Truth then begin
            v160.V.Put(v17.V.Deref.V.Field('ident'));
            v17.V.Put(p153([v17,H.Lookup('libWindows.mouseX'),H.Lookup('libWindows.mouseY'),Character(0)]));
          end;
          while Bool(ArcBinary('#',v17,Scalar('ADDRESS')).V.Truth and ArcBinary('#',v17.V.Deref.V.Field('ident'),v160).V.Truth).V.Truth do begin
            ExCheckpoint;
            v160.V.Put(v17.V.Deref.V.Field('ident'));
            v17.V.Put(p153([v17,H.Lookup('libWindows.mouseX'),H.Lookup('libWindows.mouseY'),Character(0)]));
          end;
        end;
        if Bool(ArcBinary('#',v161,Character(0)).V.Truth and ArcBinary('#',v17,Scalar('ADDRESS')).V.Truth).V.Truth then begin
          v160.V.Put(v17.V.Deref.V.Field('ident'));
          v17.V.Put(p153([v17,H.Lookup('libWindows.mouseX'),H.Lookup('libWindows.mouseY'),v161]));
          while Bool(ArcBinary('#',v17,Scalar('ADDRESS')).V.Truth and ArcBinary('#',v17.V.Deref.V.Field('ident'),v160).V.Truth).V.Truth do begin
            ExCheckpoint;
            v160.V.Put(v17.V.Deref.V.Field('ident'));
            v17.V.Put(p153([v17,H.Lookup('libWindows.mouseX'),H.Lookup('libWindows.mouseY'),Character(0)]));
          end;
        end;
        p48([H.Lookup('libWindows.mouseX'),H.Lookup('libWindows.mouseY')]);
      end;
    end;
    function p162(const A: array of ICell): ICell; { vector }
    var
      v163: ICell;
      v164: ICell;
      v165: ICell;
      v166: ICell;
      v178: ICell;
      tmp179: ICell;
      function p167(const A: array of ICell): ICell; { dln }
      var
        v168: ICell;
        v169: ICell;
        v170: ICell;
        v171: ICell;
        v172: ICell;
        v173: ICell;
      begin
        Result:=nil;
        CheckCount(A,6);
        v168:=A[0].V.Clone;
        v169:=A[1].V.Clone;
        v170:=A[2].V.Clone;
        v171:=A[3].V.Clone;
        v172:=A[4].V.Clone;
        v173:=A[5].V.Clone;
        Result:=H.Call('libWindows.CODE.dln.644a2557fc',A);
      end;
      function p174(const A: array of ICell): ICell; { clp }
      var
        v175: ICell;
        v176: ICell;
        v177: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v175:=A[0].V.Clone;
        v176:=A[1].V.Clone;
        v177:=A[2].V.Clone;
        Result:=H.Call('libWindows.CODE.clp.ee6c2ff8fe',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,4);
      v163:=A[0].V.Clone;
      v164:=A[1].V.Clone;
      v165:=A[2].V.Clone;
      v166:=A[3].V.Clone;
      v178:=ArcRecord(['xa','ya','xb','yb'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
      StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('patt'),AddRange(Scalar('BITSET'),Num(0),Num(31)));
      tmp179:=v178;
      if ArcBinary('<',v165,v163).V.Truth then begin
        ArcField(H,[tmp179],'xa','libWindows.xa').V.Put(v165);
        ArcField(H,[tmp179],'xb','libWindows.xb').V.Put(v163);
        ArcField(H,[tmp179],'ya','libWindows.ya').V.Put(v166);
        ArcField(H,[tmp179],'yb','libWindows.yb').V.Put(v164);
      end
      else begin
        ArcField(H,[tmp179],'xa','libWindows.xa').V.Put(v163);
        ArcField(H,[tmp179],'xb','libWindows.xb').V.Put(v165);
        ArcField(H,[tmp179],'ya','libWindows.ya').V.Put(v164);
        ArcField(H,[tmp179],'yb','libWindows.yb').V.Put(v166);
      end;
      if ArcUnary('NOT',p174([Builtin('ADR',[v178]),ArcBinary('-',v3,Num(1)),ArcBinary('-',v4,Num(1))])).V.Truth then begin
        Exit;
      end;
      v164.V.Put(ArcBinary('-',ArcBinary('-',v4,Num(1)),ArcField(H,[tmp179],'ya','libWindows.ya')));
      v166.V.Put(ArcBinary('-',ArcBinary('-',v4,Num(1)),ArcField(H,[tmp179],'yb','libWindows.yb')));
      StoreValue(ArcField(H,[tmp179],'screen','libWindows.screen').V.Deref.V.Field('base'),ArcBinary('+',v9,v6));
      p167([Num(2),ArcField(H,[tmp179],'screen','libWindows.screen'),ArcField(H,[tmp179],'xa','libWindows.xa'),v164,ArcField(H,[tmp179],'xb','libWindows.xb'),v166]);
    end;
    function p180(const A: array of ICell): ICell; { read_point }
    var
      v181: ICell;
      v182: ICell;
      v183: ICell;
      v184: ICell;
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
    begin
      Result:=nil;
      CheckCount(A,6);
      v181:=A[0].V.Clone;
      v182:=A[1];
      v183:=A[2];
      v184:=A[3];
      v185:=A[4];
      v186:=A[5];
      v187:=Scalar('INTEGER');
      v188:=Scalar('INTEGER');
      v189:=Scalar('INTEGER');
      v190:=Scalar('INTEGER');
      v191:=Scalar('INTEGER');
      v192:=Scalar('INTEGER');
      v193:=Scalar('INTEGER');
      v194:=Scalar('INTEGER');
      v186.V.Put(Character(0));
      if Bool(ArcBinary('=',v181,H.Lookup('libWindows.rp_flow')).V.Truth and Bool(ArcBinary('#',v184,H.Lookup('libWindows.mouseX')).V.Truth or ArcBinary('#',v185,H.Lookup('libWindows.mouseY')).V.Truth).V.Truth).V.Truth then begin
        v184.V.Put(H.Lookup('libWindows.mouseX'));
        v185.V.Put(H.Lookup('libWindows.mouseY'));
        Exit;
      end;
      H.Call('osKernel.acquire',[v18]);
      v189.V.Put(H.Lookup('libWindows.mouseX'));
      v190.V.Put(H.Lookup('libWindows.mouseY'));
      while True do begin
        ExCheckpoint;
        p48([H.Lookup('libWindows.mouseX'),H.Lookup('libWindows.mouseY')]);
        if ArcBinary('=',v181,H.Lookup('libWindows.rp_vect')).V.Truth then begin
          p162([v182,v183,H.Lookup('libWindows.mouseX'),H.Lookup('libWindows.mouseY')]);
        end
        else
        if ArcBinary('=',v181,H.Lookup('libWindows.rp_move')).V.Truth then begin
          v191.V.Put(ArcBinary('-',ArcBinary('+',v182,H.Lookup('libWindows.mouseX')),v189));
          v192.V.Put(ArcBinary('-',ArcBinary('+',v183,H.Lookup('libWindows.mouseY')),v190));
          v193.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('+',v182,v184),H.Lookup('libWindows.mouseX')),v189));
          v194.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('+',v183,v185),H.Lookup('libWindows.mouseY')),v190));
          p162([v191,v192,v191,ArcBinary('-',v194,Num(1))]);
          p162([v191,v194,ArcBinary('-',v193,Num(1)),v194]);
          p162([v193,v194,v193,ArcBinary('+',v192,Num(1))]);
          p162([v193,v192,ArcBinary('+',v191,Num(1)),v192]);
        end
        else
        if ArcBinary('=',v181,H.Lookup('libWindows.rp_size')).V.Truth then begin
          v191.V.Put(v182);
          v192.V.Put(v183);
          v193.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('+',v182,v184),H.Lookup('libWindows.mouseX')),v189));
          v194.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('+',v183,v185),H.Lookup('libWindows.mouseY')),v190));
          if ArcBinary('<',ArcBinary('-',v193,Num(5)),v191).V.Truth then begin
            v193.V.Put(ArcBinary('+',v191,Num(5)));
          end;
          if ArcBinary('<',ArcBinary('-',v194,Num(5)),v192).V.Truth then begin
            v194.V.Put(ArcBinary('+',v192,Num(5)));
          end;
          p162([v191,v192,v191,ArcBinary('-',v194,Num(1))]);
          p162([v191,v194,ArcBinary('-',v193,Num(1)),v194]);
          p162([v193,v194,v193,ArcBinary('+',v192,Num(1))]);
          p162([v193,v192,ArcBinary('+',v191,Num(1)),v192]);
        end;
        H.Call('MouseDrv.wait',[]);
        H.Call('MouseDrv.first',[v187,v188,v186]);
        H.Call('MouseDrv.drop',[]);
        if ArcBinary('=',v181,H.Lookup('libWindows.rp_vect')).V.Truth then begin
          p162([v182,v183,H.Lookup('libWindows.mouseX'),H.Lookup('libWindows.mouseY')]);
        end
        else
        if Bool(ArcBinary('=',v181,H.Lookup('libWindows.rp_move')).V.Truth or ArcBinary('=',v181,H.Lookup('libWindows.rp_size')).V.Truth).V.Truth then begin
          p162([v191,v192,v191,ArcBinary('-',v194,Num(1))]);
          p162([v191,v194,ArcBinary('-',v193,Num(1)),v194]);
          p162([v193,v194,v193,ArcBinary('+',v192,Num(1))]);
          p162([v193,v192,ArcBinary('+',v191,Num(1)),v192]);
        end;
        p147([v187,v188]);
        if Bool(ArcBinary('#',v186,Character(0)).V.Truth or ArcBinary('=',v181,H.Lookup('libWindows.rp_flow')).V.Truth).V.Truth then begin
          if ArcBinary('=',v181,H.Lookup('libWindows.rp_move')).V.Truth then begin
            v182.V.Put(ArcBinary('-',ArcBinary('+',v182,H.Lookup('libWindows.mouseX')),v189));
            v183.V.Put(ArcBinary('-',ArcBinary('+',v183,H.Lookup('libWindows.mouseY')),v190));
          end
          else
          if ArcBinary('=',v181,H.Lookup('libWindows.rp_size')).V.Truth then begin
            v184.V.Put(ArcBinary('-',ArcBinary('+',v184,H.Lookup('libWindows.mouseX')),v189));
            v185.V.Put(ArcBinary('-',ArcBinary('+',v185,H.Lookup('libWindows.mouseY')),v190));
          end
          else begin
            v184.V.Put(H.Lookup('libWindows.mouseX'));
            v185.V.Put(H.Lookup('libWindows.mouseY'));
          end;
          H.Call('osKernel.release',[v18]);
          Exit;
        end;
      end;
    end;
    function p195(const A: array of ICell): ICell; { wait }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('MouseDrv.wait',[]);
    end;
    function p196(const A: array of ICell): ICell; { first }
    var
      v197: ICell;
      v198: ICell;
      v199: ICell;
      v200: ICell;
      v201: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v197:=A[0];
      v198:=A[1];
      v199:=A[2];
      v200:=Scalar('INTEGER');
      v201:=Scalar('INTEGER');
      H.Call('MouseDrv.first',[v200,v201,v199]);
      v197.V.Put(H.Lookup('libWindows.mouseX'));
      v198.V.Put(H.Lookup('libWindows.mouseY'));
      if H.Lookup('MouseDrv.rel').V.Truth then begin
        Builtin('INC',[v197,v200]);
        Builtin('INC',[v198,v201]);
      end
      else begin
        v197.V.Put(v200);
        v198.V.Put(v201);
      end;
      if ArcBinary('<',v197,Num(0)).V.Truth then begin
        v197.V.Put(Num(0));
      end;
      if ArcBinary('<',v198,ArcBinary('-',Builtin('SIZE',[v19]),Num(1))).V.Truth then begin
        v198.V.Put(ArcBinary('-',Builtin('SIZE',[v19]),Num(1)));
      end;
      if ArcBinary('>',v197,ArcBinary('-',v3,v1)).V.Truth then begin
        v197.V.Put(ArcBinary('-',v3,v1));
      end;
      if ArcBinary('>=',v198,v4).V.Truth then begin
        v198.V.Put(ArcBinary('-',v4,Num(1)));
      end;
    end;
    function p202(const A: array of ICell): ICell; { drop }
    var
      v203: ICell;
      v204: ICell;
      v205: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v203:=Scalar('INTEGER');
      v204:=Scalar('INTEGER');
      v205:=Scalar('CHAR');
      H.Call('MouseDrv.first',[v203,v204,v205]);
      p147([v203,v204]);
      H.Call('MouseDrv.drop',[]);
    end;
    function p206(const A: array of ICell): ICell; { color }
    var
      v207: ICell;
      v208: ICell;
      v209: ICell;
      v210: ICell;
      v214: ICell;
      function p211(const A: array of ICell): ICell; { p }
      var
        v212: ICell;
        tmp213: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v212:=A[0].V.Clone;
        tmp213 := ArcBinary('MOD',v212,Num(16)).V.Clone;
        if Matches(tmp213,Num(0),Num(3)) then begin
          Exit(Num(15).V.Clone);
        end else
        if Matches(tmp213,Num(4),Num(7)) then begin
          Exit(Num(13).V.Clone);
        end else
        if Matches(tmp213,Num(8),Num(11)) then begin
          Exit(Num(14).V.Clone);
        end else
        if Matches(tmp213,Num(12),Num(15)) then begin
          Exit(Num(12).V.Clone);
        end else
        raise EMxFault.Create('CASE range');
      end;
    begin
      Result:=nil;
      CheckCount(A,4);
      v207:=A[0].V.Clone;
      v208:=A[1].V.Clone;
      v209:=A[2].V.Clone;
      v210:=A[3].V.Clone;
      v214:=Scalar('ADDRESS');
      v214.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),Num(2031632)),v207));
      StoreValue(v214.V.Deref,ArcBinary('+',ArcBinary('+',p211([v208]),ArcBinary('*',p211([v209]),Num(16))),ArcBinary('*',p211([v210]),Num(256))));
    end;
    function p215(const A: array of ICell): ICell; { get_pal }
    var
      v216: ICell;
      v217: ICell;
      v218: ICell;
      v219: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v216:=A[0].V.Clone;
      v217:=A[1];
      v218:=A[2];
      v219:=A[3];
      v217.V.Put(v22.V.Item(v216.V.N).V.Field('r'));
      v218.V.Put(v22.V.Item(v216.V.N).V.Field('g'));
      v219.V.Put(v22.V.Item(v216.V.N).V.Field('b'));
    end;
    function p220(const A: array of ICell): ICell; { put_pal }
    var
      v221: ICell;
      v222: ICell;
      v223: ICell;
      v224: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v221:=A[0].V.Clone;
      v222:=A[1].V.Clone;
      v223:=A[2].V.Clone;
      v224:=A[3].V.Clone;
      v22.V.Item(v221.V.N).V.Field('r').V.Put(v222);
      v22.V.Item(v221.V.N).V.Field('g').V.Put(v223);
      v22.V.Item(v221.V.N).V.Field('b').V.Put(v224);
      p206([v221,v222,v223,v224]);
    end;
    function p225(const A: array of ICell): ICell; { init }
    var
      v226: ICell;
      v227: ICell;
      v228: ICell;
      v229: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v226:=Scalar('ADDRESS');
      v227:=Scalar('ADDRESS');
      v228:=Scalar('INTEGER');
      v229:=Scalar('INTEGER');
      p220([Num(0),Num(0),Num(0),Num(0)]);
      p220([Num(1),Num(4),Num(4),Num(4)]);
      p220([Num(2),Num(8),Num(8),Num(8)]);
      p220([Num(3),Num(12),Num(12),Num(12)]);
      p220([Num(4),Num(12),Num(0),Num(0)]);
      p220([Num(5),Num(12),Num(4),Num(8)]);
      p220([Num(6),Num(12),Num(0),Num(8)]);
      p220([Num(7),Num(12),Num(0),Num(12)]);
      p220([Num(8),Num(0),Num(12),Num(0)]);
      p220([Num(9),Num(8),Num(12),Num(8)]);
      p220([Num(10),Num(0),Num(12),Num(8)]);
      p220([Num(11),Num(0),Num(12),Num(12)]);
      p220([Num(12),Num(12),Num(12),Num(0)]);
      p220([Num(13),Num(12),Num(8),Num(4)]);
      p220([Num(14),Num(8),Num(8),Num(12)]);
      p220([Num(15),Num(8),Num(4),Num(12)]);
      v226.V.Put(CastTo(Scalar('ADDRESS'),Num(2031616)));
      StoreValue(v226.V.Deref,ArcBinary('*',ArcBinary('*',Num(511),Num(512)),Num(1024)));
      p62([Num(0),Num(0),v3,v4]);
    end;
  begin
    Result:=nil;
    v1:=Num(13);
    v2:=Num(6);
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('ADDRESS');
    v10:=Scalar('ADDRESS');
    v11:=Scalar('ADDRESS');
    v12:=Scalar('ADDRESS');
    v13:=Scalar('INTEGER');
    v14:=Scalar('INTEGER');
    v15:=Scalar('INTEGER');
    v16:=Scalar('BOOLEAN');
    v17:=H.NewValue('libWindows.window');
    v18:=H.NewValue('osKernel.mutex_rec');
    v19:=ArcVector(Num(0),ArcBinary('-',v2,Num(1)),Scalar('BITSET'));
    v20:=ArcVector(Num(0),ArcBinary('-',v2,Num(1)),Scalar('BITSET'));
    v21:=Scalar('INTEGER');
    v22:=ArcVector(Num(0),Num(15),ArcRecord(['r','g','b'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]));
    v230:=ArcVector(Num(0),Num(24),Scalar('INTEGER'));
    v231:=ArcVector(Num(0),Num(24),Scalar('INTEGER'));
    v232:=ArcVector(Num(0),Num(24),Scalar('INTEGER'));
    v233:=Scalar('INTEGER');
    v21.V.Put(Num(0));
    v17.V.Put(Scalar('ADDRESS'));
    H.Call('osKernel.ini_mutex',[v18]);
    H.Lookup('libWindows.lsno').V.Put(Num(4));
    v5.V.Put(Num(16));
    v3.V.Put(Num(480));
    v4.V.Put(Num(360));
    v6.V.Put(Num(8192));
    v7.V.Put(Num(16384));
    v8.V.Put(Num(24576));
    v9.V.Put(Num(2064384));
    H.Call('libWindows.STORAGE.NEW.libHeap.NEW',[H.Lookup('libWindows.screen')]);
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('mem'),v9);
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('base'),v9);
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('x'),Num(0));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('y'),Num(0));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('sx'),Num(480));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('sy'),Num(360));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('wpl'),Num(16));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('wpp'),ArcBinary('*',Num(16),Num(512)));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('open'),Bool(False));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('fwd'),H.Lookup('libWindows.screen'));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('bck'),H.Lookup('libWindows.screen'));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('patt'),AddRange(Scalar('BITSET'),Num(0),Num(31)));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('mode'),Num(0));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('color'),Num(0));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('job'),Callback(@p33));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('info'),Scalar('ADDRESS'));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('W'),Num(0));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('E'),Num(479));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('S'),Num(0));
    StoreValue(H.Lookup('libWindows.screen').V.Deref.V.Field('N'),Num(359));
    H.Lookup('libWindows.mouseX').V.Put(ArcBinary('DIV',v3,Num(2)));
    H.Lookup('libWindows.mouseY').V.Put(ArcBinary('DIV',v4,Num(2)));
    v16.V.Put(Bool(False));
    v19.V.Item(Num(0).V.N).V.Put(AddRange(Scalar('BITSET'),Num(0),Num(9)));
    v19.V.Item(Num(1).V.N).V.Put(AddRange(AddRange(Scalar('BITSET'),Num(0),Num(1)),Num(7),Num(8)));
    v19.V.Item(Num(2).V.N).V.Put(AddRange(AddRange(Scalar('BITSET'),Num(0),Num(1)),Num(8),Num(10)));
    v19.V.Item(Num(3).V.N).V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),Num(1)),Num(3),Num(5)),Num(10),Num(12)));
    v19.V.Item(Num(4).V.N).V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),Num(2)),Num(5),Num(7)),Num(9),Num(10)));
    v19.V.Item(Num(5).V.N).V.Put(AddRange(Scalar('BITSET'),Num(7),Num(8)));
    H.Lookup('libWindows.top').V.Put(Scalar('ADDRESS'));
    v233.V.Put(Num(0));
    tmp234 := Builtin('HIGH',[v230]).V.N;
    tmp235 := Num(1).V.N;
    while InLoop(v233,tmp234,tmp235) do begin
      ExCheckpoint;
      v230.V.Item(v233.V.N).V.Put(Num(0));
      v231.V.Item(v233.V.N).V.Put(ArcUnary('-',Num(1)));
      v232.V.Item(v233.V.N).V.Put(CastTo(Scalar('INTEGER'),AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil),Num(4),nil),Num(6),nil),Num(8),nil),Num(10),nil),Num(12),nil),Num(14),nil),Num(16),nil),Num(18),nil),Num(20),nil),Num(22),nil),Num(24),nil),Num(26),nil),Num(28),nil),Num(30),nil)));
      Advance(v233,tmp235);
    end;
    v10.V.Put(Builtin('ADR',[v230]));
    v11.V.Put(Builtin('ADR',[v231]));
    v12.V.Put(Builtin('ADR',[v232]));
    p225([]);
    if Entry='MOVE' then Exit(p23(Args));
    if Entry='bblt' then Exit(p27(Args));
    if Entry='empty' then Exit(p33(Args));
    if Entry='create' then Exit(p38(Args));
    if Entry='remove' then Exit(p45(Args));
    if Entry='drow_crs' then Exit(p48(Args));
    if Entry='move' then Exit(p49(Args));
    if Entry='zero' then Exit(p62(Args));
    if Entry='ref_bx' then Exit(p69(Args));
    if Entry='ref_box' then Exit(p81(Args));
    if Entry='refresh' then Exit(p85(Args));
    if Entry='open' then Exit(p87(Args));
    if Entry='close' then Exit(p89(Args));
    if Entry='ontop' then Exit(p102(Args));
    if Entry='ontop?' then Exit(p105(Args));
    if Entry='onbottom' then Exit(p109(Args));
    if Entry='BBP' then Exit(p122(Args));
    if Entry='BBU' then Exit(p127(Args));
    if Entry='del_crs' then Exit(p142(Args));
    if Entry='mouse_xy' then Exit(p147(Args));
    if Entry='job' then Exit(p150(Args));
    if Entry='vector' then Exit(p162(Args));
    if Entry='read_point' then Exit(p180(Args));
    if Entry='wait' then Exit(p195(Args));
    if Entry='first' then Exit(p196(Args));
    if Entry='drop' then Exit(p202(Args));
    if Entry='color' then Exit(p206(Args));
    if Entry='get_pal' then Exit(p215(Args));
    if Entry='put_pal' then Exit(p220(Args));
    if Entry='init' then Exit(p225(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['MouseDrv.drop']);
  H.Require(['MouseDrv.first']);
  H.Require(['MouseDrv.rel']);
  H.Require(['MouseDrv.wait']);
  H.Require(['libCrash.enter']);
  H.Require(['libCrash.exit']);
  H.Require(['libCrash.re_raise']);
  H.Require(['libCrash.trap']);
  H.Require(['libHeap.ALLOCATE']);
  H.Require(['libHeap.DEALLOCATE']);
  H.Require(['libWindows.CODE.bblt.d5a39fc43b']);
  H.Require(['libWindows.CODE.clp.ee6c2ff8fe']);
  H.Require(['libWindows.CODE.dln.644a2557fc']);
  H.Require(['libWindows.STORAGE.DISPOSE.libHeap.DISPOSE']);
  H.Require(['libWindows.STORAGE.NEW.libHeap.NEW']);
  H.Require(['libWindows.close']);
  H.Require(['libWindows.del_crs']);
  H.Require(['libWindows.lsno']);
  H.Require(['libWindows.mouseX']);
  H.Require(['libWindows.mouseY']);
  H.Require(['libWindows.rp_flow']);
  H.Require(['libWindows.rp_mode']);
  H.Require(['libWindows.rp_move']);
  H.Require(['libWindows.rp_size']);
  H.Require(['libWindows.rp_vect']);
  H.Require(['libWindows.screen']);
  H.Require(['libWindows.top']);
  H.Require(['libWindows.window']);
  H.Require(['osKernel.acquire']);
  H.Require(['osKernel.ini_mutex']);
  H.Require(['osKernel.mutex_rec']);
  H.Require(['osKernel.release']);
  Result:=Main([]);
end;
end.
