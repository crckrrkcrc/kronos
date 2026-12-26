unit test2;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
const CaseCount=40;
function RunCase(H:TImports; Index:Integer):ICell;
implementation
uses ExArchive,ExKronos;
function Case1(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T7D1 }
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
    v62: ICell;
    v63: ICell;
    v64: ICell;
    v65: ICell;
    v66: ICell;
    v67: ICell;
    v68: ICell;
    v69: ICell;
    v70: ICell;
    v71: ICell;
    v72: ICell;
    v73: ICell;
    v74: ICell;
    v75: ICell;
    v76: ICell;
    v77: ICell;
    v78: ICell;
    v79: ICell;
    v80: ICell;
    v81: ICell;
    v82: ICell;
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
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=Scalar('INTEGER');
    v12:=Scalar('INTEGER');
    v13:=Scalar('INTEGER');
    v14:=Scalar('INTEGER');
    v15:=Scalar('INTEGER');
    v16:=Scalar('INTEGER');
    v17:=Scalar('INTEGER');
    v18:=Scalar('INTEGER');
    v19:=Scalar('INTEGER');
    v20:=Scalar('INTEGER');
    v21:=Scalar('INTEGER');
    v22:=Scalar('INTEGER');
    v23:=Scalar('INTEGER');
    v24:=Scalar('INTEGER');
    v25:=Scalar('INTEGER');
    v26:=Scalar('INTEGER');
    v27:=Scalar('INTEGER');
    v28:=Scalar('INTEGER');
    v29:=Scalar('INTEGER');
    v30:=Scalar('INTEGER');
    v31:=Scalar('INTEGER');
    v32:=Scalar('INTEGER');
    v33:=Scalar('INTEGER');
    v34:=Scalar('INTEGER');
    v35:=Scalar('INTEGER');
    v36:=Scalar('INTEGER');
    v37:=Scalar('INTEGER');
    v38:=Scalar('INTEGER');
    v39:=Scalar('INTEGER');
    v40:=Scalar('INTEGER');
    v41:=Scalar('INTEGER');
    v42:=Scalar('INTEGER');
    v43:=Scalar('INTEGER');
    v44:=Scalar('INTEGER');
    v45:=Scalar('INTEGER');
    v46:=Scalar('INTEGER');
    v47:=Scalar('INTEGER');
    v48:=Scalar('INTEGER');
    v49:=Scalar('INTEGER');
    v50:=Scalar('INTEGER');
    v51:=Scalar('INTEGER');
    v52:=Scalar('INTEGER');
    v53:=Scalar('INTEGER');
    v54:=Scalar('INTEGER');
    v55:=Scalar('INTEGER');
    v56:=Scalar('INTEGER');
    v57:=Scalar('INTEGER');
    v58:=Scalar('INTEGER');
    v59:=Scalar('INTEGER');
    v60:=Scalar('INTEGER');
    v61:=Scalar('INTEGER');
    v62:=Scalar('INTEGER');
    v63:=Scalar('INTEGER');
    v64:=Scalar('INTEGER');
    v65:=Scalar('INTEGER');
    v66:=Scalar('INTEGER');
    v67:=Scalar('INTEGER');
    v68:=Scalar('INTEGER');
    v69:=Scalar('INTEGER');
    v70:=Scalar('INTEGER');
    v71:=Scalar('INTEGER');
    v72:=Scalar('INTEGER');
    v73:=Scalar('INTEGER');
    v74:=Scalar('INTEGER');
    v75:=Scalar('INTEGER');
    v76:=Scalar('INTEGER');
    v77:=Scalar('INTEGER');
    v78:=Scalar('INTEGER');
    v79:=Scalar('INTEGER');
    v80:=Scalar('INTEGER');
    v81:=Scalar('INTEGER');
    v82:=Scalar('INTEGER');
    v83:=Scalar('INTEGER');
    v84:=Scalar('INTEGER');
    v85:=Scalar('INTEGER');
    v86:=Scalar('INTEGER');
    v87:=Scalar('INTEGER');
    v88:=Scalar('INTEGER');
    v89:=Scalar('INTEGER');
    v90:=Scalar('INTEGER');
    v91:=Scalar('INTEGER');
    v92:=Scalar('INTEGER');
    v93:=Scalar('INTEGER');
    v94:=Scalar('INTEGER');
    v95:=Scalar('INTEGER');
    v96:=Scalar('INTEGER');
    v97:=Scalar('INTEGER');
    v98:=Scalar('INTEGER');
    v99:=Scalar('INTEGER');
    v100:=Scalar('INTEGER');
    v1.V.Put(Num(0));
    v2.V.Put(Num(1));
    v3.V.Put(Num(2));
    v4.V.Put(Num(3));
    v5.V.Put(Num(4));
    v6.V.Put(Num(5));
    v7.V.Put(Num(6));
    v8.V.Put(Num(7));
    v9.V.Put(Num(8));
    v10.V.Put(Num(9));
    v11.V.Put(ArcBinary('+',v1,Num(1)));
    v12.V.Put(ArcBinary('+',v2,Num(1)));
    v13.V.Put(ArcBinary('+',v3,Num(1)));
    v14.V.Put(ArcBinary('+',v4,Num(1)));
    v15.V.Put(ArcBinary('+',v5,Num(1)));
    v16.V.Put(ArcBinary('+',v6,Num(1)));
    v17.V.Put(ArcBinary('+',v7,Num(1)));
    v18.V.Put(ArcBinary('+',v8,Num(1)));
    v19.V.Put(ArcBinary('+',v9,Num(1)));
    v20.V.Put(ArcBinary('+',v10,Num(1)));
    v21.V.Put(ArcBinary('+',v11,v1));
    v22.V.Put(ArcBinary('+',v12,v2));
    v23.V.Put(ArcBinary('+',v13,v3));
    v24.V.Put(ArcBinary('+',v14,v4));
    v25.V.Put(ArcBinary('+',v15,v5));
    v26.V.Put(ArcBinary('+',v16,v6));
    v27.V.Put(ArcBinary('+',v17,v7));
    v28.V.Put(ArcBinary('+',v18,v8));
    v29.V.Put(ArcBinary('+',v19,v9));
    v30.V.Put(ArcBinary('+',v20,v10));
    v31.V.Put(ArcBinary('+',v21,v11));
    v32.V.Put(ArcBinary('+',v22,v12));
    v33.V.Put(ArcBinary('+',v23,v13));
    v34.V.Put(ArcBinary('+',v24,v14));
    v35.V.Put(ArcBinary('+',v25,v15));
    v36.V.Put(ArcBinary('+',v26,v16));
    v37.V.Put(ArcBinary('+',v27,v17));
    v38.V.Put(ArcBinary('+',v28,v18));
    v39.V.Put(ArcBinary('+',v29,v19));
    v40.V.Put(ArcBinary('+',v30,v20));
    v41.V.Put(ArcBinary('+',v31,v21));
    v42.V.Put(ArcBinary('+',v32,v22));
    v43.V.Put(ArcBinary('+',v33,v23));
    v44.V.Put(ArcBinary('+',v34,v24));
    v45.V.Put(ArcBinary('+',v35,v25));
    v46.V.Put(ArcBinary('+',v36,v26));
    v47.V.Put(ArcBinary('+',v37,v27));
    v48.V.Put(ArcBinary('+',v38,v28));
    v49.V.Put(ArcBinary('+',v39,v29));
    v50.V.Put(ArcBinary('+',v40,v30));
    v51.V.Put(ArcBinary('+',v41,v31));
    v52.V.Put(ArcBinary('+',v42,v32));
    v53.V.Put(ArcBinary('+',v43,v33));
    v54.V.Put(ArcBinary('+',v44,v34));
    v55.V.Put(ArcBinary('+',v45,v35));
    v56.V.Put(ArcBinary('+',v46,v36));
    v57.V.Put(ArcBinary('+',v47,v37));
    v58.V.Put(ArcBinary('+',v48,v38));
    v59.V.Put(ArcBinary('+',v49,v39));
    v60.V.Put(ArcBinary('+',v50,v40));
    v61.V.Put(ArcBinary('+',v51,v41));
    v62.V.Put(ArcBinary('+',v52,v42));
    v63.V.Put(ArcBinary('+',v53,v43));
    v64.V.Put(ArcBinary('+',v54,v44));
    v65.V.Put(ArcBinary('+',v55,v45));
    v66.V.Put(ArcBinary('+',v56,v46));
    v67.V.Put(ArcBinary('+',v57,v47));
    v68.V.Put(ArcBinary('+',v58,v48));
    v69.V.Put(ArcBinary('+',v59,v49));
    v70.V.Put(ArcBinary('+',v60,v50));
    v71.V.Put(ArcBinary('+',v61,v51));
    v72.V.Put(ArcBinary('+',v62,v52));
    v73.V.Put(ArcBinary('+',v63,v53));
    v74.V.Put(ArcBinary('+',v64,v54));
    v75.V.Put(ArcBinary('+',v65,v55));
    v76.V.Put(ArcBinary('+',v66,v56));
    v77.V.Put(ArcBinary('+',v67,v57));
    v78.V.Put(ArcBinary('+',v68,v58));
    v79.V.Put(ArcBinary('+',v69,v59));
    v80.V.Put(ArcBinary('+',v70,v60));
    v81.V.Put(ArcBinary('+',v71,v61));
    v82.V.Put(ArcBinary('+',v72,v62));
    v83.V.Put(ArcBinary('+',v73,v63));
    v84.V.Put(ArcBinary('+',v74,v64));
    v85.V.Put(ArcBinary('+',v75,v65));
    v86.V.Put(ArcBinary('+',v76,v66));
    v87.V.Put(ArcBinary('+',v77,v67));
    v88.V.Put(ArcBinary('+',v78,v68));
    v89.V.Put(ArcBinary('+',v79,v69));
    v90.V.Put(ArcBinary('+',v80,v70));
    v91.V.Put(ArcBinary('+',v81,v71));
    v92.V.Put(ArcBinary('+',v82,v72));
    v93.V.Put(ArcBinary('+',v83,v73));
    v94.V.Put(ArcBinary('+',v84,v74));
    v95.V.Put(ArcBinary('+',v85,v75));
    v96.V.Put(ArcBinary('+',v86,v76));
    v97.V.Put(ArcBinary('+',v87,v77));
    v98.V.Put(ArcBinary('+',v88,v78));
    v99.V.Put(ArcBinary('+',v89,v79));
    v100.V.Put(ArcBinary('+',v90,v80));
    v1.V.Put(ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',v91,v92),v93),v94),v95),v96),v97),v98),v99),v100));
    if ArcBinary('=',v1,Num(2815)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#231#80#245#240#240#79#66#79#69#32#79#240#233#67#65#72#233#69#32#49#48#48#32#240#69#80#69#77#69#72#72#249#88#32#80#65#250#80#69#251#69#72#79),Num(45)]);
      H.Call('InOut.WriteString',[TextValue(#32#46#46#46#32#55#45#49#32#46#46#46#32#81#85#65#76#73#84#89),Num(20)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case2(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P1D2 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
  begin
    Result:=nil;
    v1:=Num(2);
    v2:=ArcVector(Num(1),Num(10),Scalar('REAL'));
    v3:=ArcVector(Num(0),H.Lookup('T8P1D2.HIGH.OTT'),Scalar('BOOLEAN'));
    v4:=ArcVector(Num(0),H.Lookup('T8P1D2.HIGH.BOOLEAN'),Scalar('INTEGER'));
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('BOOLEAN');
    v5.V.Put(Num(1));
    v6.V.Put(Num(0));
    v7.V.Put(Bool(True));
    v2.V.Item(v5.V.N).V.Put(ArcReal(0.01));
    v2.V.Item(ArcBinary('+',ArcBinary('*',Num(2),v5),v1).V.N).V.Put(ArcReal(0.02));
    v3.V.Item(Num(0).V.N).V.Put(Bool(True));
    Builtin('INC',[v6]);
    v3.V.Item(v6.V.N).V.Put(Bool(False));
    v4.V.Item(Bool(True).V.N).V.Put(Num(1));
    v4.V.Item(ArcUnary('NOT',v7).V.N).V.Put(Num(0));
    if Bool(Bool(ArcBinary('=',v2.V.Item(Num(4).V.N),ArcReal(0.02)).V.Truth and ArcBinary('=',v3.V.Item(Num(1).V.N),Bool(False)).V.Truth).V.Truth and ArcBinary('=',v4.V.Item(Bool(False).V.N),Num(0)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#56#46#49#45#50),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#49#45#50),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  H.Require(['T8P1D2.HIGH.BOOLEAN']);
  H.Require(['T8P1D2.HIGH.OTT']);
  Result:=Main([]);
end;

function Case3(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P1D3 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    tmp6: Integer;
    tmp7: Integer;
    tmp8: Integer;
    tmp9: Integer;
    tmp10: Integer;
    tmp11: Integer;
    tmp12: Integer;
    tmp13: Integer;
  begin
    Result:=nil;
    v1:=ArcVector(Num(2),Num(5),ArcVector(Num(2),Num(5),Scalar('INTEGER')));
    v2:=ArcVector(Num(2),Num(5),ArcVector(Num(2),Num(5),Scalar('INTEGER')));
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v3.V.Put(Num(0));
    v4.V.Put(Num(2));
    tmp6 := Num(5).V.N;
    tmp7 := Num(1).V.N;
    while InLoop(v4,tmp6,tmp7) do begin
      ExCheckpoint;
      v5.V.Put(Num(2));
      tmp8 := Num(5).V.N;
      tmp9 := Num(1).V.N;
      while InLoop(v5,tmp8,tmp9) do begin
        ExCheckpoint;
        v1.V.Item(v4.V.N).V.Item(v5.V.N).V.Put(v5);
        v2.V.Item(v4.V.N).V.Item(v5.V.N).V.Put(v5);
        Advance(v5,tmp9);
      end;
      Advance(v4,tmp7);
    end;
    v4.V.Put(Num(2));
    tmp10 := Num(5).V.N;
    tmp11 := Num(1).V.N;
    while InLoop(v4,tmp10,tmp11) do begin
      ExCheckpoint;
      v5.V.Put(Num(2));
      tmp12 := Num(5).V.N;
      tmp13 := Num(1).V.N;
      while InLoop(v5,tmp12,tmp13) do begin
        ExCheckpoint;
        if ArcBinary('#',v1.V.Item(v4.V.N).V.Item(v5.V.N),v1.V.Item(v4.V.N).V.Item(v5.V.N)).V.Truth then begin
          v3.V.Put(ArcBinary('+',v3,Num(1)));
        end;
        if ArcBinary('#',v2.V.Item(v4.V.N).V.Item(v5.V.N),v2.V.Item(v4.V.N).V.Item(v5.V.N)).V.Truth then begin
          v3.V.Put(ArcBinary('+',v3,Num(1)));
        end;
        Advance(v5,tmp13);
      end;
      Advance(v4,tmp11);
    end;
    if ArcBinary('=',v3,Num(0)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#56#46#49#45#51),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#49#45#51),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case6(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P1D5 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=ArcVector(Num(2),Num(5),Scalar('INTEGER'));
    v2:=Scalar('INTEGER');
    v2.V.Put(Num(1));
    v1.V.Item(v2.V.N).V.Put(Num(1));
    H.Call('InOut.WriteString',[TextValue(#69#82#82#79#82#32#73#83#32#78#79#84#32#68#69#84#69#67#84#69#68#46#46#46#56#46#49#45#53),Num(30)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case8(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P2D2 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    tmp8: Integer;
    tmp9: Integer;
    tmp10: Integer;
    tmp11: Integer;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v2:=Scalar('BOOLEAN');
    v3:=Scalar('BOOLEAN');
    v4:=Scalar('BOOLEAN');
    v5:=Scalar('BOOLEAN');
    v6:=Scalar('BOOLEAN');
    v7:=Scalar('INTEGER');
    v7.V.Put(Num(0));
    v1.V.Put(Bool(False));
    tmp8 := Bool(True).V.N;
    tmp9 := Num(1).V.N;
    while InLoop(v1,tmp8,tmp9) do begin
      ExCheckpoint;
      v2.V.Put(Bool(False));
      tmp10 := Bool(True).V.N;
      tmp11 := Num(1).V.N;
      while InLoop(v2,tmp10,tmp11) do begin
        ExCheckpoint;
        v3.V.Put(Bool(v2.V.Truth and ArcUnary('NOT',v1).V.Truth));
        v4.V.Put(Bool(ArcUnary('NOT',v1).V.Truth and v2.V.Truth));
        v5.V.Put(Bool(v2.V.Truth or ArcUnary('NOT',v1).V.Truth));
        v6.V.Put(Bool(ArcUnary('NOT',v1).V.Truth or v2.V.Truth));
        if Bool(ArcBinary('=',v4,v3).V.Truth and ArcBinary('=',v6,v5).V.Truth).V.Truth then begin
          v7.V.Put(ArcBinary('+',v7,Num(1)));
        end;
        Advance(v2,tmp11);
      end;
      Advance(v1,tmp9);
    end;
    if ArcBinary('=',v7,Num(4)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#56#46#50#45#50),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#45#50),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case9(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P2D3 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    tmp7: Integer;
    tmp8: Integer;
    tmp9: Integer;
    tmp10: Integer;
    tmp11: Integer;
    tmp12: Integer;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v2:=Scalar('BOOLEAN');
    v3:=Scalar('BOOLEAN');
    v4:=Scalar('BOOLEAN');
    v5:=Scalar('BOOLEAN');
    v6:=Scalar('INTEGER');
    v6.V.Put(Num(0));
    v1.V.Put(Bool(False));
    tmp7 := Bool(True).V.N;
    tmp8 := Num(1).V.N;
    while InLoop(v1,tmp7,tmp8) do begin
      ExCheckpoint;
      v2.V.Put(Bool(False));
      tmp9 := Bool(True).V.N;
      tmp10 := Num(1).V.N;
      while InLoop(v2,tmp9,tmp10) do begin
        ExCheckpoint;
        v3.V.Put(Bool(False));
        tmp11 := Bool(True).V.N;
        tmp12 := Num(1).V.N;
        while InLoop(v3,tmp11,tmp12) do begin
          ExCheckpoint;
          v4.V.Put(Bool(v1.V.Truth or Bool(v2.V.Truth and v3.V.Truth).V.Truth));
          v5.V.Put(Bool(v1.V.Truth or Bool(v2.V.Truth and v3.V.Truth).V.Truth));
          if ArcBinary('=',v4,v5).V.Truth then begin
            v6.V.Put(ArcBinary('+',v6,Num(1)));
          end;
          Advance(v3,tmp12);
        end;
        Advance(v2,tmp10);
      end;
      Advance(v1,tmp8);
    end;
    if ArcBinary('=',v6,Num(8)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#56#46#50#45#51),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#45#51),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case11(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P2D6 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
  begin
    Result:=nil;
    v1:=AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil);
    v2:=AddRange(AddRange(Scalar('BITSET'),Num(3),nil),Num(4),nil);
    v3:=AddRange(AddRange(Scalar('BITSET'),Num(5),nil),Num(6),nil);
    v4:=Scalar('INTEGER');
    v4.V.Put(Num(0));
    if ArcBinary('#',ArcBinary('+',v1,ArcBinary('*',v2,v3)),ArcBinary('+',v1,ArcBinary('*',v2,v3))).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end;
    if ArcBinary('#',ArcBinary('-',v1,ArcBinary('/',v2,v3)),ArcBinary('-',v1,ArcBinary('/',v2,v3))).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end;
    if ArcBinary('=',v4,Num(0)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#56#46#50#45#54),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#45#54),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case12(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P2D7 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
  begin
    Result:=nil;
    v1:=Num(2);
    v2:=Num(1);
    v3:=Bool(True);
    v4:=Scalar('BOOLEAN');
    v5:=Scalar('BOOLEAN');
    v4.V.Put(ArcBinary('<',ArcBinary('<',v1,v2),v3));
    v5.V.Put(ArcBinary('=',ArcBinary('#',v1,v2),v3));
    if Bool(v4.V.Truth and v5.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#56#46#50#45#55),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#45#55),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case14(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D1 }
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
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v1.V.Put(Num(4));
    v2.V.Put(Num(2));
    v3.V.Put(ArcBinary('*',v1,v2));
    v4.V.Put(ArcUnary('-',Num(1)));
    v5.V.Put(ArcUnary('-',Num(2)));
    v6.V.Put(ArcBinary('+',v4,v5));
    v7.V.Put(Num(0));
    v8.V.Put(Num(5));
    v3.V.Put(ArcBinary('-',ArcBinary('DIV',v8,Num(2)),Num(1)));
    v9.V.Put(ArcUnary('-',Num(3)));
    v10.V.Put(ArcUnary('-',Num(2)));
    v6.V.Put(ArcBinary('MOD',v9,v10));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#49#45#49),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case15(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D2 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=Scalar('REAL');
    v2:=Scalar('REAL');
    v3:=Scalar('REAL');
    v1.V.Put(ArcReal(2.1));
    v2.V.Put(ArcReal(10.2));
    v3.V.Put(ArcUnary('-',v1));
    v3.V.Put(ArcUnary('+',v1));
    v3.V.Put(ArcBinary('+',v1,v2));
    v3.V.Put(ArcBinary('-',v1,v2));
    v3.V.Put(ArcBinary('*',v1,v2));
    v3.V.Put(ArcBinary('/',v1,v2));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#49#45#50),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case16(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D3 }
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
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=Scalar('REAL');
    v9:=Scalar('REAL');
    v10:=Scalar('REAL');
    v11:=Scalar('REAL');
    v12:=Scalar('REAL');
    v13:=Scalar('REAL');
    v14:=Scalar('REAL');
    v1.V.Put(Num(1));
    v2.V.Put(Num(2));
    v3.V.Put(Num(3));
    v4.V.Put(Num(4));
    v5.V.Put(Num(5));
    v6.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('-',v1,v2),v3),v4));
    v7.V.Put(ArcBinary('-',v5,ArcBinary('*',ArcBinary('DIV',v4,v2),v3)));
    v8.V.Put(ArcReal(1.0));
    v9.V.Put(ArcReal(2.0));
    v10.V.Put(ArcReal(3.0));
    v11.V.Put(ArcReal(4.0));
    v12.V.Put(ArcReal(5.0));
    v13.V.Put(ArcBinary('/',ArcBinary('*',ArcBinary('/',v8,v9),v10),v11));
    v14.V.Put(ArcBinary('-',ArcBinary('+',v12,ArcBinary('/',v11,v9)),ArcBinary('*',ArcReal(3.0),v10)));
    if Bool(Bool(Bool(Bool(ArcBinary('=',v6,ArcUnary('-',Num(2))).V.Truth and ArcBinary('=',v7,ArcUnary('-',Num(1))).V.Truth).V.Truth and ArcBinary('=',v14,ArcUnary('-',ArcReal(2.0))).V.Truth).V.Truth and ArcBinary('>',v13,ArcReal(0.37)).V.Truth).V.Truth and ArcBinary('<',v13,ArcReal(0.38)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#49#45#51),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#54#46#49#45#51),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case17(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D4 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v1.V.Put(Num(6));
    v2.V.Put(Num(0));
    v3.V.Put(ArcBinary('DIV',v1,v2));
    H.Call('InOut.WriteString',[TextValue(#69#82#82#79#82#32#73#83#32#78#79#84#32#68#69#84#69#67#84#69#68#46#46#46#54#46#49#45#52),Num(30)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case18(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D5 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v1.V.Put(Num(6));
    v2.V.Put(Num(0));
    v3.V.Put(ArcBinary('MOD',v1,v2));
    H.Call('InOut.WriteString',[TextValue(#69#82#82#79#82#32#73#83#32#78#79#84#32#68#69#84#69#67#84#69#68#46#46#46#54#46#49#45#53),Num(30)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case22(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D9 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v1.V.Put(ArcUnary('-',Num(5)));
    v2.V.Put(Num(10));
    v3.V.Put(ArcBinary('-',v1,v2));
    H.Call('InOut.WriteString',[TextValue(#68#69#86#73#65#84#69#83#46#46#46#54#46#49#45#57),Num(16)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case23(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D10 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v2.V.Put(Num(91));
    v5.V.Put(ArcUnary('-',Num(5)));
    v1.V.Put(ArcBinary('*',v2,v5));
    v3.V.Put(Num(4));
    v6.V.Put(Num(0));
    v4.V.Put(ArcBinary('*',v3,v6));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#49#45#49#48),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case27(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D15 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=Num(13);
    v2:=Num(3);
    v3:=Scalar('BOOLEAN');
    v3.V.Put(ArcBinary('=',ArcBinary('+',ArcBinary('*',ArcBinary('DIV',v1,v2),v2),ArcBinary('MOD',v1,v2)),v1));
    if v3.V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#49#45#49#53),Num(13)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#54#46#49#45#49#53),Num(13)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case28(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P2D1 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Bool(True);
    v2:=Bool(False);
    if Bool(v1.V.Truth or v1.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80),Num(1)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70),Num(1)]);
    end;
    if Bool(v1.V.Truth or v2.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#65),Num(1)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#65#45),Num(2)]);
    end;
    if Bool(v2.V.Truth or v1.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#83),Num(1)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#73),Num(1)]);
    end;
    if Bool(v2.V.Truth or v2.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#76),Num(1)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#83),Num(1)]);
    end;
    H.Call('InOut.WriteString',[TextValue(#46#46#46#56#46#50#45#49),Num(8)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case29(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P2D2 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Bool(True);
    v2:=Bool(False);
    if Bool(v1.V.Truth and v1.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80),Num(1)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70),Num(1)]);
    end;
    if Bool(v2.V.Truth and v1.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#65#45),Num(2)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#65),Num(1)]);
    end;
    if Bool(v1.V.Truth and v2.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#73),Num(1)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#83),Num(1)]);
    end;
    if Bool(v2.V.Truth and v2.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#76),Num(1)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#83),Num(1)]);
    end;
    H.Call('InOut.WriteString',[TextValue(#46#46#46#56#46#50#45#50),Num(8)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case30(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P2D3 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=Bool(True);
    v2:=Bool(False);
    v3:=Scalar('BOOLEAN');
    if ArcUnary('NOT',v1).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#70),Num(1)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#80),Num(1)]);
    end;
    if ArcUnary('NOT',v2).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#65#83),Num(1)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#65#73),Num(2)]);
    end;
    v3.V.Put(ArcUnary('NOT',ArcUnary('NOT',v1)));
    if ArcBinary('=',v3,v1).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#83),Num(1)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#76),Num(1)]);
    end;
    H.Call('InOut.WriteString',[TextValue(#46#46#46#56#46#50#45#51),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case31(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P2D4 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v2:=Scalar('BOOLEAN');
    v3:=Scalar('BOOLEAN');
    v4:=Scalar('INTEGER');
    v4.V.Put(Num(0));
    v1.V.Put(Bool(True));
    v2.V.Put(Bool(False));
    v3.V.Put(Bool(True));
    if ArcBinary('=',Bool(v1.V.Truth or v2.V.Truth),Bool(v2.V.Truth or v1.V.Truth)).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#45#52#46#46#46#67#79#77#77#85#84#65#84#73#79#78),Num(26)]);
    end;
    if ArcBinary('=',Bool(v1.V.Truth or Bool(v2.V.Truth or v3.V.Truth).V.Truth),Bool(Bool(v1.V.Truth or v2.V.Truth).V.Truth or v3.V.Truth)).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#45#52#46#46#46#65#83#83#79#67#73#65#84#65#84#73#79#78),Num(28)]);
    end;
    if ArcBinary('=',Bool(v1.V.Truth and Bool(v2.V.Truth or v3.V.Truth).V.Truth),Bool(Bool(v1.V.Truth and v2.V.Truth).V.Truth or Bool(v1.V.Truth and v3.V.Truth).V.Truth)).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#45#52#46#46#46#68#73#83#84#82#73#66#85#84#73#79#78),Num(27)]);
    end;
    if ArcBinary('=',ArcUnary('NOT',Bool(v1.V.Truth or v2.V.Truth)),Bool(ArcUnary('NOT',v1).V.Truth and ArcUnary('NOT',v2).V.Truth)).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#45#52#46#46#46#78#79#84#32#40#65#32#79#82#32#66#41),Num(27)]);
    end;
    if ArcBinary('=',ArcUnary('NOT',Bool(v1.V.Truth and v2.V.Truth)),Bool(ArcUnary('NOT',v1).V.Truth or ArcUnary('NOT',v2).V.Truth)).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#45#52#46#46#46#78#79#84#32#40#65#32#65#78#68#32#66#41),Num(28)]);
    end;
    if ArcBinary('=',v4,Num(5)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#56#46#50#45#52),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case32(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P2D5 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    tmp7: Integer;
    tmp8: Integer;
    tmp9: Integer;
    tmp10: Integer;
    tmp11: Integer;
    tmp12: Integer;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v2:=Scalar('BOOLEAN');
    v3:=Scalar('BOOLEAN');
    v4:=Scalar('BOOLEAN');
    v5:=Scalar('BOOLEAN');
    v6:=Scalar('INTEGER');
    v6.V.Put(Num(0));
    v1.V.Put(Bool(False));
    tmp7 := Bool(True).V.N;
    tmp8 := Num(1).V.N;
    while InLoop(v1,tmp7,tmp8) do begin
      ExCheckpoint;
      v2.V.Put(Bool(False));
      tmp9 := Bool(True).V.N;
      tmp10 := Num(1).V.N;
      while InLoop(v2,tmp9,tmp10) do begin
        ExCheckpoint;
        v3.V.Put(Bool(False));
        tmp11 := Bool(True).V.N;
        tmp12 := Num(1).V.N;
        while InLoop(v3,tmp11,tmp12) do begin
          ExCheckpoint;
          v5.V.Put(ArcBinary('<',Bool(v1.V.Truth and v2.V.Truth),v3));
          v4.V.Put(ArcBinary('>',v3,Bool(v2.V.Truth and v1.V.Truth)));
          if ArcBinary('=',v5,v4).V.Truth then begin
            v6.V.Put(ArcBinary('+',v6,Num(1)));
          end;
          Advance(v3,tmp12);
        end;
        Advance(v2,tmp10);
      end;
      Advance(v1,tmp8);
    end;
    if ArcBinary('=',v6,Num(8)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#50#45#53),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#54#46#50#45#53),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case33(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P2D6 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v2:=Scalar('BOOLEAN');
    v3:=Scalar('BOOLEAN');
    v4:=Scalar('BOOLEAN');
    v1.V.Put(Bool(False));
    v2.V.Put(v1);
    v3.V.Put(Bool(ArcUnary('NOT',v1).V.Truth and v2.V.Truth));
    v1.V.Put(Bool(True));
    v2.V.Put(v1);
    v4.V.Put(Bool(ArcUnary('NOT',v1).V.Truth or v2.V.Truth));
    if Bool(ArcUnary('NOT',v3).V.Truth and v4.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#50#45#54),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#54#46#50#45#54),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case34(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P2D7 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    function p4(const A: array of ICell): ICell; { SIDEEFFECT }
    var
      v5: ICell;
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v5:=A[0];
      v6:=A[1].V.Clone;
      v5.V.Put(ArcBinary('+',v5,Num(1)));
      Exit(v6.V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v2.V.Put(Num(0));
    v3.V.Put(Num(0));
    v1.V.Put(Bool(p4([v2,Bool(False)]).V.Truth and p4([v3,Bool(False)]).V.Truth));
    if Bool(ArcBinary('=',v2,Num(0)).V.Truth and ArcBinary('=',v3,Num(1)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#83#69#67#79#78#68#32#69#88#80#82#69#83#83#73#79#78#32#69#86#65#76#85#65#84#69#68#46#46#46#54#46#50#45#55),Num(35)]);
    end
    else
    if Bool(ArcBinary('=',v2,Num(1)).V.Truth and ArcBinary('=',v3,Num(0)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#32#70#73#82#83#84#32#69#88#80#82#69#83#83#73#79#78#32#69#86#65#76#85#65#84#69#68#46#46#46#54#46#50#45#55),Num(35)]);
    end
    else
    if Bool(ArcBinary('=',v2,Num(1)).V.Truth and ArcBinary('=',v3,Num(1)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#32#32#66#79#84#72#32#69#88#80#82#69#83#83#73#79#78#32#69#86#65#76#85#65#84#69#68#46#46#46#54#46#50#45#55),Num(35)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#54#46#50#45#55),Num(12)]);
    end;
    if Entry='SIDEEFFECT' then Exit(p4(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case35(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P2D8 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    function p4(const A: array of ICell): ICell; { SIDEEFFECT }
    var
      v5: ICell;
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v5:=A[0];
      v6:=A[1].V.Clone;
      v5.V.Put(ArcBinary('+',v5,Num(1)));
      Exit(v6.V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v2.V.Put(Num(0));
    v3.V.Put(Num(0));
    v1.V.Put(Bool(p4([v2,Bool(True)]).V.Truth or p4([v3,Bool(True)]).V.Truth));
    if Bool(ArcBinary('=',v2,Num(0)).V.Truth and ArcBinary('=',v3,Num(1)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#83#69#67#79#78#68#32#69#88#80#82#69#83#83#73#79#78#32#69#86#65#76#85#65#84#69#68#46#46#46#54#46#50#45#56),Num(35)]);
    end
    else
    if Bool(ArcBinary('=',v2,Num(1)).V.Truth and ArcBinary('=',v3,Num(0)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#32#70#73#82#83#84#32#69#88#80#82#69#83#83#73#79#78#32#69#86#65#76#85#65#84#69#68#46#46#46#54#46#50#45#56),Num(35)]);
    end
    else
    if Bool(ArcBinary('=',v2,Num(1)).V.Truth and ArcBinary('=',v3,Num(1)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#32#32#66#79#84#72#32#69#88#80#82#69#83#83#73#79#78#32#69#86#65#76#85#65#84#69#68#46#46#46#54#46#50#45#56),Num(35)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#54#46#50#45#56),Num(12)]);
    end;
    if Entry='SIDEEFFECT' then Exit(p4(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case37(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P2P3D1 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
  begin
    Result:=nil;
    v1:=AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil),Num(4),nil),Num(6),nil),Num(8),nil),Num(10),nil);
    v2:=AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),Num(5),nil),Num(7),nil),Num(9),nil);
    v3:=AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(3),nil),Num(6),nil),Num(9),nil);
    v4:=AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(2),nil),Num(3),nil),Num(4),nil),Num(5),nil),Num(6),nil),Num(7),nil),Num(8),nil),Num(9),nil),Num(10),nil);
    v5:=AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(5),nil),Num(6),nil),Num(7),nil);
    v6:=Scalar('INTEGER');
    v6.V.Put(Num(0));
    if ArcBinary('=',ArcBinary('+',v1,v2),v4).V.Truth then begin
      v6.V.Put(ArcBinary('+',v6,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('-',v4,v2),v1).V.Truth then begin
      v6.V.Put(ArcBinary('+',v6,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('*',v4,v1),v1).V.Truth then begin
      v6.V.Put(ArcBinary('+',v6,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('/',v2,v3),v5).V.Truth then begin
      v6.V.Put(ArcBinary('+',v6,Num(1)));
    end;
    if ArcBinary('=',v6,Num(4)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#56#46#50#46#51#45#49),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#46#51#45#49),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case38(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P2P3D2 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil),Num(3),nil);
    v2:=Scalar('INTEGER');
    v2.V.Put(Num(0));
    if ArcBinary('=',ArcBinary('+',v1,Scalar('BITSET')),v1).V.Truth then begin
      v2.V.Put(ArcBinary('+',v2,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('-',v1,Scalar('BITSET')),v1).V.Truth then begin
      v2.V.Put(ArcBinary('+',v2,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('/',v1,Scalar('BITSET')),v1).V.Truth then begin
      v2.V.Put(ArcBinary('+',v2,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('*',v1,Scalar('BITSET')),Scalar('BITSET')).V.Truth then begin
      v2.V.Put(ArcBinary('+',v2,Num(1)));
    end;
    if ArcBinary('=',v2,Num(4)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#56#46#50#46#51#45#50),Num(14)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#46#51#45#50),Num(14)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case39(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P2P3D3 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
  begin
    Result:=nil;
    v1:=AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil),Num(4),nil),Num(6),nil),Num(8),nil),Num(10),nil);
    v2:=AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),Num(5),nil),Num(7),nil),Num(9),nil);
    v3:=AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(2),nil),Num(3),nil),Num(4),nil),Num(5),nil),Num(6),nil),Num(7),nil),Num(8),nil),Num(9),nil),Num(10),nil);
    v4:=Scalar('INTEGER');
    v4.V.Put(Num(0));
    if ArcBinary('=',ArcBinary('*',v1,v2),Scalar('BITSET')).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('-',v3,v2),ArcBinary('/',v3,v2)).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('-',v1,v2),v1).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('/',v1,v2),ArcBinary('+',v1,v2)).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end;
    if ArcBinary('=',v4,Num(4)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#56#46#50#46#51#45#51),Num(14)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#46#51#45#51),Num(14)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case40(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T8P2P3D4 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
  begin
    Result:=nil;
    v1:=AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil),Num(3),nil);
    v2:=AddRange(AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(3),nil),Num(4),nil);
    v3:=AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),Num(5),nil);
    v4:=Scalar('INTEGER');
    v4.V.Put(Num(0));
    if ArcBinary('=',ArcBinary('*',v1,ArcBinary('+',v2,v3)),ArcBinary('+',ArcBinary('*',v1,v2),ArcBinary('*',v1,v3))).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('+',v1,ArcBinary('*',v2,v3)),ArcBinary('*',ArcBinary('+',v1,v2),ArcBinary('+',v1,v3))).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('-',v1,ArcBinary('*',v2,v3)),ArcBinary('+',ArcBinary('-',v1,v2),ArcBinary('-',v1,v3))).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('-',v1,ArcBinary('+',v2,v3)),ArcBinary('*',ArcBinary('-',v1,v2),ArcBinary('-',v1,v3))).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end;
    if ArcBinary('=',ArcBinary('/',v1,v2),ArcBinary('-',ArcBinary('+',v1,v2),ArcBinary('*',v1,v2))).V.Truth then begin
      v4.V.Put(ArcBinary('+',v4,Num(1)));
    end;
    if ArcBinary('=',v4,Num(5)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#56#46#50#46#51#45#52),Num(14)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#56#46#50#46#51#45#52),Num(14)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function RunCase(H:TImports; Index:Integer):ICell;
begin
  case Index of
    1: Result:=Case1(H,'',[]);
    2: Result:=Case2(H,'',[]);
    3: Result:=Case3(H,'',[]);
    6: Result:=Case6(H,'',[]);
    8: Result:=Case8(H,'',[]);
    9: Result:=Case9(H,'',[]);
    11: Result:=Case11(H,'',[]);
    12: Result:=Case12(H,'',[]);
    14: Result:=Case14(H,'',[]);
    15: Result:=Case15(H,'',[]);
    16: Result:=Case16(H,'',[]);
    17: Result:=Case17(H,'',[]);
    18: Result:=Case18(H,'',[]);
    22: Result:=Case22(H,'',[]);
    23: Result:=Case23(H,'',[]);
    27: Result:=Case27(H,'',[]);
    28: Result:=Case28(H,'',[]);
    29: Result:=Case29(H,'',[]);
    30: Result:=Case30(H,'',[]);
    31: Result:=Case31(H,'',[]);
    32: Result:=Case32(H,'',[]);
    33: Result:=Case33(H,'',[]);
    34: Result:=Case34(H,'',[]);
    35: Result:=Case35(H,'',[]);
    37: Result:=Case37(H,'',[]);
    38: Result:=Case38(H,'',[]);
    39: Result:=Case39(H,'',[]);
    40: Result:=Case40(H,'',[]);
  else raise EMxFault.Create('No executable test at this index') end;
end;
end.
