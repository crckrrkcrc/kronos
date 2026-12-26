unit fGen;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { fGen }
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
    v24: ICell;
    v25: ICell;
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
    v54: ICell;
    v55: ICell;
    v56: ICell;
    v57: ICell;
    v62: ICell;
    v63: ICell;
    v64: ICell;
    v65: ICell;
    v66: ICell;
    v67: ICell;
    v68: ICell;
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
    v103: ICell;
    v104: ICell;
    v105: ICell;
    v115: ICell;
    v120: ICell;
    v121: ICell;
    v128: ICell;
    v129: ICell;
    v130: ICell;
    v136: ICell;
    v137: ICell;
    v138: ICell;
    v167: ICell;
    function p18(const A: array of ICell): ICell; { c }
    var
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v19:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v19,Num(0)).V.Truth and ArcBinary('<=',v19,Num(255)).V.Truth)]);
      v11.V.Item(H.Lookup('fGen.cp').V.N).V.Put(CastTo(Scalar('CHAR'),v19));
      Builtin('INC',[H.Lookup('fGen.cp')]);
      if ArcBinary('>=',H.Lookup('fGen.cp'),Builtin('HIGH',[v11])).V.Truth then begin
        H.Call('fScan.Fault',[Num(0)]);
      end;
    end;
    function p20(const A: array of ICell): ICell; { b2 }
    var
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v21:=A[0].V.Clone;
      p18([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v21),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
      v21.V.Put(ArcBinary('>>',v21,Num(8)));
      p18([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v21),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
    end;
    function p22(const A: array of ICell): ICell; { b4 }
    var
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v23:=A[0].V.Clone;
      p18([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v23),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
      v23.V.Put(ArcBinary('>>',v23,Num(8)));
      p18([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v23),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
      v23.V.Put(ArcBinary('>>',v23,Num(8)));
      p18([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v23),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
      v23.V.Put(ArcBinary('>>',v23,Num(8)));
      p18([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v23),AddRange(Scalar('BITSET'),Num(0),Num(7))))]);
    end;
    function p26(const A: array of ICell): ICell; { c1 }
    var
      v27: ICell;
      v28: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v27:=A[0].V.Clone;
      v28:=A[1].V.Clone;
      p18([v27]);
      p18([v28]);
    end;
    function p29(const A: array of ICell): ICell; { c2 }
    var
      v30: ICell;
      v31: ICell;
      v32: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v30:=A[0].V.Clone;
      v31:=A[1].V.Clone;
      v32:=A[2].V.Clone;
      p18([v30]);
      p18([v31]);
      p18([v32]);
    end;
    function p43(const A: array of ICell): ICell; { JB }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v44:=A[0].V.Clone;
      v45:=A[1].V.Clone;
      v46:=Scalar('INTEGER');
      v46.V.Put(ArcBinary('-',ArcBinary('+',H.Lookup('fGen.cp'),Num(2)),v45));
      Builtin('ASSERT',[ArcBinary('>',v46,Num(0))]);
      if ArcBinary('>',v46,Num(255)).V.Truth then begin
        Builtin('INC',[v46]);
        if v44.V.Truth then begin
          H.Call('fGen.epop',[]);
          p29([v37,ArcBinary('MOD',v46,Num(256)),ArcBinary('DIV',v46,Num(256))]);
        end
        else begin
          p29([v38,ArcBinary('MOD',v46,Num(256)),ArcBinary('DIV',v46,Num(256))]);
        end;
      end
      else
      if v44.V.Truth then begin
        H.Call('fGen.epop',[]);
        p26([v39,v46]);
      end
      else begin
        p26([v40,v46]);
      end;
    end;
    function p47(const A: array of ICell): ICell; { SetJLFC }
    begin
      Result:=nil;
      CheckCount(A,0);
      p29([v33,Num(0),Num(0)]);
      H.Call('fGen.epop',[]);
      Exit(ArcBinary('-',H.Lookup('fGen.cp'),Num(3)).V.Clone);
    end;
    function p48(const A: array of ICell): ICell; { SetJLF }
    begin
      Result:=nil;
      CheckCount(A,0);
      p29([v34,Num(0),Num(0)]);
      Exit(ArcBinary('-',H.Lookup('fGen.cp'),Num(3)).V.Clone);
    end;
    function p49(const A: array of ICell): ICell; { Jump }
    var
      v50: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v50:=A[0].V.Clone;
      v51:=A[1].V.Clone;
      v52:=Scalar('INTEGER');
      v53:=Scalar('INTEGER');
      Builtin('ASSERT',[ArcBinary('>=',v51,ArcBinary('+',v50,Num(2)))]);
      v52.V.Put(ArcBinary('-',v51,ArcBinary('+',v50,Num(2))));
      v53.V.Put(Builtin('ORD',[v11.V.Item(v50.V.N)]));
      Builtin('ASSERT',[Bool(ArcBinary('=',v53,v34).V.Truth or ArcBinary('=',v53,v33).V.Truth)]);
      if ArcBinary('=',v53,v34).V.Truth then begin
        v53.V.Put(v36);
      end
      else begin
        v53.V.Put(v35);
      end;
      if ArcBinary('<=',v52,Num(255)).V.Truth then begin
        v11.V.Item(v50.V.N).V.Put(CastTo(Scalar('CHAR'),v53));
        v11.V.Item(ArcBinary('+',v50,Num(1)).V.N).V.Put(CastTo(Scalar('CHAR'),v52));
        v11.V.Item(ArcBinary('+',v50,Num(2)).V.N).V.Put(CastTo(Scalar('CHAR'),v24));
      end
      else begin
        Builtin('DEC',[v52]);
        v11.V.Item(ArcBinary('+',v50,Num(1)).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('MOD',v52,Num(256))));
        v11.V.Item(ArcBinary('+',v50,Num(2)).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('DIV',v52,Num(256))));
      end;
    end;
    function p58(const A: array of ICell): ICell; { Trap }
    var
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v59:=A[0].V.Clone;
      H.Call('fGen.li',[v59]);
      p18([v57]);
      H.Call('fGen.epop',[]);
    end;
    function p60(const A: array of ICell): ICell; { epush }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('INC',[v8]);
      if ArcBinary('>',v8,v3).V.Truth then begin
        v8.V.Put(Num(0));
        H.Call('fScan.Error',[Num(42)]);
      end;
    end;
    function p61(const A: array of ICell): ICell; { epop }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('DEC',[v8]);
      if ArcBinary('<',v8,Num(0)).V.Truth then begin
        H.Call('StdIO.Show',[TextValue(#69#109#112#116#121#32#115#116#97#99#107#59#99#111#109#112#105#108#101#114)]);
        Builtin('ASSERT',[Bool(False)]);
      end;
    end;
    function p69(const A: array of ICell): ICell; { li }
    var
      v70: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v70:=A[0].V.Clone;
      if ArcBinary('=',v70,CastTo(Scalar('INTEGER'),Scalar('ADDRESS'))).V.Truth then begin
        p18([v66]);
      end
      else
      if ArcBinary('<',v70,Num(0)).V.Truth then begin
        if ArcBinary('=',v70,CastTo(Scalar('INTEGER'),AddRange(Scalar('BITSET'),Num(31),nil))).V.Truth then begin
          p18([ArcBinary('+',v62,Num(1))]);
          p18([v25]);
          p18([v68]);
        end
        else
        if ArcBinary('>',ArcUnary('-',v70),Num(65535)).V.Truth then begin
          p18([v65]);
          p22([v70]);
        end
        else begin
          p69([ArcUnary('-',v70)]);
          p18([v67]);
          Exit;
        end;
      end
      else
      if ArcBinary('<=',v70,Num(15)).V.Truth then begin
        p18([ArcBinary('+',v62,v70)]);
      end
      else
      if ArcBinary('<=',v70,Num(255)).V.Truth then begin
        p26([v63,v70]);
      end
      else
      if ArcBinary('<=',v70,Num(65535)).V.Truth then begin
        p29([v64,ArcBinary('MOD',v70,Num(256)),ArcBinary('DIV',v70,Num(256))]);
      end
      else begin
        p18([v65]);
        p22([v70]);
      end;
      p60([]);
    end;
    function p85(const A: array of ICell): ICell; { slw }
    var
      v86: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v86:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v86,Num(5)).V.Truth and ArcBinary('<=',v86,Num(255)).V.Truth)]);
      p61([]);
      if ArcBinary('<=',v86,Num(15)).V.Truth then begin
        p18([ArcBinary('+',v74,v86)]);
      end
      else begin
        p26([v73,v86]);
      end;
    end;
    function p87(const A: array of ICell): ICell; { sgw }
    var
      v88: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v88:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v88,Num(2)).V.Truth and ArcBinary('<=',v88,Num(255)).V.Truth)]);
      p61([]);
      if ArcBinary('<=',v88,Num(15)).V.Truth then begin
        p18([ArcBinary('+',v78,v88)]);
      end
      else begin
        p26([v77,v88]);
      end;
    end;
    function p89(const A: array of ICell): ICell; { ssw }
    var
      v90: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v90:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v90,Num(0)).V.Truth and ArcBinary('<=',v90,Num(255)).V.Truth)]);
      p61([]);
      p61([]);
      if ArcBinary('<=',v90,Num(15)).V.Truth then begin
        p18([ArcBinary('+',v84,v90)]);
      end
      else begin
        p26([v83,v90]);
      end;
    end;
    function p91(const A: array of ICell): ICell; { lgw }
    var
      v92: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v92:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v92,Num(2)).V.Truth and ArcBinary('<=',v92,Num(255)).V.Truth)]);
      if ArcBinary('<=',v92,Num(15)).V.Truth then begin
        p18([ArcBinary('+',v76,v92)]);
      end
      else begin
        p26([v75,v92]);
      end;
      p60([]);
    end;
    function p93(const A: array of ICell): ICell; { llw }
    var
      v94: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v94:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v94,Num(5)).V.Truth and ArcBinary('<=',v94,Num(255)).V.Truth)]);
      if ArcBinary('<=',v94,Num(15)).V.Truth then begin
        p18([ArcBinary('+',v72,v94)]);
      end
      else begin
        p26([v71,v94]);
      end;
      p60([]);
    end;
    function p95(const A: array of ICell): ICell; { lsw }
    var
      v96: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v96:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v96,Num(0)).V.Truth and ArcBinary('<=',v96,Num(255)).V.Truth)]);
      if ArcBinary('<=',v96,Num(15)).V.Truth then begin
        p18([ArcBinary('+',v80,v96)]);
      end
      else begin
        p26([v79,v96]);
      end;
    end;
    function p97(const A: array of ICell): ICell; { sew }
    var
      v98: ICell;
      v99: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v98:=A[0].V.Clone;
      v99:=A[1].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v99,Num(0)).V.Truth and ArcBinary('<=',v99,Num(255)).V.Truth)]);
      Builtin('ASSERT',[Bool(ArcBinary('>=',v98,Num(0)).V.Truth and ArcBinary('<=',v98,Num(255)).V.Truth)]);
      p29([v82,v98,v99]);
      p61([]);
    end;
    function p100(const A: array of ICell): ICell; { lew }
    var
      v101: ICell;
      v102: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v101:=A[0].V.Clone;
      v102:=A[1].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v102,Num(0)).V.Truth and ArcBinary('<=',v102,Num(255)).V.Truth)]);
      Builtin('ASSERT',[Bool(ArcBinary('>=',v101,Num(0)).V.Truth and ArcBinary('<=',v101,Num(255)).V.Truth)]);
      p29([v81,v101,v102]);
      p60([]);
    end;
    function p106(const A: array of ICell): ICell; { lla }
    var
      v107: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v107:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v107,Num(0)).V.Truth and ArcBinary('<=',v107,Num(255)).V.Truth)]);
      p26([v103,v107]);
      p60([]);
    end;
    function p108(const A: array of ICell): ICell; { lga }
    var
      v109: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v109:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v109,Num(0)).V.Truth and ArcBinary('<=',v109,Num(255)).V.Truth)]);
      p26([v104,v109]);
      p60([]);
    end;
    function p110(const A: array of ICell): ICell; { lea }
    var
      v111: ICell;
      v112: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v111:=A[0].V.Clone;
      v112:=A[1].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v112,Num(0)).V.Truth and ArcBinary('<=',v112,Num(255)).V.Truth)]);
      Builtin('ASSERT',[Bool(ArcBinary('>=',v111,Num(0)).V.Truth and ArcBinary('<=',v111,Num(255)).V.Truth)]);
      p29([v105,v111,v112]);
      p60([]);
    end;
    function p113(const A: array of ICell): ICell; { LoadVal }
    var
      v114: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v114:=A[0].V.Clone;
      v17.V.Field('name').V.Put(v114);
      H.Call('fScan.Unpack',[v17]);
      if v17.V.Field('param').V.Truth then begin
        p93([v17.V.Field('offset')]);
        p95([Num(0)]);
      end
      else begin
        p91([v17.V.Field('offset')]);
      end;
    end;
    function p116(const A: array of ICell): ICell; { LoadAdr }
    var
      v117: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v117:=A[0].V.Clone;
      v17.V.Field('name').V.Put(v117);
      H.Call('fScan.Unpack',[v17]);
      if v17.V.Field('param').V.Truth then begin
        p93([v17.V.Field('offset')]);
      end
      else begin
        p108([v17.V.Field('offset')]);
      end;
    end;
    function p118(const A: array of ICell): ICell; { LoadLocVal }
    var
      v119: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v119:=A[0].V.Clone;
      v17.V.Field('name').V.Put(v119);
      H.Call('fScan.Unpack',[v17]);
      p93([v17.V.Field('offset')]);
    end;
    function p122(const A: array of ICell): ICell; { StoreInVar }
    var
      v123: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v123:=A[0].V.Clone;
      v17.V.Field('name').V.Put(v123);
      H.Call('fScan.Unpack',[v17]);
      if v17.V.Field('param').V.Truth then begin
        p89([Num(0)]);
      end
      else begin
        p87([v17.V.Field('offset')]);
      end;
    end;
    function p124(const A: array of ICell): ICell; { MarkC }
    begin
      Result:=nil;
      CheckCount(A,0);
      v5.V.Put(H.Lookup('fGen.cp'));
    end;
    function p125(const A: array of ICell): ICell; { BackC }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('fGen.cp').V.Put(v5);
    end;
    function p126(const A: array of ICell): ICell; { MarkC1 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v6.V.Put(H.Lookup('fGen.cp'));
    end;
    function p127(const A: array of ICell): ICell; { BackC1 }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('fGen.cp').V.Put(v6);
    end;
    function p131(const A: array of ICell): ICell; { Getdepth }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v8.V.Clone);
    end;
    function p132(const A: array of ICell): ICell; { Setdepth }
    var
      v133: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v133:=A[0].V.Clone;
      v8.V.Put(v133);
    end;
    function p134(const A: array of ICell): ICell; { Store }
    begin
      Result:=nil;
      CheckCount(A,0);
      v9.V.Put(v8);
      p18([v129]);
      v8.V.Put(Num(0));
    end;
    function p135(const A: array of ICell): ICell; { Lodfv }
    begin
      Result:=nil;
      CheckCount(A,0);
      p18([v130]);
      v8.V.Put(ArcBinary('+',v9,Num(1)));
    end;
    function p139(const A: array of ICell): ICell; { CL }
    var
      v140: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v140:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('>=',v140,Num(0)).V.Truth and ArcBinary('<=',v140,Num(255)).V.Truth)]);
      if ArcBinary('<=',v140,Num(15)).V.Truth then begin
        p18([ArcBinary('+',v136,v140)]);
      end
      else begin
        p26([v137,v140]);
      end;
    end;
    function p141(const A: array of ICell): ICell; { CallExt }
    var
      v142: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v142:=A[0].V.Clone;
      Builtin('ASSERT',[ArcBinary('>',v142,Num(0))]);
      p18([v138]);
      p18([v142]);
      p18([Num(1)]);
    end;
    function p143(const A: array of ICell): ICell; { InsertCode }
    var
      v144: ICell;
      v145: ICell;
      v146: ICell;
      tmp147: Integer;
      tmp148: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v144:=A[0].V.Clone;
      v145:=A[1].V.Clone;
      v146:=Scalar('INTEGER');
      v146.V.Put(H.Lookup('fGen.cp'));
      tmp147 := v144.V.N;
      tmp148 := ArcUnary('-',Num(1)).V.N;
      while InLoop(v146,tmp147,tmp148) do begin
        ExCheckpoint;
        v11.V.Item(v146.V.N).V.Put(v11.V.Item(ArcBinary('-',v146,Num(1)).V.N));
        Advance(v146,tmp148);
      end;
      v11.V.Item(v144.V.N).V.Put(CastTo(Scalar('CHAR'),v145));
      Builtin('INC',[H.Lookup('fGen.cp')]);
      if ArcBinary('>',H.Lookup('fGen.cp'),Builtin('HIGH',[v11])).V.Truth then begin
      end;
    end;
    function p149(const A: array of ICell): ICell; { Enter }
    var
      v150: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v150:=A[0];
      p18([v128]);
      v150.V.Put(H.Lookup('fGen.cp'));
      p18([Num(0)]);
    end;
    function p151(const A: array of ICell): ICell; { PutCod }
    var
      v152: ICell;
      v153: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v152:=A[0].V.Clone;
      v153:=A[1].V.Clone;
      Builtin('ASSERT',[ArcBinary('<=',v153,Num(255))]);
      v11.V.Item(v152.V.N).V.Put(CastTo(Scalar('CHAR'),v153));
    end;
    function p154(const A: array of ICell): ICell; { FinishProc0 }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fGen.Alloc',[Num(10)]);
      p87([Num(2)]);
      if ArcBinary('=',H.Lookup('fDcl.self'),H.Lookup('fGen.main')).V.Truth then begin
        p139([Num(1)]);
      end;
      p69([ArcBinary('+',H.Lookup('fGen.MinPS'),Num(4))]);
      p18([v42]);
      v13.V.Item(Num(0).V.N).V.Put(Num(0));
    end;
    function p155(const A: array of ICell): ICell; { StartProc1 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v8.V.Put(Num(0));
      v13.V.Item(Num(1).V.N).V.Put(H.Lookup('fGen.cp'));
    end;
    function p156(const A: array of ICell): ICell; { StartFunc }
    begin
      Result:=nil;
      CheckCount(A,0);
      v8.V.Put(Num(0));
      v13.V.Item(v7.V.N).V.Put(H.Lookup('fGen.cp'));
      Builtin('INC',[v7]);
      p18([v129]);
      Exit(ArcBinary('-',v7,Num(1)).V.Clone);
    end;
    function p157(const A: array of ICell): ICell; { error }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fScan.Fault',[Num(12)]);
    end;
    function p158(const A: array of ICell): ICell; { WriteCodeFile }
    var
      v159: ICell;
      v160: ICell;
      v161: ICell;
      v162: ICell;
      v163: ICell;
      tmp164: ICell;
      tmp165: Integer;
      tmp166: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v159:=H.NewValue('CodeFiles.Attrs');
      v160:=Scalar('INTEGER');
      v161:=Scalar('INTEGER');
      v162:=H.NewValue('fScan.Idname');
      v163:=ArcVector(Num(0),Num(15),Scalar('CHAR'));
      tmp164:=v159;
      ArcField(H,[tmp164],'CPU','fGen.CPU').V.Put(H.Lookup('Config.SysInfo').V.Field('CPU'));
      ArcField(H,[tmp164],'Language','fGen.Language').V.Put(TextValue(#102#55#55#43));
      ArcField(H,[tmp164],'DefTime','fGen.DefTime').V.Put(Num(0));
      ArcField(H,[tmp164],'ImpTime','fGen.ImpTime').V.Put(H.Call('Clock.SystemClock',[]));
      ArcField(H,[tmp164],'ProcCo','fGen.ProcCo').V.Put(v7);
      ArcField(H,[tmp164],'ExtsCo','fGen.ExtsCo').V.Put(v15);
      ArcField(H,[tmp164],'MinProcStack','fGen.MinProcStack').V.Put(ArcField(H,[tmp164],'MinPS','fGen.MinPS'));
      ArcField(H,[tmp164],'OptimalStack','fGen.OptimalStack').V.Put(ArcField(H,[tmp164],'MinPS','fGen.MinPS'));
      ArcField(H,[tmp164],'GlobalsSize','fGen.GlobalsSize').V.Put(H.Lookup('fDcl.global'));
      ArcField(H,[tmp164],'ConstsSize','fGen.ConstsSize').V.Put(ArcBinary('DIV',v10,Num(4)));
      v1.V.Put(ArcBinary('DIV',ArcField(H,[tmp164],'cp','fGen.cp'),Num(4)));
      H.Call('StdIO.Write',[H.Lookup('StdIO.CR')]);
      H.Call('StdIO.ClearLine',[]);
      H.Call('StdIO.print',[TextValue(#32#235#207#196#32#37#115#46#99#111#100#32#37#100#98#92#110),v16,ArcBinary('*',v159.V.Field('CodeSize'),Num(4))]);
      H.Call('CodeFiles.CreateCode',[v16,Callback(@p157)]);
      H.Call('CodeFiles.WriteInfo',[v159]);
      H.Call('CodeFiles.WriteConsts',[v159,v12]);
      H.Call('CodeFiles.WriteProcTable',[v159,v13]);
      H.Call('CodeFiles.WriteCode',[v159,v11]);
      v160.V.Put(ArcBinary('-',v15,Num(1)));
      tmp165 := Num(1).V.N;
      tmp166 := ArcUnary('-',Num(1)).V.N;
      while InLoop(v160,tmp165,tmp166) do begin
        ExCheckpoint;
        H.Call('fScan.IdStr',[v14.V.Item(v160.V.N),v162]);
        v161.V.Put(Num(0));
        repeat
          ExCheckpoint;
          v163.V.Item(v161.V.N).V.Put(v162.V.Item(v161.V.N));
          Builtin('INC',[v161]);
        until ArcBinary('=',v162.V.Item(v161.V.N),v4).V.Truth;
        v163.V.Item(v161.V.N).V.Put(v4);
        H.Call('CodeFiles.WriteExt',[v160,v163]);
        Advance(v160,tmp166);
      end;
      H.Call('CodeFiles.WriteExt',[Num(0),v16]);
      H.Call('CodeFiles.CloseCode',[]);
    end;
    function p168(const A: array of ICell): ICell; { Alloc }
    var
      v169: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v169:=A[0].V.Clone;
      p69([v169]);
      p18([v167]);
    end;
    function p170(const A: array of ICell): ICell; { PutExt }
    var
      v171: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v171:=A[0].V.Clone;
      v14.V.Item(v15.V.N).V.Put(v171);
      Builtin('INC',[v15]);
      Exit(ArcBinary('-',v15,Num(1)).V.Clone);
    end;
    function p172(const A: array of ICell): ICell; { FinishCod }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('=',H.Lookup('fDcl.self'),H.Lookup('fGen.function')).V.Truth then begin
        p58([Num(70)]);
      end
      else begin
        p18([v42]);
      end;
      while ArcBinary('#',ArcBinary('MOD',H.Lookup('fGen.cp'),Num(4)),Num(0)).V.Truth do begin
        ExCheckpoint;
        p18([v24]);
      end;
    end;
    function p173(const A: array of ICell): ICell; { InitGen }
    var
      v174: ICell;
      v175: ICell;
      v176: ICell;
      tmp177: Integer;
      tmp178: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v174:=A[0].V.Clone;
      v175:=Scalar('INTEGER');
      v176:=H.NewValue('fScan.Info');
      if ArcBinary('<',v174,Num(0)).V.Truth then begin
        v175.V.Put(Num(0));
        while ArcBinary('#',H.Lookup('fGen.codfile').V.Item(v175.V.N),v4).V.Truth do begin
          ExCheckpoint;
          v16.V.Item(v175.V.N).V.Put(H.Lookup('fGen.codfile').V.Item(v175.V.N));
          Builtin('INC',[v175]);
        end;
        v16.V.Item(v175.V.N).V.Put(v4);
      end
      else begin
        H.Call('fScan.IdStr',[v174,v16]);
      end;
      v175.V.Put(Num(0));
      tmp177 := Num(31).V.N;
      tmp178 := Num(1).V.N;
      while InLoop(v175,tmp177,tmp178) do begin
        ExCheckpoint;
        v13.V.Item(v175.V.N).V.Put(Num(0));
        Advance(v175,tmp178);
      end;
      H.Lookup('fGen.cp').V.Put(Num(0));
      v10.V.Put(Num(0));
      H.Lookup('fGen.MinPS').V.Put(Num(10));
      v7.V.Put(Num(2));
      v8.V.Put(Num(0));
      v15.V.Put(Num(1));
      v175.V.Put(H.Call('fScan.StrId',[TextValue(#83#116#100#73#79)]));
      H.Call('fScan.SetMode',[v175,H.Lookup('fGen.Subr')]);
      v176.V.Field('name').V.Put(v175);
      v176.V.Field('parlist').V.Put(Scalar('ADDRESS'));
      v176.V.Field('offset').V.Put(Num(1));
      H.Call('fScan.GenObj',[v176]);
      v175.V.Put(p170([v175]));
      repeat
        ExCheckpoint;
        v12.V.Item(v10.V.N).V.Put(v16.V.Item(v10.V.N));
        Builtin('INC',[v10]);
      until ArcBinary('=',v16.V.Item(v10.V.N),v4).V.Truth;
      repeat
        ExCheckpoint;
        v12.V.Item(v10.V.N).V.Put(v4);
        Builtin('INC',[v10]);
      until ArcBinary('=',ArcBinary('MOD',v10,Num(4)),Num(0)).V.Truth;
    end;
    function p179(const A: array of ICell): ICell; { SvalToPool }
    var
      v180: ICell;
      v181: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v180:=Scalar('INTEGER');
      v181:=Scalar('INTEGER');
      v181.V.Put(ArcBinary('DIV',v10,Num(4)));
      v180.V.Put(Num(0));
      while ArcBinary('#',H.Lookup('fScan.Sval').V.Item(v180.V.N),v4).V.Truth do begin
        ExCheckpoint;
        v12.V.Item(v10.V.N).V.Put(H.Lookup('fScan.Sval').V.Item(v180.V.N));
        Builtin('INC',[v10]);
        Builtin('INC',[v180]);
      end;
      v12.V.Item(v10.V.N).V.Put(v4);
      Builtin('INC',[v10]);
      repeat
        ExCheckpoint;
        v12.V.Item(v10.V.N).V.Put(v4);
        Builtin('INC',[v10]);
      until ArcBinary('=',ArcBinary('MOD',v10,Num(4)),Num(0)).V.Truth;
      Exit(v181.V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Num(9999);
    v2:=Num(2047);
    v3:=Num(7);
    v4:=Character(0);
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=ArcVector(Num(0),v1,Scalar('CHAR'));
    v12:=ArcVector(Num(0),v2,Scalar('CHAR'));
    v13:=ArcVector(Num(0),Num(31),Scalar('INTEGER'));
    v14:=ArcVector(Num(0),Num(31),Scalar('INTEGER'));
    v15:=Scalar('INTEGER');
    v16:=ArcVector(Num(0),Num(15),Scalar('CHAR'));
    v17:=H.NewValue('fScan.Info');
    v24:=Num(203);
    v25:=Num(181);
    v33:=Num(24);
    v34:=Num(25);
    v35:=Num(26);
    v36:=Num(27);
    v37:=Num(28);
    v38:=Num(29);
    v39:=Num(30);
    v40:=Num(31);
    v41:=Num(255);
    v42:=Num(202);
    v54:=Num(192);
    v55:=Num(234);
    v56:=Num(177);
    v57:=Num(132);
    v62:=Num(0);
    v63:=Num(16);
    v64:=Num(17);
    v65:=Num(18);
    v66:=Num(19);
    v67:=Num(167);
    v68:=Num(143);
    v71:=Num(32);
    v72:=Num(32);
    v73:=Num(48);
    v74:=Num(48);
    v75:=Num(33);
    v76:=Num(64);
    v77:=Num(49);
    v78:=Num(80);
    v79:=Num(35);
    v80:=Num(96);
    v81:=Num(34);
    v82:=Num(50);
    v83:=Num(51);
    v84:=Num(112);
    v103:=Num(20);
    v104:=Num(21);
    v105:=Num(23);
    v115:=Num(22);
    v120:=Num(81);
    v121:=Num(80);
    v128:=Num(201);
    v129:=Num(179);
    v130:=Num(178);
    v136:=Num(208);
    v137:=Num(207);
    v138:=Num(204);
    v167:=Num(200);
    if Entry='c' then Exit(p18(Args));
    if Entry='b2' then Exit(p20(Args));
    if Entry='b4' then Exit(p22(Args));
    if Entry='c1' then Exit(p26(Args));
    if Entry='c2' then Exit(p29(Args));
    if Entry='JB' then Exit(p43(Args));
    if Entry='SetJLFC' then Exit(p47(Args));
    if Entry='SetJLF' then Exit(p48(Args));
    if Entry='Jump' then Exit(p49(Args));
    if Entry='Trap' then Exit(p58(Args));
    if Entry='epush' then Exit(p60(Args));
    if Entry='epop' then Exit(p61(Args));
    if Entry='li' then Exit(p69(Args));
    if Entry='slw' then Exit(p85(Args));
    if Entry='sgw' then Exit(p87(Args));
    if Entry='ssw' then Exit(p89(Args));
    if Entry='lgw' then Exit(p91(Args));
    if Entry='llw' then Exit(p93(Args));
    if Entry='lsw' then Exit(p95(Args));
    if Entry='sew' then Exit(p97(Args));
    if Entry='lew' then Exit(p100(Args));
    if Entry='lla' then Exit(p106(Args));
    if Entry='lga' then Exit(p108(Args));
    if Entry='lea' then Exit(p110(Args));
    if Entry='LoadVal' then Exit(p113(Args));
    if Entry='LoadAdr' then Exit(p116(Args));
    if Entry='LoadLocVal' then Exit(p118(Args));
    if Entry='StoreInVar' then Exit(p122(Args));
    if Entry='MarkC' then Exit(p124(Args));
    if Entry='BackC' then Exit(p125(Args));
    if Entry='MarkC1' then Exit(p126(Args));
    if Entry='BackC1' then Exit(p127(Args));
    if Entry='Getdepth' then Exit(p131(Args));
    if Entry='Setdepth' then Exit(p132(Args));
    if Entry='Store' then Exit(p134(Args));
    if Entry='Lodfv' then Exit(p135(Args));
    if Entry='CL' then Exit(p139(Args));
    if Entry='CallExt' then Exit(p141(Args));
    if Entry='InsertCode' then Exit(p143(Args));
    if Entry='Enter' then Exit(p149(Args));
    if Entry='PutCod' then Exit(p151(Args));
    if Entry='FinishProc0' then Exit(p154(Args));
    if Entry='StartProc1' then Exit(p155(Args));
    if Entry='StartFunc' then Exit(p156(Args));
    if Entry='error' then Exit(p157(Args));
    if Entry='WriteCodeFile' then Exit(p158(Args));
    if Entry='Alloc' then Exit(p168(Args));
    if Entry='PutExt' then Exit(p170(Args));
    if Entry='FinishCod' then Exit(p172(Args));
    if Entry='InitGen' then Exit(p173(Args));
    if Entry='SvalToPool' then Exit(p179(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Clock.SystemClock']);
  H.Require(['CodeFiles.Attrs']);
  H.Require(['CodeFiles.CloseCode']);
  H.Require(['CodeFiles.CreateCode']);
  H.Require(['CodeFiles.WriteCode']);
  H.Require(['CodeFiles.WriteConsts']);
  H.Require(['CodeFiles.WriteExt']);
  H.Require(['CodeFiles.WriteInfo']);
  H.Require(['CodeFiles.WriteProcTable']);
  H.Require(['Config.SysInfo']);
  H.Require(['StdIO.CR']);
  H.Require(['StdIO.ClearLine']);
  H.Require(['StdIO.Show']);
  H.Require(['StdIO.Write']);
  H.Require(['StdIO.print']);
  H.Require(['fDcl.global']);
  H.Require(['fDcl.self']);
  H.Require(['fGen.Alloc']);
  H.Require(['fGen.MinPS']);
  H.Require(['fGen.Subr']);
  H.Require(['fGen.codfile']);
  H.Require(['fGen.cp']);
  H.Require(['fGen.epop']);
  H.Require(['fGen.function']);
  H.Require(['fGen.li']);
  H.Require(['fGen.main']);
  H.Require(['fScan.Error']);
  H.Require(['fScan.Fault']);
  H.Require(['fScan.GenObj']);
  H.Require(['fScan.IdStr']);
  H.Require(['fScan.Idname']);
  H.Require(['fScan.Info']);
  H.Require(['fScan.SetMode']);
  H.Require(['fScan.StrId']);
  H.Require(['fScan.Sval']);
  H.Require(['fScan.Unpack']);
  Result:=Main([]);
end;
end.
