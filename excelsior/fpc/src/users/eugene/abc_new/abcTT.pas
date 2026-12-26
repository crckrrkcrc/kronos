unit abcTT;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { abcTT }
  var
    v9: ICell;
    v10: ICell;
    v22: ICell;
    v48: ICell;
    v49: ICell;
    v50: ICell;
    v51: ICell;
    v52: ICell;
    v53: ICell;
    v54: ICell;
    v55: ICell;
    v57: ICell;
    v96: ICell;
    function p1(const A: array of ICell): ICell; { set_roll_bounds }
    var
      v2: ICell;
      v3: ICell;
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v2:=A[0].V.Clone;
      v3:=A[1].V.Clone;
      v4:=ArcVector(Num(0),Num(11),Scalar('CHAR'));
      H.Call('Image.image0',[v4,TextValue(#37#100#59#37#100#114),v2,v3]);
      H.Call('Terminal.WriteString',[TextValue(#27#91)]);
      H.Call('Terminal.WriteString',[v4]);
    end;
    function p5(const A: array of ICell): ICell; { set_bold }
    var
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v6:=A[0].V.Clone;
      H.Call('Terminal.SetCrs',[v6,Num(0)]);
      H.Call('Terminal.WriteString',[TextValue(#27#35#54)]);
    end;
    function p7(const A: array of ICell): ICell; { clear_bold }
    var
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v8:=A[0].V.Clone;
      H.Call('Terminal.SetCrs',[v8,Num(0)]);
      H.Call('Terminal.WriteString',[TextValue(#27#35#53)]);
    end;
    function p11(const A: array of ICell): ICell; { set_str }
    var
      v12: ICell;
      v13: ICell;
      v14: ICell;
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v12:=A[0].V.Clone;
      v13:=A[1].V.Clone;
      v14:=Scalar('INTEGER');
      v15:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      Builtin('ASSERT',[ArcBinary('>=',v13,Num(0))]);
      v14.V.Put(Num(0));
      while Bool(Bool(ArcBinary('<=',v14,Builtin('HIGH',[v12])).V.Truth and ArcBinary('<',ArcBinary('+',v14,v13),Builtin('HIGH',[v9])).V.Truth).V.Truth and ArcBinary('#',v12.V.Item(v14.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v15.V.Item(v14.V.N).V.Put(v12.V.Item(v14.V.N));
        v9.V.Item(ArcBinary('+',v13,v14).V.N).V.Put(v12.V.Item(v14.V.N));
        Builtin('INC',[v14]);
      end;
      v15.V.Item(v14.V.N).V.Put(Character(0));
      if H.Lookup('abcTT.info?').V.Truth then begin
        H.Call('Terminal.SetCrs',[H.Lookup('abcTT.info_line'),v13]);
        v14.V.Put(H.Call('Terminal.Reverse',[Num(1)]));
        H.Call('Terminal.WriteString',[v15]);
        v14.V.Put(H.Call('Terminal.Reverse',[v14]));
      end;
    end;
    function p16(const A: array of ICell): ICell; { set_on_off }
    var
      v17: ICell;
      v18: ICell;
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v17:=A[0].V.Clone;
      v18:=A[1].V.Clone;
      v19:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
      if v17.V.Truth then begin
        p11([TextValue(#32#111#110),v18]);
      end
      else begin
        p11([TextValue(#111#102#102),v18]);
      end;
    end;
    function p20(const A: array of ICell): ICell; { ins }
    var
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v21:=A[0].V.Clone;
      p16([v21,Num(34)]);
    end;
    function p23(const A: array of ICell): ICell; { bell }
    var
      v24: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v24:=A[0].V.Clone;
      H.Lookup('abcTT.bell?').V.Put(v24);
      p16([H.Lookup('abcTT.bell?'),Num(45)]);
    end;
    function p25(const A: array of ICell): ICell; { info }
    var
      v26: ICell;
      v27: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v26:=A[0].V.Clone;
      v27:=Scalar('INTEGER');
      if H.Lookup('abcTT.vt220').V.Truth then begin
        H.Lookup('abcTT.info?').V.Put(v26);
      end
      else begin
        if ArcBinary('#',H.Lookup('abcTT.info?'),v26).V.Truth then begin
          H.Call('Terminal.SetCrs',[H.Lookup('abcTT.info_line'),Num(0)]);
          if H.Lookup('abcTT.info?').V.Truth then begin
            H.Call('Terminal.ClearLine',[]);
          end
          else begin
            v27.V.Put(H.Call('Terminal.Reverse',[Num(1)]));
            H.Call('Terminal.WriteString',[v9]);
            v27.V.Put(H.Call('Terminal.Reverse',[v27]));
          end;
          H.Lookup('abcTT.info?').V.Put(v26);
        end;
      end;
    end;
    function p28(const A: array of ICell): ICell; { buff }
    var
      v29: ICell;
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v29:=A[0].V.Clone;
      v30:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
      v31:=Scalar('INTEGER');
      H.Lookup('abcTT.buff_depth').V.Put(v29);
      v31.V.Put(Num(2));
      while ArcBinary('>=',v31,Num(0)).V.Truth do begin
        ExCheckpoint;
        v30.V.Item(v31.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',CastTo(Scalar('INTEGER'),TextValue(#48)),ArcBinary('MOD',v29,Num(10)))));
        v29.V.Put(ArcBinary('DIV',v29,Num(10)));
        Builtin('DEC',[v31]);
      end;
      v30.V.Item(Num(3).V.N).V.Put(Character(0));
      p11([v30,Num(25)]);
    end;
    function p32(const A: array of ICell): ICell; { state }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v33:=A[0].V.Clone;
      v34:=Scalar('INTEGER');
      v35:=Scalar('BOOLEAN');
      if H.Lookup('abcTT.vt220').V.Truth then begin
        v34.V.Put(Num(0));
        v35.V.Put(Bool(False));
        while Bool(Bool(ArcBinary('<',v34,Builtin('HIGH',[v33])).V.Truth and ArcBinary('#',v33.V.Item(v34.V.N),Character(0)).V.Truth).V.Truth and ArcBinary('=',v33.V.Item(v34.V.N),TextValue(#32)).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v34]);
        end;
        if ArcBinary('#',v33.V.Item(v34.V.N),Character(0)).V.Truth then begin
          H.Call('Terminal.WriteString',[TextValue(#27#91#53#109)]);
          p11([v33,Num(4)]);
          H.Call('Terminal.WriteString',[TextValue(#27#91#50#53#109)]);
        end
        else begin
          p11([v33,Num(4)]);
        end;
      end
      else begin
        p11([v33,Num(4)]);
      end;
    end;
    function p36(const A: array of ICell): ICell; { file }
    var
      v37: ICell;
      v38: ICell;
      v39: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v37:=A[0].V.Clone;
      v38:=ArcVector(Num(0),Num(15),Scalar('CHAR'));
      v39:=Scalar('INTEGER');
      v39.V.Put(Num(0));
      while Bool(Bool(ArcBinary('<=',v39,Builtin('HIGH',[v37])).V.Truth and ArcBinary('<',v39,Builtin('HIGH',[v38])).V.Truth).V.Truth and ArcBinary('#',v37.V.Item(v39.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v38.V.Item(v39.V.N).V.Put(v37.V.Item(v39.V.N));
        Builtin('INC',[v39]);
      end;
      while ArcBinary('<',v39,Builtin('HIGH',[v38])).V.Truth do begin
        ExCheckpoint;
        v38.V.Item(v39.V.N).V.Put(TextValue(#32));
        Builtin('INC',[v39]);
      end;
      v38.V.Item(v39.V.N).V.Put(Character(0));
      p11([v38,Num(56)]);
    end;
    function p40(const A: array of ICell): ICell; { bell! }
    begin
      Result:=nil;
      CheckCount(A,0);
      if H.Lookup('abcTT.bell?').V.Truth then begin
        H.Call('Terminal.Write',[Character(7)]);
      end;
    end;
    function p41(const A: array of ICell): ICell; { ref_info }
    var
      v42: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v42:=Scalar('INTEGER');
      if H.Lookup('abcTT.info?').V.Truth then begin
        v42.V.Put(H.Call('Terminal.Reverse',[Num(1)]));
        H.Call('Terminal.SetCrs',[H.Lookup('abcTT.info_line'),Num(0)]);
        H.Call('Terminal.WriteString',[v9]);
        v42.V.Put(H.Call('Terminal.Reverse',[v42]));
      end;
    end;
    function p43(const A: array of ICell): ICell; { message }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v44:=A[0].V.Clone;
      v45:=Scalar('INTEGER');
      v46:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v45.V.Put(Num(0));
      while Bool(Bool(ArcBinary('<',v45,Builtin('HIGH',[v46])).V.Truth and ArcBinary('<',v45,Builtin('HIGH',[v44])).V.Truth).V.Truth and ArcBinary('#',v44.V.Item(v45.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v46.V.Item(v45.V.N).V.Put(v44.V.Item(v45.V.N));
        Builtin('INC',[v45]);
      end;
      while ArcBinary('<',v45,Builtin('HIGH',[v46])).V.Truth do begin
        ExCheckpoint;
        v46.V.Item(v45.V.N).V.Put(TextValue(#32));
        Builtin('INC',[v45]);
      end;
      v46.V.Item(v45.V.N).V.Put(Character(0));
      H.Call('Terminal.SetCrs',[H.Lookup('abcTT.info_line'),Num(0)]);
      v45.V.Put(H.Call('Terminal.Reverse',[Num(1)]));
      H.Call('Terminal.WriteString',[v46]);
      v45.V.Put(H.Call('Terminal.Reverse',[v45]));
      p40([]);
    end;
    function p47(const A: array of ICell): ICell; { init_info }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('abcTT.bell?').V.Put(Bool(True));
      H.Lookup('abcTT.info?').V.Put(Bool(False));
      v9.V.Put(TextValue(#60#60#60#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#66#85#70#70#32#48#48#48#32#32#73#78#83#32#32#111#110#32#32#32#66#69#76#76#32#32#111#110#32#32#70#73#76#69#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#62#62#62));
      p25([Bool(True)]);
    end;
    function p56(const A: array of ICell): ICell; { il }
    begin
      Result:=nil;
      CheckCount(A,0);
      if H.Call('Terminal.IL',[]).V.Truth then begin
      end;
    end;
    function p58(const A: array of ICell): ICell; { roll_up }
    begin
      Result:=nil;
      CheckCount(A,0);
      if H.Lookup('abcTT.vt220').V.Truth then begin
        H.Call('Terminal.SetCrs',[v57,Num(0)]);
        H.Call('Terminal.Write',[TextValue(#32)]);
        v54.V.Put(ArcBinary('MOD',ArcBinary('-',ArcBinary('+',v54,H.Lookup('abcTT.scr_final')),Num(1)),H.Lookup('abcTT.scr_final')));
        v55.V.Put(v54);
        H.Call('Terminal.SetCrs',[H.Lookup('abcTT.scr_start'),Num(0)]);
        H.Call('Terminal.WriteString',[TextValue(#155#1#76)]);
      end
      else begin
        if ArcUnary('NOT',v53).V.Truth then begin
          H.Call('Terminal.SetCrs',[v57,Num(0)]);
          H.Call('Terminal.Write',[TextValue(#32)]);
          v54.V.Put(ArcBinary('MOD',ArcBinary('-',ArcBinary('+',v54,H.Lookup('abcTT.scr_final')),Num(1)),H.Lookup('abcTT.scr_final')));
          v55.V.Put(v54);
          H.Call('Terminal.SetCrs',[H.Lookup('abcTT.scr_start'),Num(0)]);
          p56([]);
          p41([]);
        end
        else begin
          v55.V.Put(ArcBinary('MOD',ArcBinary('+',v55,Num(1)),H.Lookup('abcTT.scr_final')));
        end;
      end;
      v51.V.Item(v55.V.N).V.Put(TextValue(#32));
    end;
    function p59(const A: array of ICell): ICell; { sync }
    var
      v60: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v60:=Scalar('INTEGER');
      H.Call('Terminal.SetCrs',[v57,v48]);
      H.Call('Terminal.Write',[TextValue(#32)]);
      v57.V.Put(ArcBinary('+',ArcBinary('MOD',ArcBinary('-',ArcBinary('+',v55,H.Lookup('abcTT.scr_final')),v54),H.Lookup('abcTT.scr_final')),H.Lookup('abcTT.scr_start')));
      H.Call('Terminal.SetCrs',[v57,v48]);
      if Bool(v53.V.Truth and ArcBinary('=',v51.V.Item(v55.V.N),TextValue(#32)).V.Truth).V.Truth then begin
        H.Call('Terminal.Write',[Character(127)]);
      end
      else
      if v53.V.Truth then begin
        H.Call('Terminal.Write',[v51.V.Item(v55.V.N)]);
      end
      else begin
        v60.V.Put(H.Call('Terminal.Reverse',[Num(1)]));
        H.Call('Terminal.Write',[v51.V.Item(v55.V.N)]);
        v60.V.Put(H.Call('Terminal.Reverse',[v60]));
      end;
      H.Call('Terminal.Write',[TextValue(#32)]);
    end;
    function p61(const A: array of ICell): ICell; { kill_word }
    var
      v62: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v62:=A[0];
      Builtin('ASSERT',[ArcBinary('#',v62,Scalar('ADDRESS'))]);
      if ArcBinary('#',v62.V.Deref.V.Field('from'),Scalar('ADDRESS')).V.Truth then begin
        H.Call('Heap.DEALLOCATE',[v62.V.Deref.V.Field('from'),ArcBinary('DIV',ArcBinary('+',v62.V.Deref.V.Field('l_from'),Num(4)),Num(4))]);
      end;
      if ArcBinary('#',v62.V.Deref.V.Field('to'),Scalar('ADDRESS')).V.Truth then begin
        H.Call('Heap.DEALLOCATE',[v62.V.Deref.V.Field('to'),ArcBinary('DIV',ArcBinary('+',v62.V.Deref.V.Field('l_to'),Num(4)),Num(4))]);
      end;
      H.Call('Heap.DEALLOCATE',[v62,Builtin('SIZE',[ArcRecord(['from','to','l_from','l_to','vis'],[Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')])])]);
      v62.V.Put(Scalar('ADDRESS'));
    end;
    function p63(const A: array of ICell): ICell; { length }
    var
      v64: ICell;
      v65: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v64:=A[0].V.Clone;
      v65:=Scalar('INTEGER');
      v65.V.Put(Num(0));
      while Bool(ArcBinary('<',v65,Builtin('HIGH',[v64])).V.Truth and ArcBinary('#',v64.V.Item(v65.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v65]);
      end;
      Exit(v65.V.Clone);
    end;
    function p66(const A: array of ICell): ICell; { assign }
    var
      v67: ICell;
      v68: ICell;
      v69: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v67:=A[0];
      v68:=A[1].V.Clone;
      v69:=Scalar('INTEGER');
      v69.V.Put(Num(0));
      while Bool(ArcBinary('<',v69,Builtin('HIGH',[v68])).V.Truth and ArcBinary('#',v68.V.Item(v69.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v67.V.Item(v69.V.N).V.Put(v68.V.Item(v69.V.N));
        Builtin('INC',[v69]);
      end;
    end;
    function p70(const A: array of ICell): ICell; { new_word }
    var
      v71: ICell;
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v71:=A[0];
      v72:=A[1].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',v71,Scalar('ADDRESS'))]);
      H.Call('Heap.ALLOCATE',[v71,Builtin('SIZE',[ArcRecord(['from','to','l_from','l_to','vis'],[Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')])])]);
      Builtin('ASSERT',[ArcBinary('#',v71,Scalar('ADDRESS'))]);
      StoreValue(v71.V.Deref.V.Field('l_from'),p63([v72.V.Field('org')]));
      StoreValue(v71.V.Deref.V.Field('l_to'),p63([v72.V.Field('trn')]));
      StoreValue(v71.V.Deref.V.Field('vis'),Num(0));
      H.Call('Heap.ALLOCATE',[v71.V.Deref.V.Field('from'),ArcBinary('DIV',ArcBinary('+',v71.V.Deref.V.Field('l_from'),Num(4)),Num(4))]);
      H.Call('Heap.ALLOCATE',[v71.V.Deref.V.Field('to'),ArcBinary('DIV',ArcBinary('+',v71.V.Deref.V.Field('l_to'),Num(4)),Num(4))]);
      p66([v71.V.Deref.V.Field('from').V.Deref,v72.V.Field('org')]);
      p66([v71.V.Deref.V.Field('to').V.Deref,v72.V.Field('trn')]);
    end;
    function p73(const A: array of ICell): ICell; { app_str }
    var
      v74: ICell;
      v75: ICell;
      v76: ICell;
      v77: ICell;
      v78: ICell;
      v79: ICell;
    begin
      Result:=nil;
      CheckCount(A,6);
      v74:=A[0];
      v75:=A[1].V.Clone;
      v76:=A[2];
      v77:=A[3].V.Clone;
      v78:=A[4].V.Clone;
      v79:=A[5].V.Clone;
      if ArcBinary('>=',v78,v79).V.Truth then begin
        v74.V.Item(Num(0).V.N).V.Put(Character(0));
        Exit;
      end;
      while Bool(ArcBinary('<',v78,v79).V.Truth and ArcBinary('<',v76,v77).V.Truth).V.Truth do begin
        ExCheckpoint;
        v74.V.Item(v76.V.N).V.Put(v75.V.Item(v78.V.N));
        Builtin('INC',[v76]);
        Builtin('INC',[v78]);
      end;
    end;
    function p80(const A: array of ICell): ICell; { show_word }
    var
      v81: ICell;
      v82: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v81:=A[0].V.Clone;
      v82:=Scalar('INTEGER');
      v82.V.Put(Num(0));
      p73([v52,v81.V.Deref.V.Field('from').V.Deref,v82,Num(30),Num(0),v81.V.Deref.V.Field('l_from')]);
      p73([v52,TextValue(#32#61#32),v82,Builtin('HIGH',[v52]),Num(0),Num(3)]);
      p73([v52,v81.V.Deref.V.Field('to').V.Deref,v82,Builtin('HIGH',[v52]),v81.V.Deref.V.Field('vis'),v81.V.Deref.V.Field('l_to')]);
      v52.V.Item(v82.V.N).V.Put(Character(0));
      H.Call('Terminal.WriteString',[v52]);
      H.Call('Terminal.ClearLine',[]);
    end;
    function p83(const A: array of ICell): ICell; { write }
    var
      v84: ICell;
      v85: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v84:=A[0].V.Clone;
      v85:=Scalar('INTEGER');
      if ArcBinary('#',v50.V.Item(v55.V.N),Scalar('ADDRESS')).V.Truth then begin
        p61([v50.V.Item(v55.V.N)]);
      end;
      p70([v50.V.Item(v55.V.N),v84]);
      p59([]);
      p80([v50.V.Item(v55.V.N)]);
    end;
    function p86(const A: array of ICell): ICell; { show }
    var
      v87: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v87:=A[0].V.Clone;
      p58([]);
      p83([v87]);
    end;
    function p88(const A: array of ICell): ICell; { get_word }
    var
      v89: ICell;
      tmp95: ICell;
      function p90(const A: array of ICell): ICell; { ass_str }
      var
        v91: ICell;
        v92: ICell;
        v93: ICell;
        v94: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v91:=A[0];
        v92:=A[1].V.Clone;
        v93:=A[2].V.Clone;
        v94:=Scalar('INTEGER');
        v94.V.Put(Num(0));
        while Bool(Bool(ArcBinary('<',v94,Builtin('HIGH',[v91])).V.Truth and ArcBinary('<',v94,v93).V.Truth).V.Truth and ArcBinary('#',v92.V.Item(v94.V.N),Character(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v91.V.Item(v94.V.N).V.Put(v92.V.Item(v94.V.N));
          Builtin('INC',[v94]);
        end;
        v91.V.Item(v94.V.N).V.Put(Character(0));
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v89:=A[0];
      v89.V.Field('org').V.Item(Num(0).V.N).V.Put(Character(0));
      v89.V.Field('trn').V.Item(Num(0).V.N).V.Put(Character(0));
      if ArcBinary('=',v50.V.Item(v55.V.N),Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      tmp95:=v50.V.Item(v55.V.N).V.Deref;
      p90([v89.V.Field('org'),ArcField(H,[tmp95],'from','abcTT.from').V.Deref,ArcField(H,[tmp95],'l_from','abcTT.l_from')]);
      p90([v89.V.Field('trn'),ArcField(H,[tmp95],'to','abcTT.to').V.Deref,ArcField(H,[tmp95],'l_to','abcTT.l_to')]);
    end;
    function p97(const A: array of ICell): ICell; { move_left }
    var
      tmp98: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      tmp98:=v50.V.Item(v55.V.N).V.Deref;
      if ArcBinary('<=',ArcBinary('+',ArcField(H,[tmp98],'vis','abcTT.vis'),v96),ArcField(H,[tmp98],'l_to','abcTT.l_to')).V.Truth then begin
        Builtin('INC',[ArcField(H,[tmp98],'vis','abcTT.vis'),v96]);
        p59([]);
        p80([v50.V.Item(v55.V.N)]);
      end;
    end;
    function p99(const A: array of ICell): ICell; { move_right }
    var
      tmp100: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      tmp100:=v50.V.Item(v55.V.N).V.Deref;
      if ArcBinary('>=',ArcBinary('-',ArcField(H,[tmp100],'vis','abcTT.vis'),v96),Num(0)).V.Truth then begin
        Builtin('DEC',[ArcField(H,[tmp100],'vis','abcTT.vis'),v96]);
        p59([]);
        p80([v50.V.Item(v55.V.N)]);
      end;
    end;
    function p101(const A: array of ICell): ICell; { mark_up }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('=',v55,Num(0)).V.Truth then begin
        v55.V.Put(ArcBinary('-',H.Lookup('abcTT.scr_final'),Num(1)));
      end
      else begin
        v55.V.Put(ArcBinary('MOD',ArcBinary('-',v55,Num(1)),H.Lookup('abcTT.scr_final')));
      end;
      p59([]);
    end;
    function p102(const A: array of ICell): ICell; { mark_dw }
    begin
      Result:=nil;
      CheckCount(A,0);
      v55.V.Put(ArcBinary('MOD',ArcBinary('+',v55,Num(1)),H.Lookup('abcTT.scr_final')));
      p59([]);
    end;
    function p103(const A: array of ICell): ICell; { mark }
    var
      v104: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v104:=A[0].V.Clone;
      v51.V.Item(v55.V.N).V.Put(v104);
      p59([]);
    end;
    function p105(const A: array of ICell): ICell; { write_out }
    var
      v106: ICell;
      v107: ICell;
      v108: ICell;
      v109: ICell;
      v110: ICell;
      tmp111: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v106:=A[0].V.Clone;
      v107:=Num(15);
      v108:=Num(60);
      v109:=ArcVector(Num(0),Num(254),Scalar('CHAR'));
      v110:=Scalar('INTEGER');
      if ArcBinary('#',v50.V.Item(v55.V.N),Scalar('ADDRESS')).V.Truth then begin
        tmp111:=v50.V.Item(v55.V.N).V.Deref;
        v110.V.Put(Num(0));
        p73([v109,ArcField(H,[tmp111],'from','abcTT.from').V.Deref,v110,Builtin('HIGH',[v109]),Num(0),ArcField(H,[tmp111],'l_from','abcTT.l_from')]);
        p73([v109,TextValue(#32#61#32),v110,Builtin('HIGH',[v109]),Num(0),Num(3)]);
        p73([v109,ArcField(H,[tmp111],'to','abcTT.to').V.Deref,v110,Builtin('HIGH',[v109]),Num(0),ArcField(H,[tmp111],'l_to','abcTT.l_to')]);
        v109.V.Item(v110.V.N).V.Put(Character(0));
        v106.V.Invoke([v109]);
      end;
    end;
    function p112(const A: array of ICell): ICell; { refresh }
    var
      v113: ICell;
      v114: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v113:=Scalar('INTEGER');
      v114:=Scalar('INTEGER');
      if H.Lookup('abcTT.vt220').V.Truth then begin
        p1([ArcBinary('+',H.Lookup('abcTT.scr_start'),Num(1)),ArcBinary('-',H.Lookup('abcTT.screen'),Num(1))]);
      end;
      H.Call('Terminal.SetCrs',[H.Lookup('abcTT.scr_start'),Num(0)]);
      H.Call('Terminal.Clear',[]);
      v113.V.Put(v54);
      v114.V.Put(v55);
      v55.V.Put(v113);
      p59([]);
      p80([v50.V.Item(v55.V.N)]);
      v55.V.Put(ArcBinary('MOD',ArcBinary('+',v55,Num(1)),H.Lookup('abcTT.scr_final')));
      while ArcBinary('#',v55,v54).V.Truth do begin
        ExCheckpoint;
        p59([]);
        p80([v50.V.Item(v55.V.N)]);
        v55.V.Put(ArcBinary('MOD',ArcBinary('+',v55,Num(1)),H.Lookup('abcTT.scr_final')));
      end;
      v55.V.Put(v114);
      p41([]);
      p59([]);
    end;
    function p115(const A: array of ICell): ICell; { save }
    var
      v116: ICell;
      v117: ICell;
      v118: ICell;
      v119: ICell;
      tmp120: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v116:=A[0].V.Clone;
      v117:=Scalar('INTEGER');
      v118:=Scalar('INTEGER');
      v119:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v117.V.Put(v54);
      repeat
        ExCheckpoint;
        v118.V.Put(Num(0));
        if ArcBinary('=',v50.V.Item(v117.V.N),Scalar('ADDRESS')).V.Truth then begin
          v119.V.Item(Num(0).V.N).V.Put(Character(0));
          v116.V.Invoke([v119]);
          v116.V.Invoke([v119]);
        end
        else begin
          tmp120:=v50.V.Item(v117.V.N).V.Deref;
          p73([v119,ArcField(H,[tmp120],'from','abcTT.from').V.Deref,v118,Builtin('HIGH',[v119]),Num(0),ArcField(H,[tmp120],'l_from','abcTT.l_from')]);
          v119.V.Item(v118.V.N).V.Put(Character(0));
          v116.V.Invoke([v119]);
          v118.V.Put(Num(0));
          p73([v119,ArcField(H,[tmp120],'to','abcTT.to').V.Deref,v118,Builtin('HIGH',[v119]),Num(0),ArcField(H,[tmp120],'l_to','abcTT.l_to')]);
          v119.V.Item(v118.V.N).V.Put(Character(0));
          v116.V.Invoke([v119]);
        end;
        v117.V.Put(ArcBinary('MOD',ArcBinary('+',v117,Num(1)),H.Lookup('abcTT.scr_final')));
      until ArcBinary('=',v117,v54).V.Truth;
      v117.V.Put(v54);
      v118.V.Put(Num(0));
      repeat
        ExCheckpoint;
        v119.V.Item(v118.V.N).V.Put(v51.V.Item(v117.V.N));
        v117.V.Put(ArcBinary('MOD',ArcBinary('+',v117,Num(1)),H.Lookup('abcTT.scr_final')));
        Builtin('INC',[v118]);
      until ArcBinary('=',v117,v54).V.Truth;
      v119.V.Item(v118.V.N).V.Put(Character(0));
      v116.V.Invoke([v119]);
    end;
    function p121(const A: array of ICell): ICell; { restore }
    var
      v122: ICell;
      v123: ICell;
      v124: ICell;
      tmp125: Integer;
      tmp126: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v122:=A[0].V.Clone;
      v123:=H.NewValue('abcVoc.Word');
      v124:=Scalar('INTEGER');
      v55.V.Put(Num(0));
      v54.V.Put(Num(0));
      repeat
        ExCheckpoint;
        v122.V.Invoke([v123.V.Field('org')]);
        v122.V.Invoke([v123.V.Field('trn')]);
        if Bool(ArcBinary('#',v123.V.Field('org').V.Item(Num(0).V.N),Character(0)).V.Truth and ArcBinary('#',v123.V.Field('trn').V.Item(Num(0).V.N),Character(0)).V.Truth).V.Truth then begin
          p83([v123]);
        end;
        v55.V.Put(ArcBinary('MOD',ArcBinary('+',v55,Num(1)),H.Lookup('abcTT.scr_final')));
      until ArcBinary('=',v55,v54).V.Truth;
      v122.V.Invoke([v52]);
      v124.V.Put(Num(0));
      tmp125 := Builtin('HIGH',[v51]).V.N;
      tmp126 := Num(1).V.N;
      while InLoop(v124,tmp125,tmp126) do begin
        ExCheckpoint;
        v51.V.Item(v124.V.N).V.Put(v52.V.Item(v124.V.N));
        Advance(v124,tmp126);
      end;
      p59([]);
    end;
    function p127(const A: array of ICell): ICell; { final }
    begin
      Result:=nil;
      CheckCount(A,0);
      p1([Num(1),Num(24)]);
      p7([ArcBinary('-',H.Lookup('abcTT.scr_start'),Num(1))]);
      H.Call('Terminal.ClearLine',[]);
    end;
    function p128(const A: array of ICell): ICell; { init_scr }
    var
      v129: ICell;
      tmp130: Integer;
      tmp131: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v129:=Scalar('INTEGER');
      H.Call('Terminal.SetCrs',[H.Lookup('abcTT.scr_start'),Num(0)]);
      H.Call('Terminal.Clear',[]);
      if H.Lookup('abcTT.vt220').V.Truth then begin
        v53.V.Put(Bool(False));
        p1([ArcBinary('+',H.Lookup('abcTT.scr_start'),Num(1)),ArcBinary('-',H.Lookup('abcTT.screen'),Num(1))]);
        H.Call('Resource.Final',[Callback(@p127)]);
      end
      else begin
        v53.V.Put(H.Call('Terminal.IL',[]));
      end;
      v129.V.Put(Num(0));
      tmp130 := Builtin('HIGH',[v50]).V.N;
      tmp131 := Num(1).V.N;
      while InLoop(v129,tmp130,tmp131) do begin
        ExCheckpoint;
        v50.V.Item(v129.V.N).V.Put(Scalar('ADDRESS'));
        v51.V.Item(v129.V.N).V.Put(TextValue(#32));
        Advance(v129,tmp131);
      end;
      v54.V.Put(Num(0));
      v55.V.Put(Num(0));
      p59([]);
      p47([]);
      p28([Num(0)]);
      p41([]);
    end;
  begin
    Result:=nil;
    v9:=ArcVector(Num(0),Num(80),Scalar('CHAR'));
    v10:=ArcVector(Num(0),H.Lookup('abcTT.HIGH.BOOLEAN'),ArcVector(Num(0),Num(7),Scalar('CHAR')));
    v22:=TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32);
    v48:=Num(0);
    v49:=Num(2);
    v50:=ArcVector(Num(0),H.Lookup('abcTT.scr_final'),Scalar('ADDRESS'));
    v51:=ArcVector(Num(0),H.Lookup('abcTT.scr_final'),Scalar('CHAR'));
    v52:=ArcVector(Num(0),Num(78),Scalar('CHAR'));
    v53:=Scalar('BOOLEAN');
    v54:=Scalar('INTEGER');
    v55:=Scalar('INTEGER');
    v57:=Scalar('INTEGER');
    v96:=Num(8);
    if Entry='set_roll_bounds' then Exit(p1(Args));
    if Entry='set_bold' then Exit(p5(Args));
    if Entry='clear_bold' then Exit(p7(Args));
    if Entry='set_str' then Exit(p11(Args));
    if Entry='set_on_off' then Exit(p16(Args));
    if Entry='ins' then Exit(p20(Args));
    if Entry='bell' then Exit(p23(Args));
    if Entry='info' then Exit(p25(Args));
    if Entry='buff' then Exit(p28(Args));
    if Entry='state' then Exit(p32(Args));
    if Entry='file' then Exit(p36(Args));
    if Entry='bell!' then Exit(p40(Args));
    if Entry='ref_info' then Exit(p41(Args));
    if Entry='message' then Exit(p43(Args));
    if Entry='init_info' then Exit(p47(Args));
    if Entry='il' then Exit(p56(Args));
    if Entry='roll_up' then Exit(p58(Args));
    if Entry='sync' then Exit(p59(Args));
    if Entry='kill_word' then Exit(p61(Args));
    if Entry='length' then Exit(p63(Args));
    if Entry='assign' then Exit(p66(Args));
    if Entry='new_word' then Exit(p70(Args));
    if Entry='app_str' then Exit(p73(Args));
    if Entry='show_word' then Exit(p80(Args));
    if Entry='write' then Exit(p83(Args));
    if Entry='show' then Exit(p86(Args));
    if Entry='get_word' then Exit(p88(Args));
    if Entry='move_left' then Exit(p97(Args));
    if Entry='move_right' then Exit(p99(Args));
    if Entry='mark_up' then Exit(p101(Args));
    if Entry='mark_dw' then Exit(p102(Args));
    if Entry='mark' then Exit(p103(Args));
    if Entry='write_out' then Exit(p105(Args));
    if Entry='refresh' then Exit(p112(Args));
    if Entry='save' then Exit(p115(Args));
    if Entry='restore' then Exit(p121(Args));
    if Entry='final' then Exit(p127(Args));
    if Entry='init_scr' then Exit(p128(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Heap.ALLOCATE']);
  H.Require(['Heap.DEALLOCATE']);
  H.Require(['Image.image0']);
  H.Require(['Resource.Final']);
  H.Require(['Terminal.Clear']);
  H.Require(['Terminal.ClearLine']);
  H.Require(['Terminal.IL']);
  H.Require(['Terminal.Reverse']);
  H.Require(['Terminal.SetCrs']);
  H.Require(['Terminal.Write']);
  H.Require(['Terminal.WriteString']);
  H.Require(['abcTT.HIGH.BOOLEAN']);
  H.Require(['abcTT.bell?']);
  H.Require(['abcTT.buff_depth']);
  H.Require(['abcTT.get_proc']);
  H.Require(['abcTT.info?']);
  H.Require(['abcTT.info_line']);
  H.Require(['abcTT.put_proc']);
  H.Require(['abcTT.scr_final']);
  H.Require(['abcTT.scr_start']);
  H.Require(['abcTT.screen']);
  H.Require(['abcTT.vt220']);
  H.Require(['abcVoc.Word']);
  Result:=Main([]);
end;
end.
