unit LB7004;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { LB7004 }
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
    v50: ICell;
    v51: ICell;
    v52: ICell;
    v53: ICell;
    v54: ICell;
    v55: ICell;
    v56: ICell;
    v57: ICell;
    v58: ICell;
    v103: ICell;
    v104: ICell;
    v113: ICell;
    v114: ICell;
    function p59(const A: array of ICell): ICell; { inp? }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('LB7004.CODE.inp?.9dd6be5294',A);
    end;
    function p60(const A: array of ICell): ICell; { out! }
    var
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v61:=A[0].V.Clone;
      Result:=H.Call('LB7004.CODE.out!.41ed453fed',A);
    end;
    function p62(const A: array of ICell): ICell; { out? }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('LB7004.CODE.out?.13bca5405d',A);
    end;
    function p63(const A: array of ICell): ICell; { inp! }
    var
      v64: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v64:=A[0].V.Clone;
      Result:=H.Call('LB7004.CODE.inp!.7b1df596d9',A);
    end;
    function p65(const A: array of ICell): ICell; { WriteChar }
    var
      v66: ICell;
      v67: ICell;
      v68: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v66:=Scalar('INTEGER');
      v67:=Scalar('INTEGER');
      v68:=Scalar('INTEGER');
      H.Call('KRONOS.SETM',[ArcBinary('-',H.Call('KRONOS.GETM',[]),AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      if ArcBinary('>',v31,Num(0)).V.Truth then begin
        Builtin('DEC',[v31]);
        Exit;
      end;
      if Bool(ArcBinary('IN',v53,v23).V.Truth or ArcUnary('NOT',v32).V.Truth).V.Truth then begin
        Exit;
      end;
      v68.V.Put(p62([]));
      v67.V.Put(v36);
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',v29,v30).V.Truth then begin
          v32.V.Put(Bool(False));
          H.Call('Scheduler.Send',[v44]);
          Break;
        end;
        if ArcBinary('=',v36,v35).V.Truth then begin
          v66.V.Put(v34);
        end
        else begin
          v66.V.Put(ArcBinary('+',v36,Num(1)));
        end;
        if ArcBinary('=',v66,v68).V.Truth then begin
          v31.V.Put(Num(4));
          Break;
        end;
        StoreValue(v24.V.Deref.V.Item(v36.V.N),v33.V.Item(v29.V.N));
        Builtin('INC',[v29]);
        v36.V.Put(v66);
      end;
      if ArcBinary('#',v36,v67).V.Truth then begin
        p63([v36]);
      end;
    end;
    function p69(const A: array of ICell): ICell; { Translate }
    var
      v70: ICell;
      v71: ICell;
      tmp72: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v70:=A[0];
      v71:=Scalar('BOOLEAN');
      if ArcBinary('IN',v57,v23).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end
      else begin
        tmp72 := v70.V.Clone;
        if Matches(tmp72,Character(3),nil) then begin
          v71.V.Put(Bool(ArcBinary('IN',v55,v23).V.Truth or ArcBinary('=',v41,Scalar('ADDRESS')).V.Truth));
          if ArcUnary('NOT',v71).V.Truth then begin
            H.Call('Scheduler.Send',[v41.V.Deref]);
          end;
        end else
        if Matches(tmp72,Character(17),nil) then begin
          v71.V.Put(Bool(ArcUnary('NOT',ArcBinary('IN',v52,v23)).V.Truth or ArcUnary('NOT',ArcBinary('IN',v53,v23)).V.Truth));
          if ArcUnary('NOT',v71).V.Truth then begin
            Builtin('EXCL',[v23,v53]);
          end;
        end else
        if Matches(tmp72,Character(19),nil) then begin
          v71.V.Put(Bool(ArcUnary('NOT',ArcBinary('IN',v52,v23)).V.Truth or ArcBinary('IN',v53,v23).V.Truth));
          if ArcUnary('NOT',v71).V.Truth then begin
            Builtin('INCL',[v23,v53]);
          end;
        end else
        begin
          v71.V.Put(Bool(True));
        end;
      end;
      Exit(v71.V.Clone);
    end;
    function p73(const A: array of ICell): ICell; { ReadChar }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('=',v27,v25).V.Truth then begin
        Exit;
      end;
      H.Call('E7004.get',[]);
      if ArcBinary('=',H.Lookup('E7004.Ch'),Character(0)).V.Truth then begin
        Exit;
      end;
      if p69([H.Lookup('E7004.Ch')]).V.Truth then begin
        v28.V.Item(v26.V.N).V.Put(H.Lookup('E7004.Ch'));
        H.Call('Scheduler.Send',[v43]);
        v26.V.Put(v27);
        v27.V.Put(ArcBinary('MOD',ArcBinary('+',v27,Num(1)),v19));
      end;
      H.Lookup('E7004.Ch').V.Put(Character(0));
    end;
    function p74(const A: array of ICell): ICell; { Keyboard }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v40.V.Truth then begin
        p73([]);
      end;
      p65([]);
    end;
    function p75(const A: array of ICell): ICell; { DrvRd }
    var
      v76: ICell;
      v77: ICell;
      v78: ICell;
      v79: ICell;
      v80: ICell;
      tmp81: Integer;
      tmp82: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v76:=A[0].V.Clone;
      v77:=A[1].V.Clone;
      v78:=A[2].V.Clone;
      v79:=A[3].V.Clone;
      v80:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v48]);
      v80.V.Put(Num(0));
      tmp81 := ArcBinary('-',v79,Num(1)).V.N;
      tmp82 := Num(1).V.N;
      while InLoop(v80,tmp81,tmp82) do begin
        ExCheckpoint;
        H.Call('Scheduler.Wait?1',[v43]);
        StoreValue(v78.V.Deref.V.Item(v80.V.N),v28.V.Item(v25.V.N));
        v25.V.Put(ArcBinary('MOD',ArcBinary('+',v25,Num(1)),v19));
        H.Call('Scheduler.?0',[]);
        Advance(v80,tmp82);
      end;
      H.Call('Scheduler.ExitGate',[v48]);
      Exit(Bool(False).V.Clone);
    end;
    function p83(const A: array of ICell): ICell; { TranslateOut }
    var
      v84: ICell;
      v85: ICell;
      v86: ICell;
      v87: ICell;
      tmp88: Integer;
      tmp89: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v84:=A[0].V.Clone;
      v85:=A[1].V.Clone;
      v86:=Scalar('INTEGER');
      v87:=Scalar('CHAR');
      v29.V.Put(Num(0));
      v30.V.Put(Num(0));
      v86.V.Put(Num(0));
      tmp88 := ArcBinary('-',v85,Num(1)).V.N;
      tmp89 := Num(1).V.N;
      while InLoop(v86,tmp88,tmp89) do begin
        ExCheckpoint;
        v87.V.Put(v84.V.Deref.V.Item(v86.V.N));
        if Bool(ArcBinary('=',v87,Character(0)).V.Truth and Bool(ArcBinary('#',v30,Num(0)).V.Truth or ArcBinary('#',v85,Num(1)).V.Truth).V.Truth).V.Truth then begin
          Exit;
        end;
        if ArcBinary('=',v87,H.Lookup('ASCII.NL')).V.Truth then begin
          v33.V.Item(v30.V.N).V.Put(H.Lookup('ASCII.CR'));
          Builtin('INC',[v30]);
          v33.V.Item(v30.V.N).V.Put(H.Lookup('ASCII.LF'));
          Builtin('INC',[v30]);
        end
        else begin
          v33.V.Item(v30.V.N).V.Put(v87);
          Builtin('INC',[v30]);
        end;
        Advance(v86,tmp89);
      end;
    end;
    function p90(const A: array of ICell): ICell; { DrvWr }
    var
      v91: ICell;
      v92: ICell;
      v93: ICell;
      v94: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v91:=A[0].V.Clone;
      v92:=A[1].V.Clone;
      v93:=A[2].V.Clone;
      v94:=A[3].V.Clone;
      if Bool(ArcUnary('NOT',v40).V.Truth or ArcBinary('=',v94,Num(0)).V.Truth).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      H.Call('Scheduler.Wait?1',[v44]);
      p83([v93,v94]);
      v32.V.Put(Bool(True));
      p65([]);
      H.Call('Scheduler.?0',[]);
      Exit(Bool(False).V.Clone);
    end;
    function p95(const A: array of ICell): ICell; { Word16 }
    var
      v96: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v96:=A[0].V.Clone;
      Exit(ArcBinary('+',CastTo(Scalar('INTEGER'),v24.V.Deref.V.Item(v96.V.N)),ArcBinary('*',Num(256),CastTo(Scalar('INTEGER'),v24.V.Deref.V.Item(ArcBinary('+',v96,Num(1)).V.N)))).V.Clone);
    end;
    function p97(const A: array of ICell): ICell; { WordBCB }
    var
      v98: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v98:=A[0].V.Clone;
      Exit(ArcBinary('+',CastTo(Scalar('INTEGER'),v22.V.Deref.V.Item(v98.V.N)),ArcBinary('*',Num(256),CastTo(Scalar('INTEGER'),v22.V.Deref.V.Item(ArcBinary('+',v98,Num(1)).V.N)))).V.Clone);
    end;
    function p99(const A: array of ICell): ICell; { InitTT }
    var
      v100: ICell;
      v101: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v100:=Scalar('INTEGER');
      v101:=Scalar('INTEGER');
      v101.V.Put(Num(9));
      v24.V.Put(CastTo(Scalar('ADDRESS'),Num(770048)));
      v100.V.Put(ArcBinary('+',Num(32784),ArcBinary('*',Num(4),v101)));
      if Bool(ArcBinary('#',v24.V.Deref.V.Item(ArcBinary('+',v100,Num(2)).V.N),Character(1)).V.Truth and ArcBinary('#',v24.V.Deref.V.Item(ArcBinary('+',v100,Num(2)).V.N),Character(2)).V.Truth).V.Truth then begin
        Exit;
      end;
      v20.V.Put(ArcBinary('+',p95([v100]),Num(3080192)));
      v21.V.Put(ArcBinary('+',v20,Num(12)));
      v22.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('DIV',v20,Num(4))));
      v34.V.Put(p97([v13]));
      v37.V.Put(p97([v6]));
      v35.V.Put(p97([v14]));
      v38.V.Put(p97([v7]));
      v36.V.Put(p97([v10]));
      v39.V.Put(p97([v4]));
      v23.V.Put(AddRange(Scalar('BITSET'),v52,nil));
      v25.V.Put(Num(0));
      v26.V.Put(Num(0));
      H.Call('Scheduler.InitSignal',[v43]);
      v27.V.Put(Num(1));
      v29.V.Put(Num(0));
      v30.V.Put(Num(0));
      H.Call('Scheduler.InitSignal',[v44]);
      H.Call('Scheduler.Send',[v44]);
      v32.V.Put(Bool(False));
      v31.V.Put(Num(0));
      if H.Call('Scheduler.InsertAction',[Callback(@p74)]).V.Truth then begin
        Exit;
      end;
      v40.V.Put(Bool(True));
    end;
    function p102(const A: array of ICell): ICell; { ClearTT }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Scheduler.EnterGate',[v48]);
      v40.V.Put(Bool(False));
      v25.V.Put(Num(0));
      v26.V.Put(Num(0));
      H.Call('Scheduler.InitSignal',[v43]);
      H.Call('Scheduler.RemoveAction',[Callback(@p74)]);
      v41.V.Put(Scalar('ADDRESS'));
      H.Call('Scheduler.ExitGate',[v48]);
    end;
    function p105(const A: array of ICell): ICell; { DrvCFE }
    var
      v106: ICell;
      v107: ICell;
      v108: ICell;
      v109: ICell;
      v110: ICell;
      v111: ICell;
      tmp112: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v106:=A[0].V.Clone;
      v107:=A[1].V.Clone;
      v108:=A[2].V.Clone;
      v109:=Scalar('ADDRESS');
      v110:=Scalar('INTEGER');
      v111:=Scalar('INTEGER');
      tmp112 := v107.V.Clone;
      if Matches(tmp112,Num(0),nil) then begin
        StoreValue(v108.V.Deref,Num(0));
      end else
      if Matches(tmp112,Num(4),nil) then begin
        p99([]);
      end else
      if Matches(tmp112,Num(8),nil) then begin
        Exit(p75([Num(0),Num(0),v108,Num(1)]).V.Clone);
      end else
      if Matches(tmp112,Num(9),nil) then begin
        Exit(p90([Num(0),Num(0),Builtin('ADR',[v108]),Num(1)]).V.Clone);
      end else
      if Matches(tmp112,Num(10),nil) then begin
        p102([]);
      end else
      if Matches(tmp112,Num(11),nil) then begin
        StoreValue(v108.V.Deref,v103);
        Builtin('INC',[v108]);
        StoreValue(v108.V.Deref,v104);
      end else
      if Matches(tmp112,Num(21),nil) then begin
        Builtin('INCL',[v23,CastTo(Scalar('INTEGER'),v108.V.Deref)]);
      end else
      if Matches(tmp112,Num(22),nil) then begin
        Builtin('EXCL',[v23,CastTo(Scalar('INTEGER'),v108.V.Deref)]);
        if ArcBinary('=',v108.V.Deref,v52).V.Truth then begin
          Builtin('EXCL',[v23,v53]);
        end;
      end else
      if Matches(tmp112,Num(23),nil) then begin
        v110.V.Put(CastTo(Scalar('INTEGER'),v43));
        if ArcBinary('>',v110,Num(0)).V.Truth then begin
          StoreValue(v108.V.Deref,Num(0));
        end
        else begin
          StoreValue(v108.V.Deref,ArcUnary('-',v110));
        end;
      end else
      if Matches(tmp112,Num(24),nil) then begin
        StoreValue(v108.V.Deref,v41);
      end else
      if Matches(tmp112,Num(25),nil) then begin
        v41.V.Put(v108);
      end else
      if Matches(tmp112,Num(26),nil) then begin
        StoreValue(v108.V.Deref,v46);
      end else
      if Matches(tmp112,Num(27),nil) then begin
        v46.V.Put(v108.V.Deref);
      end else
      if Matches(tmp112,Num(28),nil) then begin
        H.Call('Scheduler.EnterGate',[v48]);
        v110.V.Put(v108.V.Deref);
        if ArcBinary('>',CastTo(Scalar('INTEGER'),v43),Num(0)).V.Truth then begin
          StoreValue(v108.V.Deref,Num(0));
          Builtin('INC',[v108]);
          StoreValue(v108.V.Deref,Num(0));
          H.Call('Scheduler.ExitGate',[v48]);
          Exit(Bool(False).V.Clone);
        end
        else begin
          StoreValue(v108.V.Deref,ArcUnary('-',Builtin('ORD',[v43])));
          v111.V.Put(v108.V.Deref);
        end;
        Builtin('INC',[v108]);
        if ArcBinary('>',v110,v111).V.Truth then begin
          StoreValue(v108.V.Deref,Num(0));
        end
        else begin
          v110.V.Put(ArcBinary('MOD',ArcBinary('+',v25,v110),v19));
          StoreValue(v108.V.Deref,v28.V.Item(v110.V.N));
        end;
        H.Call('Scheduler.ExitGate',[v48]);
      end else
      begin
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Num(0);
    v2:=Num(1);
    v3:=Num(2);
    v4:=Num(4);
    v5:=Num(6);
    v6:=Num(8);
    v7:=Num(10);
    v8:=Num(12);
    v9:=Num(13);
    v10:=Num(14);
    v11:=Num(16);
    v12:=Num(18);
    v13:=Num(20);
    v14:=Num(22);
    v15:=Num(0);
    v16:=Num(1);
    v17:=Num(2);
    v18:=TextValue(#198#201#211#215#213#193#208#210#219#207#204#196#216#212#221#218#202#203#217#197#199#205#195#222#206#209);
    v19:=Num(512);
    v20:=Scalar('ADDRESS');
    v21:=Scalar('ADDRESS');
    v22:=Scalar('ADDRESS');
    v23:=Scalar('BITSET');
    v24:=Scalar('ADDRESS');
    v25:=Scalar('INTEGER');
    v26:=Scalar('INTEGER');
    v27:=Scalar('INTEGER');
    v28:=ArcVector(Num(0),ArcBinary('-',v19,Num(1)),Scalar('CHAR'));
    v29:=Scalar('INTEGER');
    v30:=Scalar('INTEGER');
    v31:=Scalar('INTEGER');
    v32:=Scalar('BOOLEAN');
    v33:=ArcVector(Num(0),ArcBinary('-',ArcBinary('*',Num(4096),Num(2)),Num(1)),Scalar('CHAR'));
    v34:=Scalar('INTEGER');
    v35:=Scalar('INTEGER');
    v36:=Scalar('INTEGER');
    v37:=Scalar('INTEGER');
    v38:=Scalar('INTEGER');
    v39:=Scalar('INTEGER');
    v40:=Scalar('BOOLEAN');
    v41:=Scalar('ADDRESS');
    v42:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
    v43:=H.NewValue('Scheduler.Signal');
    v44:=H.NewValue('Scheduler.Signal');
    v45:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
    v46:=Scalar('INTEGER');
    v47:=Scalar('INTEGER');
    v48:=H.NewValue('Scheduler.Gate');
    v49:=Scalar('BOOLEAN');
    v50:=Num(0);
    v51:=Num(1);
    v52:=Num(2);
    v53:=Num(3);
    v54:=Num(4);
    v55:=Num(5);
    v56:=Num(6);
    v57:=Num(7);
    v58:=Num(8);
    v103:=Scalar('ADDRESS');
    v104:=Scalar('INTEGER');
    v113:=H.NewValue('Scheduler.ProcessId');
    v114:=Scalar('ADDRESS');
    v46.V.Put(Num(2));
    v40.V.Put(Bool(False));
    H.Call('Scheduler.InitGate',[v48]);
    H.Call('Scheduler.InitSignal',[v43]);
    H.Call('Scheduler.InitSignal',[v44]);
    v41.V.Put(Scalar('ADDRESS'));
    v113.V.Put(H.Call('Scheduler.MyTask',[]));
    v103.V.Put(v113.V.Deref.V.Field('MemStart'));
    v104.V.Put(v113.V.Deref.V.Field('MemSize'));
    v114.V.Put(v113.V.Deref.V.Field('ParmLink'));
    v47.V.Put(Num(0));
    v45.V.Put(v114.V.Deref.V.Field('Name'));
    v45.V.Item(Num(2).V.N).V.Put(Character(0));
    if H.Call('FsDrv.IamDriver',[v45,AddRange(Scalar('BITSET'),v47,nil),H.Lookup('LB7004.serial'),Callback(@p75),Callback(@p90),Callback(@p105)]).V.Truth then begin
      Builtin('HALT',[Num(1)]);
    end;
    if H.Call('TTYs.IamTerminal',[v47,v45]).V.Truth then begin
      Builtin('HALT',[Num(1)]);
    end;
    if Entry='inp?' then Exit(p59(Args));
    if Entry='out!' then Exit(p60(Args));
    if Entry='out?' then Exit(p62(Args));
    if Entry='inp!' then Exit(p63(Args));
    if Entry='WriteChar' then Exit(p65(Args));
    if Entry='Translate' then Exit(p69(Args));
    if Entry='ReadChar' then Exit(p73(Args));
    if Entry='Keyboard' then Exit(p74(Args));
    if Entry='DrvRd' then Exit(p75(Args));
    if Entry='TranslateOut' then Exit(p83(Args));
    if Entry='DrvWr' then Exit(p90(Args));
    if Entry='Word16' then Exit(p95(Args));
    if Entry='WordBCB' then Exit(p97(Args));
    if Entry='InitTT' then Exit(p99(Args));
    if Entry='ClearTT' then Exit(p102(Args));
    if Entry='DrvCFE' then Exit(p105(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['ASCII.CR']);
  H.Require(['ASCII.LF']);
  H.Require(['ASCII.NL']);
  H.Require(['E7004.Ch']);
  H.Require(['E7004.get']);
  H.Require(['FsDrv.IamDriver']);
  H.Require(['KRONOS.GETM']);
  H.Require(['KRONOS.SETM']);
  H.Require(['LB7004.CODE.inp!.7b1df596d9']);
  H.Require(['LB7004.CODE.inp?.9dd6be5294']);
  H.Require(['LB7004.CODE.out!.41ed453fed']);
  H.Require(['LB7004.CODE.out?.13bca5405d']);
  H.Require(['LB7004.serial']);
  H.Require(['Scheduler.?0']);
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
  H.Require(['Scheduler.Wait?1']);
  H.Require(['TTYs.IamTerminal']);
  Result:=Main([]);
end;
end.
