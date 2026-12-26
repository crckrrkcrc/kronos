unit objFile;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { objFile }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    function p4(const A: array of ICell): ICell; { pTag }
    var
      v5: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v5:=A[0].V.Clone;
      H.Call('StdIO.PutC',[v1,CastTo(Scalar('CHAR'),v5)]);
    end;
    function p6(const A: array of ICell): ICell; { gTag }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(Builtin('ORD',[H.Call('StdIO.GetC',[v1])]).V.Clone);
    end;
    function p7(const A: array of ICell): ICell; { g2Tag }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(ArcBinary('+',p6([]),ArcBinary('*',p6([]),Num(256))).V.Clone);
    end;
    function p8(const A: array of ICell): ICell; { g4Tag }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),p7([])),CastTo(Scalar('BITSET'),ArcBinary('<<',p7([]),Num(16))))).V.Clone);
    end;
    function p9(const A: array of ICell): ICell; { gxTag }
    var
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v10:=Scalar('INTEGER');
      v10.V.Put(p6([]));
      if ArcBinary('>=',v10,Num(8)).V.Truth then begin
        Exit(ArcBinary('-',v10,Num(128)).V.Clone);
      end
      else
      if ArcBinary('=',v10,Num(0)).V.Truth then begin
        Exit(p6([]).V.Clone);
      end
      else
      if ArcBinary('=',v10,Num(1)).V.Truth then begin
        Exit(ArcUnary('-',p6([])).V.Clone);
      end
      else
      if ArcBinary('=',v10,Num(2)).V.Truth then begin
        Exit(p7([]).V.Clone);
      end
      else
      if ArcBinary('=',v10,Num(3)).V.Truth then begin
        Exit(p8([]).V.Clone);
      end
      else begin
        Builtin('ASSERT',[Bool(False)]);
      end;
    end;
    function p11(const A: array of ICell): ICell; { pxTag }
    var
      v12: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v12:=A[0].V.Clone;
      if ArcBinary('>=',v12,Num(0)).V.Truth then begin
        if ArcBinary('<',v12,Num(128)).V.Truth then begin
          p4([ArcBinary('+',v12,Num(128))]);
        end
        else
        if ArcBinary('<=',v12,Num(255)).V.Truth then begin
          p4([Num(0)]);
          p4([v12]);
        end
        else
        if ArcBinary('<=',v12,Num(65535)).V.Truth then begin
          p4([Num(2)]);
          p4([ArcBinary('MOD',v12,Num(256))]);
          p4([ArcBinary('DIV',v12,Num(256))]);
        end
        else begin
          p4([Num(3)]);
          p4([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v12),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
          v12.V.Put(ArcBinary('>>',v12,Num(8)));
          p4([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v12),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
          v12.V.Put(ArcBinary('>>',v12,Num(8)));
          p4([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v12),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
          v12.V.Put(ArcBinary('>>',v12,Num(8)));
          p4([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v12),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
        end;
      end
      else begin
        if ArcBinary('>=',v12,ArcUnary('-',Num(120))).V.Truth then begin
          p4([ArcBinary('+',v12,Num(128))]);
        end
        else
        if ArcBinary('>=',v12,ArcUnary('-',Num(255))).V.Truth then begin
          p4([Num(1)]);
          p4([ArcUnary('-',v12)]);
        end
        else begin
          Builtin('ASSERT',[Bool(False)]);
        end;
      end;
    end;
    function p13(const A: array of ICell): ICell; { pName }
    var
      v14: ICell;
      v15: ICell;
      v16: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v14:=A[0];
      v15:=Scalar('INTEGER');
      v16:=Scalar('CHAR');
      v15.V.Put(Num(0));
      v16.V.Put(v14.V.Item(v15.V.N));
      while Bool(ArcBinary('<',v15,Builtin('HIGH',[v14])).V.Truth and ArcBinary('#',v16,Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        H.Call('StdIO.PutC',[v1,v16]);
        Builtin('INC',[v15]);
        v16.V.Put(v14.V.Item(v15.V.N));
      end;
      H.Call('StdIO.PutC',[v1,Character(0)]);
    end;
    function p17(const A: array of ICell): ICell; { gName }
    var
      v18: ICell;
      v19: ICell;
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v18:=A[0];
      v19:=Scalar('INTEGER');
      v20:=Scalar('CHAR');
      v19.V.Put(Num(0));
      v20.V.Put(CastTo(Scalar('CHAR'),p6([])));
      while Bool(ArcBinary('<',v19,Builtin('HIGH',[v18])).V.Truth and ArcBinary('#',v20,Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v18.V.Item(v19.V.N).V.Put(v20);
        v20.V.Put(CastTo(Scalar('CHAR'),p6([])));
        Builtin('INC',[v19]);
      end;
      Builtin('ASSERT',[ArcBinary('=',v20,Character(0))]);
      v18.V.Item(v19.V.N).V.Put(v20);
    end;
    function p21(const A: array of ICell): ICell; { CreateObj }
    var
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v22:=A[0];
      v23:=Scalar('INTEGER');
      v24:=Scalar('INTEGER');
      v25:=Scalar('CHAR');
      v26:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
      v3.V.Put(v22);
      v26.V.Put(TextValue(#111));
      H.Call('FileNames.ChangeExt',[v3,v26]);
      v1.V.Put(H.Call('StdIO.Create',[v3]));
      if ArcBinary('<',v1,Num(0)).V.Truth then begin
        H.Call('StdIO.Why?',[v1,v2]);
        H.Call('StdIO.print',[TextValue(#32#37#115#32#37#115#32#92#110),v2,v3]);
        Builtin('HALT',[]);
      end;
      H.Call('FileNames.LastPart',[v3,v2]);
      H.Call('FileNames.DelExt',[v2]);
      p4([H.Lookup('objFile.FILE')]);
      p13([v2]);
    end;
    function p27(const A: array of ICell): ICell; { OpenObj }
    var
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v28:=A[0];
      v29:=Scalar('INTEGER');
      v30:=Scalar('CHAR');
      v31:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
      v29.V.Put(Num(0));
      v30.V.Put(v28.V.Item(v29.V.N));
      while Bool(ArcBinary('#',v30,TextValue(#46)).V.Truth and ArcBinary('#',v30,Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v3.V.Item(v29.V.N).V.Put(v30);
        Builtin('INC',[v29]);
        v30.V.Put(v28.V.Item(v29.V.N));
      end;
      v3.V.Item(v29.V.N).V.Put(TextValue(#46));
      Builtin('INC',[v29]);
      v3.V.Item(v29.V.N).V.Put(TextValue(#111));
      Builtin('INC',[v29]);
      v3.V.Item(v29.V.N).V.Put(Character(0));
      v1.V.Put(H.Call('StdIO.Open',[v3]));
      if ArcBinary('<',v1,Num(0)).V.Truth then begin
        H.Call('StdIO.Why?',[v1,v2]);
        H.Call('StdIO.print',[TextValue(#32#37#115#32#37#115#32#92#110),v2,v3]);
        Builtin('HALT',[]);
      end;
    end;
    function p32(const A: array of ICell): ICell; { CloseObj }
    var
      v33: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v33:=Scalar('INTEGER');
      v33.V.Put(H.Call('StdIO.Close',[v1]));
      if ArcBinary('<',v33,Num(0)).V.Truth then begin
        H.Call('StdIO.Why?',[v33,v2]);
        H.Call('StdIO.print',[TextValue(#32#37#115#32#37#115#32#92#110),v2,v3]);
        Builtin('HALT',[]);
      end;
    end;
    function p34(const A: array of ICell): ICell; { pFunc }
    var
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v35:=A[0];
      v36:=A[1].V.Clone;
      v37:=A[2].V.Clone;
      v38:=A[3].V.Clone;
      p4([H.Lookup('objFile.FUNC')]);
      p13([v35]);
      p11([v36]);
      p4([v37]);
      p4([v38]);
    end;
    function p39(const A: array of ICell): ICell; { pSubr }
    var
      v40: ICell;
      v41: ICell;
      v42: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v40:=A[0];
      v41:=A[1].V.Clone;
      v42:=A[2].V.Clone;
      p4([H.Lookup('objFile.SUBR')]);
      p13([v40]);
      p11([v41]);
      p4([v42]);
    end;
    function p43(const A: array of ICell): ICell; { pSubra }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v44:=A[0];
      v45:=A[1].V.Clone;
      v46:=A[2].V.Clone;
      v47:=A[3].V.Clone;
      p4([H.Lookup('objFile.SUBRA')]);
      p13([v44]);
      p11([v45]);
      p4([v46]);
      p4([v47]);
    end;
    function p48(const A: array of ICell): ICell; { pProg }
    var
      v49: ICell;
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v49:=A[0];
      v50:=A[1].V.Clone;
      p4([H.Lookup('objFile.PROG')]);
      p13([v49]);
      p11([v50]);
    end;
    function p51(const A: array of ICell): ICell; { pBData }
    var
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v52:=A[0];
      v53:=A[1].V.Clone;
      p4([H.Lookup('objFile.BDATA')]);
      p13([v52]);
      p11([v53]);
    end;
    function p54(const A: array of ICell): ICell; { pEntry }
    var
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v55:=A[0];
      v56:=A[1].V.Clone;
      v57:=A[2].V.Clone;
      v58:=A[3].V.Clone;
      p4([H.Lookup('objFile.ENTRY')]);
      p13([v55]);
      p11([v56]);
      p4([v57]);
      p4([v58]);
    end;
    function p59(const A: array of ICell): ICell; { gFunc }
    var
      v60: ICell;
      v61: ICell;
      v62: ICell;
      v63: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v60:=A[0];
      v61:=A[1];
      v62:=A[2];
      v63:=A[3];
      p17([v60]);
      v61.V.Put(p9([]));
      v62.V.Put(p6([]));
      v63.V.Put(p6([]));
    end;
    function p64(const A: array of ICell): ICell; { gSubr }
    var
      v65: ICell;
      v66: ICell;
      v67: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v65:=A[0];
      v66:=A[1];
      v67:=A[2];
      p17([v65]);
      v66.V.Put(p9([]));
      v67.V.Put(p6([]));
    end;
    function p68(const A: array of ICell): ICell; { gSubra }
    var
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v69:=A[0];
      v70:=A[1];
      v71:=A[2];
      v72:=A[3];
      p17([v69]);
      v70.V.Put(p9([]));
      v71.V.Put(p6([]));
      v72.V.Put(p6([]));
    end;
    function p73(const A: array of ICell): ICell; { gProg }
    var
      v74: ICell;
      v75: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v74:=A[0];
      v75:=A[1];
      p17([v74]);
      v75.V.Put(p9([]));
    end;
    function p76(const A: array of ICell): ICell; { gBData }
    var
      v77: ICell;
      v78: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v77:=A[0];
      v78:=A[1];
      p17([v77]);
      v78.V.Put(p9([]));
    end;
    function p79(const A: array of ICell): ICell; { gEntry }
    var
      v80: ICell;
      v81: ICell;
      v82: ICell;
      v83: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v80:=A[0];
      v81:=A[1];
      v82:=A[2];
      v83:=A[3];
      p17([v80]);
      v81.V.Put(p9([]));
      v82.V.Put(p6([]));
      v83.V.Put(p6([]));
    end;
    function p84(const A: array of ICell): ICell; { pCommon }
    var
      v85: ICell;
      v86: ICell;
      v87: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v85:=A[0];
      v86:=A[1].V.Clone;
      v87:=A[2].V.Clone;
      p4([H.Lookup('objFile.COMMON')]);
      p13([v85]);
      p4([v86]);
      p11([v87]);
    end;
    function p88(const A: array of ICell): ICell; { pExternal }
    var
      v89: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v89:=A[0];
      p4([H.Lookup('objFile.EXTERNAL')]);
      p13([v89]);
    end;
    function p90(const A: array of ICell): ICell; { pLPC }
    var
      v91: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v91:=A[0];
      p4([H.Lookup('objFile.LPC')]);
      p13([v91]);
    end;
    function p92(const A: array of ICell): ICell; { gCommon }
    var
      v93: ICell;
      v94: ICell;
      v95: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v93:=A[0];
      v94:=A[1];
      v95:=A[2];
      p17([v93]);
      v94.V.Put(p6([]));
      v95.V.Put(p9([]));
    end;
    function p96(const A: array of ICell): ICell; { gExternal }
    var
      v97: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v97:=A[0];
      p17([v97]);
    end;
    function p98(const A: array of ICell): ICell; { gLPC }
    var
      v99: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v99:=A[0];
      p17([v99]);
    end;
    function p100(const A: array of ICell): ICell; { pEndproc }
    var
      v101: ICell;
      v102: ICell;
      v103: ICell;
      v104: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v101:=A[0];
      v102:=A[1].V.Clone;
      v103:=A[2].V.Clone;
      v104:=A[3].V.Clone;
      p4([H.Lookup('objFile.ENDP')]);
      p13([v101]);
      p4([v102]);
      p11([v103]);
      p4([v104]);
    end;
    function p105(const A: array of ICell): ICell; { gEndproc }
    var
      v106: ICell;
      v107: ICell;
      v108: ICell;
      v109: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v106:=A[0];
      v107:=A[1];
      v108:=A[2];
      v109:=A[3];
      p17([v106]);
      v107.V.Put(p6([]));
      v108.V.Put(p9([]));
      v109.V.Put(p6([]));
    end;
    function p110(const A: array of ICell): ICell; { pArray }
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
      p4([H.Lookup('objFile.aRRAY')]);
      p4([v111]);
      p4([v112]);
      p11([v113]);
    end;
    function p114(const A: array of ICell): ICell; { gArray }
    var
      v115: ICell;
      v116: ICell;
      v117: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v115:=A[0];
      v116:=A[1];
      v117:=A[2];
      v115.V.Put(p6([]));
      v116.V.Put(p6([]));
      v117.V.Put(p9([]));
    end;
    function p118(const A: array of ICell): ICell; { pCall }
    var
      v119: ICell;
      v120: ICell;
      v121: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v119:=A[0];
      v120:=A[1].V.Clone;
      v121:=A[2].V.Clone;
      p4([H.Lookup('objFile.CALL')]);
      p13([v119]);
      p4([v120]);
      p4([v121]);
    end;
    function p122(const A: array of ICell): ICell; { gCall }
    var
      v123: ICell;
      v124: ICell;
      v125: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v123:=A[0];
      v124:=A[1];
      v125:=A[2];
      p17([v123]);
      v124.V.Put(p6([]));
      v125.V.Put(p6([]));
    end;
    function p126(const A: array of ICell): ICell; { pLabel }
    var
      v127: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v127:=A[0].V.Clone;
      p4([H.Lookup('objFile.LABEL')]);
      p11([v127]);
    end;
    function p128(const A: array of ICell): ICell; { gLabel }
    var
      v129: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v129:=A[0];
      v129.V.Put(p9([]));
    end;
    function p130(const A: array of ICell): ICell; { pORJump }
    begin
      Result:=nil;
      CheckCount(A,0);
      p4([H.Lookup('objFile.ORJUMP')]);
    end;
    function p131(const A: array of ICell): ICell; { pANDJump }
    begin
      Result:=nil;
      CheckCount(A,0);
      p4([H.Lookup('objFile.ANDJUMP')]);
    end;
    function p132(const A: array of ICell): ICell; { pENDLab }
    begin
      Result:=nil;
      CheckCount(A,0);
      p4([H.Lookup('objFile.eNDLAB')]);
    end;
    function p133(const A: array of ICell): ICell; { pJump }
    var
      v134: ICell;
      v135: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v134:=A[0].V.Clone;
      v135:=A[1].V.Clone;
      p4([H.Lookup('objFile.JUMP')]);
      p11([v134]);
      if v135.V.Truth then begin
        p4([Num(2)]);
      end
      else begin
        p4([Num(0)]);
      end;
    end;
    function p136(const A: array of ICell): ICell; { pJumpC }
    var
      v137: ICell;
      v138: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v137:=A[0].V.Clone;
      v138:=A[1].V.Clone;
      p4([H.Lookup('objFile.JUMPC')]);
      p11([v137]);
      if v138.V.Truth then begin
        p4([Num(2)]);
      end
      else begin
        p4([Num(0)]);
      end;
    end;
    function p139(const A: array of ICell): ICell; { pLDForm }
    var
      v140: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v140:=A[0].V.Clone;
      p4([H.Lookup('objFile.LDFORM')]);
      p11([v140]);
    end;
    function p141(const A: array of ICell): ICell; { pFormat }
    var
      v142: ICell;
      v143: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v142:=A[0].V.Clone;
      v143:=A[1].V.Clone;
      p4([H.Lookup('objFile.FORMAT')]);
      p11([v142]);
      p11([v143]);
    end;
    function p144(const A: array of ICell): ICell; { gFormat }
    var
      v145: ICell;
      v146: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v145:=A[0];
      v146:=A[1];
      v145.V.Put(p9([]));
      v146.V.Put(p9([]));
    end;
  begin
    Result:=nil;
    v1:=H.NewValue('StdIO.Stream');
    v2:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    v3:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    if Entry='pTag' then Exit(p4(Args));
    if Entry='gTag' then Exit(p6(Args));
    if Entry='g2Tag' then Exit(p7(Args));
    if Entry='g4Tag' then Exit(p8(Args));
    if Entry='gxTag' then Exit(p9(Args));
    if Entry='pxTag' then Exit(p11(Args));
    if Entry='pName' then Exit(p13(Args));
    if Entry='gName' then Exit(p17(Args));
    if Entry='CreateObj' then Exit(p21(Args));
    if Entry='OpenObj' then Exit(p27(Args));
    if Entry='CloseObj' then Exit(p32(Args));
    if Entry='pFunc' then Exit(p34(Args));
    if Entry='pSubr' then Exit(p39(Args));
    if Entry='pSubra' then Exit(p43(Args));
    if Entry='pProg' then Exit(p48(Args));
    if Entry='pBData' then Exit(p51(Args));
    if Entry='pEntry' then Exit(p54(Args));
    if Entry='gFunc' then Exit(p59(Args));
    if Entry='gSubr' then Exit(p64(Args));
    if Entry='gSubra' then Exit(p68(Args));
    if Entry='gProg' then Exit(p73(Args));
    if Entry='gBData' then Exit(p76(Args));
    if Entry='gEntry' then Exit(p79(Args));
    if Entry='pCommon' then Exit(p84(Args));
    if Entry='pExternal' then Exit(p88(Args));
    if Entry='pLPC' then Exit(p90(Args));
    if Entry='gCommon' then Exit(p92(Args));
    if Entry='gExternal' then Exit(p96(Args));
    if Entry='gLPC' then Exit(p98(Args));
    if Entry='pEndproc' then Exit(p100(Args));
    if Entry='gEndproc' then Exit(p105(Args));
    if Entry='pArray' then Exit(p110(Args));
    if Entry='gArray' then Exit(p114(Args));
    if Entry='pCall' then Exit(p118(Args));
    if Entry='gCall' then Exit(p122(Args));
    if Entry='pLabel' then Exit(p126(Args));
    if Entry='gLabel' then Exit(p128(Args));
    if Entry='pORJump' then Exit(p130(Args));
    if Entry='pANDJump' then Exit(p131(Args));
    if Entry='pENDLab' then Exit(p132(Args));
    if Entry='pJump' then Exit(p133(Args));
    if Entry='pJumpC' then Exit(p136(Args));
    if Entry='pLDForm' then Exit(p139(Args));
    if Entry='pFormat' then Exit(p141(Args));
    if Entry='gFormat' then Exit(p144(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['FileNames.ChangeExt']);
  H.Require(['FileNames.DelExt']);
  H.Require(['FileNames.LastPart']);
  H.Require(['StdIO.Close']);
  H.Require(['StdIO.Create']);
  H.Require(['StdIO.GetC']);
  H.Require(['StdIO.Open']);
  H.Require(['StdIO.PutC']);
  H.Require(['StdIO.Stream']);
  H.Require(['StdIO.Why?']);
  H.Require(['StdIO.print']);
  H.Require(['objFile.ANDJUMP']);
  H.Require(['objFile.BDATA']);
  H.Require(['objFile.CALL']);
  H.Require(['objFile.COMMON']);
  H.Require(['objFile.ENDP']);
  H.Require(['objFile.ENTRY']);
  H.Require(['objFile.EXTERNAL']);
  H.Require(['objFile.FILE']);
  H.Require(['objFile.FORMAT']);
  H.Require(['objFile.FUNC']);
  H.Require(['objFile.JUMP']);
  H.Require(['objFile.JUMPC']);
  H.Require(['objFile.LABEL']);
  H.Require(['objFile.LDFORM']);
  H.Require(['objFile.LPC']);
  H.Require(['objFile.ORJUMP']);
  H.Require(['objFile.PROG']);
  H.Require(['objFile.SUBR']);
  H.Require(['objFile.SUBRA']);
  H.Require(['objFile.aRRAY']);
  H.Require(['objFile.eNDLAB']);
  Result:=Main([]);
end;
end.
