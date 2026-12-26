unit fn;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { fn }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    function p7(const A: array of ICell): ICell; { Labels }
    var
      v8: ICell;
      v9: ICell;
      function p10(const A: array of ICell): ICell; { InitLabels }
      begin
        Result:=nil;
        CheckCount(A,0);
        v8.V.Put(Scalar('ADDRESS'));
        v9.V.Put(Scalar('ADDRESS'));
      end;
      function p11(const A: array of ICell): ICell; { PutLabel }
      var
        v12: ICell;
        v13: ICell;
        v14: ICell;
        v15: ICell;
        v16: ICell;
        v17: ICell;
        v18: ICell;
        v19: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v12:=A[0].V.Clone;
        v13:=A[1].V.Clone;
        v14:=Scalar('ADDRESS');
        v15:=Scalar('ADDRESS');
        v16:=Scalar('ADDRESS');
        v17:=Scalar('ADDRESS');
        v18:=Scalar('ADDRESS');
        v19:=Scalar('ADDRESS');
        if ArcBinary('=',v12,Num(0)).V.Truth then begin
          Exit;
        end;
        if ArcBinary('=',v9,Scalar('ADDRESS')).V.Truth then begin
          H.Call('fScan.Give',[v9,H.Call('fn.TSIZE',[ArcRecord(['label','level','cp','next'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS')])])]);
          v18.V.Put(v9);
        end
        else begin
          v18.V.Put(v9);
          while ArcBinary('#',v18,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('=',v18.V.Deref.V.Field('label'),v12).V.Truth then begin
              H.Call('fScan.Error',[Num(9)]);
              Exit;
            end;
            v19.V.Put(v18);
            v18.V.Put(v18.V.Deref.V.Field('next'));
          end;
          H.Call('fScan.Give',[v18,H.Call('fn.TSIZE',[ArcRecord(['label','level','cp','next'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS')])])]);
          StoreValue(v19.V.Deref.V.Field('next'),v18);
        end;
        StoreValue(v18.V.Deref.V.Field('label'),v12);
        StoreValue(v18.V.Deref.V.Field('level'),v1);
        StoreValue(v18.V.Deref.V.Field('cp'),v13);
        StoreValue(v18.V.Deref.V.Field('next'),Scalar('ADDRESS'));
        v16.V.Put(v8);
        while ArcBinary('#',v16,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',v16.V.Deref.V.Field('label'),v12).V.Truth then begin
            if ArcBinary('=',v16,v8).V.Truth then begin
              v8.V.Put(v16.V.Deref.V.Field('next'));
            end
            else begin
              StoreValue(v17.V.Deref.V.Field('next'),v16.V.Deref.V.Field('next'));
            end;
            v14.V.Put(v16.V.Deref.V.Field('from'));
            Builtin('ASSERT',[ArcBinary('#',v14,Scalar('ADDRESS'))]);
            H.Call('fScan.Free',[v16,H.Call('fn.TSIZE',[ArcRecord(['label','next','from'],[Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('ADDRESS')])])]);
            while ArcBinary('#',v14,Scalar('ADDRESS')).V.Truth do begin
              ExCheckpoint;
              if ArcBinary('<',v14.V.Deref.V.Field('level'),v1).V.Truth then begin
                H.Call('fScan.Error',[Num(8)]);
              end
              else begin
                H.Call('fGen.Jump',[v14.V.Deref.V.Field('from'),v13]);
              end;
              v15.V.Put(v14);
              H.Call('fScan.Free',[v15,H.Call('fn.TSIZE',[ArcRecord(['from','level','next'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS')])])]);
              v14.V.Put(v14.V.Deref.V.Field('next'));
            end;
            Exit;
          end;
          v17.V.Put(v16);
          v16.V.Put(v16.V.Deref.V.Field('next'));
        end;
      end;
      function p20(const A: array of ICell): ICell; { FinishCheck }
      var
        v21: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v21:=Scalar('ADDRESS');
        if ArcBinary('=',v8,Scalar('ADDRESS')).V.Truth then begin
          Exit;
        end;
        v21.V.Put(v8);
        H.Call('StdIO.Show',[TextValue(#238#197#32#206#193#202#196#197#206#217#32#205#197#212#203#201#58)]);
        Builtin('INC',[H.Lookup('fScan.ErrorCo')]);
        while ArcBinary('#',v21,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          H.Call('StdIO.print',[TextValue(#32#32#32#37#100),v21.V.Deref.V.Field('label')]);
          v21.V.Put(v21.V.Deref.V.Field('next'));
        end;
        Builtin('HALT',[]);
      end;
      function p22(const A: array of ICell): ICell; { ExitBody }
      var
        v23: ICell;
        v24: ICell;
        v25: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v23:=Scalar('ADDRESS');
        v24:=Scalar('ADDRESS');
        v25:=Scalar('ADDRESS');
        v23.V.Put(v9);
        while ArcBinary('#',v23,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',v23.V.Deref.V.Field('level'),v1).V.Truth then begin
            StoreValue(v23.V.Deref.V.Field('level'),Num(255));
          end;
          v23.V.Put(v23.V.Deref.V.Field('next'));
        end;
        v24.V.Put(v8);
        while ArcBinary('#',v24,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          v25.V.Put(v24.V.Deref.V.Field('from'));
          while ArcBinary('#',v25,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('=',v25.V.Deref.V.Field('level'),v1).V.Truth then begin
              StoreValue(v25.V.Deref.V.Field('level'),ArcBinary('-',v1,Num(1)));
            end;
            v25.V.Put(v25.V.Deref.V.Field('next'));
          end;
          v24.V.Put(v24.V.Deref.V.Field('next'));
        end;
      end;
      function p26(const A: array of ICell): ICell; { Goto }
      var
        v27: ICell;
        v28: ICell;
        v29: ICell;
        v30: ICell;
        v31: ICell;
        v32: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v27:=A[0].V.Clone;
        v28:=A[1].V.Clone;
        v29:=Scalar('ADDRESS');
        v30:=Scalar('ADDRESS');
        v31:=Scalar('ADDRESS');
        v32:=Scalar('ADDRESS');
        v32.V.Put(v9);
        while ArcBinary('#',v32,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('#',v32.V.Deref.V.Field('label'),v28).V.Truth then begin
            v32.V.Put(v32.V.Deref.V.Field('next'));
          end
          else
          if ArcBinary('<=',v32.V.Deref.V.Field('level'),v1).V.Truth then begin
            if ArcBinary('<',v32.V.Deref.V.Field('cp'),Num(0)).V.Truth then begin
              H.Call('fScan.Error',[Num(4)]);
            end;
            H.Call('fGen.JB',[v27,v32.V.Deref.V.Field('cp')]);
            Exit;
          end
          else begin
            H.Call('fScan.Error',[Num(8)]);
            Exit;
          end;
        end;
        v30.V.Put(v8);
        while ArcBinary('#',v30,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',v30.V.Deref.V.Field('label'),v28).V.Truth then begin
            Builtin('ASSERT',[ArcBinary('#',v30.V.Deref.V.Field('from'),Scalar('ADDRESS'))]);
            H.Call('fScan.Give',[v29,H.Call('fn.TSIZE',[ArcRecord(['from','level','next'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS')])])]);
            StoreValue(v29.V.Deref.V.Field('level'),v1);
            if v27.V.Truth then begin
              StoreValue(v29.V.Deref.V.Field('from'),H.Call('fGen.SetJLFC',[]));
            end
            else begin
              StoreValue(v29.V.Deref.V.Field('from'),H.Call('fGen.SetJLF',[]));
            end;
            StoreValue(v29.V.Deref.V.Field('next'),v30.V.Deref.V.Field('from'));
            StoreValue(v30.V.Deref.V.Field('from'),v29);
            Exit;
          end
          else begin
            v31.V.Put(v30);
            v30.V.Put(v30.V.Deref.V.Field('next'));
          end;
        end;
        H.Call('fScan.Give',[v30,H.Call('fn.TSIZE',[ArcRecord(['label','next','from'],[Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('ADDRESS')])])]);
        if ArcBinary('=',v8,Scalar('ADDRESS')).V.Truth then begin
          v8.V.Put(v30);
        end
        else begin
          StoreValue(v31.V.Deref.V.Field('next'),v30);
        end;
        StoreValue(v30.V.Deref.V.Field('label'),v28);
        StoreValue(v30.V.Deref.V.Field('next'),Scalar('ADDRESS'));
        H.Call('fScan.Give',[v29,H.Call('fn.TSIZE',[ArcRecord(['from','level','next'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS')])])]);
        StoreValue(v30.V.Deref.V.Field('from'),v29);
        StoreValue(v29.V.Deref.V.Field('level'),v1);
        StoreValue(v29.V.Deref.V.Field('next'),Scalar('ADDRESS'));
        if v27.V.Truth then begin
          StoreValue(v29.V.Deref.V.Field('from'),H.Call('fGen.SetJLFC',[]));
        end
        else begin
          StoreValue(v29.V.Deref.V.Field('from'),H.Call('fGen.SetJLF',[]));
        end;
      end;
      function p33(const A: array of ICell): ICell; { GetFmt }
      var
        v34: ICell;
        v35: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v34:=A[0].V.Clone;
        v35:=Scalar('ADDRESS');
        v35.V.Put(v9);
        while ArcBinary('#',v35,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('#',v35.V.Deref.V.Field('label'),v34).V.Truth then begin
            v35.V.Put(v35.V.Deref.V.Field('next'));
          end
          else begin
            if ArcBinary('>',v35.V.Deref.V.Field('cp'),Num(0)).V.Truth then begin
              H.Call('fScan.Error',[Num(4)]);
            end;
            Exit(ArcUnary('-',v35.V.Deref.V.Field('cp')).V.Clone);
          end;
        end;
        H.Call('fScan.Error',[Num(58)]);
        Exit(Num(0).V.Clone);
      end;
      function p36(const A: array of ICell): ICell; { SetFmt }
      var
        v37: ICell;
        v38: ICell;
        v39: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v37:=A[0].V.Clone;
        v38:=A[1].V.Clone;
        v39:=Scalar('ADDRESS');
        v39.V.Put(v9);
        while ArcBinary('#',v39,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('#',v39.V.Deref.V.Field('label'),v37).V.Truth then begin
            v39.V.Put(v39.V.Deref.V.Field('next'));
          end
          else begin
            if ArcBinary('<',v39.V.Deref.V.Field('cp'),Num(0)).V.Truth then begin
              H.Call('fScan.Error',[Num(4)]);
            end;
            StoreValue(v39.V.Deref.V.Field('cp'),ArcUnary('-',v38));
            Exit;
          end;
        end;
        H.Call('fScan.Error',[Num(58)]);
        Exit;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v8:=Scalar('ADDRESS');
      v9:=Scalar('ADDRESS');
    end;
    function p40(const A: array of ICell): ICell; { Stm }
    var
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
      v75: ICell;
      v76: ICell;
      v123: ICell;
      function p65(const A: array of ICell): ICell; { Assign }
      var
        v66: ICell;
        v67: ICell;
        v68: ICell;
        v69: ICell;
        v70: ICell;
        v71: ICell;
        v72: ICell;
        v73: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v66:=H.NewValue('fScan.Types');
        v67:=H.NewValue('fScan.Types');
        v68:=Scalar('WORD');
        v69:=Scalar('BOOLEAN');
        v70:=Scalar('INTEGER');
        v71:=Scalar('BOOLEAN');
        v72:=H.NewValue('fScan.Mode');
        v73:=H.NewValue('fScan.Info');
        H.Call('fScan.SetWork',[H.Lookup('fn.ass')]);
        H.Call('fScan.MarkPos',[]);
        H.Call('fGen.MarkC',[]);
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.id')).V.Truth then begin
          H.Call('fScan.Error',[Num(25)]);
          Exit(Bool(True).V.Clone);
        end;
        v70.V.Put(H.Lookup('fScan.idno'));
        H.Call('fScan.GetSy',[]);
        v72.V.Put(H.Call('fScan.GetMode',[v70]));
        v67.V.Put(H.Call('fScan.GetType',[v70]));
        v71.V.Put(Bool(ArcBinary('=',v72,H.Lookup('fn.Empty')).V.Truth and ArcBinary('=',H.Call('fScan.WhatSy?',[v70]),H.Lookup('fn.invKW')).V.Truth));
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.eqv')).V.Truth then begin
          if ArcBinary('=',v72,H.Lookup('fn.Var')).V.Truth then begin
            v73.V.Field('name').V.Put(v70);
            H.Call('fScan.Unpack',[v73]);
            if v73.V.Field('param').V.Truth then begin
              H.Call('fGen.llw',[v73.V.Field('offset')]);
            end;
          end
          else
          if ArcBinary('#',v72,H.Lookup('fn.Empty')).V.Truth then begin
            H.Call('fScan.Error',[Num(14)]);
            Exit(Bool(True).V.Clone);
          end;
          H.Call('fScan.MarkPos1',[]);
          H.Call('fScan.GetSy',[]);
          v69.V.Put(H.Call('fExpr.Expr',[v66,v68]));
          if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.coma')).V.Truth then begin
            if v71.V.Truth then begin
              H.Call('fScan.DelId',[v70]);
            end;
            H.Call('fScan.BackUp',[]);
            H.Call('fGen.BackC',[]);
            Exit(Bool(False).V.Clone);
          end
          else
          if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
            if v69.V.Truth then begin
              H.Call('fGen.li',[CastTo(Scalar('INTEGER'),v68)]);
            end;
            if ArcBinary('=',v72,H.Lookup('fn.Empty')).V.Truth then begin
              H.Call('fScan.SetMode',[v70,H.Lookup('fn.Var')]);
              v73.V.Field('offset').V.Put(H.Call('fDcl.GiveGW',[]));
              v73.V.Field('param').V.Put(Bool(False));
              v73.V.Field('name').V.Put(v70);
              H.Call('fScan.GenObj',[v73]);
            end;
            if ArcBinary('#',v67,v66).V.Truth then begin
              if Bool(ArcBinary('=',v66,H.Lookup('fn.Real')).V.Truth and ArcBinary('=',v67,H.Lookup('fn.Int')).V.Truth).V.Truth then begin
                H.Call('fGen.c1',[v41,Num(1)]);
              end
              else
              if Bool(ArcBinary('=',v66,H.Lookup('fn.Int')).V.Truth and ArcBinary('=',v67,H.Lookup('fn.Real')).V.Truth).V.Truth then begin
                H.Call('fGen.c1',[v41,Num(0)]);
              end
              else
              if ArcBinary('#',v66,H.Lookup('fn.Undef')).V.Truth then begin
                H.Call('fScan.Error',[Num(17)]);
                Exit(Bool(True).V.Clone);
              end;
            end;
            H.Call('fGen.StoreInVar',[v70]);
            Exit(Bool(True).V.Clone);
          end
          else begin
            H.Call('fScan.Error',[Num(16)]);
            Exit(Bool(True).V.Clone);
          end;
        end
        else
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.lpar')).V.Truth then begin
          if ArcBinary('#',v72,H.Lookup('fn.Array')).V.Truth then begin
            if v71.V.Truth then begin
              H.Call('fScan.DelId',[v70]);
            end;
            H.Call('fScan.BackUp',[]);
            Exit(Bool(False).V.Clone);
          end
          else begin
            v73.V.Field('name').V.Put(v70);
            H.Call('fScan.Unpack',[v73]);
            if v73.V.Field('param').V.Truth then begin
              H.Call('fGen.llw',[v73.V.Field('offset')]);
              H.Call('fGen.lsw',[Num(0)]);
            end
            else begin
              H.Call('fGen.lgw',[v73.V.Field('offset')]);
            end;
            if H.Call('fExpr.LoadInd',[v73.V.Field('desc').V.Deref,v73.V.Field('dimension'),v73.V.Field('abs')]).V.Truth then begin
              H.Call('fScan.GetSy',[]);
              if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.eqv')).V.Truth then begin
                H.Call('fScan.BackUp',[]);
                H.Call('fGen.BackC',[]);
                Exit(Bool(False).V.Clone);
              end;
              H.Call('fScan.MarkPos1',[]);
              H.Call('fScan.GetSy',[]);
              if H.Call('fExpr.Expr',[v66,v68]).V.Truth then begin
                H.Call('fGen.li',[CastTo(Scalar('INTEGER'),v68)]);
              end;
              if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
                if ArcBinary('#',v67,v66).V.Truth then begin
                  if Bool(ArcBinary('=',v66,H.Lookup('fn.Real')).V.Truth and ArcBinary('=',v67,H.Lookup('fn.Int')).V.Truth).V.Truth then begin
                    H.Call('fGen.c1',[v41,Num(1)]);
                  end
                  else
                  if Bool(ArcBinary('=',v66,H.Lookup('fn.Int')).V.Truth and ArcBinary('=',v67,H.Lookup('fn.Real')).V.Truth).V.Truth then begin
                    H.Call('fGen.c1',[v41,Num(0)]);
                  end
                  else
                  if ArcBinary('#',v66,H.Lookup('fn.Undef')).V.Truth then begin
                    H.Call('fScan.Error',[Num(17)]);
                  end;
                end;
                H.Call('fGen.c',[v53]);
                H.Call('fGen.epop',[]);
                H.Call('fGen.epop',[]);
                H.Call('fGen.epop',[]);
              end
              else begin
                H.Call('fScan.Error',[Num(16)]);
              end;
            end;
            Exit(Bool(True).V.Clone);
          end;
        end
        else begin
          if v71.V.Truth then begin
            H.Call('fScan.DelId',[v70]);
          end;
          H.Call('fScan.BackUp',[]);
          Exit(Bool(False).V.Clone);
        end;
      end;
      function p74(const A: array of ICell): ICell; { GetLabel }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.const')).V.Truth then begin
          H.Call('fScan.Error',[Num(4)]);
          Exit(Bool(False).V.Clone);
        end;
        if Bool(ArcBinary('<',H.Lookup('fScan.Ival'),Num(1)).V.Truth or ArcBinary('>',H.Lookup('fScan.Ival'),Num(99999)).V.Truth).V.Truth then begin
          H.Call('fScan.Error',[Num(4)]);
          Exit(Bool(False).V.Clone);
        end;
        Exit(Bool(True).V.Clone);
      end;
      function p77(const A: array of ICell): ICell; { If3 }
      var
        v78: ICell;
        v79: ICell;
        v80: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v78:=Scalar('INTEGER');
        v79:=Scalar('INTEGER');
        v80:=Scalar('INTEGER');
        if p74([]).V.Truth then begin
          v78.V.Put(H.Lookup('fScan.Ival'));
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.coma')).V.Truth then begin
            H.Call('fScan.Expected',[H.Lookup('fn.coma')]);
            Exit;
          end;
        end
        else begin
          Exit;
        end;
        if p74([]).V.Truth then begin
          v79.V.Put(H.Lookup('fScan.Ival'));
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.coma')).V.Truth then begin
            H.Call('fScan.Expected',[H.Lookup('fn.coma')]);
            Exit;
          end;
        end
        else begin
          Exit;
        end;
        if p74([]).V.Truth then begin
          v80.V.Put(H.Lookup('fScan.Ival'));
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
            H.Call('fScan.Error',[Num(16)]);
            Exit;
          end;
        end
        else begin
          Exit;
        end;
        if v76.V.Truth then begin
          if ArcBinary('=',CastTo(Scalar('INTEGER'),v75),Num(0)).V.Truth then begin
            H.Call('fn.Goto',[Bool(False),v79]);
          end
          else
          if ArcBinary('>',CastTo(Scalar('INTEGER'),v75),Num(0)).V.Truth then begin
            H.Call('fn.Goto',[Bool(False),v80]);
          end
          else begin
            H.Call('fn.Goto',[Bool(False),v78]);
          end;
        end
        else
        if Bool(ArcBinary('=',v78,v79).V.Truth and ArcBinary('=',v79,v80).V.Truth).V.Truth then begin
          H.Call('fGen.BackC',[]);
          H.Call('fn.Goto',[Bool(False),v78]);
        end
        else
        if ArcBinary('=',v78,v79).V.Truth then begin
          H.Call('fGen.li',[Num(0)]);
          H.Call('fGen.c',[v44]);
          H.Call('fGen.epop',[]);
          H.Call('fn.Goto',[Bool(True),v80]);
          H.Call('fn.Goto',[Bool(False),v78]);
        end
        else
        if ArcBinary('=',v80,v79).V.Truth then begin
          H.Call('fGen.li',[Num(0)]);
          H.Call('fGen.c',[v48]);
          H.Call('fGen.epop',[]);
          H.Call('fn.Goto',[Bool(True),v80]);
          H.Call('fn.Goto',[Bool(False),v78]);
        end
        else begin
          H.Call('fGen.c',[v47]);
          H.Call('fGen.epush',[]);
          H.Call('fGen.slw',[ArcBinary('+',H.Lookup('fDcl.ParNo'),Num(5))]);
          H.Call('fn.Goto',[Bool(True),v79]);
          H.Call('fGen.llw',[ArcBinary('+',H.Lookup('fDcl.ParNo'),Num(5))]);
          H.Call('fGen.li',[Num(0)]);
          H.Call('fGen.c',[v44]);
          H.Call('fGen.epop',[]);
          H.Call('fn.Goto',[Bool(True),v80]);
          H.Call('fn.Goto',[Bool(False),v78]);
        end;
      end;
      function p81(const A: array of ICell): ICell; { SubrCall }
      var
        v82: ICell;
        v83: ICell;
        v84: ICell;
        v85: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v82:=H.NewValue('fScan.Info');
        v83:=H.NewValue('fScan.Idname');
        v84:=H.NewValue('fScan.PointPS');
        v85:=H.NewValue('fScan.Types');
        H.Call('fScan.SetWork',[H.Lookup('fn.ass')]);
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.id')).V.Truth then begin
          H.Call('fScan.Error',[Num(25)]);
          Exit(Bool(True).V.Clone);
        end;
        if ArcBinary('=',H.Call('fScan.GetMode',[H.Lookup('fScan.idno')]),H.Lookup('fn.Empty')).V.Truth then begin
          H.Call('fScan.ErrorId',[Num(9)]);
          Exit(Bool(True).V.Clone);
        end;
        H.Call('fExpr.ExtCall',[]);
        Exit(Bool(False).V.Clone);
      end;
      function p86(const A: array of ICell): ICell; { Return }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('=',H.Lookup('fDcl.self'),H.Lookup('fn.main')).V.Truth then begin
          H.Call('fScan.Error',[Num(44)]);
          Exit(Bool(True).V.Clone);
        end;
        if ArcBinary('=',H.Lookup('fDcl.self'),H.Lookup('fn.function')).V.Truth then begin
          H.Call('fGen.LoadVal',[H.Lookup('fDcl.ModIdno')]);
        end;
        H.Call('fGen.c',[v42]);
        Exit(Bool(False).V.Clone);
      end;
      function p87(const A:array of ICell):ICell; forward;
      function p88(const A: array of ICell): ICell; { IfL }
      var
        v89: ICell;
        tmp90: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v89:=Scalar('INTEGER');
        H.Call('fGen.MarkC1',[]);
        if v76.V.Truth then begin
          if CastTo(Scalar('BOOLEAN'),v75).V.Truth then begin
            if p65([]).V.Truth then begin
              Exit(Bool(True).V.Clone);
            end;
          end
          else
          if p65([]).V.Truth then begin
            H.Call('fGen.BackC',[]);
            Exit(Bool(True).V.Clone);
          end
          else begin
            H.Call('fScan.SetWork',[H.Lookup('fn.kw')]);
            H.Call('fScan.GetSy',[]);
            Exit(ArcUnary('NOT',ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.then'))).V.Clone);
          end;
        end
        else begin
          H.Call('fGen.c',[v43]);
          H.Call('fGen.epop',[]);
          v89.V.Put(H.Lookup('fGen.cp'));
          H.Call('fGen.c',[Num(0)]);
          if p65([]).V.Truth then begin
            H.Call('fGen.PutCod',[v89,ArcBinary('-',H.Lookup('fGen.cp'),ArcBinary('+',v89,Num(1)))]);
            Exit(Bool(True).V.Clone);
          end;
        end;
        H.Call('fScan.SetWork',[H.Lookup('fn.kw')]);
        H.Call('fScan.GetSy',[]);
        tmp90 := H.Lookup('fScan.sy').V.Clone;
        if Matches(tmp90,H.Lookup('fn.call'),nil) then begin
          if p81([]).V.Truth then begin
            Exit(Bool(True).V.Clone);
          end;
        end else
        if Matches(tmp90,H.Lookup('fn.goto'),nil) then begin
          if p74([]).V.Truth then begin
            if v76.V.Truth then begin
              H.Call('fn.Goto',[Bool(False),H.Lookup('fScan.Ival')]);
            end
            else begin
              H.Call('fGen.BackC1',[]);
              H.Call('fGen.c',[v49]);
              H.Call('fGen.epush',[]);
              H.Call('fn.Goto',[Bool(True),H.Lookup('fScan.Ival')]);
              H.Call('fScan.GetSy',[]);
              if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
                H.Call('fScan.Error',[Num(16)]);
              end;
            end;
          end;
          Exit(Bool(True).V.Clone);
        end else
        if Matches(tmp90,H.Lookup('fn.cnt'),nil) then begin
          H.Call('fGen.BackC1',[]);
          Exit(Bool(True).V.Clone);
        end else
        if Matches(tmp90,H.Lookup('fn.rtn'),nil) then begin
          if p86([]).V.Truth then begin
            Exit(Bool(True).V.Clone);
          end;
        end else
        if Matches(tmp90,H.Lookup('fn.stp'),nil) then begin
          H.Call('fGen.Trap',[Num(71)]);
        end else
        if Matches(tmp90,H.Lookup('fn.rd'),nil) then begin
        end else
        if Matches(tmp90,H.Lookup('fn.wr'),nil) then begin
        end else
        if Matches(tmp90,H.Lookup('fn.pr'),nil) then begin
          p87([]);
          Exit(Bool(True).V.Clone);
        end else
        if Matches(tmp90,H.Lookup('fn.then'),nil) then begin
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
            H.Call('fScan.Error',[Num(16)]);
          end;
          H.Call('fGen.BackC1',[]);
          H.Call('fGen.epush',[]);
          Exit(Bool(False).V.Clone);
        end else
        begin
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.invKW')).V.Truth then begin
            H.Call('fScan.Error',[Num(18)]);
          end;
          Exit(Bool(True).V.Clone);
        end;
        if ArcUnary('NOT',v76).V.Truth then begin
          H.Call('fGen.PutCod',[v89,ArcBinary('-',H.Lookup('fGen.cp'),ArcBinary('+',v89,Num(1)))]);
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
          H.Call('fScan.Error',[Num(16)]);
        end;
        Exit(Bool(True).V.Clone);
      end;
      function p91(const A:array of ICell):ICell; forward;
      function p92(const A: array of ICell): ICell; { If }
      var
        v93: ICell;
        v94: ICell;
        v95: ICell;
        v96: ICell;
        v97: ICell;
        v98: ICell;
        tmp99: Integer;
        tmp100: Integer;
        tmp101: Integer;
        tmp102: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v93:=Scalar('INTEGER');
        v94:=Scalar('INTEGER');
        v95:=ArcVector(Num(0),Num(15),Scalar('INTEGER'));
        v96:=Scalar('INTEGER');
        v97:=H.NewValue('fScan.Types');
        v98:=Scalar('WORD');
        Builtin('ASSERT',[ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.if'))]);
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.lpar')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fn.lpar')]);
          Exit;
        end;
        H.Call('fScan.MarkPos1',[]);
        H.Call('fScan.SetWork',[H.Lookup('fn.ass')]);
        H.Call('fScan.GetSy',[]);
        v76.V.Put(H.Call('fExpr.Expr',[v97,v75]));
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.rpar')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fn.rpar')]);
          Exit;
        end;
        if ArcBinary('<=',Builtin('ORD',[v97]),Builtin('ORD',[H.Lookup('fn.Real')])).V.Truth then begin
          p77([]);
          Exit;
        end
        else
        if ArcBinary('#',v97,H.Lookup('fn.Logic')).V.Truth then begin
          H.Call('fScan.Error',[Num(7)]);
        end
        else
        if p88([]).V.Truth then begin
          Exit;
        end;
        if v76.V.Truth then begin
          H.Call('fGen.li',[CastTo(Scalar('INTEGER'),v75)]);
        end;
        v94.V.Put(H.Call('fGen.SetJLFC',[]));
        Builtin('INC',[v1]);
        Builtin('INC',[v2]);
        v96.V.Put(ArcUnary('-',Num(1)));
        repeat
          ExCheckpoint;
          H.Call('fScan.NewLine',[]);
          p91([]);
        until Bool(Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.else')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.elsif')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.endif')).V.Truth).V.Truth;
        while ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.elsif')).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v96]);
          v95.V.Item(v96.V.N).V.Put(H.Call('fGen.SetJLF',[]));
          H.Call('fGen.Jump',[v94,H.Lookup('fGen.cp')]);
          H.Call('fn.ExitBody',[]);
          Builtin('DEC',[v1]);
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.lpar')).V.Truth then begin
            H.Call('fScan.Expected',[H.Lookup('fn.lpar')]);
            Builtin('DEC',[v2]);
            Exit;
          end;
          H.Call('fScan.MarkPos1',[]);
          H.Call('fScan.SetWork',[H.Lookup('fn.ass')]);
          H.Call('fScan.GetSy',[]);
          if H.Call('fExpr.Expr',[v97,v98]).V.Truth then begin
            H.Call('fGen.li',[CastTo(Scalar('INTEGER'),v98)]);
          end;
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.rpar')).V.Truth then begin
            H.Call('fScan.Expected',[H.Lookup('fn.rpar')]);
            Builtin('DEC',[v2]);
            Exit;
          end;
          if ArcBinary('#',v97,H.Lookup('fn.Logic')).V.Truth then begin
            H.Call('fScan.Error',[Num(7)]);
            Builtin('DEC',[v2]);
            Exit;
          end;
          H.Call('fScan.SetWork',[H.Lookup('fn.kw')]);
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.then')).V.Truth then begin
            H.Call('fScan.Expected',[H.Lookup('fn.then')]);
            Builtin('DEC',[v2]);
            Exit;
          end;
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
            H.Call('fScan.Error',[Num(16)]);
          end;
          v94.V.Put(H.Call('fGen.SetJLFC',[]));
          Builtin('INC',[v1]);
          repeat
            ExCheckpoint;
            H.Call('fScan.NewLine',[]);
            p91([]);
          until Bool(Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.else')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.elsif')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.endif')).V.Truth).V.Truth;
        end;
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.else')).V.Truth then begin
          Builtin('INC',[v96]);
          v95.V.Item(v96.V.N).V.Put(H.Call('fGen.SetJLF',[]));
          H.Call('fGen.Jump',[v94,H.Lookup('fGen.cp')]);
          H.Call('fn.ExitBody',[]);
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
            H.Call('fScan.Error',[Num(16)]);
          end;
          repeat
            ExCheckpoint;
            H.Call('fScan.NewLine',[]);
            p91([]);
          until Bool(Bool(ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.else')).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.elsif')).V.Truth).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.endif')).V.Truth).V.Truth;
        end
        else
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.endif')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fn.endif')]);
          Builtin('DEC',[v1]);
          Builtin('DEC',[v2]);
          Exit;
        end
        else begin
          H.Call('fGen.Jump',[v94,H.Lookup('fGen.cp')]);
          H.Call('fn.ExitBody',[]);
          Builtin('DEC',[v1]);
          H.Call('fScan.GetSy',[]);
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
            H.Call('fScan.Error',[Num(16)]);
          end;
          Builtin('DEC',[v2]);
          v93.V.Put(Num(0));
          tmp99 := v96.V.N;
          tmp100 := Num(1).V.N;
          while InLoop(v93,tmp99,tmp100) do begin
            ExCheckpoint;
            H.Call('fGen.Jump',[v95.V.Item(v93.V.N),H.Lookup('fGen.cp')]);
            Advance(v93,tmp100);
          end;
          Exit;
        end;
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.endif')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fn.endif')]);
          Builtin('DEC',[v1]);
          Builtin('DEC',[v2]);
          Exit;
        end;
        H.Call('fn.ExitBody',[]);
        Builtin('DEC',[v1]);
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
          H.Call('fScan.Error',[Num(16)]);
        end;
        Builtin('DEC',[v2]);
        v93.V.Put(Num(0));
        tmp101 := v96.V.N;
        tmp102 := Num(1).V.N;
        while InLoop(v93,tmp101,tmp102) do begin
          ExCheckpoint;
          H.Call('fGen.Jump',[v95.V.Item(v93.V.N),H.Lookup('fGen.cp')]);
          Advance(v93,tmp102);
        end;
      end;
      function p103(const A:array of ICell):ICell; forward;
      function p104(const A: array of ICell): ICell; { Do }
      var
        v105: ICell;
        v106: ICell;
        v110: ICell;
        v111: ICell;
        v112: ICell;
        v113: ICell;
        v114: ICell;
        v115: ICell;
        v116: ICell;
        v117: ICell;
        v118: ICell;
        v119: ICell;
        v120: ICell;
        v121: ICell;
        v122: ICell;
        function p107(const A: array of ICell): ICell; { Convert }
        var
          v108: ICell;
          v109: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v108:=A[0].V.Clone;
          v109:=Scalar('INTEGER');
          H.Call('KRONOS.SETM',[ArcBinary('-',H.Call('KRONOS.GETM',[]),AddRange(Scalar('BITSET'),Num(31),nil))]);
          if ArcBinary('=',v105,v106).V.Truth then begin
            v109.V.Put(CastTo(Scalar('INTEGER'),v108));
          end
          else begin
            if ArcBinary('=',v106,H.Lookup('fn.Real')).V.Truth then begin
              v109.V.Put(CastTo(Scalar('INTEGER'),H.Call('fn.FLOAT',[CastTo(Scalar('INTEGER'),v108)])));
            end
            else begin
              v109.V.Put(H.Call('fn.TRUNC',[CastTo(Scalar('REAL'),v108)]));
            end;
          end;
          Exit(v109.V.Clone);
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
        v105:=H.NewValue('fScan.Types');
        v106:=H.NewValue('fScan.Types');
        v110:=Scalar('WORD');
        v111:=Scalar('INTEGER');
        v112:=Scalar('INTEGER');
        v113:=Scalar('INTEGER');
        v114:=Scalar('INTEGER');
        v115:=Scalar('INTEGER');
        v116:=Scalar('BOOLEAN');
        v117:=Scalar('BOOLEAN');
        v118:=Scalar('BOOLEAN');
        v119:=Scalar('INTEGER');
        v120:=Scalar('INTEGER');
        v121:=Scalar('INTEGER');
        v122:=H.NewValue('fScan.Info');
        Builtin('ASSERT',[ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.do'))]);
        if p74([]).V.Truth then begin
          v111.V.Put(H.Lookup('fScan.Ival'));
        end
        else begin
          Exit;
        end;
        H.Call('fScan.SetWork',[H.Lookup('fn.ass')]);
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.id')).V.Truth then begin
          H.Call('fScan.Error',[Num(25)]);
          Exit;
        end;
        v119.V.Put(H.Lookup('fScan.idno'));
        v122.V.Field('name').V.Put(v119);
        if ArcBinary('=',H.Call('fScan.GetMode',[v119]),H.Lookup('fn.Empty')).V.Truth then begin
          H.Call('fScan.SetMode',[v119,H.Lookup('fn.Var')]);
          v122.V.Field('offset').V.Put(H.Call('fDcl.GiveGW',[]));
          v122.V.Field('param').V.Put(Bool(False));
          H.Call('fScan.GenObj',[v122]);
        end
        else
        if ArcBinary('#',H.Call('fScan.GetMode',[v119]),H.Lookup('fn.Var')).V.Truth then begin
          H.Call('fScan.Error',[Num(14)]);
          repeat
            ExCheckpoint;
            H.Call('fScan.NewLine',[]);
          until ArcBinary('=',H.Lookup('fScan.Label'),v111).V.Truth;
          Exit;
        end
        else begin
          H.Call('fScan.Unpack',[v122]);
          if v122.V.Field('param').V.Truth then begin
            H.Call('fScan.Error',[Num(46)]);
            repeat
              ExCheckpoint;
              H.Call('fScan.NewLine',[]);
            until ArcBinary('=',H.Lookup('fScan.Label'),v111).V.Truth;
            Exit;
          end;
        end;
        v106.V.Put(H.Call('fScan.GetType',[v119]));
        if ArcBinary('>',Builtin('ORD',[v106]),Builtin('ORD',[H.Lookup('fn.Real')])).V.Truth then begin
          H.Call('fScan.Error',[Num(19)]);
          Exit;
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.eqv')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fn.eqv')]);
          Exit;
        end;
        Builtin('INC',[v3]);
        if ArcBinary('>',v3,v4).V.Truth then begin
          v4.V.Put(v3);
        end;
        H.Call('fScan.MarkPos1',[]);
        H.Call('fScan.GetSy',[]);
        v116.V.Put(H.Call('fExpr.Expr',[v105,v110]));
        if ArcBinary('>',Builtin('ORD',[v105]),Builtin('ORD',[H.Lookup('fn.Real')])).V.Truth then begin
          H.Call('fScan.Error',[Num(19)]);
          Exit;
        end;
        if v116.V.Truth then begin
          v112.V.Put(p107([v110]));
        end
        else begin
          if ArcBinary('#',v106,v105).V.Truth then begin
            if ArcBinary('=',v105,H.Lookup('fn.Real')).V.Truth then begin
              H.Call('fGen.c1',[v41,Num(1)]);
            end
            else begin
              H.Call('fGen.c1',[v41,Num(0)]);
            end;
          end;
          H.Call('fGen.slw',[ArcBinary('+',H.Lookup('fDcl.ParNo'),Num(5))]);
        end;
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.coma')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fn.coma')]);
          Exit;
        end;
        H.Call('fScan.MarkPos1',[]);
        H.Call('fScan.GetSy',[]);
        v117.V.Put(H.Call('fExpr.Expr',[v105,v110]));
        if ArcBinary('>',Builtin('ORD',[v105]),Builtin('ORD',[H.Lookup('fn.Real')])).V.Truth then begin
          H.Call('fScan.Error',[Num(19)]);
          Exit;
        end;
        if v117.V.Truth then begin
          v113.V.Put(p107([v110]));
        end
        else begin
          if ArcBinary('#',v106,v105).V.Truth then begin
            if ArcBinary('=',v105,H.Lookup('fn.Real')).V.Truth then begin
              H.Call('fGen.c1',[v41,Num(1)]);
            end
            else begin
              H.Call('fGen.c1',[v41,Num(0)]);
            end;
          end;
          H.Call('fGen.slw',[ArcBinary('+',ArcBinary('+',H.Lookup('fDcl.ParNo'),ArcBinary('*',Num(3),v3)),Num(3))]);
        end;
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fn.coma')).V.Truth then begin
          H.Call('fScan.MarkPos1',[]);
          H.Call('fScan.GetSy',[]);
          v118.V.Put(H.Call('fExpr.Expr',[v105,v110]));
          if ArcBinary('>',Builtin('ORD',[v105]),Builtin('ORD',[H.Lookup('fn.Real')])).V.Truth then begin
            H.Call('fScan.Error',[Num(19)]);
            Exit;
          end;
          if v118.V.Truth then begin
            v114.V.Put(p107([v110]));
          end
          else begin
            if ArcBinary('#',v106,v105).V.Truth then begin
              if ArcBinary('=',v105,H.Lookup('fn.Real')).V.Truth then begin
                H.Call('fGen.c1',[v41,Num(1)]);
              end
              else begin
                H.Call('fGen.c1',[v41,Num(0)]);
              end;
            end;
            H.Call('fGen.c',[v47]);
            H.Call('fGen.epush',[]);
            v115.V.Put(ArcBinary('+',ArcBinary('+',H.Lookup('fDcl.ParNo'),Num(4)),ArcBinary('*',Num(3),v3)));
            H.Call('fGen.slw',[v115]);
            Builtin('INC',[v115]);
            H.Call('fGen.li',[Num(0)]);
            H.Call('fGen.c',[v48]);
            H.Call('fGen.epop',[]);
            H.Call('fGen.slw',[ArcBinary('+',ArcBinary('+',H.Lookup('fDcl.ParNo'),Num(5)),ArcBinary('*',Num(3),v3))]);
          end;
        end
        else
        if ArcBinary('=',v106,H.Lookup('fn.Real')).V.Truth then begin
          v114.V.Put(CastTo(Scalar('INTEGER'),ArcReal(1.0)));
          v118.V.Put(Bool(True));
        end
        else begin
          v114.V.Put(Num(1));
          v118.V.Put(Bool(True));
        end;
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
          H.Call('fScan.Error',[Num(16)]);
        end;
        if v116.V.Truth then begin
          H.Call('fGen.li',[v112]);
        end
        else begin
          H.Call('fGen.llw',[ArcBinary('+',H.Lookup('fDcl.ParNo'),Num(5))]);
        end;
        if Bool(v118.V.Truth and ArcBinary('=',v106,H.Lookup('fn.Int')).V.Truth).V.Truth then begin
          H.Call('fGen.StoreInVar',[v119]);
          if Bool(Bool(v117.V.Truth and v116.V.Truth).V.Truth and ArcBinary('=',ArcBinary('>=',v113,v112),ArcBinary('>=',v114,Num(0))).V.Truth).V.Truth then begin
            v121.V.Put(ArcUnary('-',Num(1)));
          end
          else begin
            v121.V.Put(H.Call('fGen.SetJLF',[]));
          end;
          v120.V.Put(H.Lookup('fGen.cp'));
          Builtin('INC',[v1]);
          repeat
            ExCheckpoint;
            p103([v111]);
          until ArcBinary('=',H.Lookup('fScan.Label'),v111).V.Truth;
          if ArcBinary('#',v114,Num(0)).V.Truth then begin
            H.Call('fGen.LoadAdr',[v119]);
            if ArcBinary('=',v114,ArcUnary('-',Num(1))).V.Truth then begin
              H.Call('fGen.c',[v62]);
            end
            else
            if ArcBinary('=',v114,Num(1)).V.Truth then begin
              H.Call('fGen.c',[v61]);
            end
            else
            if ArcBinary('>=',v114,Num(1)).V.Truth then begin
              H.Call('fGen.li',[v114]);
              H.Call('fGen.c',[v63]);
              H.Call('fGen.epop',[]);
            end
            else
            if ArcBinary('<=',v114,ArcUnary('-',Num(1))).V.Truth then begin
              H.Call('fGen.li',[ArcUnary('-',v114)]);
              H.Call('fGen.c',[v64]);
              H.Call('fGen.epop',[]);
            end;
            H.Call('fGen.epop',[]);
          end;
          if ArcBinary('>=',v121,Num(0)).V.Truth then begin
            H.Call('fGen.Jump',[v121,H.Lookup('fGen.cp')]);
          end;
          H.Call('fGen.LoadVal',[v119]);
          if v117.V.Truth then begin
            H.Call('fGen.li',[v113]);
          end
          else begin
            H.Call('fGen.llw',[ArcBinary('+',ArcBinary('+',H.Lookup('fDcl.ParNo'),ArcBinary('*',Num(3),v3)),Num(3))]);
          end;
          if ArcBinary('>=',v114,Num(0)).V.Truth then begin
            H.Call('fGen.c',[v52]);
          end
          else begin
            H.Call('fGen.c',[v48]);
          end;
          H.Call('fGen.epop',[]);
          H.Call('fGen.JB',[Bool(True),v120]);
        end
        else begin
          v120.V.Put(H.Lookup('fGen.cp'));
          H.Call('fGen.c',[v47]);
          H.Call('fGen.epush',[]);
          H.Call('fGen.StoreInVar',[v119]);
          if v117.V.Truth then begin
            H.Call('fGen.li',[v113]);
          end
          else begin
            H.Call('fGen.llw',[ArcBinary('+',ArcBinary('+',H.Lookup('fDcl.ParNo'),Num(3)),ArcBinary('*',Num(3),v3))]);
          end;
          if ArcBinary('=',v106,H.Lookup('fn.Real')).V.Truth then begin
            H.Call('fGen.c',[v59]);
          end;
          if v118.V.Truth then begin
            if ArcBinary('<',v114,Num(0)).V.Truth then begin
              H.Call('fGen.c',[v51]);
            end
            else begin
              H.Call('fGen.c',[v44]);
            end;
            H.Call('fGen.epop',[]);
          end
          else begin
            H.Call('fGen.llw',[ArcBinary('+',ArcBinary('+',H.Lookup('fDcl.ParNo'),Num(5)),ArcBinary('*',Num(3),v3))]);
            H.Call('fGen.c1',[v43,Num(3)]);
            H.Call('fGen.epop',[]);
            H.Call('fGen.c',[v51]);
            H.Call('fGen.c1',[v45,Num(1)]);
            H.Call('fGen.c',[v44]);
            H.Call('fGen.epop',[]);
          end;
          Builtin('INC',[v1]);
          v121.V.Put(H.Call('fGen.SetJLFC',[]));
          repeat
            ExCheckpoint;
            p103([v111]);
          until ArcBinary('=',H.Lookup('fScan.Label'),v111).V.Truth;
          H.Call('fGen.LoadVal',[v119]);
          if v118.V.Truth then begin
            if ArcBinary('=',v106,H.Lookup('fn.Real')).V.Truth then begin
              H.Call('fGen.li',[v114]);
              H.Call('fGen.c',[v60]);
              H.Call('fGen.epop',[]);
            end
            else
            if Bool(ArcBinary('>=',v114,Num(1)).V.Truth and ArcBinary('<=',v114,Num(255)).V.Truth).V.Truth then begin
              H.Call('fGen.c1',[v50,v114]);
            end
            else begin
              H.Call('fGen.li',[v114]);
              H.Call('fGen.c',[v46]);
              H.Call('fGen.epop',[]);
            end;
          end
          else begin
            H.Call('fGen.llw',[ArcBinary('+',ArcBinary('+',H.Lookup('fDcl.ParNo'),Num(4)),ArcBinary('*',Num(3),v3))]);
            if ArcBinary('=',v106,H.Lookup('fn.Real')).V.Truth then begin
              H.Call('fGen.c',[v60]);
            end
            else begin
              H.Call('fGen.c',[v46]);
            end;
            H.Call('fGen.epop',[]);
          end;
          H.Call('fGen.JB',[Bool(False),v120]);
          H.Call('fGen.epop',[]);
          H.Call('fGen.Jump',[v121,H.Lookup('fGen.cp')]);
        end;
        H.Call('fn.ExitBody',[]);
        Builtin('DEC',[v1]);
        Builtin('DEC',[v3]);
      end;
      function p87(const A: array of ICell): ICell; { Print }
      var
        v124: ICell;
        v125: ICell;
        v126: ICell;
        v127: ICell;
        v128: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v124:=Scalar('INTEGER');
        v125:=Scalar('INTEGER');
        v126:=Scalar('INTEGER');
        v127:=Scalar('BOOLEAN');
        v128:=H.NewValue('fScan.Types');
        if ArcUnary('NOT',p74([])).V.Truth then begin
          Exit;
        end;
        v124.V.Put(H.Lookup('fScan.Ival'));
        H.Call('fGen.c',[v54]);
        v125.V.Put(H.Call('fn.GetFmt',[v124]));
        H.Call('fGen.c',[ArcBinary('MOD',v125,Num(256))]);
        H.Call('fGen.c',[ArcBinary('DIV',v125,Num(256))]);
        H.Call('fGen.epush',[]);
        H.Call('fGen.li',[Num(255)]);
        H.Call('fGen.epush',[]);
        H.Call('fGen.li',[Num(0)]);
        H.Call('fGen.c',[v56]);
        H.Call('fGen.epush',[]);
        v126.V.Put(Num(0));
        H.Call('fScan.SetWork',[H.Lookup('fn.ass')]);
        H.Call('fScan.GetSy',[]);
        while ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.coma')).V.Truth then begin
            H.Call('fScan.Expected',[H.Lookup('fn.coma')]);
            Exit;
          end;
          H.Call('fScan.MarkPos1',[]);
          H.Call('fScan.GetSy',[]);
          v127.V.Put(H.Call('fExpr.Expr',[v128,v125]));
          if v127.V.Truth then begin
            H.Call('fGen.li',[v125]);
            H.Call('fGen.epush',[]);
          end;
          Builtin('INC',[v126]);
          H.Call('fGen.c',[v57]);
          H.Call('fGen.epop',[]);
        end;
        H.Call('fGen.Setdepth',[Num(0)]);
        H.Call('fGen.li',[ArcBinary('-',v126,Num(1))]);
        H.Call('fGen.c',[v55]);
        H.Call('fGen.c',[Num(1)]);
        H.Call('fGen.c',[Num(1)]);
        H.Call('fGen.li',[v126]);
        H.Call('fGen.c',[v58]);
      end;
      function p129(const A: array of ICell): ICell; { Simple }
      var
        v130: ICell;
        tmp131: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v130:=H.NewValue('fScan.Info');
        if p65([]).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        H.Call('fScan.SetWork',[H.Lookup('fn.kw')]);
        H.Call('fScan.GetSy',[]);
        v123.V.Put(H.Lookup('fScan.sy'));
        tmp131 := H.Lookup('fScan.sy').V.Clone;
        if Matches(tmp131,H.Lookup('fn.call'),nil) then begin
          if p81([]).V.Truth then begin
            Exit(Bool(True).V.Clone);
          end;
        end else
        if Matches(tmp131,H.Lookup('fn.goto'),nil) then begin
          if p74([]).V.Truth then begin
            H.Call('fn.Goto',[Bool(False),H.Lookup('fScan.Ival')]);
          end;
        end else
        if Matches(tmp131,H.Lookup('fn.cnt'),nil) then begin
        end else
        if Matches(tmp131,H.Lookup('fn.rtn'),nil) then begin
          if p86([]).V.Truth then begin
            Exit(Bool(True).V.Clone);
          end;
        end else
        if Matches(tmp131,H.Lookup('fn.stp'),nil) then begin
          H.Call('fGen.Trap',[Num(71)]);
        end else
        if Matches(tmp131,H.Lookup('fn.rd'),nil) or Matches(tmp131,H.Lookup('fn.wr'),nil) or Matches(tmp131,H.Lookup('fn.asgn'),nil) then begin
          H.Call('fScan.Fault',[Num(17)]);
        end else
        if Matches(tmp131,H.Lookup('fn.pr'),nil) then begin
          p87([]);
          Exit(Bool(True).V.Clone);
        end else
        begin
          H.Call('fScan.BackUp',[]);
          Exit(Bool(False).V.Clone);
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
          H.Call('fScan.Error',[Num(16)]);
        end;
        Exit(Bool(True).V.Clone);
      end;
      function p132(const A: array of ICell): ICell; { Format }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('=',H.Lookup('fScan.Label'),Num(0)).V.Truth then begin
          H.Call('fScan.Error',[Num(59)]);
          Exit;
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.lpar')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fn.lpar')]);
          Exit;
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.stringconst')).V.Truth then begin
          H.Call('fScan.Error',[Num(60)]);
          Exit;
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.rpar')).V.Truth then begin
          H.Call('fScan.Expected',[H.Lookup('fn.rpar')]);
          Exit;
        end;
        H.Call('fScan.GetSy',[]);
        if ArcBinary('#',H.Lookup('fScan.sy'),H.Lookup('fn.EOL')).V.Truth then begin
          H.Call('fScan.Error',[Num(16)]);
        end;
        H.Call('fn.SetFmt',[H.Lookup('fScan.Label'),H.Call('fGen.SvalToPool',[])]);
      end;
      function p103(const A: array of ICell): ICell; { DoStatement }
      var
        v133: ICell;
        v134: ICell;
        tmp135: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v133:=A[0].V.Clone;
        v134:=Scalar('BOOLEAN');
        H.Call('fGen.Setdepth',[Num(0)]);
        H.Call('fScan.NewLine',[]);
        H.Call('fn.PutLabel',[H.Lookup('fScan.Label'),H.Lookup('fGen.cp')]);
        v134.V.Put(ArcBinary('=',v133,H.Lookup('fScan.Label')));
        if p129([]).V.Truth then begin
          if Bool(v134.V.Truth and Bool(Bool(ArcBinary('=',v123,H.Lookup('fn.goto')).V.Truth or ArcBinary('=',v123,H.Lookup('fn.rtn')).V.Truth).V.Truth or ArcBinary('=',v123,H.Lookup('fn.stp')).V.Truth).V.Truth).V.Truth then begin
            H.Call('fScan.Error',[Num(34)]);
          end;
          Exit;
        end;
        if ArcBinary('=',v123,H.Lookup('fn.invKW')).V.Truth then begin
          Exit;
        end;
        H.Call('fScan.SetWork',[H.Lookup('fn.kw')]);
        H.Call('fScan.GetSy',[]);
        tmp135 := H.Lookup('fScan.sy').V.Clone;
        if Matches(tmp135,H.Lookup('fn.else'),nil) or Matches(tmp135,H.Lookup('fn.elsif'),nil) or Matches(tmp135,H.Lookup('fn.endif'),nil) then begin
          if ArcBinary('=',v2,Num(0)).V.Truth then begin
            H.Call('fScan.ErrorId',[Num(3)]);
            Exit;
          end;
          if ArcBinary('#',H.Lookup('fScan.Label'),Num(0)).V.Truth then begin
            H.Call('fScan.ErrorId',[Num(4)]);
          end;
        end else
        if Matches(tmp135,H.Lookup('fn.do'),nil) then begin
          if v134.V.Truth then begin
            H.Call('fScan.Error',[Num(34)]);
          end;
          p104([]);
        end else
        if Matches(tmp135,H.Lookup('fn.if'),nil) then begin
          if v134.V.Truth then begin
            H.Call('fScan.Error',[Num(34)]);
          end;
          p92([]);
        end else
        if Matches(tmp135,H.Lookup('fn.end'),nil) then begin
          H.Call('fScan.Fault',[Num(7)]);
        end else
        if Matches(tmp135,H.Lookup('fn.frm'),nil) then begin
          p132([]);
        end else
        begin
        end;
      end;
      function p91(const A: array of ICell): ICell; { Statement }
      var
        tmp136: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('fGen.Setdepth',[Num(0)]);
        H.Call('fn.PutLabel',[H.Lookup('fScan.Label'),H.Lookup('fGen.cp')]);
        if p129([]).V.Truth then begin
          Exit;
        end;
        if ArcBinary('=',v123,H.Lookup('fn.invKW')).V.Truth then begin
          Exit;
        end;
        H.Call('fScan.SetWork',[H.Lookup('fn.kw')]);
        H.Call('fScan.GetSy',[]);
        tmp136 := H.Lookup('fScan.sy').V.Clone;
        if Matches(tmp136,H.Lookup('fn.else'),nil) or Matches(tmp136,H.Lookup('fn.elsif'),nil) or Matches(tmp136,H.Lookup('fn.endif'),nil) then begin
          if ArcBinary('=',v2,Num(0)).V.Truth then begin
            H.Call('fScan.ErrorId',[Num(3)]);
            Exit;
          end;
          if ArcBinary('#',H.Lookup('fScan.Label'),Num(0)).V.Truth then begin
            H.Call('fScan.ErrorId',[Num(4)]);
          end;
        end else
        if Matches(tmp136,H.Lookup('fn.do'),nil) then begin
          p104([]);
        end else
        if Matches(tmp136,H.Lookup('fn.if'),nil) then begin
          p92([]);
        end else
        if Matches(tmp136,H.Lookup('fn.end'),nil) then begin
          if ArcBinary('#',v1,Num(0)).V.Truth then begin
            H.Call('fScan.Fault',[Num(8)]);
          end;
          v6.V.Put(Bool(True));
        end else
        if Matches(tmp136,H.Lookup('fn.frm'),nil) then begin
          p132([]);
        end else
        begin
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v41:=Num(159);
      v42:=Num(202);
      v43:=Num(26);
      v44:=Num(161);
      v45:=Num(27);
      v46:=Num(136);
      v47:=Num(181);
      v48:=Num(160);
      v49:=Num(174);
      v50:=Num(22);
      v51:=Num(163);
      v52:=Num(162);
      v53:=Num(81);
      v54:=Num(194);
      v55:=Num(204);
      v56:=Num(200);
      v57:=Num(232);
      v58:=Num(176);
      v59:=Num(156);
      v60:=Num(152);
      v61:=Num(228);
      v62:=Num(229);
      v63:=Num(230);
      v64:=Num(231);
      v75:=Scalar('WORD');
      v76:=Scalar('BOOLEAN');
      v123:=H.NewValue('fScan.Symbol');
    end;
    function p137(const A: array of ICell): ICell; { Parser }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fScan.InitScan',[]);
      H.Call('fn.InitLabels',[]);
      v2.V.Put(Num(0));
      v3.V.Put(Num(0));
      v4.V.Put(Num(0));
      v1.V.Put(Num(0));
      H.Call('fDcl.declare',[]);
      H.Call('fGen.Enter',[v5]);
      v6.V.Put(Bool(False));
      while True do begin
        ExCheckpoint;
        H.Call('fn.Statement',[]);
        if v6.V.Truth then begin
          Break;
        end;
        H.Call('fScan.NewLine',[]);
      end;
      H.Call('fGen.FinishCod',[]);
      H.Call('fn.FinishCheck',[]);
      H.Call('fGen.PutCod',[v5,ArcBinary('+',ArcBinary('+',H.Lookup('fDcl.ParNo'),Num(2)),ArcBinary('*',v4,Num(3)))]);
      if ArcBinary('=',H.Lookup('fScan.ErrorCo'),Num(0)).V.Truth then begin
        H.Call('fGen.WriteCodeFile',[]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('BOOLEAN');
    p7([]);
    p40([]);
    H.Call('fScan.InitZeroScan',[]);
    H.Call('fDcl.InitDcl',[]);
    H.Call('fExt.InitForw',[]);
    repeat
      ExCheckpoint;
      p137([]);
      H.Call('fScan.ReleaseHeap',[]);
    until Bool(H.Lookup('fScan.BuffIsEmpty').V.Truth or ArcBinary('#',H.Lookup('fScan.ErrorCo'),Num(0)).V.Truth).V.Truth;
    if ArcBinary('#',H.Lookup('fScan.ErrorCo'),Num(0)).V.Truth then begin
      H.Call('StdIO.Show',[TextValue(#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42)]);
      H.Call('StdIO.print',[TextValue(#254#201#211#204#207#32#207#219#201#194#207#203#32#37#100#92#110),H.Lookup('fScan.ErrorCo')]);
    end;
    if Entry='Labels' then Exit(p7(Args));
    if Entry='Stm' then Exit(p40(Args));
    if Entry='Parser' then Exit(p137(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['KRONOS.GETM']);
  H.Require(['KRONOS.SETM']);
  H.Require(['StdIO.Show']);
  H.Require(['StdIO.print']);
  H.Require(['fDcl.GiveGW']);
  H.Require(['fDcl.InitDcl']);
  H.Require(['fDcl.ModIdno']);
  H.Require(['fDcl.ParNo']);
  H.Require(['fDcl.declare']);
  H.Require(['fDcl.self']);
  H.Require(['fExpr.Expr']);
  H.Require(['fExpr.ExtCall']);
  H.Require(['fExpr.LoadInd']);
  H.Require(['fExt.InitForw']);
  H.Require(['fGen.BackC']);
  H.Require(['fGen.BackC1']);
  H.Require(['fGen.Enter']);
  H.Require(['fGen.FinishCod']);
  H.Require(['fGen.JB']);
  H.Require(['fGen.Jump']);
  H.Require(['fGen.LoadAdr']);
  H.Require(['fGen.LoadVal']);
  H.Require(['fGen.MarkC']);
  H.Require(['fGen.MarkC1']);
  H.Require(['fGen.PutCod']);
  H.Require(['fGen.SetJLF']);
  H.Require(['fGen.SetJLFC']);
  H.Require(['fGen.Setdepth']);
  H.Require(['fGen.StoreInVar']);
  H.Require(['fGen.SvalToPool']);
  H.Require(['fGen.Trap']);
  H.Require(['fGen.WriteCodeFile']);
  H.Require(['fGen.c']);
  H.Require(['fGen.c1']);
  H.Require(['fGen.cp']);
  H.Require(['fGen.epop']);
  H.Require(['fGen.epush']);
  H.Require(['fGen.lgw']);
  H.Require(['fGen.li']);
  H.Require(['fGen.llw']);
  H.Require(['fGen.lsw']);
  H.Require(['fGen.slw']);
  H.Require(['fScan.BackUp']);
  H.Require(['fScan.BuffIsEmpty']);
  H.Require(['fScan.DelId']);
  H.Require(['fScan.Error']);
  H.Require(['fScan.ErrorCo']);
  H.Require(['fScan.ErrorId']);
  H.Require(['fScan.Expected']);
  H.Require(['fScan.Fault']);
  H.Require(['fScan.Free']);
  H.Require(['fScan.GenObj']);
  H.Require(['fScan.GetMode']);
  H.Require(['fScan.GetSy']);
  H.Require(['fScan.GetType']);
  H.Require(['fScan.Give']);
  H.Require(['fScan.Idname']);
  H.Require(['fScan.Info']);
  H.Require(['fScan.InitScan']);
  H.Require(['fScan.InitZeroScan']);
  H.Require(['fScan.Ival']);
  H.Require(['fScan.Label']);
  H.Require(['fScan.MarkPos']);
  H.Require(['fScan.MarkPos1']);
  H.Require(['fScan.Mode']);
  H.Require(['fScan.NewLine']);
  H.Require(['fScan.PointPS']);
  H.Require(['fScan.ReleaseHeap']);
  H.Require(['fScan.SetMode']);
  H.Require(['fScan.SetWork']);
  H.Require(['fScan.Symbol']);
  H.Require(['fScan.Types']);
  H.Require(['fScan.Unpack']);
  H.Require(['fScan.WhatSy?']);
  H.Require(['fScan.idno']);
  H.Require(['fScan.sy']);
  H.Require(['fn.Array']);
  H.Require(['fn.E']);
  H.Require(['fn.EOL']);
  H.Require(['fn.Empty']);
  H.Require(['fn.ExitBody']);
  H.Require(['fn.F']);
  H.Require(['fn.FLOAT']);
  H.Require(['fn.FinishCheck']);
  H.Require(['fn.GetFmt']);
  H.Require(['fn.Goto']);
  H.Require(['fn.InitLabels']);
  H.Require(['fn.Int']);
  H.Require(['fn.Logic']);
  H.Require(['fn.PutLabel']);
  H.Require(['fn.Real']);
  H.Require(['fn.SetFmt']);
  H.Require(['fn.Statement']);
  H.Require(['fn.TRUNC']);
  H.Require(['fn.TSIZE']);
  H.Require(['fn.Two']);
  H.Require(['fn.Undef']);
  H.Require(['fn.Var']);
  H.Require(['fn.asgn']);
  H.Require(['fn.ass']);
  H.Require(['fn.call']);
  H.Require(['fn.cnt']);
  H.Require(['fn.coma']);
  H.Require(['fn.const']);
  H.Require(['fn.do']);
  H.Require(['fn.else']);
  H.Require(['fn.elsif']);
  H.Require(['fn.end']);
  H.Require(['fn.endif']);
  H.Require(['fn.eqv']);
  H.Require(['fn.frm']);
  H.Require(['fn.function']);
  H.Require(['fn.goto']);
  H.Require(['fn.id']);
  H.Require(['fn.if']);
  H.Require(['fn.invKW']);
  H.Require(['fn.kw']);
  H.Require(['fn.lpar']);
  H.Require(['fn.main']);
  H.Require(['fn.pr']);
  H.Require(['fn.rd']);
  H.Require(['fn.rpar']);
  H.Require(['fn.rtn']);
  H.Require(['fn.stp']);
  H.Require(['fn.stringconst']);
  H.Require(['fn.then']);
  H.Require(['fn.wr']);
  Result:=Main([]);
end;
end.
