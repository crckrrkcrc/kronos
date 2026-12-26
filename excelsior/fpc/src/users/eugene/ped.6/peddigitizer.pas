unit peddigitizer;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { pedMouse }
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
    v30: ICell;
    v31: ICell;
    v32: ICell;
    v33: ICell;
    v34: ICell;
    v35: ICell;
    v74: ICell;
    v75: ICell;
    function p14(const A: array of ICell): ICell; { inp }
    var
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v15:=A[0].V.Clone;
      Result:=H.Call('pedMouse.CODE.inp.b85a47dee8',A);
    end;
    function p16(const A: array of ICell): ICell; { out }
    var
      v17: ICell;
      v18: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v17:=A[0].V.Clone;
      v18:=A[1].V.Clone;
      Result:=H.Call('pedMouse.CODE.out.7b49b0f06f',A);
    end;
    function p19(const A: array of ICell): ICell; { setm }
    var
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v20:=A[0].V.Clone;
      Result:=H.Call('pedMouse.CODE.setm.f6f1f148ad',A);
    end;
    function p21(const A: array of ICell): ICell; { getm }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('pedMouse.CODE.getm.30891d1675',A);
    end;
    function p22(const A: array of ICell): ICell; { TRANSFER }
    var
      v23: ICell;
      v24: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v23:=A[0];
      v24:=A[1];
      Result:=H.Call('pedMouse.CODE.TRANSFER.44a41caa8b',A);
    end;
    function p25(const A: array of ICell): ICell; { put }
    var
      v26: ICell;
      v27: ICell;
      v28: ICell;
      v29: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v26:=A[0].V.Clone;
      v27:=A[1].V.Clone;
      v28:=A[2].V.Clone;
      v29:=Scalar('BITSET');
      v29.V.Put(p21([]));
      p19([ArcBinary('-',v29,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      if ArcBinary('#',v6,Scalar('ADDRESS')).V.Truth then begin
        H.Call('Scheduler.Send',[v6]);
      end;
      if ArcBinary('=',v8,v4).V.Truth then begin
        Exit;
      end;
      v7.V.Put(v5);
      v5.V.Put(v8);
      v8.V.Put(ArcBinary('MOD',ArcBinary('+',v8,Num(1)),v1));
      v2.V.Item(v7.V.N).V.Field('dx').V.Put(v26);
      v2.V.Item(v7.V.N).V.Field('dy').V.Put(v27);
      v2.V.Item(v7.V.N).V.Field('ch').V.Put(v28);
      v9.V.Put(Bool(ArcBinary('=',v28,Character(0)).V.Truth and ArcBinary('#',v7,v4).V.Truth));
      p19([v29]);
    end;
    function p36(const A: array of ICell): ICell; { read }
    var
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
      tmp49: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v37:=Scalar('CHAR');
      v38:=Scalar('INTEGER');
      v39:=Scalar('INTEGER');
      v40:=Scalar('INTEGER');
      v41:=Scalar('INTEGER');
      v42:=Scalar('INTEGER');
      v43:=Scalar('BOOLEAN');
      v44:=Scalar('BOOLEAN');
      v45:=Scalar('BOOLEAN');
      v46:=Scalar('BOOLEAN');
      v47:=Scalar('BOOLEAN');
      v48:=Scalar('BOOLEAN');
      v39.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        v37.V.Put(CastTo(Scalar('CHAR'),ArcBinary('*',CastTo(Scalar('BITSET'),p14([v30])),AddRange(Scalar('BITSET'),Num(0),Num(6)))));
        tmp49 := v39.V.Clone;
        if Matches(tmp49,Num(0),nil) then begin
          v38.V.Put(ArcBinary('-',Builtin('ORD',[v37]),Builtin('ORD',[TextValue(#48)])));
          if ArcBinary('IN',v38,AddRange(Scalar('BITSET'),Num(0),Num(4))).V.Truth then begin
            v42.V.Put(v38);
            Builtin('INC',[v39]);
          end;
        end else
        if Matches(tmp49,Num(1),nil) then begin
          if ArcBinary('=',v37,TextValue(#43)).V.Truth then begin
            v43.V.Put(Bool(False));
            v40.V.Put(Num(0));
            Builtin('INC',[v39]);
          end;
          if ArcBinary('=',v37,TextValue(#45)).V.Truth then begin
            v43.V.Put(Bool(True));
            v40.V.Put(Num(0));
            Builtin('INC',[v39]);
          end;
        end else
        if Matches(tmp49,Num(2),Num(6)) then begin
          v38.V.Put(ArcBinary('-',Builtin('ORD',[v37]),Builtin('ORD',[TextValue(#48)])));
          if ArcBinary('IN',v38,AddRange(Scalar('BITSET'),Num(0),Num(9))).V.Truth then begin
            if v43.V.Truth then begin
              v40.V.Put(ArcBinary('-',ArcBinary('*',v40,Num(10)),v38));
            end
            else begin
              v40.V.Put(ArcBinary('+',ArcBinary('*',v40,Num(10)),v38));
            end;
            Builtin('INC',[v39]);
          end
          else begin
            v39.V.Put(Num(0));
          end;
        end else
        if Matches(tmp49,Num(7),nil) then begin
          if ArcBinary('=',v37,TextValue(#43)).V.Truth then begin
            v44.V.Put(Bool(False));
            v41.V.Put(Num(0));
            Builtin('INC',[v39]);
          end;
          if ArcBinary('=',v37,TextValue(#45)).V.Truth then begin
            v44.V.Put(Bool(True));
            v41.V.Put(Num(0));
            Builtin('INC',[v39]);
          end;
        end else
        if Matches(tmp49,Num(8),Num(12)) then begin
          v38.V.Put(ArcBinary('-',Builtin('ORD',[v37]),Builtin('ORD',[TextValue(#48)])));
          if ArcBinary('IN',v38,AddRange(Scalar('BITSET'),Num(0),Num(9))).V.Truth then begin
            if v44.V.Truth then begin
              v41.V.Put(ArcBinary('-',ArcBinary('*',v41,Num(10)),v38));
            end
            else begin
              v41.V.Put(ArcBinary('+',ArcBinary('*',v41,Num(10)),v38));
            end;
            Builtin('INC',[v39]);
          end
          else begin
            v39.V.Put(Num(0));
          end;
        end else
        if Matches(tmp49,Num(13),nil) then begin
          if ArcBinary('<',v37,TextValue(#32)).V.Truth then begin
            v40.V.Put(ArcBinary('DIV',v40,Num(20)));
            v41.V.Put(ArcBinary('DIV',v41,Num(20)));
            if Bool(ArcBinary('#',v40,v12).V.Truth or ArcBinary('#',v41,v13).V.Truth).V.Truth then begin
              v47.V.Put(ArcBinary('>',ArcBinary('-',v40,v12),Num(0)));
              v48.V.Put(ArcBinary('>',ArcBinary('-',v41,v13),Num(0)));
              if Bool(ArcBinary('#',v47,v45).V.Truth and ArcBinary('<',Builtin('ABS',[ArcBinary('-',v40,v12)]),Num(2)).V.Truth).V.Truth then begin
                v40.V.Put(v12);
              end
              else begin
                v45.V.Put(v47);
              end;
              if Bool(ArcBinary('#',v48,v46).V.Truth and ArcBinary('<',Builtin('ABS',[ArcBinary('-',v41,v13)]),Num(2)).V.Truth).V.Truth then begin
                v41.V.Put(v13);
              end
              else begin
                v46.V.Put(v48);
              end;
              if Bool(ArcBinary('#',v40,v12).V.Truth or ArcBinary('#',v41,v13).V.Truth).V.Truth then begin
                if v9.V.Truth then begin
                  v2.V.Item(v7.V.N).V.Field('dx').V.Put(v40);
                  v2.V.Item(v7.V.N).V.Field('dy').V.Put(v41);
                end
                else begin
                  p25([v40,v41,Character(0)]);
                end;
                v12.V.Put(v40);
                v13.V.Put(v41);
              end;
            end;
            if ArcBinary('#',ArcBinary('=',v42,Num(4)),v3).V.Truth then begin
              v3.V.Put(ArcUnary('NOT',v3));
              if v3.V.Truth then begin
                p25([v12,v13,Character(182)]);
              end
              else begin
                p25([v12,v13,Character(183)]);
              end;
            end;
            v39.V.Put(Num(0));
          end;
        end else
        raise EMxFault.Create('CASE range');
        p16([v31,Num(0)]);
        p16([v31,Num(64)]);
        p22([v33,v34]);
      end;
    end;
    function p50(const A: array of ICell): ICell; { OnIpt }
    var
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v51:=A[0];
      v52:=A[1].V.Clone;
      v53:=A[2].V.Clone;
      v54:=Scalar('ADDRESS');
      if Bool(ArcBinary('>',v53,Num(0)).V.Truth and ArcBinary('<=',v53,Num(63)).V.Truth).V.Truth then begin
        v54.V.Put(ArcBinary('*',v53,Num(2)));
        StoreValue(v54.V.Deref,v52);
        Builtin('INC',[v54]);
        StoreValue(v54.V.Deref,Builtin('ADR',[v51]));
      end;
    end;
    function p55(const A: array of ICell): ICell; { init }
    var
      v56: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v56:=Scalar('BITSET');
      v31.V.Put(ArcBinary('DIV',Num(64856),Num(2)));
      v32.V.Put(ArcBinary('DIV',Num(216),Num(4)));
      v30.V.Put(ArcBinary('+',v31,Num(1)));
      v56.V.Put(p21([]));
      p19([ArcBinary('-',v56,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      p16([v31,Num(0)]);
      H.Call('Scheduler.new_process',[Callback(@p36),Builtin('ADR',[v35]),Builtin('SIZE',[v35]),v33]);
      p50([v34,v33,v32]);
      p16([v31,Num(64)]);
      p19([v56]);
    end;
    function p57(const A: array of ICell): ICell; { finish }
    var
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v58:=Scalar('BITSET');
      v58.V.Put(p21([]));
      p19([ArcBinary('-',v58,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      p16([v31,Num(0)]);
      if ArcBinary('=',H.Call('Scheduler.KillProcess',[v11.V.Deref.V.Field('pp')]),Num(0)).V.Truth then begin
      end;
      H.Call('Scheduler.Wait',[v10]);
      p19([v58]);
    end;
    function p59(const A: array of ICell): ICell; { empty? }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(ArcBinary('=',v4,v5).V.Clone);
    end;
    function p60(const A: array of ICell): ICell; { first }
    var
      v61: ICell;
      v62: ICell;
      v63: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v61:=A[0];
      v62:=A[1];
      v63:=A[2];
      v61.V.Put(v2.V.Item(v4.V.N).V.Field('dx'));
      v62.V.Put(v2.V.Item(v4.V.N).V.Field('dy'));
      v63.V.Put(v2.V.Item(v4.V.N).V.Field('ch'));
    end;
    function p64(const A: array of ICell): ICell; { drop }
    var
      v65: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v65:=Scalar('BITSET');
      v65.V.Put(p21([]));
      p19([ArcBinary('-',v65,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      Builtin('ASSERT',[ArcBinary('#',v4,v5)]);
      v4.V.Put(ArcBinary('MOD',ArcBinary('+',v4,Num(1)),v1));
      if ArcBinary('=',v4,v7).V.Truth then begin
        v9.V.Put(Bool(False));
      end;
      p19([v65]);
    end;
    function p66(const A: array of ICell): ICell; { wait }
    var
      v67: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v67:=Scalar('BITSET');
      v67.V.Put(p21([]));
      p19([ArcBinary('-',v67,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      if ArcBinary('=',v4,v5).V.Truth then begin
        H.Call('Scheduler.Wait',[v6]);
      end;
      p19([v67]);
    end;
    function p68(const A: array of ICell): ICell; { Read }
    var
      v69: ICell;
      v70: ICell;
      v71: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v69:=Scalar('INTEGER');
      v70:=Scalar('INTEGER');
      v71:=Scalar('CHAR');
      repeat
        ExCheckpoint;
        p66([]);
        p60([v69,v70,v71]);
        p64([]);
      until ArcBinary('#',v71,Character(0)).V.Truth;
      Exit(v71.V.Clone);
    end;
    function p72(const A: array of ICell): ICell; { keyboard }
    var
      v73: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v73:=Scalar('CHAR');
      while True do begin
        ExCheckpoint;
        v73.V.Put(H.Call('Terminal.Read',[]));
        p25([v12,v13,v73]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(32);
    v2:=ArcVector(Num(0),ArcBinary('-',v1,Num(1)),ArcRecord(['dx','dy','ch'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('CHAR')]));
    v3:=Scalar('BOOLEAN');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=H.NewValue('Scheduler.Signal');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('BOOLEAN');
    v10:=H.NewValue('Scheduler.Signal');
    v11:=H.NewValue('Scheduler.ProcessId');
    v12:=Scalar('INTEGER');
    v13:=Scalar('INTEGER');
    v30:=Scalar('INTEGER');
    v31:=Scalar('INTEGER');
    v32:=Scalar('INTEGER');
    v33:=Scalar('ADDRESS');
    v34:=Scalar('ADDRESS');
    v35:=ArcVector(Num(0),Num(149),Scalar('INTEGER'));
    v74:=ArcVector(Num(0),Num(299),Scalar('INTEGER'));
    v75:=Scalar('BITSET');
    H.Lookup('pedMouse.rel').V.Put(Bool(False));
    v12.V.Put(Num(0));
    v13.V.Put(Num(0));
    v3.V.Put(Bool(False));
    v4.V.Put(Num(0));
    v5.V.Put(Num(0));
    v7.V.Put(Num(0));
    v8.V.Put(Num(1));
    v9.V.Put(Bool(False));
    H.Call('Scheduler.InitSignal',[v6]);
    H.Call('Scheduler.InitSignal',[v10]);
    p55([]);
    v11.V.Put(H.Call('Scheduler.MakeProcess',[Callback(@p72),Builtin('ADR',[v74]),Builtin('SIZE',[v74])]));
    H.Call('Scheduler.SetHaltSignal',[v11,v10]);
    v75.V.Put(p21([]));
    p19([ArcBinary('-',v75,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
    H.Call('Scheduler.Start',[v11]);
    H.Call('Resource.Final',[Callback(@p57)]);
    p19([v75]);
    if Entry='inp' then Exit(p14(Args));
    if Entry='out' then Exit(p16(Args));
    if Entry='setm' then Exit(p19(Args));
    if Entry='getm' then Exit(p21(Args));
    if Entry='TRANSFER' then Exit(p22(Args));
    if Entry='put' then Exit(p25(Args));
    if Entry='read' then Exit(p36(Args));
    if Entry='OnIpt' then Exit(p50(Args));
    if Entry='init' then Exit(p55(Args));
    if Entry='finish' then Exit(p57(Args));
    if Entry='empty?' then Exit(p59(Args));
    if Entry='first' then Exit(p60(Args));
    if Entry='drop' then Exit(p64(Args));
    if Entry='wait' then Exit(p66(Args));
    if Entry='Read' then Exit(p68(Args));
    if Entry='keyboard' then Exit(p72(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Resource.Final']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.KillProcess']);
  H.Require(['Scheduler.MakeProcess']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Scheduler.Send']);
  H.Require(['Scheduler.SetHaltSignal']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Start']);
  H.Require(['Scheduler.Wait']);
  H.Require(['Scheduler.new_process']);
  H.Require(['Terminal.Read']);
  H.Require(['pedMouse.CODE.TRANSFER.44a41caa8b']);
  H.Require(['pedMouse.CODE.getm.30891d1675']);
  H.Require(['pedMouse.CODE.inp.b85a47dee8']);
  H.Require(['pedMouse.CODE.out.7b49b0f06f']);
  H.Require(['pedMouse.CODE.setm.f6f1f148ad']);
  H.Require(['pedMouse.rel']);
  Result:=Main([]);
end;
end.
