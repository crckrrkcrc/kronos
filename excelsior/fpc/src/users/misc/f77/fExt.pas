unit fExt;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { fExt }
  var
    v10: ICell;
    v11: ICell;
    v12: ICell;
    v13: ICell;
    v14: ICell;
    v22: ICell;
    v23: ICell;
    v24: ICell;
    v25: ICell;
    v54: ICell;
    v59: ICell;
    function p1(const A: array of ICell): ICell; { HeapSupport }
    var
      v2: ICell;
      v3: ICell;
      v4: ICell;
      function p5(const A: array of ICell): ICell; { Give }
      var
        v6: ICell;
        v7: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v6:=A[0];
        v7:=A[1].V.Clone;
        if ArcBinary('<',ArcBinary('-',v2,v4),v7).V.Truth then begin
          H.Call('fHeap.Allocate',[v3,v2]);
          if ArcBinary('=',v3,Scalar('ADDRESS')).V.Truth then begin
            H.Call('fScan.Fault',[Num(13)]);
          end;
          v4.V.Put(Num(0));
        end;
        CastTo(Scalar('INTEGER'),v6).V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v3),v4));
        Builtin('INC',[v4,v7]);
      end;
      function p8(const A: array of ICell): ICell; { InitHeap }
      var
        v9: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v9:=Scalar('INTEGER');
        v4.V.Put(Num(0));
        H.Call('fHeap.SetAbort',[Bool(False)]);
        H.Call('fHeap.Allocate',[v3,v2]);
        if ArcBinary('=',v3,Scalar('ADDRESS')).V.Truth then begin
          H.Call('fScan.Fault',[Num(13)]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v2:=Num(100);
      v3:=Scalar('ADDRESS');
      v4:=Scalar('INTEGER');
    end;
    function p15(const A: array of ICell): ICell; { SetSubProgList }
    begin
      Result:=nil;
      CheckCount(A,0);
      v14.V.Put(v11);
    end;
    function p16(const A: array of ICell): ICell; { ExistSubProg }
    var
      v17: ICell;
      v18: ICell;
      v19: ICell;
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v17:=A[0];
      v18:=A[1];
      v19:=A[2];
      v20:=A[3];
      if ArcBinary('=',v14,Scalar('ADDRESS')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v17.V.Put(v14.V.Deref.V.Field('ID'));
      v18.V.Put(v14.V.Deref.V.Field('tp'));
      v19.V.Put(v14.V.Deref.V.Field('PL'));
      v20.V.Put(v14.V.Deref.V.Field('re'));
      v14.V.Put(v14.V.Deref.V.Field('next'));
      Exit(Bool(True).V.Clone);
    end;
    function p21(const A: array of ICell): ICell; { SkipToEnd }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fScan.SetWork',[H.Lookup('fExt.kw')]);
      repeat
        ExCheckpoint;
        H.Call('fScan.NewLine',[]);
        H.Call('fScan.GetSy',[]);
      until ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExt.end')).V.Truth;
    end;
    function p26(const A: array of ICell): ICell; { InParamSet }
    var
      v27: ICell;
      v28: ICell;
      tmp29: Integer;
      tmp30: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v27:=A[0].V.Clone;
      v28:=Scalar('INTEGER');
      v28.V.Put(Num(0));
      tmp29 := ArcBinary('-',v23,Num(1)).V.N;
      tmp30 := Num(1).V.N;
      while InLoop(v28,tmp29,tmp30) do begin
        ExCheckpoint;
        if ArcBinary('=',v22.V.Item(v28.V.N),v27).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        Advance(v28,tmp30);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p31(const A: array of ICell): ICell; { GetParamDcl }
    begin
      Result:=nil;
      CheckCount(A,0);
      v23.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExt.id')).V.Truth then begin
          H.Call('fScan.Error',[Num(25)]);
          Exit;
        end;
        if p26([H.Lookup('fScan.idno')]).V.Truth then begin
          H.Call('fScan.Error',[Num(38)]);
        end
        else
        if ArcBinary('=',H.Lookup('fScan.idno'),v24).V.Truth then begin
          H.Call('fScan.Error',[Num(49)]);
        end
        else begin
          v22.V.Item(v23.V.N).V.Put(H.Lookup('fScan.idno'));
          H.Call('fScan.SetMode',[H.Lookup('fScan.idno'),H.Lookup('fExt.Var')]);
          Builtin('INC',[v23]);
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExt.rpar')).V.Truth then begin
          Break;
        end;
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExt.coma')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fExt.coma')]);
          Exit;
        end;
      end;
      H.Call('fScan.GetSy',[]);
      if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExt.EOL')).V.Truth then begin
        H.Call('fScan.Error',[Num(16)]);
      end;
    end;
    function p32(const A: array of ICell): ICell; { Dimension }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fScan.SetWork',[H.Lookup('fExt.ass')]);
      while True do begin
        ExCheckpoint;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExt.id')).V.Truth then begin
          H.Call('fScan.Error',[Num(25)]);
          Exit;
        end;
        if p26([H.Lookup('fScan.idno')]).V.Truth then begin
          H.Call('fScan.SetMode',[H.Lookup('fScan.idno'),H.Lookup('fExt.Array')]);
        end
        else begin
          H.Call('fScan.ErrorId',[Num(8)]);
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExt.EOL')).V.Truth then begin
          Exit;
        end;
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExt.coma')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fExt.coma')]);
          Exit;
        end;
      end;
    end;
    function p33(const A: array of ICell): ICell; { TypeDcl }
    var
      v34: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v34:=H.NewValue('fScan.Types');
      H.Call('fScan.SetWork',[H.Lookup('fExt.ass')]);
      v34.V.Put(H.Call('fScan.Types',[Builtin('ORD',[H.Lookup('fScan.sy')])]));
      while True do begin
        ExCheckpoint;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExt.id')).V.Truth then begin
          H.Call('fScan.Error',[Num(25)]);
          Exit;
        end;
        if ArcBinary('=',H.Lookup('fScan.idno'),v24).V.Truth then begin
          H.Call('fExt.ChangeType',[v34]);
          if v25.V.Truth then begin
            H.Call('fScan.Error',[Num(50)]);
          end;
        end
        else
        if p26([H.Lookup('fScan.idno')]).V.Truth then begin
          H.Call('fScan.SetType',[H.Lookup('fScan.idno'),v34]);
        end
        else begin
          H.Call('fScan.ErrorId',[Num(8)]);
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExt.EOL')).V.Truth then begin
          Exit;
        end;
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExt.coma')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fExt.coma')]);
          Exit;
        end;
      end;
    end;
    function p35(const A: array of ICell): ICell; { AfterDcl }
    begin
      Result:=nil;
      CheckCount(A,0);
      while True do begin
        ExCheckpoint;
        H.Call('fScan.NewLine',[]);
        H.Call('fScan.SetWork',[H.Lookup('fExt.dcl')]);
        H.Call('fScan.GetSy',[]);
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExt.dim')).V.Truth then begin
          p32([]);
        end
        else
        if ArcBinary('<=',Builtin('ORD',[H.Lookup('fScan.sy')]),Builtin('ORD',[H.Lookup('fExt.char')])).V.Truth then begin
          p33([]);
        end
        else begin
          H.Call('fScan.BackUp',[]);
          H.Call('fScan.SetWork',[H.Lookup('fExt.kw')]);
          H.Call('fScan.GetSy',[]);
          if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExt.end')).V.Truth then begin
            H.Call('fScan.GetSy',[]);
            if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExt.EOL')).V.Truth then begin
              H.Call('fScan.Error',[Num(16)]);
            end;
            Exit;
          end
          else begin
            H.Call('fScan.Error',[Num(48)]);
            p21([]);
            Exit;
          end;
        end;
      end;
    end;
    function p36(const A: array of ICell): ICell; { Forward }
    var
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
      tmp41: Integer;
      tmp42: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v37:=H.NewValue('fScan.Types');
      v38:=Scalar('INTEGER');
      v39:=Scalar('INTEGER');
      v40:=H.NewValue('fScan.Idname');
      H.Call('fScan.NewLine',[]);
      H.Call('fScan.SetWork',[H.Lookup('fExt.dcl')]);
      H.Call('fScan.GetSy',[]);
      v37.V.Put(H.Lookup('fExt.Undef'));
      if ArcBinary('<=',Builtin('ORD',[H.Lookup('fScan.sy')]),Builtin('ORD',[H.Lookup('fExt.char')])).V.Truth then begin
        v37.V.Put(H.Call('fScan.Types',[Builtin('ORD',[H.Lookup('fScan.sy')])]));
        H.Call('fScan.GetSy',[]);
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExt.subr')).V.Truth then begin
          H.Call('fScan.Error',[Num(50)]);
        end;
      end;
      v25.V.Put(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExt.subr')));
      if Bool(ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExt.func')).V.Truth and ArcUnary('NOT',v25).V.Truth).V.Truth then begin
        H.Call('fScan.Error',[Num(47)]);
        p21([]);
        Exit;
      end;
      H.Call('fScan.SetWork',[H.Lookup('fExt.ass')]);
      H.Call('fScan.GetSy',[]);
      if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExt.id')).V.Truth then begin
        H.Call('fScan.Error',[Num(25)]);
        p21([]);
        Exit;
      end;
      if ArcBinary('=',v37,H.Lookup('fExt.Undef')).V.Truth then begin
        v37.V.Put(H.Call('fScan.GetType',[H.Lookup('fScan.idno')]));
      end;
      if v25.V.Truth then begin
        v37.V.Put(H.Lookup('fExt.Undef'));
      end;
      H.Call('fScan.IdStr',[H.Lookup('fScan.idno'),v40]);
      v24.V.Put(H.Lookup('fScan.idno'));
      if H.Call('fExt.PutSubProg',[v40,v37,Bool(False)]).V.Truth then begin
        H.Call('fScan.ErrorId',[Num(7)]);
        p21([]);
        Exit;
      end;
      H.Call('fScan.GetSy',[]);
      if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExt.EOL')).V.Truth then begin
        v23.V.Put(Num(0));
      end
      else begin
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExt.lpar')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fExt.lpar')]);
          p21([]);
          Exit;
        end;
        p31([]);
      end;
      p35([]);
      v38.V.Put(Num(0));
      tmp41 := ArcBinary('-',v23,Num(1)).V.N;
      tmp42 := Num(1).V.N;
      while InLoop(v38,tmp41,tmp42) do begin
        ExCheckpoint;
        v39.V.Put(v22.V.Item(v38.V.N));
        H.Call('fExt.PutParam',[H.Call('fScan.GetMode',[v39]),H.Call('fScan.GetType',[v39])]);
        H.Call('fScan.DelId',[v39]);
        H.Call('fScan.SetMode',[v39,H.Lookup('fExt.Empty')]);
        Advance(v38,tmp42);
      end;
      H.Call('fScan.DelId',[v24]);
      H.Call('fScan.SetMode',[v24,H.Lookup('fExt.Empty')]);
    end;
    function p43(const A: array of ICell): ICell; { PutSubProg }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v44:=A[0];
      v45:=A[1].V.Clone;
      v46:=A[2].V.Clone;
      v47:=Scalar('ADDRESS');
      v48:=Scalar('ADDRESS');
      v49:=Scalar('INTEGER');
      v50:=Scalar('CHAR');
      v13.V.Put(Bool(False));
      if ArcBinary('=',v11,Scalar('ADDRESS')).V.Truth then begin
        H.Call('fExt.Give',[v47,H.Call('fExt.TSIZE',[ArcRecord(['ID','tp','re','PL','next'],[H.NewValue('fScan.Idname'),H.NewValue('fScan.Types'),Scalar('BOOLEAN'),H.NewValue('fScan.PointPS'),Scalar('ADDRESS')])])]);
        v11.V.Put(v47);
      end
      else begin
        v47.V.Put(v11);
        while ArcBinary('#',v47,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',v47.V.Deref.V.Field('ID'),v44).V.Truth then begin
            v13.V.Put(v47.V.Deref.V.Field('re'));
            StoreValue(v47.V.Deref.V.Field('re'),v46);
            Exit(Bool(True).V.Clone);
          end;
          v48.V.Put(v47);
          v47.V.Put(v47.V.Deref.V.Field('next'));
        end;
        H.Call('fExt.Give',[v47,H.Call('fExt.TSIZE',[ArcRecord(['ID','tp','re','PL','next'],[H.NewValue('fScan.Idname'),H.NewValue('fScan.Types'),Scalar('BOOLEAN'),H.NewValue('fScan.PointPS'),Scalar('ADDRESS')])])]);
        StoreValue(v48.V.Deref.V.Field('next'),v47);
      end;
      v12.V.Put(v47);
      v49.V.Put(ArcUnary('-',Num(1)));
      repeat
        ExCheckpoint;
        Builtin('INC',[v49]);
        v50.V.Put(v44.V.Item(v49.V.N));
        StoreValue(v47.V.Deref.V.Field('ID').V.Item(v49.V.N),v50);
      until ArcBinary('=',v50,v10).V.Truth;
      StoreValue(v47.V.Deref.V.Field('tp'),v45);
      StoreValue(v47.V.Deref.V.Field('re'),v46);
      StoreValue(v47.V.Deref.V.Field('PL'),Scalar('ADDRESS'));
      StoreValue(v47.V.Deref.V.Field('next'),Scalar('ADDRESS'));
      Exit(Bool(False).V.Clone);
    end;
    function p51(const A: array of ICell): ICell; { WasRealised }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v13.V.Clone);
    end;
    function p52(const A: array of ICell): ICell; { ChangeType }
    var
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v53:=A[0].V.Clone;
      StoreValue(v12.V.Deref.V.Field('tp'),v53);
    end;
    function p55(const A: array of ICell): ICell; { PutParam }
    var
      v56: ICell;
      v57: ICell;
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v56:=A[0].V.Clone;
      v57:=A[1].V.Clone;
      v58:=H.NewValue('fScan.PointPS');
      if ArcBinary('=',v12.V.Deref.V.Field('PL'),Scalar('ADDRESS')).V.Truth then begin
        H.Call('fExt.Give',[v54,H.Call('fExt.TSIZE',[H.Lookup('fScan.ParListS')])]);
        StoreValue(v12.V.Deref.V.Field('PL'),v54);
        StoreValue(v54.V.Deref.V.Field('m'),v56);
        StoreValue(v54.V.Deref.V.Field('t'),v57);
        StoreValue(v54.V.Deref.V.Field('next'),Scalar('ADDRESS'));
        Exit;
      end;
      H.Call('fExt.Give',[v58,H.Call('fExt.TSIZE',[H.Lookup('fScan.ParListS')])]);
      StoreValue(v54.V.Deref.V.Field('next'),v58);
      v54.V.Put(v58);
      StoreValue(v58.V.Deref.V.Field('m'),v56);
      StoreValue(v58.V.Deref.V.Field('t'),v57);
      StoreValue(v58.V.Deref.V.Field('next'),Scalar('ADDRESS'));
    end;
    function p60(const A: array of ICell): ICell; { SetParList }
    var
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v61:=A[0].V.Clone;
      v59.V.Put(v61);
    end;
    function p62(const A: array of ICell): ICell; { GetParam }
    var
      v63: ICell;
      v64: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v63:=A[0];
      v64:=A[1];
      if ArcBinary('=',v59,Scalar('ADDRESS')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v63.V.Put(v59.V.Deref.V.Field('m'));
      v64.V.Put(v59.V.Deref.V.Field('t'));
      v59.V.Put(v59.V.Deref.V.Field('next'));
      Exit(Bool(True).V.Clone);
    end;
    function p65(const A: array of ICell): ICell; { InitForw }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fExt.InitHeap',[]);
      v11.V.Put(Scalar('ADDRESS'));
    end;
  begin
    Result:=nil;
    p1([]);
    v10:=Character(0);
    v11:=Scalar('ADDRESS');
    v12:=Scalar('ADDRESS');
    v13:=Scalar('BOOLEAN');
    v14:=Scalar('ADDRESS');
    v22:=ArcVector(Num(0),Num(99),Scalar('INTEGER'));
    v23:=Scalar('INTEGER');
    v24:=Scalar('INTEGER');
    v25:=Scalar('BOOLEAN');
    v54:=H.NewValue('fScan.PointPS');
    v59:=H.NewValue('fScan.PointPS');
    if Entry='HeapSupport' then Exit(p1(Args));
    if Entry='SetSubProgList' then Exit(p15(Args));
    if Entry='ExistSubProg' then Exit(p16(Args));
    if Entry='SkipToEnd' then Exit(p21(Args));
    if Entry='InParamSet' then Exit(p26(Args));
    if Entry='GetParamDcl' then Exit(p31(Args));
    if Entry='Dimension' then Exit(p32(Args));
    if Entry='TypeDcl' then Exit(p33(Args));
    if Entry='AfterDcl' then Exit(p35(Args));
    if Entry='Forward' then Exit(p36(Args));
    if Entry='PutSubProg' then Exit(p43(Args));
    if Entry='WasRealised' then Exit(p51(Args));
    if Entry='ChangeType' then Exit(p52(Args));
    if Entry='PutParam' then Exit(p55(Args));
    if Entry='SetParList' then Exit(p60(Args));
    if Entry='GetParam' then Exit(p62(Args));
    if Entry='InitForw' then Exit(p65(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['fExt.Array']);
  H.Require(['fExt.Body']);
  H.Require(['fExt.ChangeType']);
  H.Require(['fExt.EOL']);
  H.Require(['fExt.Empty']);
  H.Require(['fExt.Give']);
  H.Require(['fExt.InitHeap']);
  H.Require(['fExt.PutParam']);
  H.Require(['fExt.PutSubProg']);
  H.Require(['fExt.TSIZE']);
  H.Require(['fExt.Undef']);
  H.Require(['fExt.Var']);
  H.Require(['fExt.ass']);
  H.Require(['fExt.char']);
  H.Require(['fExt.coma']);
  H.Require(['fExt.dcl']);
  H.Require(['fExt.dim']);
  H.Require(['fExt.end']);
  H.Require(['fExt.func']);
  H.Require(['fExt.id']);
  H.Require(['fExt.kw']);
  H.Require(['fExt.lpar']);
  H.Require(['fExt.rpar']);
  H.Require(['fExt.subr']);
  H.Require(['fHeap.Allocate']);
  H.Require(['fHeap.SetAbort']);
  H.Require(['fScan.BackUp']);
  H.Require(['fScan.DelId']);
  H.Require(['fScan.Error']);
  H.Require(['fScan.ErrorId']);
  H.Require(['fScan.Expected']);
  H.Require(['fScan.Fault']);
  H.Require(['fScan.GetMode']);
  H.Require(['fScan.GetSy']);
  H.Require(['fScan.GetType']);
  H.Require(['fScan.IdStr']);
  H.Require(['fScan.Idname']);
  H.Require(['fScan.Mode']);
  H.Require(['fScan.NewLine']);
  H.Require(['fScan.ParListS']);
  H.Require(['fScan.PointPS']);
  H.Require(['fScan.SetMode']);
  H.Require(['fScan.SetType']);
  H.Require(['fScan.SetWork']);
  H.Require(['fScan.Types']);
  H.Require(['fScan.idno']);
  H.Require(['fScan.sy']);
  Result:=Main([]);
end;
end.
