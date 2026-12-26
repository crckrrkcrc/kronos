unit fcGen;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { fcGen }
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
    v121: ICell;
    v122: ICell;
    v123: ICell;
    v124: ICell;
    v125: ICell;
    v126: ICell;
    v127: ICell;
    v128: ICell;
    v129: ICell;
    v130: ICell;
    v131: ICell;
    v132: ICell;
    v133: ICell;
    v136: ICell;
    v137: ICell;
    v138: ICell;
    v139: ICell;
    v140: ICell;
    v141: ICell;
    v142: ICell;
    v143: ICell;
    v144: ICell;
    v147: ICell;
    v148: ICell;
    v149: ICell;
    v150: ICell;
    v151: ICell;
    v152: ICell;
    v153: ICell;
    v154: ICell;
    v155: ICell;
    v156: ICell;
    v157: ICell;
    v158: ICell;
    v159: ICell;
    v160: ICell;
    v179: ICell;
    v180: ICell;
    v181: ICell;
    v182: ICell;
    v209: ICell;
    v210: ICell;
    v211: ICell;
    v222: ICell;
    v223: ICell;
    v224: ICell;
    v230: ICell;
    v231: ICell;
    v232: ICell;
    v252: ICell;
    function p18(const A: array of ICell): ICell; { MOVE }
    var
      v19: ICell;
      v20: ICell;
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v19:=A[0].V.Clone;
      v20:=A[1].V.Clone;
      v21:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p22(const A: array of ICell): ICell; { ModuleName }
    var
      v23: ICell;
      v24: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v23:=A[0];
      v24:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v24.V.Put(v23);
      H.Call('FileNames.LastPart',[v24,H.Lookup('fcGen.ModName')]);
      H.Call('FileNames.DelExt',[H.Lookup('fcGen.ModName')]);
    end;
    function p25(const A: array of ICell): ICell; { movecode }
    var
      v26: ICell;
      v27: ICell;
      v28: ICell;
      v29: ICell;
      tmp30: Integer;
      tmp31: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v26:=A[0].V.Clone;
      v27:=A[1].V.Clone;
      v28:=Scalar('INTEGER');
      v29:=Scalar('INTEGER');
      v28.V.Put(ArcBinary('-',v27,v26));
      if ArcBinary('>',v28,Num(0)).V.Truth then begin
        H.Call('objFile.pTag',[v15]);
        H.Call('objFile.pxTag',[v28]);
        v29.V.Put(v26);
        tmp30 := ArcBinary('-',v27,Num(1)).V.N;
        tmp31 := Num(1).V.N;
        while InLoop(v29,tmp30,tmp31) do begin
          ExCheckpoint;
          H.Call('objFile.pTag',[CastTo(Scalar('INTEGER'),H.Lookup('fcGen.COD').V.Item(v29.V.N))]);
          Advance(v29,tmp31);
        end;
      end;
    end;
    function p32(const A: array of ICell): ICell; { glab }
    var
      v33: ICell;
      v34: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v33:=A[0];
      v34:=A[1];
      v33.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('+',ArcBinary('+',ArcBinary('+',CastTo(Scalar('BITSET'),H.Lookup('fcGen.COD').V.Item(v34.V.N)),CastTo(Scalar('BITSET'),ArcBinary('<<',H.Lookup('fcGen.COD').V.Item(ArcBinary('+',v34,Num(1)).V.N),Num(8)))),CastTo(Scalar('BITSET'),ArcBinary('<<',H.Lookup('fcGen.COD').V.Item(ArcBinary('+',v34,Num(2)).V.N),Num(16)))),CastTo(Scalar('BITSET'),ArcBinary('<<',H.Lookup('fcGen.COD').V.Item(ArcBinary('+',v34,Num(3)).V.N),Num(24))))));
      Builtin('INC',[v34,Num(4)]);
    end;
    function p35(const A: array of ICell): ICell; { skiptoend }
    var
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v36:=A[0];
      v37:=A[1];
      v38:=Scalar('INTEGER');
      v39:=Scalar('INTEGER');
      v39.V.Put(Num(0));
      repeat
        ExCheckpoint;
        if ArcBinary('=',v16.V.Item(ArcBinary('+',v36,Num(1)).V.N),Builtin('ORD',[Num(8)])).V.Truth then begin
          Builtin('INC',[v39]);
        end
        else
        if ArcBinary('=',v16.V.Item(ArcBinary('+',v36,Num(1)).V.N),Builtin('ORD',[Num(9)])).V.Truth then begin
          Builtin('DEC',[v39]);
        end;
        Builtin('INC',[v36,Num(2)]);
      until ArcBinary('=',v39,Num(0)).V.Truth;
      Builtin('DEC',[v36,Num(2)]);
      v37.V.Put(v16.V.Item(v36.V.N));
    end;
    function p40(const A: array of ICell): ICell; { findRg }
    var
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v41:=A[0];
      v42:=A[1];
      v43:=A[2];
      v44:=A[3];
      repeat
        ExCheckpoint;
        Builtin('INC',[v41,Num(2)]);
      until ArcBinary('=',v16.V.Item(v41.V.N),v43).V.Truth;
      v42.V.Put(v41);
      p35([v42,v44]);
      Builtin('INC',[v41,Num(2)]);
    end;
    function p45(const A: array of ICell): ICell; { MoveCode }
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
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      v60: ICell;
      v61: ICell;
      v62: ICell;
      tmp63: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v46:=A[0].V.Clone;
      v47:=A[1].V.Clone;
      v48:=A[2].V.Clone;
      v49:=A[3].V.Clone;
      v50:=Scalar('INTEGER');
      v51:=Scalar('INTEGER');
      v52:=Scalar('INTEGER');
      v53:=Scalar('INTEGER');
      v54:=Scalar('INTEGER');
      v55:=Scalar('INTEGER');
      v56:=Scalar('INTEGER');
      v57:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v58:=Scalar('CHAR');
      v59:=Scalar('INTEGER');
      v60:=Scalar('INTEGER');
      v61:=Scalar('INTEGER');
      v62:=Scalar('BOOLEAN');
      while ArcBinary('<',v46,v47).V.Truth do begin
        ExCheckpoint;
        v51.V.Put(v16.V.Item(v46.V.N));
        p25([v48,v51]);
        v50.V.Put(v16.V.Item(ArcBinary('+',v46,Num(1)).V.N));
        v48.V.Put(v51);
        if ArcBinary('>=',v50,Num(0)).V.Truth then begin
          v56.V.Put(CastTo(Scalar('INTEGER'),v50));
          tmp63 := v56.V.Clone;
          if Matches(tmp63,Num(0),nil) then begin
            v60.V.Put(Num(0));
            v58.V.Put(H.Lookup('fcGen.COD').V.Item(v48.V.N));
            while ArcBinary('#',v58,Character(0)).V.Truth do begin
              ExCheckpoint;
              v57.V.Item(v60.V.N).V.Put(v58);
              Builtin('INC',[v60]);
              Builtin('INC',[v48]);
              v58.V.Put(H.Lookup('fcGen.COD').V.Item(v48.V.N));
            end;
            v57.V.Item(v60.V.N).V.Put(v58);
            Builtin('INC',[v48]);
            v60.V.Put(CastTo(Scalar('INTEGER'),H.Lookup('fcGen.COD').V.Item(v48.V.N)));
            Builtin('INC',[v48]);
            v61.V.Put(CastTo(Scalar('INTEGER'),H.Lookup('fcGen.COD').V.Item(v48.V.N)));
            Builtin('INC',[v48]);
            H.Call('objFile.pCall',[v57,v60,v61]);
          end else
          if Matches(tmp63,Num(1),nil) then begin
            p32([v59,v48]);
            H.Call('objFile.pLabel',[v59]);
          end else
          if Matches(tmp63,Num(2),nil) then begin
            p32([v59,v48]);
            v62.V.Put(CastTo(Scalar('BOOLEAN'),H.Lookup('fcGen.COD').V.Item(v48.V.N)));
            Builtin('INC',[v48]);
            H.Call('objFile.pJump',[v59,v62]);
          end else
          if Matches(tmp63,Num(3),nil) then begin
            p32([v59,v48]);
            v62.V.Put(CastTo(Scalar('BOOLEAN'),H.Lookup('fcGen.COD').V.Item(v48.V.N)));
            Builtin('INC',[v48]);
            H.Call('objFile.pJumpC',[v59,v62]);
          end else
          if Matches(tmp63,Num(4),nil) then begin
            p32([v59,v48]);
            H.Call('objFile.pLDForm',[v59]);
          end else
          if Matches(tmp63,Num(5),nil) then begin
            H.Call('objFile.pORJump',[]);
          end else
          if Matches(tmp63,Num(6),nil) then begin
            H.Call('objFile.pANDJump',[]);
          end else
          if Matches(tmp63,Num(7),nil) then begin
            H.Call('objFile.pENDLab',[]);
          end else
          if Matches(tmp63,Num(8),nil) then begin
            p35([v46,v48]);
          end else
          if Matches(tmp63,Num(9),nil) then begin
          end else
          if Matches(tmp63,Num(10),nil) then begin
            v60.V.Put(Num(0));
            v58.V.Put(H.Lookup('fcGen.COD').V.Item(v48.V.N));
            while ArcBinary('#',v58,Character(0)).V.Truth do begin
              ExCheckpoint;
              v57.V.Item(v60.V.N).V.Put(v58);
              Builtin('INC',[v60]);
              Builtin('INC',[v48]);
              v58.V.Put(H.Lookup('fcGen.COD').V.Item(v48.V.N));
            end;
            v57.V.Item(v60.V.N).V.Put(v58);
            Builtin('INC',[v48]);
            H.Call('objFile.pLPC',[v57]);
          end else
          begin
          end;
        end
        else begin
          v52.V.Put(v46);
          v54.V.Put(ArcUnary('-',v50));
          p40([v52,v53,v54,v55]);
          p45([v52,v53,v54,v55]);
        end;
        Builtin('INC',[v46,Num(2)]);
      end;
      p25([v48,v49]);
    end;
    function p64(const A: array of ICell): ICell; { moveCode }
    begin
      Result:=nil;
      CheckCount(A,0);
      v15.V.Put(H.Lookup('objFile.PCODE'));
      p45([Num(0),v17,Num(0),H.Lookup('fcGen.cp')]);
      v17.V.Put(Num(0));
      H.Lookup('fcGen.cp').V.Put(Num(0));
    end;
    function p65(const A: array of ICell): ICell; { DataCode }
    begin
      Result:=nil;
      CheckCount(A,0);
      v15.V.Put(H.Lookup('objFile.DCODE'));
      p45([Num(0),v17,Num(0),H.Lookup('fcGen.cp')]);
      v17.V.Put(Num(0));
      H.Lookup('fcGen.cp').V.Put(Num(0));
    end;
    function p66(const A: array of ICell): ICell; { pSpool }
    var
      v67: ICell;
      v68: ICell;
      tmp69: Integer;
      tmp70: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v67:=Scalar('INTEGER');
      v68:=Scalar('INTEGER');
      H.Call('objFile.pTag',[H.Lookup('objFile.SPOOL')]);
      v67.V.Put(ArcBinary('DIV',H.Lookup('fcGen.stpPos'),Num(4)));
      H.Call('objFile.pxTag',[v67]);
      v68.V.Put(Num(0));
      tmp69 := ArcBinary('-',ArcBinary('*',v67,Num(4)),Num(1)).V.N;
      tmp70 := Num(1).V.N;
      while InLoop(v68,tmp69,tmp70) do begin
        ExCheckpoint;
        H.Call('objFile.pTag',[CastTo(Scalar('INTEGER'),H.Lookup('fcGen.STP').V.Item(v68.V.N))]);
        Advance(v68,tmp70);
      end;
    end;
    function p71(const A: array of ICell): ICell; { addBP }
    var
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v72:=A[0].V.Clone;
      v16.V.Item(v17.V.N).V.Put(H.Lookup('fcGen.cp'));
      Builtin('INC',[v17]);
      v16.V.Item(v17.V.N).V.Put(v72);
      Builtin('INC',[v17]);
    end;
    function p73(const A: array of ICell): ICell; { InsertMode }
    var
      v74: ICell;
      v75: ICell;
      v76: ICell;
      v77: ICell;
      tmp78: Integer;
      tmp79: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v74:=A[0].V.Clone;
      v75:=Scalar('INTEGER');
      v76:=Scalar('INTEGER');
      v77:=Scalar('BOOLEAN');
      v75.V.Put(Num(0));
      v77.V.Put(Bool(True));
      while Bool(ArcBinary('<',v75,v17).V.Truth and v77.V.Truth).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('>=',v16.V.Item(v75.V.N),v74).V.Truth then begin
          v77.V.Put(Bool(False));
        end
        else begin
          Builtin('INC',[v75,Num(2)]);
        end;
      end;
      if v77.V.Truth then begin
        v16.V.Item(v17.V.N).V.Put(v74);
        v16.V.Item(ArcBinary('+',v17,Num(1)).V.N).V.Put(ArcUnary('-',H.Lookup('fcGen.cp')));
      end
      else begin
        v76.V.Put(ArcBinary('-',v17,Num(1)));
        tmp78 := v75.V.N;
        tmp79 := ArcUnary('-',Num(1)).V.N;
        while InLoop(v76,tmp78,tmp79) do begin
          ExCheckpoint;
          v16.V.Item(ArcBinary('+',v76,Num(2)).V.N).V.Put(v16.V.Item(v76.V.N));
          Advance(v76,tmp79);
        end;
        v16.V.Item(v75.V.N).V.Put(v74);
        v16.V.Item(ArcBinary('+',v75,Num(1)).V.N).V.Put(ArcUnary('-',H.Lookup('fcGen.cp')));
      end;
      Builtin('INC',[v17,Num(2)]);
      p71([Builtin('ORD',[Num(8)])]);
    end;
    function p80(const A: array of ICell): ICell; { InsertEnd }
    begin
      Result:=nil;
      CheckCount(A,0);
      p71([Builtin('ORD',[Num(9)])]);
    end;
    function p81(const A: array of ICell): ICell; { ProcCode }
    begin
      Result:=nil;
      CheckCount(A,0);
      v13.V.Put(Bool(True));
    end;
    function p82(const A: array of ICell): ICell; { BpCode }
    begin
      Result:=nil;
      CheckCount(A,0);
      v13.V.Put(Bool(False));
    end;
    function p83(const A: array of ICell): ICell; { b }
    var
      v84: ICell;
      v85: ICell;
      v86: ICell;
      v87: ICell;
      v88: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v84:=A[0].V.Clone;
      v85:=Scalar('INTEGER');
      v86:=Scalar('INTEGER');
      v87:=Scalar('INTEGER');
      v88:=Scalar('INTEGER');
      Builtin('ASSERT',[Bool(ArcBinary('>=',v84,Num(0)).V.Truth and ArcBinary('<=',v84,Num(255)).V.Truth)]);
      if v13.V.Truth then begin
        H.Lookup('fcGen.COD').V.Item(H.Lookup('fcGen.cp').V.N).V.Put(CastTo(Scalar('CHAR'),v84));
        Builtin('INC',[H.Lookup('fcGen.cp')]);
        if ArcBinary('>=',H.Lookup('fcGen.cp'),v4).V.Truth then begin
          v85.V.Put(ArcBinary('-',v6,v5));
          if ArcBinary('<',v85,Num(8)).V.Truth then begin
            H.Call('StdIO.print',[TextValue(#32#102#114#101#101#61#32#37#100#32#99#112#48#61#37#100#32#108#99#112#48#61#37#100#32#92#110),v85,v5,v6]);
            H.Call('fcScan.Fault',[Num(0)]);
          end;
          v85.V.Put(ArcBinary('DIV',v85,Num(2)));
          v86.V.Put(ArcBinary('-',v5,v4));
          v4.V.Put(ArcBinary('+',v4,v85));
          v88.V.Put(v5);
          v5.V.Put(ArcBinary('+',v5,v85));
          v87.V.Put(v5);
          while ArcBinary('>',v86,Num(0)).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v87]);
            Builtin('DEC',[v88]);
            Builtin('DEC',[v86]);
            H.Lookup('fcGen.COD').V.Item(v87.V.N).V.Put(H.Lookup('fcGen.COD').V.Item(v88.V.N));
          end;
        end;
      end
      else begin
        H.Lookup('fcGen.COD').V.Item(v5.V.N).V.Put(CastTo(Scalar('CHAR'),v84));
        Builtin('INC',[v5]);
        if ArcBinary('>=',v5,v6).V.Truth then begin
          v85.V.Put(ArcBinary('-',v4,H.Lookup('fcGen.cp')));
          if ArcBinary('<',v85,Num(8)).V.Truth then begin
            H.Call('StdIO.print',[TextValue(#32#102#114#101#101#61#32#37#100#32#99#112#61#37#100#32#102#99#112#48#61#37#100#32#92#110),v85,H.Lookup('fcGen.cp'),v4]);
            H.Call('fcScan.Fault',[Num(0)]);
          end;
          v85.V.Put(ArcBinary('DIV',v85,Num(2)));
          v86.V.Put(ArcBinary('-',v5,v4));
          v87.V.Put(ArcBinary('-',v4,v85));
          v88.V.Put(v4);
          v5.V.Put(ArcBinary('-',v5,v85));
          v4.V.Put(v87);
          while ArcBinary('>',v86,Num(0)).V.Truth do begin
            ExCheckpoint;
            H.Lookup('fcGen.COD').V.Item(v87.V.N).V.Put(H.Lookup('fcGen.COD').V.Item(v88.V.N));
            Builtin('INC',[v87]);
            Builtin('INC',[v88]);
            Builtin('DEC',[v86]);
          end;
        end;
      end;
    end;
    function p89(const A: array of ICell): ICell; { b2 }
    var
      v90: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v90:=A[0].V.Clone;
      p83([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v90),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
      v90.V.Put(ArcBinary('>>',v90,Num(8)));
      p83([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v90),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
    end;
    function p91(const A: array of ICell): ICell; { b4 }
    var
      v92: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v92:=A[0].V.Clone;
      p83([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v92),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
      v92.V.Put(ArcBinary('>>',v92,Num(8)));
      p83([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v92),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
      v92.V.Put(ArcBinary('>>',v92,Num(8)));
      p83([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v92),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
      v92.V.Put(ArcBinary('>>',v92,Num(8)));
      p83([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v92),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
    end;
    function p93(const A: array of ICell): ICell; { c }
    var
      v94: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v94:=A[0].V.Clone;
      v14.V.Put(v94);
      p83([v94]);
    end;
    function p95(const A: array of ICell): ICell; { c1 }
    var
      v96: ICell;
      v97: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v96:=A[0].V.Clone;
      v97:=A[1].V.Clone;
      p93([v96]);
      p83([v97]);
    end;
    function p98(const A: array of ICell): ICell; { c2 }
    var
      v99: ICell;
      v100: ICell;
      v101: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v99:=A[0].V.Clone;
      v100:=A[1].V.Clone;
      v101:=A[2].V.Clone;
      p93([v99]);
      p83([v100]);
      p83([v101]);
    end;
    function p102(const A: array of ICell): ICell; { cCall }
    var
      v103: ICell;
      v104: ICell;
      v105: ICell;
      v106: ICell;
      v107: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v103:=A[0];
      v104:=A[1].V.Clone;
      v105:=A[2].V.Clone;
      v106:=Scalar('INTEGER');
      v107:=Scalar('CHAR');
      p71([Builtin('ORD',[Num(0)])]);
      v106.V.Put(Num(0));
      repeat
        ExCheckpoint;
        v107.V.Put(v103.V.Item(v106.V.N));
        p83([CastTo(Scalar('INTEGER'),v107)]);
        Builtin('INC',[v106]);
      until Bool(ArcBinary('=',v107,Character(0)).V.Truth or ArcBinary('>',v106,Builtin('HIGH',[v103])).V.Truth).V.Truth;
      if ArcBinary('#',v107,Character(0)).V.Truth then begin
        p83([Num(0)]);
      end;
      p83([v104]);
      p83([v105]);
    end;
    function p108(const A: array of ICell): ICell; { genLPC }
    var
      v109: ICell;
      v110: ICell;
      v111: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v109:=A[0];
      v110:=Scalar('INTEGER');
      v111:=Scalar('CHAR');
      p71([Builtin('ORD',[Num(10)])]);
      v110.V.Put(Num(0));
      repeat
        ExCheckpoint;
        v111.V.Put(v109.V.Item(v110.V.N));
        p83([CastTo(Scalar('INTEGER'),v111)]);
        Builtin('INC',[v110]);
      until Bool(ArcBinary('=',v111,Character(0)).V.Truth or ArcBinary('>',v110,Builtin('HIGH',[v109])).V.Truth).V.Truth;
      if ArcBinary('#',v111,Character(0)).V.Truth then begin
        p83([Num(0)]);
      end;
    end;
    function p112(const A: array of ICell): ICell; { cLabel }
    var
      v113: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v113:=A[0].V.Clone;
      p71([Builtin('ORD',[Num(1)])]);
      p91([v113]);
    end;
    function p114(const A: array of ICell): ICell; { cJump }
    var
      v115: ICell;
      v116: ICell;
      v117: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v115:=A[0].V.Clone;
      v116:=A[1].V.Clone;
      v117:=A[2].V.Clone;
      if v116.V.Truth then begin
        p71([Builtin('ORD',[Num(3)])]);
      end
      else begin
        p71([Builtin('ORD',[Num(2)])]);
      end;
      p91([v115]);
      p83([CastTo(Scalar('INTEGER'),v117)]);
    end;
    function p118(const A: array of ICell): ICell; { cOrJump }
    begin
      Result:=nil;
      CheckCount(A,0);
      p71([Builtin('ORD',[Num(5)])]);
    end;
    function p119(const A: array of ICell): ICell; { cAndJump }
    begin
      Result:=nil;
      CheckCount(A,0);
      p71([Builtin('ORD',[Num(6)])]);
    end;
    function p120(const A: array of ICell): ICell; { cEndLab }
    begin
      Result:=nil;
      CheckCount(A,0);
      p71([Builtin('ORD',[Num(7)])]);
    end;
    function p134(const A: array of ICell): ICell; { epush }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('INC',[v7]);
      if ArcBinary('>',v7,v8).V.Truth then begin
        v8.V.Put(v7);
      end;
      if ArcBinary('>',v7,H.Lookup('fcDefs.maxEstkDepth')).V.Truth then begin
        v7.V.Put(Num(0));
        H.Call('fcScan.Error',[Num(42)]);
      end;
    end;
    function p135(const A: array of ICell): ICell; { epop }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('DEC',[v7]);
      if ArcBinary('<',v7,Num(0)).V.Truth then begin
        H.Call('StdIO.Show',[TextValue(#69#109#112#116#121#32#115#116#97#99#107#59#99#111#109#112#105#108#101#114)]);
      end;
    end;
    function p145(const A: array of ICell): ICell; { li }
    var
      v146: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v146:=A[0].V.Clone;
      if ArcBinary('=',v146,CastTo(Scalar('INTEGER'),Scalar('ADDRESS'))).V.Truth then begin
        p93([v140]);
      end
      else
      if ArcBinary('<',v146,Num(0)).V.Truth then begin
        if ArcBinary('=',v146,CastTo(Scalar('INTEGER'),AddRange(Scalar('BITSET'),Num(31),nil))).V.Truth then begin
          p93([ArcBinary('+',v136,Num(1))]);
          p93([v143]);
          p93([v142]);
        end
        else
        if ArcBinary('>',ArcUnary('-',v146),Num(65535)).V.Truth then begin
          p93([v139]);
          p91([v146]);
        end
        else begin
          p145([ArcUnary('-',v146)]);
          p93([v141]);
          Exit;
        end;
      end
      else
      if ArcBinary('<=',v146,Num(15)).V.Truth then begin
        p93([ArcBinary('+',v136,v146)]);
      end
      else
      if ArcBinary('<=',v146,Num(255)).V.Truth then begin
        p95([v137,v146]);
      end
      else
      if ArcBinary('<=',v146,Num(65535)).V.Truth then begin
        p98([v138,ArcBinary('MOD',v146,Num(256)),ArcBinary('DIV',v146,Num(256))]);
      end
      else begin
        p93([v139]);
        p91([v146]);
      end;
      p134([]);
    end;
    function p161(const A: array of ICell): ICell; { slw }
    var
      v162: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v162:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v162,Num(4)).V.Truth and ArcBinary('<=',v162,Num(255)).V.Truth)]);
      p135([]);
      if ArcBinary('<=',v162,Num(15)).V.Truth then begin
        p93([ArcBinary('+',v150,v162)]);
      end
      else begin
        p95([v149,v162]);
      end;
    end;
    function p163(const A: array of ICell): ICell; { sgw }
    var
      v164: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v164:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v164,Num(2)).V.Truth and ArcBinary('<=',v164,Num(255)).V.Truth)]);
      p135([]);
      if ArcBinary('<=',v164,Num(15)).V.Truth then begin
        p93([ArcBinary('+',v154,v164)]);
      end
      else begin
        p95([v153,v164]);
      end;
    end;
    function p165(const A: array of ICell): ICell; { ssw }
    var
      v166: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v166:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v166,Num(0)).V.Truth and ArcBinary('<=',v166,Num(255)).V.Truth)]);
      p135([]);
      p135([]);
      if ArcBinary('<=',v166,Num(15)).V.Truth then begin
        p93([ArcBinary('+',v160,v166)]);
      end
      else begin
        p95([v159,v166]);
      end;
    end;
    function p167(const A: array of ICell): ICell; { lgw }
    var
      v168: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v168:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v168,Num(2)).V.Truth and ArcBinary('<=',v168,Num(255)).V.Truth)]);
      if ArcBinary('<=',v168,Num(15)).V.Truth then begin
        p93([ArcBinary('+',v152,v168)]);
      end
      else begin
        p95([v151,v168]);
      end;
      p134([]);
    end;
    function p169(const A: array of ICell): ICell; { llw }
    var
      v170: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v170:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v170,Num(4)).V.Truth and ArcBinary('<=',v170,Num(255)).V.Truth)]);
      if ArcBinary('<=',v170,Num(15)).V.Truth then begin
        p93([ArcBinary('+',v148,v170)]);
      end
      else begin
        p95([v147,v170]);
      end;
      p134([]);
    end;
    function p171(const A: array of ICell): ICell; { lsw }
    var
      v172: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v172:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v172,Num(0)).V.Truth and ArcBinary('<=',v172,Num(255)).V.Truth)]);
      if ArcBinary('<=',v172,Num(15)).V.Truth then begin
        p93([ArcBinary('+',v156,v172)]);
      end
      else begin
        p95([v155,v172]);
      end;
    end;
    function p173(const A: array of ICell): ICell; { sew }
    var
      v174: ICell;
      v175: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v174:=A[0].V.Clone;
      v175:=A[1].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v175,Num(0)).V.Truth and ArcBinary('<=',v175,Num(255)).V.Truth)]);
      Builtin('ASSERT',[Bool(ArcBinary('>=',v174,Num(0)).V.Truth and ArcBinary('<=',v174,Num(255)).V.Truth)]);
      p98([v158,v174,v175]);
      p135([]);
    end;
    function p176(const A: array of ICell): ICell; { lew }
    var
      v177: ICell;
      v178: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v177:=A[0].V.Clone;
      v178:=A[1].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v178,Num(0)).V.Truth and ArcBinary('<=',v178,Num(255)).V.Truth)]);
      Builtin('ASSERT',[Bool(ArcBinary('>=',v177,Num(0)).V.Truth and ArcBinary('<=',v177,Num(255)).V.Truth)]);
      p98([v157,v177,v178]);
      p134([]);
    end;
    function p183(const A: array of ICell): ICell; { lla }
    var
      v184: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v184:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v184,Num(0)).V.Truth and ArcBinary('<=',v184,Num(255)).V.Truth)]);
      p95([v179,v184]);
      p134([]);
    end;
    function p185(const A: array of ICell): ICell; { lga }
    var
      v186: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v186:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v186,Num(0)).V.Truth and ArcBinary('<=',v186,Num(255)).V.Truth)]);
      p95([v180,v186]);
      p134([]);
    end;
    function p187(const A: array of ICell): ICell; { lsa }
    var
      v188: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v188:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v188,Num(0)).V.Truth and ArcBinary('<=',v188,Num(255)).V.Truth)]);
      if ArcBinary('>',v188,Num(0)).V.Truth then begin
        p95([v181,v188]);
      end;
    end;
    function p189(const A: array of ICell): ICell; { lea }
    var
      v190: ICell;
      v191: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v190:=A[0].V.Clone;
      v191:=A[1].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v191,Num(0)).V.Truth and ArcBinary('<=',v191,Num(255)).V.Truth)]);
      Builtin('ASSERT',[Bool(ArcBinary('>=',v190,Num(0)).V.Truth and ArcBinary('<=',v190,Num(255)).V.Truth)]);
      p98([v182,v190,v191]);
      p134([]);
    end;
    function p192(const A: array of ICell): ICell; { MarkC }
    begin
      Result:=nil;
      CheckCount(A,0);
      v2.V.Put(H.Lookup('fcGen.cp'));
      v9.V.Put(v7);
      v10.V.Put(v8);
    end;
    function p193(const A: array of ICell): ICell; { BackC }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('fcGen.cp').V.Put(v2);
      v7.V.Put(v9);
      v8.V.Put(v10);
    end;
    function p194(const A: array of ICell): ICell; { MarkC1 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v3.V.Put(H.Lookup('fcGen.cp'));
      v11.V.Put(v7);
      v12.V.Put(v8);
    end;
    function p195(const A: array of ICell): ICell; { BackC1 }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('fcGen.cp').V.Put(v3);
      v7.V.Put(v11);
      v8.V.Put(v12);
    end;
    function p196(const A: array of ICell): ICell; { error }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fcScan.Fault',[Num(12)]);
    end;
    function p197(const A: array of ICell): ICell; { InPoolStr }
    var
      v198: ICell;
      v199: ICell;
      v200: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v198:=A[0];
      v199:=Scalar('INTEGER');
      v200:=Scalar('INTEGER');
      v200.V.Put(ArcBinary('DIV',H.Lookup('fcGen.stpPos'),Num(4)));
      v199.V.Put(Num(0));
      while Bool(ArcBinary('<=',v199,Builtin('HIGH',[v198])).V.Truth and ArcBinary('#',v198.V.Item(v199.V.N),v1).V.Truth).V.Truth do begin
        ExCheckpoint;
        H.Lookup('fcGen.STP').V.Item(H.Lookup('fcGen.stpPos').V.N).V.Put(v198.V.Item(v199.V.N));
        Builtin('INC',[H.Lookup('fcGen.stpPos')]);
        Builtin('INC',[v199]);
        if ArcBinary('=',H.Lookup('fcGen.stpPos'),Builtin('HIGH',[H.Lookup('fcGen.STP')])).V.Truth then begin
          H.Call('fcScan.Fault',[Num(13)]);
        end;
      end;
      repeat
        ExCheckpoint;
        H.Lookup('fcGen.STP').V.Item(H.Lookup('fcGen.stpPos').V.N).V.Put(v1);
        Builtin('INC',[H.Lookup('fcGen.stpPos')]);
      until ArcBinary('=',ArcBinary('MOD',H.Lookup('fcGen.stpPos'),Num(4)),Num(0)).V.Truth;
      Exit(v200.V.Clone);
    end;
    function p201(const A: array of ICell): ICell; { InPoolConst }
    var
      v202: ICell;
      v203: ICell;
      v204: ICell;
      v205: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v202:=A[0].V.Clone;
      v203:=Scalar('INTEGER');
      v204:=Scalar('WORD');
      v205:=Scalar('ADDRESS');
      v203.V.Put(ArcBinary('DIV',H.Lookup('fcGen.stpPos'),Num(4)));
      v204.V.Put(v202);
      v205.V.Put(Builtin('ADR',[v204]));
      if ArcBinary('>',ArcBinary('+',H.Lookup('fcGen.stpPos'),Num(4)),Builtin('HIGH',[H.Lookup('fcGen.STP')])).V.Truth then begin
        H.Call('fcScan.Fault',[Num(13)]);
      end;
      H.Lookup('fcGen.STP').V.Item(H.Lookup('fcGen.stpPos').V.N).V.Put(v205.V.Deref.V.Item(Num(0).V.N));
      Builtin('INC',[H.Lookup('fcGen.stpPos')]);
      H.Lookup('fcGen.STP').V.Item(H.Lookup('fcGen.stpPos').V.N).V.Put(v205.V.Deref.V.Item(Num(1).V.N));
      Builtin('INC',[H.Lookup('fcGen.stpPos')]);
      H.Lookup('fcGen.STP').V.Item(H.Lookup('fcGen.stpPos').V.N).V.Put(v205.V.Deref.V.Item(Num(2).V.N));
      Builtin('INC',[H.Lookup('fcGen.stpPos')]);
      H.Lookup('fcGen.STP').V.Item(H.Lookup('fcGen.stpPos').V.N).V.Put(v205.V.Deref.V.Item(Num(3).V.N));
      Builtin('INC',[H.Lookup('fcGen.stpPos')]);
      Exit(v203.V.Clone);
    end;
    function p206(const A: array of ICell): ICell; { InitPool }
    var
      v207: ICell;
      v208: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v207:=A[0];
      v208:=Scalar('INTEGER');
      H.Lookup('fcGen.stpPos').V.Put(Num(0));
      p22([v207]);
      v208.V.Put(p197([H.Lookup('fcGen.ModName')]));
    end;
    function p212(const A: array of ICell): ICell; { Getdepth }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v7.V.Clone);
    end;
    function p213(const A: array of ICell): ICell; { Setdepth }
    var
      v214: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v214:=A[0].V.Clone;
      v7.V.Put(v214);
      v8.V.Put(v214);
    end;
    function p215(const A: array of ICell): ICell; { Store }
    var
      v216: ICell;
      v217: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v216:=A[0];
      v217:=A[1];
      v216.V.Put(v7);
      v217.V.Put(v8);
      p93([v210]);
      v7.V.Put(Num(0));
      v8.V.Put(Num(0));
    end;
    function p218(const A: array of ICell): ICell; { Lodfv }
    var
      v219: ICell;
      v220: ICell;
      v221: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v219:=A[0].V.Clone;
      v220:=A[1].V.Clone;
      v221:=A[2].V.Clone;
      if ArcBinary('=',v221,Num(1)).V.Truth then begin
        p93([v211]);
        v7.V.Put(ArcBinary('+',v219,Num(1)));
        v8.V.Put(ArcBinary('+',v220,Num(1)));
      end
      else begin
        p161([v221]);
        p93([v211]);
        v7.V.Put(ArcBinary('+',v219,Num(1)));
        v8.V.Put(ArcBinary('+',v220,Num(1)));
        p169([v221]);
      end;
    end;
    function p225(const A: array of ICell): ICell; { CL }
    var
      v226: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v226:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v226,Num(0)).V.Truth and ArcBinary('<=',v226,Num(255)).V.Truth)]);
      if ArcBinary('<=',v226,Num(15)).V.Truth then begin
        p93([ArcBinary('+',v222,v226)]);
      end
      else begin
        p95([v223,v226]);
      end;
    end;
    function p227(const A: array of ICell): ICell; { CallExt }
    var
      v228: ICell;
      v229: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v228:=A[0].V.Clone;
      v229:=A[1].V.Clone;
      Builtin('ASSERT',[ArcBinary('>=',v228,Num(0))]);
      if ArcBinary('=',v228,Num(0)).V.Truth then begin
        p225([v229]);
      end
      else begin
        p93([v224]);
        p83([v228]);
        p83([v229]);
      end;
    end;
    function p233(const A: array of ICell): ICell; { Alloc }
    var
      v234: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v234:=A[0].V.Clone;
      p145([v234]);
      p93([v230]);
    end;
    function p235(const A: array of ICell): ICell; { Enter }
    var
      v236: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v236:=A[0].V.Clone;
      if ArcBinary('<=',v236,Num(255)).V.Truth then begin
        p93([v209]);
        p83([v236]);
      end
      else begin
        p233([v236]);
        p93([v231]);
        p135([]);
      end;
    end;
    function p237(const A: array of ICell): ICell; { genCbase }
    var
      v238: ICell;
      v239: ICell;
      v240: ICell;
      v241: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v238:=A[0].V.Clone;
      v239:=A[1].V.Clone;
      v240:=A[2].V.Clone;
      v241:=A[3].V.Clone;
      p82([]);
      p167([v238]);
      p176([v239,v240]);
      p165([v241]);
    end;
    function p242(const A: array of ICell): ICell; { genAbase }
    var
      v243: ICell;
      v244: ICell;
      v245: ICell;
      v246: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v243:=A[0].V.Clone;
      v244:=A[1].V.Clone;
      v245:=A[2].V.Clone;
      v246:=A[3].V.Clone;
      p82([]);
      p167([v243]);
      p93([v143]);
      p171([v244]);
      if ArcBinary('>',v246,Num(0)).V.Truth then begin
        p145([v246]);
        p93([v144]);
      end;
      p165([v245]);
    end;
    function p247(const A: array of ICell): ICell; { genSjump }
    var
      v248: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v248:=A[0].V.Clone;
      p81([]);
      p95([v248,Num(0)]);
      v16.V.Item(v17.V.N).V.Put(ArcBinary('-',H.Lookup('fcGen.cp'),Num(1)));
      Builtin('INC',[v17]);
    end;
    function p249(const A: array of ICell): ICell; { genSJlab }
    var
      v250: ICell;
      v251: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v250:=Scalar('INTEGER');
      v251:=Scalar('INTEGER');
      Builtin('DEC',[v17]);
      v250.V.Put(v16.V.Item(v17.V.N));
      v251.V.Put(ArcBinary('-',ArcBinary('-',H.Lookup('fcGen.cp'),v250),Num(1)));
      H.Lookup('fcGen.COD').V.Item(v250.V.N).V.Put(CastTo(Scalar('CHAR'),v251));
    end;
    function p253(const A: array of ICell): ICell; { LdFormat }
    var
      v254: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v254:=A[0].V.Clone;
      p81([]);
      p93([v252]);
      p89([v254]);
      p134([]);
    end;
    function p255(const A: array of ICell): ICell; { lsta }
    var
      v256: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v256:=A[0].V.Clone;
      p93([v252]);
      p89([v256]);
      p134([]);
    end;
    function p257(const A: array of ICell): ICell; { cLdFormat }
    var
      v258: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v258:=A[0].V.Clone;
      p71([Builtin('ORD',[Num(4)])]);
      p91([v258]);
    end;
    function p259(const A: array of ICell): ICell; { FinishProc }
    begin
      Result:=nil;
      CheckCount(A,0);
      p81([]);
      if ArcBinary('#',v14,v130).V.Truth then begin
        p93([v130]);
      end;
    end;
    function p260(const A: array of ICell): ICell; { StartProc }
    var
      v261: ICell;
      v262: ICell;
      v263: ICell;
      v264: ICell;
      v265: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v261:=A[0].V.Clone;
      v262:=A[1].V.Clone;
      v263:=A[2].V.Clone;
      v264:=A[3].V.Clone;
      v265:=A[4].V.Clone;
      p81([]);
      v7.V.Put(Num(0));
      H.Lookup('fcGen.proTab').V.Item(v262.V.N).V.Put(H.Lookup('fcGen.cp'));
      if ArcBinary('>',v261,Num(0)).V.Truth then begin
        p93([v210]);
      end
      else
      if ArcBinary('<',v261,Num(0)).V.Truth then begin
        p235([ArcUnary('-',v261)]);
      end;
      p233([v263]);
      p167([v262]);
      p145([v263]);
      p93([v232]);
      if ArcBinary('>',v265,Num(0)).V.Truth then begin
        p235([v265]);
      end;
      p82([]);
      p233([v263]);
      p93([v143]);
      p163([v262]);
      p233([v264]);
      p165([Num(0)]);
      Builtin('INC',[H.Lookup('fcGen.MinPS'),v263]);
      Builtin('INC',[H.Lookup('fcGen.MinPS'),v264]);
      p81([]);
    end;
    function p266(const A: array of ICell): ICell; { FinishGen }
    var
      v267: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v267:=Scalar('INTEGER');
      H.Lookup('fcGen.proTab').V.Item(Num(0).V.N).V.Put(H.Lookup('fcGen.cp'));
      v267.V.Put(ArcBinary('-',v5,v4));
      while ArcBinary('>',v267,Num(0)).V.Truth do begin
        ExCheckpoint;
        H.Lookup('fcGen.COD').V.Item(H.Lookup('fcGen.cp').V.N).V.Put(H.Lookup('fcGen.COD').V.Item(v4.V.N));
        Builtin('INC',[H.Lookup('fcGen.cp')]);
        Builtin('INC',[v4]);
        Builtin('DEC',[v267]);
      end;
      p81([]);
      p145([H.Lookup('fcGen.MinPS')]);
      p93([v130]);
      if ArcBinary('#',ArcBinary('MOD',H.Lookup('fcGen.cp'),Num(4)),Num(0)).V.Truth then begin
        repeat
          ExCheckpoint;
          p93([v131]);
        until ArcBinary('=',ArcBinary('MOD',H.Lookup('fcGen.cp'),Num(4)),Num(0)).V.Truth;
      end;
    end;
    function p268(const A: array of ICell): ICell; { InitGen }
    var
      v269: ICell;
      v270: ICell;
      tmp271: Integer;
      tmp272: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v269:=A[0];
      v270:=Scalar('INTEGER');
      p206([v269]);
      v270.V.Put(Num(0));
      tmp271 := Builtin('HIGH',[H.Lookup('fcGen.proTab')]).V.N;
      tmp272 := Num(1).V.N;
      while InLoop(v270,tmp271,tmp272) do begin
        ExCheckpoint;
        H.Lookup('fcGen.proTab').V.Item(v270.V.N).V.Put(Num(0));
        Advance(v270,tmp272);
      end;
      H.Lookup('fcGen.cp').V.Put(Num(0));
      v4.V.Put(ArcBinary('-',H.Lookup('fcDefs.CodeSize'),ArcBinary('DIV',H.Lookup('fcDefs.CodeSize'),Num(10))));
      v5.V.Put(v4);
      v6.V.Put(H.Lookup('fcDefs.CodeSize'));
      H.Lookup('fcGen.MinPS').V.Put(Num(4));
      v7.V.Put(Num(0));
      v8.V.Put(Num(0));
      v17.V.Put(Num(0));
      v13.V.Put(Bool(False));
      p235([Num(7)]);
      Builtin('INC',[H.Lookup('fcGen.MinPS'),Num(7)]);
      v13.V.Put(Bool(True));
    end;
  begin
    Result:=nil;
    v1:=Character(0);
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
    v13:=Scalar('BOOLEAN');
    v14:=Scalar('INTEGER');
    v15:=Scalar('INTEGER');
    v16:=ArcVector(Num(0),Num(91),Scalar('INTEGER'));
    v17:=Scalar('INTEGER');
    v121:=Num(24);
    v122:=Num(25);
    v123:=Num(26);
    v124:=Num(27);
    v125:=Num(28);
    v126:=Num(29);
    v127:=Num(30);
    v128:=Num(31);
    v129:=Num(255);
    v130:=Num(202);
    v131:=Num(203);
    v132:=Num(81);
    v133:=Num(65);
    v136:=Num(0);
    v137:=Num(16);
    v138:=Num(17);
    v139:=Num(18);
    v140:=Num(19);
    v141:=Num(167);
    v142:=Num(143);
    v143:=Num(181);
    v144:=Num(136);
    v147:=Num(32);
    v148:=Num(32);
    v149:=Num(48);
    v150:=Num(48);
    v151:=Num(33);
    v152:=Num(64);
    v153:=Num(49);
    v154:=Num(80);
    v155:=Num(35);
    v156:=Num(96);
    v157:=Num(34);
    v158:=Num(50);
    v159:=Num(51);
    v160:=Num(112);
    v179:=Num(20);
    v180:=Num(21);
    v181:=Num(22);
    v182:=Num(23);
    v209:=Num(201);
    v210:=Num(179);
    v211:=Num(178);
    v222:=Num(208);
    v223:=Num(207);
    v224:=Num(204);
    v230:=Num(200);
    v231:=Num(177);
    v232:=Num(192);
    v252:=Num(194);
    if Entry='MOVE' then Exit(p18(Args));
    if Entry='ModuleName' then Exit(p22(Args));
    if Entry='movecode' then Exit(p25(Args));
    if Entry='glab' then Exit(p32(Args));
    if Entry='skiptoend' then Exit(p35(Args));
    if Entry='findRg' then Exit(p40(Args));
    if Entry='MoveCode' then Exit(p45(Args));
    if Entry='moveCode' then Exit(p64(Args));
    if Entry='DataCode' then Exit(p65(Args));
    if Entry='pSpool' then Exit(p66(Args));
    if Entry='addBP' then Exit(p71(Args));
    if Entry='InsertMode' then Exit(p73(Args));
    if Entry='InsertEnd' then Exit(p80(Args));
    if Entry='ProcCode' then Exit(p81(Args));
    if Entry='BpCode' then Exit(p82(Args));
    if Entry='b' then Exit(p83(Args));
    if Entry='b2' then Exit(p89(Args));
    if Entry='b4' then Exit(p91(Args));
    if Entry='c' then Exit(p93(Args));
    if Entry='c1' then Exit(p95(Args));
    if Entry='c2' then Exit(p98(Args));
    if Entry='cCall' then Exit(p102(Args));
    if Entry='genLPC' then Exit(p108(Args));
    if Entry='cLabel' then Exit(p112(Args));
    if Entry='cJump' then Exit(p114(Args));
    if Entry='cOrJump' then Exit(p118(Args));
    if Entry='cAndJump' then Exit(p119(Args));
    if Entry='cEndLab' then Exit(p120(Args));
    if Entry='epush' then Exit(p134(Args));
    if Entry='epop' then Exit(p135(Args));
    if Entry='li' then Exit(p145(Args));
    if Entry='slw' then Exit(p161(Args));
    if Entry='sgw' then Exit(p163(Args));
    if Entry='ssw' then Exit(p165(Args));
    if Entry='lgw' then Exit(p167(Args));
    if Entry='llw' then Exit(p169(Args));
    if Entry='lsw' then Exit(p171(Args));
    if Entry='sew' then Exit(p173(Args));
    if Entry='lew' then Exit(p176(Args));
    if Entry='lla' then Exit(p183(Args));
    if Entry='lga' then Exit(p185(Args));
    if Entry='lsa' then Exit(p187(Args));
    if Entry='lea' then Exit(p189(Args));
    if Entry='MarkC' then Exit(p192(Args));
    if Entry='BackC' then Exit(p193(Args));
    if Entry='MarkC1' then Exit(p194(Args));
    if Entry='BackC1' then Exit(p195(Args));
    if Entry='error' then Exit(p196(Args));
    if Entry='InPoolStr' then Exit(p197(Args));
    if Entry='InPoolConst' then Exit(p201(Args));
    if Entry='InitPool' then Exit(p206(Args));
    if Entry='Getdepth' then Exit(p212(Args));
    if Entry='Setdepth' then Exit(p213(Args));
    if Entry='Store' then Exit(p215(Args));
    if Entry='Lodfv' then Exit(p218(Args));
    if Entry='CL' then Exit(p225(Args));
    if Entry='CallExt' then Exit(p227(Args));
    if Entry='Alloc' then Exit(p233(Args));
    if Entry='Enter' then Exit(p235(Args));
    if Entry='genCbase' then Exit(p237(Args));
    if Entry='genAbase' then Exit(p242(Args));
    if Entry='genSjump' then Exit(p247(Args));
    if Entry='genSJlab' then Exit(p249(Args));
    if Entry='LdFormat' then Exit(p253(Args));
    if Entry='lsta' then Exit(p255(Args));
    if Entry='cLdFormat' then Exit(p257(Args));
    if Entry='FinishProc' then Exit(p259(Args));
    if Entry='StartProc' then Exit(p260(Args));
    if Entry='FinishGen' then Exit(p266(Args));
    if Entry='InitGen' then Exit(p268(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['FileNames.DelExt']);
  H.Require(['FileNames.LastPart']);
  H.Require(['StdIO.Show']);
  H.Require(['StdIO.print']);
  H.Require(['fcDefs.CodeSize']);
  H.Require(['fcDefs.maxEstkDepth']);
  H.Require(['fcGen.COD']);
  H.Require(['fcGen.MinPS']);
  H.Require(['fcGen.ModName']);
  H.Require(['fcGen.STP']);
  H.Require(['fcGen.cp']);
  H.Require(['fcGen.proTab']);
  H.Require(['fcGen.stpPos']);
  H.Require(['fcScan.Error']);
  H.Require(['fcScan.Fault']);
  H.Require(['objFile.DCODE']);
  H.Require(['objFile.PCODE']);
  H.Require(['objFile.SPOOL']);
  H.Require(['objFile.pANDJump']);
  H.Require(['objFile.pCall']);
  H.Require(['objFile.pENDLab']);
  H.Require(['objFile.pJump']);
  H.Require(['objFile.pJumpC']);
  H.Require(['objFile.pLDForm']);
  H.Require(['objFile.pLPC']);
  H.Require(['objFile.pLabel']);
  H.Require(['objFile.pORJump']);
  H.Require(['objFile.pTag']);
  H.Require(['objFile.pxTag']);
  Result:=Main([]);
end;
end.
