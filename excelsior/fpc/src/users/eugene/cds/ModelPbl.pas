unit ModelPbl;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { ModelPbl }
  var
    v1: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v8: ICell;
    function p2(const A: array of ICell): ICell; { Exception? }
    var
      v3: ICell;
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v3:=A[0];
      v4:=H.NewValue('Scheduler.ProcessId');
      H.Call('KRONOS.SETM',[ArcBinary('-',H.Call('KRONOS.GETM',[]),AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil))]);
      v4.V.Put(H.Call('Scheduler.MyTask',[]));
      v3.V.Field('Next').V.Put(v4.V.Deref.V.Field('ExceptLink'));
      StoreValue(v4.V.Deref.V.Field('ExceptLink'),Builtin('ADR',[v3]));
      v3.V.Field('G_reg').V.Put(H.Call('KRONOS.LGA',[Num(0)]));
      v3.V.Field('L_reg').V.Put(H.Call('KRONOS.LLA',[Num(0)]));
      v3.V.Field('M_reg').V.Put(H.Call('KRONOS.GETM',[]));
      H.Call('KRONOS.MOVE',[Builtin('ADR',[v3.V.Field('PL')]),v3.V.Field('L_reg'),Num(6)]);
      H.Call('KRONOS.PushW',[Num(0)]);
      H.Call('SYSTEM.TRANSFER',[v1.V.Deref,v1.V.Deref]);
      v3.V.Field('PC_reg').V.Put(H.Call('Universe.ProcessDesc',[v4.V.Deref.V.Field('pp')]).V.Deref.V.Field('PC_reg'));
      Exit(H.Call('ModelPbl.Exception',[H.Call('KRONOS.PopW',[])]).V.Clone);
    end;
    function p9(const A: array of ICell): ICell; { Raise1 }
    var
      v10: ICell;
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v10:=H.NewValue('ModelPbl.pReaction');
      v11:=H.NewValue('Universe.ProcessDesc');
      while True do begin
        ExCheckpoint;
        H.Call('KRONOS.SETM',[ArcBinary('-',H.Call('KRONOS.GETM',[]),AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil))]);
        if ArcBinary('=',v6.V.Deref.V.Field('ExceptLink'),Scalar('ADDRESS')).V.Truth then begin
          Exit;
        end;
        v10.V.Put(v6.V.Deref.V.Field('ExceptLink'));
        StoreValue(v6.V.Deref.V.Field('ExceptLink'),v10.V.Deref.V.Field('Next'));
        v11.V.Put(v6.V.Deref.V.Field('pp'));
        StoreValue(v11.V.Deref.V.Field('G_reg'),v10.V.Deref.V.Field('G_reg'));
        StoreValue(v11.V.Deref.V.Field('L_reg'),v10.V.Deref.V.Field('L_reg'));
        StoreValue(v11.V.Deref.V.Field('PC_reg'),v10.V.Deref.V.Field('PC_reg'));
        StoreValue(v11.V.Deref.V.Field('M_reg'),v10.V.Deref.V.Field('M_reg'));
        StoreValue(v11.V.Deref.V.Field('S_reg'),ArcBinary('+',v10.V.Deref.V.Field('L_reg'),Num(6)));
        H.Call('KRONOS.MOVE',[v11.V.Deref.V.Field('L_reg'),Builtin('ADR',[v10.V.Deref.V.Field('PL')]),Num(6)]);
        StoreValue(v11.V.Deref.V.Field('S_reg').V.Deref,v5);
        Builtin('INC',[v11.V.Deref.V.Field('S_reg')]);
        StoreValue(v11.V.Deref.V.Field('S_reg').V.Deref,Num(1));
        Builtin('INC',[v11.V.Deref.V.Field('S_reg')]);
        if ArcBinary('#',v8,v11).V.Truth then begin
          v6.V.Put(H.Call('Scheduler.ProcessId',[H.Call('Scheduler.Untie',[H.Call('Scheduler.Signal',[v6])])]));
          StoreValue(v6.V.Deref.V.Field('pp'),v11);
          H.Call('Scheduler.Start',[v6]);
        end;
        H.Call('SYSTEM.TRANSFER',[v8,v8]);
      end;
    end;
    function p12(const A: array of ICell): ICell; { Raise }
    var
      v13: ICell;
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v13:=A[0].V.Clone;
      v14:=A[1].V.Clone;
      v6.V.Put(v13);
      v5.V.Put(v14);
      H.Call('SYSTEM.TRANSFER',[v8,v8]);
    end;
    function p15(const A: array of ICell): ICell; { KillReaction }
    var
      v16: ICell;
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v16:=A[0];
      v17:=H.NewValue('Scheduler.ProcessId');
      v17.V.Put(H.Call('Scheduler.MyTask',[]));
      Builtin('ASSERT',[ArcBinary('=',Builtin('ADR',[v16]),v17.V.Deref.V.Field('ExceptLink'))]);
      StoreValue(v17.V.Deref.V.Field('ExceptLink'),H.Call('ModelPbl.pReaction',[v17.V.Deref.V.Field('ExceptLink')]).V.Deref.V.Field('Next'));
    end;
    function p18(const A: array of ICell): ICell; { RaiseInMe }
    var
      v19: ICell;
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v19:=A[0].V.Clone;
      v20:=H.NewValue('Scheduler.ProcessId');
      v20.V.Put(H.Call('Scheduler.MyTask',[]));
      if ArcBinary('=',v20.V.Deref.V.Field('ExceptLink'),Scalar('ADDRESS')).V.Truth then begin
        Builtin('HALT',[Num(1)]);
      end;
      p12([v20,v19]);
    end;
  begin
    Result:=nil;
    v1:=Scalar('ADDRESS');
    v5:=H.NewValue('ModelPbl.Exception');
    v6:=H.NewValue('Scheduler.ProcessId');
    v7:=ArcVector(Num(0),Num(99),Scalar('WORD'));
    v8:=H.NewValue('SYSTEM.PROCESS');
    v1.V.Put(CastTo(Scalar('ADDRESS'),Num(0)));
    H.Call('Universe.NewPrs',[Callback(@p9),Builtin('ADR',[v7]),Builtin('SIZE',[v7]),v8]);
    if Entry='Exception?' then Exit(p2(Args));
    if Entry='Raise1' then Exit(p9(Args));
    if Entry='Raise' then Exit(p12(Args));
    if Entry='KillReaction' then Exit(p15(Args));
    if Entry='RaiseInMe' then Exit(p18(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['KRONOS.GETM']);
  H.Require(['KRONOS.LGA']);
  H.Require(['KRONOS.LLA']);
  H.Require(['KRONOS.MOVE']);
  H.Require(['KRONOS.PopW']);
  H.Require(['KRONOS.PushW']);
  H.Require(['KRONOS.SETM']);
  H.Require(['ModelPbl.Exception']);
  H.Require(['ModelPbl.Reaction']);
  H.Require(['ModelPbl.pReaction']);
  H.Require(['SYSTEM.PROCESS']);
  H.Require(['SYSTEM.TRANSFER']);
  H.Require(['Scheduler.MyTask']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Start']);
  H.Require(['Scheduler.Untie']);
  H.Require(['Universe.NewPrs']);
  H.Require(['Universe.ProcessDesc']);
  Result:=Main([]);
end;
end.
