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
    v79: ICell;
    v84: ICell;
    v85: ICell;
    v86: ICell;
    v87: ICell;
    v150: ICell;
    tmp151: Integer;
    tmp152: Integer;
    function p40(const A: array of ICell): ICell; { CursorOFF }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('IN',Num(1),v37).V.Truth then begin
        Exit;
      end;
      Builtin('INCL',[v37,Num(1)]);
      H.Call('VIDEO.mode',[H.Lookup('VIDEO.com')]);
      H.Call('VIDEO.color',[Num(3)]);
      if Bool(ArcBinary('#',v32,v33).V.Truth or ArcBinary('#',v34,v35).V.Truth).V.Truth then begin
        H.Call('VIDEO.vect',[v32,v34,v33,v35]);
      end;
      H.Call('VIDEO.cursor',[v33,v35,v9]);
    end;
    function p41(const A: array of ICell): ICell; { RefCursor }
    var
      v42: ICell;
      v43: ICell;
      v44: ICell;
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v42:=Scalar('INTEGER');
      v43:=Scalar('INTEGER');
      v44:=Scalar('INTEGER');
      v45:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v19]);
      v42.V.Put(ArcBinary('DIV',ArcBinary('-',v20,v30),v28));
      v44.V.Put(ArcBinary('DIV',ArcBinary('-',v21,v30),v28));
      v43.V.Put(ArcBinary('DIV',ArcBinary('-',v22,v31),v29));
      v45.V.Put(ArcBinary('DIV',ArcBinary('-',v23,v31),v29));
      Builtin('EXCL',[v36,Num(1)]);
      H.Call('Scheduler.ExitGate',[v19]);
      if Bool(Bool(Bool(ArcBinary('#',v42,v32).V.Truth or ArcBinary('#',v44,v33).V.Truth).V.Truth or ArcBinary('#',v43,v34).V.Truth).V.Truth or ArcBinary('#',v45,v35).V.Truth).V.Truth then begin
        p40([]);
      end;
      if ArcBinary('#',ArcBinary('*',AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(0),nil),Num(4),nil),v36),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      if ArcBinary('IN',Num(1),v37).V.Truth then begin
        v32.V.Put(v42);
        v33.V.Put(v44);
        v34.V.Put(v43);
        v35.V.Put(v45);
        Builtin('EXCL',[v37,Num(1)]);
        H.Call('VIDEO.mode',[H.Lookup('VIDEO.com')]);
        H.Call('VIDEO.color',[Num(3)]);
        if Bool(ArcBinary('#',v32,v33).V.Truth or ArcBinary('#',v34,v35).V.Truth).V.Truth then begin
          H.Call('VIDEO.vect',[v32,v34,v33,v35]);
        end;
        H.Call('VIDEO.cursor',[v33,v35,v9]);
      end;
    end;
    function p46(const A: array of ICell): ICell; { line }
    var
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
      function p71(const A: array of ICell): ICell; { SQRT }
      var
        v72: ICell;
        v73: ICell;
        v74: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v72:=A[0].V.Clone;
        v73:=Scalar('INTEGER');
        v74:=Scalar('INTEGER');
        if ArcBinary('<',v72,Num(0)).V.Truth then begin
          Exit(p71([ArcUnary('-',v72)]).V.Clone);
        end;
        if ArcBinary('<',v72,Num(2)).V.Truth then begin
          Exit(v72.V.Clone);
        end;
        v73.V.Put(Num(1));
        v74.V.Put(v72);
        repeat
          ExCheckpoint;
          v74.V.Put(ArcBinary('DIV',ArcBinary('+',v73,v74),Num(2)));
          v73.V.Put(ArcBinary('DIV',v72,v74));
        until ArcBinary('>=',v73,v74).V.Truth;
        Exit(v74.V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,5);
      v47:=A[0].V.Clone;
      v48:=A[1].V.Clone;
      v49:=A[2].V.Clone;
      v50:=A[3].V.Clone;
      v51:=A[4].V.Clone;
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
      if ArcBinary('<=',v51,Num(0)).V.Truth then begin
        Exit;
      end;
      v57.V.Put(ArcBinary('DIV',v51,Num(2)));
      v70.V.Put(H.Lookup('VIDEO.clipW'));
      v69.V.Put(H.Lookup('VIDEO.clipE'));
      v67.V.Put(H.Lookup('VIDEO.clipS'));
      v68.V.Put(H.Lookup('VIDEO.clipN'));
      if Bool(Bool(ArcBinary('<',v47,v70).V.Truth and ArcBinary('<',v49,v70).V.Truth).V.Truth or Bool(ArcBinary('<',v48,v67).V.Truth and ArcBinary('<',v50,v67).V.Truth).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(Bool(ArcBinary('>',v47,v69).V.Truth and ArcBinary('>',v49,v69).V.Truth).V.Truth or Bool(ArcBinary('>',v48,v68).V.Truth and ArcBinary('>',v50,v68).V.Truth).V.Truth).V.Truth then begin
        Exit;
      end;
      if ArcBinary('<=',v57,Num(2)).V.Truth then begin
        H.Call('VIDEO.vect',[v47,v48,v49,v50]);
        if ArcBinary('=',v57,Num(2)).V.Truth then begin
          if ArcBinary('=',v47,v49).V.Truth then begin
            H.Call('VIDEO.vect',[ArcBinary('+',v47,Num(1)),v48,ArcBinary('+',v49,Num(1)),v50]);
          end
          else
          if ArcBinary('=',v48,v50).V.Truth then begin
            H.Call('VIDEO.vect',[v47,ArcBinary('+',v48,Num(1)),v49,ArcBinary('+',v50,Num(1))]);
          end
          else begin
            H.Call('VIDEO.vect',[ArcBinary('+',v47,Num(1)),ArcBinary('+',v48,Num(1)),ArcBinary('+',v49,Num(1)),ArcBinary('+',v50,Num(1))]);
          end;
        end;
        Exit;
      end;
      if Builtin('ODD',[v57]).V.Truth then begin
      end
      else begin
        Builtin('INC',[v57]);
      end;
      v52.V.Put(ArcBinary('-',v49,v47));
      v53.V.Put(ArcBinary('-',v50,v48));
      if ArcBinary('=',v52,Num(0)).V.Truth then begin
        v54.V.Put(Builtin('ABS',[v53]));
      end
      else
      if ArcBinary('=',v53,Num(0)).V.Truth then begin
        v54.V.Put(Builtin('ABS',[v52]));
      end
      else begin
        v54.V.Put(p71([ArcBinary('+',ArcBinary('*',v52,v52),ArcBinary('*',v53,v53))]));
      end;
      if ArcBinary('=',v54,Num(0)).V.Truth then begin
        Exit;
      end;
      v55.V.Put(ArcBinary('DIV',ArcBinary('DIV',ArcBinary('*',v53,v57),v54),Num(2)));
      v56.V.Put(ArcBinary('DIV',ArcBinary('*',ArcBinary('DIV',ArcBinary('DIV',ArcBinary('*',v52,v57),v54),Num(2)),H.Lookup('VIDEO.dotszX')),H.Lookup('VIDEO.dotszY')));
      if Bool(ArcBinary('=',v55,Num(0)).V.Truth and ArcBinary('=',v56,Num(0)).V.Truth).V.Truth then begin
        H.Call('VIDEO.vect',[v47,v48,v49,v50]);
        Exit;
      end;
      v59.V.Put(ArcBinary('-',v47,v55));
      v60.V.Put(ArcBinary('+',v47,v55));
      v63.V.Put(ArcBinary('+',v48,v56));
      v64.V.Put(ArcBinary('-',v48,v56));
      v61.V.Put(ArcBinary('-',v49,v55));
      v62.V.Put(ArcBinary('+',v49,v55));
      v65.V.Put(ArcBinary('+',v50,v56));
      v66.V.Put(ArcBinary('-',v50,v56));
      v58.V.Put(ArcBinary('DIV',v57,Num(2)));
      H.Call('VIDEO.vect',[v59,v63,v61,v65]);
      H.Call('VIDEO.circ',[v49,v50,v58]);
      H.Call('VIDEO.vect',[v62,v66,v60,v64]);
      H.Call('VIDEO.circ',[v47,v48,v58]);
    end;
    function p75(const A: array of ICell): ICell; { DoConductor }
    var
      v76: ICell;
      v77: ICell;
      v78: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v76:=Scalar('INTEGER');
      v77:=Scalar('INTEGER');
      v78:=Scalar('INTEGER');
      if Bool(ArcBinary('=',v1,v2).V.Truth and ArcBinary('=',v3,v4).V.Truth).V.Truth then begin
        v76.V.Put(ArcBinary('DIV',ArcBinary('-',v1,v30),v28));
        v77.V.Put(ArcBinary('DIV',ArcBinary('-',v3,v31),v29));
        v78.V.Put(ArcBinary('DIV',v5,v28));
        H.Call('VIDEO.color',[CastTo(Scalar('INTEGER'),v6)]);
        if ArcBinary('<=',v78,Num(2)).V.Truth then begin
          H.Call('VIDEO.dot',[v76,v77]);
        end
        else begin
          H.Call('VIDEO.circ',[v76,v77,v78]);
        end;
      end
      else begin
        H.Call('VIDEO.color',[CastTo(Scalar('INTEGER'),v6)]);
        p46([ArcBinary('DIV',ArcBinary('-',v1,v30),v28),ArcBinary('DIV',ArcBinary('-',v3,v31),v29),ArcBinary('DIV',ArcBinary('-',v2,v30),v28),ArcBinary('DIV',ArcBinary('-',v4,v31),v29),ArcBinary('DIV',ArcBinary('*',v5,Num(4)),v28)]);
      end;
      v38.V.Put(Bool(v38.V.Truth or ArcBinary('#',ArcBinary('*',AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(4),nil),v36),Scalar('BITSET')).V.Truth));
    end;
    function p80(const A: array of ICell): ICell; { UnPackSeg }
    var
      v81: ICell;
      v82: ICell;
      tmp83: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v81:=A[0].V.Clone;
      v82:=Num(32768);
      tmp83:=v81;
      v5.V.Put(CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('<<',ArcField(H,[tmp83],'size','VIDEO.size'),Num(12))),AddRange(Scalar('BITSET'),Num(0),Num(11)))));
      if ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),ArcField(H,[tmp83],'size','VIDEO.size'))).V.Truth then begin
        v1.V.Put(ArcBinary('-',ArcBinary('+',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcField(H,[tmp83],'start','VIDEO.start')),v79)),v5),v82));
        v3.V.Put(ArcBinary('-',ArcBinary('+',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp83],'start','VIDEO.start'),Num(16))),v79)),v5),v82));
        v2.V.Put(ArcBinary('-',ArcBinary('-',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcField(H,[tmp83],'end','VIDEO.end')),v79)),v5),v82));
        v4.V.Put(ArcBinary('-',ArcBinary('-',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp83],'end','VIDEO.end'),Num(16))),v79)),v5),v82));
      end
      else begin
        v1.V.Put(ArcBinary('-',ArcBinary('+',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcField(H,[tmp83],'start','VIDEO.start')),v79)),v5),v82));
        v4.V.Put(ArcBinary('-',ArcBinary('+',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp83],'start','VIDEO.start'),Num(16))),v79)),v5),v82));
        v2.V.Put(ArcBinary('-',ArcBinary('-',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcField(H,[tmp83],'end','VIDEO.end')),v79)),v5),v82));
        v3.V.Put(ArcBinary('-',ArcBinary('-',CastTo(Scalar('CARDINAL'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp83],'end','VIDEO.end'),Num(16))),v79)),v5),v82));
      end;
      v6.V.Put(ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp83],'size','VIDEO.size'),Num(12))),AddRange(Scalar('BITSET'),Num(0),Num(7))));
      v7.V.Put(ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),ArcField(H,[tmp83],'size','VIDEO.size'))));
    end;
    function p88(const A: array of ICell): ICell; { DoInBox0 }
    var
      v89: ICell;
      v90: ICell;
      v91: ICell;
      v92: ICell;
      v93: ICell;
      v94: ICell;
      v95: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v89:=A[0].V.Clone;
      v90:=Scalar('INTEGER');
      v91:=Scalar('INTEGER');
      v92:=H.NewValue('Model.Object');
      v93:=Scalar('ADDRESS');
      v94:=Scalar('ADDRESS');
      v95:=Scalar('ADDRESS');
      if Bool(Bool(ArcBinary('#',H.Call('Model.Tag',[v89]),H.Lookup('Model.signal')).V.Truth or ArcBinary('=',v89.V.Deref.V.Field('ChainB'),Scalar('ADDRESS')).V.Truth).V.Truth or v38.V.Truth).V.Truth then begin
        Exit;
      end;
      v92.V.Put(v89.V.Deref.V.Field('ChainB'));
      if ArcBinary('=',v92.V.Deref.V.Field('cLen'),Num(0)).V.Truth then begin
        Exit;
      end;
      v95.V.Put(Builtin('ADR',[v92.V.Deref.V.Field('cType').V.Item(Num(0).V.N)]));
      v93.V.Put(v95);
      v94.V.Put(Builtin('ADR',[v92.V.Deref.V.Field('cType').V.Item(v92.V.Deref.V.Field('cLen').V.N)]));
      repeat
        ExCheckpoint;
        if CastTo(Scalar('BOOLEAN'),v93.V.Deref.V.Field('size')).V.Truth then begin
          if CastTo(Scalar('BOOLEAN'),ArcBinary('*',ArcBinary('*',ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('<=',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v93.V.Deref.V.Field('start')),v79)),v86)),CastTo(Scalar('BITSET'),ArcBinary('<=',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v93.V.Deref.V.Field('start'),Num(16))),v79)),v87))),CastTo(Scalar('BITSET'),ArcBinary('>=',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v93.V.Deref.V.Field('end')),v79)),v84))),CastTo(Scalar('BITSET'),ArcBinary('>=',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v93.V.Deref.V.Field('end'),Num(16))),v79)),v85)))).V.Truth then begin
            p80([v93.V.Deref]);
            p75([]);
            if v38.V.Truth then begin
              Exit;
            end;
          end;
        end;
        Builtin('INC',[CastTo(Scalar('INTEGER'),v93),Builtin('SIZE',[H.Lookup('Model.Segment')])]);
      until ArcBinary('=',v93,v94).V.Truth;
    end;
    function p96(const A: array of ICell): ICell; { DoInBox }
    var
      v97: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v97:=Scalar('INTEGER');
      if ArcBinary('>',v84,v86).V.Truth then begin
        v97.V.Put(v84);
        v84.V.Put(v86);
        v86.V.Put(v97);
      end;
      if ArcBinary('>',v85,v87).V.Truth then begin
        v97.V.Put(v85);
        v85.V.Put(v87);
        v87.V.Put(v97);
      end;
      v84.V.Put(ArcBinary('+',v84,Num(32768)));
      v86.V.Put(ArcBinary('+',v86,Num(32768)));
      v85.V.Put(ArcBinary('+',v85,Num(32768)));
      v87.V.Put(ArcBinary('+',v87,Num(32768)));
      H.Call('Model.Iterate',[v13.V.Deref.V.Field('All'),Callback(@p88)]);
      v84.V.Put(ArcBinary('-',v84,Num(32768)));
      v86.V.Put(ArcBinary('-',v86,Num(32768)));
      v85.V.Put(ArcBinary('-',v85,Num(32768)));
      v87.V.Put(ArcBinary('-',v87,Num(32768)));
    end;
    function p98(const A: array of ICell): ICell; { RefWindow }
    var
      v99: ICell;
      v100: ICell;
      v101: ICell;
      v102: ICell;
      v103: ICell;
      v104: ICell;
      v105: ICell;
      v106: ICell;
      v107: ICell;
      function p108(const A: array of ICell): ICell; { Min }
      var
        v109: ICell;
        v110: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v109:=A[0].V.Clone;
        v110:=A[1].V.Clone;
        if ArcBinary('<',v109,v110).V.Truth then begin
          Exit(v109.V.Clone);
        end
        else begin
          Exit(v110.V.Clone);
        end;
      end;
      function p111(const A: array of ICell): ICell; { Max }
      var
        v112: ICell;
        v113: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v112:=A[0].V.Clone;
        v113:=A[1].V.Clone;
        if ArcBinary('>',v112,v113).V.Truth then begin
          Exit(v112.V.Clone);
        end
        else begin
          Exit(v113.V.Clone);
        end;
      end;
      function p114(const A: array of ICell): ICell; { MoveScreen }
      var
        v115: ICell;
        v116: ICell;
        v117: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v115:=Scalar('INTEGER');
        v116:=Scalar('INTEGER');
        v117:=Scalar('INTEGER');
        if Bool(ArcBinary('>',v24,v26).V.Truth or ArcBinary('>',v25,v27).V.Truth).V.Truth then begin
          v30.V.Put(v101);
          v31.V.Put(v103);
          Exit;
        end;
        if Bool(ArcBinary('#',v28,v99).V.Truth or ArcBinary('#',v29,v100).V.Truth).V.Truth then begin
          H.Call('VIDEO.fill',[Num(0)]);
          v37.V.Put(ArcBinary('+',v37,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(5),nil)));
          v39.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(3)));
          v24.V.Put(Num(0));
          v26.V.Put(ArcUnary('-',Num(1)));
          v25.V.Put(Num(0));
          v27.V.Put(ArcUnary('-',Num(1)));
          v30.V.Put(v101);
          v31.V.Put(v103);
          Exit;
        end;
        if Bool(ArcBinary('>',v24,v102).V.Truth or ArcBinary('<',v26,v101).V.Truth).V.Truth then begin
          v116.V.Put(Num(0));
        end
        else begin
          v116.V.Put(ArcBinary('-',p108([v26,v102]),p111([v24,v101])));
        end;
        if Bool(ArcBinary('>',v25,v104).V.Truth or ArcBinary('<',v27,v103).V.Truth).V.Truth then begin
          v117.V.Put(Num(0));
        end
        else begin
          v117.V.Put(ArcBinary('-',p108([v27,v104]),p111([v25,v103])));
        end;
        if ArcBinary('<',ArcBinary('*',v116,v117),ArcBinary('DIV',ArcBinary('*',Num(800),Num(252)),Num(4))).V.Truth then begin
          H.Call('VIDEO.fill',[Num(0)]);
          v37.V.Put(ArcBinary('+',v37,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(5),nil)));
          v39.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(3)));
          v24.V.Put(Num(0));
          v26.V.Put(ArcUnary('-',Num(1)));
          v25.V.Put(Num(0));
          v27.V.Put(ArcUnary('-',Num(1)));
          v30.V.Put(v101);
          v31.V.Put(v103);
          Exit;
        end;
        while True do begin
          ExCheckpoint;
          if ArcBinary('>',ArcBinary('-',v30,v106),v101).V.Truth then begin
            if ArcBinary('>',ArcBinary('+',v30,ArcBinary('*',Num(10),v28)),v24).V.Truth then begin
              v24.V.Put(ArcBinary('+',v30,ArcBinary('*',Num(10),v28)));
            end;
            v115.V.Put(ArcBinary('DIV',ArcBinary('-',v30,v101),v106));
            H.Call('VIDEO.rollE',[v115]);
            Builtin('DEC',[v30,ArcBinary('*',v106,v115)]);
            if ArcBinary('>',v26,ArcBinary('+',v30,ArcBinary('*',Num(799),v28))).V.Truth then begin
              v26.V.Put(ArcBinary('+',v30,ArcBinary('*',Num(799),v28)));
            end;
          end
          else
          if ArcBinary('<',ArcBinary('+',v30,v106),v101).V.Truth then begin
            if ArcBinary('<',ArcBinary('+',v30,ArcBinary('*',Num(789),v28)),v26).V.Truth then begin
              v26.V.Put(ArcBinary('+',v30,ArcBinary('*',Num(789),v28)));
            end;
            v115.V.Put(ArcBinary('DIV',ArcBinary('-',v101,v30),v106));
            H.Call('VIDEO.rollW',[v115]);
            Builtin('INC',[v30,ArcBinary('*',v106,v115)]);
            if ArcBinary('<',v24,v30).V.Truth then begin
              v24.V.Put(v30);
            end;
          end
          else
          if ArcBinary('>',ArcBinary('-',v31,v107),v103).V.Truth then begin
            v115.V.Put(ArcBinary('DIV',ArcBinary('-',v31,v103),v107));
            H.Call('VIDEO.rollN',[v115]);
            Builtin('DEC',[v31,ArcBinary('*',v107,v115)]);
            if ArcBinary('>',v27,ArcBinary('+',v31,ArcBinary('*',Num(251),v29))).V.Truth then begin
              v27.V.Put(ArcBinary('+',v31,ArcBinary('*',Num(251),v29)));
            end;
          end
          else
          if ArcBinary('<',ArcBinary('+',v31,v107),v103).V.Truth then begin
            v115.V.Put(ArcBinary('DIV',ArcBinary('-',v103,v31),v107));
            H.Call('VIDEO.rollS',[v115]);
            Builtin('INC',[v31,ArcBinary('*',v107,v115)]);
            if ArcBinary('<',v25,v31).V.Truth then begin
              v25.V.Put(v31);
            end;
          end
          else begin
            v38.V.Put(Bool(v38.V.Truth or ArcBinary('#',ArcBinary('*',AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(4),nil),v36),Scalar('BITSET')).V.Truth));
            Exit;
          end;
        end;
      end;
      function p118(const A: array of ICell): ICell; { MoveWindow }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('VIDEO.mode',[H.Lookup('VIDEO.add')]);
        while True do begin
          ExCheckpoint;
          if v38.V.Truth then begin
            Exit;
          end
          else
          if Bool(ArcBinary('>',v24,v26).V.Truth or ArcBinary('>',v25,v27).V.Truth).V.Truth then begin
            v84.V.Put(v30);
            v86.V.Put(ArcBinary('+',v30,ArcBinary('*',Num(799),v28)));
            v85.V.Put(v31);
            v87.V.Put(ArcBinary('+',v31,ArcBinary('*',Num(251),v29)));
            p96([]);
            if ArcUnary('NOT',v38).V.Truth then begin
              v24.V.Put(v84);
              v26.V.Put(v86);
              v25.V.Put(v85);
              v27.V.Put(v87);
            end
            else begin
              H.Call('VIDEO.fill',[Num(0)]);
              v37.V.Put(ArcBinary('+',v37,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(5),nil)));
              v39.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(3)));
            end;
          end
          else
          if ArcBinary('>',ArcBinary('-',v24,v30),Num(0)).V.Truth then begin
            v84.V.Put(v30);
            v86.V.Put(v24);
            v85.V.Put(v25);
            v87.V.Put(v27);
            p96([]);
            if ArcUnary('NOT',v38).V.Truth then begin
              v24.V.Put(v84);
            end;
          end
          else
          if ArcBinary('>',ArcBinary('-',ArcBinary('+',v30,ArcBinary('*',Num(799),v28)),v26),Num(0)).V.Truth then begin
            v84.V.Put(v26);
            v86.V.Put(ArcBinary('+',v30,ArcBinary('*',Num(799),v28)));
            v85.V.Put(v25);
            v87.V.Put(v27);
            p96([]);
            if ArcUnary('NOT',v38).V.Truth then begin
              v26.V.Put(v86);
            end;
          end
          else
          if ArcBinary('>',ArcBinary('-',v25,v31),Num(0)).V.Truth then begin
            v84.V.Put(v24);
            v86.V.Put(v26);
            v85.V.Put(v31);
            v87.V.Put(v25);
            p96([]);
            if ArcUnary('NOT',v38).V.Truth then begin
              v25.V.Put(v85);
            end;
          end
          else
          if ArcBinary('>',ArcBinary('-',ArcBinary('+',v31,ArcBinary('*',Num(251),v29)),v27),Num(0)).V.Truth then begin
            v84.V.Put(v24);
            v86.V.Put(v26);
            v85.V.Put(v27);
            v87.V.Put(ArcBinary('+',v31,ArcBinary('*',Num(251),v29)));
            p96([]);
            if ArcUnary('NOT',v38).V.Truth then begin
              v27.V.Put(v87);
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
      v99:=Scalar('INTEGER');
      v100:=Scalar('INTEGER');
      v101:=Scalar('INTEGER');
      v102:=Scalar('INTEGER');
      v103:=Scalar('INTEGER');
      v104:=Scalar('INTEGER');
      v105:=Scalar('INTEGER');
      v106:=Scalar('INTEGER');
      v107:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v19]);
      v99.V.Put(H.Lookup('VIDEO.ScaleX'));
      v100.V.Put(H.Lookup('VIDEO.ScaleY'));
      v106.V.Put(ArcBinary('*',H.Lookup('VIDEO.rollX'),v99));
      v107.V.Put(ArcBinary('*',H.Lookup('VIDEO.rollY'),v100));
      v101.V.Put(H.Lookup('VIDEO.WindowW'));
      v102.V.Put(H.Lookup('VIDEO.WindowE'));
      v103.V.Put(H.Lookup('VIDEO.WindowS'));
      v104.V.Put(H.Lookup('VIDEO.WindowN'));
      Builtin('EXCL',[v36,Num(0)]);
      Builtin('INCL',[v37,Num(0)]);
      H.Call('Scheduler.ExitGate',[v19]);
      p40([]);
      v38.V.Put(Bool(False));
      p114([]);
      v28.V.Put(v99);
      v29.V.Put(v100);
      p118([]);
      if ArcUnary('NOT',v38).V.Truth then begin
        H.Call('VIDEO.mode',[H.Lookup('VIDEO.add')]);
        H.Call('VIDEO.color',[Num(3)]);
        v101.V.Put(ArcBinary('DIV',ArcUnary('-',v30),v28));
        v103.V.Put(ArcBinary('DIV',ArcUnary('-',v31),v29));
        v102.V.Put(ArcBinary('DIV',ArcBinary('-',v13.V.Deref.V.Field('ctX'),v30),v28));
        v104.V.Put(ArcBinary('DIV',ArcBinary('-',v13.V.Deref.V.Field('ctY'),v31),v29));
        H.Call('VIDEO.vect',[v101,v103,v102,v103]);
        H.Call('VIDEO.vect',[v102,v103,v102,v104]);
        H.Call('VIDEO.vect',[v102,v104,v101,v104]);
        H.Call('VIDEO.vect',[v101,v104,v101,v103]);
        Builtin('EXCL',[v37,Num(0)]);
      end;
    end;
    function p119(const A: array of ICell): ICell; { RefText }
    var
      v120: ICell;
      v121: ICell;
      v122: ICell;
      tmp123: Integer;
      tmp124: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v120:=ArcVector(Num(0),Num(3),ArcVector(Num(0),Num(79),Scalar('CHAR')));
      v121:=Scalar('INTEGER');
      v122:=Scalar('BITSET');
      H.Call('Scheduler.EnterGate',[v19]);
      v120.V.Put(v12);
      v122.V.Put(v39);
      v39.V.Put(Scalar('BITSET'));
      Builtin('EXCL',[v36,Num(5)]);
      H.Call('Scheduler.ExitGate',[v19]);
      v121.V.Put(Num(0));
      tmp123 := Num(3).V.N;
      tmp124 := Num(1).V.N;
      while InLoop(v121,tmp123,tmp124) do begin
        ExCheckpoint;
        if ArcBinary('IN',v121,v122).V.Truth then begin
          H.Call('VIDEO.print',[v121,Num(0),TextValue(#37#115),v120.V.Item(v121.V.N)]);
        end;
        Advance(v121,tmp124);
      end;
      Builtin('EXCL',[v37,Num(5)]);
    end;
    function p125(const A: array of ICell): ICell; { AppSeg }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('EXCL',[v36,Num(2)]);
      H.Call('VIDEO.mode',[H.Lookup('VIDEO.add')]);
      v1.V.Put(H.Lookup('ModelMisc.X1'));
      v2.V.Put(H.Lookup('ModelMisc.X2'));
      v3.V.Put(H.Lookup('ModelMisc.Y1'));
      v4.V.Put(H.Lookup('ModelMisc.Y2'));
      v5.V.Put(H.Lookup('ModelMisc.Size'));
      v6.V.Put(H.Lookup('ModelMisc.Layer'));
      p75([]);
      H.Call('Scheduler.Send',[v18]);
    end;
    function p126(const A: array of ICell): ICell; { DelSeg }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('EXCL',[v36,Num(3)]);
      H.Call('VIDEO.mode',[H.Lookup('VIDEO.com')]);
      v1.V.Put(H.Lookup('ModelMisc.X1'));
      v2.V.Put(H.Lookup('ModelMisc.X2'));
      v3.V.Put(H.Lookup('ModelMisc.Y1'));
      v4.V.Put(H.Lookup('ModelMisc.Y2'));
      v5.V.Put(H.Lookup('ModelMisc.Size'));
      v6.V.Put(H.Lookup('ModelMisc.Layer'));
      p75([]);
      H.Call('Scheduler.Send',[v18]);
    end;
    function p127(const A: array of ICell): ICell; { Out }
    begin
      Result:=nil;
      CheckCount(A,0);
      while True do begin
        ExCheckpoint;
        H.Call('Scheduler.Wait',[v16]);
        while ArcBinary('#',ArcBinary('+',v36,v37),Scalar('BITSET')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('IN',Num(4),v36).V.Truth then begin
            H.Call('VIDEO.fill',[Num(0)]);
            H.Call('VIDEO.finish',[]);
            Builtin('HALT',[]);
          end
          else
          if ArcBinary('IN',Num(0),ArcBinary('+',v36,v37)).V.Truth then begin
            p98([]);
          end
          else
          if ArcBinary('IN',Num(1),ArcBinary('+',v36,v37)).V.Truth then begin
            p41([]);
          end
          else
          if ArcBinary('IN',Num(5),ArcBinary('+',v36,v37)).V.Truth then begin
            p119([]);
          end
          else
          if ArcBinary('IN',Num(2),v36).V.Truth then begin
            p125([]);
          end
          else
          if ArcBinary('IN',Num(3),v36).V.Truth then begin
            p126([]);
          end;
        end;
      end;
    end;
    function p128(const A: array of ICell): ICell; { OpenWindow }
    var
      v129: ICell;
      v130: ICell;
      v131: ICell;
      v132: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v129:=A[0].V.Clone;
      v130:=A[1].V.Clone;
      v131:=A[2].V.Clone;
      v132:=A[3].V.Clone;
      if ArcBinary('=',v129,Scalar('ADDRESS')).V.Truth then begin
        H.Call('VIDEO.CloseWindow',[]);
        Exit;
      end;
      if ArcUnary('NOT',v15).V.Truth then begin
        v24.V.Put(Num(0));
        v26.V.Put(ArcUnary('-',Num(1)));
        v25.V.Put(Num(0));
        v27.V.Put(ArcUnary('-',Num(1)));
        v13.V.Put(v129);
        v36.V.Put(Scalar('BITSET'));
        v37.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(5),nil));
        v39.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(3)));
        v11.V.Put(H.Call('Scheduler.MakeProcess',[Callback(@p127),Builtin('ADR',[v10]),Builtin('SIZE',[v10])]));
        H.Call('Scheduler.InitSignal',[v17]);
        H.Call('Scheduler.InitSignal',[v16]);
        H.Call('Scheduler.InitSignal',[v18]);
        H.Call('Scheduler.SetHaltSignal',[v11,v17]);
        H.Call('Scheduler.InitGate',[v19]);
        H.Call('VIDEO.start',[]);
        H.Call('VIDEO.fill',[Num(0)]);
        H.Call('Scheduler.Start',[v11]);
        v15.V.Put(Bool(True));
      end;
      H.Call('VIDEO.SetWindow',[v130,v131,v132]);
    end;
    function p133(const A: array of ICell): ICell; { CloseWindow }
    var
      v134: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v134:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      if ArcUnary('NOT',v15).V.Truth then begin
        Exit;
      end;
      Builtin('INCL',[v36,Num(4)]);
      H.Call('Scheduler.Send',[v16]);
      H.Call('Scheduler.Wait',[v17]);
      v13.V.Put(Scalar('ADDRESS'));
      v15.V.Put(Bool(False));
      H.Call('VIDEO.finish',[]);
    end;
    function p135(const A: array of ICell): ICell; { SetWindow }
    var
      v136: ICell;
      v137: ICell;
      v138: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v136:=A[0].V.Clone;
      v137:=A[1].V.Clone;
      v138:=A[2].V.Clone;
      if ArcUnary('NOT',v15).V.Truth then begin
        Exit;
      end;
      H.Call('Scheduler.EnterGate',[v19]);
      H.Lookup('VIDEO.ScaleX').V.Put(v136);
      H.Lookup('VIDEO.ScaleY').V.Put(ArcBinary('DIV',ArcBinary('*',H.Lookup('VIDEO.ScaleX'),H.Lookup('VIDEO.dotszY')),H.Lookup('VIDEO.dotszX')));
      H.Lookup('VIDEO.WindowX').V.Put(v137);
      H.Lookup('VIDEO.WindowY').V.Put(v138);
      H.Lookup('VIDEO.WindowW').V.Put(ArcBinary('-',H.Lookup('VIDEO.WindowX'),ArcBinary('*',Num(400),H.Lookup('VIDEO.ScaleX'))));
      H.Lookup('VIDEO.WindowE').V.Put(ArcBinary('+',H.Lookup('VIDEO.WindowX'),ArcBinary('*',Num(399),H.Lookup('VIDEO.ScaleX'))));
      H.Lookup('VIDEO.WindowS').V.Put(ArcBinary('-',H.Lookup('VIDEO.WindowY'),ArcBinary('*',Num(150),H.Lookup('VIDEO.ScaleY'))));
      H.Lookup('VIDEO.WindowN').V.Put(ArcBinary('+',H.Lookup('VIDEO.WindowY'),ArcBinary('*',Num(101),H.Lookup('VIDEO.ScaleY'))));
      v20.V.Put(v137);
      v21.V.Put(v137);
      v22.V.Put(v138);
      v23.V.Put(v138);
      Builtin('INCL',[v36,Num(0)]);
      Builtin('INCL',[v36,Num(1)]);
      H.Call('Scheduler.Send',[v16]);
      H.Call('Scheduler.ExitGate',[v19]);
    end;
    function p139(const A: array of ICell): ICell; { Cursor }
    var
      v140: ICell;
      v141: ICell;
      v142: ICell;
      v143: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v140:=A[0].V.Clone;
      v141:=A[1].V.Clone;
      v142:=A[2].V.Clone;
      v143:=A[3].V.Clone;
      if ArcUnary('NOT',v15).V.Truth then begin
        Exit;
      end;
      H.Call('Scheduler.EnterGate',[v19]);
      v20.V.Put(v140);
      v22.V.Put(v141);
      v21.V.Put(v142);
      v23.V.Put(v143);
      Builtin('INCL',[v36,Num(1)]);
      H.Call('Scheduler.Send',[v16]);
      H.Call('Scheduler.ExitGate',[v19]);
    end;
    function p144(const A: array of ICell): ICell; { Text }
    var
      v145: ICell;
      v146: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v145:=A[0].V.Clone;
      v146:=A[1].V.Clone;
      if ArcUnary('NOT',v15).V.Truth then begin
        Exit;
      end;
      H.Call('Scheduler.EnterGate',[v19]);
      H.Call('Image.image0',[v12.V.Item(v145.V.N),TextValue(#37#115),v146]);
      Builtin('INCL',[v39,v145]);
      Builtin('INCL',[v36,Num(5)]);
      H.Call('Scheduler.Send',[v16]);
      H.Call('Scheduler.ExitGate',[v19]);
    end;
    function p147(const A: array of ICell): ICell; { Drow }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcUnary('NOT',v15).V.Truth then begin
        Exit;
      end;
      Builtin('INCL',[v36,Num(2)]);
      H.Call('Scheduler.Send',[v16]);
      H.Call('Scheduler.Wait',[v18]);
    end;
    function p148(const A: array of ICell): ICell; { Delete }
    var
      v149: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v149:=ArcVector(Num(0),Num(25),Scalar('CHAR'));
      if ArcUnary('NOT',v15).V.Truth then begin
        Exit;
      end;
      Builtin('INCL',[v36,Num(3)]);
      H.Call('Scheduler.Send',[v16]);
      H.Call('Scheduler.Wait',[v18]);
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
    v9:=Num(4);
    v10:=ArcVector(Num(0),Num(1999),Scalar('INTEGER'));
    v11:=H.NewValue('Scheduler.ProcessId');
    v12:=ArcVector(Num(0),Num(3),ArcVector(Num(0),Num(79),Scalar('CHAR')));
    v13:=H.NewValue('Model.Object');
    v14:=Scalar('BOOLEAN');
    v15:=Scalar('BOOLEAN');
    v16:=H.NewValue('Scheduler.Signal');
    v17:=H.NewValue('Scheduler.Signal');
    v18:=H.NewValue('Scheduler.Signal');
    v19:=H.NewValue('Scheduler.Gate');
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
    v36:=Scalar('BITSET');
    v37:=Scalar('BITSET');
    v38:=Scalar('BOOLEAN');
    v39:=Scalar('BITSET');
    v79:=Scalar('BITSET');
    v84:=Scalar('INTEGER');
    v85:=Scalar('INTEGER');
    v86:=Scalar('INTEGER');
    v87:=Scalar('INTEGER');
    v150:=Scalar('INTEGER');
    v15.V.Put(Bool(False));
    v39.V.Put(Scalar('BITSET'));
    v150.V.Put(Num(0));
    tmp151 := Num(3).V.N;
    tmp152 := Num(1).V.N;
    while InLoop(v150,tmp151,tmp152) do begin
      ExCheckpoint;
      H.Call('Image.image0',[v12.V.Item(v150.V.N),TextValue('')]);
      Advance(v150,tmp152);
    end;
    H.Call('Resource.Final',[Callback(@p133)]);
    v79.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(15)));
    if Entry='CursorOFF' then Exit(p40(Args));
    if Entry='RefCursor' then Exit(p41(Args));
    if Entry='line' then Exit(p46(Args));
    if Entry='DoConductor' then Exit(p75(Args));
    if Entry='UnPackSeg' then Exit(p80(Args));
    if Entry='DoInBox0' then Exit(p88(Args));
    if Entry='DoInBox' then Exit(p96(Args));
    if Entry='RefWindow' then Exit(p98(Args));
    if Entry='RefText' then Exit(p119(Args));
    if Entry='AppSeg' then Exit(p125(Args));
    if Entry='DelSeg' then Exit(p126(Args));
    if Entry='Out' then Exit(p127(Args));
    if Entry='OpenWindow' then Exit(p128(Args));
    if Entry='CloseWindow' then Exit(p133(Args));
    if Entry='SetWindow' then Exit(p135(Args));
    if Entry='Cursor' then Exit(p139(Args));
    if Entry='Text' then Exit(p144(Args));
    if Entry='Drow' then Exit(p147(Args));
    if Entry='Delete' then Exit(p148(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Image.image0']);
  H.Require(['Model.Iterate']);
  H.Require(['Model.Object']);
  H.Require(['Model.Segment']);
  H.Require(['Model.Tag']);
  H.Require(['Model.signal']);
  H.Require(['ModelMisc.Layer']);
  H.Require(['ModelMisc.Size']);
  H.Require(['ModelMisc.X1']);
  H.Require(['ModelMisc.X2']);
  H.Require(['ModelMisc.Y1']);
  H.Require(['ModelMisc.Y2']);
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
  Result:=Main([]);
end;
end.
