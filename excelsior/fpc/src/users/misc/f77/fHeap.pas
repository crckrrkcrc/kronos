unit fHeap;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { fHeap }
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
    v16: ICell;
    v17: ICell;
    v18: ICell;
    v19: ICell;
    v20: ICell;
    v21: ICell;
    v22: ICell;
    v23: ICell;
    v24: ICell;
    function p10(const A: array of ICell): ICell; { Get }
    var
      v11: ICell;
      v12: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v11:=A[0];
      v12:=A[1].V.Clone;
      v11.V.Put(Scalar('ADDRESS'));
      if ArcBinary('<',v12,Num(1)).V.Truth then begin
        H.Call('KRONOS.TRAP',[v3]);
      end;
      v5.V.Put(v4);
      v6.V.Put(Builtin('ADR',[v4]));
      while ArcBinary('#',v5,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('>',v5.V.Deref.V.Field('Size'),ArcBinary('+',v12,Num(1))).V.Truth then begin
          Builtin('DEC',[v5.V.Deref.V.Field('Size'),v12]);
          v11.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',CastTo(Scalar('INTEGER'),v5),v5.V.Deref.V.Field('Size'))));
          Exit;
        end
        else
        if ArcBinary('=',v5.V.Deref.V.Field('Size'),v12).V.Truth then begin
          StoreValue(v6.V.Deref.V.Field('Next'),v5.V.Deref.V.Field('Next'));
          v11.V.Put(v5);
          Exit;
        end;
        v6.V.Put(v5);
        v5.V.Put(v5.V.Deref.V.Field('Next'));
      end;
    end;
    function p13(const A: array of ICell): ICell; { DeAllocate }
    var
      v14: ICell;
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v14:=A[0];
      v15:=A[1].V.Clone;
      if ArcBinary('<',v15,Num(1)).V.Truth then begin
        H.Call('KRONOS.TRAP',[v3]);
      end;
      v7.V.Put(Builtin('ADR',[v4]));
      v8.V.Put(v4);
      v9.V.Put(v14);
      v14.V.Put(Scalar('ADDRESS'));
      if ArcBinary('<',v15,Num(2)).V.Truth then begin
        Exit;
      end;
      while Bool(ArcBinary('#',v8,Scalar('ADDRESS')).V.Truth and ArcBinary('<',v8,v9).V.Truth).V.Truth do begin
        ExCheckpoint;
        v7.V.Put(v8);
        v8.V.Put(v8.V.Deref.V.Field('Next'));
      end;
      if Bool(ArcBinary('#',v7,Builtin('ADR',[v4])).V.Truth and ArcBinary('=',ArcBinary('+',v7.V.Deref.V.Field('Size'),CastTo(Scalar('INTEGER'),v7)),CastTo(Scalar('INTEGER'),v9)).V.Truth).V.Truth then begin
        Builtin('INC',[v7.V.Deref.V.Field('Size'),v15]);
        if ArcBinary('=',ArcBinary('+',v7.V.Deref.V.Field('Size'),CastTo(Scalar('INTEGER'),v7)),CastTo(Scalar('INTEGER'),v8)).V.Truth then begin
          Builtin('INC',[v7.V.Deref.V.Field('Size'),v8.V.Deref.V.Field('Size')]);
          StoreValue(v7.V.Deref.V.Field('Next'),v8.V.Deref.V.Field('Next'));
        end;
        Exit;
      end;
      if Bool(ArcBinary('#',v8,Scalar('ADDRESS')).V.Truth and ArcBinary('=',ArcBinary('+',CastTo(Scalar('INTEGER'),v9),v15),CastTo(Scalar('INTEGER'),v8)).V.Truth).V.Truth then begin
        StoreValue(v9.V.Deref,v8.V.Deref);
        Builtin('INC',[v9.V.Deref.V.Field('Size'),v15]);
        StoreValue(v7.V.Deref.V.Field('Next'),v9);
        Exit;
      end;
      StoreValue(v9.V.Deref.V.Field('Size'),v15);
      StoreValue(v9.V.Deref.V.Field('Next'),v8);
      StoreValue(v7.V.Deref.V.Field('Next'),v9);
    end;
    function p25(const A: array of ICell): ICell; { SetSpase }
    var
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v26:=A[0].V.Clone;
      v17.V.Put(v26);
    end;
    function p27(const A: array of ICell): ICell; { SetAbort }
    var
      v28: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v28:=A[0].V.Clone;
      v23.V.Put(v28);
    end;
    function p29(const A: array of ICell): ICell; { DecH }
    begin
      Result:=nil;
      CheckCount(A,0);
      while True do begin
        ExCheckpoint;
        v22.V.Put(ArcBinary('<',ArcBinary('-',v19.V.Deref.V.Field('H'),v19.V.Deref.V.Field('S')),ArcBinary('+',v17,v18)));
        if ArcUnary('NOT',v22).V.Truth then begin
          Builtin('DEC',[v19.V.Deref.V.Field('H'),v18]);
        end;
        H.Call('SYSTEM.TRANSFER',[v21,v20]);
      end;
    end;
    function p30(const A: array of ICell): ICell; { Allocate }
    var
      v31: ICell;
      v32: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v31:=A[0];
      v32:=A[1].V.Clone;
      p10([v31,v32]);
      if ArcBinary('=',v31,Scalar('ADDRESS')).V.Truth then begin
        v18.V.Put(ArcBinary('+',v32,v2));
        H.Call('SYSTEM.TRANSFER',[v20,v21]);
        if Bool(v22.V.Truth and v23.V.Truth).V.Truth then begin
          H.Call('KRONOS.TRAP',[Num(64)]);
        end;
        if ArcUnary('NOT',v22).V.Truth then begin
          v31.V.Put(ArcBinary('+',v19.V.Deref.V.Field('H'),Num(1)));
          p13([v31,v18]);
          p10([v31,v32]);
        end;
      end;
    end;
    function p33(const A: array of ICell): ICell; { HeapSize }
    begin
      Result:=nil;
      CheckCount(A,0);
      v18.V.Put(Num(0));
      H.Call('SYSTEM.TRANSFER',[v20,v21]);
      Exit(ArcBinary('-',ArcBinary('-',ArcBinary('-',v19.V.Deref.V.Field('H'),v19.V.Deref.V.Field('S')),v17),v2).V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Num(1024);
    v2:=Num(256);
    v3:=Num(257);
    v4:=Scalar('ADDRESS');
    v5:=Scalar('ADDRESS');
    v6:=Scalar('ADDRESS');
    v7:=Scalar('ADDRESS');
    v8:=Scalar('ADDRESS');
    v9:=Scalar('ADDRESS');
    v16:=Num(40);
    v17:=Scalar('INTEGER');
    v18:=Scalar('INTEGER');
    v19:=Scalar('ADDRESS');
    v20:=H.NewValue('SYSTEM.PROCESS');
    v21:=H.NewValue('SYSTEM.PROCESS');
    v22:=Scalar('BOOLEAN');
    v23:=Scalar('BOOLEAN');
    v24:=ArcVector(Num(0),v16,Scalar('INTEGER'));
    v4.V.Put(Scalar('ADDRESS'));
    v23.V.Put(Bool(True));
    v17.V.Put(v1);
    H.Call('Universe.NewPrs',[Callback(@p29),Builtin('ADR',[v24]),Builtin('SIZE',[v24]),v21]);
    v19.V.Put(H.Call('KRONOS.MySelf',[]));
    v20.V.Put(H.Call('SYSTEM.PROCESS',[v19]));
    if Entry='Get' then Exit(p10(Args));
    if Entry='DeAllocate' then Exit(p13(Args));
    if Entry='SetSpase' then Exit(p25(Args));
    if Entry='SetAbort' then Exit(p27(Args));
    if Entry='DecH' then Exit(p29(Args));
    if Entry='Allocate' then Exit(p30(Args));
    if Entry='HeapSize' then Exit(p33(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['KRONOS.MySelf']);
  H.Require(['KRONOS.TRAP']);
  H.Require(['SYSTEM.PROCESS']);
  H.Require(['SYSTEM.TRANSFER']);
  H.Require(['Universe.NewPrs']);
  H.Require(['fHeap.Area']);
  Result:=Main([]);
end;
end.
