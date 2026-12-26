unit t;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { t }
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
    v115: ICell;
    function p11(const A: array of ICell): ICell; { init_bcb }
    var
      v12: ICell;
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v12:=A[0].V.Clone;
      v13:=Scalar('INTEGER');
      v10.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',v1,Num(983040))));
      v13.V.Put(ArcBinary('+',Num(32784),ArcBinary('*',v12,Num(4))));
      v9.V.Put(Builtin('ADR',[v10.V.Deref.V.Item(ArcBinary('+',Builtin('ORD',[v10.V.Deref.V.Item(v13.V.N)]),ArcBinary('*',Builtin('ORD',[v10.V.Deref.V.Item(ArcBinary('+',v13,Num(1)).V.N)]),Num(256))).V.N)]));
      v3.V.Put(ArcBinary('+',Builtin('ORD',[v9.V.Deref.V.Item(Num(20).V.N)]),ArcBinary('*',Builtin('ORD',[v9.V.Deref.V.Item(Num(21).V.N)]),Num(256))));
      v4.V.Put(ArcBinary('+',Builtin('ORD',[v9.V.Deref.V.Item(Num(22).V.N)]),ArcBinary('*',Builtin('ORD',[v9.V.Deref.V.Item(Num(23).V.N)]),Num(256))));
      v6.V.Put(ArcBinary('+',Builtin('ORD',[v9.V.Deref.V.Item(Num(10).V.N)]),ArcBinary('*',Builtin('ORD',[v9.V.Deref.V.Item(Num(11).V.N)]),Num(256))));
      v5.V.Put(ArcBinary('+',Builtin('ORD',[v9.V.Deref.V.Item(Num(8).V.N)]),ArcBinary('*',Builtin('ORD',[v9.V.Deref.V.Item(Num(9).V.N)]),Num(256))));
      v7.V.Put(CastTo(Scalar('ADDRESS'),Num(16775436)));
      v8.V.Put(CastTo(Scalar('ADDRESS'),Num(16775432)));
    end;
    function p14(const A: array of ICell): ICell; { write }
    var
      v15: ICell;
      v16: ICell;
      v17: ICell;
      v18: ICell;
      tmp19: Integer;
      tmp20: Integer;
      tmp21: Integer;
      tmp22: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v15:=A[0].V.Clone;
      v16:=Scalar('INTEGER');
      v17:=Scalar('INTEGER');
      v18:=Scalar('INTEGER');
      if ArcBinary('=',v15,Character(30)).V.Truth then begin
        p14([Character(13)]);
        p14([Character(10)]);
        Exit;
      end;
      while True do begin
        ExCheckpoint;
        while True do begin
          ExCheckpoint;
          StoreValue(v7.V.Deref,Character(1));
          if ArcBinary('#',v9.V.Deref.V.Item(Num(12).V.N),Character(0)).V.Truth then begin
            Break;
          end;
          StoreValue(v8.V.Deref,Character(0));
          v16.V.Put(Num(0));
          tmp19 := Num(9).V.N;
          tmp20 := Num(1).V.N;
          while InLoop(v16,tmp19,tmp20) do begin
            ExCheckpoint;
            Advance(v16,tmp20);
          end;
        end;
        StoreValue(v9.V.Deref.V.Item(Num(12).V.N),Character(0));
        StoreValue(v8.V.Deref,Character(0));
        v17.V.Put(ArcBinary('+',Builtin('ORD',[v9.V.Deref.V.Item(Num(14).V.N)]),ArcBinary('<<',Builtin('ORD',[v9.V.Deref.V.Item(Num(15).V.N)]),Num(8))));
        v18.V.Put(ArcBinary('+',Builtin('ORD',[v9.V.Deref.V.Item(Num(16).V.N)]),ArcBinary('<<',Builtin('ORD',[v9.V.Deref.V.Item(Num(17).V.N)]),Num(8))));
        if ArcBinary('=',v17,v4).V.Truth then begin
          v16.V.Put(v3);
        end
        else begin
          v16.V.Put(ArcBinary('+',v17,Num(1)));
        end;
        if ArcBinary('#',v16,v18).V.Truth then begin
          StoreValue(v10.V.Deref.V.Item(v17.V.N),v15);
          StoreValue(v9.V.Deref.V.Item(Num(14).V.N),CastTo(Scalar('CHAR'),v16));
          StoreValue(v9.V.Deref.V.Item(Num(15).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',v16,Num(8))));
          StoreValue(v9.V.Deref.V.Item(Num(12).V.N),Character(1));
          Break;
        end;
        StoreValue(v9.V.Deref.V.Item(Num(12).V.N),Character(1));
        v16.V.Put(Num(0));
        tmp21 := Num(99).V.N;
        tmp22 := Num(1).V.N;
        while InLoop(v16,tmp21,tmp22) do begin
          ExCheckpoint;
          Advance(v16,tmp22);
        end;
      end;
    end;
    function p23(const A: array of ICell): ICell; { write_str }
    var
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
      tmp28: Integer;
      tmp29: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v24:=A[0].V.Clone;
      v25:=A[1].V.Clone;
      v26:=A[2].V.Clone;
      v27:=Scalar('INTEGER');
      v27.V.Put(v25);
      tmp28 := ArcBinary('-',ArcBinary('+',v25,v26),Num(1)).V.N;
      tmp29 := Num(1).V.N;
      while InLoop(v27,tmp28,tmp29) do begin
        ExCheckpoint;
        p14([v24.V.Item(v27.V.N)]);
        Advance(v27,tmp29);
      end;
    end;
    function p30(const A: array of ICell): ICell; { print }
    var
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
      tmp114: ICell;
      function p54(const A: array of ICell): ICell; { Ovr }
      begin
        Result:=nil;
        CheckCount(A,0);
        v41.V.Put(TextValue(#42#42#42#32#112#114#105#110#116#95#101#114#114#111#114#58#32#109#111#114#101#32#116#104#101#110#32#50#53#54#32#98#121#116#101#115#32#102#111#114#32#97#114#103#117#109#101#110#116#32#42#42#42));
        v43.V.Put(Num(0));
        v42.V.Put(Num(53));
      end;
      function p55(const A: array of ICell): ICell; { appInt }
      var
        v56: ICell;
        v57: ICell;
        v58: ICell;
        v59: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v56:=TextValue(#50#49#52#55#52#56#51#54#52#56);
        v57:=Scalar('INTEGER');
        v58:=Scalar('INTEGER');
        v59:=Scalar('BOOLEAN');
        v59.V.Put(ArcBinary('<',CastTo(Scalar('INTEGER'),v49),Num(0)));
        v42.V.Put(ArcBinary('+',Builtin('HIGH',[v41]),Num(1)));
        v43.V.Put(v42);
        if ArcUnary('NOT',ArcBinary('IN',Num(7),v53)).V.Truth then begin
          v51.V.Put(Num(1));
        end;
        if ArcBinary('<',ArcBinary('-',v43,v51),Num(1)).V.Truth then begin
          v51.V.Put(ArcBinary('-',v43,Num(1)));
        end;
        if ArcBinary('=',CastTo(Scalar('INTEGER'),v49),Builtin('MIN',[Scalar('INTEGER')])).V.Truth then begin
          v57.V.Put(Num(9));
          while Bool(ArcBinary('>',v51,Num(0)).V.Truth or ArcBinary('>=',v57,Num(0)).V.Truth).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v43]);
            v41.V.Item(v43.V.N).V.Put(v56.V.Item(v57.V.N));
            Builtin('DEC',[v51]);
            Builtin('DEC',[v57]);
          end;
        end
        else begin
          if v59.V.Truth then begin
            v49.V.Put(Builtin('ABS',[CastTo(Scalar('INTEGER'),v49)]));
          end;
          while Bool(ArcBinary('>',v51,Num(0)).V.Truth or ArcBinary('#',CastTo(Scalar('INTEGER'),v49),Num(0)).V.Truth).V.Truth do begin
            ExCheckpoint;
            v58.V.Put(Builtin('ABS',[ArcBinary('MOD',CastTo(Scalar('INTEGER'),v49),Num(10))]));
            Builtin('DEC',[v43]);
            v41.V.Item(v43.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v58,Builtin('ORD',[TextValue(#48)]))));
            v49.V.Put(ArcBinary('DIV',CastTo(Scalar('INTEGER'),v49),Num(10)));
            Builtin('DEC',[v51]);
          end;
        end;
        if Bool(ArcBinary('IN',Num(2),v53).V.Truth and ArcBinary('IN',Num(6),v53).V.Truth).V.Truth then begin
          v58.V.Put(ArcBinary('-',v42,v50));
          if ArcBinary('<',v58,Num(0)).V.Truth then begin
            v58.V.Put(Num(0));
          end;
          if Bool(ArcBinary('#',ArcBinary('*',AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(1),nil),v53),Scalar('BITSET')).V.Truth or v59.V.Truth).V.Truth then begin
            Builtin('INC',[v58]);
          end;
          while ArcBinary('<',v58,v43).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v43]);
            v41.V.Item(v43.V.N).V.Put(TextValue(#48));
          end;
        end;
        if ArcBinary('IN',Num(4),v53).V.Truth then begin
          Builtin('DEC',[v43]);
          if v59.V.Truth then begin
            v41.V.Item(v43.V.N).V.Put(TextValue(#45));
          end
          else begin
            v41.V.Item(v43.V.N).V.Put(TextValue(#32));
          end;
        end
        else
        if ArcBinary('IN',Num(1),v53).V.Truth then begin
          Builtin('DEC',[v43]);
          if v59.V.Truth then begin
            v41.V.Item(v43.V.N).V.Put(TextValue(#45));
          end
          else begin
            v41.V.Item(v43.V.N).V.Put(TextValue(#43));
          end;
        end
        else
        if v59.V.Truth then begin
          Builtin('DEC',[v43]);
          v41.V.Item(v43.V.N).V.Put(TextValue(#45));
        end;
      end;
      function p60(const A: array of ICell): ICell; { appCar }
      var
        v61: ICell;
        v62: ICell;
        v63: ICell;
        v64: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v61:=A[0].V.Clone;
        v62:=Scalar('INTEGER');
        v63:=Scalar('BITSET');
        v64:=ArcVector(Num(0),Num(16),Scalar('CHAR'));
        if ArcBinary('IN',Num(5),v53).V.Truth then begin
          v64.V.Put(v37);
        end
        else begin
          v64.V.Put(v38);
        end;
        v63.V.Put(CastTo(Scalar('BITSET'),ArcBinary('-',CastTo(Scalar('INTEGER'),ArcBinary('<<',Num(1),v61)),Num(1))));
        v42.V.Put(ArcBinary('+',Builtin('HIGH',[v41]),Num(1)));
        v43.V.Put(v42);
        if ArcBinary('IN',Num(3),v53).V.Truth then begin
          Builtin('DEC',[v43]);
          v41.V.Item(v43.V.N).V.Put(v48);
        end;
        if ArcUnary('NOT',ArcBinary('IN',Num(7),v53)).V.Truth then begin
          v51.V.Put(Num(1));
        end;
        if ArcBinary('<',ArcBinary('-',v43,v51),Num(1)).V.Truth then begin
          v51.V.Put(ArcBinary('-',v43,Num(1)));
        end;
        while Bool(ArcBinary('>',v51,Num(0)).V.Truth or ArcBinary('#',CastTo(Scalar('INTEGER'),v49),Num(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v62.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v49),v63)));
          Builtin('DEC',[v43]);
          v41.V.Item(v43.V.N).V.Put(v64.V.Item(v62.V.N));
          v49.V.Put(ArcBinary('>>',ArcBinary('-',CastTo(Scalar('BITSET'),v49),v63),v61));
          Builtin('DEC',[v51]);
        end;
        if Bool(ArcBinary('IN',Num(2),v53).V.Truth and ArcBinary('IN',Num(6),v53).V.Truth).V.Truth then begin
          v62.V.Put(ArcBinary('-',v42,v50));
          if ArcBinary('<',v62,Num(0)).V.Truth then begin
            v62.V.Put(Num(0));
          end;
          while ArcBinary('<',v62,v43).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v43]);
            v41.V.Item(v43.V.N).V.Put(TextValue(#48));
          end;
        end;
      end;
      function p65(const A: array of ICell): ICell; { appStr }
      var
        v66: ICell;
        v67: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v66:=Scalar('ADDRESS');
        v67:=Scalar('INTEGER');
        v66.V.Put(v49);
        v43.V.Put(Num(0));
        v42.V.Put(Num(0));
        v67.V.Put(Num(0));
        if ArcBinary('=',v66,Scalar('ADDRESS')).V.Truth then begin
          Exit;
        end;
        if ArcBinary('=',ArcBinary('*',AddRange(AddRange(AddRange(Scalar('BITSET'),Num(6),nil),Num(7),nil),Num(8),nil),v53),Scalar('BITSET')).V.Truth then begin
          while ArcBinary('#',v66.V.Deref.V.Item(v67.V.N),Character(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v44,v39).V.Truth then begin
              v40.V.Item(v39.V.N).V.Put(Character(0));
              p23([v40,Num(0),v39]);
              v44.V.Put(Num(0));
            end;
            v40.V.Item(v44.V.N).V.Put(v66.V.Deref.V.Item(v67.V.N));
            Builtin('INC',[v44]);
            Builtin('INC',[v67]);
          end;
          Exit;
        end;
        if ArcBinary('IN',Num(8),v53).V.Truth then begin
          while Bool(ArcBinary('#',v66.V.Deref.V.Item(v67.V.N),Character(0)).V.Truth and ArcBinary('>',v52,Num(0)).V.Truth).V.Truth do begin
            ExCheckpoint;
            Builtin('INC',[v67]);
            Builtin('DEC',[v52]);
          end;
          if ArcBinary('=',v66.V.Deref.V.Item(v67.V.N),Character(0)).V.Truth then begin
            Exit;
          end;
        end;
        if ArcBinary('IN',Num(7),v53).V.Truth then begin
          while Bool(Bool(ArcBinary('<=',v42,Builtin('HIGH',[v41])).V.Truth and ArcBinary('#',v66.V.Deref.V.Item(v67.V.N),Character(0)).V.Truth).V.Truth and ArcBinary('>',v51,Num(0)).V.Truth).V.Truth do begin
            ExCheckpoint;
            v41.V.Item(v42.V.N).V.Put(v66.V.Deref.V.Item(v67.V.N));
            Builtin('INC',[v42]);
            Builtin('INC',[v67]);
            Builtin('DEC',[v51]);
          end;
        end
        else begin
          while Bool(ArcBinary('<=',v42,Builtin('HIGH',[v41])).V.Truth and ArcBinary('#',v66.V.Deref.V.Item(v67.V.N),Character(0)).V.Truth).V.Truth do begin
            ExCheckpoint;
            v41.V.Item(v42.V.N).V.Put(v66.V.Deref.V.Item(v67.V.N));
            Builtin('INC',[v42]);
            Builtin('INC',[v67]);
          end;
        end;
      end;
      function p68(const A: array of ICell): ICell; { appChar }
      var
        v69: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v69:=A[0].V.Clone;
        v43.V.Put(Num(0));
        v42.V.Put(Num(0));
        if ArcBinary('IN',Num(7),v53).V.Truth then begin
        end
        else begin
          v51.V.Put(Num(1));
        end;
        while Bool(ArcBinary('>',v51,Num(0)).V.Truth and ArcBinary('<',v42,Builtin('HIGH',[v41])).V.Truth).V.Truth do begin
          ExCheckpoint;
          v41.V.Item(v42.V.N).V.Put(v69);
          Builtin('INC',[v42]);
          Builtin('DEC',[v51]);
        end;
      end;
      function p70(const A: array of ICell): ICell; { appSet }
      var
        v71: ICell;
        v72: ICell;
        v73: ICell;
        function p74(const A: array of ICell): ICell; { appNum }
        var
          v75: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v75:=A[0].V.Clone;
          if ArcBinary('>',ArcBinary('DIV',v75,Num(10)),Num(0)).V.Truth then begin
            p74([ArcBinary('DIV',v75,Num(10))]);
          end;
          v41.V.Item(v42.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',ArcBinary('MOD',v75,Num(10)),Builtin('ORD',[TextValue(#48)]))));
          Builtin('INC',[v42]);
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
        v71:=Scalar('INTEGER');
        v72:=Scalar('INTEGER');
        v73:=Scalar('BOOLEAN');
        v72.V.Put(Num(0));
        v73.V.Put(Bool(True));
        v42.V.Put(Num(1));
        v43.V.Put(Num(0));
        v41.V.Item(Num(0).V.N).V.Put(TextValue(#123));
        v71.V.Put(Num(0));
        repeat
          ExCheckpoint;
          if ArcBinary('IN',v71,CastTo(Scalar('BITSET'),v49)).V.Truth then begin
            Builtin('INC',[v72]);
          end
          else
          if ArcBinary('>',v72,Num(0)).V.Truth then begin
            if ArcUnary('NOT',v73).V.Truth then begin
              v41.V.Item(v42.V.N).V.Put(TextValue(#44));
              Builtin('INC',[v42]);
            end;
            if ArcBinary('=',v72,Num(1)).V.Truth then begin
              p74([ArcBinary('-',v71,Num(1))]);
            end
            else begin
              p74([ArcBinary('-',v71,v72)]);
              v41.V.Item(v42.V.N).V.Put(TextValue(#46));
              Builtin('INC',[v42]);
              v41.V.Item(v42.V.N).V.Put(TextValue(#46));
              Builtin('INC',[v42]);
              p74([ArcBinary('-',v71,Num(1))]);
            end;
            v72.V.Put(Num(0));
            v73.V.Put(Bool(False));
          end;
          v71.V.Put(ArcBinary('+',v71,Num(1)));
        until ArcBinary('>',v71,Num(32)).V.Truth;
        v41.V.Item(v42.V.N).V.Put(TextValue(#125));
        Builtin('INC',[v42]);
      end;
      function p76(const A: array of ICell): ICell; { appFloatF }
      var
        v77: ICell;
        v78: ICell;
        v79: ICell;
        v80: ICell;
        v81: ICell;
        tmp82: Integer;
        tmp83: Integer;
        tmp84: Integer;
        tmp85: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v77:=Scalar('INTEGER');
        v78:=Scalar('INTEGER');
        v79:=Scalar('INTEGER');
        v80:=Scalar('BOOLEAN');
        v81:=Scalar('REAL');
        v80.V.Put(ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),v49)));
        v49.V.Put(ArcBinary('-',CastTo(Scalar('BITSET'),v49),AddRange(Scalar('BITSET'),Num(31),nil)));
        if ArcUnary('NOT',ArcBinary('IN',Num(6),v53)).V.Truth then begin
          Builtin('INCL',[v53,Num(6)]);
          v50.V.Put(Num(6));
        end;
        if Bool(ArcBinary('IN',Num(7),v53).V.Truth and ArcBinary('=',v51,Num(0)).V.Truth).V.Truth then begin
          if ArcBinary('IN',Num(3),v53).V.Truth then begin
            v43.V.Put(Builtin('HIGH',[v41]));
            v42.V.Put(ArcBinary('+',v43,Num(1)));
            v41.V.Item(v43.V.N).V.Put(TextValue(#46));
          end
          else begin
            v43.V.Put(ArcBinary('+',Builtin('HIGH',[v41]),Num(1)));
            v42.V.Put(v43);
          end;
        end
        else begin
          if ArcUnary('NOT',ArcBinary('IN',Num(7),v53)).V.Truth then begin
            v51.V.Put(Num(3));
            Builtin('INCL',[v53,Num(7)]);
          end;
          v43.V.Put(ArcBinary('-',Builtin('HIGH',[v41]),v51));
          v42.V.Put(ArcBinary('+',Builtin('HIGH',[v41]),Num(1)));
          if ArcBinary('<',v43,Num(1)).V.Truth then begin
            p54([]);
            Exit;
          end;
          v41.V.Item(v43.V.N).V.Put(TextValue(#46));
          v81.V.Put(CastTo(Scalar('REAL'),v49));
          if ArcBinary('>',v81,ArcReal(1000000000.0)).V.Truth then begin
            v81.V.Put(ArcReal(0.0));
          end
          else begin
            v81.V.Put(ArcBinary('-',v81,H.Call('t.FLOAT',[H.Call('t.TRUNC',[v81])])));
          end;
          v77.V.Put(Num(1));
          tmp82 := v51.V.N;
          tmp83 := Num(1).V.N;
          while InLoop(v77,tmp82,tmp83) do begin
            ExCheckpoint;
            v81.V.Put(ArcBinary('*',v81,ArcReal(10.0)));
            v78.V.Put(H.Call('t.TRUNC',[v81]));
            Builtin('ASSERT',[Bool(ArcBinary('>=',v78,Num(0)).V.Truth and ArcBinary('<=',v78,Num(9)).V.Truth)]);
            v41.V.Item(ArcBinary('+',v43,v77).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v78)));
            v81.V.Put(ArcBinary('-',v81,H.Call('t.FLOAT',[v78])));
            Advance(v77,tmp83);
          end;
        end;
        v81.V.Put(CastTo(Scalar('REAL'),v49));
        if ArcBinary('<',v81,ArcReal(1.0)).V.Truth then begin
          Builtin('DEC',[v43]);
          if ArcBinary('<',v43,Num(1)).V.Truth then begin
            p54([]);
            Exit;
          end;
          v41.V.Item(v43.V.N).V.Put(TextValue(#48));
        end
        else
        if ArcBinary('>',v81,H.Call('t.FLOAT',[Builtin('MAX',[Scalar('INTEGER')])])).V.Truth then begin
          v79.V.Put(Num(0));
          repeat
            ExCheckpoint;
            v81.V.Put(ArcBinary('/',v81,ArcReal(10.0)));
            Builtin('DEC',[v43]);
            Builtin('INC',[v79]);
          until ArcBinary('<',v81,ArcReal(1.0)).V.Truth;
          if ArcBinary('<',v43,Num(1)).V.Truth then begin
            p54([]);
            Exit;
          end;
          v77.V.Put(Num(0));
          tmp84 := ArcBinary('-',v79,Num(1)).V.N;
          tmp85 := Num(1).V.N;
          while InLoop(v77,tmp84,tmp85) do begin
            ExCheckpoint;
            v81.V.Put(ArcBinary('*',v81,ArcReal(10.0)));
            v78.V.Put(H.Call('t.TRUNC',[v81]));
            v81.V.Put(ArcBinary('-',v81,H.Call('t.FLOAT',[v78])));
            v41.V.Item(ArcBinary('+',v43,v77).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v78)));
            Advance(v77,tmp85);
          end;
        end
        else begin
          v77.V.Put(H.Call('t.TRUNC',[v81]));
          Builtin('ASSERT',[ArcBinary('>=',v77,Num(0))]);
          while ArcBinary('#',v77,Num(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('<',v43,Num(1)).V.Truth then begin
              p54([]);
              Exit;
            end;
            Builtin('DEC',[v43]);
            v41.V.Item(v43.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),ArcBinary('MOD',v77,Num(10)))));
            v77.V.Put(ArcBinary('DIV',v77,Num(10)));
          end;
        end;
        if Bool(ArcBinary('IN',Num(2),v53).V.Truth and ArcBinary('IN',Num(6),v53).V.Truth).V.Truth then begin
          v78.V.Put(ArcBinary('-',v42,v50));
          if ArcBinary('<',v78,Num(1)).V.Truth then begin
            v78.V.Put(Num(1));
          end;
          while ArcBinary('<',v78,v43).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v43]);
            v41.V.Item(v43.V.N).V.Put(TextValue(#48));
          end;
        end;
        Builtin('ASSERT',[ArcBinary('>=',v43,Num(1))]);
        if ArcBinary('IN',Num(1),v53).V.Truth then begin
          Builtin('DEC',[v43]);
          if v80.V.Truth then begin
            v41.V.Item(v43.V.N).V.Put(TextValue(#45));
          end
          else begin
            v41.V.Item(v43.V.N).V.Put(TextValue(#43));
          end;
        end
        else
        if ArcBinary('IN',Num(4),v53).V.Truth then begin
          Builtin('DEC',[v43]);
          if v80.V.Truth then begin
            v41.V.Item(v43.V.N).V.Put(TextValue(#45));
          end
          else begin
            v41.V.Item(v43.V.N).V.Put(TextValue(#32));
          end;
        end
        else
        if v80.V.Truth then begin
          Builtin('DEC',[v43]);
          v41.V.Item(v43.V.N).V.Put(TextValue(#45));
        end;
      end;
      function p86(const A: array of ICell): ICell; { appFloatE }
      var
        v87: ICell;
        v88: ICell;
        v89: ICell;
        v90: ICell;
        v91: ICell;
        tmp92: Integer;
        tmp93: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v87:=Scalar('BOOLEAN');
        v88:=Scalar('REAL');
        v89:=Scalar('INTEGER');
        v90:=Scalar('INTEGER');
        v91:=Scalar('INTEGER');
        v87.V.Put(ArcBinary('#',ArcBinary('*',AddRange(Scalar('BITSET'),Num(31),nil),CastTo(Scalar('BITSET'),v49)),Scalar('BITSET')));
        v49.V.Put(ArcBinary('-',CastTo(Scalar('BITSET'),v49),AddRange(Scalar('BITSET'),Num(31),nil)));
        v43.V.Put(Num(0));
        v42.V.Put(Num(0));
        if ArcUnary('NOT',ArcBinary('IN',Num(6),v53)).V.Truth then begin
          Builtin('INCL',[v53,Num(6)]);
          v50.V.Put(Num(10));
        end;
        if ArcBinary('IN',Num(1),v53).V.Truth then begin
          if v87.V.Truth then begin
            v41.V.Item(v42.V.N).V.Put(TextValue(#45));
          end
          else begin
            v41.V.Item(v42.V.N).V.Put(TextValue(#43));
          end;
          Builtin('INC',[v42]);
        end
        else
        if ArcBinary('IN',Num(4),v53).V.Truth then begin
          if v87.V.Truth then begin
            v41.V.Item(v42.V.N).V.Put(TextValue(#45));
          end
          else begin
            v41.V.Item(v42.V.N).V.Put(TextValue(#32));
          end;
          Builtin('INC',[v42]);
        end
        else
        if v87.V.Truth then begin
          v41.V.Item(v42.V.N).V.Put(TextValue(#45));
          Builtin('INC',[v42]);
        end;
        v88.V.Put(CastTo(Scalar('REAL'),v49));
        v91.V.Put(Num(0));
        while ArcBinary('>=',v88,ArcReal(10.0)).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v91]);
          v88.V.Put(ArcBinary('/',v88,ArcReal(10.0)));
        end;
        while Bool(ArcBinary('<',v88,ArcReal(1.0)).V.Truth and ArcBinary('>',v91,ArcUnary('-',Num(50))).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('DEC',[v91]);
          v88.V.Put(ArcBinary('*',v88,ArcReal(10.0)));
        end;
        if ArcBinary('<=',v91,ArcUnary('-',Num(50))).V.Truth then begin
          v91.V.Put(Num(0));
          v88.V.Put(ArcReal(0.0));
        end;
        v89.V.Put(H.Call('t.TRUNC',[v88]));
        v88.V.Put(ArcBinary('-',v88,H.Call('t.FLOAT',[v89])));
        v41.V.Item(v42.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v89)));
        Builtin('INC',[v42]);
        if Bool(ArcBinary('IN',Num(7),v53).V.Truth and ArcBinary('=',v51,Num(0)).V.Truth).V.Truth then begin
          if ArcBinary('IN',Num(3),v53).V.Truth then begin
            v41.V.Item(v42.V.N).V.Put(TextValue(#46));
            Builtin('INC',[v42]);
          end;
        end
        else begin
          if ArcUnary('NOT',ArcBinary('IN',Num(7),v53)).V.Truth then begin
            v51.V.Put(Num(3));
            Builtin('INCL',[v53,Num(7)]);
          end;
          if ArcBinary('>',v51,ArcBinary('-',ArcBinary('-',Builtin('HIGH',[v41]),v42),Num(8))).V.Truth then begin
            v51.V.Put(ArcBinary('-',ArcBinary('-',Builtin('HIGH',[v41]),v42),Num(8)));
          end;
          v41.V.Item(v42.V.N).V.Put(TextValue(#46));
          Builtin('INC',[v42]);
          v89.V.Put(Num(1));
          tmp92 := v51.V.N;
          tmp93 := Num(1).V.N;
          while InLoop(v89,tmp92,tmp93) do begin
            ExCheckpoint;
            v88.V.Put(ArcBinary('*',v88,ArcReal(10.0)));
            v90.V.Put(H.Call('t.TRUNC',[v88]));
            v88.V.Put(ArcBinary('-',v88,H.Call('t.FLOAT',[v90])));
            Builtin('ASSERT',[Bool(ArcBinary('>=',v90,Num(0)).V.Truth and ArcBinary('<=',v90,Num(9)).V.Truth)]);
            v41.V.Item(v42.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v90)));
            Builtin('INC',[v42]);
            Advance(v89,tmp93);
          end;
        end;
        if ArcBinary('IN',Num(5),v53).V.Truth then begin
          v41.V.Item(v42.V.N).V.Put(TextValue(#69));
        end
        else begin
          v41.V.Item(v42.V.N).V.Put(TextValue(#101));
        end;
        Builtin('INC',[v42]);
        if ArcBinary('<',v91,Num(0)).V.Truth then begin
          v41.V.Item(v42.V.N).V.Put(TextValue(#45));
          v91.V.Put(Builtin('ABS',[v91]));
        end
        else begin
          v41.V.Item(v42.V.N).V.Put(TextValue(#43));
        end;
        Builtin('INC',[v42]);
        v41.V.Item(v42.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),ArcBinary('DIV',v91,Num(10)))));
        Builtin('INC',[v42]);
        v41.V.Item(v42.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),ArcBinary('MOD',v91,Num(10)))));
        Builtin('INC',[v42]);
        Builtin('ASSERT',[ArcBinary('<=',v42,ArcBinary('+',Builtin('HIGH',[v41]),Num(1)))]);
      end;
      function p94(const A: array of ICell): ICell; { appFloatG }
      var
        v95: ICell;
        v96: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v95:=Scalar('REAL');
        v96:=Scalar('INTEGER');
        v95.V.Put(Builtin('ABS',[CastTo(Scalar('REAL'),v49)]));
        v96.V.Put(Num(0));
        if ArcBinary('#',v95,ArcReal(0.0)).V.Truth then begin
          while ArcBinary('>=',v95,ArcReal(10.0)).V.Truth do begin
            ExCheckpoint;
            Builtin('INC',[v96]);
            v95.V.Put(ArcBinary('/',v95,ArcReal(10.0)));
          end;
          while Bool(ArcBinary('<',v95,ArcReal(1.0)).V.Truth and ArcBinary('>',v96,ArcUnary('-',Num(40))).V.Truth).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v96]);
            v95.V.Put(ArcBinary('*',v95,ArcReal(10.0)));
          end;
        end;
        if ArcUnary('NOT',ArcBinary('IN',Num(7),v53)).V.Truth then begin
          v51.V.Put(Num(3));
          Builtin('INCL',[v53,Num(7)]);
        end;
        if Bool(ArcBinary('<',v96,ArcUnary('-',Num(4))).V.Truth or ArcBinary('>=',v96,v51).V.Truth).V.Truth then begin
          Builtin('DEC',[v51]);
          p86([]);
        end
        else begin
          v51.V.Put(ArcBinary('-',ArcBinary('-',v51,v96),Num(1)));
          p76([]);
          if Bool(ArcUnary('NOT',ArcBinary('IN',Num(3),v53)).V.Truth and ArcBinary('#',v51,Num(0)).V.Truth).V.Truth then begin
            while ArcBinary('=',v41.V.Item(ArcBinary('-',v42,Num(1)).V.N),TextValue(#48)).V.Truth do begin
              ExCheckpoint;
              Builtin('DEC',[v42]);
            end;
            if ArcBinary('=',v41.V.Item(ArcBinary('-',v42,Num(1)).V.N),TextValue(#46)).V.Truth then begin
              Builtin('DEC',[v42]);
            end;
          end;
        end;
      end;
      function p97(const A: array of ICell): ICell; { Next }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('<=',v45,Builtin('HIGH',[v31])).V.Truth then begin
          v47.V.Put(v31.V.Item(v45.V.N));
          Builtin('INC',[v45]);
        end
        else begin
          v47.V.Put(Character(0));
        end;
      end;
      function p98(const A: array of ICell): ICell; { SubFormat }
      var
        v105: ICell;
        tmp110: ICell;
        function p99(const A: array of ICell): ICell; { width }
        var
          v100: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v100:=A[0].V.Clone;
          if ArcBinary('IN',Num(8),v53).V.Truth then begin
            v52.V.Put(v100);
          end
          else
          if ArcBinary('IN',Num(7),v53).V.Truth then begin
            v51.V.Put(v100);
          end
          else begin
            Builtin('INCL',[v53,Num(6)]);
            v50.V.Put(v100);
          end;
        end;
        function p101(const A: array of ICell): ICell; { scan_format }
        var
          v102: ICell;
          v103: ICell;
          tmp104: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v102:=Scalar('INTEGER');
          v103:=Scalar('BOOLEAN');
          v53.V.Put(Scalar('BITSET'));
          v103.V.Put(Bool(False));
          v50.V.Put(ArcUnary('-',Num(1)));
          v51.V.Put(ArcUnary('-',Num(1)));
          v52.V.Put(ArcUnary('-',Num(1)));
          repeat
            ExCheckpoint;
            v102.V.Put(ArcUnary('-',Num(1)));
            tmp104 := v47.V.Clone;
            if Matches(tmp104,TextValue(#35),nil) then begin
              Builtin('INCL',[v53,Num(3)]);
            end else
            if Matches(tmp104,TextValue(#43),nil) then begin
              Builtin('INCL',[v53,Num(1)]);
            end else
            if Matches(tmp104,TextValue(#36),nil) then begin
              Builtin('INCL',[v53,Num(2)]);
            end else
            if Matches(tmp104,TextValue(#32),nil) then begin
              Builtin('INCL',[v53,Num(4)]);
            end else
            if Matches(tmp104,TextValue(#45),nil) then begin
              Builtin('INCL',[v53,Num(0)]);
            end else
            if Matches(tmp104,TextValue(#46),nil) then begin
              if ArcBinary('IN',Num(7),v53).V.Truth then begin
                Builtin('INCL',[v53,Num(8)]);
              end
              else begin
                Builtin('INCL',[v53,Num(7)]);
              end;
            end else
            if Matches(tmp104,TextValue(#124),nil) then begin
              Builtin('INCL',[v53,Num(9)]);
            end else
            if Matches(tmp104,TextValue(#42),nil) then begin
              if ArcBinary('<=',v46,Builtin('HIGH',[v32])).V.Truth then begin
                p99([v32.V.Item(v46.V.N)]);
                Builtin('INC',[v46]);
              end;
            end else
            if Matches(tmp104,TextValue(#48),TextValue(#57)) then begin
              v102.V.Put(ArcBinary('-',Builtin('ORD',[v47]),Builtin('ORD',[TextValue(#48)])));
              p97([]);
              if Bool(Bool(Bool(ArcBinary('=',v102,Num(0)).V.Truth and ArcBinary('<=',TextValue(#48),v47).V.Truth).V.Truth and ArcBinary('<=',v47,TextValue(#57)).V.Truth).V.Truth and ArcUnary('NOT',ArcBinary('IN',Num(7),v53)).V.Truth).V.Truth then begin
                Builtin('INCL',[v53,Num(2)]);
              end;
              while Bool(ArcBinary('<=',TextValue(#48),v47).V.Truth and ArcBinary('<=',v47,TextValue(#57)).V.Truth).V.Truth do begin
                ExCheckpoint;
                v102.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v102,Num(10)),Builtin('ORD',[v47])),Builtin('ORD',[TextValue(#48)])));
                p97([]);
              end;
              p99([v102]);
              v45.V.Put(ArcBinary('-',v45,Num(1)));
            end else
            begin
              v48.V.Put(v47);
              v103.V.Put(Bool(True));
            end;
            if ArcBinary('<=',v45,Builtin('HIGH',[v31])).V.Truth then begin
              v47.V.Put(v31.V.Item(v45.V.N));
              Builtin('INC',[v45]);
            end
            else begin
              v47.V.Put(Character(0));
            end;
          until v103.V.Truth;
          if ArcBinary('<',v50,Num(0)).V.Truth then begin
            Builtin('EXCL',[v53,Num(6)]);
            v50.V.Put(Num(0));
          end;
          if ArcBinary('<',v51,Num(0)).V.Truth then begin
            Builtin('EXCL',[v53,Num(7)]);
            v51.V.Put(Num(0));
          end;
          if ArcBinary('<',v52,Num(0)).V.Truth then begin
            Builtin('EXCL',[v53,Num(8)]);
            v52.V.Put(Num(0));
          end;
        end;
        function p106(const A: array of ICell): ICell; { left_justify }
        begin
          Result:=nil;
          CheckCount(A,0);
          while ArcBinary('<',v43,v42).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v44,v39).V.Truth then begin
              v40.V.Item(v39.V.N).V.Put(Character(0));
              p23([v40,Num(0),v39]);
              v44.V.Put(Num(0));
            end;
            v40.V.Item(v44.V.N).V.Put(v41.V.Item(v43.V.N));
            Builtin('INC',[v44]);
            Builtin('INC',[v43]);
          end;
          while ArcBinary('>',v105,Num(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v44,v39).V.Truth then begin
              v40.V.Item(v39.V.N).V.Put(Character(0));
              p23([v40,Num(0),v39]);
              v44.V.Put(Num(0));
            end;
            v40.V.Item(v44.V.N).V.Put(TextValue(#32));
            Builtin('INC',[v44]);
            Builtin('DEC',[v105]);
          end;
        end;
        function p107(const A: array of ICell): ICell; { right_justify }
        begin
          Result:=nil;
          CheckCount(A,0);
          while ArcBinary('>',v105,Num(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v44,v39).V.Truth then begin
              v40.V.Item(v39.V.N).V.Put(Character(0));
              p23([v40,Num(0),v39]);
              v44.V.Put(Num(0));
            end;
            v40.V.Item(v44.V.N).V.Put(TextValue(#32));
            Builtin('INC',[v44]);
            Builtin('DEC',[v105]);
          end;
          while ArcBinary('<',v43,v42).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v44,v39).V.Truth then begin
              v40.V.Item(v39.V.N).V.Put(Character(0));
              p23([v40,Num(0),v39]);
              v44.V.Put(Num(0));
            end;
            v40.V.Item(v44.V.N).V.Put(v41.V.Item(v43.V.N));
            Builtin('INC',[v44]);
            Builtin('INC',[v43]);
          end;
        end;
        function p108(const A: array of ICell): ICell; { center }
        var
          v109: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v109:=Scalar('INTEGER');
          v109.V.Put(ArcBinary('DIV',v105,Num(2)));
          v105.V.Put(ArcBinary('-',v105,v109));
          while ArcBinary('>',v105,Num(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v44,v39).V.Truth then begin
              v40.V.Item(v39.V.N).V.Put(Character(0));
              p23([v40,Num(0),v39]);
              v44.V.Put(Num(0));
            end;
            v40.V.Item(v44.V.N).V.Put(TextValue(#32));
            Builtin('INC',[v44]);
            Builtin('DEC',[v105]);
          end;
          while ArcBinary('<',v43,v42).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v44,v39).V.Truth then begin
              v40.V.Item(v39.V.N).V.Put(Character(0));
              p23([v40,Num(0),v39]);
              v44.V.Put(Num(0));
            end;
            v40.V.Item(v44.V.N).V.Put(v41.V.Item(v43.V.N));
            Builtin('INC',[v44]);
            Builtin('INC',[v43]);
          end;
          while ArcBinary('>',v109,Num(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v44,v39).V.Truth then begin
              v40.V.Item(v39.V.N).V.Put(Character(0));
              p23([v40,Num(0),v39]);
              v44.V.Put(Num(0));
            end;
            v40.V.Item(v44.V.N).V.Put(TextValue(#32));
            Builtin('INC',[v44]);
            Builtin('DEC',[v109]);
          end;
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
        v105:=Scalar('INTEGER');
        p101([]);
        if ArcBinary('<=',v46,Builtin('HIGH',[v32])).V.Truth then begin
          v49.V.Put(v32.V.Item(v46.V.N));
          Builtin('INC',[v46]);
        end
        else begin
          Exit(Bool(True).V.Clone);
        end;
        if Bool(ArcBinary('>=',v48,TextValue(#65)).V.Truth and ArcBinary('<=',v48,TextValue(#90)).V.Truth).V.Truth then begin
          v48.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[v48]),Num(32))));
        end
        else begin
          Builtin('INCL',[v53,Num(5)]);
        end;
        tmp110 := v48.V.Clone;
        if Matches(tmp110,TextValue(#100),nil) then begin
          p55([]);
        end else
        if Matches(tmp110,TextValue(#104),nil) then begin
          p60([Num(4)]);
        end else
        if Matches(tmp110,TextValue(#102),nil) then begin
          p76([]);
        end else
        if Matches(tmp110,TextValue(#120),nil) then begin
          p60([Num(4)]);
        end else
        if Matches(tmp110,TextValue(#101),nil) then begin
          p86([]);
        end else
        if Matches(tmp110,TextValue(#98),nil) then begin
          p60([Num(3)]);
        end else
        if Matches(tmp110,TextValue(#103),nil) then begin
          p94([]);
        end else
        if Matches(tmp110,TextValue(#111),nil) then begin
          p60([Num(3)]);
        end else
        if Matches(tmp110,TextValue(#105),nil) then begin
          p60([Num(1)]);
        end else
        if Matches(tmp110,TextValue(#115),nil) then begin
          p65([]);
        end else
        if Matches(tmp110,TextValue(#99),nil) then begin
          p68([CastTo(Scalar('CHAR'),v49)]);
        end else
        if Matches(tmp110,TextValue(#123),nil) then begin
          if ArcBinary('=',v47,TextValue(#125)).V.Truth then begin
            p97([]);
            p70([]);
          end
          else begin
            Builtin('DEC',[v46]);
            Exit(Bool(True).V.Clone);
          end;
        end else
        begin
          Builtin('DEC',[v46]);
          Exit(Bool(True).V.Clone);
        end;
        Builtin('ASSERT',[ArcBinary('<=',v42,ArcBinary('+',Builtin('HIGH',[v41]),Num(1)))]);
        Builtin('ASSERT',[ArcBinary('>=',v43,Num(0))]);
        if ArcBinary('IN',Num(6),v53).V.Truth then begin
          v105.V.Put(ArcBinary('+',ArcBinary('-',v50,v42),v43));
        end
        else begin
          v105.V.Put(Num(0));
        end;
        if ArcBinary('IN',Num(0),v53).V.Truth then begin
          p106([]);
        end
        else
        if ArcBinary('IN',Num(9),v53).V.Truth then begin
          p108([]);
        end
        else begin
          p107([]);
        end;
        Exit(Bool(False).V.Clone);
      end;
      function p111(const A: array of ICell): ICell; { Format }
      var
        v112: ICell;
        v113: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v112:=Scalar('INTEGER');
        v113:=Scalar('INTEGER');
        v112.V.Put(v45);
        v113.V.Put(v46);
        if p98([]).V.Truth then begin
          v45.V.Put(v112);
          v46.V.Put(v113);
          v47.V.Put(v31.V.Item(ArcBinary('-',v45,Num(1)).V.N));
          Exit(Bool(True).V.Clone);
        end;
        Exit(Bool(False).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v31:=A[0].V.Clone;
      v32:=A[1];
      v33:=Character(13);
      v34:=Character(10);
      v35:=Character(30);
      v36:=Character(9);
      v37:=TextValue(#48#49#50#51#52#53#54#55#56#57#65#66#67#68#69#70);
      v38:=TextValue(#48#49#50#51#52#53#54#55#56#57#97#98#99#100#101#102);
      v39:=Num(127);
      v40:=ArcVector(Num(0),v39,Scalar('CHAR'));
      v41:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v42:=Scalar('INTEGER');
      v43:=Scalar('INTEGER');
      v44:=Scalar('INTEGER');
      v45:=Scalar('INTEGER');
      v46:=Scalar('INTEGER');
      v47:=Scalar('CHAR');
      v48:=Scalar('CHAR');
      v49:=Scalar('WORD');
      v50:=Scalar('INTEGER');
      v51:=Scalar('INTEGER');
      v52:=Scalar('INTEGER');
      v53:=Scalar('BITSET');
      if ArcBinary('<=',Builtin('HIGH',[v31]),Num(0)).V.Truth then begin
        Exit;
      end;
      v47.V.Put(v31.V.Item(Num(0).V.N));
      v45.V.Put(Num(1));
      v44.V.Put(Num(0));
      v46.V.Put(Num(0));
      repeat
        ExCheckpoint;
        if ArcBinary('=',v47,TextValue(#92)).V.Truth then begin
          if ArcBinary('<=',v45,Builtin('HIGH',[v31])).V.Truth then begin
            v47.V.Put(v31.V.Item(v45.V.N));
            Builtin('INC',[v45]);
          end
          else begin
            v47.V.Put(Character(0));
          end;
          if ArcBinary('>=',v44,ArcBinary('-',v39,Num(1))).V.Truth then begin
            v40.V.Item(v44.V.N).V.Put(Character(0));
            p23([v40,Num(0),v44]);
            v44.V.Put(Num(0));
          end;
          tmp114 := v47.V.Clone;
          if Matches(tmp114,TextValue(#110),nil) then begin
            v47.V.Put(v35);
          end else
          if Matches(tmp114,TextValue(#114),nil) then begin
            v47.V.Put(v33);
          end else
          if Matches(tmp114,TextValue(#108),nil) then begin
            v47.V.Put(v34);
          end else
          if Matches(tmp114,TextValue(#116),nil) then begin
            v47.V.Put(v36);
          end else
          begin
            if Bool(ArcBinary('=',v47,Character(0)).V.Truth or ArcBinary('=',v47,TextValue(#92)).V.Truth).V.Truth then begin
              v47.V.Put(TextValue(#92));
            end
            else begin
              v40.V.Item(v44.V.N).V.Put(TextValue(#92));
              Builtin('INC',[v44]);
            end;
          end;
          v40.V.Item(v44.V.N).V.Put(v47);
          Builtin('INC',[v44]);
          if ArcBinary('<=',v45,Builtin('HIGH',[v31])).V.Truth then begin
            v47.V.Put(v31.V.Item(v45.V.N));
            Builtin('INC',[v45]);
          end
          else begin
            v47.V.Put(Character(0));
          end;
        end
        else
        if ArcBinary('=',v47,TextValue(#37)).V.Truth then begin
          if ArcBinary('<=',v45,Builtin('HIGH',[v31])).V.Truth then begin
            v47.V.Put(v31.V.Item(v45.V.N));
            Builtin('INC',[v45]);
          end
          else begin
            v47.V.Put(Character(0));
          end;
          if ArcBinary('>=',v44,v39).V.Truth then begin
            v40.V.Item(v39.V.N).V.Put(Character(0));
            p23([v40,Num(0),v39]);
            v44.V.Put(Num(0));
          end;
          if Bool(ArcBinary('=',v47,Character(0)).V.Truth or ArcBinary('=',v47,TextValue(#37)).V.Truth).V.Truth then begin
            v40.V.Item(v44.V.N).V.Put(TextValue(#37));
            Builtin('INC',[v44]);
            p97([]);
          end
          else
          if p111([]).V.Truth then begin
            v40.V.Item(v44.V.N).V.Put(TextValue(#37));
            Builtin('INC',[v44]);
          end;
        end
        else begin
          if ArcBinary('>=',v44,v39).V.Truth then begin
            v40.V.Item(v39.V.N).V.Put(Character(0));
            p23([v40,Num(0),v39]);
            v44.V.Put(Num(0));
          end;
          v40.V.Item(v44.V.N).V.Put(v47);
          Builtin('INC',[v44]);
          if ArcBinary('<=',v45,Builtin('HIGH',[v31])).V.Truth then begin
            v47.V.Put(v31.V.Item(v45.V.N));
            Builtin('INC',[v45]);
          end
          else begin
            v47.V.Put(Character(0));
          end;
        end;
      until ArcBinary('=',v47,Character(0)).V.Truth;
      v40.V.Item(v44.V.N).V.Put(Character(0));
      p23([v40,Num(0),v44]);
    end;
  begin
    Result:=nil;
    v1:=Num(12582912);
    v2:=Scalar('ADDRESS');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('ADDRESS');
    v8:=Scalar('ADDRESS');
    v9:=Scalar('ADDRESS');
    v10:=Scalar('ADDRESS');
    v115:=Scalar('BITSET');
    v2.V.Put(Num(13107202));
    p11([Num(9)]);
    v115.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(6),nil),Num(15),nil));
    p30([TextValue(#124#37#124#51#51#123#125#124#32#37#115#92#110),SequenceOf([v115,TextValue(#113#119#101#114#116#121)])]);
    if Entry='init_bcb' then Exit(p11(Args));
    if Entry='write' then Exit(p14(Args));
    if Entry='write_str' then Exit(p23(Args));
    if Entry='print' then Exit(p30(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['t.FLOAT']);
  H.Require(['t.TRUNC']);
  Result:=Main([]);
end;
end.
