unit BIO;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { BIO }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    function p6(const A: array of ICell): ICell; { adr }
    var
      v7: ICell;
      function p8(const A: array of ICell): ICell; { real_adr }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('BIO.CODE.real_adr.45bf4aeab7',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v7:=A[0].V.Clone;
      Exit(p8([]).V.Clone);
    end;
    function p9(const A: array of ICell): ICell; { exit }
    var
      v10: ICell;
      v11: ICell;
      tmp12: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v10:=A[0];
      v11:=A[1].V.Clone;
      if H.Lookup('BIO.done').V.Truth then begin
        Exit;
      end;
      tmp12 := ArcBinary('MOD',H.Lookup('BIO.error'),Num(65536)).V.Clone;
      if Matches(tmp12,Num(1),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.inv_op'));
      end else
      if Matches(tmp12,Num(2),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.no_entry'));
      end else
      if Matches(tmp12,Num(3),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.no_entry'));
      end else
      if Matches(tmp12,Num(4),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.fsys_full'));
      end else
      if Matches(tmp12,Num(5),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.ill_access'));
      end else
      if Matches(tmp12,Num(6),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.bad_desc'));
      end else
      if Matches(tmp12,Num(7),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.bad_desc'));
      end else
      if Matches(tmp12,Num(8),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.no_memory'));
      end else
      if Matches(tmp12,Num(9),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.bad_parm'));
      end else
      if Matches(tmp12,Num(10),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.inconsistency'));
      end else
      if Matches(tmp12,Num(11),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.ill_desc'));
      end else
      if Matches(tmp12,Num(12),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.ill_access'));
      end else
      if Matches(tmp12,Num(13),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.inconsistency'));
      end else
      if Matches(tmp12,Num(15),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.no_entry'));
      end else
      if Matches(tmp12,Num(16),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.ill_access'));
      end else
      if Matches(tmp12,Num(17),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.unsuitable'));
      end else
      if Matches(tmp12,Num(18),nil) then begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.no_entry'));
      end else
      begin
        H.Lookup('BIO.error').V.Put(H.Lookup('defErrors.inv_op'));
      end;
      if Bool(ArcBinary('#',v10,v1).V.Truth and ArcBinary('=',v10.V.Deref.V.Field('mag'),v2).V.Truth).V.Truth then begin
        H.Call('Strings.copy',[H.Lookup('BIO.ename'),v10.V.Deref.V.Field('name')]);
        if v11.V.Truth then begin
          StoreValue(v10.V.Deref.V.Field('mag'),Num(0));
          H.Call('BIO.STORAGE.DISPOSE.Heap.DISPOSE',[v10]);
        end;
      end
      else begin
        H.Lookup('BIO.ename').V.Put(TextValue(#42#42#42#32#105#110#118#97#108#105#100#32#42#42#42));
      end;
    end;
    function p13(const A: array of ICell): ICell; { set_name }
    var
      v14: ICell;
      v15: ICell;
      v20: ICell;
      v21: ICell;
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
      function p16(const A: array of ICell): ICell; { get_dev }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('BIO.CODE.get_dev.a972df8749',A);
      end;
      function p17(const A: array of ICell): ICell; { get_cd }
      var
        v18: ICell;
        v19: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v18:=A[0].V.Clone;
        v19:=A[1].V.Clone;
        Result:=H.Call('BIO.CODE.get_cd.7247abdfd7',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v14:=A[0].V.Clone;
      v15:=A[1].V.Clone;
      v20:=Scalar('CHAR');
      v21:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      v22:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      v23:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      v24:=Scalar('INTEGER');
      v25:=Scalar('INTEGER');
      v26:=Scalar('INTEGER');
      v27:=Scalar('INTEGER');
      v24.V.Put(Num(0));
      while ArcBinary('#',v15.V.Item(v24.V.N),Character(0)).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v15.V.Item(v24.V.N),TextValue(#47)).V.Truth then begin
          v15.V.Item(v24.V.N).V.Put(TextValue(#92));
        end;
        Builtin('INC',[v24]);
      end;
      v24.V.Put(Num(0));
      while ArcBinary('=',v15.V.Item(v24.V.N),TextValue(#32)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v24]);
      end;
      if Bool(ArcBinary('#',v15.V.Item(v24.V.N),Character(0)).V.Truth and ArcBinary('=',v15.V.Item(ArcBinary('+',v24,Num(1)).V.N),TextValue(#58)).V.Truth).V.Truth then begin
        v20.V.Put(v15.V.Item(v24.V.N));
        Builtin('INC',[v24,Num(2)]);
      end
      else begin
        v20.V.Put(p16([]));
      end;
      if ArcBinary('>=',v20,TextValue(#97)).V.Truth then begin
        v20.V.Put(CastTo(Scalar('CHAR'),ArcBinary('-',Builtin('ORD',[v20]),Num(32))));
      end;
      while ArcBinary('=',v15.V.Item(v24.V.N),TextValue(#32)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v24]);
      end;
      if ArcBinary('=',v15.V.Item(v24.V.N),TextValue(#92)).V.Truth then begin
        Builtin('INC',[v24]);
        v21.V.Put(TextValue(''));
      end
      else begin
        p17([v20,p6([Builtin('ADR',[v21])])]);
      end;
      v25.V.Put(Num(0));
      while ArcBinary('#',v15.V.Item(v24.V.N),Character(0)).V.Truth do begin
        ExCheckpoint;
        v26.V.Put(Num(0));
        while Bool(ArcBinary('#',v15.V.Item(v24.V.N),Character(0)).V.Truth and ArcBinary('#',v15.V.Item(v24.V.N),TextValue(#92)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v23.V.Item(v26.V.N).V.Put(v15.V.Item(v24.V.N));
          Builtin('INC',[v26]);
          Builtin('INC',[v24]);
        end;
        v23.V.Item(v26.V.N).V.Put(Character(0));
        if Bool(ArcBinary('=',v23,TextValue('')).V.Truth or ArcBinary('=',v23,TextValue(#46)).V.Truth).V.Truth then begin
        end
        else
        if Bool(ArcBinary('=',v23,TextValue(#46#46)).V.Truth and ArcBinary('>',v25,Num(0)).V.Truth).V.Truth then begin
          repeat
            ExCheckpoint;
            Builtin('DEC',[v25]);
          until Bool(ArcBinary('=',v25,Num(0)).V.Truth or ArcBinary('=',v22.V.Item(v25.V.N),TextValue(#92)).V.Truth).V.Truth;
        end
        else begin
          if ArcBinary('>',v25,Num(0)).V.Truth then begin
            v22.V.Item(v25.V.N).V.Put(TextValue(#92));
            Builtin('INC',[v25]);
          end;
          v26.V.Put(Num(0));
          while ArcBinary('#',v23.V.Item(v26.V.N),Character(0)).V.Truth do begin
            ExCheckpoint;
            v22.V.Item(v25.V.N).V.Put(v23.V.Item(v26.V.N));
            Builtin('INC',[v26]);
            Builtin('INC',[v25]);
          end;
        end;
      end;
      v22.V.Item(v25.V.N).V.Put(Character(0));
      if ArcBinary('=',v21,TextValue('')).V.Truth then begin
        H.Call('Strings.print',[v14.V.Deref.V.Field('name'),TextValue(#37#99#58#92#92#37#115),v20,v22]);
      end
      else
      if ArcBinary('=',v22,TextValue('')).V.Truth then begin
        H.Call('Strings.print',[v14.V.Deref.V.Field('name'),TextValue(#37#99#58#92#92#37#115),v20,v21]);
      end
      else begin
        H.Call('Strings.print',[v14.V.Deref.V.Field('name'),TextValue(#37#99#58#92#92#37#115#92#92#37#115),v20,v21,v22]);
      end;
    end;
    function p28(const A: array of ICell): ICell; { open }
    var
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
      function p32(const A: array of ICell): ICell; { get_attr }
      var
        v33: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v33:=A[0].V.Clone;
        Result:=H.Call('BIO.CODE.get_attr.b01bccffbc',A);
      end;
      function p34(const A: array of ICell): ICell; { open_code }
      var
        v35: ICell;
        v36: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v35:=A[0].V.Clone;
        v36:=A[1].V.Clone;
        Result:=H.Call('BIO.CODE.open_code.c4d47bd540',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v29:=A[0];
      v30:=A[1].V.Clone;
      v31:=A[2].V.Clone;
      v37:=Scalar('CHAR');
      v38:=Scalar('INTEGER');
      v39:=Scalar('BOOLEAN');
      v40:=Scalar('BOOLEAN');
      v41:=Scalar('BOOLEAN');
      v42:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      v39.V.Put(Bool(False));
      v40.V.Put(Bool(False));
      v41.V.Put(Bool(False));
      v38.V.Put(Num(0));
      while ArcBinary('#',v31.V.Item(v38.V.N),Character(0)).V.Truth do begin
        ExCheckpoint;
        v37.V.Put(v31.V.Item(v38.V.N));
        v39.V.Put(Bool(Bool(v39.V.Truth or ArcBinary('=',v37,TextValue(#114)).V.Truth).V.Truth or ArcBinary('=',v37,TextValue(#109)).V.Truth));
        v40.V.Put(Bool(Bool(v40.V.Truth or ArcBinary('=',v37,TextValue(#119)).V.Truth).V.Truth or ArcBinary('=',v37,TextValue(#109)).V.Truth));
        v41.V.Put(Bool(v41.V.Truth or ArcBinary('=',v37,TextValue(#97)).V.Truth));
        Builtin('INC',[v38]);
      end;
      if Bool(v39.V.Truth and v40.V.Truth).V.Truth then begin
        v37.V.Put(Character(2));
      end
      else
      if v40.V.Truth then begin
        v37.V.Put(Character(1));
      end
      else begin
        v37.V.Put(Character(0));
      end;
      H.Call('BIO.STORAGE.NEW.Heap.NEW',[v29]);
      StoreValue(v29.V.Deref.V.Field('mag'),v2);
      p13([v29,v30]);
      v42.V.Put(v29.V.Deref.V.Field('name'));
      H.Lookup('BIO.error').V.Put(p32([p6([Builtin('ADR',[v42])])]));
      H.Lookup('BIO.done').V.Put(ArcBinary('>=',H.Lookup('BIO.error'),Num(0)));
      if H.Lookup('BIO.done').V.Truth then begin
        StoreValue(v29.V.Deref.V.Field('md'),CastTo(Scalar('BITSET'),H.Lookup('BIO.error')));
        if ArcUnary('NOT',ArcBinary('IN',Num(4),v29.V.Deref.V.Field('md'))).V.Truth then begin
          H.Lookup('BIO.error').V.Put(p34([p6([Builtin('ADR',[v42])]),v37]));
          H.Lookup('BIO.done').V.Put(ArcBinary('>=',H.Lookup('BIO.error'),Num(0)));
          StoreValue(v29.V.Deref.V.Field('id'),CastTo(Scalar('INTEGER'),H.Lookup('BIO.error')));
        end;
      end;
      p9([v29,Bool(True)]);
      if Bool(v41.V.Truth and H.Lookup('BIO.done').V.Truth).V.Truth then begin
        H.Call('BIO.seek',[v29,Num(2),Num(0)]);
      end;
    end;
    function p43(const A: array of ICell): ICell; { create }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
      function p48(const A: array of ICell): ICell; { cre_code }
      var
        v49: ICell;
        v50: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v49:=A[0].V.Clone;
        v50:=A[1].V.Clone;
        Result:=H.Call('BIO.CODE.cre_code.c6353257fe',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,4);
      v44:=A[0];
      v45:=A[1].V.Clone;
      v46:=A[2].V.Clone;
      v47:=A[3].V.Clone;
      v51:=Scalar('INTEGER');
      v52:=Scalar('BOOLEAN');
      v53:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      v52.V.Put(Bool(False));
      v51.V.Put(Num(0));
      while ArcBinary('#',v46.V.Item(v51.V.N),Character(0)).V.Truth do begin
        ExCheckpoint;
        v52.V.Put(Bool(v52.V.Truth or ArcBinary('=',v46.V.Item(v51.V.N),TextValue(#104)).V.Truth));
        Builtin('INC',[v51]);
      end;
      H.Call('BIO.STORAGE.NEW.Heap.NEW',[v44]);
      StoreValue(v44.V.Deref.V.Field('mag'),v2);
      StoreValue(v44.V.Deref.V.Field('md'),Scalar('BITSET'));
      if v52.V.Truth then begin
        Builtin('INCL',[v44.V.Deref.V.Field('md'),Num(1)]);
      end;
      p13([v44,v45]);
      v53.V.Put(v44.V.Deref.V.Field('name'));
      H.Lookup('BIO.error').V.Put(p48([p6([Builtin('ADR',[v53])]),v44.V.Deref.V.Field('md')]));
      H.Lookup('BIO.done').V.Put(ArcBinary('>=',H.Lookup('BIO.error'),Num(0)));
      StoreValue(v44.V.Deref.V.Field('id'),CastTo(Scalar('INTEGER'),H.Lookup('BIO.error')));
      p9([v44,Bool(True)]);
    end;
    function p54(const A: array of ICell): ICell; { fcreate }
    var
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      v60: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v55:=A[0].V.Clone;
      v56:=A[1];
      v57:=A[2].V.Clone;
      v58:=A[3].V.Clone;
      v59:=A[4].V.Clone;
      v60:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      if Bool(ArcBinary('=',v55,v1).V.Truth or ArcBinary('#',v55.V.Deref.V.Field('mag'),v2).V.Truth).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(6));
        H.Lookup('BIO.done').V.Put(Bool(False));
        p9([v55,Bool(False)]);
      end
      else
      if ArcUnary('NOT',ArcBinary('IN',Num(4),v55.V.Deref.V.Field('md'))).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(6));
        H.Lookup('BIO.done').V.Put(Bool(False));
        p9([v55,Bool(False)]);
      end
      else begin
        H.Call('Strings.print',[v60,TextValue(#37#115#92#37#115),v55.V.Deref.V.Field('name'),v57]);
        p43([v56,v60,v58,v59]);
      end;
    end;
    function p61(const A: array of ICell): ICell; { chaccess }
    var
      v62: ICell;
      v63: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v62:=A[0].V.Clone;
      v63:=A[1].V.Clone;
    end;
    function p64(const A: array of ICell): ICell; { close }
    var
      v65: ICell;
      function p66(const A: array of ICell): ICell; { close_code }
      var
        v67: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v67:=A[0].V.Clone;
        Result:=H.Call('BIO.CODE.close_code.3ac04664b5',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v65:=A[0];
      if Bool(ArcBinary('=',v65,v1).V.Truth or ArcBinary('#',v65.V.Deref.V.Field('mag'),v2).V.Truth).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(6));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else
      if ArcBinary('IN',Num(4),v65.V.Deref.V.Field('md')).V.Truth then begin
        H.Lookup('BIO.done').V.Put(Bool(True));
      end
      else begin
        H.Lookup('BIO.error').V.Put(p66([v65.V.Deref.V.Field('id')]));
        H.Lookup('BIO.done').V.Put(ArcBinary('>=',H.Lookup('BIO.error'),Num(0)));
      end;
      p9([v65,Bool(False)]);
      H.Call('BIO.STORAGE.DISPOSE.Heap.DISPOSE',[v65]);
    end;
    function p68(const A: array of ICell): ICell; { purge }
    var
      v69: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v69:=A[0];
      p64([v69]);
    end;
    function p70(const A: array of ICell): ICell; { cut }
    var
      v71: ICell;
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v71:=A[0].V.Clone;
      v72:=A[1].V.Clone;
      H.Call('BIO.end',[v71,v72]);
    end;
    function p73(const A: array of ICell): ICell; { end }
    var
      v74: ICell;
      v75: ICell;
      function p76(const A: array of ICell): ICell; { end_code }
      var
        v77: ICell;
        v78: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v77:=A[0].V.Clone;
        v78:=A[1].V.Clone;
        Result:=H.Call('BIO.CODE.end_code.3357aa7f63',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v74:=A[0].V.Clone;
      v75:=A[1].V.Clone;
      if Bool(ArcBinary('=',v74,v1).V.Truth or ArcBinary('#',v74.V.Deref.V.Field('mag'),v2).V.Truth).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(6));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else
      if ArcBinary('IN',Num(4),v74.V.Deref.V.Field('md')).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(5));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else begin
        H.Lookup('BIO.error').V.Put(p76([v74.V.Deref.V.Field('id'),v75]));
        H.Lookup('BIO.done').V.Put(ArcBinary('>=',H.Lookup('BIO.error'),Num(0)));
      end;
      p9([v74,Bool(False)]);
    end;
    function p79(const A: array of ICell): ICell; { extend }
    var
      v80: ICell;
      v81: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v80:=A[0].V.Clone;
      v81:=A[1].V.Clone;
      p73([v80,v81]);
    end;
    function p82(const A: array of ICell): ICell; { seek }
    var
      v83: ICell;
      v84: ICell;
      v85: ICell;
      function p86(const A: array of ICell): ICell; { seek_code }
      var
        v87: ICell;
        v88: ICell;
        v89: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v87:=A[0].V.Clone;
        v88:=A[1].V.Clone;
        v89:=A[2].V.Clone;
        Result:=H.Call('BIO.CODE.seek_code.9ecd73ede7',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v83:=A[0].V.Clone;
      v84:=A[1].V.Clone;
      v85:=A[2].V.Clone;
      if Bool(ArcBinary('=',v83,v1).V.Truth or ArcBinary('#',v83.V.Deref.V.Field('mag'),v2).V.Truth).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(6));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else
      if ArcBinary('IN',Num(4),v83.V.Deref.V.Field('md')).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(5));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else begin
        H.Lookup('BIO.error').V.Put(p86([v83.V.Deref.V.Field('id'),v84,CastTo(Scalar('CHAR'),v85)]));
        H.Lookup('BIO.done').V.Put(ArcBinary('>=',H.Lookup('BIO.error'),Num(0)));
      end;
      p9([v83,Bool(False)]);
    end;
    function p90(const A: array of ICell): ICell; { eof }
    var
      v91: ICell;
      v94: ICell;
      function p92(const A: array of ICell): ICell; { eof_code }
      var
        v93: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v93:=A[0].V.Clone;
        Result:=H.Call('BIO.CODE.eof_code.08048b5639',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v91:=A[0].V.Clone;
      v94:=Scalar('INTEGER');
      if Bool(ArcBinary('=',v91,v1).V.Truth or ArcBinary('#',v91.V.Deref.V.Field('mag'),v2).V.Truth).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(6));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else
      if ArcBinary('IN',Num(4),v91.V.Deref.V.Field('md')).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(5));
        H.Lookup('BIO.done').V.Put(Bool(False));
        v94.V.Put(Num(0));
      end
      else begin
        v94.V.Put(p92([v91.V.Deref.V.Field('id')]));
        H.Lookup('BIO.done').V.Put(Bool(True));
      end;
      p9([v91,Bool(False)]);
      Exit(v94.V.Clone);
    end;
    function p95(const A: array of ICell): ICell; { read }
    var
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v103: ICell;
      v104: ICell;
      v105: ICell;
      function p99(const A: array of ICell): ICell; { read_code }
      var
        v100: ICell;
        v101: ICell;
        v102: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v100:=A[0].V.Clone;
        v101:=A[1].V.Clone;
        v102:=A[2].V.Clone;
        Result:=H.Call('BIO.CODE.read_code.d58c50fcb2',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v96:=A[0].V.Clone;
      v97:=A[1].V.Clone;
      v98:=A[2].V.Clone;
      v103:=Scalar('INTEGER');
      v104:=Scalar('INTEGER');
      v105:=ArcVector(Num(0),Num(4095),Scalar('CHAR'));
      if Bool(ArcBinary('=',v96,v1).V.Truth or ArcBinary('#',v96.V.Deref.V.Field('mag'),v2).V.Truth).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(6));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else
      if ArcBinary('IN',Num(4),v96.V.Deref.V.Field('md')).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(5));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else begin
        H.Lookup('BIO.done').V.Put(Bool(True));
        while ArcBinary('>',v98,Num(0)).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('>',v98,Builtin('BYTES',[v105])).V.Truth then begin
            v103.V.Put(Builtin('BYTES',[v105]));
          end
          else begin
            v103.V.Put(v98);
          end;
          v104.V.Put(p99([v96.V.Deref.V.Field('id'),p6([Builtin('ADR',[v105])]),CastTo(Scalar('INTEGER'),v103)]));
          H.Call('lowLevel.move',[v97,Builtin('ADR',[v105]),v103]);
          v97.V.Put(ArcBinary('+',v97,v103));
          Builtin('DEC',[v98,v103]);
          if Bool(ArcBinary('<',v104,Num(0)).V.Truth and H.Lookup('BIO.done').V.Truth).V.Truth then begin
            H.Lookup('BIO.error').V.Put(v104);
            H.Lookup('BIO.done').V.Put(Bool(False));
          end;
        end;
      end;
      p9([v96,Bool(False)]);
    end;
    function p106(const A: array of ICell): ICell; { write }
    var
      v107: ICell;
      v108: ICell;
      v109: ICell;
      v114: ICell;
      v115: ICell;
      v116: ICell;
      function p110(const A: array of ICell): ICell; { write_code }
      var
        v111: ICell;
        v112: ICell;
        v113: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v111:=A[0].V.Clone;
        v112:=A[1].V.Clone;
        v113:=A[2].V.Clone;
        Result:=H.Call('BIO.CODE.write_code.d3cbd3b498',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v107:=A[0].V.Clone;
      v108:=A[1].V.Clone;
      v109:=A[2].V.Clone;
      v114:=Scalar('INTEGER');
      v115:=Scalar('INTEGER');
      v116:=ArcVector(Num(0),Num(4095),Scalar('CHAR'));
      if Bool(ArcBinary('=',v107,v1).V.Truth or ArcBinary('#',v107.V.Deref.V.Field('mag'),v2).V.Truth).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(6));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else
      if ArcBinary('IN',Num(4),v107.V.Deref.V.Field('md')).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(5));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else begin
        H.Lookup('BIO.done').V.Put(Bool(True));
        while ArcBinary('>',v109,Num(0)).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('>',v109,Builtin('BYTES',[v116])).V.Truth then begin
            v114.V.Put(Builtin('BYTES',[v116]));
          end
          else begin
            v114.V.Put(v109);
          end;
          H.Call('lowLevel.move',[Builtin('ADR',[v116]),v108,v114]);
          v115.V.Put(p110([v107.V.Deref.V.Field('id'),p6([Builtin('ADR',[v116])]),CastTo(Scalar('INTEGER'),v114)]));
          v108.V.Put(ArcBinary('+',v108,v114));
          Builtin('DEC',[v109,v114]);
          if Bool(ArcBinary('<',v115,Num(0)).V.Truth and H.Lookup('BIO.done').V.Truth).V.Truth then begin
            H.Lookup('BIO.error').V.Put(v115);
            H.Lookup('BIO.done').V.Put(Bool(False));
          end;
        end;
      end;
      p9([v107,Bool(False)]);
    end;
    function p117(const A: array of ICell): ICell; { fwrite }
    var
      v118: ICell;
      v119: ICell;
      v120: ICell;
      v121: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v118:=A[0].V.Clone;
      v119:=A[1].V.Clone;
      v120:=A[2].V.Clone;
      v121:=A[3].V.Clone;
      p106([v118,ArcBinary('+',v119,v120),v121]);
    end;
    function p122(const A: array of ICell): ICell; { get }
    var
      v123: ICell;
      v124: ICell;
      v125: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v123:=A[0].V.Clone;
      v124:=A[1];
      v125:=A[2].V.Clone;
      p95([v123,Builtin('ADR',[v124]),v125]);
    end;
    function p126(const A: array of ICell): ICell; { put }
    var
      v127: ICell;
      v128: ICell;
      v129: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v127:=A[0].V.Clone;
      v128:=A[1].V.Clone;
      v129:=A[2].V.Clone;
      p106([v127,Builtin('ADR',[v128]),v129]);
    end;
    function p130(const A: array of ICell): ICell; { buffers }
    var
      v131: ICell;
      v132: ICell;
      v133: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v131:=A[0].V.Clone;
      v132:=A[1].V.Clone;
      v133:=A[2].V.Clone;
    end;
    function p134(const A: array of ICell): ICell; { dir_walk }
    var
      v135: ICell;
      v136: ICell;
      v139: ICell;
      function p137(const A: array of ICell): ICell; { start_walk }
      var
        v138: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v138:=A[0].V.Clone;
        Result:=H.Call('BIO.CODE.start_walk.a3f8798ba2',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v135:=A[0].V.Clone;
      v136:=A[1].V.Clone;
      v139:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      if Bool(ArcBinary('=',v135,v1).V.Truth or ArcBinary('#',v135.V.Deref.V.Field('mag'),v2).V.Truth).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(6));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else
      if ArcUnary('NOT',ArcBinary('IN',Num(4),v135.V.Deref.V.Field('md'))).V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(5));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else
      if v5.V.Truth then begin
        H.Lookup('BIO.error').V.Put(Num(4));
        H.Lookup('BIO.done').V.Put(Bool(False));
      end
      else begin
        H.Call('Strings.print',[v139,TextValue(#37#115#92#42#46#42),v135.V.Deref.V.Field('name')]);
        H.Lookup('BIO.error').V.Put(p137([p6([Builtin('ADR',[v139])])]));
        H.Lookup('BIO.done').V.Put(ArcBinary('>=',H.Lookup('BIO.error'),Num(0)));
      end;
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        p9([v135,Bool(False)]);
      end;
    end;
    function p140(const A: array of ICell): ICell; { get_entry }
    var
      v141: ICell;
      v142: ICell;
      v143: ICell;
      v147: ICell;
      function p144(const A: array of ICell): ICell; { name_adr }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('BIO.CODE.name_adr.8be17d3659',A);
      end;
      function p145(const A: array of ICell): ICell; { attr }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('BIO.CODE.attr.910bc6d51c',A);
      end;
      function p146(const A: array of ICell): ICell; { next }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('BIO.CODE.next.224791b062',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v141:=A[0].V.Clone;
      v142:=A[1];
      v143:=A[2];
      v147:=Scalar('BITSET');
      H.Call('Strings.print',[v142,TextValue(#37#115),p144([])]);
      if ArcBinary('=',v142,TextValue('')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v147.V.Put(p145([]));
      v143.V.Put(Scalar('BITSET'));
      if ArcBinary('IN',Num(1),v147).V.Truth then begin
        v143.V.Put(ArcBinary('+',v143,H.Lookup('BIO.e_hidden')));
      end;
      if ArcBinary('IN',Num(2),v147).V.Truth then begin
        v143.V.Put(ArcBinary('+',v143,H.Lookup('BIO.e_sys')));
      end;
      if ArcBinary('IN',Num(4),v147).V.Truth then begin
        v143.V.Put(ArcBinary('+',v143,H.Lookup('BIO.e_dir')));
      end;
      H.Lookup('BIO.error').V.Put(p146([]));
      H.Lookup('BIO.done').V.Put(ArcBinary('>=',H.Lookup('BIO.error'),Num(0)));
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        p9([v141,Bool(False)]);
      end;
      Exit(Bool(True).V.Clone);
    end;
    function p148(const A: array of ICell): ICell; { restart_walk }
    var
      v149: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v149:=A[0].V.Clone;
      H.Call('BIO.end_walk',[v149]);
      p134([v149,Num(0)]);
    end;
    function p150(const A: array of ICell): ICell; { end_walk }
    var
      v151: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v151:=A[0].V.Clone;
      p9([v151,Bool(False)]);
    end;
    function p152(const A: array of ICell): ICell; { file_name }
    var
      v153: ICell;
      v154: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v153:=A[0].V.Clone;
      v154:=A[1];
      H.Lookup('BIO.done').V.Put(Bool(ArcBinary('#',v153,v1).V.Truth and ArcBinary('=',v153.V.Deref.V.Field('mag'),v2).V.Truth));
      if H.Lookup('BIO.done').V.Truth then begin
        H.Call('Strings.print',[v154,TextValue(#37#115),v153.V.Deref.V.Field('name')]);
      end
      else begin
        H.Lookup('BIO.error').V.Put(Num(6));
      end;
      p9([v153,Bool(False)]);
    end;
    function p155(const A: array of ICell): ICell; { close_paths }
    var
      v156: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v156:=A[0];
      p64([v156]);
    end;
    function p157(const A: array of ICell): ICell; { get_paths }
    var
      v158: ICell;
      v159: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v158:=A[0];
      v159:=A[1].V.Clone;
      H.Call('BIO.STORAGE.NEW.Heap.NEW',[v158]);
      StoreValue(v158.V.Deref,H.Lookup('BIO.cd').V.Deref);
      H.Lookup('BIO.done').V.Put(Bool(True));
    end;
    function p160(const A: array of ICell): ICell; { open_paths }
    var
      v161: ICell;
      v162: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v161:=A[0];
      v162:=A[1].V.Clone;
      H.Call('BIO.STORAGE.NEW.Heap.NEW',[v161]);
      StoreValue(v161.V.Deref,H.Lookup('BIO.cd').V.Deref);
      H.Lookup('BIO.done').V.Put(Bool(True));
    end;
    function p163(const A: array of ICell): ICell; { lookup }
    var
      v164: ICell;
      v165: ICell;
      v166: ICell;
      v167: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v164:=A[0].V.Clone;
      v165:=A[1];
      v166:=A[2].V.Clone;
      v167:=A[3].V.Clone;
      p28([v165,v166,v167]);
    end;
  begin
    Result:=nil;
    v1:=Scalar('ADDRESS');
    v2:=Num(13108);
    v3:=H.NewValue('def_GDT.selector');
    v4:=H.NewValue('def_GDT.selector');
    v5:=Scalar('BOOLEAN');
    v5.V.Put(Bool(False));
    v3.V.Put(H.Lookup('def_GDT.gdt_s'));
    v4.V.Put(H.Lookup('def_GDT.dos_s'));
    H.Call('BIO.STORAGE.NEW.Heap.NEW',[H.Lookup('BIO.cd')]);
    StoreValue(H.Lookup('BIO.cd').V.Deref.V.Field('mag'),v2);
    StoreValue(H.Lookup('BIO.cd').V.Deref.V.Field('md'),AddRange(Scalar('BITSET'),Num(4),nil));
    p13([H.Lookup('BIO.cd'),TextValue('')]);
    H.Call('BIO.STORAGE.NEW.Heap.NEW',[H.Lookup('BIO.here')]);
    StoreValue(H.Lookup('BIO.here').V.Deref,H.Lookup('BIO.cd').V.Deref);
    H.Lookup('BIO.cmask').V.Put(Scalar('BITSET'));
    if Entry='adr' then Exit(p6(Args));
    if Entry='exit' then Exit(p9(Args));
    if Entry='set_name' then Exit(p13(Args));
    if Entry='open' then Exit(p28(Args));
    if Entry='create' then Exit(p43(Args));
    if Entry='fcreate' then Exit(p54(Args));
    if Entry='chaccess' then Exit(p61(Args));
    if Entry='close' then Exit(p64(Args));
    if Entry='purge' then Exit(p68(Args));
    if Entry='cut' then Exit(p70(Args));
    if Entry='end' then Exit(p73(Args));
    if Entry='extend' then Exit(p79(Args));
    if Entry='seek' then Exit(p82(Args));
    if Entry='eof' then Exit(p90(Args));
    if Entry='read' then Exit(p95(Args));
    if Entry='write' then Exit(p106(Args));
    if Entry='fwrite' then Exit(p117(Args));
    if Entry='get' then Exit(p122(Args));
    if Entry='put' then Exit(p126(Args));
    if Entry='buffers' then Exit(p130(Args));
    if Entry='dir_walk' then Exit(p134(Args));
    if Entry='get_entry' then Exit(p140(Args));
    if Entry='restart_walk' then Exit(p148(Args));
    if Entry='end_walk' then Exit(p150(Args));
    if Entry='file_name' then Exit(p152(Args));
    if Entry='close_paths' then Exit(p155(Args));
    if Entry='get_paths' then Exit(p157(Args));
    if Entry='open_paths' then Exit(p160(Args));
    if Entry='lookup' then Exit(p163(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['BIO.CODE.attr.910bc6d51c']);
  H.Require(['BIO.CODE.close_code.3ac04664b5']);
  H.Require(['BIO.CODE.cre_code.c6353257fe']);
  H.Require(['BIO.CODE.end_code.3357aa7f63']);
  H.Require(['BIO.CODE.eof_code.08048b5639']);
  H.Require(['BIO.CODE.get_attr.b01bccffbc']);
  H.Require(['BIO.CODE.get_cd.7247abdfd7']);
  H.Require(['BIO.CODE.get_dev.a972df8749']);
  H.Require(['BIO.CODE.name_adr.8be17d3659']);
  H.Require(['BIO.CODE.next.224791b062']);
  H.Require(['BIO.CODE.open_code.c4d47bd540']);
  H.Require(['BIO.CODE.read_code.d58c50fcb2']);
  H.Require(['BIO.CODE.real_adr.45bf4aeab7']);
  H.Require(['BIO.CODE.seek_code.9ecd73ede7']);
  H.Require(['BIO.CODE.start_walk.a3f8798ba2']);
  H.Require(['BIO.CODE.write_code.d3cbd3b498']);
  H.Require(['BIO.STORAGE.DISPOSE.Heap.DISPOSE']);
  H.Require(['BIO.STORAGE.NEW.Heap.NEW']);
  H.Require(['BIO.cd']);
  H.Require(['BIO.cmask']);
  H.Require(['BIO.done']);
  H.Require(['BIO.e_dir']);
  H.Require(['BIO.e_hidden']);
  H.Require(['BIO.e_sys']);
  H.Require(['BIO.ename']);
  H.Require(['BIO.end']);
  H.Require(['BIO.end_walk']);
  H.Require(['BIO.error']);
  H.Require(['BIO.here']);
  H.Require(['BIO.seek']);
  H.Require(['Strings.copy']);
  H.Require(['Strings.print']);
  H.Require(['defErrors.bad_desc']);
  H.Require(['defErrors.bad_parm']);
  H.Require(['defErrors.fsys_full']);
  H.Require(['defErrors.ill_access']);
  H.Require(['defErrors.ill_desc']);
  H.Require(['defErrors.inconsistency']);
  H.Require(['defErrors.inv_op']);
  H.Require(['defErrors.no_entry']);
  H.Require(['defErrors.no_memory']);
  H.Require(['defErrors.unsuitable']);
  H.Require(['def_GDT.dos_s']);
  H.Require(['def_GDT.gdt_s']);
  H.Require(['def_GDT.selector']);
  H.Require(['lowLevel.move']);
  Result:=Main([]);
end;
end.
