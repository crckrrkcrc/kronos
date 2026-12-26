unit pcGen;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { pcGen }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    function p6(const A: array of ICell): ICell; { move }
    var
      v7: ICell;
      v8: ICell;
      v9: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v7:=A[0].V.Clone;
      v8:=A[1].V.Clone;
      v9:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p10(const A: array of ICell): ICell; { bblt }
    var
      v11: ICell;
      v12: ICell;
      v13: ICell;
      v14: ICell;
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v11:=A[0].V.Clone;
      v12:=A[1].V.Clone;
      v13:=A[2].V.Clone;
      v14:=A[3].V.Clone;
      v15:=A[4].V.Clone;
      Result:=H.Call('pcGen.CODE.bblt.b877f3ee7b',A);
    end;
    function p16(const A: array of ICell): ICell; { copy }
    var
      v17: ICell;
      v18: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v17:=A[0];
      v18:=H.NewValue('pcGenExpr.node');
      if Bool(Bool(Bool(ArcBinary('#',v17,Scalar('ADDRESS')).V.Truth and v17.V.Deref.V.Field('mark').V.Truth).V.Truth and ArcBinary('<=',v17.V.Deref.V.Field('len'),Num(8)).V.Truth).V.Truth and ArcBinary('<',v17.V.Deref.V.Field('cnt'),Num(2)).V.Truth).V.Truth then begin
        Builtin('INC',[v17.V.Deref.V.Field('cnt')]);
        v18.V.Put(H.Call('pcGenExpr.new',[]));
        StoreValue(v18.V.Deref,v17.V.Deref);
        v17.V.Put(v18);
        StoreValue(v17.V.Deref.V.Field('mark'),Bool(False));
        StoreValue(v17.V.Deref.V.Field('next'),Scalar('ADDRESS'));
      end;
    end;
    function p19(const A: array of ICell): ICell; { move_jump }
    var
      v20: ICell;
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v20:=A[0];
      v21:=H.NewValue('pcGenExpr.node');
      v21.V.Put(v20);
      while True do begin
        ExCheckpoint;
        if Bool(Bool(ArcBinary('=',v20,Scalar('ADDRESS')).V.Truth or ArcBinary('>',v20.V.Deref.V.Field('len'),Num(0)).V.Truth).V.Truth or ArcBinary('#',v20.V.Deref.V.Field('md'),H.Lookup('pcGenExpr.nm_goto')).V.Truth).V.Truth then begin
          Exit;
        end;
        v20.V.Put(v20.V.Deref.V.Field('true'));
        if ArcBinary('=',v21,v20).V.Truth then begin
          Exit;
        end;
      end;
    end;
    function p22(const A: array of ICell): ICell; { tie }
    var
      v23: ICell;
      v24: ICell;
      v25: ICell;
      tmp26: ICell;
      tmp27: Integer;
      tmp28: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v23:=A[0].V.Clone;
      v24:=H.NewValue('pcGenExpr.node');
      v25:=Scalar('INTEGER');
      if Bool(ArcBinary('=',v23,Scalar('ADDRESS')).V.Truth or v23.V.Deref.V.Field('mark').V.Truth).V.Truth then begin
        Exit;
      end;
      StoreValue(v23.V.Deref.V.Field('adr'),v4);
      Builtin('INC',[v4,ArcBinary('+',v23.V.Deref.V.Field('len'),v23.V.Deref.V.Field('res'))]);
      StoreValue(v3.V.Deref,v23);
      v3.V.Put(Builtin('ADR',[v23.V.Deref.V.Field('next')]));
      StoreValue(v23.V.Deref.V.Field('mark'),Bool(True));
      tmp26 := v23.V.Deref.V.Field('md').V.Clone;
      if Matches(tmp26,H.Lookup('pcGenExpr.nm_goto'),nil) then begin
        p19([v23.V.Deref.V.Field('true')]);
        p16([v23.V.Deref.V.Field('true')]);
        p22([v23.V.Deref.V.Field('true')]);
      end else
      if Matches(tmp26,H.Lookup('pcGenExpr.nm_case'),nil) then begin
        v25.V.Put(Num(0));
        tmp27 := Builtin('HIGH',[v23.V.Deref.V.Field('alts')]).V.N;
        tmp28 := Num(1).V.N;
        while InLoop(v25,tmp27,tmp28) do begin
          ExCheckpoint;
          p19([v23.V.Deref.V.Field('alts').V.Item(v25.V.N)]);
          p22([v23.V.Deref.V.Field('alts').V.Item(v25.V.N)]);
          Advance(v25,tmp28);
        end;
        p19([v23.V.Deref.V.Field('false')]);
        p22([v23.V.Deref.V.Field('false')]);
      end else
      if Matches(tmp26,H.Lookup('pcGenExpr.nm_cond'),nil) then begin
        p19([v23.V.Deref.V.Field('false')]);
        p19([v23.V.Deref.V.Field('true')]);
        if Bool(ArcBinary('#',v23.V.Deref.V.Field('false'),Scalar('ADDRESS')).V.Truth and ArcUnary('NOT',v23.V.Deref.V.Field('false').V.Deref.V.Field('mark')).V.Truth).V.Truth then begin
          p22([v23.V.Deref.V.Field('false')]);
          p22([v23.V.Deref.V.Field('true')]);
        end
        else
        if Bool(ArcBinary('#',v23.V.Deref.V.Field('true'),Scalar('ADDRESS')).V.Truth and ArcUnary('NOT',v23.V.Deref.V.Field('true').V.Deref.V.Field('mark')).V.Truth).V.Truth then begin
          p22([v23.V.Deref.V.Field('true')]);
          p22([v23.V.Deref.V.Field('false')]);
        end
        else begin
          p16([v23.V.Deref.V.Field('false')]);
          if Bool(ArcBinary('#',v23.V.Deref.V.Field('false'),Scalar('ADDRESS')).V.Truth and ArcUnary('NOT',v23.V.Deref.V.Field('false').V.Deref.V.Field('mark')).V.Truth).V.Truth then begin
            p22([v23.V.Deref.V.Field('true')]);
            p22([v23.V.Deref.V.Field('false')]);
          end
          else begin
            p16([v23.V.Deref.V.Field('true')]);
            p22([v23.V.Deref.V.Field('false')]);
            p22([v23.V.Deref.V.Field('true')]);
          end;
        end;
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p29(const A: array of ICell): ICell; { gen_jp }
    var
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
      tmp38: ICell;
      function p33(const A: array of ICell): ICell; { b }
      var
        v34: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v34:=A[0].V.Clone;
        StoreValue(v30.V.Deref.V.Field('buf').V.Item(v32.V.N),CastTo(Scalar('CHAR'),v34));
        Builtin('INC',[v31]);
        Builtin('INC',[v32]);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v30:=A[0].V.Clone;
      v31:=Scalar('INTEGER');
      v32:=Scalar('INTEGER');
      v35:=Scalar('INTEGER');
      v36:=Scalar('BOOLEAN');
      v37:=Scalar('BOOLEAN');
      if ArcBinary('=',v30.V.Deref.V.Field('md'),H.Lookup('pcGenExpr.nm_case')).V.Truth then begin
        StoreValue(v30.V.Deref.V.Field('res'),Num(0));
        Exit;
      end;
      v32.V.Put(Num(0));
      v36.V.Put(Bool(False));
      if ArcBinary('=',v30.V.Deref.V.Field('md'),H.Lookup('pcGenExpr.nm_cond')).V.Truth then begin
        if ArcBinary('#',v30.V.Deref.V.Field('false'),v30.V.Deref.V.Field('true')).V.Truth then begin
          Builtin('ASSERT',[ArcBinary('#',v30.V.Deref.V.Field('false'),Scalar('ADDRESS'))]);
          Builtin('ASSERT',[ArcBinary('#',v30.V.Deref.V.Field('true'),Scalar('ADDRESS'))]);
          if ArcBinary('=',v30.V.Deref.V.Field('false'),v30.V.Deref.V.Field('next')).V.Truth then begin
            v35.V.Put(v30.V.Deref.V.Field('true').V.Deref.V.Field('adr'));
            if ArcBinary('>=',v30.V.Deref.V.Field('cmp'),ArcBinary('-',ArcBinary('+',v30.V.Deref.V.Field('pos'),v30.V.Deref.V.Field('len')),Num(1))).V.Truth then begin
              StoreValue(v30.V.Deref.V.Field('len'),ArcBinary('-',v30.V.Deref.V.Field('cmp'),v30.V.Deref.V.Field('pos')));
              tmp38 := CastTo(Scalar('INTEGER'),H.Lookup('pcGenCmd.code').V.Item(v30.V.Deref.V.Field('cmp').V.N)).V.Clone;
              if Matches(tmp38,H.Lookup('defCodes.equ'),nil) then begin
                p33([H.Lookup('defCodes.neq')]);
              end else
              if Matches(tmp38,H.Lookup('defCodes.neq'),nil) then begin
                p33([H.Lookup('defCodes.equ')]);
              end else
              if Matches(tmp38,H.Lookup('defCodes.lss'),nil) then begin
                p33([H.Lookup('defCodes.geq')]);
              end else
              if Matches(tmp38,H.Lookup('defCodes.leq'),nil) then begin
                p33([H.Lookup('defCodes.gtr')]);
              end else
              if Matches(tmp38,H.Lookup('defCodes.gtr'),nil) then begin
                p33([H.Lookup('defCodes.leq')]);
              end else
              if Matches(tmp38,H.Lookup('defCodes.geq'),nil) then begin
                p33([H.Lookup('defCodes.lss')]);
              end else
              if Matches(tmp38,H.Lookup('defCodes.not'),nil) then begin
              end else
              raise EMxFault.Create('CASE range');
            end
            else begin
              p33([H.Lookup('defCodes.not')]);
            end;
          end
          else begin
            v36.V.Put(ArcBinary('#',v30.V.Deref.V.Field('true'),v30.V.Deref.V.Field('next')));
            v35.V.Put(v30.V.Deref.V.Field('false').V.Deref.V.Field('adr'));
          end;
          v37.V.Put(Bool(True));
        end
        else
        if Bool(ArcBinary('=',v30.V.Deref.V.Field('true'),Scalar('ADDRESS')).V.Truth or ArcBinary('=',v30.V.Deref.V.Field('true'),v30.V.Deref.V.Field('next')).V.Truth).V.Truth then begin
          p33([H.Lookup('defCodes.drop')]);
          StoreValue(v30.V.Deref.V.Field('res'),Num(1));
          Exit;
        end
        else begin
          v35.V.Put(v30.V.Deref.V.Field('true').V.Deref.V.Field('adr'));
          p33([H.Lookup('defCodes.drop')]);
          v37.V.Put(Bool(False));
        end;
      end
      else
      if Bool(ArcBinary('=',v30.V.Deref.V.Field('true'),Scalar('ADDRESS')).V.Truth or ArcBinary('=',v30.V.Deref.V.Field('true'),v30.V.Deref.V.Field('next')).V.Truth).V.Truth then begin
        StoreValue(v30.V.Deref.V.Field('res'),Num(0));
        Exit;
      end
      else begin
        v35.V.Put(v30.V.Deref.V.Field('true').V.Deref.V.Field('adr'));
        v37.V.Put(Bool(False));
      end;
      v31.V.Put(ArcBinary('+',ArcBinary('+',v30.V.Deref.V.Field('adr'),v30.V.Deref.V.Field('len')),v32));
      if ArcBinary('<',Builtin('ABS',[ArcBinary('-',ArcBinary('+',v31,Num(2)),v35)]),Num(256)).V.Truth then begin
        v35.V.Put(ArcBinary('-',ArcBinary('+',v31,Num(2)),v35));
        if ArcBinary('>',v35,Num(0)).V.Truth then begin
          if v37.V.Truth then begin
            p33([H.Lookup('defCodes.jbsc')]);
          end
          else begin
            p33([H.Lookup('defCodes.jbs')]);
          end;
          p33([v35]);
        end
        else begin
          if v37.V.Truth then begin
            p33([H.Lookup('defCodes.jfsc')]);
          end
          else begin
            p33([H.Lookup('defCodes.jfs')]);
          end;
          p33([ArcUnary('-',v35)]);
        end;
      end
      else
      if ArcBinary('<',Builtin('ABS',[ArcBinary('-',ArcBinary('+',v31,Num(3)),v35)]),Num(65536)).V.Truth then begin
        v35.V.Put(ArcBinary('-',ArcBinary('+',v31,Num(3)),v35));
        if ArcBinary('>',v35,Num(0)).V.Truth then begin
          if v37.V.Truth then begin
            p33([H.Lookup('defCodes.jblc')]);
          end
          else begin
            p33([H.Lookup('defCodes.jbl')]);
          end;
          p33([v35]);
          p33([ArcBinary('>>',v35,Num(8))]);
        end
        else begin
          if v37.V.Truth then begin
            p33([H.Lookup('defCodes.jflc')]);
          end
          else begin
            p33([H.Lookup('defCodes.jfl')]);
          end;
          p33([ArcUnary('-',v35)]);
          p33([ArcBinary('>>',ArcUnary('-',v35),Num(8))]);
        end;
      end
      else begin
        if v37.V.Truth then begin
          p33([H.Lookup('defCodes.not')]);
          p33([H.Lookup('defCodes.jfsc')]);
          p33([Num(6)]);
        end;
        p33([H.Lookup('defCodes.liw')]);
        p33([v35]);
        p33([ArcBinary('>>',v35,Num(8))]);
        p33([ArcBinary('>>',v35,Num(16))]);
        p33([ArcBinary('>>',v35,Num(24))]);
        p33([H.Lookup('defCodes.jump')]);
      end;
      if v36.V.Truth then begin
        v31.V.Put(ArcBinary('+',ArcBinary('+',v30.V.Deref.V.Field('adr'),v30.V.Deref.V.Field('len')),v32));
        v35.V.Put(v30.V.Deref.V.Field('true').V.Deref.V.Field('adr'));
        if ArcBinary('=',v35,v31).V.Truth then begin
        end
        else
        if ArcBinary('<',Builtin('ABS',[ArcBinary('-',ArcBinary('+',v31,Num(2)),v35)]),Num(256)).V.Truth then begin
          v35.V.Put(ArcBinary('-',ArcBinary('+',v31,Num(2)),v35));
          if ArcBinary('>',v35,Num(0)).V.Truth then begin
            p33([H.Lookup('defCodes.jbs')]);
            p33([v35]);
          end
          else begin
            p33([H.Lookup('defCodes.jfs')]);
            p33([ArcUnary('-',v35)]);
          end;
        end
        else
        if ArcBinary('<',Builtin('ABS',[ArcBinary('-',ArcBinary('+',v31,Num(3)),v35)]),Num(65536)).V.Truth then begin
          v35.V.Put(ArcBinary('-',ArcBinary('+',v31,Num(3)),v35));
          if ArcBinary('>',v35,Num(0)).V.Truth then begin
            p33([H.Lookup('defCodes.jbl')]);
            p33([v35]);
            p33([ArcBinary('>>',v35,Num(8))]);
          end
          else begin
            p33([H.Lookup('defCodes.jfl')]);
            p33([ArcUnary('-',v35)]);
            p33([ArcBinary('>>',ArcUnary('-',v35),Num(8))]);
          end;
        end
        else begin
          p33([H.Lookup('defCodes.liw')]);
          p33([v35]);
          p33([ArcBinary('>>',v35,Num(8))]);
          p33([ArcBinary('>>',v35,Num(16))]);
          p33([ArcBinary('>>',v35,Num(24))]);
          p33([H.Lookup('defCodes.jump')]);
        end;
      end;
      StoreValue(v30.V.Deref.V.Field('res'),v32);
    end;
    function p39(const A: array of ICell): ICell; { mark_flow }
    var
      v40: ICell;
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
      v45: ICell;
      v46: ICell;
      tmp47: Integer;
      tmp48: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v40:=A[0].V.Clone;
      v41:=Scalar('INTEGER');
      v42:=H.NewValue('pcGenExpr.node');
      v43:=H.NewValue('pcGenExpr.node');
      v44:=Scalar('INTEGER');
      v45:=Scalar('INTEGER');
      v46:=Scalar('INTEGER');
      repeat
        ExCheckpoint;
        v41.V.Put(Num(0));
        v42.V.Put(v40);
        while ArcBinary('#',v42,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('#',v42.V.Deref.V.Field('next'),Scalar('ADDRESS')).V.Truth then begin
            Builtin('ASSERT',[ArcBinary('=',v42.V.Deref.V.Field('next').V.Deref.V.Field('adr'),ArcBinary('+',ArcBinary('+',v42.V.Deref.V.Field('adr'),v42.V.Deref.V.Field('len')),v42.V.Deref.V.Field('res')))]);
            p29([v42]);
            v44.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('+',v42.V.Deref.V.Field('adr'),v42.V.Deref.V.Field('len')),v42.V.Deref.V.Field('res')),v42.V.Deref.V.Field('next').V.Deref.V.Field('adr')));
            if ArcBinary('#',v44,Num(0)).V.Truth then begin
              v43.V.Put(v42.V.Deref.V.Field('next'));
              while ArcBinary('#',v43,Scalar('ADDRESS')).V.Truth do begin
                ExCheckpoint;
                Builtin('INC',[v43.V.Deref.V.Field('adr'),v44]);
                v43.V.Put(v43.V.Deref.V.Field('next'));
              end;
              Builtin('INC',[v41]);
              Builtin('INC',[v4,v44]);
            end;
          end
          else begin
            v44.V.Put(ArcBinary('+',v42.V.Deref.V.Field('len'),v42.V.Deref.V.Field('res')));
            p29([v42]);
            Builtin('INC',[v4,ArcBinary('-',ArcBinary('+',v42.V.Deref.V.Field('len'),v42.V.Deref.V.Field('res')),v44)]);
          end;
          v42.V.Put(v42.V.Deref.V.Field('next'));
        end;
      until ArcBinary('=',v41,Num(0)).V.Truth;
      while ArcBinary('#',v40,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v40.V.Deref.V.Field('md'),H.Lookup('pcGenExpr.nm_case')).V.Truth then begin
          Builtin('ASSERT',[ArcBinary('#',v40.V.Deref.V.Field('false'),Scalar('ADDRESS'))]);
          v45.V.Put(v40.V.Deref.V.Field('spos'));
          tmp47 := ArcBinary('-',ArcBinary('+',v40.V.Deref.V.Field('spos'),v40.V.Deref.V.Field('slen')),Num(1)).V.N;
          tmp48 := Num(1).V.N;
          while InLoop(v45,tmp47,tmp48) do begin
            ExCheckpoint;
            if ArcBinary('<',H.Lookup('pcGenDesig.scode').V.Item(v45.V.N),Num(0)).V.Truth then begin
              H.Lookup('pcGenDesig.scode').V.Item(v45.V.N).V.Put(v40.V.Deref.V.Field('false').V.Deref.V.Field('adr'));
            end
            else begin
              Builtin('ASSERT',[ArcBinary('<=',H.Lookup('pcGenDesig.scode').V.Item(v45.V.N),Builtin('HIGH',[v40.V.Deref.V.Field('alts')]))]);
              H.Lookup('pcGenDesig.scode').V.Item(v45.V.N).V.Put(v40.V.Deref.V.Field('alts').V.Item(H.Lookup('pcGenDesig.scode').V.Item(v45.V.N).V.N).V.Deref.V.Field('adr'));
            end;
            Advance(v45,tmp48);
          end;
        end;
        v40.V.Put(v40.V.Deref.V.Field('next'));
      end;
    end;
    function p49(const A: array of ICell): ICell; { put_code }
    var
      v50: ICell;
      v51: ICell;
      v52: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      tmp60: ICell;
      tmp61: Integer;
      tmp62: Integer;
      function p53(const A: array of ICell): ICell; { import_val }
      var
        v54: ICell;
        tmp55: ICell;
        tmp56: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v54:=A[0];
        tmp55:=v54;
        tmp56 := ArcField(H,[tmp55],'am','pcGen.am').V.Clone;
        if Matches(tmp56,H.Lookup('krSym.am_G'),nil) then begin
          ArcField(H,[tmp55],'lvl','pcGen.lvl').V.Put(v51.V.Deref.V.Field('adr'));
        end else
        if Matches(tmp56,H.Lookup('krSym.am_aG'),nil) then begin
          ArcField(H,[tmp55],'lvl','pcGen.lvl').V.Put(v51.V.Deref.V.Field('adr'));
        end else
        if Matches(tmp56,H.Lookup('krSym.am_STR'),nil) then begin
          ArcField(H,[tmp55],'lvl','pcGen.lvl').V.Put(v51.V.Deref.V.Field('adr'));
        end else
        begin
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v50:=A[0].V.Clone;
      v51:=A[1].V.Clone;
      v52:=A[2].V.Clone;
      v57:=Scalar('ADDRESS');
      v58:=Scalar('ADDRESS');
      v59:=Scalar('INTEGER');
      if ArcBinary('=',v50,Scalar('ADDRESS')).V.Truth then begin
        Builtin('ASSERT',[ArcBinary('>',H.Lookup('pcGenDesig.mdls_no'),Num(0))]);
        Builtin('ASSERT',[ArcBinary('>=',Builtin('SIZE',[v52]),Builtin('SIZE',[H.Lookup('krSym.access_cu')]))]);
        p6([Builtin('ADR',[H.Lookup('pcGenDesig.cu')]),Builtin('ADR',[v52]),Builtin('SIZE',[H.Lookup('pcGenDesig.cu')])]);
        v57.V.Put(ArcBinary('+',Builtin('ADR',[v52]),Builtin('SIZE',[H.Lookup('krSym.access_cu')])));
        v59.V.Put(H.Call('pcGenDesig.new_str',[H.Lookup('pcGenDesig.cu').V.Field('str_sz')]));
        v58.V.Put(Builtin('ADR',[H.Lookup('pcGenDesig.scode').V.Item(v59.V.N)]));
        p6([v58,v57,H.Lookup('pcGenDesig.cu').V.Field('str_sz')]);
        Builtin('INC',[v57,H.Lookup('pcGenDesig.cu').V.Field('str_sz')]);
        v58.V.Put(Builtin('ADR',[H.Lookup('pcGenCmd.code')]));
        Builtin('ASSERT',[ArcBinary('=',H.Call('pcGenCmd.new_code',[H.Lookup('pcGenDesig.cu').V.Field('ini_sz')]),Num(0))]);
        p6([v58,v57,ArcBinary('DIV',ArcBinary('+',H.Lookup('pcGenDesig.cu').V.Field('ini_sz'),Num(3)),Num(4))]);
        Builtin('INC',[v57,ArcBinary('DIV',ArcBinary('+',H.Lookup('pcGenDesig.cu').V.Field('ini_sz'),Num(3)),Num(4))]);
        v59.V.Put(H.Call('pcGenDesig.new_mg',[H.Lookup('pcGenDesig.cu').V.Field('mg_sz')]));
        v58.V.Put(Builtin('ADR',[H.Lookup('pcGenDesig.mg').V.Item(v59.V.N)]));
        p6([v58,v57,ArcBinary('*',H.Lookup('pcGenDesig.cu').V.Field('mg_sz'),Builtin('SIZE',[H.Lookup('pcGenDesig.mg').V.Item(Num(0).V.N)]))]);
        Exit;
      end;
      if ArcBinary('=',v51,Scalar('ADDRESS')).V.Truth then begin
        H.Call('pcGenExpr.error',[Scalar('ADDRESS'),TextValue(#109#111#100#117#108#101#61#78#73#76)]);
      end;
      tmp60 := v50.V.Deref.V.Field('md').V.Clone;
      if Matches(tmp60,H.Lookup('pcTab.var'),nil) or Matches(tmp60,H.Lookup('pcTab.const'),nil) then begin
        Builtin('ASSERT',[ArcBinary('=',Builtin('SIZE',[v52]),Builtin('SIZE',[H.Lookup('krSym.access')]))]);
        StoreValue(v50.V.Deref.V.Field('adr'),H.Call('pcGenDesig.new_var',[]));
        p6([Builtin('ADR',[H.Lookup('pcGenDesig.vars').V.Item(v50.V.Deref.V.Field('adr').V.N)]),Builtin('ADR',[v52]),Builtin('SIZE',[H.Lookup('krSym.access')])]);
        p53([H.Lookup('pcGenDesig.vars').V.Item(v50.V.Deref.V.Field('adr').V.N)]);
      end else
      if Matches(tmp60,H.Lookup('pcTab.range'),nil) then begin
        StoreValue(v50.V.Deref.V.Field('adr'),H.Call('pcGenDesig.new_rng',[]));
        p6([Builtin('ADR',[H.Lookup('pcGenDesig.rngs').V.Item(v50.V.Deref.V.Field('adr').V.N)]),Builtin('ADR',[v52]),Builtin('SIZE',[v52])]);
        p53([H.Lookup('pcGenDesig.rngs').V.Item(v50.V.Deref.V.Field('adr').V.N).V.Field('l')]);
        p53([H.Lookup('pcGenDesig.rngs').V.Item(v50.V.Deref.V.Field('adr').V.N).V.Field('r')]);
      end else
      if Matches(tmp60,H.Lookup('pcTab.procedure'),nil) then begin
        Builtin('ASSERT',[ArcBinary('=',Builtin('SIZE',[v52]),Builtin('SIZE',[H.Lookup('krSym.access_proc')]))]);
        StoreValue(v50.V.Deref.V.Field('adr'),H.Call('pcGenDesig.new_proc',[]));
        p6([Builtin('ADR',[H.Lookup('pcGenDesig.prcs').V.Item(v50.V.Deref.V.Field('adr').V.N)]),Builtin('ADR',[v52]),Builtin('SIZE',[v52])]);
        StoreValue(H.Lookup('pcGenDesig.prcs').V.Item(v50.V.Deref.V.Field('adr').V.N).V.Field('mod'),v51.V.Deref.V.Field('adr'));
      end else
      if Matches(tmp60,H.Lookup('pcTab.module'),nil) then begin
        if ArcBinary('=',v50.V.Deref.V.Field('nm'),v51.V.Deref.V.Field('nm')).V.Truth then begin
          if ArcBinary('=',H.Lookup('pcGenDesig.mdls_no'),Num(0)).V.Truth then begin
            StoreValue(v50.V.Deref.V.Field('adr'),H.Call('pcGenDesig.new_mod',[]));
          end;
          StoreValue(v50.V.Deref.V.Field('adr'),Num(0));
        end
        else begin
          v59.V.Put(Num(1));
          tmp61 := ArcBinary('-',H.Lookup('pcGenDesig.mdls_no'),Num(1)).V.N;
          tmp62 := Num(1).V.N;
          while InLoop(v59,tmp61,tmp62) do begin
            ExCheckpoint;
            if ArcBinary('=',H.Lookup('pcGenDesig.mdls_nm').V.Item(v59.V.N),v50.V.Deref.V.Field('nm')).V.Truth then begin
              StoreValue(v50.V.Deref.V.Field('adr'),v59);
              Exit;
            end;
            Advance(v59,tmp62);
          end;
          StoreValue(v50.V.Deref.V.Field('adr'),H.Call('pcGenDesig.new_mod',[]));
          if ArcBinary('=',v50.V.Deref.V.Field('adr'),Num(0)).V.Truth then begin
            StoreValue(v50.V.Deref.V.Field('adr'),H.Call('pcGenDesig.new_mod',[]));
          end;
        end;
        p6([Builtin('ADR',[H.Lookup('pcGenDesig.mdls').V.Item(v50.V.Deref.V.Field('adr').V.N)]),Builtin('ADR',[v52]),Builtin('SIZE',[H.Lookup('krSym.access_import')])]);
        StoreValue(H.Lookup('pcGenDesig.mdls_nm').V.Item(v50.V.Deref.V.Field('adr').V.N),v50.V.Deref.V.Field('nm'));
        StoreValue(H.Lookup('pcGenDesig.mdls').V.Item(v50.V.Deref.V.Field('adr').V.N).V.Field('offset'),v50.V.Deref.V.Field('adr'));
      end else
      begin
        H.Call('pcGenExpr.error',[v50,TextValue(#105#109#112#111#114#116#32#111#98#106#101#99#116#44#32#105#108#108#101#103#97#108#32#109#111#100#101)]);
      end;
    end;
    function p63(const A: array of ICell): ICell; { get_code }
    var
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
      tmp71: ICell;
      tmp72: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v64:=A[0].V.Clone;
      v65:=A[1];
      v66:=Scalar('ADDRESS');
      v67:=Scalar('ADDRESS');
      v68:=Scalar('INTEGER');
      v69:=Scalar('INTEGER');
      v70:=Scalar('INTEGER');
      if ArcBinary('=',v64,Scalar('ADDRESS')).V.Truth then begin
        tmp71:=H.Lookup('pcGenDesig.cu');
        ArcField(H,[tmp71],'str_sz','pcGen.str_sz').V.Put(H.Lookup('pcGenDesig.scnt'));
        v69.V.Put(ArcField(H,[tmp71],'ini_sz','pcGen.ini_sz'));
        ArcField(H,[tmp71],'ini_sz','pcGen.ini_sz').V.Put(v4);
        ArcField(H,[tmp71],'mg_sz','pcGen.mg_sz').V.Put(H.Lookup('pcGenDesig.mg_no'));
        v68.V.Put(ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcField(H,[tmp71],'str_sz','pcGen.str_sz'),ArcBinary('DIV',ArcBinary('+',ArcField(H,[tmp71],'ini_sz','pcGen.ini_sz'),Num(3)),Num(4))),ArcBinary('*',ArcField(H,[tmp71],'mg_sz','pcGen.mg_sz'),Builtin('SIZE',[H.Lookup('pcGenDesig.mg').V.Item(Num(0).V.N)]))),Builtin('SIZE',[H.Lookup('krSym.access_cu')])));
        if H.Lookup('pcGenExpr.LAST').V.Truth then begin
          v65.V.Field('ADR').V.Put(Builtin('ADR',[H.Lookup('pcGenDesig.cu')]));
          v65.V.Field('HIGH').V.Put(ArcBinary('-',Builtin('BYTES',[H.Lookup('krSym.access_cu')]),Num(1)));
        end
        else begin
          H.Call('pcGen.STORAGE.NEW.pcSystem.NEW',[v65,ArcBinary('*',v68,Num(4))]);
          p6([Builtin('ADR',[v65]),Builtin('ADR',[H.Lookup('pcGenDesig.cu')]),Builtin('SIZE',[H.Lookup('krSym.access_cu')])]);
          v66.V.Put(ArcBinary('+',Builtin('ADR',[v65]),Builtin('SIZE',[H.Lookup('krSym.access_cu')])));
          p6([v66,Builtin('ADR',[H.Lookup('pcGenDesig.scode')]),H.Lookup('pcGenDesig.cu').V.Field('str_sz')]);
          Builtin('INC',[v66,H.Lookup('pcGenDesig.cu').V.Field('str_sz')]);
          v70.V.Put(Num(0));
          p10([v66,ArcBinary('*',v70,Num(8)),Builtin('ADR',[H.Lookup('pcGenCmd.code')]),Num(0),ArcBinary('*',v69,Num(8))]);
          Builtin('INC',[v70,v69]);
          while ArcBinary('#',v2,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            p10([v66,ArcBinary('*',v70,Num(8)),Builtin('ADR',[H.Lookup('pcGenCmd.code')]),ArcBinary('*',v2.V.Deref.V.Field('pos'),Num(8)),ArcBinary('*',v2.V.Deref.V.Field('len'),Num(8))]);
            Builtin('INC',[v70,v2.V.Deref.V.Field('len')]);
            p10([v66,ArcBinary('*',v70,Num(8)),Builtin('ADR',[v2.V.Deref.V.Field('buf')]),Num(0),ArcBinary('*',v2.V.Deref.V.Field('res'),Num(8))]);
            Builtin('INC',[v70,v2.V.Deref.V.Field('res')]);
            v2.V.Put(v2.V.Deref.V.Field('next'));
          end;
          Builtin('ASSERT',[ArcBinary('=',v70,H.Lookup('pcGenDesig.cu').V.Field('ini_sz'))]);
          Builtin('INC',[v66,ArcBinary('DIV',ArcBinary('+',H.Lookup('pcGenDesig.cu').V.Field('ini_sz'),Num(3)),Num(4))]);
          p6([v66,Builtin('ADR',[H.Lookup('pcGenDesig.mg')]),ArcBinary('*',H.Lookup('pcGenDesig.cu').V.Field('mg_sz'),Builtin('SIZE',[H.Lookup('pcGenDesig.mg').V.Item(Num(0).V.N)]))]);
        end;
        Exit;
      end;
      tmp72 := v64.V.Deref.V.Field('md').V.Clone;
      if Matches(tmp72,H.Lookup('pcTab.var'),nil) or Matches(tmp72,H.Lookup('pcTab.const'),nil) then begin
        v65.V.Field('ADR').V.Put(Builtin('ADR',[H.Lookup('pcGenDesig.vars').V.Item(v64.V.Deref.V.Field('adr').V.N)]));
        v65.V.Field('HIGH').V.Put(ArcBinary('-',Builtin('BYTES',[H.Lookup('krSym.access')]),Num(1)));
      end else
      if Matches(tmp72,H.Lookup('pcTab.range'),nil) then begin
        v65.V.Field('ADR').V.Put(Builtin('ADR',[H.Lookup('pcGenDesig.rngs').V.Item(v64.V.Deref.V.Field('adr').V.N)]));
        v65.V.Field('HIGH').V.Put(ArcBinary('-',Builtin('BYTES',[H.Lookup('krSym.access_range')]),Num(1)));
      end else
      if Matches(tmp72,H.Lookup('pcTab.procedure'),nil) then begin
        v65.V.Field('ADR').V.Put(Builtin('ADR',[H.Lookup('pcGenDesig.prcs').V.Item(v64.V.Deref.V.Field('adr').V.N)]));
        v65.V.Field('HIGH').V.Put(ArcBinary('-',Builtin('BYTES',[H.Lookup('krSym.access_proc')]),Num(1)));
      end else
      if Matches(tmp72,H.Lookup('pcTab.module'),nil) then begin
        StoreValue(H.Lookup('pcGenDesig.mdls').V.Item(v64.V.Deref.V.Field('adr').V.N).V.Field('offset'),v64.V.Deref.V.Field('adr'));
        v65.V.Field('ADR').V.Put(Builtin('ADR',[H.Lookup('pcGenDesig.mdls').V.Item(v64.V.Deref.V.Field('adr').V.N)]));
        v65.V.Field('HIGH').V.Put(ArcBinary('-',Builtin('BYTES',[H.Lookup('krSym.access_import')]),Num(1)));
      end else
      begin
        H.Call('pcGenExpr.error',[v64,TextValue(#105#109#112#111#114#116#32#111#98#106#101#99#116#44#32#105#108#108#101#103#97#108#32#109#111#100#101)]);
      end;
    end;
    function p73(const A: array of ICell): ICell; { make_info }
    var
      v74: ICell;
      v75: ICell;
      v76: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v74:=A[0].V.Clone;
      v75:=A[1].V.Clone;
      v76:=A[2];
      v1.V.Field('version').V.Put(Num(258));
      v1.V.Field('def_time').V.Put(v74);
      v1.V.Field('imp_time').V.Put(v75);
      v1.V.Field('str_size').V.Put(H.Lookup('pcGenDesig.scnt'));
      v1.V.Field('code_size').V.Put(ArcBinary('DIV',ArcBinary('+',v4,Num(3)),Num(4)));
      v1.V.Field('min_stack').V.Put(Num(0));
      v1.V.Field('add_stack').V.Put(Num(0));
      v1.V.Field('glo_size').V.Put(H.Lookup('pcGenDesig.cu').V.Field('glo_sz'));
      v1.V.Field('no_exts').V.Put(H.Lookup('pcGenDesig.mdls_no'));
      v1.V.Field('no_proc').V.Put(H.Lookup('pcGenDesig.cu').V.Field('prc_sz'));
      v1.V.Field('no_mg').V.Put(H.Lookup('pcGenDesig.mg_no'));
      v1.V.Field('reserv_0B').V.Put(Num(0));
      v1.V.Field('compiler').V.Put(TextValue(#109#120));
      v1.V.Field('mod_tag').V.Put(Num(0));
      v1.V.Field('reserv_0E').V.Put(Num(0));
      v1.V.Field('reserv_0F').V.Put(Num(0));
      Builtin('INC',[v1.V.Field('glo_size'),v1.V.Field('no_exts')]);
      v76.V.Put(ArcBinary('+',v1.V.Field('code_size'),v1.V.Field('str_size')));
    end;
    function p77(const A: array of ICell): ICell; { write_code_file }
    var
      v79: ICell;
      v80: ICell;
      v81: ICell;
      v82: ICell;
      v83: ICell;
      tmp84: Integer;
      tmp85: Integer;
      function p78(const A: array of ICell): ICell; { io_chk }
      begin
        Result:=nil;
        CheckCount(A,0);
        if H.Lookup('BIO.done').V.Truth then begin
          Exit;
        end;
        H.Call('pcTab.error',[Num(0),Num(0),TextValue(#73#47#79#32#101#114#114#111#114#44#32#37#115),H.Lookup('BIO.ename')]);
        Builtin('HALT',[Num(1)]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v79:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v80:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v81:=H.NewValue('BIO.FILE');
      v82:=Scalar('INTEGER');
      v83:=Scalar('INTEGER');
      H.Call('pcTab.get_name',[H.Lookup('pcGenDesig.mdls_nm').V.Item(Num(0).V.N),v79]);
      v82.V.Put(Num(0));
      while Bool(ArcBinary('<',v82,ArcBinary('-',Builtin('HIGH',[v79]),Num(4))).V.Truth and ArcBinary('#',v79.V.Item(v82.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v82]);
      end;
      v79.V.Item(v82.V.N).V.Put(TextValue(#46));
      Builtin('INC',[v82]);
      v79.V.Item(v82.V.N).V.Put(TextValue(#99));
      Builtin('INC',[v82]);
      v79.V.Item(v82.V.N).V.Put(TextValue(#111));
      Builtin('INC',[v82]);
      v79.V.Item(v82.V.N).V.Put(TextValue(#100));
      Builtin('INC',[v82]);
      repeat
        ExCheckpoint;
        v79.V.Item(v82.V.N).V.Put(Character(0));
        Builtin('INC',[v82]);
      until ArcBinary('>',v82,Builtin('HIGH',[v79])).V.Truth;
      H.Call('BIO.create',[v81,v79,TextValue(#104#119),ArcBinary('*',ArcBinary('+',ArcBinary('+',Builtin('SIZE',[v1]),v1.V.Field('code_size')),v1.V.Field('str_size')),Num(4))]);
      p78([]);
      H.Call('BIO.buffers',[v81,Num(1),Num(4096)]);
      p78([]);
      H.Call('BIO.write',[v81,Builtin('ADR',[v1]),ArcBinary('*',Builtin('SIZE',[v1]),Num(4))]);
      p78([]);
      H.Call('BIO.write',[v81,Builtin('ADR',[H.Lookup('pcGenDesig.scode').V.Item(Num(0).V.N)]),ArcBinary('*',v1.V.Field('str_size'),Num(4))]);
      p78([]);
      H.Call('BIO.write',[v81,Builtin('ADR',[v5]),ArcBinary('*',v1.V.Field('no_proc'),Num(4))]);
      p78([]);
      H.Call('BIO.write',[v81,Builtin('ADR',[H.Lookup('pcGenCmd.code')]),H.Lookup('pcGenDesig.cu').V.Field('ini_sz')]);
      p78([]);
      while ArcBinary('#',v2,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        Builtin('ASSERT',[ArcBinary('>=',v2.V.Deref.V.Field('len'),Num(0))]);
        Builtin('ASSERT',[ArcBinary('>=',v2.V.Deref.V.Field('res'),Num(0))]);
        H.Call('BIO.fwrite',[v81,Builtin('ADR',[H.Lookup('pcGenCmd.code')]),v2.V.Deref.V.Field('pos'),v2.V.Deref.V.Field('len')]);
        p78([]);
        H.Call('BIO.fwrite',[v81,Builtin('ADR',[v2.V.Deref.V.Field('buf')]),Num(0),v2.V.Deref.V.Field('res')]);
        p78([]);
        v2.V.Put(v2.V.Deref.V.Field('next'));
      end;
      if ArcBinary('#',ArcBinary('MOD',H.Call('BIO.pos',[v81]),Num(4)),Num(0)).V.Truth then begin
        v82.V.Put(ArcUnary('-',Num(1)));
        H.Call('BIO.fwrite',[v81,Builtin('ADR',[v82]),Num(0),ArcBinary('-',Num(4),ArcBinary('MOD',H.Call('BIO.pos',[v81]),Num(4)))]);
        p78([]);
      end;
      H.Call('BIO.write',[v81,Builtin('ADR',[H.Lookup('pcGenDesig.mg').V.Item(Num(0).V.N)]),ArcBinary('*',ArcBinary('*',v1.V.Field('no_mg'),Builtin('SIZE',[H.Lookup('pcGenDesig.mg').V.Item(Num(0).V.N)])),Num(4))]);
      p78([]);
      v83.V.Put(ArcBinary('-',H.Lookup('pcGenDesig.mdls_no'),Num(1)));
      tmp84 := Num(1).V.N;
      tmp85 := ArcUnary('-',Num(1)).V.N;
      while InLoop(v83,tmp84,tmp85) do begin
        ExCheckpoint;
        H.Lookup('pcGenDesig.mdls').V.Item(v83.V.N).V.Field('def_time').V.Put(ArcUnary('-',Num(1)));
        H.Call('BIO.write',[v81,Builtin('ADR',[H.Lookup('pcGenDesig.mdls').V.Item(v83.V.N).V.Field('def_time')]),Num(4)]);
        p78([]);
        H.Call('pcTab.get_name',[H.Lookup('pcGenDesig.mdls_nm').V.Item(v83.V.N),v80]);
        v82.V.Put(Num(0));
        while Bool(ArcBinary('<',v82,Builtin('HIGH',[v80])).V.Truth and ArcBinary('#',v80.V.Item(v82.V.N),Character(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v82]);
        end;
        repeat
          ExCheckpoint;
          v80.V.Item(v82.V.N).V.Put(Character(0));
          Builtin('INC',[v82]);
        until ArcBinary('=',ArcBinary('MOD',v82,Num(4)),Num(0)).V.Truth;
        H.Call('BIO.write',[v81,Builtin('ADR',[v80]),v82]);
        p78([]);
        Advance(v83,tmp85);
      end;
      H.Call('BIO.close',[v81]);
      p78([]);
    end;
    function p86(const A: array of ICell): ICell; { mark_flow_graf }
    var
      v87: ICell;
      v88: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v87:=A[0].V.Clone;
      v88:=H.NewValue('pcGenExpr.node');
      v2.V.Put(Scalar('ADDRESS'));
      v3.V.Put(Builtin('ADR',[v2]));
      v4.V.Put(ArcBinary('+',H.Lookup('pcGenDesig.cu').V.Field('ini_sz'),ArcBinary('*',H.Lookup('pcGenDesig.cu').V.Field('prc_sz'),Num(4))));
      H.Lookup('pcGenExpr.proc').V.Put(H.Lookup('pcGenExpr.procs'));
      while ArcBinary('#',v87,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',H.Lookup('pcGenExpr.proc').V.Deref.V.Field('l').V.Deref.V.Field('md'),H.Lookup('pcTab.module')).V.Truth then begin
          v5.V.Item(Num(0).V.N).V.Put(ArcBinary('*',H.Lookup('pcGenDesig.cu').V.Field('prc_sz'),Num(4)));
        end
        else begin
          StoreValue(v5.V.Item(H.Lookup('pcGenDesig.prcs').V.Item(H.Lookup('pcGenExpr.proc').V.Deref.V.Field('l').V.Deref.V.Field('adr').V.N).V.Field('disp').V.N),v4);
        end;
        H.Lookup('pcGenExpr.proc').V.Put(H.Lookup('pcGenExpr.proc').V.Deref.V.Field('r'));
        v88.V.Put(v87.V.Deref.V.Field('next'));
        StoreValue(v87.V.Deref.V.Field('next'),Scalar('ADDRESS'));
        p22([v87]);
        p39([v87]);
        v87.V.Put(v88);
      end;
    end;
    function p89(const A: array of ICell): ICell; { enter_host_module }
    var
      v90: ICell;
      v91: ICell;
      v92: ICell;
      v93: ICell;
      v94: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v90:=A[0].V.Clone;
      v91:=A[1].V.Clone;
      v92:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v93:=Scalar('INTEGER');
      v94:=Scalar('INTEGER');
      Builtin('ASSERT',[Bool(ArcBinary('#',v90,Scalar('ADDRESS')).V.Truth and ArcBinary('=',v90.V.Deref.V.Field('md'),H.Lookup('pcTab.module')).V.Truth)]);
      if ArcBinary('=',H.Lookup('pcGenDesig.mdls_no'),Num(0)).V.Truth then begin
        StoreValue(v90.V.Deref.V.Field('adr'),H.Call('pcGenDesig.new_mod',[]));
      end
      else begin
        StoreValue(v90.V.Deref.V.Field('adr'),Num(0));
      end;
      if ArcBinary('<',H.Lookup('pcGenDesig.mdls_nm').V.Item(Num(0).V.N),Num(0)).V.Truth then begin
        H.Lookup('pcGenDesig.mdls_nm').V.Item(Num(0).V.N).V.Put(v90.V.Deref.V.Field('nm'));
        H.Lookup('pcGenDesig.mdls').V.Item(Num(0).V.N).V.Field('def_time').V.Put(v91);
        H.Lookup('pcGenDesig.cu').V.Field('prc_sz').V.Put(Num(1));
        H.Lookup('pcGenDesig.cu').V.Field('ini_sz').V.Put(Num(0));
        H.Lookup('pcGenDesig.cu').V.Field('glo_sz').V.Put(Num(2));
        H.Lookup('pcGenDesig.cu').V.Field('str_sz').V.Put(Num(0));
        H.Lookup('pcGenDesig.cu').V.Field('mg_sz').V.Put(Num(0));
        H.Call('pcTab.get_name',[v90.V.Deref.V.Field('nm'),v92]);
        v93.V.Put(Num(0));
        while Bool(ArcBinary('<',v93,Builtin('HIGH',[v92])).V.Truth and ArcBinary('#',v92.V.Item(v93.V.N),Character(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v93]);
        end;
        repeat
          ExCheckpoint;
          v92.V.Item(v93.V.N).V.Put(Character(0));
          Builtin('INC',[v93]);
        until ArcBinary('=',ArcBinary('MOD',v93,Num(4)),Num(0)).V.Truth;
        v94.V.Put(H.Call('pcGenDesig.new_str',[ArcBinary('DIV',v93,Num(4))]));
        p6([Builtin('ADR',[H.Lookup('pcGenDesig.scode').V.Item(v94.V.N)]),Builtin('ADR',[v92]),ArcBinary('DIV',v93,Num(4))]);
      end
      else
      if ArcBinary('#',H.Lookup('pcGenDesig.mdls_nm').V.Item(Num(0).V.N),v90.V.Deref.V.Field('nm')).V.Truth then begin
        H.Call('pcGenExpr.error',[v90,TextValue(#105#108#108#101#103#97#108#32#110#97#109#101)]);
      end;
      H.Lookup('pcGenExpr.proc').V.Put(H.Call('pcGenDesig.new_ref',[H.Lookup('pcTab.proc_body')]));
      StoreValue(H.Lookup('pcGenExpr.proc').V.Deref.V.Field('dw'),v90.V.Deref.V.Field('dw'));
      StoreValue(H.Lookup('pcGenExpr.proc').V.Deref.V.Field('l'),v90);
      H.Lookup('pcGenExpr.last_proc').V.Put(H.Lookup('pcGenExpr.proc'));
      H.Lookup('pcGenExpr.procs').V.Put(H.Lookup('pcGenExpr.proc'));
    end;
    function p95(const A: array of ICell): ICell; { gen_code }
    var
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v99: ICell;
      v100: ICell;
      v101: ICell;
      tmp102: Integer;
      tmp103: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v96:=A[0].V.Clone;
      v97:=A[1].V.Clone;
      v98:=A[2].V.Clone;
      v99:=A[3];
      v100:=H.NewValue('pcGenExpr.node');
      v101:=Scalar('INTEGER');
      v101.V.Put(Num(0));
      tmp102 := Builtin('HIGH',[v5]).V.N;
      tmp103 := Num(1).V.N;
      while InLoop(v101,tmp102,tmp103) do begin
        ExCheckpoint;
        v5.V.Item(v101.V.N).V.Put(Num(0));
        Advance(v101,tmp103);
      end;
      H.Lookup('pcGenExpr.LAST').V.Put(Bool(True));
      p89([v96,v97]);
      v100.V.Put(Scalar('ADDRESS'));
      v3.V.Put(Builtin('ADR',[v100]));
      while ArcBinary('#',H.Lookup('pcGenExpr.proc'),Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        StoreValue(v3.V.Deref,H.Call('pcGenExpr.do_flow',[]));
        v3.V.Put(Builtin('ADR',[v3.V.Deref.V.Deref.V.Field('next')]));
        H.Lookup('pcGenExpr.proc').V.Put(H.Lookup('pcGenExpr.proc').V.Deref.V.Field('r'));
      end;
      p86([v100]);
      p73([v97,v98,v99]);
      p77([]);
    end;
    function p104(const A: array of ICell): ICell; { gen_def }
    var
      v105: ICell;
      v106: ICell;
      v107: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v105:=A[0].V.Clone;
      v106:=A[1].V.Clone;
      v107:=H.NewValue('pcGenExpr.node');
      p89([v105,v106]);
      v107.V.Put(H.Call('pcGenExpr.do_flow',[]));
      if ArcBinary('#',H.Lookup('pcGenExpr.proc').V.Deref.V.Field('r'),Scalar('ADDRESS')).V.Truth then begin
        H.Call('pcGenExpr.error',[H.Lookup('pcGenExpr.proc').V.Deref.V.Field('r'),TextValue(#112#114#111#99#95#98#111#100#121#32#105#110#32#100#101#102#105#110#105#116#105#111#110#32#45#32#117#110#114#101#97#108#105#122#101#100)]);
      end;
      v2.V.Put(Scalar('ADDRESS'));
      v3.V.Put(Builtin('ADR',[v2]));
      v4.V.Put(H.Lookup('pcGenDesig.cu').V.Field('ini_sz'));
      p22([v107]);
      p39([v107]);
    end;
    function p108(const A: array of ICell): ICell; { ini }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('pcGenDesig.vars_no').V.Put(Num(0));
      H.Call('pcGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('pcGenDesig.vars'),Num(20)]);
      H.Lookup('pcGenDesig.prcs_no').V.Put(Num(0));
      H.Call('pcGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('pcGenDesig.prcs'),Num(20)]);
      H.Lookup('pcGenDesig.mdls_no').V.Put(Num(0));
      H.Call('pcGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('pcGenDesig.mdls'),Num(10)]);
      H.Call('pcGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('pcGenDesig.mdls_nm'),Num(10)]);
      H.Lookup('pcGenDesig.rngs_no').V.Put(Num(0));
      H.Call('pcGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('pcGenDesig.rngs'),Num(20)]);
      H.Lookup('pcGenDesig.scnt').V.Put(Num(0));
      H.Call('pcGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('pcGenDesig.scode'),Num(100)]);
      H.Lookup('pcGenDesig.mg_no').V.Put(Num(0));
      H.Call('pcGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('pcGenDesig.mg'),Num(10)]);
      H.Lookup('pcGenDesig.inln_no').V.Put(Num(0));
      H.Call('pcGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('pcGenDesig.inln'),Num(10)]);
      H.Lookup('pcGenCmd.cnt').V.Put(Num(0));
      H.Call('pcGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('pcGenCmd.code'),Num(1000)]);
      H.Lookup('pcGenExpr.LAST').V.Put(Bool(False));
      H.Lookup('pcTab.gen_code').V.Put(Callback(@p95));
      H.Lookup('pcTab.gen_def').V.Put(Callback(@p104));
      H.Lookup('pcTab.get_code').V.Put(Callback(@p63));
      H.Lookup('pcTab.put_code').V.Put(Callback(@p49));
    end;
  begin
    Result:=nil;
    v1:=ArcRecord(['version','def_time','imp_time','str_size','code_size','min_stack','add_stack','glo_size','no_exts','no_proc','no_mg','reserv_0B','compiler','mod_tag','reserv_0E','reserv_0F'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),ArcVector(Num(0),Num(3),Scalar('CHAR')),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
    v2:=H.NewValue('pcGenExpr.node');
    v3:=Scalar('ADDRESS');
    v4:=Scalar('INTEGER');
    v5:=ArcVector(Num(0),Num(255),Scalar('INTEGER'));
    H.Lookup('pcTab.ini_gen').V.Put(Callback(@p108));
    if Entry='move' then Exit(p6(Args));
    if Entry='bblt' then Exit(p10(Args));
    if Entry='copy' then Exit(p16(Args));
    if Entry='move_jump' then Exit(p19(Args));
    if Entry='tie' then Exit(p22(Args));
    if Entry='gen_jp' then Exit(p29(Args));
    if Entry='mark_flow' then Exit(p39(Args));
    if Entry='put_code' then Exit(p49(Args));
    if Entry='get_code' then Exit(p63(Args));
    if Entry='make_info' then Exit(p73(Args));
    if Entry='write_code_file' then Exit(p77(Args));
    if Entry='mark_flow_graf' then Exit(p86(Args));
    if Entry='enter_host_module' then Exit(p89(Args));
    if Entry='gen_code' then Exit(p95(Args));
    if Entry='gen_def' then Exit(p104(Args));
    if Entry='ini' then Exit(p108(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['BIO.FILE']);
  H.Require(['BIO.buffers']);
  H.Require(['BIO.close']);
  H.Require(['BIO.create']);
  H.Require(['BIO.done']);
  H.Require(['BIO.ename']);
  H.Require(['BIO.fwrite']);
  H.Require(['BIO.pos']);
  H.Require(['BIO.write']);
  H.Require(['defCodes.drop']);
  H.Require(['defCodes.equ']);
  H.Require(['defCodes.geq']);
  H.Require(['defCodes.gtr']);
  H.Require(['defCodes.jbl']);
  H.Require(['defCodes.jblc']);
  H.Require(['defCodes.jbs']);
  H.Require(['defCodes.jbsc']);
  H.Require(['defCodes.jfl']);
  H.Require(['defCodes.jflc']);
  H.Require(['defCodes.jfs']);
  H.Require(['defCodes.jfsc']);
  H.Require(['defCodes.jump']);
  H.Require(['defCodes.leq']);
  H.Require(['defCodes.liw']);
  H.Require(['defCodes.lss']);
  H.Require(['defCodes.neq']);
  H.Require(['defCodes.not']);
  H.Require(['krSym.access']);
  H.Require(['krSym.access_cu']);
  H.Require(['krSym.access_import']);
  H.Require(['krSym.access_proc']);
  H.Require(['krSym.access_range']);
  H.Require(['krSym.am_G']);
  H.Require(['krSym.am_STR']);
  H.Require(['krSym.am_aG']);
  H.Require(['pcGen.CODE.bblt.b877f3ee7b']);
  H.Require(['pcGen.STORAGE.NEW.pcSystem.NEW']);
  H.Require(['pcGenCmd.cnt']);
  H.Require(['pcGenCmd.code']);
  H.Require(['pcGenCmd.new_code']);
  H.Require(['pcGenDesig.cu']);
  H.Require(['pcGenDesig.inln']);
  H.Require(['pcGenDesig.inln_no']);
  H.Require(['pcGenDesig.mdls']);
  H.Require(['pcGenDesig.mdls_nm']);
  H.Require(['pcGenDesig.mdls_no']);
  H.Require(['pcGenDesig.mg']);
  H.Require(['pcGenDesig.mg_no']);
  H.Require(['pcGenDesig.new_mg']);
  H.Require(['pcGenDesig.new_mod']);
  H.Require(['pcGenDesig.new_proc']);
  H.Require(['pcGenDesig.new_ref']);
  H.Require(['pcGenDesig.new_rng']);
  H.Require(['pcGenDesig.new_str']);
  H.Require(['pcGenDesig.new_var']);
  H.Require(['pcGenDesig.prcs']);
  H.Require(['pcGenDesig.prcs_no']);
  H.Require(['pcGenDesig.rngs']);
  H.Require(['pcGenDesig.rngs_no']);
  H.Require(['pcGenDesig.scnt']);
  H.Require(['pcGenDesig.scode']);
  H.Require(['pcGenDesig.vars']);
  H.Require(['pcGenDesig.vars_no']);
  H.Require(['pcGenExpr.LAST']);
  H.Require(['pcGenExpr.do_flow']);
  H.Require(['pcGenExpr.error']);
  H.Require(['pcGenExpr.last_proc']);
  H.Require(['pcGenExpr.new']);
  H.Require(['pcGenExpr.nm_case']);
  H.Require(['pcGenExpr.nm_cond']);
  H.Require(['pcGenExpr.nm_goto']);
  H.Require(['pcGenExpr.node']);
  H.Require(['pcGenExpr.proc']);
  H.Require(['pcGenExpr.procs']);
  H.Require(['pcTab.const']);
  H.Require(['pcTab.error']);
  H.Require(['pcTab.gen_code']);
  H.Require(['pcTab.gen_def']);
  H.Require(['pcTab.get_code']);
  H.Require(['pcTab.get_name']);
  H.Require(['pcTab.ini_gen']);
  H.Require(['pcTab.module']);
  H.Require(['pcTab.proc_body']);
  H.Require(['pcTab.procedure']);
  H.Require(['pcTab.put_code']);
  H.Require(['pcTab.range']);
  H.Require(['pcTab.ref']);
  H.Require(['pcTab.var']);
  Result:=Main([]);
end;
end.
