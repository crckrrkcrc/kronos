unit cdsIcon;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { cdsIcon }
    function p1(const A: array of ICell): ICell; { close }
    var
      v2: ICell;
      v3: ICell;
      v4: ICell;
      v5: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v2:=A[0];
      v3:=A[1];
      v4:=A[2].V.Clone;
      v5:=A[3].V.Clone;
    end;
    function p6(const A: array of ICell): ICell; { drow_on_off }
    var
      v7: ICell;
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v7:=A[0].V.Clone;
      v8:=A[1].V.Clone;
      H.Call('cdsGrafic.prop_font',[v7,Bool(True)]);
      StoreValue(v7.V.Deref.V.Field('patt'),AddRange(Scalar('BITSET'),Num(0),Num(31)));
      H.Call('cdsGrafic.mode',[v7,H.Lookup('cdsGrafic.bic')]);
      H.Call('cdsGrafic.color',[v7,Num(15)]);
      H.Call('cdsGrafic.box',[v7,v8.V.Deref.V.Field('x'),v8.V.Deref.V.Field('y'),ArcBinary('-',ArcBinary('+',v8.V.Deref.V.Field('x'),v8.V.Deref.V.Field('sx')),Num(1)),ArcBinary('-',ArcBinary('+',v8.V.Deref.V.Field('y'),v8.V.Deref.V.Field('sy')),Num(1))]);
      H.Call('cdsGrafic.mode',[v7,H.Lookup('cdsGrafic.rep')]);
      H.Call('cdsGrafic.color',[v7,Num(2)]);
      H.Call('cdsGrafic.box',[v7,ArcBinary('+',v8.V.Deref.V.Field('x'),Num(1)),v8.V.Deref.V.Field('y'),ArcBinary('-',ArcBinary('+',v8.V.Deref.V.Field('x'),v8.V.Deref.V.Field('sx')),Num(1)),ArcBinary('-',ArcBinary('+',v8.V.Deref.V.Field('y'),v8.V.Deref.V.Field('sy')),Num(2))]);
      H.Call('cdsGrafic.mode',[v7,H.Lookup('cdsGrafic.rep')]);
      H.Call('cdsGrafic.color',[v7,Num(1)]);
      H.Call('cdsGrafic.frame',[v7,v8.V.Deref.V.Field('x'),v8.V.Deref.V.Field('y'),ArcBinary('-',ArcBinary('+',v8.V.Deref.V.Field('x'),v8.V.Deref.V.Field('sx')),Num(1)),ArcBinary('-',ArcBinary('+',v8.V.Deref.V.Field('y'),v8.V.Deref.V.Field('sy')),Num(1))]);
      H.Call('cdsGrafic.mode',[v7,H.Lookup('cdsGrafic.bic')]);
      H.Call('cdsGrafic.color',[v7,Num(3)]);
      if v8.V.Deref.V.Field('o_val').V.Deref.V.Truth then begin
        H.Call('cdsGrafic.write_string',[v7,ArcBinary('+',v8.V.Deref.V.Field('x'),Num(6)),ArcBinary('+',v8.V.Deref.V.Field('y'),Num(2)),TextValue(#111#110)]);
      end
      else begin
        H.Call('cdsGrafic.write_string',[v7,ArcBinary('+',v8.V.Deref.V.Field('x'),Num(3)),ArcBinary('+',v8.V.Deref.V.Field('y'),Num(2)),TextValue(#111#102#102)]);
      end;
    end;
    function p9(const A: array of ICell): ICell; { do_on_off }
    var
      v10: ICell;
      v11: ICell;
      v12: ICell;
      v13: ICell;
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v10:=A[0].V.Clone;
      v11:=A[1].V.Clone;
      v12:=A[2].V.Clone;
      v13:=A[3].V.Clone;
      v14:=A[4].V.Clone;
      if ArcBinary('#',v14,H.Lookup('libWindows.l_on')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      StoreValue(v11.V.Deref.V.Field('o_val').V.Deref,ArcUnary('NOT',v11.V.Deref.V.Field('o_val').V.Deref));
      p6([v10,v11]);
      H.Call('libWindows.ref_box',[v10,v11.V.Deref.V.Field('y'),v11.V.Deref.V.Field('sy')]);
      Exit(Bool(True).V.Clone);
    end;
    function p15(const A: array of ICell): ICell; { on_off }
    var
      v16: ICell;
      v17: ICell;
      v18: ICell;
      v19: ICell;
      v20: ICell;
      v21: ICell;
      v22: ICell;
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v16:=A[0].V.Clone;
      v17:=A[1];
      v18:=A[2].V.Clone;
      v19:=A[3].V.Clone;
      v20:=A[4];
      v21:=Num(31);
      v22:=Num(15);
      v23:=Scalar('ADDRESS');
      H.Call('cdsIcon.STORAGE.NEW.libHeap.NEW',[v23]);
      StoreValue(v23.V.Deref.V.Field('nxt'),v17);
      v17.V.Put(v23);
      StoreValue(v17.V.Deref.V.Field('ww'),v16);
      StoreValue(v17.V.Deref.V.Field('x'),v18);
      StoreValue(v17.V.Deref.V.Field('y'),v19);
      StoreValue(v17.V.Deref.V.Field('sx'),v21);
      StoreValue(v17.V.Deref.V.Field('sy'),v22);
      StoreValue(v17.V.Deref.V.Field('kind'),H.Lookup('cdsIcon.ik_on_off'));
      StoreValue(v17.V.Deref.V.Field('o_val'),Builtin('ADR',[v20]));
      p6([v16,v17]);
    end;
    function p24(const A: array of ICell): ICell; { do_number }
    var
      v25: ICell;
      v26: ICell;
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
      function p30(const A: array of ICell): ICell; { print_num }
      var
        v31: ICell;
        v32: ICell;
        v33: ICell;
        v34: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v31:=A[0];
        v32:=A[1].V.Clone;
        v33:=Scalar('INTEGER');
        v34:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
        H.Call('cdsGrafic.prop_font',[v25,Bool(False)]);
        StoreValue(v25.V.Deref.V.Field('patt'),AddRange(Scalar('BITSET'),Num(0),Num(31)));
        H.Call('cdsGrafic.mode',[v25,H.Lookup('cdsGrafic.bic')]);
        H.Call('cdsGrafic.color',[v25,Num(15)]);
        H.Call('cdsGrafic.box',[v25,v26.V.Deref.V.Field('x'),v26.V.Deref.V.Field('y'),ArcBinary('-',ArcBinary('+',v26.V.Deref.V.Field('x'),v26.V.Deref.V.Field('sx')),Num(1)),ArcBinary('-',ArcBinary('+',v26.V.Deref.V.Field('y'),v26.V.Deref.V.Field('sy')),Num(1))]);
        H.Call('cdsGrafic.mode',[v25,H.Lookup('cdsGrafic.rep')]);
        H.Call('cdsGrafic.color',[v25,Num(2)]);
        H.Call('cdsGrafic.box',[v25,ArcBinary('+',v26.V.Deref.V.Field('x'),Num(1)),v26.V.Deref.V.Field('y'),ArcBinary('-',ArcBinary('+',v26.V.Deref.V.Field('x'),v26.V.Deref.V.Field('sx')),Num(1)),ArcBinary('-',ArcBinary('+',v26.V.Deref.V.Field('y'),v26.V.Deref.V.Field('sy')),Num(2))]);
        H.Call('cdsGrafic.color',[v25,Num(1)]);
        H.Call('cdsGrafic.frame',[v25,v26.V.Deref.V.Field('x'),v26.V.Deref.V.Field('y'),ArcBinary('-',ArcBinary('+',v26.V.Deref.V.Field('x'),v26.V.Deref.V.Field('sx')),Num(1)),ArcBinary('-',ArcBinary('+',v26.V.Deref.V.Field('y'),v26.V.Deref.V.Field('sy')),Num(1))]);
        while True do begin
          ExCheckpoint;
          H.Call('Strings.print',[v34,TextValue(#37#100),v31]);
          v33.V.Put(H.Call('cdsGrafic.string_len',[Bool(False),v34,Num(0)]));
          if ArcBinary('<=',v33,ArcBinary('-',v26.V.Deref.V.Field('sx'),Num(4))).V.Truth then begin
            Break;
          end;
          v31.V.Put(ArcBinary('/',v31,Num(10)));
        end;
        H.Call('cdsGrafic.mode',[v25,H.Lookup('cdsGrafic.xor')]);
        H.Call('cdsGrafic.color',[v25,CastTo(Scalar('INTEGER'),ArcBinary('/',AddRange(Scalar('BITSET'),Num(1),nil),CastTo(Scalar('BITSET'),v32)))]);
        H.Call('cdsGrafic.write_string',[v25,ArcBinary('-',ArcBinary('-',ArcBinary('+',v26.V.Deref.V.Field('x'),v26.V.Deref.V.Field('sx')),v33),Num(1)),ArcBinary('+',v26.V.Deref.V.Field('y'),ArcBinary('DIV',ArcBinary('-',v26.V.Deref.V.Field('sy'),H.Lookup('cdsGrafic.char_h')),Num(2))),v34]);
      end;
    begin
      Result:=nil;
      CheckCount(A,5);
      v25:=A[0].V.Clone;
      v26:=A[1].V.Clone;
      v27:=A[2].V.Clone;
      v28:=A[3].V.Clone;
      v29:=A[4].V.Clone;
      v35:=Scalar('INTEGER');
      v36:=Scalar('INTEGER');
      v37:=Scalar('INTEGER');
      if ArcBinary('=',v29,Character(1)).V.Truth then begin
        p30([v26.V.Deref.V.Field('n_val').V.Deref,Num(0)]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('#',v29,H.Lookup('libWindows.l_on')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      H.Call('libWindows.del_crs',[]);
      v35.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        p30([v35,Num(8)]);
        H.Call('libWindows.ref_box',[v25,v26.V.Deref.V.Field('y'),v26.V.Deref.V.Field('sy')]);
        repeat
          ExCheckpoint;
          H.Call('libWindows.wait',[]);
          H.Call('libWindows.first',[v36,v37,v29]);
          H.Call('libWindows.drop',[]);
        until ArcBinary('#',v29,Character(0)).V.Truth;
        if Bool(ArcBinary('=',v29,Character(13)).V.Truth or ArcBinary('=',v29,H.Lookup('libWindows.l_on')).V.Truth).V.Truth then begin
          StoreValue(v26.V.Deref.V.Field('n_val').V.Deref,v35);
          Break;
        end;
        if Bool(ArcBinary('=',v29,Character(27)).V.Truth or ArcBinary('=',v29,H.Lookup('libWindows.r_on')).V.Truth).V.Truth then begin
          Break;
        end;
        if ArcBinary('=',v29,Character(8)).V.Truth then begin
          v35.V.Put(ArcBinary('/',v35,Num(10)));
        end
        else
        if ArcBinary('=',v29,TextValue(#45)).V.Truth then begin
          if ArcBinary('#',v35,Builtin('MIN',[Scalar('INTEGER')])).V.Truth then begin
            v35.V.Put(ArcUnary('-',v35));
          end;
        end
        else
        if ArcBinary('=',v29,TextValue(#32)).V.Truth then begin
          v35.V.Put(Num(0));
        end
        else
        if Bool(ArcBinary('>=',v29,TextValue(#48)).V.Truth and ArcBinary('<=',v29,TextValue(#57)).V.Truth).V.Truth then begin
          if ArcBinary('>=',v35,Num(0)).V.Truth then begin
            if ArcBinary('<',v35,ArcBinary('/',ArcBinary('-',Builtin('MAX',[Scalar('INTEGER')]),Num(10)),Num(10))).V.Truth then begin
              v35.V.Put(ArcBinary('+',ArcBinary('*',v35,Num(10)),ArcBinary('-',Builtin('ORD',[v29]),Builtin('ORD',[TextValue(#48)]))));
            end;
          end
          else begin
            if ArcBinary('>',v35,ArcBinary('/',ArcBinary('+',Builtin('MIN',[Scalar('INTEGER')]),Num(10)),Num(10))).V.Truth then begin
              v35.V.Put(ArcBinary('-',ArcBinary('*',v35,Num(10)),ArcBinary('-',Builtin('ORD',[v29]),Builtin('ORD',[TextValue(#48)]))));
            end;
          end;
        end;
      end;
      if ArcBinary('>',v26.V.Deref.V.Field('n_val').V.Deref,v26.V.Deref.V.Field('n_to')).V.Truth then begin
        StoreValue(v26.V.Deref.V.Field('n_val').V.Deref,v26.V.Deref.V.Field('n_to'));
      end
      else
      if ArcBinary('<',v26.V.Deref.V.Field('n_val').V.Deref,v26.V.Deref.V.Field('n_fr')).V.Truth then begin
        StoreValue(v26.V.Deref.V.Field('n_val').V.Deref,v26.V.Deref.V.Field('n_fr'));
      end;
      p30([v26.V.Deref.V.Field('n_val').V.Deref,Num(0)]);
      H.Call('libWindows.ref_box',[v25,v26.V.Deref.V.Field('y'),v26.V.Deref.V.Field('sy')]);
      Exit(Bool(True).V.Clone);
    end;
    function p38(const A: array of ICell): ICell; { number }
    var
      v39: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,8);
      v39:=A[0].V.Clone;
      v40:=A[1];
      v41:=A[2].V.Clone;
      v42:=A[3].V.Clone;
      v43:=A[4].V.Clone;
      v44:=A[5].V.Clone;
      v45:=A[6].V.Clone;
      v46:=A[7];
      v47:=Scalar('ADDRESS');
      H.Call('cdsIcon.STORAGE.NEW.libHeap.NEW',[v47]);
      StoreValue(v47.V.Deref.V.Field('nxt'),v40);
      v40.V.Put(v47);
      StoreValue(v40.V.Deref.V.Field('ww'),v39);
      StoreValue(v40.V.Deref.V.Field('x'),v41);
      StoreValue(v40.V.Deref.V.Field('y'),v42);
      StoreValue(v40.V.Deref.V.Field('sx'),v43);
      StoreValue(v40.V.Deref.V.Field('sy'),Num(15));
      StoreValue(v40.V.Deref.V.Field('kind'),Num(0));
      StoreValue(v40.V.Deref.V.Field('n_val'),Builtin('ADR',[v46]));
      StoreValue(v40.V.Deref.V.Field('n_fr'),v44);
      StoreValue(v40.V.Deref.V.Field('n_to'),v45);
      if p24([v39,v40,Num(0),Num(0),Character(1)]).V.Truth then begin
      end;
    end;
    function p48(const A: array of ICell): ICell; { pcb_number_proc }
    var
      v49: ICell;
      v50: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v69: ICell;
      function p56(const A: array of ICell): ICell; { print_num }
      var
        v57: ICell;
        v58: ICell;
        v59: ICell;
        v60: ICell;
        v61: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v57:=A[0].V.Clone;
        v58:=A[1].V.Clone;
        v59:=A[2].V.Clone;
        v60:=Scalar('INTEGER');
        v61:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
        H.Call('cdsGrafic.prop_font',[v49,Bool(False)]);
        StoreValue(v49.V.Deref.V.Field('patt'),AddRange(Scalar('BITSET'),Num(0),Num(31)));
        H.Call('cdsGrafic.mode',[v49,H.Lookup('cdsGrafic.bic')]);
        H.Call('cdsGrafic.color',[v49,Num(15)]);
        H.Call('cdsGrafic.box',[v49,v58,v51,ArcBinary('+',v58,Num(74)),ArcBinary('+',v51,Num(14))]);
        H.Call('cdsGrafic.mode',[v49,H.Lookup('cdsGrafic.rep')]);
        H.Call('cdsGrafic.color',[v49,Num(1)]);
        H.Call('cdsGrafic.frame',[v49,v58,v51,ArcBinary('+',v58,Num(74)),ArcBinary('+',v51,Num(14))]);
        H.Call('cdsGrafic.mode',[v49,H.Lookup('cdsGrafic.xor')]);
        H.Call('cdsGrafic.color',[v49,Num(2)]);
        H.Call('cdsGrafic.box',[v49,ArcBinary('+',v58,Num(1)),v51,ArcBinary('+',v58,Num(74)),ArcBinary('+',v51,Num(13))]);
        H.Call('cdsGrafic.color',[v49,CastTo(Scalar('INTEGER'),ArcBinary('/',AddRange(Scalar('BITSET'),Num(1),nil),CastTo(Scalar('BITSET'),v59)))]);
        H.Call('Strings.print',[v61,TextValue(#37#100#46#37#36#50#100),ArcBinary('/',v57,Num(100)),Builtin('ABS',[ArcBinary('REM',v57,Num(100))])]);
        v60.V.Put(H.Call('cdsGrafic.string_len',[Bool(False),v61,Num(0)]));
        if ArcBinary('>',v60,Num(72)).V.Truth then begin
          H.Call('cdsGrafic.write_string',[v49,ArcBinary('+',v58,Num(2)),ArcBinary('+',v51,Num(1)),TextValue(#42#42#42#42#42#42#42)]);
        end
        else begin
          H.Call('cdsGrafic.write_string',[v49,ArcBinary('-',ArcBinary('+',v58,Num(73)),v60),ArcBinary('+',v51,Num(1)),v61]);
        end;
      end;
      function p62(const A: array of ICell): ICell; { edit_num }
      var
        v63: ICell;
        v64: ICell;
        v65: ICell;
        v66: ICell;
        v67: ICell;
        v68: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v63:=A[0];
        v64:=A[1].V.Clone;
        v65:=Scalar('INTEGER');
        v66:=Scalar('INTEGER');
        v67:=Scalar('CHAR');
        v68:=Scalar('BOOLEAN');
        v68.V.Put(Bool(False));
        H.Call('libWindows.del_crs',[]);
        while True do begin
          ExCheckpoint;
          p56([v63,v64,Num(8)]);
          H.Call('libWindows.ref_box',[v49,v51,Num(15)]);
          repeat
            ExCheckpoint;
            H.Call('libWindows.wait',[]);
            H.Call('libWindows.first',[v65,v66,v67]);
            H.Call('libWindows.drop',[]);
          until ArcBinary('#',v67,Character(0)).V.Truth;
          if Bool(ArcBinary('=',v67,Character(13)).V.Truth or ArcBinary('=',v67,H.Lookup('libWindows.l_on')).V.Truth).V.Truth then begin
            Exit(Bool(True).V.Clone);
          end;
          if Bool(ArcBinary('=',v67,Character(27)).V.Truth or ArcBinary('=',v67,H.Lookup('libWindows.r_on')).V.Truth).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
          if ArcBinary('=',v67,Character(8)).V.Truth then begin
            v63.V.Put(ArcBinary('/',v63,Num(10)));
          end
          else
          if ArcBinary('=',v67,TextValue(#45)).V.Truth then begin
            if ArcBinary('#',v63,Builtin('MIN',[Scalar('INTEGER')])).V.Truth then begin
              v63.V.Put(ArcUnary('-',v63));
            end;
          end
          else
          if ArcBinary('=',v67,TextValue(#32)).V.Truth then begin
            v63.V.Put(Num(0));
          end
          else
          if ArcBinary('=',v67,TextValue(#46)).V.Truth then begin
            v68.V.Put(ArcUnary('NOT',v68));
            if v68.V.Truth then begin
              v63.V.Put(ArcBinary('*',ArcBinary('/',v63,Num(100)),Num(100)));
            end;
          end
          else
          if Bool(ArcBinary('>=',v67,TextValue(#48)).V.Truth and ArcBinary('<=',v67,TextValue(#57)).V.Truth).V.Truth then begin
            if v68.V.Truth then begin
              v65.V.Put(Builtin('ABS',[ArcBinary('REM',v63,Num(100))]));
              v65.V.Put(ArcBinary('REM',ArcBinary('-',ArcBinary('+',ArcBinary('*',v65,Num(10)),Builtin('ORD',[v67])),Builtin('ORD',[TextValue(#48)])),Num(100)));
              if ArcBinary('<',v63,Num(0)).V.Truth then begin
                v63.V.Put(ArcBinary('+',ArcBinary('*',ArcBinary('/',v63,Num(100)),Num(100)),v65));
              end
              else begin
                v63.V.Put(ArcBinary('+',ArcBinary('*',ArcBinary('/',v63,Num(100)),Num(100)),v65));
              end;
            end
            else
            if ArcBinary('>=',v63,Num(0)).V.Truth then begin
              if ArcBinary('<',v63,Num(1000000)).V.Truth then begin
                v63.V.Put(ArcBinary('+',ArcBinary('REM',v63,Num(100)),ArcBinary('*',ArcBinary('+',ArcBinary('*',ArcBinary('/',v63,Num(100)),Num(10)),ArcBinary('-',Builtin('ORD',[v67]),Builtin('ORD',[TextValue(#48)]))),Num(100))));
              end;
            end
            else begin
              if ArcBinary('<',ArcUnary('-',v63),Num(1000000)).V.Truth then begin
                v63.V.Put(ArcBinary('+',ArcBinary('REM',v63,Num(100)),ArcBinary('*',ArcBinary('-',ArcBinary('*',ArcBinary('/',v63,Num(100)),Num(10)),ArcBinary('-',Builtin('ORD',[v67]),Builtin('ORD',[TextValue(#48)]))),Num(100))));
              end;
            end;
          end;
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,7);
      v49:=A[0].V.Clone;
      v50:=A[1].V.Clone;
      v51:=A[2].V.Clone;
      v52:=A[3].V.Clone;
      v53:=A[4].V.Clone;
      v54:=A[5].V.Clone;
      v55:=A[6];
      v69:=Scalar('INTEGER');
      if ArcBinary('=',v54,Character(0)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if ArcBinary('=',v54,Character(1)).V.Truth then begin
        H.Call('cdsGrafic.mode',[v49,H.Lookup('cdsGrafic.bic')]);
        H.Call('cdsGrafic.color',[v49,Num(15)]);
        H.Call('cdsGrafic.box',[v49,v50,v51,ArcBinary('+',v50,Num(219)),ArcBinary('+',v51,Num(14))]);
        H.Call('cdsGrafic.mode',[v49,H.Lookup('cdsGrafic.rep')]);
        H.Call('cdsGrafic.color',[v49,Num(2)]);
        H.Call('cdsGrafic.box',[v49,v50,v51,ArcBinary('+',v50,Num(219)),ArcBinary('+',v51,Num(14))]);
        H.Call('cdsGrafic.mode',[v49,H.Lookup('cdsGrafic.or')]);
        H.Call('cdsGrafic.color',[v49,Num(1)]);
        H.Call('cdsGrafic.prop_font',[v49,Bool(True)]);
        H.Call('cdsGrafic.write_string',[v49,ArcBinary('+',v50,Num(76)),ArcBinary('+',v51,Num(1)),TextValue(#120#49#46#50#53)]);
        H.Call('cdsGrafic.write_string',[v49,ArcBinary('+',v50,Num(201)),ArcBinary('+',v51,Num(1)),TextValue(#205#205)]);
        p56([ArcBinary('DIV',ArcBinary('+',ArcBinary('*',v55,Num(50)),Num(12)),Num(24)),v50,Num(0)]);
        p56([ArcBinary('DIV',ArcBinary('+',ArcBinary('*',v55,Num(125)),Num(24)),Num(48)),ArcBinary('+',v50,Num(125)),Num(0)]);
        Exit(Bool(True).V.Clone);
      end;
      if Bool(ArcBinary('<',v53,v51).V.Truth or ArcBinary('>=',v53,ArcBinary('+',v51,Num(15))).V.Truth).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if Bool(ArcBinary('>=',v52,v50).V.Truth and ArcBinary('<',v52,ArcBinary('+',v50,Num(75))).V.Truth).V.Truth then begin
        if ArcBinary('=',v54,TextValue(#32)).V.Truth then begin
          v69.V.Put(Num(0));
        end
        else
        if ArcBinary('=',v54,H.Lookup('libWindows.l_on')).V.Truth then begin
          v69.V.Put(ArcBinary('DIV',ArcBinary('+',ArcBinary('*',v55,Num(50)),Num(12)),Num(24)));
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
        if p62([v69,v50]).V.Truth then begin
          v55.V.Put(ArcBinary('DIV',ArcBinary('+',ArcBinary('*',v69,Num(24)),Num(25)),Num(50)));
        end;
        p56([ArcBinary('DIV',ArcBinary('+',ArcBinary('*',v55,Num(50)),Num(12)),Num(24)),v50,Num(0)]);
        p56([ArcBinary('DIV',ArcBinary('+',ArcBinary('*',v55,Num(125)),Num(24)),Num(48)),ArcBinary('+',v50,Num(125)),Num(0)]);
        H.Call('libWindows.ref_box',[v49,v51,Num(15)]);
        Exit(Bool(True).V.Clone);
      end
      else
      if Bool(ArcBinary('>=',v52,ArcBinary('+',v50,Num(125))).V.Truth and ArcBinary('<',v52,ArcBinary('+',v50,Num(200))).V.Truth).V.Truth then begin
        if ArcBinary('=',v54,TextValue(#32)).V.Truth then begin
          v69.V.Put(Num(0));
        end
        else
        if ArcBinary('=',v54,H.Lookup('libWindows.l_on')).V.Truth then begin
          v69.V.Put(ArcBinary('DIV',ArcBinary('+',ArcBinary('*',v55,Num(125)),Num(24)),Num(48)));
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
        if p62([v69,ArcBinary('+',v50,Num(125))]).V.Truth then begin
          v55.V.Put(ArcBinary('DIV',ArcBinary('+',ArcBinary('*',v69,Num(48)),Num(62)),Num(125)));
        end;
        p56([ArcBinary('DIV',ArcBinary('+',ArcBinary('*',v55,Num(50)),Num(12)),Num(24)),v50,Num(0)]);
        p56([ArcBinary('DIV',ArcBinary('+',ArcBinary('*',v55,Num(125)),Num(24)),Num(48)),ArcBinary('+',v50,Num(125)),Num(0)]);
        H.Call('libWindows.ref_box',[v49,v51,Num(15)]);
        Exit(Bool(True).V.Clone);
      end
      else begin
        Exit(Bool(False).V.Clone);
      end;
    end;
    function p70(const A: array of ICell): ICell; { do_pcb_num }
    var
      v71: ICell;
      v72: ICell;
      v73: ICell;
      v74: ICell;
      v75: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v71:=A[0].V.Clone;
      v72:=A[1].V.Clone;
      v73:=A[2].V.Clone;
      v74:=A[3].V.Clone;
      v75:=A[4].V.Clone;
      Exit(p48([v71,v72.V.Deref.V.Field('x'),v72.V.Deref.V.Field('y'),v73,v74,v75,v72.V.Deref.V.Field('p_val').V.Deref]).V.Clone);
    end;
    function p76(const A: array of ICell): ICell; { pcb_number }
    var
      v77: ICell;
      v78: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
      v82: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v77:=A[0].V.Clone;
      v78:=A[1];
      v79:=A[2].V.Clone;
      v80:=A[3].V.Clone;
      v81:=A[4];
      v82:=Scalar('ADDRESS');
      H.Call('cdsIcon.STORAGE.NEW.libHeap.NEW',[v82]);
      StoreValue(v82.V.Deref.V.Field('nxt'),v78);
      v78.V.Put(v82);
      StoreValue(v78.V.Deref.V.Field('ww'),v77);
      StoreValue(v78.V.Deref.V.Field('x'),v79);
      StoreValue(v78.V.Deref.V.Field('y'),v80);
      StoreValue(v78.V.Deref.V.Field('sx'),Num(220));
      StoreValue(v78.V.Deref.V.Field('sy'),Num(15));
      StoreValue(v78.V.Deref.V.Field('kind'),Num(1));
      StoreValue(v78.V.Deref.V.Field('p_val'),Builtin('ADR',[v81]));
      if p48([v77,v79,v80,Num(0),Num(0),Character(1),v81]).V.Truth then begin
      end;
    end;
    function p83(const A: array of ICell): ICell; { do_icon }
    var
      v84: ICell;
      v85: ICell;
      v86: ICell;
      v87: ICell;
      tmp88: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v84:=A[0].V.Clone;
      v85:=A[1].V.Clone;
      v86:=A[2].V.Clone;
      v87:=A[3].V.Clone;
      while ArcBinary('#',v84,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if Bool(Bool(Bool(ArcBinary('>=',v85,v84.V.Deref.V.Field('x')).V.Truth and ArcBinary('<',v85,ArcBinary('+',v84.V.Deref.V.Field('x'),v84.V.Deref.V.Field('sx'))).V.Truth).V.Truth and ArcBinary('>=',v86,v84.V.Deref.V.Field('y')).V.Truth).V.Truth and ArcBinary('<',v86,ArcBinary('+',v84.V.Deref.V.Field('y'),v84.V.Deref.V.Field('sy'))).V.Truth).V.Truth then begin
          tmp88 := v84.V.Deref.V.Field('kind').V.Clone;
          if Matches(tmp88,Num(0),nil) then begin
            Exit(p24([v84.V.Deref.V.Field('ww'),v84,v85,v86,v87]).V.Clone);
          end else
          if Matches(tmp88,Num(1),nil) then begin
            Exit(p70([v84.V.Deref.V.Field('ww'),v84,v85,v86,v87]).V.Clone);
          end else
          if Matches(tmp88,H.Lookup('cdsIcon.ik_on_off'),nil) then begin
            Exit(p9([v84.V.Deref.V.Field('ww'),v84,v85,v86,v87]).V.Clone);
          end else
          raise EMxFault.Create('CASE range');
        end;
        v84.V.Put(v84.V.Deref.V.Field('nxt'));
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p89(const A: array of ICell): ICell; { remove }
    var
      v90: ICell;
      v91: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v90:=A[0];
      v91:=Scalar('ADDRESS');
      while ArcBinary('#',v90,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        v91.V.Put(v90);
        v90.V.Put(v90.V.Deref.V.Field('nxt'));
        H.Call('cdsIcon.STORAGE.DISPOSE.libHeap.DISPOSE',[v91]);
      end;
    end;
  begin
    Result:=nil;
    if Entry='close' then Exit(p1(Args));
    if Entry='drow_on_off' then Exit(p6(Args));
    if Entry='do_on_off' then Exit(p9(Args));
    if Entry='on_off' then Exit(p15(Args));
    if Entry='do_number' then Exit(p24(Args));
    if Entry='number' then Exit(p38(Args));
    if Entry='pcb_number_proc' then Exit(p48(Args));
    if Entry='do_pcb_num' then Exit(p70(Args));
    if Entry='pcb_number' then Exit(p76(Args));
    if Entry='do_icon' then Exit(p83(Args));
    if Entry='remove' then Exit(p89(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Strings.print']);
  H.Require(['cdsGrafic.bic']);
  H.Require(['cdsGrafic.box']);
  H.Require(['cdsGrafic.char_h']);
  H.Require(['cdsGrafic.color']);
  H.Require(['cdsGrafic.frame']);
  H.Require(['cdsGrafic.mode']);
  H.Require(['cdsGrafic.or']);
  H.Require(['cdsGrafic.prop_font']);
  H.Require(['cdsGrafic.rep']);
  H.Require(['cdsGrafic.string_len']);
  H.Require(['cdsGrafic.write_string']);
  H.Require(['cdsGrafic.xor']);
  H.Require(['cdsIcon.STORAGE.DISPOSE.libHeap.DISPOSE']);
  H.Require(['cdsIcon.STORAGE.NEW.libHeap.NEW']);
  H.Require(['cdsIcon.icon']);
  H.Require(['cdsIcon.ik_on_off']);
  H.Require(['cdsIcon.variant.35']);
  H.Require(['libWindows.del_crs']);
  H.Require(['libWindows.drop']);
  H.Require(['libWindows.first']);
  H.Require(['libWindows.l_on']);
  H.Require(['libWindows.r_on']);
  H.Require(['libWindows.ref_box']);
  H.Require(['libWindows.wait']);
  H.Require(['libWindows.window']);
  Result:=Main([]);
end;
end.
