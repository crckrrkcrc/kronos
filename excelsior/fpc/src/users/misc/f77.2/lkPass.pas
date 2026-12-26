unit lkPass;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { lkPass }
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
    v175: ICell;
    v176: ICell;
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
    function p54(const A: array of ICell): ICell; { InitDft }
    var
      v55: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v55:=A[0].V.Clone;
      v48.V.Item(Num(0).V.N).V.Put(v55);
      v49.V.Put(Num(1));
    end;
    function p56(const A: array of ICell): ICell; { addDft }
    var
      v57: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v57:=A[0].V.Clone;
      v48.V.Item(v49.V.N).V.Put(v57);
      Builtin('INC',[v49]);
      if ArcBinary('>',v49,Builtin('HIGH',[v48])).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#32#108#111#99#68#102#116#33#33#33#32)]);
      end;
    end;
    function p58(const A: array of ICell): ICell; { noImport }
    var
      v59: ICell;
      v60: ICell;
      tmp61: Integer;
      tmp62: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v59:=A[0].V.Clone;
      v60:=Scalar('INTEGER');
      v60.V.Put(Num(0));
      tmp61 := ArcBinary('-',v49,Num(1)).V.N;
      tmp62 := Num(1).V.N;
      while InLoop(v60,tmp61,tmp62) do begin
        ExCheckpoint;
        if ArcBinary('=',v48.V.Item(v60.V.N),v59).V.Truth then begin
          Exit(v60.V.Clone);
        end;
        Advance(v60,tmp62);
      end;
      p56([v59]);
      Exit(ArcBinary('-',v49,Num(1)).V.Clone);
    end;
    function p63(const A: array of ICell): ICell; { Hash }
    var
      v64: ICell;
      v65: ICell;
      v66: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v64:=A[0];
      v65:=Scalar('INTEGER');
      v66:=Scalar('CHAR');
      v65.V.Put(Num(0));
      v44.V.Put(Num(0));
      repeat
        ExCheckpoint;
        v66.V.Put(v64.V.Item(v44.V.N));
        v65.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('/',CastTo(Scalar('BITSET'),v65),CastTo(Scalar('BITSET'),ArcBinary('<<',v66,v44)))));
        Builtin('INC',[v44]);
      until ArcBinary('=',v66,v37).V.Truth;
      Exit(ArcBinary('MOD',v65,v33).V.Clone);
    end;
    function p67(const A: array of ICell): ICell; { pr }
    var
      v68: ICell;
      v69: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v68:=A[0].V.Clone;
      v69:=A[1];
      H.Call('StdIO.print',[TextValue(#32#32#37#115#32#37#115#32#92#110),v68,v69]);
    end;
    function p70(const A: array of ICell): ICell; { Inittable }
    var
      v71: ICell;
      v72: ICell;
      tmp73: Integer;
      tmp74: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v71:=A[0];
      v72:=Scalar('INTEGER');
      v72.V.Put(Num(0));
      tmp73 := Builtin('HIGH',[v71]).V.N;
      tmp74 := Num(1).V.N;
      while InLoop(v72,tmp73,tmp74) do begin
        ExCheckpoint;
        v71.V.Item(v72.V.N).V.Put(Scalar('ADDRESS'));
        Advance(v72,tmp74);
      end;
    end;
    function p75(const A: array of ICell): ICell; { InitLink }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fcHeap.InitHeap',[]);
      p70([v42]);
      p70([v43]);
      H.Call('fcHeap.Give',[v29,Builtin('SIZE',[ArcRecord(['name','modno','next'],[ArcVector(Num(0),Num(35),Scalar('CHAR')),Scalar('INTEGER'),Scalar('ADDRESS')])])]);
      StoreValue(v29.V.Deref.V.Field('name'),TextValue(#70#111#114#73#79));
      StoreValue(v29.V.Deref.V.Field('modno'),Num(1));
      H.Call('fcHeap.Give',[v30,Builtin('SIZE',[ArcRecord(['name','modno','next'],[ArcVector(Num(0),Num(35),Scalar('CHAR')),Scalar('INTEGER'),Scalar('ADDRESS')])])]);
      StoreValue(v30.V.Deref.V.Field('name'),TextValue(#70#111#114#76#105#98));
      StoreValue(v30.V.Deref.V.Field('modno'),Num(2));
      StoreValue(v30.V.Deref.V.Field('next'),Scalar('ADDRESS'));
      StoreValue(v29.V.Deref.V.Field('next'),v30);
      v21.V.Put(Num(2));
      v24.V.Put(Num(0));
    end;
    function p76(const A: array of ICell): ICell; { GiveModName }
    var
      v77: ICell;
      v78: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v77:=A[0].V.Clone;
      v78:=Scalar('ADDRESS');
      v78.V.Put(v29);
      while ArcBinary('#',v78,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v78.V.Deref.V.Field('modno'),v77).V.Truth then begin
          v1.V.Put(v78.V.Deref.V.Field('name'));
          Exit;
        end;
        v78.V.Put(v78.V.Deref.V.Field('next'));
      end;
    end;
    function p79(const A: array of ICell): ICell; { error }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#239#219#201#194#203#193#32#208#210#201#32#218#193#208#201#211#201#32#203#207#196#207#198#193#202#204#193#58#32#37#115#32#92#110),v1]);
    end;
    function p80(const A: array of ICell): ICell; { WriteCodeFile }
    var
      v81: ICell;
      v82: ICell;
      v83: ICell;
      tmp84: ICell;
      tmp85: Integer;
      tmp86: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v81:=H.NewValue('CodeFiles.Attrs');
      v82:=Scalar('INTEGER');
      v83:=Scalar('INTEGER');
      tmp84:=v81;
      ArcField(H,[tmp84],'CPU','lkPass.CPU').V.Put(H.Lookup('Config.SysInfo').V.Field('CPU'));
      ArcField(H,[tmp84],'Language','lkPass.Language').V.Put(TextValue(#77#111#100#48));
      ArcField(H,[tmp84],'DefTime','lkPass.DefTime').V.Put(Num(0));
      ArcField(H,[tmp84],'ImpTime','lkPass.ImpTime').V.Put(H.Call('Clock.SystemClock',[]));
      ArcField(H,[tmp84],'ProcCo','lkPass.ProcCo').V.Put(H.Lookup('fcGen.procno'));
      ArcField(H,[tmp84],'ExtsCo','lkPass.ExtsCo').V.Put(v49);
      ArcField(H,[tmp84],'MinProcStack','lkPass.MinProcStack').V.Put(H.Lookup('fcGen.MinPS'));
      ArcField(H,[tmp84],'OptimalStack','lkPass.OptimalStack').V.Put(H.Lookup('fcGen.MinPS'));
      ArcField(H,[tmp84],'GlobalsSize','lkPass.GlobalsSize').V.Put(H.Lookup('fcGen.global'));
      ArcField(H,[tmp84],'ConstsSize','lkPass.ConstsSize').V.Put(ArcBinary('DIV',H.Lookup('fcGen.stpPos'),Num(4)));
      ArcField(H,[tmp84],'CodeSize','lkPass.CodeSize').V.Put(ArcBinary('DIV',H.Lookup('fcGen.cp'),Num(4)));
      p76([v48.V.Item(Num(0).V.N)]);
      H.Call('StdIO.print',[TextValue(#32#235#207#196#32#37#115#46#99#111#100#32#37#100#119#92#110),v1,v81.V.Field('CodeSize')]);
      H.Call('CodeFiles.CreateCode',[v1,Callback(@p79)]);
      H.Call('CodeFiles.WriteInfo',[v81]);
      H.Call('CodeFiles.WriteConsts',[v81,H.Lookup('fcGen.STP')]);
      H.Call('CodeFiles.WriteProcTable',[v81,H.Lookup('fcGen.proTab')]);
      H.Call('CodeFiles.WriteCode',[v81,H.Lookup('fcGen.COD')]);
      v82.V.Put(ArcBinary('-',v49,Num(1)));
      tmp85 := Num(1).V.N;
      tmp86 := ArcUnary('-',Num(1)).V.N;
      while InLoop(v82,tmp85,tmp86) do begin
        ExCheckpoint;
        p76([v48.V.Item(v82.V.N)]);
        H.Call('CodeFiles.WriteExt',[v82,v1]);
        Advance(v82,tmp86);
      end;
      H.Call('CodeFiles.CloseCode',[]);
    end;
    function p87(const A: array of ICell): ICell; { NextEl }
    var
      v88: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v88:=A[0];
      while ArcBinary('=',v47,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v45]);
        if ArcBinary('>',v45,Builtin('HIGH',[v88])).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        v47.V.Put(v88.V.Item(v45.V.N));
      end;
      v46.V.Put(v47);
      v47.V.Put(v46.V.Deref.V.Field('next'));
      Exit(Bool(True).V.Clone);
    end;
    function p89(const A: array of ICell): ICell; { fEtable }
    var
      v90: ICell;
      v91: ICell;
      v92: ICell;
      v93: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v90:=A[0];
      v91:=Scalar('INTEGER');
      v92:=Scalar('ADDRESS');
      v93:=Scalar('ADDRESS');
      v91.V.Put(p63([v1]));
      v92.V.Put(v90.V.Item(v91.V.N));
      v93.V.Put(ArcBinary('-',Builtin('ADR',[v90.V.Item(v91.V.N)]),Num(2)));
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',v92,Scalar('ADDRESS')).V.Truth then begin
          Exit(ArcUnary('-',ArcBinary('+',CastTo(Scalar('INTEGER'),v93),Num(2))).V.Clone);
        end
        else begin
          v41.V.Put(v92.V.Deref.V.Field('pname'));
          if ArcBinary('=',v1,v41.V.Deref).V.Truth then begin
            Exit(CastTo(Scalar('INTEGER'),v92).V.Clone);
          end
          else begin
            v93.V.Put(v92);
            v92.V.Put(v93.V.Deref.V.Field('next'));
          end;
        end;
      end;
    end;
    function p94(const A: array of ICell): ICell; { pPtable }
    var
      v95: ICell;
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v99: ICell;
      v100: ICell;
      v101: ICell;
      v102: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v95:=A[0];
      v96:=A[1];
      v97:=Scalar('ADDRESS');
      v98:=Scalar('ADDRESS');
      v99:=Scalar('ADDRESS');
      v100:=Scalar('ADDRESS');
      v101:=Scalar('ADDRESS');
      v102:=Scalar('INTEGER');
      if ArcBinary('<',v95,Num(0)).V.Truth then begin
        v97.V.Put(CastTo(Scalar('ADDRESS'),ArcUnary('-',v95)));
        v102.V.Put(ArcBinary('DIV',ArcBinary('+',v44,Num(3)),Num(4)));
        H.Call('fcHeap.Give',[v98,v102]);
        p50([v98,Builtin('ADR',[v1]),v102]);
        H.Call('fcHeap.Give',[v99,v34]);
        H.Call('fcHeap.Give',[v101,v36]);
        StoreValue(v101.V.Deref.V.Field('pname'),v98);
        StoreValue(v101.V.Deref.V.Field('pinfo'),v99);
        StoreValue(v101.V.Deref.V.Field('next'),Scalar('ADDRESS'));
        StoreValue(v97.V.Deref,v101);
        v100.V.Put(v101);
        v95.V.Put(CastTo(Scalar('INTEGER'),v100));
      end
      else begin
        v100.V.Put(CastTo(Scalar('ADDRESS'),v95));
      end;
      v97.V.Put(v100.V.Deref.V.Field('pinfo'));
      p50([v97,Builtin('ADR',[v96]),Num(8)]);
    end;
    function p103(const A: array of ICell): ICell; { gPtable }
    var
      v104: ICell;
      v105: ICell;
      v106: ICell;
      v107: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v104:=A[0].V.Clone;
      v105:=A[1];
      v106:=Scalar('ADDRESS');
      v107:=Scalar('ADDRESS');
      v107.V.Put(CastTo(Scalar('ADDRESS'),v104));
      v106.V.Put(v107.V.Deref.V.Field('pinfo'));
      p50([Builtin('ADR',[v105]),v106,Num(8)]);
    end;
    function p108(const A: array of ICell): ICell; { pCtable }
    var
      v109: ICell;
      v110: ICell;
      v111: ICell;
      v112: ICell;
      v113: ICell;
      v114: ICell;
      v115: ICell;
      v116: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v109:=A[0];
      v110:=A[1];
      v111:=Scalar('ADDRESS');
      v112:=Scalar('ADDRESS');
      v113:=Scalar('ADDRESS');
      v114:=Scalar('ADDRESS');
      v115:=Scalar('ADDRESS');
      v116:=Scalar('INTEGER');
      if ArcBinary('<',v109,Num(0)).V.Truth then begin
        v111.V.Put(CastTo(Scalar('ADDRESS'),ArcUnary('-',v109)));
        v116.V.Put(ArcBinary('DIV',ArcBinary('+',v44,Num(3)),Num(4)));
        H.Call('fcHeap.Give',[v112,v116]);
        p50([v112,Builtin('ADR',[v1]),v116]);
        H.Call('fcHeap.Give',[v113,v35]);
        H.Call('fcHeap.Give',[v115,v36]);
        StoreValue(v115.V.Deref.V.Field('pname'),v112);
        StoreValue(v115.V.Deref.V.Field('pinfo'),v113);
        StoreValue(v115.V.Deref.V.Field('next'),Scalar('ADDRESS'));
        StoreValue(v111.V.Deref,v115);
        v114.V.Put(v115);
        v109.V.Put(CastTo(Scalar('INTEGER'),v114));
      end
      else begin
        v114.V.Put(CastTo(Scalar('ADDRESS'),v109));
      end;
      v111.V.Put(v114.V.Deref.V.Field('pinfo'));
      p50([v111,Builtin('ADR',[v110]),Builtin('SIZE',[ArcRecord(['modno','comno','length'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')])])]);
    end;
    function p117(const A: array of ICell): ICell; { gCtable }
    var
      v118: ICell;
      v119: ICell;
      v120: ICell;
      v121: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v118:=A[0].V.Clone;
      v119:=A[1];
      v120:=Scalar('ADDRESS');
      v121:=Scalar('ADDRESS');
      v121.V.Put(CastTo(Scalar('ADDRESS'),v118));
      v120.V.Put(v121.V.Deref.V.Field('pinfo'));
      p50([Builtin('ADR',[v119]),v120,Builtin('SIZE',[ArcRecord(['modno','comno','length'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')])])]);
    end;
    function p122(const A: array of ICell): ICell; { gEname }
    var
      v123: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v123:=A[0].V.Clone;
      v41.V.Put(v123.V.Deref.V.Field('pname'));
      v1.V.Put(v41.V.Deref);
    end;
    function p124(const A: array of ICell): ICell; { addModule }
    var
      v125: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v125:=Scalar('ADDRESS');
      Builtin('INC',[v21]);
      v125.V.Put(v29);
      while ArcBinary('#',v125,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v125.V.Deref.V.Field('name'),v1).V.Truth then begin
          p67([TextValue(#32#228#215#193#32#207#196#201#206#193#203#207#215#217#200#32#205#207#196#213#204#209#32),v1]);
        end;
        v125.V.Put(v125.V.Deref.V.Field('next'));
      end;
      H.Call('fcHeap.Give',[v125,Builtin('SIZE',[ArcRecord(['name','modno','next'],[ArcVector(Num(0),Num(35),Scalar('CHAR')),Scalar('INTEGER'),Scalar('ADDRESS')])])]);
      StoreValue(v125.V.Deref.V.Field('name'),v1);
      StoreValue(v125.V.Deref.V.Field('modno'),v21);
      StoreValue(v125.V.Deref.V.Field('next'),Scalar('ADDRESS'));
      StoreValue(v30.V.Deref.V.Field('next'),v125);
      v30.V.Put(v125);
    end;
    function p126(const A: array of ICell): ICell; { prPe }
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p127(const A: array of ICell): ICell; { prCe }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fcGen.BpCode',[]);
      H.Call('fcGen.Alloc',[v18.V.Field('length')]);
      H.Call('fcGen.sgw',[v18.V.Field('comno')]);
      Builtin('INC',[H.Lookup('fcGen.MinPS'),v18.V.Field('length')]);
    end;
    function p128(const A: array of ICell): ICell; { prPtable }
    begin
      Result:=nil;
      CheckCount(A,0);
      v45.V.Put(ArcUnary('-',Num(1)));
      v47.V.Put(Scalar('ADDRESS'));
      while p87([v42]).V.Truth do begin
        ExCheckpoint;
        v19.V.Put(CastTo(Scalar('INTEGER'),v46));
        p103([v19,v17]);
        if ArcBinary('=',v17.V.Field('procmd'),Num(5)).V.Truth then begin
          p122([v46]);
          p67([TextValue(#32#238#197#212#32#208#210#207#195#197#196#213#210#217#58),v1]);
        end;
      end;
    end;
    function p129(const A: array of ICell): ICell; { CBlockMN }
    var
      v130: ICell;
      v131: ICell;
      v132: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v130:=A[0].V.Clone;
      v131:=Scalar('INTEGER');
      v132:=Scalar('CHAR');
      v1.V.Put(H.Lookup('lkPass.filelist').V.Deref.V.Field('fname'));
      v131.V.Put(Num(0));
      v132.V.Put(v1.V.Item(v131.V.N));
      while Bool(ArcBinary('#',v132,Character(0)).V.Truth and ArcBinary('#',v132,TextValue(#46)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v131]);
        v132.V.Put(v1.V.Item(v131.V.N));
      end;
      v1.V.Item(v131.V.N).V.Put(TextValue(#67));
      Builtin('INC',[v131]);
      v1.V.Item(v131.V.N).V.Put(TextValue(#98));
      Builtin('INC',[v131]);
      v1.V.Item(v131.V.N).V.Put(TextValue(#76));
      Builtin('INC',[v131]);
      v1.V.Item(v131.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v130,Num(48))));
      Builtin('INC',[v131]);
      v1.V.Item(v131.V.N).V.Put(Character(0));
    end;
    function p133(const A: array of ICell): ICell; { prCtable }
    var
      v134: ICell;
      v135: ICell;
      v136: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v134:=Scalar('INTEGER');
      v135:=Scalar('INTEGER');
      v136:=Scalar('BOOLEAN');
      v45.V.Put(ArcUnary('-',Num(1)));
      v47.V.Put(Scalar('ADDRESS'));
      v135.V.Put(Num(256));
      v136.V.Put(Bool(False));
      v134.V.Put(Num(0));
      while p87([v43]).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v135,Num(256)).V.Truth then begin
          Builtin('INC',[v134]);
          if v136.V.Truth then begin
            H.Call('fcGen.FinishGen',[]);
            H.Lookup('fcGen.global').V.Put(v135);
            H.Lookup('fcGen.procno').V.Put(Num(1));
            p80([]);
          end;
          p129([v134]);
          p124([]);
          v135.V.Put(Num(2));
          H.Call('fcGen.InitGen',[v1]);
          p54([v21]);
          v136.V.Put(Bool(True));
          H.Call('fcGen.BpCode',[]);
        end;
        v20.V.Put(CastTo(Scalar('INTEGER'),v46));
        p117([v20,v18]);
        v18.V.Field('modno').V.Put(v21);
        v18.V.Field('comno').V.Put(v135);
        p108([v20,v18]);
        p122([v46]);
        p127([]);
        Builtin('INC',[v135]);
      end;
      if v136.V.Truth then begin
        H.Call('fcGen.FinishGen',[]);
        H.Lookup('fcGen.global').V.Put(v135);
        H.Lookup('fcGen.procno').V.Put(Num(1));
        p80([]);
      end;
    end;
    function p137(const A: array of ICell): ICell; { prH }
    var
      v138: ICell;
      v139: ICell;
      v140: ICell;
      tmp141: Integer;
      tmp142: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v138:=A[0];
      v139:=Scalar('INTEGER');
      v140:=Scalar('INTEGER');
      v140.V.Put(Num(0));
      tmp141 := Builtin('HIGH',[v138]).V.N;
      tmp142 := Num(1).V.N;
      while InLoop(v140,tmp141,tmp142) do begin
        ExCheckpoint;
        v46.V.Put(v138.V.Item(v140.V.N));
        v139.V.Put(Num(0));
        while ArcBinary('#',v46,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v139]);
          p122([v46]);
          p67([TextValue(#69#110#116#114#121#58#32),v1]);
          v46.V.Put(v46.V.Deref.V.Field('next'));
        end;
        if ArcBinary('>',v139,Num(0)).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#32#91#37#45#52#100#93#32#108#101#110#61#37#45#51#100#32#92#110),v140,v139]);
        end;
        Advance(v140,tmp142);
      end;
    end;
    function p143(const A: array of ICell): ICell; { tFile }
    var
      v144: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v144:=Scalar('ADDRESS');
      if v27.V.Truth then begin
        p124([]);
      end
      else begin
        v144.V.Put(v29);
        while ArcBinary('#',v144,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',v144.V.Deref.V.Field('name'),v1).V.Truth then begin
            v21.V.Put(v144.V.Deref.V.Field('modno'));
            v30.V.Put(v144);
            H.Call('fcGen.InitGen',[v1]);
            p54([v21]);
            p56([Num(1)]);
            p56([Num(2)]);
            Exit;
          end;
          v144.V.Put(v144.V.Deref.V.Field('next'));
        end;
      end;
    end;
    function p145(const A: array of ICell): ICell; { tProg }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v27.V.Truth then begin
        v19.V.Put(p89([v42]));
        if ArcBinary('<',v19,Num(0)).V.Truth then begin
          v17.V.Field('modno').V.Put(v21);
          v17.V.Field('procno').V.Put(v3);
          v17.V.Field('procmd').V.Put(Num(0));
          v17.V.Field('nopars').V.Put(Num(0));
          v17.V.Field('proctp').V.Put(Num(0));
          v17.V.Field('locals').V.Put(Num(0));
          v17.V.Field('maplen').V.Put(Num(0));
          v17.V.Field('templen').V.Put(Num(0));
          p94([v19,v17]);
          v22.V.Put(v3);
          v23.V.Put(v19);
          if ArcBinary('#',v24,Num(0)).V.Truth then begin
            p67([TextValue(#32#240#210#207#199#210#193#205#205#193#32#206#197#32#197#196#201#206#211#212#215#197#206#206#193#209#58#32),v1]);
            v28.V.Put(Bool(True));
          end
          else begin
            v24.V.Put(v21);
            v25.V.Put(v3);
          end;
        end
        else begin
          p67([TextValue(#32#240#210#207#199#210#193#205#205#193#32#206#197#32#197#196#201#206#211#212#215#197#206#206#193#209#58#32),v1]);
          v28.V.Put(Bool(True));
        end;
      end
      else begin
        v19.V.Put(p89([v42]));
        p103([v19,v17]);
        if Bool(ArcBinary('#',v17.V.Field('modno'),v21).V.Truth or ArcBinary('#',v17.V.Field('procno'),v3).V.Truth).V.Truth then begin
          v28.V.Put(Bool(True));
          Exit;
        end;
        v22.V.Put(v3);
        v23.V.Put(v19);
        H.Call('fcGen.StartProc',[Num(0),v3,v17.V.Field('maplen'),v17.V.Field('locals'),v17.V.Field('templen')]);
        H.Call('lkOpt.InitLabs',[]);
      end;
    end;
    function p146(const A: array of ICell): ICell; { tBData }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v27.V.Truth then begin
        v19.V.Put(p89([v42]));
        if ArcBinary('<',v19,Num(0)).V.Truth then begin
          v17.V.Field('modno').V.Put(v21);
          v17.V.Field('procno').V.Put(v3);
          v17.V.Field('procmd').V.Put(Num(1));
          v17.V.Field('nopars').V.Put(Num(0));
          v17.V.Field('proctp').V.Put(Num(0));
          v17.V.Field('locals').V.Put(Num(0));
          v17.V.Field('maplen').V.Put(Num(0));
          v17.V.Field('templen').V.Put(Num(0));
          p94([v19,v17]);
          v22.V.Put(v3);
          v23.V.Put(v19);
        end
        else begin
          p67([TextValue(#32#240#210#207#199#210#193#205#205#193#32#206#197#32#197#196#201#206#211#212#215#197#206#206#193#209#58#32),v1]);
          v28.V.Put(Bool(True));
        end;
      end
      else begin
        v19.V.Put(p89([v42]));
        p103([v19,v17]);
        if Bool(ArcBinary('#',v17.V.Field('modno'),v21).V.Truth or ArcBinary('#',v17.V.Field('procno'),v3).V.Truth).V.Truth then begin
          v28.V.Put(Bool(True));
          Exit;
        end;
        v22.V.Put(v3);
        v23.V.Put(v19);
        v32.V.Item(v31.V.N).V.Put(CastTo(Scalar('CHAR'),v3));
        Builtin('INC',[v31]);
        H.Call('fcGen.StartProc',[ArcUnary('-',Num(7)),v3,v17.V.Field('maplen'),v17.V.Field('locals'),v17.V.Field('templen')]);
        H.Call('lkOpt.InitLabs',[]);
      end;
    end;
    function p147(const A: array of ICell): ICell; { tFunc }
    var
      v148: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v148:=ArcRecord(['modno','procno','procmd','nopars','proctp','locals','maplen','templen'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
      if v27.V.Truth then begin
        v19.V.Put(p89([v42]));
        v17.V.Field('modno').V.Put(v21);
        v17.V.Field('procno').V.Put(v3);
        v17.V.Field('procmd').V.Put(Num(4));
        v17.V.Field('nopars').V.Put(v4);
        v17.V.Field('proctp').V.Put(v6);
        v17.V.Field('locals').V.Put(Num(0));
        v17.V.Field('maplen').V.Put(Num(0));
        v17.V.Field('templen').V.Put(Num(0));
        if ArcBinary('<',v19,Num(0)).V.Truth then begin
          p94([v19,v17]);
          v22.V.Put(v3);
          v23.V.Put(v19);
        end
        else begin
          p103([v19,v148]);
          if ArcBinary('=',v148.V.Field('procmd'),Num(5)).V.Truth then begin
            p94([v19,v17]);
            v22.V.Put(v3);
            v23.V.Put(v19);
          end
          else begin
            v28.V.Put(Bool(True));
          end;
        end;
      end
      else begin
        v19.V.Put(p89([v42]));
        p103([v19,v17]);
        if Bool(ArcBinary('#',v17.V.Field('modno'),v21).V.Truth or ArcBinary('#',v17.V.Field('procno'),v3).V.Truth).V.Truth then begin
          v28.V.Put(Bool(True));
          Exit;
        end;
        v22.V.Put(v3);
        v23.V.Put(v19);
        H.Call('fcGen.StartProc',[v4,v3,v17.V.Field('maplen'),v17.V.Field('locals'),v17.V.Field('templen')]);
        H.Call('lkOpt.InitLabs',[]);
      end;
    end;
    function p149(const A: array of ICell): ICell; { tSubr }
    var
      v150: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v150:=ArcRecord(['modno','procno','procmd','nopars','proctp','locals','maplen','templen'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
      if v27.V.Truth then begin
        v19.V.Put(p89([v42]));
        v17.V.Field('modno').V.Put(v21);
        v17.V.Field('procno').V.Put(v3);
        v17.V.Field('procmd').V.Put(Num(2));
        v17.V.Field('nopars').V.Put(v4);
        v17.V.Field('proctp').V.Put(Num(0));
        v17.V.Field('locals').V.Put(Num(0));
        v17.V.Field('maplen').V.Put(Num(0));
        v17.V.Field('templen').V.Put(Num(0));
        if ArcBinary('<',v19,Num(0)).V.Truth then begin
          p94([v19,v17]);
          v22.V.Put(v3);
          v23.V.Put(v19);
        end
        else begin
          p103([v19,v150]);
          if ArcBinary('=',v150.V.Field('procmd'),Num(5)).V.Truth then begin
            p94([v19,v17]);
            v22.V.Put(v3);
            v23.V.Put(v19);
          end
          else begin
            v28.V.Put(Bool(True));
          end;
        end;
      end
      else begin
        v19.V.Put(p89([v42]));
        p103([v19,v17]);
        if Bool(ArcBinary('#',v17.V.Field('modno'),v21).V.Truth or ArcBinary('#',v17.V.Field('procno'),v3).V.Truth).V.Truth then begin
          v28.V.Put(Bool(True));
          Exit;
        end;
        v22.V.Put(v3);
        v23.V.Put(v19);
        H.Call('fcGen.StartProc',[v4,v3,v17.V.Field('maplen'),v17.V.Field('locals'),v17.V.Field('templen')]);
        H.Call('lkOpt.InitLabs',[]);
      end;
    end;
    function p151(const A: array of ICell): ICell; { tSubra }
    var
      v152: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v152:=ArcRecord(['modno','procno','procmd','nopars','proctp','locals','maplen','templen'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
      if v27.V.Truth then begin
        v19.V.Put(p89([v42]));
        v17.V.Field('modno').V.Put(v21);
        v17.V.Field('procno').V.Put(v3);
        v17.V.Field('procmd').V.Put(Num(3));
        v17.V.Field('nopars').V.Put(v4);
        v17.V.Field('proctp').V.Put(v5);
        v17.V.Field('locals').V.Put(Num(0));
        v17.V.Field('maplen').V.Put(Num(0));
        v17.V.Field('templen').V.Put(Num(0));
        if ArcBinary('<',v19,Num(0)).V.Truth then begin
          p94([v19,v17]);
          v22.V.Put(v3);
          v23.V.Put(v19);
        end
        else begin
          p103([v19,v152]);
          if ArcBinary('=',v152.V.Field('procmd'),Num(5)).V.Truth then begin
            p94([v19,v17]);
            v22.V.Put(v3);
            v23.V.Put(v19);
          end
          else begin
            v28.V.Put(Bool(True));
          end;
        end;
      end
      else begin
        v19.V.Put(p89([v42]));
        p103([v19,v17]);
        if Bool(ArcBinary('#',v17.V.Field('modno'),v21).V.Truth or ArcBinary('#',v17.V.Field('procno'),v3).V.Truth).V.Truth then begin
          v28.V.Put(Bool(True));
          Exit;
        end;
        v22.V.Put(v3);
        v23.V.Put(v19);
        H.Call('fcGen.StartProc',[v4,v3,v17.V.Field('maplen'),v17.V.Field('locals'),v17.V.Field('templen')]);
        H.Call('lkOpt.InitLabs',[]);
      end;
    end;
    function p153(const A: array of ICell): ICell; { tCommon }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v28.V.Truth then begin
        Exit;
      end;
      if v27.V.Truth then begin
        v20.V.Put(p89([v43]));
        if ArcBinary('<',v20,Num(0)).V.Truth then begin
          v18.V.Field('length').V.Put(v8);
          v18.V.Field('modno').V.Put(Num(0));
          v18.V.Field('comno').V.Put(Num(0));
          p108([v20,v18]);
        end
        else begin
          p117([v20,v18]);
          if ArcBinary('<',v18.V.Field('length'),v8).V.Truth then begin
            v18.V.Field('length').V.Put(v8);
            p108([v20,v18]);
          end;
        end;
      end
      else begin
        v20.V.Put(p89([v43]));
        p117([v20,v18]);
        H.Call('fcGen.genCbase',[v22,p58([v18.V.Field('modno')]),v18.V.Field('comno'),v7]);
      end;
    end;
    function p154(const A: array of ICell): ICell; { tExternal }
    var
      v155: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v155:=Scalar('INTEGER');
      if v28.V.Truth then begin
        Exit;
      end;
      if v27.V.Truth then begin
        v19.V.Put(p89([v42]));
        if ArcBinary('<',v19,Num(0)).V.Truth then begin
          v17.V.Field('modno').V.Put(Num(0));
          v17.V.Field('procno').V.Put(Num(0));
          v17.V.Field('procmd').V.Put(Num(5));
          v17.V.Field('nopars').V.Put(Num(0));
          v17.V.Field('proctp').V.Put(Num(0));
          p94([v19,v17]);
        end;
      end
      else begin
        v19.V.Put(p89([v42]));
        p103([v19,v17]);
        v155.V.Put(p58([v17.V.Field('modno')]));
      end;
    end;
    function p156(const A: array of ICell): ICell; { tLpc }
    var
      v157: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v157:=Scalar('INTEGER');
      if v28.V.Truth then begin
        Exit;
      end;
      if v27.V.Truth then begin
      end
      else begin
        v19.V.Put(p89([v42]));
        p103([v19,v17]);
        v157.V.Put(p58([v17.V.Field('modno')]));
        H.Call('fcGen.ProcCode',[]);
        H.Call('fcGen.c',[v40]);
        H.Call('fcGen.b',[v157]);
        H.Call('fcGen.b',[v17.V.Field('procno')]);
      end;
    end;
    function p158(const A: array of ICell): ICell; { tArray }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v28.V.Truth then begin
        Exit;
      end;
      if v27.V.Truth then begin
        Exit;
      end
      else begin
        H.Call('fcGen.genAbase',[v22,v12,v7,v13]);
      end;
    end;
    function p159(const A: array of ICell): ICell; { tPCode }
    var
      v160: ICell;
      v161: ICell;
      v162: ICell;
      tmp163: Integer;
      tmp164: Integer;
      tmp165: Integer;
      tmp166: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v160:=Scalar('INTEGER');
      v161:=Scalar('INTEGER');
      v162:=Scalar('INTEGER');
      if Bool(v27.V.Truth or v28.V.Truth).V.Truth then begin
        v161.V.Put(H.Call('objFile.gxTag',[]));
        v160.V.Put(Num(1));
        tmp163 := v161.V.N;
        tmp164 := Num(1).V.N;
        while InLoop(v160,tmp163,tmp164) do begin
          ExCheckpoint;
          v162.V.Put(H.Call('objFile.gTag',[]));
          Advance(v160,tmp164);
        end;
      end
      else begin
        H.Call('fcGen.ProcCode',[]);
        v161.V.Put(H.Call('objFile.gxTag',[]));
        v160.V.Put(Num(1));
        tmp165 := v161.V.N;
        tmp166 := Num(1).V.N;
        while InLoop(v160,tmp165,tmp166) do begin
          ExCheckpoint;
          H.Call('fcGen.b',[H.Call('objFile.gTag',[])]);
          Advance(v160,tmp166);
        end;
      end;
    end;
    function p167(const A: array of ICell): ICell; { tDCode }
    var
      v168: ICell;
      v169: ICell;
      v170: ICell;
      tmp171: Integer;
      tmp172: Integer;
      tmp173: Integer;
      tmp174: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v168:=Scalar('INTEGER');
      v169:=Scalar('INTEGER');
      v170:=Scalar('INTEGER');
      if Bool(v27.V.Truth or v28.V.Truth).V.Truth then begin
        v169.V.Put(H.Call('objFile.gxTag',[]));
        v168.V.Put(Num(1));
        tmp171 := v169.V.N;
        tmp172 := Num(1).V.N;
        while InLoop(v168,tmp171,tmp172) do begin
          ExCheckpoint;
          v170.V.Put(H.Call('objFile.gTag',[]));
          Advance(v168,tmp172);
        end;
      end
      else begin
        H.Call('fcGen.BpCode',[]);
        v169.V.Put(H.Call('objFile.gxTag',[]));
        v168.V.Put(Num(1));
        tmp173 := v169.V.N;
        tmp174 := Num(1).V.N;
        while InLoop(v168,tmp173,tmp174) do begin
          ExCheckpoint;
          H.Call('fcGen.b',[H.Call('objFile.gTag',[])]);
          Advance(v168,tmp174);
        end;
      end;
    end;
    function p177(const A: array of ICell): ICell; { tCall }
    var
      v178: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v178:=Scalar('INTEGER');
      if v28.V.Truth then begin
        Exit;
      end;
      if v27.V.Truth then begin
        v19.V.Put(p89([v42]));
        if ArcBinary('<',v19,Num(0)).V.Truth then begin
          v17.V.Field('modno').V.Put(Num(0));
          v17.V.Field('procno').V.Put(Num(0));
          v17.V.Field('procmd').V.Put(Num(5));
          v17.V.Field('nopars').V.Put(v4);
          v17.V.Field('proctp').V.Put(v5);
          p94([v19,v17]);
        end;
      end
      else begin
        v19.V.Put(p89([v42]));
        p103([v19,v17]);
        if ArcBinary('#',v17.V.Field('procmd'),Num(5)).V.Truth then begin
          v178.V.Put(p58([v17.V.Field('modno')]));
          H.Call('fcGen.CallExt',[v178,v17.V.Field('procno')]);
        end
        else begin
          H.Call('fcGen.CallExt',[v175,v176]);
        end;
      end;
    end;
    function p179(const A: array of ICell): ICell; { tSjump }
    var
      v180: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v180:=A[0].V.Clone;
      if Bool(v27.V.Truth or v28.V.Truth).V.Truth then begin
        Exit;
      end
      else begin
        H.Call('fcGen.genSjump',[v180]);
      end;
    end;
    function p181(const A: array of ICell): ICell; { tEndlab }
    begin
      Result:=nil;
      CheckCount(A,0);
      if Bool(v27.V.Truth or v28.V.Truth).V.Truth then begin
        Exit;
      end
      else begin
        H.Call('fcGen.genSJlab',[]);
      end;
    end;
    function p182(const A: array of ICell): ICell; { tLabel }
    begin
      Result:=nil;
      CheckCount(A,0);
      if Bool(v27.V.Truth or v28.V.Truth).V.Truth then begin
        Exit;
      end
      else begin
        H.Call('lkOpt.setLabel',[v9]);
      end;
    end;
    function p183(const A: array of ICell): ICell; { tJump }
    begin
      Result:=nil;
      CheckCount(A,0);
      if Bool(v27.V.Truth or v28.V.Truth).V.Truth then begin
        Exit;
      end
      else begin
        H.Call('lkOpt.setJump',[v9,v10,v11]);
      end;
    end;
    function p184(const A: array of ICell): ICell; { tLdform }
    begin
      Result:=nil;
      CheckCount(A,0);
      if Bool(v27.V.Truth or v28.V.Truth).V.Truth then begin
        Exit;
      end
      else begin
        H.Call('lkOpt.setldFormat',[v9]);
      end;
    end;
    function p185(const A: array of ICell): ICell; { tFormat }
    begin
      Result:=nil;
      CheckCount(A,0);
      if Bool(v27.V.Truth or v28.V.Truth).V.Truth then begin
        Exit;
      end
      else begin
        H.Call('lkOpt.setFormat',[v9,v13]);
      end;
    end;
    function p186(const A: array of ICell): ICell; { tEndp }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v28.V.Truth then begin
        v28.V.Put(Bool(False));
        Exit;
      end;
      if v27.V.Truth then begin
        v19.V.Put(v23);
        if ArcBinary('<',v19,Num(0)).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#32#108#105#110#107#101#114#32#101#114#114#111#114#32#33#33#33#32)]);
        end
        else begin
          p103([v19,v17]);
          v17.V.Field('locals').V.Put(v15);
          v17.V.Field('maplen').V.Put(v14);
          v17.V.Field('templen').V.Put(v16);
          p94([v19,v17]);
        end;
      end
      else begin
        H.Call('lkOpt.ldFormat',[]);
        H.Call('lkOpt.optJump',[]);
        H.Call('lkOpt.procJump',[]);
        H.Call('fcGen.FinishProc',[]);
      end;
    end;
    function p187(const A: array of ICell): ICell; { tSpool }
    var
      v188: ICell;
      v189: ICell;
      v190: ICell;
      tmp191: Integer;
      tmp192: Integer;
      tmp193: Integer;
      tmp194: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v188:=Scalar('INTEGER');
      v189:=Scalar('INTEGER');
      v190:=Scalar('INTEGER');
      if v27.V.Truth then begin
        v189.V.Put(H.Call('objFile.gxTag',[]));
        v188.V.Put(Num(0));
        tmp191 := ArcBinary('-',ArcBinary('*',v189,Num(4)),Num(1)).V.N;
        tmp192 := Num(1).V.N;
        while InLoop(v188,tmp191,tmp192) do begin
          ExCheckpoint;
          v190.V.Put(H.Call('objFile.gTag',[]));
          Advance(v188,tmp192);
        end;
      end
      else begin
        v189.V.Put(H.Call('objFile.gxTag',[]));
        v188.V.Put(Num(0));
        tmp193 := ArcBinary('-',ArcBinary('*',v189,Num(4)),Num(1)).V.N;
        tmp194 := Num(1).V.N;
        while InLoop(v188,tmp193,tmp194) do begin
          ExCheckpoint;
          H.Lookup('fcGen.STP').V.Item(v188.V.N).V.Put(CastTo(Scalar('CHAR'),H.Call('objFile.gTag',[])));
          Advance(v188,tmp194);
        end;
        H.Lookup('fcGen.stpPos').V.Put(ArcBinary('*',v189,Num(4)));
      end;
    end;
    function p195(const A: array of ICell): ICell; { tEndfile }
    var
      v196: ICell;
      tmp197: Integer;
      tmp198: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v196:=Scalar('INTEGER');
      if v27.V.Truth then begin
        Exit;
      end
      else begin
        H.Call('fcGen.BpCode',[]);
        v196.V.Put(Num(1));
        tmp197 := v31.V.N;
        tmp198 := Num(1).V.N;
        while InLoop(v196,tmp197,tmp198) do begin
          ExCheckpoint;
          H.Call('fcGen.CallExt',[Num(0),CastTo(Scalar('INTEGER'),v32.V.Item(ArcBinary('-',v196,Num(1)).V.N))]);
          Advance(v196,tmp198);
        end;
        if v26.V.Truth then begin
          if ArcBinary('#',v24,Num(0)).V.Truth then begin
            H.Call('fcGen.CallExt',[p58([v24]),v25]);
          end
          else begin
            H.Call('StdIO.print',[TextValue(#32#239#212#211#213#212#211#212#215#213#197#212#32#231#204#193#215#206#193#209#32#208#210#207#199#210#193#205#205#193#32#32#92#110)]);
          end;
        end;
        H.Call('fcGen.FinishGen',[]);
        H.Lookup('fcGen.procno').V.Put(ArcBinary('+',v3,Num(1)));
        H.Lookup('fcGen.global').V.Put(ArcBinary('+',v3,Num(1)));
        p80([]);
      end;
    end;
    function p199(const A: array of ICell): ICell; { scan }
    var
      v200: ICell;
      tmp201: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v200:=Scalar('INTEGER');
      while True do begin
        ExCheckpoint;
        v200.V.Put(H.Call('objFile.gTag',[]));
        tmp201 := v200.V.Clone;
        if Matches(tmp201,H.Lookup('objFile.FILE'),nil) then begin
          H.Call('objFile.gName',[v1]);
          p143([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.PROG'),nil) then begin
          H.Call('objFile.gProg',[v1,v3]);
          p145([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.BDATA'),nil) then begin
          H.Call('objFile.gBData',[v1,v3]);
          p146([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.FUNC'),nil) then begin
          H.Call('objFile.gFunc',[v1,v3,v4,v6]);
          p147([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.SUBR'),nil) then begin
          H.Call('objFile.gSubr',[v1,v3,v4]);
          p149([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.SUBRA'),nil) then begin
          H.Call('objFile.gSubra',[v1,v3,v4,v5]);
          p151([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.ENTRY'),nil) then begin
          H.Call('objFile.gSubra',[v1,v3,v4,v5]);
        end else
        if Matches(tmp201,H.Lookup('objFile.COMMON'),nil) then begin
          H.Call('objFile.gCommon',[v1,v7,v8]);
          p153([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.EXTERNAL'),nil) then begin
          H.Call('objFile.gName',[v1]);
          p154([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.LPC'),nil) then begin
          H.Call('objFile.gName',[v1]);
          p156([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.aRRAY'),nil) then begin
          H.Call('objFile.gArray',[v12,v7,v13]);
          p158([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.PCODE'),nil) then begin
          p159([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.DCODE'),nil) then begin
          p167([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.CALL'),nil) then begin
          H.Call('objFile.gCall',[v1,v4,v5]);
          p177([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.ORJUMP'),nil) then begin
          p179([v38]);
        end else
        if Matches(tmp201,H.Lookup('objFile.ANDJUMP'),nil) then begin
          p179([v39]);
        end else
        if Matches(tmp201,H.Lookup('objFile.eNDLAB'),nil) then begin
          p181([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.LABEL'),nil) then begin
          H.Call('objFile.gLabel',[v9]);
          p182([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.JUMP'),nil) then begin
          H.Call('objFile.gLabel',[v9]);
          v10.V.Put(CastTo(Scalar('BOOLEAN'),H.Call('objFile.gTag',[])));
          v11.V.Put(Bool(False));
          p183([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.JUMPC'),nil) then begin
          H.Call('objFile.gLabel',[v9]);
          v10.V.Put(CastTo(Scalar('BOOLEAN'),H.Call('objFile.gTag',[])));
          v11.V.Put(Bool(True));
          p183([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.LDFORM'),nil) then begin
          H.Call('objFile.gLabel',[v9]);
          p184([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.FORMAT'),nil) then begin
          H.Call('objFile.gFormat',[v9,v13]);
          p185([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.ENDP'),nil) then begin
          H.Call('objFile.gEndproc',[v1,v14,v15,v16]);
          p186([]);
        end else
        if Matches(tmp201,H.Lookup('objFile.SPOOL'),nil) then begin
          p187([]);
        end else
        begin
          if ArcBinary('#',v200,H.Lookup('objFile.EOF')).V.Truth then begin
            H.Call('StdIO.print',[TextValue(#238#197#203#207#210#210#197#203#212#206#217#202#32#212#197#199#58#32#37#35#104),v200]);
          end
          else begin
            p195([]);
          end;
          Exit;
        end;
      end;
    end;
    function p202(const A: array of ICell): ICell; { Pass1 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v27.V.Put(Bool(True));
      H.Lookup('lkPass.curfile').V.Put(H.Lookup('lkPass.filelist'));
      while ArcBinary('#',H.Lookup('lkPass.curfile'),Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        H.Call('objFile.OpenObj',[H.Lookup('lkPass.curfile').V.Deref.V.Field('fname')]);
        v28.V.Put(Bool(False));
        p199([]);
        H.Call('objFile.CloseObj',[]);
        H.Lookup('lkPass.curfile').V.Put(H.Lookup('lkPass.curfile').V.Deref.V.Field('fnext'));
      end;
    end;
    function p203(const A: array of ICell): ICell; { AfterPass1 }
    begin
      Result:=nil;
      CheckCount(A,0);
      p128([]);
      p133([]);
    end;
    function p204(const A: array of ICell): ICell; { BeforePass2 }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fcHeap.MarkHeap',[]);
    end;
    function p205(const A: array of ICell): ICell; { Pass2 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v27.V.Put(Bool(False));
      H.Lookup('lkPass.curfile').V.Put(H.Lookup('lkPass.filelist'));
      v26.V.Put(Bool(True));
      while ArcBinary('#',H.Lookup('lkPass.curfile'),Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        H.Call('objFile.OpenObj',[H.Lookup('lkPass.curfile').V.Deref.V.Field('fname')]);
        v28.V.Put(Bool(False));
        v31.V.Put(Num(0));
        p199([]);
        H.Call('objFile.CloseObj',[]);
        v26.V.Put(Bool(False));
        H.Lookup('lkPass.curfile').V.Put(H.Lookup('lkPass.curfile').V.Deref.V.Field('fnext'));
      end;
    end;
    function p206(const A: array of ICell): ICell; { AfterPass2 }
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(35),Scalar('CHAR'));
    v2:=ArcVector(Num(0),Num(35),Scalar('CHAR'));
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('BOOLEAN');
    v11:=Scalar('BOOLEAN');
    v12:=Scalar('INTEGER');
    v13:=Scalar('INTEGER');
    v14:=Scalar('INTEGER');
    v15:=Scalar('INTEGER');
    v16:=Scalar('INTEGER');
    v17:=ArcRecord(['modno','procno','procmd','nopars','proctp','locals','maplen','templen'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
    v18:=ArcRecord(['modno','comno','length'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
    v19:=Scalar('INTEGER');
    v20:=Scalar('INTEGER');
    v21:=Scalar('INTEGER');
    v22:=Scalar('INTEGER');
    v23:=Scalar('INTEGER');
    v24:=Scalar('INTEGER');
    v25:=Scalar('INTEGER');
    v26:=Scalar('BOOLEAN');
    v27:=Scalar('BOOLEAN');
    v28:=Scalar('BOOLEAN');
    v29:=Scalar('ADDRESS');
    v30:=Scalar('ADDRESS');
    v31:=Scalar('INTEGER');
    v32:=ArcVector(Num(0),Num(35),Scalar('CHAR'));
    v33:=Num(256);
    v34:=Num(8);
    v35:=Num(3);
    v36:=Num(3);
    v37:=Character(0);
    v38:=Num(190);
    v39:=Num(191);
    v40:=Num(235);
    v41:=Scalar('ADDRESS');
    v42:=ArcVector(Num(0),v33,Scalar('ADDRESS'));
    v43:=ArcVector(Num(0),v33,Scalar('ADDRESS'));
    v44:=Scalar('INTEGER');
    v45:=Scalar('INTEGER');
    v46:=Scalar('ADDRESS');
    v47:=Scalar('ADDRESS');
    v48:=ArcVector(Num(0),Num(31),Scalar('INTEGER'));
    v49:=Scalar('INTEGER');
    v175:=Num(2);
    v176:=Num(47);
    if Entry='MOVE' then Exit(p50(Args));
    if Entry='InitDft' then Exit(p54(Args));
    if Entry='addDft' then Exit(p56(Args));
    if Entry='noImport' then Exit(p58(Args));
    if Entry='Hash' then Exit(p63(Args));
    if Entry='pr' then Exit(p67(Args));
    if Entry='Inittable' then Exit(p70(Args));
    if Entry='InitLink' then Exit(p75(Args));
    if Entry='GiveModName' then Exit(p76(Args));
    if Entry='error' then Exit(p79(Args));
    if Entry='WriteCodeFile' then Exit(p80(Args));
    if Entry='NextEl' then Exit(p87(Args));
    if Entry='fEtable' then Exit(p89(Args));
    if Entry='pPtable' then Exit(p94(Args));
    if Entry='gPtable' then Exit(p103(Args));
    if Entry='pCtable' then Exit(p108(Args));
    if Entry='gCtable' then Exit(p117(Args));
    if Entry='gEname' then Exit(p122(Args));
    if Entry='addModule' then Exit(p124(Args));
    if Entry='prPe' then Exit(p126(Args));
    if Entry='prCe' then Exit(p127(Args));
    if Entry='prPtable' then Exit(p128(Args));
    if Entry='CBlockMN' then Exit(p129(Args));
    if Entry='prCtable' then Exit(p133(Args));
    if Entry='prH' then Exit(p137(Args));
    if Entry='tFile' then Exit(p143(Args));
    if Entry='tProg' then Exit(p145(Args));
    if Entry='tBData' then Exit(p146(Args));
    if Entry='tFunc' then Exit(p147(Args));
    if Entry='tSubr' then Exit(p149(Args));
    if Entry='tSubra' then Exit(p151(Args));
    if Entry='tCommon' then Exit(p153(Args));
    if Entry='tExternal' then Exit(p154(Args));
    if Entry='tLpc' then Exit(p156(Args));
    if Entry='tArray' then Exit(p158(Args));
    if Entry='tPCode' then Exit(p159(Args));
    if Entry='tDCode' then Exit(p167(Args));
    if Entry='tCall' then Exit(p177(Args));
    if Entry='tSjump' then Exit(p179(Args));
    if Entry='tEndlab' then Exit(p181(Args));
    if Entry='tLabel' then Exit(p182(Args));
    if Entry='tJump' then Exit(p183(Args));
    if Entry='tLdform' then Exit(p184(Args));
    if Entry='tFormat' then Exit(p185(Args));
    if Entry='tEndp' then Exit(p186(Args));
    if Entry='tSpool' then Exit(p187(Args));
    if Entry='tEndfile' then Exit(p195(Args));
    if Entry='scan' then Exit(p199(Args));
    if Entry='Pass1' then Exit(p202(Args));
    if Entry='AfterPass1' then Exit(p203(Args));
    if Entry='BeforePass2' then Exit(p204(Args));
    if Entry='Pass2' then Exit(p205(Args));
    if Entry='AfterPass2' then Exit(p206(Args));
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
  H.Require(['StdIO.print']);
  H.Require(['fcGen.Alloc']);
  H.Require(['fcGen.BpCode']);
  H.Require(['fcGen.COD']);
  H.Require(['fcGen.CallExt']);
  H.Require(['fcGen.FinishGen']);
  H.Require(['fcGen.FinishProc']);
  H.Require(['fcGen.InitGen']);
  H.Require(['fcGen.MinPS']);
  H.Require(['fcGen.ProcCode']);
  H.Require(['fcGen.STP']);
  H.Require(['fcGen.StartProc']);
  H.Require(['fcGen.b']);
  H.Require(['fcGen.c']);
  H.Require(['fcGen.cp']);
  H.Require(['fcGen.genAbase']);
  H.Require(['fcGen.genCbase']);
  H.Require(['fcGen.genSJlab']);
  H.Require(['fcGen.genSjump']);
  H.Require(['fcGen.global']);
  H.Require(['fcGen.proTab']);
  H.Require(['fcGen.procno']);
  H.Require(['fcGen.sgw']);
  H.Require(['fcGen.stpPos']);
  H.Require(['fcHeap.Give']);
  H.Require(['fcHeap.InitHeap']);
  H.Require(['fcHeap.MarkHeap']);
  H.Require(['lkOpt.InitLabs']);
  H.Require(['lkOpt.ldFormat']);
  H.Require(['lkOpt.optJump']);
  H.Require(['lkOpt.procJump']);
  H.Require(['lkOpt.setFormat']);
  H.Require(['lkOpt.setJump']);
  H.Require(['lkOpt.setLabel']);
  H.Require(['lkOpt.setldFormat']);
  H.Require(['lkPass.Celem']);
  H.Require(['lkPass.Lelem']);
  H.Require(['lkPass.Module']);
  H.Require(['lkPass.Pelem']);
  H.Require(['lkPass.curfile']);
  H.Require(['lkPass.filelist']);
  H.Require(['objFile.ANDJUMP']);
  H.Require(['objFile.BDATA']);
  H.Require(['objFile.CALL']);
  H.Require(['objFile.COMMON']);
  H.Require(['objFile.CloseObj']);
  H.Require(['objFile.DCODE']);
  H.Require(['objFile.ENDP']);
  H.Require(['objFile.ENTRY']);
  H.Require(['objFile.EOF']);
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
  H.Require(['objFile.OpenObj']);
  H.Require(['objFile.PCODE']);
  H.Require(['objFile.PROG']);
  H.Require(['objFile.SPOOL']);
  H.Require(['objFile.SUBR']);
  H.Require(['objFile.SUBRA']);
  H.Require(['objFile.aRRAY']);
  H.Require(['objFile.eNDLAB']);
  H.Require(['objFile.gArray']);
  H.Require(['objFile.gBData']);
  H.Require(['objFile.gCall']);
  H.Require(['objFile.gCommon']);
  H.Require(['objFile.gEndproc']);
  H.Require(['objFile.gFormat']);
  H.Require(['objFile.gFunc']);
  H.Require(['objFile.gLabel']);
  H.Require(['objFile.gName']);
  H.Require(['objFile.gProg']);
  H.Require(['objFile.gSubr']);
  H.Require(['objFile.gSubra']);
  H.Require(['objFile.gTag']);
  H.Require(['objFile.gxTag']);
  Result:=Main([]);
end;
end.
