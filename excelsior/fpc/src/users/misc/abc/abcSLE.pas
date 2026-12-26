unit abcSLE;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { abcSLE }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v28: ICell;
    v29: ICell;
    v30: ICell;
    v31: ICell;
    function p4(const A: array of ICell): ICell; { get_ring }
    var
      v5: ICell;
      v6: ICell;
      v7: ICell;
      v8: ICell;
      v9: ICell;
      v10: ICell;
      tmp11: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v5:=A[0].V.Clone;
      v6:=A[1];
      v7:=A[2].V.Clone;
      v8:=A[3];
      v9:=Scalar('INTEGER');
      v10:=Scalar('ADDRESS');
      v9.V.Put(v7);
      Builtin('ASSERT',[ArcBinary('#',H.Lookup('abcSLE.buff'),Scalar('ADDRESS'))]);
      tmp11:=H.Lookup('abcSLE.buff').V.Deref;
      v5.V.Put(ArcBinary('MOD',ArcBinary('-',ArcBinary('+',ArcField(H,[tmp11],'rp','abcSLE.rp'),v3),v5),v3));
      v10.V.Put(ArcField(H,[tmp11],'ring','abcSLE.ring').V.Item(v5.V.N));
      v8.V.Put(ArcField(H,[tmp11],'rlen','abcSLE.rlen').V.Item(v5.V.N));
      if Bool(ArcBinary('=',v10,Scalar('ADDRESS')).V.Truth or ArcBinary('=',v8,Num(0)).V.Truth).V.Truth then begin
        v8.V.Put(Num(0));
        Exit;
      end;
      if ArcBinary('>',v8,ArcBinary('+',Builtin('HIGH',[v6]),Num(1))).V.Truth then begin
        v8.V.Put(ArcBinary('+',Builtin('HIGH',[v6]),Num(1)));
      end;
      while ArcBinary('<',v9,v8).V.Truth do begin
        ExCheckpoint;
        v6.V.Item(v9.V.N).V.Put(v10.V.Deref.V.Item(v9.V.N));
        v9.V.Put(ArcBinary('+',v9,Num(1)));
      end;
    end;
    function p12(const A: array of ICell): ICell; { put_ring }
    var
      v13: ICell;
      v14: ICell;
      v15: ICell;
      v16: ICell;
      v24: ICell;
      v25: ICell;
      tmp26: ICell;
      function p17(const A: array of ICell): ICell; { realloc }
      var
        tmp18: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        Builtin('ASSERT',[ArcBinary('#',H.Lookup('abcSLE.buff'),Scalar('ADDRESS'))]);
        tmp18:=H.Lookup('abcSLE.buff').V.Deref;
        if Bool(ArcBinary('#',v16,Scalar('ADDRESS')).V.Truth and ArcBinary('=',ArcField(H,[tmp18],'rlen','abcSLE.rlen').V.Item(ArcField(H,[tmp18],'rp','abcSLE.rp').V.N),v14).V.Truth).V.Truth then begin
          Exit;
        end;
        if ArcBinary('#',v16,Scalar('ADDRESS')).V.Truth then begin
          H.Call('Heap.DEALLOCATE',[v16,ArcBinary('DIV',ArcBinary('+',ArcField(H,[tmp18],'rlen','abcSLE.rlen').V.Item(ArcField(H,[tmp18],'rp','abcSLE.rp').V.N),Num(3)),Num(4))]);
        end;
        if ArcBinary('=',v14,Num(0)).V.Truth then begin
          v16.V.Put(Scalar('ADDRESS'));
        end
        else begin
          H.Call('Heap.ALLOCATE',[v16,ArcBinary('DIV',ArcBinary('+',v14,Num(3)),Num(4))]);
        end;
        if ArcBinary('=',v16,Scalar('ADDRESS')).V.Truth then begin
          v14.V.Put(Num(0));
        end;
        ArcField(H,[tmp18],'ring','abcSLE.ring').V.Item(ArcField(H,[tmp18],'rp','abcSLE.rp').V.N).V.Put(v16);
        ArcField(H,[tmp18],'rlen','abcSLE.rlen').V.Item(ArcField(H,[tmp18],'rp','abcSLE.rp').V.N).V.Put(v14);
      end;
      function p19(const A: array of ICell): ICell; { str_equ }
      var
        v20: ICell;
        v21: ICell;
        v22: ICell;
        v23: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v20:=A[0].V.Clone;
        v21:=A[1].V.Clone;
        v22:=A[2].V.Clone;
        v23:=Scalar('INTEGER');
        v23.V.Put(Num(0));
        if ArcBinary('>',v22,Num(0)).V.Truth then begin
          repeat
            ExCheckpoint;
            if ArcBinary('#',v20.V.Item(v23.V.N),v21.V.Item(v23.V.N)).V.Truth then begin
              Exit(Bool(False).V.Clone);
            end;
            v23.V.Put(ArcBinary('+',v23,Num(1)));
          until ArcBinary('=',v23,v22).V.Truth;
        end;
        Exit(Bool(True).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v13:=A[0].V.Clone;
      v14:=A[1].V.Clone;
      v15:=A[2].V.Clone;
      v16:=Scalar('ADDRESS');
      v24:=Scalar('INTEGER');
      v25:=Scalar('INTEGER');
      v24.V.Put(Num(0));
      Builtin('ASSERT',[ArcBinary('#',H.Lookup('abcSLE.buff'),Scalar('ADDRESS'))]);
      tmp26:=H.Lookup('abcSLE.buff').V.Deref;
      if Bool(ArcBinary('=',v14,Num(0)).V.Truth and ArcBinary('#',v15,Num(0)).V.Truth).V.Truth then begin
        Exit;
      end;
      v25.V.Put(ArcBinary('MOD',ArcBinary('-',ArcBinary('+',ArcField(H,[tmp26],'rp','abcSLE.rp'),v3),Num(1)),v3));
      if Bool(Bool(ArcBinary('#',ArcField(H,[tmp26],'ring','abcSLE.ring').V.Item(v25.V.N),Scalar('ADDRESS')).V.Truth and ArcBinary('=',ArcField(H,[tmp26],'rlen','abcSLE.rlen').V.Item(v25.V.N),v14).V.Truth).V.Truth and p19([ArcField(H,[tmp26],'ring','abcSLE.ring').V.Item(v25.V.N).V.Deref,v13,v14]).V.Truth).V.Truth then begin
        Exit;
      end;
      v16.V.Put(ArcField(H,[tmp26],'ring','abcSLE.ring').V.Item(ArcField(H,[tmp26],'rp','abcSLE.rp').V.N));
      p17([]);
      if ArcBinary('=',v16,Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      repeat
        ExCheckpoint;
        StoreValue(v16.V.Deref.V.Item(v24.V.N),v13.V.Item(v24.V.N));
        v24.V.Put(ArcBinary('+',v24,Num(1)));
      until ArcBinary('=',v24,v14).V.Truth;
      ArcField(H,[tmp26],'rp','abcSLE.rp').V.Put(ArcBinary('MOD',ArcBinary('+',ArcField(H,[tmp26],'rp','abcSLE.rp'),v15),v3));
    end;
    function p27(const A: array of ICell): ICell; { ref_pos }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.SetCrs',[H.Lookup('abcSLE.line'),H.Lookup('abcSLE.cp')]);
    end;
    function p32(const A: array of ICell): ICell; { save }
    begin
      Result:=nil;
      CheckCount(A,0);
      v28.V.Put(H.Lookup('abcSLE.line'));
      v29.V.Put(H.Lookup('abcSLE.cp'));
      v30.V.Put(H.Lookup('abcSLE.buff'));
      v31.V.Put(H.Lookup('abcSLE.read'));
    end;
    function p33(const A: array of ICell): ICell; { restore }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('abcSLE.line').V.Put(v28);
      H.Lookup('abcSLE.cp').V.Put(v29);
      H.Call('abcSLE.Set',[v30]);
      H.Lookup('abcSLE.read').V.Put(v31);
    end;
    function p34(const A: array of ICell): ICell; { SLE }
    var
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v50: ICell;
      v51: ICell;
      v58: ICell;
      function p52(const A: array of ICell): ICell; { bell }
      begin
        Result:=nil;
        CheckCount(A,0);
        if H.Lookup('abcSLE.bel').V.Truth then begin
          H.Call('Terminal.Write',[Character(7)]);
        end;
      end;
      function p53(const A: array of ICell): ICell; { pos }
      var
        v54: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v54:=A[0].V.Clone;
        H.Call('Terminal.SetCrs',[H.Lookup('abcSLE.line'),v54]);
      end;
      function p55(const A: array of ICell): ICell; { sync }
      begin
        Result:=nil;
        CheckCount(A,0);
        p53([H.Lookup('abcSLE.cp')]);
      end;
      function p56(const A: array of ICell): ICell; { dc }
      begin
        Result:=nil;
        CheckCount(A,0);
        if H.Call('Terminal.DC',[]).V.Truth then begin
        end;
      end;
      function p57(const A: array of ICell): ICell; { ic }
      begin
        Result:=nil;
        CheckCount(A,0);
        if H.Call('Terminal.IC',[]).V.Truth then begin
        end;
      end;
      function p59(const A: array of ICell): ICell; { spaces }
      var
        v60: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v60:=A[0].V.Clone;
        v48.V.Put(v58);
        v48.V.Item(v60.V.N).V.Put(Character(0));
        H.Call('Terminal.WriteString',[v48]);
      end;
      function p61(const A: array of ICell): ICell; { refresh }
      var
        v62: ICell;
        v63: ICell;
        v64: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v62:=Scalar('INTEGER');
        v63:=Scalar('INTEGER');
        v64:=Scalar('INTEGER');
        p53([v38]);
        v64.V.Put(ArcBinary('-',ArcBinary('+',v47,v49),Num(1)));
        if ArcBinary('>=',v64,v44).V.Truth then begin
          v64.V.Put(ArcBinary('-',v44,Num(1)));
        end;
        v63.V.Put(Num(0));
        v62.V.Put(v47);
        if ArcBinary('<=',v62,v64).V.Truth then begin
          repeat
            ExCheckpoint;
            v48.V.Item(v63.V.N).V.Put(v36.V.Item(v62.V.N));
            v63.V.Put(ArcBinary('+',v63,Num(1)));
            v62.V.Put(ArcBinary('+',v62,Num(1)));
          until ArcBinary('>',v62,v64).V.Truth;
        end;
        v48.V.Item(v63.V.N).V.Put(Character(0));
        H.Call('Terminal.WriteString',[v48]);
        if ArcBinary('<',v63,v49).V.Truth then begin
          p59([ArcBinary('-',v49,v63)]);
        end;
        p55([]);
      end;
      function p65(const A: array of ICell): ICell; { shiftleft }
      begin
        Result:=nil;
        CheckCount(A,0);
        if Bool(ArcBinary('<',v43,v44).V.Truth and ArcBinary('<',H.Lookup('abcSLE.cp'),ArcBinary('-',v39,Num(4))).V.Truth).V.Truth then begin
          Exit;
        end;
        if Bool(ArcBinary('=',v43,v44).V.Truth and ArcBinary('<=',H.Lookup('abcSLE.cp'),v39).V.Truth).V.Truth then begin
          Exit;
        end;
        if ArcBinary('<',ArcBinary('-',v45,v47),v49).V.Truth then begin
          Exit;
        end;
        p53([v38]);
        v47.V.Put(ArcBinary('+',v47,Num(1)));
        if v46.V.Truth then begin
          p61([]);
          H.Lookup('abcSLE.cp').V.Put(ArcBinary('-',H.Lookup('abcSLE.cp'),Num(1)));
          p55([]);
          Exit;
        end;
        p56([]);
        p53([v39]);
        p57([]);
        if ArcBinary('>=',ArcBinary('-',v44,v47),v49).V.Truth then begin
          p53([v39]);
          H.Call('Terminal.Write',[v36.V.Item(ArcBinary('-',ArcBinary('+',v47,v49),Num(1)).V.N)]);
        end;
        H.Lookup('abcSLE.cp').V.Put(ArcBinary('-',H.Lookup('abcSLE.cp'),Num(1)));
        p55([]);
      end;
      function p66(const A: array of ICell): ICell; { shiftright }
      begin
        Result:=nil;
        CheckCount(A,0);
        v47.V.Put(ArcBinary('-',v47,Num(1)));
        p53([v39]);
        if v46.V.Truth then begin
          p61([]);
          H.Lookup('abcSLE.cp').V.Put(ArcBinary('+',H.Lookup('abcSLE.cp'),Num(1)));
          p55([]);
          Exit;
        end;
        p56([]);
        p53([v38]);
        p57([]);
        H.Call('Terminal.Write',[v36.V.Item(v47.V.N)]);
        H.Lookup('abcSLE.cp').V.Put(ArcBinary('+',H.Lookup('abcSLE.cp'),Num(1)));
        p55([]);
      end;
      function p67(const A: array of ICell): ICell; { moveleft }
      var
        v68: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v68:=Scalar('INTEGER');
        if ArcBinary('=',v43,Num(0)).V.Truth then begin
          p52([]);
          Exit;
        end;
        Builtin('DEC',[v43]);
        Builtin('DEC',[H.Lookup('abcSLE.cp')]);
        if Bool(ArcBinary('<',H.Lookup('abcSLE.cp'),v38).V.Truth or Bool(ArcBinary('#',v47,Num(0)).V.Truth and ArcBinary('<',H.Lookup('abcSLE.cp'),ArcBinary('+',v38,Num(4))).V.Truth).V.Truth).V.Truth then begin
          p66([]);
        end
        else begin
          p55([]);
        end;
      end;
      function p69(const A: array of ICell): ICell; { moveright }
      var
        v70: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v70:=Scalar('INTEGER');
        if ArcBinary('>=',v43,v45).V.Truth then begin
          p52([]);
          Exit;
        end;
        if ArcBinary('=',v43,v44).V.Truth then begin
          v36.V.Item(v44.V.N).V.Put(TextValue(#32));
          Builtin('INC',[v44]);
          H.Call('Terminal.Write',[TextValue(#32)]);
        end
        else begin
          H.Call('Terminal.Right',[]);
        end;
        Builtin('INC',[H.Lookup('abcSLE.cp')]);
        Builtin('INC',[v43]);
        p65([]);
      end;
      function p71(const A: array of ICell): ICell; { tab }
      var
        v72: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v72:=A[0].V.Clone;
        if v72.V.Truth then begin
          p67([]);
        end
        else begin
          p69([]);
        end;
        while Bool(ArcBinary('#',ArcBinary('MOD',v43,Num(8)),Num(0)).V.Truth and ArcBinary('<',v43,v45).V.Truth).V.Truth do begin
          ExCheckpoint;
          if v72.V.Truth then begin
            p67([]);
          end
          else begin
            p69([]);
          end;
        end;
      end;
      function p73(const A: array of ICell): ICell; { insert }
      var
        v74: ICell;
        v75: ICell;
        v76: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v74:=A[0].V.Clone;
        v75:=Scalar('INTEGER');
        v76:=Scalar('INTEGER');
        if Bool(ArcBinary('=',v44,v45).V.Truth and ArcBinary('=',v36.V.Item(ArcBinary('-',v44,Num(1)).V.N),TextValue(#32)).V.Truth).V.Truth then begin
          Builtin('DEC',[v44]);
        end;
        if ArcBinary('>=',v44,v45).V.Truth then begin
          p52([]);
          Exit(Bool(False).V.Clone);
        end;
        if ArcBinary('=',v43,v44).V.Truth then begin
          v36.V.Item(v44.V.N).V.Put(v74);
          Builtin('INC',[v44]);
        end
        else begin
          v76.V.Put(v44);
          while ArcBinary('>=',v76,v43).V.Truth do begin
            ExCheckpoint;
            v36.V.Item(ArcBinary('+',v76,Num(1)).V.N).V.Put(v36.V.Item(v76.V.N));
            Builtin('DEC',[v76]);
          end;
          Builtin('INC',[v44]);
          v36.V.Item(v43.V.N).V.Put(v74);
          if v46.V.Truth then begin
            p55([]);
            p61([]);
            Exit(Bool(True).V.Clone);
          end;
          p53([v39]);
          p56([]);
          p55([]);
          p57([]);
        end;
        H.Call('Terminal.Write',[v74]);
        p55([]);
        Exit(Bool(True).V.Clone);
      end;
      function p77(const A: array of ICell): ICell; { dellete }
      var
        v78: ICell;
        v79: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v78:=Scalar('INTEGER');
        v79:=Scalar('INTEGER');
        if ArcBinary('=',v43,v44).V.Truth then begin
          Exit;
        end;
        if ArcBinary('=',v43,ArcBinary('-',v44,Num(1))).V.Truth then begin
          H.Call('Terminal.Write',[TextValue(#32)]);
          p55([]);
          Builtin('DEC',[v44]);
          Exit;
        end;
        v79.V.Put(ArcBinary('+',v43,Num(1)));
        while ArcBinary('<',v79,v44).V.Truth do begin
          ExCheckpoint;
          v36.V.Item(ArcBinary('-',v79,Num(1)).V.N).V.Put(v36.V.Item(v79.V.N));
          Builtin('INC',[v79]);
        end;
        Builtin('DEC',[v44]);
        if v46.V.Truth then begin
          p61([]);
          p55([]);
        end;
        p56([]);
        p53([v39]);
        p57([]);
        if ArcBinary('>=',ArcBinary('-',v44,v47),v49).V.Truth then begin
          H.Call('Terminal.Write',[v36.V.Item(ArcBinary('-',ArcBinary('+',v47,v49),Num(1)).V.N)]);
        end;
        p55([]);
      end;
      function p80(const A: array of ICell): ICell; { putch }
      var
        v81: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v81:=A[0].V.Clone;
        if ArcBinary('>=',v43,v45).V.Truth then begin
          Exit;
        end;
        if Bool(H.Lookup('abcSLE.ins').V.Truth and ArcBinary('<',v43,v44).V.Truth).V.Truth then begin
          if p73([v81]).V.Truth then begin
            p69([]);
          end;
          Exit;
        end;
        H.Call('Terminal.Write',[v81]);
        Builtin('INC',[H.Lookup('abcSLE.cp')]);
        if ArcBinary('=',v43,v44).V.Truth then begin
          v36.V.Item(v44.V.N).V.Put(v81);
          Builtin('INC',[v44]);
          v43.V.Put(v44);
        end
        else begin
          v36.V.Item(v43.V.N).V.Put(v81);
          Builtin('INC',[v43]);
        end;
        p65([]);
      end;
      function p82(const A: array of ICell): ICell; { delch }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('=',v43,Num(0)).V.Truth then begin
          p52([]);
          Exit;
        end;
        p67([]);
        if Bool(ArcUnary('NOT',H.Lookup('abcSLE.ins')).V.Truth and ArcBinary('<',v43,ArcBinary('-',v44,Num(1))).V.Truth).V.Truth then begin
          p80([TextValue(#32)]);
          p67([]);
        end
        else begin
          p77([]);
        end;
      end;
      function p83(const A: array of ICell): ICell; { jumpBOL }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('#',v47,Num(0)).V.Truth then begin
          v47.V.Put(Num(0));
          H.Lookup('abcSLE.cp').V.Put(v38);
          v43.V.Put(Num(0));
          p61([]);
        end
        else begin
          H.Lookup('abcSLE.cp').V.Put(v38);
          v43.V.Put(Num(0));
        end;
        p55([]);
      end;
      function p84(const A: array of ICell): ICell; { jumpEOL }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('>',ArcBinary('-',v44,v47),v49).V.Truth then begin
          v47.V.Put(ArcBinary('+',ArcBinary('-',v44,v49),Num(1)));
          v43.V.Put(v44);
          H.Lookup('abcSLE.cp').V.Put(ArcBinary('+',v38,ArcBinary('-',v43,v47)));
          p61([]);
        end
        else begin
          v43.V.Put(v44);
          H.Lookup('abcSLE.cp').V.Put(ArcBinary('+',v38,ArcBinary('-',v43,v47)));
        end;
        p55([]);
      end;
      function p85(const A: array of ICell): ICell; { get_old }
      begin
        Result:=nil;
        CheckCount(A,0);
        p4([v51,v36,Num(0),v44]);
        if ArcBinary('>',v44,v49).V.Truth then begin
          v47.V.Put(ArcBinary('+',ArcBinary('-',v44,v49),Num(1)));
        end
        else begin
          v47.V.Put(Num(0));
        end;
        v43.V.Put(v44);
        H.Lookup('abcSLE.cp').V.Put(ArcBinary('+',v38,ArcBinary('-',v43,v47)));
        p61([]);
      end;
      function p86(const A: array of ICell): ICell; { up }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('=',v51,Num(0)).V.Truth then begin
          p12([v36,v44,Num(0)]);
        end;
        if ArcBinary('=',v51,ArcBinary('-',v3,Num(1))).V.Truth then begin
          p52([]);
        end
        else begin
          Builtin('INC',[v51]);
          p85([]);
        end;
      end;
      function p87(const A: array of ICell): ICell; { dup_tail }
      var
        v88: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v88:=Scalar('INTEGER');
        if ArcBinary('>=',v51,ArcBinary('-',v3,Num(1))).V.Truth then begin
          p52([]);
          Exit;
        end;
        p4([ArcBinary('+',v51,Num(1)),v36,v43,v88]);
        if ArcBinary('<=',v88,v43).V.Truth then begin
          Exit;
        end;
        v44.V.Put(v88);
        p61([]);
      end;
      function p89(const A: array of ICell): ICell; { dw }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('=',v51,Num(0)).V.Truth then begin
          p52([]);
        end
        else begin
          Builtin('DEC',[v51]);
          p85([]);
        end;
      end;
      function p90(const A: array of ICell): ICell; { Action }
      var
        v91: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v91:=A[0].V.Clone;
        if ArcBinary('>=',ArcBinary('MOD',Builtin('ORD',[v91]),Num(128)),Num(32)).V.Truth then begin
          p80([v91]);
          Exit;
        end;
        if ArcBinary('IN',ArcBinary('MOD',Builtin('ORD',[v91]),Num(32)),v50.V.Item(ArcBinary('DIV',Builtin('ORD',[v91]),Num(32)).V.N)).V.Truth then begin
          v42.V.Put(Bool(True));
          Exit;
        end;
        if ArcBinary('=',v91,H.Lookup('Keyboard.eraln')).V.Truth then begin
          v44.V.Put(v43);
          p61([]);
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.ltab')).V.Truth then begin
          p71([Bool(True)]);
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.rtab')).V.Truth then begin
          p71([Bool(False)]);
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.del')).V.Truth then begin
          p82([]);
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.up')).V.Truth then begin
          p86([]);
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.dw')).V.Truth then begin
          p89([]);
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.dupln')).V.Truth then begin
          p87([]);
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.left')).V.Truth then begin
          p67([]);
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.right')).V.Truth then begin
          p69([]);
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.uppg')).V.Truth then begin
          p83([]);
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.dwpg')).V.Truth then begin
          p84([]);
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.insc')).V.Truth then begin
          if p73([TextValue(#32)]).V.Truth then begin
          end;
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.delc')).V.Truth then begin
          p77([]);
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.ins_rep')).V.Truth then begin
          H.Lookup('abcSLE.ins').V.Put(ArcUnary('NOT',H.Lookup('abcSLE.ins')));
        end
        else
        if ArcBinary('=',v91,Character(7)).V.Truth then begin
          H.Lookup('abcSLE.bel').V.Put(ArcUnary('NOT',H.Lookup('abcSLE.bel')));
        end
        else
        if ArcBinary('=',v91,H.Lookup('Keyboard.break')).V.Truth then begin
          v43.V.Put(Num(0));
          H.Lookup('abcSLE.cp').V.Put(v38);
          v44.V.Put(Num(0));
          p61([]);
        end
        else
        if ArcBinary('=',v91,Character(10)).V.Truth then begin
          v44.V.Put(v43);
          p61([]);
          v42.V.Put(Bool(True));
        end
        else begin
        end;
      end;
      function p92(const A: array of ICell): ICell; { show_prompt }
      var
        v93: ICell;
        v94: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v93:=Scalar('INTEGER');
        v94:=Scalar('INTEGER');
        v93.V.Put(Num(0));
        v94.V.Put(ArcBinary('DIV',ArcBinary('+',ArcBinary('-',v39,v38),Num(1)),Num(2)));
        while Bool(Bool(Bool(ArcBinary('<',v93,v94).V.Truth and ArcBinary('<',v93,Builtin('HIGH',[v48])).V.Truth).V.Truth and ArcBinary('<=',v93,Builtin('HIGH',[v35])).V.Truth).V.Truth and ArcBinary('#',v35.V.Item(v93.V.N),Character(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v48.V.Item(v93.V.N).V.Put(v35.V.Item(v93.V.N));
          Builtin('INC',[v93]);
        end;
        v48.V.Item(v93.V.N).V.Put(Character(0));
        p53([v38]);
        H.Call('Terminal.WriteString',[v48]);
        v38.V.Put(ArcBinary('+',v38,v93));
      end;
      function p95(const A: array of ICell): ICell; { stop_char }
      var
        v96: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v96:=A[0].V.Clone;
        Builtin('INCL',[v50.V.Item(ArcBinary('DIV',Builtin('ORD',[v96]),Num(32)).V.N),ArcBinary('MOD',Builtin('ORD',[v96]),Num(32))]);
      end;
      function p97(const A: array of ICell): ICell; { init }
      var
        v98: ICell;
        tmp99: Integer;
        tmp100: Integer;
        tmp101: Integer;
        tmp102: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v98:=Scalar('INTEGER');
        H.Lookup('abcSLE.line').V.Put(v37);
        v45.V.Put(Builtin('HIGH',[v36]));
        if ArcBinary('>=',v45,Num(1024)).V.Truth then begin
          v45.V.Put(Num(1023));
        end;
        v42.V.Put(Bool(False));
        v44.V.Put(Num(0));
        v43.V.Put(Num(0));
        v47.V.Put(Num(0));
        if v40.V.Truth then begin
          while Bool(ArcBinary('<',v44,v45).V.Truth and ArcBinary('#',v36.V.Item(v44.V.N),Character(0)).V.Truth).V.Truth do begin
            ExCheckpoint;
            Builtin('INC',[v44]);
          end;
        end;
        p92([]);
        v49.V.Put(ArcBinary('+',ArcBinary('-',v39,v38),Num(1)));
        H.Lookup('abcSLE.cp').V.Put(v38);
        p55([]);
        v46.V.Put(Bool(H.Call('Terminal.DC',[]).V.Truth or H.Call('Terminal.IC',[]).V.Truth));
        p59([ArcBinary('+',ArcBinary('-',v39,v38),Num(1))]);
        p55([]);
        v51.V.Put(Num(0));
        v98.V.Put(Num(0));
        tmp99 := Builtin('HIGH',[v50]).V.N;
        tmp100 := Num(1).V.N;
        while InLoop(v98,tmp99,tmp100) do begin
          ExCheckpoint;
          v50.V.Item(v98.V.N).V.Put(Scalar('BITSET'));
          Advance(v98,tmp100);
        end;
        p95([Character(13)]);
        p95([H.Lookup('Keyboard.newln')]);
        v98.V.Put(Num(0));
        tmp101 := Builtin('HIGH',[v41]).V.N;
        tmp102 := Num(1).V.N;
        while InLoop(v98,tmp101,tmp102) do begin
          ExCheckpoint;
          p95([v41.V.Item(v98.V.N)]);
          Advance(v98,tmp102);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,7);
      v35:=A[0].V.Clone;
      v36:=A[1];
      v37:=A[2].V.Clone;
      v38:=A[3].V.Clone;
      v39:=A[4].V.Clone;
      v40:=A[5].V.Clone;
      v41:=A[6];
      v42:=Scalar('BOOLEAN');
      v43:=Scalar('INTEGER');
      v44:=Scalar('INTEGER');
      v45:=Scalar('INTEGER');
      v46:=Scalar('BOOLEAN');
      v47:=Scalar('INTEGER');
      v48:=ArcVector(Num(0),Num(127),Scalar('CHAR'));
      v49:=Scalar('INTEGER');
      v50:=ArcVector(Num(0),Num(7),Scalar('BITSET'));
      v51:=Scalar('INTEGER');
      v58:=TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32);
      p97([]);
      if v40.V.Truth then begin
        p84([]);
        p61([]);
      end;
      repeat
        ExCheckpoint;
        Builtin('ASSERT',[ArcBinary('<=',v43,v44)]);
        H.Lookup('abcSLE.last_char').V.Put(H.Call('abcSLE.read',[]));
        p90([H.Lookup('abcSLE.last_char')]);
      until v42.V.Truth;
      v36.V.Item(v44.V.N).V.Put(Character(0));
      p12([v36,v44,Num(1)]);
    end;
    function p103(const A: array of ICell): ICell; { New }
    var
      v104: ICell;
      v105: ICell;
      tmp106: ICell;
      tmp107: Integer;
      tmp108: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v104:=Scalar('ADDRESS');
      v105:=Scalar('INTEGER');
      H.Call('Heap.ALLOCATE',[v104,Builtin('SIZE',[ArcRecord(['tag','ring','rlen','rp'],[Scalar('INTEGER'),ArcVector(Num(0),v2,Scalar('ADDRESS')),ArcVector(Num(0),v2,Scalar('INTEGER')),Scalar('INTEGER')])])]);
      Builtin('ASSERT',[ArcBinary('#',v104,Scalar('ADDRESS'))]);
      tmp106:=v104.V.Deref;
      v105.V.Put(Num(0));
      tmp107 := v2.V.N;
      tmp108 := Num(1).V.N;
      while InLoop(v105,tmp107,tmp108) do begin
        ExCheckpoint;
        ArcField(H,[tmp106],'ring','abcSLE.ring').V.Item(v105.V.N).V.Put(Scalar('ADDRESS'));
        ArcField(H,[tmp106],'rlen','abcSLE.rlen').V.Item(v105.V.N).V.Put(Num(0));
        Advance(v105,tmp108);
      end;
      ArcField(H,[tmp106],'rp','abcSLE.rp').V.Put(Num(0));
      ArcField(H,[tmp106],'tag','abcSLE.tag').V.Put(v1);
      Exit(v104.V.Clone);
    end;
    function p109(const A: array of ICell): ICell; { Set }
    var
      v110: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v110:=A[0].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',v110.V.Deref.V.Field('tag'),v1)]);
      H.Lookup('abcSLE.buff').V.Put(v110);
    end;
    function p111(const A: array of ICell): ICell; { init }
    var
      v112: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v112:=Scalar('INTEGER');
      H.Lookup('abcSLE.ins').V.Put(Bool(True));
      H.Lookup('abcSLE.bel').V.Put(Bool(True));
      H.Lookup('abcSLE.read').V.Put(H.Lookup('Keyboard.ReadKey'));
    end;
  begin
    Result:=nil;
    v1:=Num(1112884806);
    v2:=Num(15);
    v3:=ArcBinary('+',v2,Num(1));
    v28:=Scalar('INTEGER');
    v29:=Scalar('INTEGER');
    v30:=Scalar('ADDRESS');
    v31:=Scalar('PROC');
    p111([]);
    if Entry='get_ring' then Exit(p4(Args));
    if Entry='put_ring' then Exit(p12(Args));
    if Entry='ref_pos' then Exit(p27(Args));
    if Entry='save' then Exit(p32(Args));
    if Entry='restore' then Exit(p33(Args));
    if Entry='SLE' then Exit(p34(Args));
    if Entry='New' then Exit(p103(Args));
    if Entry='Set' then Exit(p109(Args));
    if Entry='init' then Exit(p111(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Heap.ALLOCATE']);
  H.Require(['Heap.DEALLOCATE']);
  H.Require(['Keyboard.ReadKey']);
  H.Require(['Keyboard.break']);
  H.Require(['Keyboard.del']);
  H.Require(['Keyboard.delc']);
  H.Require(['Keyboard.dupln']);
  H.Require(['Keyboard.dw']);
  H.Require(['Keyboard.dwpg']);
  H.Require(['Keyboard.eraln']);
  H.Require(['Keyboard.ins_rep']);
  H.Require(['Keyboard.insc']);
  H.Require(['Keyboard.left']);
  H.Require(['Keyboard.ltab']);
  H.Require(['Keyboard.newln']);
  H.Require(['Keyboard.right']);
  H.Require(['Keyboard.rtab']);
  H.Require(['Keyboard.up']);
  H.Require(['Keyboard.uppg']);
  H.Require(['Terminal.DC']);
  H.Require(['Terminal.IC']);
  H.Require(['Terminal.Right']);
  H.Require(['Terminal.SetCrs']);
  H.Require(['Terminal.Write']);
  H.Require(['Terminal.WriteString']);
  H.Require(['abcSLE.Set']);
  H.Require(['abcSLE.bel']);
  H.Require(['abcSLE.buff']);
  H.Require(['abcSLE.cp']);
  H.Require(['abcSLE.ins']);
  H.Require(['abcSLE.last_char']);
  H.Require(['abcSLE.line']);
  H.Require(['abcSLE.read']);
  Result:=Main([]);
end;
end.
