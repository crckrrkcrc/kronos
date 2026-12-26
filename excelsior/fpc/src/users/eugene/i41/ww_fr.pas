unit ww_fr;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { ww_fr }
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
    v104: ICell;
    function p1(const A: array of ICell): ICell; { SETM }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      Result:=H.Call('ww_fr.CODE.SETM.f6f1f148ad',A);
    end;
    function p3(const A: array of ICell): ICell; { GETM }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('ww_fr.CODE.GETM.30891d1675',A);
    end;
    function p49(const A: array of ICell): ICell; { inp }
    var
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v50:=A[0].V.Clone;
      Result:=H.Call('ww_fr.CODE.inp.c9a459984f',A);
    end;
    function p51(const A: array of ICell): ICell; { out }
    var
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v52:=A[0].V.Clone;
      v53:=A[1].V.Clone;
      Result:=H.Call('ww_fr.CODE.out.3bb4221452',A);
    end;
    function p54(const A: array of ICell): ICell; { Keyboard }
    var
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      tmp59: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v55:=Scalar('CHAR');
      v56:=Scalar('INTEGER');
      v57:=Scalar('INTEGER');
      v58:=Scalar('BOOLEAN');
      if ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),p49([v32]))).V.Truth then begin
        v55.V.Put(CastTo(Scalar('CHAR'),p49([v33])));
        if ArcBinary('IN',Num(4),CastTo(Scalar('BITSET'),p49([v32]))).V.Truth then begin
          v22.V.Put(Bool(True));
        end;
        p51([v32,ArcBinary('+',v36,AddRange(Scalar('BITSET'),Num(4),nil))]);
        if ArcBinary('IN',v30,v6).V.Truth then begin
          v58.V.Put(Bool(True));
        end
        else
        if v22.V.Truth then begin
          v22.V.Put(Bool(False));
          v55.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',ArcBinary('*',CastTo(Scalar('BITSET'),v55),AddRange(Scalar('BITSET'),Num(0),Num(4))),AddRange(Scalar('BITSET'),Num(7),nil))));
          v58.V.Put(Bool(True));
        end
        else begin
          v55.V.Put(CastTo(Scalar('CHAR'),ArcBinary('*',CastTo(Scalar('BITSET'),v55),AddRange(Scalar('BITSET'),Num(0),Num(6)))));
          tmp59 := v55.V.Clone;
          if Matches(tmp59,Character(15),nil) then begin
            Builtin('EXCL',[v6,v23]);
            v58.V.Put(Bool(False));
          end else
          if Matches(tmp59,Character(14),nil) then begin
            Builtin('INCL',[v6,v23]);
            v58.V.Put(Bool(False));
          end else
          if Matches(tmp59,Character(3),nil) then begin
            v58.V.Put(ArcBinary('IN',v28,v6));
            if Bool(ArcUnary('NOT',v58).V.Truth and ArcBinary('#',v20,Scalar('ADDRESS')).V.Truth).V.Truth then begin
              H.Call('Scheduler.Send',[v20.V.Deref]);
            end;
          end else
          if Matches(tmp59,Character(6),nil) then begin
            v6.V.Put(ArcBinary('/',v6,AddRange(Scalar('BITSET'),v27,nil)));
            v58.V.Put(Bool(False));
          end else
          if Matches(tmp59,Character(17),nil) then begin
            v58.V.Put(Bool(ArcUnary('NOT',ArcBinary('IN',v25,v6)).V.Truth or ArcUnary('NOT',ArcBinary('IN',v26,v6)).V.Truth));
            if ArcUnary('NOT',v58).V.Truth then begin
              Builtin('EXCL',[v6,v26]);
            end;
          end else
          if Matches(tmp59,Character(19),nil) then begin
            v58.V.Put(Bool(ArcUnary('NOT',ArcBinary('IN',v25,v6)).V.Truth or ArcBinary('IN',v26,v6).V.Truth));
            if ArcUnary('NOT',v58).V.Truth then begin
              Builtin('INCL',[v6,v26]);
            end;
          end else
          if Matches(tmp59,Character(25),nil) then begin
            v55.V.Put(Character(27));
          end else
          if Matches(tmp59,Character(27),nil) then begin
            v22.V.Put(Bool(True));
            v58.V.Put(Bool(False));
          end else
          begin
            v58.V.Put(Bool(True));
            if Bool(ArcBinary('>=',v55,Character(64)).V.Truth and ArcBinary('<',v55,Character(127)).V.Truth).V.Truth then begin
              if ArcBinary('#',ArcBinary('IN',v23,v6),ArcBinary('IN',v24,v6)).V.Truth then begin
                v55.V.Put(CastTo(Scalar('CHAR'),ArcBinary('/',CastTo(Scalar('BITSET'),v55),AddRange(Scalar('BITSET'),Num(5),nil))));
              end;
              if ArcBinary('IN',v27,v6).V.Truth then begin
                v57.V.Put(ArcBinary('-',Builtin('ORD',[CastTo(Scalar('CHAR'),ArcBinary('-',CastTo(Scalar('BITSET'),v55),AddRange(Scalar('BITSET'),Num(5),nil)))]),Builtin('ORD',[TextValue(#65)])));
                if Bool(ArcBinary('IN',v23,v6).V.Truth or ArcBinary('IN',v57,AddRange(Scalar('BITSET'),Num(0),Num(25))).V.Truth).V.Truth then begin
                  v55.V.Put(CastTo(Scalar('CHAR'),ArcBinary('/',CastTo(Scalar('BITSET'),v55),AddRange(Scalar('BITSET'),Num(5),nil))));
                end;
              end;
              if ArcBinary('IN',v23,v6).V.Truth then begin
                v55.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',CastTo(Scalar('BITSET'),v55),AddRange(Scalar('BITSET'),Num(7),nil))));
              end;
            end;
          end;
        end;
        if v58.V.Truth then begin
          v56.V.Put(ArcBinary('MOD',ArcBinary('+',v8,Num(1)),v5));
          if ArcBinary('#',v7,v56).V.Truth then begin
            v11.V.Item(v8.V.N).V.Put(v55);
            v8.V.Put(v56);
            H.Call('Scheduler.Send',[v13]);
          end;
          H.Call('Scheduler.Send',[v15]);
        end;
      end;
    end;
    function p60(const A: array of ICell): ICell; { put_char }
    var
      v61: ICell;
      function p62(const A: array of ICell): ICell; { put }
      var
        v63: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v63:=A[0].V.Clone;
        while ArcBinary('IN',v26,v6).V.Truth do begin
          ExCheckpoint;
          H.Call('Scheduler.Sleep',[]);
        end;
        repeat
          ExCheckpoint;
        until ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p49([v32]))).V.Truth;
        p51([v33,v63]);
        if ArcBinary('=',v63,Character(15)).V.Truth then begin
          Builtin('EXCL',[v6,v24]);
        end;
        if ArcBinary('=',v63,Character(14)).V.Truth then begin
          Builtin('INCL',[v6,v24]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v61:=A[0].V.Clone;
      if ArcBinary('IN',v31,v6).V.Truth then begin
        p62([v61]);
      end
      else
      if ArcBinary('=',v61,H.Lookup('ASCII.NL')).V.Truth then begin
        p62([H.Lookup('ASCII.CR')]);
        p62([H.Lookup('ASCII.LF')]);
      end
      else
      if ArcBinary('#',ArcBinary('IN',v24,v6),ArcBinary('>=',v61,Character(192))).V.Truth then begin
        if ArcBinary('>=',v61,Character(192)).V.Truth then begin
          p62([Character(14)]);
        end
        else begin
          p62([Character(15)]);
        end;
        p62([CastTo(Scalar('CHAR'),ArcBinary('*',CastTo(Scalar('BITSET'),v61),AddRange(Scalar('BITSET'),Num(0),Num(6))))]);
      end
      else begin
        p62([CastTo(Scalar('CHAR'),ArcBinary('*',CastTo(Scalar('BITSET'),v61),AddRange(Scalar('BITSET'),Num(0),Num(6))))]);
      end;
    end;
    function p64(const A: array of ICell): ICell; { DrvRd }
    var
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      v69: ICell;
      tmp70: Integer;
      tmp71: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v65:=A[0].V.Clone;
      v66:=A[1].V.Clone;
      v67:=A[2].V.Clone;
      v68:=A[3].V.Clone;
      v69:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v16]);
      v69.V.Put(Num(0));
      tmp70 := ArcBinary('-',v68,Num(1)).V.N;
      tmp71 := Num(1).V.N;
      while InLoop(v69,tmp70,tmp71) do begin
        ExCheckpoint;
        H.Call('Scheduler.Wait?1',[v13]);
        StoreValue(v67.V.Deref.V.Item(v69.V.N),v11.V.Item(v7.V.N));
        v7.V.Put(ArcBinary('MOD',ArcBinary('+',v7,Num(1)),v5));
        H.Call('Scheduler.?0',[]);
        Advance(v69,tmp71);
      end;
      H.Call('Scheduler.ExitGate',[v16]);
      Exit(Bool(False).V.Clone);
    end;
    function p72(const A: array of ICell): ICell; { DrvWr }
    var
      v73: ICell;
      v74: ICell;
      v75: ICell;
      v76: ICell;
      v77: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v73:=A[0].V.Clone;
      v74:=A[1].V.Clone;
      v75:=A[2].V.Clone;
      v76:=A[3].V.Clone;
      v77:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v17]);
      H.Call('Scheduler.?1',[]);
      v77.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        if Bool(ArcBinary('>=',v77,v76).V.Truth or ArcBinary('=',v75.V.Deref.V.Item(v77.V.N),Character(0)).V.Truth).V.Truth then begin
          Break;
        end;
        p60([v75.V.Deref.V.Item(v77.V.N)]);
        Builtin('INC',[v77]);
      end;
      H.Call('Scheduler.ExitGate',[v17]);
      H.Call('Scheduler.?0',[]);
      Exit(Bool(False).V.Clone);
    end;
    function p78(const A: array of ICell): ICell; { InitTT }
    var
      v79: ICell;
      v80: ICell;
      v81: ICell;
      v82: ICell;
      tmp83: Integer;
      tmp84: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v79:=Scalar('INTEGER');
      v80:=Scalar('INTEGER');
      v81:=Scalar('BOOLEAN');
      v82:=Scalar('ADDRESS');
      v7.V.Put(Num(0));
      v8.V.Put(Num(0));
      H.Call('Scheduler.InitGate',[v16]);
      H.Call('Scheduler.InitSignal',[v13]);
      v9.V.Put(Num(0));
      v10.V.Put(Num(0));
      H.Call('Scheduler.InitGate',[v17]);
      H.Call('Scheduler.InitSignal',[v14]);
      v18.V.Put(Num(1));
      H.Call('Scheduler.InitSignal',[v15]);
      v79.V.Put(Num(0));
      tmp83 := ArcBinary('-',v4,Num(3)).V.N;
      tmp84 := Num(1).V.N;
      while InLoop(v79,tmp83,tmp84) do begin
        ExCheckpoint;
        H.Call('Scheduler.Send',[v14]);
        Advance(v79,tmp84);
      end;
      v6.V.Put(AddRange(AddRange(Scalar('BITSET'),v25,nil),v27,nil));
      v22.V.Put(Bool(False));
      p51([v34,AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil),Num(2),nil),Num(1),nil)]);
      p51([v35,Num(13)]);
      p51([v35,Num(0)]);
      p51([v32,Scalar('BITSET')]);
      p51([v32,Scalar('BITSET')]);
      p51([v32,Scalar('BITSET')]);
      p51([v32,Scalar('BITSET')]);
      p51([v32,AddRange(Scalar('BITSET'),Num(6),nil)]);
      p51([v32,ArcBinary('+',ArcBinary('+',v40,v48),v44)]);
      v36.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(1),nil),Num(0),nil));
      p51([v32,v36]);
      if H.Call('Scheduler.InsertAction',[Callback(@p54)]).V.Truth then begin
        Builtin('HALT',[Num(1)]);
      end;
    end;
    function p85(const A: array of ICell): ICell; { DrvCFE }
    var
      v86: ICell;
      v87: ICell;
      v88: ICell;
      v89: ICell;
      v90: ICell;
      v91: ICell;
      v92: ICell;
      tmp93: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v86:=A[0].V.Clone;
      v87:=A[1].V.Clone;
      v88:=A[2].V.Clone;
      v89:=Scalar('ADDRESS');
      v90:=Scalar('INTEGER');
      v91:=Scalar('INTEGER');
      v92:=Scalar('BOOLEAN');
      tmp93 := v87.V.Clone;
      if Matches(tmp93,Num(0),nil) then begin
        StoreValue(v88.V.Deref,Num(0));
      end else
      if Matches(tmp93,Num(1),nil) then begin
        if ArcBinary('#',v88,Scalar('ADDRESS')).V.Truth then begin
          v89.V.Put(v88);
          StoreValue(v89.V.Deref,v21);
        end;
      end else
      if Matches(tmp93,Num(4),nil) then begin
        v20.V.Put(Scalar('ADDRESS'));
        if ArcBinary('#',v88,Scalar('ADDRESS')).V.Truth then begin
          v89.V.Put(v88);
          StoreValue(v89.V.Deref,v21);
        end;
        p78([]);
      end else
      if Matches(tmp93,Num(8),nil) then begin
        v92.V.Put(p64([Num(0),Num(0),v88,Num(1)]));
      end else
      if Matches(tmp93,Num(9),nil) then begin
        v92.V.Put(p72([Num(0),Num(0),Builtin('ADR',[v88]),Num(1)]));
      end else
      if Matches(tmp93,Num(19),nil) then begin
        H.Call('Scheduler.EnterGate',[v16]);
        H.Call('Scheduler.InitSignal',[v15]);
        H.Call('Scheduler.Wait',[v15]);
        H.Call('Scheduler.ExitGate',[v16]);
      end else
      if Matches(tmp93,Num(21),nil) then begin
        Builtin('INCL',[v6,CastTo(Scalar('INTEGER'),v88.V.Deref)]);
      end else
      if Matches(tmp93,Num(22),nil) then begin
        Builtin('EXCL',[v6,CastTo(Scalar('INTEGER'),v88.V.Deref)]);
        if ArcBinary('=',CastTo(Scalar('INTEGER'),v88.V.Deref),v25).V.Truth then begin
          Builtin('EXCL',[v6,v26]);
        end;
      end else
      if Matches(tmp93,Num(23),nil) then begin
        H.Call('Scheduler.EnterGate',[v16]);
        v90.V.Put(ArcUnary('-',CastTo(Scalar('INTEGER'),v13)));
        if ArcBinary('<',v90,Num(1)).V.Truth then begin
          v90.V.Put(Num(0));
        end;
        StoreValue(v88.V.Deref,v90);
        H.Call('Scheduler.ExitGate',[v16]);
      end else
      if Matches(tmp93,Num(28),nil) then begin
        H.Call('Scheduler.EnterGate',[v16]);
        v91.V.Put(v88.V.Deref);
        if ArcBinary('>=',CastTo(Scalar('INTEGER'),v13),Num(0)).V.Truth then begin
          StoreValue(v88.V.Deref,Num(0));
          Builtin('INC',[v88]);
          StoreValue(v88.V.Deref,Num(0));
          H.Call('Scheduler.ExitGate',[v16]);
          Exit(Bool(False).V.Clone);
        end
        else begin
          v90.V.Put(ArcUnary('-',Builtin('ORD',[CastTo(Scalar('INTEGER'),v13)])));
          StoreValue(v88.V.Deref,v90);
        end;
        Builtin('INC',[v88]);
        if ArcBinary('>',v91,v90).V.Truth then begin
          StoreValue(v88.V.Deref,Num(0));
        end
        else begin
          v91.V.Put(ArcBinary('MOD',ArcBinary('+',v7,v91),v5));
          StoreValue(v88.V.Deref,v11.V.Item(v91.V.N));
        end;
        H.Call('Scheduler.ExitGate',[v16]);
      end else
      if Matches(tmp93,Num(24),nil) then begin
        StoreValue(v88.V.Deref,v20);
      end else
      if Matches(tmp93,Num(25),nil) then begin
        v20.V.Put(v88);
      end else
      if Matches(tmp93,Num(26),nil) then begin
        StoreValue(v88.V.Deref,v18);
      end else
      if Matches(tmp93,Num(27),nil) then begin
      end else
      begin
        Exit(H.Lookup('FsPublic.NoSuchCFE').V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p94(const A: array of ICell): ICell; { parms }
    var
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v99: ICell;
      function p95(const A: array of ICell): ICell; { default }
      begin
        Result:=nil;
        CheckCount(A,0);
        v19.V.Put(Num(0));
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v96:=Scalar('ADDRESS');
      v97:=H.NewValue('Scheduler.ProcessId');
      v98:=Scalar('INTEGER');
      v99:=Scalar('INTEGER');
      v97.V.Put(H.Call('Scheduler.MyTask',[]));
      v98.V.Put(Num(0));
      v99.V.Put(Num(0));
      v96.V.Put(v97.V.Deref.V.Field('ParmLink'));
      while Bool(ArcBinary('<',v99,Builtin('HIGH',[v96.V.Deref])).V.Truth and ArcBinary('=',v96.V.Deref.V.Item(v99.V.N),TextValue(#32)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v99]);
      end;
      while Bool(Bool(Bool(ArcBinary('<',v98,Builtin('HIGH',[v21])).V.Truth and ArcBinary('<=',v99,Builtin('HIGH',[v96.V.Deref])).V.Truth).V.Truth and ArcBinary('#',v96.V.Deref.V.Item(v99.V.N),Character(0)).V.Truth).V.Truth and ArcBinary('#',v96.V.Deref.V.Item(v99.V.N),TextValue(#32)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v21.V.Item(v98.V.N).V.Put(v96.V.Deref.V.Item(v99.V.N));
        Builtin('INC',[v99]);
        Builtin('INC',[v98]);
      end;
      v21.V.Item(Num(2).V.N).V.Put(Character(0));
      v99.V.Put(H.Call('Image.PeekNum',[v96.V.Deref,v99,v19]));
      if ArcBinary('<',v99,Num(0)).V.Truth then begin
        p95([]);
        Exit;
      end;
    end;
    function p100(const A: array of ICell): ICell; { instal }
    var
      v101: ICell;
      v102: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v101:=Scalar('BOOLEAN');
      v102:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v101.V.Put(H.Call('FsDrv.IamDriver',[v21,AddRange(Scalar('BITSET'),v19,nil),H.Lookup('ww_fr.serial'),Callback(@p64),Callback(@p72),Callback(@p85)]));
      if v101.V.Truth then begin
        H.Call('FsPublic.VisFSerr',[v101,v102]);
        H.Call('osConfig.debug',[v102]);
        Builtin('HALT',[Num(1)]);
      end;
      v101.V.Put(H.Call('TTYs.IamTerminal',[v19,v21]));
      if v101.V.Truth then begin
        H.Call('FsPublic.VisFSerr',[v101,v102]);
        H.Call('osConfig.debug',[v102]);
        Builtin('HALT',[Num(1)]);
      end;
    end;
    function p103(const A: array of ICell): ICell; { stop }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Scheduler.RemoveAction',[Callback(@p54)]);
      if H.Call('FsDrv.RemDriver',[v21]).V.Truth then begin
      end;
    end;
  begin
    Result:=nil;
    v4:=Num(256);
    v5:=Num(256);
    v6:=Scalar('BITSET');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=ArcVector(Num(0),ArcBinary('-',v5,Num(1)),Scalar('CHAR'));
    v12:=ArcVector(Num(0),ArcBinary('-',v4,Num(1)),Scalar('CHAR'));
    v13:=H.NewValue('Scheduler.Signal');
    v14:=H.NewValue('Scheduler.Signal');
    v15:=H.NewValue('Scheduler.Signal');
    v16:=H.NewValue('Scheduler.Gate');
    v17:=H.NewValue('Scheduler.Gate');
    v18:=Scalar('INTEGER');
    v19:=Scalar('INTEGER');
    v20:=Scalar('ADDRESS');
    v21:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
    v22:=Scalar('BOOLEAN');
    v23:=Num(0);
    v24:=Num(1);
    v25:=Num(2);
    v26:=Num(3);
    v27:=Num(4);
    v28:=Num(5);
    v29:=Num(6);
    v30:=Num(7);
    v31:=Num(8);
    v32:=ArcBinary('<<',Num(10),Num(30));
    v33:=ArcBinary('<<',Num(8),Num(30));
    v34:=ArcBinary('<<',Num(30),Num(30));
    v35:=ArcBinary('<<',Num(24),Num(30));
    v36:=Scalar('BITSET');
    v37:=AddRange(Scalar('BITSET'),Num(0),nil);
    v38:=Scalar('BITSET');
    v39:=AddRange(Scalar('BITSET'),Num(4),nil);
    v40:=AddRange(Scalar('BITSET'),Num(1),nil);
    v41:=AddRange(Scalar('BITSET'),Num(2),nil);
    v42:=AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil);
    v43:=AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil);
    v44:=AddRange(Scalar('BITSET'),Num(3),nil);
    v45:=AddRange(Scalar('BITSET'),Num(6),nil);
    v46:=AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(3),nil);
    v47:=AddRange(Scalar('BITSET'),Num(7),nil);
    v48:=AddRange(AddRange(Scalar('BITSET'),Num(6),nil),Num(7),nil);
    v104:=H.NewValue('Scheduler.Signal');
    p94([]);
    H.Call('Resource.Final',[Callback(@p103)]);
    p100([]);
    H.Call('Scheduler.InitSignal',[v104]);
    H.Call('Scheduler.Wait',[v104]);
    if Entry='SETM' then Exit(p1(Args));
    if Entry='GETM' then Exit(p3(Args));
    if Entry='inp' then Exit(p49(Args));
    if Entry='out' then Exit(p51(Args));
    if Entry='Keyboard' then Exit(p54(Args));
    if Entry='put_char' then Exit(p60(Args));
    if Entry='DrvRd' then Exit(p64(Args));
    if Entry='DrvWr' then Exit(p72(Args));
    if Entry='InitTT' then Exit(p78(Args));
    if Entry='DrvCFE' then Exit(p85(Args));
    if Entry='parms' then Exit(p94(Args));
    if Entry='instal' then Exit(p100(Args));
    if Entry='stop' then Exit(p103(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['ASCII.CR']);
  H.Require(['ASCII.LF']);
  H.Require(['ASCII.NL']);
  H.Require(['FsDrv.IamDriver']);
  H.Require(['FsDrv.RemDriver']);
  H.Require(['FsPublic.NoSuchCFE']);
  H.Require(['FsPublic.VisFSerr']);
  H.Require(['Image.PeekNum']);
  H.Require(['Resource.Final']);
  H.Require(['Scheduler.?0']);
  H.Require(['Scheduler.?1']);
  H.Require(['Scheduler.EnterGate']);
  H.Require(['Scheduler.ExitGate']);
  H.Require(['Scheduler.Gate']);
  H.Require(['Scheduler.InitGate']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.InsertAction']);
  H.Require(['Scheduler.MyTask']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Scheduler.RemoveAction']);
  H.Require(['Scheduler.Send']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Sleep']);
  H.Require(['Scheduler.Wait']);
  H.Require(['Scheduler.Wait?1']);
  H.Require(['TTYs.IamTerminal']);
  H.Require(['osConfig.debug']);
  H.Require(['ww_fr.CODE.GETM.30891d1675']);
  H.Require(['ww_fr.CODE.SETM.f6f1f148ad']);
  H.Require(['ww_fr.CODE.inp.c9a459984f']);
  H.Require(['ww_fr.CODE.out.3bb4221452']);
  H.Require(['ww_fr.serial']);
  Result:=Main([]);
end;
end.
