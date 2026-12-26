unit teTop;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { teTop }
  var
    v1: ICell;
    function p2(const A: array of ICell): ICell; { Allocate }
    var
      v3: ICell;
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v3:=A[0];
      v4:=A[1].V.Clone;
      H.Call('teTop.ALLOCATE',[v3,v4]);
      Builtin('ASSERT',[ArcBinary('#',v3,Scalar('ADDRESS'))]);
    end;
    function p5(const A: array of ICell): ICell; { app_seg }
    var
      v6: ICell;
      v7: ICell;
      v8: ICell;
      v9: ICell;
      function p10(const A: array of ICell): ICell; { insert }
      var
        v11: ICell;
        v12: ICell;
        v13: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v11:=Num(8);
        v12:=Scalar('ADDRESS');
        v13:=H.NewValue('teTop.segment');
        if ArcBinary('=',v8.V.Deref.V.Field('seg_fr'),Num(0)).V.Truth then begin
          p2([v12,ArcBinary('*',ArcBinary('+',v8.V.Deref.V.Field('seg_no'),v11),Builtin('SIZE',[H.Lookup('teTop.segment_rec')]))]);
          H.Call('teTop.move',[ArcBinary('+',v12,ArcBinary('*',v11,Builtin('SIZE',[H.Lookup('teTop.segment_rec')]))),v8.V.Deref.V.Field('seg'),ArcBinary('*',v8.V.Deref.V.Field('seg_no'),Builtin('SIZE',[H.Lookup('teTop.segment_rec')]))]);
          H.Call('teTop.Deallocate',[v8.V.Deref.V.Field('seg'),ArcBinary('*',v8.V.Deref.V.Field('seg_no'),Builtin('SIZE',[H.Lookup('teTop.segment_rec')]))]);
          StoreValue(v8.V.Deref.V.Field('seg_fr'),v11);
          Builtin('INC',[v8.V.Deref.V.Field('seg_no'),v11]);
          StoreValue(v8.V.Deref.V.Field('seg'),v12);
        end;
        Builtin('DEC',[v8.V.Deref.V.Field('seg_fr')]);
        v13.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),v8.V.Deref.V.Field('seg')),ArcBinary('*',v8.V.Deref.V.Field('seg_fr'),Builtin('SIZE',[H.Lookup('teTop.segment_rec')]))));
        StoreValue(v13.V.Deref,v7);
      end;
      function p14(const A: array of ICell): ICell; { cat }
      var
        v15: ICell;
        v16: ICell;
        v17: ICell;
        v18: ICell;
      begin
        Result:=nil;
        CheckCount(A,4);
        v15:=A[0].V.Clone;
        v16:=A[1].V.Clone;
        v17:=A[2].V.Clone;
        v18:=A[3].V.Clone;
        if ArcBinary('=',v6,Scalar('ADDRESS')).V.Truth then begin
          Exit;
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v6:=A[0];
      v7:=A[1].V.Clone;
      v8:=H.NewValue('teTop.seg_tree');
      v9:=Scalar('ADDRESS');
      p14([v6]);
      v8.V.Put(v6);
      v9.V.Put(Builtin('ADR',[v6]));
      H.Lookup('teTop.x').V.Put(Num(0));
      H.Lookup('teTop.y').V.Put(Num(0));
      H.Lookup('teTop.d').V.Put(v1);
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',v8,Scalar('ADDRESS')).V.Truth then begin
          p2([v8,Builtin('SIZE',[v8.V.Deref])]);
          StoreValue(v8.V.Deref.V.Field('up'),Scalar('ADDRESS'));
          StoreValue(v8.V.Deref.V.Field('dw'),Scalar('ADDRESS'));
          StoreValue(v8.V.Deref.V.Field('seg_fr'),Num(0));
          StoreValue(v8.V.Deref.V.Field('seg_no'),Num(0));
          StoreValue(v8.V.Deref.V.Field('seg'),Scalar('ADDRESS'));
          StoreValue(v9.V.Deref,v8);
        end;
        if ArcBinary('>',v7.V.Field('x'),H.Lookup('teTop.x')).V.Truth then begin
          v9.V.Put(Builtin('ADR',[v8.V.Deref.V.Field('up')]));
          v8.V.Put(v9.V.Deref);
          H.Lookup('teTop.x').V.Put(ArcBinary('+',H.Lookup('teTop.x'),H.Lookup('teTop.d')));
        end
        else
        if ArcBinary('<=',ArcBinary('+',v7.V.Field('x'),v7.V.Field('sx')),H.Lookup('teTop.x')).V.Truth then begin
          v9.V.Put(Builtin('ADR',[v8.V.Deref.V.Field('dw')]));
          v8.V.Put(v9.V.Deref);
          H.Lookup('teTop.x').V.Put(ArcBinary('-',H.Lookup('teTop.x'),H.Lookup('teTop.d')));
        end
        else begin
          p10([]);
          Exit;
        end;
        if ArcBinary('=',v8,Scalar('ADDRESS')).V.Truth then begin
          p2([v8,Builtin('SIZE',[v8.V.Deref])]);
          StoreValue(v8.V.Deref.V.Field('up'),Scalar('ADDRESS'));
          StoreValue(v8.V.Deref.V.Field('dw'),Scalar('ADDRESS'));
          StoreValue(v8.V.Deref.V.Field('seg_fr'),Num(0));
          StoreValue(v8.V.Deref.V.Field('seg_no'),Num(0));
          StoreValue(v8.V.Deref.V.Field('seg'),Scalar('ADDRESS'));
          StoreValue(v9.V.Deref,v8);
        end;
        if ArcBinary('>',v7.V.Field('y'),H.Lookup('teTop.y')).V.Truth then begin
          v9.V.Put(Builtin('ADR',[v8.V.Deref.V.Field('up')]));
          v8.V.Put(v9.V.Deref);
          H.Lookup('teTop.y').V.Put(ArcBinary('+',H.Lookup('teTop.y'),H.Lookup('teTop.d')));
        end
        else
        if ArcBinary('<=',ArcBinary('+',v7.V.Field('y'),v7.V.Field('sy')),H.Lookup('teTop.y')).V.Truth then begin
          v9.V.Put(Builtin('ADR',[v8.V.Deref.V.Field('dw')]));
          v8.V.Put(v9.V.Deref);
          H.Lookup('teTop.y').V.Put(ArcBinary('-',H.Lookup('teTop.y'),H.Lookup('teTop.d')));
        end
        else begin
          p10([]);
          Exit;
        end;
        if ArcBinary('=',H.Lookup('teTop.d'),Num(0)).V.Truth then begin
          p10([]);
          Exit;
        end;
        H.Lookup('teTop.d').V.Put(ArcBinary('DIV',H.Lookup('teTop.d'),Num(2)));
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(65536);
    if Entry='Allocate' then Exit(p2(Args));
    if Entry='app_seg' then Exit(p5(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['teTop.ALLOCATE']);
  H.Require(['teTop.Deallocate']);
  H.Require(['teTop.d']);
  H.Require(['teTop.move']);
  H.Require(['teTop.seg_tree']);
  H.Require(['teTop.segment']);
  H.Require(['teTop.segment_rec']);
  H.Require(['teTop.x']);
  H.Require(['teTop.y']);
  Result:=Main([]);
end;
end.
