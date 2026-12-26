unit pedScreen;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { pedScreen }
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
    v83: ICell;
    v84: ICell;
    v93: ICell;
    v94: ICell;
    v95: ICell;
    v96: ICell;
    v164: ICell;
    tmp165: Integer;
    tmp166: Integer;
    function p44(const A: array of ICell): ICell; { CursorOFF }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('IN',Num(1),v40).V.Truth then begin
        Exit;
      end;
      Builtin('INCL',[v40,Num(1)]);
      H.Call('VIDEO.mode',[H.Lookup('VIDEO.com')]);
      H.Call('VIDEO.color',[Num(3)]);
      if Bool(ArcBinary('#',v35,v36).V.Truth or ArcBinary('#',v37,v38).V.Truth).V.Truth then begin
        H.Call('VIDEO.vect',[v35,v37,v36,v38]);
      end;
      H.Call('VIDEO.cursor',[v36,v38,v12]);
    end;
    function p45(const A: array of ICell): ICell; { RefCursor }
    var
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v46:=Scalar('INTEGER');
      v47:=Scalar('INTEGER');
      v48:=Scalar('INTEGER');
      v49:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v22]);
      v46.V.Put(ArcBinary('DIV',ArcBinary('-',v23,v33),v31));
      v48.V.Put(ArcBinary('DIV',ArcBinary('-',v24,v33),v31));
      v47.V.Put(ArcBinary('DIV',ArcBinary('-',v25,v34),v32));
      v49.V.Put(ArcBinary('DIV',ArcBinary('-',v26,v34),v32));
      Builtin('EXCL',[v39,Num(1)]);
      H.Call('Scheduler.ExitGate',[v22]);
      if Bool(Bool(Bool(ArcBinary('#',v46,v35).V.Truth or ArcBinary('#',v48,v36).V.Truth).V.Truth or ArcBinary('#',v47,v37).V.Truth).V.Truth or ArcBinary('#',v49,v38).V.Truth).V.Truth then begin
        p44([]);
      end;
      if ArcBinary('#',ArcBinary('*',AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(0),nil),Num(4),nil),v39),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      if ArcBinary('IN',Num(1),v40).V.Truth then begin
        v35.V.Put(v46);
        v36.V.Put(v48);
        v37.V.Put(v47);
        v38.V.Put(v49);
        Builtin('EXCL',[v40,Num(1)]);
        H.Call('VIDEO.mode',[H.Lookup('VIDEO.com')]);
        H.Call('VIDEO.color',[Num(3)]);
        if Bool(ArcBinary('#',v35,v36).V.Truth or ArcBinary('#',v37,v38).V.Truth).V.Truth then begin
          H.Call('VIDEO.vect',[v35,v37,v36,v38]);
        end;
        H.Call('VIDEO.cursor',[v36,v38,v12]);
      end;
    end;
    function p50(const A: array of ICell): ICell; { line }
    var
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
      function p75(const A: array of ICell): ICell; { SQRT }
      var
        v76: ICell;
        v77: ICell;
        v78: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v76:=A[0].V.Clone;
        v77:=Scalar('INTEGER');
        v78:=Scalar('INTEGER');
        if ArcBinary('<',v76,Num(0)).V.Truth then begin
          Exit(p75([ArcUnary('-',v76)]).V.Clone);
        end;
        if ArcBinary('<',v76,Num(2)).V.Truth then begin
          Exit(v76.V.Clone);
        end;
        v77.V.Put(Num(1));
        v78.V.Put(v76);
        repeat
          ExCheckpoint;
          v78.V.Put(ArcBinary('DIV',ArcBinary('+',v77,v78),Num(2)));
          v77.V.Put(ArcBinary('DIV',v76,v78));
        until ArcBinary('>=',v77,v78).V.Truth;
        Exit(v78.V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,5);
      v51:=A[0].V.Clone;
      v52:=A[1].V.Clone;
      v53:=A[2].V.Clone;
      v54:=A[3].V.Clone;
      v55:=A[4].V.Clone;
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
      if ArcBinary('<=',v55,Num(0)).V.Truth then begin
        Exit;
      end;
      v61.V.Put(ArcBinary('DIV',v55,Num(2)));
      v74.V.Put(H.Lookup('VIDEO.clipW'));
      v73.V.Put(H.Lookup('VIDEO.clipE'));
      v71.V.Put(H.Lookup('VIDEO.clipS'));
      v72.V.Put(H.Lookup('VIDEO.clipN'));
      if Bool(Bool(ArcBinary('<',v51,v74).V.Truth and ArcBinary('<',v53,v74).V.Truth).V.Truth or Bool(ArcBinary('<',v52,v71).V.Truth and ArcBinary('<',v54,v71).V.Truth).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(Bool(ArcBinary('>',v51,v73).V.Truth and ArcBinary('>',v53,v73).V.Truth).V.Truth or Bool(ArcBinary('>',v52,v72).V.Truth and ArcBinary('>',v54,v72).V.Truth).V.Truth).V.Truth then begin
        Exit;
      end;
      if ArcBinary('<=',v61,Num(2)).V.Truth then begin
        H.Call('VIDEO.vect',[v51,v52,v53,v54]);
        if ArcBinary('=',v61,Num(2)).V.Truth then begin
          if ArcBinary('=',v51,v53).V.Truth then begin
            H.Call('VIDEO.vect',[ArcBinary('+',v51,Num(1)),v52,ArcBinary('+',v53,Num(1)),v54]);
          end
          else
          if ArcBinary('=',v52,v54).V.Truth then begin
            H.Call('VIDEO.vect',[v51,ArcBinary('+',v52,Num(1)),v53,ArcBinary('+',v54,Num(1))]);
          end
          else begin
            H.Call('VIDEO.vect',[ArcBinary('+',v51,Num(1)),ArcBinary('+',v52,Num(1)),ArcBinary('+',v53,Num(1)),ArcBinary('+',v54,Num(1))]);
          end;
        end;
        Exit;
      end;
      if Builtin('ODD',[v61]).V.Truth then begin
      end
      else begin
        Builtin('INC',[v61]);
      end;
      v56.V.Put(ArcBinary('-',v53,v51));
      v57.V.Put(ArcBinary('-',v54,v52));
      if ArcBinary('=',v56,Num(0)).V.Truth then begin
        v58.V.Put(Builtin('ABS',[v57]));
      end
      else
      if ArcBinary('=',v57,Num(0)).V.Truth then begin
        v58.V.Put(Builtin('ABS',[v56]));
      end
      else begin
        v58.V.Put(p75([ArcBinary('+',ArcBinary('*',v56,v56),ArcBinary('*',v57,v57))]));
      end;
      if ArcBinary('=',v58,Num(0)).V.Truth then begin
        Exit;
      end;
      v59.V.Put(ArcBinary('DIV',ArcBinary('DIV',ArcBinary('*',v57,v61),v58),Num(2)));
      v60.V.Put(ArcBinary('DIV',ArcBinary('*',ArcBinary('DIV',ArcBinary('DIV',ArcBinary('*',v56,v61),v58),Num(2)),H.Lookup('VIDEO.dotszX')),H.Lookup('VIDEO.dotszY')));
      if Bool(ArcBinary('=',v59,Num(0)).V.Truth and ArcBinary('=',v60,Num(0)).V.Truth).V.Truth then begin
        H.Call('VIDEO.vect',[v51,v52,v53,v54]);
        Exit;
      end;
      v63.V.Put(ArcBinary('-',v51,v59));
      v64.V.Put(ArcBinary('+',v51,v59));
      v67.V.Put(ArcBinary('+',v52,v60));
      v68.V.Put(ArcBinary('-',v52,v60));
      v65.V.Put(ArcBinary('-',v53,v59));
      v66.V.Put(ArcBinary('+',v53,v59));
      v69.V.Put(ArcBinary('+',v54,v60));
      v70.V.Put(ArcBinary('-',v54,v60));
      v62.V.Put(ArcBinary('DIV',v61,Num(2)));
      H.Call('VIDEO.vect',[v63,v67,v65,v69]);
      H.Call('VIDEO.circ',[v53,v54,v62]);
      H.Call('VIDEO.vect',[v66,v70,v64,v68]);
      H.Call('VIDEO.circ',[v51,v52,v62]);
    end;
    function p79(const A: array of ICell): ICell; { DoConductor }
    var
      v80: ICell;
      v81: ICell;
      v82: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v80:=Scalar('INTEGER');
      v81:=Scalar('INTEGER');
      v82:=Scalar('INTEGER');
      if Bool(ArcBinary('=',v1,v2).V.Truth and ArcBinary('=',v3,v4).V.Truth).V.Truth then begin
        v80.V.Put(ArcBinary('DIV',ArcBinary('-',v1,v33),v31));
        v81.V.Put(ArcBinary('DIV',ArcBinary('-',v3,v34),v32));
        v82.V.Put(ArcBinary('DIV',v5,v31));
        H.Call('VIDEO.color',[CastTo(Scalar('INTEGER'),v6)]);
        if ArcBinary('<=',v82,Num(2)).V.Truth then begin
          H.Call('VIDEO.dot',[v80,v81]);
        end
        else begin
          H.Call('VIDEO.circ',[v80,v81,v82]);
        end;
      end
      else begin
        H.Call('VIDEO.color',[CastTo(Scalar('INTEGER'),v6)]);
        p50([ArcBinary('DIV',ArcBinary('-',v1,v33),v31),ArcBinary('DIV',ArcBinary('-',v3,v34),v32),ArcBinary('DIV',ArcBinary('-',v2,v33),v31),ArcBinary('DIV',ArcBinary('-',v4,v34),v32),ArcBinary('DIV',ArcBinary('*',v5,Num(4)),v31)]);
      end;
      v41.V.Put(Bool(v41.V.Truth or ArcBinary('#',ArcBinary('*',AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(4),nil),v39),Scalar('BITSET')).V.Truth));
    end;
    function p85(const A: array of ICell): ICell; { UnPackSeg }
    var
      v86: ICell;
      tmp87: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v86:=A[0].V.Clone;
      tmp87:=v86;
      if ArcBinary('=',ArcField(H,[tmp87],'c','VIDEO.c'),Num(0)).V.Truth then begin
        v9.V.Put(Bool(True));
        Exit;
      end;
      v5.V.Put(CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('<<',ArcField(H,[tmp87],'c','VIDEO.c'),Num(12))),AddRange(Scalar('BITSET'),Num(0),Num(11)))));
      if ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),ArcField(H,[tmp87],'c','VIDEO.c'))).V.Truth then begin
        v1.V.Put(ArcBinary('+',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcField(H,[tmp87],'a','VIDEO.a')),v84)),v5));
        v3.V.Put(ArcBinary('+',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp87],'a','VIDEO.a'),Num(16))),v84)),v5));
        v2.V.Put(ArcBinary('-',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcField(H,[tmp87],'b','VIDEO.b')),v84)),v5));
        v4.V.Put(ArcBinary('-',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp87],'b','VIDEO.b'),Num(16))),v84)),v5));
      end
      else begin
        v1.V.Put(ArcBinary('+',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcField(H,[tmp87],'a','VIDEO.a')),v84)),v5));
        v4.V.Put(ArcBinary('+',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp87],'a','VIDEO.a'),Num(16))),v84)),v5));
        v2.V.Put(ArcBinary('-',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcField(H,[tmp87],'b','VIDEO.b')),v84)),v5));
        v3.V.Put(ArcBinary('-',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp87],'b','VIDEO.b'),Num(16))),v84)),v5));
      end;
      v6.V.Put(ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp87],'c','VIDEO.c'),Num(12))),AddRange(Scalar('BITSET'),Num(0),Num(7))));
      v7.V.Put(ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),ArcField(H,[tmp87],'c','VIDEO.c'))));
      v9.V.Put(Bool(False));
    end;
    function p88(const A: array of ICell): ICell; { StartConductor }
    var
      v89: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v89:=A[0].V.Clone;
      v11.V.Put(v89);
      v83.V.Put(v89.V.Deref.V.Field('cu'));
      v10.V.Put(ArcUnary('-',Num(1)));
      v8.V.Put(Bool(False));
      while True do begin
        ExCheckpoint;
        if v8.V.Truth then begin
          Exit;
        end;
        Builtin('INC',[v10]);
        if Bool(ArcBinary('=',v83,Scalar('ADDRESS')).V.Truth or ArcBinary('>=',v10,v11.V.Deref.V.Field('cno')).V.Truth).V.Truth then begin
          v8.V.Put(Bool(True));
          v9.V.Put(Bool(True));
        end
        else begin
          v8.V.Put(Bool(False));
          p85([v83.V.Deref.V.Item(v10.V.N)]);
        end;
        if ArcUnary('NOT',v9).V.Truth then begin
          Exit;
        end;
      end;
    end;
    function p90(const A: array of ICell): ICell; { FindConductor }
    var
      v91: ICell;
      v92: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v91:=A[0].V.Clone;
      v92:=Scalar('CARDINAL');
      v10.V.Put(v91);
      if Bool(ArcBinary('=',v83,Scalar('ADDRESS')).V.Truth or ArcBinary('>=',v10,v11.V.Deref.V.Field('cno')).V.Truth).V.Truth then begin
        v8.V.Put(Bool(True));
        v9.V.Put(Bool(True));
      end
      else begin
        v8.V.Put(Bool(False));
        p85([v83.V.Deref.V.Item(v10.V.N)]);
      end;
    end;
    function p97(const A: array of ICell): ICell; { DoInBox }
    var
      v98: ICell;
      v99: ICell;
      v100: ICell;
      v101: ICell;
      v102: ICell;
      v103: ICell;
      v104: ICell;
      tmp105: Integer;
      tmp106: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v98:=Scalar('INTEGER');
      v99:=Scalar('INTEGER');
      v100:=H.NewValue('pedModel.seg_arr');
      v101:=Scalar('ADDRESS');
      v102:=Scalar('ADDRESS');
      v103:=Scalar('ADDRESS');
      v104:=H.NewValue('pedModel.signal');
      if ArcBinary('>',v93,v95).V.Truth then begin
        v98.V.Put(v93);
        v93.V.Put(v95);
        v95.V.Put(v98);
      end;
      if ArcBinary('>',v94,v96).V.Truth then begin
        v98.V.Put(v94);
        v94.V.Put(v96);
        v96.V.Put(v98);
      end;
      v98.V.Put(Num(0));
      tmp105 := ArcBinary('-',v16.V.Deref.V.Field('sno'),Num(1)).V.N;
      tmp106 := Num(1).V.N;
      while InLoop(v98,tmp105,tmp106) do begin
        ExCheckpoint;
        v104.V.Put(v16.V.Deref.V.Field('sigs').V.Deref.V.Item(v98.V.N));
        if ArcBinary('>',v104.V.Deref.V.Field('cno'),Num(0)).V.Truth then begin
          v100.V.Put(v104.V.Deref.V.Field('cu'));
          v103.V.Put(Builtin('ADR',[v100.V.Deref.V.Item(Num(0).V.N)]));
          v101.V.Put(v103);
          v102.V.Put(Builtin('ADR',[v100.V.Deref.V.Item(ArcBinary('-',v104.V.Deref.V.Field('cno'),Num(1)).V.N)]));
          while True do begin
            ExCheckpoint;
            if CastTo(Scalar('BOOLEAN'),v101.V.Deref.V.Field('c')).V.Truth then begin
              if CastTo(Scalar('BOOLEAN'),ArcBinary('*',ArcBinary('*',ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('<=',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v101.V.Deref.V.Field('a')),v84)),v95)),CastTo(Scalar('BITSET'),ArcBinary('<=',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v101.V.Deref.V.Field('a'),Num(16))),v84)),v96))),CastTo(Scalar('BITSET'),ArcBinary('>=',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v101.V.Deref.V.Field('b')),v84)),v93))),CastTo(Scalar('BITSET'),ArcBinary('>=',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v101.V.Deref.V.Field('b'),Num(16))),v84)),v94)))).V.Truth then begin
                v11.V.Put(v104);
                v83.V.Put(v104.V.Deref.V.Field('cu'));
                v8.V.Put(Bool(False));
                v10.V.Put(ArcBinary('DIV',ArcBinary('-',CastTo(Scalar('INTEGER'),v101),CastTo(Scalar('INTEGER'),v103)),Builtin('SIZE',[H.Lookup('pedModel.seg_rec')])));
                p85([v83.V.Deref.V.Item(v10.V.N)]);
                p79([]);
                if v41.V.Truth then begin
                  Exit;
                end;
              end;
            end;
            if ArcBinary('=',v101,v102).V.Truth then begin
              Break;
            end;
            Builtin('INC',[CastTo(Scalar('INTEGER'),v101),Builtin('SIZE',[H.Lookup('pedModel.seg_rec')])]);
          end;
        end;
        Advance(v98,tmp106);
      end;
    end;
    function p107(const A: array of ICell): ICell; { RefWindow }
    var
      v108: ICell;
      v109: ICell;
      v110: ICell;
      v111: ICell;
      v112: ICell;
      v113: ICell;
      v114: ICell;
      v115: ICell;
      v116: ICell;
      function p117(const A: array of ICell): ICell; { MoveScreen }
      var
        v118: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v118:=Scalar('INTEGER');
        while True do begin
          ExCheckpoint;
          if ArcBinary('#',ArcBinary('*',v39,AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(4),nil)),Scalar('BITSET')).V.Truth then begin
            Exit;
          end;
          if ArcBinary('>',ArcBinary('-',v33,v115),v110).V.Truth then begin
            if ArcBinary('>',ArcBinary('+',v33,ArcBinary('*',Num(10),v31)),v27).V.Truth then begin
              v27.V.Put(ArcBinary('+',v33,ArcBinary('*',Num(10),v31)));
            end;
            v118.V.Put(ArcBinary('DIV',ArcBinary('-',v33,v110),v115));
            H.Call('VIDEO.rollE',[v118]);
            Builtin('DEC',[v33,ArcBinary('*',v115,v118)]);
            if ArcBinary('>',v29,ArcBinary('+',v33,ArcBinary('*',Num(799),v31))).V.Truth then begin
              v29.V.Put(ArcBinary('+',v33,ArcBinary('*',Num(799),v31)));
            end;
          end
          else
          if ArcBinary('<',ArcBinary('+',v33,v115),v110).V.Truth then begin
            if ArcBinary('<',ArcBinary('+',v33,ArcBinary('*',Num(789),v31)),v29).V.Truth then begin
              v29.V.Put(ArcBinary('+',v33,ArcBinary('*',Num(789),v31)));
            end;
            v118.V.Put(ArcBinary('DIV',ArcBinary('-',v110,v33),v115));
            H.Call('VIDEO.rollW',[v118]);
            Builtin('INC',[v33,ArcBinary('*',v115,v118)]);
            if ArcBinary('<',v27,v33).V.Truth then begin
              v27.V.Put(v33);
            end;
          end
          else
          if ArcBinary('>',ArcBinary('-',v34,v116),v112).V.Truth then begin
            v118.V.Put(ArcBinary('DIV',ArcBinary('-',v34,v112),v116));
            H.Call('VIDEO.rollN',[v118]);
            Builtin('DEC',[v34,ArcBinary('*',v116,v118)]);
            if ArcBinary('>',v30,ArcBinary('+',v34,ArcBinary('*',Num(251),v32))).V.Truth then begin
              v30.V.Put(ArcBinary('+',v34,ArcBinary('*',Num(251),v32)));
            end;
          end
          else
          if ArcBinary('<',ArcBinary('+',v34,v116),v112).V.Truth then begin
            v118.V.Put(ArcBinary('DIV',ArcBinary('-',v112,v34),v116));
            H.Call('VIDEO.rollS',[v118]);
            Builtin('INC',[v34,ArcBinary('*',v116,v118)]);
            if ArcBinary('<',v28,v34).V.Truth then begin
              v28.V.Put(v34);
            end;
          end
          else begin
            Exit;
          end;
        end;
      end;
      function p119(const A: array of ICell): ICell; { MoveWindow }
      begin
        Result:=nil;
        CheckCount(A,0);
        while True do begin
          ExCheckpoint;
          v41.V.Put(Bool(False));
          if ArcBinary('>',ArcBinary('-',v27,v33),Num(0)).V.Truth then begin
            v93.V.Put(v33);
            v95.V.Put(v27);
            v94.V.Put(v28);
            v96.V.Put(v30);
            H.Call('VIDEO.mode',[H.Lookup('VIDEO.add')]);
            p97([]);
            if ArcUnary('NOT',v41).V.Truth then begin
              v27.V.Put(v93);
            end
            else begin
              Exit;
            end;
          end
          else
          if ArcBinary('>',ArcBinary('-',ArcBinary('+',v33,ArcBinary('*',Num(799),v31)),v29),Num(0)).V.Truth then begin
            v93.V.Put(v29);
            v95.V.Put(ArcBinary('+',v33,ArcBinary('*',Num(799),v31)));
            v94.V.Put(v28);
            v96.V.Put(v30);
            H.Call('VIDEO.mode',[H.Lookup('VIDEO.add')]);
            p97([]);
            if ArcUnary('NOT',v41).V.Truth then begin
              v29.V.Put(v95);
            end
            else begin
              Exit;
            end;
          end
          else
          if ArcBinary('>',ArcBinary('-',v28,v34),Num(0)).V.Truth then begin
            v93.V.Put(v27);
            v95.V.Put(v29);
            v94.V.Put(v34);
            v96.V.Put(v28);
            H.Call('VIDEO.mode',[H.Lookup('VIDEO.add')]);
            p97([]);
            if ArcUnary('NOT',v41).V.Truth then begin
              v28.V.Put(v94);
            end
            else begin
              Exit;
            end;
          end
          else
          if ArcBinary('>',ArcBinary('-',ArcBinary('+',v34,ArcBinary('*',Num(251),v32)),v30),Num(0)).V.Truth then begin
            v93.V.Put(v27);
            v95.V.Put(v29);
            v94.V.Put(v30);
            v96.V.Put(ArcBinary('+',v34,ArcBinary('*',Num(251),v32)));
            H.Call('VIDEO.mode',[H.Lookup('VIDEO.add')]);
            p97([]);
            if ArcUnary('NOT',v41).V.Truth then begin
              v30.V.Put(v96);
            end
            else begin
              Exit;
            end;
          end
          else begin
            Exit;
          end;
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v108:=Scalar('INTEGER');
      v109:=Scalar('INTEGER');
      v110:=Scalar('INTEGER');
      v111:=Scalar('INTEGER');
      v112:=Scalar('INTEGER');
      v113:=Scalar('INTEGER');
      v114:=Scalar('INTEGER');
      v115:=Scalar('INTEGER');
      v116:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v22]);
      v108.V.Put(H.Lookup('VIDEO.ScaleX'));
      v109.V.Put(H.Lookup('VIDEO.ScaleY'));
      v115.V.Put(ArcBinary('*',H.Lookup('VIDEO.rollX'),v108));
      v116.V.Put(ArcBinary('*',H.Lookup('VIDEO.rollY'),v109));
      v110.V.Put(H.Lookup('VIDEO.WindowW'));
      v111.V.Put(H.Lookup('VIDEO.WindowE'));
      v112.V.Put(H.Lookup('VIDEO.WindowS'));
      v113.V.Put(H.Lookup('VIDEO.WindowN'));
      Builtin('EXCL',[v39,Num(0)]);
      H.Call('Scheduler.ExitGate',[v22]);
      if Bool(Bool(Bool(Bool(Bool(Bool(ArcUnary('NOT',ArcBinary('IN',Num(0),v40)).V.Truth and ArcBinary('=',v108,v31).V.Truth).V.Truth and ArcBinary('=',v109,v32).V.Truth).V.Truth and ArcBinary('>=',ArcBinary('-',v29,v27),ArcBinary('*',Num(799),v108)).V.Truth).V.Truth and ArcBinary('>=',ArcBinary('-',v30,v28),ArcBinary('*',Num(599),v109)).V.Truth).V.Truth and ArcBinary('<',Builtin('ABS',[ArcBinary('-',v110,v27)]),v115).V.Truth).V.Truth and ArcBinary('<',Builtin('ABS',[ArcBinary('-',v112,v28)]),v116).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(Bool(Bool(Bool(Bool(Bool(ArcBinary('IN',Num(0),v40).V.Truth or ArcBinary('#',v108,v31).V.Truth).V.Truth or ArcBinary('#',v109,v32).V.Truth).V.Truth or ArcBinary('>',Builtin('ABS',[ArcBinary('-',v27,v110)]),ArcBinary('*',Num(400),v108)).V.Truth).V.Truth or ArcBinary('>',Builtin('ABS',[ArcBinary('-',v28,v112)]),ArcBinary('*',Num(150),v109)).V.Truth).V.Truth or ArcBinary('>',Builtin('ABS',[ArcBinary('-',v29,v111)]),ArcBinary('*',Num(400),v108)).V.Truth).V.Truth or ArcBinary('>',Builtin('ABS',[ArcBinary('-',v30,v113)]),ArcBinary('*',Num(150),v109)).V.Truth).V.Truth then begin
        H.Call('VIDEO.fill',[Num(0)]);
        v40.V.Put(ArcBinary('+',v40,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(5),nil)));
        v42.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(3)));
        v41.V.Put(Bool(False));
        v33.V.Put(v110);
        v34.V.Put(v112);
        v27.V.Put(v110);
        v28.V.Put(v112);
        v29.V.Put(v111);
        v30.V.Put(v113);
        v31.V.Put(v108);
        v32.V.Put(v109);
        v93.V.Put(v110);
        v95.V.Put(v111);
        v94.V.Put(v112);
        v96.V.Put(v113);
        H.Call('VIDEO.mode',[H.Lookup('VIDEO.add')]);
        p97([]);
        if ArcUnary('NOT',v41).V.Truth then begin
          Builtin('EXCL',[v40,Num(0)]);
        end;
      end
      else begin
        p44([]);
        p117([]);
        if ArcBinary('#',ArcBinary('*',v39,AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(4),nil)),Scalar('BITSET')).V.Truth then begin
          Exit;
        end;
        p119([]);
      end;
      H.Call('VIDEO.mode',[H.Lookup('VIDEO.add')]);
      H.Call('VIDEO.color',[Num(3)]);
      v110.V.Put(ArcBinary('DIV',ArcUnary('-',v33),v31));
      v112.V.Put(ArcBinary('DIV',ArcUnary('-',v34),v32));
      v111.V.Put(ArcBinary('DIV',ArcBinary('-',v16.V.Deref.V.Field('x'),v33),v31));
      v113.V.Put(ArcBinary('DIV',ArcBinary('-',v16.V.Deref.V.Field('y'),v34),v32));
      H.Call('VIDEO.vect',[v110,v112,v111,v112]);
      H.Call('VIDEO.vect',[v111,v112,v111,v113]);
      H.Call('VIDEO.vect',[v111,v113,v110,v113]);
      H.Call('VIDEO.vect',[v110,v113,v110,v112]);
    end;
    function p120(const A: array of ICell): ICell; { RefText }
    var
      v121: ICell;
      v122: ICell;
      v123: ICell;
      tmp124: Integer;
      tmp125: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v121:=ArcVector(Num(0),Num(3),ArcVector(Num(0),Num(79),Scalar('CHAR')));
      v122:=Scalar('INTEGER');
      v123:=Scalar('BITSET');
      H.Call('Scheduler.EnterGate',[v22]);
      v121.V.Put(v15);
      v123.V.Put(v42);
      v42.V.Put(Scalar('BITSET'));
      Builtin('EXCL',[v39,Num(5)]);
      H.Call('Scheduler.ExitGate',[v22]);
      v122.V.Put(Num(0));
      tmp124 := Num(3).V.N;
      tmp125 := Num(1).V.N;
      while InLoop(v122,tmp124,tmp125) do begin
        ExCheckpoint;
        if ArcBinary('IN',v122,v123).V.Truth then begin
          H.Call('VIDEO.print',[v122,Num(0),TextValue(#37#115),v121.V.Item(v122.V.N)]);
        end;
        Advance(v122,tmp125);
      end;
      Builtin('EXCL',[v40,Num(5)]);
    end;
    function p126(const A: array of ICell): ICell; { AppSeg }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('EXCL',[v39,Num(2)]);
      H.Call('VIDEO.mode',[H.Lookup('VIDEO.add')]);
      v1.V.Put(v43.V.Field('X1'));
      v2.V.Put(v43.V.Field('X2'));
      v3.V.Put(v43.V.Field('Y1'));
      v4.V.Put(v43.V.Field('Y2'));
      v5.V.Put(v43.V.Field('Size'));
      v6.V.Put(v43.V.Field('Layer'));
      p79([]);
      H.Call('Scheduler.Send',[v21]);
    end;
    function p127(const A: array of ICell): ICell; { DelSeg }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('EXCL',[v39,Num(3)]);
      H.Call('VIDEO.mode',[H.Lookup('VIDEO.com')]);
      v1.V.Put(v43.V.Field('X1'));
      v2.V.Put(v43.V.Field('X2'));
      v3.V.Put(v43.V.Field('Y1'));
      v4.V.Put(v43.V.Field('Y2'));
      v5.V.Put(v43.V.Field('Size'));
      v6.V.Put(v43.V.Field('Layer'));
      p79([]);
      H.Call('Scheduler.Send',[v21]);
    end;
    function p128(const A: array of ICell): ICell; { Out }
    begin
      Result:=nil;
      CheckCount(A,0);
      while True do begin
        ExCheckpoint;
        H.Call('Scheduler.Wait',[v19]);
        while ArcBinary('#',ArcBinary('+',v39,v40),Scalar('BITSET')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('IN',Num(4),v39).V.Truth then begin
            H.Call('VIDEO.fill',[Num(0)]);
            H.Call('VIDEO.finish',[]);
            Builtin('HALT',[]);
          end
          else
          if ArcBinary('IN',Num(0),ArcBinary('+',v39,v40)).V.Truth then begin
            p107([]);
          end
          else
          if ArcBinary('IN',Num(1),ArcBinary('+',v39,v40)).V.Truth then begin
            p45([]);
          end
          else
          if ArcBinary('IN',Num(5),ArcBinary('+',v39,v40)).V.Truth then begin
            p120([]);
          end
          else
          if ArcBinary('IN',Num(2),v39).V.Truth then begin
            p126([]);
          end
          else
          if ArcBinary('IN',Num(3),v39).V.Truth then begin
            p127([]);
          end;
        end;
      end;
    end;
    function p129(const A: array of ICell): ICell; { OpenWindow }
    var
      v130: ICell;
      v131: ICell;
      v132: ICell;
      v133: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v130:=A[0].V.Clone;
      v131:=A[1].V.Clone;
      v132:=A[2].V.Clone;
      v133:=A[3].V.Clone;
      if ArcBinary('=',v130,Scalar('ADDRESS')).V.Truth then begin
        H.Call('VIDEO.CloseWindow',[]);
        Exit;
      end;
      if ArcUnary('NOT',v18).V.Truth then begin
        v16.V.Put(v130);
        v39.V.Put(Scalar('BITSET'));
        v40.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(5),nil));
        v42.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(3)));
        v14.V.Put(H.Call('Scheduler.MakeProcess',[Callback(@p128),Builtin('ADR',[v13]),Builtin('SIZE',[v13])]));
        H.Call('Scheduler.InitSignal',[v20]);
        H.Call('Scheduler.InitSignal',[v19]);
        H.Call('Scheduler.InitSignal',[v21]);
        H.Call('Scheduler.SetHaltSignal',[v14,v20]);
        H.Call('Scheduler.InitGate',[v22]);
        H.Call('VIDEO.start',[]);
        H.Call('VIDEO.fill',[Num(0)]);
        H.Call('Scheduler.Start',[v14]);
        v18.V.Put(Bool(True));
      end;
      H.Call('VIDEO.SetWindow',[v131,v132,v133]);
    end;
    function p134(const A: array of ICell): ICell; { CloseWindow }
    var
      v135: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v135:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      if ArcUnary('NOT',v18).V.Truth then begin
        Exit;
      end;
      Builtin('INCL',[v39,Num(4)]);
      H.Call('Scheduler.Send',[v19]);
      H.Call('Scheduler.Wait',[v20]);
      v16.V.Put(Scalar('ADDRESS'));
      v18.V.Put(Bool(False));
      H.Call('VIDEO.finish',[]);
      H.Call('History.PutHis',[v135,v14.V.Deref.V.Field('pp')]);
      H.Call('Terminal.print',[TextValue(#37#115#92#110),v135]);
    end;
    function p136(const A: array of ICell): ICell; { SetWindow }
    var
      v137: ICell;
      v138: ICell;
      v139: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v137:=A[0].V.Clone;
      v138:=A[1].V.Clone;
      v139:=A[2].V.Clone;
      if ArcUnary('NOT',v18).V.Truth then begin
        Exit;
      end;
      H.Call('Scheduler.EnterGate',[v22]);
      H.Lookup('VIDEO.ScaleX').V.Put(v137);
      H.Lookup('VIDEO.ScaleY').V.Put(ArcBinary('DIV',ArcBinary('*',H.Lookup('VIDEO.ScaleX'),H.Lookup('VIDEO.dotszY')),H.Lookup('VIDEO.dotszX')));
      H.Lookup('VIDEO.WindowX').V.Put(v138);
      H.Lookup('VIDEO.WindowY').V.Put(v139);
      H.Lookup('VIDEO.WindowW').V.Put(ArcBinary('-',H.Lookup('VIDEO.WindowX'),ArcBinary('*',Num(400),H.Lookup('VIDEO.ScaleX'))));
      H.Lookup('VIDEO.WindowE').V.Put(ArcBinary('+',H.Lookup('VIDEO.WindowX'),ArcBinary('*',Num(399),H.Lookup('VIDEO.ScaleX'))));
      H.Lookup('VIDEO.WindowS').V.Put(ArcBinary('-',H.Lookup('VIDEO.WindowY'),ArcBinary('*',Num(150),H.Lookup('VIDEO.ScaleY'))));
      H.Lookup('VIDEO.WindowN').V.Put(ArcBinary('+',H.Lookup('VIDEO.WindowY'),ArcBinary('*',Num(101),H.Lookup('VIDEO.ScaleY'))));
      v23.V.Put(v138);
      v24.V.Put(v138);
      v25.V.Put(v139);
      v26.V.Put(v139);
      Builtin('INCL',[v39,Num(0)]);
      Builtin('INCL',[v39,Num(1)]);
      H.Call('Scheduler.Send',[v19]);
      H.Call('Scheduler.ExitGate',[v22]);
    end;
    function p140(const A: array of ICell): ICell; { Cursor }
    var
      v141: ICell;
      v142: ICell;
      v143: ICell;
      v144: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v141:=A[0].V.Clone;
      v142:=A[1].V.Clone;
      v143:=A[2].V.Clone;
      v144:=A[3].V.Clone;
      if ArcUnary('NOT',v18).V.Truth then begin
        Exit;
      end;
      H.Call('Scheduler.EnterGate',[v22]);
      v23.V.Put(v141);
      v25.V.Put(v142);
      v24.V.Put(v143);
      v26.V.Put(v144);
      Builtin('INCL',[v39,Num(1)]);
      H.Call('Scheduler.Send',[v19]);
      H.Call('Scheduler.ExitGate',[v22]);
    end;
    function p145(const A: array of ICell): ICell; { Text }
    var
      v146: ICell;
      v147: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v146:=A[0].V.Clone;
      v147:=A[1].V.Clone;
      if ArcUnary('NOT',v18).V.Truth then begin
        Exit;
      end;
      H.Call('Scheduler.EnterGate',[v22]);
      H.Call('Image.image0',[v15.V.Item(v146.V.N),TextValue(#37#115),v147]);
      Builtin('INCL',[v42,v146]);
      Builtin('INCL',[v39,Num(5)]);
      H.Call('Scheduler.Send',[v19]);
      H.Call('Scheduler.ExitGate',[v22]);
    end;
    function p148(const A: array of ICell): ICell; { Drow }
    var
      v149: ICell;
      v150: ICell;
      v151: ICell;
      v152: ICell;
      v153: ICell;
      v154: ICell;
      tmp155: ICell;
    begin
      Result:=nil;
      CheckCount(A,6);
      v149:=A[0].V.Clone;
      v150:=A[1].V.Clone;
      v151:=A[2].V.Clone;
      v152:=A[3].V.Clone;
      v153:=A[4].V.Clone;
      v154:=A[5].V.Clone;
      if ArcUnary('NOT',v18).V.Truth then begin
        Exit;
      end;
      tmp155:=v43;
      v1.V.Put(v149);
      v3.V.Put(v150);
      v2.V.Put(v151);
      v4.V.Put(v152);
      v5.V.Put(v153);
      v6.V.Put(v154);
      Builtin('INCL',[v39,Num(2)]);
      H.Call('Scheduler.Send',[v19]);
      H.Call('Scheduler.Wait',[v21]);
    end;
    function p156(const A: array of ICell): ICell; { Delete }
    var
      v157: ICell;
      v158: ICell;
      v159: ICell;
      v160: ICell;
      v161: ICell;
      v162: ICell;
      tmp163: ICell;
    begin
      Result:=nil;
      CheckCount(A,6);
      v157:=A[0].V.Clone;
      v158:=A[1].V.Clone;
      v159:=A[2].V.Clone;
      v160:=A[3].V.Clone;
      v161:=A[4].V.Clone;
      v162:=A[5].V.Clone;
      if ArcUnary('NOT',v18).V.Truth then begin
        Exit;
      end;
      tmp163:=v43;
      v1.V.Put(v157);
      v3.V.Put(v158);
      v2.V.Put(v159);
      v4.V.Put(v160);
      v5.V.Put(v161);
      v6.V.Put(v162);
      Builtin('INCL',[v39,Num(3)]);
      H.Call('Scheduler.Send',[v19]);
      H.Call('Scheduler.Wait',[v21]);
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('BITSET');
    v7:=Scalar('BOOLEAN');
    v8:=Scalar('BOOLEAN');
    v9:=Scalar('BOOLEAN');
    v10:=Scalar('INTEGER');
    v11:=H.NewValue('pedModel.signal');
    v12:=Num(4);
    v13:=ArcVector(Num(0),Num(1999),Scalar('INTEGER'));
    v14:=H.NewValue('Scheduler.ProcessId');
    v15:=ArcVector(Num(0),Num(3),ArcVector(Num(0),Num(79),Scalar('CHAR')));
    v16:=H.NewValue('pedModel.board');
    v17:=Scalar('BOOLEAN');
    v18:=Scalar('BOOLEAN');
    v19:=H.NewValue('Scheduler.Signal');
    v20:=H.NewValue('Scheduler.Signal');
    v21:=H.NewValue('Scheduler.Signal');
    v22:=H.NewValue('Scheduler.Gate');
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
    v39:=Scalar('BITSET');
    v40:=Scalar('BITSET');
    v41:=Scalar('BOOLEAN');
    v42:=Scalar('BITSET');
    v43:=ArcRecord(['X1','Y1','X2','Y2','Size','Layer'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BITSET')]);
    v83:=H.NewValue('pedModel.seg_arr');
    v84:=Scalar('BITSET');
    v93:=Scalar('INTEGER');
    v94:=Scalar('INTEGER');
    v95:=Scalar('INTEGER');
    v96:=Scalar('INTEGER');
    v164:=Scalar('INTEGER');
    v18.V.Put(Bool(False));
    v42.V.Put(Scalar('BITSET'));
    v164.V.Put(Num(0));
    tmp165 := Num(3).V.N;
    tmp166 := Num(1).V.N;
    while InLoop(v164,tmp165,tmp166) do begin
      ExCheckpoint;
      H.Call('Image.image0',[v15.V.Item(v164.V.N),TextValue('')]);
      Advance(v164,tmp166);
    end;
    H.Call('Resource.Final',[Callback(@p134)]);
    v11.V.Put(Scalar('ADDRESS'));
    v83.V.Put(Scalar('ADDRESS'));
    v8.V.Put(Bool(True));
    v9.V.Put(Bool(True));
    v84.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(15)));
    if Entry='CursorOFF' then Exit(p44(Args));
    if Entry='RefCursor' then Exit(p45(Args));
    if Entry='line' then Exit(p50(Args));
    if Entry='DoConductor' then Exit(p79(Args));
    if Entry='UnPackSeg' then Exit(p85(Args));
    if Entry='StartConductor' then Exit(p88(Args));
    if Entry='FindConductor' then Exit(p90(Args));
    if Entry='DoInBox' then Exit(p97(Args));
    if Entry='RefWindow' then Exit(p107(Args));
    if Entry='RefText' then Exit(p120(Args));
    if Entry='AppSeg' then Exit(p126(Args));
    if Entry='DelSeg' then Exit(p127(Args));
    if Entry='Out' then Exit(p128(Args));
    if Entry='OpenWindow' then Exit(p129(Args));
    if Entry='CloseWindow' then Exit(p134(Args));
    if Entry='SetWindow' then Exit(p136(Args));
    if Entry='Cursor' then Exit(p140(Args));
    if Entry='Text' then Exit(p145(Args));
    if Entry='Drow' then Exit(p148(Args));
    if Entry='Delete' then Exit(p156(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['History.PutHis']);
  H.Require(['Image.image0']);
  H.Require(['Resource.Final']);
  H.Require(['Scheduler.EnterGate']);
  H.Require(['Scheduler.ExitGate']);
  H.Require(['Scheduler.Gate']);
  H.Require(['Scheduler.InitGate']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.MakeProcess']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Scheduler.Send']);
  H.Require(['Scheduler.SetHaltSignal']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Start']);
  H.Require(['Scheduler.Wait']);
  H.Require(['Terminal.print']);
  H.Require(['VIDEO.CloseWindow']);
  H.Require(['VIDEO.ScaleX']);
  H.Require(['VIDEO.ScaleY']);
  H.Require(['VIDEO.SetWindow']);
  H.Require(['VIDEO.WindowE']);
  H.Require(['VIDEO.WindowN']);
  H.Require(['VIDEO.WindowS']);
  H.Require(['VIDEO.WindowW']);
  H.Require(['VIDEO.WindowX']);
  H.Require(['VIDEO.WindowY']);
  H.Require(['VIDEO.add']);
  H.Require(['VIDEO.circ']);
  H.Require(['VIDEO.clipE']);
  H.Require(['VIDEO.clipN']);
  H.Require(['VIDEO.clipS']);
  H.Require(['VIDEO.clipW']);
  H.Require(['VIDEO.color']);
  H.Require(['VIDEO.com']);
  H.Require(['VIDEO.cursor']);
  H.Require(['VIDEO.dot']);
  H.Require(['VIDEO.dotszX']);
  H.Require(['VIDEO.dotszY']);
  H.Require(['VIDEO.fill']);
  H.Require(['VIDEO.finish']);
  H.Require(['VIDEO.mode']);
  H.Require(['VIDEO.print']);
  H.Require(['VIDEO.rollE']);
  H.Require(['VIDEO.rollN']);
  H.Require(['VIDEO.rollS']);
  H.Require(['VIDEO.rollW']);
  H.Require(['VIDEO.rollX']);
  H.Require(['VIDEO.rollY']);
  H.Require(['VIDEO.start']);
  H.Require(['VIDEO.vect']);
  H.Require(['pedModel.board']);
  H.Require(['pedModel.seg_arr']);
  H.Require(['pedModel.seg_rec']);
  H.Require(['pedModel.signal']);
  Result:=Main([]);
end;
end.
