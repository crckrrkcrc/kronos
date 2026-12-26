unit cdsSeq;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { cdsSeq }
  var
    v7: ICell;
    v8: ICell;
    v9: ICell;
    v10: ICell;
    v11: ICell;
    v12: ICell;
    v40: ICell;
    v41: ICell;
    v42: ICell;
    function p1(const A: array of ICell): ICell; { Min }
    var
      v2: ICell;
      v3: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v2:=A[0].V.Clone;
      v3:=A[1].V.Clone;
      if ArcBinary('<',v2,v3).V.Truth then begin
        Exit(v2.V.Clone);
      end
      else begin
        Exit(v3.V.Clone);
      end;
    end;
    function p4(const A: array of ICell): ICell; { Max }
    var
      v5: ICell;
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v5:=A[0].V.Clone;
      v6:=A[1].V.Clone;
      if ArcBinary('>',v5,v6).V.Truth then begin
        Exit(v5.V.Clone);
      end
      else begin
        Exit(v6.V.Clone);
      end;
    end;
    function p13(const A: array of ICell): ICell; { Connect }
    var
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
      tmp27: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v14:=A[0].V.Clone;
      v15:=A[1].V.Clone;
      v16:=A[2].V.Clone;
      v17:=A[3].V.Clone;
      v18:=A[4].V.Clone;
      v19:=A[5].V.Clone;
      v20:=A[6].V.Clone;
      v21:=Scalar('INTEGER');
      v22:=Scalar('INTEGER');
      v23:=Scalar('INTEGER');
      v24:=Scalar('INTEGER');
      v25:=Scalar('INTEGER');
      v26:=Scalar('INTEGER');
      tmp27:=v20.V.Deref;
      v22.V.Put(ArcBinary('-',ArcBinary('+',ArcField(H,[tmp27],'Size','ModelMisc.Size'),v18),H.Lookup('pedPbl.Overlay')));
      v21.V.Put(ArcBinary('*',v22,v22));
      v23.V.Put(ArcBinary('-',ArcField(H,[tmp27],'X2','ModelMisc.X2'),ArcField(H,[tmp27],'X1','ModelMisc.X1')));
      v24.V.Put(ArcBinary('-',ArcField(H,[tmp27],'Y2','ModelMisc.Y2'),ArcField(H,[tmp27],'Y1','ModelMisc.Y1')));
      v25.V.Put(ArcBinary('-',v16,v14));
      v26.V.Put(ArcBinary('-',v17,v15));
      Exit(Bool(Bool(Bool(Bool(Bool(ArcBinary('#',ArcBinary('>=',ArcBinary('-',ArcBinary('*',v25,ArcBinary('-',ArcField(H,[tmp27],'Y1','ModelMisc.Y1'),v15)),ArcBinary('*',v26,ArcBinary('-',ArcField(H,[tmp27],'X1','ModelMisc.X1'),v14))),Num(0)),ArcBinary('>=',ArcBinary('-',ArcBinary('*',v25,ArcBinary('-',ArcField(H,[tmp27],'Y2','ModelMisc.Y2'),v15)),ArcBinary('*',v26,ArcBinary('-',ArcField(H,[tmp27],'X2','ModelMisc.X2'),v14))),Num(0))).V.Truth and ArcBinary('#',ArcBinary('>=',ArcBinary('-',ArcBinary('*',v23,ArcBinary('-',v15,ArcField(H,[tmp27],'Y1','ModelMisc.Y1'))),ArcBinary('*',v24,ArcBinary('-',v14,ArcField(H,[tmp27],'X1','ModelMisc.X1')))),Num(0)),ArcBinary('>=',ArcBinary('-',ArcBinary('*',v23,ArcBinary('-',v17,ArcField(H,[tmp27],'Y1','ModelMisc.Y1'))),ArcBinary('*',v24,ArcBinary('-',v16,ArcField(H,[tmp27],'X1','ModelMisc.X1')))),Num(0))).V.Truth).V.Truth or ArcBinary('<',H.Call('pedTopology.Len',[v14,v15,v16,v17,ArcField(H,[tmp27],'X1','ModelMisc.X1'),ArcField(H,[tmp27],'Y1','ModelMisc.Y1')]),v21).V.Truth).V.Truth or ArcBinary('<',H.Call('pedTopology.Len',[v14,v15,v16,v17,ArcField(H,[tmp27],'X2','ModelMisc.X2'),ArcField(H,[tmp27],'Y2','ModelMisc.Y2')]),v21).V.Truth).V.Truth or ArcBinary('<',H.Call('pedTopology.Len',[ArcField(H,[tmp27],'X1','ModelMisc.X1'),ArcField(H,[tmp27],'Y1','ModelMisc.Y1'),ArcField(H,[tmp27],'X2','ModelMisc.X2'),ArcField(H,[tmp27],'Y2','ModelMisc.Y2'),v14,v15]),v21).V.Truth).V.Truth or ArcBinary('<',H.Call('pedTopology.Len',[ArcField(H,[tmp27],'X1','ModelMisc.X1'),ArcField(H,[tmp27],'Y1','ModelMisc.Y1'),ArcField(H,[tmp27],'X2','ModelMisc.X2'),ArcField(H,[tmp27],'Y2','ModelMisc.Y2'),v16,v17]),v21).V.Truth).V.Clone);
    end;
    function p28(const A: array of ICell): ICell; { Areas }
    var
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
      tmp36: ICell;
      tmp37: Integer;
      tmp38: Integer;
      tmp39: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v29:=A[0].V.Clone;
      v30:=Scalar('INTEGER');
      v31:=Scalar('INTEGER');
      v32:=Scalar('INTEGER');
      v33:=Scalar('ADDRESS');
      v34:=Scalar('ADDRESS');
      v35:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('=',H.Call('Model.Tag',[v29]),H.Lookup('ModelMisc.signal'))]);
      v9.V.Put(Num(0));
      v10.V.Put(Num(1));
      H.Call('ModelMisc.StartConductor',[v29]);
      v8.V.Put(Num(0));
      while ArcUnary('NOT',H.Lookup('ModelMisc.Empty')).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v8]);
        H.Call('ModelMisc.NextConductor',[]);
      end;
      H.Call('cdsHeap.Allocate',[v7,ArcBinary('*',v8,Builtin('SIZE',[ArcRecord(['minX','minY','maxX','maxY','Id','X1','X2','Y1','Y2','Size','Layer'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BITSET')])]))]);
      H.Call('ModelMisc.StartConductor',[v29]);
      v32.V.Put(Num(0));
      while ArcUnary('NOT',H.Lookup('ModelMisc.Empty')).V.Truth do begin
        ExCheckpoint;
        Builtin('ASSERT',[ArcBinary('<',v32,v8)]);
        tmp36:=v7.V.Deref.V.Item(v32.V.N);
        ArcField(H,[tmp36],'X1','ModelMisc.X1').V.Put(H.Lookup('ModelMisc.X1'));
        ArcField(H,[tmp36],'X2','ModelMisc.X2').V.Put(H.Lookup('ModelMisc.X2'));
        ArcField(H,[tmp36],'Y1','ModelMisc.Y1').V.Put(H.Lookup('ModelMisc.Y1'));
        ArcField(H,[tmp36],'Y2','ModelMisc.Y2').V.Put(H.Lookup('ModelMisc.Y2'));
        ArcField(H,[tmp36],'Size','ModelMisc.Size').V.Put(H.Lookup('ModelMisc.Size'));
        ArcField(H,[tmp36],'minX','ModelMisc.minX').V.Put(ArcBinary('-',p1([ArcField(H,[tmp36],'X1','ModelMisc.X1'),ArcField(H,[tmp36],'X2','ModelMisc.X2')]),ArcField(H,[tmp36],'Size','ModelMisc.Size')));
        ArcField(H,[tmp36],'maxX','ModelMisc.maxX').V.Put(ArcBinary('+',p4([ArcField(H,[tmp36],'X1','ModelMisc.X1'),ArcField(H,[tmp36],'X2','ModelMisc.X2')]),ArcField(H,[tmp36],'Size','ModelMisc.Size')));
        ArcField(H,[tmp36],'minY','ModelMisc.minY').V.Put(ArcBinary('-',p1([ArcField(H,[tmp36],'Y1','ModelMisc.Y1'),ArcField(H,[tmp36],'Y2','ModelMisc.Y2')]),ArcField(H,[tmp36],'Size','ModelMisc.Size')));
        ArcField(H,[tmp36],'maxY','ModelMisc.maxY').V.Put(ArcBinary('+',p4([ArcField(H,[tmp36],'Y1','ModelMisc.Y1'),ArcField(H,[tmp36],'Y2','ModelMisc.Y2')]),ArcField(H,[tmp36],'Size','ModelMisc.Size')));
        ArcField(H,[tmp36],'Layer','ModelMisc.Layer').V.Put(H.Lookup('ModelMisc.Layer'));
        ArcField(H,[tmp36],'Id','ModelMisc.Id').V.Put(v10);
        Builtin('INC',[v10]);
        Builtin('INC',[v9]);
        Builtin('INC',[v32]);
        H.Call('ModelMisc.NextConductor',[]);
      end;
      v35.V.Put(Builtin('ADR',[v7.V.Deref.V.Item(v8.V.N)]));
      v32.V.Put(Num(0));
      tmp37 := ArcBinary('-',v8,Num(1)).V.N;
      tmp38 := Num(1).V.N;
      while InLoop(v32,tmp37,tmp38) do begin
        ExCheckpoint;
        tmp39:=v7.V.Deref.V.Item(v32.V.N);
        v33.V.Put(Builtin('ADR',[v7.V.Deref.V.Item(ArcBinary('+',v32,Num(1)).V.N)]));
        while ArcBinary('<',v33,v35).V.Truth do begin
          ExCheckpoint;
          if Bool(ArcBinary('#',ArcField(H,[tmp39],'Id','ModelMisc.Id'),v33.V.Deref.V.Field('Id')).V.Truth and ArcBinary('#',ArcBinary('*',ArcField(H,[tmp39],'Layer','ModelMisc.Layer'),v33.V.Deref.V.Field('Layer')),Scalar('BITSET')).V.Truth).V.Truth then begin
            if Bool(ArcUnary('NOT',Bool(Bool(Bool(ArcBinary('>=',ArcField(H,[tmp39],'minX','ModelMisc.minX'),v33.V.Deref.V.Field('maxX')).V.Truth or ArcBinary('>=',v33.V.Deref.V.Field('minX'),ArcField(H,[tmp39],'maxX','ModelMisc.maxX')).V.Truth).V.Truth or ArcBinary('>=',ArcField(H,[tmp39],'minY','ModelMisc.minY'),v33.V.Deref.V.Field('maxY')).V.Truth).V.Truth or ArcBinary('>=',v33.V.Deref.V.Field('minY'),ArcField(H,[tmp39],'maxY','ModelMisc.maxY')).V.Truth)).V.Truth and p13([ArcField(H,[tmp39],'X1','ModelMisc.X1'),ArcField(H,[tmp39],'Y1','ModelMisc.Y1'),ArcField(H,[tmp39],'X2','ModelMisc.X2'),ArcField(H,[tmp39],'Y2','ModelMisc.Y2'),ArcField(H,[tmp39],'Size','ModelMisc.Size'),ArcField(H,[tmp39],'Layer','ModelMisc.Layer'),v33]).V.Truth).V.Truth then begin
              v30.V.Put(ArcField(H,[tmp39],'Id','ModelMisc.Id'));
              v31.V.Put(v33.V.Deref.V.Field('Id'));
              v34.V.Put(Builtin('ADR',[v7.V.Deref.V.Item(Num(0).V.N)]));
              repeat
                ExCheckpoint;
                if ArcBinary('=',v34.V.Deref.V.Field('Id'),v30).V.Truth then begin
                  StoreValue(v34.V.Deref.V.Field('Id'),v31);
                end;
                Builtin('INC',[CastTo(Scalar('INTEGER'),v34),Builtin('SIZE',[ArcRecord(['minX','minY','maxX','maxY','Id','X1','X2','Y1','Y2','Size','Layer'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BITSET')])])]);
              until ArcBinary('>=',v34,v35).V.Truth;
              Builtin('DEC',[v9]);
            end;
          end;
          Builtin('INC',[CastTo(Scalar('INTEGER'),v33),Builtin('SIZE',[ArcRecord(['minX','minY','maxX','maxY','Id','X1','X2','Y1','Y2','Size','Layer'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BITSET')])])]);
        end;
        Advance(v32,tmp38);
      end;
    end;
    function p43(const A: array of ICell): ICell; { MarkPin }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      tmp48: Integer;
      tmp49: Integer;
      tmp50: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v44:=A[0].V.Clone;
      v45:=Scalar('INTEGER');
      v46:=Scalar('INTEGER');
      v47:=Scalar('INTEGER');
      H.Call('ModelMisc.PinLocation',[v44,v46,v47]);
      v45.V.Put(Num(0));
      tmp48 := ArcBinary('-',v8,Num(1)).V.N;
      tmp49 := Num(1).V.N;
      while InLoop(v45,tmp48,tmp49) do begin
        ExCheckpoint;
        tmp50:=v7.V.Deref.V.Item(v45.V.N);
        if ArcBinary('<',H.Call('pedTopology.Len',[ArcField(H,[tmp50],'X1','ModelMisc.X1'),ArcField(H,[tmp50],'Y1','ModelMisc.Y1'),ArcField(H,[tmp50],'X2','ModelMisc.X2'),ArcField(H,[tmp50],'Y2','ModelMisc.Y2'),v46,v47]),ArcBinary('*',ArcField(H,[tmp50],'Size','ModelMisc.Size'),ArcField(H,[tmp50],'Size','ModelMisc.Size'))).V.Truth then begin
          if ArcBinary('<=',v41,Builtin('HIGH',[v40])).V.Truth then begin
            v40.V.Item(v41.V.N).V.Field('pin').V.Put(v44);
            v40.V.Item(v41.V.N).V.Field('ident').V.Put(ArcField(H,[tmp50],'Id','ModelMisc.Id'));
            if ArcBinary('>',ArcField(H,[tmp50],'Id','ModelMisc.Id'),v42).V.Truth then begin
              v42.V.Put(ArcField(H,[tmp50],'Id','ModelMisc.Id'));
            end;
            Builtin('INC',[v41]);
          end;
          Exit;
        end;
        Advance(v45,tmp49);
      end;
    end;
    function p51(const A: array of ICell): ICell; { Next }
    var
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v52:=A[0].V.Clone;
      v53:=A[1];
      v54:=A[2];
      v55:=Scalar('INTEGER');
      v56:=Scalar('INTEGER');
      if ArcBinary('#',v11,v52).V.Truth then begin
        p28([v52]);
        v41.V.Put(Num(0));
        v42.V.Put(ArcUnary('-',Num(1)));
        H.Call('Model.Iterate',[v52.V.Deref.V.Field('TiedPins'),Callback(@p43)]);
        v11.V.Put(v52);
        v12.V.Put(v42);
        H.Call('cdsHeap.Deallocate',[v7,ArcBinary('*',v8,Builtin('SIZE',[ArcRecord(['minX','minY','maxX','maxY','Id','X1','X2','Y1','Y2','Size','Layer'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BITSET')])]))]);
      end;
      if ArcBinary('=',v41,Num(0)).V.Truth then begin
        Exit;
      end;
      v56.V.Put(v12);
      v55.V.Put(v41);
      repeat
        ExCheckpoint;
        if ArcBinary('>=',v55,ArcBinary('-',v41,Num(1))).V.Truth then begin
          v55.V.Put(Num(0));
          Builtin('INC',[v56]);
          if ArcBinary('>',v56,v42).V.Truth then begin
            v56.V.Put(Num(0));
          end;
        end
        else begin
          Builtin('INC',[v55]);
        end;
      until Bool(ArcBinary('=',v40.V.Item(v55.V.N).V.Field('ident'),v56).V.Truth or ArcBinary('=',v56,v12).V.Truth).V.Truth;
      v12.V.Put(v56);
      H.Call('ModelMisc.PinLocation',[v40.V.Item(v55.V.N).V.Field('pin'),v53,v54]);
    end;
    function p57(const A: array of ICell): ICell; { PinNet }
    var
      v58: ICell;
      v59: ICell;
      v60: ICell;
      v61: ICell;
      v62: ICell;
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
      tmp68: Integer;
      tmp69: Integer;
      tmp70: Integer;
      tmp71: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v58:=A[0].V.Clone;
      v59:=A[1].V.Clone;
      v60:=Scalar('INTEGER');
      v61:=Scalar('INTEGER');
      v62:=Scalar('INTEGER');
      v63:=Scalar('INTEGER');
      v64:=Scalar('INTEGER');
      v65:=Scalar('INTEGER');
      v66:=Scalar('INTEGER');
      v67:=Scalar('INTEGER');
      if ArcBinary('#',v11,v58).V.Truth then begin
        p28([v58]);
        v41.V.Put(Num(0));
        v42.V.Put(ArcUnary('-',Num(1)));
        H.Call('Model.Iterate',[v58.V.Deref.V.Field('TiedPins'),Callback(@p43)]);
        v11.V.Put(v58);
        v12.V.Put(v42);
        H.Call('cdsHeap.Deallocate',[v7,ArcBinary('*',v8,Builtin('SIZE',[ArcRecord(['minX','minY','maxX','maxY','Id','X1','X2','Y1','Y2','Size','Layer'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BITSET')])]))]);
      end;
      if ArcBinary('=',v41,Num(0)).V.Truth then begin
        Exit;
      end;
      H.Call('ModelMisc.PinLocation',[v40.V.Item(Num(0).V.N).V.Field('pin'),v60,v61]);
      v64.V.Put(v40.V.Item(Num(0).V.N).V.Field('ident'));
      v66.V.Put(Num(1));
      tmp68 := ArcBinary('-',v41,Num(1)).V.N;
      tmp69 := Num(1).V.N;
      while InLoop(v66,tmp68,tmp69) do begin
        ExCheckpoint;
        if ArcBinary('#',v40.V.Item(v66.V.N).V.Field('ident'),v64).V.Truth then begin
          v65.V.Put(v40.V.Item(v66.V.N).V.Field('ident'));
          H.Call('ModelMisc.PinLocation',[v40.V.Item(v66.V.N).V.Field('pin'),v62,v63]);
          v59.V.Invoke([v60,v61,v62,v63]);
          v67.V.Put(v66);
          tmp70 := ArcBinary('-',v41,Num(1)).V.N;
          tmp71 := Num(1).V.N;
          while InLoop(v67,tmp70,tmp71) do begin
            ExCheckpoint;
            if ArcBinary('=',v40.V.Item(v67.V.N).V.Field('ident'),v65).V.Truth then begin
              v40.V.Item(v67.V.N).V.Field('ident').V.Put(v64);
            end;
            Advance(v67,tmp71);
          end;
        end;
        Advance(v66,tmp69);
      end;
    end;
  begin
    Result:=nil;
    v7:=Scalar('ADDRESS');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=H.NewValue('Model.Object');
    v12:=Scalar('INTEGER');
    v40:=ArcVector(Num(0),Num(399),ArcRecord(['pin','ident'],[H.NewValue('Model.Object'),Scalar('INTEGER')]));
    v41:=Scalar('INTEGER');
    v42:=Scalar('INTEGER');
    v11.V.Put(Scalar('ADDRESS'));
    v7.V.Put(Scalar('ADDRESS'));
    v9.V.Put(Num(0));
    if Entry='Min' then Exit(p1(Args));
    if Entry='Max' then Exit(p4(Args));
    if Entry='Connect' then Exit(p13(Args));
    if Entry='Areas' then Exit(p28(Args));
    if Entry='MarkPin' then Exit(p43(Args));
    if Entry='Next' then Exit(p51(Args));
    if Entry='PinNet' then Exit(p57(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Model.Iterate']);
  H.Require(['Model.Object']);
  H.Require(['Model.Tag']);
  H.Require(['ModelMisc.Empty']);
  H.Require(['ModelMisc.IterProc']);
  H.Require(['ModelMisc.Layer']);
  H.Require(['ModelMisc.NextConductor']);
  H.Require(['ModelMisc.PinLocation']);
  H.Require(['ModelMisc.Size']);
  H.Require(['ModelMisc.StartConductor']);
  H.Require(['ModelMisc.X1']);
  H.Require(['ModelMisc.X2']);
  H.Require(['ModelMisc.Y1']);
  H.Require(['ModelMisc.Y2']);
  H.Require(['ModelMisc.signal']);
  H.Require(['cdsHeap.Allocate']);
  H.Require(['cdsHeap.Deallocate']);
  H.Require(['pedPbl.Overlay']);
  H.Require(['pedTopology.Len']);
  Result:=Main([]);
end;
end.
