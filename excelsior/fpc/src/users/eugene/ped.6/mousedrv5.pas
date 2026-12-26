unit mousedrv5;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { MouseDrv }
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
    v28: ICell;
    v56: ICell;
    v57: ICell;
    v58: ICell;
    v59: ICell;
    v60: ICell;
    v61: ICell;
    function p18(const A: array of ICell): ICell; { di }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('MouseDrv.CODE.di.129ff6da8d',A);
    end;
    function p19(const A: array of ICell): ICell; { ei }
    var
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v20:=A[0].V.Clone;
      Result:=H.Call('MouseDrv.CODE.ei.0b9ad13b44',A);
    end;
    function p21(const A: array of ICell): ICell; { channel }
    var
      v22: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v22:=A[0].V.Clone;
      H.Call('SIOmBUS.init',[v22]);
      H.Call('SIOmBUS.no_xon_xoff',[]);
    end;
    function p23(const A: array of ICell): ICell; { put }
    var
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v24:=A[0].V.Clone;
      v25:=A[1].V.Clone;
      v26:=A[2].V.Clone;
      v27:=Scalar('BITSET');
      v27.V.Put(p18([]));
      if ArcBinary('#',v7.V.Field('queue'),H.Call('osKernel.QUEUE',[Scalar('ADDRESS')])).V.Truth then begin
        H.Call('osKernel.send',[v7]);
      end;
      if ArcBinary('#',v14,v5).V.Truth then begin
        v13.V.Put(v6);
        v6.V.Put(v14);
        v14.V.Put(ArcBinary('MOD',ArcBinary('+',v14,Num(1)),v1));
        v4.V.Item(v13.V.N).V.Field('dx').V.Put(v24);
        v4.V.Item(v13.V.N).V.Field('dy').V.Put(v25);
        v4.V.Item(v13.V.N).V.Field('ch').V.Put(v26);
        v15.V.Put(Bool(ArcBinary('=',v26,Character(0)).V.Truth and ArcBinary('#',v13,v5).V.Truth));
      end;
      p19([v27]);
    end;
    function p29(const A: array of ICell): ICell; { read }
    var
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
      tmp37: ICell;
      tmp38: Integer;
      tmp39: Integer;
      tmp40: ICell;
      tmp41: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v30:=Scalar('INTEGER');
      v31:=Scalar('INTEGER');
      v32:=Scalar('INTEGER');
      v33:=Scalar('INTEGER');
      v34:=Scalar('CHAR');
      v35:=Scalar('BITSET');
      v36:=Scalar('INTEGER');
      v30.V.Put(Num(0));
      v31.V.Put(ArcBinary('+',Builtin('HIGH',[v28]),Num(1)));
      v32.V.Put(Num(0));
      v33.V.Put(Num(0));
      v35.V.Put(ArcBinary('/',v3,AddRange(Scalar('BITSET'),Num(0),Num(2))));
      H.Call('SIOmBUS.read',[v28,v30,v31]);
      v31.V.Put(v30);
      v30.V.Put(Num(0));
      while ArcBinary('<',v30,v31).V.Truth do begin
        ExCheckpoint;
        v34.V.Put(v28.V.Item(v30.V.N));
        Builtin('INC',[v30]);
        tmp37 := v12.V.Clone;
        if Matches(tmp37,Num(0),nil) then begin
          if Bool(ArcBinary('>=',v34,Character(128)).V.Truth and ArcBinary('<=',v34,Character(135)).V.Truth).V.Truth then begin
            v35.V.Put(ArcBinary('*',CastTo(Scalar('BITSET'),v34),AddRange(Scalar('BITSET'),Num(0),Num(2))));
          end
          else begin
            v12.V.Put(ArcUnary('-',Num(1)));
          end;
        end else
        if Matches(tmp37,Num(1),nil) or Matches(tmp37,Num(3),nil) then begin
          if ArcBinary('<',v34,Character(128)).V.Truth then begin
            Builtin('INC',[v32,Builtin('ORD',[v34])]);
          end
          else begin
            Builtin('DEC',[v32,ArcBinary('-',Num(256),Builtin('ORD',[v34]))]);
          end;
        end else
        if Matches(tmp37,Num(2),nil) or Matches(tmp37,Num(4),nil) then begin
          if ArcBinary('<',v34,Character(128)).V.Truth then begin
            Builtin('INC',[v33,Builtin('ORD',[v34])]);
          end
          else begin
            Builtin('DEC',[v33,ArcBinary('-',Num(256),Builtin('ORD',[v34]))]);
          end;
        end else
        raise EMxFault.Create('CASE range');
        v12.V.Put(ArcBinary('MOD',ArcBinary('+',v12,Num(1)),Num(5)));
      end;
      if Bool(ArcBinary('#',v32,Num(0)).V.Truth or ArcBinary('#',v33,Num(0)).V.Truth).V.Truth then begin
        if v15.V.Truth then begin
          Builtin('INC',[v4.V.Item(v13.V.N).V.Field('dx'),v32]);
          Builtin('INC',[v4.V.Item(v13.V.N).V.Field('dy'),v33]);
        end
        else begin
          p23([v32,v33,Character(0)]);
        end;
      end;
      v35.V.Put(ArcBinary('/',v35,AddRange(Scalar('BITSET'),Num(0),Num(2))));
      if ArcBinary('#',v35,v3).V.Truth then begin
        v36.V.Put(Num(0));
        tmp38 := Num(2).V.N;
        tmp39 := Num(1).V.N;
        while InLoop(v36,tmp38,tmp39) do begin
          ExCheckpoint;
          if ArcBinary('IN',v36,ArcBinary('/',v35,v3)).V.Truth then begin
            if ArcBinary('IN',v36,v35).V.Truth then begin
              tmp40 := v36.V.Clone;
              if Matches(tmp40,Num(0),nil) then begin
                v34.V.Put(Character(150));
              end else
              if Matches(tmp40,Num(1),nil) then begin
                v34.V.Put(Character(151));
              end else
              if Matches(tmp40,Num(2),nil) then begin
                v34.V.Put(Character(141));
              end else
              raise EMxFault.Create('CASE range');
              Builtin('INCL',[v3,v36]);
            end
            else begin
              tmp41 := v36.V.Clone;
              if Matches(tmp41,Num(0),nil) then begin
                v34.V.Put(Character(158));
              end else
              if Matches(tmp41,Num(1),nil) then begin
                v34.V.Put(Character(159));
              end else
              if Matches(tmp41,Num(2),nil) then begin
                v34.V.Put(Character(149));
              end else
              raise EMxFault.Create('CASE range');
              Builtin('EXCL',[v3,v36]);
            end;
            p23([Num(0),Num(0),v34]);
          end;
          Advance(v36,tmp39);
        end;
      end;
    end;
    function p42(const A: array of ICell): ICell; { empty? }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(ArcBinary('=',v5,v6).V.Clone);
    end;
    function p43(const A: array of ICell): ICell; { first }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v44:=A[0];
      v45:=A[1];
      v46:=A[2];
      v44.V.Put(v4.V.Item(v5.V.N).V.Field('dx'));
      v45.V.Put(v4.V.Item(v5.V.N).V.Field('dy'));
      v46.V.Put(v4.V.Item(v5.V.N).V.Field('ch'));
    end;
    function p47(const A: array of ICell): ICell; { drop }
    var
      v48: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v48:=Scalar('BITSET');
      v48.V.Put(p18([]));
      Builtin('ASSERT',[ArcBinary('#',v5,v6)]);
      v5.V.Put(ArcBinary('MOD',ArcBinary('+',v5,Num(1)),v1));
      if ArcBinary('=',v5,v13).V.Truth then begin
        v15.V.Put(Bool(False));
      end;
      p19([v48]);
    end;
    function p49(const A: array of ICell): ICell; { wait }
    var
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v50:=Scalar('BITSET');
      v50.V.Put(p18([]));
      if ArcBinary('=',v5,v6).V.Truth then begin
        H.Call('osKernel.wait',[v7]);
      end;
      p19([v50]);
    end;
    function p51(const A: array of ICell): ICell; { keyboard }
    var
      v52: ICell;
      v53: ICell;
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v52:=Scalar('CHAR');
      v53:=H.NewValue('defRequest.REQUEST');
      v54:=Scalar('INTEGER');
      while True do begin
        ExCheckpoint;
        v52.V.Put(Character(0));
        v53.V.Field('op').V.Put(H.Lookup('defRequest.READ'));
        v53.V.Field('buf').V.Put(Builtin('ADR',[v52]));
        v53.V.Field('pos').V.Put(Num(0));
        v53.V.Field('len').V.Put(Num(1));
        v53.V.Field('ofs').V.Put(Num(0));
        v54.V.Put(H.Call('osFiles.doio',[v17,v53]));
        if ArcBinary('#',v54,Num(0)).V.Truth then begin
          Builtin('HALT',[v54]);
        end;
        p23([Num(0),Num(0),v52]);
      end;
    end;
    function p55(const A: array of ICell): ICell; { stop }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('osKernel.remove_action',[Callback(@p29)]);
    end;
  begin
    Result:=nil;
    v1:=Num(32);
    v2:=Scalar('INTEGER');
    v3:=Scalar('BITSET');
    v4:=ArcVector(Num(0),ArcBinary('-',v1,Num(1)),ArcRecord(['dx','dy','ch'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('CHAR')]));
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=H.NewValue('osKernel.signal_rec');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=Scalar('INTEGER');
    v12:=Scalar('INTEGER');
    v13:=Scalar('INTEGER');
    v14:=Scalar('INTEGER');
    v15:=Scalar('BOOLEAN');
    v16:=H.NewValue('osKernel.process');
    v17:=H.NewValue('osFiles.FILE');
    v28:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
    v56:=Scalar('INTEGER');
    v57:=Scalar('STRING');
    v58:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
    v59:=Scalar('INTEGER');
    v60:=Scalar('INTEGER');
    v61:=H.NewValue('osFiles.FILE');
    H.Call('tskEnv.get_str',[H.Lookup('tskEnv.key'),v57]);
    if ArcUnary('NOT',H.Lookup('tskEnv.done')).V.Truth then begin
      Builtin('HALT',[H.Lookup('tskEnv.error')]);
    end;
    Builtin('ASSERT',[ArcBinary('=',v57.V.Item(Num(0).V.N),TextValue(#47))]);
    v61.V.Put(H.Lookup('osFiles.root'));
    v59.V.Put(Num(1));
    while True do begin
      ExCheckpoint;
      v60.V.Put(Num(0));
      while Bool(ArcBinary('#',v57.V.Item(v59.V.N),TextValue(#47)).V.Truth and ArcBinary('#',v57.V.Item(v59.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v58.V.Item(v60.V.N).V.Put(v57.V.Item(v59.V.N));
        Builtin('INC',[v59]);
        Builtin('INC',[v60]);
      end;
      v58.V.Item(v60.V.N).V.Put(Character(0));
      v56.V.Put(H.Call('osFiles.open',[v61,v17,v58,Scalar('BITSET')]));
      if ArcBinary('#',v56,Num(0)).V.Truth then begin
        Builtin('HALT',[v56]);
      end;
      if ArcBinary('=',v57.V.Item(v59.V.N),Character(0)).V.Truth then begin
        Break;
      end;
      v61.V.Put(v17);
      Builtin('INC',[v59]);
    end;
    v5.V.Put(Num(0));
    v6.V.Put(Num(0));
    v12.V.Put(Num(0));
    v13.V.Put(Num(0));
    v14.V.Put(Num(1));
    v15.V.Put(Bool(False));
    H.Lookup('MouseDrv.rel').V.Put(Bool(True));
    v3.V.Put(Scalar('BITSET'));
    H.Call('osKernel.ini_signal',[v7,Scalar('BITSET'),Num(0)]);
    p21([Num(2)]);
    v56.V.Put(H.Call('osKernel.make_process',[v16,Callback(@p51),Num(300)]));
    if ArcBinary('#',v56,Num(0)).V.Truth then begin
      Builtin('HALT',[v56]);
    end;
    H.Call('osKernel.start',[v16]);
    v56.V.Put(H.Call('osKernel.final',[H.Call('osKernel.self',[]),Callback(@p55)]));
    if ArcBinary('#',v56,Num(0)).V.Truth then begin
      Builtin('HALT',[v56]);
    end;
    v56.V.Put(H.Call('osKernel.insert_action',[Callback(@p29)]));
    if ArcBinary('#',v56,Num(0)).V.Truth then begin
      Builtin('HALT',[v56]);
    end;
    if Entry='di' then Exit(p18(Args));
    if Entry='ei' then Exit(p19(Args));
    if Entry='channel' then Exit(p21(Args));
    if Entry='put' then Exit(p23(Args));
    if Entry='read' then Exit(p29(Args));
    if Entry='empty?' then Exit(p42(Args));
    if Entry='first' then Exit(p43(Args));
    if Entry='drop' then Exit(p47(Args));
    if Entry='wait' then Exit(p49(Args));
    if Entry='keyboard' then Exit(p51(Args));
    if Entry='stop' then Exit(p55(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['MouseDrv.CODE.di.129ff6da8d']);
  H.Require(['MouseDrv.CODE.ei.0b9ad13b44']);
  H.Require(['MouseDrv.rel']);
  H.Require(['SIOmBUS.init']);
  H.Require(['SIOmBUS.no_xon_xoff']);
  H.Require(['SIOmBUS.read']);
  H.Require(['defRequest.READ']);
  H.Require(['defRequest.REQUEST']);
  H.Require(['osFiles.FILE']);
  H.Require(['osFiles.doio']);
  H.Require(['osFiles.open']);
  H.Require(['osFiles.root']);
  H.Require(['osKernel.QUEUE']);
  H.Require(['osKernel.final']);
  H.Require(['osKernel.ini_signal']);
  H.Require(['osKernel.insert_action']);
  H.Require(['osKernel.make_process']);
  H.Require(['osKernel.process']);
  H.Require(['osKernel.remove_action']);
  H.Require(['osKernel.self']);
  H.Require(['osKernel.send']);
  H.Require(['osKernel.signal_rec']);
  H.Require(['osKernel.start']);
  H.Require(['osKernel.wait']);
  H.Require(['tskEnv.done']);
  H.Require(['tskEnv.error']);
  H.Require(['tskEnv.get_str']);
  H.Require(['tskEnv.key']);
  Result:=Main([]);
end;
end.
