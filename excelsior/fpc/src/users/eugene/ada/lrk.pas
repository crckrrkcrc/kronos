unit lrk;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { lrk }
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
    v170: ICell;
    v171: ICell;
    v172: ICell;
    v173: ICell;
    v174: ICell;
    tmp175: Integer;
    tmp176: Integer;
    tmp177: Integer;
    tmp178: Integer;
    function p18(const A: array of ICell): ICell; { move }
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
    function p22(const A: array of ICell): ICell; { inl }
    var
      v23: ICell;
      v24: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v23:=A[0].V.Clone;
      v24:=A[1].V.Clone;
      Result:=H.Call('lrk.CODE.inl.0f80363ded',A);
    end;
    function p25(const A: array of ICell): ICell; { incl }
    var
      v26: ICell;
      v27: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v26:=A[0];
      v27:=A[1].V.Clone;
      Result:=H.Call('lrk.CODE.incl.c2ed412875',A);
    end;
    function p28(const A: array of ICell): ICell; { excl }
    var
      v29: ICell;
      v30: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v29:=A[0];
      v30:=A[1].V.Clone;
      Result:=H.Call('lrk.CODE.excl.edcc1519c8',A);
    end;
    function p31(const A: array of ICell): ICell; { set_zero }
    var
      v32: ICell;
      v33: ICell;
      tmp34: Integer;
      tmp35: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v32:=A[0];
      v33:=Scalar('INTEGER');
      v33.V.Put(Num(0));
      tmp34 := Builtin('HIGH',[v32]).V.N;
      tmp35 := Num(1).V.N;
      while InLoop(v33,tmp34,tmp35) do begin
        ExCheckpoint;
        v32.V.Item(v33.V.N).V.Put(Scalar('BITSET'));
        Advance(v33,tmp35);
      end;
    end;
    function p36(const A: array of ICell): ICell; { and_not }
    var
      v37: ICell;
      v38: ICell;
      v39: ICell;
      tmp40: Integer;
      tmp41: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v37:=A[0];
      v38:=A[1];
      v39:=Scalar('INTEGER');
      v39.V.Put(Num(0));
      tmp40 := ArcBinary('-',v10,Num(1)).V.N;
      tmp41 := Num(1).V.N;
      while InLoop(v39,tmp40,tmp41) do begin
        ExCheckpoint;
        if Bool(p22([v39,v37]).V.Truth and p22([v39,v38]).V.Truth).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        Advance(v39,tmp41);
      end;
      Exit(Bool(True).V.Clone);
    end;
    function p42(const A: array of ICell): ICell; { print_set }
    var
      v43: ICell;
      v44: ICell;
      tmp45: Integer;
      tmp46: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v43:=A[0];
      v44:=Scalar('INTEGER');
      H.Call('StdIO.print',[TextValue(#45#45#45#45#45#45#45#45#45#45#45#45#45#32#115#101#116#32#45#45#45#45#45#45#45#45#45#45#92#110)]);
      v44.V.Put(Num(0));
      tmp45 := ArcBinary('-',v10,Num(1)).V.N;
      tmp46 := Num(1).V.N;
      while InLoop(v44,tmp45,tmp46) do begin
        ExCheckpoint;
        if p22([v44,v43]).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#32#32#37#115#92#110),v7.V.Item(v44.V.N)]);
        end;
        Advance(v44,tmp46);
      end;
      H.Call('StdIO.print',[TextValue(#45#45#45#45#45#45#45#45#45#45#45#32#101#110#100#32#115#101#116#32#45#45#45#45#45#45#45#45#92#110)]);
    end;
    function p47(const A: array of ICell): ICell; { find }
    var
      v48: ICell;
      v49: ICell;
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v48:=A[0].V.Clone;
      v49:=Scalar('ADDRESS');
      v50:=Scalar('ADDRESS');
      v49.V.Put(Builtin('ADR',[v7]));
      v50.V.Put(Builtin('ADR',[v7.V.Item(v10.V.N)]));
      if ArcBinary('=',v49,v50).V.Truth then begin
        Exit(v5.V.Clone);
      end;
      repeat
        ExCheckpoint;
        if ArcBinary('=',v49.V.Deref,v48).V.Truth then begin
          Exit(ArcBinary('DIV',CastTo(Scalar('INTEGER'),ArcBinary('-',v49,Builtin('ADR',[v7]))),Builtin('SIZE',[ArcVector(Num(0),Num(63),Scalar('CHAR'))])).V.Clone);
        end;
        v49.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),v49),Builtin('SIZE',[ArcVector(Num(0),Num(63),Scalar('CHAR'))])));
      until ArcBinary('=',v49,v50).V.Truth;
      Exit(v5.V.Clone);
    end;
    function p51(const A: array of ICell): ICell; { print_rule }
    var
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v52:=A[0].V.Clone;
      v53:=Scalar('INTEGER');
      H.Call('StdIO.print',[TextValue(#37#115#32#58#58#61),v7.V.Item(v11.V.Item(v52.V.N).V.Field('l').V.N)]);
      v53.V.Put(Num(0));
      while ArcBinary('#',v11.V.Item(v52.V.N).V.Field('r').V.Item(v53.V.N),v5).V.Truth do begin
        ExCheckpoint;
        H.Call('StdIO.print',[TextValue(#32#37#115),v7.V.Item(v11.V.Item(v52.V.N).V.Field('r').V.Item(v53.V.N).V.N)]);
      end;
      H.Call('StdIO.print',[TextValue(#92#110)]);
    end;
    function p54(const A: array of ICell): ICell; { read }
    var
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      tmp60: Integer;
      tmp61: Integer;
      tmp62: Integer;
      tmp63: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v55:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      v56:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v57:=Scalar('INTEGER');
      v58:=Scalar('INTEGER');
      v59:=Scalar('INTEGER');
      v57.V.Put(ArcUnary('-',Num(1)));
      while True do begin
        ExCheckpoint;
        Builtin('ASSERT',[ArcBinary('>',H.Call('StdIO.GetS',[H.Lookup('StdIO.StdIn'),v56]),Num(0))]);
        Builtin('INC',[v57]);
        H.Call('Strings.Str2',[v56]);
        H.Call('Strings.GetWord',[v56,v55]);
        if ArcBinary('=',v55,TextValue(#36#0)).V.Truth then begin
          Break;
        end
        else
        if ArcBinary('=',v55,TextValue(#42#0)).V.Truth then begin
          v9.V.Put(v10);
        end
        else begin
          repeat
            ExCheckpoint;
            if ArcBinary('=',v55,TextValue('')).V.Truth then begin
              H.Call('StdIO.print',[TextValue(#101#114#114#111#114#32#108#105#110#101#32#37#100#92#110),v57]);
              Builtin('HALT',[]);
            end;
            if ArcBinary('#',p47([v55]),v5).V.Truth then begin
              H.Call('StdIO.print',[TextValue(#108#105#110#101#32#37#100#44#32#100#111#117#98#108#101#32#100#101#102#32#37#115#92#110),v57,v55]);
            end
            else begin
              v7.V.Item(v10.V.N).V.Put(v55);
              v8.V.Item(v10.V.N).V.Put(v6);
              Builtin('INC',[v10]);
            end;
            H.Call('Strings.GetWord',[v56,v55]);
          until ArcBinary('=',v55,TextValue('')).V.Truth;
        end;
      end;
      while True do begin
        ExCheckpoint;
        Builtin('ASSERT',[ArcBinary('>',H.Call('StdIO.GetS',[H.Lookup('StdIO.StdIn'),v56]),Num(0))]);
        Builtin('INC',[v57]);
        H.Call('Strings.Str2',[v56]);
        H.Call('Strings.GetWord',[v56,v55]);
        if ArcBinary('=',v55,TextValue(#36#0)).V.Truth then begin
          Break;
        end;
        v59.V.Put(Num(0));
        repeat
          ExCheckpoint;
          if ArcBinary('=',v55,TextValue(#99#104#97#114#95#110#117#108#108)).V.Truth then begin
            v58.V.Put(v5);
          end
          else begin
            v58.V.Put(p47([v55]));
            if ArcBinary('=',v58,v5).V.Truth then begin
              H.Call('StdIO.print',[TextValue(#37#45#52#48#115#32#105#115#32#110#111#116#32#100#101#102#92#110),v55]);
              v7.V.Item(v10.V.N).V.Put(v55);
              v8.V.Item(v10.V.N).V.Put(v6);
              v58.V.Put(v10);
              Builtin('INC',[v10]);
            end;
          end;
          if ArcBinary('=',v59,Num(0)).V.Truth then begin
            if ArcBinary('<',v58,v9).V.Truth then begin
              H.Call('StdIO.print',[TextValue(#108#105#110#101#32#37#100#44#32#114#117#108#101#32#102#111#114#32#116#101#114#109#105#110#97#108#32#99#104#97#114#92#110),v57]);
            end;
            v12.V.Item(v13.V.N).V.Put(v8.V.Item(v58.V.N));
            v8.V.Item(v58.V.N).V.Put(v13);
            v11.V.Item(v13.V.N).V.Field('l').V.Put(v58);
          end
          else begin
            v11.V.Item(v13.V.N).V.Field('r').V.Item(ArcBinary('-',v59,Num(1)).V.N).V.Put(v58);
          end;
          Builtin('INC',[v59]);
          H.Call('Strings.GetWord',[v56,v55]);
        until ArcBinary('=',v55,TextValue('')).V.Truth;
        if ArcBinary('<',v59,Num(2)).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#101#114#114#111#114#32#114#117#108#101#44#32#108#105#110#101#32#37#100#92#110),v57]);
          Builtin('HALT',[]);
        end;
        v57.V.Put(ArcBinary('-',v59,Num(1)));
        tmp60 := Builtin('HIGH',[v11.V.Item(v13.V.N).V.Field('r')]).V.N;
        tmp61 := Num(1).V.N;
        while InLoop(v57,tmp60,tmp61) do begin
          ExCheckpoint;
          v11.V.Item(v13.V.N).V.Field('r').V.Item(v57.V.N).V.Put(v5);
          Advance(v57,tmp61);
        end;
        Builtin('INC',[v13]);
      end;
      Builtin('ASSERT',[ArcBinary('>',H.Call('StdIO.GetS',[H.Lookup('StdIO.StdIn'),v56]),Num(0))]);
      Builtin('INC',[v57]);
      H.Call('Strings.Str2',[v56]);
      H.Call('Strings.GetWord',[v56,v55]);
      v14.V.Put(p47([v55]));
      v58.V.Put(v9);
      tmp62 := ArcBinary('-',v10,Num(1)).V.N;
      tmp63 := Num(1).V.N;
      while InLoop(v58,tmp62,tmp63) do begin
        ExCheckpoint;
        if ArcBinary('=',v8.V.Item(v58.V.N),v6).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#37#45#52#48#115#32#110#111#32#114#117#108#101#32#102#111#114#32#116#104#105#115#32#99#104#97#114#92#110),v7.V.Item(v58.V.N)]);
        end;
        Advance(v58,tmp63);
      end;
      H.Call('Terminal.print',[TextValue(#114#101#97#100#58#32#114#117#108#101#115#32#37#100#44#32#99#104#97#114#115#32#37#100#92#110),v13,v10]);
    end;
    function p64(const A: array of ICell): ICell; { FIRST }
    var
      v65: ICell;
      v66: ICell;
      v67: ICell;
      function p68(const A: array of ICell): ICell; { one }
      var
        v69: ICell;
        v70: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v69:=A[0].V.Clone;
        v70:=Scalar('INTEGER');
        if ArcBinary('<',v69,v9).V.Truth then begin
          p25([v66,v69]);
        end
        else begin
          if p22([v69,v67]).V.Truth then begin
            Exit;
          end;
          p25([v67,v69]);
          v70.V.Put(v8.V.Item(v69.V.N));
          repeat
            ExCheckpoint;
            Builtin('ASSERT',[ArcBinary('=',v11.V.Item(v70.V.N).V.Field('l'),v69)]);
            p68([v11.V.Item(v70.V.N).V.Field('r').V.Item(Num(0).V.N)]);
            v70.V.Put(v12.V.Item(v70.V.N));
          until ArcBinary('=',v70,v6).V.Truth;
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v65:=A[0].V.Clone;
      v66:=A[1];
      v67:=ArcVector(Num(0),ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v1,Num(31)),Num(32)),Num(1)),Scalar('BITSET'));
      p31([v67]);
      p31([v66]);
      p68([v65]);
    end;
    function p71(const A: array of ICell): ICell; { EFF }
    var
      v72: ICell;
      v73: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v72:=A[0].V.Clone;
      v73:=A[1];
      p64([v72,v73]);
    end;
    function p74(const A: array of ICell): ICell; { GOTO }
    var
      v75: ICell;
      v76: ICell;
      v77: ICell;
      v87: ICell;
      v88: ICell;
      v89: ICell;
      v90: ICell;
      v91: ICell;
      v92: ICell;
      tmp93: Integer;
      tmp94: Integer;
      function p78(const A: array of ICell): ICell; { insert }
      var
        v79: ICell;
        v80: ICell;
        v81: ICell;
        v82: ICell;
        tmp83: Integer;
        tmp84: Integer;
        tmp85: Integer;
        tmp86: Integer;
      begin
        Result:=nil;
        CheckCount(A,2);
        v79:=A[0].V.Clone;
        v80:=A[1].V.Clone;
        v81:=Scalar('INTEGER');
        v82:=Scalar('INTEGER');
        v81.V.Put(Num(0));
        tmp83 := ArcBinary('-',v76,Num(1)).V.N;
        tmp84 := Num(1).V.N;
        while InLoop(v81,tmp83,tmp84) do begin
          ExCheckpoint;
          if Bool(ArcBinary('=',v75.V.Item(v81.V.N).V.Field('rl'),v79).V.Truth and ArcBinary('=',v75.V.Item(v81.V.N).V.Field('pt'),Num(0)).V.Truth).V.Truth then begin
            v82.V.Put(Num(0));
            tmp85 := Builtin('HIGH',[v80]).V.N;
            tmp86 := Num(1).V.N;
            while InLoop(v82,tmp85,tmp86) do begin
              ExCheckpoint;
              v75.V.Item(v81.V.N).V.Field('u').V.Item(v82.V.N).V.Put(ArcBinary('+',v75.V.Item(v81.V.N).V.Field('u').V.Item(v82.V.N),v80.V.Item(v82.V.N)));
              Advance(v82,tmp86);
            end;
            Exit;
          end;
          Advance(v81,tmp84);
        end;
        v75.V.Item(v76.V.N).V.Field('rl').V.Put(v79);
        v75.V.Item(v76.V.N).V.Field('pt').V.Put(Num(0));
        v75.V.Item(v76.V.N).V.Field('u').V.Put(v80);
        Builtin('INC',[v76]);
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v75:=A[0];
      v76:=A[1];
      v77:=A[2].V.Clone;
      v87:=Scalar('INTEGER');
      v88:=Scalar('INTEGER');
      v89:=Scalar('INTEGER');
      v90:=Scalar('INTEGER');
      v91:=ArcVector(Num(0),ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v1,Num(31)),Num(32)),Num(1)),Scalar('BITSET'));
      v92:=Scalar('INTEGER');
      v90.V.Put(v76);
      v76.V.Put(Num(0));
      v87.V.Put(Num(0));
      tmp93 := ArcBinary('-',v90,Num(1)).V.N;
      tmp94 := Num(1).V.N;
      while InLoop(v87,tmp93,tmp94) do begin
        ExCheckpoint;
        if ArcBinary('=',v11.V.Item(v75.V.Item(v87.V.N).V.Field('rl').V.N).V.Field('r').V.Item(v75.V.Item(v87.V.N).V.Field('pt').V.N),v77).V.Truth then begin
          v75.V.Item(v76.V.N).V.Put(v75.V.Item(v87.V.N));
          Builtin('INC',[v75.V.Item(v76.V.N).V.Field('pt')]);
          Builtin('INC',[v76]);
        end;
        Advance(v87,tmp94);
      end;
      v87.V.Put(Num(0));
      while ArcBinary('<',v87,v76).V.Truth do begin
        ExCheckpoint;
        v89.V.Put(v11.V.Item(v75.V.Item(v87.V.N).V.Field('rl').V.N).V.Field('r').V.Item(v75.V.Item(v87.V.N).V.Field('pt').V.N));
        if ArcBinary('>=',v89,v9).V.Truth then begin
          v88.V.Put(v11.V.Item(v75.V.Item(v87.V.N).V.Field('rl').V.N).V.Field('r').V.Item(ArcBinary('+',v75.V.Item(v87.V.N).V.Field('pt'),Num(1)).V.N));
          if ArcBinary('=',v88,v5).V.Truth then begin
            v91.V.Put(v75.V.Item(v87.V.N).V.Field('u'));
          end
          else begin
            p64([v88,v91]);
          end;
          v92.V.Put(v8.V.Item(v89.V.N));
          repeat
            ExCheckpoint;
            Builtin('ASSERT',[ArcBinary('=',v11.V.Item(v92.V.N).V.Field('l'),v89)]);
            p78([v92,v91]);
            v92.V.Put(v12.V.Item(v92.V.N));
          until ArcBinary('=',v92,v6).V.Truth;
        end;
        Builtin('INC',[v87]);
      end;
    end;
    function p95(const A: array of ICell): ICell; { print_situation }
    var
      v96: ICell;
      v97: ICell;
      v98: ICell;
      tmp99: Integer;
      tmp100: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v96:=A[0].V.Clone;
      v97:=Scalar('INTEGER');
      v98:=Scalar('INTEGER');
      H.Call('StdIO.print',[TextValue(#91#32#37#115#32#58#58#61),v7.V.Item(v11.V.Item(v96.V.Field('rl').V.N).V.Field('l').V.N)]);
      v97.V.Put(Num(0));
      while ArcBinary('#',v11.V.Item(v96.V.Field('rl').V.N).V.Field('r').V.Item(v97.V.N),v5).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v97,v96.V.Field('pt')).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#32#46)]);
        end;
        H.Call('StdIO.print',[TextValue(#32#37#115),v7.V.Item(v11.V.Item(v96.V.Field('rl').V.N).V.Field('r').V.Item(v97.V.N).V.N)]);
        Builtin('INC',[v97]);
      end;
      if ArcBinary('=',v97,v96.V.Field('pt')).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#32#46)]);
      end;
      H.Call('StdIO.print',[TextValue(#59)]);
      v98.V.Put(Num(0));
      tmp99 := ArcBinary('-',v10,Num(1)).V.N;
      tmp100 := Num(1).V.N;
      while InLoop(v98,tmp99,tmp100) do begin
        ExCheckpoint;
        if p22([v98,v96.V.Field('u')]).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#32#37#115),v7.V.Item(v98.V.N)]);
        end;
        Advance(v98,tmp100);
      end;
      H.Call('StdIO.print',[TextValue(#32#93#92#110)]);
    end;
    function p101(const A: array of ICell): ICell; { situations_for_chain }
    var
      v102: ICell;
      v103: ICell;
      v104: ICell;
      v105: ICell;
      v115: ICell;
      v116: ICell;
      v117: ICell;
      v118: ICell;
      v119: ICell;
      v120: ICell;
      v121: ICell;
      tmp122: ICell;
      function p106(const A: array of ICell): ICell; { insert }
      var
        v107: ICell;
        v108: ICell;
        v109: ICell;
        v110: ICell;
        tmp111: Integer;
        tmp112: Integer;
        tmp113: Integer;
        tmp114: Integer;
      begin
        Result:=nil;
        CheckCount(A,2);
        v107:=A[0].V.Clone;
        v108:=A[1].V.Clone;
        v109:=Scalar('INTEGER');
        v110:=Scalar('INTEGER');
        v109.V.Put(Num(0));
        tmp111 := ArcBinary('-',v105,Num(1)).V.N;
        tmp112 := Num(1).V.N;
        while InLoop(v109,tmp111,tmp112) do begin
          ExCheckpoint;
          if Bool(ArcBinary('=',v104.V.Item(v109.V.N).V.Field('rl'),v107).V.Truth and ArcBinary('=',v104.V.Item(v109.V.N).V.Field('pt'),Num(0)).V.Truth).V.Truth then begin
            v110.V.Put(Num(0));
            tmp113 := Builtin('HIGH',[v108]).V.N;
            tmp114 := Num(1).V.N;
            while InLoop(v110,tmp113,tmp114) do begin
              ExCheckpoint;
              v104.V.Item(v109.V.N).V.Field('u').V.Item(v110.V.N).V.Put(ArcBinary('+',v104.V.Item(v109.V.N).V.Field('u').V.Item(v110.V.N),v108.V.Item(v110.V.N)));
              Advance(v110,tmp114);
            end;
            Exit;
          end;
          Advance(v109,tmp112);
        end;
        v104.V.Item(v105.V.N).V.Field('rl').V.Put(v107);
        v104.V.Item(v105.V.N).V.Field('pt').V.Put(Num(0));
        v104.V.Item(v105.V.N).V.Field('u').V.Put(v108);
        Builtin('INC',[v105]);
      end;
    begin
      Result:=nil;
      CheckCount(A,4);
      v102:=A[0].V.Clone;
      v103:=A[1].V.Clone;
      v104:=A[2];
      v105:=A[3];
      v115:=Scalar('INTEGER');
      v116:=Scalar('INTEGER');
      v117:=Scalar('INTEGER');
      v118:=ArcVector(Num(0),ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v1,Num(31)),Num(32)),Num(1)),Scalar('BITSET'));
      v119:=Scalar('INTEGER');
      v120:=Scalar('INTEGER');
      v121:=Scalar('INTEGER');
      v105.V.Put(Num(0));
      if ArcBinary('=',v103,Num(0)).V.Truth then begin
        v115.V.Put(v8.V.Item(v14.V.N));
        while ArcBinary('#',v115,v6).V.Truth do begin
          ExCheckpoint;
          tmp122:=v104.V.Item(v105.V.N);
          ArcField(H,[tmp122],'rl','lrk.rl').V.Put(v115);
          ArcField(H,[tmp122],'pt','lrk.pt').V.Put(Num(0));
          p31([ArcField(H,[tmp122],'u','lrk.u')]);
          ArcField(H,[tmp122],'u','lrk.u').V.Item(Num(0).V.N).V.Put(AddRange(Scalar('BITSET'),Num(0),nil));
          Builtin('INC',[v105]);
          v115.V.Put(v12.V.Item(v115.V.N));
        end;
        v119.V.Put(Num(0));
        while ArcBinary('<',v119,v105).V.Truth do begin
          ExCheckpoint;
          v116.V.Put(v11.V.Item(v104.V.Item(v119.V.N).V.Field('rl').V.N).V.Field('r').V.Item(Num(0).V.N));
          if ArcBinary('>=',v116,v9).V.Truth then begin
            v117.V.Put(v11.V.Item(v104.V.Item(v119.V.N).V.Field('rl').V.N).V.Field('r').V.Item(Num(1).V.N));
            if ArcBinary('=',v117,v5).V.Truth then begin
              v118.V.Put(v104.V.Item(v119.V.N).V.Field('u'));
            end
            else begin
              p64([v117,v118]);
            end;
            v115.V.Put(v8.V.Item(v116.V.N));
            repeat
              ExCheckpoint;
              Builtin('ASSERT',[ArcBinary('=',v11.V.Item(v115.V.N).V.Field('l'),v116)]);
              p106([v115,v118]);
              v115.V.Put(v12.V.Item(v115.V.N));
            until ArcBinary('=',v115,v6).V.Truth;
          end;
          Builtin('INC',[v119]);
        end;
      end
      else begin
        p101([v102,ArcBinary('-',v103,Num(1)),v104,v105]);
        p74([v104,v105,v102.V.Item(ArcBinary('-',v103,Num(1)).V.N)]);
      end;
    end;
    function p123(const A: array of ICell): ICell; { check_situation_set }
    var
      v124: ICell;
      v125: ICell;
      v126: ICell;
      v127: ICell;
      v128: ICell;
      v129: ICell;
      tmp130: Integer;
      tmp131: Integer;
      tmp132: Integer;
      tmp133: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v124:=A[0];
      v125:=A[1].V.Clone;
      v126:=Scalar('INTEGER');
      v127:=Scalar('INTEGER');
      v128:=Scalar('INTEGER');
      v129:=ArcVector(Num(0),ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v1,Num(31)),Num(32)),Num(1)),Scalar('BITSET'));
      v126.V.Put(Num(0));
      tmp130 := ArcBinary('-',v125,Num(1)).V.N;
      tmp131 := Num(1).V.N;
      while InLoop(v126,tmp130,tmp131) do begin
        ExCheckpoint;
        v127.V.Put(ArcBinary('+',v126,Num(1)));
        tmp132 := ArcBinary('-',v125,Num(1)).V.N;
        tmp133 := Num(1).V.N;
        while InLoop(v127,tmp132,tmp133) do begin
          ExCheckpoint;
          if ArcBinary('=',v11.V.Item(v124.V.Item(v126.V.N).V.Field('rl').V.N).V.Field('r').V.Item(v124.V.Item(v126.V.N).V.Field('pt').V.N),v5).V.Truth then begin
            if ArcBinary('=',v11.V.Item(v124.V.Item(v127.V.N).V.Field('rl').V.N).V.Field('r').V.Item(v124.V.Item(v127.V.N).V.Field('pt').V.N),v5).V.Truth then begin
              v129.V.Put(v124.V.Item(v127.V.N).V.Field('u'));
            end
            else begin
              p64([v11.V.Item(v124.V.Item(v127.V.N).V.Field('rl').V.N).V.Field('r').V.Item(v124.V.Item(v127.V.N).V.Field('pt').V.N),v129]);
            end;
            if ArcUnary('NOT',p36([v124.V.Item(v126.V.N).V.Field('u'),v129])).V.Truth then begin
              H.Call('StdIO.print',[TextValue(#45#45#45#45#45#32#78#79#84#32#76#82#40#49#41#32#45#45#45#45#45#92#110)]);
              p95([v124.V.Item(v126.V.N)]);
              p95([v124.V.Item(v127.V.N)]);
              Exit;
            end;
          end
          else
          if ArcBinary('=',v11.V.Item(v124.V.Item(v127.V.N).V.Field('rl').V.N).V.Field('r').V.Item(v124.V.Item(v127.V.N).V.Field('pt').V.N),v5).V.Truth then begin
            if ArcBinary('=',v11.V.Item(v124.V.Item(v126.V.N).V.Field('rl').V.N).V.Field('r').V.Item(v124.V.Item(v126.V.N).V.Field('pt').V.N),v5).V.Truth then begin
              v129.V.Put(v124.V.Item(v126.V.N).V.Field('u'));
            end
            else begin
              p64([v11.V.Item(v124.V.Item(v126.V.N).V.Field('rl').V.N).V.Field('r').V.Item(v124.V.Item(v126.V.N).V.Field('pt').V.N),v129]);
            end;
            if ArcUnary('NOT',p36([v124.V.Item(v127.V.N).V.Field('u'),v129])).V.Truth then begin
              H.Call('StdIO.print',[TextValue(#45#45#45#45#45#32#78#79#84#32#76#82#40#49#41#32#45#45#45#45#45#92#110)]);
              p95([v124.V.Item(v127.V.N)]);
              p95([v124.V.Item(v126.V.N)]);
              Exit;
            end;
          end;
          Advance(v127,tmp133);
        end;
        Advance(v126,tmp131);
      end;
    end;
    function p134(const A: array of ICell): ICell; { situation_system }
    var
      v135: ICell;
      v136: ICell;
      v157: ICell;
      v158: ICell;
      v159: ICell;
      v160: ICell;
      tmp161: Integer;
      tmp162: Integer;
      function p137(const A: array of ICell): ICell; { set_equ }
      var
        v138: ICell;
        v139: ICell;
        v140: ICell;
        tmp141: Integer;
        tmp142: Integer;
      begin
        Result:=nil;
        CheckCount(A,2);
        v138:=A[0].V.Clone;
        v139:=A[1].V.Clone;
        v140:=Scalar('INTEGER');
        v140.V.Put(Num(0));
        tmp141 := Builtin('HIGH',[v138]).V.N;
        tmp142 := Num(1).V.N;
        while InLoop(v140,tmp141,tmp142) do begin
          ExCheckpoint;
          if ArcBinary('#',v138.V.Item(v140.V.N),v139.V.Item(v140.V.N)).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
          Advance(v140,tmp142);
        end;
        Exit(Bool(True).V.Clone);
      end;
      function p143(const A: array of ICell): ICell; { st_in }
      var
        v144: ICell;
        v145: ICell;
        tmp146: Integer;
        tmp147: Integer;
      begin
        Result:=nil;
        CheckCount(A,1);
        v144:=A[0];
        v145:=Scalar('INTEGER');
        v145.V.Put(Num(0));
        tmp146 := ArcBinary('-',v136,Num(1)).V.N;
        tmp147 := Num(1).V.N;
        while InLoop(v145,tmp146,tmp147) do begin
          ExCheckpoint;
          if Bool(ArcBinary('=',v144.V.Field('rl'),v135.V.Item(v145.V.N).V.Field('rl')).V.Truth and ArcBinary('=',v144.V.Field('pt'),v135.V.Item(v145.V.N).V.Field('pt')).V.Truth).V.Truth then begin
            Exit(p137([v144.V.Field('u'),v135.V.Item(v145.V.N).V.Field('u')]).V.Clone);
          end;
          Advance(v145,tmp147);
        end;
        Exit(Bool(False).V.Clone);
      end;
      function p148(const A: array of ICell): ICell; { equ }
      var
        v149: ICell;
        v150: ICell;
        tmp151: Integer;
        tmp152: Integer;
      begin
        Result:=nil;
        CheckCount(A,1);
        v149:=A[0].V.Clone;
        v150:=Scalar('INTEGER');
        v150.V.Put(Num(0));
        tmp151 := ArcBinary('-',v16.V.Item(v149.V.N),Num(1)).V.N;
        tmp152 := Num(1).V.N;
        while InLoop(v150,tmp151,tmp152) do begin
          ExCheckpoint;
          if ArcUnary('NOT',p143([v15.V.Item(v149.V.N).V.Deref.V.Item(v150.V.N)])).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
          Advance(v150,tmp152);
        end;
        Exit(Bool(True).V.Clone);
      end;
      function p153(const A: array of ICell): ICell; { exist }
      var
        v154: ICell;
        tmp155: Integer;
        tmp156: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v154:=Scalar('INTEGER');
        v154.V.Put(Num(0));
        tmp155 := ArcBinary('-',v17,Num(1)).V.N;
        tmp156 := Num(1).V.N;
        while InLoop(v154,tmp155,tmp156) do begin
          ExCheckpoint;
          if Bool(ArcBinary('=',v16.V.Item(v154.V.N),v136).V.Truth and p148([v154]).V.Truth).V.Truth then begin
            Exit(Bool(True).V.Clone);
          end;
          Advance(v154,tmp156);
        end;
        Exit(Bool(False).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v135:=ArcVector(Num(0),Num(599),ArcRecord(['rl','pt','u'],[Scalar('INTEGER'),Scalar('INTEGER'),ArcVector(Num(0),ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v1,Num(31)),Num(32)),Num(1)),Scalar('BITSET'))]));
      v136:=Scalar('INTEGER');
      v157:=Scalar('INTEGER');
      v158:=ArcVector(Num(0),Num(11),Scalar('INTEGER'));
      v159:=Scalar('INTEGER');
      v160:=Scalar('INTEGER');
      p101([v158,Num(0),v135,v136]);
      p123([v135,v136]);
      H.Call('Heap.ALLOCATE',[v15.V.Item(Num(0).V.N),ArcBinary('*',Builtin('SIZE',[ArcRecord(['rl','pt','u'],[Scalar('INTEGER'),Scalar('INTEGER'),ArcVector(Num(0),ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v1,Num(31)),Num(32)),Num(1)),Scalar('BITSET'))])]),v136)]);
      p18([v15.V.Item(Num(0).V.N),Builtin('ADR',[v135]),ArcBinary('*',Builtin('SIZE',[ArcRecord(['rl','pt','u'],[Scalar('INTEGER'),Scalar('INTEGER'),ArcVector(Num(0),ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v1,Num(31)),Num(32)),Num(1)),Scalar('BITSET'))])]),v136)]);
      v16.V.Item(Num(0).V.N).V.Put(v136);
      v17.V.Put(Num(1));
      H.Call('StdIO.print',[TextValue(#115#105#116#117#97#116#105#111#110#32#115#101#116#32#37#52#100#32#40#37#52#100#41#92#110),Num(0),v136]);
      v159.V.Put(Num(0));
      while ArcBinary('<',v159,v17).V.Truth do begin
        ExCheckpoint;
        v157.V.Put(Num(1));
        tmp161 := ArcBinary('-',v10,Num(1)).V.N;
        tmp162 := Num(1).V.N;
        while InLoop(v157,tmp161,tmp162) do begin
          ExCheckpoint;
          p18([Builtin('ADR',[v135]),v15.V.Item(v159.V.N),ArcBinary('*',Builtin('SIZE',[ArcRecord(['rl','pt','u'],[Scalar('INTEGER'),Scalar('INTEGER'),ArcVector(Num(0),ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v1,Num(31)),Num(32)),Num(1)),Scalar('BITSET'))])]),v16.V.Item(v159.V.N))]);
          v136.V.Put(v16.V.Item(v159.V.N));
          p74([v135,v136,v157]);
          if Bool(ArcBinary('>',v136,Num(0)).V.Truth and ArcUnary('NOT',p153([])).V.Truth).V.Truth then begin
            p123([v135,v136]);
            H.Call('Heap.ALLOCATE',[v15.V.Item(v17.V.N),ArcBinary('*',Builtin('SIZE',[ArcRecord(['rl','pt','u'],[Scalar('INTEGER'),Scalar('INTEGER'),ArcVector(Num(0),ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v1,Num(31)),Num(32)),Num(1)),Scalar('BITSET'))])]),v136)]);
            p18([v15.V.Item(v17.V.N),Builtin('ADR',[v135]),ArcBinary('*',Builtin('SIZE',[ArcRecord(['rl','pt','u'],[Scalar('INTEGER'),Scalar('INTEGER'),ArcVector(Num(0),ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v1,Num(31)),Num(32)),Num(1)),Scalar('BITSET'))])]),v136)]);
            v16.V.Item(v17.V.N).V.Put(v136);
            H.Call('StdIO.print',[TextValue(#115#105#116#117#97#116#105#111#110#32#115#101#116#32#37#52#100#32#40#37#52#100#41#44#32#109#97#114#107#32#37#100#92#110),v17,v136,v159]);
            Builtin('INC',[v17]);
          end;
          Advance(v157,tmp162);
        end;
        Builtin('INC',[v159]);
      end;
    end;
    function p163(const A: array of ICell): ICell; { print_situations }
    var
      v164: ICell;
      v165: ICell;
      tmp166: Integer;
      tmp167: Integer;
      tmp168: Integer;
      tmp169: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v164:=Scalar('INTEGER');
      v165:=Scalar('INTEGER');
      v165.V.Put(Num(0));
      tmp166 := ArcBinary('-',v17,Num(1)).V.N;
      tmp167 := Num(1).V.N;
      while InLoop(v165,tmp166,tmp167) do begin
        ExCheckpoint;
        H.Call('StdIO.print',[TextValue(#45#45#45#45#45#32#37#53#100#32#45#45#45#45#45#45#92#110),v165]);
        v164.V.Put(Num(0));
        tmp168 := ArcBinary('-',v16.V.Item(v165.V.N),Num(1)).V.N;
        tmp169 := Num(1).V.N;
        while InLoop(v164,tmp168,tmp169) do begin
          ExCheckpoint;
          p95([v15.V.Item(v165.V.N).V.Deref.V.Item(v164.V.N)]);
          Advance(v164,tmp169);
        end;
        Advance(v165,tmp167);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(320);
    v2:=Num(500);
    v3:=ArcBinary('MOD',ArcBinary('-',v1,Num(1)),Num(256));
    v4:=ArcBinary('DIV',ArcBinary('-',v1,Num(1)),Num(256));
    v5:=Num(0);
    v6:=Num(0);
    v7:=ArcVector(Num(0),H.Lookup('lrk.HIGH.char'),ArcVector(Num(0),Num(63),Scalar('CHAR')));
    v8:=ArcVector(Num(0),H.Lookup('lrk.HIGH.char'),Scalar('INTEGER'));
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=ArcVector(Num(0),H.Lookup('lrk.HIGH.rule_ref'),ArcRecord(['l','r'],[Scalar('INTEGER'),ArcVector(Num(0),Num(11),Scalar('INTEGER'))]));
    v12:=ArcVector(Num(0),H.Lookup('lrk.HIGH.rule_ref'),Scalar('INTEGER'));
    v13:=Scalar('INTEGER');
    v14:=Scalar('INTEGER');
    v15:=ArcVector(Num(0),Num(3999),Scalar('ADDRESS'));
    v16:=ArcVector(Num(0),Num(3999),Scalar('INTEGER'));
    v17:=Scalar('INTEGER');
    v170:=Scalar('INTEGER');
    v171:=Scalar('INTEGER');
    v172:=ArcVector(Num(0),Num(999),ArcRecord(['rl','pt','u'],[Scalar('INTEGER'),Scalar('INTEGER'),ArcVector(Num(0),ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v1,Num(31)),Num(32)),Num(1)),Scalar('BITSET'))]));
    v173:=Scalar('INTEGER');
    v174:=ArcVector(Num(0),Num(11),Scalar('INTEGER'));
    v10.V.Put(Num(1));
    v9.V.Put(Num(1));
    v13.V.Put(Num(1));
    v7.V.Item(v5.V.N).V.Put(TextValue(#99#104#97#114#95#110#117#108#108));
    v170.V.Put(Num(1));
    tmp175 := Builtin('HIGH',[v7]).V.N;
    tmp176 := Num(1).V.N;
    while InLoop(v170,tmp175,tmp176) do begin
      ExCheckpoint;
      v7.V.Item(v170.V.N).V.Put(TextValue(#117#110#100#101#102#95#99#104#97#114));
      Advance(v170,tmp176);
    end;
    v11.V.Item(Num(0).V.N).V.Field('l').V.Put(v5);
    v171.V.Put(Num(0));
    tmp177 := Builtin('HIGH',[v11.V.Item(Num(0).V.N).V.Field('r')]).V.N;
    tmp178 := Num(1).V.N;
    while InLoop(v171,tmp177,tmp178) do begin
      ExCheckpoint;
      v11.V.Item(Num(0).V.N).V.Field('r').V.Item(v171.V.N).V.Put(v5);
      Advance(v171,tmp178);
    end;
    p54([]);
    p134([]);
    p163([]);
    if Entry='move' then Exit(p18(Args));
    if Entry='inl' then Exit(p22(Args));
    if Entry='incl' then Exit(p25(Args));
    if Entry='excl' then Exit(p28(Args));
    if Entry='set_zero' then Exit(p31(Args));
    if Entry='and_not' then Exit(p36(Args));
    if Entry='print_set' then Exit(p42(Args));
    if Entry='find' then Exit(p47(Args));
    if Entry='print_rule' then Exit(p51(Args));
    if Entry='read' then Exit(p54(Args));
    if Entry='FIRST' then Exit(p64(Args));
    if Entry='EFF' then Exit(p71(Args));
    if Entry='GOTO' then Exit(p74(Args));
    if Entry='print_situation' then Exit(p95(Args));
    if Entry='situations_for_chain' then Exit(p101(Args));
    if Entry='check_situation_set' then Exit(p123(Args));
    if Entry='situation_system' then Exit(p134(Args));
    if Entry='print_situations' then Exit(p163(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Heap.ALLOCATE']);
  H.Require(['StdIO.GetS']);
  H.Require(['StdIO.StdIn']);
  H.Require(['StdIO.print']);
  H.Require(['Strings.GetWord']);
  H.Require(['Strings.Str2']);
  H.Require(['Terminal.print']);
  H.Require(['lrk.CODE.excl.edcc1519c8']);
  H.Require(['lrk.CODE.incl.c2ed412875']);
  H.Require(['lrk.CODE.inl.0f80363ded']);
  H.Require(['lrk.HIGH.char']);
  H.Require(['lrk.HIGH.rule_ref']);
  Result:=Main([]);
end;
end.
