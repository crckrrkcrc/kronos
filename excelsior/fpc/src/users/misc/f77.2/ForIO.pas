unit ForIO;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { ForIO }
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
    v23: ICell;
    v24: ICell;
    v25: ICell;
    v26: ICell;
    v27: ICell;
    v28: ICell;
    v29: ICell;
    v30: ICell;
    v31: ICell;
    v32: ICell;
    v33: ICell;
    v34: ICell;
    v35: ICell;
    v36: ICell;
    v426: ICell;
    tmp427: Integer;
    tmp428: Integer;
    tmp429: ICell;
    function p37(const A: array of ICell): ICell; { Min }
    var
      v38: ICell;
      v39: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v38:=A[0].V.Clone;
      v39:=A[1].V.Clone;
      if ArcBinary('<',v38,v39).V.Truth then begin
        Exit(v38.V.Clone);
      end
      else begin
        Exit(v39.V.Clone);
      end;
    end;
    function p40(const A: array of ICell): ICell; { strDesc }
    var
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v41:=A[0].V.Clone;
      v42:=A[1];
      v43:=A[2];
      v44:=A[3];
      v45:=Scalar('ADDRESS');
      v45.V.Put(v41);
      v43.V.Put(v45.V.Deref.V.Field('lo'));
      v44.V.Put(v45.V.Deref.V.Field('ln'));
      v42.V.Put(ArcBinary('+',v45.V.Deref.V.Field('sAd'),ArcBinary('DIV',v43,Num(4))));
      v43.V.Put(ArcBinary('MOD',v43,Num(4)));
    end;
    function p46(const A: array of ICell): ICell; { putStr }
    var
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v50: ICell;
      v51: ICell;
      v52: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v47:=A[0].V.Clone;
      v48:=A[1];
      v49:=Scalar('INTEGER');
      v50:=Scalar('INTEGER');
      v51:=Scalar('INTEGER');
      v52:=Scalar('ADDRESS');
      p40([v47,v52,v50,v51]);
      v49.V.Put(Num(0));
      while Bool(Bool(ArcBinary('<',v49,v51).V.Truth and ArcBinary('<=',v49,Builtin('HIGH',[v48])).V.Truth).V.Truth and ArcBinary('#',v48.V.Item(v49.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        StoreValue(v52.V.Deref.V.Item(ArcBinary('+',v50,v49).V.N),v48.V.Item(v49.V.N));
        Builtin('INC',[v49]);
      end;
    end;
    function p53(const A: array of ICell): ICell; { getStr }
    var
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v54:=A[0].V.Clone;
      v55:=A[1];
      v56:=Scalar('INTEGER');
      v57:=Scalar('INTEGER');
      v58:=Scalar('INTEGER');
      v59:=Scalar('ADDRESS');
      p40([v54,v59,v57,v58]);
      v56.V.Put(Num(0));
      while Bool(ArcBinary('<',v56,v58).V.Truth and ArcBinary('<=',v59.V.Deref.V.Item(v57.V.N),TextValue(#32)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v57]);
        Builtin('INC',[v56]);
      end;
      Builtin('DEC',[v58,v56]);
      v56.V.Put(Num(0));
      while Bool(Bool(ArcBinary('<',v56,v58).V.Truth and ArcBinary('<',v56,Builtin('HIGH',[v55])).V.Truth).V.Truth and ArcBinary('>',v59.V.Deref.V.Item(ArcBinary('+',v57,v56).V.N),TextValue(#32)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v55.V.Item(v56.V.N).V.Put(v59.V.Deref.V.Item(ArcBinary('+',v57,v56).V.N));
        Builtin('INC',[v56]);
      end;
      v55.V.Item(v56.V.N).V.Put(Character(0));
      H.Call('Strings.Str2',[v55]);
    end;
    function p60(const A: array of ICell): ICell; { getStr1 }
    var
      v61: ICell;
      v62: ICell;
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v61:=A[0].V.Clone;
      v62:=A[1];
      v63:=Scalar('INTEGER');
      v64:=Scalar('INTEGER');
      v65:=Scalar('INTEGER');
      v66:=Scalar('ADDRESS');
      p40([v61,v66,v64,v65]);
      v63.V.Put(Num(0));
      while Bool(ArcBinary('<',v63,v65).V.Truth and ArcBinary('<',v63,Builtin('HIGH',[v62])).V.Truth).V.Truth do begin
        ExCheckpoint;
        v62.V.Item(v63.V.N).V.Put(v66.V.Deref.V.Item(ArcBinary('+',v64,v63).V.N));
        Builtin('INC',[v63]);
      end;
      v62.V.Item(v63.V.N).V.Put(Character(0));
      H.Call('Strings.Str2',[v62]);
    end;
    function p67(const A: array of ICell): ICell; { ClearRec }
    begin
      Result:=nil;
      CheckCount(A,0);
      v15.V.Put(Num(0));
      v16.V.Put(Num(0));
    end;
    function p68(const A: array of ICell): ICell; { addNumber }
    var
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v69:=A[0].V.Clone;
      v70:=Scalar('INTEGER');
      v71:=Scalar('INTEGER');
      v72:=Scalar('INTEGER');
      v72.V.Put(H.Call('Strings.Len',[v31]));
      v71.V.Put(ArcBinary('+',v15,v69));
      if ArcBinary('>=',v71,v21).V.Truth then begin
        v30.V.Put(Num(9));
        Exit;
      end;
      if ArcBinary('>',v72,v69).V.Truth then begin
        v30.V.Put(Num(11));
        v70.V.Put(v15);
        while ArcBinary('>',v69,Num(0)).V.Truth do begin
          ExCheckpoint;
          v19.V.Item(v70.V.N).V.Put(TextValue(#42));
          Builtin('INC',[v70]);
          Builtin('DEC',[v69]);
        end;
      end
      else begin
        Builtin('DEC',[v69,v72]);
        v70.V.Put(ArcBinary('-',v71,Num(1)));
        while ArcBinary('>',v72,Num(0)).V.Truth do begin
          ExCheckpoint;
          Builtin('DEC',[v72]);
          v19.V.Item(v70.V.N).V.Put(v31.V.Item(v72.V.N));
          Builtin('DEC',[v70]);
        end;
        while ArcBinary('>',v69,Num(0)).V.Truth do begin
          ExCheckpoint;
          v19.V.Item(v70.V.N).V.Put(TextValue(#32));
          Builtin('DEC',[v70]);
          Builtin('DEC',[v69]);
        end;
      end;
      v15.V.Put(v71);
      if ArcBinary('<',v16,v15).V.Truth then begin
        v16.V.Put(v15);
      end;
    end;
    function p73(const A: array of ICell): ICell; { addStr }
    var
      v74: ICell;
      v75: ICell;
      v76: ICell;
      v77: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v74:=A[0].V.Clone;
      v75:=Scalar('INTEGER');
      v76:=Scalar('INTEGER');
      v77:=Scalar('INTEGER');
      v77.V.Put(H.Call('Strings.Len',[v31]));
      v76.V.Put(ArcBinary('+',v15,v74));
      if ArcBinary('>=',v76,v21).V.Truth then begin
        v30.V.Put(Num(9));
        Exit;
      end;
      if ArcBinary('>',v77,v74).V.Truth then begin
        v77.V.Put(v74);
      end;
      Builtin('DEC',[v74,v77]);
      v75.V.Put(ArcBinary('-',v76,Num(1)));
      while ArcBinary('>',v77,Num(0)).V.Truth do begin
        ExCheckpoint;
        Builtin('DEC',[v77]);
        v19.V.Item(v75.V.N).V.Put(v31.V.Item(v77.V.N));
        Builtin('DEC',[v75]);
      end;
      while ArcBinary('>',v74,Num(0)).V.Truth do begin
        ExCheckpoint;
        v19.V.Item(v75.V.N).V.Put(TextValue(#32));
        Builtin('DEC',[v75]);
        Builtin('DEC',[v74]);
      end;
      v15.V.Put(v76);
      if ArcBinary('<',v16,v15).V.Truth then begin
        v16.V.Put(v15);
      end;
    end;
    function p78(const A: array of ICell): ICell; { movePnt }
    var
      v79: ICell;
      v80: ICell;
      v81: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v79:=A[0].V.Clone;
      v80:=A[1].V.Clone;
      v81:=Scalar('INTEGER');
      if v80.V.Truth then begin
        if ArcBinary('>',v79,Num(0)).V.Truth then begin
          Builtin('INC',[v15,v79]);
        end
        else begin
          Builtin('DEC',[v15,ArcUnary('-',v79)]);
        end;
      end
      else begin
        v15.V.Put(v79);
      end;
      if Bool(ArcBinary('<',v15,Num(0)).V.Truth or ArcBinary('>',v15,v21).V.Truth).V.Truth then begin
        v30.V.Put(Num(9));
      end
      else begin
        if ArcBinary('<',v16,v15).V.Truth then begin
          v81.V.Put(v16);
          v16.V.Put(v15);
          while ArcBinary('<',v81,v16).V.Truth do begin
            ExCheckpoint;
            v19.V.Item(v81.V.N).V.Put(TextValue(#32));
            Builtin('INC',[v81]);
          end;
        end;
      end;
    end;
    function p82(const A: array of ICell): ICell; { CreateFileName }
    var
      v83: ICell;
      v84: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v83:=A[0].V.Clone;
      v84:=Scalar('INTEGER');
      if ArcBinary('#',H.Lookup('ForIO.exchPar').V.Field('file'),Scalar('ADDRESS')).V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      if Bool(ArcBinary('<',v83,Num(0)).V.Truth or ArcBinary('>',v83,Num(99)).V.Truth).V.Truth then begin
        Exit(Num(1).V.Clone);
      end;
      v84.V.Put(ArcBinary('DIV',v83,Num(10)));
      v24.V.Item(Num(3).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v84)));
      v84.V.Put(ArcBinary('MOD',v83,Num(10)));
      v24.V.Item(Num(4).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v84)));
      H.Lookup('ForIO.exchPar').V.Field('file').V.Put(Builtin('ADR',[v27]));
      Exit(Num(0).V.Clone);
    end;
    function p85(const A: array of ICell): ICell; { initVar }
    var
      tmp86: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      tmp86:=H.Lookup('ForIO.exchPar');
      ArcField(H,[tmp86],'ioStat','ForIO.ioStat').V.Put(Scalar('ADDRESS'));
      ArcField(H,[tmp86],'file','ForIO.file').V.Put(Scalar('ADDRESS'));
      ArcField(H,[tmp86],'status','ForIO.status').V.Put(Scalar('ADDRESS'));
      ArcField(H,[tmp86],'access','ForIO.access').V.Put(Scalar('ADDRESS'));
      ArcField(H,[tmp86],'form','ForIO.form').V.Put(Scalar('ADDRESS'));
      ArcField(H,[tmp86],'recl','ForIO.recl').V.Put(Num(132));
      ArcField(H,[tmp86],'blank','ForIO.blank').V.Put(Scalar('ADDRESS'));
    end;
    function p87(const A: array of ICell): ICell; { gM }
    var
      v88: ICell;
      v89: ICell;
      v90: ICell;
      v91: ICell;
      v92: ICell;
      tmp93: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v88:=A[0].V.Clone;
      v89:=A[1].V.Clone;
      v90:=Scalar('INTEGER');
      v91:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v92:=Scalar('BOOLEAN');
      p53([v89,v91]);
      tmp93 := v88.V.Clone;
      if Matches(tmp93,H.Lookup('ForIO.old'),nil) then begin
        v92.V.Put(ArcBinary('=',v91,v1));
      end else
      if Matches(tmp93,H.Lookup('ForIO.new'),nil) then begin
        v92.V.Put(ArcBinary('=',v91,v2));
      end else
      if Matches(tmp93,H.Lookup('ForIO.scratch'),nil) then begin
        v92.V.Put(ArcBinary('=',v91,v3));
      end else
      if Matches(tmp93,H.Lookup('ForIO.unknown'),nil) then begin
        v92.V.Put(ArcBinary('=',v91,v4));
      end else
      if Matches(tmp93,H.Lookup('ForIO.keep'),nil) then begin
        v92.V.Put(ArcBinary('=',v91,v5));
      end else
      if Matches(tmp93,H.Lookup('ForIO.delete'),nil) then begin
        v92.V.Put(ArcBinary('=',v91,v6));
      end else
      if Matches(tmp93,H.Lookup('ForIO.formatted'),nil) then begin
        v92.V.Put(ArcBinary('=',v91,v7));
      end else
      if Matches(tmp93,H.Lookup('ForIO.unformatted'),nil) then begin
        v92.V.Put(ArcBinary('=',v91,v8));
      end else
      if Matches(tmp93,H.Lookup('ForIO.direct'),nil) then begin
        v92.V.Put(ArcBinary('=',v91,v9));
      end else
      if Matches(tmp93,H.Lookup('ForIO.seq'),nil) then begin
        v92.V.Put(ArcBinary('=',v91,v10));
      end else
      if Matches(tmp93,H.Lookup('ForIO.null'),nil) then begin
        v92.V.Put(ArcBinary('=',v91,v11));
      end else
      if Matches(tmp93,H.Lookup('ForIO.zero'),nil) then begin
        v92.V.Put(ArcBinary('=',v91,v12));
      end else
      begin
        v92.V.Put(Bool(False));
      end;
      Exit(v92.V.Clone);
    end;
    function p94(const A: array of ICell): ICell; { InitChannel }
    var
      v95: ICell;
      v96: ICell;
      v97: ICell;
      v98: ICell;
      tmp99: ICell;
      tmp100: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v95:=A[0].V.Clone;
      v96:=H.NewValue('ForIO.EnStatus');
      v97:=H.NewValue('ForIO.EnStatus');
      v98:=Scalar('BOOLEAN');
      tmp99:=v23.V.Item(v95.V.N).V.Deref;
      tmp100:=ArcField(H,[tmp99],'exchPar','ForIO.exchPar');
      ArcField(H,[tmp99,tmp100],'Iostat','ForIO.Iostat').V.Put(ArcField(H,[tmp99,tmp100],'ioStat','ForIO.ioStat'));
      ArcField(H,[tmp99,tmp100],'Recl','ForIO.Recl').V.Put(ArcField(H,[tmp99,tmp100],'recl','ForIO.recl'));
      ArcField(H,[tmp99,tmp100],'Fn','ForIO.Fn').V.Put(ArcField(H,[tmp99,tmp100],'file','ForIO.file'));
      ArcField(H,[tmp99,tmp100],'STATE','ForIO.STATE').V.Put(Scalar('BITSET'));
      if ArcBinary('#',ArcField(H,[tmp99,tmp100],'status','ForIO.status'),Scalar('ADDRESS')).V.Truth then begin
        v98.V.Put(Bool(False));
        v96.V.Put(ArcField(H,[tmp99,tmp100],'old','ForIO.old'));
        while Bool(ArcUnary('NOT',v98).V.Truth and ArcBinary('<=',v96,ArcField(H,[tmp99,tmp100],'unknown','ForIO.unknown')).V.Truth).V.Truth do begin
          ExCheckpoint;
          v98.V.Put(p87([v96,ArcField(H,[tmp99,tmp100],'status','ForIO.status')]));
          Builtin('INC',[v96]);
        end;
        Builtin('DEC',[v96]);
        if ArcUnary('NOT',v98).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end
        else begin
          Builtin('INCL',[ArcField(H,[tmp99,tmp100],'STATE','ForIO.STATE'),v96]);
        end;
      end
      else begin
        Builtin('INCL',[ArcField(H,[tmp99,tmp100],'STATE','ForIO.STATE'),ArcField(H,[tmp99,tmp100],'unknown','ForIO.unknown')]);
      end;
      v96.V.Put(ArcField(H,[tmp99,tmp100],'seq','ForIO.seq'));
      if ArcBinary('#',ArcField(H,[tmp99,tmp100],'access','ForIO.access'),Scalar('ADDRESS')).V.Truth then begin
        if p87([ArcField(H,[tmp99,tmp100],'seq','ForIO.seq'),ArcField(H,[tmp99,tmp100],'access','ForIO.access')]).V.Truth then begin
          v96.V.Put(ArcField(H,[tmp99,tmp100],'seq','ForIO.seq'));
        end
        else
        if p87([ArcField(H,[tmp99,tmp100],'direct','ForIO.direct'),ArcField(H,[tmp99,tmp100],'access','ForIO.access')]).V.Truth then begin
          v96.V.Put(ArcField(H,[tmp99,tmp100],'direct','ForIO.direct'));
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
      end;
      Builtin('INCL',[ArcField(H,[tmp99,tmp100],'STATE','ForIO.STATE'),v96]);
      if ArcBinary('IN',ArcField(H,[tmp99,tmp100],'direct','ForIO.direct'),ArcField(H,[tmp99,tmp100],'STATE','ForIO.STATE')).V.Truth then begin
        v96.V.Put(ArcField(H,[tmp99,tmp100],'unformatted','ForIO.unformatted'));
      end
      else begin
        v96.V.Put(ArcField(H,[tmp99,tmp100],'formatted','ForIO.formatted'));
      end;
      if ArcBinary('#',ArcField(H,[tmp99,tmp100],'form','ForIO.form'),Scalar('ADDRESS')).V.Truth then begin
        if p87([ArcField(H,[tmp99,tmp100],'formatted','ForIO.formatted'),ArcField(H,[tmp99,tmp100],'form','ForIO.form')]).V.Truth then begin
          v96.V.Put(ArcField(H,[tmp99,tmp100],'formatted','ForIO.formatted'));
        end
        else
        if p87([ArcField(H,[tmp99,tmp100],'unformatted','ForIO.unformatted'),ArcField(H,[tmp99,tmp100],'form','ForIO.form')]).V.Truth then begin
          v96.V.Put(ArcField(H,[tmp99,tmp100],'unformatted','ForIO.unformatted'));
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
      end;
      Builtin('INCL',[ArcField(H,[tmp99,tmp100],'STATE','ForIO.STATE'),v96]);
      v96.V.Put(ArcField(H,[tmp99,tmp100],'null','ForIO.null'));
      if ArcBinary('#',ArcField(H,[tmp99,tmp100],'blank','ForIO.blank'),Scalar('ADDRESS')).V.Truth then begin
        if p87([ArcField(H,[tmp99,tmp100],'null','ForIO.null'),ArcField(H,[tmp99,tmp100],'blank','ForIO.blank')]).V.Truth then begin
          v96.V.Put(ArcField(H,[tmp99,tmp100],'null','ForIO.null'));
        end
        else
        if p87([ArcField(H,[tmp99,tmp100],'zero','ForIO.zero'),ArcField(H,[tmp99,tmp100],'blank','ForIO.blank')]).V.Truth then begin
          v96.V.Put(ArcField(H,[tmp99,tmp100],'zero','ForIO.zero'));
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
      end;
      Builtin('INCL',[ArcField(H,[tmp99,tmp100],'STATE','ForIO.STATE'),v96]);
      ArcField(H,[tmp99,tmp100],'NextRec','ForIO.NextRec').V.Put(Num(1));
      Exit(Bool(True).V.Clone);
    end;
    function p101(const A: array of ICell): ICell; { EquStr }
    var
      v102: ICell;
      v103: ICell;
      v104: ICell;
      v105: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v102:=A[0].V.Clone;
      v103:=A[1].V.Clone;
      v104:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v105:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      p53([v102,v104]);
      p53([v103,v105]);
      Exit(ArcBinary('=',v104,v105).V.Clone);
    end;
    function p106(const A: array of ICell): ICell; { ForOpen }
    var
      v107: ICell;
      v108: ICell;
      v109: ICell;
      v110: ICell;
      v111: ICell;
      v112: ICell;
      v113: ICell;
      tmp114: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v107:=A[0].V.Clone;
      v108:=Scalar('BOOLEAN');
      v109:=H.NewValue('Streams.Stream');
      v110:=ArcVector(Num(0),Num(15),Scalar('CHAR'));
      v111:=Scalar('INTEGER');
      v112:=Scalar('ADDRESS');
      v113:=Scalar('INTEGER');
      v112.V.Put(v23.V.Item(Num(100).V.N));
      v18.V.Put(AddRange(Scalar('BITSET'),H.Lookup('ForIO.open'),nil));
      v113.V.Put(p82([v107]));
      if ArcBinary('#',v113,Num(0)).V.Truth then begin
        Exit(v113.V.Clone);
      end;
      while True do begin
        ExCheckpoint;
        if ArcUnary('NOT',p94([Num(100)])).V.Truth then begin
          v113.V.Put(Num(2));
          Break;
        end;
        if ArcBinary('#',v23.V.Item(v107.V.N),Scalar('ADDRESS')).V.Truth then begin
          tmp114:=v23.V.Item(v107.V.N).V.Deref;
          if p101([ArcField(H,[tmp114],'Fn','ForIO.Fn'),v112.V.Deref.V.Field('Fn')]).V.Truth then begin
            if Bool(ArcBinary('#',ArcBinary('*',ArcBinary('/',ArcField(H,[tmp114],'STATE','ForIO.STATE'),v112.V.Deref.V.Field('STATE')),AddRange(Scalar('BITSET'),ArcField(H,[tmp114],'old','ForIO.old'),ArcField(H,[tmp114],'seq','ForIO.seq'))),Scalar('BITSET')).V.Truth or ArcBinary('#',v112.V.Deref.V.Field('Recl'),ArcField(H,[tmp114],'Recl','ForIO.Recl')).V.Truth).V.Truth then begin
              v113.V.Put(Num(3));
            end;
            Break;
          end
          else begin
            v111.V.Put(H.Call('Streams.Close',[ArcField(H,[tmp114],'STream','ForIO.STream')]));
          end;
        end
        else begin
          H.Call('Heap.ALLOCATE',[v23.V.Item(v107.V.N),Builtin('SIZE',[ArcRecord(['Fn','STATE','Iostat','Recl','NextRec','STream'],[Scalar('ADDRESS'),Scalar('BITSET'),Scalar('ADDRESS'),Scalar('INTEGER'),Scalar('INTEGER'),H.NewValue('Streams.Stream')])])]);
        end;
        StoreValue(v23.V.Item(v107.V.N).V.Deref,v112.V.Deref);
        p53([v23.V.Item(v107.V.N).V.Deref.V.Field('Fn'),v25]);
        if ArcBinary('IN',H.Lookup('ForIO.scratch'),v112.V.Deref.V.Field('STATE')).V.Truth then begin
          v110.V.Item(Num(0).V.N).V.Put(Character(0));
          v109.V.Put(H.Call('Streams.Create',[v110]));
        end
        else
        if ArcBinary('IN',H.Lookup('ForIO.old'),v112.V.Deref.V.Field('STATE')).V.Truth then begin
          v109.V.Put(H.Call('Streams.Open',[v25]));
        end
        else
        if ArcBinary('IN',H.Lookup('ForIO.new'),v112.V.Deref.V.Field('STATE')).V.Truth then begin
          v109.V.Put(H.Call('Streams.Open',[v25]));
          if ArcBinary('>=',v109,Num(0)).V.Truth then begin
            v113.V.Put(Num(4));
            v109.V.Put(H.Call('Streams.Close',[v109]));
          end
          else begin
            v109.V.Put(H.Call('Streams.Create',[v25]));
          end;
        end
        else begin
          v109.V.Put(H.Call('Streams.Open',[v25]));
          if ArcBinary('<',v109,Num(0)).V.Truth then begin
            v109.V.Put(H.Call('Streams.Create',[v25]));
          end;
        end;
        if Bool(ArcBinary('>=',v109,Num(0)).V.Truth and ArcBinary('=',v113,Num(0)).V.Truth).V.Truth then begin
          StoreValue(v23.V.Item(v107.V.N).V.Deref.V.Field('STream'),v109);
        end
        else begin
          H.Call('Heap.DEALLOCATE',[v23.V.Item(v107.V.N),Builtin('SIZE',[ArcRecord(['Fn','STATE','Iostat','Recl','NextRec','STream'],[Scalar('ADDRESS'),Scalar('BITSET'),Scalar('ADDRESS'),Scalar('INTEGER'),Scalar('INTEGER'),H.NewValue('Streams.Stream')])])]);
          v113.V.Put(ArcBinary('+',ArcBinary('*',Builtin('ABS',[v109]),Num(512)),v113));
        end;
        Break;
      end;
      if ArcBinary('#',H.Lookup('ForIO.exchPar').V.Field('ioStat'),Scalar('ADDRESS')).V.Truth then begin
        StoreValue(H.Lookup('ForIO.exchPar').V.Field('ioStat').V.Deref,v113);
      end;
      p85([]);
      Exit(v113.V.Clone);
    end;
    function p115(const A: array of ICell): ICell; { ForClose }
    var
      v116: ICell;
      v117: ICell;
      v118: ICell;
      v119: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v116:=A[0].V.Clone;
      v117:=A[1].V.Clone;
      v118:=Scalar('INTEGER');
      v119:=Scalar('INTEGER');
      v18.V.Put(AddRange(Scalar('BITSET'),H.Lookup('ForIO.close'),nil));
      if Bool(ArcBinary('<',v116,Num(0)).V.Truth or ArcBinary('>',v116,Num(99)).V.Truth).V.Truth then begin
        v118.V.Put(Num(1));
      end
      else begin
        v118.V.Put(Num(0));
        if ArcBinary('#',v23.V.Item(v116.V.N),Scalar('ADDRESS')).V.Truth then begin
          if ArcBinary('#',H.Lookup('ForIO.exchPar').V.Field('status'),Scalar('ADDRESS')).V.Truth then begin
            if p87([H.Lookup('ForIO.delete'),H.Lookup('ForIO.exchPar').V.Field('status')]).V.Truth then begin
              v119.V.Put(CastTo(Scalar('INTEGER'),H.Call('BIO.UnLink',[H.Call('BIO.CD',[]),v25])));
            end
            else begin
              p53([v23.V.Item(v116.V.N).V.Deref.V.Field('Fn'),v25]);
              v119.V.Put(Builtin('ABS',[H.Call('Streams.Close',[v23.V.Item(v116.V.N).V.Deref.V.Field('STream')])]));
            end;
          end
          else begin
            p53([v23.V.Item(v116.V.N).V.Deref.V.Field('Fn'),v25]);
            v119.V.Put(Builtin('ABS',[H.Call('Streams.Close',[v23.V.Item(v116.V.N).V.Deref.V.Field('STream')])]));
          end;
          H.Call('Heap.DEALLOCATE',[v23.V.Item(v116.V.N),Builtin('SIZE',[ArcRecord(['Fn','STATE','Iostat','Recl','NextRec','STream'],[Scalar('ADDRESS'),Scalar('BITSET'),Scalar('ADDRESS'),Scalar('INTEGER'),Scalar('INTEGER'),H.NewValue('Streams.Stream')])])]);
        end
        else begin
          v118.V.Put(Num(5));
        end;
      end;
      if Bool(ArcBinary('>',v119,Num(0)).V.Truth or ArcBinary('#',v118,Num(0)).V.Truth).V.Truth then begin
        v118.V.Put(ArcBinary('+',ArcBinary('*',Builtin('ABS',[v119]),Num(512)),v118));
      end;
      if ArcBinary('#',v117,Scalar('ADDRESS')).V.Truth then begin
        StoreValue(v117.V.Deref,v118);
      end;
      p85([]);
      Exit(v118.V.Clone);
    end;
    function p120(const A: array of ICell): ICell; { ForRewind }
    var
      v121: ICell;
      v122: ICell;
      v123: ICell;
      v124: ICell;
      tmp125: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v121:=A[0].V.Clone;
      v122:=A[1].V.Clone;
      v123:=Scalar('INTEGER');
      v124:=Scalar('INTEGER');
      v124.V.Put(Num(0));
      v18.V.Put(AddRange(Scalar('BITSET'),H.Lookup('ForIO.rewind'),nil));
      if Bool(ArcBinary('<',v121,Num(0)).V.Truth or ArcBinary('>',v121,Num(99)).V.Truth).V.Truth then begin
        v123.V.Put(Num(1));
      end
      else
      if ArcBinary('=',v23.V.Item(v121.V.N),Scalar('ADDRESS')).V.Truth then begin
        v123.V.Put(Num(5));
      end
      else begin
        v123.V.Put(Num(0));
        tmp125:=v23.V.Item(v121.V.N).V.Deref;
        v124.V.Put(H.Call('Streams.Seek',[ArcField(H,[tmp125],'STream','ForIO.STream'),Num(0),Num(0)]));
        if ArcBinary('>=',v124,Num(0)).V.Truth then begin
          ArcField(H,[tmp125],'NextRec','ForIO.NextRec').V.Put(Num(1));
          v124.V.Put(Num(0));
        end;
      end;
      v123.V.Put(ArcBinary('+',ArcBinary('*',Builtin('ABS',[v124]),Num(512)),v123));
      if ArcBinary('#',v122,Scalar('ADDRESS')).V.Truth then begin
        StoreValue(v122.V.Deref,v123);
      end;
      Exit(v123.V.Clone);
    end;
    function p126(const A: array of ICell): ICell; { ForBackspace }
    var
      v127: ICell;
      v128: ICell;
      v129: ICell;
      v130: ICell;
      v131: ICell;
      v132: ICell;
      tmp133: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v127:=A[0].V.Clone;
      v128:=A[1].V.Clone;
      v129:=Scalar('INTEGER');
      v130:=Scalar('INTEGER');
      v131:=Scalar('CHAR');
      v132:=Scalar('INTEGER');
      v130.V.Put(Num(0));
      v18.V.Put(AddRange(Scalar('BITSET'),H.Lookup('ForIO.backspace'),nil));
      if Bool(ArcBinary('<',v127,Num(0)).V.Truth or ArcBinary('>',v127,Num(99)).V.Truth).V.Truth then begin
        v129.V.Put(Num(1));
      end
      else
      if ArcBinary('=',v23.V.Item(v127.V.N),Scalar('ADDRESS')).V.Truth then begin
        v129.V.Put(Num(5));
      end
      else begin
        v129.V.Put(Num(0));
        tmp133:=v23.V.Item(v127.V.N).V.Deref;
        if ArcBinary('IN',ArcField(H,[tmp133],'formatted','ForIO.formatted'),ArcField(H,[tmp133],'STATE','ForIO.STATE')).V.Truth then begin
          v130.V.Put(H.Call('Streams.Seek',[ArcField(H,[tmp133],'STream','ForIO.STream'),ArcUnary('-',Num(2)),Num(1)]));
          v131.V.Put(H.Call('Streams.GetC',[ArcField(H,[tmp133],'STream','ForIO.STream')]));
          while Bool(ArcBinary('#',v131,H.Lookup('ASCII.NL')).V.Truth and Bool(ArcBinary('>',v130,Num(0)).V.Truth and ArcBinary('#',v131,Character(0)).V.Truth).V.Truth).V.Truth do begin
            ExCheckpoint;
            v130.V.Put(H.Call('Streams.Seek',[ArcField(H,[tmp133],'STream','ForIO.STream'),ArcUnary('-',Num(2)),Num(1)]));
            v131.V.Put(H.Call('Streams.GetC',[ArcField(H,[tmp133],'STream','ForIO.STream')]));
          end;
          if ArcBinary('=',v130,Num(0)).V.Truth then begin
            v130.V.Put(H.Call('Streams.Seek',[ArcField(H,[tmp133],'STream','ForIO.STream'),ArcUnary('-',Num(1)),Num(1)]));
          end;
        end
        else begin
          v130.V.Put(H.Call('Streams.Seek',[ArcField(H,[tmp133],'STream','ForIO.STream'),ArcUnary('-',Num(2)),Num(1)]));
          v132.V.Put(Num(0));
          v130.V.Put(H.Call('Streams.Read',[ArcField(H,[tmp133],'STream','ForIO.STream'),Builtin('ADR',[v132]),Num(2)]));
          v130.V.Put(H.Call('Streams.Seek',[ArcField(H,[tmp133],'STream','ForIO.STream'),ArcUnary('-',v132),Num(1)]));
        end;
        if ArcBinary('IN',ArcField(H,[tmp133],'direct','ForIO.direct'),ArcField(H,[tmp133],'STATE','ForIO.STATE')).V.Truth then begin
          v129.V.Put(Num(6));
        end;
      end;
      if ArcBinary('>',v130,Num(0)).V.Truth then begin
        v130.V.Put(Num(0));
      end;
      v129.V.Put(ArcBinary('+',ArcBinary('*',Builtin('ABS',[v130]),Num(512)),v129));
      if ArcBinary('#',v128,Scalar('ADDRESS')).V.Truth then begin
        StoreValue(v128.V.Deref,v129);
      end;
      Exit(v129.V.Clone);
    end;
    function p134(const A: array of ICell): ICell; { EndFile }
    var
      v135: ICell;
      v136: ICell;
      v137: ICell;
      v138: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v135:=A[0].V.Clone;
      v136:=A[1].V.Clone;
      v137:=Scalar('INTEGER');
      v138:=Scalar('INTEGER');
      v138.V.Put(Num(0));
      v18.V.Put(AddRange(Scalar('BITSET'),H.Lookup('ForIO.endfile'),nil));
      if Bool(ArcBinary('<',v135,Num(0)).V.Truth or ArcBinary('>',v135,Num(99)).V.Truth).V.Truth then begin
        v137.V.Put(Num(1));
      end
      else
      if ArcBinary('=',v23.V.Item(v135.V.N),Scalar('ADDRESS')).V.Truth then begin
        v137.V.Put(Num(5));
      end
      else begin
        v137.V.Put(Num(0));
        v138.V.Put(H.Call('Streams.Seek',[v23.V.Item(v135.V.N).V.Deref.V.Field('STream'),Num(0),Num(1)]));
        if ArcBinary('>',v138,Num(0)).V.Truth then begin
        end;
      end;
      if ArcBinary('>',v138,Num(0)).V.Truth then begin
        v138.V.Put(Num(0));
      end;
      v137.V.Put(ArcBinary('+',ArcBinary('*',Builtin('ABS',[v138]),Num(512)),v137));
      if ArcBinary('#',v136,Scalar('ADDRESS')).V.Truth then begin
        StoreValue(v136.V.Deref,v137);
      end;
      Exit(v137.V.Clone);
    end;
    function p139(const A:array of ICell):ICell; forward;
    function p140(const A:array of ICell):ICell; forward;
    function p141(const A: array of ICell): ICell; { getFormat }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('INC',[v13]);
      Exit(CastTo(Scalar('INTEGER'),v26.V.Deref.V.Item(ArcBinary('-',v13,Num(1)).V.N)).V.Clone);
    end;
    function p142(const A: array of ICell): ICell; { putStack }
    var
      v143: ICell;
      v144: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v143:=A[0].V.Clone;
      v144:=A[1].V.Clone;
      v34.V.Item(v33.V.N).V.Put(v143);
      Builtin('INC',[v33]);
      v34.V.Item(v33.V.N).V.Put(v144);
      Builtin('INC',[v33]);
    end;
    function p145(const A: array of ICell): ICell; { getStack }
    var
      v146: ICell;
      v147: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v146:=A[0];
      v147:=A[1];
      if ArcBinary('#',v33,Num(0)).V.Truth then begin
        Builtin('DEC',[v33]);
        v147.V.Put(v34.V.Item(v33.V.N));
        Builtin('DEC',[v33]);
        v146.V.Put(v34.V.Item(v33.V.N));
      end;
    end;
    function p148(const A: array of ICell): ICell; { getSymb }
    var
      v149: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v149:=Scalar('INTEGER');
      if ArcUnary('NOT',v14).V.Truth then begin
        Exit;
      end;
      if ArcBinary('=',v20,Num(0)).V.Truth then begin
        v17.V.Put(p141([]));
        if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),v17)).V.Truth then begin
          v17.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('-',CastTo(Scalar('BITSET'),v17),AddRange(Scalar('BITSET'),Num(7),nil))));
          v20.V.Put(CastTo(Scalar('INTEGER'),p141([])));
          Builtin('DEC',[v20]);
        end;
        if ArcBinary('=',v17,Num(2)).V.Truth then begin
          p142([v13,v20]);
          v20.V.Put(Num(0));
          p148([]);
          Exit;
        end
        else
        if ArcBinary('=',v17,Num(3)).V.Truth then begin
          p145([v149,v20]);
          if ArcBinary('#',v20,Num(0)).V.Truth then begin
            v13.V.Put(v149);
            Builtin('DEC',[v20]);
            p142([v13,v20]);
            v20.V.Put(Num(0));
          end;
          p148([]);
          Exit;
        end;
      end
      else begin
        Builtin('DEC',[v20]);
      end;
    end;
    function p150(const A: array of ICell): ICell; { PeekLogic }
    var
      v151: ICell;
      v152: ICell;
      v153: ICell;
      v154: ICell;
      v155: ICell;
      v156: ICell;
      v157: ICell;
      v158: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v151:=A[0];
      v152:=A[1].V.Clone;
      v153:=A[2].V.Clone;
      v154:=Scalar('BOOLEAN');
      v155:=Scalar('BOOLEAN');
      v156:=Scalar('INTEGER');
      v157:=Scalar('CHAR');
      v158:=Scalar('CHAR');
      if ArcBinary('>',v153,Num(0)).V.Truth then begin
        v156.V.Put(ArcBinary('-',v21,v15));
        if ArcBinary('>=',v156,v153).V.Truth then begin
          v156.V.Put(ArcBinary('+',v15,v153));
        end
        else begin
          v156.V.Put(v21);
        end;
        v158.V.Put(v19.V.Item(v156.V.N));
        v19.V.Item(v156.V.N).V.Put(Character(0));
      end;
      v157.V.Put(v19.V.Item(v152.V.N));
      while ArcBinary('=',v157,TextValue(#32)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v152]);
        v157.V.Put(v19.V.Item(v152.V.N));
      end;
      if ArcBinary('=',v157,Character(0)).V.Truth then begin
        v30.V.Put(Num(11));
      end
      else begin
        if Bool(Bool(Bool(ArcBinary('=',v157,TextValue(#84)).V.Truth or Bool(ArcBinary('=',v157,TextValue(#46)).V.Truth and ArcBinary('=',v19.V.Item(ArcBinary('+',v152,Num(1)).V.N),TextValue(#84)).V.Truth).V.Truth).V.Truth or ArcBinary('=',v157,TextValue(#116)).V.Truth).V.Truth or Bool(ArcBinary('=',v157,TextValue(#46)).V.Truth and ArcBinary('=',v19.V.Item(ArcBinary('+',v152,Num(1)).V.N),TextValue(#116)).V.Truth).V.Truth).V.Truth then begin
          v151.V.Put(Bool(True));
        end
        else
        if Bool(Bool(Bool(ArcBinary('=',v157,TextValue(#70)).V.Truth or Bool(ArcBinary('=',v157,TextValue(#46)).V.Truth and ArcBinary('=',v19.V.Item(ArcBinary('+',v152,Num(1)).V.N),TextValue(#70)).V.Truth).V.Truth).V.Truth or ArcBinary('=',v157,TextValue(#102)).V.Truth).V.Truth or Bool(ArcBinary('=',v157,TextValue(#46)).V.Truth and ArcBinary('=',v19.V.Item(ArcBinary('+',v152,Num(1)).V.N),TextValue(#102)).V.Truth).V.Truth).V.Truth then begin
          v151.V.Put(Bool(False));
        end
        else begin
          v30.V.Put(Num(11));
        end;
      end;
      if ArcBinary('>',v153,Num(0)).V.Truth then begin
        v19.V.Item(v156.V.N).V.Put(v158);
        v152.V.Put(v156);
      end
      else
      if ArcBinary('#',v30,Num(0)).V.Truth then begin
      end
      else begin
        while Bool(Bool(ArcBinary('#',v19.V.Item(v152.V.N),TextValue(#32)).V.Truth and ArcBinary('<',v152,v21).V.Truth).V.Truth and ArcBinary('#',v19.V.Item(v152.V.N),TextValue(#44)).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v152]);
        end;
      end;
      Exit(v152.V.Clone);
    end;
    function p159(const A: array of ICell): ICell; { getNumber }
    var
      v160: ICell;
      v161: ICell;
      v162: ICell;
      v163: ICell;
      v164: ICell;
      v165: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v160:=A[0];
      v161:=A[1].V.Clone;
      v162:=A[2].V.Clone;
      v163:=Scalar('INTEGER');
      v164:=Scalar('INTEGER');
      v165:=Scalar('CHAR');
      if ArcBinary('<=',v161,Num(0)).V.Truth then begin
        if v162.V.Truth then begin
          v164.V.Put(H.Call('Image.PeekNum',[v19,v15,v160]));
        end
        else begin
          v164.V.Put(H.Call('Image.PeekReal',[v19,v15,v160]));
        end;
      end
      else begin
        v163.V.Put(ArcBinary('-',v21,v15));
        if ArcBinary('>=',v163,v161).V.Truth then begin
          v163.V.Put(ArcBinary('+',v15,v161));
        end
        else begin
          v163.V.Put(v21);
        end;
        v165.V.Put(v19.V.Item(v163.V.N));
        v19.V.Item(v163.V.N).V.Put(Character(0));
        if v162.V.Truth then begin
          v164.V.Put(H.Call('Image.PeekNum',[v19,v15,v160]));
        end
        else begin
          v164.V.Put(H.Call('Image.PeekReal',[v19,v15,v160]));
        end;
        v19.V.Item(v163.V.N).V.Put(v165);
      end;
      if ArcBinary('>=',v164,Num(0)).V.Truth then begin
        v15.V.Put(v164);
      end
      else begin
        v30.V.Put(Num(11));
      end;
    end;
    function p166(const A: array of ICell): ICell; { getVal }
    var
      v167: ICell;
      v168: ICell;
      v169: ICell;
      v170: ICell;
      v171: ICell;
      v172: ICell;
      v173: ICell;
      v174: ICell;
      v175: ICell;
      v176: ICell;
      v177: ICell;
      v178: ICell;
      v179: ICell;
      v180: ICell;
      tmp181: ICell;
      tmp182: Integer;
      tmp183: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v167:=A[0].V.Clone;
      v168:=Scalar('INTEGER');
      v169:=Scalar('INTEGER');
      v170:=Scalar('INTEGER');
      v171:=Scalar('INTEGER');
      v172:=Scalar('INTEGER');
      v173:=Scalar('BOOLEAN');
      v174:=Scalar('BOOLEAN');
      v175:=Scalar('BOOLEAN');
      v176:=Scalar('INTEGER');
      v177:=Scalar('ADDRESS');
      v178:=Scalar('ADDRESS');
      v179:=Scalar('WORD');
      v180:=Scalar('ADDRESS');
      v173.V.Put(Bool(True));
      p148([]);
      if Bool(v14.V.Truth and ArcBinary('IN',v17,AddRange(Scalar('BITSET'),Num(6),Num(18))).V.Truth).V.Truth then begin
        v14.V.Put(Bool(False));
        Exit(CastTo(Scalar('BOOLEAN'),Num(256)).V.Clone);
      end;
      v176.V.Put(v13);
      tmp181 := v17.V.Clone;
      if Matches(tmp181,Num(1),nil) then begin
        v28.V.Put(v13);
      end else
      if Matches(tmp181,Num(6),nil) then begin
        v13.V.Put(v28);
        p139([]);
        v14.V.Put(Bool(True));
        v173.V.Put(p166([v167]));
        v173.V.Put(p166([v167]));
      end else
      if Matches(tmp181,Num(4),nil) then begin
        p139([]);
      end else
      if Matches(tmp181,Num(18),nil) then begin
        v14.V.Put(Bool(True));
        v173.V.Put(p166([v167]));
        v173.V.Put(p166([v167]));
      end else
      if Matches(tmp181,Num(7),nil) then begin
        v168.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        p159([v179,v168,Bool(True)]);
        v180.V.Put(v167);
        StoreValue(v180.V.Deref,v179);
      end else
      if Matches(tmp181,Num(5),nil) then begin
      end else
      if Matches(tmp181,Num(8),nil) or Matches(tmp181,Num(9),nil) or Matches(tmp181,Num(10),nil) or Matches(tmp181,Num(13),nil) or Matches(tmp181,Num(12),nil) then begin
        v168.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        v169.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        if ArcBinary('=',v17,Num(8)).V.Truth then begin
          v175.V.Put(Bool(True));
        end
        else begin
          v175.V.Put(Bool(False));
        end;
        p159([v179,v168,v175]);
        v180.V.Put(v167);
        StoreValue(v180.V.Deref,v179);
      end else
      if Matches(tmp181,Num(11),nil) or Matches(tmp181,Num(14),nil) then begin
        v168.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        v169.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        v171.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        p159([v179,v168,Bool(False)]);
        v180.V.Put(v167);
        StoreValue(v180.V.Deref,v179);
      end else
      if Matches(tmp181,Num(15),nil) then begin
        v168.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        v15.V.Put(p150([v173,v15,v168]));
        v180.V.Put(v167);
        StoreValue(v180.V.Deref,CastTo(Scalar('WORD'),v173));
      end else
      if Matches(tmp181,Num(19),nil) then begin
        v168.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        Builtin('INC',[v15,v168]);
        while ArcBinary('>',v168,Num(0)).V.Truth do begin
          ExCheckpoint;
          v171.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        end;
      end else
      if Matches(tmp181,Num(16),nil) or Matches(tmp181,Num(17),nil) then begin
        p40([v167,v178,v172,v169]);
        if ArcBinary('=',v17,Num(17)).V.Truth then begin
          v168.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        end
        else begin
          v168.V.Put(v169);
        end;
        if ArcBinary('>',ArcBinary('+',v15,v168),v21).V.Truth then begin
          v168.V.Put(ArcBinary('-',v21,v15));
        end;
        v170.V.Put(p37([v169,v168]));
        v171.V.Put(Num(0));
        tmp182 := ArcBinary('-',v170,Num(1)).V.N;
        tmp183 := Num(1).V.N;
        while InLoop(v171,tmp182,tmp183) do begin
          ExCheckpoint;
          StoreValue(v178.V.Deref.V.Item(ArcBinary('+',v172,v171).V.N),v19.V.Item(ArcBinary('+',v15,v171).V.N));
          Advance(v171,tmp183);
        end;
        if ArcBinary('>',v169,v168).V.Truth then begin
          v171.V.Put(v170);
          while ArcBinary('<',v171,v169).V.Truth do begin
            ExCheckpoint;
            StoreValue(v178.V.Deref.V.Item(ArcBinary('+',v172,v171).V.N),TextValue(#32));
            Builtin('INC',[v171]);
          end;
        end;
        Builtin('INC',[v15,v168]);
      end else
      if Matches(tmp181,Num(20),nil) then begin
        v15.V.Put(ArcBinary('-',CastTo(Scalar('INTEGER'),p141([])),Num(1)));
        if ArcBinary('<',v15,Num(0)).V.Truth then begin
          v15.V.Put(Num(0));
        end
        else
        if ArcBinary('>',v15,v21).V.Truth then begin
          v15.V.Put(v21);
        end;
      end else
      if Matches(tmp181,Num(21),nil) then begin
        v172.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        Builtin('DEC',[v15,v172]);
        if ArcBinary('<',v15,Num(0)).V.Truth then begin
          v15.V.Put(Num(0));
        end;
      end else
      if Matches(tmp181,Num(22),nil) or Matches(tmp181,Num(23),nil) then begin
        v172.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        Builtin('INC',[v15,v172]);
        if ArcBinary('>',v15,v21).V.Truth then begin
          v15.V.Put(v21);
        end;
      end else
      if Matches(tmp181,Num(24),nil) or Matches(tmp181,Num(25),nil) or Matches(tmp181,Num(26),nil) then begin
      end else
      if Matches(tmp181,Num(27),nil) or Matches(tmp181,Num(28),nil) then begin
      end else
      begin
        v30.V.Put(Num(12));
      end;
      if ArcBinary('>',v20,Num(0)).V.Truth then begin
        v13.V.Put(v176);
      end;
      if Bool(ArcUnary('NOT',ArcBinary('IN',v17,AddRange(Scalar('BITSET'),Num(6),Num(18)))).V.Truth and ArcBinary('=',v30,Num(0)).V.Truth).V.Truth then begin
        v173.V.Put(p166([v167]));
      end;
      Exit(ArcBinary('=',v30,Num(0)).V.Clone);
    end;
    function p184(const A: array of ICell): ICell; { putVal }
    var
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
      v199: ICell;
      tmp200: ICell;
      tmp201: Integer;
      tmp202: Integer;
      tmp203: Integer;
      tmp204: Integer;
      tmp205: Integer;
      tmp206: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v185:=A[0].V.Clone;
      v186:=Scalar('INTEGER');
      v187:=Scalar('INTEGER');
      v188:=Scalar('INTEGER');
      v189:=Scalar('INTEGER');
      v190:=Scalar('INTEGER');
      v191:=Scalar('INTEGER');
      v192:=Scalar('BOOLEAN');
      v193:=Scalar('BOOLEAN');
      v194:=Scalar('BOOLEAN');
      v195:=Scalar('INTEGER');
      v196:=Scalar('REAL');
      v197:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v198:=Scalar('CHAR');
      v199:=Scalar('ADDRESS');
      p148([]);
      if Bool(v14.V.Truth and ArcBinary('IN',v17,AddRange(Scalar('BITSET'),Num(6),Num(18))).V.Truth).V.Truth then begin
        v14.V.Put(Bool(False));
        Exit(CastTo(Scalar('BOOLEAN'),Num(256)).V.Clone);
      end;
      v195.V.Put(v13);
      tmp200 := v17.V.Clone;
      if Matches(tmp200,Num(1),nil) then begin
        v28.V.Put(v13);
      end else
      if Matches(tmp200,Num(6),nil) then begin
        v13.V.Put(v28);
        p140([]);
        v14.V.Put(Bool(True));
        v192.V.Put(p184([v185]));
        v192.V.Put(p184([v185]));
      end else
      if Matches(tmp200,Num(4),nil) then begin
        p140([]);
      end else
      if Matches(tmp200,Num(18),nil) then begin
        v14.V.Put(Bool(True));
        v192.V.Put(p184([v185]));
        v192.V.Put(p184([v185]));
      end else
      if Matches(tmp200,Num(7),nil) then begin
        v186.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        H.Call('Image.image0',[v197,TextValue(#37#37#37#99#37#100#100),v35,v186]);
        H.Call('Image.image0',[v31,v197,v185]);
        p68([v186]);
      end else
      if Matches(tmp200,Num(5),nil) then begin
      end else
      if Matches(tmp200,Num(8),nil) then begin
        v186.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        v189.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        H.Call('Strings.Str0',[v31]);
        v188.V.Put(Num(0));
        tmp201 := ArcBinary('-',ArcBinary('-',v186,v189),Num(1)).V.N;
        tmp202 := Num(1).V.N;
        while InLoop(v188,tmp201,tmp202) do begin
          ExCheckpoint;
          H.Call('Strings.App',[v31,TextValue(#32)]);
          Advance(v188,tmp202);
        end;
        H.Call('Image.image0',[v197,TextValue(#37#37#36#37#100#100),v189]);
        H.Call('Image.image',[v31,v197,v185]);
        p68([v186]);
      end else
      if Matches(tmp200,Num(9),nil) or Matches(tmp200,Num(10),nil) or Matches(tmp200,Num(12),nil) then begin
        if ArcBinary('=',v17,Num(9)).V.Truth then begin
          v198.V.Put(TextValue(#102));
        end
        else begin
          v198.V.Put(TextValue(#101));
        end;
        v186.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        v187.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        H.Call('Image.image0',[v197,TextValue(#37#37#37#99#37#100#46#37#100#37#99),v35,v186,v187,v198]);
        H.Call('Image.image0',[v31,v197,v185]);
        p68([v186]);
      end else
      if Matches(tmp200,Num(13),nil) then begin
        v186.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        v187.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        v196.V.Put(ArcReal(0.1));
        v190.V.Put(Num(0));
        while Bool(ArcBinary('>=',CastTo(Scalar('REAL'),v185),v196).V.Truth and ArcBinary('<',v190,v187).V.Truth).V.Truth do begin
          ExCheckpoint;
          v196.V.Put(ArcBinary('*',v196,ArcReal(10.0)));
          Builtin('INC',[v190]);
        end;
        if Bool(ArcBinary('#',v190,Num(0)).V.Truth and ArcBinary('<',v190,v187).V.Truth).V.Truth then begin
          H.Call('Image.image0',[v197,TextValue(#37#37#37#99#37#100#46#37#100#102),v35,ArcBinary('-',v186,Num(4)),ArcBinary('-',ArcBinary('-',v187,v190),Num(1))]);
          H.Call('Strings.AppStr',[v197,TextValue(#32#32#32#32)]);
        end
        else begin
          H.Call('Image.image0',[v197,TextValue(#37#37#37#99#37#100#46#37#100#101),v35,v186,v187]);
        end;
        H.Call('Image.image0',[v31,v197,v185]);
        p68([v186]);
      end else
      if Matches(tmp200,Num(11),nil) or Matches(tmp200,Num(14),nil) then begin
        v186.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        v187.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        v188.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        v198.V.Put(TextValue(#101));
        H.Call('Image.image0',[v197,TextValue(#37#37#37#99#37#100#46#37#100#37#99),v35,v186,v187,v198]);
        H.Call('Image.image0',[v31,v197,v185]);
        p68([v186]);
      end else
      if Matches(tmp200,Num(15),nil) then begin
        v186.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        v190.V.Put(Num(0));
        H.Call('Strings.Str0',[v31]);
        while ArcBinary('<',v190,ArcBinary('-',v186,Num(1))).V.Truth do begin
          ExCheckpoint;
          H.Call('Strings.App',[v31,TextValue(#32)]);
          Builtin('INC',[v190]);
        end;
        if ArcBinary('=',CastTo(Scalar('BOOLEAN'),v185),Bool(False)).V.Truth then begin
          v198.V.Put(TextValue(#70));
        end
        else begin
          v198.V.Put(TextValue(#84));
        end;
        H.Call('Strings.App',[v31,v198]);
        p68([v186]);
      end else
      if Matches(tmp200,Num(19),nil) then begin
        v186.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        H.Call('Strings.Str0',[v31]);
        v190.V.Put(Num(0));
        tmp203 := ArcBinary('-',v186,Num(1)).V.N;
        tmp204 := Num(1).V.N;
        while InLoop(v190,tmp203,tmp204) do begin
          ExCheckpoint;
          H.Call('Strings.App',[v31,CastTo(Scalar('CHAR'),p141([]))]);
          Advance(v190,tmp204);
        end;
        p73([v186]);
      end else
      if Matches(tmp200,Num(16),nil) then begin
        p40([v185,v199,v190,v187]);
        v188.V.Put(Num(0));
        H.Call('Strings.Str0',[v31]);
        while ArcBinary('<',v188,v187).V.Truth do begin
          ExCheckpoint;
          H.Call('Strings.App',[v31,v199.V.Deref.V.Item(v190.V.N)]);
          Builtin('INC',[v190]);
          Builtin('INC',[v188]);
        end;
        p73([v187]);
      end else
      if Matches(tmp200,Num(17),nil) then begin
        v186.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        p40([v185,v199,v190,v187]);
        v191.V.Put(p37([v187,v186]));
        v188.V.Put(Num(0));
        H.Call('Strings.Str0',[v31]);
        if ArcBinary('>',v186,v187).V.Truth then begin
          while ArcBinary('<',v188,ArcBinary('-',v186,v187)).V.Truth do begin
            ExCheckpoint;
            H.Call('Strings.App',[v31,TextValue(#32)]);
            Builtin('INC',[v188]);
          end;
        end;
        while ArcBinary('<',v188,v186).V.Truth do begin
          ExCheckpoint;
          H.Call('Strings.App',[v31,v199.V.Deref.V.Item(v190.V.N)]);
          Builtin('INC',[v190]);
          Builtin('INC',[v188]);
        end;
        p73([v186]);
      end else
      if Matches(tmp200,Num(20),nil) then begin
        v190.V.Put(ArcBinary('-',CastTo(Scalar('INTEGER'),p141([])),Num(1)));
        p78([v190,Bool(False)]);
      end else
      if Matches(tmp200,Num(21),nil) then begin
        v190.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        p78([ArcUnary('-',v190),Bool(True)]);
      end else
      if Matches(tmp200,Num(22),nil) then begin
        v190.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        p78([v190,Bool(True)]);
      end else
      if Matches(tmp200,Num(23),nil) then begin
        v186.V.Put(CastTo(Scalar('INTEGER'),p141([])));
        H.Call('Strings.Str0',[v31]);
        v190.V.Put(Num(0));
        tmp205 := ArcBinary('-',v186,Num(1)).V.N;
        tmp206 := Num(1).V.N;
        while InLoop(v190,tmp205,tmp206) do begin
          ExCheckpoint;
          H.Call('Strings.App',[v31,TextValue(#32)]);
          Advance(v190,tmp206);
        end;
        p73([v186]);
      end else
      if Matches(tmp200,Num(25),nil) then begin
        v35.V.Put(TextValue(#43));
      end else
      if Matches(tmp200,Num(24),nil) or Matches(tmp200,Num(26),nil) then begin
        v35.V.Put(TextValue(#32));
      end else
      if Matches(tmp200,Num(27),nil) or Matches(tmp200,Num(28),nil) then begin
      end else
      begin
        v30.V.Put(Num(12));
      end;
      if ArcBinary('>',v20,Num(0)).V.Truth then begin
        v13.V.Put(v195);
      end;
      if Bool(ArcUnary('NOT',ArcBinary('IN',v17,AddRange(Scalar('BITSET'),Num(6),Num(18)))).V.Truth and ArcBinary('#',v30,Num(12)).V.Truth).V.Truth then begin
        v192.V.Put(p184([v185]));
      end;
      Exit(ArcBinary('=',v30,Num(0)).V.Clone);
    end;
    function p207(const A: array of ICell): ICell; { delim }
    var
      v208: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v208:=Scalar('INTEGER');
      v208.V.Put(v15);
      while Bool(ArcBinary('<',v208,v21).V.Truth and Bool(ArcBinary('=',v19.V.Item(v208.V.N),TextValue(#32)).V.Truth or ArcBinary('=',v19.V.Item(v208.V.N),Character(9)).V.Truth).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v208]);
      end;
      if Bool(ArcBinary('>=',v208,v21).V.Truth or ArcBinary('=',v19.V.Item(v208.V.N),Character(0)).V.Truth).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v15.V.Put(v208);
      Exit(Bool(True).V.Clone);
    end;
    function p209(const A: array of ICell): ICell; { freeForm }
    var
      v210: ICell;
      v211: ICell;
      v212: ICell;
      v213: ICell;
      v214: ICell;
      v215: ICell;
      v216: ICell;
      v217: ICell;
      v218: ICell;
      v219: ICell;
      v220: ICell;
      v221: ICell;
      tmp222: Integer;
      tmp223: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v210:=A[0].V.Clone;
      v211:=A[1].V.Clone;
      v212:=Scalar('INTEGER');
      v213:=Scalar('INTEGER');
      v214:=Scalar('INTEGER');
      v215:=Scalar('INTEGER');
      v216:=Scalar('CHAR');
      v217:=Scalar('ADDRESS');
      v218:=Scalar('REAL');
      v219:=Scalar('INTEGER');
      v220:=Scalar('INTEGER');
      v221:=Scalar('BOOLEAN');
      if ArcBinary('IN',H.Lookup('ForIO.slsh'),v18).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      if Bool(ArcBinary('IN',H.Lookup('ForIO.const'),v18).V.Truth and ArcBinary('#',v20,Num(0)).V.Truth).V.Truth then begin
        Builtin('DEC',[v20]);
        if ArcBinary('IN',H.Lookup('ForIO.nul'),v18).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        if Bool(ArcBinary('IN',H.Lookup('ForIO.text'),v18).V.Truth and ArcBinary('=',v210,TextValue(#84)).V.Truth).V.Truth then begin
          p40([v211,v217,v219,v220]);
          v212.V.Put(CastTo(Scalar('INTEGER'),v31.V.Item(Builtin('HIGH',[v31]).V.N)));
          v212.V.Put(p37([v212,v220]));
          v214.V.Put(Num(0));
          tmp222 := ArcBinary('-',v212,Num(1)).V.N;
          tmp223 := Num(1).V.N;
          while InLoop(v214,tmp222,tmp223) do begin
            ExCheckpoint;
            StoreValue(v217.V.Deref.V.Item(v219.V.N),v31.V.Item(v214.V.N));
            Builtin('INC',[v219]);
            Advance(v214,tmp223);
          end;
        end
        else
        if Bool(ArcBinary('=',v210,TextValue(#73)).V.Truth and Bool(ArcBinary('IN',H.Lookup('ForIO.int'),v18).V.Truth or ArcBinary('IN',H.Lookup('ForIO.real'),v18).V.Truth).V.Truth).V.Truth then begin
          StoreValue(v211.V.Deref,v32);
          if ArcBinary('IN',H.Lookup('ForIO.real'),v18).V.Truth then begin
            StoreValue(v211.V.Deref,H.Call('ForIO.FLOAT',[CastTo(Scalar('INTEGER'),v32)]));
          end;
        end
        else
        if Bool(ArcBinary('=',v210,TextValue(#82)).V.Truth and Bool(ArcBinary('IN',H.Lookup('ForIO.int'),v18).V.Truth or ArcBinary('IN',H.Lookup('ForIO.real'),v18).V.Truth).V.Truth).V.Truth then begin
          StoreValue(v211.V.Deref,v32);
          if ArcBinary('IN',H.Lookup('ForIO.int'),v18).V.Truth then begin
            StoreValue(v211.V.Deref,H.Call('ForIO.TRUNC',[CastTo(Scalar('REAL'),v32)]));
          end;
        end
        else
        if Bool(ArcBinary('=',v210,TextValue(#76)).V.Truth and ArcBinary('IN',H.Lookup('ForIO.logic'),v18).V.Truth).V.Truth then begin
          StoreValue(v211.V.Deref,v32);
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
        if ArcBinary('=',v20,Num(0)).V.Truth then begin
          v18.V.Put(ArcBinary('-',v18,AddRange(Scalar('BITSET'),H.Lookup('ForIO.const'),H.Lookup('ForIO.nul'))));
        end;
        Exit(Bool(True).V.Clone);
      end;
      if ArcUnary('NOT',p207([])).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v216.V.Put(v19.V.Item(v15.V.N));
      v214.V.Put(v15);
      if ArcBinary('=',v216,TextValue(#44)).V.Truth then begin
        v15.V.Put(ArcBinary('+',v214,Num(1)));
        Exit(Bool(True).V.Clone);
      end
      else
      if ArcBinary('=',v216,TextValue(#47)).V.Truth then begin
        Builtin('INCL',[v18,H.Lookup('ForIO.slsh')]);
        Exit(Bool(True).V.Clone);
      end;
      v212.V.Put(v214);
      v214.V.Put(H.Call('Image.PeekNum',[v19,v214,v215]));
      if ArcBinary('>',v214,Num(0)).V.Truth then begin
        if ArcBinary('=',v19.V.Item(v214.V.N),TextValue(#42)).V.Truth then begin
          Builtin('INC',[v214]);
          v20.V.Put(ArcBinary('-',v215,Num(1)));
          Builtin('INCL',[v18,H.Lookup('ForIO.const')]);
          if Bool(ArcBinary('=',v19.V.Item(v214.V.N),TextValue(#32)).V.Truth or ArcBinary('=',v19.V.Item(v214.V.N),TextValue(#44)).V.Truth).V.Truth then begin
            Builtin('INCL',[v18,H.Lookup('ForIO.nul')]);
          end
          else begin
            if ArcBinary('=',v210,TextValue(#73)).V.Truth then begin
              v214.V.Put(H.Call('Image.PeekNum',[v19,v214,v32]));
              Builtin('INCL',[v18,H.Lookup('ForIO.int')]);
              StoreValue(v211.V.Deref,v32);
            end
            else
            if ArcBinary('=',v210,TextValue(#82)).V.Truth then begin
              v214.V.Put(H.Call('Image.PeekReal',[v19,v214,v32]));
              Builtin('INCL',[v18,H.Lookup('ForIO.real')]);
              StoreValue(v211.V.Deref,v32);
            end
            else
            if ArcBinary('=',v210,TextValue(#76)).V.Truth then begin
              v214.V.Put(p150([v32,v214,Num(0)]));
              Builtin('INCL',[v18,H.Lookup('ForIO.logic')]);
            end
            else begin
              v216.V.Put(v19.V.Item(v214.V.N));
              if Bool(ArcBinary('=',v216,TextValue(#39)).V.Truth or ArcBinary('=',v216,TextValue(#34)).V.Truth).V.Truth then begin
                Builtin('INC',[v214]);
                v213.V.Put(Num(0));
                while True do begin
                  ExCheckpoint;
                  if ArcBinary('>=',v213,Builtin('HIGH',[v31])).V.Truth then begin
                    Exit(Bool(False).V.Clone);
                  end;
                  if ArcBinary('#',v19.V.Item(v214.V.N),v216).V.Truth then begin
                    v31.V.Item(v213.V.N).V.Put(v19.V.Item(v214.V.N));
                    Builtin('INC',[v214]);
                  end
                  else
                  if ArcBinary('=',v19.V.Item(ArcBinary('+',v214,Num(1)).V.N),v216).V.Truth then begin
                    v31.V.Item(v213.V.N).V.Put(v19.V.Item(v214.V.N));
                    Builtin('INC',[v214,Num(2)]);
                  end
                  else begin
                    v31.V.Item(Builtin('HIGH',[v31]).V.N).V.Put(CastTo(Scalar('CHAR'),v213));
                    Builtin('INC',[v214]);
                    Break;
                  end;
                  Builtin('INC',[v213]);
                end;
                Builtin('INCL',[v18,H.Lookup('ForIO.text')]);
                Builtin('INC',[v20]);
                v221.V.Put(p209([v210,v211]));
              end
              else begin
                Exit(Bool(False).V.Clone);
              end;
            end;
          end;
        end
        else
        if ArcBinary('=',v210,TextValue(#73)).V.Truth then begin
          if Bool(ArcBinary('=',v19.V.Item(v214.V.N),TextValue(#69)).V.Truth or ArcBinary('=',v19.V.Item(v214.V.N),TextValue(#46)).V.Truth).V.Truth then begin
            v214.V.Put(H.Call('Image.PeekReal',[v19,v212,v218]));
            StoreValue(v211.V.Deref,H.Call('ForIO.TRUNC',[v218]));
          end
          else begin
            StoreValue(v211.V.Deref,v215);
          end;
        end
        else
        if ArcBinary('=',v210,TextValue(#82)).V.Truth then begin
          v214.V.Put(H.Call('Image.PeekReal',[v19,v212,v211.V.Deref]));
        end;
      end
      else
      if ArcBinary('=',v210,TextValue(#82)).V.Truth then begin
        v214.V.Put(H.Call('Image.PeekReal',[v19,v212,v211.V.Deref]));
      end
      else
      if ArcBinary('=',v210,TextValue(#84)).V.Truth then begin
        v214.V.Put(v212);
        v216.V.Put(v19.V.Item(v214.V.N));
        if Bool(ArcBinary('=',v216,TextValue(#39)).V.Truth or ArcBinary('=',v216,TextValue(#34)).V.Truth).V.Truth then begin
          Builtin('INC',[v214]);
          p40([v211,v217,v219,v220]);
          v213.V.Put(Num(0));
          while True do begin
            ExCheckpoint;
            if ArcBinary('>=',v213,v220).V.Truth then begin
              Exit(Bool(False).V.Clone);
            end;
            if ArcBinary('#',v19.V.Item(v214.V.N),v216).V.Truth then begin
              StoreValue(v217.V.Deref.V.Item(v219.V.N),v19.V.Item(v214.V.N));
              Builtin('INC',[v214]);
            end
            else
            if ArcBinary('=',v19.V.Item(ArcBinary('+',v214,Num(1)).V.N),v216).V.Truth then begin
              StoreValue(v217.V.Deref.V.Item(v219.V.N),v19.V.Item(v214.V.N));
              Builtin('INC',[v214,Num(2)]);
            end
            else begin
              Builtin('INC',[v214]);
              Break;
            end;
            Builtin('INC',[v219]);
            Builtin('INC',[v213]);
          end;
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
      end
      else
      if ArcBinary('=',v210,TextValue(#76)).V.Truth then begin
        v214.V.Put(p150([v211.V.Deref,v212,Num(0)]));
      end
      else begin
        Exit(Bool(False).V.Clone);
      end;
      if ArcBinary('<',v214,Num(0)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if Bool(ArcBinary('=',v19.V.Item(v214.V.N),TextValue(#46)).V.Truth or ArcBinary('=',v19.V.Item(v214.V.N),TextValue(#69)).V.Truth).V.Truth then begin
        repeat
          ExCheckpoint;
          v216.V.Put(v19.V.Item(v214.V.N));
          Builtin('INC',[v214]);
        until Bool(ArcBinary('=',v216,TextValue(#32)).V.Truth or ArcBinary('=',v216,TextValue(#44)).V.Truth).V.Truth;
        Builtin('DEC',[v214]);
      end;
      v15.V.Put(v214);
      v221.V.Put(p207([]));
      if ArcBinary('=',v19.V.Item(v15.V.N),TextValue(#44)).V.Truth then begin
        Builtin('INC',[v15]);
      end;
      Exit(ArcBinary('<=',v15,v21).V.Clone);
    end;
    function p224(const A: array of ICell): ICell; { InputIRLT }
    var
      v225: ICell;
      v226: ICell;
      v227: ICell;
      v228: ICell;
      v229: ICell;
      v230: ICell;
      v231: ICell;
      v232: ICell;
      tmp233: Integer;
      tmp234: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v225:=A[0].V.Clone;
      v226:=A[1].V.Clone;
      v227:=Scalar('INTEGER');
      v228:=Scalar('BOOLEAN');
      v229:=Scalar('ADDRESS');
      v230:=Scalar('INTEGER');
      v231:=Scalar('INTEGER');
      v232:=Scalar('INTEGER');
      if ArcBinary('#',v30,Num(0)).V.Truth then begin
        Exit;
      end;
      if ArcBinary('IN',H.Lookup('ForIO.freeformat'),v18).V.Truth then begin
        v228.V.Put(p209([v225,v226]));
      end
      else
      if ArcBinary('IN',H.Lookup('ForIO.formatted'),v18).V.Truth then begin
        v228.V.Put(p166([v226]));
        v14.V.Put(Bool(True));
        v228.V.Put(p166([Builtin('ADR',[v227])]));
      end
      else begin
        if ArcBinary('=',v225,TextValue(#84)).V.Truth then begin
          p40([v226,v229,v230,v231]);
          v232.V.Put(ArcBinary('-',ArcBinary('+',v230,v231),Num(1)));
        end
        else begin
          v229.V.Put(v226);
          v231.V.Put(Num(4));
          v230.V.Put(Num(0));
          v232.V.Put(Num(3));
        end;
        if ArcBinary('>',ArcBinary('+',v15,v231),v21).V.Truth then begin
          v30.V.Put(Num(9));
        end
        else begin
          v227.V.Put(v230);
          tmp233 := v232.V.N;
          tmp234 := Num(1).V.N;
          while InLoop(v227,tmp233,tmp234) do begin
            ExCheckpoint;
            StoreValue(v229.V.Deref.V.Item(v227.V.N),v19.V.Item(v15.V.N));
            Builtin('INC',[v15]);
            Advance(v227,tmp234);
          end;
        end;
      end;
    end;
    function p235(const A: array of ICell): ICell; { OutputIRLT }
    var
      v236: ICell;
      v237: ICell;
      v238: ICell;
      v239: ICell;
      v240: ICell;
      v241: ICell;
      v242: ICell;
      v243: ICell;
      v244: ICell;
      tmp245: Integer;
      tmp246: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v236:=A[0].V.Clone;
      v237:=A[1].V.Clone;
      v238:=Scalar('INTEGER');
      v239:=Scalar('INTEGER');
      v240:=Scalar('CHAR');
      v241:=Scalar('ADDRESS');
      v242:=Scalar('BOOLEAN');
      v243:=Scalar('INTEGER');
      v244:=Scalar('INTEGER');
      if ArcBinary('#',v30,Num(0)).V.Truth then begin
        Exit;
      end;
      if ArcBinary('IN',H.Lookup('ForIO.freeformat'),v18).V.Truth then begin
        if ArcBinary('=',v236,TextValue(#82)).V.Truth then begin
          if ArcBinary('=',CastTo(Scalar('REAL'),v237),ArcReal(0.0)).V.Truth then begin
            H.Call('Image.image0',[v31,TextValue(#37#52#46#49#102#32),v237]);
          end
          else
          if ArcBinary('<',Builtin('ABS',[CastTo(Scalar('REAL'),v237)]),ArcReal(0.1)).V.Truth then begin
            H.Call('Image.image0',[v31,TextValue(#37#101#32),v237]);
          end
          else begin
            H.Call('Image.image0',[v31,TextValue(#37#103#32),v237]);
          end;
        end
        else
        if ArcBinary('=',v236,TextValue(#73)).V.Truth then begin
          H.Call('Image.image0',[v31,TextValue(#37#100#32),v237]);
        end
        else
        if ArcBinary('=',v236,TextValue(#84)).V.Truth then begin
          p60([v237,v31]);
          v238.V.Put(H.Call('Strings.Len',[v31]));
          if ArcBinary('<',v238,Builtin('HIGH',[v31])).V.Truth then begin
            v31.V.Item(v238.V.N).V.Put(TextValue(#32));
            v31.V.Item(ArcBinary('+',v238,Num(1)).V.N).V.Put(Character(0));
          end;
        end
        else begin
          if CastTo(Scalar('BOOLEAN'),v237).V.Truth then begin
            v240.V.Put(TextValue(#84));
          end
          else begin
            v240.V.Put(TextValue(#70));
          end;
          H.Call('Image.image0',[v31,TextValue(#37#99#32),v240]);
        end;
        v238.V.Put(H.Call('Strings.Len',[v31]));
        p68([v238]);
      end
      else
      if ArcBinary('IN',H.Lookup('ForIO.formatted'),v18).V.Truth then begin
        v242.V.Put(p184([v237]));
        v14.V.Put(Bool(True));
        v242.V.Put(p184([v238]));
      end
      else begin
        if ArcBinary('=',v236,TextValue(#84)).V.Truth then begin
          p40([v237,v241,v243,v244]);
          v239.V.Put(ArcBinary('-',ArcBinary('+',v243,v244),Num(1)));
        end
        else begin
          v241.V.Put(Builtin('ADR',[v237]));
          v244.V.Put(Num(4));
          v243.V.Put(Num(0));
          v239.V.Put(Num(3));
        end;
        if ArcBinary('>',ArcBinary('+',v15,v244),v21).V.Truth then begin
          v30.V.Put(Num(9));
        end
        else begin
          v238.V.Put(v243);
          tmp245 := v239.V.N;
          tmp246 := Num(1).V.N;
          while InLoop(v238,tmp245,tmp246) do begin
            ExCheckpoint;
            v19.V.Item(v15.V.N).V.Put(v241.V.Deref.V.Item(v238.V.N));
            Builtin('INC',[v15]);
            Advance(v238,tmp246);
          end;
        end;
      end;
    end;
    function p247(const A: array of ICell): ICell; { InputIV }
    var
      v248: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v248:=A[0].V.Clone;
      p224([TextValue(#73),v248]);
    end;
    function p249(const A: array of ICell): ICell; { InputIA }
    var
      v250: ICell;
      v251: ICell;
      v252: ICell;
      tmp253: Integer;
      tmp254: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v250:=A[0].V.Clone;
      v251:=A[1].V.Clone;
      v252:=Scalar('INTEGER');
      v252.V.Put(Num(0));
      tmp253 := ArcBinary('-',v251,Num(1)).V.N;
      tmp254 := Num(1).V.N;
      while InLoop(v252,tmp253,tmp254) do begin
        ExCheckpoint;
        p224([TextValue(#73),v250]);
        Builtin('INC',[v250]);
        Advance(v252,tmp254);
      end;
    end;
    function p255(const A: array of ICell): ICell; { InputRA }
    var
      v256: ICell;
      v257: ICell;
      v258: ICell;
      tmp259: Integer;
      tmp260: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v256:=A[0].V.Clone;
      v257:=A[1].V.Clone;
      v258:=Scalar('INTEGER');
      v258.V.Put(Num(0));
      tmp259 := ArcBinary('-',v257,Num(1)).V.N;
      tmp260 := Num(1).V.N;
      while InLoop(v258,tmp259,tmp260) do begin
        ExCheckpoint;
        p224([TextValue(#82),v256]);
        Builtin('INC',[v256]);
        Advance(v258,tmp260);
      end;
    end;
    function p261(const A: array of ICell): ICell; { InputRV }
    var
      v262: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v262:=A[0].V.Clone;
      p224([TextValue(#82),v262]);
    end;
    function p263(const A: array of ICell): ICell; { InputLV }
    var
      v264: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v264:=A[0].V.Clone;
      p224([TextValue(#76),v264]);
    end;
    function p265(const A: array of ICell): ICell; { InputLA }
    var
      v266: ICell;
      v267: ICell;
      v268: ICell;
      tmp269: Integer;
      tmp270: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v266:=A[0].V.Clone;
      v267:=A[1].V.Clone;
      v268:=Scalar('INTEGER');
      v268.V.Put(Num(0));
      tmp269 := ArcBinary('-',v267,Num(1)).V.N;
      tmp270 := Num(1).V.N;
      while InLoop(v268,tmp269,tmp270) do begin
        ExCheckpoint;
        p224([TextValue(#76),v266]);
        Builtin('INC',[v266]);
        Advance(v268,tmp270);
      end;
    end;
    function p271(const A: array of ICell): ICell; { InputCV }
    var
      v272: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v272:=A[0].V.Clone;
      p224([TextValue(#84),v272]);
    end;
    function p273(const A: array of ICell): ICell; { InputCA }
    var
      v274: ICell;
      v275: ICell;
      v276: ICell;
      v277: ICell;
      v278: ICell;
      tmp279: ICell;
      tmp280: Integer;
      tmp281: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v274:=A[0].V.Clone;
      v275:=A[1].V.Clone;
      v276:=Scalar('INTEGER');
      v277:=Scalar('ADDRESS');
      v278:=Scalar('INTEGER');
      v277.V.Put(v274);
      tmp279:=v277.V.Deref;
      v278.V.Put(ArcField(H,[tmp279],'ln','ForIO.ln'));
      v276.V.Put(Num(0));
      tmp280 := ArcBinary('-',v275,Num(1)).V.N;
      tmp281 := Num(1).V.N;
      while InLoop(v276,tmp280,tmp281) do begin
        ExCheckpoint;
        p224([TextValue(#84),v277]);
        Builtin('INC',[ArcField(H,[tmp279],'lo','ForIO.lo'),v278]);
        Advance(v276,tmp281);
      end;
    end;
    function p282(const A: array of ICell): ICell; { OutputIV }
    var
      v283: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v283:=A[0].V.Clone;
      p235([TextValue(#73),v283]);
    end;
    function p284(const A: array of ICell): ICell; { OutputIA }
    var
      v285: ICell;
      v286: ICell;
      v287: ICell;
      tmp288: Integer;
      tmp289: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v285:=A[0].V.Clone;
      v286:=A[1].V.Clone;
      v287:=Scalar('INTEGER');
      v287.V.Put(Num(0));
      tmp288 := ArcBinary('-',v286,Num(1)).V.N;
      tmp289 := Num(1).V.N;
      while InLoop(v287,tmp288,tmp289) do begin
        ExCheckpoint;
        p235([TextValue(#73),v285.V.Deref]);
        Builtin('INC',[v285]);
        Advance(v287,tmp289);
      end;
    end;
    function p290(const A: array of ICell): ICell; { OutputRA }
    var
      v291: ICell;
      v292: ICell;
      v293: ICell;
      tmp294: Integer;
      tmp295: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v291:=A[0].V.Clone;
      v292:=A[1].V.Clone;
      v293:=Scalar('INTEGER');
      v293.V.Put(Num(0));
      tmp294 := ArcBinary('-',v292,Num(1)).V.N;
      tmp295 := Num(1).V.N;
      while InLoop(v293,tmp294,tmp295) do begin
        ExCheckpoint;
        p235([TextValue(#82),v291.V.Deref]);
        Builtin('INC',[v291]);
        Advance(v293,tmp295);
      end;
    end;
    function p296(const A: array of ICell): ICell; { OutputRV }
    var
      v297: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v297:=A[0].V.Clone;
      p235([TextValue(#82),v297]);
    end;
    function p298(const A: array of ICell): ICell; { OutputLA }
    var
      v299: ICell;
      v300: ICell;
      v301: ICell;
      tmp302: Integer;
      tmp303: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v299:=A[0].V.Clone;
      v300:=A[1].V.Clone;
      v301:=Scalar('INTEGER');
      v301.V.Put(Num(0));
      tmp302 := ArcBinary('-',v300,Num(1)).V.N;
      tmp303 := Num(1).V.N;
      while InLoop(v301,tmp302,tmp303) do begin
        ExCheckpoint;
        p235([TextValue(#76),v299.V.Deref]);
        Builtin('INC',[v299]);
        Advance(v301,tmp303);
      end;
    end;
    function p304(const A: array of ICell): ICell; { OutputLV }
    var
      v305: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v305:=A[0].V.Clone;
      p235([TextValue(#76),v305]);
    end;
    function p306(const A: array of ICell): ICell; { OutputCV }
    var
      v307: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v307:=A[0].V.Clone;
      p235([TextValue(#84),v307]);
    end;
    function p308(const A: array of ICell): ICell; { OutputCA }
    var
      v309: ICell;
      v310: ICell;
      v311: ICell;
      v312: ICell;
      v313: ICell;
      tmp314: ICell;
      tmp315: Integer;
      tmp316: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v309:=A[0].V.Clone;
      v310:=A[1].V.Clone;
      v311:=Scalar('INTEGER');
      v312:=Scalar('ADDRESS');
      v313:=Scalar('INTEGER');
      v312.V.Put(v309);
      tmp314:=v312.V.Deref;
      v313.V.Put(ArcField(H,[tmp314],'ln','ForIO.ln'));
      v311.V.Put(Num(0));
      tmp315 := ArcBinary('-',v310,Num(1)).V.N;
      tmp316 := Num(1).V.N;
      while InLoop(v311,tmp315,tmp316) do begin
        ExCheckpoint;
        p235([TextValue(#84),v312]);
        Builtin('INC',[ArcField(H,[tmp314],'lo','ForIO.lo'),v313]);
        Advance(v311,tmp316);
      end;
    end;
    function p139(const A: array of ICell): ICell; { readCarry }
    var
      v317: ICell;
      tmp318: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v317:=Scalar('INTEGER');
      if ArcBinary('IN',H.Lookup('ForIO.sysIO'),v18).V.Truth then begin
        H.Call('Edit.ReadString',[TextValue(#102#55#55#58),v19]);
        v21.V.Put(H.Call('Strings.Len',[v19]));
        v15.V.Put(Num(0));
        H.Call('StdIO.WriteLn',[]);
        Exit;
      end;
      if ArcBinary('IN',H.Lookup('ForIO.internal'),v18).V.Truth then begin
        Exit;
      end;
      tmp318:=v22.V.Deref;
      if ArcBinary('IN',ArcField(H,[tmp318],'seq','ForIO.seq'),v18).V.Truth then begin
        if ArcBinary('IN',ArcField(H,[tmp318],'unformatted','ForIO.unformatted'),v18).V.Truth then begin
          v317.V.Put(H.Call('Streams.Read',[ArcField(H,[tmp318],'STream','ForIO.STream'),Builtin('ADR',[v21]),Num(2)]));
          v317.V.Put(H.Call('Streams.Read',[ArcField(H,[tmp318],'STream','ForIO.STream'),Builtin('ADR',[v19]),ArcBinary('-',v21,Num(4))]));
          v317.V.Put(H.Call('Streams.Read',[ArcField(H,[tmp318],'STream','ForIO.STream'),Builtin('ADR',[v21]),Num(2)]));
          Builtin('DEC',[v21,Num(4)]);
        end
        else begin
          v317.V.Put(H.Call('Streams.GetS',[ArcField(H,[tmp318],'STream','ForIO.STream'),v19]));
          v21.V.Put(v317);
        end;
      end
      else begin
        Builtin('INC',[v22.V.Deref.V.Field('NextRec')]);
        if ArcBinary('IN',ArcField(H,[tmp318],'unformatted','ForIO.unformatted'),v18).V.Truth then begin
          v317.V.Put(H.Call('Streams.Read',[ArcField(H,[tmp318],'STream','ForIO.STream'),Builtin('ADR',[v21]),Num(2)]));
          v317.V.Put(H.Call('Streams.Read',[ArcField(H,[tmp318],'STream','ForIO.STream'),Builtin('ADR',[v19]),ArcBinary('-',v21,Num(4))]));
          v317.V.Put(H.Call('Streams.Read',[ArcField(H,[tmp318],'STream','ForIO.STream'),Builtin('ADR',[v21]),Num(2)]));
          Builtin('DEC',[v21,Num(4)]);
        end
        else begin
          v317.V.Put(H.Call('Streams.GetS',[ArcField(H,[tmp318],'STream','ForIO.STream'),v19]));
          v21.V.Put(ArcBinary('-',v317,Num(1)));
        end;
        if Bool(ArcBinary('>',v317,Num(0)).V.Truth and ArcBinary('#',v21,ArcField(H,[tmp318],'Recl','ForIO.Recl')).V.Truth).V.Truth then begin
          v30.V.Put(Num(8));
        end;
      end;
      v15.V.Put(Num(0));
      if ArcBinary('=',v317,Num(0)).V.Truth then begin
        v30.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),v30),AddRange(Scalar('BITSET'),Num(31),nil))));
      end
      else
      if ArcBinary('<',v317,Num(0)).V.Truth then begin
        v30.V.Put(ArcBinary('*',Builtin('ABS',[v317]),Num(512)));
      end;
    end;
    function p319(const A: array of ICell): ICell; { ReadSF }
    var
      v320: ICell;
      v321: ICell;
      v322: ICell;
      v323: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v320:=A[0].V.Clone;
      v321:=A[1].V.Clone;
      v322:=Scalar('BOOLEAN');
      v323:=Scalar('INTEGER');
      v22.V.Put(Scalar('ADDRESS'));
      v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.read'),nil));
      if ArcBinary('<',v320,Num(0)).V.Truth then begin
        v18.V.Put(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.read'),nil),H.Lookup('ForIO.sysIO'),nil));
      end
      else
      if ArcBinary('>',v320,Num(99)).V.Truth then begin
        v30.V.Put(Num(1));
        Exit;
      end
      else begin
        if ArcBinary('=',v23.V.Item(v320.V.N),Scalar('ADDRESS')).V.Truth then begin
          v30.V.Put(p106([v320]));
          if ArcBinary('#',v30,Num(0)).V.Truth then begin
            Exit;
          end;
        end;
        v22.V.Put(v23.V.Item(v320.V.N));
        if Bool(ArcBinary('IN',H.Lookup('ForIO.unformatted'),v22.V.Deref.V.Field('STATE')).V.Truth or ArcBinary('IN',H.Lookup('ForIO.direct'),v22.V.Deref.V.Field('STATE')).V.Truth).V.Truth then begin
          v30.V.Put(Num(7));
          Exit;
        end;
      end;
      v26.V.Put(v321);
      v28.V.Put(Num(0));
      v13.V.Put(Num(0));
      v14.V.Put(Bool(True));
      v20.V.Put(Num(0));
      p139([]);
      v322.V.Put(p166([Builtin('ADR',[v323])]));
    end;
    function p324(const A: array of ICell): ICell; { ReadSFR }
    var
      v325: ICell;
      v326: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v325:=A[0].V.Clone;
      v326:=A[1].V.Clone;
    end;
    function p327(const A: array of ICell): ICell; { ReadSU }
    var
      v328: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v328:=A[0].V.Clone;
      v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.unformatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.read'),nil));
      if Bool(ArcBinary('<',v328,Num(0)).V.Truth or ArcBinary('>',v328,Num(99)).V.Truth).V.Truth then begin
        v30.V.Put(Num(1));
        Exit;
      end;
      if ArcBinary('=',v23.V.Item(v328.V.N),Scalar('ADDRESS')).V.Truth then begin
        v30.V.Put(p106([v328]));
        v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.read'),nil));
        if ArcBinary('#',v30,Num(0)).V.Truth then begin
          Exit;
        end;
        Builtin('INCL',[v23.V.Item(v328.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.unformatted')]);
        Builtin('EXCL',[v23.V.Item(v328.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.formatted')]);
      end;
      v22.V.Put(v23.V.Item(v328.V.N));
      if Bool(ArcBinary('IN',H.Lookup('ForIO.formatted'),v22.V.Deref.V.Field('STATE')).V.Truth or ArcBinary('IN',H.Lookup('ForIO.direct'),v22.V.Deref.V.Field('STATE')).V.Truth).V.Truth then begin
        v30.V.Put(Num(7));
        Exit;
      end;
      p139([]);
    end;
    function p329(const A: array of ICell): ICell; { ReadSL }
    var
      v330: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v330:=A[0].V.Clone;
      v18.V.Put(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.freeformat'),nil),H.Lookup('ForIO.read'),nil));
      v22.V.Put(Scalar('ADDRESS'));
      if ArcBinary('<',v330,Num(0)).V.Truth then begin
        Builtin('INCL',[v18,H.Lookup('ForIO.sysIO')]);
      end
      else
      if ArcBinary('>',v330,Num(99)).V.Truth then begin
        v30.V.Put(Num(1));
        Exit;
      end
      else begin
        if ArcBinary('=',v23.V.Item(v330.V.N),Scalar('ADDRESS')).V.Truth then begin
          v30.V.Put(p106([v330]));
          v18.V.Put(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.freeformat'),nil),H.Lookup('ForIO.read'),nil));
          if ArcBinary('#',v30,Num(0)).V.Truth then begin
            Exit;
          end;
        end;
        v22.V.Put(v23.V.Item(v330.V.N));
        if Bool(ArcBinary('IN',H.Lookup('ForIO.unformatted'),v22.V.Deref.V.Field('STATE')).V.Truth or ArcBinary('IN',H.Lookup('ForIO.direct'),v22.V.Deref.V.Field('STATE')).V.Truth).V.Truth then begin
          v30.V.Put(Num(7));
          Exit;
        end;
      end;
      p139([]);
    end;
    function p331(const A: array of ICell): ICell; { ReadDF }
    var
      v332: ICell;
      v333: ICell;
      v334: ICell;
      v335: ICell;
      v336: ICell;
      tmp337: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v332:=A[0].V.Clone;
      v333:=A[1].V.Clone;
      v334:=A[2].V.Clone;
      v335:=Scalar('INTEGER');
      v336:=Scalar('BOOLEAN');
      v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.direct'),nil),H.Lookup('ForIO.read'),nil));
      if Bool(ArcBinary('<',v332,Num(0)).V.Truth or ArcBinary('>',v332,Num(99)).V.Truth).V.Truth then begin
        v30.V.Put(Num(1));
        Exit;
      end;
      if ArcBinary('=',v23.V.Item(v332.V.N),Scalar('ADDRESS')).V.Truth then begin
        v30.V.Put(p106([v332]));
        v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.direct'),nil),H.Lookup('ForIO.read'),nil));
        if ArcBinary('#',v30,Num(0)).V.Truth then begin
          Exit;
        end;
        Builtin('INCL',[v23.V.Item(v332.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.direct')]);
        Builtin('EXCL',[v23.V.Item(v332.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.seq')]);
      end;
      v22.V.Put(v23.V.Item(v332.V.N));
      if Bool(ArcBinary('IN',H.Lookup('ForIO.unformatted'),v22.V.Deref.V.Field('STATE')).V.Truth or ArcBinary('IN',H.Lookup('ForIO.seq'),v22.V.Deref.V.Field('STATE')).V.Truth).V.Truth then begin
        v30.V.Put(Num(7));
        Exit;
      end;
      v26.V.Put(v333);
      tmp337:=v22.V.Deref;
      v335.V.Put(H.Call('Streams.Seek',[ArcField(H,[tmp337],'STream','ForIO.STream'),ArcBinary('*',ArcBinary('+',ArcField(H,[tmp337],'Recl','ForIO.Recl'),Num(1)),ArcBinary('-',v334,Num(1))),Num(0)]));
      ArcField(H,[tmp337],'NextRec','ForIO.NextRec').V.Put(ArcBinary('+',v334,Num(1)));
      if ArcBinary('<',v335,Num(0)).V.Truth then begin
        v30.V.Put(ArcBinary('*',Builtin('ABS',[v335]),Num(512)));
        Exit;
      end;
      v28.V.Put(Num(0));
      v13.V.Put(Num(0));
      v14.V.Put(Bool(True));
      v20.V.Put(Num(0));
      v21.V.Put(ArcBinary('+',v22.V.Deref.V.Field('Recl'),Num(1)));
      p139([]);
      v336.V.Put(p166([Builtin('ADR',[v335])]));
    end;
    function p338(const A: array of ICell): ICell; { ReadDFR }
    var
      v339: ICell;
      v340: ICell;
      v341: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v339:=A[0].V.Clone;
      v340:=A[1].V.Clone;
      v341:=A[2].V.Clone;
    end;
    function p342(const A: array of ICell): ICell; { ReadDU }
    var
      v343: ICell;
      v344: ICell;
      v345: ICell;
      tmp346: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v343:=A[0].V.Clone;
      v344:=A[1].V.Clone;
      v345:=Scalar('INTEGER');
      v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.unformatted'),nil),H.Lookup('ForIO.direct'),nil),H.Lookup('ForIO.read'),nil));
      if Bool(ArcBinary('<',v343,Num(0)).V.Truth or ArcBinary('>',v343,Num(99)).V.Truth).V.Truth then begin
        v30.V.Put(Num(1));
        Exit;
      end;
      if ArcBinary('=',v23.V.Item(v343.V.N),Scalar('ADDRESS')).V.Truth then begin
        v30.V.Put(p106([v343]));
        v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.unformatted'),nil),H.Lookup('ForIO.direct'),nil),H.Lookup('ForIO.read'),nil));
        if ArcBinary('#',v30,Num(0)).V.Truth then begin
          Exit;
        end;
        Builtin('INCL',[v23.V.Item(v343.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.direct')]);
        Builtin('EXCL',[v23.V.Item(v343.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.seq')]);
        Builtin('INCL',[v23.V.Item(v343.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.unformatted')]);
        Builtin('EXCL',[v23.V.Item(v343.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.formatted')]);
      end;
      v22.V.Put(v23.V.Item(v343.V.N));
      if Bool(ArcBinary('IN',H.Lookup('ForIO.formatted'),v22.V.Deref.V.Field('STATE')).V.Truth or ArcBinary('IN',H.Lookup('ForIO.seq'),v22.V.Deref.V.Field('STATE')).V.Truth).V.Truth then begin
        v30.V.Put(Num(7));
        Exit;
      end;
      tmp346:=v22.V.Deref;
      v345.V.Put(H.Call('Streams.Seek',[ArcField(H,[tmp346],'STream','ForIO.STream'),ArcBinary('*',ArcBinary('+',ArcField(H,[tmp346],'Recl','ForIO.Recl'),Num(4)),ArcBinary('-',v344,Num(1))),Num(0)]));
      ArcField(H,[tmp346],'NextRec','ForIO.NextRec').V.Put(ArcBinary('+',v344,Num(1)));
      v21.V.Put(ArcBinary('+',v22.V.Deref.V.Field('Recl'),Num(4)));
      if ArcBinary('<',v345,Num(0)).V.Truth then begin
        v30.V.Put(ArcBinary('*',Builtin('ABS',[v345]),Num(512)));
        Exit;
      end;
      p139([]);
    end;
    function p347(const A: array of ICell): ICell; { ReadDL }
    var
      v348: ICell;
      v349: ICell;
      v350: ICell;
      v351: ICell;
      tmp352: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v348:=A[0].V.Clone;
      v349:=A[1].V.Clone;
      v350:=Scalar('INTEGER');
      v351:=Scalar('INTEGER');
      v18.V.Put(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.direct'),nil),H.Lookup('ForIO.freeformat'),nil),H.Lookup('ForIO.read'),nil));
      if Bool(ArcBinary('<',v348,Num(0)).V.Truth or ArcBinary('>',v348,Num(99)).V.Truth).V.Truth then begin
        v30.V.Put(Num(1));
        Exit;
      end;
      if ArcBinary('=',v23.V.Item(v348.V.N),Scalar('ADDRESS')).V.Truth then begin
        v30.V.Put(p106([v348]));
        v18.V.Put(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.direct'),nil),H.Lookup('ForIO.freeformat'),nil),H.Lookup('ForIO.read'),nil));
        if ArcBinary('#',v30,Num(0)).V.Truth then begin
          Exit;
        end;
        Builtin('INCL',[v23.V.Item(v348.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.direct')]);
        Builtin('EXCL',[v23.V.Item(v348.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.seq')]);
      end;
      v22.V.Put(v23.V.Item(v348.V.N));
      if Bool(ArcBinary('IN',H.Lookup('ForIO.unformatted'),v22.V.Deref.V.Field('STATE')).V.Truth or ArcBinary('IN',H.Lookup('ForIO.seq'),v22.V.Deref.V.Field('STATE')).V.Truth).V.Truth then begin
        v30.V.Put(Num(7));
        Exit;
      end;
      tmp352:=v22.V.Deref;
      v351.V.Put(H.Call('Streams.Seek',[ArcField(H,[tmp352],'STream','ForIO.STream'),ArcBinary('*',ArcBinary('+',ArcField(H,[tmp352],'Recl','ForIO.Recl'),Num(1)),ArcBinary('-',v349,Num(1))),Num(0)]));
      ArcField(H,[tmp352],'NextRec','ForIO.NextRec').V.Put(ArcBinary('+',v349,Num(1)));
      v21.V.Put(v22.V.Deref.V.Field('Recl'));
      if ArcBinary('<',v351,Num(0)).V.Truth then begin
        v30.V.Put(ArcBinary('*',Builtin('ABS',[v351]),Num(512)));
        Exit;
      end;
      p139([]);
    end;
    function p353(const A: array of ICell): ICell; { ReadIF }
    var
      v354: ICell;
      v355: ICell;
      v356: ICell;
      v357: ICell;
      v358: ICell;
      v359: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v354:=A[0].V.Clone;
      v355:=A[1].V.Clone;
      v356:=Scalar('ADDRESS');
      v357:=Scalar('INTEGER');
      v358:=Scalar('INTEGER');
      v359:=Scalar('BOOLEAN');
      v26.V.Put(v355);
      v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.internal'),nil),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.read'),nil));
      v28.V.Put(Num(0));
      v13.V.Put(Num(0));
      v14.V.Put(Bool(True));
      v20.V.Put(Num(0));
      p40([v354,v356,v357,v358]);
      v15.V.Put(v357);
      v21.V.Put(ArcBinary('+',v358,v15));
      v359.V.Put(p166([Builtin('ADR',[v357])]));
    end;
    function p140(const A: array of ICell): ICell; { writeCarry }
    var
      v360: ICell;
      v361: ICell;
      v362: ICell;
      tmp363: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v360:=Scalar('INTEGER');
      v361:=Scalar('INTEGER');
      v362:=Scalar('CHAR');
      if ArcBinary('IN',H.Lookup('ForIO.sysIO'),v18).V.Truth then begin
        v19.V.Item(v16.V.N).V.Put(Character(0));
        H.Call('StdIO.Show',[v19]);
        p67([]);
        Exit;
      end;
      if ArcBinary('IN',H.Lookup('ForIO.internal'),v18).V.Truth then begin
        Exit;
      end;
      tmp363:=v22.V.Deref;
      if ArcBinary('IN',ArcField(H,[tmp363],'seq','ForIO.seq'),ArcField(H,[tmp363],'STATE','ForIO.STATE')).V.Truth then begin
        if ArcBinary('IN',ArcField(H,[tmp363],'unformatted','ForIO.unformatted'),ArcField(H,[tmp363],'STATE','ForIO.STATE')).V.Truth then begin
          if ArcBinary('>=',v15,v21).V.Truth then begin
            v30.V.Put(Num(10));
            Exit;
          end;
          Builtin('INC',[v15,Num(4)]);
          v360.V.Put(H.Call('Streams.Write',[ArcField(H,[tmp363],'STream','ForIO.STream'),Builtin('ADR',[v15]),Num(2)]));
          v360.V.Put(H.Call('Streams.Write',[ArcField(H,[tmp363],'STream','ForIO.STream'),Builtin('ADR',[v19]),ArcBinary('-',v15,Num(4))]));
          v360.V.Put(H.Call('Streams.Write',[ArcField(H,[tmp363],'STream','ForIO.STream'),Builtin('ADR',[v15]),Num(2)]));
        end
        else begin
          v19.V.Item(v16.V.N).V.Put(H.Lookup('ASCII.NL'));
          v360.V.Put(H.Call('Streams.Write',[ArcField(H,[tmp363],'STream','ForIO.STream'),Builtin('ADR',[v19]),ArcBinary('+',v16,Num(1))]));
          p67([]);
        end;
      end
      else begin
        Builtin('INC',[ArcField(H,[tmp363],'NextRec','ForIO.NextRec')]);
        if ArcBinary('IN',ArcField(H,[tmp363],'unformatted','ForIO.unformatted'),ArcField(H,[tmp363],'STATE','ForIO.STATE')).V.Truth then begin
          v361.V.Put(ArcBinary('-',ArcField(H,[tmp363],'Recl','ForIO.Recl'),v15));
          if ArcBinary('<',v361,Num(0)).V.Truth then begin
            v30.V.Put(Num(9));
            Exit;
          end
          else begin
            while ArcBinary('>',v361,Num(0)).V.Truth do begin
              ExCheckpoint;
              v19.V.Item(v15.V.N).V.Put(Character(0));
              Builtin('INC',[v15]);
              Builtin('DEC',[v361]);
            end;
            Builtin('INC',[v15,Num(4)]);
            v360.V.Put(H.Call('Streams.Write',[ArcField(H,[tmp363],'STream','ForIO.STream'),Builtin('ADR',[v15]),Num(2)]));
            v360.V.Put(H.Call('Streams.Write',[ArcField(H,[tmp363],'STream','ForIO.STream'),Builtin('ADR',[v19]),ArcBinary('-',v15,Num(4))]));
            v360.V.Put(H.Call('Streams.Write',[ArcField(H,[tmp363],'STream','ForIO.STream'),Builtin('ADR',[v15]),Num(2)]));
          end;
        end
        else begin
          v361.V.Put(ArcBinary('-',ArcField(H,[tmp363],'Recl','ForIO.Recl'),v16));
          if ArcBinary('<',v361,Num(0)).V.Truth then begin
            v30.V.Put(Num(9));
            Exit;
          end
          else begin
            p78([ArcField(H,[tmp363],'Recl','ForIO.Recl'),Bool(False)]);
            v19.V.Item(v15.V.N).V.Put(H.Lookup('ASCII.NL'));
            v360.V.Put(H.Call('Streams.Write',[ArcField(H,[tmp363],'STream','ForIO.STream'),Builtin('ADR',[v19]),ArcBinary('+',v15,Num(1))]));
            p67([]);
          end;
        end;
      end;
      if ArcBinary('<',v360,Num(0)).V.Truth then begin
        v30.V.Put(ArcBinary('*',Builtin('ABS',[v360]),Num(512)));
      end;
    end;
    function p364(const A: array of ICell): ICell; { WriteSU }
    var
      v365: ICell;
      v366: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v365:=A[0].V.Clone;
      v366:=Scalar('INTEGER');
      v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.unformatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.write'),nil));
      if Bool(ArcBinary('<',v365,Num(0)).V.Truth or ArcBinary('>',v365,Num(99)).V.Truth).V.Truth then begin
        v30.V.Put(Num(1));
        Exit;
      end;
      if ArcBinary('=',v23.V.Item(v365.V.N),Scalar('ADDRESS')).V.Truth then begin
        v30.V.Put(p106([v365]));
        v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.write'),nil));
        if ArcBinary('#',v30,Num(0)).V.Truth then begin
          Exit;
        end;
        Builtin('INCL',[v23.V.Item(v365.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.unformatted')]);
        Builtin('EXCL',[v23.V.Item(v365.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.formatted')]);
      end;
      v22.V.Put(v23.V.Item(v365.V.N));
      if Bool(ArcBinary('IN',H.Lookup('ForIO.formatted'),v22.V.Deref.V.Field('STATE')).V.Truth or ArcBinary('IN',H.Lookup('ForIO.direct'),v22.V.Deref.V.Field('STATE')).V.Truth).V.Truth then begin
        v30.V.Put(Num(7));
        Exit;
      end;
      v21.V.Put(Builtin('HIGH',[v19]));
      v15.V.Put(Num(0));
    end;
    function p367(const A: array of ICell): ICell; { WriteSF }
    var
      v368: ICell;
      v369: ICell;
      v370: ICell;
      v371: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v368:=A[0].V.Clone;
      v369:=A[1].V.Clone;
      v370:=Scalar('BOOLEAN');
      v371:=Scalar('INTEGER');
      v22.V.Put(Scalar('ADDRESS'));
      v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.write'),nil));
      if ArcBinary('<',v368,Num(0)).V.Truth then begin
        v18.V.Put(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.write'),nil),H.Lookup('ForIO.sysIO'),nil));
      end
      else
      if ArcBinary('>',v368,Num(99)).V.Truth then begin
        v30.V.Put(Num(1));
        Exit;
      end
      else begin
        if ArcBinary('=',v23.V.Item(v368.V.N),Scalar('ADDRESS')).V.Truth then begin
          v30.V.Put(p106([v368]));
          v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.write'),nil));
          if ArcBinary('#',v30,Num(0)).V.Truth then begin
            Exit;
          end;
        end;
        v22.V.Put(v23.V.Item(v368.V.N));
        if Bool(ArcBinary('IN',H.Lookup('ForIO.unformatted'),v22.V.Deref.V.Field('STATE')).V.Truth or ArcBinary('IN',H.Lookup('ForIO.direct'),v22.V.Deref.V.Field('STATE')).V.Truth).V.Truth then begin
          v30.V.Put(Num(7));
          Exit;
        end;
      end;
      v26.V.Put(v369);
      v21.V.Put(Builtin('HIGH',[v19]));
      p67([]);
      v28.V.Put(Num(0));
      v13.V.Put(Num(0));
      v20.V.Put(Num(0));
      v14.V.Put(Bool(True));
      v370.V.Put(p184([v371]));
    end;
    function p372(const A: array of ICell): ICell; { WriteSFR }
    var
      v373: ICell;
      v374: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v373:=A[0].V.Clone;
      v374:=A[1].V.Clone;
    end;
    function p375(const A: array of ICell): ICell; { WriteSL }
    var
      v376: ICell;
      v377: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v376:=A[0].V.Clone;
      v377:=Scalar('INTEGER');
      v18.V.Put(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.freeformat'),nil),H.Lookup('ForIO.write'),nil));
      v22.V.Put(Scalar('ADDRESS'));
      if ArcBinary('<',v376,Num(0)).V.Truth then begin
        Builtin('INCL',[v18,H.Lookup('ForIO.sysIO')]);
      end
      else
      if ArcBinary('>',v376,Num(99)).V.Truth then begin
        v30.V.Put(Num(1));
        Exit;
      end
      else begin
        if ArcBinary('=',v23.V.Item(v376.V.N),Scalar('ADDRESS')).V.Truth then begin
          v30.V.Put(p106([v376]));
          v18.V.Put(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.seq'),nil),H.Lookup('ForIO.freeformat'),nil),H.Lookup('ForIO.write'),nil));
          if ArcBinary('#',v30,Num(0)).V.Truth then begin
            Exit;
          end;
        end;
        v22.V.Put(v23.V.Item(v376.V.N));
        if Bool(ArcBinary('IN',H.Lookup('ForIO.unformatted'),v22.V.Deref.V.Field('STATE')).V.Truth or ArcBinary('IN',H.Lookup('ForIO.direct'),v22.V.Deref.V.Field('STATE')).V.Truth).V.Truth then begin
          v30.V.Put(Num(7));
          Exit;
        end;
      end;
      v21.V.Put(Builtin('HIGH',[v19]));
      p67([]);
    end;
    function p378(const A: array of ICell): ICell; { WriteDL }
    var
      v379: ICell;
      v380: ICell;
      v381: ICell;
      v382: ICell;
      tmp383: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v379:=A[0].V.Clone;
      v380:=A[1].V.Clone;
      v381:=Scalar('INTEGER');
      v382:=Scalar('INTEGER');
      v18.V.Put(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.direct'),nil),H.Lookup('ForIO.freeformat'),nil),H.Lookup('ForIO.write'),nil));
      if Bool(ArcBinary('<',v379,Num(0)).V.Truth or ArcBinary('>',v379,Num(99)).V.Truth).V.Truth then begin
        v30.V.Put(Num(1));
        Exit;
      end;
      if ArcBinary('=',v23.V.Item(v379.V.N),Scalar('ADDRESS')).V.Truth then begin
        v30.V.Put(p106([v379]));
        v18.V.Put(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.direct'),nil),H.Lookup('ForIO.freeformat'),nil),H.Lookup('ForIO.write'),nil));
        if ArcBinary('#',v30,Num(0)).V.Truth then begin
          Exit;
        end;
        Builtin('INCL',[v23.V.Item(v379.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.direct')]);
        Builtin('EXCL',[v23.V.Item(v379.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.seq')]);
      end;
      v22.V.Put(v23.V.Item(v379.V.N));
      if Bool(ArcBinary('IN',H.Lookup('ForIO.unformatted'),v22.V.Deref.V.Field('STATE')).V.Truth or ArcBinary('IN',H.Lookup('ForIO.seq'),v22.V.Deref.V.Field('STATE')).V.Truth).V.Truth then begin
        v30.V.Put(Num(7));
        Exit;
      end;
      v21.V.Put(ArcBinary('+',v22.V.Deref.V.Field('Recl'),Num(1)));
      tmp383:=v22.V.Deref;
      v382.V.Put(H.Call('Streams.Seek',[ArcField(H,[tmp383],'STream','ForIO.STream'),ArcBinary('*',ArcBinary('+',ArcField(H,[tmp383],'Recl','ForIO.Recl'),Num(1)),ArcBinary('-',v380,Num(1))),Num(0)]));
      ArcField(H,[tmp383],'NextRec','ForIO.NextRec').V.Put(v380);
      p67([]);
      if ArcBinary('<',v382,Num(0)).V.Truth then begin
        v30.V.Put(ArcBinary('*',Builtin('ABS',[v382]),Num(512)));
      end;
    end;
    function p384(const A: array of ICell): ICell; { WriteDF }
    var
      v385: ICell;
      v386: ICell;
      v387: ICell;
      v388: ICell;
      v389: ICell;
      tmp390: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v385:=A[0].V.Clone;
      v386:=A[1].V.Clone;
      v387:=A[2].V.Clone;
      v388:=Scalar('INTEGER');
      v389:=Scalar('BOOLEAN');
      v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.direct'),nil),H.Lookup('ForIO.write'),nil));
      if Bool(ArcBinary('<',v385,Num(0)).V.Truth or ArcBinary('>',v385,Num(99)).V.Truth).V.Truth then begin
        v30.V.Put(Num(1));
        Exit;
      end;
      if ArcBinary('=',v23.V.Item(v385.V.N),Scalar('ADDRESS')).V.Truth then begin
        v30.V.Put(p106([v385]));
        v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.direct'),nil),H.Lookup('ForIO.write'),nil));
        if ArcBinary('#',v30,Num(0)).V.Truth then begin
          Exit;
        end;
        Builtin('INCL',[v23.V.Item(v385.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.direct')]);
        Builtin('EXCL',[v23.V.Item(v385.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.seq')]);
      end;
      v22.V.Put(v23.V.Item(v385.V.N));
      if Bool(ArcBinary('IN',H.Lookup('ForIO.unformatted'),v22.V.Deref.V.Field('STATE')).V.Truth or ArcBinary('IN',H.Lookup('ForIO.seq'),v22.V.Deref.V.Field('STATE')).V.Truth).V.Truth then begin
        v30.V.Put(Num(7));
        Exit;
      end;
      v26.V.Put(v386);
      v21.V.Put(ArcBinary('+',v22.V.Deref.V.Field('Recl'),Num(1)));
      tmp390:=v22.V.Deref;
      v388.V.Put(H.Call('Streams.Seek',[ArcField(H,[tmp390],'STream','ForIO.STream'),ArcBinary('*',ArcBinary('+',ArcField(H,[tmp390],'Recl','ForIO.Recl'),Num(1)),ArcBinary('-',v387,Num(1))),Num(0)]));
      ArcField(H,[tmp390],'NextRec','ForIO.NextRec').V.Put(ArcBinary('+',v387,Num(1)));
      p67([]);
      v28.V.Put(Num(0));
      v13.V.Put(Num(0));
      v20.V.Put(Num(0));
      v14.V.Put(Bool(True));
      if ArcBinary('<',v388,Num(0)).V.Truth then begin
        v30.V.Put(ArcBinary('*',Builtin('ABS',[v388]),Num(512)));
        Exit;
      end;
      v389.V.Put(p184([v388]));
    end;
    function p391(const A: array of ICell): ICell; { WriteDFR }
    var
      v392: ICell;
      v393: ICell;
      v394: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v392:=A[0].V.Clone;
      v393:=A[1].V.Clone;
      v394:=A[2].V.Clone;
    end;
    function p395(const A: array of ICell): ICell; { WriteDU }
    var
      v396: ICell;
      v397: ICell;
      v398: ICell;
      v399: ICell;
      tmp400: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v396:=A[0].V.Clone;
      v397:=A[1].V.Clone;
      v398:=Scalar('INTEGER');
      v399:=Scalar('INTEGER');
      v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.unformatted'),nil),H.Lookup('ForIO.direct'),nil),H.Lookup('ForIO.write'),nil));
      if Bool(ArcBinary('<',v396,Num(0)).V.Truth or ArcBinary('>',v396,Num(99)).V.Truth).V.Truth then begin
        v30.V.Put(Num(1));
        Exit;
      end;
      if ArcBinary('=',v23.V.Item(v396.V.N),Scalar('ADDRESS')).V.Truth then begin
        v30.V.Put(p106([v396]));
        v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.unformatted'),nil),H.Lookup('ForIO.direct'),nil),H.Lookup('ForIO.write'),nil));
        if ArcBinary('#',v30,Num(0)).V.Truth then begin
          Exit;
        end;
        Builtin('INCL',[v23.V.Item(v396.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.direct')]);
        Builtin('EXCL',[v23.V.Item(v396.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.seq')]);
        Builtin('INCL',[v23.V.Item(v396.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.unformatted')]);
        Builtin('EXCL',[v23.V.Item(v396.V.N).V.Deref.V.Field('STATE'),H.Lookup('ForIO.formatted')]);
      end;
      v22.V.Put(v23.V.Item(v396.V.N));
      if Bool(ArcBinary('IN',H.Lookup('ForIO.formatted'),v22.V.Deref.V.Field('STATE')).V.Truth or ArcBinary('IN',H.Lookup('ForIO.seq'),v22.V.Deref.V.Field('STATE')).V.Truth).V.Truth then begin
        v30.V.Put(Num(7));
        Exit;
      end;
      v21.V.Put(ArcBinary('+',v22.V.Deref.V.Field('Recl'),Num(4)));
      tmp400:=v22.V.Deref;
      v398.V.Put(H.Call('Streams.Seek',[ArcField(H,[tmp400],'STream','ForIO.STream'),ArcBinary('*',ArcBinary('+',ArcField(H,[tmp400],'Recl','ForIO.Recl'),Num(4)),ArcBinary('-',v397,Num(1))),Num(0)]));
      ArcField(H,[tmp400],'NextRec','ForIO.NextRec').V.Put(ArcBinary('+',v397,Num(1)));
      if ArcBinary('<',v398,Num(0)).V.Truth then begin
        v30.V.Put(ArcBinary('*',Builtin('ABS',[v398]),Num(512)));
      end;
      v15.V.Put(Num(0));
    end;
    function p401(const A: array of ICell): ICell; { WriteIF }
    var
      v402: ICell;
      v403: ICell;
      v404: ICell;
      v405: ICell;
      v406: ICell;
      v407: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v402:=A[0].V.Clone;
      v403:=A[1].V.Clone;
      v404:=Scalar('ADDRESS');
      v405:=Scalar('INTEGER');
      v406:=Scalar('INTEGER');
      v407:=Scalar('BOOLEAN');
      v26.V.Put(v403);
      v18.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('ForIO.internal'),nil),H.Lookup('ForIO.formatted'),nil),H.Lookup('ForIO.write'),nil));
      v21.V.Put(Builtin('HIGH',[v19]));
      p67([]);
      v28.V.Put(Num(0));
      v13.V.Put(Num(0));
      v20.V.Put(Num(0));
      v14.V.Put(Bool(True));
      v36.V.Put(v402);
      v407.V.Put(p166([v405]));
    end;
    function p408(const A: array of ICell): ICell; { moveIF }
    var
      v409: ICell;
      v410: ICell;
      v411: ICell;
      v412: ICell;
      v413: ICell;
      tmp414: Integer;
      tmp415: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v409:=Scalar('INTEGER');
      v410:=Scalar('INTEGER');
      v411:=Scalar('INTEGER');
      v412:=Scalar('INTEGER');
      v413:=Scalar('ADDRESS');
      p40([v36,v413,v411,v412]);
      v410.V.Put(ArcBinary('-',v412,v16));
      if ArcBinary('<',v410,Num(0)).V.Truth then begin
        v30.V.Put(Num(21));
      end
      else begin
        v19.V.Item(v16.V.N).V.Put(H.Lookup('ASCII.SPACE'));
      end;
      v409.V.Put(Num(0));
      tmp414 := ArcBinary('-',v412,Num(1)).V.N;
      tmp415 := Num(1).V.N;
      while InLoop(v409,tmp414,tmp415) do begin
        ExCheckpoint;
        StoreValue(v413.V.Deref.V.Item(v411.V.N),v19.V.Item(v409.V.N));
        Builtin('INC',[v411]);
        Advance(v409,tmp415);
      end;
    end;
    function p416(const A: array of ICell): ICell; { IOend }
    var
      v417: ICell;
      v418: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v417:=A[0].V.Clone;
      v418:=Scalar('INTEGER');
      if Bool(Bool(ArcBinary('=',v30,Num(0)).V.Truth or ArcBinary('=',v30,Num(11)).V.Truth).V.Truth and ArcBinary('IN',H.Lookup('ForIO.write'),v18).V.Truth).V.Truth then begin
        p140([]);
      end;
      if ArcBinary('IN',H.Lookup('ForIO.internal'),v18).V.Truth then begin
        if Bool(ArcBinary('IN',H.Lookup('ForIO.write'),v18).V.Truth and ArcBinary('=',v30,Num(0)).V.Truth).V.Truth then begin
          p408([]);
        end
        else
        if ArcBinary('IN',H.Lookup('ForIO.read'),v18).V.Truth then begin
        end;
      end;
      if ArcBinary('#',v417,Scalar('ADDRESS')).V.Truth then begin
        StoreValue(v417.V.Deref,v30);
      end;
      v33.V.Put(Num(0));
      v418.V.Put(v30);
      v30.V.Put(Num(0));
      Exit(v418.V.Clone);
    end;
    function p419(const A: array of ICell): ICell; { fin }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#92#110#42#42#42#42#37#115),v19]);
    end;
    function p420(const A: array of ICell): ICell; { IOerror }
    var
      v421: ICell;
      v422: ICell;
      v423: ICell;
      v424: ICell;
      tmp425: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v421:=A[0].V.Clone;
      v422:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v423:=Scalar('INTEGER');
      v424:=Scalar('INTEGER');
      if ArcBinary('=',v421,Num(0)).V.Truth then begin
        Exit;
      end;
      if ArcBinary('<',v421,Num(0)).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#92#110#32#228#207#211#212#201#199#206#213#212#32#203#207#206#197#195#32#198#193#202#204#193#92#110)]);
        Builtin('HALT',[]);
      end;
      v423.V.Put(ArcBinary('MOD',v421,Num(512)));
      v424.V.Put(ArcBinary('DIV',v421,Num(512)));
      H.Call('Strings.Str0',[v422]);
      if ArcBinary('>',v423,Num(0)).V.Truth then begin
        H.Call('Strings.AppStr',[v422,TextValue(#32#239#219#201#194#203#193#32)]);
        if ArcBinary('IN',H.Lookup('ForIO.open'),v18).V.Truth then begin
          H.Call('Strings.AppStr',[v422,TextValue(#208#210#201#32#207#212#203#210#217#212#201#201#32#198#193#202#204#193#58#32)]);
        end
        else
        if ArcBinary('IN',H.Lookup('ForIO.close'),v18).V.Truth then begin
          H.Call('Strings.AppStr',[v422,TextValue(#208#210#201#32#218#193#203#210#217#212#201#201#32#198#193#202#204#193#58#32)]);
        end
        else
        if ArcBinary('IN',H.Lookup('ForIO.backspace'),v18).V.Truth then begin
          H.Call('Strings.AppStr',[v422,TextValue(#208#210#201#32#215#207#218#215#210#193#212#197#32#206#193#32#207#196#206#213#32#208#207#218#201#195#201#192#58#32)]);
        end
        else
        if ArcBinary('IN',H.Lookup('ForIO.rewind'),v18).V.Truth then begin
          H.Call('Strings.AppStr',[v422,TextValue(#208#210#201#32#213#211#212#193#206#207#215#203#197#32#206#193#222#193#204#193#32#198#193#202#204#193#58#32)]);
        end
        else
        if ArcBinary('IN',H.Lookup('ForIO.endfile'),v18).V.Truth then begin
          H.Call('Strings.AppStr',[v422,TextValue(#208#210#201#32#213#211#212#193#206#207#215#203#197#32#203#207#206#195#193#32#198#193#202#204#193#58#32)]);
        end
        else
        if ArcBinary('IN',H.Lookup('ForIO.read'),v18).V.Truth then begin
          H.Call('Strings.AppStr',[v422,TextValue(#208#210#201#32#215#215#207#196#197#46#32#228#207#211#212#213#208#58#32)]);
          if ArcBinary('IN',H.Lookup('ForIO.seq'),v18).V.Truth then begin
            H.Call('Strings.AppStr',[v422,TextValue(#208#207#211#204#197#196#207#215#193#212#197#204#216#206#217#202#46#32)]);
          end
          else
          if ArcBinary('IN',H.Lookup('ForIO.direct'),v18).V.Truth then begin
            H.Call('Strings.AppStr',[v422,TextValue(#208#210#209#205#207#202#46#32)]);
          end
          else
          if ArcBinary('IN',H.Lookup('ForIO.internal'),v18).V.Truth then begin
            H.Call('Strings.AppStr',[v422,TextValue(#215#206#213#212#210#197#206#206#201#202#32#198#193#202#204#46#32)]);
          end;
          H.Call('Strings.AppStr',[v422,TextValue(#230#207#210#205#193#212#206#207#211#212#216#58#32)]);
          if ArcBinary('IN',H.Lookup('ForIO.freeformat'),v18).V.Truth then begin
            H.Call('Strings.AppStr',[v422,TextValue(#211#215#207#194#207#196#206#217#202#32#198#207#210#205#193#212#46)]);
          end
          else
          if ArcBinary('IN',H.Lookup('ForIO.formatted'),v18).V.Truth then begin
            H.Call('Strings.AppStr',[v422,TextValue(#198#207#210#205#193#212#206#217#202#46)]);
          end
          else
          if ArcBinary('IN',H.Lookup('ForIO.unformatted'),v18).V.Truth then begin
            H.Call('Strings.AppStr',[v422,TextValue(#194#197#211#198#207#210#205#193#212#206#217#202#46)]);
          end;
        end
        else
        if ArcBinary('IN',H.Lookup('ForIO.write'),v18).V.Truth then begin
          H.Call('Strings.AppStr',[v422,TextValue(#208#210#201#32#215#217#215#207#196#197#58#32#228#207#211#212#213#208#58#32)]);
          if ArcBinary('IN',H.Lookup('ForIO.seq'),v18).V.Truth then begin
            H.Call('Strings.AppStr',[v422,TextValue(#208#207#211#204#197#196#207#215#193#212#197#204#216#206#217#202#46#32)]);
          end
          else
          if ArcBinary('IN',H.Lookup('ForIO.direct'),v18).V.Truth then begin
            H.Call('Strings.AppStr',[v422,TextValue(#208#210#209#205#207#202#46#32)]);
          end
          else
          if ArcBinary('IN',H.Lookup('ForIO.internal'),v18).V.Truth then begin
            H.Call('Strings.AppStr',[v422,TextValue(#215#206#213#212#210#197#206#206#201#202#32#198#193#202#204#46#32)]);
          end;
          H.Call('Strings.AppStr',[v422,TextValue(#230#207#210#205#193#212#206#207#211#212#216#58#32)]);
          if ArcBinary('IN',H.Lookup('ForIO.freeformat'),v18).V.Truth then begin
            H.Call('Strings.AppStr',[v422,TextValue(#211#215#207#194#207#196#206#217#202#32#198#207#210#205#193#212#46)]);
          end
          else
          if ArcBinary('IN',H.Lookup('ForIO.formatted'),v18).V.Truth then begin
            H.Call('Strings.AppStr',[v422,TextValue(#198#207#210#205#193#212#206#217#202#46)]);
          end
          else
          if ArcBinary('IN',H.Lookup('ForIO.unformatted'),v18).V.Truth then begin
            H.Call('Strings.AppStr',[v422,TextValue(#194#197#211#198#207#210#205#193#212#206#217#202#46)]);
          end;
        end;
        H.Call('StdIO.print',[TextValue(#92#110#37#115),v422]);
        H.Call('Strings.Str0',[v422]);
        tmp425 := v423.V.Clone;
        if Matches(tmp425,Num(1),nil) then begin
          H.Call('Strings.AppStr',[v422,TextValue(#235#193#206#193#204#32#215#47#215#32#215#206#197#32#48#46#46#57#57#32#196#201#193#208#193#218#207#206#193#46#32)]);
        end else
        if Matches(tmp425,Num(2),nil) then begin
          H.Call('Strings.AppStr',[v422,TextValue(#239#219#201#194#203#193#32#215#32#211#208#197#195#201#198#201#203#193#195#201#209#200#32#203#193#206#193#204#193#46#32)]);
        end else
        if Matches(tmp425,Num(3),nil) then begin
          H.Call('Strings.AppStr',[v422,TextValue(#230#193#202#204#32#207#212#203#210#217#212#32#211#32#196#210#213#199#201#205#201#32#208#193#210#193#205#197#212#210#193#205#201#46#32)]);
        end else
        if Matches(tmp425,Num(4),nil) then begin
          H.Call('Strings.AppStr',[v422,TextValue(#243#212#193#212#213#211#32#78#69#87#58#32#198#193#202#204#32#211#32#212#193#203#201#205#32#201#205#197#206#197#205#32#213#214#197#32#197#211#212#216#46)]);
        end else
        if Matches(tmp425,Num(5),nil) then begin
          H.Call('Strings.AppStr',[v422,TextValue(#240#207#208#217#212#203#193#32#196#207#211#212#213#208#193#32#203#32#206#197#32#207#212#203#210#217#212#207#205#213#32#198#193#202#204#213#46)]);
        end else
        if Matches(tmp425,Num(6),nil) then begin
          H.Call('Strings.AppStr',[v422,TextValue(#66#97#99#107#115#112#97#99#101#32#196#204#209#32#198#193#202#204#193#32#208#210#209#205#207#199#207#32#196#207#211#212#213#208#193#46)]);
        end else
        if Matches(tmp425,Num(7),nil) then begin
          H.Call('Strings.AppStr',[v422,TextValue(#238#197#208#210#193#215#201#204#216#206#217#202#32#205#197#212#207#196#32#196#207#211#212#213#208#193#46)]);
        end else
        if Matches(tmp425,Num(8),nil) then begin
          H.Call('Strings.AppStr',[v422,TextValue(#228#204#201#206#193#32#218#193#208#201#211#201#32#206#197#32#211#207#215#208#193#196#193#197#212#32#211#32#218#193#196#193#206#206#207#202#46)]);
        end else
        if Matches(tmp425,Num(9),nil) then begin
          H.Call('Strings.AppStr',[v422,TextValue(#240#210#197#215#217#219#197#206#193#32#196#204#201#206#193#32#218#193#208#201#211#201#46)]);
        end else
        if Matches(tmp425,Num(10),nil) then begin
          H.Call('Strings.AppStr',[v422,TextValue(#240#210#197#215#217#219#197#206#32#205#193#203#211#201#205#193#204#216#206#217#202#32#210#193#218#205#197#210#32#218#193#208#201#211#201#46)]);
        end else
        if Matches(tmp425,Num(11),nil) then begin
          H.Call('Strings.AppStr',[v422,TextValue(#239#219#201#194#203#193#32#208#210#197#207#194#210#193#218#207#215#193#206#201#209#32#196#193#206#206#217#200#46)]);
        end else
        if Matches(tmp425,Num(12),nil) then begin
          H.Call('Strings.AppStr',[v422,TextValue(#239#219#201#194#203#193#32#215#32#203#207#196#193#200#32#198#207#210#205#193#212#193#46)]);
        end else
        begin
          H.Call('Strings.AppStr',[v422,TextValue(#238#197#201#218#215#197#211#212#206#193#209#32#207#219#201#194#203#193)]);
        end;
      end;
      H.Call('StdIO.print',[TextValue(#92#110#37#115#32#92#110),v422]);
      if ArcBinary('#',v424,Num(0)).V.Truth then begin
        H.Call('Streams.Why?',[ArcUnary('-',v424),v422]);
        H.Call('StdIO.print',[TextValue(#32#239#251#233#226#235#225#32#230#225#234#236#239#247#239#234#32#243#233#243#244#229#237#249#58#32#37#115#32#92#110),v422]);
      end;
      if ArcBinary('#',v423,Num(11)).V.Truth then begin
        Builtin('HALT',[]);
      end;
      v30.V.Put(Num(0));
    end;
  begin
    Result:=nil;
    v1:=TextValue(#79#76#68);
    v2:=TextValue(#78#69#87);
    v3:=TextValue(#83#67#82#65#84#67#72);
    v4:=TextValue(#85#78#75#78#79#87#78);
    v5:=TextValue(#75#69#69#80);
    v6:=TextValue(#68#69#76#69#84#69);
    v7:=TextValue(#70#79#82#77#65#84#84#69#68);
    v8:=TextValue(#85#78#70#79#82#77#65#84#84#69#68);
    v9:=TextValue(#68#73#82#69#67#84);
    v10:=TextValue(#83#69#81#85#69#78#84#73#65#76);
    v11:=TextValue(#78#85#76#76);
    v12:=TextValue(#90#69#82#79);
    v13:=Scalar('INTEGER');
    v14:=Scalar('BOOLEAN');
    v15:=Scalar('INTEGER');
    v16:=Scalar('INTEGER');
    v17:=Scalar('INTEGER');
    v18:=Scalar('BITSET');
    v19:=ArcVector(Num(0),Num(1023),Scalar('CHAR'));
    v20:=Scalar('INTEGER');
    v21:=Scalar('INTEGER');
    v22:=Scalar('ADDRESS');
    v23:=ArcVector(Num(0),Num(100),Scalar('ADDRESS'));
    v24:=H.NewValue('FsPublic.FileName');
    v25:=H.NewValue('FsPublic.FileName');
    v26:=Scalar('ADDRESS');
    v27:=ArcRecord(['sAd','lo','ln'],[Scalar('ADDRESS'),Scalar('INTEGER'),Scalar('INTEGER')]);
    v28:=Scalar('INTEGER');
    v29:=ArcVector(Num(0),Num(1023),Scalar('CHAR'));
    v30:=Scalar('INTEGER');
    v31:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v32:=Scalar('WORD');
    v33:=Scalar('INTEGER');
    v34:=ArcVector(Num(0),Num(31),Scalar('INTEGER'));
    v35:=Scalar('CHAR');
    v36:=Scalar('ADDRESS');
    v426:=Scalar('INTEGER');
    v426.V.Put(Num(0));
    tmp427 := Num(99).V.N;
    tmp428 := Num(1).V.N;
    while InLoop(v426,tmp427,tmp428) do begin
      ExCheckpoint;
      v23.V.Item(v426.V.N).V.Put(Scalar('ADDRESS'));
      Advance(v426,tmp428);
    end;
    v33.V.Put(Num(0));
    v30.V.Put(Num(0));
    v35.V.Put(TextValue(#32));
    v24.V.Put(TextValue(#70#79#82#48#48#46#68#65#84));
    H.Call('Strings.Str2',[v24]);
    tmp429:=v27;
    ArcField(H,[tmp429],'sAd','ForIO.sAd').V.Put(Builtin('ADR',[v24]));
    ArcField(H,[tmp429],'lo','ForIO.lo').V.Put(Num(0));
    ArcField(H,[tmp429],'ln','ForIO.ln').V.Put(H.Call('Strings.Len',[v24]));
    p85([]);
    H.Call('Heap.ALLOCATE',[v23.V.Item(Num(100).V.N),Builtin('SIZE',[ArcRecord(['Fn','STATE','Iostat','Recl','NextRec','STream'],[Scalar('ADDRESS'),Scalar('BITSET'),Scalar('ADDRESS'),Scalar('INTEGER'),Scalar('INTEGER'),H.NewValue('Streams.Stream')])])]);
    if Entry='Min' then Exit(p37(Args));
    if Entry='strDesc' then Exit(p40(Args));
    if Entry='putStr' then Exit(p46(Args));
    if Entry='getStr' then Exit(p53(Args));
    if Entry='getStr1' then Exit(p60(Args));
    if Entry='ClearRec' then Exit(p67(Args));
    if Entry='addNumber' then Exit(p68(Args));
    if Entry='addStr' then Exit(p73(Args));
    if Entry='movePnt' then Exit(p78(Args));
    if Entry='CreateFileName' then Exit(p82(Args));
    if Entry='initVar' then Exit(p85(Args));
    if Entry='gM' then Exit(p87(Args));
    if Entry='InitChannel' then Exit(p94(Args));
    if Entry='EquStr' then Exit(p101(Args));
    if Entry='ForOpen' then Exit(p106(Args));
    if Entry='ForClose' then Exit(p115(Args));
    if Entry='ForRewind' then Exit(p120(Args));
    if Entry='ForBackspace' then Exit(p126(Args));
    if Entry='EndFile' then Exit(p134(Args));
    if Entry='readCarry' then Exit(p139(Args));
    if Entry='writeCarry' then Exit(p140(Args));
    if Entry='getFormat' then Exit(p141(Args));
    if Entry='putStack' then Exit(p142(Args));
    if Entry='getStack' then Exit(p145(Args));
    if Entry='getSymb' then Exit(p148(Args));
    if Entry='PeekLogic' then Exit(p150(Args));
    if Entry='getNumber' then Exit(p159(Args));
    if Entry='getVal' then Exit(p166(Args));
    if Entry='putVal' then Exit(p184(Args));
    if Entry='delim' then Exit(p207(Args));
    if Entry='freeForm' then Exit(p209(Args));
    if Entry='InputIRLT' then Exit(p224(Args));
    if Entry='OutputIRLT' then Exit(p235(Args));
    if Entry='InputIV' then Exit(p247(Args));
    if Entry='InputIA' then Exit(p249(Args));
    if Entry='InputRA' then Exit(p255(Args));
    if Entry='InputRV' then Exit(p261(Args));
    if Entry='InputLV' then Exit(p263(Args));
    if Entry='InputLA' then Exit(p265(Args));
    if Entry='InputCV' then Exit(p271(Args));
    if Entry='InputCA' then Exit(p273(Args));
    if Entry='OutputIV' then Exit(p282(Args));
    if Entry='OutputIA' then Exit(p284(Args));
    if Entry='OutputRA' then Exit(p290(Args));
    if Entry='OutputRV' then Exit(p296(Args));
    if Entry='OutputLA' then Exit(p298(Args));
    if Entry='OutputLV' then Exit(p304(Args));
    if Entry='OutputCV' then Exit(p306(Args));
    if Entry='OutputCA' then Exit(p308(Args));
    if Entry='ReadSF' then Exit(p319(Args));
    if Entry='ReadSFR' then Exit(p324(Args));
    if Entry='ReadSU' then Exit(p327(Args));
    if Entry='ReadSL' then Exit(p329(Args));
    if Entry='ReadDF' then Exit(p331(Args));
    if Entry='ReadDFR' then Exit(p338(Args));
    if Entry='ReadDU' then Exit(p342(Args));
    if Entry='ReadDL' then Exit(p347(Args));
    if Entry='ReadIF' then Exit(p353(Args));
    if Entry='WriteSU' then Exit(p364(Args));
    if Entry='WriteSF' then Exit(p367(Args));
    if Entry='WriteSFR' then Exit(p372(Args));
    if Entry='WriteSL' then Exit(p375(Args));
    if Entry='WriteDL' then Exit(p378(Args));
    if Entry='WriteDF' then Exit(p384(Args));
    if Entry='WriteDFR' then Exit(p391(Args));
    if Entry='WriteDU' then Exit(p395(Args));
    if Entry='WriteIF' then Exit(p401(Args));
    if Entry='moveIF' then Exit(p408(Args));
    if Entry='IOend' then Exit(p416(Args));
    if Entry='fin' then Exit(p419(Args));
    if Entry='IOerror' then Exit(p420(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['ASCII.NL']);
  H.Require(['ASCII.SPACE']);
  H.Require(['BIO.CD']);
  H.Require(['BIO.UnLink']);
  H.Require(['Edit.ReadString']);
  H.Require(['ForIO.EnStatus']);
  H.Require(['ForIO.FLOAT']);
  H.Require(['ForIO.TRUNC']);
  H.Require(['ForIO.backspace']);
  H.Require(['ForIO.close']);
  H.Require(['ForIO.const']);
  H.Require(['ForIO.delete']);
  H.Require(['ForIO.direct']);
  H.Require(['ForIO.endfile']);
  H.Require(['ForIO.exchPar']);
  H.Require(['ForIO.formatted']);
  H.Require(['ForIO.freeformat']);
  H.Require(['ForIO.int']);
  H.Require(['ForIO.internal']);
  H.Require(['ForIO.keep']);
  H.Require(['ForIO.logic']);
  H.Require(['ForIO.new']);
  H.Require(['ForIO.nul']);
  H.Require(['ForIO.null']);
  H.Require(['ForIO.old']);
  H.Require(['ForIO.open']);
  H.Require(['ForIO.read']);
  H.Require(['ForIO.real']);
  H.Require(['ForIO.rewind']);
  H.Require(['ForIO.scratch']);
  H.Require(['ForIO.seq']);
  H.Require(['ForIO.slsh']);
  H.Require(['ForIO.sysIO']);
  H.Require(['ForIO.text']);
  H.Require(['ForIO.unformatted']);
  H.Require(['ForIO.unknown']);
  H.Require(['ForIO.write']);
  H.Require(['ForIO.zero']);
  H.Require(['FsPublic.FileName']);
  H.Require(['Heap.ALLOCATE']);
  H.Require(['Heap.DEALLOCATE']);
  H.Require(['Image.PeekNum']);
  H.Require(['Image.PeekReal']);
  H.Require(['Image.image']);
  H.Require(['Image.image0']);
  H.Require(['StdIO.Show']);
  H.Require(['StdIO.WriteLn']);
  H.Require(['StdIO.print']);
  H.Require(['Streams.Close']);
  H.Require(['Streams.Create']);
  H.Require(['Streams.GetC']);
  H.Require(['Streams.GetS']);
  H.Require(['Streams.Open']);
  H.Require(['Streams.Read']);
  H.Require(['Streams.Seek']);
  H.Require(['Streams.Stream']);
  H.Require(['Streams.Why?']);
  H.Require(['Streams.Write']);
  H.Require(['Strings.App']);
  H.Require(['Strings.AppStr']);
  H.Require(['Strings.Len']);
  H.Require(['Strings.Str0']);
  H.Require(['Strings.Str2']);
  Result:=Main([]);
end;
end.
