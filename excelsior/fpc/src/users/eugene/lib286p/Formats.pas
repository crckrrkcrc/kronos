unit Formats;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { Formats }
    function p1(const A: array of ICell): ICell; { write_ch }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      Result:=H.Call('Formats.CODE.write_ch.e42152a737',A);
    end;
    function p3(const A: array of ICell): ICell; { format }
    var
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
      function p25(const A: array of ICell): ICell; { Ovr }
      begin
        Result:=nil;
        CheckCount(A,0);
        v12.V.Put(TextValue(#42#42#42#32#112#114#105#110#116#95#101#114#114#111#114#58#32#109#111#114#101#32#116#104#101#110#32#50#53#54#32#98#121#116#101#115#32#102#111#114#32#97#114#103#117#109#101#110#116#32#42#42#42));
        v14.V.Put(Num(0));
        v13.V.Put(Num(53));
      end;
      function p26(const A: array of ICell): ICell; { appInt }
      var
        v27: ICell;
        v28: ICell;
        v29: ICell;
        v30: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v27:=TextValue(#50#49#52#55#52#56#51#54#52#56);
        v28:=Scalar('INTEGER');
        v29:=Scalar('INTEGER');
        v30:=Scalar('BOOLEAN');
        v30.V.Put(ArcBinary('<',CastTo(Scalar('INTEGER'),v20),Num(0)));
        v13.V.Put(ArcBinary('+',Builtin('HIGH',[v12]),Num(1)));
        v14.V.Put(v13);
        if ArcUnary('NOT',ArcBinary('IN',Num(7),v24)).V.Truth then begin
          v22.V.Put(Num(1));
        end;
        if ArcBinary('<',ArcBinary('-',v14,v22),Num(1)).V.Truth then begin
          v22.V.Put(ArcBinary('-',v14,Num(1)));
        end;
        if ArcBinary('=',CastTo(Scalar('INTEGER'),v20),Builtin('MIN',[Scalar('INTEGER')])).V.Truth then begin
          v28.V.Put(Num(9));
          while Bool(ArcBinary('>',v22,Num(0)).V.Truth or ArcBinary('>=',v28,Num(0)).V.Truth).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v14]);
            v12.V.Item(v14.V.N).V.Put(v27.V.Item(v28.V.N));
            Builtin('DEC',[v22]);
            Builtin('DEC',[v28]);
          end;
        end
        else begin
          if v30.V.Truth then begin
            v20.V.Put(Builtin('ABS',[CastTo(Scalar('INTEGER'),v20)]));
          end;
          while Bool(ArcBinary('>',v22,Num(0)).V.Truth or ArcBinary('#',CastTo(Scalar('INTEGER'),v20),Num(0)).V.Truth).V.Truth do begin
            ExCheckpoint;
            v29.V.Put(Builtin('ABS',[ArcBinary('MOD',CastTo(Scalar('INTEGER'),v20),Num(10))]));
            Builtin('DEC',[v14]);
            v12.V.Item(v14.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v29,Builtin('ORD',[TextValue(#48)]))));
            v20.V.Put(ArcBinary('DIV',CastTo(Scalar('INTEGER'),v20),Num(10)));
            Builtin('DEC',[v22]);
          end;
        end;
        if Bool(ArcBinary('IN',Num(2),v24).V.Truth and ArcBinary('IN',Num(6),v24).V.Truth).V.Truth then begin
          v29.V.Put(ArcBinary('-',v13,v21));
          if ArcBinary('<',v29,Num(0)).V.Truth then begin
            v29.V.Put(Num(0));
          end;
          if Bool(ArcBinary('#',ArcBinary('*',AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(1),nil),v24),Scalar('BITSET')).V.Truth or v30.V.Truth).V.Truth then begin
            Builtin('INC',[v29]);
          end;
          while ArcBinary('<',v29,v14).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v14]);
            v12.V.Item(v14.V.N).V.Put(TextValue(#48));
          end;
        end;
        if ArcBinary('IN',Num(4),v24).V.Truth then begin
          Builtin('DEC',[v14]);
          if v30.V.Truth then begin
            v12.V.Item(v14.V.N).V.Put(TextValue(#45));
          end
          else begin
            v12.V.Item(v14.V.N).V.Put(TextValue(#32));
          end;
        end
        else
        if ArcBinary('IN',Num(1),v24).V.Truth then begin
          Builtin('DEC',[v14]);
          if v30.V.Truth then begin
            v12.V.Item(v14.V.N).V.Put(TextValue(#45));
          end
          else begin
            v12.V.Item(v14.V.N).V.Put(TextValue(#43));
          end;
        end
        else
        if v30.V.Truth then begin
          Builtin('DEC',[v14]);
          v12.V.Item(v14.V.N).V.Put(TextValue(#45));
        end;
      end;
      function p31(const A: array of ICell): ICell; { appCar }
      var
        v32: ICell;
        v33: ICell;
        v34: ICell;
        v35: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v32:=A[0].V.Clone;
        v33:=Scalar('INTEGER');
        v34:=Scalar('BITSET');
        v35:=ArcVector(Num(0),Num(16),Scalar('CHAR'));
        if ArcBinary('IN',Num(5),v24).V.Truth then begin
          v35.V.Put(v8);
        end
        else begin
          v35.V.Put(v9);
        end;
        v34.V.Put(CastTo(Scalar('BITSET'),ArcBinary('-',CastTo(Scalar('INTEGER'),ArcBinary('<<',Num(1),v32)),Num(1))));
        v13.V.Put(ArcBinary('+',Builtin('HIGH',[v12]),Num(1)));
        v14.V.Put(v13);
        if ArcBinary('IN',Num(3),v24).V.Truth then begin
          Builtin('DEC',[v14]);
          v12.V.Item(v14.V.N).V.Put(v19);
        end;
        if ArcUnary('NOT',ArcBinary('IN',Num(7),v24)).V.Truth then begin
          v22.V.Put(Num(1));
        end;
        if ArcBinary('<',ArcBinary('-',v14,v22),Num(1)).V.Truth then begin
          v22.V.Put(ArcBinary('-',v14,Num(1)));
        end;
        while Bool(ArcBinary('>',v22,Num(0)).V.Truth or ArcBinary('#',CastTo(Scalar('INTEGER'),v20),Num(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v33.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v20),v34)));
          Builtin('DEC',[v14]);
          v12.V.Item(v14.V.N).V.Put(v35.V.Item(v33.V.N));
          v20.V.Put(ArcBinary('>>',ArcBinary('-',CastTo(Scalar('BITSET'),v20),v34),v32));
          Builtin('DEC',[v22]);
        end;
        if Bool(ArcBinary('IN',Num(2),v24).V.Truth and ArcBinary('IN',Num(6),v24).V.Truth).V.Truth then begin
          v33.V.Put(ArcBinary('-',v13,v21));
          if ArcBinary('<',v33,Num(0)).V.Truth then begin
            v33.V.Put(Num(0));
          end;
          while ArcBinary('<',v33,v14).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v14]);
            v12.V.Item(v14.V.N).V.Put(TextValue(#48));
          end;
        end;
      end;
      function p36(const A: array of ICell): ICell; { appStr }
      var
        v37: ICell;
        v38: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v37:=Scalar('ADDRESS');
        v38:=Scalar('INTEGER');
        v37.V.Put(v20);
        v14.V.Put(Num(0));
        v13.V.Put(Num(0));
        v38.V.Put(Num(0));
        if ArcBinary('=',v37,Scalar('ADDRESS')).V.Truth then begin
          Exit;
        end;
        if ArcBinary('=',ArcBinary('*',AddRange(AddRange(AddRange(Scalar('BITSET'),Num(6),nil),Num(7),nil),Num(8),nil),v24),Scalar('BITSET')).V.Truth then begin
          while ArcBinary('#',v37.V.Deref.V.Item(v38.V.N),Character(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v15,v10).V.Truth then begin
              v11.V.Item(v10.V.N).V.Put(Character(0));
              v5.V.Invoke([v4,v11,Num(0),v10]);
              v15.V.Put(Num(0));
            end;
            v11.V.Item(v15.V.N).V.Put(v37.V.Deref.V.Item(v38.V.N));
            Builtin('INC',[v15]);
            Builtin('INC',[v38]);
          end;
          Exit;
        end;
        if ArcBinary('IN',Num(8),v24).V.Truth then begin
          while Bool(ArcBinary('#',v37.V.Deref.V.Item(v38.V.N),Character(0)).V.Truth and ArcBinary('>',v23,Num(0)).V.Truth).V.Truth do begin
            ExCheckpoint;
            Builtin('INC',[v38]);
            Builtin('DEC',[v23]);
          end;
          if ArcBinary('=',v37.V.Deref.V.Item(v38.V.N),Character(0)).V.Truth then begin
            Exit;
          end;
        end;
        if ArcBinary('IN',Num(7),v24).V.Truth then begin
          while Bool(Bool(ArcBinary('<=',v13,Builtin('HIGH',[v12])).V.Truth and ArcBinary('#',v37.V.Deref.V.Item(v38.V.N),Character(0)).V.Truth).V.Truth and ArcBinary('>',v22,Num(0)).V.Truth).V.Truth do begin
            ExCheckpoint;
            v12.V.Item(v13.V.N).V.Put(v37.V.Deref.V.Item(v38.V.N));
            Builtin('INC',[v13]);
            Builtin('INC',[v38]);
            Builtin('DEC',[v22]);
          end;
        end
        else begin
          while Bool(ArcBinary('<=',v13,Builtin('HIGH',[v12])).V.Truth and ArcBinary('#',v37.V.Deref.V.Item(v38.V.N),Character(0)).V.Truth).V.Truth do begin
            ExCheckpoint;
            v12.V.Item(v13.V.N).V.Put(v37.V.Deref.V.Item(v38.V.N));
            Builtin('INC',[v13]);
            Builtin('INC',[v38]);
          end;
        end;
      end;
      function p39(const A: array of ICell): ICell; { appChar }
      var
        v40: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v40:=A[0].V.Clone;
        v14.V.Put(Num(0));
        v13.V.Put(Num(0));
        if ArcBinary('IN',Num(7),v24).V.Truth then begin
        end
        else begin
          v22.V.Put(Num(1));
        end;
        while Bool(ArcBinary('>',v22,Num(0)).V.Truth and ArcBinary('<',v13,Builtin('HIGH',[v12])).V.Truth).V.Truth do begin
          ExCheckpoint;
          v12.V.Item(v13.V.N).V.Put(v40);
          Builtin('INC',[v13]);
          Builtin('DEC',[v22]);
        end;
      end;
      function p41(const A: array of ICell): ICell; { appSet }
      var
        v42: ICell;
        v43: ICell;
        v44: ICell;
        function p45(const A: array of ICell): ICell; { appNum }
        var
          v46: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v46:=A[0].V.Clone;
          if ArcBinary('>',ArcBinary('DIV',v46,Num(10)),Num(0)).V.Truth then begin
            p45([ArcBinary('DIV',v46,Num(10))]);
          end;
          v12.V.Item(v13.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',ArcBinary('MOD',v46,Num(10)),Builtin('ORD',[TextValue(#48)]))));
          Builtin('INC',[v13]);
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
        v42:=Scalar('INTEGER');
        v43:=Scalar('INTEGER');
        v44:=Scalar('BOOLEAN');
        v43.V.Put(Num(0));
        v44.V.Put(Bool(True));
        v13.V.Put(Num(1));
        v14.V.Put(Num(0));
        v12.V.Item(Num(0).V.N).V.Put(TextValue(#123));
        v42.V.Put(Num(0));
        repeat
          ExCheckpoint;
          if ArcBinary('IN',v42,CastTo(Scalar('BITSET'),v20)).V.Truth then begin
            Builtin('INC',[v43]);
          end
          else
          if ArcBinary('>',v43,Num(0)).V.Truth then begin
            if ArcUnary('NOT',v44).V.Truth then begin
              v12.V.Item(v13.V.N).V.Put(TextValue(#44));
              Builtin('INC',[v13]);
            end;
            if ArcBinary('=',v43,Num(1)).V.Truth then begin
              p45([ArcBinary('-',v42,Num(1))]);
            end
            else begin
              p45([ArcBinary('-',v42,v43)]);
              v12.V.Item(v13.V.N).V.Put(TextValue(#46));
              Builtin('INC',[v13]);
              v12.V.Item(v13.V.N).V.Put(TextValue(#46));
              Builtin('INC',[v13]);
              p45([ArcBinary('-',v42,Num(1))]);
            end;
            v43.V.Put(Num(0));
            v44.V.Put(Bool(False));
          end;
          v42.V.Put(ArcBinary('+',v42,Num(1)));
        until ArcBinary('>',v42,Num(32)).V.Truth;
        v12.V.Item(v13.V.N).V.Put(TextValue(#125));
        Builtin('INC',[v13]);
      end;
      function p47(const A: array of ICell): ICell; { appFloatF }
      var
        v48: ICell;
        v49: ICell;
        v50: ICell;
        v51: ICell;
        v52: ICell;
        tmp53: Integer;
        tmp54: Integer;
        tmp55: Integer;
        tmp56: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v48:=Scalar('INTEGER');
        v49:=Scalar('INTEGER');
        v50:=Scalar('INTEGER');
        v51:=Scalar('BOOLEAN');
        v52:=Scalar('REAL');
        v51.V.Put(ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),v20)));
        v20.V.Put(ArcBinary('-',CastTo(Scalar('BITSET'),v20),AddRange(Scalar('BITSET'),Num(31),nil)));
        if ArcUnary('NOT',ArcBinary('IN',Num(6),v24)).V.Truth then begin
          Builtin('INCL',[v24,Num(6)]);
          v21.V.Put(Num(6));
        end;
        if Bool(ArcBinary('IN',Num(7),v24).V.Truth and ArcBinary('=',v22,Num(0)).V.Truth).V.Truth then begin
          if ArcBinary('IN',Num(3),v24).V.Truth then begin
            v14.V.Put(Builtin('HIGH',[v12]));
            v13.V.Put(ArcBinary('+',v14,Num(1)));
            v12.V.Item(v14.V.N).V.Put(TextValue(#46));
          end
          else begin
            v14.V.Put(ArcBinary('+',Builtin('HIGH',[v12]),Num(1)));
            v13.V.Put(v14);
          end;
        end
        else begin
          if ArcUnary('NOT',ArcBinary('IN',Num(7),v24)).V.Truth then begin
            v22.V.Put(Num(3));
            Builtin('INCL',[v24,Num(7)]);
          end;
          v14.V.Put(ArcBinary('-',Builtin('HIGH',[v12]),v22));
          v13.V.Put(ArcBinary('+',Builtin('HIGH',[v12]),Num(1)));
          if ArcBinary('<',v14,Num(1)).V.Truth then begin
            p25([]);
            Exit;
          end;
          v12.V.Item(v14.V.N).V.Put(TextValue(#46));
          v52.V.Put(CastTo(Scalar('REAL'),v20));
          if ArcBinary('>',v52,ArcReal(1000000000.0)).V.Truth then begin
            v52.V.Put(ArcReal(0.0));
          end
          else begin
            v52.V.Put(ArcBinary('-',v52,H.Call('Formats.FLOAT',[H.Call('Formats.TRUNC',[v52])])));
          end;
          v48.V.Put(Num(1));
          tmp53 := v22.V.N;
          tmp54 := Num(1).V.N;
          while InLoop(v48,tmp53,tmp54) do begin
            ExCheckpoint;
            v52.V.Put(ArcBinary('*',v52,ArcReal(10.0)));
            v49.V.Put(H.Call('Formats.TRUNC',[v52]));
            Builtin('ASSERT',[Bool(ArcBinary('>=',v49,Num(0)).V.Truth and ArcBinary('<=',v49,Num(9)).V.Truth)]);
            v12.V.Item(ArcBinary('+',v14,v48).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v49)));
            v52.V.Put(ArcBinary('-',v52,H.Call('Formats.FLOAT',[v49])));
            Advance(v48,tmp54);
          end;
        end;
        v52.V.Put(CastTo(Scalar('REAL'),v20));
        if ArcBinary('<',v52,ArcReal(1.0)).V.Truth then begin
          Builtin('DEC',[v14]);
          if ArcBinary('<',v14,Num(1)).V.Truth then begin
            p25([]);
            Exit;
          end;
          v12.V.Item(v14.V.N).V.Put(TextValue(#48));
        end
        else
        if ArcBinary('>',v52,H.Call('Formats.FLOAT',[Builtin('MAX',[Scalar('INTEGER')])])).V.Truth then begin
          v50.V.Put(Num(0));
          repeat
            ExCheckpoint;
            v52.V.Put(ArcBinary('/',v52,ArcReal(10.0)));
            Builtin('DEC',[v14]);
            Builtin('INC',[v50]);
          until ArcBinary('<',v52,ArcReal(1.0)).V.Truth;
          if ArcBinary('<',v14,Num(1)).V.Truth then begin
            p25([]);
            Exit;
          end;
          v48.V.Put(Num(0));
          tmp55 := ArcBinary('-',v50,Num(1)).V.N;
          tmp56 := Num(1).V.N;
          while InLoop(v48,tmp55,tmp56) do begin
            ExCheckpoint;
            v52.V.Put(ArcBinary('*',v52,ArcReal(10.0)));
            v49.V.Put(H.Call('Formats.TRUNC',[v52]));
            v52.V.Put(ArcBinary('-',v52,H.Call('Formats.FLOAT',[v49])));
            v12.V.Item(ArcBinary('+',v14,v48).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v49)));
            Advance(v48,tmp56);
          end;
        end
        else begin
          v48.V.Put(H.Call('Formats.TRUNC',[v52]));
          Builtin('ASSERT',[ArcBinary('>=',v48,Num(0))]);
          while ArcBinary('#',v48,Num(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('<',v14,Num(1)).V.Truth then begin
              p25([]);
              Exit;
            end;
            Builtin('DEC',[v14]);
            v12.V.Item(v14.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),ArcBinary('MOD',v48,Num(10)))));
            v48.V.Put(ArcBinary('DIV',v48,Num(10)));
          end;
        end;
        if Bool(ArcBinary('IN',Num(2),v24).V.Truth and ArcBinary('IN',Num(6),v24).V.Truth).V.Truth then begin
          v49.V.Put(ArcBinary('-',v13,v21));
          if ArcBinary('<',v49,Num(1)).V.Truth then begin
            v49.V.Put(Num(1));
          end;
          while ArcBinary('<',v49,v14).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v14]);
            v12.V.Item(v14.V.N).V.Put(TextValue(#48));
          end;
        end;
        Builtin('ASSERT',[ArcBinary('>=',v14,Num(1))]);
        if ArcBinary('IN',Num(1),v24).V.Truth then begin
          Builtin('DEC',[v14]);
          if v51.V.Truth then begin
            v12.V.Item(v14.V.N).V.Put(TextValue(#45));
          end
          else begin
            v12.V.Item(v14.V.N).V.Put(TextValue(#43));
          end;
        end
        else
        if ArcBinary('IN',Num(4),v24).V.Truth then begin
          Builtin('DEC',[v14]);
          if v51.V.Truth then begin
            v12.V.Item(v14.V.N).V.Put(TextValue(#45));
          end
          else begin
            v12.V.Item(v14.V.N).V.Put(TextValue(#32));
          end;
        end
        else
        if v51.V.Truth then begin
          Builtin('DEC',[v14]);
          v12.V.Item(v14.V.N).V.Put(TextValue(#45));
        end;
      end;
      function p57(const A: array of ICell): ICell; { appFloatE }
      var
        v58: ICell;
        v59: ICell;
        v60: ICell;
        v61: ICell;
        v62: ICell;
        tmp63: Integer;
        tmp64: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v58:=Scalar('BOOLEAN');
        v59:=Scalar('REAL');
        v60:=Scalar('INTEGER');
        v61:=Scalar('INTEGER');
        v62:=Scalar('INTEGER');
        v58.V.Put(ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),v20)));
        v20.V.Put(ArcBinary('-',CastTo(Scalar('BITSET'),v20),AddRange(Scalar('BITSET'),Num(31),nil)));
        v14.V.Put(Num(0));
        v13.V.Put(Num(0));
        if ArcUnary('NOT',ArcBinary('IN',Num(6),v24)).V.Truth then begin
          Builtin('INCL',[v24,Num(6)]);
          v21.V.Put(Num(10));
        end;
        if ArcBinary('IN',Num(1),v24).V.Truth then begin
          if v58.V.Truth then begin
            v12.V.Item(v13.V.N).V.Put(TextValue(#45));
          end
          else begin
            v12.V.Item(v13.V.N).V.Put(TextValue(#43));
          end;
          Builtin('INC',[v13]);
        end
        else
        if ArcBinary('IN',Num(4),v24).V.Truth then begin
          if v58.V.Truth then begin
            v12.V.Item(v13.V.N).V.Put(TextValue(#45));
          end
          else begin
            v12.V.Item(v13.V.N).V.Put(TextValue(#32));
          end;
          Builtin('INC',[v13]);
        end
        else
        if v58.V.Truth then begin
          v12.V.Item(v13.V.N).V.Put(TextValue(#45));
          Builtin('INC',[v13]);
        end;
        v59.V.Put(CastTo(Scalar('REAL'),v20));
        v62.V.Put(Num(0));
        while ArcBinary('>=',v59,ArcReal(10.0)).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v62]);
          v59.V.Put(ArcBinary('/',v59,ArcReal(10.0)));
        end;
        while Bool(ArcBinary('<',v59,ArcReal(1.0)).V.Truth and ArcBinary('>',v62,ArcUnary('-',Num(50))).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('DEC',[v62]);
          v59.V.Put(ArcBinary('*',v59,ArcReal(10.0)));
        end;
        if ArcBinary('<=',v62,ArcUnary('-',Num(50))).V.Truth then begin
          v62.V.Put(Num(0));
          v59.V.Put(ArcReal(0.0));
        end;
        v60.V.Put(H.Call('Formats.TRUNC',[v59]));
        v59.V.Put(ArcBinary('-',v59,H.Call('Formats.FLOAT',[v60])));
        v12.V.Item(v13.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v60)));
        Builtin('INC',[v13]);
        if Bool(ArcBinary('IN',Num(7),v24).V.Truth and ArcBinary('=',v22,Num(0)).V.Truth).V.Truth then begin
          if ArcBinary('IN',Num(3),v24).V.Truth then begin
            v12.V.Item(v13.V.N).V.Put(TextValue(#46));
            Builtin('INC',[v13]);
          end;
        end
        else begin
          if ArcUnary('NOT',ArcBinary('IN',Num(7),v24)).V.Truth then begin
            v22.V.Put(Num(3));
            Builtin('INCL',[v24,Num(7)]);
          end;
          if ArcBinary('>',v22,ArcBinary('-',ArcBinary('-',Builtin('HIGH',[v12]),v13),Num(8))).V.Truth then begin
            v22.V.Put(ArcBinary('-',ArcBinary('-',Builtin('HIGH',[v12]),v13),Num(8)));
          end;
          v12.V.Item(v13.V.N).V.Put(TextValue(#46));
          Builtin('INC',[v13]);
          v60.V.Put(Num(1));
          tmp63 := v22.V.N;
          tmp64 := Num(1).V.N;
          while InLoop(v60,tmp63,tmp64) do begin
            ExCheckpoint;
            v59.V.Put(ArcBinary('*',v59,ArcReal(10.0)));
            v61.V.Put(H.Call('Formats.TRUNC',[v59]));
            v59.V.Put(ArcBinary('-',v59,H.Call('Formats.FLOAT',[v61])));
            Builtin('ASSERT',[Bool(ArcBinary('>=',v61,Num(0)).V.Truth and ArcBinary('<=',v61,Num(9)).V.Truth)]);
            v12.V.Item(v13.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v61)));
            Builtin('INC',[v13]);
            Advance(v60,tmp64);
          end;
        end;
        if ArcBinary('IN',Num(5),v24).V.Truth then begin
          v12.V.Item(v13.V.N).V.Put(TextValue(#69));
        end
        else begin
          v12.V.Item(v13.V.N).V.Put(TextValue(#101));
        end;
        Builtin('INC',[v13]);
        if ArcBinary('<',v62,Num(0)).V.Truth then begin
          v12.V.Item(v13.V.N).V.Put(TextValue(#45));
          v62.V.Put(Builtin('ABS',[v62]));
        end
        else begin
          v12.V.Item(v13.V.N).V.Put(TextValue(#43));
        end;
        Builtin('INC',[v13]);
        v12.V.Item(v13.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),ArcBinary('DIV',v62,Num(10)))));
        Builtin('INC',[v13]);
        v12.V.Item(v13.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),ArcBinary('MOD',v62,Num(10)))));
        Builtin('INC',[v13]);
        Builtin('ASSERT',[ArcBinary('<=',v13,ArcBinary('+',Builtin('HIGH',[v12]),Num(1)))]);
      end;
      function p65(const A: array of ICell): ICell; { appFloatG }
      var
        v66: ICell;
        v67: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v66:=Scalar('REAL');
        v67:=Scalar('INTEGER');
        v66.V.Put(Builtin('ABS',[CastTo(Scalar('REAL'),v20)]));
        v67.V.Put(Num(0));
        if ArcBinary('#',v66,ArcReal(0.0)).V.Truth then begin
          while ArcBinary('>=',v66,ArcReal(10.0)).V.Truth do begin
            ExCheckpoint;
            Builtin('INC',[v67]);
            v66.V.Put(ArcBinary('/',v66,ArcReal(10.0)));
          end;
          while Bool(ArcBinary('<',v66,ArcReal(1.0)).V.Truth and ArcBinary('>',v67,ArcUnary('-',Num(40))).V.Truth).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v67]);
            v66.V.Put(ArcBinary('*',v66,ArcReal(10.0)));
          end;
        end;
        if ArcUnary('NOT',ArcBinary('IN',Num(7),v24)).V.Truth then begin
          v22.V.Put(Num(3));
          Builtin('INCL',[v24,Num(7)]);
        end;
        if Bool(ArcBinary('<',v67,ArcUnary('-',Num(4))).V.Truth or ArcBinary('>=',v67,v22).V.Truth).V.Truth then begin
          Builtin('DEC',[v22]);
          p57([]);
        end
        else begin
          v22.V.Put(ArcBinary('-',ArcBinary('-',v22,v67),Num(1)));
          p47([]);
          if Bool(ArcUnary('NOT',ArcBinary('IN',Num(3),v24)).V.Truth and ArcBinary('#',v22,Num(0)).V.Truth).V.Truth then begin
            while ArcBinary('=',v12.V.Item(ArcBinary('-',v13,Num(1)).V.N),TextValue(#48)).V.Truth do begin
              ExCheckpoint;
              Builtin('DEC',[v13]);
            end;
            if ArcBinary('=',v12.V.Item(ArcBinary('-',v13,Num(1)).V.N),TextValue(#46)).V.Truth then begin
              Builtin('DEC',[v13]);
            end;
          end;
        end;
      end;
      function p68(const A: array of ICell): ICell; { Next }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('<=',v16,Builtin('HIGH',[v6])).V.Truth then begin
          v18.V.Put(v6.V.Item(v16.V.N));
          Builtin('INC',[v16]);
        end
        else begin
          v18.V.Put(Character(0));
        end;
      end;
      function p69(const A: array of ICell): ICell; { SubFormat }
      var
        v76: ICell;
        tmp81: ICell;
        function p70(const A: array of ICell): ICell; { width }
        var
          v71: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v71:=A[0].V.Clone;
          if ArcBinary('IN',Num(8),v24).V.Truth then begin
            v23.V.Put(v71);
          end
          else
          if ArcBinary('IN',Num(7),v24).V.Truth then begin
            v22.V.Put(v71);
          end
          else begin
            Builtin('INCL',[v24,Num(6)]);
            v21.V.Put(v71);
          end;
        end;
        function p72(const A: array of ICell): ICell; { scan_format }
        var
          v73: ICell;
          v74: ICell;
          tmp75: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v73:=Scalar('INTEGER');
          v74:=Scalar('BOOLEAN');
          v24.V.Put(Scalar('BITSET'));
          v74.V.Put(Bool(False));
          v21.V.Put(ArcUnary('-',Num(1)));
          v22.V.Put(ArcUnary('-',Num(1)));
          v23.V.Put(ArcUnary('-',Num(1)));
          repeat
            ExCheckpoint;
            v73.V.Put(ArcUnary('-',Num(1)));
            tmp75 := v18.V.Clone;
            if Matches(tmp75,TextValue(#35),nil) then begin
              Builtin('INCL',[v24,Num(3)]);
            end else
            if Matches(tmp75,TextValue(#43),nil) then begin
              Builtin('INCL',[v24,Num(1)]);
            end else
            if Matches(tmp75,TextValue(#36),nil) then begin
              Builtin('INCL',[v24,Num(2)]);
            end else
            if Matches(tmp75,TextValue(#32),nil) then begin
              Builtin('INCL',[v24,Num(4)]);
            end else
            if Matches(tmp75,TextValue(#45),nil) then begin
              Builtin('INCL',[v24,Num(0)]);
            end else
            if Matches(tmp75,TextValue(#46),nil) then begin
              if ArcBinary('IN',Num(7),v24).V.Truth then begin
                Builtin('INCL',[v24,Num(8)]);
              end
              else begin
                Builtin('INCL',[v24,Num(7)]);
              end;
            end else
            if Matches(tmp75,TextValue(#124),nil) then begin
              Builtin('INCL',[v24,Num(9)]);
            end else
            if Matches(tmp75,TextValue(#42),nil) then begin
              if ArcBinary('<=',v17,Builtin('HIGH',[v7])).V.Truth then begin
                p70([v7.V.Item(v17.V.N)]);
                Builtin('INC',[v17]);
              end;
            end else
            if Matches(tmp75,TextValue(#48),TextValue(#57)) then begin
              v73.V.Put(ArcBinary('-',Builtin('ORD',[v18]),Builtin('ORD',[TextValue(#48)])));
              p68([]);
              if Bool(Bool(Bool(ArcBinary('=',v73,Num(0)).V.Truth and ArcBinary('<=',TextValue(#48),v18).V.Truth).V.Truth and ArcBinary('<=',v18,TextValue(#57)).V.Truth).V.Truth and ArcUnary('NOT',ArcBinary('IN',Num(7),v24)).V.Truth).V.Truth then begin
                Builtin('INCL',[v24,Num(2)]);
              end;
              while Bool(ArcBinary('<=',TextValue(#48),v18).V.Truth and ArcBinary('<=',v18,TextValue(#57)).V.Truth).V.Truth do begin
                ExCheckpoint;
                v73.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v73,Num(10)),Builtin('ORD',[v18])),Builtin('ORD',[TextValue(#48)])));
                p68([]);
              end;
              p70([v73]);
              v16.V.Put(ArcBinary('-',v16,Num(1)));
            end else
            begin
              v19.V.Put(v18);
              v74.V.Put(Bool(True));
            end;
            if ArcBinary('<=',v16,Builtin('HIGH',[v6])).V.Truth then begin
              v18.V.Put(v6.V.Item(v16.V.N));
              Builtin('INC',[v16]);
            end
            else begin
              v18.V.Put(Character(0));
            end;
          until v74.V.Truth;
          if ArcBinary('<',v21,Num(0)).V.Truth then begin
            Builtin('EXCL',[v24,Num(6)]);
            v21.V.Put(Num(0));
          end;
          if ArcBinary('<',v22,Num(0)).V.Truth then begin
            Builtin('EXCL',[v24,Num(7)]);
            v22.V.Put(Num(0));
          end;
          if ArcBinary('<',v23,Num(0)).V.Truth then begin
            Builtin('EXCL',[v24,Num(8)]);
            v23.V.Put(Num(0));
          end;
        end;
        function p77(const A: array of ICell): ICell; { left_justify }
        begin
          Result:=nil;
          CheckCount(A,0);
          while ArcBinary('<',v14,v13).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v15,v10).V.Truth then begin
              v11.V.Item(v10.V.N).V.Put(Character(0));
              v5.V.Invoke([v4,v11,Num(0),v10]);
              v15.V.Put(Num(0));
            end;
            v11.V.Item(v15.V.N).V.Put(v12.V.Item(v14.V.N));
            Builtin('INC',[v15]);
            Builtin('INC',[v14]);
          end;
          while ArcBinary('>',v76,Num(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v15,v10).V.Truth then begin
              v11.V.Item(v10.V.N).V.Put(Character(0));
              v5.V.Invoke([v4,v11,Num(0),v10]);
              v15.V.Put(Num(0));
            end;
            v11.V.Item(v15.V.N).V.Put(TextValue(#32));
            Builtin('INC',[v15]);
            Builtin('DEC',[v76]);
          end;
        end;
        function p78(const A: array of ICell): ICell; { right_justify }
        begin
          Result:=nil;
          CheckCount(A,0);
          while ArcBinary('>',v76,Num(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v15,v10).V.Truth then begin
              v11.V.Item(v10.V.N).V.Put(Character(0));
              v5.V.Invoke([v4,v11,Num(0),v10]);
              v15.V.Put(Num(0));
            end;
            v11.V.Item(v15.V.N).V.Put(TextValue(#32));
            Builtin('INC',[v15]);
            Builtin('DEC',[v76]);
          end;
          while ArcBinary('<',v14,v13).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v15,v10).V.Truth then begin
              v11.V.Item(v10.V.N).V.Put(Character(0));
              v5.V.Invoke([v4,v11,Num(0),v10]);
              v15.V.Put(Num(0));
            end;
            v11.V.Item(v15.V.N).V.Put(v12.V.Item(v14.V.N));
            Builtin('INC',[v15]);
            Builtin('INC',[v14]);
          end;
        end;
        function p79(const A: array of ICell): ICell; { center }
        var
          v80: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v80:=Scalar('INTEGER');
          v80.V.Put(ArcBinary('DIV',v76,Num(2)));
          v76.V.Put(ArcBinary('-',v76,v80));
          while ArcBinary('>',v76,Num(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v15,v10).V.Truth then begin
              v11.V.Item(v10.V.N).V.Put(Character(0));
              v5.V.Invoke([v4,v11,Num(0),v10]);
              v15.V.Put(Num(0));
            end;
            v11.V.Item(v15.V.N).V.Put(TextValue(#32));
            Builtin('INC',[v15]);
            Builtin('DEC',[v76]);
          end;
          while ArcBinary('<',v14,v13).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v15,v10).V.Truth then begin
              v11.V.Item(v10.V.N).V.Put(Character(0));
              v5.V.Invoke([v4,v11,Num(0),v10]);
              v15.V.Put(Num(0));
            end;
            v11.V.Item(v15.V.N).V.Put(v12.V.Item(v14.V.N));
            Builtin('INC',[v15]);
            Builtin('INC',[v14]);
          end;
          while ArcBinary('>',v80,Num(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>=',v15,v10).V.Truth then begin
              v11.V.Item(v10.V.N).V.Put(Character(0));
              v5.V.Invoke([v4,v11,Num(0),v10]);
              v15.V.Put(Num(0));
            end;
            v11.V.Item(v15.V.N).V.Put(TextValue(#32));
            Builtin('INC',[v15]);
            Builtin('DEC',[v80]);
          end;
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
        v76:=Scalar('INTEGER');
        p72([]);
        if ArcBinary('<=',v17,Builtin('HIGH',[v7])).V.Truth then begin
          v20.V.Put(v7.V.Item(v17.V.N));
          Builtin('INC',[v17]);
        end
        else begin
          Exit(Bool(True).V.Clone);
        end;
        if Bool(ArcBinary('>=',v19,TextValue(#65)).V.Truth and ArcBinary('<=',v19,TextValue(#90)).V.Truth).V.Truth then begin
          v19.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[v19]),Num(32))));
        end
        else begin
          Builtin('INCL',[v24,Num(5)]);
        end;
        tmp81 := v19.V.Clone;
        if Matches(tmp81,TextValue(#100),nil) then begin
          p26([]);
        end else
        if Matches(tmp81,TextValue(#104),nil) then begin
          p31([Num(4)]);
        end else
        if Matches(tmp81,TextValue(#102),nil) then begin
          p47([]);
        end else
        if Matches(tmp81,TextValue(#120),nil) then begin
          p31([Num(4)]);
        end else
        if Matches(tmp81,TextValue(#101),nil) then begin
          p57([]);
        end else
        if Matches(tmp81,TextValue(#98),nil) then begin
          p31([Num(3)]);
        end else
        if Matches(tmp81,TextValue(#103),nil) then begin
          p65([]);
        end else
        if Matches(tmp81,TextValue(#111),nil) then begin
          p31([Num(3)]);
        end else
        if Matches(tmp81,TextValue(#105),nil) then begin
          p31([Num(1)]);
        end else
        if Matches(tmp81,TextValue(#115),nil) then begin
          p36([]);
        end else
        if Matches(tmp81,TextValue(#99),nil) then begin
          p39([CastTo(Scalar('CHAR'),v20)]);
        end else
        if Matches(tmp81,TextValue(#123),nil) then begin
          if ArcBinary('=',v18,TextValue(#125)).V.Truth then begin
            p68([]);
            p41([]);
          end
          else begin
            Builtin('DEC',[v17]);
            Exit(Bool(True).V.Clone);
          end;
        end else
        begin
          Builtin('DEC',[v17]);
          Exit(Bool(True).V.Clone);
        end;
        Builtin('ASSERT',[ArcBinary('<=',v13,ArcBinary('+',Builtin('HIGH',[v12]),Num(1)))]);
        Builtin('ASSERT',[ArcBinary('>=',v14,Num(0))]);
        if ArcBinary('IN',Num(6),v24).V.Truth then begin
          v76.V.Put(ArcBinary('+',ArcBinary('-',v21,v13),v14));
        end
        else begin
          v76.V.Put(Num(0));
        end;
        if ArcBinary('IN',Num(0),v24).V.Truth then begin
          p77([]);
        end
        else
        if ArcBinary('IN',Num(9),v24).V.Truth then begin
          p79([]);
        end
        else begin
          p78([]);
        end;
        Exit(Bool(False).V.Clone);
      end;
      function p82(const A: array of ICell): ICell; { Format }
      var
        v83: ICell;
        v84: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v83:=Scalar('INTEGER');
        v84:=Scalar('INTEGER');
        v83.V.Put(v16);
        v84.V.Put(v17);
        if p69([]).V.Truth then begin
          v16.V.Put(v83);
          v17.V.Put(v84);
          v18.V.Put(v6.V.Item(ArcBinary('-',v16,Num(1)).V.N));
          Exit(Bool(True).V.Clone);
        end;
        Exit(Bool(False).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,4);
      v4:=A[0].V.Clone;
      v5:=A[1].V.Clone;
      v6:=A[2].V.Clone;
      v7:=A[3];
      v8:=TextValue(#48#49#50#51#52#53#54#55#56#57#65#66#67#68#69#70);
      v9:=TextValue(#48#49#50#51#52#53#54#55#56#57#97#98#99#100#101#102);
      v10:=Num(127);
      v11:=ArcVector(Num(0),v10,Scalar('CHAR'));
      v12:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v13:=Scalar('INTEGER');
      v14:=Scalar('INTEGER');
      v15:=Scalar('INTEGER');
      v16:=Scalar('INTEGER');
      v17:=Scalar('INTEGER');
      v18:=Scalar('CHAR');
      v19:=Scalar('CHAR');
      v20:=Scalar('WORD');
      v21:=Scalar('INTEGER');
      v22:=Scalar('INTEGER');
      v23:=Scalar('INTEGER');
      v24:=Scalar('BITSET');
      if Bool(ArcBinary('<',Builtin('HIGH',[v6]),Num(0)).V.Truth or ArcBinary('=',v6.V.Item(Num(0).V.N),Character(0)).V.Truth).V.Truth then begin
        Exit;
      end;
      v18.V.Put(v6.V.Item(Num(0).V.N));
      v16.V.Put(Num(1));
      v15.V.Put(Num(0));
      v17.V.Put(Num(0));
      repeat
        ExCheckpoint;
        if ArcBinary('=',v18,TextValue(#92)).V.Truth then begin
          if ArcBinary('<=',v16,Builtin('HIGH',[v6])).V.Truth then begin
            v18.V.Put(v6.V.Item(v16.V.N));
            Builtin('INC',[v16]);
          end
          else begin
            v18.V.Put(Character(0));
          end;
          if ArcBinary('>=',v15,ArcBinary('-',v10,Num(2))).V.Truth then begin
            v11.V.Item(v15.V.N).V.Put(Character(0));
            v5.V.Invoke([v4,v11,Num(0),v15]);
            v15.V.Put(Num(0));
          end;
          if ArcBinary('=',v18,TextValue(#110)).V.Truth then begin
            v11.V.Item(v15.V.N).V.Put(Character(13));
            Builtin('INC',[v15]);
            v18.V.Put(Character(10));
          end
          else
          if ArcBinary('=',v18,TextValue(#114)).V.Truth then begin
            v18.V.Put(Character(13));
          end
          else
          if ArcBinary('=',v18,TextValue(#108)).V.Truth then begin
            v18.V.Put(Character(10));
          end
          else
          if ArcBinary('=',v18,TextValue(#101)).V.Truth then begin
            v18.V.Put(Character(27));
          end
          else
          if ArcBinary('=',v18,TextValue(#103)).V.Truth then begin
            v18.V.Put(Character(7));
          end
          else
          if ArcBinary('=',v18,TextValue(#92)).V.Truth then begin
            v18.V.Put(TextValue(#92));
          end
          else
          if ArcBinary('=',v18,Character(0)).V.Truth then begin
            v18.V.Put(TextValue(#92));
          end
          else begin
            v11.V.Item(v15.V.N).V.Put(TextValue(#92));
            Builtin('INC',[v15]);
          end;
          v11.V.Item(v15.V.N).V.Put(v18);
          Builtin('INC',[v15]);
          if ArcBinary('<=',v16,Builtin('HIGH',[v6])).V.Truth then begin
            v18.V.Put(v6.V.Item(v16.V.N));
            Builtin('INC',[v16]);
          end
          else begin
            v18.V.Put(Character(0));
          end;
        end
        else
        if ArcBinary('=',v18,TextValue(#37)).V.Truth then begin
          if ArcBinary('<=',v16,Builtin('HIGH',[v6])).V.Truth then begin
            v18.V.Put(v6.V.Item(v16.V.N));
            Builtin('INC',[v16]);
          end
          else begin
            v18.V.Put(Character(0));
          end;
          if ArcBinary('>=',v15,v10).V.Truth then begin
            v11.V.Item(v10.V.N).V.Put(Character(0));
            v5.V.Invoke([v4,v11,Num(0),v10]);
            v15.V.Put(Num(0));
          end;
          if Bool(ArcBinary('=',v18,Character(0)).V.Truth or ArcBinary('=',v18,TextValue(#37)).V.Truth).V.Truth then begin
            v11.V.Item(v15.V.N).V.Put(TextValue(#37));
            Builtin('INC',[v15]);
            p68([]);
          end
          else
          if p82([]).V.Truth then begin
            v11.V.Item(v15.V.N).V.Put(TextValue(#37));
            Builtin('INC',[v15]);
          end;
        end
        else begin
          if ArcBinary('>=',v15,v10).V.Truth then begin
            v11.V.Item(v10.V.N).V.Put(Character(0));
            v5.V.Invoke([v4,v11,Num(0),v10]);
            v15.V.Put(Num(0));
          end;
          v11.V.Item(v15.V.N).V.Put(v18);
          Builtin('INC',[v15]);
          if ArcBinary('<=',v16,Builtin('HIGH',[v6])).V.Truth then begin
            v18.V.Put(v6.V.Item(v16.V.N));
            Builtin('INC',[v16]);
          end
          else begin
            v18.V.Put(Character(0));
          end;
        end;
      until ArcBinary('=',v18,Character(0)).V.Truth;
      v11.V.Item(v15.V.N).V.Put(Character(0));
      v5.V.Invoke([v4,v11,Num(0),v15]);
    end;
  begin
    Result:=nil;
    if Entry='write_ch' then Exit(p1(Args));
    if Entry='format' then Exit(p3(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Formats.CODE.write_ch.e42152a737']);
  H.Require(['Formats.FLOAT']);
  H.Require(['Formats.TRUNC']);
  H.Require(['Formats.write_proc']);
  Result:=Main([]);
end;
end.
