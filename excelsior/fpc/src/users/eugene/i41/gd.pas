unit gd;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { gd }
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
    v87: ICell;
    function p28(const A: array of ICell): ICell; { setm }
    var
      v29: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v29:=A[0].V.Clone;
      Result:=H.Call('gd.CODE.setm.f6f1f148ad',A);
    end;
    function p30(const A: array of ICell): ICell; { getm }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('gd.CODE.getm.30891d1675',A);
    end;
    function p31(const A: array of ICell): ICell; { inp }
    var
      v32: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v32:=A[0].V.Clone;
      Result:=H.Call('gd.CODE.inp.c9a459984f',A);
    end;
    function p33(const A: array of ICell): ICell; { out }
    var
      v34: ICell;
      v35: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v34:=A[0].V.Clone;
      v35:=A[1].V.Clone;
      Result:=H.Call('gd.CODE.out.3bb4221452',A);
    end;
    function p36(const A: array of ICell): ICell; { ipt_proc }
    var
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v37:=Scalar('INTEGER');
      if ArcUnary('NOT',ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p31([v21])))).V.Truth then begin
        v24.V.Item(v26.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('DIV',CastTo(Scalar('INTEGER'),p31([v21])),Num(2))));
        p33([v20,Num(14)]);
        p33([v20,Num(15)]);
        v37.V.Put(ArcBinary('MOD',ArcBinary('+',v26,Num(1)),ArcBinary('+',Builtin('HIGH',[v24]),Num(1))));
        if ArcBinary('#',v37,v25).V.Truth then begin
          v26.V.Put(v37);
        end;
        if ArcBinary('#',v27,Scalar('ADDRESS')).V.Truth then begin
          H.Call('Scheduler.Send',[v27]);
        end;
      end;
    end;
    function p38(const A: array of ICell): ICell; { read }
    var
      v39: ICell;
      v40: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v39:=Scalar('BITSET');
      v40:=Scalar('CHAR');
      v39.V.Put(p30([]));
      p28([ArcBinary('-',v39,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      if ArcBinary('=',v26,v25).V.Truth then begin
        H.Call('Scheduler.Wait',[v27]);
      end;
      p28([v39]);
      v40.V.Put(v24.V.Item(v25.V.N));
      v25.V.Put(ArcBinary('MOD',ArcBinary('+',v25,Num(1)),ArcBinary('+',Builtin('HIGH',[v24]),Num(1))));
      Exit(v40.V.Clone);
    end;
    function p41(const A: array of ICell): ICell; { put }
    var
      v42: ICell;
      v43: ICell;
      v44: ICell;
      tmp45: ICell;
      tmp46: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v42:=A[0].V.Clone;
      v43:=A[1].V.Clone;
      v44:=Scalar('INTEGER');
      tmp45 := v43.V.Clone;
      if Matches(tmp45,Num(0),nil) then begin
      end else
      if Matches(tmp45,Num(2),nil) then begin
        if ArcUnary('NOT',ArcBinary('IN',Num(2),v19)).V.Truth then begin
          v42.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[v42]),Num(128))));
          v42.V.Put(CastTo(Scalar('CHAR'),ArcBinary('/',CastTo(Scalar('BITSET'),v42),AddRange(Scalar('BITSET'),Num(5),nil))));
        end;
      end else
      raise EMxFault.Create('CASE range');
      tmp46 := v42.V.Clone;
      if Matches(tmp46,Character(15),nil) then begin
        Builtin('INCL',[v19,Num(2)]);
        Exit;
      end else
      if Matches(tmp46,Character(14),nil) then begin
        Builtin('EXCL',[v19,Num(2)]);
        Exit;
      end else
      if Matches(tmp46,Character(3),nil) then begin
        if ArcUnary('NOT',ArcBinary('IN',v16,v2)).V.Truth then begin
          if ArcBinary('#',v11,Scalar('ADDRESS')).V.Truth then begin
            H.Call('Scheduler.Send',[v11.V.Deref]);
          end;
          Exit;
        end;
      end else
      if Matches(tmp46,Character(17),nil) then begin
        if Bool(ArcBinary('IN',v15,v2).V.Truth and v13.V.Truth).V.Truth then begin
          v13.V.Put(Bool(False));
          Exit;
        end;
      end else
      if Matches(tmp46,Character(19),nil) then begin
        if Bool(ArcBinary('IN',v15,v2).V.Truth and ArcUnary('NOT',v13).V.Truth).V.Truth then begin
          v13.V.Put(Bool(True));
          Exit;
        end;
      end else
      begin
      end;
      v44.V.Put(ArcBinary('MOD',ArcBinary('+',v4,Num(1)),ArcBinary('+',Builtin('HIGH',[v5]),Num(1))));
      if ArcBinary('#',v3,v44).V.Truth then begin
        v5.V.Item(v4.V.N).V.Put(v42);
        v4.V.Put(v44);
        H.Call('Scheduler.Send',[v8]);
      end;
    end;
    function p47(const A: array of ICell): ICell; { ipt_procKB }
    var
      v48: ICell;
      tmp49: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v48:=Scalar('CHAR');
      while True do begin
        ExCheckpoint;
        v48.V.Put(p38([]));
        tmp49 := CastTo(Scalar('INTEGER'),v48).V.Clone;
        if Matches(tmp49,Num(12),nil) then begin
          p41([Character(134),Num(0)]);
        end else
        if Matches(tmp49,Num(31),nil) then begin
          p41([Character(133),Num(0)]);
        end else
        if Matches(tmp49,Num(11),nil) then begin
          p41([Character(142),Num(0)]);
        end else
        if Matches(tmp49,Num(28),nil) then begin
          p41([Character(129),Num(0)]);
        end else
        if Matches(tmp49,Num(26),nil) then begin
          p41([Character(132),Num(0)]);
        end else
        if Matches(tmp49,Num(29),nil) then begin
          p41([Character(130),Num(0)]);
        end else
        if Matches(tmp49,Num(25),nil) then begin
          p41([Character(131),Num(0)]);
        end else
        if Matches(tmp49,Num(8),nil) then begin
          p41([Character(144),Num(0)]);
        end else
        if Matches(tmp49,Num(2),nil) then begin
          p41([Character(146),Num(0)]);
        end else
        if Matches(tmp49,Num(19),nil) then begin
          p41([Character(148),Num(0)]);
        end else
        if Matches(tmp49,Num(20),nil) then begin
          p41([Character(127),Num(0)]);
        end else
        if Matches(tmp49,Num(22),nil) then begin
          p41([Character(143),Num(0)]);
        end else
        if Matches(tmp49,Num(18),nil) then begin
          p41([Character(153),Num(0)]);
        end else
        if Matches(tmp49,Num(16),nil) then begin
          p41([Character(154),Num(0)]);
        end else
        if Matches(tmp49,Num(1),nil) then begin
          p41([Character(155),Num(0)]);
        end else
        if Matches(tmp49,Num(30),nil) then begin
          p41([Character(156),Num(0)]);
        end else
        if Matches(tmp49,Num(17),nil) then begin
          p41([Character(157),Num(0)]);
        end else
        if Matches(tmp49,Num(27),nil) then begin
          p41([Character(27),Num(0)]);
        end else
        if Matches(tmp49,Num(21),nil) then begin
          p41([Character(136),Num(0)]);
        end else
        if Matches(tmp49,Num(10),nil) then begin
          p41([Character(10),Num(0)]);
        end else
        if Matches(tmp49,Num(24),nil) then begin
          p41([Character(137),Num(0)]);
        end else
        if Matches(tmp49,Num(127),nil) then begin
          p41([Character(8),Num(0)]);
        end else
        begin
          if ArcBinary('>=',v48,Character(64)).V.Truth then begin
            p41([v48,Num(2)]);
          end
          else begin
            p41([v48,Num(0)]);
          end;
        end;
      end;
    end;
    function p50(const A: array of ICell): ICell; { DrvRd }
    var
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      tmp56: Integer;
      tmp57: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v51:=A[0].V.Clone;
      v52:=A[1].V.Clone;
      v53:=A[2].V.Clone;
      v54:=A[3].V.Clone;
      v55:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v6]);
      v55.V.Put(Num(0));
      tmp56 := ArcBinary('-',v54,Num(1)).V.N;
      tmp57 := Num(1).V.N;
      while InLoop(v55,tmp56,tmp57) do begin
        ExCheckpoint;
        H.Call('Scheduler.Wait?1',[v8]);
        StoreValue(v53.V.Deref.V.Item(v55.V.N),v5.V.Item(v3.V.N));
        v3.V.Put(ArcBinary('MOD',ArcBinary('+',v3,Num(1)),ArcBinary('+',Builtin('HIGH',[v5]),Num(1))));
        H.Call('Scheduler.?0',[]);
        Advance(v55,tmp57);
      end;
      H.Call('Scheduler.ExitGate',[v6]);
      Exit(Bool(False).V.Clone);
    end;
    function p58(const A: array of ICell): ICell; { DrvWr }
    var
      v59: ICell;
      v60: ICell;
      v61: ICell;
      v62: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v59:=A[0].V.Clone;
      v60:=A[1].V.Clone;
      v61:=A[2].V.Clone;
      v62:=A[3].V.Clone;
      H.Call('Scheduler.EnterGate',[v7]);
      H.Call('Scheduler.?1',[]);
      while v13.V.Truth do begin
        ExCheckpoint;
        H.Call('Scheduler.Sleep',[]);
      end;
      H.Call('SCR_GD.write',[v61.V.Deref,v62]);
      H.Call('Scheduler.ExitGate',[v7]);
      H.Call('Scheduler.?0',[]);
      Exit(Bool(False).V.Clone);
    end;
    function p63(const A: array of ICell): ICell; { finish }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Scheduler.RemoveAction',[Callback(@p36)]);
      if H.Call('FsDrv.RemDriver',[v12]).V.Truth then begin
      end;
      if ArcBinary('=',H.Call('Scheduler.KillProcess',[v14.V.Deref.V.Field('pp')]),Num(0)).V.Truth then begin
      end;
    end;
    function p64(const A: array of ICell): ICell; { InitTT }
    var
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      v69: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v65:=Scalar('INTEGER');
      v66:=Scalar('INTEGER');
      v67:=Scalar('BOOLEAN');
      v68:=Scalar('ADDRESS');
      v69:=Scalar('BITSET');
      H.Call('Scheduler.InitSignal',[v27]);
      v25.V.Put(Num(0));
      v26.V.Put(Num(0));
      p33([v20,Num(15)]);
      if H.Call('Scheduler.InsertAction',[Callback(@p36)]).V.Truth then begin
        Builtin('HALT',[Num(1)]);
      end;
      v3.V.Put(Num(0));
      v4.V.Put(Num(0));
      H.Call('Scheduler.InitGate',[v6]);
      H.Call('Scheduler.InitSignal',[v8]);
      v11.V.Put(Scalar('ADDRESS'));
      v2.V.Put(AddRange(Scalar('BITSET'),v15,nil));
      v13.V.Put(Bool(False));
      v19.V.Put(AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(3),nil));
      v14.V.Put(H.Call('Scheduler.MakeProcess',[Callback(@p47),Builtin('ADR',[v9]),Builtin('SIZE',[v9])]));
      H.Call('Scheduler.Start',[v14]);
      H.Call('Resource.Final',[Callback(@p63)]);
    end;
    function p70(const A: array of ICell): ICell; { DrvCFE }
    var
      v71: ICell;
      v72: ICell;
      v73: ICell;
      v74: ICell;
      v75: ICell;
      v76: ICell;
      tmp77: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v71:=A[0].V.Clone;
      v72:=A[1].V.Clone;
      v73:=A[2].V.Clone;
      v74:=Scalar('INTEGER');
      v75:=Scalar('INTEGER');
      v76:=Scalar('BITSET');
      tmp77 := v72.V.Clone;
      if Matches(tmp77,Num(4),nil) then begin
        p64([]);
      end else
      if Matches(tmp77,Num(8),nil) then begin
        if p50([Num(0),Num(0),v73,Num(1)]).V.Truth then begin
        end;
      end else
      if Matches(tmp77,Num(9),nil) then begin
        if p58([Num(0),Num(0),Builtin('ADR',[v73]),Num(1)]).V.Truth then begin
        end;
      end else
      if Matches(tmp77,Num(10),nil) then begin
      end else
      if Matches(tmp77,Num(19),nil) then begin
        H.Call('Scheduler.EnterGate',[v6]);
        H.Call('Scheduler.Wait?1',[v8]);
        H.Call('Scheduler.Send',[v8]);
        H.Call('Scheduler.?0',[]);
        H.Call('Scheduler.ExitGate',[v6]);
      end else
      if Matches(tmp77,Num(21),nil) then begin
        Builtin('INCL',[v2,CastTo(Scalar('INTEGER'),v73.V.Deref)]);
      end else
      if Matches(tmp77,Num(22),nil) then begin
        Builtin('EXCL',[v2,CastTo(Scalar('INTEGER'),v73.V.Deref)]);
        if ArcBinary('=',v73.V.Deref,v15).V.Truth then begin
          v13.V.Put(Bool(False));
        end;
      end else
      if Matches(tmp77,Num(23),nil) then begin
        H.Call('Scheduler.EnterGate',[v6]);
        if ArcBinary('>',CastTo(Scalar('INTEGER'),v8),Num(0)).V.Truth then begin
          StoreValue(v73.V.Deref,Num(0));
        end
        else begin
          StoreValue(v73.V.Deref,ArcUnary('-',CastTo(Scalar('INTEGER'),v8)));
        end;
        H.Call('Scheduler.ExitGate',[v6]);
      end else
      if Matches(tmp77,Num(28),nil) then begin
        H.Call('Scheduler.EnterGate',[v6]);
        v75.V.Put(v73.V.Deref);
        if ArcBinary('>',CastTo(Scalar('INTEGER'),v8),Num(0)).V.Truth then begin
          StoreValue(v73.V.Deref,Num(0));
          Builtin('INC',[v73]);
          StoreValue(v73.V.Deref,Num(0));
          H.Call('Scheduler.ExitGate',[v6]);
          Exit(Bool(False).V.Clone);
        end
        else begin
          StoreValue(v73.V.Deref,ArcUnary('-',CastTo(Scalar('INTEGER'),v8)));
          v74.V.Put(v73.V.Deref);
        end;
        Builtin('INC',[v73]);
        if ArcBinary('>',v75,v74).V.Truth then begin
          StoreValue(v73.V.Deref,Num(0));
        end
        else begin
          v75.V.Put(ArcBinary('MOD',ArcBinary('+',v3,v75),ArcBinary('+',Builtin('HIGH',[v5]),Num(1))));
          StoreValue(v73.V.Deref,v5.V.Item(v75.V.N));
        end;
        H.Call('Scheduler.ExitGate',[v6]);
      end else
      if Matches(tmp77,Num(24),nil) then begin
        StoreValue(v73.V.Deref,v11);
      end else
      if Matches(tmp77,Num(25),nil) then begin
        v11.V.Put(v73);
      end else
      if Matches(tmp77,Num(26),nil) then begin
        StoreValue(v73.V.Deref,v1);
      end else
      if Matches(tmp77,Num(27),nil) then begin
      end else
      begin
        Exit(H.Lookup('FsPublic.NoSuchCFE').V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p78(const A: array of ICell): ICell; { help }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#103#100#58#32#101#114#114#111#114#32#105#110#32#112#97#114#97#109#101#116#101#114#115#46#92#110)]);
      Builtin('HALT',[]);
    end;
    function p79(const A: array of ICell): ICell; { parms }
    var
      v80: ICell;
      v81: ICell;
      v82: ICell;
      v83: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v80:=Scalar('ADDRESS');
      v81:=H.NewValue('Scheduler.ProcessId');
      v82:=Scalar('INTEGER');
      v83:=Scalar('INTEGER');
      v81.V.Put(H.Call('Scheduler.MyTask',[]));
      v82.V.Put(Num(0));
      v83.V.Put(Num(0));
      v80.V.Put(v81.V.Deref.V.Field('ParmLink'));
      while Bool(ArcBinary('<',v83,Builtin('HIGH',[v80.V.Deref])).V.Truth and ArcBinary('=',v80.V.Deref.V.Item(v83.V.N),TextValue(#32)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v83]);
      end;
      if ArcBinary('#',v80.V.Deref.V.Item(v83.V.N),Character(0)).V.Truth then begin
        while Bool(Bool(Bool(ArcBinary('<',v82,Builtin('HIGH',[v12])).V.Truth and ArcBinary('<=',v83,Builtin('HIGH',[v80.V.Deref])).V.Truth).V.Truth and ArcBinary('#',v80.V.Deref.V.Item(v83.V.N),Character(0)).V.Truth).V.Truth and ArcBinary('#',v80.V.Deref.V.Item(v83.V.N),TextValue(#32)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v12.V.Item(v82.V.N).V.Put(v80.V.Deref.V.Item(v83.V.N));
          Builtin('INC',[v83]);
          Builtin('INC',[v82]);
        end;
        if ArcBinary('#',v82,Num(2)).V.Truth then begin
          p78([]);
        end;
        v12.V.Item(Num(2).V.N).V.Put(Character(0));
        v83.V.Put(H.Call('Image.PeekNum',[v80.V.Deref,v83,v10]));
        if ArcBinary('<',v83,Num(0)).V.Truth then begin
          p78([]);
        end;
      end
      else begin
        v10.V.Put(Num(0));
        v12.V.Put(TextValue(#116#116));
      end;
    end;
    function p84(const A: array of ICell): ICell; { init_driver }
    var
      v85: ICell;
      v86: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v85:=Scalar('BOOLEAN');
      v86:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      H.Call('Scheduler.InitGate',[v6]);
      H.Call('Scheduler.InitGate',[v7]);
      p79([]);
      v85.V.Put(H.Call('FsDrv.IamDriver',[v12,AddRange(Scalar('BITSET'),v10,nil),H.Lookup('gd.serial'),Callback(@p50),Callback(@p58),Callback(@p70)]));
      if v85.V.Truth then begin
        H.Call('FsPublic.VisFSerr',[v85,v86]);
        H.Call('Terminal.print',[TextValue(#103#100#58#32#37#115#92#110),v86]);
        Builtin('HALT',[Num(1)]);
      end;
      v85.V.Put(H.Call('TTYs.IamTerminal',[v10,v12]));
      if v85.V.Truth then begin
        H.Call('FsPublic.VisFSerr',[v85,v86]);
        H.Call('Terminal.print',[TextValue(#103#100#58#32#37#115#92#110),v86]);
        Builtin('HALT',[Num(1)]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(2);
    v2:=Scalar('BITSET');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v6:=H.NewValue('Scheduler.Gate');
    v7:=H.NewValue('Scheduler.Gate');
    v8:=H.NewValue('Scheduler.Signal');
    v9:=ArcVector(Num(0),Num(299),Scalar('WORD'));
    v10:=Scalar('INTEGER');
    v11:=Scalar('ADDRESS');
    v12:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
    v13:=Scalar('BOOLEAN');
    v14:=H.NewValue('Scheduler.ProcessId');
    v15:=Num(2);
    v16:=Num(5);
    v17:=Num(7);
    v18:=Num(8);
    v19:=Scalar('BITSET');
    v20:=ArcBinary('<<',Num(70),Num(30));
    v21:=ArcBinary('<<',Num(64),Num(30));
    v22:=ArcBinary('<<',Num(66),Num(30));
    v23:=ArcBinary('<<',Num(68),Num(30));
    v24:=ArcVector(Num(0),Num(99),Scalar('CHAR'));
    v25:=Scalar('INTEGER');
    v26:=Scalar('INTEGER');
    v27:=H.NewValue('Scheduler.Signal');
    v87:=H.NewValue('Scheduler.Signal');
    p84([]);
    H.Call('Scheduler.InitSignal',[v87]);
    H.Call('Scheduler.Wait',[v87]);
    if Entry='setm' then Exit(p28(Args));
    if Entry='getm' then Exit(p30(Args));
    if Entry='inp' then Exit(p31(Args));
    if Entry='out' then Exit(p33(Args));
    if Entry='ipt_proc' then Exit(p36(Args));
    if Entry='read' then Exit(p38(Args));
    if Entry='put' then Exit(p41(Args));
    if Entry='ipt_procKB' then Exit(p47(Args));
    if Entry='DrvRd' then Exit(p50(Args));
    if Entry='DrvWr' then Exit(p58(Args));
    if Entry='finish' then Exit(p63(Args));
    if Entry='InitTT' then Exit(p64(Args));
    if Entry='DrvCFE' then Exit(p70(Args));
    if Entry='help' then Exit(p78(Args));
    if Entry='parms' then Exit(p79(Args));
    if Entry='init_driver' then Exit(p84(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['FsDrv.IamDriver']);
  H.Require(['FsDrv.RemDriver']);
  H.Require(['FsPublic.NoSuchCFE']);
  H.Require(['FsPublic.VisFSerr']);
  H.Require(['Image.PeekNum']);
  H.Require(['Resource.Final']);
  H.Require(['SCR_GD.write']);
  H.Require(['Scheduler.?0']);
  H.Require(['Scheduler.?1']);
  H.Require(['Scheduler.EnterGate']);
  H.Require(['Scheduler.ExitGate']);
  H.Require(['Scheduler.Gate']);
  H.Require(['Scheduler.InitGate']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.InsertAction']);
  H.Require(['Scheduler.KillProcess']);
  H.Require(['Scheduler.MakeProcess']);
  H.Require(['Scheduler.MyTask']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Scheduler.RemoveAction']);
  H.Require(['Scheduler.Send']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Sleep']);
  H.Require(['Scheduler.Start']);
  H.Require(['Scheduler.Wait']);
  H.Require(['Scheduler.Wait?1']);
  H.Require(['TTYs.IamTerminal']);
  H.Require(['Terminal.print']);
  H.Require(['gd.CODE.getm.30891d1675']);
  H.Require(['gd.CODE.inp.c9a459984f']);
  H.Require(['gd.CODE.out.3bb4221452']);
  H.Require(['gd.CODE.setm.f6f1f148ad']);
  H.Require(['gd.serial']);
  Result:=Main([]);
end;
end.
