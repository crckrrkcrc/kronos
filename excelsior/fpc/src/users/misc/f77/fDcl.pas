unit fDcl;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { fDcl }
  var
    v1: ICell;
    v55: ICell;
    v56: ICell;
    v57: ICell;
    v58: ICell;
    v59: ICell;
    v82: ICell;
    v83: ICell;
    v99: ICell;
    function p2(const A: array of ICell): ICell; { GiveGW }
    var
      v3: ICell;
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v3:=Scalar('ADDRESS');
      v4:=Scalar('INTEGER');
      if ArcBinary('=',v1,Scalar('ADDRESS')).V.Truth then begin
        v4.V.Put(H.Lookup('fDcl.global'));
        Builtin('INC',[H.Lookup('fDcl.global')]);
      end
      else begin
        v3.V.Put(v1);
        v1.V.Put(v3.V.Deref.V.Field('next'));
        v4.V.Put(v3.V.Deref.V.Field('glo'));
        H.Call('fScan.Free',[v3,H.Call('fDcl.TSIZE',[ArcRecord(['glo','next'],[Scalar('INTEGER'),Scalar('ADDRESS')])])]);
      end;
      Exit(v4.V.Clone);
    end;
    function p5(const A: array of ICell): ICell; { FreeGW }
    var
      v6: ICell;
      v7: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v6:=A[0].V.Clone;
      v7:=Scalar('ADDRESS');
      if ArcBinary('=',v6,ArcBinary('-',H.Lookup('fDcl.global'),Num(1))).V.Truth then begin
        Builtin('DEC',[H.Lookup('fDcl.global')]);
      end
      else begin
        H.Call('fScan.Give',[v7,H.Call('fDcl.TSIZE',[ArcRecord(['glo','next'],[Scalar('INTEGER'),Scalar('ADDRESS')])])]);
        StoreValue(v7.V.Deref.V.Field('glo'),v6);
        StoreValue(v7.V.Deref.V.Field('next'),v1);
        v1.V.Put(v7);
      end;
    end;
    function p8(const A: array of ICell): ICell; { SubPrograms }
    var
      v9: ICell;
      v10: ICell;
      v11: ICell;
      v12: ICell;
      v13: ICell;
      v14: ICell;
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v9:=H.NewValue('fScan.Types');
      v10:=H.NewValue('fScan.Idname');
      v11:=H.NewValue('fScan.PointPS');
      v12:=Scalar('INTEGER');
      v13:=H.NewValue('fScan.Mode');
      v14:=Scalar('BOOLEAN');
      v15:=H.NewValue('fScan.Info');
      H.Call('fExt.SetSubProgList',[]);
      while H.Call('fExt.ExistSubProg',[v10,v9,v11,v14]).V.Truth do begin
        ExCheckpoint;
        v12.V.Put(H.Call('fScan.StrId',[v10]));
        if ArcBinary('#',v12,H.Lookup('fDcl.ModIdno')).V.Truth then begin
          H.Call('fScan.SetType',[v12,v9]);
          v15.V.Field('name').V.Put(v12);
          if ArcBinary('=',v9,H.Lookup('fDcl.Undef')).V.Truth then begin
            v13.V.Put(H.Lookup('fDcl.Subr'));
          end
          else begin
            v13.V.Put(H.Lookup('fDcl.Func'));
          end;
          H.Call('fScan.SetMode',[v12,v13]);
          v15.V.Field('offset').V.Put(H.Call('fGen.PutExt',[v12]));
          v15.V.Field('parlist').V.Put(v11);
          H.Call('fScan.GenObj',[v15]);
        end
        else
        if v14.V.Truth then begin
          H.Call('fScan.Fault',[Num(3)]);
        end;
      end;
    end;
    function p16(const A: array of ICell): ICell; { ArrDcl }
    var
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
      v28: ICell;
      v29: ICell;
      v30: ICell;
      tmp31: Integer;
      tmp32: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v17:=A[0].V.Clone;
      v18:=A[1].V.Clone;
      v19:=A[2].V.Clone;
      v20:=A[3].V.Clone;
      v21:=Scalar('INTEGER');
      v22:=Scalar('INTEGER');
      v23:=H.NewValue('fScan.Types');
      v24:=Scalar('WORD');
      v25:=Scalar('INTEGER');
      v26:=H.NewValue('fScan.Descriptor');
      v27:=H.NewValue('fScan.D');
      v28:=Scalar('INTEGER');
      v29:=Scalar('INTEGER');
      v30:=H.NewValue('fScan.Info');
      Builtin('ASSERT',[ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.lpar'))]);
      v25.V.Put(Num(0));
      repeat
        ExCheckpoint;
        H.Call('fScan.MarkPos1',[]);
        H.Call('fScan.GetSy',[]);
        if ArcUnary('NOT',H.Call('fExpr.Expr',[v23,v24])).V.Truth then begin
          H.Call('fScan.Error',[Num(24)]);
          Exit(Bool(True).V.Clone);
        end;
        if ArcBinary('#',v23,H.Lookup('fDcl.Int')).V.Truth then begin
          H.Call('fScan.Error',[Num(27)]);
          Exit(Bool(True).V.Clone);
        end;
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.col')).V.Truth then begin
          v21.V.Put(CastTo(Scalar('INTEGER'),v24));
          H.Call('fScan.MarkPos1',[]);
          H.Call('fScan.GetSy',[]);
          if ArcUnary('NOT',H.Call('fExpr.Expr',[v23,v24])).V.Truth then begin
            H.Call('fScan.Error',[Num(24)]);
            Exit(Bool(True).V.Clone);
          end;
          if ArcBinary('#',v23,H.Lookup('fDcl.Int')).V.Truth then begin
            H.Call('fScan.Error',[Num(27)]);
            Exit(Bool(True).V.Clone);
          end;
          if Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.coma')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.rpar')).V.Truth).V.Truth then begin
            v22.V.Put(CastTo(Scalar('INTEGER'),v24));
            if ArcBinary('<=',v22,v21).V.Truth then begin
              H.Call('fScan.Error',[Num(23)]);
              Exit(Bool(True).V.Clone);
            end;
          end
          else begin
            H.Call('fScan.Expected',[H.Lookup('fDcl.rpar')]);
            Exit(Bool(True).V.Clone);
          end;
        end
        else
        if Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.coma')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.rpar')).V.Truth).V.Truth then begin
          v21.V.Put(Num(1));
          v22.V.Put(CastTo(Scalar('INTEGER'),v24));
          if ArcBinary('<',CastTo(Scalar('INTEGER'),v24),Num(1)).V.Truth then begin
            H.Call('fScan.Error',[Num(23)]);
            Exit(Bool(True).V.Clone);
          end;
        end
        else begin
          H.Call('fScan.Expected',[H.Lookup('fDcl.rpar')]);
          Exit(Bool(True).V.Clone);
        end;
        Builtin('INC',[v25]);
        if ArcBinary('>',v25,Num(3)).V.Truth then begin
          H.Call('fScan.Error',[Num(28)]);
          Exit(Bool(True).V.Clone);
        end;
        v26.V.Item(ArcBinary('-',v25,Num(1)).V.N).V.Field('lo').V.Put(v21);
        v26.V.Item(ArcBinary('-',v25,Num(1)).V.N).V.Field('hi').V.Put(v22);
      until ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.rpar')).V.Truth;
      H.Call('fScan.Give',[v27,Num(6)]);
      v28.V.Put(Num(1));
      v29.V.Put(Num(0));
      tmp31 := ArcBinary('-',v25,Num(1)).V.N;
      tmp32 := Num(1).V.N;
      while InLoop(v29,tmp31,tmp32) do begin
        ExCheckpoint;
        StoreValue(v27.V.Deref.V.Item(v29.V.N).V.Field('lo'),v26.V.Item(v29.V.N).V.Field('lo'));
        StoreValue(v27.V.Deref.V.Item(v29.V.N).V.Field('hi'),v26.V.Item(v29.V.N).V.Field('hi'));
        v28.V.Put(ArcBinary('*',v28,ArcBinary('+',ArcBinary('-',v26.V.Item(v29.V.N).V.Field('hi'),v26.V.Item(v29.V.N).V.Field('lo')),Num(1))));
        Advance(v29,tmp32);
      end;
      if ArcBinary('#',v18,H.Lookup('fDcl.Undef')).V.Truth then begin
        H.Call('fScan.SetType',[v17,v18]);
      end;
      H.Call('fScan.SetMode',[v17,H.Lookup('fDcl.Array')]);
      v30.V.Field('name').V.Put(v17);
      if v19.V.Truth then begin
        v30.V.Field('offset').V.Put(v20);
      end
      else begin
        v30.V.Field('offset').V.Put(p2([]));
      end;
      Builtin('INC',[H.Lookup('fGen.MinPS'),v28]);
      H.Call('fGen.Alloc',[v28]);
      H.Call('fGen.sgw',[v30.V.Field('offset')]);
      v30.V.Field('dimension').V.Put(v25);
      v30.V.Field('param').V.Put(v19);
      v30.V.Field('desc').V.Put(v27);
      v30.V.Field('abs').V.Put(ArcBinary('-',v28,Num(1)));
      H.Call('fScan.GenObj',[v30]);
      H.Call('fScan.GetSy',[]);
      Exit(Bool(False).V.Clone);
    end;
    function p33(const A: array of ICell): ICell; { TypeDcl }
    var
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
      tmp38: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v34:=A[0].V.Clone;
      v35:=Scalar('INTEGER');
      v36:=H.NewValue('fScan.Info');
      v37:=Scalar('INTEGER');
      while True do begin
        ExCheckpoint;
        H.Call('fScan.GetSy',[]);
        v35.V.Put(H.Lookup('fScan.idno'));
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.id')).V.Truth then begin
          H.Call('fScan.Error',[Num(25)]);
          Break;
        end;
        tmp38 := H.Call('fScan.GetMode',[v35]).V.Clone;
        if Matches(tmp38,H.Lookup('fDcl.Array'),nil) then begin
          H.Call('fScan.SetType',[v35,v34]);
          H.Call('fScan.GetSy',[]);
        end else
        if Matches(tmp38,H.Lookup('fDcl.Var'),nil) then begin
          if ArcBinary('=',v35,H.Lookup('fDcl.ModIdno')).V.Truth then begin
            H.Call('fScan.SetType',[v35,v34]);
            H.Call('fExt.ChangeType',[v34]);
            H.Call('fScan.GetSy',[]);
            if ArcBinary('#',H.Lookup('fDcl.self'),H.Lookup('fDcl.function')).V.Truth then begin
              H.Call('fScan.Error',[Num(52)]);
            end;
          end
          else begin
            v36.V.Field('name').V.Put(v35);
            H.Call('fScan.Unpack',[v36]);
            if v36.V.Field('param').V.Truth then begin
              H.Call('fScan.GetSy',[]);
              H.Call('fScan.SetType',[v35,v34]);
              if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.lpar')).V.Truth then begin
                v37.V.Put(v36.V.Field('offset'));
                H.Call('fScan.DelObj',[v35]);
                if p16([v35,v34,Bool(True),v37]).V.Truth then begin
                  Break;
                end;
              end;
            end
            else begin
              H.Call('fScan.ErrorId',[Num(1)]);
              Exit;
            end;
          end;
        end else
        if Matches(tmp38,H.Lookup('fDcl.Empty'),nil) then begin
          H.Call('fScan.SetType',[v35,v34]);
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.lpar')).V.Truth then begin
            H.Call('fScan.SetMode',[v35,H.Lookup('fDcl.Var')]);
            v36.V.Field('name').V.Put(v35);
            v36.V.Field('param').V.Put(Bool(False));
            v36.V.Field('offset').V.Put(p2([]));
            H.Call('fScan.GenObj',[v36]);
          end
          else
          if p16([v35,v34,Bool(False),v37]).V.Truth then begin
            Break;
          end;
        end else
        begin
          H.Call('fScan.ErrorId',[Num(1)]);
          Break;
        end;
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.EOL')).V.Truth then begin
          Break;
        end
        else
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.coma')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fDcl.coma')]);
          Break;
        end;
      end;
    end;
    function p39(const A: array of ICell): ICell; { Implicit }
    var
      v40: ICell;
      v41: ICell;
      v42: ICell;
      v43: ICell;
      tmp44: Integer;
      tmp45: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v40:=Scalar('BOOLEAN');
      v41:=Scalar('CHAR');
      v42:=Scalar('CHAR');
      v43:=H.NewValue('fScan.Types');
      while True do begin
        ExCheckpoint;
        H.Call('fScan.SetWork',[H.Lookup('fDcl.kw')]);
        H.Call('fScan.GetSy',[]);
        if ArcBinary('>',Builtin('ORD',[H.Lookup('fScan.sy')]),Builtin('ORD',[H.Lookup('fDcl.char')])).V.Truth then begin
          H.Call('fScan.Error',[Num(22)]);
          Break;
        end
        else begin
          v43.V.Put(H.Call('fScan.Types',[Builtin('ORD',[H.Lookup('fScan.sy')])]));
        end;
        H.Call('fScan.SetWork',[H.Lookup('fDcl.ass')]);
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.lpar')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fDcl.lpar')]);
          Break;
        end;
        v40.V.Put(Bool(False));
        repeat
          ExCheckpoint;
          if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.rpar')).V.Truth then begin
            v40.V.Put(Bool(True));
            H.Call('fScan.GetSy',[]);
            if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.EOL')).V.Truth then begin
              Break;
            end
            else
            if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.coma')).V.Truth then begin
              H.Call('fScan.Expected',[H.Lookup('fDcl.coma')]);
              Break;
            end;
          end
          else
          if H.Call('fScan.GetLetter',[v41]).V.Truth then begin
            H.Call('fScan.GetSy',[]);
            if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.coma')).V.Truth then begin
              v42.V.Put(v41);
            end
            else
            if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.minus')).V.Truth then begin
              if ArcUnary('NOT',H.Call('fScan.GetLetter',[v42])).V.Truth then begin
                Break;
              end;
              if ArcBinary('>=',Builtin('ORD',[v41]),Builtin('ORD',[v42])).V.Truth then begin
                H.Call('fScan.Error',[Num(23)]);
              end;
              H.Call('fScan.GetSy',[]);
              if Bool(ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.coma')).V.Truth and ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.rpar')).V.Truth).V.Truth then begin
                H.Call('fScan.Error',[Num(23)]);
                Break;
              end;
            end
            else
            if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.rpar')).V.Truth then begin
              v42.V.Put(v41);
            end
            else begin
              H.Call('fScan.Error',[Num(23)]);
              Break;
            end;
            v41.V.Put(v41);
            tmp44 := v42.V.N;
            tmp45 := Num(1).V.N;
            while InLoop(v41,tmp44,tmp45) do begin
              ExCheckpoint;
              H.Lookup('fScan.Default').V.Item(v41.V.N).V.Put(CastTo(Scalar('CHAR'),Builtin('ORD',[v43])));
              Advance(v41,tmp45);
            end;
          end
          else begin
            Break;
          end;
        until v40.V.Truth;
      end;
    end;
    function p46(const A: array of ICell): ICell; { Param }
    var
      v47: ICell;
      v48: ICell;
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v47:=H.NewValue('fScan.Types');
      v48:=Scalar('WORD');
      v49:=H.NewValue('fScan.Info');
      H.Call('fScan.GetSy',[]);
      if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.lpar')).V.Truth then begin
        H.Call('fScan.Expected',[H.Lookup('fDcl.lpar')]);
      end
      else begin
        H.Call('fScan.SetWork',[H.Lookup('fDcl.ass')]);
        while True do begin
          ExCheckpoint;
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.id')).V.Truth then begin
            H.Call('fScan.Error',[Num(25)]);
            Break;
          end;
          if ArcBinary('=',H.Call('fScan.GetMode',[H.Lookup('fScan.idno')]),H.Lookup('fDcl.Empty')).V.Truth then begin
            H.Call('fScan.SetMode',[H.Lookup('fScan.idno'),H.Lookup('fDcl.Const')]);
            v49.V.Field('name').V.Put(H.Lookup('fScan.idno'));
          end
          else
          if ArcBinary('=',H.Call('fScan.GetMode',[H.Lookup('fScan.idno')]),H.Lookup('fDcl.Var')).V.Truth then begin
            v49.V.Field('name').V.Put(H.Lookup('fScan.idno'));
            H.Call('fScan.Unpack',[v49]);
            if v49.V.Field('param').V.Truth then begin
              H.Call('fScan.Error',[Num(30)]);
              Break;
            end;
            p5([v49.V.Field('offset')]);
            H.Call('fScan.DelObj',[H.Lookup('fScan.idno')]);
            H.Call('fScan.SetMode',[H.Lookup('fScan.idno'),H.Lookup('fDcl.Const')]);
            if ArcBinary('=',H.Lookup('fScan.idno'),H.Lookup('fDcl.ModIdno')).V.Truth then begin
              H.Call('fScan.Fault',[Num(2)]);
            end;
          end
          else begin
            H.Call('fScan.ErrorId',[Num(1)]);
          end;
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.eqv')).V.Truth then begin
            H.Call('fScan.Expected',[H.Lookup('fDcl.eqv')]);
            Break;
          end;
          H.Call('fScan.MarkPos1',[]);
          H.Call('fScan.GetSy',[]);
          if H.Call('fExpr.Expr',[v47,v48]).V.Truth then begin
            if ArcBinary('#',H.Call('fScan.GetType',[v49.V.Field('name')]),v47).V.Truth then begin
              H.Call('fScan.Error',[Num(26)]);
              Break;
            end
            else begin
              v49.V.Field('offset').V.Put(CastTo(Scalar('INTEGER'),v48));
              H.Call('fScan.GenObj',[v49]);
            end;
          end
          else begin
            H.Call('fScan.Error',[Num(24)]);
            Break;
          end;
          if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.rpar')).V.Truth then begin
            H.Call('fScan.GetSy',[]);
            if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.EOL')).V.Truth then begin
              H.Call('fScan.Error',[Num(16)]);
            end;
            Exit;
          end
          else
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.coma')).V.Truth then begin
            H.Call('fScan.Expected',[H.Lookup('fDcl.coma')]);
            Exit;
          end;
        end;
        H.Call('fScan.SetMode',[v49.V.Field('name'),H.Lookup('fDcl.Empty')]);
        H.Call('fScan.SetType',[v49.V.Field('name'),H.Lookup('fDcl.Undef')]);
        H.Call('fScan.DelId',[v49.V.Field('name')]);
      end;
    end;
    function p50(const A: array of ICell): ICell; { Dimens }
    var
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v51:=Scalar('INTEGER');
      v52:=Scalar('INTEGER');
      v53:=H.NewValue('fScan.Info');
      v54:=Scalar('BOOLEAN');
      while True do begin
        ExCheckpoint;
        v54.V.Put(Bool(False));
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.id')).V.Truth then begin
          H.Call('fScan.Error',[Num(25)]);
          Break;
        end;
        v51.V.Put(H.Lookup('fScan.idno'));
        if ArcBinary('=',H.Call('fScan.GetMode',[v51]),H.Lookup('fDcl.Var')).V.Truth then begin
          v53.V.Field('name').V.Put(v51);
          H.Call('fScan.Unpack',[v53]);
          if ArcBinary('=',v51,H.Lookup('fDcl.ModIdno')).V.Truth then begin
            H.Call('fScan.Fault',[Num(1)]);
          end;
          if v53.V.Field('param').V.Truth then begin
            v54.V.Put(Bool(True));
            v52.V.Put(v53.V.Field('offset'));
            H.Call('fScan.DelObj',[v51]);
          end
          else begin
            H.Call('fScan.ErrorId',[Num(1)]);
            Exit;
          end;
        end
        else
        if ArcBinary('#',H.Call('fScan.GetMode',[v51]),H.Lookup('fDcl.Empty')).V.Truth then begin
          H.Call('fScan.ErrorId',[Num(1)]);
          Exit;
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.lpar')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fDcl.lpar')]);
          Break;
        end;
        if p16([v51,H.Lookup('fDcl.Undef'),v54,v52]).V.Truth then begin
          Break;
        end
        else
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.EOL')).V.Truth then begin
          Break;
        end
        else
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.coma')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fDcl.coma')]);
          Break;
        end;
      end;
    end;
    function p60(const A: array of ICell): ICell; { InitDcl }
    begin
      Result:=nil;
      CheckCount(A,0);
      v59.V.Put(Bool(False));
    end;
    function p61(const A: array of ICell): ICell; { MainBegin }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v58.V.Truth then begin
        H.Lookup('fDcl.self').V.Put(H.Lookup('fDcl.main'));
        if v59.V.Truth then begin
          H.Call('fScan.Fault',[Num(9)]);
        end;
        H.Call('fGen.InitGen',[ArcUnary('-',Num(1))]);
        H.Lookup('fDcl.ModIdno').V.Put(Num(1000000));
        v58.V.Put(Bool(False));
        p8([]);
        v59.V.Put(Bool(True));
      end;
    end;
    function p62(const A: array of ICell): ICell; { LocFuncDcl }
    var
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
      v73: ICell;
      v74: ICell;
      v75: ICell;
      tmp76: Integer;
      tmp77: Integer;
      tmp78: Integer;
      tmp79: Integer;
      tmp80: Integer;
      tmp81: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v63:=Scalar('INTEGER');
      v64:=Scalar('INTEGER');
      v65:=Scalar('INTEGER');
      v66:=Scalar('ADDRESS');
      v67:=Scalar('ADDRESS');
      v68:=H.NewValue('fScan.PointP');
      v69:=H.NewValue('fScan.Info');
      v70:=H.NewValue('fScan.Types');
      v71:=H.NewValue('fScan.Types');
      v72:=Scalar('WORD');
      v73:=Scalar('BOOLEAN');
      v74:=H.NewValue('fScan.ParList');
      v75:=ArcVector(Num(0),Num(5),Scalar('INTEGER'));
      v63.V.Put(H.Lookup('fScan.idno'));
      if ArcBinary('=',H.Call('fScan.GetMode',[v63]),H.Lookup('fDcl.Var')).V.Truth then begin
        v69.V.Field('name').V.Put(v63);
        H.Call('fScan.Unpack',[v69]);
        if v69.V.Field('param').V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        if ArcBinary('=',v63,H.Lookup('fDcl.ModIdno')).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.lpar')).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        p5([v69.V.Field('offset')]);
        H.Call('fScan.DelObj',[v63]);
      end
      else
      if ArcBinary('#',H.Call('fScan.GetMode',[v63]),H.Lookup('fDcl.Empty')).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end
      else begin
        H.Call('fScan.SetDefaultTp',[v63]);
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.lpar')).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
      end;
      v71.V.Put(H.Call('fScan.GetType',[v63]));
      v65.V.Put(Num(0));
      v66.V.Put(Scalar('ADDRESS'));
      v73.V.Put(Bool(False));
      while ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.rpar')).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v65,Num(6)).V.Truth then begin
          H.Call('fScan.Error',[Num(35)]);
          v73.V.Put(Bool(True));
          H.Lookup('fScan.sy').V.Put(H.Lookup('fDcl.rpar'));
        end
        else begin
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.id')).V.Truth then begin
            v73.V.Put(Bool(True));
            H.Lookup('fScan.sy').V.Put(H.Lookup('fDcl.rpar'));
          end
          else begin
            if ArcBinary('=',H.Lookup('fScan.idno'),v63).V.Truth then begin
              H.Call('fScan.Error',[Num(37)]);
              Exit(Bool(False).V.Clone);
            end;
            v64.V.Put(Num(0));
            tmp76 := ArcBinary('-',v65,Num(1)).V.N;
            tmp77 := Num(1).V.N;
            while InLoop(v64,tmp76,tmp77) do begin
              ExCheckpoint;
              if ArcBinary('=',H.Lookup('fScan.idno'),v75.V.Item(v64.V.N)).V.Truth then begin
                H.Call('fScan.Error',[Num(38)]);
                Exit(Bool(False).V.Clone);
              end;
              Advance(v64,tmp77);
            end;
            if ArcBinary('#',H.Call('fScan.GetMode',[H.Lookup('fScan.idno')]),H.Lookup('fDcl.Empty')).V.Truth then begin
              H.Call('fScan.SaveO',[H.Lookup('fScan.idno')]);
              H.Call('fScan.SetDefaultTp',[H.Lookup('fScan.idno')]);
            end
            else begin
              H.Call('fScan.Give',[v67,H.Call('fDcl.TSIZE',[ArcRecord(['d','next'],[Scalar('INTEGER'),Scalar('ADDRESS')])])]);
              StoreValue(v67.V.Deref.V.Field('d'),H.Lookup('fScan.idno'));
              StoreValue(v67.V.Deref.V.Field('next'),v66);
              v66.V.Put(v67);
            end;
            v74.V.Item(v65.V.N).V.Put(H.Call('fScan.GetType',[H.Lookup('fScan.idno')]));
            v75.V.Item(v65.V.N).V.Put(H.Lookup('fScan.idno'));
            Builtin('INC',[v65]);
            H.Call('fScan.GetSy',[]);
            if Bool(ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.rpar')).V.Truth and ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.coma')).V.Truth).V.Truth then begin
              H.Lookup('fScan.sy').V.Put(H.Lookup('fDcl.rpar'));
              v73.V.Put(Bool(True));
            end;
          end;
        end;
      end;
      v64.V.Put(Num(0));
      tmp78 := ArcBinary('-',v65,Num(1)).V.N;
      tmp79 := Num(1).V.N;
      while InLoop(v64,tmp78,tmp79) do begin
        ExCheckpoint;
        v69.V.Field('name').V.Put(v75.V.Item(v64.V.N));
        H.Call('fScan.SetMode',[v69.V.Field('name'),H.Lookup('fDcl.LocVar')]);
        v69.V.Field('offset').V.Put(ArcBinary('+',ArcBinary('-',v65,v64),Num(3)));
        H.Call('fScan.GenObj',[v69]);
        Advance(v64,tmp79);
      end;
      if ArcUnary('NOT',v73).V.Truth then begin
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.eqv')).V.Truth then begin
          v73.V.Put(Bool(True));
        end;
      end;
      if v73.V.Truth then begin
        v67.V.Put(v66);
        while ArcBinary('#',v67,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          H.Call('fScan.DelId',[v67.V.Deref.V.Field('d')]);
          H.Call('fScan.DelObj',[v67.V.Deref.V.Field('d')]);
          v67.V.Put(v67.V.Deref.V.Field('next'));
        end;
        H.Call('fScan.RestoreO',[]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcUnary('NOT',v57).V.Truth then begin
        H.Call('fGen.FinishProc0',[]);
        v57.V.Put(Bool(True));
      end;
      H.Call('fScan.SetMode',[v63,H.Lookup('fDcl.LocFunc')]);
      H.Call('fExpr.SetFN',[v63]);
      v64.V.Put(H.Call('fGen.StartFunc',[]));
      H.Call('fScan.MarkPos1',[]);
      H.Call('fScan.GetSy',[]);
      if H.Call('fExpr.Expr',[v70,v72]).V.Truth then begin
        H.Call('fGen.li',[CastTo(Scalar('INTEGER'),v72)]);
      end;
      H.Call('fExpr.SetFN',[Num(100000)]);
      if ArcBinary('#',v70,v71).V.Truth then begin
        if Bool(ArcBinary('=',v70,H.Lookup('fDcl.Real')).V.Truth and ArcBinary('=',v71,H.Lookup('fDcl.Int')).V.Truth).V.Truth then begin
          H.Call('fGen.c1',[v55,Num(1)]);
        end
        else
        if Bool(ArcBinary('=',v70,H.Lookup('fDcl.Int')).V.Truth and ArcBinary('=',v71,H.Lookup('fDcl.Real')).V.Truth).V.Truth then begin
          H.Call('fGen.c1',[v55,Num(0)]);
        end
        else
        if ArcBinary('#',v70,H.Lookup('fDcl.Undef')).V.Truth then begin
          H.Call('fScan.Error',[Num(36)]);
        end;
      end;
      H.Call('fGen.c',[v56]);
      v69.V.Field('name').V.Put(v63);
      v69.V.Field('dimension').V.Put(v65);
      v69.V.Field('offset').V.Put(v64);
      H.Call('fScan.Give',[v68,H.Call('fDcl.TSIZE',[H.Lookup('fScan.ParList')])]);
      v64.V.Put(Num(0));
      tmp80 := ArcBinary('-',v65,Num(1)).V.N;
      tmp81 := Num(1).V.N;
      while InLoop(v64,tmp80,tmp81) do begin
        ExCheckpoint;
        StoreValue(v68.V.Deref.V.Item(v64.V.N),v74.V.Item(v64.V.N));
        Advance(v64,tmp81);
      end;
      v69.V.Field('partypes').V.Put(v68);
      H.Call('fScan.GenObj',[v69]);
      v67.V.Put(v66);
      while ArcBinary('#',v67,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        H.Call('fScan.DelId',[v67.V.Deref.V.Field('d')]);
        H.Call('fScan.DelObj',[v67.V.Deref.V.Field('d')]);
        v67.V.Put(v67.V.Deref.V.Field('next'));
      end;
      H.Call('fScan.RestoreO',[]);
      Exit(Bool(False).V.Clone);
    end;
    function p84(const A: array of ICell): ICell; { InParamSet }
    var
      v85: ICell;
      v86: ICell;
      tmp87: Integer;
      tmp88: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v85:=A[0].V.Clone;
      v86:=Scalar('INTEGER');
      v86.V.Put(Num(0));
      tmp87 := ArcBinary('-',H.Lookup('fDcl.ParNo'),Num(1)).V.N;
      tmp88 := Num(1).V.N;
      while InLoop(v86,tmp87,tmp88) do begin
        ExCheckpoint;
        if ArcBinary('=',v82.V.Item(v86.V.N),v85).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        Advance(v86,tmp88);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p89(const A: array of ICell): ICell; { GetParamDcl }
    var
      v90: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v90:=H.NewValue('fScan.Info');
      H.Lookup('fDcl.ParNo').V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.id')).V.Truth then begin
          H.Call('fScan.Error',[Num(25)]);
          Exit;
        end;
        if p84([H.Lookup('fScan.idno')]).V.Truth then begin
          H.Call('fScan.Error',[Num(38)]);
        end
        else
        if ArcBinary('=',H.Lookup('fScan.idno'),H.Lookup('fDcl.ModIdno')).V.Truth then begin
          H.Call('fScan.Error',[Num(49)]);
        end
        else begin
          v82.V.Item(H.Lookup('fDcl.ParNo').V.N).V.Put(H.Lookup('fScan.idno'));
          H.Call('fScan.SetMode',[H.Lookup('fScan.idno'),H.Lookup('fDcl.Var')]);
          v90.V.Field('name').V.Put(H.Lookup('fScan.idno'));
          v90.V.Field('param').V.Put(Bool(True));
          v90.V.Field('offset').V.Put(ArcBinary('+',Num(5),H.Lookup('fDcl.ParNo')));
          H.Call('fScan.GenObj',[v90]);
          Builtin('INC',[H.Lookup('fDcl.ParNo')]);
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.rpar')).V.Truth then begin
          Break;
        end;
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.coma')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fDcl.coma')]);
          Exit;
        end;
      end;
      H.Call('fScan.GetSy',[]);
      if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.EOL')).V.Truth then begin
        H.Call('fScan.Error',[Num(16)]);
      end;
    end;
    function p91(const A: array of ICell): ICell; { HeaderSubProg }
    var
      v92: ICell;
      v93: ICell;
      v94: ICell;
      v95: ICell;
      v96: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v92:=A[0].V.Clone;
      v93:=A[1].V.Clone;
      v94:=H.NewValue('fScan.Info');
      v95:=H.NewValue('fScan.Types');
      v96:=H.NewValue('fScan.Idname');
      H.Lookup('fDcl.ParNo').V.Put(Num(0));
      H.Call('fScan.SetWork',[H.Lookup('fDcl.ass')]);
      H.Call('fScan.GetSy',[]);
      if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.id')).V.Truth then begin
        H.Call('fScan.Fault',[Num(4)]);
      end;
      H.Lookup('fDcl.ModIdno').V.Put(H.Lookup('fScan.idno'));
      H.Call('fGen.InitGen',[H.Lookup('fDcl.ModIdno')]);
      p8([]);
      if ArcBinary('#',v93,H.Lookup('fDcl.Undef')).V.Truth then begin
        H.Call('fScan.SetType',[H.Lookup('fScan.idno'),v93]);
      end;
      if ArcBinary('=',v92,H.Lookup('fDcl.Subr')).V.Truth then begin
        v95.V.Put(H.Lookup('fDcl.Undef'));
      end
      else begin
        v95.V.Put(H.Call('fScan.GetType',[H.Lookup('fScan.idno')]));
      end;
      H.Call('fScan.IdStr',[H.Lookup('fScan.idno'),v96]);
      v83.V.Put(H.Call('fExt.PutSubProg',[v96,v95,Bool(True)]));
      if H.Call('fExt.WasRealised',[]).V.Truth then begin
        H.Call('fScan.Fault',[Num(3)]);
      end;
      if ArcBinary('=',v92,H.Lookup('fDcl.Subr')).V.Truth then begin
        H.Call('fScan.SetMode',[H.Lookup('fScan.idno'),H.Lookup('fDcl.Subr')]);
      end
      else begin
        H.Call('fScan.SetMode',[H.Lookup('fScan.idno'),H.Lookup('fDcl.Var')]);
        v94.V.Field('name').V.Put(H.Lookup('fScan.idno'));
        v94.V.Field('param').V.Put(Bool(False));
        v94.V.Field('offset').V.Put(p2([]));
        H.Call('fScan.GenObj',[v94]);
      end;
      H.Call('fScan.GetSy',[]);
      if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.EOL')).V.Truth then begin
        Exit;
      end;
      if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.lpar')).V.Truth then begin
        H.Call('fScan.Expected',[H.Lookup('fDcl.lpar')]);
        Exit;
      end;
      p89([]);
    end;
    function p97(const A: array of ICell): ICell; { FunctionDcl }
    var
      v98: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v98:=A[0].V.Clone;
      H.Lookup('fDcl.ModIdno').V.Put(Num(1000000));
      if v58.V.Truth then begin
        H.Lookup('fDcl.self').V.Put(H.Lookup('fDcl.function'));
        v58.V.Put(Bool(False));
        p91([H.Lookup('fDcl.Func'),v98]);
      end
      else begin
        H.Call('fScan.Error',[Num(29)]);
      end;
    end;
    function p100(const A: array of ICell): ICell; { TypeName }
    var
      v101: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v101:=H.NewValue('fScan.Types');
      v101.V.Put(H.Call('fScan.Types',[Builtin('ORD',[H.Lookup('fScan.sy')])]));
      H.Call('fScan.MarkPos',[]);
      H.Call('fScan.SetWork',[H.Lookup('fDcl.dcl')]);
      H.Call('fScan.GetSy',[]);
      if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fDcl.func')).V.Truth then begin
        p97([v101]);
      end
      else begin
        H.Call('fScan.BackUp',[]);
        H.Call('fScan.SetWork',[H.Lookup('fDcl.ass')]);
        p61([]);
        if v99.V.Truth then begin
          p33([v101]);
        end
        else begin
          H.Call('fScan.Error',[Num(21)]);
        end;
      end;
    end;
    function p102(const A: array of ICell): ICell; { declare }
    var
      v103: ICell;
      v104: ICell;
      tmp105: ICell;
      tmp106: Integer;
      tmp107: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v103:=Scalar('INTEGER');
      v104:=Scalar('INTEGER');
      v99.V.Put(Bool(True));
      H.Lookup('fDcl.global').V.Put(Num(3));
      v57.V.Put(Bool(False));
      v58.V.Put(Bool(True));
      v1.V.Put(Scalar('ADDRESS'));
      while True do begin
        ExCheckpoint;
        H.Call('fScan.NewLine',[]);
        H.Call('fScan.SetWork',[H.Lookup('fDcl.dcl')]);
        H.Call('fScan.GetSy',[]);
        H.Call('fScan.SetWork',[H.Lookup('fDcl.ass')]);
        tmp105 := H.Lookup('fScan.sy').V.Clone;
        if Matches(tmp105,H.Lookup('fDcl.int'),nil) or Matches(tmp105,H.Lookup('fDcl.real'),nil) or Matches(tmp105,H.Lookup('fDcl.log'),nil) or Matches(tmp105,H.Lookup('fDcl.char'),nil) then begin
          p100([]);
        end else
        if Matches(tmp105,H.Lookup('fDcl.subr'),nil) then begin
          if v58.V.Truth then begin
            H.Lookup('fDcl.self').V.Put(H.Lookup('fDcl.subroutine'));
            v58.V.Put(Bool(False));
            p91([H.Lookup('fDcl.Subr'),H.Lookup('fDcl.Undef')]);
          end
          else begin
            H.Call('fScan.Error',[Num(29)]);
          end;
        end else
        if Matches(tmp105,H.Lookup('fDcl.func'),nil) then begin
          p97([H.Lookup('fDcl.Undef')]);
        end else
        if Matches(tmp105,H.Lookup('fDcl.prog'),nil) then begin
          p61([]);
        end else
        if Matches(tmp105,H.Lookup('fDcl.impl'),nil) then begin
          p61([]);
          if v99.V.Truth then begin
            p39([]);
          end
          else begin
            H.Call('fScan.Error',[Num(21)]);
          end;
        end else
        if Matches(tmp105,H.Lookup('fDcl.comm'),nil) or Matches(tmp105,H.Lookup('fDcl.data'),nil) or Matches(tmp105,H.Lookup('fDcl.ext'),nil) or Matches(tmp105,H.Lookup('fDcl.equi'),nil) then begin
          H.Call('fScan.Fault',[Num(17)]);
        end else
        if Matches(tmp105,H.Lookup('fDcl.param'),nil) then begin
          p61([]);
          if v99.V.Truth then begin
            p46([]);
          end
          else begin
            H.Call('fScan.Error',[Num(21)]);
          end;
        end else
        if Matches(tmp105,H.Lookup('fDcl.fwrd'),nil) then begin
          if v58.V.Truth then begin
            H.Call('fScan.GetSy',[]);
            if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.EOL')).V.Truth then begin
              H.Call('fScan.Error',[Num(16)]);
            end;
            H.Call('fExt.Forward',[]);
          end
          else begin
            H.Call('fScan.Error',[Num(51)]);
          end;
        end else
        if Matches(tmp105,H.Lookup('fDcl.dim'),nil) then begin
          p61([]);
          if v99.V.Truth then begin
            p50([]);
          end
          else begin
            H.Call('fScan.Error',[Num(21)]);
          end;
        end else
        if Matches(tmp105,H.Lookup('fDcl.frm'),nil) then begin
          H.Call('fScan.Fault',[Num(17)]);
        end else
        begin
          H.Call('fScan.BackUp',[]);
          H.Call('fScan.GetSy',[]);
          p61([]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fDcl.id')).V.Truth then begin
            Break;
          end;
          if p62([]).V.Truth then begin
            Break;
          end
          else begin
            v99.V.Put(Bool(False));
          end;
        end;
      end;
      if ArcBinary('=',H.Lookup('fDcl.self'),H.Lookup('fDcl.main')).V.Truth then begin
        H.Lookup('fDcl.ParNo').V.Put(Num(0));
      end;
      if ArcUnary('NOT',v83).V.Truth then begin
        v103.V.Put(Num(0));
        tmp106 := ArcBinary('-',H.Lookup('fDcl.ParNo'),Num(1)).V.N;
        tmp107 := Num(1).V.N;
        while InLoop(v103,tmp106,tmp107) do begin
          ExCheckpoint;
          v104.V.Put(v82.V.Item(v103.V.N));
          H.Call('fExt.PutParam',[H.Call('fScan.GetMode',[v104]),H.Call('fScan.GetType',[v104])]);
          Advance(v103,tmp107);
        end;
      end;
      H.Call('fScan.BackUp',[]);
      if ArcUnary('NOT',v57).V.Truth then begin
        H.Call('fGen.FinishProc0',[]);
      end;
      H.Call('fGen.StartProc1',[]);
    end;
  begin
    Result:=nil;
    v1:=Scalar('ADDRESS');
    v55:=Num(159);
    v56:=Num(202);
    v57:=Scalar('BOOLEAN');
    v58:=Scalar('BOOLEAN');
    v59:=Scalar('BOOLEAN');
    v82:=ArcVector(Num(0),Num(99),Scalar('INTEGER'));
    v83:=Scalar('BOOLEAN');
    v99:=Scalar('BOOLEAN');
    if Entry='GiveGW' then Exit(p2(Args));
    if Entry='FreeGW' then Exit(p5(Args));
    if Entry='SubPrograms' then Exit(p8(Args));
    if Entry='ArrDcl' then Exit(p16(Args));
    if Entry='TypeDcl' then Exit(p33(Args));
    if Entry='Implicit' then Exit(p39(Args));
    if Entry='Param' then Exit(p46(Args));
    if Entry='Dimens' then Exit(p50(Args));
    if Entry='InitDcl' then Exit(p60(Args));
    if Entry='MainBegin' then Exit(p61(Args));
    if Entry='LocFuncDcl' then Exit(p62(Args));
    if Entry='InParamSet' then Exit(p84(Args));
    if Entry='GetParamDcl' then Exit(p89(Args));
    if Entry='HeaderSubProg' then Exit(p91(Args));
    if Entry='FunctionDcl' then Exit(p97(Args));
    if Entry='TypeName' then Exit(p100(Args));
    if Entry='declare' then Exit(p102(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['fDcl.Array']);
  H.Require(['fDcl.Const']);
  H.Require(['fDcl.Del']);
  H.Require(['fDcl.EOL']);
  H.Require(['fDcl.Empty']);
  H.Require(['fDcl.Func']);
  H.Require(['fDcl.Int']);
  H.Require(['fDcl.LocFunc']);
  H.Require(['fDcl.LocVar']);
  H.Require(['fDcl.ModIdno']);
  H.Require(['fDcl.ParNo']);
  H.Require(['fDcl.Real']);
  H.Require(['fDcl.Subr']);
  H.Require(['fDcl.TSIZE']);
  H.Require(['fDcl.Undef']);
  H.Require(['fDcl.Var']);
  H.Require(['fDcl.ass']);
  H.Require(['fDcl.char']);
  H.Require(['fDcl.col']);
  H.Require(['fDcl.coma']);
  H.Require(['fDcl.comm']);
  H.Require(['fDcl.data']);
  H.Require(['fDcl.dcl']);
  H.Require(['fDcl.dim']);
  H.Require(['fDcl.equi']);
  H.Require(['fDcl.eqv']);
  H.Require(['fDcl.ext']);
  H.Require(['fDcl.frm']);
  H.Require(['fDcl.func']);
  H.Require(['fDcl.function']);
  H.Require(['fDcl.fwrd']);
  H.Require(['fDcl.global']);
  H.Require(['fDcl.gw']);
  H.Require(['fDcl.id']);
  H.Require(['fDcl.impl']);
  H.Require(['fDcl.int']);
  H.Require(['fDcl.kw']);
  H.Require(['fDcl.log']);
  H.Require(['fDcl.lpar']);
  H.Require(['fDcl.main']);
  H.Require(['fDcl.minus']);
  H.Require(['fDcl.param']);
  H.Require(['fDcl.prog']);
  H.Require(['fDcl.real']);
  H.Require(['fDcl.rpar']);
  H.Require(['fDcl.self']);
  H.Require(['fDcl.subr']);
  H.Require(['fDcl.subroutine']);
  H.Require(['fExpr.Expr']);
  H.Require(['fExpr.SetFN']);
  H.Require(['fExt.ChangeType']);
  H.Require(['fExt.ExistSubProg']);
  H.Require(['fExt.Forward']);
  H.Require(['fExt.PutParam']);
  H.Require(['fExt.PutSubProg']);
  H.Require(['fExt.SetSubProgList']);
  H.Require(['fExt.WasRealised']);
  H.Require(['fGen.Alloc']);
  H.Require(['fGen.FinishProc0']);
  H.Require(['fGen.InitGen']);
  H.Require(['fGen.MinPS']);
  H.Require(['fGen.PutExt']);
  H.Require(['fGen.StartFunc']);
  H.Require(['fGen.StartProc1']);
  H.Require(['fGen.c']);
  H.Require(['fGen.c1']);
  H.Require(['fGen.li']);
  H.Require(['fGen.sgw']);
  H.Require(['fScan.BackUp']);
  H.Require(['fScan.D']);
  H.Require(['fScan.Default']);
  H.Require(['fScan.DelId']);
  H.Require(['fScan.DelObj']);
  H.Require(['fScan.Descriptor']);
  H.Require(['fScan.Error']);
  H.Require(['fScan.ErrorId']);
  H.Require(['fScan.Expected']);
  H.Require(['fScan.Fault']);
  H.Require(['fScan.Free']);
  H.Require(['fScan.GenObj']);
  H.Require(['fScan.GetLetter']);
  H.Require(['fScan.GetMode']);
  H.Require(['fScan.GetSy']);
  H.Require(['fScan.GetType']);
  H.Require(['fScan.Give']);
  H.Require(['fScan.IdStr']);
  H.Require(['fScan.Idname']);
  H.Require(['fScan.Info']);
  H.Require(['fScan.MarkPos']);
  H.Require(['fScan.MarkPos1']);
  H.Require(['fScan.Mode']);
  H.Require(['fScan.NewLine']);
  H.Require(['fScan.ParList']);
  H.Require(['fScan.PointP']);
  H.Require(['fScan.PointPS']);
  H.Require(['fScan.RestoreO']);
  H.Require(['fScan.SaveO']);
  H.Require(['fScan.SetDefaultTp']);
  H.Require(['fScan.SetMode']);
  H.Require(['fScan.SetType']);
  H.Require(['fScan.SetWork']);
  H.Require(['fScan.StrId']);
  H.Require(['fScan.Types']);
  H.Require(['fScan.Unpack']);
  H.Require(['fScan.idno']);
  H.Require(['fScan.sy']);
  Result:=Main([]);
end;
end.
