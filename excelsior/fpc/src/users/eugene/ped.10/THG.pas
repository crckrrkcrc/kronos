unit THG;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { THG }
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
    v40: ICell;
    v41: ICell;
    v42: ICell;
    v48: ICell;
    v49: ICell;
    v58: ICell;
    v59: ICell;
    function p24(const A: array of ICell): ICell; { TR }
    var
      v25: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v25:=A[0];
      Result:=H.Call('THG.CODE.TR.7817bb812e',A);
    end;
    function p26(const A: array of ICell): ICell; { Keyboard }
    var
      v27: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v27:=Scalar('CHAR');
      while True do begin
        ExCheckpoint;
        v27.V.Put(CastTo(Scalar('CHAR'),ArcBinary('*',CastTo(Scalar('BITSET'),H.Call('Qbus.QIN',[v4])),AddRange(Scalar('BITSET'),Num(0),Num(4)))));
        if ArcBinary('=',v27,Character(19)).V.Truth then begin
          Builtin('INCL',[v8,v22]);
        end
        else
        if ArcBinary('=',v27,Character(17)).V.Truth then begin
          Builtin('EXCL',[v8,v22]);
          H.Call('Qbus.QOUT',[v3,Num(64)]);
        end;
        H.Call('SYSTEM.TRANSFER',[v18,v20]);
      end;
    end;
    function p28(const A: array of ICell): ICell; { Screen }
    var
      v29: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v29:=Scalar('CHAR');
      while True do begin
        ExCheckpoint;
        while v17.V.Truth do begin
          ExCheckpoint;
          H.Call('Qbus.QOUT',[v3,Num(0)]);
          H.Call('SYSTEM.TRANSFER',[v19,v21]);
        end;
        repeat
          ExCheckpoint;
          while ArcBinary('IN',v22,v8).V.Truth do begin
            ExCheckpoint;
            H.Call('Qbus.QOUT',[v3,Num(0)]);
            H.Call('SYSTEM.TRANSFER',[v19,v21]);
          end;
          H.Call('Qbus.QOUT',[v5,v11.V.Item(v9.V.N)]);
          Builtin('INC',[v9]);
          if CastTo(Scalar('BOOLEAN'),ArcBinary('*',AddRange(Scalar('BITSET'),Num(7),nil),CastTo(Scalar('BITSET'),H.Call('Qbus.QIN',[v2])))).V.Truth then begin
            v29.V.Put(CastTo(Scalar('CHAR'),ArcBinary('*',CastTo(Scalar('BITSET'),H.Call('Qbus.QIN',[v4])),AddRange(Scalar('BITSET'),Num(0),Num(4)))));
            if ArcBinary('=',v29,Character(19)).V.Truth then begin
              Builtin('INCL',[v8,v22]);
              H.Call('Qbus.QOUT',[v3,Num(0)]);
            end
            else
            if ArcBinary('=',v29,Character(17)).V.Truth then begin
              Builtin('EXCL',[v8,v22]);
            end;
          end;
          H.Call('SYSTEM.TRANSFER',[v19,v21]);
        until ArcBinary('=',v9,v10).V.Truth;
        H.Call('Scheduler.Send',[v13]);
        v17.V.Put(Bool(True));
      end;
    end;
    function p30(const A: array of ICell): ICell; { DrvRd }
    var
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v31:=A[0].V.Clone;
      v32:=A[1].V.Clone;
      v33:=A[2].V.Clone;
      v34:=A[3].V.Clone;
      Exit(H.Lookup('FsPublic.NoSuchDrive').V.Clone);
    end;
    function p35(const A: array of ICell): ICell; { DrvWr }
    var
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v36:=A[0].V.Clone;
      v37:=A[1].V.Clone;
      v38:=A[2].V.Clone;
      v39:=A[3].V.Clone;
      if ArcUnary('NOT',v12).V.Truth then begin
        Exit(H.Lookup('FsPublic.NoSuchDrive').V.Clone);
      end;
      if Bool(ArcBinary('<',v39,Num(0)).V.Truth or ArcBinary('>',v39,Num(4096)).V.Truth).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('=',v39,Num(0)).V.Truth then begin
        Exit(v1.V.Clone);
      end;
      H.Call('Scheduler.EnterGate',[v15]);
      H.Call('Scheduler.Wait?1',[v13]);
      v11.V.Put(v38.V.Deref);
      v9.V.Put(Num(0));
      v10.V.Put(v39);
      v17.V.Put(Bool(False));
      H.Call('Qbus.QOUT',[v3,Num(64)]);
      H.Call('Scheduler.ExitGate',[v15]);
      H.Call('Scheduler.?0',[]);
      Exit(v1.V.Clone);
    end;
    function p43(const A: array of ICell): ICell; { InitTT }
    var
      v44: ICell;
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v44:=Scalar('INTEGER');
      v45:=Scalar('ADDRESS');
      H.Call('Scheduler.EnterGate',[v15]);
      v8.V.Put(Scalar('BITSET'));
      v17.V.Put(Bool(True));
      v9.V.Put(Num(0));
      v10.V.Put(Num(0));
      H.Call('Scheduler.InitSignal',[v13]);
      H.Call('Scheduler.Send',[v13]);
      H.Call('KRONOS.SETM',[ArcBinary('-',H.Call('KRONOS.GETM',[]),AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil))]);
      v45.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('*',v6,Num(2))));
      v42.V.Item(Num(0).V.N).V.Put(v45.V.Deref);
      Builtin('INC',[v45]);
      v42.V.Item(Num(1).V.N).V.Put(v45.V.Deref);
      v45.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('*',v7,Num(2))));
      v42.V.Item(Num(2).V.N).V.Put(v45.V.Deref);
      Builtin('INC',[v45]);
      v42.V.Item(Num(3).V.N).V.Put(v45.V.Deref);
      v42.V.Item(Num(4).V.N).V.Put(H.Call('Qbus.QIN',[v2]));
      v42.V.Item(Num(5).V.N).V.Put(H.Call('Qbus.QIN',[v3]));
      H.Call('Universe.NewPrs',[Callback(@p26),Builtin('ADR',[v40]),Builtin('SIZE',[v40]),v18]);
      H.Call('Universe.NewPrs',[Callback(@p28),Builtin('ADR',[v41]),Builtin('SIZE',[v41]),v19]);
      H.Call('Ipts.OnIpt',[v20,v18,v6]);
      H.Call('Ipts.OnIpt',[v21,v19,v7]);
      H.Call('Qbus.QOUT',[v3,Num(64)]);
      H.Call('Qbus.QOUT',[v2,Num(64)]);
      H.Call('Scheduler.ExitGate',[v15]);
      v12.V.Put(Bool(True));
    end;
    function p46(const A: array of ICell): ICell; { ClearTT }
    var
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v47:=Scalar('ADDRESS');
      H.Call('Scheduler.EnterGate',[v15]);
      v12.V.Put(Bool(False));
      H.Call('KRONOS.SETM',[ArcBinary('-',H.Call('KRONOS.GETM',[]),AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      v47.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('*',v6,Num(2))));
      StoreValue(v47.V.Deref,v42.V.Item(Num(0).V.N));
      Builtin('INC',[v47]);
      StoreValue(v47.V.Deref,v42.V.Item(Num(1).V.N));
      v47.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('*',v7,Num(2))));
      StoreValue(v47.V.Deref,v42.V.Item(Num(2).V.N));
      Builtin('INC',[v47]);
      StoreValue(v47.V.Deref,v42.V.Item(Num(3).V.N));
      H.Call('Qbus.QOUT',[v2,v42.V.Item(Num(4).V.N)]);
      H.Call('Qbus.QOUT',[v3,v42.V.Item(Num(5).V.N)]);
      H.Call('Scheduler.ExitGate',[v15]);
    end;
    function p50(const A: array of ICell): ICell; { DrvCFE }
    var
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
      tmp57: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v51:=A[0].V.Clone;
      v52:=A[1].V.Clone;
      v53:=A[2].V.Clone;
      v54:=Scalar('ADDRESS');
      v55:=Scalar('INTEGER');
      v56:=Scalar('INTEGER');
      tmp57 := v52.V.Clone;
      if Matches(tmp57,Num(0),nil) then begin
        StoreValue(v53.V.Deref,Num(0));
      end else
      if Matches(tmp57,Num(4),nil) then begin
        p43([]);
      end else
      if Matches(tmp57,Num(8),nil) then begin
        Exit(p30([Num(0),Num(0),v53,Num(1)]).V.Clone);
      end else
      if Matches(tmp57,Num(9),nil) then begin
        Exit(p35([Num(0),Num(0),Builtin('ADR',[v53]),Num(1)]).V.Clone);
      end else
      if Matches(tmp57,Num(10),nil) then begin
        p46([]);
      end else
      if Matches(tmp57,Num(11),nil) then begin
        StoreValue(v53.V.Deref,v48);
        Builtin('INC',[v53]);
        StoreValue(v53.V.Deref,v49);
      end else
      if Matches(tmp57,Num(20),nil) then begin
        H.Call('Scheduler.EnterGate',[v16]);
      end else
      if Matches(tmp57,Num(21),nil) then begin
        H.Call('Scheduler.ExitGate',[v16]);
      end else
      begin
        Exit(H.Lookup('FsPublic.NoSuchCFE').V.Clone);
      end;
      Exit(v1.V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Bool(False);
    v2:=Scalar('CARDINAL');
    v3:=Scalar('CARDINAL');
    v4:=Scalar('CARDINAL');
    v5:=Scalar('CARDINAL');
    v6:=Scalar('CARDINAL');
    v7:=Scalar('CARDINAL');
    v8:=Scalar('BITSET');
    v9:=Scalar('CARDINAL');
    v10:=Scalar('CARDINAL');
    v11:=ArcVector(Num(0),Num(4095),Scalar('CHAR'));
    v12:=Scalar('BOOLEAN');
    v13:=H.NewValue('Scheduler.Signal');
    v14:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
    v15:=H.NewValue('Scheduler.Gate');
    v16:=H.NewValue('Scheduler.Gate');
    v17:=Scalar('BOOLEAN');
    v18:=H.NewValue('SYSTEM.PROCESS');
    v19:=H.NewValue('SYSTEM.PROCESS');
    v20:=H.NewValue('SYSTEM.PROCESS');
    v21:=H.NewValue('SYSTEM.PROCESS');
    v22:=Num(0);
    v23:=Num(1);
    v40:=ArcVector(Num(0),Num(99),Scalar('CARDINAL'));
    v41:=ArcVector(Num(0),Num(99),Scalar('CARDINAL'));
    v42:=ArcVector(Num(0),Num(5),Scalar('INTEGER'));
    v48:=Scalar('ADDRESS');
    v49:=Scalar('CARDINAL');
    v58:=H.NewValue('Scheduler.ProcessId');
    v59:=Scalar('ADDRESS');
    v12.V.Put(Bool(False));
    H.Call('Scheduler.InitGate',[v15]);
    H.Call('Scheduler.InitGate',[v16]);
    v58.V.Put(H.Call('Scheduler.MyTask',[]));
    v48.V.Put(v58.V.Deref.V.Field('MemStart'));
    v49.V.Put(v58.V.Deref.V.Field('MemSize'));
    v2.V.Put(ArcBinary('DIV',Num(64832),Num(2)));
    v6.V.Put(ArcBinary('DIV',Num(192),Num(4)));
    v4.V.Put(ArcBinary('+',v2,Num(1)));
    v3.V.Put(ArcBinary('+',v2,Num(2)));
    v5.V.Put(ArcBinary('+',v2,Num(3)));
    v7.V.Put(ArcBinary('+',v6,Num(1)));
    v59.V.Put(v58.V.Deref.V.Field('ParmLink'));
    v14.V.Put(v59.V.Deref.V.Field('Name'));
    v14.V.Item(Num(2).V.N).V.Put(Character(0));
    if H.Call('FsDrv.IamDriver',[v14,AddRange(Scalar('BITSET'),Num(0),nil),H.Lookup('THG.serial'),Callback(@p30),Callback(@p35),Callback(@p50)]).V.Truth then begin
      Builtin('HALT',[Num(1)]);
    end;
    if Entry='TR' then Exit(p24(Args));
    if Entry='Keyboard' then Exit(p26(Args));
    if Entry='Screen' then Exit(p28(Args));
    if Entry='DrvRd' then Exit(p30(Args));
    if Entry='DrvWr' then Exit(p35(Args));
    if Entry='InitTT' then Exit(p43(Args));
    if Entry='ClearTT' then Exit(p46(Args));
    if Entry='DrvCFE' then Exit(p50(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['FsDrv.IamDriver']);
  H.Require(['FsPublic.NoSuchCFE']);
  H.Require(['FsPublic.NoSuchDrive']);
  H.Require(['Ipts.OnIpt']);
  H.Require(['KRONOS.GETM']);
  H.Require(['KRONOS.SETM']);
  H.Require(['Qbus.QIN']);
  H.Require(['Qbus.QOUT']);
  H.Require(['SYSTEM.PROCESS']);
  H.Require(['SYSTEM.TRANSFER']);
  H.Require(['Scheduler.?0']);
  H.Require(['Scheduler.EnterGate']);
  H.Require(['Scheduler.ExitGate']);
  H.Require(['Scheduler.Gate']);
  H.Require(['Scheduler.InitGate']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.MyTask']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Scheduler.Send']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Wait?1']);
  H.Require(['THG.CODE.TR.7817bb812e']);
  H.Require(['THG.serial']);
  H.Require(['Universe.NewPrs']);
  Result:=Main([]);
end;
end.
