unit igd;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { pedGD }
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
    v28: ICell;
    v340: ICell;
    tmp341: Integer;
    tmp342: Integer;
    tmp343: Integer;
    tmp344: Integer;
    function p10(const A: array of ICell): ICell; { rep_dot }
    var
      v11: ICell;
      v12: ICell;
      v13: ICell;
      tmp14: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v11:=A[0].V.Clone;
      v12:=A[1].V.Clone;
      v13:=Scalar('ADDRESS');
      tmp14:=H.Lookup('pedGD.bitmap').V.Deref;
      if ArcBinary('#',ArcBinary('+',CastTo(Scalar('BITSET'),ArcBinary('<',v11,v1)),CastTo(Scalar('BITSET'),ArcBinary('>',v11,v2))),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      if ArcBinary('#',ArcBinary('+',CastTo(Scalar('BITSET'),ArcBinary('<',v12,v3)),CastTo(Scalar('BITSET'),ArcBinary('>',v12,v4))),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      v13.V.Put(ArcBinary('+',Builtin('ADR',[v7.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',ArcBinary('-',ArcField(H,[tmp14],'sizey','pedGD.sizey'),Num(1)),v12),ArcField(H,[tmp14],'step','pedGD.step')).V.N)]),ArcBinary('DIV',v11,Num(32))));
      Builtin('INCL',[v13.V.Deref,ArcBinary('MOD',v11,Num(32))]);
    end;
    function p15(const A: array of ICell): ICell; { bic_dot }
    var
      v16: ICell;
      v17: ICell;
      v18: ICell;
      tmp19: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v16:=A[0].V.Clone;
      v17:=A[1].V.Clone;
      v18:=Scalar('ADDRESS');
      tmp19:=H.Lookup('pedGD.bitmap').V.Deref;
      if ArcBinary('#',ArcBinary('+',CastTo(Scalar('BITSET'),ArcBinary('<',v16,v1)),CastTo(Scalar('BITSET'),ArcBinary('>',v16,v2))),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      if ArcBinary('#',ArcBinary('+',CastTo(Scalar('BITSET'),ArcBinary('<',v17,v3)),CastTo(Scalar('BITSET'),ArcBinary('>',v17,v4))),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      v18.V.Put(ArcBinary('+',Builtin('ADR',[v7.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',ArcBinary('-',ArcField(H,[tmp19],'sizey','pedGD.sizey'),Num(1)),v17),ArcField(H,[tmp19],'step','pedGD.step')).V.N)]),ArcBinary('DIV',v16,Num(32))));
      Builtin('EXCL',[v18.V.Deref,ArcBinary('MOD',v16,Num(32))]);
    end;
    function p20(const A: array of ICell): ICell; { xor_dot }
    var
      v21: ICell;
      v22: ICell;
      v23: ICell;
      tmp24: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v21:=A[0].V.Clone;
      v22:=A[1].V.Clone;
      v23:=Scalar('ADDRESS');
      tmp24:=H.Lookup('pedGD.bitmap').V.Deref;
      if ArcBinary('#',ArcBinary('+',CastTo(Scalar('BITSET'),ArcBinary('<',v21,v1)),CastTo(Scalar('BITSET'),ArcBinary('>',v21,v2))),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      if ArcBinary('#',ArcBinary('+',CastTo(Scalar('BITSET'),ArcBinary('<',v22,v3)),CastTo(Scalar('BITSET'),ArcBinary('>',v22,v4))),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      v23.V.Put(ArcBinary('+',Builtin('ADR',[v7.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',ArcBinary('-',ArcField(H,[tmp24],'sizey','pedGD.sizey'),Num(1)),v22),ArcField(H,[tmp24],'step','pedGD.step')).V.N)]),ArcBinary('DIV',v21,Num(32))));
      StoreValue(v23.V.Deref,ArcBinary('/',v23.V.Deref,AddRange(Scalar('BITSET'),ArcBinary('MOD',v21,Num(32)),nil)));
    end;
    function p25(const A: array of ICell): ICell; { dot }
    var
      v26: ICell;
      v27: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v26:=A[0].V.Clone;
      v27:=A[1].V.Clone;
      H.Lookup('pedGD.bitmap').V.Deref.V.Field('dot').V.Invoke([v26,v27]).V.Invoke([]);
    end;
    function p29(const A: array of ICell): ICell; { poly }
    var
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
      v73: ICell;
      tmp74: ICell;
      tmp75: ICell;
      function p34(const A: array of ICell): ICell; { rep_poly }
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
        tmp44: ICell;
      begin
        Result:=nil;
        CheckCount(A,4);
        v35:=A[0].V.Clone;
        v36:=A[1].V.Clone;
        v37:=A[2].V.Clone;
        v38:=A[3].V.Clone;
        v39:=Scalar('ADDRESS');
        v40:=Scalar('ADDRESS');
        v41:=Scalar('INTEGER');
        v42:=Scalar('INTEGER');
        v43:=Scalar('INTEGER');
        v43.V.Put(ArcBinary('-',v37,v35));
        v42.V.Put(ArcBinary('MOD',v35,Num(32)));
        tmp44:=H.Lookup('pedGD.bitmap').V.Deref;
        v41.V.Put(ArcField(H,[tmp44],'step','pedGD.step'));
        v39.V.Put(Builtin('ADR',[v7.V.Deref.V.Item(ArcBinary('*',v36,v41).V.N)]));
        v40.V.Put(ArcBinary('+',v39,ArcBinary('*',ArcBinary('-',v38,v36),v41)));
        repeat
          ExCheckpoint;
          H.Call('pedGD.BBLT',[v39,v35,Builtin('ADR',[H.Lookup('pedGD.p11')]),v42,v43]);
          v39.V.Put(ArcBinary('+',v39,v41));
        until ArcBinary('>=',v39,v40).V.Truth;
      end;
      function p45(const A: array of ICell): ICell; { bic_poly }
      var
        v46: ICell;
        v47: ICell;
        v48: ICell;
        v49: ICell;
        v50: ICell;
        v51: ICell;
        v52: ICell;
        v53: ICell;
        v54: ICell;
        tmp55: ICell;
      begin
        Result:=nil;
        CheckCount(A,4);
        v46:=A[0].V.Clone;
        v47:=A[1].V.Clone;
        v48:=A[2].V.Clone;
        v49:=A[3].V.Clone;
        v50:=Scalar('ADDRESS');
        v51:=Scalar('ADDRESS');
        v52:=Scalar('INTEGER');
        v53:=Scalar('INTEGER');
        v54:=Scalar('INTEGER');
        v54.V.Put(ArcBinary('-',v48,v46));
        v53.V.Put(ArcBinary('MOD',v46,Num(32)));
        tmp55:=H.Lookup('pedGD.bitmap').V.Deref;
        v52.V.Put(ArcField(H,[tmp55],'step','pedGD.step'));
        v50.V.Put(Builtin('ADR',[v7.V.Deref.V.Item(ArcBinary('*',v47,v52).V.N)]));
        v51.V.Put(ArcBinary('+',v50,ArcBinary('*',ArcBinary('-',v49,v47),v52)));
        repeat
          ExCheckpoint;
          H.Call('pedGD.BBLT',[v50,v46,Builtin('ADR',[H.Lookup('pedGD.p00')]),v53,v54]);
          v50.V.Put(ArcBinary('+',v50,v52));
        until ArcBinary('>=',v50,v51).V.Truth;
      end;
      function p56(const A: array of ICell): ICell; { xor_poly }
      var
        v57: ICell;
        v58: ICell;
        v59: ICell;
        v60: ICell;
        v61: ICell;
        v62: ICell;
        v63: ICell;
        v64: ICell;
        v65: ICell;
        v66: ICell;
        v67: ICell;
        tmp68: ICell;
      begin
        Result:=nil;
        CheckCount(A,4);
        v57:=A[0].V.Clone;
        v58:=A[1].V.Clone;
        v59:=A[2].V.Clone;
        v60:=A[3].V.Clone;
        v61:=Scalar('ADDRESS');
        v62:=Scalar('ADDRESS');
        v63:=Scalar('INTEGER');
        v64:=Scalar('INTEGER');
        v65:=Scalar('INTEGER');
        v66:=Scalar('ADDRESS');
        v67:=Scalar('ADDRESS');
        v65.V.Put(ArcBinary('-',v59,v57));
        v64.V.Put(ArcBinary('MOD',v57,Num(32)));
        tmp68:=H.Lookup('pedGD.bitmap').V.Deref;
        v63.V.Put(ArcField(H,[tmp68],'step','pedGD.step'));
        v61.V.Put(Builtin('ADR',[v7.V.Deref.V.Item(ArcBinary('*',v58,v63).V.N)]));
        v62.V.Put(ArcBinary('+',v61,ArcBinary('*',ArcBinary('-',v60,v58),v63)));
        if ArcBinary('>',ArcBinary('+',ArcBinary('DIV',ArcBinary('+',v65,Num(31)),Num(32)),Num(1)),Builtin('HIGH',[v28])).V.Truth then begin
          v67.V.Put(Builtin('ADR',[v28.V.Item(Builtin('HIGH',[v28]).V.N)]));
        end
        else begin
          v67.V.Put(Builtin('ADR',[v28.V.Item(ArcBinary('+',ArcBinary('DIV',ArcBinary('+',v65,Num(31)),Num(32)),Num(1)).V.N)]));
        end;
        repeat
          ExCheckpoint;
          H.Call('pedGD.BBLT',[Builtin('ADR',[v28]),v64,v61,v57,v65]);
          v66.V.Put(Builtin('ADR',[v28]));
          repeat
            ExCheckpoint;
            StoreValue(v66.V.Deref,ArcBinary('/',CastTo(Scalar('BITSET'),v66.V.Deref),AddRange(Scalar('BITSET'),Num(0),Num(31))));
            v66.V.Put(ArcBinary('+',v66,Num(1)));
          until ArcBinary('>',v66,v67).V.Truth;
          H.Call('pedGD.BBLT',[v61,v57,Builtin('ADR',[v28]),v64,v65]);
          v61.V.Put(ArcBinary('+',v61,v63));
        until ArcBinary('>=',v61,v62).V.Truth;
      end;
    begin
      Result:=nil;
      CheckCount(A,4);
      v30:=A[0].V.Clone;
      v31:=A[1].V.Clone;
      v32:=A[2].V.Clone;
      v33:=A[3].V.Clone;
      v69:=Scalar('INTEGER');
      v70:=Scalar('INTEGER');
      v71:=Scalar('INTEGER');
      v72:=Scalar('INTEGER');
      v73:=Scalar('INTEGER');
      tmp74:=H.Lookup('pedGD.bitmap').V.Deref;
      v70.V.Put(v4);
      v71.V.Put(v3);
      v72.V.Put(v1);
      v73.V.Put(v2);
      if Bool(Bool(ArcBinary('<',v30,v72).V.Truth and ArcBinary('<',v32,v72).V.Truth).V.Truth or Bool(ArcBinary('>',v30,v73).V.Truth and ArcBinary('>',v32,v73).V.Truth).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(Bool(ArcBinary('<',v31,v71).V.Truth and ArcBinary('<',v33,v71).V.Truth).V.Truth or Bool(ArcBinary('>',v31,v70).V.Truth and ArcBinary('>',v33,v70).V.Truth).V.Truth).V.Truth then begin
        Exit;
      end;
      if ArcBinary('>',v30,v32).V.Truth then begin
        v69.V.Put(v30);
        v30.V.Put(v32);
        v32.V.Put(v69);
      end;
      if ArcBinary('<',v31,v33).V.Truth then begin
        v69.V.Put(v31);
        v31.V.Put(v33);
        v33.V.Put(v69);
      end;
      if ArcBinary('<',v30,v72).V.Truth then begin
        v30.V.Put(v72);
      end;
      if ArcBinary('>',v32,v73).V.Truth then begin
        v32.V.Put(v73);
      end;
      if ArcBinary('>',v31,v70).V.Truth then begin
        v31.V.Put(v70);
      end;
      if ArcBinary('<',v33,v71).V.Truth then begin
        v33.V.Put(v71);
      end;
      v31.V.Put(ArcBinary('-',ArcBinary('-',ArcField(H,[tmp74],'sizey','pedGD.sizey'),Num(1)),v31));
      v33.V.Put(ArcBinary('-',ArcBinary('-',ArcField(H,[tmp74],'sizey','pedGD.sizey'),Num(1)),v33));
      tmp75 := v6.V.Clone;
      if Matches(tmp75,Num(0),nil) or Matches(tmp75,Num(1),nil) then begin
        p34([v30,v31,v32,v33]);
      end else
      if Matches(tmp75,Num(2),nil) then begin
        p56([v30,v31,v32,v33]);
      end else
      if Matches(tmp75,Num(3),nil) then begin
        p45([v30,v31,v32,v33]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p76(const A: array of ICell): ICell; { dot_circ }
    var
      v77: ICell;
      v78: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
      v82: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v77:=A[0].V.Clone;
      v78:=A[1].V.Clone;
      v79:=A[2].V.Clone;
      v80:=Scalar('INTEGER');
      v81:=Scalar('INTEGER');
      v82:=Scalar('INTEGER');
      if ArcBinary('<',v79,Num(1)).V.Truth then begin
        p25([v77,v78]);
        Exit;
      end;
      v80.V.Put(v79);
      v81.V.Put(Num(0));
      v82.V.Put(v79);
      repeat
        ExCheckpoint;
        p25([ArcBinary('+',v77,v80),ArcBinary('+',v78,v81)]);
        p25([ArcBinary('-',v77,v81),ArcBinary('+',v78,v80)]);
        p25([ArcBinary('-',v77,v80),ArcBinary('-',v78,v81)]);
        p25([ArcBinary('+',v77,v81),ArcBinary('-',v78,v80)]);
        Builtin('INC',[v81]);
        Builtin('DEC',[v82,v81]);
        if ArcBinary('<',v82,Num(0)).V.Truth then begin
          Builtin('INC',[v82,v81]);
          Builtin('INC',[v82,v80]);
          Builtin('DEC',[v81]);
          Builtin('DEC',[v80]);
        end;
      until ArcBinary('=',v80,Num(0)).V.Truth;
    end;
    function p83(const A: array of ICell): ICell; { rep_circ }
    var
      v84: ICell;
      v85: ICell;
      v86: ICell;
      v87: ICell;
      v88: ICell;
      v89: ICell;
      v90: ICell;
      v91: ICell;
      v92: ICell;
      v93: ICell;
      v94: ICell;
      v95: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v84:=A[0].V.Clone;
      v85:=A[1].V.Clone;
      v86:=A[2].V.Clone;
      v87:=Scalar('INTEGER');
      v88:=Scalar('INTEGER');
      v89:=Scalar('INTEGER');
      v90:=H.NewValue('pedGD.MAP');
      v91:=Scalar('ADDRESS');
      v92:=Scalar('ADDRESS');
      v93:=Scalar('ADDRESS');
      v94:=Scalar('ADDRESS');
      v95:=Scalar('INTEGER');
      v87.V.Put(v86);
      v88.V.Put(Num(0));
      v89.V.Put(v86);
      v90.V.Put(H.Lookup('pedGD.bitmap').V.Deref.V.Field('base'));
      v85.V.Put(ArcBinary('-',ArcBinary('-',H.Lookup('pedGD.bitmap').V.Deref.V.Field('sizey'),Num(1)),v85));
      v95.V.Put(H.Lookup('pedGD.bitmap').V.Deref.V.Field('step'));
      v91.V.Put(Builtin('ADR',[v90.V.Deref.V.Item(ArcBinary('*',ArcBinary('+',v85,v88),v95).V.N)]));
      v92.V.Put(Builtin('ADR',[v90.V.Deref.V.Item(ArcBinary('*',ArcBinary('+',v85,v87),v95).V.N)]));
      v93.V.Put(Builtin('ADR',[v90.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',v85,v88),v95).V.N)]));
      v94.V.Put(Builtin('ADR',[v90.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',v85,v87),v95).V.N)]));
      repeat
        ExCheckpoint;
        H.Call('pedGD.BBP',[v91,ArcBinary('+',v84,v87),Num(1),Num(1)]);
        H.Call('pedGD.BBP',[v92,ArcBinary('-',v84,v88),Num(1),Num(1)]);
        H.Call('pedGD.BBP',[v93,ArcBinary('-',v84,v87),Num(1),Num(1)]);
        H.Call('pedGD.BBP',[v94,ArcBinary('+',v84,v88),Num(1),Num(1)]);
        if ArcBinary('>',ArcBinary('-',ArcBinary('-',v89,v88),Num(1)),Num(0)).V.Truth then begin
          v88.V.Put(ArcBinary('+',v88,Num(1)));
          v89.V.Put(ArcBinary('-',v89,v88));
          v91.V.Put(ArcBinary('+',v91,v95));
          v93.V.Put(ArcBinary('-',v93,v95));
        end
        else begin
          v89.V.Put(ArcBinary('+',v89,v87));
          v87.V.Put(ArcBinary('-',v87,Num(1)));
          v94.V.Put(ArcBinary('+',v94,v95));
          v92.V.Put(ArcBinary('-',v92,v95));
        end;
      until ArcBinary('=',v87,Num(0)).V.Truth;
    end;
    function p96(const A: array of ICell): ICell; { bic_circ }
    var
      v97: ICell;
      v98: ICell;
      v99: ICell;
      v100: ICell;
      v101: ICell;
      v102: ICell;
      v103: ICell;
      v104: ICell;
      v105: ICell;
      v106: ICell;
      v107: ICell;
      v108: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v97:=A[0].V.Clone;
      v98:=A[1].V.Clone;
      v99:=A[2].V.Clone;
      v100:=Scalar('INTEGER');
      v101:=Scalar('INTEGER');
      v102:=Scalar('INTEGER');
      v103:=H.NewValue('pedGD.MAP');
      v104:=Scalar('ADDRESS');
      v105:=Scalar('ADDRESS');
      v106:=Scalar('ADDRESS');
      v107:=Scalar('ADDRESS');
      v108:=Scalar('INTEGER');
      v100.V.Put(v99);
      v101.V.Put(Num(0));
      v102.V.Put(v99);
      v103.V.Put(H.Lookup('pedGD.bitmap').V.Deref.V.Field('base'));
      v98.V.Put(ArcBinary('-',ArcBinary('-',H.Lookup('pedGD.bitmap').V.Deref.V.Field('sizey'),Num(1)),v98));
      v108.V.Put(H.Lookup('pedGD.bitmap').V.Deref.V.Field('step'));
      v104.V.Put(Builtin('ADR',[v103.V.Deref.V.Item(ArcBinary('*',ArcBinary('+',v98,v101),v108).V.N)]));
      v105.V.Put(Builtin('ADR',[v103.V.Deref.V.Item(ArcBinary('*',ArcBinary('+',v98,v100),v108).V.N)]));
      v106.V.Put(Builtin('ADR',[v103.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',v98,v101),v108).V.N)]));
      v107.V.Put(Builtin('ADR',[v103.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',v98,v100),v108).V.N)]));
      repeat
        ExCheckpoint;
        H.Call('pedGD.BBP',[v104,ArcBinary('+',v97,v100),Num(1),Num(0)]);
        H.Call('pedGD.BBP',[v105,ArcBinary('-',v97,v101),Num(1),Num(0)]);
        H.Call('pedGD.BBP',[v106,ArcBinary('-',v97,v100),Num(1),Num(0)]);
        H.Call('pedGD.BBP',[v107,ArcBinary('+',v97,v101),Num(1),Num(0)]);
        if ArcBinary('>',ArcBinary('-',ArcBinary('-',v102,v101),Num(1)),Num(0)).V.Truth then begin
          v101.V.Put(ArcBinary('+',v101,Num(1)));
          v102.V.Put(ArcBinary('-',v102,v101));
          v104.V.Put(ArcBinary('+',v104,v108));
          v106.V.Put(ArcBinary('-',v106,v108));
        end
        else begin
          v102.V.Put(ArcBinary('+',v102,v100));
          v100.V.Put(ArcBinary('-',v100,Num(1)));
          v107.V.Put(ArcBinary('+',v107,v108));
          v105.V.Put(ArcBinary('-',v105,v108));
        end;
      until ArcBinary('=',v100,Num(0)).V.Truth;
    end;
    function p109(const A: array of ICell): ICell; { xor_circ }
    var
      v110: ICell;
      v111: ICell;
      v112: ICell;
      v113: ICell;
      v114: ICell;
      v115: ICell;
      v116: ICell;
      v117: ICell;
      v118: ICell;
      v119: ICell;
      v120: ICell;
      v121: ICell;
      v122: ICell;
      v123: ICell;
      v124: ICell;
      v125: ICell;
      v126: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v110:=A[0].V.Clone;
      v111:=A[1].V.Clone;
      v112:=A[2].V.Clone;
      v113:=Scalar('INTEGER');
      v114:=Scalar('INTEGER');
      v115:=Scalar('INTEGER');
      v116:=H.NewValue('pedGD.MAP');
      v117:=Scalar('ADDRESS');
      v118:=Scalar('ADDRESS');
      v119:=Scalar('ADDRESS');
      v120:=Scalar('ADDRESS');
      v121:=Scalar('INTEGER');
      v122:=Scalar('INTEGER');
      v123:=Scalar('INTEGER');
      v124:=Scalar('INTEGER');
      v125:=Scalar('ADDRESS');
      v126:=Scalar('INTEGER');
      v113.V.Put(v112);
      v114.V.Put(Num(0));
      v115.V.Put(v112);
      v116.V.Put(H.Lookup('pedGD.bitmap').V.Deref.V.Field('base'));
      v111.V.Put(ArcBinary('-',ArcBinary('-',H.Lookup('pedGD.bitmap').V.Deref.V.Field('sizey'),Num(1)),v111));
      v126.V.Put(H.Lookup('pedGD.bitmap').V.Deref.V.Field('step'));
      v117.V.Put(Builtin('ADR',[v116.V.Deref.V.Item(ArcBinary('*',ArcBinary('+',v111,v114),v126).V.N)]));
      v121.V.Put(ArcBinary('+',v110,v113));
      v118.V.Put(Builtin('ADR',[v116.V.Deref.V.Item(ArcBinary('*',ArcBinary('+',v111,v113),v126).V.N)]));
      v122.V.Put(ArcBinary('-',v110,v114));
      v119.V.Put(Builtin('ADR',[v116.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',v111,v114),v126).V.N)]));
      v123.V.Put(ArcBinary('-',v110,v113));
      v120.V.Put(Builtin('ADR',[v116.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',v111,v113),v126).V.N)]));
      v124.V.Put(ArcBinary('+',v110,v114));
      repeat
        ExCheckpoint;
        v125.V.Put(ArcBinary('+',v117,ArcBinary('DIV',v121,Num(32))));
        StoreValue(v125.V.Deref,ArcBinary('/',CastTo(Scalar('BITSET'),v125.V.Deref),AddRange(Scalar('BITSET'),ArcBinary('MOD',v121,Num(32)),nil)));
        v125.V.Put(ArcBinary('+',v118,ArcBinary('DIV',v122,Num(32))));
        StoreValue(v125.V.Deref,ArcBinary('/',CastTo(Scalar('BITSET'),v125.V.Deref),AddRange(Scalar('BITSET'),ArcBinary('MOD',v122,Num(32)),nil)));
        v125.V.Put(ArcBinary('+',v119,ArcBinary('DIV',v123,Num(32))));
        StoreValue(v125.V.Deref,ArcBinary('/',CastTo(Scalar('BITSET'),v125.V.Deref),AddRange(Scalar('BITSET'),ArcBinary('MOD',v123,Num(32)),nil)));
        v125.V.Put(ArcBinary('+',v120,ArcBinary('DIV',v124,Num(32))));
        StoreValue(v125.V.Deref,ArcBinary('/',CastTo(Scalar('BITSET'),v125.V.Deref),AddRange(Scalar('BITSET'),ArcBinary('MOD',v124,Num(32)),nil)));
        if ArcBinary('>',ArcBinary('-',ArcBinary('-',v115,v114),Num(1)),Num(0)).V.Truth then begin
          v114.V.Put(ArcBinary('+',v114,Num(1)));
          v115.V.Put(ArcBinary('-',v115,v114));
          v117.V.Put(ArcBinary('+',v117,v126));
          v119.V.Put(ArcBinary('-',v119,v126));
          v122.V.Put(ArcBinary('-',v122,Num(1)));
          v124.V.Put(ArcBinary('+',v124,Num(1)));
        end
        else begin
          v115.V.Put(ArcBinary('+',v115,v113));
          v113.V.Put(ArcBinary('-',v113,Num(1)));
          v120.V.Put(ArcBinary('+',v120,v126));
          v118.V.Put(ArcBinary('-',v118,v126));
          v121.V.Put(ArcBinary('-',v121,Num(1)));
          v123.V.Put(ArcBinary('+',v123,Num(1)));
        end;
      until ArcBinary('=',v113,Num(0)).V.Truth;
    end;
    function p127(const A: array of ICell): ICell; { circ }
    var
      v128: ICell;
      v129: ICell;
      v130: ICell;
      tmp131: ICell;
      tmp132: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v128:=A[0].V.Clone;
      v129:=A[1].V.Clone;
      v130:=A[2].V.Clone;
      if ArcBinary('<',v130,Num(1)).V.Truth then begin
        p25([v128,v129]);
        Exit;
      end;
      tmp131:=H.Lookup('pedGD.bitmap').V.Deref;
      if ArcBinary('#',ArcBinary('+',ArcBinary('+',ArcBinary('+',CastTo(Scalar('BITSET'),ArcBinary('<',v128,ArcBinary('-',v1,v130))),CastTo(Scalar('BITSET'),ArcBinary('>',v128,ArcBinary('+',v2,v130)))),CastTo(Scalar('BITSET'),ArcBinary('<',v129,ArcBinary('-',v3,v130)))),CastTo(Scalar('BITSET'),ArcBinary('>',v129,ArcBinary('+',v4,v130)))),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      if ArcBinary('#',ArcBinary('*',ArcBinary('*',ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('<=',v3,ArcBinary('-',v129,v130))),CastTo(Scalar('BITSET'),ArcBinary('<=',ArcBinary('+',v129,v130),v4))),CastTo(Scalar('BITSET'),ArcBinary('<=',v1,ArcBinary('-',v128,v130)))),CastTo(Scalar('BITSET'),ArcBinary('<=',ArcBinary('+',v128,v130),v2))),Scalar('BITSET')).V.Truth then begin
        tmp132 := v6.V.Clone;
        if Matches(tmp132,Num(1),nil) or Matches(tmp132,Num(0),nil) then begin
          p83([v128,v129,v130]);
        end else
        if Matches(tmp132,Num(2),nil) then begin
          p109([v128,v129,v130]);
        end else
        if Matches(tmp132,Num(3),nil) then begin
          p96([v128,v129,v130]);
        end else
        raise EMxFault.Create('CASE range');
      end
      else begin
        p76([v128,v129,v130]);
      end;
    end;
    function p133(const A: array of ICell): ICell; { dot_arc }
    var
      v134: ICell;
      v135: ICell;
      v136: ICell;
      v137: ICell;
      v138: ICell;
      v139: ICell;
      v140: ICell;
      v141: ICell;
      v142: ICell;
      v143: ICell;
      v144: ICell;
      v145: ICell;
      v146: ICell;
      v147: ICell;
      v148: ICell;
      v149: ICell;
      v150: ICell;
      v151: ICell;
      v152: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v134:=A[0].V.Clone;
      v135:=A[1].V.Clone;
      v136:=A[2].V.Clone;
      v137:=A[3].V.Clone;
      v138:=A[4].V.Clone;
      v139:=A[5].V.Clone;
      v140:=A[6].V.Clone;
      v141:=Scalar('INTEGER');
      v142:=Scalar('INTEGER');
      v143:=Scalar('INTEGER');
      v144:=Scalar('BOOLEAN');
      v145:=Scalar('INTEGER');
      v146:=Scalar('INTEGER');
      v147:=Scalar('INTEGER');
      v148:=Scalar('INTEGER');
      v149:=Scalar('INTEGER');
      v150:=Scalar('INTEGER');
      v151:=Scalar('INTEGER');
      v152:=Scalar('INTEGER');
      v141.V.Put(v140);
      v142.V.Put(Num(0));
      v143.V.Put(v140);
      v145.V.Put(ArcBinary('*',v141,v137));
      v146.V.Put(ArcBinary('*',v141,v136));
      v149.V.Put(Num(0));
      v150.V.Put(Num(0));
      v147.V.Put(ArcBinary('*',v141,v139));
      v148.V.Put(ArcBinary('*',v141,v138));
      v151.V.Put(Num(0));
      v152.V.Put(Num(0));
      v144.V.Put(ArcBinary('>',ArcBinary('*',v139,v136),ArcBinary('*',v138,v137)));
      repeat
        ExCheckpoint;
        if v144.V.Truth then begin
          if Bool(ArcBinary('<=',ArcUnary('+',v149),ArcUnary('+',v145)).V.Truth or ArcBinary('>=',ArcUnary('+',v151),ArcUnary('+',v147)).V.Truth).V.Truth then begin
            p25([ArcBinary('+',v134,v141),ArcBinary('+',v135,v142)]);
          end;
          if Bool(ArcBinary('>=',ArcUnary('+',v149),ArcUnary('+',v145)).V.Truth or ArcBinary('<=',ArcUnary('+',v151),ArcUnary('+',v147)).V.Truth).V.Truth then begin
            p25([ArcBinary('-',v134,v141),ArcBinary('-',v135,v142)]);
          end;
          if Bool(ArcBinary('<=',ArcUnary('-',v146),ArcUnary('+',v150)).V.Truth or ArcBinary('>=',ArcUnary('-',v148),ArcUnary('+',v152)).V.Truth).V.Truth then begin
            p25([ArcBinary('+',v134,v142),ArcBinary('-',v135,v141)]);
          end;
          if Bool(ArcBinary('>=',ArcUnary('-',v146),ArcUnary('+',v150)).V.Truth or ArcBinary('<=',ArcUnary('-',v148),ArcUnary('+',v152)).V.Truth).V.Truth then begin
            p25([ArcBinary('-',v134,v142),ArcBinary('+',v135,v141)]);
          end;
        end
        else begin
          if Bool(ArcBinary('<=',ArcUnary('+',v149),ArcUnary('+',v145)).V.Truth and ArcBinary('>=',ArcUnary('+',v151),ArcUnary('+',v147)).V.Truth).V.Truth then begin
            p25([ArcBinary('+',v134,v141),ArcBinary('+',v135,v142)]);
          end;
          if Bool(ArcBinary('>=',ArcUnary('+',v149),ArcUnary('+',v145)).V.Truth and ArcBinary('<=',ArcUnary('+',v151),ArcUnary('+',v147)).V.Truth).V.Truth then begin
            p25([ArcBinary('-',v134,v141),ArcBinary('-',v135,v142)]);
          end;
          if Bool(ArcBinary('<=',ArcUnary('-',v146),ArcUnary('+',v150)).V.Truth and ArcBinary('>=',ArcUnary('-',v148),ArcUnary('+',v152)).V.Truth).V.Truth then begin
            p25([ArcBinary('+',v134,v142),ArcBinary('-',v135,v141)]);
          end;
          if Bool(ArcBinary('>=',ArcUnary('-',v146),ArcUnary('+',v150)).V.Truth and ArcBinary('<=',ArcUnary('-',v148),ArcUnary('+',v152)).V.Truth).V.Truth then begin
            p25([ArcBinary('-',v134,v142),ArcBinary('+',v135,v141)]);
          end;
        end;
        if ArcBinary('>',ArcBinary('-',ArcBinary('-',v143,v142),Num(1)),Num(0)).V.Truth then begin
          v142.V.Put(ArcBinary('+',v142,Num(1)));
          v143.V.Put(ArcBinary('-',v143,v142));
          v149.V.Put(ArcBinary('+',v149,v136));
          v150.V.Put(ArcBinary('+',v150,v137));
          v151.V.Put(ArcBinary('+',v151,v138));
          v152.V.Put(ArcBinary('+',v152,v139));
        end
        else begin
          v143.V.Put(ArcBinary('+',v143,v141));
          v141.V.Put(ArcBinary('-',v141,Num(1)));
          v145.V.Put(ArcBinary('-',v145,v137));
          v146.V.Put(ArcBinary('-',v146,v136));
          v147.V.Put(ArcBinary('-',v147,v139));
          v148.V.Put(ArcBinary('-',v148,v138));
        end;
      until ArcBinary('=',v141,Num(0)).V.Truth;
    end;
    function p153(const A: array of ICell): ICell; { bit }
    var
      v154: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v154:=A[0].V.Clone;
      Result:=H.Call('pedGD.CODE.bit.a6eeb41c82',A);
    end;
    function p155(const A: array of ICell): ICell; { ofs }
    var
      v156: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v156:=A[0].V.Clone;
      Result:=H.Call('pedGD.CODE.ofs.1c368c3897',A);
    end;
    function p157(const A: array of ICell): ICell; { rep_arc }
    var
      v158: ICell;
      v159: ICell;
      v160: ICell;
      v161: ICell;
      v162: ICell;
      v163: ICell;
      v164: ICell;
      v165: ICell;
      v166: ICell;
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
      tmp192: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v158:=A[0].V.Clone;
      v159:=A[1].V.Clone;
      v160:=A[2].V.Clone;
      v161:=A[3].V.Clone;
      v162:=A[4].V.Clone;
      v163:=A[5].V.Clone;
      v164:=A[6].V.Clone;
      v165:=Scalar('INTEGER');
      v166:=Scalar('INTEGER');
      v167:=Scalar('INTEGER');
      v168:=H.NewValue('pedGD.MAP');
      v169:=Scalar('INTEGER');
      v170:=Scalar('INTEGER');
      v171:=Scalar('ADDRESS');
      v172:=Scalar('ADDRESS');
      v173:=Scalar('ADDRESS');
      v174:=Scalar('ADDRESS');
      v175:=Scalar('INTEGER');
      v176:=Scalar('INTEGER');
      v177:=Scalar('INTEGER');
      v178:=Scalar('INTEGER');
      v179:=Scalar('INTEGER');
      v180:=Scalar('INTEGER');
      v181:=Scalar('INTEGER');
      v182:=Scalar('INTEGER');
      v183:=Scalar('BOOLEAN');
      v184:=Scalar('BOOLEAN');
      v185:=Scalar('BOOLEAN');
      v186:=Scalar('BOOLEAN');
      v187:=Scalar('INTEGER');
      v188:=Scalar('INTEGER');
      v189:=Scalar('ADDRESS');
      v190:=Scalar('INTEGER');
      v191:=Scalar('BOOLEAN');
      v165.V.Put(v164);
      v166.V.Put(Num(0));
      v167.V.Put(v164);
      v169.V.Put(ArcBinary('*',v165,v161));
      v170.V.Put(ArcBinary('*',v165,v160));
      v181.V.Put(Num(0));
      v182.V.Put(Num(0));
      v175.V.Put(ArcBinary('*',v165,v163));
      v176.V.Put(ArcBinary('*',v165,v162));
      v187.V.Put(Num(0));
      v188.V.Put(Num(0));
      v191.V.Put(ArcBinary('>',ArcBinary('*',v163,v160),ArcBinary('*',v162,v161)));
      tmp192:=H.Lookup('pedGD.bitmap').V.Deref;
      v168.V.Put(v7);
      v159.V.Put(ArcBinary('-',ArcBinary('-',ArcField(H,[tmp192],'sizey','pedGD.sizey'),Num(1)),v159));
      v190.V.Put(ArcField(H,[tmp192],'step','pedGD.step'));
      v171.V.Put(Builtin('ADR',[v168.V.Deref.V.Item(ArcBinary('*',ArcBinary('+',v159,v166),v190).V.N)]));
      v177.V.Put(ArcBinary('+',v158,v165));
      v172.V.Put(Builtin('ADR',[v168.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',v159,v166),v190).V.N)]));
      v178.V.Put(ArcBinary('-',v158,v165));
      v173.V.Put(Builtin('ADR',[v168.V.Deref.V.Item(ArcBinary('*',ArcBinary('+',v159,v165),v190).V.N)]));
      v179.V.Put(ArcBinary('-',v158,v166));
      v174.V.Put(Builtin('ADR',[v168.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',v159,v165),v190).V.N)]));
      v180.V.Put(ArcBinary('+',v158,v166));
      repeat
        ExCheckpoint;
        if v191.V.Truth then begin
          if Bool(ArcBinary('<=',ArcUnary('+',v181),ArcUnary('+',v169)).V.Truth or ArcBinary('>=',ArcUnary('+',v187),ArcUnary('+',v175)).V.Truth).V.Truth then begin
            v189.V.Put(ArcBinary('+',v171,p155([v177])));
            StoreValue(v189.V.Deref,ArcBinary('+',v189.V.Deref,p153([v177])));
          end;
          if Bool(ArcBinary('>=',ArcUnary('+',v181),ArcUnary('+',v169)).V.Truth or ArcBinary('<=',ArcUnary('+',v187),ArcUnary('+',v175)).V.Truth).V.Truth then begin
            v189.V.Put(ArcBinary('+',v172,p155([v178])));
            StoreValue(v189.V.Deref,ArcBinary('+',v189.V.Deref,p153([v178])));
          end;
          if Bool(ArcBinary('<=',ArcUnary('-',v170),ArcUnary('+',v182)).V.Truth or ArcBinary('>=',ArcUnary('-',v176),ArcUnary('+',v188)).V.Truth).V.Truth then begin
            v189.V.Put(ArcBinary('+',v173,p155([v179])));
            StoreValue(v189.V.Deref,ArcBinary('+',v189.V.Deref,p153([v179])));
          end;
          if Bool(ArcBinary('>=',ArcUnary('-',v170),ArcUnary('+',v182)).V.Truth or ArcBinary('<=',ArcUnary('-',v176),ArcUnary('+',v188)).V.Truth).V.Truth then begin
            v189.V.Put(ArcBinary('+',v174,p155([v180])));
            StoreValue(v189.V.Deref,ArcBinary('+',v189.V.Deref,p153([v180])));
          end;
        end
        else begin
          if Bool(ArcBinary('<=',ArcUnary('+',v181),ArcUnary('+',v169)).V.Truth and ArcBinary('>=',ArcUnary('+',v187),ArcUnary('+',v175)).V.Truth).V.Truth then begin
            v189.V.Put(ArcBinary('+',v171,p155([v177])));
            StoreValue(v189.V.Deref,ArcBinary('+',v189.V.Deref,p153([v177])));
          end;
          if Bool(ArcBinary('>=',ArcUnary('+',v181),ArcUnary('+',v169)).V.Truth and ArcBinary('<=',ArcUnary('+',v187),ArcUnary('+',v175)).V.Truth).V.Truth then begin
            v189.V.Put(ArcBinary('+',v172,p155([v178])));
            StoreValue(v189.V.Deref,ArcBinary('+',v189.V.Deref,p153([v178])));
          end;
          if Bool(ArcBinary('<=',ArcUnary('-',v170),ArcUnary('+',v182)).V.Truth and ArcBinary('>=',ArcUnary('-',v176),ArcUnary('+',v188)).V.Truth).V.Truth then begin
            v189.V.Put(ArcBinary('+',v173,p155([v179])));
            StoreValue(v189.V.Deref,ArcBinary('+',v189.V.Deref,p153([v179])));
          end;
          if Bool(ArcBinary('>=',ArcUnary('-',v170),ArcUnary('+',v182)).V.Truth and ArcBinary('<=',ArcUnary('-',v176),ArcUnary('+',v188)).V.Truth).V.Truth then begin
            v189.V.Put(ArcBinary('+',v174,p155([v180])));
            StoreValue(v189.V.Deref,ArcBinary('+',v189.V.Deref,p153([v180])));
          end;
        end;
        if ArcBinary('>',ArcBinary('-',ArcBinary('-',v167,v166),Num(1)),Num(0)).V.Truth then begin
          v166.V.Put(ArcBinary('+',v166,Num(1)));
          v167.V.Put(ArcBinary('-',v167,v166));
          v181.V.Put(ArcBinary('+',v181,v160));
          v182.V.Put(ArcBinary('+',v182,v161));
          v171.V.Put(ArcBinary('-',v171,v190));
          v172.V.Put(ArcBinary('+',v172,v190));
          v187.V.Put(ArcBinary('+',v187,v162));
          v188.V.Put(ArcBinary('+',v188,v163));
          v179.V.Put(ArcBinary('+',v179,Num(1)));
          v180.V.Put(ArcBinary('-',v180,Num(1)));
        end
        else begin
          v167.V.Put(ArcBinary('+',v167,v165));
          v165.V.Put(ArcBinary('-',v165,Num(1)));
          v169.V.Put(ArcBinary('-',v169,v161));
          v170.V.Put(ArcBinary('-',v170,v160));
          v177.V.Put(ArcBinary('-',v177,Num(1)));
          v178.V.Put(ArcBinary('+',v178,Num(1)));
          v175.V.Put(ArcBinary('-',v175,v163));
          v176.V.Put(ArcBinary('-',v176,v162));
          v173.V.Put(ArcBinary('-',v173,v190));
          v174.V.Put(ArcBinary('+',v174,v190));
        end;
      until ArcBinary('=',v165,Num(0)).V.Truth;
    end;
    function p193(const A: array of ICell): ICell; { bic_arc }
    var
      v194: ICell;
      v195: ICell;
      v196: ICell;
      v197: ICell;
      v198: ICell;
      v199: ICell;
      v200: ICell;
      v201: ICell;
      v202: ICell;
      v203: ICell;
      v204: ICell;
      v205: ICell;
      v206: ICell;
      v207: ICell;
      v208: ICell;
      v209: ICell;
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
      v222: ICell;
      v223: ICell;
      v224: ICell;
      v225: ICell;
      v226: ICell;
      v227: ICell;
      tmp228: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v194:=A[0].V.Clone;
      v195:=A[1].V.Clone;
      v196:=A[2].V.Clone;
      v197:=A[3].V.Clone;
      v198:=A[4].V.Clone;
      v199:=A[5].V.Clone;
      v200:=A[6].V.Clone;
      v201:=Scalar('INTEGER');
      v202:=Scalar('INTEGER');
      v203:=Scalar('INTEGER');
      v204:=H.NewValue('pedGD.MAP');
      v205:=Scalar('INTEGER');
      v206:=Scalar('INTEGER');
      v207:=Scalar('ADDRESS');
      v208:=Scalar('ADDRESS');
      v209:=Scalar('ADDRESS');
      v210:=Scalar('ADDRESS');
      v211:=Scalar('INTEGER');
      v212:=Scalar('INTEGER');
      v213:=Scalar('INTEGER');
      v214:=Scalar('INTEGER');
      v215:=Scalar('INTEGER');
      v216:=Scalar('INTEGER');
      v217:=Scalar('INTEGER');
      v218:=Scalar('INTEGER');
      v219:=Scalar('BOOLEAN');
      v220:=Scalar('BOOLEAN');
      v221:=Scalar('BOOLEAN');
      v222:=Scalar('BOOLEAN');
      v223:=Scalar('INTEGER');
      v224:=Scalar('INTEGER');
      v225:=Scalar('ADDRESS');
      v226:=Scalar('INTEGER');
      v227:=Scalar('BOOLEAN');
      v201.V.Put(v200);
      v202.V.Put(Num(0));
      v203.V.Put(v200);
      v205.V.Put(ArcBinary('*',v201,v197));
      v206.V.Put(ArcBinary('*',v201,v196));
      v217.V.Put(Num(0));
      v218.V.Put(Num(0));
      v211.V.Put(ArcBinary('*',v201,v199));
      v212.V.Put(ArcBinary('*',v201,v198));
      v223.V.Put(Num(0));
      v224.V.Put(Num(0));
      v227.V.Put(ArcBinary('>',ArcBinary('*',v199,v196),ArcBinary('*',v198,v197)));
      tmp228:=H.Lookup('pedGD.bitmap').V.Deref;
      v204.V.Put(v7);
      v195.V.Put(ArcBinary('-',ArcBinary('-',ArcField(H,[tmp228],'sizey','pedGD.sizey'),Num(1)),v195));
      v226.V.Put(ArcField(H,[tmp228],'step','pedGD.step'));
      v207.V.Put(Builtin('ADR',[v204.V.Deref.V.Item(ArcBinary('*',ArcBinary('+',v195,v202),v226).V.N)]));
      v213.V.Put(ArcBinary('+',v194,v201));
      v208.V.Put(Builtin('ADR',[v204.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',v195,v202),v226).V.N)]));
      v214.V.Put(ArcBinary('-',v194,v201));
      v209.V.Put(Builtin('ADR',[v204.V.Deref.V.Item(ArcBinary('*',ArcBinary('+',v195,v201),v226).V.N)]));
      v215.V.Put(ArcBinary('-',v194,v202));
      v210.V.Put(Builtin('ADR',[v204.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',v195,v201),v226).V.N)]));
      v216.V.Put(ArcBinary('+',v194,v202));
      repeat
        ExCheckpoint;
        if v227.V.Truth then begin
          if Bool(ArcBinary('<=',ArcUnary('+',v217),ArcUnary('+',v205)).V.Truth or ArcBinary('>=',ArcUnary('+',v223),ArcUnary('+',v211)).V.Truth).V.Truth then begin
            v225.V.Put(ArcBinary('+',v207,p155([v213])));
            StoreValue(v225.V.Deref,ArcBinary('-',v225.V.Deref,p153([v213])));
          end;
          if Bool(ArcBinary('>=',ArcUnary('+',v217),ArcUnary('+',v205)).V.Truth or ArcBinary('<=',ArcUnary('+',v223),ArcUnary('+',v211)).V.Truth).V.Truth then begin
            v225.V.Put(ArcBinary('+',v208,p155([v214])));
            StoreValue(v225.V.Deref,ArcBinary('-',v225.V.Deref,p153([v214])));
          end;
          if Bool(ArcBinary('<=',ArcUnary('-',v206),ArcUnary('+',v218)).V.Truth or ArcBinary('>=',ArcUnary('-',v212),ArcUnary('+',v224)).V.Truth).V.Truth then begin
            v225.V.Put(ArcBinary('+',v209,p155([v215])));
            StoreValue(v225.V.Deref,ArcBinary('-',v225.V.Deref,p153([v215])));
          end;
          if Bool(ArcBinary('>=',ArcUnary('-',v206),ArcUnary('+',v218)).V.Truth or ArcBinary('<=',ArcUnary('-',v212),ArcUnary('+',v224)).V.Truth).V.Truth then begin
            v225.V.Put(ArcBinary('+',v210,p155([v216])));
            StoreValue(v225.V.Deref,ArcBinary('-',v225.V.Deref,p153([v216])));
          end;
        end
        else begin
          if Bool(ArcBinary('<=',ArcUnary('+',v217),ArcUnary('+',v205)).V.Truth and ArcBinary('>=',ArcUnary('+',v223),ArcUnary('+',v211)).V.Truth).V.Truth then begin
            v225.V.Put(ArcBinary('+',v207,p155([v213])));
            StoreValue(v225.V.Deref,ArcBinary('-',v225.V.Deref,p153([v213])));
          end;
          if Bool(ArcBinary('>=',ArcUnary('+',v217),ArcUnary('+',v205)).V.Truth and ArcBinary('<=',ArcUnary('+',v223),ArcUnary('+',v211)).V.Truth).V.Truth then begin
            v225.V.Put(ArcBinary('+',v208,p155([v214])));
            StoreValue(v225.V.Deref,ArcBinary('-',v225.V.Deref,p153([v214])));
          end;
          if Bool(ArcBinary('<=',ArcUnary('-',v206),ArcUnary('+',v218)).V.Truth and ArcBinary('>=',ArcUnary('-',v212),ArcUnary('+',v224)).V.Truth).V.Truth then begin
            v225.V.Put(ArcBinary('+',v209,p155([v215])));
            StoreValue(v225.V.Deref,ArcBinary('-',v225.V.Deref,p153([v215])));
          end;
          if Bool(ArcBinary('>=',ArcUnary('-',v206),ArcUnary('+',v218)).V.Truth and ArcBinary('<=',ArcUnary('-',v212),ArcUnary('+',v224)).V.Truth).V.Truth then begin
            v225.V.Put(ArcBinary('+',v210,p155([v216])));
            StoreValue(v225.V.Deref,ArcBinary('-',v225.V.Deref,p153([v216])));
          end;
        end;
        if ArcBinary('>',ArcBinary('-',ArcBinary('-',v203,v202),Num(1)),Num(0)).V.Truth then begin
          v202.V.Put(ArcBinary('+',v202,Num(1)));
          v203.V.Put(ArcBinary('-',v203,v202));
          v217.V.Put(ArcBinary('+',v217,v196));
          v218.V.Put(ArcBinary('+',v218,v197));
          v207.V.Put(ArcBinary('-',v207,v226));
          v208.V.Put(ArcBinary('+',v208,v226));
          v223.V.Put(ArcBinary('+',v223,v198));
          v224.V.Put(ArcBinary('+',v224,v199));
          v215.V.Put(ArcBinary('+',v215,Num(1)));
          v216.V.Put(ArcBinary('-',v216,Num(1)));
        end
        else begin
          v203.V.Put(ArcBinary('+',v203,v201));
          v201.V.Put(ArcBinary('-',v201,Num(1)));
          v205.V.Put(ArcBinary('-',v205,v197));
          v206.V.Put(ArcBinary('-',v206,v196));
          v213.V.Put(ArcBinary('-',v213,Num(1)));
          v214.V.Put(ArcBinary('+',v214,Num(1)));
          v211.V.Put(ArcBinary('-',v211,v199));
          v212.V.Put(ArcBinary('-',v212,v198));
          v209.V.Put(ArcBinary('-',v209,v226));
          v210.V.Put(ArcBinary('+',v210,v226));
        end;
      until ArcBinary('=',v201,Num(0)).V.Truth;
    end;
    function p229(const A: array of ICell): ICell; { xor_arc }
    var
      v230: ICell;
      v231: ICell;
      v232: ICell;
      v233: ICell;
      v234: ICell;
      v235: ICell;
      v236: ICell;
      v237: ICell;
      v238: ICell;
      v239: ICell;
      v240: ICell;
      v241: ICell;
      v242: ICell;
      v243: ICell;
      v244: ICell;
      v245: ICell;
      v246: ICell;
      v247: ICell;
      v248: ICell;
      v249: ICell;
      v250: ICell;
      v251: ICell;
      v252: ICell;
      v253: ICell;
      v254: ICell;
      v255: ICell;
      v256: ICell;
      v257: ICell;
      v258: ICell;
      v259: ICell;
      v260: ICell;
      v261: ICell;
      v262: ICell;
      v263: ICell;
      tmp264: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v230:=A[0].V.Clone;
      v231:=A[1].V.Clone;
      v232:=A[2].V.Clone;
      v233:=A[3].V.Clone;
      v234:=A[4].V.Clone;
      v235:=A[5].V.Clone;
      v236:=A[6].V.Clone;
      v237:=Scalar('INTEGER');
      v238:=Scalar('INTEGER');
      v239:=Scalar('INTEGER');
      v240:=H.NewValue('pedGD.MAP');
      v241:=Scalar('INTEGER');
      v242:=Scalar('INTEGER');
      v243:=Scalar('ADDRESS');
      v244:=Scalar('ADDRESS');
      v245:=Scalar('ADDRESS');
      v246:=Scalar('ADDRESS');
      v247:=Scalar('INTEGER');
      v248:=Scalar('INTEGER');
      v249:=Scalar('INTEGER');
      v250:=Scalar('INTEGER');
      v251:=Scalar('INTEGER');
      v252:=Scalar('INTEGER');
      v253:=Scalar('INTEGER');
      v254:=Scalar('INTEGER');
      v255:=Scalar('BOOLEAN');
      v256:=Scalar('BOOLEAN');
      v257:=Scalar('BOOLEAN');
      v258:=Scalar('BOOLEAN');
      v259:=Scalar('INTEGER');
      v260:=Scalar('INTEGER');
      v261:=Scalar('ADDRESS');
      v262:=Scalar('INTEGER');
      v263:=Scalar('BOOLEAN');
      v237.V.Put(v236);
      v238.V.Put(Num(0));
      v239.V.Put(v236);
      v241.V.Put(ArcBinary('*',v237,v233));
      v242.V.Put(ArcBinary('*',v237,v232));
      v253.V.Put(Num(0));
      v254.V.Put(Num(0));
      v247.V.Put(ArcBinary('*',v237,v235));
      v248.V.Put(ArcBinary('*',v237,v234));
      v259.V.Put(Num(0));
      v260.V.Put(Num(0));
      v263.V.Put(ArcBinary('>',ArcBinary('*',v235,v232),ArcBinary('*',v234,v233)));
      tmp264:=H.Lookup('pedGD.bitmap').V.Deref;
      v240.V.Put(v7);
      v231.V.Put(ArcBinary('-',ArcBinary('-',ArcField(H,[tmp264],'sizey','pedGD.sizey'),Num(1)),v231));
      v262.V.Put(ArcField(H,[tmp264],'step','pedGD.step'));
      v243.V.Put(Builtin('ADR',[v240.V.Deref.V.Item(ArcBinary('*',ArcBinary('+',v231,v238),v262).V.N)]));
      v249.V.Put(ArcBinary('+',v230,v237));
      v244.V.Put(Builtin('ADR',[v240.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',v231,v238),v262).V.N)]));
      v250.V.Put(ArcBinary('-',v230,v237));
      v245.V.Put(Builtin('ADR',[v240.V.Deref.V.Item(ArcBinary('*',ArcBinary('+',v231,v237),v262).V.N)]));
      v251.V.Put(ArcBinary('-',v230,v238));
      v246.V.Put(Builtin('ADR',[v240.V.Deref.V.Item(ArcBinary('*',ArcBinary('-',v231,v237),v262).V.N)]));
      v252.V.Put(ArcBinary('+',v230,v238));
      repeat
        ExCheckpoint;
        if v263.V.Truth then begin
          if Bool(ArcBinary('<=',ArcUnary('+',v253),ArcUnary('+',v241)).V.Truth or ArcBinary('>=',ArcUnary('+',v259),ArcUnary('+',v247)).V.Truth).V.Truth then begin
            v261.V.Put(ArcBinary('+',v243,p155([v249])));
            StoreValue(v261.V.Deref,ArcBinary('/',v261.V.Deref,p153([v249])));
          end;
          if Bool(ArcBinary('>=',ArcUnary('+',v253),ArcUnary('+',v241)).V.Truth or ArcBinary('<=',ArcUnary('+',v259),ArcUnary('+',v247)).V.Truth).V.Truth then begin
            v261.V.Put(ArcBinary('+',v244,p155([v250])));
            StoreValue(v261.V.Deref,ArcBinary('/',v261.V.Deref,p153([v250])));
          end;
          if Bool(ArcBinary('<=',ArcUnary('-',v242),ArcUnary('+',v254)).V.Truth or ArcBinary('>=',ArcUnary('-',v248),ArcUnary('+',v260)).V.Truth).V.Truth then begin
            v261.V.Put(ArcBinary('+',v245,p155([v251])));
            StoreValue(v261.V.Deref,ArcBinary('/',v261.V.Deref,p153([v251])));
          end;
          if Bool(ArcBinary('>=',ArcUnary('-',v242),ArcUnary('+',v254)).V.Truth or ArcBinary('<=',ArcUnary('-',v248),ArcUnary('+',v260)).V.Truth).V.Truth then begin
            v261.V.Put(ArcBinary('+',v246,p155([v252])));
            StoreValue(v261.V.Deref,ArcBinary('/',v261.V.Deref,p153([v252])));
          end;
        end
        else begin
          if Bool(ArcBinary('<=',ArcUnary('+',v253),ArcUnary('+',v241)).V.Truth and ArcBinary('>=',ArcUnary('+',v259),ArcUnary('+',v247)).V.Truth).V.Truth then begin
            v261.V.Put(ArcBinary('+',v243,p155([v249])));
            StoreValue(v261.V.Deref,ArcBinary('/',v261.V.Deref,p153([v249])));
          end;
          if Bool(ArcBinary('>=',ArcUnary('+',v253),ArcUnary('+',v241)).V.Truth and ArcBinary('<=',ArcUnary('+',v259),ArcUnary('+',v247)).V.Truth).V.Truth then begin
            v261.V.Put(ArcBinary('+',v244,p155([v250])));
            StoreValue(v261.V.Deref,ArcBinary('/',v261.V.Deref,p153([v250])));
          end;
          if Bool(ArcBinary('<=',ArcUnary('-',v242),ArcUnary('+',v254)).V.Truth and ArcBinary('>=',ArcUnary('-',v248),ArcUnary('+',v260)).V.Truth).V.Truth then begin
            v261.V.Put(ArcBinary('+',v245,p155([v251])));
            StoreValue(v261.V.Deref,ArcBinary('/',v261.V.Deref,p153([v251])));
          end;
          if Bool(ArcBinary('>=',ArcUnary('-',v242),ArcUnary('+',v254)).V.Truth and ArcBinary('<=',ArcUnary('-',v248),ArcUnary('+',v260)).V.Truth).V.Truth then begin
            v261.V.Put(ArcBinary('+',v246,p155([v252])));
            StoreValue(v261.V.Deref,ArcBinary('/',v261.V.Deref,p153([v252])));
          end;
        end;
        if ArcBinary('>',ArcBinary('-',ArcBinary('-',v239,v238),Num(1)),Num(0)).V.Truth then begin
          v238.V.Put(ArcBinary('+',v238,Num(1)));
          v239.V.Put(ArcBinary('-',v239,v238));
          v253.V.Put(ArcBinary('+',v253,v232));
          v254.V.Put(ArcBinary('+',v254,v233));
          v243.V.Put(ArcBinary('-',v243,v262));
          v244.V.Put(ArcBinary('+',v244,v262));
          v259.V.Put(ArcBinary('+',v259,v234));
          v260.V.Put(ArcBinary('+',v260,v235));
          v251.V.Put(ArcBinary('+',v251,Num(1)));
          v252.V.Put(ArcBinary('-',v252,Num(1)));
        end
        else begin
          v239.V.Put(ArcBinary('+',v239,v237));
          v237.V.Put(ArcBinary('-',v237,Num(1)));
          v241.V.Put(ArcBinary('-',v241,v233));
          v242.V.Put(ArcBinary('-',v242,v232));
          v249.V.Put(ArcBinary('-',v249,Num(1)));
          v250.V.Put(ArcBinary('+',v250,Num(1)));
          v247.V.Put(ArcBinary('-',v247,v235));
          v248.V.Put(ArcBinary('-',v248,v234));
          v245.V.Put(ArcBinary('-',v245,v262));
          v246.V.Put(ArcBinary('+',v246,v262));
        end;
      until ArcBinary('=',v237,Num(0)).V.Truth;
    end;
    function p265(const A: array of ICell): ICell; { arc }
    var
      v266: ICell;
      v267: ICell;
      v268: ICell;
      v269: ICell;
      v270: ICell;
      v271: ICell;
      v272: ICell;
      v273: ICell;
      tmp274: ICell;
      tmp275: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v266:=A[0].V.Clone;
      v267:=A[1].V.Clone;
      v268:=A[2].V.Clone;
      v269:=A[3].V.Clone;
      v270:=A[4].V.Clone;
      v271:=A[5].V.Clone;
      v272:=A[6].V.Clone;
      v273:=Scalar('INTEGER');
      if ArcBinary('<',v272,Num(1)).V.Truth then begin
        p25([v266,v267]);
        Exit;
      end;
      v268.V.Put(ArcBinary('-',v268,v266));
      v269.V.Put(ArcBinary('-',v269,v267));
      v270.V.Put(ArcBinary('-',v270,v266));
      v271.V.Put(ArcBinary('-',v271,v267));
      if ArcBinary('=',ArcBinary('*',v268,v271),ArcBinary('*',v270,v269)).V.Truth then begin
        p127([v266,v267,v272]);
        Exit;
      end;
      v273.V.Put(ArcBinary('+',ArcBinary('*',Builtin('ORD',[ArcBinary('#',ArcBinary('>=',v268,Num(0)),ArcBinary('>=',v270,Num(0)))]),Num(2)),Builtin('ORD',[ArcBinary('>',ArcBinary('*',v271,v268),ArcBinary('*',v270,v269))])));
      tmp274:=H.Lookup('pedGD.bitmap').V.Deref;
      if ArcBinary('#',ArcBinary('+',ArcBinary('+',ArcBinary('+',CastTo(Scalar('BITSET'),ArcBinary('<',v266,ArcBinary('-',v1,v272))),CastTo(Scalar('BITSET'),ArcBinary('>',v266,ArcBinary('+',v2,v272)))),CastTo(Scalar('BITSET'),ArcBinary('<',v267,ArcBinary('-',v3,v272)))),CastTo(Scalar('BITSET'),ArcBinary('>',v267,ArcBinary('+',v4,v272)))),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      if ArcBinary('#',ArcBinary('*',ArcBinary('*',ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('<=',v3,ArcBinary('-',v267,v272))),CastTo(Scalar('BITSET'),ArcBinary('<=',ArcBinary('+',v267,v272),v4))),CastTo(Scalar('BITSET'),ArcBinary('<=',v1,ArcBinary('-',v266,v272)))),CastTo(Scalar('BITSET'),ArcBinary('<=',ArcBinary('+',v266,v272),v2))),Scalar('BITSET')).V.Truth then begin
        tmp275 := v6.V.Clone;
        if Matches(tmp275,Num(1),nil) or Matches(tmp275,Num(0),nil) then begin
          p157([v266,v267,v268,v269,v270,v271,v272]);
        end else
        if Matches(tmp275,Num(3),nil) then begin
          p193([v266,v267,v268,v269,v270,v271,v272]);
        end else
        if Matches(tmp275,Num(2),nil) then begin
          p229([v266,v267,v268,v269,v270,v271,v272]);
        end else
        raise EMxFault.Create('CASE range');
      end
      else begin
        p133([v266,v267,v268,v269,v270,v271,v272]);
      end;
    end;
    function p276(const A: array of ICell): ICell; { BBP }
    var
      v277: ICell;
      v278: ICell;
      v279: ICell;
      v280: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v277:=A[0].V.Clone;
      v278:=A[1].V.Clone;
      v279:=A[2].V.Clone;
      v280:=A[3].V.Clone;
      ArcFieldBits(A[0],A[1],A[2],A[3]);
    end;
    function p281(const A: array of ICell): ICell; { ASR }
    var
      v282: ICell;
      v283: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v282:=A[0].V.Clone;
      v283:=A[1].V.Clone;
      Result:=H.Call('pedGD.CODE.ASR.381d6cbf69',A);
    end;
    function p284(const A: array of ICell): ICell; { vectp }
    var
      v285: ICell;
      v286: ICell;
      v287: ICell;
      v288: ICell;
      v289: ICell;
      v290: ICell;
      v291: ICell;
      v292: ICell;
      v293: ICell;
      v294: ICell;
      v295: ICell;
      v296: ICell;
      v297: ICell;
      tmp303: ICell;
      tmp304: ICell;
      function p298(const A: array of ICell): ICell; { c1 }
      var
        v299: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v299:=A[0].V.Clone;
        Result:=H.Call('pedGD.CODE.c1.baecb5f57a',A);
      end;
      function p300(const A: array of ICell): ICell; { c2 }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('pedGD.CODE.c2.d9e7b2c49d',A);
      end;
      function p301(const A: array of ICell): ICell; { c3 }
      var
        v302: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v302:=A[0].V.Clone;
        Result:=H.Call('pedGD.CODE.c3.c55db1c343',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,4);
      v285:=A[0].V.Clone;
      v286:=A[1].V.Clone;
      v287:=A[2].V.Clone;
      v288:=A[3].V.Clone;
      v289:=Scalar('INTEGER');
      v290:=Scalar('INTEGER');
      v291:=Scalar('BITSET');
      v292:=Scalar('BITSET');
      v293:=Scalar('ADDRESS');
      v294:=Scalar('INTEGER');
      v295:=Scalar('INTEGER');
      v296:=Scalar('INTEGER');
      v297:=Scalar('INTEGER');
      v294.V.Put(ArcBinary('-',v287,v285));
      v295.V.Put(ArcBinary('-',v288,v286));
      v296.V.Put(ArcBinary('MOD',v285,Num(32)));
      v297.V.Put(ArcBinary('DIV',v285,Num(32)));
      if ArcBinary('<',v295,Num(0)).V.Truth then begin
        v290.V.Put(ArcUnary('-',Num(1)));
      end
      else begin
        v290.V.Put(ArcUnary('+',Num(1)));
      end;
      v294.V.Put(Builtin('ABS',[v294]));
      v295.V.Put(Builtin('ABS',[v295]));
      v292.V.Put(AddRange(Scalar('BITSET'),v296,nil));
      v291.V.Put(ArcBinary('>>',v8,ArcBinary('-',v9,v296)));
      if ArcBinary('>',v294,v295).V.Truth then begin
        v289.V.Put(ArcBinary('DIV',v294,Num(2)));
        v9.V.Put(ArcBinary('MOD',ArcBinary('+',ArcBinary('+',v9,v294),Num(1)),Num(32)));
        if ArcBinary('>=',v287,v285).V.Truth then begin
          tmp303 := v6.V.Clone;
          if Matches(tmp303,Num(1),nil) then begin
            repeat
              ExCheckpoint;
              p298([ArcBinary('+',CastTo(Scalar('ADDRESS'),v7.V.Item(v286.V.N)),v297)]);
              p301([ArcBinary('+',p300([]),ArcBinary('*',v291,v292))]);
              v292.V.Put(ArcBinary('<<',v292,Num(1)));
              Builtin('INC',[v285]);
              Builtin('INC',[v289,v295]);
              v297.V.Put(ArcBinary('+',v297,CastTo(Scalar('INTEGER'),ArcBinary('=',v292,AddRange(Scalar('BITSET'),Num(0),nil)))));
              if ArcBinary('>=',v289,v294).V.Truth then begin
                Builtin('INC',[v286,v290]);
                Builtin('DEC',[v289,v294]);
              end;
            until ArcBinary('>',v285,v287).V.Truth;
            Exit;
          end else
          if Matches(tmp303,Num(3),nil) then begin
            repeat
              ExCheckpoint;
              p298([ArcBinary('+',CastTo(Scalar('ADDRESS'),v7.V.Item(v286.V.N)),v297)]);
              p301([ArcBinary('-',p300([]),ArcBinary('*',v291,v292))]);
              v292.V.Put(ArcBinary('<<',v292,Num(1)));
              Builtin('INC',[v285]);
              Builtin('INC',[v289,v295]);
              v297.V.Put(ArcBinary('+',v297,CastTo(Scalar('INTEGER'),ArcBinary('=',v292,AddRange(Scalar('BITSET'),Num(0),nil)))));
              if ArcBinary('>=',v289,v294).V.Truth then begin
                Builtin('INC',[v286,v290]);
                Builtin('DEC',[v289,v294]);
              end;
            until ArcBinary('>',v285,v287).V.Truth;
            Exit;
          end else
          if Matches(tmp303,Num(2),nil) then begin
            repeat
              ExCheckpoint;
              p298([ArcBinary('+',CastTo(Scalar('ADDRESS'),v7.V.Item(v286.V.N)),v297)]);
              p301([ArcBinary('*',ArcBinary('/',p300([]),v291),v292)]);
              v292.V.Put(ArcBinary('<<',v292,Num(1)));
              Builtin('INC',[v285]);
              Builtin('INC',[v289,v295]);
              v297.V.Put(ArcBinary('+',v297,CastTo(Scalar('INTEGER'),ArcBinary('=',v292,AddRange(Scalar('BITSET'),Num(0),nil)))));
              if ArcBinary('>=',v289,v294).V.Truth then begin
                Builtin('INC',[v286,v290]);
                Builtin('DEC',[v289,v294]);
              end;
            until ArcBinary('>',v285,v287).V.Truth;
            Exit;
          end else
          begin
          end;
        end
        else begin
          tmp304 := v6.V.Clone;
          if Matches(tmp304,Num(1),nil) then begin
            repeat
              ExCheckpoint;
              p298([ArcBinary('+',CastTo(Scalar('ADDRESS'),v7.V.Item(v286.V.N)),v297)]);
              p301([ArcBinary('+',p300([]),ArcBinary('*',v291,v292))]);
              v292.V.Put(ArcBinary('>>',v292,Num(1)));
              Builtin('INC',[v285]);
              Builtin('INC',[v289,v295]);
              v297.V.Put(ArcBinary('+',v297,CastTo(Scalar('INTEGER'),ArcBinary('=',v292,AddRange(Scalar('BITSET'),Num(0),nil)))));
              if ArcBinary('>=',v289,v294).V.Truth then begin
                Builtin('INC',[v286,v290]);
                Builtin('DEC',[v289,v294]);
              end;
            until ArcBinary('>',v285,v287).V.Truth;
            Exit;
          end else
          if Matches(tmp304,Num(3),nil) then begin
            repeat
              ExCheckpoint;
              p298([ArcBinary('+',CastTo(Scalar('ADDRESS'),v7.V.Item(v286.V.N)),v297)]);
              p301([ArcBinary('-',p300([]),ArcBinary('*',v291,v292))]);
              v292.V.Put(ArcBinary('<<',v292,Num(1)));
              Builtin('INC',[v285]);
              Builtin('INC',[v289,v295]);
              v297.V.Put(ArcBinary('+',v297,CastTo(Scalar('INTEGER'),ArcBinary('=',v292,AddRange(Scalar('BITSET'),Num(0),nil)))));
              if ArcBinary('>=',v289,v294).V.Truth then begin
                Builtin('INC',[v286,v290]);
                Builtin('DEC',[v289,v294]);
              end;
            until ArcBinary('>',v285,v287).V.Truth;
            Exit;
          end else
          if Matches(tmp304,Num(2),nil) then begin
            repeat
              ExCheckpoint;
              p298([ArcBinary('+',CastTo(Scalar('ADDRESS'),v7.V.Item(v286.V.N)),v297)]);
              p301([ArcBinary('*',ArcBinary('/',p300([]),v291),v292)]);
              v292.V.Put(ArcBinary('<<',v292,Num(1)));
              Builtin('INC',[v285]);
              Builtin('INC',[v289,v295]);
              v297.V.Put(ArcBinary('+',v297,CastTo(Scalar('INTEGER'),ArcBinary('=',v292,AddRange(Scalar('BITSET'),Num(0),nil)))));
              if ArcBinary('>=',v289,v294).V.Truth then begin
                Builtin('INC',[v286,v290]);
                Builtin('DEC',[v289,v294]);
              end;
            until ArcBinary('>',v285,v287).V.Truth;
            Exit;
          end else
          begin
          end;
        end;
      end
      else begin
      end;
    end;
    function p305(const A: array of ICell): ICell; { vect }
    var
      v306: ICell;
      v307: ICell;
      v308: ICell;
      v309: ICell;
      v310: ICell;
      v311: ICell;
      v312: ICell;
      v313: ICell;
      v314: ICell;
      v315: ICell;
      v316: ICell;
      v317: ICell;
      v318: ICell;
      v319: ICell;
      v320: ICell;
      v321: ICell;
      v322: ICell;
      v323: ICell;
      v324: ICell;
      v330: ICell;
      tmp331: ICell;
      function p325(const A: array of ICell): ICell; { clip }
      var
        v326: ICell;
        v327: ICell;
        v328: ICell;
        v329: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v326:=A[0];
        v327:=A[1];
        v328:=Scalar('INTEGER');
        v329:=Scalar('INTEGER');
        if ArcBinary('<',v326,v313).V.Truth then begin
          v328.V.Put(v313);
          v329.V.Put(ArcBinary('DIV',ArcBinary('-',v320,ArcBinary('*',v318,v328)),v319));
          if Bool(ArcBinary('>=',v329,v312).V.Truth and ArcBinary('<=',v329,v310).V.Truth).V.Truth then begin
            v326.V.Put(v328);
            v327.V.Put(v329);
            Exit(Bool(False).V.Clone);
          end;
        end;
        if ArcBinary('<',v327,v312).V.Truth then begin
          v329.V.Put(v312);
          v328.V.Put(ArcBinary('DIV',ArcBinary('-',v320,ArcBinary('*',v319,v329)),v318));
          if Bool(ArcBinary('>=',v328,v313).V.Truth and ArcBinary('<=',v328,v311).V.Truth).V.Truth then begin
            v326.V.Put(v328);
            v327.V.Put(v329);
            Exit(Bool(False).V.Clone);
          end;
        end;
        if ArcBinary('>',v326,v311).V.Truth then begin
          v328.V.Put(v311);
          v329.V.Put(ArcBinary('DIV',ArcBinary('-',v320,ArcBinary('*',v318,v328)),v319));
          if Bool(ArcBinary('>=',v329,v312).V.Truth and ArcBinary('<=',v329,v310).V.Truth).V.Truth then begin
            v326.V.Put(v328);
            v327.V.Put(v329);
            Exit(Bool(False).V.Clone);
          end;
        end;
        if ArcBinary('>',v327,v310).V.Truth then begin
          v329.V.Put(v310);
          v328.V.Put(ArcBinary('DIV',ArcBinary('-',v320,ArcBinary('*',v319,v329)),v318));
          if Bool(ArcBinary('>=',v328,v313).V.Truth and ArcBinary('<=',v328,v311).V.Truth).V.Truth then begin
            v326.V.Put(v328);
            v327.V.Put(v329);
            Exit(Bool(False).V.Clone);
          end;
        end;
        Exit(Bool(True).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,4);
      v306:=A[0].V.Clone;
      v307:=A[1].V.Clone;
      v308:=A[2].V.Clone;
      v309:=A[3].V.Clone;
      v310:=Scalar('INTEGER');
      v311:=Scalar('INTEGER');
      v312:=Scalar('INTEGER');
      v313:=Scalar('INTEGER');
      v314:=Scalar('BITSET');
      v315:=Scalar('BITSET');
      v316:=Scalar('BITSET');
      v317:=Scalar('BITSET');
      v318:=Scalar('INTEGER');
      v319:=Scalar('INTEGER');
      v320:=Scalar('INTEGER');
      v321:=Scalar('BITSET');
      v322:=Scalar('BITSET');
      v323:=Scalar('BITSET');
      v324:=Scalar('BITSET');
      v330:=Scalar('INTEGER');
      tmp331:=H.Lookup('pedGD.bm').V.Deref;
      v313.V.Put(v1);
      v311.V.Put(v2);
      v312.V.Put(v3);
      v310.V.Put(v4);
      v314.V.Put(CastTo(Scalar('BITSET'),ArcBinary('<',v306,v313)));
      v315.V.Put(CastTo(Scalar('BITSET'),ArcBinary('>',v306,v311)));
      v316.V.Put(CastTo(Scalar('BITSET'),ArcBinary('<',v308,v313)));
      v317.V.Put(CastTo(Scalar('BITSET'),ArcBinary('>',v308,v311)));
      v321.V.Put(CastTo(Scalar('BITSET'),ArcBinary('<',v307,v312)));
      v322.V.Put(CastTo(Scalar('BITSET'),ArcBinary('>',v307,v310)));
      v323.V.Put(CastTo(Scalar('BITSET'),ArcBinary('<',v309,v312)));
      v324.V.Put(CastTo(Scalar('BITSET'),ArcBinary('>',v309,v310)));
      if ArcBinary('#',ArcBinary('+',ArcBinary('+',ArcBinary('+',v316,v315),ArcBinary('*',v321,v323)),ArcBinary('*',v322,v324)),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      if ArcUnary('NOT',CastTo(Scalar('BOOLEAN'),ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',v314,v315),v316),v317),v321),v322),v323),v324))).V.Truth then begin
        p284([v306,v307,v308,v309]);
        Exit;
      end;
      v320.V.Put(ArcBinary('-',ArcBinary('*',v306,v309),ArcBinary('*',v308,v307)));
      v318.V.Put(ArcBinary('-',v309,v307));
      v319.V.Put(ArcBinary('-',v306,v308));
      if Bool(Bool(Bool(Bool(ArcBinary('<',v306,v313).V.Truth or ArcBinary('>',v306,v311).V.Truth).V.Truth or ArcBinary('<',v307,v312).V.Truth).V.Truth or ArcBinary('>',v307,v310).V.Truth).V.Truth and p325([v306,v307]).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(Bool(Bool(Bool(ArcBinary('<',v308,v313).V.Truth or ArcBinary('>',v308,v311).V.Truth).V.Truth or ArcBinary('<',v309,v312).V.Truth).V.Truth or ArcBinary('>',v309,v310).V.Truth).V.Truth and p325([v308,v309]).V.Truth).V.Truth then begin
        Exit;
      end;
      Builtin('ASSERT',[Bool(Bool(Bool(ArcBinary('<=',v313,v306).V.Truth and ArcBinary('<=',v306,v311).V.Truth).V.Truth and ArcBinary('<=',v312,v307).V.Truth).V.Truth and ArcBinary('<=',v307,v310).V.Truth)]);
      Builtin('ASSERT',[Bool(Bool(Bool(ArcBinary('<=',v313,v308).V.Truth and ArcBinary('<=',v308,v311).V.Truth).V.Truth and ArcBinary('<=',v312,v309).V.Truth).V.Truth and ArcBinary('<=',v309,v310).V.Truth)]);
      p284([v306,v307,v308,v309]);
    end;
    function p332(const A: array of ICell): ICell; { arc }
    var
      v333: ICell;
      v334: ICell;
      v335: ICell;
      v336: ICell;
      v337: ICell;
      v338: ICell;
      v339: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v333:=A[0].V.Clone;
      v334:=A[1].V.Clone;
      v335:=A[2].V.Clone;
      v336:=A[3].V.Clone;
      v337:=A[4].V.Clone;
      v338:=A[5].V.Clone;
      v339:=A[6].V.Clone;
    end;
  begin
    Result:=nil;
    v1:=Num(0);
    v2:=Num(799);
    v3:=Num(0);
    v4:=Num(279);
    v5:=Num(16);
    v6:=Scalar('INTEGER');
    v7:=ArcVector(Num(0),Num(299),Scalar('ADDRESS'));
    v8:=Scalar('BITSET');
    v9:=Scalar('INTEGER');
    v28:=H.NewValue('LabtamVDU.Line');
    v340:=Scalar('INTEGER');
    v6.V.Put(Num(1));
    v8.V.Put(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(4),nil),Num(8),nil),Num(12),nil),Num(16),nil),Num(20),nil),Num(24),nil),Num(28),nil));
    v340.V.Put(Num(0));
    tmp341 := Builtin('HIGH',[v7]).V.N;
    tmp342 := Num(1).V.N;
    while InLoop(v340,tmp341,tmp342) do begin
      ExCheckpoint;
      v7.V.Item(v340.V.N).V.Put(Builtin('ADR',[H.Lookup('LabtamVDU.layer').V.Item(Num(1).V.N).V.Deref.V.Item(v340.V.N)]));
      Advance(v340,tmp342);
    end;
    v340.V.Put(Num(0));
    tmp343 := Num(299).V.N;
    tmp344 := Num(10).V.N;
    while InLoop(v340,tmp343,tmp344) do begin
      ExCheckpoint;
      p284([Num(0),Num(150),Num(799),v340]);
      Advance(v340,tmp344);
    end;
    if ArcBinary('=',H.Call('Terminal.Read',[]),Character(0)).V.Truth then begin
    end;
    if Entry='rep_dot' then Exit(p10(Args));
    if Entry='bic_dot' then Exit(p15(Args));
    if Entry='xor_dot' then Exit(p20(Args));
    if Entry='dot' then Exit(p25(Args));
    if Entry='poly' then Exit(p29(Args));
    if Entry='dot_circ' then Exit(p76(Args));
    if Entry='rep_circ' then Exit(p83(Args));
    if Entry='bic_circ' then Exit(p96(Args));
    if Entry='xor_circ' then Exit(p109(Args));
    if Entry='circ' then Exit(p127(Args));
    if Entry='dot_arc' then Exit(p133(Args));
    if Entry='bit' then Exit(p153(Args));
    if Entry='ofs' then Exit(p155(Args));
    if Entry='rep_arc' then Exit(p157(Args));
    if Entry='bic_arc' then Exit(p193(Args));
    if Entry='xor_arc' then Exit(p229(Args));
    if Entry='arc' then Exit(p332(Args));
    if Entry='BBP' then Exit(p276(Args));
    if Entry='ASR' then Exit(p281(Args));
    if Entry='vectp' then Exit(p284(Args));
    if Entry='vect' then Exit(p305(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['LabtamVDU.Line']);
  H.Require(['LabtamVDU.layer']);
  H.Require(['Terminal.Read']);
  H.Require(['pedGD.BBLT']);
  H.Require(['pedGD.BBP']);
  H.Require(['pedGD.BMD']);
  H.Require(['pedGD.CODE.ASR.381d6cbf69']);
  H.Require(['pedGD.CODE.bit.a6eeb41c82']);
  H.Require(['pedGD.CODE.c1.baecb5f57a']);
  H.Require(['pedGD.CODE.c2.d9e7b2c49d']);
  H.Require(['pedGD.CODE.c3.c55db1c343']);
  H.Require(['pedGD.CODE.ofs.1c368c3897']);
  H.Require(['pedGD.MAP']);
  H.Require(['pedGD.bitmap']);
  H.Require(['pedGD.bm']);
  H.Require(['pedGD.p00']);
  H.Require(['pedGD.p11']);
  Result:=Main([]);
end;
end.
