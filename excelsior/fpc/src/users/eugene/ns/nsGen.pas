unit nsGen;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { nsGen }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    tmp114: ICell;
    tmp115: ICell;
    function p8(const A: array of ICell): ICell; { move }
    var
      v9: ICell;
      v10: ICell;
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v9:=A[0].V.Clone;
      v10:=A[1].V.Clone;
      v11:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p12(const A: array of ICell): ICell; { bblt }
    var
      v13: ICell;
      v14: ICell;
      v15: ICell;
      v16: ICell;
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v13:=A[0].V.Clone;
      v14:=A[1].V.Clone;
      v15:=A[2].V.Clone;
      v16:=A[3].V.Clone;
      v17:=A[4].V.Clone;
      Result:=H.Call('nsGen.CODE.bblt.b877f3ee7b',A);
    end;
    function p18(const A: array of ICell): ICell; { error }
    var
      v19: ICell;
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v19:=A[0].V.Clone;
      v20:=A[1];
      H.Call('pcTab.error',[Num(0),Num(0),v19,v20]);
      Builtin('HALT',[Num(1)]);
    end;
    function p21(const A: array of ICell): ICell; { copy }
    var
      v22: ICell;
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v22:=A[0];
      v23:=H.NewValue('nsExpr.node');
      if Bool(Bool(Bool(ArcBinary('#',v22,Scalar('ADDRESS')).V.Truth and v22.V.Deref.V.Field('mark').V.Truth).V.Truth and ArcBinary('<=',v22.V.Deref.V.Field('len'),Num(8)).V.Truth).V.Truth and ArcBinary('<',v22.V.Deref.V.Field('cnt'),Num(2)).V.Truth).V.Truth then begin
        Builtin('INC',[v22.V.Deref.V.Field('cnt')]);
        v23.V.Put(H.Call('nsExpr.new',[]));
        StoreValue(v23.V.Deref,v22.V.Deref);
        v22.V.Put(v23);
        StoreValue(v22.V.Deref.V.Field('mark'),Bool(False));
        StoreValue(v22.V.Deref.V.Field('next'),Scalar('ADDRESS'));
      end;
    end;
    function p24(const A: array of ICell): ICell; { move_jump }
    var
      v25: ICell;
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v25:=A[0];
      v26:=H.NewValue('nsExpr.node');
      v26.V.Put(v25);
      while True do begin
        ExCheckpoint;
        if Bool(Bool(ArcBinary('=',v25,Scalar('ADDRESS')).V.Truth or ArcBinary('>',v25.V.Deref.V.Field('len'),Num(0)).V.Truth).V.Truth or ArcBinary('#',v25.V.Deref.V.Field('md'),H.Lookup('nsGen.nm_goto')).V.Truth).V.Truth then begin
          Exit;
        end;
        v25.V.Put(v25.V.Deref.V.Field('true'));
        if ArcBinary('=',v26,v25).V.Truth then begin
          Exit;
        end;
      end;
    end;
    function p27(const A: array of ICell): ICell; { tie }
    var
      v28: ICell;
      v29: ICell;
      v30: ICell;
      tmp31: ICell;
      tmp32: Integer;
      tmp33: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v28:=A[0].V.Clone;
      v29:=H.NewValue('nsExpr.node');
      v30:=Scalar('INTEGER');
      if Bool(ArcBinary('=',v28,Scalar('ADDRESS')).V.Truth or v28.V.Deref.V.Field('mark').V.Truth).V.Truth then begin
        Exit;
      end;
      StoreValue(v28.V.Deref.V.Field('adr'),v5);
      Builtin('INC',[v5,ArcBinary('+',v28.V.Deref.V.Field('len'),v28.V.Deref.V.Field('tlen'))]);
      StoreValue(v3.V.Deref,v28);
      v3.V.Put(Builtin('ADR',[v28.V.Deref.V.Field('next')]));
      StoreValue(v28.V.Deref.V.Field('mark'),Bool(True));
      tmp31 := v28.V.Deref.V.Field('md').V.Clone;
      if Matches(tmp31,H.Lookup('nsGen.nm_call'),nil) or Matches(tmp31,H.Lookup('nsGen.nm_goto'),nil) then begin
        p24([v28.V.Deref.V.Field('true')]);
        p21([v28.V.Deref.V.Field('true')]);
        p27([v28.V.Deref.V.Field('true')]);
      end else
      if Matches(tmp31,H.Lookup('nsGen.nm_case'),nil) then begin
        p24([v28.V.Deref.V.Field('false')]);
        p27([v28.V.Deref.V.Field('false')]);
        v30.V.Put(Num(0));
        tmp32 := Builtin('HIGH',[v28.V.Deref.V.Field('alts')]).V.N;
        tmp33 := Num(1).V.N;
        while InLoop(v30,tmp32,tmp33) do begin
          ExCheckpoint;
          p24([v28.V.Deref.V.Field('alts').V.Item(v30.V.N)]);
          p27([v28.V.Deref.V.Field('alts').V.Item(v30.V.N)]);
          Advance(v30,tmp33);
        end;
      end else
      if Matches(tmp31,H.Lookup('nsGen.nm_cond'),nil) then begin
        p24([v28.V.Deref.V.Field('false')]);
        p24([v28.V.Deref.V.Field('true')]);
        if Bool(ArcBinary('#',v28.V.Deref.V.Field('false'),Scalar('ADDRESS')).V.Truth and ArcUnary('NOT',v28.V.Deref.V.Field('false').V.Deref.V.Field('mark')).V.Truth).V.Truth then begin
          p27([v28.V.Deref.V.Field('false')]);
          p27([v28.V.Deref.V.Field('true')]);
        end
        else
        if Bool(ArcBinary('#',v28.V.Deref.V.Field('true'),Scalar('ADDRESS')).V.Truth and ArcUnary('NOT',v28.V.Deref.V.Field('true').V.Deref.V.Field('mark')).V.Truth).V.Truth then begin
          p27([v28.V.Deref.V.Field('true')]);
          p27([v28.V.Deref.V.Field('false')]);
        end
        else begin
          p21([v28.V.Deref.V.Field('false')]);
          if Bool(ArcBinary('#',v28.V.Deref.V.Field('false'),Scalar('ADDRESS')).V.Truth and ArcUnary('NOT',v28.V.Deref.V.Field('false').V.Deref.V.Field('mark')).V.Truth).V.Truth then begin
            p27([v28.V.Deref.V.Field('false')]);
            p27([v28.V.Deref.V.Field('true')]);
          end
          else begin
            p21([v28.V.Deref.V.Field('true')]);
            p27([v28.V.Deref.V.Field('true')]);
            p27([v28.V.Deref.V.Field('false')]);
          end;
        end;
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p34(const A: array of ICell): ICell; { mark_flow }
    var
      v35: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      function p36(const A: array of ICell): ICell; { gen_jp }
      var
        v37: ICell;
        v38: ICell;
        v39: ICell;
        v40: ICell;
        v41: ICell;
        tmp42: ICell;
        tmp43: Integer;
        tmp44: Integer;
        tmp45: Integer;
        tmp46: Integer;
        tmp47: Integer;
        tmp48: Integer;
        tmp49: Integer;
        tmp50: Integer;
      begin
        Result:=nil;
        CheckCount(A,1);
        v37:=A[0].V.Clone;
        v38:=H.NewValue('nsExpr.node');
        v39:=Scalar('INTEGER');
        v40:=Scalar('INTEGER');
        v41:=Scalar('INTEGER');
        StoreValue(v37.V.Deref.V.Field('tpos'),H.Lookup('nsCmd.cnt'));
        tmp42 := v37.V.Deref.V.Field('md').V.Clone;
        if Matches(tmp42,H.Lookup('nsGen.nm_call'),nil) then begin
          v38.V.Put(v4.V.Item(v37.V.Deref.V.Field('proc').V.N));
          Builtin('ASSERT',[ArcBinary('#',v38,Scalar('ADDRESS'))]);
          if ArcBinary('#',H.Lookup('nsDesig.prcs').V.Item(v37.V.Deref.V.Field('proc').V.N).V.Field('mod'),Num(0)).V.Truth then begin
            Builtin('HALT',[Num(1)]);
          end
          else
          if ArcBinary('<=',H.Lookup('nsDesig.prcs').V.Item(v37.V.Deref.V.Field('proc').V.N).V.Field('lvl'),Num(1)).V.Truth then begin
            H.Call('nsCmd.spr',[v7,H.Lookup('nsCmd.MD'),Num(4)]);
            v39.V.Put(H.Lookup('nsCmd.cnt'));
            H.Call('nsCmd.put',[AddRange(Scalar('BITSET'),Num(1),nil)]);
            H.Call('nsCmd.disp',[ArcBinary('+',ArcBinary('-',ArcBinary('-',ArcBinary('-',v38.V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len')),v39),v37.V.Deref.V.Field('tpos'))]);
          end
          else begin
            H.Call('nsCmd.put',[AddRange(Scalar('BITSET'),Num(1),nil)]);
            H.Call('nsCmd.disp',[ArcBinary('-',ArcBinary('-',v38.V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len'))]);
          end;
          if Bool(ArcBinary('#',v37.V.Deref.V.Field('true'),Scalar('ADDRESS')).V.Truth and ArcBinary('#',v37.V.Deref.V.Field('next'),v37.V.Deref.V.Field('true')).V.Truth).V.Truth then begin
            v39.V.Put(H.Lookup('nsCmd.cnt'));
            H.Call('nsCmd.put',[AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),Num(5),nil),Num(6),nil),Num(7),nil)]);
            H.Call('nsCmd.disp',[ArcBinary('+',ArcBinary('-',ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('true').V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len')),v39),v37.V.Deref.V.Field('tpos'))]);
          end;
        end else
        if Matches(tmp42,H.Lookup('nsGen.nm_case'),nil) then begin
          v6.V.Field('rg_x').V.Put(v37.V.Deref.V.Field('proc'));
          v39.V.Put(ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('false').V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len')));
          v40.V.Put(Num(0));
          tmp43 := Builtin('HIGH',[v37.V.Deref.V.Field('alts')]).V.N;
          tmp44 := Num(1).V.N;
          while InLoop(v40,tmp43,tmp44) do begin
            ExCheckpoint;
            v41.V.Put(ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('alts').V.Item(v40.V.N).V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len')));
            if ArcBinary('>',v41,v39).V.Truth then begin
              v39.V.Put(v41);
            end;
            Advance(v40,tmp44);
          end;
          if Bool(ArcBinary('>=',v41,ArcUnary('-',Num(128))).V.Truth and ArcBinary('<=',v41,Num(127)).V.Truth).V.Truth then begin
            v6.V.Field('xm').V.Put(H.Lookup('nsSym.xm_b'));
            H.Call('nsCmd.case',[v6,Num(1)]);
            H.Call('nsCmd.put2',[ArcBinary('+',Builtin('HIGH',[v37.V.Deref.V.Field('ctbl')]),Num(1))]);
            v40.V.Put(Num(0));
            tmp45 := Builtin('HIGH',[v37.V.Deref.V.Field('ctbl')]).V.N;
            tmp46 := Num(1).V.N;
            while InLoop(v40,tmp45,tmp46) do begin
              ExCheckpoint;
              v41.V.Put(v37.V.Deref.V.Field('ctbl').V.Item(v40.V.N));
              if ArcBinary('<',v41,Num(0)).V.Truth then begin
                v39.V.Put(ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('false').V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len')));
              end
              else begin
                v39.V.Put(ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('alts').V.Item(v41.V.N).V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len')));
              end;
              H.Call('nsCmd.put',[v39]);
              Advance(v40,tmp46);
            end;
          end
          else
          if Bool(ArcBinary('>=',v41,ArcUnary('-',Num(32768))).V.Truth and ArcBinary('<=',v41,Num(32767)).V.Truth).V.Truth then begin
            v6.V.Field('xm').V.Put(H.Lookup('nsSym.xm_w'));
            H.Call('nsCmd.case',[v6,Num(2)]);
            H.Call('nsCmd.put2',[ArcBinary('+',Builtin('HIGH',[v37.V.Deref.V.Field('ctbl')]),Num(1))]);
            v40.V.Put(Num(0));
            tmp47 := Builtin('HIGH',[v37.V.Deref.V.Field('ctbl')]).V.N;
            tmp48 := Num(1).V.N;
            while InLoop(v40,tmp47,tmp48) do begin
              ExCheckpoint;
              v41.V.Put(v37.V.Deref.V.Field('ctbl').V.Item(v40.V.N));
              if ArcBinary('<',v41,Num(0)).V.Truth then begin
                v39.V.Put(ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('false').V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len')));
              end
              else begin
                v39.V.Put(ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('alts').V.Item(v41.V.N).V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len')));
              end;
              H.Call('nsCmd.put',[v39]);
              H.Call('nsCmd.put',[ArcBinary('>>',v39,Num(8))]);
              Advance(v40,tmp48);
            end;
          end
          else begin
            v6.V.Field('xm').V.Put(H.Lookup('nsSym.xm_d'));
            H.Call('nsCmd.case',[v6,Num(4)]);
            H.Call('nsCmd.put2',[ArcBinary('+',Builtin('HIGH',[v37.V.Deref.V.Field('ctbl')]),Num(1))]);
            v40.V.Put(Num(0));
            tmp49 := Builtin('HIGH',[v37.V.Deref.V.Field('ctbl')]).V.N;
            tmp50 := Num(1).V.N;
            while InLoop(v40,tmp49,tmp50) do begin
              ExCheckpoint;
              v41.V.Put(v37.V.Deref.V.Field('ctbl').V.Item(v40.V.N));
              if ArcBinary('<',v41,Num(0)).V.Truth then begin
                v39.V.Put(ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('false').V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len')));
              end
              else begin
                v39.V.Put(ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('alts').V.Item(v41.V.N).V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len')));
              end;
              H.Call('nsCmd.put',[v39]);
              H.Call('nsCmd.put',[ArcBinary('>>',v39,Num(8))]);
              H.Call('nsCmd.put',[ArcBinary('>>',v39,Num(16))]);
              H.Call('nsCmd.put',[ArcBinary('>>',v39,Num(24))]);
              Advance(v40,tmp50);
            end;
          end;
        end else
        if Matches(tmp42,H.Lookup('nsGen.nm_cond'),nil) then begin
          Builtin('ASSERT',[ArcBinary('#',v37.V.Deref.V.Field('true'),Scalar('ADDRESS'))]);
          Builtin('ASSERT',[ArcBinary('#',v37.V.Deref.V.Field('false'),Scalar('ADDRESS'))]);
          if ArcBinary('=',v37.V.Deref.V.Field('false'),v37.V.Deref.V.Field('next')).V.Truth then begin
            H.Call('nsCmd.put',[ArcBinary('+',AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),CastTo(Scalar('BITSET'),ArcBinary('<<',v37.V.Deref.V.Field('flag'),Num(4))))]);
            H.Call('nsCmd.disp',[ArcBinary('-',v37.V.Deref.V.Field('true').V.Deref.V.Field('adr'),ArcBinary('+',v37.V.Deref.V.Field('adr'),v37.V.Deref.V.Field('len')))]);
          end
          else
          if ArcBinary('=',v37.V.Deref.V.Field('true'),v37.V.Deref.V.Field('next')).V.Truth then begin
            H.Call('nsCmd.put',[ArcBinary('+',AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),ArcBinary('/',CastTo(Scalar('BITSET'),ArcBinary('<<',v37.V.Deref.V.Field('flag'),Num(4))),AddRange(Scalar('BITSET'),Num(4),nil)))]);
            H.Call('nsCmd.disp',[ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('false').V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len'))]);
          end
          else begin
            H.Call('nsCmd.put',[ArcBinary('+',AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),CastTo(Scalar('BITSET'),ArcBinary('<<',v37.V.Deref.V.Field('flag'),Num(4))))]);
            H.Call('nsCmd.disp',[ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('true').V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len'))]);
            v39.V.Put(ArcBinary('-',H.Lookup('nsCmd.cnt'),v37.V.Deref.V.Field('tpos')));
            H.Call('nsCmd.put',[AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),Num(5),nil),Num(6),nil),Num(7),nil)]);
            H.Call('nsCmd.disp',[ArcBinary('-',ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('false').V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len')),v39)]);
          end;
        end else
        if Matches(tmp42,H.Lookup('nsGen.nm_goto'),nil) then begin
          if Bool(ArcBinary('#',v37.V.Deref.V.Field('true'),Scalar('ADDRESS')).V.Truth and ArcBinary('#',v37.V.Deref.V.Field('next'),v37.V.Deref.V.Field('true')).V.Truth).V.Truth then begin
            H.Call('nsCmd.put',[AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),Num(5),nil),Num(6),nil),Num(7),nil)]);
            H.Call('nsCmd.disp',[ArcBinary('-',ArcBinary('-',v37.V.Deref.V.Field('true').V.Deref.V.Field('adr'),v37.V.Deref.V.Field('adr')),v37.V.Deref.V.Field('len'))]);
          end;
        end else
        raise EMxFault.Create('CASE range');
        Exit(ArcBinary('-',H.Lookup('nsCmd.cnt'),v37.V.Deref.V.Field('tpos')).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v35:=A[0].V.Clone;
      v51:=Scalar('INTEGER');
      v52:=H.NewValue('nsExpr.node');
      v53:=H.NewValue('nsExpr.node');
      v54:=Scalar('INTEGER');
      v55:=Scalar('INTEGER');
      v55.V.Put(H.Lookup('nsCmd.cnt'));
      repeat
        ExCheckpoint;
        v51.V.Put(Num(0));
        v52.V.Put(v35);
        H.Lookup('nsCmd.cnt').V.Put(v55);
        while ArcBinary('#',v52,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('#',v52.V.Deref.V.Field('next'),Scalar('ADDRESS')).V.Truth then begin
            Builtin('ASSERT',[ArcBinary('=',v52.V.Deref.V.Field('next').V.Deref.V.Field('adr'),ArcBinary('+',ArcBinary('+',v52.V.Deref.V.Field('adr'),v52.V.Deref.V.Field('len')),v52.V.Deref.V.Field('tlen')))]);
          end;
          v54.V.Put(ArcBinary('-',p36([v52]),v52.V.Deref.V.Field('tlen')));
          if ArcBinary('#',v54,Num(0)).V.Truth then begin
            v53.V.Put(v52.V.Deref.V.Field('next'));
            while ArcBinary('#',v53,Scalar('ADDRESS')).V.Truth do begin
              ExCheckpoint;
              Builtin('INC',[v53.V.Deref.V.Field('adr'),v54]);
              v53.V.Put(v53.V.Deref.V.Field('next'));
            end;
            Builtin('INC',[v51]);
            Builtin('INC',[v5,v54]);
            Builtin('INC',[v52.V.Deref.V.Field('tlen'),v54]);
          end;
          v52.V.Put(v52.V.Deref.V.Field('next'));
        end;
      until ArcBinary('=',v51,Num(0)).V.Truth;
    end;
    function p56(const A: array of ICell): ICell; { put_code }
    var
      v57: ICell;
      v58: ICell;
      v59: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      tmp67: ICell;
      tmp68: Integer;
      tmp69: Integer;
      function p60(const A: array of ICell): ICell; { import_val }
      var
        v61: ICell;
        tmp62: ICell;
        tmp63: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v61:=A[0];
        tmp62:=v61;
        tmp63 := ArcField(H,[tmp62],'am','nsGen.am').V.Clone;
        if Matches(tmp63,H.Lookup('nsSym.am_aSB'),nil) then begin
          ArcField(H,[tmp62],'level','nsGen.level').V.Put(v58.V.Deref.V.Field('adr'));
        end else
        if Matches(tmp63,H.Lookup('nsSym.am_aSBimm'),nil) then begin
          ArcField(H,[tmp62],'level','nsGen.level').V.Put(v58.V.Deref.V.Field('adr'));
        end else
        if Matches(tmp63,H.Lookup('nsSym.am_aaSB'),nil) then begin
          ArcField(H,[tmp62],'level','nsGen.level').V.Put(v58.V.Deref.V.Field('adr'));
        end else
        begin
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v57:=A[0].V.Clone;
      v58:=A[1].V.Clone;
      v59:=A[2].V.Clone;
      v64:=Scalar('ADDRESS');
      v65:=Scalar('ADDRESS');
      v66:=Scalar('INTEGER');
      if ArcBinary('=',v57,Scalar('ADDRESS')).V.Truth then begin
        Builtin('ASSERT',[ArcBinary('>',H.Lookup('nsDesig.mdls_no'),Num(0))]);
        Builtin('ASSERT',[ArcBinary('>=',Builtin('SIZE',[v59]),Builtin('SIZE',[H.Lookup('nsSym.access_cu')]))]);
        p8([Builtin('ADR',[H.Lookup('nsDesig.cu')]),Builtin('ADR',[v59]),Builtin('SIZE',[H.Lookup('nsDesig.cu')])]);
        v64.V.Put(ArcBinary('+',Builtin('ADR',[v59]),Builtin('SIZE',[H.Lookup('nsSym.access_cu')])));
        v66.V.Put(H.Call('nsDesig.new_str',[H.Lookup('nsDesig.cu').V.Field('str_sz')]));
        v65.V.Put(Builtin('ADR',[H.Lookup('nsDesig.scode').V.Item(v66.V.N)]));
        p8([v65,v64,H.Lookup('nsDesig.cu').V.Field('str_sz')]);
        Builtin('INC',[v64,H.Lookup('nsDesig.cu').V.Field('str_sz')]);
        v65.V.Put(Builtin('ADR',[H.Lookup('nsCmd.code')]));
        Builtin('ASSERT',[ArcBinary('=',H.Call('nsCmd.new_code',[H.Lookup('nsDesig.cu').V.Field('ini_sz')]),Num(0))]);
        p8([v65,v64,ArcBinary('DIV',ArcBinary('+',H.Lookup('nsDesig.cu').V.Field('ini_sz'),Num(3)),Num(4))]);
        Builtin('INC',[v64,ArcBinary('DIV',ArcBinary('+',H.Lookup('nsDesig.cu').V.Field('ini_sz'),Num(3)),Num(4))]);
        v66.V.Put(H.Call('nsDesig.new_mg',[H.Lookup('nsDesig.cu').V.Field('mg_sz')]));
        v65.V.Put(Builtin('ADR',[H.Lookup('nsDesig.mg').V.Item(v66.V.N)]));
        p8([v65,v64,ArcBinary('*',H.Lookup('nsDesig.cu').V.Field('mg_sz'),Builtin('SIZE',[H.Lookup('nsDesig.mg').V.Item(Num(0).V.N)]))]);
        Exit;
      end;
      if ArcBinary('=',v58,Scalar('ADDRESS')).V.Truth then begin
        p18([TextValue(#109#111#100#117#108#101#61#78#73#76),SequenceOf([])]);
      end;
      tmp67 := v57.V.Deref.V.Field('md').V.Clone;
      if Matches(tmp67,H.Lookup('pcTab.var'),nil) or Matches(tmp67,H.Lookup('pcTab.const'),nil) then begin
        Builtin('ASSERT',[ArcBinary('=',Builtin('SIZE',[v59]),Builtin('SIZE',[H.Lookup('nsSym.access')]))]);
        StoreValue(v57.V.Deref.V.Field('adr'),H.Call('nsDesig.new_var',[]));
        p8([Builtin('ADR',[H.Lookup('nsDesig.vars').V.Item(v57.V.Deref.V.Field('adr').V.N)]),Builtin('ADR',[v59]),Builtin('SIZE',[H.Lookup('nsSym.access')])]);
        p60([H.Lookup('nsDesig.vars').V.Item(v57.V.Deref.V.Field('adr').V.N)]);
      end else
      if Matches(tmp67,H.Lookup('pcTab.range'),nil) or Matches(tmp67,H.Lookup('pcTab.subtype'),nil) or Matches(tmp67,H.Lookup('pcTab.set'),nil) or Matches(tmp67,H.Lookup('pcTab.enumeration'),nil) or Matches(tmp67,H.Lookup('pcTab.array'),nil) or Matches(tmp67,H.Lookup('pcTab.packed_array'),nil) then begin
        StoreValue(v57.V.Deref.V.Field('adr'),H.Call('nsDesig.new_rng',[]));
        p8([Builtin('ADR',[H.Lookup('nsDesig.rngs').V.Item(v57.V.Deref.V.Field('adr').V.N)]),Builtin('ADR',[v59]),Builtin('SIZE',[v59])]);
        p60([H.Lookup('nsDesig.rngs').V.Item(v57.V.Deref.V.Field('adr').V.N).V.Field('l')]);
        p60([H.Lookup('nsDesig.rngs').V.Item(v57.V.Deref.V.Field('adr').V.N).V.Field('r')]);
      end else
      if Matches(tmp67,H.Lookup('pcTab.procedure'),nil) then begin
        Builtin('ASSERT',[ArcBinary('=',Builtin('SIZE',[v59]),Builtin('SIZE',[H.Lookup('nsSym.access_proc')]))]);
        StoreValue(v57.V.Deref.V.Field('adr'),H.Call('nsDesig.new_proc',[]));
        p8([Builtin('ADR',[H.Lookup('nsDesig.prcs').V.Item(v57.V.Deref.V.Field('adr').V.N)]),Builtin('ADR',[v59]),Builtin('SIZE',[v59])]);
        StoreValue(H.Lookup('nsDesig.prcs').V.Item(v57.V.Deref.V.Field('adr').V.N).V.Field('mod'),v58.V.Deref.V.Field('adr'));
      end else
      if Matches(tmp67,H.Lookup('pcTab.module'),nil) then begin
        if ArcBinary('=',v57.V.Deref.V.Field('nm'),v58.V.Deref.V.Field('nm')).V.Truth then begin
          if ArcBinary('=',H.Lookup('nsDesig.mdls_no'),Num(0)).V.Truth then begin
            StoreValue(v57.V.Deref.V.Field('adr'),H.Call('nsDesig.new_mod',[]));
          end;
          StoreValue(v57.V.Deref.V.Field('adr'),Num(0));
        end
        else begin
          v66.V.Put(Num(1));
          tmp68 := ArcBinary('-',H.Lookup('nsDesig.mdls_no'),Num(1)).V.N;
          tmp69 := Num(1).V.N;
          while InLoop(v66,tmp68,tmp69) do begin
            ExCheckpoint;
            if ArcBinary('=',H.Lookup('nsDesig.mdls_nm').V.Item(v66.V.N),v57.V.Deref.V.Field('nm')).V.Truth then begin
              StoreValue(v57.V.Deref.V.Field('adr'),v66);
              Exit;
            end;
            Advance(v66,tmp69);
          end;
          StoreValue(v57.V.Deref.V.Field('adr'),H.Call('nsDesig.new_mod',[]));
          if ArcBinary('=',v57.V.Deref.V.Field('adr'),Num(0)).V.Truth then begin
            StoreValue(v57.V.Deref.V.Field('adr'),H.Call('nsDesig.new_mod',[]));
          end;
        end;
        p8([Builtin('ADR',[H.Lookup('nsDesig.mdls').V.Item(v57.V.Deref.V.Field('adr').V.N)]),Builtin('ADR',[v59]),Builtin('SIZE',[H.Lookup('nsSym.access_import')])]);
        StoreValue(H.Lookup('nsDesig.mdls_nm').V.Item(v57.V.Deref.V.Field('adr').V.N),v57.V.Deref.V.Field('nm'));
        StoreValue(H.Lookup('nsDesig.mdls').V.Item(v57.V.Deref.V.Field('adr').V.N).V.Field('offset'),v57.V.Deref.V.Field('adr'));
      end else
      begin
        p18([TextValue(#105#109#112#111#114#116#32#111#98#106#101#99#116#44#32#105#108#108#101#103#97#108#32#109#111#100#101),SequenceOf([])]);
      end;
    end;
    function p70(const A: array of ICell): ICell; { get_code }
    var
      v71: ICell;
      v72: ICell;
      v73: ICell;
      v74: ICell;
      v75: ICell;
      v76: ICell;
      v77: ICell;
      tmp78: ICell;
      tmp79: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v71:=A[0].V.Clone;
      v72:=A[1];
      v73:=Scalar('ADDRESS');
      v74:=Scalar('ADDRESS');
      v75:=Scalar('INTEGER');
      v76:=Scalar('INTEGER');
      v77:=Scalar('INTEGER');
      if ArcBinary('=',v71,Scalar('ADDRESS')).V.Truth then begin
        tmp78:=H.Lookup('nsDesig.cu');
        ArcField(H,[tmp78],'str_sz','nsGen.str_sz').V.Put(H.Lookup('nsDesig.scnt'));
        v76.V.Put(ArcField(H,[tmp78],'ini_sz','nsGen.ini_sz'));
        ArcField(H,[tmp78],'ini_sz','nsGen.ini_sz').V.Put(v5);
        ArcField(H,[tmp78],'mg_sz','nsGen.mg_sz').V.Put(H.Lookup('nsDesig.mg_no'));
        v75.V.Put(ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcField(H,[tmp78],'str_sz','nsGen.str_sz'),ArcBinary('DIV',ArcBinary('+',ArcField(H,[tmp78],'ini_sz','nsGen.ini_sz'),Num(3)),Num(4))),ArcBinary('*',ArcField(H,[tmp78],'mg_sz','nsGen.mg_sz'),Builtin('SIZE',[H.Lookup('nsDesig.mg').V.Item(Num(0).V.N)]))),Builtin('SIZE',[H.Lookup('nsSym.access_cu')])));
        if H.Lookup('nsStat.LAST').V.Truth then begin
          v72.V.Field('ADR').V.Put(Builtin('ADR',[H.Lookup('nsDesig.cu')]));
          v72.V.Field('HIGH').V.Put(ArcBinary('-',Builtin('BYTES',[H.Lookup('nsSym.access_cu')]),Num(1)));
        end
        else begin
          H.Call('nsGen.STORAGE.NEW.pcSystem.NEW',[v72,ArcBinary('*',v75,Num(4))]);
          p8([Builtin('ADR',[v72]),Builtin('ADR',[H.Lookup('nsDesig.cu')]),Builtin('SIZE',[H.Lookup('nsSym.access_cu')])]);
          v73.V.Put(ArcBinary('+',Builtin('ADR',[v72]),Builtin('SIZE',[H.Lookup('nsSym.access_cu')])));
          p8([v73,Builtin('ADR',[H.Lookup('nsDesig.scode')]),H.Lookup('nsDesig.cu').V.Field('str_sz')]);
          Builtin('INC',[v73,H.Lookup('nsDesig.cu').V.Field('str_sz')]);
          v77.V.Put(Num(0));
          p12([v73,ArcBinary('*',v77,Num(8)),Builtin('ADR',[H.Lookup('nsCmd.code')]),Num(0),ArcBinary('*',v76,Num(8))]);
          Builtin('INC',[v77,v76]);
          while ArcBinary('#',v2,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            p12([v73,ArcBinary('*',v77,Num(8)),Builtin('ADR',[H.Lookup('nsCmd.code')]),ArcBinary('*',v2.V.Deref.V.Field('pos'),Num(8)),ArcBinary('*',v2.V.Deref.V.Field('len'),Num(8))]);
            Builtin('INC',[v77,v2.V.Deref.V.Field('len')]);
            p12([v73,ArcBinary('*',v77,Num(8)),Builtin('ADR',[H.Lookup('nsCmd.code')]),ArcBinary('*',v2.V.Deref.V.Field('tpos'),Num(8)),ArcBinary('*',v2.V.Deref.V.Field('tlen'),Num(8))]);
            Builtin('INC',[v77,v2.V.Deref.V.Field('tlen')]);
            v2.V.Put(v2.V.Deref.V.Field('next'));
          end;
          Builtin('ASSERT',[ArcBinary('=',v77,H.Lookup('nsDesig.cu').V.Field('ini_sz'))]);
          Builtin('INC',[v73,ArcBinary('DIV',ArcBinary('+',H.Lookup('nsDesig.cu').V.Field('ini_sz'),Num(3)),Num(4))]);
          p8([v73,Builtin('ADR',[H.Lookup('nsDesig.mg')]),ArcBinary('*',H.Lookup('nsDesig.cu').V.Field('mg_sz'),Builtin('SIZE',[H.Lookup('nsDesig.mg').V.Item(Num(0).V.N)]))]);
        end;
        Exit;
      end;
      tmp79 := v71.V.Deref.V.Field('md').V.Clone;
      if Matches(tmp79,H.Lookup('pcTab.var'),nil) or Matches(tmp79,H.Lookup('pcTab.const'),nil) then begin
        v72.V.Field('ADR').V.Put(Builtin('ADR',[H.Lookup('nsDesig.vars').V.Item(v71.V.Deref.V.Field('adr').V.N)]));
        v72.V.Field('HIGH').V.Put(ArcBinary('-',Builtin('BYTES',[H.Lookup('nsSym.access')]),Num(1)));
      end else
      if Matches(tmp79,H.Lookup('pcTab.range'),nil) or Matches(tmp79,H.Lookup('pcTab.subtype'),nil) or Matches(tmp79,H.Lookup('pcTab.set'),nil) or Matches(tmp79,H.Lookup('pcTab.enumeration'),nil) or Matches(tmp79,H.Lookup('pcTab.array'),nil) or Matches(tmp79,H.Lookup('pcTab.packed_array'),nil) then begin
        v72.V.Field('ADR').V.Put(Builtin('ADR',[H.Lookup('nsDesig.rngs').V.Item(v71.V.Deref.V.Field('adr').V.N)]));
        v72.V.Field('HIGH').V.Put(ArcBinary('-',Builtin('BYTES',[H.Lookup('nsSym.access_range')]),Num(1)));
      end else
      if Matches(tmp79,H.Lookup('pcTab.procedure'),nil) then begin
        v72.V.Field('ADR').V.Put(Builtin('ADR',[H.Lookup('nsDesig.prcs').V.Item(v71.V.Deref.V.Field('adr').V.N)]));
        v72.V.Field('HIGH').V.Put(ArcBinary('-',Builtin('BYTES',[H.Lookup('nsSym.access_proc')]),Num(1)));
      end else
      if Matches(tmp79,H.Lookup('pcTab.module'),nil) then begin
        StoreValue(H.Lookup('nsDesig.mdls').V.Item(v71.V.Deref.V.Field('adr').V.N).V.Field('offset'),v71.V.Deref.V.Field('adr'));
        v72.V.Field('ADR').V.Put(Builtin('ADR',[H.Lookup('nsDesig.mdls').V.Item(v71.V.Deref.V.Field('adr').V.N)]));
        v72.V.Field('HIGH').V.Put(ArcBinary('-',Builtin('BYTES',[H.Lookup('nsSym.access_import')]),Num(1)));
      end else
      begin
        p18([TextValue(#101#120#112#111#114#116#32#111#98#106#101#99#116#44#32#105#108#108#101#103#97#108#32#109#111#100#101#32#37#100),SequenceOf([v71.V.Deref.V.Field('md')])]);
      end;
    end;
    function p80(const A: array of ICell): ICell; { make_info }
    var
      v81: ICell;
      v82: ICell;
      v83: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v81:=A[0].V.Clone;
      v82:=A[1].V.Clone;
      v83:=A[2];
      v1.V.Field('version').V.Put(Num(258));
      v1.V.Field('def_time').V.Put(v81);
      v1.V.Field('glob_size').V.Put(ArcBinary('*',H.Lookup('nsDesig.scnt'),Num(4)));
      v1.V.Field('code_size').V.Put(v5);
      v1.V.Field('min_stack').V.Put(Num(0));
      v1.V.Field('add_stack').V.Put(Num(0));
      v1.V.Field('no_exts').V.Put(H.Lookup('nsDesig.mdls_no'));
      v1.V.Field('no_mg').V.Put(H.Lookup('nsDesig.mg_no'));
      v1.V.Field('reserv_09').V.Put(Num(0));
      v1.V.Field('reserv_0A').V.Put(Num(0));
      v1.V.Field('reserv_0B').V.Put(Num(0));
      v1.V.Field('reserv_0C').V.Put(Num(0));
      v1.V.Field('reserv_0D').V.Put(Num(0));
      v1.V.Field('reserv_0E').V.Put(Num(0));
      v1.V.Field('reserv_0F').V.Put(Num(0));
      v83.V.Put(ArcBinary('DIV',ArcBinary('+',v1.V.Field('code_size'),Num(3)),Num(4)));
    end;
    function p84(const A: array of ICell): ICell; { write_code_file }
    var
      v86: ICell;
      v87: ICell;
      v88: ICell;
      v89: ICell;
      v90: ICell;
      tmp91: Integer;
      tmp92: Integer;
      function p85(const A: array of ICell): ICell; { io_chk }
      begin
        Result:=nil;
        CheckCount(A,0);
        if H.Lookup('BIO.done').V.Truth then begin
          Exit;
        end;
        p18([TextValue(#73#47#79#32#101#114#114#111#114#44#32#37#115),SequenceOf([H.Lookup('BIO.ename')])]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v86:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v87:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v88:=H.NewValue('BIO.FILE');
      v89:=Scalar('INTEGER');
      v90:=Scalar('INTEGER');
      H.Call('pcTab.get_name',[H.Lookup('nsDesig.mdls_nm').V.Item(Num(0).V.N),v86]);
      v89.V.Put(Num(0));
      while Bool(ArcBinary('<',v89,ArcBinary('-',Builtin('HIGH',[v86]),Num(4))).V.Truth and ArcBinary('#',v86.V.Item(v89.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v89]);
      end;
      v86.V.Item(v89.V.N).V.Put(TextValue(#46));
      Builtin('INC',[v89]);
      v86.V.Item(v89.V.N).V.Put(TextValue(#111));
      Builtin('INC',[v89]);
      v86.V.Item(v89.V.N).V.Put(TextValue(#98));
      Builtin('INC',[v89]);
      v86.V.Item(v89.V.N).V.Put(TextValue(#106));
      Builtin('INC',[v89]);
      repeat
        ExCheckpoint;
        v86.V.Item(v89.V.N).V.Put(Character(0));
        Builtin('INC',[v89]);
      until ArcBinary('>',v89,Builtin('HIGH',[v86])).V.Truth;
      H.Call('BIO.create',[v88,v86,TextValue(#104#119),ArcBinary('+',ArcBinary('+',Builtin('BYTES',[v1]),v1.V.Field('code_size')),v1.V.Field('glob_size'))]);
      p85([]);
      H.Call('BIO.buffers',[v88,Num(1),Num(4096)]);
      p85([]);
      H.Call('BIO.write',[v88,Builtin('ADR',[v1]),Builtin('BYTES',[v1])]);
      p85([]);
      H.Call('BIO.write',[v88,Builtin('ADR',[H.Lookup('nsDesig.scode')]),v1.V.Field('glob_size')]);
      p85([]);
      H.Call('BIO.write',[v88,Builtin('ADR',[H.Lookup('nsCmd.code')]),H.Lookup('nsDesig.cu').V.Field('ini_sz')]);
      p85([]);
      while ArcBinary('#',v2,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        Builtin('ASSERT',[ArcBinary('>=',v2.V.Deref.V.Field('len'),Num(0))]);
        Builtin('ASSERT',[ArcBinary('>=',v2.V.Deref.V.Field('tlen'),Num(0))]);
        H.Call('BIO.fwrite',[v88,Builtin('ADR',[H.Lookup('nsCmd.code')]),v2.V.Deref.V.Field('pos'),v2.V.Deref.V.Field('len')]);
        p85([]);
        H.Call('BIO.fwrite',[v88,Builtin('ADR',[H.Lookup('nsCmd.code')]),v2.V.Deref.V.Field('tpos'),v2.V.Deref.V.Field('tlen')]);
        p85([]);
        v2.V.Put(v2.V.Deref.V.Field('next'));
      end;
      H.Call('BIO.write',[v88,Builtin('ADR',[H.Lookup('nsDesig.mg').V.Item(Num(0).V.N)]),ArcBinary('*',v1.V.Field('no_mg'),Builtin('BYTES',[H.Lookup('nsDesig.mg').V.Item(Num(0).V.N)]))]);
      p85([]);
      v90.V.Put(ArcBinary('-',H.Lookup('nsDesig.mdls_no'),Num(1)));
      tmp91 := Num(1).V.N;
      tmp92 := ArcUnary('-',Num(1)).V.N;
      while InLoop(v90,tmp91,tmp92) do begin
        ExCheckpoint;
        H.Call('BIO.write',[v88,Builtin('ADR',[H.Lookup('nsDesig.mdls').V.Item(v90.V.N).V.Field('def_time')]),Num(4)]);
        p85([]);
        H.Call('pcTab.get_name',[H.Lookup('nsDesig.mdls_nm').V.Item(v90.V.N),v87]);
        v89.V.Put(Num(0));
        while Bool(ArcBinary('<',v89,Builtin('HIGH',[v87])).V.Truth and ArcBinary('#',v87.V.Item(v89.V.N),Character(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v89]);
        end;
        repeat
          ExCheckpoint;
          v87.V.Item(v89.V.N).V.Put(Character(0));
          Builtin('INC',[v89]);
        until ArcBinary('=',ArcBinary('MOD',v89,Num(4)),Num(0)).V.Truth;
        H.Call('BIO.write',[v88,Builtin('ADR',[v87]),v89]);
        p85([]);
        Advance(v90,tmp92);
      end;
      H.Call('BIO.close',[v88]);
      p85([]);
    end;
    function p93(const A: array of ICell): ICell; { enter_host_module }
    var
      v94: ICell;
      v95: ICell;
      v96: ICell;
      v97: ICell;
      v98: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v94:=A[0].V.Clone;
      v95:=A[1].V.Clone;
      v96:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v97:=Scalar('INTEGER');
      v98:=Scalar('INTEGER');
      Builtin('ASSERT',[Bool(ArcBinary('#',v94,Scalar('ADDRESS')).V.Truth and ArcBinary('=',v94.V.Deref.V.Field('md'),H.Lookup('pcTab.module')).V.Truth)]);
      if ArcBinary('=',H.Lookup('nsDesig.mdls_no'),Num(0)).V.Truth then begin
        StoreValue(v94.V.Deref.V.Field('adr'),H.Call('nsDesig.new_mod',[]));
      end
      else begin
        StoreValue(v94.V.Deref.V.Field('adr'),Num(0));
      end;
      if ArcBinary('<',H.Lookup('nsDesig.mdls_nm').V.Item(Num(0).V.N),Num(0)).V.Truth then begin
        H.Lookup('nsDesig.mdls_nm').V.Item(Num(0).V.N).V.Put(v94.V.Deref.V.Field('nm'));
        H.Lookup('nsDesig.mdls').V.Item(Num(0).V.N).V.Field('def_time').V.Put(v95);
        H.Lookup('nsDesig.cu').V.Field('prc_sz').V.Put(Num(1));
        H.Lookup('nsDesig.cu').V.Field('ini_sz').V.Put(Num(0));
        H.Lookup('nsDesig.cu').V.Field('glo_sz').V.Put(Num(0));
        H.Lookup('nsDesig.cu').V.Field('mg_sz').V.Put(Num(0));
      end
      else
      if ArcBinary('#',H.Lookup('nsDesig.mdls_nm').V.Item(Num(0).V.N),v94.V.Deref.V.Field('nm')).V.Truth then begin
        p18([TextValue(#105#108#108#101#103#97#108#32#110#97#109#101),SequenceOf([])]);
      end;
      H.Call('nsGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('nsDesig.proc')]);
      StoreValue(H.Lookup('nsDesig.proc').V.Deref.V.Field('md'),H.Lookup('pcTab.proc_body'));
      StoreValue(H.Lookup('nsDesig.proc').V.Deref.V.Field('dw'),v94.V.Deref.V.Field('dw'));
      StoreValue(H.Lookup('nsDesig.proc').V.Deref.V.Field('l'),v94);
      StoreValue(H.Lookup('nsDesig.proc').V.Deref.V.Field('r'),Scalar('ADDRESS'));
      StoreValue(H.Lookup('nsDesig.proc').V.Deref.V.Field('nxt'),Scalar('ADDRESS'));
      StoreValue(H.Lookup('nsDesig.proc').V.Deref.V.Field('adr'),Num(0));
      H.Lookup('nsStat.last_proc').V.Put(H.Lookup('nsDesig.proc'));
      H.Lookup('nsStat.procs').V.Put(H.Lookup('nsDesig.proc'));
    end;
    function p99(const A: array of ICell): ICell; { gen_code }
    var
      v100: ICell;
      v101: ICell;
      v102: ICell;
      v103: ICell;
      v104: ICell;
      v105: ICell;
      v106: ICell;
      tmp107: Integer;
      tmp108: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v100:=A[0].V.Clone;
      v101:=A[1].V.Clone;
      v102:=A[2].V.Clone;
      v103:=A[3];
      v104:=H.NewValue('nsExpr.node');
      v105:=H.NewValue('nsExpr.node');
      v106:=Scalar('INTEGER');
      v106.V.Put(Num(0));
      tmp107 := Builtin('HIGH',[v4]).V.N;
      tmp108 := Num(1).V.N;
      while InLoop(v106,tmp107,tmp108) do begin
        ExCheckpoint;
        v4.V.Item(v106.V.N).V.Put(Scalar('ADDRESS'));
        Advance(v106,tmp108);
      end;
      H.Lookup('nsStat.LAST').V.Put(Bool(True));
      p93([v100,v101]);
      v5.V.Put(H.Lookup('nsCmd.cnt'));
      v104.V.Put(Scalar('ADDRESS'));
      v3.V.Put(Builtin('ADR',[v104]));
      while ArcBinary('#',H.Lookup('nsDesig.proc'),Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        StoreValue(v3.V.Deref,H.Call('nsStat.do_flow',[]));
        StoreValue(v4.V.Item(H.Lookup('nsDesig.proc').V.Deref.V.Field('l').V.Deref.V.Field('adr').V.N),v3.V.Deref);
        v3.V.Put(Builtin('ADR',[v3.V.Deref.V.Deref.V.Field('next')]));
        H.Lookup('nsDesig.proc').V.Put(H.Lookup('nsDesig.proc').V.Deref.V.Field('r'));
      end;
      v2.V.Put(Scalar('ADDRESS'));
      v3.V.Put(Builtin('ADR',[v2]));
      while ArcBinary('#',v104,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        v105.V.Put(v104.V.Deref.V.Field('next'));
        StoreValue(v104.V.Deref.V.Field('next'),Scalar('ADDRESS'));
        p27([v104]);
        v104.V.Put(v105);
      end;
      p34([v2]);
      p80([v101,v102,v103]);
      p84([]);
    end;
    function p109(const A: array of ICell): ICell; { gen_def }
    var
      v110: ICell;
      v111: ICell;
      v112: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v110:=A[0].V.Clone;
      v111:=A[1].V.Clone;
      v112:=H.NewValue('nsExpr.node');
      p93([v110,v111]);
      v112.V.Put(H.Call('nsStat.do_flow',[]));
      if ArcBinary('#',H.Lookup('nsDesig.proc').V.Deref.V.Field('r'),Scalar('ADDRESS')).V.Truth then begin
        p18([TextValue(#112#114#111#99#95#98#111#100#121#32#105#110#32#100#101#102#105#110#105#116#105#111#110#32#45#32#117#110#114#101#97#108#105#122#101#100),SequenceOf([])]);
      end;
      v2.V.Put(Scalar('ADDRESS'));
      v3.V.Put(Builtin('ADR',[v2]));
      v5.V.Put(H.Lookup('nsDesig.cu').V.Field('ini_sz'));
      p27([v112]);
      p34([v112]);
    end;
    function p113(const A: array of ICell): ICell; { ini }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('nsDesig.vars_no').V.Put(Num(0));
      H.Call('nsGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('nsDesig.vars'),Num(20)]);
      H.Lookup('nsDesig.prcs_no').V.Put(Num(0));
      H.Call('nsGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('nsDesig.prcs'),Num(20)]);
      H.Lookup('nsDesig.mdls_no').V.Put(Num(0));
      H.Call('nsGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('nsDesig.mdls'),Num(10)]);
      H.Call('nsGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('nsDesig.mdls_nm'),Num(10)]);
      H.Lookup('nsDesig.rngs_no').V.Put(Num(0));
      H.Call('nsGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('nsDesig.rngs'),Num(20)]);
      H.Lookup('nsDesig.scnt').V.Put(Num(0));
      H.Call('nsGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('nsDesig.scode'),Num(100)]);
      H.Lookup('nsDesig.mg_no').V.Put(Num(0));
      H.Call('nsGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('nsDesig.mg'),Num(10)]);
      H.Lookup('nsDesig.inln_no').V.Put(Num(0));
      H.Call('nsGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('nsDesig.inln'),Num(10)]);
      H.Lookup('nsCmd.cnt').V.Put(Num(0));
      H.Call('nsGen.STORAGE.NEW.pcSystem.NEW',[H.Lookup('nsCmd.code'),Num(1000)]);
      H.Lookup('nsStat.LAST').V.Put(Bool(False));
      H.Lookup('pcTab.gen_code').V.Put(Callback(@p99));
      H.Lookup('pcTab.gen_def').V.Put(Callback(@p109));
      H.Lookup('pcTab.get_code').V.Put(Callback(@p70));
      H.Lookup('pcTab.put_code').V.Put(Callback(@p56));
    end;
  begin
    Result:=nil;
    v1:=ArcRecord(['version','def_time','imp_time','glob_size','code_size','min_stack','add_stack','no_exts','no_mg','reserv_09','reserv_0A','reserv_0B','reserv_0C','reserv_0D','reserv_0E','reserv_0F'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
    v2:=H.NewValue('nsExpr.node');
    v3:=Scalar('ADDRESS');
    v4:=ArcVector(Num(0),Num(255),H.NewValue('nsExpr.node'));
    v5:=Scalar('INTEGER');
    v6:=H.NewValue('nsSym.access');
    v7:=H.NewValue('nsSym.access');
    H.Lookup('pcTab.ini_gen').V.Put(Callback(@p113));
    tmp114:=v6;
    ArcField(H,[tmp114],'am','nsGen.am').V.Put(H.Lookup('nsSym.am_aPC'));
    ArcField(H,[tmp114],'xm','nsGen.xm').V.Put(H.Lookup('nsSym.xm_b'));
    ArcField(H,[tmp114],'rg','nsGen.rg').V.Put(Num(0));
    ArcField(H,[tmp114],'rg_x','nsGen.rg_x').V.Put(Num(0));
    ArcField(H,[tmp114],'n','nsGen.n').V.Put(Num(0));
    ArcField(H,[tmp114],'disp','nsGen.disp').V.Put(Num(6));
    ArcField(H,[tmp114],'level','nsGen.level').V.Put(Num(0));
    tmp115:=v7;
    ArcField(H,[tmp115],'am','nsGen.am').V.Put(H.Lookup('nsSym.am_TOS'));
    ArcField(H,[tmp115],'xm','nsGen.xm').V.Put(H.Lookup('nsSym.xm_off'));
    ArcField(H,[tmp115],'rg','nsGen.rg').V.Put(Num(0));
    ArcField(H,[tmp115],'rg_x','nsGen.rg_x').V.Put(Num(0));
    ArcField(H,[tmp115],'n','nsGen.n').V.Put(Num(0));
    ArcField(H,[tmp115],'disp','nsGen.disp').V.Put(Num(0));
    ArcField(H,[tmp115],'level','nsGen.level').V.Put(Num(0));
    if Entry='move' then Exit(p8(Args));
    if Entry='bblt' then Exit(p12(Args));
    if Entry='error' then Exit(p18(Args));
    if Entry='copy' then Exit(p21(Args));
    if Entry='move_jump' then Exit(p24(Args));
    if Entry='tie' then Exit(p27(Args));
    if Entry='mark_flow' then Exit(p34(Args));
    if Entry='put_code' then Exit(p56(Args));
    if Entry='get_code' then Exit(p70(Args));
    if Entry='make_info' then Exit(p80(Args));
    if Entry='write_code_file' then Exit(p84(Args));
    if Entry='enter_host_module' then Exit(p93(Args));
    if Entry='gen_code' then Exit(p99(Args));
    if Entry='gen_def' then Exit(p109(Args));
    if Entry='ini' then Exit(p113(Args));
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
  H.Require(['BIO.write']);
  H.Require(['nsCmd.MD']);
  H.Require(['nsCmd.case']);
  H.Require(['nsCmd.cnt']);
  H.Require(['nsCmd.code']);
  H.Require(['nsCmd.disp']);
  H.Require(['nsCmd.new_code']);
  H.Require(['nsCmd.put']);
  H.Require(['nsCmd.put2']);
  H.Require(['nsCmd.spr']);
  H.Require(['nsDesig.cu']);
  H.Require(['nsDesig.inln']);
  H.Require(['nsDesig.inln_no']);
  H.Require(['nsDesig.mdls']);
  H.Require(['nsDesig.mdls_nm']);
  H.Require(['nsDesig.mdls_no']);
  H.Require(['nsDesig.mg']);
  H.Require(['nsDesig.mg_no']);
  H.Require(['nsDesig.new_mg']);
  H.Require(['nsDesig.new_mod']);
  H.Require(['nsDesig.new_proc']);
  H.Require(['nsDesig.new_rng']);
  H.Require(['nsDesig.new_str']);
  H.Require(['nsDesig.new_var']);
  H.Require(['nsDesig.prcs']);
  H.Require(['nsDesig.prcs_no']);
  H.Require(['nsDesig.proc']);
  H.Require(['nsDesig.rngs']);
  H.Require(['nsDesig.rngs_no']);
  H.Require(['nsDesig.scnt']);
  H.Require(['nsDesig.scode']);
  H.Require(['nsDesig.vars']);
  H.Require(['nsDesig.vars_no']);
  H.Require(['nsExpr.new']);
  H.Require(['nsExpr.node']);
  H.Require(['nsGen.CODE.bblt.b877f3ee7b']);
  H.Require(['nsGen.STORAGE.NEW.pcSystem.NEW']);
  H.Require(['nsGen.nm_call']);
  H.Require(['nsGen.nm_case']);
  H.Require(['nsGen.nm_cond']);
  H.Require(['nsGen.nm_goto']);
  H.Require(['nsStat.LAST']);
  H.Require(['nsStat.do_flow']);
  H.Require(['nsStat.last_proc']);
  H.Require(['nsStat.procs']);
  H.Require(['nsSym.access']);
  H.Require(['nsSym.access_cu']);
  H.Require(['nsSym.access_import']);
  H.Require(['nsSym.access_proc']);
  H.Require(['nsSym.access_range']);
  H.Require(['nsSym.am_TOS']);
  H.Require(['nsSym.am_aPC']);
  H.Require(['nsSym.am_aSB']);
  H.Require(['nsSym.am_aSBimm']);
  H.Require(['nsSym.am_aaSB']);
  H.Require(['nsSym.xm_b']);
  H.Require(['nsSym.xm_d']);
  H.Require(['nsSym.xm_off']);
  H.Require(['nsSym.xm_w']);
  H.Require(['pcTab.array']);
  H.Require(['pcTab.const']);
  H.Require(['pcTab.enumeration']);
  H.Require(['pcTab.error']);
  H.Require(['pcTab.gen_code']);
  H.Require(['pcTab.gen_def']);
  H.Require(['pcTab.get_code']);
  H.Require(['pcTab.get_name']);
  H.Require(['pcTab.ini_gen']);
  H.Require(['pcTab.module']);
  H.Require(['pcTab.packed_array']);
  H.Require(['pcTab.proc_body']);
  H.Require(['pcTab.procedure']);
  H.Require(['pcTab.put_code']);
  H.Require(['pcTab.range']);
  H.Require(['pcTab.ref']);
  H.Require(['pcTab.set']);
  H.Require(['pcTab.subtype']);
  H.Require(['pcTab.var']);
  Result:=Main([]);
end;
end.
