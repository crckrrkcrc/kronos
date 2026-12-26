unit fExpr;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { fExpr }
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
    v49: ICell;
    v50: ICell;
    v51: ICell;
    v52: ICell;
    v53: ICell;
    v54: ICell;
    v55: ICell;
    v56: ICell;
    v57: ICell;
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
    v116: ICell;
    function p1(const A: array of ICell): ICell; { Constantexpresion }
    var
      v2: ICell;
      function p3(const A:array of ICell):ICell; forward;
      function p4(const A: array of ICell): ICell; { cFactor2 }
      var
        v5: ICell;
        v6: ICell;
        tmp7: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v5:=A[0];
        v6:=H.NewValue('fScan.Info');
        tmp7 := H.Lookup('fScan.sy').V.Clone;
        if Matches(tmp7,H.Lookup('fExpr.lpar'),nil) then begin
          H.Call('fScan.GetSy',[]);
          if ArcUnary('NOT',p3([v5])).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end
          else
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExpr.rpar')).V.Truth then begin
            H.Call('fScan.Expected',[H.Lookup('fExpr.rpar')]);
            Exit(Bool(True).V.Clone);
          end;
        end else
        if Matches(tmp7,H.Lookup('fExpr.const'),nil) then begin
          v5.V.Put(H.Lookup('fExpr.Int'));
          v2.V.Put(H.Lookup('fScan.Ival'));
          Exit(Bool(True).V.Clone);
        end else
        if Matches(tmp7,H.Lookup('fExpr.realconst'),nil) then begin
          v5.V.Put(H.Lookup('fExpr.Real'));
          v2.V.Put(H.Lookup('fScan.Rval'));
          Exit(Bool(True).V.Clone);
        end else
        if Matches(tmp7,H.Lookup('fExpr.id'),nil) then begin
          if ArcBinary('=',H.Call('fScan.GetMode',[H.Lookup('fScan.idno')]),H.Lookup('fExpr.Const')).V.Truth then begin
            v5.V.Put(H.Call('fScan.GetType',[H.Lookup('fScan.idno')]));
            v6.V.Field('name').V.Put(H.Lookup('fScan.idno'));
            H.Call('fScan.Unpack',[v6]);
            v2.V.Put(v6.V.Field('offset'));
            Exit(Bool(True).V.Clone);
          end
          else begin
            Exit(Bool(False).V.Clone);
          end;
        end else
        begin
          Exit(Bool(False).V.Clone);
        end;
      end;
      function p8(const A: array of ICell): ICell; { cFactor1 }
      var
        v9: ICell;
        v10: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v9:=A[0];
        v10:=H.NewValue('fScan.Types');
        if p4([v9]).V.Truth then begin
          H.Call('fScan.GetSy',[]);
          if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.power')).V.Truth then begin
            H.Call('fScan.GetSy',[]);
          end
          else begin
            Exit(Bool(True).V.Clone);
          end;
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
      end;
      function p11(const A: array of ICell): ICell; { cFactor }
      var
        v12: ICell;
        tmp13: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v12:=A[0];
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.plus')).V.Truth then begin
          H.Call('fScan.GetSy',[]);
          Exit(p8([v12]).V.Clone);
        end
        else
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.minus')).V.Truth then begin
          H.Call('fScan.GetSy',[]);
          if ArcUnary('NOT',p8([v12])).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end
          else begin
            tmp13 := v12.V.Clone;
            if Matches(tmp13,H.Lookup('fExpr.Int'),nil) then begin
              CastTo(Scalar('INTEGER'),v2).V.Put(ArcUnary('-',CastTo(Scalar('INTEGER'),v2)));
            end else
            if Matches(tmp13,H.Lookup('fExpr.Real'),nil) then begin
              CastTo(Scalar('REAL'),v2).V.Put(ArcUnary('-',CastTo(Scalar('REAL'),v2)));
            end else
            begin
            end;
            Exit(Bool(True).V.Clone);
          end;
        end
        else begin
          Exit(p8([v12]).V.Clone);
        end;
      end;
      function p14(const A: array of ICell): ICell; { cTerm }
      var
        v15: ICell;
        v16: ICell;
        v17: ICell;
        v18: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v15:=A[0];
        v16:=H.NewValue('fScan.Types');
        v17:=H.NewValue('fScan.Symbol');
        v18:=Scalar('WORD');
        if p11([v15]).V.Truth then begin
          v18.V.Put(v2);
          while Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.slash')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.times')).V.Truth).V.Truth do begin
            ExCheckpoint;
            v17.V.Put(H.Lookup('fScan.sy'));
            H.Call('fScan.GetSy',[]);
            if ArcUnary('NOT',p11([v16])).V.Truth then begin
              Exit(Bool(False).V.Clone);
            end;
            if Bool(ArcBinary('=',v15,H.Lookup('fExpr.Real')).V.Truth or ArcBinary('=',v16,H.Lookup('fExpr.Real')).V.Truth).V.Truth then begin
              if ArcBinary('=',v15,H.Lookup('fExpr.Int')).V.Truth then begin
                CastTo(Scalar('REAL'),v18).V.Put(H.Call('fExpr.FLOAT',[CastTo(Scalar('INTEGER'),v18)]));
              end;
              if ArcBinary('=',v16,H.Lookup('fExpr.Int')).V.Truth then begin
                CastTo(Scalar('REAL'),v2).V.Put(H.Call('fExpr.FLOAT',[CastTo(Scalar('INTEGER'),v2)]));
              end;
              v15.V.Put(H.Lookup('fExpr.Real'));
              if ArcBinary('=',v17,H.Lookup('fExpr.slash')).V.Truth then begin
                CastTo(Scalar('REAL'),v18).V.Put(ArcBinary('/',CastTo(Scalar('REAL'),v18),CastTo(Scalar('REAL'),v2)));
              end
              else begin
                CastTo(Scalar('REAL'),v18).V.Put(ArcBinary('*',CastTo(Scalar('REAL'),v2),CastTo(Scalar('REAL'),v18)));
              end;
            end
            else
            if ArcBinary('=',v17,H.Lookup('fExpr.slash')).V.Truth then begin
              CastTo(Scalar('INTEGER'),v18).V.Put(ArcBinary('DIV',CastTo(Scalar('INTEGER'),v18),CastTo(Scalar('INTEGER'),v2)));
            end
            else begin
              CastTo(Scalar('INTEGER'),v18).V.Put(ArcBinary('*',CastTo(Scalar('INTEGER'),v2),CastTo(Scalar('INTEGER'),v18)));
            end;
          end;
          v2.V.Put(v18);
          Exit(Bool(True).V.Clone);
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
      end;
      function p19(const A: array of ICell): ICell; { cSimple }
      var
        v20: ICell;
        v21: ICell;
        v22: ICell;
        v23: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v20:=A[0];
        v21:=H.NewValue('fScan.Types');
        v22:=H.NewValue('fScan.Symbol');
        v23:=Scalar('WORD');
        if p14([v20]).V.Truth then begin
          v23.V.Put(v2);
          while Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.plus')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.minus')).V.Truth).V.Truth do begin
            ExCheckpoint;
            v22.V.Put(H.Lookup('fScan.sy'));
            H.Call('fScan.GetSy',[]);
            if ArcUnary('NOT',p14([v21])).V.Truth then begin
              Exit(Bool(False).V.Clone);
            end;
            if Bool(ArcBinary('=',v20,H.Lookup('fExpr.Real')).V.Truth or ArcBinary('=',v21,H.Lookup('fExpr.Real')).V.Truth).V.Truth then begin
              if ArcBinary('=',v20,H.Lookup('fExpr.Int')).V.Truth then begin
                CastTo(Scalar('REAL'),v23).V.Put(H.Call('fExpr.FLOAT',[CastTo(Scalar('INTEGER'),v23)]));
              end;
              if ArcBinary('=',v21,H.Lookup('fExpr.Int')).V.Truth then begin
                CastTo(Scalar('REAL'),v2).V.Put(H.Call('fExpr.FLOAT',[CastTo(Scalar('INTEGER'),v2)]));
              end;
              v20.V.Put(H.Lookup('fExpr.Real'));
              if ArcBinary('=',v22,H.Lookup('fExpr.plus')).V.Truth then begin
                CastTo(Scalar('REAL'),v23).V.Put(ArcBinary('+',CastTo(Scalar('REAL'),v23),CastTo(Scalar('REAL'),v2)));
              end
              else begin
                CastTo(Scalar('REAL'),v23).V.Put(ArcBinary('-',CastTo(Scalar('REAL'),v23),CastTo(Scalar('REAL'),v2)));
              end;
            end
            else
            if ArcBinary('=',v22,H.Lookup('fExpr.plus')).V.Truth then begin
              CastTo(Scalar('INTEGER'),v23).V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v23),CastTo(Scalar('INTEGER'),v2)));
            end
            else begin
              CastTo(Scalar('INTEGER'),v23).V.Put(ArcBinary('-',CastTo(Scalar('INTEGER'),v23),CastTo(Scalar('INTEGER'),v2)));
            end;
          end;
          v2.V.Put(v23);
          Exit(Bool(True).V.Clone);
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
      end;
      function p24(const A: array of ICell): ICell; { cExpr3 }
      var
        v25: ICell;
        v26: ICell;
        v27: ICell;
        v28: ICell;
        tmp29: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v25:=A[0];
        v26:=H.NewValue('fScan.Types');
        v27:=H.NewValue('fScan.Symbol');
        v28:=Scalar('WORD');
        if Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.false')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.true')).V.Truth).V.Truth then begin
          CastTo(Scalar('INTEGER'),v2).V.Put(ArcBinary('-',Builtin('ORD',[H.Lookup('fScan.sy')]),Builtin('ORD',[H.Lookup('fExpr.false')])));
          v25.V.Put(H.Lookup('fExpr.Logic'));
          H.Call('fScan.GetSy',[]);
          Exit(Bool(True).V.Clone);
        end;
        if p19([v25]).V.Truth then begin
          v28.V.Put(v2);
          if Bool(ArcBinary('<=',Builtin('ORD',[H.Lookup('fScan.sy')]),Builtin('ORD',[H.Lookup('fExpr.gt')])).V.Truth and ArcBinary('>=',Builtin('ORD',[H.Lookup('fScan.sy')]),Builtin('ORD',[H.Lookup('fExpr.lt')])).V.Truth).V.Truth then begin
            v27.V.Put(H.Lookup('fScan.sy'));
            H.Call('fScan.GetSy',[]);
            if ArcUnary('NOT',p19([v26])).V.Truth then begin
              Exit(Bool(False).V.Clone);
            end;
            if Bool(ArcBinary('=',v25,H.Lookup('fExpr.Int')).V.Truth and ArcBinary('=',v26,H.Lookup('fExpr.Int')).V.Truth).V.Truth then begin
              v25.V.Put(H.Lookup('fExpr.Logic'));
              tmp29 := v27.V.Clone;
              if Matches(tmp29,H.Lookup('fExpr.lt'),nil) then begin
                CastTo(Scalar('BOOLEAN'),v2).V.Put(ArcBinary('<',CastTo(Scalar('INTEGER'),v28),CastTo(Scalar('INTEGER'),v2)));
              end else
              if Matches(tmp29,H.Lookup('fExpr.le'),nil) then begin
                CastTo(Scalar('BOOLEAN'),v2).V.Put(ArcBinary('<=',CastTo(Scalar('INTEGER'),v28),CastTo(Scalar('INTEGER'),v2)));
              end else
              if Matches(tmp29,H.Lookup('fExpr.eq'),nil) then begin
                CastTo(Scalar('BOOLEAN'),v2).V.Put(ArcBinary('=',CastTo(Scalar('INTEGER'),v28),CastTo(Scalar('INTEGER'),v2)));
              end else
              if Matches(tmp29,H.Lookup('fExpr.ne'),nil) then begin
                CastTo(Scalar('BOOLEAN'),v2).V.Put(ArcBinary('#',CastTo(Scalar('INTEGER'),v28),CastTo(Scalar('INTEGER'),v2)));
              end else
              if Matches(tmp29,H.Lookup('fExpr.ge'),nil) then begin
                CastTo(Scalar('BOOLEAN'),v2).V.Put(ArcBinary('>=',CastTo(Scalar('INTEGER'),v28),CastTo(Scalar('INTEGER'),v2)));
              end else
              if Matches(tmp29,H.Lookup('fExpr.gt'),nil) then begin
                CastTo(Scalar('BOOLEAN'),v2).V.Put(ArcBinary('>',CastTo(Scalar('INTEGER'),v28),CastTo(Scalar('INTEGER'),v2)));
              end else
              raise EMxFault.Create('CASE range');
            end
            else begin
            end;
          end;
          Exit(Bool(True).V.Clone);
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
      end;
      function p30(const A: array of ICell): ICell; { cExpr2 }
      var
        v31: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v31:=A[0];
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.not')).V.Truth then begin
          H.Call('fScan.GetSy',[]);
          if ArcUnary('NOT',p24([v31])).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
          if ArcBinary('#',v31,H.Lookup('fExpr.Logic')).V.Truth then begin
            H.Call('fScan.Error',[Num(13)]);
            v31.V.Put(H.Lookup('fExpr.Logic'));
          end
          else begin
            CastTo(Scalar('BOOLEAN'),v2).V.Put(ArcUnary('NOT',CastTo(Scalar('BOOLEAN'),v2)));
          end;
        end
        else
        if ArcUnary('NOT',p24([v31])).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        Exit(Bool(True).V.Clone);
      end;
      function p32(const A: array of ICell): ICell; { cExpr1 }
      var
        v33: ICell;
        v34: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v33:=A[0];
        v34:=Scalar('WORD');
        if ArcUnary('NOT',p30([v33])).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        while ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.and')).V.Truth do begin
          ExCheckpoint;
          v34.V.Put(v2);
          if ArcBinary('#',v33,H.Lookup('fExpr.Logic')).V.Truth then begin
            H.Call('fScan.Error',[Num(13)]);
            v33.V.Put(H.Lookup('fExpr.Logic'));
          end;
          H.Call('fScan.GetSy',[]);
          if ArcUnary('NOT',p30([v33])).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
          if ArcBinary('#',v33,H.Lookup('fExpr.Logic')).V.Truth then begin
            H.Call('fScan.Error',[Num(13)]);
            v33.V.Put(H.Lookup('fExpr.Logic'));
          end;
          CastTo(Scalar('BOOLEAN'),v2).V.Put(Bool(CastTo(Scalar('BOOLEAN'),v34).V.Truth and CastTo(Scalar('BOOLEAN'),v2).V.Truth));
        end;
        Exit(Bool(True).V.Clone);
      end;
      function p3(const A: array of ICell): ICell; { cExpr }
      var
        v35: ICell;
        v36: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v35:=A[0];
        v36:=Scalar('WORD');
        if ArcUnary('NOT',p32([v35])).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        while ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.or')).V.Truth do begin
          ExCheckpoint;
          v36.V.Put(v2);
          if ArcBinary('#',v35,H.Lookup('fExpr.Logic')).V.Truth then begin
            H.Call('fScan.Error',[Num(13)]);
            v35.V.Put(H.Lookup('fExpr.Logic'));
          end;
          H.Call('fScan.GetSy',[]);
          if ArcUnary('NOT',p30([v35])).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
          if ArcBinary('#',v35,H.Lookup('fExpr.Logic')).V.Truth then begin
            H.Call('fScan.Error',[Num(13)]);
            v35.V.Put(H.Lookup('fExpr.Logic'));
          end;
          CastTo(Scalar('BOOLEAN'),v2).V.Put(Bool(CastTo(Scalar('BOOLEAN'),v36).V.Truth or CastTo(Scalar('BOOLEAN'),v2).V.Truth));
        end;
        Exit(Bool(True).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v2:=Scalar('WORD');
    end;
    function p68(const A: array of ICell): ICell; { CallExternal }
    var
      v69: ICell;
      v70: ICell;
      v75: ICell;
      function p71(const A: array of ICell): ICell; { ParamIsExpr? }
      var
        v72: ICell;
        v73: ICell;
        v74: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v72:=A[0];
        v73:=H.NewValue('fScan.Info');
        v74:=H.NewValue('fScan.Mode');
        H.Call('fScan.MarkPos1',[]);
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExpr.id')).V.Truth then begin
          H.Call('fScan.BackUp1',[]);
          Exit(Bool(True).V.Clone);
        end;
        v69.V.Put(H.Lookup('fScan.idno'));
        H.Call('fScan.GetSy',[]);
        v74.V.Put(H.Call('fScan.GetMode',[v69]));
        if Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.coma')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.rpar')).V.Truth).V.Truth then begin
          if ArcBinary('=',v74,H.Lookup('fExpr.Var')).V.Truth then begin
            v72.V.Put(Num(0));
          end
          else
          if ArcBinary('=',v74,H.Lookup('fExpr.Array')).V.Truth then begin
            v72.V.Put(Num(1));
          end
          else
          if ArcBinary('=',v74,H.Lookup('fExpr.Empty')).V.Truth then begin
            H.Call('fScan.Warning',[Num(1)]);
            H.Call('fScan.SetMode',[H.Lookup('fScan.idno'),H.Lookup('fExpr.Var')]);
            v73.V.Field('name').V.Put(H.Lookup('fScan.idno'));
            v73.V.Field('param').V.Put(Bool(False));
            v73.V.Field('offset').V.Put(H.Call('fDcl.GiveGW',[]));
            H.Call('fScan.GenObj',[v73]);
            v72.V.Put(Num(0));
          end
          else begin
            H.Call('fScan.Error',[Num(53)]);
            H.Call('fScan.FAULT',[]);
          end;
          Exit(Bool(False).V.Clone);
        end
        else
        if Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.lpar')).V.Truth and ArcBinary('=',v74,H.Lookup('fExpr.Array')).V.Truth).V.Truth then begin
          H.Call('fGen.MarkC1',[]);
          v73.V.Field('name').V.Put(v69);
          H.Call('fScan.Unpack',[v73]);
          v70.V.Put(H.Lookup('fGen.cp'));
          if v73.V.Field('param').V.Truth then begin
            H.Call('fGen.llw',[v73.V.Field('offset')]);
            H.Call('fGen.lsw',[Num(0)]);
          end
          else begin
            H.Call('fGen.lgw',[v73.V.Field('offset')]);
          end;
          if H.Call('fExpr.LoadInd',[v73.V.Field('desc').V.Deref,v73.V.Field('dimension'),v73.V.Field('abs')]).V.Truth then begin
            H.Call('fGen.c',[v53]);
            H.Call('fGen.epop',[]);
            H.Call('fScan.GetSy',[]);
            if Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.coma')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.rpar')).V.Truth).V.Truth then begin
              v72.V.Put(Num(2));
              Exit(Bool(False).V.Clone);
            end
            else begin
              H.Call('fGen.BackC1',[]);
              H.Call('fScan.BackUp1',[]);
              Exit(Bool(True).V.Clone);
            end;
          end
          else begin
            H.Call('fScan.FAULT',[]);
          end;
        end
        else begin
          H.Call('fScan.BackUp1',[]);
          Exit(Bool(True).V.Clone);
        end;
      end;
      function p76(const A: array of ICell): ICell; { Standart }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('fGen.c',[v65]);
        H.Call('fGen.epop',[]);
        H.Call('fGen.epop',[]);
        H.Call('fGen.epop',[]);
        H.Call('fGen.lgw',[Num(2)]);
        if ArcBinary('#',v75,Num(0)).V.Truth then begin
          H.Call('fGen.c',[v60]);
          H.Call('fGen.c',[v75]);
        end;
        if ArcBinary('>',v75,Num(9)).V.Truth then begin
          H.Call('fScan.Error',[Num(45)]);
        end;
        Builtin('INC',[v75]);
      end;
      function p77(const A: array of ICell): ICell; { LoadParam }
      var
        v78: ICell;
        v79: ICell;
        v80: ICell;
        tmp81: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v78:=A[0].V.Clone;
        v79:=A[1].V.Clone;
        v80:=A[2].V.Clone;
        if ArcBinary('#',H.Call('fScan.GetType',[v69]),v80).V.Truth then begin
          H.Call('fScan.Error',[Num(26)]);
        end;
        tmp81 := v78.V.Clone;
        if Matches(tmp81,Num(0),nil) then begin
          if ArcBinary('#',v79,H.Lookup('fExpr.Var')).V.Truth then begin
            H.Call('fScan.Error',[Num(56)]);
          end;
          H.Call('fGen.LoadAdr',[v69]);
        end else
        if Matches(tmp81,Num(1),nil) then begin
          if ArcBinary('#',v79,H.Lookup('fExpr.Array')).V.Truth then begin
            H.Call('fScan.Error',[Num(55)]);
          end;
          H.Call('fGen.LoadAdr',[v69]);
        end else
        if Matches(tmp81,Num(2),nil) then begin
          if ArcBinary('=',v79,H.Lookup('fExpr.Array')).V.Truth then begin
            H.Call('fGen.InsertCode',[v70,v66]);
            H.Call('fGen.InsertCode',[ArcBinary('+',v70,Num(1)),v75]);
            H.Call('fGen.epush',[]);
            H.Call('fGen.epush',[]);
            p76([]);
          end;
        end else
        raise EMxFault.Create('CASE range');
      end;
      function p82(const A: array of ICell): ICell; { ExtCall }
      var
        v83: ICell;
        v84: ICell;
        v85: ICell;
        v86: ICell;
        v87: ICell;
        v88: ICell;
        v89: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v83:=Scalar('INTEGER');
        v84:=H.NewValue('fScan.Mode');
        v85:=H.NewValue('fScan.Types');
        v86:=H.NewValue('fScan.Types');
        v87:=Scalar('INTEGER');
        v88:=Scalar('WORD');
        v89:=H.NewValue('fScan.Info');
        v89.V.Field('name').V.Put(H.Lookup('fScan.idno'));
        H.Call('fScan.Unpack',[v89]);
        H.Call('fExt.SetParList',[v89.V.Field('parlist')]);
        H.Call('fScan.MarkPos1',[]);
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExpr.lpar')).V.Truth then begin
          if H.Call('fExt.GetParam',[v84,v86]).V.Truth then begin
            H.Call('fScan.Expected',[H.Lookup('fExpr.lpar')]);
            H.Call('fScan.FAULT',[]);
          end;
          H.Call('fScan.Unpack',[v89]);
          H.Call('fGen.CallExt',[v89.V.Field('offset')]);
          H.Call('fScan.BackUp1',[]);
          Exit;
        end;
        v75.V.Put(Num(0));
        v83.V.Put(Num(0));
        H.Call('fGen.Alloc',[Num(5)]);
        H.Call('fGen.c',[v62]);
        H.Call('fGen.epop',[]);
        while True do begin
          ExCheckpoint;
          Builtin('INC',[v83]);
          if ArcUnary('NOT',H.Call('fExt.GetParam',[v84,v86])).V.Truth then begin
            H.Call('fScan.Error',[Num(54)]);
            H.Call('fScan.FAULT',[]);
          end;
          if p71([v87]).V.Truth then begin
            H.Call('fGen.lgw',[Num(2)]);
            H.Call('fGen.li',[v75]);
            H.Call('fScan.MarkPos1',[]);
            H.Call('fScan.GetSy',[]);
            if H.Call('fExpr.Expr',[v85,v88]).V.Truth then begin
              H.Call('fGen.li',[CastTo(Scalar('INTEGER'),v88)]);
            end;
            if ArcBinary('=',v84,H.Lookup('fExpr.Array')).V.Truth then begin
              H.Call('fScan.Error',[Num(57)]);
            end;
            if ArcBinary('#',v85,v86).V.Truth then begin
              H.Call('fScan.Error',[Num(26)]);
            end;
            p76([]);
          end
          else begin
            p77([v87,v84,v86]);
          end;
          H.Call('fGen.c',[v63]);
          H.Call('fGen.epop',[]);
          if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.rpar')).V.Truth then begin
            Break;
          end;
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExpr.coma')).V.Truth then begin
            H.Call('fScan.Expected',[H.Lookup('fExpr.coma')]);
            H.Call('fScan.FAULT',[]);
          end;
        end;
        if H.Call('fExt.GetParam',[v84,v86]).V.Truth then begin
          H.Call('fScan.Warning',[Num(0)]);
        end;
        H.Call('fGen.li',[ArcBinary('+',Num(5),v83)]);
        H.Call('fGen.c',[v64]);
        H.Call('fGen.epop',[]);
        H.Call('fGen.CallExt',[v89.V.Field('offset')]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v69:=Scalar('INTEGER');
      v70:=Scalar('INTEGER');
      v75:=Scalar('INTEGER');
    end;
    function p90(const A: array of ICell): ICell; { LoadInd }
    var
      v91: ICell;
      v92: ICell;
      v93: ICell;
      v94: ICell;
      v95: ICell;
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v99: ICell;
      v100: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v91:=A[0].V.Clone;
      v92:=A[1].V.Clone;
      v93:=A[2].V.Clone;
      v94:=Scalar('INTEGER');
      v95:=Scalar('INTEGER');
      v96:=Scalar('INTEGER');
      v97:=Scalar('INTEGER');
      v98:=H.NewValue('fScan.Types');
      v99:=Scalar('WORD');
      v100:=Scalar('BOOLEAN');
      Builtin('ASSERT',[ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.lpar'))]);
      v94.V.Put(Num(0));
      v100.V.Put(Bool(True));
      v96.V.Put(Num(1));
      v95.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        Builtin('INC',[v94]);
        if ArcBinary('>',v94,v92).V.Truth then begin
          H.Call('fScan.Error',[Num(32)]);
          Exit(Bool(False).V.Clone);
        end;
        H.Call('fScan.MarkPos1',[]);
        H.Call('fScan.GetSy',[]);
        v97.V.Put(v91.V.Item(ArcBinary('-',v94,Num(1)).V.N).V.Field('lo'));
        if H.Call('fExpr.Expr',[v98,v99]).V.Truth then begin
          if v100.V.Truth then begin
            Builtin('INC',[v95,ArcBinary('*',v96,ArcBinary('-',CastTo(Scalar('INTEGER'),v99),v97))]);
          end
          else begin
            v95.V.Put(ArcBinary('*',v96,ArcBinary('-',CastTo(Scalar('INTEGER'),v99),v97)));
            if ArcBinary('>',v95,Num(255)).V.Truth then begin
              H.Call('fGen.li',[v95]);
              H.Call('fGen.c',[v53]);
              H.Call('fGen.epop',[]);
            end
            else
            if ArcBinary('>',v95,Num(0)).V.Truth then begin
              H.Call('fGen.c1',[v60,v95]);
            end;
          end;
        end
        else begin
          if ArcBinary('#',v97,Num(0)).V.Truth then begin
            H.Call('fGen.li',[v97]);
            H.Call('fGen.c',[v54]);
            H.Call('fGen.epop',[]);
          end;
          if ArcBinary('#',v96,Num(1)).V.Truth then begin
            if v100.V.Truth then begin
              H.Call('fGen.li',[v96]);
              H.Call('fGen.c',[v55]);
              H.Call('fGen.epop',[]);
            end
            else begin
              H.Call('fGen.li',[v96]);
              H.Call('fGen.c',[v67]);
              H.Call('fGen.epop',[]);
              H.Call('fGen.epop',[]);
            end;
          end;
          if v100.V.Truth then begin
            v100.V.Put(Bool(False));
            if Bool(ArcBinary('>',v95,Num(255)).V.Truth or ArcBinary('<',v95,Num(0)).V.Truth).V.Truth then begin
              H.Call('fGen.li',[v95]);
              H.Call('fGen.c',[v53]);
              H.Call('fGen.epop',[]);
            end
            else
            if ArcBinary('>',v95,Num(0)).V.Truth then begin
              H.Call('fGen.c1',[v60,v95]);
            end;
          end;
        end;
        if ArcBinary('#',v98,H.Lookup('fExpr.Int')).V.Truth then begin
          H.Call('fScan.Error',[Num(27)]);
          Exit(Bool(False).V.Clone);
        end;
        v96.V.Put(ArcBinary('*',v96,ArcBinary('+',ArcBinary('-',v91.V.Item(ArcBinary('-',v94,Num(1)).V.N).V.Field('hi'),v97),Num(1))));
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.rpar')).V.Truth then begin
          Break;
        end;
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExpr.coma')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fExpr.coma')]);
          Exit(Bool(False).V.Clone);
        end;
      end;
      if ArcBinary('<',v94,v92).V.Truth then begin
        H.Call('fScan.Error',[Num(32)]);
        Exit(Bool(False).V.Clone);
      end;
      if v100.V.Truth then begin
        if ArcBinary('>',v95,v93).V.Truth then begin
          H.Call('fScan.Error',[Num(33)]);
          Exit(Bool(False).V.Clone);
        end;
        H.Call('fGen.li',[v95]);
      end
      else begin
      end;
      Exit(Bool(True).V.Clone);
    end;
    function p101(const A: array of ICell): ICell; { Apply }
    var
      v102: ICell;
      v103: ICell;
      v104: ICell;
      v105: ICell;
      tmp106: ICell;
      tmp107: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v102:=A[0];
      v103:=A[1].V.Clone;
      v104:=A[2].V.Clone;
      v105:=A[3].V.Clone;
      if Bool(Bool(ArcBinary('=',v102,H.Lookup('fExpr.Real')).V.Truth or ArcBinary('=',v103,H.Lookup('fExpr.Real')).V.Truth).V.Truth or ArcBinary('=',v104,H.Lookup('fExpr.power')).V.Truth).V.Truth then begin
        if ArcUnary('NOT',ArcBinary('=',v102,H.Lookup('fExpr.Real'))).V.Truth then begin
          H.Call('fGen.InsertCode',[v105,v45]);
          H.Call('fGen.InsertCode',[ArcBinary('+',v105,Num(1)),Num(0)]);
        end
        else
        if ArcUnary('NOT',ArcBinary('=',v103,H.Lookup('fExpr.Real'))).V.Truth then begin
          H.Call('fGen.c1',[v45,Num(0)]);
        end
        else begin
        end;
        v102.V.Put(H.Lookup('fExpr.Real'));
        if Bool(ArcBinary('<',Builtin('ORD',[v104]),Builtin('ORD',[H.Lookup('fExpr.and')])).V.Truth and ArcBinary('>',Builtin('ORD',[v104]),Builtin('ORD',[H.Lookup('fExpr.minus')])).V.Truth).V.Truth then begin
          H.Call('fGen.c',[v52]);
          v102.V.Put(H.Lookup('fExpr.Logic'));
        end;
        tmp106 := v104.V.Clone;
        if Matches(tmp106,H.Lookup('fExpr.power'),nil) then begin
          H.Call('fGen.c1',[v45,Num(4)]);
        end else
        if Matches(tmp106,H.Lookup('fExpr.slash'),nil) then begin
          H.Call('fGen.c',[v50]);
        end else
        if Matches(tmp106,H.Lookup('fExpr.times'),nil) then begin
          H.Call('fGen.c',[v49]);
        end else
        if Matches(tmp106,H.Lookup('fExpr.plus'),nil) then begin
          H.Call('fGen.c',[v46]);
        end else
        if Matches(tmp106,H.Lookup('fExpr.minus'),nil) then begin
          H.Call('fGen.c',[v47]);
        end else
        if Matches(tmp106,H.Lookup('fExpr.lt'),nil) then begin
          H.Call('fGen.c',[v37]);
        end else
        if Matches(tmp106,H.Lookup('fExpr.le'),nil) then begin
          H.Call('fGen.c',[v38]);
        end else
        if Matches(tmp106,H.Lookup('fExpr.eq'),nil) then begin
          H.Call('fGen.c',[v42]);
        end else
        if Matches(tmp106,H.Lookup('fExpr.ne'),nil) then begin
          H.Call('fGen.c',[v43]);
        end else
        if Matches(tmp106,H.Lookup('fExpr.ge'),nil) then begin
          H.Call('fGen.c',[v41]);
        end else
        if Matches(tmp106,H.Lookup('fExpr.gt'),nil) then begin
          H.Call('fGen.c',[v39]);
        end else
        begin
          H.Call('fScan.Error',[Num(12)]);
        end;
        H.Call('fGen.epop',[]);
      end
      else
      if Bool(ArcBinary('=',v102,H.Lookup('fExpr.Int')).V.Truth and ArcBinary('=',v103,H.Lookup('fExpr.Int')).V.Truth).V.Truth then begin
        tmp107 := v104.V.Clone;
        if Matches(tmp107,H.Lookup('fExpr.slash'),nil) then begin
          H.Call('fGen.c',[v56]);
        end else
        if Matches(tmp107,H.Lookup('fExpr.times'),nil) then begin
          H.Call('fGen.c',[v55]);
        end else
        if Matches(tmp107,H.Lookup('fExpr.plus'),nil) then begin
          H.Call('fGen.c',[v53]);
        end else
        if Matches(tmp107,H.Lookup('fExpr.minus'),nil) then begin
          H.Call('fGen.c',[v54]);
        end else
        if Matches(tmp107,H.Lookup('fExpr.lt'),nil) then begin
          H.Call('fGen.c',[v37]);
          v102.V.Put(H.Lookup('fExpr.Logic'));
        end else
        if Matches(tmp107,H.Lookup('fExpr.le'),nil) then begin
          H.Call('fGen.c',[v38]);
          v102.V.Put(H.Lookup('fExpr.Logic'));
        end else
        if Matches(tmp107,H.Lookup('fExpr.eq'),nil) then begin
          H.Call('fGen.c',[v42]);
          v102.V.Put(H.Lookup('fExpr.Logic'));
        end else
        if Matches(tmp107,H.Lookup('fExpr.ne'),nil) then begin
          H.Call('fGen.c',[v43]);
          v102.V.Put(H.Lookup('fExpr.Logic'));
        end else
        if Matches(tmp107,H.Lookup('fExpr.ge'),nil) then begin
          H.Call('fGen.c',[v41]);
          v102.V.Put(H.Lookup('fExpr.Logic'));
        end else
        if Matches(tmp107,H.Lookup('fExpr.gt'),nil) then begin
          H.Call('fGen.c',[v39]);
          v102.V.Put(H.Lookup('fExpr.Logic'));
        end else
        begin
          H.Call('fScan.Error',[Num(12)]);
        end;
        H.Call('fGen.epop',[]);
      end
      else begin
        H.Call('fScan.Error',[Num(13)]);
        v102.V.Put(H.Lookup('fExpr.Int'));
      end;
    end;
    function p108(const A: array of ICell): ICell; { Locfunction }
    var
      v109: ICell;
      v110: ICell;
      v111: ICell;
      v112: ICell;
      v113: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v109:=H.NewValue('fScan.Info');
      v110:=Scalar('INTEGER');
      v111:=H.NewValue('fScan.Types');
      v112:=Scalar('WORD');
      v113:=Scalar('BOOLEAN');
      v109.V.Field('name').V.Put(H.Lookup('fScan.idno'));
      H.Call('fScan.Unpack',[v109]);
      H.Call('fScan.GetSy',[]);
      if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExpr.lpar')).V.Truth then begin
        H.Call('fScan.Expected',[H.Lookup('fExpr.lpar')]);
        H.Call('fScan.FAULT',[]);
      end;
      v113.V.Put(ArcBinary('#',H.Call('fGen.Getdepth',[]),Num(0)));
      v110.V.Put(Num(1));
      if v113.V.Truth then begin
        H.Call('fGen.Store',[]);
      end;
      while True do begin
        ExCheckpoint;
        H.Call('fScan.MarkPos1',[]);
        H.Call('fScan.GetSy',[]);
        if H.Call('fExpr.Expr',[v111,v112]).V.Truth then begin
          H.Call('fGen.li',[CastTo(Scalar('INTEGER'),v112)]);
        end;
        if ArcBinary('#',v111,v109.V.Field('partypes').V.Deref.V.Item(ArcBinary('-',v110,Num(1)).V.N)).V.Truth then begin
          H.Call('fScan.ErrorId',[Num(6)]);
        end;
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.rpar')).V.Truth then begin
          Break;
        end
        else
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.coma')).V.Truth then begin
          Builtin('INC',[v110]);
          if ArcBinary('>',v110,v109.V.Field('dimension')).V.Truth then begin
            H.Call('fScan.Error',[Num(40)]);
            H.Call('fScan.FAULT',[]);
          end;
        end
        else begin
          H.Call('fScan.Expected',[H.Lookup('fExpr.coma')]);
          H.Call('fScan.FAULT',[]);
        end;
      end;
      if ArcBinary('#',v110,v109.V.Field('dimension')).V.Truth then begin
        H.Call('fScan.Error',[Num(40)]);
        Exit;
      end;
      H.Call('fGen.CL',[v109.V.Field('offset')]);
      if v113.V.Truth then begin
        H.Call('fGen.Lodfv',[]);
      end
      else begin
        H.Call('fGen.Setdepth',[Num(1)]);
      end;
    end;
    function p114(const A: array of ICell): ICell; { array_elem }
    var
      v115: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v115:=H.NewValue('fScan.Info');
      v115.V.Field('name').V.Put(H.Lookup('fScan.idno'));
      H.Call('fScan.GetSy',[]);
      if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExpr.lpar')).V.Truth then begin
        H.Call('fScan.Expected',[H.Lookup('fExpr.lpar')]);
        H.Call('fScan.FAULT',[]);
      end;
      H.Call('fScan.Unpack',[v115]);
      if v115.V.Field('param').V.Truth then begin
        H.Call('fGen.llw',[v115.V.Field('offset')]);
        H.Call('fGen.lsw',[Num(0)]);
      end
      else begin
        H.Call('fGen.lgw',[v115.V.Field('offset')]);
      end;
      if p90([v115.V.Field('desc').V.Deref,v115.V.Field('dimension'),v115.V.Field('abs')]).V.Truth then begin
        H.Call('fGen.c',[v44]);
      end;
      H.Call('fGen.epop',[]);
    end;
    function p117(const A: array of ICell): ICell; { SetFN }
    var
      v118: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v118:=A[0].V.Clone;
      v116.V.Put(v118);
    end;
    function p119(const A: array of ICell): ICell; { FunctionCall }
    var
      v120: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v120:=Scalar('BOOLEAN');
      v120.V.Put(ArcBinary('#',H.Call('fGen.Getdepth',[]),Num(0)));
      if v120.V.Truth then begin
        H.Call('fGen.Store',[]);
      end;
      H.Call('fExpr.ExtCall',[]);
      if v120.V.Truth then begin
        H.Call('fGen.Lodfv',[]);
      end
      else begin
        H.Call('fGen.Setdepth',[Num(1)]);
      end;
    end;
    function p121(const A: array of ICell): ICell; { CONSTANT }
    var
      v122: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v122:=H.NewValue('fScan.Info');
      v122.V.Field('name').V.Put(H.Lookup('fScan.idno'));
      H.Call('fScan.Unpack',[v122]);
      H.Call('fGen.li',[CastTo(Scalar('INTEGER'),v122.V.Field('offset'))]);
    end;
    function p123(const A: array of ICell): ICell; { DoEmpty }
    var
      v124: ICell;
      v125: ICell;
      v126: ICell;
      v127: ICell;
      v128: ICell;
      v129: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v124:=A[0];
      v125:=H.NewValue('fScan.Info');
      v126:=Scalar('INTEGER');
      v127:=H.NewValue('fScan.Idname');
      v128:=H.NewValue('fScan.Types');
      v129:=H.NewValue('fScan.PointPS');
      v126.V.Put(H.Lookup('fScan.idno'));
      H.Call('fScan.MarkPos1',[]);
      H.Call('fScan.GetSy',[]);
      H.Call('fScan.BackUp1',[]);
      H.Lookup('fScan.idno').V.Put(v126);
      if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExpr.lpar')).V.Truth then begin
        H.Call('fScan.Warning',[Num(1)]);
        H.Call('fScan.SetMode',[H.Lookup('fScan.idno'),H.Lookup('fExpr.Var')]);
        v125.V.Field('name').V.Put(H.Lookup('fScan.idno'));
        v125.V.Field('param').V.Put(Bool(False));
        v125.V.Field('offset').V.Put(H.Call('fDcl.GiveGW',[]));
        H.Call('fScan.GenObj',[v125]);
        H.Call('fGen.lgw',[v125.V.Field('offset')]);
      end
      else begin
        H.Call('fScan.ErrorId',[Num(9)]);
        H.Call('fScan.FAULT',[]);
      end;
    end;
    function p130(const A: array of ICell): ICell; { Factor2 }
    var
      v131: ICell;
      v132: ICell;
      tmp133: ICell;
      tmp134: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v131:=A[0];
      v132:=Scalar('WORD');
      tmp133 := H.Lookup('fScan.sy').V.Clone;
      if Matches(tmp133,H.Lookup('fExpr.lpar'),nil) then begin
        H.Call('fScan.MarkPos1',[]);
        H.Call('fScan.GetSy',[]);
        if H.Call('fExpr.Expr',[v131,v132]).V.Truth then begin
          H.Call('fGen.li',[CastTo(Scalar('INTEGER'),v132)]);
        end;
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fExpr.rpar')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fExpr.rpar')]);
        end;
      end else
      if Matches(tmp133,H.Lookup('fExpr.id'),nil) then begin
        v131.V.Put(H.Call('fScan.GetType',[H.Lookup('fScan.idno')]));
        tmp134 := H.Call('fScan.GetMode',[H.Lookup('fScan.idno')]).V.Clone;
        if Matches(tmp134,H.Lookup('fExpr.Var'),nil) then begin
          H.Call('fGen.LoadVal',[H.Lookup('fScan.idno')]);
        end else
        if Matches(tmp134,H.Lookup('fExpr.Func'),nil) then begin
          p119([]);
        end else
        if Matches(tmp134,H.Lookup('fExpr.Subr'),nil) then begin
          H.Call('fScan.ErrorId',[Num(5)]);
          H.Call('fScan.FAULT',[]);
        end else
        if Matches(tmp134,H.Lookup('fExpr.LocFunc'),nil) then begin
          if ArcBinary('=',H.Lookup('fScan.idno'),v116).V.Truth then begin
            H.Call('fScan.Error',[Num(39)]);
            Exit;
          end;
          p108([]);
        end else
        if Matches(tmp134,H.Lookup('fExpr.Const'),nil) then begin
          p121([]);
        end else
        if Matches(tmp134,H.Lookup('fExpr.Array'),nil) then begin
          p114([]);
        end else
        if Matches(tmp134,H.Lookup('fExpr.Empty'),nil) then begin
          p123([v131]);
        end else
        if Matches(tmp134,H.Lookup('fExpr.LocVar'),nil) then begin
          H.Call('fGen.LoadLocVal',[H.Lookup('fScan.idno')]);
        end else
        raise EMxFault.Create('CASE range');
      end else
      if Matches(tmp133,H.Lookup('fExpr.const'),nil) then begin
        v131.V.Put(H.Lookup('fExpr.Int'));
        H.Call('fGen.li',[H.Lookup('fScan.Ival')]);
      end else
      if Matches(tmp133,H.Lookup('fExpr.realconst'),nil) then begin
        v131.V.Put(H.Lookup('fExpr.Real'));
        H.Call('fGen.li',[CastTo(Scalar('INTEGER'),H.Lookup('fScan.Rval'))]);
      end else
      begin
        H.Call('fScan.Error',[Num(15)]);
        H.Call('fScan.FAULT',[]);
      end;
    end;
    function p135(const A: array of ICell): ICell; { Factor1 }
    var
      v136: ICell;
      v137: ICell;
      v138: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v136:=A[0];
      v137:=H.NewValue('fScan.Types');
      v138:=Scalar('INTEGER');
      p130([v136]);
      v138.V.Put(H.Lookup('fGen.cp'));
      H.Call('fScan.GetSy',[]);
      if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.power')).V.Truth then begin
        H.Call('fScan.GetSy',[]);
        p130([v137]);
        p101([v136,v137,H.Lookup('fExpr.power'),v138]);
        H.Call('fScan.GetSy',[]);
      end;
    end;
    function p139(const A: array of ICell): ICell; { Factor }
    var
      v140: ICell;
      tmp141: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v140:=A[0];
      if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.plus')).V.Truth then begin
        H.Call('fScan.GetSy',[]);
        p135([v140]);
      end
      else
      if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.minus')).V.Truth then begin
        H.Call('fScan.GetSy',[]);
        p135([v140]);
        tmp141 := v140.V.Clone;
        if Matches(tmp141,H.Lookup('fExpr.Real'),nil) then begin
          H.Call('fGen.c',[v51]);
        end else
        if Matches(tmp141,H.Lookup('fExpr.Int'),nil) then begin
          H.Call('fGen.c',[v40]);
        end else
        begin
          H.Call('fScan.Error',[Num(13)]);
          v140.V.Put(H.Lookup('fExpr.Int'));
        end;
      end
      else begin
        p135([v140]);
      end;
    end;
    function p142(const A: array of ICell): ICell; { Term }
    var
      v143: ICell;
      v144: ICell;
      v145: ICell;
      v146: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v143:=A[0];
      v144:=H.NewValue('fScan.Types');
      v145:=H.NewValue('fScan.Symbol');
      v146:=Scalar('INTEGER');
      p139([v143]);
      while Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.slash')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.times')).V.Truth).V.Truth do begin
        ExCheckpoint;
        v146.V.Put(H.Lookup('fGen.cp'));
        v145.V.Put(H.Lookup('fScan.sy'));
        H.Call('fScan.GetSy',[]);
        p139([v144]);
        p101([v143,v144,v145,v146]);
      end;
    end;
    function p147(const A: array of ICell): ICell; { Simple }
    var
      v148: ICell;
      v149: ICell;
      v150: ICell;
      v151: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v148:=A[0];
      v149:=H.NewValue('fScan.Types');
      v150:=H.NewValue('fScan.Symbol');
      v151:=Scalar('INTEGER');
      p142([v148]);
      while Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.plus')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.minus')).V.Truth).V.Truth do begin
        ExCheckpoint;
        v151.V.Put(H.Lookup('fGen.cp'));
        v150.V.Put(H.Lookup('fScan.sy'));
        H.Call('fScan.GetSy',[]);
        p142([v149]);
        p101([v148,v149,v150,v151]);
      end;
    end;
    function p152(const A: array of ICell): ICell; { Expr3 }
    var
      v153: ICell;
      v154: ICell;
      v155: ICell;
      v156: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v153:=A[0];
      v154:=H.NewValue('fScan.Types');
      v155:=H.NewValue('fScan.Symbol');
      v156:=Scalar('INTEGER');
      if Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.false')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.true')).V.Truth).V.Truth then begin
        H.Call('fScan.Error',[Num(31)]);
        v153.V.Put(H.Lookup('fExpr.Logic'));
        H.Call('fScan.GetSy',[]);
        Exit;
      end;
      p147([v153]);
      v156.V.Put(H.Lookup('fGen.cp'));
      if Bool(ArcBinary('<',Builtin('ORD',[H.Lookup('fScan.sy')]),Builtin('ORD',[H.Lookup('fExpr.and')])).V.Truth and ArcBinary('>',Builtin('ORD',[H.Lookup('fScan.sy')]),Builtin('ORD',[H.Lookup('fExpr.minus')])).V.Truth).V.Truth then begin
        v155.V.Put(H.Lookup('fScan.sy'));
        H.Call('fScan.GetSy',[]);
        p147([v154]);
        p101([v153,v154,v155,v156]);
      end;
    end;
    function p157(const A: array of ICell): ICell; { Expr2 }
    var
      v158: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v158:=A[0];
      if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.not')).V.Truth then begin
        H.Call('fScan.GetSy',[]);
        p152([v158]);
        if ArcBinary('#',v158,H.Lookup('fExpr.Logic')).V.Truth then begin
          H.Call('fScan.Error',[Num(13)]);
          v158.V.Put(H.Lookup('fExpr.Logic'));
        end;
        H.Call('fGen.c',[v59]);
      end
      else begin
        p152([v158]);
      end;
    end;
    function p159(const A: array of ICell): ICell; { Expr1 }
    var
      v160: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v160:=A[0];
      p157([v160]);
      while ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.and')).V.Truth do begin
        ExCheckpoint;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',v160,H.Lookup('fExpr.Logic')).V.Truth then begin
          H.Call('fScan.Error',[Num(13)]);
          v160.V.Put(H.Lookup('fExpr.Logic'));
        end;
        p157([v160]);
        if ArcBinary('#',v160,H.Lookup('fExpr.Logic')).V.Truth then begin
          H.Call('fScan.Error',[Num(13)]);
          v160.V.Put(H.Lookup('fExpr.Logic'));
        end;
        H.Call('fGen.c',[v57]);
        H.Call('fGen.epop',[]);
      end;
    end;
    function p161(const A: array of ICell): ICell; { Expr }
    var
      v162: ICell;
      v163: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v162:=A[0];
      v163:=A[1];
      if H.Call('fExpr.cExpr',[v162]).V.Truth then begin
        v163.V.Put(H.Lookup('fExpr.val'));
        Exit(Bool(True).V.Clone);
      end;
      H.Call('fScan.BackUp1',[]);
      H.Call('fScan.GetSy',[]);
      p159([v162]);
      while ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fExpr.or')).V.Truth do begin
        ExCheckpoint;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',v162,H.Lookup('fExpr.Logic')).V.Truth then begin
          H.Call('fScan.Error',[Num(13)]);
          v162.V.Put(H.Lookup('fExpr.Logic'));
        end;
        p159([v162]);
        if ArcBinary('#',v162,H.Lookup('fExpr.Logic')).V.Truth then begin
          H.Call('fScan.Error',[Num(13)]);
          v162.V.Put(H.Lookup('fExpr.Logic'));
        end;
        H.Call('fGen.c',[v58]);
        H.Call('fGen.epop',[]);
      end;
      Exit(Bool(False).V.Clone);
    end;
  begin
    Result:=nil;
    p1([]);
    v37:=Num(160);
    v38:=Num(161);
    v39:=Num(162);
    v40:=Num(167);
    v41:=Num(163);
    v42:=Num(164);
    v43:=Num(165);
    v44:=Num(65);
    v45:=Num(159);
    v46:=Num(152);
    v47:=Num(153);
    v48:=Num(157);
    v49:=Num(154);
    v50:=Num(155);
    v51:=Num(158);
    v52:=Num(156);
    v53:=Num(136);
    v54:=Num(137);
    v55:=Num(138);
    v56:=Num(139);
    v57:=Num(169);
    v58:=Num(168);
    v59:=Num(174);
    v60:=Num(22);
    v61:=Num(199);
    v62:=Num(177);
    v63:=Num(232);
    v64:=Num(176);
    v65:=Num(81);
    v66:=Num(66);
    v67:=Num(234);
    p68([]);
    v116:=Scalar('INTEGER');
    if Entry='Constantexpresion' then Exit(p1(Args));
    if Entry='CallExternal' then Exit(p68(Args));
    if Entry='LoadInd' then Exit(p90(Args));
    if Entry='Apply' then Exit(p101(Args));
    if Entry='Locfunction' then Exit(p108(Args));
    if Entry='array_elem' then Exit(p114(Args));
    if Entry='SetFN' then Exit(p117(Args));
    if Entry='FunctionCall' then Exit(p119(Args));
    if Entry='CONSTANT' then Exit(p121(Args));
    if Entry='DoEmpty' then Exit(p123(Args));
    if Entry='Factor2' then Exit(p130(Args));
    if Entry='Factor1' then Exit(p135(Args));
    if Entry='Factor' then Exit(p139(Args));
    if Entry='Term' then Exit(p142(Args));
    if Entry='Simple' then Exit(p147(Args));
    if Entry='Expr3' then Exit(p152(Args));
    if Entry='Expr2' then Exit(p157(Args));
    if Entry='Expr1' then Exit(p159(Args));
    if Entry='Expr' then Exit(p161(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['fDcl.GiveGW']);
  H.Require(['fExpr.Array']);
  H.Require(['fExpr.Const']);
  H.Require(['fExpr.Empty']);
  H.Require(['fExpr.Expr']);
  H.Require(['fExpr.ExtCall']);
  H.Require(['fExpr.FLOAT']);
  H.Require(['fExpr.Func']);
  H.Require(['fExpr.Int']);
  H.Require(['fExpr.LoadInd']);
  H.Require(['fExpr.LocFunc']);
  H.Require(['fExpr.LocVar']);
  H.Require(['fExpr.Logic']);
  H.Require(['fExpr.Real']);
  H.Require(['fExpr.Subr']);
  H.Require(['fExpr.Var']);
  H.Require(['fExpr.and']);
  H.Require(['fExpr.cExpr']);
  H.Require(['fExpr.coma']);
  H.Require(['fExpr.const']);
  H.Require(['fExpr.eq']);
  H.Require(['fExpr.false']);
  H.Require(['fExpr.ge']);
  H.Require(['fExpr.gt']);
  H.Require(['fExpr.id']);
  H.Require(['fExpr.le']);
  H.Require(['fExpr.lpar']);
  H.Require(['fExpr.lt']);
  H.Require(['fExpr.minus']);
  H.Require(['fExpr.ne']);
  H.Require(['fExpr.not']);
  H.Require(['fExpr.or']);
  H.Require(['fExpr.plus']);
  H.Require(['fExpr.power']);
  H.Require(['fExpr.realconst']);
  H.Require(['fExpr.rpar']);
  H.Require(['fExpr.slash']);
  H.Require(['fExpr.times']);
  H.Require(['fExpr.true']);
  H.Require(['fExpr.val']);
  H.Require(['fExt.GetParam']);
  H.Require(['fExt.SetParList']);
  H.Require(['fGen.Alloc']);
  H.Require(['fGen.BackC1']);
  H.Require(['fGen.CL']);
  H.Require(['fGen.CallExt']);
  H.Require(['fGen.Getdepth']);
  H.Require(['fGen.InsertCode']);
  H.Require(['fGen.LoadAdr']);
  H.Require(['fGen.LoadLocVal']);
  H.Require(['fGen.LoadVal']);
  H.Require(['fGen.Lodfv']);
  H.Require(['fGen.MarkC1']);
  H.Require(['fGen.Setdepth']);
  H.Require(['fGen.Store']);
  H.Require(['fGen.c']);
  H.Require(['fGen.c1']);
  H.Require(['fGen.cp']);
  H.Require(['fGen.epop']);
  H.Require(['fGen.epush']);
  H.Require(['fGen.lgw']);
  H.Require(['fGen.li']);
  H.Require(['fGen.llw']);
  H.Require(['fGen.lsw']);
  H.Require(['fScan.BackUp1']);
  H.Require(['fScan.Descriptor']);
  H.Require(['fScan.Error']);
  H.Require(['fScan.ErrorId']);
  H.Require(['fScan.Expected']);
  H.Require(['fScan.FAULT']);
  H.Require(['fScan.GenObj']);
  H.Require(['fScan.GetMode']);
  H.Require(['fScan.GetSy']);
  H.Require(['fScan.GetType']);
  H.Require(['fScan.Idname']);
  H.Require(['fScan.Info']);
  H.Require(['fScan.Ival']);
  H.Require(['fScan.MarkPos1']);
  H.Require(['fScan.Mode']);
  H.Require(['fScan.PointPS']);
  H.Require(['fScan.Rval']);
  H.Require(['fScan.SetMode']);
  H.Require(['fScan.Symbol']);
  H.Require(['fScan.Types']);
  H.Require(['fScan.Unpack']);
  H.Require(['fScan.Warning']);
  H.Require(['fScan.idno']);
  H.Require(['fScan.sy']);
  Result:=Main([]);
end;
end.
