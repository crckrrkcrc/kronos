unit MOUSEwsi;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { MOUSEwsi }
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
    v46: ICell;
    tmp47: ICell;
    function p12(const A: array of ICell): ICell; { ready }
    var
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v13:=A[0];
      if ArcBinary('<=',v4,v5).V.Truth then begin
        v13.V.Field('len').V.Put(ArcBinary('-',v5,v4));
      end
      else begin
        v13.V.Field('len').V.Put(ArcBinary('-',ArcBinary('+',Builtin('HIGH',[v3]),Num(1)),ArcBinary('-',v4,v5)));
      end;
    end;
    function p14(const A: array of ICell): ICell; { read }
    var
      v15: ICell;
      v16: ICell;
      v17: ICell;
      v18: ICell;
      tmp19: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v15:=A[0];
      v16:=Scalar('ADDRESS');
      v17:=Scalar('BITSET');
      v18:=Scalar('INTEGER');
      tmp19:=v15;
      if Bool(Bool(ArcBinary('#',v15.V.Field('len'),ArcUnary('-',Num(1))).V.Truth or ArcBinary('#',v15.V.Field('pos'),Num(0)).V.Truth).V.Truth or ArcBinary('#',v15.V.Field('ofs'),Num(0)).V.Truth).V.Truth then begin
        v15.V.Field('res').V.Put(H.Lookup('defErrors.bad_parm'));
        Exit;
      end;
      ArcField(H,[tmp19],'res','MOUSEwsi.res').V.Put(H.Lookup('defErrors.ok'));
      v18.V.Put(H.Call('osKernel.wait_del',[ArcUnary('-',Num(1)),v6]));
      if ArcBinary('#',v18,Num(0)).V.Truth then begin
        ArcField(H,[tmp19],'res','MOUSEwsi.res').V.Put(H.Lookup('defErrors.ipted_op'));
        Exit;
      end;
      v16.V.Put(ArcField(H,[tmp19],'buf','MOUSEwsi.buf'));
      v17.V.Put(v3.V.Item(v4.V.N));
      StoreValue(v16.V.Deref.V.Field('x'),ArcBinary('-',CastTo(Scalar('INTEGER'),ArcBinary('*',v17,AddRange(Scalar('BITSET'),Num(0),Num(9)))),Num(512)));
      v17.V.Put(ArcBinary('>>',v17,Num(10)));
      StoreValue(v16.V.Deref.V.Field('y'),ArcBinary('-',CastTo(Scalar('INTEGER'),ArcBinary('*',v17,AddRange(Scalar('BITSET'),Num(0),Num(9)))),Num(512)));
      v17.V.Put(ArcBinary('>>',v17,Num(10)));
      StoreValue(v16.V.Deref.V.Field('st'),ArcBinary('*',v17,AddRange(Scalar('BITSET'),Num(0),Num(2))));
      v4.V.Put(ArcBinary('MOD',ArcBinary('+',v4,Num(1)),ArcBinary('+',Builtin('HIGH',[v3]),Num(1))));
    end;
    function p20(const A: array of ICell): ICell; { wait }
    var
      v21: ICell;
      v22: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v21:=A[0];
      v22:=Scalar('INTEGER');
      v22.V.Put(ArcBinary('DIV',ArcBinary('+',v21.V.Field('len'),Num(19)),Num(20)));
      v22.V.Put(H.Call('osKernel.wait_del',[v22,v6]));
      if ArcBinary('=',v22,Num(1)).V.Truth then begin
        v21.V.Field('res').V.Put(H.Lookup('defErrors.ipted_op'));
      end
      else
      if ArcBinary('<',v22,Num(0)).V.Truth then begin
        v21.V.Field('res').V.Put(H.Lookup('defErrors.time_out'));
      end
      else begin
        H.Call('osKernel.send',[v6]);
      end;
    end;
    function p23(const A: array of ICell): ICell; { mouse }
    var
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
      tmp28: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v24:=A[0].V.Clone;
      v25:=A[1].V.Clone;
      v26:=Scalar('ADDRESS');
      v27:=Scalar('ADDRESS');
      tmp28 := v24.V.Clone;
      if Matches(tmp28,H.Lookup('defCPD._info'),nil) then begin
        if ArcBinary('<',Builtin('HIGH',[v25]),Num(0)).V.Truth then begin
          Exit(H.Lookup('defErrors.bad_parm').V.Clone);
        end;
        v26.V.Put(v25.V.Item(Num(0).V.N));
        v27.V.Put(v26);
        StoreValue(v27.V.Deref,Builtin('ADR',[v9]));
      end else
      if Matches(tmp28,H.Lookup('defCPD._reset'),nil) then begin
      end else
      if Matches(tmp28,H.Lookup('defCPD._restore'),nil) then begin
      end else
      begin
        Exit(H.Lookup('defErrors.inv_op').V.Clone);
      end;
      Exit(H.Lookup('defErrors.ok').V.Clone);
    end;
    function p29(const A: array of ICell): ICell; { DO_IO }
    var
      v30: ICell;
      v31: ICell;
      tmp32: ICell;
      tmp33: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v30:=A[0];
      v31:=ArcVector(Num(0),Num(-1),Scalar('WORD'));
      tmp32:=v30;
      ArcField(H,[tmp32],'res','MOUSEwsi.res').V.Put(H.Lookup('defErrors.ok'));
      tmp33 := ArcBinary('MOD',ArcField(H,[tmp32],'op','MOUSEwsi.op'),Num(256)).V.Clone;
      if Matches(tmp33,H.Lookup('defRequest.NOP'),nil) then begin
      end else
      if Matches(tmp33,H.Lookup('defRequest.WAIT'),nil) then begin
        p20([v30]);
      end else
      if Matches(tmp33,H.Lookup('defRequest.READ'),nil) then begin
        p14([v30]);
      end else
      if Matches(tmp33,H.Lookup('defRequest.READY'),nil) then begin
        p12([v30]);
      end else
      if Matches(tmp33,H.Lookup('defRequest.CONTROL'),nil) then begin
        StoreValue(v31.V.Deref.V.Field('ADR'),v30.V.Field('buf'));
        StoreValue(v31.V.Deref.V.Field('HIGH'),ArcBinary('-',v30.V.Field('len'),Num(1)));
        v30.V.Field('res').V.Put(p23([ArcBinary('DIV',ArcField(H,[tmp32],'op','MOUSEwsi.op'),Num(256)),v31]));
      end else
      begin
        ArcField(H,[tmp32],'res','MOUSEwsi.res').V.Put(H.Lookup('defErrors.inv_op'));
      end;
    end;
    function p34(const A: array of ICell): ICell; { ms_driver }
    var
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
      tmp41: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v35:=Scalar('CHAR');
      v36:=Scalar('BITSET');
      v37:=Scalar('INTEGER');
      v38:=Scalar('INTEGER');
      v39:=Scalar('INTEGER');
      v40:=Scalar('INTEGER');
      v38.V.Put(ArcUnary('-',Num(1)));
      v39.V.Put(Num(0));
      v40.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        v35.V.Put(CastTo(Scalar('CHAR'),ArcBinary('*',H.Call('SIOws.get',[]),AddRange(Scalar('BITSET'),Num(0),Num(7)))));
        v38.V.Put(ArcBinary('MOD',ArcBinary('+',v38,Num(1)),Num(5)));
        tmp41 := v38.V.Clone;
        if Matches(tmp41,Num(0),nil) then begin
          if Bool(ArcBinary('>=',v35,Character(128)).V.Truth and ArcBinary('<=',v35,Character(135)).V.Truth).V.Truth then begin
            v36.V.Put(v1.V.Item(CastTo(Scalar('INTEGER'),ArcBinary('/',ArcBinary('*',CastTo(Scalar('BITSET'),v35),AddRange(Scalar('BITSET'),Num(0),Num(2))),AddRange(Scalar('BITSET'),Num(0),Num(2)))).V.N));
          end
          else begin
            v38.V.Put(ArcUnary('-',Num(1)));
          end;
        end else
        if Matches(tmp41,Num(1),nil) or Matches(tmp41,Num(3),nil) then begin
          if ArcBinary('<',v35,Character(128)).V.Truth then begin
            Builtin('INC',[v39,Builtin('ORD',[v35])]);
          end
          else begin
            Builtin('INC',[v39,ArcBinary('-',Builtin('ORD',[v35]),Num(256))]);
          end;
        end else
        if Matches(tmp41,Num(2),nil) or Matches(tmp41,Num(4),nil) then begin
          if ArcBinary('<',v35,Character(128)).V.Truth then begin
            Builtin('INC',[v40,Builtin('ORD',[v35])]);
          end
          else begin
            Builtin('INC',[v40,ArcBinary('-',Builtin('ORD',[v35]),Num(256))]);
          end;
        end else
        raise EMxFault.Create('CASE range');
        if Bool(ArcBinary('=',v38,Num(4)).V.Truth and Bool(Bool(ArcBinary('#',v39,Num(0)).V.Truth or ArcBinary('#',v40,Num(0)).V.Truth).V.Truth or ArcBinary('#',v36,v11).V.Truth).V.Truth).V.Truth then begin
          v37.V.Put(ArcBinary('MOD',ArcBinary('+',v5,Num(1)),ArcBinary('+',Builtin('HIGH',[v3]),Num(1))));
          if ArcBinary('#',v37,v4).V.Truth then begin
            v3.V.Item(v5.V.N).V.Put(ArcBinary('+',ArcBinary('+',ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('+',v39,Num(512))),AddRange(Scalar('BITSET'),Num(0),Num(9))),ArcBinary('<<',ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('+',v40,Num(512))),AddRange(Scalar('BITSET'),Num(0),Num(9))),Num(10))),ArcBinary('<<',v36,Num(20))));
            v5.V.Put(v37);
            H.Call('osKernel.send',[v6]);
            v11.V.Put(v36);
            v39.V.Put(Num(0));
            v40.V.Put(Num(0));
          end;
        end;
      end;
    end;
    function p42(const A: array of ICell): ICell; { stop }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('SIOws.stop',[]);
    end;
    function p43(const A: array of ICell): ICell; { init }
    var
      v44: ICell;
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v44:=A[0].V.Clone;
      v45:=Scalar('INTEGER');
      v4.V.Put(Num(0));
      v5.V.Put(Num(0));
      v11.V.Put(Scalar('BITSET'));
      v10.V.Put(TextValue(#109#111#117#48));
      H.Call('osKernel.ini_signal',[v6,ArcBinary('+',H.Lookup('osKernel.break'),H.Lookup('osKernel.sendup')),Num(0)]);
      v45.V.Put(H.Call('SIOws.init',[v44,v2]));
      if ArcBinary('#',v45,H.Lookup('defErrors.ok')).V.Truth then begin
        Builtin('HALT',[v45]);
      end;
      H.Call('SIOws.x_inp',[Bool(False)]);
      v10.V.Item(Num(3).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[v10.V.Item(Num(3).V.N)]),v44)));
      v45.V.Put(H.Call('osFiles.define_driver',[v10,TextValue(''),Num(0),H.Lookup('osFiles.spec'),Callback(@p29)]));
      if ArcBinary('#',v45,H.Lookup('defErrors.ok')).V.Truth then begin
        Builtin('HALT',[v45]);
      end;
      H.Call('tskEnv.put_str',[H.Lookup('tskEnv.info'),v10,Bool(True)]);
      H.Call('tskEnv.final',[Callback(@p42)]);
    end;
  begin
    Result:=nil;
    v1:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('BITSET')),[Scalar('BITSET'),AddRange(Scalar('BITSET'),Num(2),nil),AddRange(Scalar('BITSET'),Num(1),nil),AddRange(Scalar('BITSET'),Num(1),Num(2)),AddRange(Scalar('BITSET'),Num(0),nil),AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil),AddRange(Scalar('BITSET'),Num(0),Num(1)),AddRange(Scalar('BITSET'),Num(0),Num(2))]);
    v2:=ArcBinary('+',ArcBinary('+',H.Lookup('SIOws.x16'),H.Lookup('SIOws.stop2')),H.Lookup('SIOws.bits8'));
    v3:=ArcVector(Num(0),Num(255),Scalar('BITSET'));
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=H.NewValue('osKernel.signal_rec');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=H.NewValue('defCPD.STATE');
    v10:=ArcVector(Num(0),Num(7),Scalar('CHAR'));
    v11:=Scalar('BITSET');
    v46:=Scalar('STRING');
    H.Call('tskEnv.get_str',[H.Lookup('tskEnv.args'),v46]);
    if ArcUnary('NOT',H.Lookup('tskEnv.done')).V.Truth then begin
      Builtin('HALT',[H.Lookup('tskEnv.error')]);
    end;
    if Bool(Bool(ArcBinary('<',Builtin('HIGH',[v46]),Num(0)).V.Truth or ArcBinary('<',v46.V.Item(Num(0).V.N),TextValue(#48)).V.Truth).V.Truth or ArcBinary('>',v46.V.Item(Num(0).V.N),TextValue(#57)).V.Truth).V.Truth then begin
      Builtin('HALT',[H.Lookup('defErrors.bad_parm')]);
    end;
    p43([ArcBinary('-',Builtin('ORD',[v46.V.Item(Num(0).V.N)]),Builtin('ORD',[TextValue(#48)]))]);
    tmp47:=v9;
    ArcField(H,[tmp47],'type','MOUSEwsi.type').V.Put(Num(1));
    ArcField(H,[tmp47],'nokeys','MOUSEwsi.nokeys').V.Put(Num(3));
    ArcField(H,[tmp47],'x_max','MOUSEwsi.x_max').V.Put(Num(0));
    ArcField(H,[tmp47],'y_max','MOUSEwsi.y_max').V.Put(Num(0));
    ArcField(H,[tmp47],'rel','MOUSEwsi.rel').V.Put(Bool(True));
    ArcField(H,[tmp47],'x','MOUSEwsi.x').V.Put(Num(0));
    ArcField(H,[tmp47],'y','MOUSEwsi.y').V.Put(Num(0));
    ArcField(H,[tmp47],'keys','MOUSEwsi.keys').V.Put(Scalar('BITSET'));
    H.Call('tskEnv.become_ipr',[]);
    H.Call('SIOws.monitor',[Callback(@p34)]);
    if Entry='ready' then Exit(p12(Args));
    if Entry='read' then Exit(p14(Args));
    if Entry='wait' then Exit(p20(Args));
    if Entry='mouse' then Exit(p23(Args));
    if Entry='DO_IO' then Exit(p29(Args));
    if Entry='ms_driver' then Exit(p34(Args));
    if Entry='stop' then Exit(p42(Args));
    if Entry='init' then Exit(p43(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['SIOws.bits8']);
  H.Require(['SIOws.get']);
  H.Require(['SIOws.init']);
  H.Require(['SIOws.monitor']);
  H.Require(['SIOws.stop']);
  H.Require(['SIOws.stop2']);
  H.Require(['SIOws.x16']);
  H.Require(['SIOws.x_inp']);
  H.Require(['defCPD.STATE']);
  H.Require(['defCPD._info']);
  H.Require(['defCPD._reset']);
  H.Require(['defCPD._restore']);
  H.Require(['defErrors.bad_parm']);
  H.Require(['defErrors.inv_op']);
  H.Require(['defErrors.ipted_op']);
  H.Require(['defErrors.ok']);
  H.Require(['defErrors.time_out']);
  H.Require(['defRequest.CONTROL']);
  H.Require(['defRequest.NOP']);
  H.Require(['defRequest.READ']);
  H.Require(['defRequest.READY']);
  H.Require(['defRequest.REQUEST']);
  H.Require(['defRequest.WAIT']);
  H.Require(['osFiles.define_driver']);
  H.Require(['osFiles.spec']);
  H.Require(['osKernel.break']);
  H.Require(['osKernel.ini_signal']);
  H.Require(['osKernel.send']);
  H.Require(['osKernel.sendup']);
  H.Require(['osKernel.signal_rec']);
  H.Require(['osKernel.wait_del']);
  H.Require(['tskEnv.args']);
  H.Require(['tskEnv.become_ipr']);
  H.Require(['tskEnv.done']);
  H.Require(['tskEnv.error']);
  H.Require(['tskEnv.final']);
  H.Require(['tskEnv.get_str']);
  H.Require(['tskEnv.info']);
  H.Require(['tskEnv.put_str']);
  Result:=Main([]);
end;
end.
