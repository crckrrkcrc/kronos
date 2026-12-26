unit bodk6i41;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { bootDSK }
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
    tmp118: ICell;
    tmp119: ICell;
    tmp120: ICell;
    tmp121: ICell;
    tmp122: ICell;
    tmp123: ICell;
    function p50(const A: array of ICell): ICell; { MOVE }
    var
      v51: ICell;
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v51:=A[0].V.Clone;
      v52:=A[1].V.Clone;
      v53:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p54(const A: array of ICell): ICell; { out }
    var
      v55: ICell;
      v56: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v55:=A[0].V.Clone;
      v56:=A[1].V.Clone;
      Result:=H.Call('bootDSK.CODE.out.3bb4221452',A);
    end;
    function p57(const A: array of ICell): ICell; { SETM }
    var
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v58:=A[0].V.Clone;
      Result:=H.Call('bootDSK.CODE.SETM.c6114fcdb9',A);
    end;
    function p59(const A: array of ICell): ICell; { GETM }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('bootDSK.CODE.GETM.a3a53b9218',A);
    end;
    function p60(const A: array of ICell): ICell; { exec }
    var
      v61: ICell;
      v62: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v61:=Scalar('BITSET');
      v62:=Scalar('INTEGER');
      StoreValue(v43.V.Deref.V.Item(Num(1).V.N),Character(255));
      p54([v3,Num(1)]);
      while True do begin
        ExCheckpoint;
        if ArcBinary('#',v44.V.Deref.V.Item(Num(3).V.N),Character(0)).V.Truth then begin
          v61.V.Put(CastTo(Scalar('BITSET'),v44.V.Deref.V.Item(Num(1).V.N)));
          StoreValue(v44.V.Deref.V.Item(Num(3).V.N),Character(0));
          if ArcBinary('IN',Num(2),v61).V.Truth then begin
            v62.V.Put(Num(0));
            if ArcBinary('IN',Num(4),v61).V.Truth then begin
              Builtin('INC',[v62,Num(1)]);
            end;
            if ArcBinary('IN',Num(5),v61).V.Truth then begin
              Builtin('INC',[v62,Num(2)]);
            end;
            if ArcUnary('NOT',ArcBinary('IN',Num(3),v61)).V.Truth then begin
              Builtin('INC',[v62,Num(4)]);
            end;
            v48.V.Item(v62.V.N).V.Field('mount').V.Put(Bool(False));
          end;
          if ArcBinary('IN',Num(0),v61).V.Truth then begin
            v49.V.Put(v61);
            Break;
          end;
        end;
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p63(const A: array of ICell): ICell; { reset }
    var
      v64: ICell;
      v65: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v64:=Scalar('ADDRESS');
      v65:=Scalar('BOOLEAN');
      p54([v3,Num(2)]);
      p54([v3,Num(0)]);
      v64.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v4,Num(4)))));
      StoreValue(v64.V.Deref.V.Item(Num(0).V.N),Character(1));
      StoreValue(v64.V.Deref.V.Item(Num(1).V.N),Character(0));
      StoreValue(v64.V.Deref.V.Item(Num(2).V.N),CastTo(Scalar('CHAR'),ArcBinary('MOD',v5,Num(16))));
      StoreValue(v64.V.Deref.V.Item(Num(3).V.N),Character(0));
      StoreValue(v64.V.Deref.V.Item(Num(4).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',v5,Num(16))));
      StoreValue(v64.V.Deref.V.Item(Num(5).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',v5,Num(4096))));
      StoreValue(v43.V.Deref.V.Item(Num(0).V.N),Character(1));
      StoreValue(v43.V.Deref.V.Item(Num(2).V.N),CastTo(Scalar('CHAR'),ArcBinary('MOD',ArcBinary('+',v6,Num(4)),Num(16))));
      StoreValue(v43.V.Deref.V.Item(Num(3).V.N),Character(0));
      StoreValue(v43.V.Deref.V.Item(Num(4).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',ArcBinary('+',v6,Num(4)),Num(16))));
      StoreValue(v43.V.Deref.V.Item(Num(5).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',ArcBinary('+',v6,Num(4)),Num(4096))));
      StoreValue(v43.V.Deref.V.Item(Num(8).V.N),Character(1));
      StoreValue(v43.V.Deref.V.Item(Num(10).V.N),CastTo(Scalar('CHAR'),ArcBinary('MOD',ArcBinary('+',v5,Num(14)),Num(16))));
      StoreValue(v43.V.Deref.V.Item(Num(11).V.N),Character(0));
      StoreValue(v43.V.Deref.V.Item(Num(12).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',ArcBinary('+',v5,Num(14)),Num(16))));
      StoreValue(v43.V.Deref.V.Item(Num(13).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',ArcBinary('+',v5,Num(14)),Num(4096))));
      StoreValue(v43.V.Deref.V.Item(Num(14).V.N),Character(4));
      StoreValue(v43.V.Deref.V.Item(Num(15).V.N),Character(0));
      StoreValue(v44.V.Deref.V.Item(Num(2).V.N),Character(0));
      StoreValue(v44.V.Deref.V.Item(Num(3).V.N),Character(0));
      StoreValue(v44.V.Deref.V.Item(Num(4).V.N),Character(0));
      StoreValue(v44.V.Deref.V.Item(Num(5).V.N),Character(0));
      StoreValue(v44.V.Deref.V.Item(Num(6).V.N),Character(0));
      StoreValue(v44.V.Deref.V.Item(Num(7).V.N),Character(0));
      StoreValue(v43.V.Deref.V.Item(Num(1).V.N),Character(255));
      p54([v3,Num(1)]);
      repeat
        ExCheckpoint;
      until ArcBinary('=',v43.V.Deref.V.Item(Num(1).V.N),Character(0)).V.Truth;
      StoreValue(v44.V.Deref.V.Item(Num(3).V.N),Character(0));
      StoreValue(v44.V.Deref.V.Item(Num(8).V.N),CastTo(Scalar('CHAR'),ArcBinary('MOD',v7,Num(16))));
      StoreValue(v44.V.Deref.V.Item(Num(9).V.N),Character(0));
      StoreValue(v44.V.Deref.V.Item(Num(10).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',v7,Num(16))));
      StoreValue(v44.V.Deref.V.Item(Num(11).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',v7,Num(4096))));
      StoreValue(v45.V.Deref.V.Item(Num(0).V.N),Character(0));
      StoreValue(v45.V.Deref.V.Item(Num(1).V.N),Character(0));
      StoreValue(v45.V.Deref.V.Item(Num(2).V.N),Character(0));
      StoreValue(v45.V.Deref.V.Item(Num(3).V.N),Character(0));
      StoreValue(v45.V.Deref.V.Item(Num(26).V.N),Character(0));
      StoreValue(v45.V.Deref.V.Item(Num(27).V.N),Character(0));
      StoreValue(v45.V.Deref.V.Item(Num(28).V.N),Character(0));
      StoreValue(v45.V.Deref.V.Item(Num(29).V.N),Character(0));
      Exit(Bool(False).V.Clone);
    end;
    function p66(const A: array of ICell): ICell; { wrPWW }
    var
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
      v73: ICell;
      v74: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v67:=A[0].V.Clone;
      v68:=A[1].V.Clone;
      v69:=A[2].V.Clone;
      v70:=A[3].V.Clone;
      v71:=A[4].V.Clone;
      v72:=A[5].V.Clone;
      v73:=A[6].V.Clone;
      v74:=Scalar('INTEGER');
      if ArcBinary('<',v67,Num(4)).V.Truth then begin
        StoreValue(v45.V.Deref.V.Item(Num(8).V.N),Character(3));
      end
      else begin
        StoreValue(v45.V.Deref.V.Item(Num(8).V.N),Character(0));
      end;
      StoreValue(v45.V.Deref.V.Item(Num(9).V.N),Character(0));
      StoreValue(v45.V.Deref.V.Item(Num(10).V.N),CastTo(Scalar('CHAR'),ArcBinary('MOD',v67,Num(4))));
      StoreValue(v45.V.Deref.V.Item(Num(11).V.N),CastTo(Scalar('CHAR'),v72));
      StoreValue(v45.V.Deref.V.Item(Num(12).V.N),Character(1));
      StoreValue(v45.V.Deref.V.Item(Num(13).V.N),Character(0));
      StoreValue(v45.V.Deref.V.Item(Num(14).V.N),CastTo(Scalar('CHAR'),v68));
      StoreValue(v45.V.Deref.V.Item(Num(15).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',v68,Num(8))));
      StoreValue(v45.V.Deref.V.Item(Num(16).V.N),CastTo(Scalar('CHAR'),v69));
      StoreValue(v45.V.Deref.V.Item(Num(17).V.N),CastTo(Scalar('CHAR'),v70));
      if ArcBinary('=',v73,Scalar('ADDRESS')).V.Truth then begin
        StoreValue(v45.V.Deref.V.Item(Num(18).V.N),Character(0));
        StoreValue(v45.V.Deref.V.Item(Num(19).V.N),Character(0));
        StoreValue(v45.V.Deref.V.Item(Num(20).V.N),Character(0));
        StoreValue(v45.V.Deref.V.Item(Num(21).V.N),Character(0));
      end
      else begin
        v74.V.Put(ArcBinary('*',ArcBinary('-',CastTo(Scalar('INTEGER'),v73),Num(15728640)),Num(4)));
        Builtin('ASSERT',[ArcBinary('>=',v74,Num(0))]);
        StoreValue(v45.V.Deref.V.Item(Num(18).V.N),CastTo(Scalar('CHAR'),ArcBinary('MOD',v74,Num(16))));
        StoreValue(v45.V.Deref.V.Item(Num(19).V.N),Character(0));
        StoreValue(v45.V.Deref.V.Item(Num(20).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',v74,Num(16))));
        StoreValue(v45.V.Deref.V.Item(Num(21).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',v74,Num(4096))));
      end;
      StoreValue(v45.V.Deref.V.Item(Num(22).V.N),CastTo(Scalar('CHAR'),v71));
      StoreValue(v45.V.Deref.V.Item(Num(23).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',v71,Num(8))));
      StoreValue(v45.V.Deref.V.Item(Num(24).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',v71,Num(16))));
      StoreValue(v45.V.Deref.V.Item(Num(25).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',v71,Num(24))));
    end;
    function p75(const A: array of ICell): ICell; { set_type }
    var
      v76: ICell;
      tmp77: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v76:=A[0].V.Clone;
      tmp77:=v48.V.Item(v76.V.N);
      StoreValue(v46.V.Deref.V.Item(Num(0).V.N),CastTo(Scalar('CHAR'),ArcField(H,[tmp77],'cyls','bootDSK.cyls')));
      StoreValue(v46.V.Deref.V.Item(Num(1).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',ArcField(H,[tmp77],'cyls','bootDSK.cyls'),Num(8))));
      StoreValue(v46.V.Deref.V.Item(Num(2).V.N),Character(0));
      StoreValue(v46.V.Deref.V.Item(Num(3).V.N),CastTo(Scalar('CHAR'),ArcField(H,[tmp77],'heads','bootDSK.heads')));
      StoreValue(v46.V.Deref.V.Item(Num(4).V.N),CastTo(Scalar('CHAR'),ArcField(H,[tmp77],'sec_no','bootDSK.sec_no')));
      StoreValue(v46.V.Deref.V.Item(Num(5).V.N),CastTo(Scalar('CHAR'),ArcField(H,[tmp77],'sec_sz','bootDSK.sec_sz')));
      StoreValue(v46.V.Deref.V.Item(Num(6).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',ArcField(H,[tmp77],'sec_sz','bootDSK.sec_sz'),Num(8))));
      if ArcBinary('<',v76,Num(4)).V.Truth then begin
        StoreValue(v46.V.Deref.V.Item(Num(7).V.N),Character(1));
      end
      else begin
        StoreValue(v46.V.Deref.V.Item(Num(7).V.N),Character(0));
      end;
      p66([v76,Num(0),Num(0),Num(0),Num(8),Num(0),v46]);
      Exit(p60([]).V.Clone);
    end;
    function p78(const A: array of ICell): ICell; { err? }
    var
      v79: ICell;
      v80: ICell;
      v81: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v79:=A[0];
      v80:=Scalar('INTEGER');
      v81:=Scalar('BITSET');
      v79.V.Put(Bool(False));
      if ArcBinary('#',v49,Scalar('BITSET')).V.Truth then begin
        v81.V.Put(v49);
        v49.V.Put(Scalar('BITSET'));
        if ArcUnary('NOT',ArcBinary('IN',Num(7),v81)).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        v79.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(6),v81)));
        v80.V.Put(Num(0));
        if ArcBinary('IN',Num(4),v81).V.Truth then begin
          Builtin('INC',[v80]);
        end;
        if ArcBinary('IN',Num(5),v81).V.Truth then begin
          Builtin('INC',[v80,Num(2)]);
        end;
        p66([v80,Num(0),Num(0),Num(0),Num(12),Num(1),v46]);
        if p60([]).V.Truth then begin
          Exit(v24.V.Clone);
        end;
        if ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),v46.V.Deref.V.Item(Num(1).V.N))).V.Truth then begin
          Exit(v41.V.Clone);
        end;
        if ArcBinary('IN',Num(3),CastTo(Scalar('BITSET'),v46.V.Deref.V.Item(Num(1).V.N))).V.Truth then begin
          Exit(v25.V.Clone);
        end;
        if ArcBinary('IN',Num(4),CastTo(Scalar('BITSET'),v46.V.Deref.V.Item(Num(1).V.N))).V.Truth then begin
          Exit(v39.V.Clone);
        end;
        if ArcBinary('IN',Num(6),CastTo(Scalar('BITSET'),v46.V.Deref.V.Item(Num(1).V.N))).V.Truth then begin
          Exit(v41.V.Clone);
        end;
        if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),v46.V.Deref.V.Item(Num(1).V.N))).V.Truth then begin
          Exit(v15.V.Clone);
        end;
        if ArcBinary('IN',Num(3),CastTo(Scalar('BITSET'),v46.V.Deref.V.Item(Num(2).V.N))).V.Truth then begin
          Exit(v38.V.Clone);
        end;
        if ArcBinary('IN',Num(4),CastTo(Scalar('BITSET'),v46.V.Deref.V.Item(Num(2).V.N))).V.Truth then begin
          Exit(v37.V.Clone);
        end;
        if ArcBinary('IN',Num(5),CastTo(Scalar('BITSET'),v46.V.Deref.V.Item(Num(2).V.N))).V.Truth then begin
          Exit(v22.V.Clone);
        end;
        if ArcBinary('IN',Num(6),CastTo(Scalar('BITSET'),v46.V.Deref.V.Item(Num(2).V.N))).V.Truth then begin
          Exit(v34.V.Clone);
        end;
        if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),v46.V.Deref.V.Item(Num(2).V.N))).V.Truth then begin
          Exit(v34.V.Clone);
        end;
        Exit(Bool(True).V.Clone);
      end
      else begin
        Exit(v24.V.Clone);
      end;
    end;
    function p82(const A: array of ICell): ICell; { read_sec }
    var
      v83: ICell;
      v84: ICell;
      v85: ICell;
      v86: ICell;
      v87: ICell;
      v88: ICell;
      v89: ICell;
      v90: ICell;
      v91: ICell;
      v92: ICell;
      tmp93: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v83:=A[0].V.Clone;
      v84:=A[1].V.Clone;
      v85:=A[2].V.Clone;
      v86:=A[3].V.Clone;
      v87:=Scalar('BOOLEAN');
      v88:=Scalar('BOOLEAN');
      v89:=Scalar('INTEGER');
      v90:=Scalar('INTEGER');
      v91:=Scalar('INTEGER');
      v92:=Scalar('INTEGER');
      tmp93:=v48.V.Item(v83.V.N);
      v91.V.Put(ArcBinary('DIV',v84,ArcField(H,[tmp93],'sec_no','bootDSK.sec_no')));
      v84.V.Put(ArcBinary('MOD',v84,ArcField(H,[tmp93],'sec_no','bootDSK.sec_no')));
      v92.V.Put(ArcBinary('DIV',v91,ArcField(H,[tmp93],'heads','bootDSK.heads')));
      v91.V.Put(ArcBinary('MOD',v91,ArcField(H,[tmp93],'heads','bootDSK.heads')));
      if ArcBinary('<',v83,Num(4)).V.Truth then begin
        Builtin('INC',[v84]);
      end;
      v89.V.Put(Num(8));
      repeat
        ExCheckpoint;
        p66([v83,v92,v91,v84,v86,Num(4),v85]);
        v87.V.Put(p60([]));
        if ArcUnary('NOT',v87).V.Truth then begin
          v87.V.Put(p78([v88]));
        end
        else begin
          v88.V.Put(Bool(False));
        end;
        Builtin('DEC',[v89]);
      until Bool(Bool(ArcUnary('NOT',v87).V.Truth or ArcUnary('NOT',v88).V.Truth).V.Truth or ArcBinary('=',v89,Num(0)).V.Truth).V.Truth;
      Exit(v87.V.Clone);
    end;
    function p94(const A: array of ICell): ICell; { mount }
    var
      v95: ICell;
      v96: ICell;
      v97: ICell;
      v98: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v95:=A[0].V.Clone;
      v96:=Scalar('BOOLEAN');
      v97:=Scalar('BOOLEAN');
      v98:=Scalar('BITSET');
      v96.V.Put(p82([v95,Num(0),v47,Num(1)]));
      if v96.V.Truth then begin
        Exit(v96.V.Clone);
      end;
      p66([v95,Num(0),Num(0),Num(1),Num(5),Num(3),v47]);
      v96.V.Put(p60([]));
      if ArcUnary('NOT',v96).V.Truth then begin
        v96.V.Put(p78([v97]));
      end;
      if ArcUnary('NOT',v96).V.Truth then begin
        v98.V.Put(ArcBinary('*',CastTo(Scalar('BITSET'),v47.V.Deref.V.Item(Num(4).V.N)),AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil)));
        if ArcBinary('=',v98,Scalar('BITSET')).V.Truth then begin
          v48.V.Item(v95.V.N).V.Field('sec_sz').V.Put(Num(128));
        end;
        if ArcBinary('=',v98,AddRange(Scalar('BITSET'),Num(4),nil)).V.Truth then begin
          v48.V.Item(v95.V.N).V.Field('sec_sz').V.Put(Num(256));
        end;
        if ArcBinary('=',v98,AddRange(Scalar('BITSET'),Num(5),nil)).V.Truth then begin
          v48.V.Item(v95.V.N).V.Field('sec_sz').V.Put(Num(512));
        end;
        if ArcBinary('=',v98,AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil)).V.Truth then begin
          v48.V.Item(v95.V.N).V.Field('sec_sz').V.Put(Num(1024));
        end;
      end;
      Exit(v96.V.Clone);
    end;
    function p99(const A: array of ICell): ICell; { DKRead }
    var
      v100: ICell;
      v101: ICell;
      v102: ICell;
      v103: ICell;
      v104: ICell;
      v105: ICell;
      v106: ICell;
      v107: ICell;
      v108: ICell;
      tmp109: Integer;
      tmp110: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v100:=A[0].V.Clone;
      v101:=A[1].V.Clone;
      v102:=A[2].V.Clone;
      v103:=A[3].V.Clone;
      v104:=Scalar('BOOLEAN');
      v105:=Scalar('BOOLEAN');
      v106:=Scalar('INTEGER');
      v107:=Scalar('INTEGER');
      v108:=Scalar('ADDRESS');
      if Bool(ArcBinary('<',v100,Num(0)).V.Truth or ArcBinary('>',v100,Builtin('HIGH',[v48])).V.Truth).V.Truth then begin
        Exit(v17.V.Clone);
      end;
      v107.V.Put(ArcBinary('DIV',ArcBinary('*',v101,Num(4096)),v48.V.Item(v100.V.N).V.Field('sec_sz')));
      v105.V.Put(Bool(ArcBinary('>=',v102,CastTo(Scalar('ADDRESS'),Num(15728640))).V.Truth and ArcBinary('<=',v102,CastTo(Scalar('ADDRESS'),Num(15990783))).V.Truth));
      if v105.V.Truth then begin
        v104.V.Put(p82([v100,v107,v102,v103]));
      end
      else begin
        v104.V.Put(p82([v100,v107,v47,v103]));
        p50([v102,v47,ArcBinary('DIV',v103,Num(4))]);
        v108.V.Put(v102);
        v106.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('-',CastTo(Scalar('BITSET'),v103),AddRange(Scalar('BITSET'),Num(0),Num(1)))));
        tmp109 := ArcBinary('-',v103,Num(1)).V.N;
        tmp110 := Num(1).V.N;
        while InLoop(v106,tmp109,tmp110) do begin
          ExCheckpoint;
          StoreValue(v108.V.Deref.V.Item(v106.V.N),v47.V.Deref.V.Item(v106.V.N));
          Advance(v106,tmp110);
        end;
      end;
      Exit(v104.V.Clone);
    end;
    function p111(const A: array of ICell): ICell; { InitDK }
    var
      v112: ICell;
      v113: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v112:=Scalar('BOOLEAN');
      v113:=Scalar('BOOLEAN');
      v43.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v5,Num(4)))));
      v44.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v6,Num(4)))));
      v45.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v7,Num(4)))));
      v46.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v8,Num(4)))));
      v47.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v9,Num(4)))));
      v49.V.Put(Scalar('BITSET'));
      if p63([]).V.Truth then begin
        Exit(v24.V.Clone);
      end;
      if p75([v1]).V.Truth then begin
        Exit(v24.V.Clone);
      end;
      v112.V.Put(p78([v113]));
      if Bool(v112.V.Truth and ArcBinary('#',v112,v41).V.Truth).V.Truth then begin
        Exit(v112.V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p114(const A: array of ICell): ICell; { read_block }
    var
      v115: ICell;
      v116: ICell;
      v117: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v115:=A[0].V.Clone;
      v116:=A[1].V.Clone;
      v117:=A[2];
      v117.V.Put(CastTo(Scalar('INTEGER'),p99([v1,v115,v116,Num(4096)])));
    end;
  begin
    Result:=nil;
    v1:=Num(4);
    v2:=Num(61408);
    v3:=ArcBinary('<<',v2,Num(30));
    v4:=ArcBinary('*',v2,Num(16));
    v5:=Num(786432);
    v6:=ArcBinary('+',v5,Num(16));
    v7:=ArcBinary('+',v6,Num(16));
    v8:=ArcBinary('+',v7,Num(30));
    v9:=ArcBinary('+',v8,Num(12));
    v10:=ArcBinary('+',v9,Num(4096));
    v11:=Num(30);
    v12:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(0)));
    v13:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(1)));
    v14:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(2)));
    v15:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(3)));
    v16:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(4)));
    v17:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(5)));
    v18:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(6)));
    v19:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(7)));
    v20:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(8)));
    v21:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(9)));
    v22:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(10)));
    v23:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(11)));
    v24:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(12)));
    v25:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(13)));
    v26:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(14)));
    v27:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(15)));
    v28:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(16)));
    v29:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(17)));
    v30:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(18)));
    v31:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(19)));
    v32:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(20)));
    v33:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(21)));
    v34:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(25)));
    v35:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(26)));
    v36:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(27)));
    v37:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(28)));
    v38:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(29)));
    v39:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(30)));
    v40:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(31)));
    v41:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(32)));
    v42:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v11,Num(33)));
    v43:=Scalar('ADDRESS');
    v44:=Scalar('ADDRESS');
    v45:=Scalar('ADDRESS');
    v46:=Scalar('ADDRESS');
    v47:=Scalar('ADDRESS');
    v48:=ArcVector(Num(0),Num(5),ArcRecord(['cyls','heads','sec_no','sec_sz','mount'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BOOLEAN')]));
    v49:=Scalar('BITSET');
    tmp118:=v48.V.Item(Num(0).V.N);
    ArcField(H,[tmp118],'cyls','bootDSK.cyls').V.Put(Num(80));
    ArcField(H,[tmp118],'heads','bootDSK.heads').V.Put(Num(1));
    ArcField(H,[tmp118],'sec_no','bootDSK.sec_no').V.Put(Num(4));
    ArcField(H,[tmp118],'sec_sz','bootDSK.sec_sz').V.Put(Num(1024));
    Callback(@p94).V.Put(Bool(False));
    tmp119:=v48.V.Item(Num(1).V.N);
    ArcField(H,[tmp119],'cyls','bootDSK.cyls').V.Put(Num(40));
    ArcField(H,[tmp119],'heads','bootDSK.heads').V.Put(Num(2));
    ArcField(H,[tmp119],'sec_no','bootDSK.sec_no').V.Put(Num(5));
    ArcField(H,[tmp119],'sec_sz','bootDSK.sec_sz').V.Put(Num(1024));
    Callback(@p94).V.Put(Bool(False));
    tmp120:=v48.V.Item(Num(2).V.N);
    ArcField(H,[tmp120],'cyls','bootDSK.cyls').V.Put(Num(40));
    ArcField(H,[tmp120],'heads','bootDSK.heads').V.Put(Num(2));
    ArcField(H,[tmp120],'sec_no','bootDSK.sec_no').V.Put(Num(5));
    ArcField(H,[tmp120],'sec_sz','bootDSK.sec_sz').V.Put(Num(1024));
    Callback(@p94).V.Put(Bool(False));
    tmp121:=v48.V.Item(Num(3).V.N);
    ArcField(H,[tmp121],'cyls','bootDSK.cyls').V.Put(Num(40));
    ArcField(H,[tmp121],'heads','bootDSK.heads').V.Put(Num(2));
    ArcField(H,[tmp121],'sec_no','bootDSK.sec_no').V.Put(Num(5));
    ArcField(H,[tmp121],'sec_sz','bootDSK.sec_sz').V.Put(Num(1024));
    Callback(@p94).V.Put(Bool(False));
    tmp122:=v48.V.Item(Num(4).V.N);
    ArcField(H,[tmp122],'cyls','bootDSK.cyls').V.Put(Num(320));
    ArcField(H,[tmp122],'heads','bootDSK.heads').V.Put(Num(8));
    ArcField(H,[tmp122],'sec_no','bootDSK.sec_no').V.Put(Num(9));
    ArcField(H,[tmp122],'sec_sz','bootDSK.sec_sz').V.Put(Num(1024));
    Callback(@p94).V.Put(Bool(True));
    tmp123:=v48.V.Item(Num(5).V.N);
    ArcField(H,[tmp123],'cyls','bootDSK.cyls').V.Put(Num(320));
    ArcField(H,[tmp123],'heads','bootDSK.heads').V.Put(Num(8));
    ArcField(H,[tmp123],'sec_no','bootDSK.sec_no').V.Put(Num(9));
    ArcField(H,[tmp123],'sec_sz','bootDSK.sec_sz').V.Put(Num(1024));
    Callback(@p94).V.Put(Bool(True));
    H.Lookup('bootDSK.boot_device').V.Put(TextValue(#100#107#48));
    H.Lookup('bootDSK.boot_device').V.Item(Num(2).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v1)));
    if p111([]).V.Truth then begin
    end;
    if Entry='MOVE' then Exit(p50(Args));
    if Entry='out' then Exit(p54(Args));
    if Entry='SETM' then Exit(p57(Args));
    if Entry='GETM' then Exit(p59(Args));
    if Entry='exec' then Exit(p60(Args));
    if Entry='reset' then Exit(p63(Args));
    if Entry='wrPWW' then Exit(p66(Args));
    if Entry='set_type' then Exit(p75(Args));
    if Entry='err?' then Exit(p78(Args));
    if Entry='read_sec' then Exit(p82(Args));
    if Entry='mount' then Exit(p94(Args));
    if Entry='DKRead' then Exit(p99(Args));
    if Entry='InitDK' then Exit(p111(Args));
    if Entry='read_block' then Exit(p114(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['bootDSK.CODE.GETM.a3a53b9218']);
  H.Require(['bootDSK.CODE.SETM.c6114fcdb9']);
  H.Require(['bootDSK.CODE.out.3bb4221452']);
  H.Require(['bootDSK.boot_device']);
  Result:=Main([]);
end;
end.
