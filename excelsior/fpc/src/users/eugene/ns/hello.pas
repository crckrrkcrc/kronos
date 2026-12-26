unit hello;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { cold_lab }
  var
    v198: ICell;
    tmp199: Integer;
    tmp200: Integer;
    function p1(const A: array of ICell): ICell; { loader }
      function p2(const A: array of ICell): ICell; { con }
      var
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
        function p20(const A: array of ICell): ICell; { InitBCB }
        var
          v21: ICell;
          v22: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v21:=A[0].V.Clone;
          v22:=Scalar('ADDRESS');
          v22.V.Put(ArcBinary('+',v3,ArcBinary('DIV',ArcBinary('+',Num(1015824),ArcBinary('*',v21,Num(4))),Num(4))));
          v22.V.Put(ArcBinary('MOD',CastTo(Scalar('INTEGER'),v22.V.Deref),v4));
          Builtin('ASSERT',[ArcBinary('=',ArcBinary('MOD',v22,Num(4)),Num(0))]);
          v15.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),v17),ArcBinary('DIV',v22,Num(4))));
          v16.V.Put(CastTo(Scalar('ADDRESS'),v15));
          v19.V.Put(ArcBinary('+',ArcBinary('*',CastTo(Scalar('INTEGER'),v15),Num(4)),Num(12)));
          v18.V.Put(ArcBinary('+',ArcBinary('*',CastTo(Scalar('INTEGER'),v15),Num(4)),Num(0)));
          v5.V.Put(ArcBinary('MOD',CastTo(Scalar('INTEGER'),ArcBinary('>>',v16.V.Deref.V.Item(Num(3).V.N),Num(16))),v4));
          v7.V.Put(ArcBinary('MOD',CastTo(Scalar('INTEGER'),ArcBinary('>>',v16.V.Deref.V.Item(Num(5).V.N),Num(16))),v4));
          v8.V.Put(ArcBinary('MOD',v16.V.Deref.V.Item(Num(5).V.N),v4));
          v14.V.Put(ArcBinary('MOD',v16.V.Deref.V.Item(Num(1).V.N),v4));
          v12.V.Put(ArcBinary('MOD',CastTo(Scalar('INTEGER'),ArcBinary('>>',v16.V.Deref.V.Item(Num(2).V.N),Num(16))),v4));
          v13.V.Put(ArcBinary('MOD',v16.V.Deref.V.Item(Num(2).V.N),v4));
        end;
        function p23(const A: array of ICell): ICell; { wait }
        var
          v24: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v24:=A[0].V.Clone;
          Result:=H.Call('cold_lab.CODE.wait.7f0cf99230',A);
        end;
        function p25(const A: array of ICell): ICell; { Write }
        var
          v26: ICell;
          v27: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v26:=A[0].V.Clone;
          v27:=Scalar('INTEGER');
          if ArcBinary('=',v26,Character(30)).V.Truth then begin
            p25([Character(13)]);
            p25([Character(10)]);
            Exit;
          end;
          while True do begin
            ExCheckpoint;
            p23([v19]);
            v9.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v16.V.Deref.V.Item(Num(4).V.N)),v11)));
            StoreValue(v15.V.Deref.V.Item(Num(12).V.N),Character(1));
            if ArcBinary('=',v5,v7).V.Truth then begin
              v27.V.Put(v8);
            end
            else begin
              v27.V.Put(ArcBinary('+',v5,Num(1)));
            end;
            if ArcBinary('#',v27,v9).V.Truth then begin
              StoreValue(v17.V.Deref.V.Item(v5.V.N),v26);
              v5.V.Put(v27);
              Break;
            end;
          end;
          p23([v19]);
          StoreValue(v16.V.Deref.V.Item(Num(3).V.N),CastTo(Scalar('INTEGER'),ArcBinary('+',ArcBinary('+',ArcBinary('-',CastTo(Scalar('BITSET'),v16.V.Deref.V.Item(Num(3).V.N)),v6),CastTo(Scalar('BITSET'),ArcBinary('<<',v5,Num(16)))),AddRange(Scalar('BITSET'),Num(0),nil))));
        end;
        function p28(const A: array of ICell): ICell; { Peek }
        var
          v29: ICell;
          v30: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v29:=A[0].V.Clone;
          v30:=Scalar('CHAR');
          if ArcBinary('#',v29,Num(0)).V.Truth then begin
            Exit(Character(0).V.Clone);
          end;
          p23([v18]);
          v10.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v16.V.Deref.V.Item(Num(0).V.N),Num(16))),v11)));
          StoreValue(v15.V.Deref.V.Item(Num(0).V.N),Character(1));
          if ArcBinary('=',v10,v14).V.Truth then begin
            Exit(Character(0).V.Clone);
          end;
          v30.V.Put(v17.V.Deref.V.Item(v14.V.N));
          if ArcBinary('=',v14,v12).V.Truth then begin
            v14.V.Put(v13);
          end
          else begin
            Builtin('INC',[v14]);
          end;
          p23([v18]);
          StoreValue(v16.V.Deref.V.Item(Num(1).V.N),CastTo(Scalar('INTEGER'),ArcBinary('+',ArcBinary('-',CastTo(Scalar('BITSET'),v16.V.Deref.V.Item(Num(1).V.N)),v11),CastTo(Scalar('BITSET'),v14))));
          StoreValue(v15.V.Deref.V.Item(Num(0).V.N),Character(1));
          Exit(v30.V.Clone);
        end;
        function p31(const A: array of ICell): ICell; { Read }
        var
          v32: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v32:=Scalar('CHAR');
          repeat
            ExCheckpoint;
            v32.V.Put(p28([Num(0)]));
          until ArcBinary('#',v32,Character(0)).V.Truth;
          Exit(v32.V.Clone);
        end;
        function p33(const A: array of ICell): ICell; { print }
        var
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
          function p47(const A: array of ICell): ICell; { AppInt }
          var
            v48: ICell;
            v49: ICell;
            v50: ICell;
          begin
            Result:=nil;
            CheckCount(A,1);
            v48:=A[0].V.Clone;
            v49:=Scalar('INTEGER');
            v50:=Scalar('BOOLEAN');
            v50.V.Put(ArcBinary('<',CastTo(Scalar('INTEGER'),v43),Num(0)));
            v37.V.Put(ArcBinary('+',Builtin('HIGH',[v36]),Num(1)));
            v38.V.Put(v37);
            if ArcBinary('IN',Num(3),v46).V.Truth then begin
              Builtin('DEC',[v38]);
              v36.V.Item(v38.V.N).V.Put(v42);
            end;
            repeat
              ExCheckpoint;
              v49.V.Put(Builtin('ABS',[ArcBinary('MOD',CastTo(Scalar('INTEGER'),v43),v48)]));
              if ArcBinary('>',v49,Num(9)).V.Truth then begin
                Builtin('INC',[v49,Num(7)]);
              end;
              Builtin('DEC',[v38]);
              v36.V.Item(v38.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v49,Builtin('ORD',[TextValue(#48)]))));
              v43.V.Put(ArcBinary('DIV',CastTo(Scalar('INTEGER'),v43),v48));
            until ArcBinary('=',v43,Num(0)).V.Truth;
            v49.V.Put(Num(0));
            if ArcBinary('IN',Num(2),v46).V.Truth then begin
              if ArcBinary('IN',Num(6),v46).V.Truth then begin
                v49.V.Put(ArcBinary('+',ArcBinary('-',v44,v37),v38));
                if Bool(Bool(ArcBinary('IN',Num(4),v46).V.Truth or ArcBinary('IN',Num(1),v46).V.Truth).V.Truth or v50.V.Truth).V.Truth then begin
                  Builtin('DEC',[v49]);
                end;
              end;
              while ArcBinary('>',v49,Num(0)).V.Truth do begin
                ExCheckpoint;
                Builtin('DEC',[v38]);
                v36.V.Item(v38.V.N).V.Put(TextValue(#48));
                Builtin('DEC',[v49]);
              end;
            end;
            if ArcBinary('IN',Num(4),v46).V.Truth then begin
              Builtin('DEC',[v38]);
              if v50.V.Truth then begin
                v36.V.Item(v38.V.N).V.Put(TextValue(#45));
              end
              else begin
                v36.V.Item(v38.V.N).V.Put(TextValue(#32));
              end;
            end
            else
            if ArcBinary('IN',Num(1),v46).V.Truth then begin
              Builtin('DEC',[v38]);
              if v50.V.Truth then begin
                v36.V.Item(v38.V.N).V.Put(TextValue(#45));
              end
              else begin
                v36.V.Item(v38.V.N).V.Put(TextValue(#43));
              end;
            end
            else
            if v50.V.Truth then begin
              Builtin('DEC',[v38]);
              v36.V.Item(v38.V.N).V.Put(TextValue(#45));
            end;
          end;
          function p51(const A: array of ICell): ICell; { AppCar }
          var
            v52: ICell;
            v53: ICell;
            v54: ICell;
            tmp55: Integer;
            tmp56: Integer;
          begin
            Result:=nil;
            CheckCount(A,1);
            v52:=A[0].V.Clone;
            v53:=Scalar('INTEGER');
            v54:=Scalar('BITSET');
            v54.V.Put(Scalar('BITSET'));
            v53.V.Put(Num(0));
            tmp55 := ArcBinary('-',v52,Num(1)).V.N;
            tmp56 := Num(1).V.N;
            while InLoop(v53,tmp55,tmp56) do begin
              ExCheckpoint;
              Builtin('INCL',[v54,v53]);
              Advance(v53,tmp56);
            end;
            v37.V.Put(ArcBinary('+',Builtin('HIGH',[v36]),Num(1)));
            v38.V.Put(v37);
            if ArcBinary('IN',Num(3),v46).V.Truth then begin
              Builtin('DEC',[v38]);
              v36.V.Item(v38.V.N).V.Put(v42);
            end;
            repeat
              ExCheckpoint;
              v53.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v43),v54)));
              if ArcBinary('>',v53,Num(9)).V.Truth then begin
                Builtin('INC',[v53,Num(7)]);
              end;
              Builtin('DEC',[v38]);
              v36.V.Item(v38.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v53,Builtin('ORD',[TextValue(#48)]))));
              v43.V.Put(ArcBinary('>>',ArcBinary('-',CastTo(Scalar('BITSET'),v43),v54),v52));
            until ArcBinary('=',v43,Num(0)).V.Truth;
            v53.V.Put(Num(0));
            if ArcBinary('IN',Num(2),v46).V.Truth then begin
              if ArcBinary('IN',Num(6),v46).V.Truth then begin
                v53.V.Put(ArcBinary('+',ArcBinary('-',v44,v37),v38));
              end;
              while ArcBinary('>',v53,Num(0)).V.Truth do begin
                ExCheckpoint;
                Builtin('DEC',[v38]);
                v36.V.Item(v38.V.N).V.Put(TextValue(#48));
                Builtin('DEC',[v53]);
              end;
            end;
          end;
          function p57(const A: array of ICell): ICell; { AppStr }
          var
            v58: ICell;
          begin
            Result:=nil;
            CheckCount(A,0);
            v58:=Scalar('ADDRESS');
            v58.V.Put(v43);
            v38.V.Put(Num(0));
            v37.V.Put(Num(0));
            while Bool(ArcBinary('<=',v37,Builtin('HIGH',[v36])).V.Truth and ArcBinary('#',v58.V.Deref.V.Item(v37.V.N),Character(0)).V.Truth).V.Truth do begin
              ExCheckpoint;
              v36.V.Item(v37.V.N).V.Put(v58.V.Deref.V.Item(v37.V.N));
              Builtin('INC',[v37]);
            end;
          end;
          function p59(const A: array of ICell): ICell; { AppCh }
          begin
            Result:=nil;
            CheckCount(A,0);
            v37.V.Put(Num(1));
            v38.V.Put(Num(0));
            v36.V.Item(Num(0).V.N).V.Put(CastTo(Scalar('CHAR'),v43));
          end;
          function p60(const A: array of ICell): ICell; { AppNum }
          var
            v61: ICell;
          begin
            Result:=nil;
            CheckCount(A,1);
            v61:=A[0].V.Clone;
            if ArcBinary('>',ArcBinary('DIV',v61,Num(10)),Num(0)).V.Truth then begin
              p60([ArcBinary('DIV',v61,Num(10))]);
            end;
            v36.V.Item(v37.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',ArcBinary('MOD',v61,Num(10)),Builtin('ORD',[TextValue(#48)]))));
            Builtin('INC',[v37]);
          end;
          function p62(const A: array of ICell): ICell; { AppSet }
          var
            v63: ICell;
            v64: ICell;
            v65: ICell;
            tmp66: Integer;
            tmp67: Integer;
          begin
            Result:=nil;
            CheckCount(A,0);
            v63:=Scalar('INTEGER');
            v64:=Scalar('INTEGER');
            v65:=Scalar('BOOLEAN');
            v64.V.Put(Num(0));
            v65.V.Put(Bool(True));
            v37.V.Put(Num(1));
            v38.V.Put(Num(0));
            v36.V.Item(Num(0).V.N).V.Put(TextValue(#123));
            v63.V.Put(Num(0));
            tmp66 := Num(32).V.N;
            tmp67 := Num(1).V.N;
            while InLoop(v63,tmp66,tmp67) do begin
              ExCheckpoint;
              if ArcBinary('IN',v63,CastTo(Scalar('BITSET'),v43)).V.Truth then begin
                Builtin('INC',[v64]);
              end
              else
              if ArcBinary('>',v64,Num(0)).V.Truth then begin
                if ArcUnary('NOT',v65).V.Truth then begin
                  v36.V.Item(v37.V.N).V.Put(TextValue(#44));
                  Builtin('INC',[v37]);
                end;
                if ArcBinary('=',v64,Num(1)).V.Truth then begin
                  p60([ArcBinary('-',v63,Num(1))]);
                end
                else begin
                  p60([ArcBinary('-',v63,v64)]);
                  v36.V.Item(v37.V.N).V.Put(TextValue(#46));
                  Builtin('INC',[v37]);
                  v36.V.Item(v37.V.N).V.Put(TextValue(#46));
                  Builtin('INC',[v37]);
                  p60([ArcBinary('-',v63,Num(1))]);
                end;
                v64.V.Put(Num(0));
                v65.V.Put(Bool(False));
              end;
              Advance(v63,tmp67);
            end;
            v36.V.Item(v37.V.N).V.Put(TextValue(#125));
            Builtin('INC',[v37]);
          end;
          function p68(const A: array of ICell): ICell; { Next }
          begin
            Result:=nil;
            CheckCount(A,0);
            if ArcBinary('<=',v39,Builtin('HIGH',[v34])).V.Truth then begin
              v41.V.Put(v34.V.Item(v39.V.N));
              Builtin('INC',[v39]);
            end
            else begin
              v41.V.Put(Character(0));
            end;
          end;
          function p69(const A: array of ICell): ICell; { GetArg }
          var
            v70: ICell;
          begin
            Result:=nil;
            CheckCount(A,0);
            v70:=Scalar('WORD');
            if ArcBinary('<=',v40,Builtin('HIGH',[v35])).V.Truth then begin
              v70.V.Put(v35.V.Item(v40.V.N));
              Builtin('INC',[v40]);
            end
            else begin
              v70.V.Put(Num(0));
            end;
            Exit(v70.V.Clone);
          end;
          function p71(const A: array of ICell): ICell; { GetNo }
          var
            v72: ICell;
          begin
            Result:=nil;
            CheckCount(A,0);
            v72:=Scalar('INTEGER');
            v72.V.Put(ArcBinary('-',Builtin('ORD',[v41]),Builtin('ORD',[TextValue(#48)])));
            p68([]);
            while Bool(ArcBinary('>=',v41,TextValue(#48)).V.Truth and ArcBinary('<=',v41,TextValue(#57)).V.Truth).V.Truth do begin
              ExCheckpoint;
              v72.V.Put(ArcBinary('+',ArcBinary('*',v72,Num(10)),ArcBinary('-',Builtin('ORD',[v41]),Builtin('ORD',[TextValue(#48)]))));
              p68([]);
            end;
            Exit(v72.V.Clone);
          end;
          function p73(const A: array of ICell): ICell; { width }
          var
            v74: ICell;
          begin
            Result:=nil;
            CheckCount(A,1);
            v74:=A[0].V.Clone;
            if ArcBinary('IN',Num(8),v46).V.Truth then begin
              Builtin('INCL',[v46,Num(7)]);
              v45.V.Put(v74);
            end
            else begin
              Builtin('INCL',[v46,Num(6)]);
              v44.V.Put(v74);
            end;
          end;
          function p75(const A: array of ICell): ICell; { SubFormat }
          var
            v76: ICell;
            tmp77: ICell;
            tmp78: ICell;
          begin
            Result:=nil;
            CheckCount(A,0);
            v76:=Scalar('INTEGER');
            v43.V.Put(p69([]));
            v44.V.Put(Num(0));
            v45.V.Put(Num(0));
            v46.V.Put(Scalar('BITSET'));
            while True do begin
              ExCheckpoint;
              tmp77 := v41.V.Clone;
              if Matches(tmp77,TextValue(#35),nil) then begin
                Builtin('INCL',[v46,Num(3)]);
                p68([]);
              end else
              if Matches(tmp77,TextValue(#36),nil) then begin
                Builtin('INCL',[v46,Num(2)]);
                p68([]);
              end else
              if Matches(tmp77,TextValue(#45),nil) then begin
                Builtin('INCL',[v46,Num(0)]);
                p68([]);
              end else
              if Matches(tmp77,TextValue(#43),nil) then begin
                Builtin('INCL',[v46,Num(1)]);
                p68([]);
              end else
              if Matches(tmp77,TextValue(#32),nil) then begin
                Builtin('INCL',[v46,Num(4)]);
                p68([]);
              end else
              if Matches(tmp77,TextValue(#42),nil) then begin
                p73([p69([])]);
                p68([]);
              end else
              if Matches(tmp77,TextValue(#48),TextValue(#57)) then begin
                p73([p71([])]);
              end else
              if Matches(tmp77,TextValue(#46),nil) then begin
                Builtin('INCL',[v46,Num(8)]);
                p68([]);
              end else
              begin
                v42.V.Put(v41);
                p68([]);
                Break;
              end;
            end;
            if ArcBinary('=',v42,TextValue(#123)).V.Truth then begin
              if ArcBinary('=',v41,TextValue(#125)).V.Truth then begin
                p68([]);
              end
              else begin
                Exit(Bool(True).V.Clone);
              end;
            end;
            if ArcBinary('<',v42,TextValue(#97)).V.Truth then begin
              Builtin('INCL',[v46,Num(5)]);
              Builtin('INC',[v42,Num(32)]);
            end;
            tmp78 := v42.V.Clone;
            if Matches(tmp78,TextValue(#100),nil) then begin
              p47([Num(10)]);
            end else
            if Matches(tmp78,TextValue(#104),nil) then begin
              p51([Num(4)]);
            end else
            if Matches(tmp78,TextValue(#120),nil) then begin
              p47([Num(16)]);
            end else
            if Matches(tmp78,TextValue(#98),nil) then begin
              p51([Num(3)]);
            end else
            if Matches(tmp78,TextValue(#111),nil) then begin
              p47([Num(8)]);
            end else
            if Matches(tmp78,TextValue(#105),nil) then begin
              p47([Num(2)]);
            end else
            if Matches(tmp78,TextValue(#123),nil) then begin
              p62([]);
            end else
            if Matches(tmp78,TextValue(#115),nil) then begin
              p57([]);
              v46.V.Put(ArcBinary('/',v46,AddRange(Scalar('BITSET'),Num(0),nil)));
            end else
            if Matches(tmp78,TextValue(#99),nil) then begin
              p59([]);
            end else
            begin
              Exit(Bool(True).V.Clone);
            end;
            if ArcBinary('IN',Num(6),v46).V.Truth then begin
              v76.V.Put(ArcBinary('+',ArcBinary('-',v44,v37),v38));
            end
            else begin
              v76.V.Put(Num(0));
            end;
            if ArcBinary('IN',Num(0),v46).V.Truth then begin
              while ArcBinary('<',v38,v37).V.Truth do begin
                ExCheckpoint;
                p25([v36.V.Item(v38.V.N)]);
                Builtin('INC',[v38]);
              end;
              while ArcBinary('>',v76,Num(0)).V.Truth do begin
                ExCheckpoint;
                p25([TextValue(#32)]);
                Builtin('DEC',[v76]);
              end;
            end
            else begin
              while ArcBinary('>',v76,Num(0)).V.Truth do begin
                ExCheckpoint;
                p25([TextValue(#32)]);
                Builtin('DEC',[v76]);
              end;
              while ArcBinary('<',v38,v37).V.Truth do begin
                ExCheckpoint;
                p25([v36.V.Item(v38.V.N)]);
                Builtin('INC',[v38]);
              end;
            end;
            Exit(Bool(False).V.Clone);
          end;
          function p79(const A: array of ICell): ICell; { Format }
          var
            v80: ICell;
            v81: ICell;
            v82: ICell;
          begin
            Result:=nil;
            CheckCount(A,0);
            v80:=Scalar('INTEGER');
            v81:=Scalar('INTEGER');
            v82:=Scalar('CHAR');
            v80.V.Put(v39);
            v81.V.Put(v40);
            v82.V.Put(v41);
            if p75([]).V.Truth then begin
              v39.V.Put(v80);
              v40.V.Put(v81);
              v41.V.Put(v82);
              Exit(Bool(True).V.Clone);
            end;
            Exit(Bool(False).V.Clone);
          end;
        begin
          Result:=nil;
          CheckCount(A,2);
          v34:=A[0].V.Clone;
          v35:=A[1];
          v36:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
          v37:=Scalar('INTEGER');
          v38:=Scalar('INTEGER');
          v39:=Scalar('INTEGER');
          v40:=Scalar('INTEGER');
          v41:=Scalar('CHAR');
          v42:=Scalar('CHAR');
          v43:=Scalar('WORD');
          v44:=Scalar('INTEGER');
          v45:=Scalar('INTEGER');
          v46:=Scalar('BITSET');
          v39.V.Put(Num(1));
          v40.V.Put(Num(0));
          v41.V.Put(v34.V.Item(Num(0).V.N));
          while True do begin
            ExCheckpoint;
            if ArcBinary('=',v41,Character(0)).V.Truth then begin
              Exit;
            end
            else
            if ArcBinary('=',v41,TextValue(#92)).V.Truth then begin
              p68([]);
              if ArcBinary('=',v41,TextValue(#110)).V.Truth then begin
                p25([Character(13)]);
                p25([Character(10)]);
              end
              else
              if ArcBinary('=',v41,TextValue(#101)).V.Truth then begin
                p25([Character(27)]);
              end
              else
              if ArcBinary('=',v41,TextValue(#114)).V.Truth then begin
                p25([Character(13)]);
              end
              else
              if ArcBinary('=',v41,TextValue(#108)).V.Truth then begin
                p25([Character(10)]);
              end
              else
              if ArcBinary('=',v41,TextValue(#92)).V.Truth then begin
                p25([TextValue(#92)]);
              end
              else
              if ArcBinary('=',v41,Character(0)).V.Truth then begin
                p25([TextValue(#92)]);
              end
              else begin
                p25([TextValue(#92)]);
                p25([v41]);
              end;
              p68([]);
            end
            else
            if ArcBinary('=',v41,TextValue(#37)).V.Truth then begin
              p68([]);
              if Bool(ArcBinary('=',v41,Character(0)).V.Truth or ArcBinary('=',v41,TextValue(#37)).V.Truth).V.Truth then begin
                p25([TextValue(#37)]);
                p68([]);
              end
              else
              if p79([]).V.Truth then begin
                p25([TextValue(#37)]);
              end;
            end
            else begin
              p25([v41]);
              if ArcBinary('<=',v39,Builtin('HIGH',[v34])).V.Truth then begin
                v41.V.Put(v34.V.Item(v39.V.N));
                Builtin('INC',[v39]);
              end
              else begin
                v41.V.Put(Character(0));
              end;
            end;
          end;
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
        v3:=Num(15728640);
        v4:=Num(65536);
        v5:=Scalar('INTEGER');
        v6:=Scalar('BITSET');
        v7:=Scalar('INTEGER');
        v8:=Scalar('INTEGER');
        v9:=Scalar('INTEGER');
        v10:=Scalar('INTEGER');
        v11:=Scalar('BITSET');
        v12:=Scalar('INTEGER');
        v13:=Scalar('INTEGER');
        v14:=Scalar('INTEGER');
        v15:=Scalar('ADDRESS');
        v16:=Scalar('ADDRESS');
        v17:=Scalar('ADDRESS');
        v18:=Scalar('INTEGER');
        v19:=Scalar('INTEGER');
        v6.V.Put(AddRange(Scalar('BITSET'),Num(16),Num(31)));
        v11.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(15)));
        v17.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',v3,ArcBinary('DIV',Num(983040),Num(4)))));
        p20([Num(9)]);
      end;
      function p83(const A: array of ICell): ICell; { disk }
      var
        v84: ICell;
        v85: ICell;
        v86: ICell;
        v87: ICell;
        v88: ICell;
        v89: ICell;
        v90: ICell;
        v91: ICell;
        v92: ICell;
        v93: ICell;
        v94: ICell;
        v95: ICell;
        v96: ICell;
        v97: ICell;
        v98: ICell;
        v99: ICell;
        v100: ICell;
        v101: ICell;
        v102: ICell;
        v103: ICell;
        v104: ICell;
        v105: ICell;
        v106: ICell;
        tmp175: ICell;
        tmp176: ICell;
        tmp177: ICell;
        tmp178: ICell;
        tmp179: ICell;
        tmp180: ICell;
        tmp181: ICell;
        function p107(const A: array of ICell): ICell; { QUIT }
        begin
          Result:=nil;
          CheckCount(A,0);
          Result:=H.Call('cold_lab.CODE.QUIT.8577da2ea5',A);
        end;
        function p108(const A: array of ICell): ICell; { MOVE }
        var
          v109: ICell;
          v110: ICell;
          v111: ICell;
        begin
          Result:=nil;
          CheckCount(A,3);
          v109:=A[0].V.Clone;
          v110:=A[1].V.Clone;
          v111:=A[2].V.Clone;
          ArcMove(A[0],A[1],A[2]);
        end;
        function p112(const A: array of ICell): ICell; { OUT }
        var
          v113: ICell;
          v114: ICell;
        begin
          Result:=nil;
          CheckCount(A,2);
          v113:=A[0].V.Clone;
          v114:=A[1].V.Clone;
          Result:=H.Call('cold_lab.CODE.OUT.3bb4221452',A);
        end;
        function p115(const A: array of ICell): ICell; { wait }
        begin
          Result:=nil;
          CheckCount(A,0);
          while True do begin
            ExCheckpoint;
            if ArcBinary('=',v106.V.Deref.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
              Exit(v92.V.Clone);
            end;
          end;
        end;
        function p116(const A: array of ICell): ICell; { exec }
        var
          v117: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v117:=Scalar('INTEGER');
          StoreValue(v106.V.Deref.V.Item(Num(0).V.N),Character(255));
          p112([v91,Num(5)]);
          Exit(p115([]).V.Clone);
        end;
        function p118(const A: array of ICell): ICell; { err? }
        var
          v119: ICell;
          v120: ICell;
          v121: ICell;
          v122: ICell;
          v123: ICell;
          v124: ICell;
          v125: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v119:=Scalar('BOOLEAN');
          v120:=Scalar('BITSET');
          v121:=Scalar('INTEGER');
          v122:=Scalar('INTEGER');
          v123:=Scalar('INTEGER');
          v124:=Scalar('INTEGER');
          v125:=Scalar('INTEGER');
          v120.V.Put(CastTo(Scalar('BITSET'),v106.V.Deref.V.Item(Num(1).V.N)));
          if ArcUnary('NOT',ArcBinary('IN',Num(7),v120)).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
          v125.V.Put(ArcBinary('MOD',Builtin('ORD',[v106.V.Deref.V.Item(Num(2).V.N)]),Num(8)));
          if ArcBinary('<',v125,Num(4)).V.Truth then begin
            if ArcBinary('IN',Num(6),v120).V.Truth then begin
              v119.V.Put(v93);
            end
            else
            if ArcBinary('IN',Num(4),v120).V.Truth then begin
              v119.V.Put(v94);
            end
            else
            if ArcBinary('IN',Num(3),v120).V.Truth then begin
              v119.V.Put(v95);
            end
            else
            if ArcBinary('IN',Num(2),v120).V.Truth then begin
              v119.V.Put(v98);
            end
            else
            if ArcBinary('IN',Num(1),v120).V.Truth then begin
              v119.V.Put(v94);
            end
            else begin
              v119.V.Put(v96);
            end;
          end
          else begin
            if ArcUnary('NOT',ArcBinary('IN',Num(7),v120)).V.Truth then begin
              Exit(v92.V.Clone);
            end;
            if ArcBinary('IN',Num(5),v120).V.Truth then begin
              v119.V.Put(v100);
            end
            else begin
              v119.V.Put(v96);
            end;
          end;
          v124.V.Put(Builtin('ORD',[v106.V.Deref.V.Item(Num(3).V.N)]));
          v122.V.Put(Builtin('ORD',[v106.V.Deref.V.Item(Num(5).V.N)]));
          if ArcBinary('<',v125,Num(4)).V.Truth then begin
            v123.V.Put(Builtin('ORD',[v106.V.Deref.V.Item(Num(4).V.N)]));
          end
          else begin
            v123.V.Put(ArcBinary('DIV',Builtin('ORD',[v106.V.Deref.V.Item(Num(4).V.N)]),Num(16)));
            v124.V.Put(ArcBinary('+',ArcBinary('*',ArcBinary('MOD',Builtin('ORD',[v106.V.Deref.V.Item(Num(4).V.N)]),Num(16)),Num(256)),v124));
            v120.V.Put(ArcBinary('+',v120,CastTo(Scalar('BITSET'),ArcBinary('*',Num(256),Builtin('ORD',[v106.V.Deref.V.Item(Num(6).V.N)])))));
          end;
          StoreValue(v106.V.Deref.V.Item(Num(1).V.N),Character(2));
          if p116([]).V.Truth then begin
          end;
          Exit(v119.V.Clone);
        end;
        function p126(const A: array of ICell): ICell; { trackio }
        var
          v127: ICell;
          v128: ICell;
          v129: ICell;
          v130: ICell;
          v131: ICell;
          v132: ICell;
          v133: ICell;
          v134: ICell;
          tmp135: ICell;
        begin
          Result:=nil;
          CheckCount(A,7);
          v127:=A[0].V.Clone;
          v128:=A[1].V.Clone;
          v129:=A[2].V.Clone;
          v130:=A[3].V.Clone;
          v131:=A[4].V.Clone;
          v132:=A[5].V.Clone;
          v133:=A[6].V.Clone;
          v134:=Scalar('BOOLEAN');
          tmp135:=v104.V.Item(v127.V.N);
          if Bool(ArcBinary('<',v130,Num(0)).V.Truth or ArcBinary('>=',v130,ArcField(H,[tmp135],'heads','cold_lab.heads')).V.Truth).V.Truth then begin
            Exit(v101.V.Clone);
          end;
          v134.V.Put(p115([]));
          if v134.V.Truth then begin
            Exit(v134.V.Clone);
          end;
          StoreValue(v106.V.Deref.V.Item(Num(1).V.N),CastTo(Scalar('CHAR'),v128));
          StoreValue(v106.V.Deref.V.Item(Num(2).V.N),CastTo(Scalar('CHAR'),v127));
          StoreValue(v106.V.Deref.V.Item(Num(3).V.N),CastTo(Scalar('CHAR'),v129));
          if ArcBinary('<',v127,Num(4)).V.Truth then begin
            StoreValue(v106.V.Deref.V.Item(Num(4).V.N),CastTo(Scalar('CHAR'),v130));
          end
          else begin
            StoreValue(v106.V.Deref.V.Item(Num(4).V.N),CastTo(Scalar('CHAR'),ArcBinary('+',ArcBinary('*',v130,Num(16)),ArcBinary('DIV',v129,Num(256)))));
          end;
          StoreValue(v106.V.Deref.V.Item(Num(5).V.N),CastTo(Scalar('CHAR'),ArcBinary('+',v131,ArcField(H,[tmp135],'minsec','cold_lab.minsec'))));
          StoreValue(v106.V.Deref.V.Item(Num(6).V.N),CastTo(Scalar('CHAR'),ArcBinary('*',ArcField(H,[tmp135],'secsize','cold_lab.secsize'),v132)));
          StoreValue(v106.V.Deref.V.Item(Num(7).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',ArcBinary('*',ArcField(H,[tmp135],'secsize','cold_lab.secsize'),v132),Num(8))));
          StoreValue(v106.V.Deref.V.Item(Num(8).V.N),CastTo(Scalar('CHAR'),v133));
          StoreValue(v106.V.Deref.V.Item(Num(9).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',v133,Num(8))));
          StoreValue(v106.V.Deref.V.Item(Num(10).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',v133,Num(16))));
          StoreValue(v106.V.Deref.V.Item(Num(11).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',v133,Num(24))));
          v134.V.Put(p116([]));
          if v134.V.Truth then begin
            Exit(v134.V.Clone);
          end;
          v134.V.Put(p118([]));
          Exit(v134.V.Clone);
        end;
        function p136(const A: array of ICell): ICell; { SetSpecification }
        var
          v137: ICell;
          v138: ICell;
          v139: ICell;
          tmp140: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v137:=A[0].V.Clone;
          v138:=Scalar('BOOLEAN');
          v139:=Scalar('BITSET');
          tmp140:=v104.V.Item(v137.V.N);
          v138.V.Put(p126([v137,Num(10),Num(0),Num(0),Num(0),Num(1),v84]));
          if v138.V.Truth then begin
            Exit(v138.V.Clone);
          end;
          if ArcBinary('=',ArcField(H,[tmp140],'secsize','cold_lab.secsize'),Num(128)).V.Truth then begin
            StoreValue(v106.V.Deref.V.Item(Num(7).V.N),Character(0));
          end
          else
          if ArcBinary('=',ArcField(H,[tmp140],'secsize','cold_lab.secsize'),Num(256)).V.Truth then begin
            StoreValue(v106.V.Deref.V.Item(Num(7).V.N),Character(1));
          end
          else
          if ArcBinary('=',ArcField(H,[tmp140],'secsize','cold_lab.secsize'),Num(512)).V.Truth then begin
            StoreValue(v106.V.Deref.V.Item(Num(7).V.N),Character(2));
          end
          else
          if ArcBinary('=',ArcField(H,[tmp140],'secsize','cold_lab.secsize'),Num(1024)).V.Truth then begin
            StoreValue(v106.V.Deref.V.Item(Num(7).V.N),Character(3));
          end;
          StoreValue(v106.V.Deref.V.Item(Num(9).V.N),CastTo(Scalar('CHAR'),ArcField(H,[tmp140],'minsec','cold_lab.minsec')));
          StoreValue(v106.V.Deref.V.Item(Num(8).V.N),CastTo(Scalar('CHAR'),ArcBinary('-',ArcBinary('+',ArcField(H,[tmp140],'minsec','cold_lab.minsec'),ArcField(H,[tmp140],'secno','cold_lab.secno')),Num(1))));
          v139.V.Put(CastTo(Scalar('BITSET'),v106.V.Deref.V.Item(Num(5).V.N)));
          if ArcBinary('>=',v137,Num(4)).V.Truth then begin
            v139.V.Put(ArcBinary('+',ArcBinary('-',v139,AddRange(AddRange(Scalar('BITSET'),Num(6),nil),Num(5),nil)),AddRange(Scalar('BITSET'),Num(4),nil)));
          end
          else begin
            if Bool(ArcBinary('=',ArcField(H,[tmp140],'tracks','cold_lab.tracks'),Num(40)).V.Truth and ArcUnary('NOT',ArcBinary('IN',v137,v105)).V.Truth).V.Truth then begin
              Builtin('INCL',[v139,Num(5)]);
            end
            else begin
              Builtin('EXCL',[v139,Num(5)]);
            end;
            if ArcBinary('>',ArcField(H,[tmp140],'heads','cold_lab.heads'),Num(1)).V.Truth then begin
              Builtin('INCL',[v139,Num(6)]);
            end
            else begin
              Builtin('EXCL',[v139,Num(6)]);
            end;
            if ArcBinary('=',ArcField(H,[tmp140],'tracks','cold_lab.tracks'),Num(77)).V.Truth then begin
              Builtin('INCL',[v139,Num(7)]);
              if ArcBinary('>',ArcBinary('*',ArcField(H,[tmp140],'secno','cold_lab.secno'),ArcField(H,[tmp140],'secsize','cold_lab.secsize')),Num(4096)).V.Truth then begin
                StoreValue(v106.V.Deref.V.Item(Num(4).V.N),Character(0));
              end
              else begin
                StoreValue(v106.V.Deref.V.Item(Num(4).V.N),Character(255));
              end;
            end
            else begin
              Builtin('EXCL',[v139,Num(7)]);
              if ArcBinary('>',ArcBinary('*',ArcField(H,[tmp140],'secno','cold_lab.secno'),ArcField(H,[tmp140],'secsize','cold_lab.secsize')),Num(3000)).V.Truth then begin
                StoreValue(v106.V.Deref.V.Item(Num(4).V.N),Character(0));
              end
              else begin
                StoreValue(v106.V.Deref.V.Item(Num(4).V.N),Character(255));
              end;
            end;
          end;
          StoreValue(v106.V.Deref.V.Item(Num(5).V.N),CastTo(Scalar('CHAR'),v139));
          StoreValue(v106.V.Deref.V.Item(Num(1).V.N),CastTo(Scalar('CHAR'),Num(11)));
          Exit(p116([]).V.Clone);
        end;
        function p141(const A: array of ICell): ICell; { GetSpecification }
        var
          v142: ICell;
          v143: ICell;
          tmp144: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v142:=A[0].V.Clone;
          v143:=Scalar('BOOLEAN');
          if ArcBinary('>=',v142,Num(4)).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
          tmp144:=v104.V.Item(v142.V.N);
          v143.V.Put(p126([v142,Num(12),Num(0),Num(0),Num(0),Num(1),v84]));
          if v143.V.Truth then begin
            Exit(v143.V.Clone);
          end;
          ArcField(H,[tmp144],'secsize','cold_lab.secsize').V.Put(ArcBinary('<<',Num(128),Builtin('ORD',[v106.V.Deref.V.Item(Num(7).V.N)])));
          ArcField(H,[tmp144],'minsec','cold_lab.minsec').V.Put(Num(1));
          if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),v106.V.Deref.V.Item(Num(5).V.N))).V.Truth then begin
            if ArcBinary('IN',Num(6),CastTo(Scalar('BITSET'),v106.V.Deref.V.Item(Num(5).V.N))).V.Truth then begin
              ArcField(H,[tmp144],'heads','cold_lab.heads').V.Put(Num(2));
            end
            else begin
              ArcField(H,[tmp144],'heads','cold_lab.heads').V.Put(Num(1));
            end;
            ArcField(H,[tmp144],'tracks','cold_lab.tracks').V.Put(Num(77));
            if ArcBinary('=',ArcField(H,[tmp144],'secsize','cold_lab.secsize'),Num(128)).V.Truth then begin
              ArcField(H,[tmp144],'secno','cold_lab.secno').V.Put(Num(52));
            end;
            if ArcBinary('=',ArcField(H,[tmp144],'secsize','cold_lab.secsize'),Num(256)).V.Truth then begin
              ArcField(H,[tmp144],'secno','cold_lab.secno').V.Put(Num(26));
            end;
            if ArcBinary('=',ArcField(H,[tmp144],'secsize','cold_lab.secsize'),Num(512)).V.Truth then begin
              ArcField(H,[tmp144],'secno','cold_lab.secno').V.Put(Num(16));
            end;
            if ArcBinary('=',ArcField(H,[tmp144],'secsize','cold_lab.secsize'),Num(1024)).V.Truth then begin
              ArcField(H,[tmp144],'secno','cold_lab.secno').V.Put(Num(8));
            end;
          end
          else begin
            if ArcBinary('=',ArcField(H,[tmp144],'secsize','cold_lab.secsize'),Num(128)).V.Truth then begin
              ArcField(H,[tmp144],'secno','cold_lab.secno').V.Put(Num(30));
            end;
            if ArcBinary('=',ArcField(H,[tmp144],'secsize','cold_lab.secsize'),Num(256)).V.Truth then begin
              ArcField(H,[tmp144],'secno','cold_lab.secno').V.Put(Num(18));
            end;
            if ArcBinary('=',ArcField(H,[tmp144],'secsize','cold_lab.secsize'),Num(512)).V.Truth then begin
              ArcField(H,[tmp144],'secno','cold_lab.secno').V.Put(Num(8));
            end;
            if ArcBinary('=',ArcField(H,[tmp144],'secsize','cold_lab.secsize'),Num(1024)).V.Truth then begin
              ArcField(H,[tmp144],'secno','cold_lab.secno').V.Put(Num(5));
            end;
          end;
          Exit(p136([v142]).V.Clone);
        end;
        function p145(const A: array of ICell): ICell; { sectorIO }
        var
          v146: ICell;
          v147: ICell;
          v148: ICell;
          v149: ICell;
          v150: ICell;
          v151: ICell;
          v152: ICell;
          v153: ICell;
          v154: ICell;
          v155: ICell;
          tmp156: ICell;
        begin
          Result:=nil;
          CheckCount(A,5);
          v146:=A[0].V.Clone;
          v147:=A[1].V.Clone;
          v148:=A[2].V.Clone;
          v149:=A[3].V.Clone;
          v150:=A[4].V.Clone;
          v151:=Scalar('INTEGER');
          v152:=Scalar('INTEGER');
          v153:=Scalar('INTEGER');
          v154:=Scalar('INTEGER');
          v155:=Scalar('BOOLEAN');
          if Bool(ArcBinary('<',v150,Num(15728640)).V.Truth or ArcBinary('>=',v150,Num(15990783)).V.Truth).V.Truth then begin
            Exit(v97.V.Clone);
          end;
          if ArcUnary('NOT',ArcBinary('IN',v147,AddRange(AddRange(Scalar('BITSET'),v85,nil),v86,nil))).V.Truth then begin
            Exit(v103.V.Clone);
          end;
          tmp156:=v104.V.Item(v146.V.N);
          Builtin('INC',[v148,ArcBinary('*',ArcBinary('*',ArcField(H,[tmp156],'restrk','cold_lab.restrk'),ArcField(H,[tmp156],'secno','cold_lab.secno')),ArcField(H,[tmp156],'heads','cold_lab.heads'))]);
          if Bool(ArcBinary('<',v148,Num(0)).V.Truth or ArcBinary('>=',v148,ArcBinary('*',ArcBinary('*',ArcField(H,[tmp156],'secno','cold_lab.secno'),ArcField(H,[tmp156],'tracks','cold_lab.tracks')),ArcField(H,[tmp156],'heads','cold_lab.heads'))).V.Truth).V.Truth then begin
            Exit(v101.V.Clone);
          end;
          v152.V.Put(ArcBinary('DIV',v148,ArcField(H,[tmp156],'secno','cold_lab.secno')));
          v148.V.Put(ArcBinary('MOD',v148,ArcField(H,[tmp156],'secno','cold_lab.secno')));
          v151.V.Put(ArcBinary('MOD',v152,ArcField(H,[tmp156],'heads','cold_lab.heads')));
          v152.V.Put(ArcBinary('DIV',v152,ArcField(H,[tmp156],'heads','cold_lab.heads')));
          v153.V.Put(ArcBinary('*',ArcBinary('-',v150,Num(15728640)),Num(4)));
          v155.V.Put(Bool(False));
          while ArcBinary('>',v149,Num(0)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('>',v149,ArcBinary('-',ArcField(H,[tmp156],'secno','cold_lab.secno'),v148)).V.Truth then begin
              v154.V.Put(ArcBinary('-',ArcField(H,[tmp156],'secno','cold_lab.secno'),v148));
            end
            else begin
              v154.V.Put(v149);
            end;
            v155.V.Put(Bool(v155.V.Truth or p126([v146,v147,v152,v151,v148,v154,v153]).V.Truth));
            Builtin('DEC',[v149,v154]);
            Builtin('INC',[v148,v154]);
            Builtin('INC',[v153,ArcBinary('*',ArcField(H,[tmp156],'secsize','cold_lab.secsize'),v154)]);
            if ArcBinary('>=',v148,ArcField(H,[tmp156],'secno','cold_lab.secno')).V.Truth then begin
              v148.V.Put(Num(0));
              Builtin('INC',[v151]);
              if ArcBinary('>=',v151,ArcField(H,[tmp156],'heads','cold_lab.heads')).V.Truth then begin
                v151.V.Put(Num(0));
                Builtin('INC',[v152]);
              end;
            end;
          end;
          Exit(v155.V.Clone);
        end;
        function p157(const A: array of ICell): ICell; { ReadBlock }
        var
          v158: ICell;
          v159: ICell;
          v160: ICell;
          v161: ICell;
          v162: ICell;
          v163: ICell;
          v164: ICell;
          v165: ICell;
          v166: ICell;
          v167: ICell;
          v168: ICell;
          v169: ICell;
          tmp170: Integer;
          tmp171: Integer;
        begin
          Result:=nil;
          CheckCount(A,4);
          v158:=A[0].V.Clone;
          v159:=A[1].V.Clone;
          v160:=A[2].V.Clone;
          v161:=A[3].V.Clone;
          v162:=Scalar('BOOLEAN');
          v163:=Scalar('ADDRESS');
          v164:=Scalar('ADDRESS');
          v165:=Scalar('INTEGER');
          v166:=Scalar('INTEGER');
          v167:=Scalar('INTEGER');
          v168:=Scalar('INTEGER');
          v169:=Scalar('INTEGER');
          v165.V.Put(v104.V.Item(v158.V.N).V.Field('secsize'));
          v168.V.Put(ArcBinary('*',v159,ArcBinary('DIV',Num(4096),v165)));
          v169.V.Put(ArcBinary('DIV',ArcBinary('-',ArcBinary('+',v161,v165),Num(1)),v165));
          v162.V.Put(p145([v158,v85,v168,v169,v84]));
          v163.V.Put(v84);
          v164.V.Put(v160);
          p108([v164,v163,ArcBinary('DIV',v161,Num(4))]);
          v166.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('-',CastTo(Scalar('BITSET'),v161),AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil))));
          tmp170 := ArcBinary('-',v161,Num(1)).V.N;
          tmp171 := Num(1).V.N;
          while InLoop(v166,tmp170,tmp171) do begin
            ExCheckpoint;
            StoreValue(v164.V.Deref.V.Item(v166.V.N),v163.V.Deref.V.Item(v166.V.N));
            Advance(v166,tmp171);
          end;
          Exit(v162.V.Clone);
        end;
        function p172(const A: array of ICell): ICell; { check }
        var
          v173: ICell;
          tmp174: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v173:=A[0].V.Clone;
          if ArcUnary('NOT',v173).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
          H.Call('cold_lab.print',[TextValue(#67#97#110#34#116#32#114#101#97#100#32#100#105#115#107#58#32)]);
          tmp174 := v173.V.Clone;
          if Matches(tmp174,v93,nil) then begin
            H.Call('cold_lab.print',[TextValue(#119#114#105#116#101#32#112#114#111#116#101#99#116#101#100#92#110)]);
          end else
          if Matches(tmp174,v94,nil) then begin
            H.Call('cold_lab.print',[TextValue(#114#101#97#100#32#101#114#114#111#114#92#110)]);
          end else
          if Matches(tmp174,v95,nil) then begin
            H.Call('cold_lab.print',[TextValue(#99#104#101#99#107#32#115#117#109#109#32#101#114#114#111#114#92#110)]);
          end else
          if Matches(tmp174,v96,nil) then begin
            H.Call('cold_lab.print',[TextValue(#100#114#105#118#101#32#110#111#116#32#114#101#97#100#121#92#110)]);
          end else
          if Matches(tmp174,v97,nil) then begin
            H.Call('cold_lab.print',[TextValue(#105#108#108#101#103#97#108#32#109#101#109#111#114#121#32#97#100#100#114#101#115#115#92#110)]);
          end else
          if Matches(tmp174,v98,nil) then begin
            H.Call('cold_lab.print',[TextValue(#116#105#109#101#32#111#117#116#92#110)]);
          end else
          if Matches(tmp174,v99,nil) then begin
            H.Call('cold_lab.print',[TextValue(#100#114#105#118#101#32#102#97#117#108#116#92#110)]);
          end else
          if Matches(tmp174,v101,nil) then begin
            H.Call('cold_lab.print',[TextValue(#110#111#32#115#117#99#104#32#98#108#111#99#107#92#110)]);
          end else
          if Matches(tmp174,v103,nil) then begin
            H.Call('cold_lab.print',[TextValue(#110#111#116#32#105#109#112#108#101#109#101#110#116#101#100#32#102#117#110#99#116#105#111#110#92#110)]);
          end else
          begin
            H.Call('cold_lab.print',[TextValue(#117#110#107#110#111#119#110#32#101#114#114#111#114#46#92#110)]);
          end;
          Exit(v173.V.Clone);
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
        v84:=CastTo(Scalar('ADDRESS'),ArcBinary('+',ArcBinary('DIV',ArcBinary('+',Num(851968),ArcBinary('*',Num(32),Num(1024))),Num(4)),Num(15728640)));
        v85:=Num(5);
        v86:=Num(6);
        v87:=Num(13);
        v88:=Num(4);
        v89:=Num(7);
        v90:=Num(8);
        v91:=ArcBinary('<<',Num(244),Num(30));
        v92:=CastTo(Scalar('BOOLEAN'),Num(0));
        v93:=CastTo(Scalar('BOOLEAN'),Num(33));
        v94:=CastTo(Scalar('BOOLEAN'),Num(30));
        v95:=CastTo(Scalar('BOOLEAN'),Num(46));
        v96:=CastTo(Scalar('BOOLEAN'),Num(37));
        v97:=CastTo(Scalar('BOOLEAN'),Num(41));
        v98:=CastTo(Scalar('BOOLEAN'),Num(42));
        v99:=CastTo(Scalar('BOOLEAN'),Num(40));
        v100:=CastTo(Scalar('BOOLEAN'),Num(31));
        v101:=CastTo(Scalar('BOOLEAN'),Num(34));
        v102:=CastTo(Scalar('BOOLEAN'),Num(34));
        v103:=CastTo(Scalar('BOOLEAN'),Num(43));
        v104:=ArcVector(Num(0),Num(6),ArcRecord(['tracks','restrk','heads','secno','secsize','minsec'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]));
        v105:=Scalar('BITSET');
        v106:=Scalar('ADDRESS');
        v106.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',ArcBinary('DIV',Num(1015824),Num(4)),Num(15728640))));
        v106.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',ArcBinary('DIV',ArcBinary('+',ArcBinary('+',Builtin('ORD',[v106.V.Deref.V.Item(Num(4).V.N)]),ArcBinary('*',Num(256),Builtin('ORD',[v106.V.Deref.V.Item(Num(5).V.N)]))),Num(983040)),Num(4)),Num(15728640))));
        v105.V.Put(Scalar('BITSET'));
        tmp175:=v104.V.Item(Num(0).V.N);
        ArcField(H,[tmp175],'tracks','cold_lab.tracks').V.Put(Num(77));
        ArcField(H,[tmp175],'restrk','cold_lab.restrk').V.Put(Num(0));
        ArcField(H,[tmp175],'heads','cold_lab.heads').V.Put(Num(2));
        ArcField(H,[tmp175],'secno','cold_lab.secno').V.Put(Num(8));
        ArcField(H,[tmp175],'secsize','cold_lab.secsize').V.Put(Num(1024));
        ArcField(H,[tmp175],'minsec','cold_lab.minsec').V.Put(Num(1));
        tmp176:=v104.V.Item(Num(1).V.N);
        ArcField(H,[tmp176],'tracks','cold_lab.tracks').V.Put(Num(80));
        ArcField(H,[tmp176],'restrk','cold_lab.restrk').V.Put(Num(0));
        ArcField(H,[tmp176],'heads','cold_lab.heads').V.Put(Num(2));
        ArcField(H,[tmp176],'secno','cold_lab.secno').V.Put(Num(5));
        ArcField(H,[tmp176],'secsize','cold_lab.secsize').V.Put(Num(1024));
        ArcField(H,[tmp176],'minsec','cold_lab.minsec').V.Put(Num(1));
        tmp177:=v104.V.Item(Num(2).V.N);
        ArcField(H,[tmp177],'tracks','cold_lab.tracks').V.Put(Num(80));
        ArcField(H,[tmp177],'restrk','cold_lab.restrk').V.Put(Num(0));
        ArcField(H,[tmp177],'heads','cold_lab.heads').V.Put(Num(2));
        ArcField(H,[tmp177],'secno','cold_lab.secno').V.Put(Num(5));
        ArcField(H,[tmp177],'secsize','cold_lab.secsize').V.Put(Num(1024));
        ArcField(H,[tmp177],'minsec','cold_lab.minsec').V.Put(Num(1));
        tmp178:=v104.V.Item(Num(3).V.N);
        ArcField(H,[tmp178],'tracks','cold_lab.tracks').V.Put(Num(80));
        ArcField(H,[tmp178],'restrk','cold_lab.restrk').V.Put(Num(0));
        ArcField(H,[tmp178],'heads','cold_lab.heads').V.Put(Num(2));
        ArcField(H,[tmp178],'secno','cold_lab.secno').V.Put(Num(5));
        ArcField(H,[tmp178],'secsize','cold_lab.secsize').V.Put(Num(1024));
        ArcField(H,[tmp178],'minsec','cold_lab.minsec').V.Put(Num(1));
        tmp179:=v104.V.Item(Num(4).V.N);
        ArcField(H,[tmp179],'tracks','cold_lab.tracks').V.Put(Num(612));
        ArcField(H,[tmp179],'restrk','cold_lab.restrk').V.Put(Num(0));
        ArcField(H,[tmp179],'heads','cold_lab.heads').V.Put(Num(4));
        ArcField(H,[tmp179],'secno','cold_lab.secno').V.Put(Num(16));
        ArcField(H,[tmp179],'secsize','cold_lab.secsize').V.Put(Num(512));
        ArcField(H,[tmp179],'minsec','cold_lab.minsec').V.Put(Num(0));
        tmp180:=v104.V.Item(Num(5).V.N);
        ArcField(H,[tmp180],'tracks','cold_lab.tracks').V.Put(Num(612));
        ArcField(H,[tmp180],'restrk','cold_lab.restrk').V.Put(Num(0));
        ArcField(H,[tmp180],'heads','cold_lab.heads').V.Put(Num(4));
        ArcField(H,[tmp180],'secno','cold_lab.secno').V.Put(Num(16));
        ArcField(H,[tmp180],'secsize','cold_lab.secsize').V.Put(Num(512));
        ArcField(H,[tmp180],'minsec','cold_lab.minsec').V.Put(Num(0));
        tmp181:=v104.V.Item(Num(6).V.N);
        ArcField(H,[tmp181],'tracks','cold_lab.tracks').V.Put(Num(612));
        ArcField(H,[tmp181],'restrk','cold_lab.restrk').V.Put(Num(0));
        ArcField(H,[tmp181],'heads','cold_lab.heads').V.Put(Num(4));
        ArcField(H,[tmp181],'secno','cold_lab.secno').V.Put(Num(16));
        ArcField(H,[tmp181],'secsize','cold_lab.secsize').V.Put(Num(512));
        ArcField(H,[tmp181],'minsec','cold_lab.minsec').V.Put(Num(0));
      end;
      function p182(const A: array of ICell): ICell; { start }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('cold_lab.CODE.start.269fec4cd0',A);
      end;
      function p183(const A: array of ICell): ICell; { pult }
      var
        v190: ICell;
        v191: ICell;
        v192: ICell;
        v193: ICell;
        tmp194: ICell;
        function p184(const A: array of ICell): ICell; { read }
        var
          v185: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v185:=Scalar('CHAR');
          v185.V.Put(H.Call('cold_lab.Read',[]));
          if Bool(ArcBinary('>=',v185,TextValue(#97)).V.Truth and ArcBinary('<=',v185,TextValue(#122)).V.Truth).V.Truth then begin
            v185.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',ArcBinary('-',Builtin('ORD',[v185]),Builtin('ORD',[TextValue(#97)])),Builtin('ORD',[TextValue(#65)]))));
          end;
          Exit(v185.V.Clone);
        end;
        function p186(const A: array of ICell): ICell; { get_num }
        var
          v187: ICell;
          v188: ICell;
          v189: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v187:=A[0];
          v188:=Scalar('INTEGER');
          v189:=Scalar('CHAR');
          v188.V.Put(Num(0));
          while True do begin
            ExCheckpoint;
            v189.V.Put(p184([]));
            if Bool(ArcBinary('=',v189,Character(13)).V.Truth or ArcBinary('=',v189,Character(10)).V.Truth).V.Truth then begin
              v187.V.Put(v188);
              Exit;
            end
            else
            if Bool(Bool(ArcBinary('>=',v189,TextValue(#48)).V.Truth and ArcBinary('<=',v189,TextValue(#57)).V.Truth).V.Truth and ArcBinary('<=',v188,Num(99999)).V.Truth).V.Truth then begin
              H.Call('cold_lab.Write',[v189]);
              v188.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v188,Num(10)),Builtin('ORD',[v189])),Builtin('ORD',[TextValue(#48)])));
            end
            else begin
              H.Call('cold_lab.Write',[TextValue(#63)]);
              Exit;
            end;
          end;
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
        v190:=Scalar('INTEGER');
        v191:=Scalar('INTEGER');
        v192:=Scalar('ADDRESS');
        v193:=Scalar('CHAR');
        while ArcBinary('#',H.Call('cold_lab.Peek',[Num(0)]),Character(0)).V.Truth do begin
          ExCheckpoint;
          v193.V.Put(H.Call('cold_lab.Read',[]));
        end;
        v192.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          H.Call('cold_lab.print',[TextValue(#37#36#56#104#61#37#36#56#104#32),v192,v192.V.Deref]);
          v191.V.Put(Num(0));
          v190.V.Put(Num(0));
          while True do begin
            ExCheckpoint;
            v193.V.Put(p184([]));
            if ArcBinary('=',v193,TextValue(#81)).V.Truth then begin
              H.Call('cold_lab.print',[TextValue(#92#110)]);
              Exit;
            end;
            if ArcBinary('=',v193,TextValue(#83)).V.Truth then begin
              H.Call('cold_lab.print',[TextValue(#92#110#100#114#105#118#101#32#63#32)]);
              v193.V.Put(p184([]));
              if Bool(ArcBinary('<',v193,TextValue(#48)).V.Truth or ArcBinary('>',v193,TextValue(#54)).V.Truth).V.Truth then begin
                H.Call('cold_lab.Write',[TextValue(#63)]);
                Break;
              end;
              v191.V.Put(ArcBinary('-',Builtin('ORD',[v193]),Builtin('ORD',[TextValue(#48)])));
              H.Call('cold_lab.print',[TextValue(#37#100),v191]);
              while True do begin
                ExCheckpoint;
                H.Call('cold_lab.print',[TextValue(#92#110#62)]);
                v193.V.Put(p184([]));
                H.Call('cold_lab.Write',[v193]);
                if ArcBinary('=',v193,TextValue(#84)).V.Truth then begin
                  p186([H.Lookup('cold_lab.spec').V.Item(v191.V.N).V.Field('tracks')]);
                end
                else
                if ArcBinary('=',v193,TextValue(#82)).V.Truth then begin
                  p186([H.Lookup('cold_lab.spec').V.Item(v191.V.N).V.Field('restrk')]);
                end
                else
                if ArcBinary('=',v193,TextValue(#72)).V.Truth then begin
                  p186([H.Lookup('cold_lab.spec').V.Item(v191.V.N).V.Field('heads')]);
                end
                else
                if ArcBinary('=',v193,TextValue(#83)).V.Truth then begin
                  p186([H.Lookup('cold_lab.spec').V.Item(v191.V.N).V.Field('secno')]);
                end
                else
                if ArcBinary('=',v193,TextValue(#90)).V.Truth then begin
                  p186([H.Lookup('cold_lab.spec').V.Item(v191.V.N).V.Field('secsize')]);
                end
                else
                if ArcBinary('=',v193,TextValue(#77)).V.Truth then begin
                  p186([H.Lookup('cold_lab.spec').V.Item(v191.V.N).V.Field('minsec')]);
                end
                else begin
                  Break;
                end;
              end;
              tmp194:=H.Lookup('cold_lab.spec').V.Item(v191.V.N);
              H.Call('cold_lab.print',[TextValue(#92#110#100#114#105#118#101#32#32#32#37#52#100#92#110),v191]);
              H.Call('cold_lab.print',[TextValue(#84#114#97#99#107#115#32#32#37#52#100#92#110),ArcField(H,[tmp194],'tracks','cold_lab.tracks')]);
              H.Call('cold_lab.print',[TextValue(#82#101#115#116#114#107#32#32#37#52#100#92#110),ArcField(H,[tmp194],'restrk','cold_lab.restrk')]);
              H.Call('cold_lab.print',[TextValue(#72#101#97#100#115#32#32#32#37#52#100#92#110),ArcField(H,[tmp194],'heads','cold_lab.heads')]);
              H.Call('cold_lab.print',[TextValue(#83#101#99#110#111#32#32#32#37#52#100#92#110),ArcField(H,[tmp194],'secno','cold_lab.secno')]);
              H.Call('cold_lab.print',[TextValue(#115#101#99#115#105#90#101#32#37#52#100#92#110),ArcField(H,[tmp194],'secsize','cold_lab.secsize')]);
              H.Call('cold_lab.print',[TextValue(#77#105#110#115#101#99#32#32#37#52#100#92#110),ArcField(H,[tmp194],'minsec','cold_lab.minsec')]);
              Break;
            end;
            if ArcBinary('=',v193,TextValue(#76)).V.Truth then begin
              H.Call('cold_lab.print',[TextValue(#92#110#100#114#105#118#101#32#63#32)]);
              v193.V.Put(p184([]));
              if Bool(ArcBinary('<',v193,TextValue(#48)).V.Truth or ArcBinary('>',v193,TextValue(#54)).V.Truth).V.Truth then begin
                H.Call('cold_lab.Write',[TextValue(#63)]);
                Break;
              end;
              v191.V.Put(ArcBinary('-',Builtin('ORD',[v193]),Builtin('ORD',[TextValue(#48)])));
              H.Call('cold_lab.print',[TextValue(#37#100#92#110),v191]);
              if H.Call('cold_lab.check',[Bool(H.Call('cold_lab.SetSpecification',[v191]).V.Truth or H.Call('cold_lab.ReadBlock',[v191,Num(0),Num(0),Num(4096)]).V.Truth)]).V.Truth then begin
              end;
              Break;
            end;
            if ArcBinary('=',v193,TextValue(#71)).V.Truth then begin
              p182([]);
              Break;
            end;
            if ArcBinary('=',v193,Character(10)).V.Truth then begin
              if ArcBinary('>',v191,Num(0)).V.Truth then begin
                StoreValue(v192.V.Deref,v190);
              end;
              Builtin('INC',[v192]);
              Break;
            end;
            if ArcBinary('=',v193,Character(13)).V.Truth then begin
              if ArcBinary('>',v191,Num(0)).V.Truth then begin
                StoreValue(v192.V.Deref,v190);
              end;
              Builtin('DEC',[v192]);
              Break;
            end;
            if ArcBinary('=',v193,TextValue(#47)).V.Truth then begin
              if ArcBinary('>',v191,Num(0)).V.Truth then begin
                v192.V.Put(v190);
              end
              else begin
                v192.V.Put(v192.V.Deref);
              end;
              H.Call('cold_lab.Write',[v193]);
              Break;
            end;
            if Bool(ArcBinary('>=',v193,TextValue(#48)).V.Truth and ArcBinary('<=',v193,TextValue(#57)).V.Truth).V.Truth then begin
              v190.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('+',ArcBinary('*',CastTo(Scalar('BITSET'),v193),AddRange(Scalar('BITSET'),Num(0),Num(3))),ArcBinary('-',CastTo(Scalar('BITSET'),ArcBinary('<<',v190,Num(4))),AddRange(Scalar('BITSET'),Num(0),Num(3))))));
              Builtin('INC',[v191]);
              H.Call('cold_lab.Write',[v193]);
            end
            else
            if Bool(ArcBinary('>=',v193,TextValue(#65)).V.Truth and ArcBinary('<=',v193,TextValue(#70)).V.Truth).V.Truth then begin
              v190.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('+',ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('+',Builtin('ORD',[v193]),Num(9))),AddRange(Scalar('BITSET'),Num(0),Num(3))),ArcBinary('-',CastTo(Scalar('BITSET'),ArcBinary('<<',v190,Num(4))),AddRange(Scalar('BITSET'),Num(0),Num(3))))));
              Builtin('INC',[v191]);
              H.Call('cold_lab.Write',[v193]);
            end
            else begin
              H.Call('cold_lab.print',[TextValue(#63)]);
              Break;
            end;
          end;
          H.Call('cold_lab.print',[TextValue(#92#110)]);
        end;
      end;
      function p195(const A: array of ICell): ICell; { load }
      var
        v196: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v196:=Scalar('BOOLEAN');
        H.Call('cold_lab.print',[TextValue(#75#114#111#110#111#115#32#50#46#54#32#98#111#111#116#115#116#114#97#112#44#32#49#48#45#74#117#108#45#57#48#44#32#40#99#41#32#83#101#109#46#92#110)]);
        H.Call('cold_lab.print',[TextValue(#80#114#101#115#115#32#97#110#121#32#107#101#121#32#102#111#114#32#97#98#111#114#116#32#98#111#111#116#115#116#114#97#112#46#92#110)]);
        while True do begin
          ExCheckpoint;
          if ArcBinary('#',H.Call('cold_lab.Peek',[Num(0)]),Character(0)).V.Truth then begin
            p183([]);
            H.Call('cold_lab.print',[TextValue(#80#114#101#115#115#32#97#110#121#32#107#101#121#32#102#111#114#32#97#98#111#114#116#32#98#111#111#116#115#116#114#97#112#46#92#110)]);
          end;
          while True do begin
            ExCheckpoint;
            v196.V.Put(Bool(H.Call('cold_lab.GetSpecification',[Num(0)]).V.Truth or H.Call('cold_lab.ReadBlock',[Num(0),Num(0),Num(0),Num(4096)]).V.Truth));
            if ArcBinary('=',v196,H.Lookup('cold_lab.NoVolume')).V.Truth then begin
              Break;
            end;
            if v196.V.Truth then begin
              H.Call('cold_lab.print',[TextValue(#66#111#111#116#32#102#114#111#109#32#102#108#111#112#112#121#32#100#105#115#107#46#32)]);
              v196.V.Put(H.Call('cold_lab.check',[v196]));
            end;
            if ArcBinary('#',H.Call('cold_lab.Peek',[Num(0)]),Character(0)).V.Truth then begin
              Break;
            end;
            if ArcUnary('NOT',v196).V.Truth then begin
              p182([]);
            end;
          end;
          if ArcBinary('=',H.Call('cold_lab.Peek',[Num(0)]),Character(0)).V.Truth then begin
            while True do begin
              ExCheckpoint;
              v196.V.Put(H.Call('cold_lab.ReadBlock',[Num(4),Num(0),Num(0),Num(4096)]));
              if ArcBinary('=',v196,H.Lookup('cold_lab.NoVolume')).V.Truth then begin
                Break;
              end;
              if v196.V.Truth then begin
                H.Call('cold_lab.print',[TextValue(#66#111#111#116#32#102#114#111#109#32#104#97#114#100#32#100#105#115#107#46#32)]);
                v196.V.Put(H.Call('cold_lab.check',[v196]));
              end;
              if ArcBinary('#',H.Call('cold_lab.Peek',[Num(0)]),Character(0)).V.Truth then begin
                Break;
              end;
              if ArcUnary('NOT',v196).V.Truth then begin
                p182([]);
              end;
            end;
          end;
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      p2([]);
      p83([]);
      p195([]);
    end;
    function p197(const A: array of ICell): ICell; { di }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('cold_lab.CODE.di.a35f36f5d4',A);
    end;
  begin
    Result:=nil;
    v198:=Scalar('INTEGER');
    p197([]);
    v198.V.Put(Num(1));
    tmp199 := Num(400000).V.N;
    tmp200 := Num(1).V.N;
    while InLoop(v198,tmp199,tmp200) do begin
      ExCheckpoint;
      Advance(v198,tmp200);
    end;
    p1([]);
    if Entry='loader' then Exit(p1(Args));
    if Entry='di' then Exit(p197(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['cold_lab.CODE.OUT.3bb4221452']);
  H.Require(['cold_lab.CODE.QUIT.8577da2ea5']);
  H.Require(['cold_lab.CODE.di.a35f36f5d4']);
  H.Require(['cold_lab.CODE.start.269fec4cd0']);
  H.Require(['cold_lab.CODE.wait.7f0cf99230']);
  H.Require(['cold_lab.GetSpecification']);
  H.Require(['cold_lab.NoVolume']);
  H.Require(['cold_lab.Peek']);
  H.Require(['cold_lab.Read']);
  H.Require(['cold_lab.ReadBlock']);
  H.Require(['cold_lab.SetSpecification']);
  H.Require(['cold_lab.Write']);
  H.Require(['cold_lab.check']);
  H.Require(['cold_lab.print']);
  H.Require(['cold_lab.spec']);
  Result:=Main([]);
end;
end.
