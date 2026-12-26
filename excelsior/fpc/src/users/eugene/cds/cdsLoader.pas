unit cdsLoader;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { cdsLoader }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v182: ICell;
    v183: ICell;
    function p4(const A: array of ICell): ICell; { isUnic }
    var
      v5: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v5:=A[0].V.Clone;
      Exit(ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),v5.V.Deref)).V.Clone);
    end;
    function p6(const A: array of ICell): ICell; { newDFT }
    var
      v7: ICell;
      v8: ICell;
      v9: ICell;
      v10: ICell;
      v11: ICell;
      tmp12: Integer;
      tmp13: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v7:=A[0];
      v8:=A[1].V.Clone;
      v9:=A[2].V.Clone;
      v10:=Scalar('ADDRESS');
      v11:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('>',v8,Num(0))]);
      Builtin('ASSERT',[Bool(ArcBinary('=',v7,Scalar('ADDRESS')).V.Truth or ArcBinary('#',v7.V.Deref.V.Field('magic'),v1).V.Truth),Num(79)]);
      v9.V.Invoke([v11,ArcBinary('+',ArcBinary('*',v8,Num(2)),Builtin('SIZE',[ArcRecord(['magic','size','body','init','bcou','icou','alloc'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS'),H.NewValue('cdsLoader.allocProc')])]))]);
      if ArcBinary('=',v11,Scalar('ADDRESS')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v7.V.Put(v11);
      Builtin('INC',[v11,Builtin('SIZE',[ArcRecord(['magic','size','body','init','bcou','icou','alloc'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS'),H.NewValue('cdsLoader.allocProc')])])]);
      StoreValue(v7.V.Deref.V.Field('magic'),v1);
      StoreValue(v7.V.Deref.V.Field('size'),v8);
      StoreValue(v7.V.Deref.V.Field('body'),v11);
      StoreValue(v7.V.Deref.V.Field('bcou'),Num(0));
      StoreValue(v7.V.Deref.V.Field('init'),ArcBinary('+',v11,v8));
      StoreValue(v7.V.Deref.V.Field('icou'),Num(0));
      StoreValue(v7.V.Deref.V.Field('alloc'),v9);
      v10.V.Put(v11);
      tmp12 := ArcBinary('-',ArcBinary('+',v11,ArcBinary('*',v8,Num(2))),Num(1)).V.N;
      tmp13 := Num(1).V.N;
      while InLoop(v10,tmp12,tmp13) do begin
        ExCheckpoint;
        StoreValue(v10.V.Deref,Scalar('ADDRESS'));
        Advance(v10,tmp13);
      end;
      Exit(Bool(True).V.Clone);
    end;
    function p14(const A: array of ICell): ICell; { remDFT }
    var
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v15:=A[0];
      Builtin('ASSERT',[ArcBinary('=',v15.V.Deref.V.Field('magic'),v1),Num(79)]);
      StoreValue(v15.V.Deref.V.Field('magic'),Num(0));
      v15.V.Deref.V.Field('alloc').V.Invoke([v15,ArcUnary('-',ArcBinary('+',ArcBinary('*',v15.V.Deref.V.Field('size'),Num(2)),Builtin('SIZE',[ArcRecord(['magic','size','body','init','bcou','icou','alloc'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS'),H.NewValue('cdsLoader.allocProc')])])))]).V.Invoke([]);
      v15.V.Put(Scalar('ADDRESS'));
    end;
    function p16(const A: array of ICell): ICell; { appDFTbody }
    var
      v17: ICell;
      v18: ICell;
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v17:=A[0];
      v18:=A[1].V.Clone;
      v19:=Scalar('ADDRESS');
      if ArcBinary('>=',v17.V.Deref.V.Field('bcou'),v17.V.Deref.V.Field('size')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v19.V.Put(ArcBinary('+',v17.V.Deref.V.Field('body'),v17.V.Deref.V.Field('bcou')));
      Builtin('INC',[v17.V.Deref.V.Field('bcou')]);
      StoreValue(v19.V.Deref,v18);
      Builtin('DEC',[v18]);
      StoreValue(v18.V.Deref,v19);
      Exit(Bool(True).V.Clone);
    end;
    function p20(const A: array of ICell): ICell; { appDFTinit }
    var
      v21: ICell;
      v22: ICell;
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v21:=A[0];
      v22:=A[1].V.Clone;
      v23:=Scalar('ADDRESS');
      if ArcBinary('>=',v21.V.Deref.V.Field('icou'),v21.V.Deref.V.Field('size')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v23.V.Put(ArcBinary('+',v21.V.Deref.V.Field('init'),v21.V.Deref.V.Field('icou')));
      Builtin('INC',[v21.V.Deref.V.Field('icou')]);
      StoreValue(v23.V.Deref,v22);
      Exit(Bool(True).V.Clone);
    end;
    function p24(const A: array of ICell): ICell; { lookupModule }
    var
      v25: ICell;
      v26: ICell;
      v27: ICell;
      v28: ICell;
      tmp29: Integer;
      tmp30: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v25:=A[0].V.Clone;
      v26:=A[1].V.Clone;
      v27:=A[2];
      v28:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('=',v25.V.Deref.V.Field('magic'),v1),Num(79)]);
      v28.V.Put(v25.V.Deref.V.Field('body'));
      tmp29 := ArcBinary('-',ArcBinary('+',v25.V.Deref.V.Field('body'),v25.V.Deref.V.Field('bcou')),Num(1)).V.N;
      tmp30 := Num(1).V.N;
      while InLoop(v28,tmp29,tmp30) do begin
        ExCheckpoint;
        if ArcBinary('#',v28.V.Deref,Scalar('ADDRESS')).V.Truth then begin
          if ArcBinary('=',H.Call('osCodeInfo.ModuleName',[v28.V.Deref]).V.Deref,v26).V.Truth then begin
            v27.V.Put(v28.V.Deref);
            Exit(Bool(True).V.Clone);
          end;
        end;
        Advance(v28,tmp30);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p31(const A: array of ICell): ICell; { releaseG }
    var
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v32:=A[0].V.Clone;
      v33:=A[1].V.Clone;
      v34:=Scalar('ADDRESS');
      v35:=Scalar('ADDRESS');
      v36:=Scalar('INTEGER');
      v37:=Scalar('INTEGER');
      v34.V.Put(H.Call('osCodeInfo.Code',[v33]));
      v36.V.Put(H.Call('osCodeInfo.noExternals',[v34]));
      v37.V.Put(H.Call('osCodeInfo.noGlobals',[v34]));
      v35.V.Put(ArcBinary('-',v33,v36));
      v32.V.Invoke([v35,ArcUnary('-',ArcBinary('+',v37,v36))]);
    end;
    function p38(const A: array of ICell): ICell; { releaseC }
    var
      v39: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v39:=A[0].V.Clone;
      v40:=A[1].V.Clone;
      v41:=Scalar('ADDRESS');
      v42:=Scalar('ADDRESS');
      v41.V.Put(H.Call('osCodeInfo.Code',[v40]));
      v42.V.Put(ArcBinary('+',v40,Num(1)));
      if ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),v42.V.Deref)).V.Truth then begin
        v39.V.Invoke([v41,ArcUnary('-',H.Call('osCodeInfo.getSize',[v41]))]);
      end;
    end;
    function p43(const A: array of ICell): ICell; { releaseGC }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v44:=A[0].V.Clone;
      v45:=A[1].V.Clone;
      v46:=Scalar('ADDRESS');
      v47:=Scalar('ADDRESS');
      v48:=Scalar('ADDRESS');
      v49:=Scalar('INTEGER');
      v50:=Scalar('INTEGER');
      v46.V.Put(H.Call('osCodeInfo.Code',[v45]));
      v47.V.Put(ArcBinary('+',v45,Num(1)));
      v49.V.Put(H.Call('osCodeInfo.noExternals',[v46]));
      v50.V.Put(H.Call('osCodeInfo.noGlobals',[v46]));
      v48.V.Put(ArcBinary('-',v45,v49));
      v44.V.Invoke([v48,ArcUnary('-',ArcBinary('+',v50,v49))]);
      if ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),v47.V.Deref)).V.Truth then begin
        v44.V.Invoke([v46,ArcUnary('-',H.Call('osCodeInfo.getSize',[v46]))]);
      end;
    end;
    function p51(const A: array of ICell): ICell; { Load }
    var
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      v60: ICell;
      v64: ICell;
      v151: ICell;
      v152: ICell;
      v153: ICell;
      v154: ICell;
      function p61(const A: array of ICell): ICell; { error }
      var
        v62: ICell;
        v63: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v62:=A[0].V.Clone;
        v63:=A[1];
        H.Call('Image.image0',[v53,v62,v63]);
      end;
      function p65(const A: array of ICell): ICell; { loaded }
      var
        v66: ICell;
        v67: ICell;
        v68: ICell;
        v69: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v66:=A[0].V.Clone;
        v67:=A[1];
        v68:=Scalar('INTEGER');
        v69:=Scalar('ADDRESS');
        v68.V.Put(ArcBinary('-',v52.V.Deref.V.Field('icou'),Num(1)));
        v69.V.Put(ArcBinary('-',ArcBinary('+',v52.V.Deref.V.Field('init'),v52.V.Deref.V.Field('icou')),Num(1)));
        while ArcBinary('>=',v68,Num(0)).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',H.Call('osCodeInfo.CodeName',[v69.V.Deref]).V.Deref,v66).V.Truth then begin
            v67.V.Put(v69.V.Deref);
            Exit(Bool(True).V.Clone);
          end;
          Builtin('DEC',[v68]);
          Builtin('DEC',[v69]);
        end;
        Exit(Bool(False).V.Clone);
      end;
      function p70(const A: array of ICell): ICell; { loadCodes }
      var
        v71: ICell;
        v72: ICell;
        v73: ICell;
        v74: ICell;
        v75: ICell;
        v76: ICell;
        v77: ICell;
        v78: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v71:=A[0].V.Clone;
        v72:=A[1].V.Clone;
        v73:=Scalar('ADDRESS');
        v74:=Scalar('ADDRESS');
        v75:=H.NewValue('osCodeInfo.StrPtr');
        v76:=Scalar('INTEGER');
        v77:=Scalar('INTEGER');
        v78:=Scalar('INTEGER');
        if Bool(v54.V.Invoke([v71,v73]).V.Truth or p65([v71,v74]).V.Truth).V.Truth then begin
          Exit(H.Lookup('cdsLoader.ok').V.Clone);
        end;
        if ArcUnary('NOT',v55.V.Invoke([v71,v74,v78,v56,v64])).V.Truth then begin
          p61([TextValue(#37#115#32#37#115),SequenceOf([v71,v64])]);
          Exit(H.Lookup('cdsLoader.geterror').V.Clone);
        end;
        H.Call('osCodeInfo.putSize',[v74,v78]);
        if Bool(ArcBinary('>=',v72,Num(0)).V.Truth and ArcBinary('#',v72,H.Call('osCodeInfo.defTime',[v74])).V.Truth).V.Truth then begin
          p61([v60,SequenceOf([v71])]);
          Exit(H.Lookup('cdsLoader.wrongtime').V.Clone);
        end;
        if ArcUnary('NOT',p20([v52,v74])).V.Truth then begin
          v56.V.Invoke([v74,ArcUnary('-',v78)]);
          p61([v58,SequenceOf([v71])]);
          Exit(H.Lookup('cdsLoader.dftoverflow').V.Clone);
        end;
        v76.V.Put(H.Call('osCodeInfo.noExternals',[v74]));
        H.Call('osCodeInfo.FirstExternal',[v74,v75,v72]);
        while ArcBinary('>',v76,Num(1)).V.Truth do begin
          ExCheckpoint;
          v77.V.Put(p70([v75.V.Deref,v72]));
          if ArcBinary('#',v77,H.Lookup('cdsLoader.ok')).V.Truth then begin
            Exit(v77.V.Clone);
          end;
          H.Call('osCodeInfo.NextExternal',[v74,v75,v72]);
          Builtin('DEC',[v76]);
        end;
        Exit(H.Lookup('cdsLoader.ok').V.Clone);
      end;
      function p79(const A: array of ICell): ICell; { remCodes }
      var
        v80: ICell;
        v81: ICell;
        tmp82: Integer;
        tmp83: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v80:=Scalar('ADDRESS');
        v81:=Scalar('ADDRESS');
        v80.V.Put(v52.V.Deref.V.Field('init'));
        tmp82 := ArcBinary('-',ArcBinary('+',v52.V.Deref.V.Field('init'),v52.V.Deref.V.Field('icou')),Num(1)).V.N;
        tmp83 := Num(1).V.N;
        while InLoop(v80,tmp82,tmp83) do begin
          ExCheckpoint;
          v81.V.Put(v80.V.Deref);
          v56.V.Invoke([v81,ArcUnary('-',H.Call('osCodeInfo.getSize',[v81]))]);
          Advance(v80,tmp83);
        end;
      end;
      function p84(const A: array of ICell): ICell; { my }
      var
        v85: ICell;
        v86: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v85:=A[0].V.Clone;
        v86:=Scalar('ADDRESS');
        v86.V.Put(H.Call('osCodeInfo.Entry',[v85]));
        Exit(Bool(ArcBinary('>=',v86,CastTo(Scalar('ADDRESS'),v52.V.Deref.V.Field('body'))).V.Truth and ArcBinary('<',v86,ArcBinary('+',CastTo(Scalar('ADDRESS'),v52.V.Deref.V.Field('body')),v52.V.Deref.V.Field('bcou'))).V.Truth).V.Clone);
      end;
      function p87(const A: array of ICell): ICell; { load }
      var
        v88: ICell;
        v89: ICell;
        v90: ICell;
        v107: ICell;
        v108: ICell;
        v109: ICell;
        v110: ICell;
        v111: ICell;
        function p91(const A: array of ICell): ICell; { copyGlo }
        var
          v92: ICell;
          v93: ICell;
          v94: ICell;
          v95: ICell;
          v96: ICell;
          v97: ICell;
          v98: ICell;
          v99: ICell;
          function p100(const A: array of ICell): ICell; { copyExts }
          var
            v101: ICell;
            v102: ICell;
            v103: ICell;
            v104: ICell;
            tmp105: Integer;
            tmp106: Integer;
          begin
            Result:=nil;
            CheckCount(A,0);
            v101:=Scalar('INTEGER');
            v102:=Scalar('ADDRESS');
            v103:=Scalar('ADDRESS');
            v104:=Scalar('ADDRESS');
            v102.V.Put(v93);
            tmp105 := ArcBinary('-',ArcBinary('+',v93,v97),Num(2)).V.N;
            tmp106 := Num(1).V.N;
            while InLoop(v102,tmp105,tmp106) do begin
              ExCheckpoint;
              v104.V.Put(v102.V.Deref);
              v103.V.Put(v104.V.Deref);
              if Bool(ArcUnary('NOT',p4([v104])).V.Truth and ArcUnary('NOT',p84([v103])).V.Truth).V.Truth then begin
                if ArcUnary('NOT',p24([v52,H.Call('osCodeInfo.ModuleName',[v103]).V.Deref,v103])).V.Truth then begin
                  v101.V.Put(p91([v103]));
                  if ArcBinary('#',v101,H.Lookup('cdsLoader.ok')).V.Truth then begin
                    Exit(v101.V.Clone);
                  end;
                end;
                StoreValue(v102.V.Deref,H.Call('osCodeInfo.Entry',[v103]));
              end;
              Advance(v102,tmp106);
            end;
            Exit(H.Lookup('cdsLoader.ok').V.Clone);
          end;
        begin
          Result:=nil;
          CheckCount(A,1);
          v92:=A[0];
          v93:=Scalar('ADDRESS');
          v94:=Scalar('ADDRESS');
          v95:=Scalar('ADDRESS');
          v96:=Scalar('ADDRESS');
          v97:=Scalar('INTEGER');
          v98:=Scalar('INTEGER');
          v99:=Scalar('INTEGER');
          if Bool(p84([v92]).V.Truth or p4([H.Call('osCodeInfo.Entry',[v92])]).V.Truth).V.Truth then begin
            Exit(H.Lookup('cdsLoader.ok').V.Clone);
          end;
          v95.V.Put(H.Call('osCodeInfo.Code',[v92]));
          v97.V.Put(H.Call('osCodeInfo.noExternals',[v95]));
          v98.V.Put(H.Call('osCodeInfo.noGlobals',[v95]));
          v56.V.Invoke([v93,ArcBinary('+',v97,v98)]);
          if ArcBinary('=',v93,Scalar('ADDRESS')).V.Truth then begin
            p61([v59,SequenceOf([H.Call('osCodeInfo.ModuleName',[v92]).V.Deref])]);
            Exit(H.Lookup('cdsLoader.nomemory').V.Clone);
          end;
          v94.V.Put(ArcBinary('+',v93,v97));
          H.Call('KRONOS.MOVE',[v93,ArcBinary('-',v92,v97),ArcBinary('+',v97,v98)]);
          v96.V.Put(ArcBinary('+',v94,Num(1)));
          StoreValue(v96.V.Deref,ArcBinary('-',CastTo(Scalar('BITSET'),v96.V.Deref),AddRange(Scalar('BITSET'),Num(31),nil)));
          if ArcUnary('NOT',p16([v52,v94])).V.Truth then begin
            v56.V.Invoke([v93,ArcUnary('-',ArcBinary('+',v97,v98))]);
            p61([v58,SequenceOf([H.Call('osCodeInfo.ModuleName',[v92]).V.Deref])]);
            Exit(H.Lookup('cdsLoader.dftoverflow').V.Clone);
          end;
          v99.V.Put(p100([]));
          if ArcBinary('#',v99,H.Lookup('cdsLoader.ok')).V.Truth then begin
            Exit(v99.V.Clone);
          end;
          v92.V.Put(v94);
          Exit(H.Lookup('cdsLoader.ok').V.Clone);
        end;
        function p112(const A: array of ICell): ICell; { loadExts }
        var
          v113: ICell;
          v114: ICell;
          v115: ICell;
          v116: ICell;
          v117: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v113:=Scalar('INTEGER');
          v114:=Scalar('INTEGER');
          v115:=Scalar('ADDRESS');
          v116:=Scalar('ADDRESS');
          v117:=H.NewValue('osCodeInfo.StrPtr');
          H.Call('osCodeInfo.FirstExternal',[v108,v117,v90]);
          v113.V.Put(v111);
          v115.V.Put(v107);
          while ArcBinary('>',v113,Num(1)).V.Truth do begin
            ExCheckpoint;
            if ArcUnary('NOT',p24([v52,v117.V.Deref,v116])).V.Truth then begin
              v114.V.Put(p87([v117.V.Deref,v116,v90]));
              if ArcBinary('#',v114,H.Lookup('cdsLoader.ok')).V.Truth then begin
                Exit(v114.V.Clone);
              end;
              if ArcBinary('<',H.Call('osCodeInfo.impTime',[v108]),H.Call('osCodeInfo.defTime',[H.Call('osCodeInfo.Code',[v116])])).V.Truth then begin
                p61([v60,SequenceOf([H.Call('osCodeInfo.ModuleName',[v116])])]);
                Exit(H.Lookup('cdsLoader.wrongtime').V.Clone);
              end;
            end;
            StoreValue(v115.V.Deref,H.Call('osCodeInfo.Entry',[v116]));
            H.Call('osCodeInfo.NextExternal',[v108,v117,v90]);
            Builtin('INC',[v115]);
            Builtin('DEC',[v113]);
          end;
          Builtin('ASSERT',[ArcBinary('=',v115,ArcBinary('-',v89,Num(1)))]);
          Exit(H.Lookup('cdsLoader.ok').V.Clone);
        end;
      begin
        Result:=nil;
        CheckCount(A,3);
        v88:=A[0].V.Clone;
        v89:=A[1];
        v90:=A[2].V.Clone;
        v107:=Scalar('ADDRESS');
        v108:=Scalar('ADDRESS');
        v109:=Scalar('ADDRESS');
        v110:=Scalar('ADDRESS');
        v111:=Scalar('INTEGER');
        if v54.V.Invoke([v88,v89]).V.Truth then begin
          Exit(p91([v89]).V.Clone);
        end;
        if p24([v52,v88,v89]).V.Truth then begin
          Exit(H.Lookup('cdsLoader.ok').V.Clone);
        end;
        if ArcUnary('NOT',p65([v88,v108])).V.Truth then begin
          Builtin('ASSERT',[Bool(False)]);
        end;
        if Bool(ArcBinary('>=',v90,Num(0)).V.Truth and ArcBinary('#',v90,H.Call('osCodeInfo.defTime',[v108])).V.Truth).V.Truth then begin
          p61([v60,SequenceOf([v88])]);
          Exit(H.Lookup('cdsLoader.wrongtime').V.Clone);
        end;
        v111.V.Put(H.Call('osCodeInfo.noExternals',[v108]));
        v56.V.Invoke([v107,ArcBinary('+',v111,H.Call('osCodeInfo.noGlobals',[v108]))]);
        if ArcBinary('=',v107,Scalar('ADDRESS')).V.Truth then begin
          p61([v59,SequenceOf([v88])]);
          Exit(H.Lookup('cdsLoader.nomemory').V.Clone);
        end;
        v89.V.Put(ArcBinary('+',v107,v111));
        v109.V.Put(ArcBinary('+',v89,Num(1)));
        StoreValue(v89.V.Deref,H.Call('osCodeInfo.ProcTableAddress',[v108]));
        StoreValue(v109.V.Deref,ArcBinary('+',CastTo(Scalar('BITSET'),H.Call('osCodeInfo.StringsAddress',[v108])),AddRange(Scalar('BITSET'),Num(31),nil)));
        if ArcUnary('NOT',p16([v52,v89])).V.Truth then begin
          v56.V.Invoke([v107,ArcUnary('-',ArcBinary('+',v111,H.Call('osCodeInfo.noGlobals',[v108])))]);
          p61([v58,SequenceOf([v88])]);
          Exit(H.Lookup('cdsLoader.dftoverflow').V.Clone);
        end;
        Exit(p112([]).V.Clone);
      end;
      function p118(const A: array of ICell): ICell; { passed }
      var
        v119: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v119:=A[0].V.Clone;
        Exit(ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),v119.V.Deref)).V.Clone);
      end;
      function p120(const A: array of ICell): ICell; { pass }
      var
        v121: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v121:=A[0].V.Clone;
        Builtin('INCL',[CastTo(Scalar('BITSET'),v121.V.Deref),Num(31)]);
      end;
      function p122(const A: array of ICell): ICell; { unpass }
      var
        v123: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v123:=A[0].V.Clone;
        Builtin('EXCL',[CastTo(Scalar('BITSET'),v123.V.Deref),Num(31)]);
      end;
      function p124(const A: array of ICell): ICell; { marked }
      var
        v125: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v125:=A[0].V.Clone;
        Exit(ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),v125.V.Deref)).V.Clone);
      end;
      function p126(const A: array of ICell): ICell; { markinit }
      var
        v127: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v127:=A[0].V.Clone;
        Builtin('INCL',[CastTo(Scalar('BITSET'),v127.V.Deref),Num(31)]);
      end;
      function p128(const A: array of ICell): ICell; { unmark }
      var
        v129: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v129:=A[0].V.Clone;
        Builtin('EXCL',[CastTo(Scalar('BITSET'),v129.V.Deref),Num(31)]);
      end;
      function p130(const A: array of ICell): ICell; { makeInit }
      var
        v131: ICell;
        v132: ICell;
        v139: ICell;
        v140: ICell;
        tmp141: Integer;
        tmp142: Integer;
        function p133(const A: array of ICell): ICell; { initmodule }
        var
          v134: ICell;
          v135: ICell;
          v136: ICell;
          v137: ICell;
          v138: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v134:=A[0].V.Clone;
          v135:=Scalar('INTEGER');
          v136:=Scalar('ADDRESS');
          v137:=Scalar('ADDRESS');
          v138:=Scalar('ADDRESS');
          v138.V.Put(v134.V.Deref);
          if Bool(p124([v134]).V.Truth or p118([v138]).V.Truth).V.Truth then begin
            Exit(H.Lookup('cdsLoader.ok').V.Clone);
          end;
          p120([v138]);
          v135.V.Put(H.Call('osCodeInfo.noExternals',[H.Call('osCodeInfo.Code',[v138])]));
          v136.V.Put(ArcBinary('-',v138,Num(2)));
          while ArcBinary('>',v135,Num(1)).V.Truth do begin
            ExCheckpoint;
            v137.V.Put(v136.V.Deref);
            Builtin('DEC',[v135]);
            Builtin('DEC',[v136]);
            if p84([v137.V.Deref]).V.Truth then begin
              v132.V.Put(p133([v137]));
              if ArcBinary('#',v132,H.Lookup('cdsLoader.ok')).V.Truth then begin
                Exit(v132.V.Clone);
              end;
            end;
          end;
          p126([v134]);
          if ArcUnary('NOT',p20([v52,v138])).V.Truth then begin
            p61([v58,SequenceOf([H.Call('osCodeInfo.ModuleName',[v138])])]);
            Exit(H.Lookup('cdsLoader.dftoverflow').V.Clone);
          end;
          p122([v138]);
          Exit(H.Lookup('cdsLoader.ok').V.Clone);
        end;
      begin
        Result:=nil;
        CheckCount(A,1);
        v131:=A[0].V.Clone;
        v132:=Scalar('INTEGER');
        v139:=Scalar('ADDRESS');
        v140:=Scalar('ADDRESS');
        if ArcBinary('=',Builtin('ADR',[v52]),Builtin('ADR',[H.Lookup('cdsLoader.SYS')])).V.Truth then begin
          Exit(H.Lookup('cdsLoader.ok').V.Clone);
        end;
        if ArcBinary('=',Builtin('ADR',[v52]),Builtin('ADR',[H.Lookup('cdsLoader.TSK')])).V.Truth then begin
          Exit(H.Lookup('cdsLoader.ok').V.Clone);
        end;
        if ArcUnary('NOT',p24([v52,v131,v139])).V.Truth then begin
          Builtin('ASSERT',[Bool(False)]);
        end;
        v132.V.Put(p133([H.Call('osCodeInfo.Entry',[v139])]));
        v140.V.Put(v52.V.Deref.V.Field('body'));
        tmp141 := ArcBinary('-',ArcBinary('+',v52.V.Deref.V.Field('body'),v52.V.Deref.V.Field('bcou')),Num(1)).V.N;
        tmp142 := Num(1).V.N;
        while InLoop(v140,tmp141,tmp142) do begin
          ExCheckpoint;
          p128([v140]);
          Advance(v140,tmp142);
        end;
        Exit(v132.V.Clone);
      end;
      function p143(const A: array of ICell): ICell; { remGlobs }
      var
        v144: ICell;
        tmp145: Integer;
        tmp146: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v144:=Scalar('ADDRESS');
        v144.V.Put(v52.V.Deref.V.Field('body'));
        tmp145 := ArcBinary('-',ArcBinary('+',v52.V.Deref.V.Field('body'),v52.V.Deref.V.Field('bcou')),Num(1)).V.N;
        tmp146 := Num(1).V.N;
        while InLoop(v144,tmp145,tmp146) do begin
          ExCheckpoint;
          p31([v56,v144.V.Deref]);
          Advance(v144,tmp146);
        end;
      end;
      function p147(const A: array of ICell): ICell; { remAll }
      var
        v148: ICell;
        tmp149: Integer;
        tmp150: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v148:=Scalar('ADDRESS');
        v148.V.Put(v52.V.Deref.V.Field('body'));
        tmp149 := ArcBinary('-',ArcBinary('+',v52.V.Deref.V.Field('body'),v52.V.Deref.V.Field('bcou')),Num(1)).V.N;
        tmp150 := Num(1).V.N;
        while InLoop(v148,tmp149,tmp150) do begin
          ExCheckpoint;
          p43([v56,v148.V.Deref]);
          Advance(v148,tmp150);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,6);
      v52:=A[0];
      v53:=A[1];
      v54:=A[2].V.Clone;
      v55:=A[3].V.Clone;
      v56:=A[4].V.Clone;
      v57:=A[5].V.Clone;
      v58:=TextValue(#37#115#32#206#197#212#32#205#197#211#212#193#32#215#32#68#70#84);
      v59:=TextValue(#37#115#32#206#197#212#32#208#193#205#209#212#201#32#196#204#209#32#199#204#207#194#193#204#207#215);
      v60:=TextValue(#37#115#32#203#207#206#198#204#201#203#212#32#215#197#210#211#201#202);
      v64:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v151:=Scalar('INTEGER');
      v152:=Scalar('ADDRESS');
      v153:=Scalar('ADDRESS');
      v154:=H.NewValue('osCodeInfo.String32');
      H.Call('Image.image0',[v154,TextValue(#37#115),v53]);
      if ArcUnary('NOT',p6([v52,v57,v56])).V.Truth then begin
        p61([TextValue(#37#115#32#206#197#212#32#37#100#32#211#204#207#215#32#208#193#205#209#212#201#32#196#204#209#32#68#70#84#32#215#32#37#100#32#220#204#197#205#197#206#212#207#215),SequenceOf([v154,v57,ArcBinary('+',ArcBinary('*',v57,Num(2)),Builtin('SIZE',[ArcRecord(['magic','size','body','init','bcou','icou','alloc'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS'),H.NewValue('cdsLoader.allocProc')])]))])]);
        Exit(H.Lookup('cdsLoader.nomemory').V.Clone);
      end;
      v151.V.Put(p70([v154,ArcUnary('-',Num(1))]));
      if ArcBinary('#',v151,H.Lookup('cdsLoader.ok')).V.Truth then begin
        p79([]);
        p14([v52]);
        Exit(v151.V.Clone);
      end;
      v151.V.Put(p87([v154,v152,ArcUnary('-',Num(1))]));
      if ArcBinary('#',v151,H.Lookup('cdsLoader.ok')).V.Truth then begin
        p143([]);
        p79([]);
        p14([v52]);
        Exit(v151.V.Clone);
      end;
      StoreValue(v52.V.Deref.V.Field('icou'),Num(0));
      v151.V.Put(p130([v154]));
      if ArcBinary('#',v151,H.Lookup('cdsLoader.ok')).V.Truth then begin
        p147([]);
        p14([v52]);
      end;
      Exit(v151.V.Clone);
    end;
    function p155(const A: array of ICell): ICell; { UnLoad }
    var
      v156: ICell;
      v157: ICell;
      v158: ICell;
      tmp159: Integer;
      tmp160: Integer;
      tmp161: Integer;
      tmp162: Integer;
      tmp163: Integer;
      tmp164: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v156:=A[0].V.Clone;
      v157:=Scalar('ADDRESS');
      v158:=H.NewValue('cdsLoader.allocProc');
      Builtin('ASSERT',[ArcBinary('=',v156.V.Deref.V.Field('magic'),v1),Num(79)]);
      v158.V.Put(v156.V.Deref.V.Field('alloc'));
      v157.V.Put(v156.V.Deref.V.Field('body'));
      tmp159 := ArcBinary('-',ArcBinary('+',v156.V.Deref.V.Field('body'),v156.V.Deref.V.Field('bcou')),Num(1)).V.N;
      tmp160 := Num(1).V.N;
      while InLoop(v157,tmp159,tmp160) do begin
        ExCheckpoint;
        p43([v158,v157.V.Deref]);
        Advance(v157,tmp160);
      end;
      v157.V.Put(v156.V.Deref.V.Field('body'));
      tmp161 := ArcBinary('-',ArcBinary('+',v156.V.Deref.V.Field('body'),v156.V.Deref.V.Field('size')),Num(1)).V.N;
      tmp162 := Num(1).V.N;
      while InLoop(v157,tmp161,tmp162) do begin
        ExCheckpoint;
        StoreValue(v157.V.Deref,Scalar('ADDRESS'));
        Advance(v157,tmp162);
      end;
      v157.V.Put(v156.V.Deref.V.Field('init'));
      tmp163 := ArcBinary('-',ArcBinary('+',v156.V.Deref.V.Field('init'),v156.V.Deref.V.Field('size')),Num(1)).V.N;
      tmp164 := Num(1).V.N;
      while InLoop(v157,tmp163,tmp164) do begin
        ExCheckpoint;
        StoreValue(v157.V.Deref,Scalar('ADDRESS'));
        Advance(v157,tmp164);
      end;
      StoreValue(v156.V.Deref.V.Field('icou'),Num(0));
      StoreValue(v156.V.Deref.V.Field('bcou'),Num(0));
      p14([v156]);
    end;
    function p165(const A: array of ICell): ICell; { Call }
    var
      v166: ICell;
      v167: ICell;
      v168: ICell;
      v169: ICell;
      v170: ICell;
      v171: ICell;
      v172: ICell;
      function p173(const A: array of ICell): ICell; { ALLOC }
      var
        v174: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v174:=A[0].V.Clone;
        Result:=H.Call('cdsLoader.CODE.ALLOC.15bffd3582',A);
      end;
      function p175(const A: array of ICell): ICell; { lla0 }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('cdsLoader.CODE.lla0.bff354055b',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v166:=A[0].V.Clone;
      v167:=Scalar('ADDRESS');
      v168:=Scalar('ADDRESS');
      v169:=Scalar('ADDRESS');
      v170:=Scalar('PROC');
      v171:=Scalar('INTEGER');
      v172:=Scalar('INTEGER');
      Builtin('ASSERT',[ArcBinary('=',v166.V.Deref.V.Field('magic'),v1),Num(79)]);
      v167.V.Put(v166.V.Deref.V.Field('init'));
      v171.V.Put(v166.V.Deref.V.Field('icou'));
      v168.V.Put(p173([Num(0)]));
      v169.V.Put(v168);
      while ArcBinary('>',v171,Num(0)).V.Truth do begin
        ExCheckpoint;
        v170.V.Put(CastTo(Scalar('PROC'),v167));
        v172.V.Put(v170.V.Invoke([]));
        v168.V.Put(ArcBinary('+',p173([v172]),v172));
        Builtin('DEC',[v171]);
        Builtin('INC',[v167]);
      end;
      if ArcBinary('=',v169,v168).V.Truth then begin
        Exit(p175([]).V.Clone);
      end
      else begin
        Exit(v168.V.Clone);
      end;
    end;
    function p176(const A: array of ICell): ICell; { Order }
    var
      v177: ICell;
      v178: ICell;
      v179: ICell;
      v180: ICell;
      v181: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v177:=A[0].V.Clone;
      v178:=A[1].V.Clone;
      v179:=Scalar('ADDRESS');
      v180:=Scalar('PROC');
      v181:=Scalar('INTEGER');
      Builtin('ASSERT',[ArcBinary('=',v177.V.Deref.V.Field('magic'),v1),Num(79)]);
      v179.V.Put(v177.V.Deref.V.Field('init'));
      v181.V.Put(v177.V.Deref.V.Field('icou'));
      while ArcBinary('>',v181,Num(0)).V.Truth do begin
        ExCheckpoint;
        v178.V.Invoke([CastTo(Scalar('PROC'),v179)]);
        Builtin('DEC',[v181]);
        Builtin('INC',[v179]);
      end;
    end;
    function p184(const A: array of ICell): ICell; { initSYS }
    var
      v185: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v185:=Scalar('ADDRESS');
      H.Lookup('cdsLoader.SYS').V.Put(Builtin('ADR',[v2]));
      StoreValue(H.Lookup('cdsLoader.SYS').V.Deref.V.Field('magic'),v1);
      StoreValue(H.Lookup('cdsLoader.SYS').V.Deref.V.Field('size'),H.Lookup('Config.SysInfo').V.Field('dftsz'));
      StoreValue(H.Lookup('cdsLoader.SYS').V.Deref.V.Field('init'),Builtin('ADR',[v182]));
      StoreValue(H.Lookup('cdsLoader.SYS').V.Deref.V.Field('icou'),Num(0));
      StoreValue(H.Lookup('cdsLoader.SYS').V.Deref.V.Field('body'),H.Lookup('Config.SysInfo').V.Field('dft'));
      StoreValue(H.Lookup('cdsLoader.SYS').V.Deref.V.Field('bcou'),Num(0));
      v185.V.Put(H.Lookup('cdsLoader.SYS').V.Deref.V.Field('body'));
      while Bool(ArcBinary('<',H.Lookup('cdsLoader.SYS').V.Deref.V.Field('bcou'),H.Lookup('cdsLoader.SYS').V.Deref.V.Field('size')).V.Truth and ArcBinary('#',v185.V.Deref,Scalar('ADDRESS')).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v185]);
        Builtin('INC',[H.Lookup('cdsLoader.SYS').V.Deref.V.Field('bcou')]);
      end;
    end;
    function p186(const A: array of ICell): ICell; { initTSK }
    var
      v187: ICell;
      v188: ICell;
      v189: ICell;
      v190: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v187:=Scalar('ADDRESS');
      v188:=H.NewValue('Scheduler.ProcessId');
      v189:=Scalar('ADDRESS');
      v190:=Scalar('ADDRESS');
      v188.V.Put(H.Call('Scheduler.MyTask',[]));
      v189.V.Put(v188.V.Deref.V.Field('InfoLink'));
      H.Lookup('cdsLoader.TSK').V.Put(Builtin('ADR',[v3]));
      StoreValue(H.Lookup('cdsLoader.TSK').V.Deref.V.Field('magic'),v1);
      StoreValue(H.Lookup('cdsLoader.TSK').V.Deref.V.Field('size'),ArcBinary('+',ArcBinary('-',v189.V.Deref.V.Field('DFTLim'),v189.V.Deref.V.Field('tDFT')),Num(1)));
      StoreValue(H.Lookup('cdsLoader.TSK').V.Deref.V.Field('init'),Builtin('ADR',[v183]));
      StoreValue(H.Lookup('cdsLoader.TSK').V.Deref.V.Field('icou'),Num(0));
      StoreValue(H.Lookup('cdsLoader.TSK').V.Deref.V.Field('body'),v189.V.Deref.V.Field('tDFT'));
      StoreValue(H.Lookup('cdsLoader.TSK').V.Deref.V.Field('bcou'),Num(0));
      v187.V.Put(H.Lookup('cdsLoader.TSK').V.Deref.V.Field('body'));
      while Bool(ArcBinary('<',H.Lookup('cdsLoader.TSK').V.Deref.V.Field('bcou'),H.Lookup('cdsLoader.TSK').V.Deref.V.Field('size')).V.Truth and ArcBinary('#',v187.V.Deref,Scalar('ADDRESS')).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INCL',[CastTo(Scalar('BITSET'),v187.V.Deref),Num(31)]);
        Builtin('INC',[v187]);
        Builtin('INC',[H.Lookup('cdsLoader.TSK').V.Deref.V.Field('bcou')]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(54464424);
    v2:=ArcRecord(['magic','size','body','init','bcou','icou','alloc'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS'),H.NewValue('cdsLoader.allocProc')]);
    v3:=ArcRecord(['magic','size','body','init','bcou','icou','alloc'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS'),H.NewValue('cdsLoader.allocProc')]);
    v182:=ArcVector(Num(0),Num(127),Scalar('INTEGER'));
    v183:=ArcVector(Num(0),Num(127),Scalar('INTEGER'));
    p184([]);
    p186([]);
    if Entry='isUnic' then Exit(p4(Args));
    if Entry='newDFT' then Exit(p6(Args));
    if Entry='remDFT' then Exit(p14(Args));
    if Entry='appDFTbody' then Exit(p16(Args));
    if Entry='appDFTinit' then Exit(p20(Args));
    if Entry='lookupModule' then Exit(p24(Args));
    if Entry='releaseG' then Exit(p31(Args));
    if Entry='releaseC' then Exit(p38(Args));
    if Entry='releaseGC' then Exit(p43(Args));
    if Entry='Load' then Exit(p51(Args));
    if Entry='UnLoad' then Exit(p155(Args));
    if Entry='Call' then Exit(p165(Args));
    if Entry='Order' then Exit(p176(Args));
    if Entry='initSYS' then Exit(p184(Args));
    if Entry='initTSK' then Exit(p186(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Config.SysInfo']);
  H.Require(['Image.image0']);
  H.Require(['KRONOS.MOVE']);
  H.Require(['Scheduler.MyTask']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Tasks.LP']);
  H.Require(['cdsLoader.CODE.ALLOC.15bffd3582']);
  H.Require(['cdsLoader.CODE.lla0.bff354055b']);
  H.Require(['cdsLoader.SYS']);
  H.Require(['cdsLoader.TSK']);
  H.Require(['cdsLoader.allocProc']);
  H.Require(['cdsLoader.dftoverflow']);
  H.Require(['cdsLoader.getProc']);
  H.Require(['cdsLoader.geterror']);
  H.Require(['cdsLoader.iterProc']);
  H.Require(['cdsLoader.lookupProc']);
  H.Require(['cdsLoader.nomemory']);
  H.Require(['cdsLoader.ok']);
  H.Require(['cdsLoader.wrongtime']);
  H.Require(['osCodeInfo.Code']);
  H.Require(['osCodeInfo.CodeName']);
  H.Require(['osCodeInfo.Entry']);
  H.Require(['osCodeInfo.FirstExternal']);
  H.Require(['osCodeInfo.ModuleName']);
  H.Require(['osCodeInfo.NextExternal']);
  H.Require(['osCodeInfo.ProcTableAddress']);
  H.Require(['osCodeInfo.StrPtr']);
  H.Require(['osCodeInfo.String32']);
  H.Require(['osCodeInfo.StringsAddress']);
  H.Require(['osCodeInfo.defTime']);
  H.Require(['osCodeInfo.getSize']);
  H.Require(['osCodeInfo.impTime']);
  H.Require(['osCodeInfo.noExternals']);
  H.Require(['osCodeInfo.noGlobals']);
  H.Require(['osCodeInfo.putSize']);
  Result:=Main([]);
end;
end.
