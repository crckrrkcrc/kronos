unit fScan;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { fScan }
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
    v10: ICell;
    v11: ICell;
    v12: ICell;
    v13: ICell;
    v14: ICell;
    v15: ICell;
    v16: ICell;
    v17: ICell;
    v18: ICell;
    v131: ICell;
    v194: ICell;
    v195: ICell;
    v196: ICell;
    function p19(const A: array of ICell): ICell; { HeapSupport }
    var
      v20: ICell;
      v21: ICell;
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
      function p28(const A: array of ICell): ICell; { Give }
      var
        v29: ICell;
        v30: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v29:=A[0];
        v30:=A[1].V.Clone;
        if ArcBinary('#',v23.V.Item(v30.V.N),Scalar('ADDRESS')).V.Truth then begin
          v29.V.Put(v23.V.Item(v30.V.N));
          v23.V.Item(v30.V.N).V.Put(v29.V.Deref);
          Exit;
        end;
        if ArcBinary('<',ArcBinary('-',v25,v24),v30).V.Truth then begin
          v25.V.Put(v21);
          H.Call('fHeap.Allocate',[v22,v25]);
          if ArcBinary('=',v22,Scalar('ADDRESS')).V.Truth then begin
            H.Call('fScan.Fault',[Num(13)]);
          end;
          v26.V.Item(v27.V.N).V.Put(v22);
          Builtin('INC',[v27]);
          v24.V.Put(Num(0));
        end;
        CastTo(Scalar('INTEGER'),v29).V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v22),v24));
        Builtin('INC',[v24,v30]);
      end;
      function p31(const A: array of ICell): ICell; { Free }
      var
        v32: ICell;
        v33: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v32:=A[0];
        v33:=A[1].V.Clone;
        StoreValue(v32.V.Deref,v23.V.Item(v33.V.N));
        v23.V.Item(v33.V.N).V.Put(v32);
        v32.V.Put(Scalar('ADDRESS'));
      end;
      function p34(const A: array of ICell): ICell; { InitHeap }
      var
        v35: ICell;
        tmp36: Integer;
        tmp37: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v35:=Scalar('INTEGER');
        v24.V.Put(Num(0));
        H.Call('fHeap.SetAbort',[Bool(False)]);
        v25.V.Put(v21);
        H.Call('fHeap.Allocate',[v22,v25]);
        if ArcBinary('=',v22,Scalar('ADDRESS')).V.Truth then begin
          H.Call('fScan.Fault',[Num(13)]);
        end;
        v26.V.Item(Num(0).V.N).V.Put(v22);
        v27.V.Put(Num(1));
        v35.V.Put(Num(1));
        tmp36 := v20.V.N;
        tmp37 := Num(1).V.N;
        while InLoop(v35,tmp36,tmp37) do begin
          ExCheckpoint;
          v23.V.Item(v35.V.N).V.Put(Scalar('ADDRESS'));
          Advance(v35,tmp37);
        end;
      end;
      function p38(const A: array of ICell): ICell; { ReleaseHeap }
      var
        v39: ICell;
        tmp40: Integer;
        tmp41: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v39:=Scalar('INTEGER');
        v25.V.Put(v21);
        v39.V.Put(Num(0));
        tmp40 := ArcBinary('-',v27,Num(1)).V.N;
        tmp41 := Num(1).V.N;
        while InLoop(v39,tmp40,tmp41) do begin
          ExCheckpoint;
          H.Call('fHeap.DeAllocate',[v26.V.Item(v39.V.N),v25]);
          Advance(v39,tmp41);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v20:=Num(6);
      v21:=Num(100);
      v22:=Scalar('ADDRESS');
      v23:=ArcVector(Num(0),v20,Scalar('WORD'));
      v24:=Scalar('INTEGER');
      v25:=Scalar('INTEGER');
      v26:=ArcVector(Num(0),Num(99),Scalar('ADDRESS'));
      v27:=Scalar('INTEGER');
    end;
    function p42(const A: array of ICell): ICell; { IdentTable }
    var
      v43: ICell;
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
      function p50(const A: array of ICell): ICell; { Hash }
      var
        v51: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v51:=A[0];
        v47.V.Put(Num(0));
        v48.V.Put(Num(0));
        repeat
          ExCheckpoint;
          v49.V.Put(v51.V.Item(v48.V.N));
          v47.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('/',CastTo(Scalar('BITSET'),v47),CastTo(Scalar('BITSET'),ArcBinary('<<',v49,v48)))));
          Builtin('INC',[v48]);
        until ArcBinary('=',v49,v1).V.Truth;
        v47.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v47),AddRange(Scalar('BITSET'),Num(0),Num(8)))));
      end;
      function p52(const A: array of ICell): ICell; { StrId }
      var
        v53: ICell;
        v54: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v53:=A[0];
        v54:=Scalar('INTEGER');
        p50([v53]);
        v48.V.Put(ArcBinary('DIV',ArcBinary('+',v48,Num(3)),Num(4)));
        v54.V.Put(Num(13));
        while True do begin
          ExCheckpoint;
          if ArcBinary('=',v43.V.Item(v47.V.N),Scalar('ADDRESS')).V.Truth then begin
            H.Call('fScan.Give',[v43.V.Item(v47.V.N),v48]);
            v49.V.Put(H.Lookup('fScan.Default').V.Item(v53.V.Item(Num(0).V.N).V.N));
            H.Call('fScan.SetType',[v47,H.Call('fScan.Types',[Builtin('ORD',[v49])])]);
            H.Call('KRONOS.MOVE',[v43.V.Item(v47.V.N),Builtin('ADR',[v53]),v48]);
            Exit(v47.V.Clone);
          end;
          v45.V.Put(v43.V.Item(v47.V.N));
          if ArcBinary('=',v53,v45.V.Deref).V.Truth then begin
            Exit(v47.V.Clone);
          end;
          v47.V.Put(ArcBinary('MOD',ArcBinary('+',v47,v54),H.Lookup('fScan.NoIds')));
          v54.V.Put(ArcBinary('MOD',ArcBinary('+',v54,v47),H.Lookup('fScan.NoIds')));
          Builtin('INC',[v46]);
        end;
      end;
      function p55(const A: array of ICell): ICell; { Find }
      var
        v56: ICell;
        v57: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v56:=A[0];
        v57:=Scalar('INTEGER');
        p50([v56]);
        v57.V.Put(Num(13));
        while True do begin
          ExCheckpoint;
          if ArcBinary('=',v43.V.Item(v47.V.N),Scalar('ADDRESS')).V.Truth then begin
            Exit(H.Lookup('fScan.NoIds').V.Clone);
          end
          else begin
            v45.V.Put(v43.V.Item(v47.V.N));
            if ArcBinary('=',v56,v45.V.Deref).V.Truth then begin
              Exit(v47.V.Clone);
            end;
            v47.V.Put(ArcBinary('MOD',ArcBinary('+',v47,v57),H.Lookup('fScan.NoIds')));
            v57.V.Put(ArcBinary('MOD',ArcBinary('+',v57,v47),H.Lookup('fScan.NoIds')));
          end;
        end;
      end;
      function p58(const A: array of ICell): ICell; { IdStr }
      var
        v59: ICell;
        v60: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v59:=A[0].V.Clone;
        v60:=A[1];
        if ArcBinary('=',v43.V.Item(v59.V.N),Scalar('ADDRESS')).V.Truth then begin
          v60.V.Item(Num(0).V.N).V.Put(Character(127));
          v60.V.Item(Num(1).V.N).V.Put(v1);
          Exit;
        end;
        v45.V.Put(v43.V.Item(v59.V.N));
        v48.V.Put(Num(0));
        while ArcBinary('#',v45.V.Deref.V.Item(v48.V.N),v1).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v48]);
        end;
        Builtin('INC',[v48]);
        v48.V.Put(ArcBinary('DIV',ArcBinary('+',v48,Num(3)),Num(4)));
        H.Call('KRONOS.MOVE',[Builtin('ADR',[v60]),v43.V.Item(v59.V.N),v48]);
      end;
      function p61(const A: array of ICell): ICell; { DelId }
      var
        v62: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v62:=A[0].V.Clone;
        if ArcBinary('=',H.Call('fScan.Symbol',[Builtin('ORD',[v44.V.Item(v62.V.N)])]),H.Lookup('fScan.invKW')).V.Truth then begin
          v45.V.Put(v43.V.Item(v62.V.N));
          v48.V.Put(Num(0));
          while ArcBinary('#',v45.V.Deref.V.Item(v48.V.N),v1).V.Truth do begin
            ExCheckpoint;
            Builtin('INC',[v48]);
          end;
          Builtin('INC',[v48]);
          v48.V.Put(ArcBinary('DIV',ArcBinary('+',v48,Num(3)),Num(4)));
          H.Call('fScan.Free',[v43.V.Item(v62.V.N),v48]);
        end;
      end;
      function p63(const A: array of ICell): ICell; { MakeKW }
      var
        v64: ICell;
        v65: ICell;
        v66: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v64:=A[0].V.Clone;
        v65:=A[1].V.Clone;
        v66:=Scalar('INTEGER');
        v66.V.Put(p52([v64]));
        v44.V.Item(v66.V.N).V.Put(CastTo(Scalar('CHAR'),Builtin('ORD',[v65])));
      end;
      function p67(const A: array of ICell): ICell; { WhatSy? }
      var
        v68: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v68:=A[0].V.Clone;
        Exit(H.Call('fScan.Symbol',[Builtin('ORD',[v44.V.Item(v68.V.N)])]).V.Clone);
      end;
      function p69(const A: array of ICell): ICell; { InitId }
      var
        v70: ICell;
        tmp71: Integer;
        tmp72: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v70:=Scalar('INTEGER');
        v46.V.Put(Num(0));
        v70.V.Put(Num(0));
        tmp71 := Builtin('HIGH',[v43]).V.N;
        tmp72 := Num(1).V.N;
        while InLoop(v70,tmp71,tmp72) do begin
          ExCheckpoint;
          v43.V.Item(v70.V.N).V.Put(Scalar('ADDRESS'));
          v44.V.Item(v70.V.N).V.Put(CastTo(Scalar('CHAR'),Builtin('ORD',[H.Lookup('fScan.invKW')])));
          Advance(v70,tmp72);
        end;
        p63([TextValue(#68#79),H.Lookup('fScan.do')]);
        p63([TextValue(#71#79#84#79),H.Lookup('fScan.goto')]);
        p63([TextValue(#73#70),H.Lookup('fScan.if')]);
        p63([TextValue(#67#79#78#84#73#78#85#69),H.Lookup('fScan.cnt')]);
        p63([TextValue(#84#72#69#78),H.Lookup('fScan.then')]);
        p63([TextValue(#69#76#83#69),H.Lookup('fScan.else')]);
        p63([TextValue(#69#76#83#69#73#70),H.Lookup('fScan.elsif')]);
        p63([TextValue(#69#78#68#73#70),H.Lookup('fScan.endif')]);
        p63([TextValue(#69#78#68),H.Lookup('fScan.end')]);
        p63([TextValue(#82#69#84#85#82#78),H.Lookup('fScan.rtn')]);
        p63([TextValue(#83#84#79#80),H.Lookup('fScan.stp')]);
        p63([TextValue(#82#69#65#76),H.Lookup('fScan.real')]);
        p63([TextValue(#73#78#84#69#71#69#82),H.Lookup('fScan.int')]);
        p63([TextValue(#76#79#71#73#67#65#76),H.Lookup('fScan.log')]);
        p63([TextValue(#87#82#73#84#69),H.Lookup('fScan.wr')]);
        p63([TextValue(#82#69#65#68),H.Lookup('fScan.rd')]);
        p63([TextValue(#80#82#73#78#84),H.Lookup('fScan.pr')]);
        p63([TextValue(#70#79#82#77#65#84),H.Lookup('fScan.frm')]);
        p63([TextValue(#68#73#77#69#78#83#73#79#78),H.Lookup('fScan.dim')]);
        p63([TextValue(#76#84),H.Lookup('fScan.lt')]);
        p63([TextValue(#76#69),H.Lookup('fScan.le')]);
        p63([TextValue(#69#81),H.Lookup('fScan.eq')]);
        p63([TextValue(#78#69),H.Lookup('fScan.ne')]);
        p63([TextValue(#79#82),H.Lookup('fScan.or')]);
        p63([TextValue(#71#69),H.Lookup('fScan.ge')]);
        p63([TextValue(#71#84),H.Lookup('fScan.gt')]);
        p63([TextValue(#65#78#68),H.Lookup('fScan.and')]);
        p63([TextValue(#78#79#84),H.Lookup('fScan.not')]);
        p63([TextValue(#83#85#66#82#79#85#84#73#78#69),H.Lookup('fScan.subr')]);
        p63([TextValue(#70#85#78#67#84#73#79#78),H.Lookup('fScan.func')]);
        p63([TextValue(#73#77#80#76#73#67#73#84),H.Lookup('fScan.impl')]);
        p63([TextValue(#67#79#77#77#79#78),H.Lookup('fScan.comm')]);
        p63([TextValue(#68#65#84#65),H.Lookup('fScan.data')]);
        p63([TextValue(#67#72#65#82#65#67#84#69#82),H.Lookup('fScan.char')]);
        p63([TextValue(#80#65#82#65#77#69#84#69#82),H.Lookup('fScan.param')]);
        p63([TextValue(#67#65#76#76),H.Lookup('fScan.call')]);
        p63([TextValue(#70#65#76#83#69),H.Lookup('fScan.false')]);
        p63([TextValue(#84#82#85#69),H.Lookup('fScan.true')]);
        p63([TextValue(#70#79#82#87#65#82#68),H.Lookup('fScan.fwrd')]);
        p63([TextValue(#80#82#79#71#82#65#77),H.Lookup('fScan.prog')]);
        p63([TextValue(#69#88#84#69#82#78#65#76),H.Lookup('fScan.ext')]);
        p63([TextValue(#65#83#83#73#71#78),H.Lookup('fScan.asgn')]);
        p63([TextValue(#69#81#85#73#86#65#76#69#78#67#69),H.Lookup('fScan.equi')]);
      end;
      function p73(const A: array of ICell): ICell; { VisIdTable }
      var
        v74: ICell;
        v75: ICell;
        tmp76: Integer;
        tmp77: Integer;
        tmp78: ICell;
        tmp79: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v74:=H.NewValue('fScan.Idname');
        v75:=Scalar('INTEGER');
        v75.V.Put(Num(0));
        tmp76 := Builtin('HIGH',[v43]).V.N;
        tmp77 := Num(1).V.N;
        while InLoop(v75,tmp76,tmp77) do begin
          ExCheckpoint;
          if ArcBinary('#',H.Call('fScan.GetMode',[v75]),H.Lookup('fScan.Empty')).V.Truth then begin
            p58([v75,v74]);
            H.Call('StdIO.print',[TextValue(#37#56#100#32#37#115),v75,v74]);
            tmp78 := H.Call('fScan.GetType',[v75]).V.Clone;
            if Matches(tmp78,H.Lookup('fScan.Int'),nil) then begin
              H.Call('StdIO.WriteString',[TextValue(#32#73#110#116#32#32)]);
            end else
            if Matches(tmp78,H.Lookup('fScan.Real'),nil) then begin
              H.Call('StdIO.WriteString',[TextValue(#32#82#101#97#108#32)]);
            end else
            if Matches(tmp78,H.Lookup('fScan.Logic'),nil) then begin
              H.Call('StdIO.WriteString',[TextValue(#32#76#111#103#105#99)]);
            end else
            if Matches(tmp78,H.Lookup('fScan.Char'),nil) then begin
              H.Call('StdIO.WriteString',[TextValue(#32#67#104#97#114#32)]);
            end else
            if Matches(tmp78,H.Lookup('fScan.Undef'),nil) then begin
              H.Call('StdIO.WriteString',[TextValue(#32#85#110#100#101#102)]);
            end else
            raise EMxFault.Create('CASE range');
            tmp79 := H.Call('fScan.GetMode',[v75]).V.Clone;
            if Matches(tmp79,H.Lookup('fScan.Var'),nil) then begin
              H.Call('StdIO.WriteString',[TextValue(#32#86#97#114)]);
            end else
            if Matches(tmp79,H.Lookup('fScan.Func'),nil) then begin
              H.Call('StdIO.WriteString',[TextValue(#32#70#117#110#99)]);
            end else
            if Matches(tmp79,H.Lookup('fScan.Subr'),nil) then begin
              H.Call('StdIO.WriteString',[TextValue(#32#83#117#98#114)]);
            end else
            if Matches(tmp79,H.Lookup('fScan.LocFunc'),nil) then begin
              H.Call('StdIO.WriteString',[TextValue(#32#76#111#99#70#117#110#99)]);
            end else
            if Matches(tmp79,H.Lookup('fScan.Const'),nil) then begin
              H.Call('StdIO.WriteString',[TextValue(#32#67#111#110#115#116)]);
            end else
            if Matches(tmp79,H.Lookup('fScan.Array'),nil) then begin
              H.Call('StdIO.WriteString',[TextValue(#32#65#114#114#97#121)]);
            end else
            if Matches(tmp79,H.Lookup('fScan.LocVar'),nil) then begin
              H.Call('StdIO.WriteString',[TextValue(#32#76#111#99#86#97#114)]);
            end else
            raise EMxFault.Create('CASE range');
            if ArcBinary('#',v44.V.Item(v75.V.N),CastTo(Scalar('CHAR'),Builtin('ORD',[H.Lookup('fScan.invKW')]))).V.Truth then begin
              H.Call('StdIO.WriteString',[TextValue(#32#45#45#75#87#45#45#32)]);
            end;
            H.Call('StdIO.WriteLn',[]);
          end;
          Advance(v75,tmp77);
        end;
        H.Call('StdIO.print',[TextValue(#78#117#109#98#101#114#32#111#102#32#67#111#108#108#105#115#105#111#110#115#32#37#100#92#110),v46]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v43:=ArcVector(Num(0),H.Lookup('fScan.NoIds'),Scalar('ADDRESS'));
      v44:=ArcVector(Num(0),H.Lookup('fScan.NoIds'),Scalar('CHAR'));
      v45:=Scalar('ADDRESS');
      v46:=Scalar('INTEGER');
      v47:=Scalar('INTEGER');
      v48:=Scalar('INTEGER');
      v49:=Scalar('CHAR');
    end;
    function p80(const A: array of ICell): ICell; { Objects }
    var
      v81: ICell;
      v82: ICell;
      v83: ICell;
      v84: ICell;
      function p85(const A: array of ICell): ICell; { SetMode }
      var
        v86: ICell;
        v87: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v86:=A[0].V.Clone;
        v87:=A[1].V.Clone;
        v82.V.Item(v86.V.N).V.Put(CastTo(Scalar('CHAR'),Builtin('ORD',[v87])));
      end;
      function p88(const A: array of ICell): ICell; { GetMode }
      var
        v89: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v89:=A[0].V.Clone;
        Exit(H.Call('fScan.Mode',[Builtin('ORD',[v82.V.Item(v89.V.N)])]).V.Clone);
      end;
      function p90(const A: array of ICell): ICell; { SetType }
      var
        v91: ICell;
        v92: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v91:=A[0].V.Clone;
        v92:=A[1].V.Clone;
        v81.V.Item(v91.V.N).V.Put(CastTo(Scalar('CHAR'),Builtin('ORD',[v92])));
      end;
      function p93(const A: array of ICell): ICell; { GetType }
      var
        v94: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v94:=A[0].V.Clone;
        Exit(H.Call('fScan.Types',[Builtin('ORD',[v81.V.Item(v94.V.N)])]).V.Clone);
      end;
      function p95(const A: array of ICell): ICell; { SetDefaultTp }
      var
        v96: ICell;
        v97: ICell;
        v98: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v96:=A[0].V.Clone;
        v97:=H.NewValue('fScan.Idname');
        v98:=Scalar('CHAR');
        H.Call('fScan.IdStr',[v96,v97]);
        v98.V.Put(v97.V.Item(Num(0).V.N));
        p90([v96,H.Call('fScan.Types',[Builtin('ORD',[H.Lookup('fScan.Default').V.Item(v98.V.N)])])]);
      end;
      function p99(const A: array of ICell): ICell; { InitObjects }
      var
        v100: ICell;
        v101: ICell;
        tmp102: Integer;
        tmp103: Integer;
        tmp104: Integer;
        tmp105: Integer;
        tmp106: Integer;
        tmp107: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v100:=Scalar('INTEGER');
        v101:=Scalar('CHAR');
        v84.V.Put(Scalar('ADDRESS'));
        v100.V.Put(Num(0));
        tmp102 := Builtin('HIGH',[v81]).V.N;
        tmp103 := Num(1).V.N;
        while InLoop(v100,tmp102,tmp103) do begin
          ExCheckpoint;
          v83.V.Item(v100.V.N).V.Put(Scalar('ADDRESS'));
          v81.V.Item(v100.V.N).V.Put(CastTo(Scalar('CHAR'),Builtin('ORD',[H.Lookup('fScan.Undef')])));
          v82.V.Item(v100.V.N).V.Put(CastTo(Scalar('CHAR'),Builtin('ORD',[H.Lookup('fScan.Empty')])));
          Advance(v100,tmp103);
        end;
        v101.V.Put(Character(0));
        tmp104 := Character(255).V.N;
        tmp105 := Num(1).V.N;
        while InLoop(v101,tmp104,tmp105) do begin
          ExCheckpoint;
          H.Lookup('fScan.Default').V.Item(v101.V.N).V.Put(CastTo(Scalar('CHAR'),Builtin('ORD',[H.Lookup('fScan.Real')])));
          Advance(v101,tmp105);
        end;
        v101.V.Put(TextValue(#73));
        tmp106 := TextValue(#78).V.N;
        tmp107 := Num(1).V.N;
        while InLoop(v101,tmp106,tmp107) do begin
          ExCheckpoint;
          H.Lookup('fScan.Default').V.Item(v101.V.N).V.Put(CastTo(Scalar('CHAR'),Builtin('ORD',[H.Lookup('fScan.Int')])));
          Advance(v101,tmp107);
        end;
      end;
      function p108(const A: array of ICell): ICell; { GenObj }
      var
        v109: ICell;
        v110: ICell;
        v111: ICell;
        v112: ICell;
        tmp113: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v109:=A[0].V.Clone;
        v110:=Scalar('ADDRESS');
        v111:=Scalar('ADDRESS');
        v112:=Scalar('WORD');
        tmp113 := p88([v109.V.Field('name')]).V.Clone;
        if Matches(tmp113,H.Lookup('fScan.Var'),nil) then begin
          v112.V.Put(v109.V.Field('offset'));
          if v109.V.Field('param').V.Truth then begin
            Builtin('INCL',[CastTo(Scalar('BITSET'),v112),Num(31)]);
          end;
          H.Call('fScan.Give',[v110,Num(1)]);
          StoreValue(v110.V.Deref,v112);
        end else
        if Matches(tmp113,H.Lookup('fScan.Func'),nil) or Matches(tmp113,H.Lookup('fScan.Subr'),nil) then begin
          v112.V.Put(v109.V.Field('offset'));
          H.Call('fScan.Give',[v110,Num(2)]);
          StoreValue(v110.V.Deref,v112);
          CastTo(Scalar('INTEGER'),v111).V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v110),Num(1)));
          v112.V.Put(v109.V.Field('parlist'));
          StoreValue(v111.V.Deref,v112);
        end else
        if Matches(tmp113,H.Lookup('fScan.LocFunc'),nil) then begin
          v112.V.Put(ArcBinary('+',CastTo(Scalar('BITSET'),v109.V.Field('offset')),CastTo(Scalar('BITSET'),ArcBinary('>>',v109.V.Field('dimension'),Num(8)))));
          H.Call('fScan.Give',[v110,Num(2)]);
          StoreValue(v110.V.Deref,v112);
          CastTo(Scalar('INTEGER'),v111).V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v110),Num(1)));
          v112.V.Put(v109.V.Field('partypes'));
          StoreValue(v111.V.Deref,v112);
        end else
        if Matches(tmp113,H.Lookup('fScan.Const'),nil) then begin
          H.Call('fScan.Give',[v110,Num(1)]);
          StoreValue(v110.V.Deref,v109.V.Field('offset'));
        end else
        if Matches(tmp113,H.Lookup('fScan.Array'),nil) then begin
          v112.V.Put(v109.V.Field('offset'));
          if v109.V.Field('param').V.Truth then begin
            Builtin('INCL',[CastTo(Scalar('BITSET'),v112),Num(31)]);
          end;
          H.Call('fScan.Give',[v110,Num(3)]);
          StoreValue(v110.V.Deref,v112);
          CastTo(Scalar('INTEGER'),v111).V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v110),Num(1)));
          v112.V.Put(v109.V.Field('desc'));
          StoreValue(v111.V.Deref,v112);
          CastTo(Scalar('INTEGER'),v111).V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v110),Num(2)));
          v112.V.Put(ArcBinary('+',CastTo(Scalar('BITSET'),v109.V.Field('abs')),CastTo(Scalar('BITSET'),ArcBinary('>>',v109.V.Field('dimension'),Num(4)))));
          StoreValue(v111.V.Deref,v112);
        end else
        if Matches(tmp113,H.Lookup('fScan.Empty'),nil) then begin
          H.Call('fScan.Fault',[Num(14)]);
        end else
        if Matches(tmp113,H.Lookup('fScan.LocVar'),nil) then begin
          v112.V.Put(v109.V.Field('offset'));
          H.Call('fScan.Give',[v110,Num(1)]);
          StoreValue(v110.V.Deref,v112);
        end else
        raise EMxFault.Create('CASE range');
        v83.V.Item(v109.V.Field('name').V.N).V.Put(v110);
      end;
      function p114(const A: array of ICell): ICell; { Unpack }
      var
        v115: ICell;
        v116: ICell;
        v117: ICell;
        v118: ICell;
        tmp119: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v115:=A[0];
        v116:=Scalar('ADDRESS');
        v117:=Scalar('WORD');
        v118:=Scalar('INTEGER');
        v118.V.Put(v115.V.Field('name'));
        v116.V.Put(v83.V.Item(v118.V.N));
        tmp119 := p88([v118]).V.Clone;
        if Matches(tmp119,H.Lookup('fScan.Var'),nil) then begin
          v117.V.Put(v116.V.Deref);
          v115.V.Field('param').V.Put(ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),v117)));
          v115.V.Field('offset').V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v117),AddRange(Scalar('BITSET'),Num(0),Num(30)))));
        end else
        if Matches(tmp119,H.Lookup('fScan.Func'),nil) or Matches(tmp119,H.Lookup('fScan.Subr'),nil) then begin
          v115.V.Field('offset').V.Put(v116.V.Deref);
          CastTo(Scalar('INTEGER'),v116).V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v116),Num(1)));
          v117.V.Put(v116.V.Deref);
          v115.V.Field('parlist').V.Put(CastTo(Scalar('ADDRESS'),v117));
        end else
        if Matches(tmp119,H.Lookup('fScan.LocFunc'),nil) then begin
          v117.V.Put(v116.V.Deref);
          v115.V.Field('offset').V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v117),AddRange(Scalar('BITSET'),Num(0),Num(15)))));
          v115.V.Field('dimension').V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('<<',v117,Num(8))),AddRange(Scalar('BITSET'),Num(0),Num(7)))));
          CastTo(Scalar('INTEGER'),v116).V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v116),Num(1)));
          v117.V.Put(v116.V.Deref);
          v115.V.Field('partypes').V.Put(CastTo(Scalar('ADDRESS'),v117));
        end else
        if Matches(tmp119,H.Lookup('fScan.Const'),nil) then begin
          v115.V.Field('offset').V.Put(v116.V.Deref);
        end else
        if Matches(tmp119,H.Lookup('fScan.Array'),nil) then begin
          v117.V.Put(v116.V.Deref);
          v115.V.Field('param').V.Put(ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),v117)));
          v115.V.Field('offset').V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v117),AddRange(Scalar('BITSET'),Num(0),Num(30)))));
          CastTo(Scalar('INTEGER'),v116).V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v116),Num(1)));
          v117.V.Put(v116.V.Deref);
          v115.V.Field('desc').V.Put(CastTo(Scalar('ADDRESS'),v117));
          CastTo(Scalar('INTEGER'),v116).V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v116),Num(1)));
          v117.V.Put(v116.V.Deref);
          v115.V.Field('dimension').V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('<<',v117,Num(4))),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
          v115.V.Field('abs').V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v117),AddRange(Scalar('BITSET'),Num(0),Num(27)))));
        end else
        if Matches(tmp119,H.Lookup('fScan.Empty'),nil) then begin
          H.Call('fScan.Fault',[Num(15)]);
        end else
        if Matches(tmp119,H.Lookup('fScan.LocVar'),nil) then begin
          v117.V.Put(v116.V.Deref);
          v115.V.Field('offset').V.Put(CastTo(Scalar('INTEGER'),v117));
        end else
        raise EMxFault.Create('CASE range');
      end;
      function p120(const A: array of ICell): ICell; { DelObj }
      var
        v121: ICell;
        v122: ICell;
        tmp123: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v121:=A[0].V.Clone;
        v122:=H.NewValue('fScan.Mode');
        if ArcBinary('=',v83.V.Item(v121.V.N),Scalar('ADDRESS')).V.Truth then begin
          H.Call('fScan.Fault',[Num(16)]);
        end;
        v122.V.Put(H.Call('fScan.Mode',[Builtin('ORD',[v82.V.Item(v121.V.N)])]));
        p85([v121,H.Lookup('fScan.Empty')]);
        tmp123 := v122.V.Clone;
        if Matches(tmp123,H.Lookup('fScan.Var'),nil) or Matches(tmp123,H.Lookup('fScan.Const'),nil) or Matches(tmp123,H.Lookup('fScan.LocVar'),nil) then begin
          H.Call('fScan.Free',[v83.V.Item(v121.V.N),Num(1)]);
        end else
        if Matches(tmp123,H.Lookup('fScan.LocFunc'),nil) or Matches(tmp123,H.Lookup('fScan.Subr'),nil) or Matches(tmp123,H.Lookup('fScan.Func'),nil) then begin
          H.Call('fScan.Free',[v83.V.Item(v121.V.N),Num(2)]);
        end else
        if Matches(tmp123,H.Lookup('fScan.Array'),nil) then begin
          H.Call('fScan.Free',[v83.V.Item(v121.V.N),Num(3)]);
        end else
        raise EMxFault.Create('CASE range');
      end;
      function p124(const A: array of ICell): ICell; { RestoreO }
      var
        v125: ICell;
        v126: ICell;
        v127: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v125:=Scalar('ADDRESS');
        v126:=Scalar('ADDRESS');
        v127:=Scalar('INTEGER');
        v125.V.Put(v84);
        v84.V.Put(Scalar('ADDRESS'));
        while ArcBinary('#',v125,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          v127.V.Put(v125.V.Deref.V.Field('idn'));
          p120([v127]);
          p90([v127,v125.V.Deref.V.Field('tp')]);
          p85([v127,v125.V.Deref.V.Field('md')]);
          v83.V.Item(v127.V.N).V.Put(v125.V.Deref.V.Field('pnt'));
          v126.V.Put(v125);
          v125.V.Put(v125.V.Deref.V.Field('next'));
          H.Call('fScan.Free',[v126,H.Call('fScan.TSIZE',[ArcRecord(['idn','tp','md','pnt','next'],[Scalar('INTEGER'),H.NewValue('fScan.Types'),H.NewValue('fScan.Mode'),Scalar('ADDRESS'),Scalar('ADDRESS')])])]);
        end;
      end;
      function p128(const A: array of ICell): ICell; { SaveO }
      var
        v129: ICell;
        v130: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v129:=A[0].V.Clone;
        v130:=Scalar('ADDRESS');
        H.Call('fScan.Give',[v130,H.Call('fScan.TSIZE',[ArcRecord(['idn','tp','md','pnt','next'],[Scalar('INTEGER'),H.NewValue('fScan.Types'),H.NewValue('fScan.Mode'),Scalar('ADDRESS'),Scalar('ADDRESS')])])]);
        StoreValue(v130.V.Deref.V.Field('idn'),v129);
        StoreValue(v130.V.Deref.V.Field('tp'),p93([v129]));
        StoreValue(v130.V.Deref.V.Field('md'),p88([v129]));
        StoreValue(v130.V.Deref.V.Field('pnt'),v83.V.Item(v129.V.N));
        StoreValue(v130.V.Deref.V.Field('next'),v84);
        v84.V.Put(v130);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v81:=ArcVector(Num(0),H.Lookup('fScan.NoIds'),Scalar('CHAR'));
      v82:=ArcVector(Num(0),H.Lookup('fScan.NoIds'),Scalar('CHAR'));
      v83:=ArcVector(Num(0),H.Lookup('fScan.NoIds'),Scalar('ADDRESS'));
      v84:=Scalar('ADDRESS');
    end;
    function p132(const A: array of ICell): ICell; { ERRORS }
    var
      v133: ICell;
      v134: ICell;
      function p135(const A: array of ICell): ICell; { ShowErrorLine }
      var
        v136: ICell;
        v137: ICell;
        tmp138: Integer;
        tmp139: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v136:=Scalar('INTEGER');
        v137:=Scalar('INTEGER');
        H.Call('StdIO.print',[TextValue(#42#37#100#42),v13]);
        if ArcBinary('=',v3.V.Item(ArcBinary('-',v4,Num(1)).V.N),v1).V.Truth then begin
          Builtin('DEC',[v4]);
        end;
        if ArcBinary('<=',v4,Num(70)).V.Truth then begin
          v137.V.Put(ArcBinary('-',v4,Num(1)));
        end
        else begin
          v137.V.Put(Num(70));
        end;
        v136.V.Put(Num(0));
        tmp138 := v137.V.N;
        tmp139 := Num(1).V.N;
        while InLoop(v136,tmp138,tmp139) do begin
          ExCheckpoint;
          H.Call('StdIO.Write',[v3.V.Item(v136.V.N)]);
          Advance(v136,tmp139);
        end;
        H.Call('StdIO.Write',[Character(127)]);
        if ArcBinary('#',v137,Num(70)).V.Truth then begin
          v136.V.Put(v4);
          while Bool(ArcBinary('<',v136,Num(70)).V.Truth and ArcBinary('#',v3.V.Item(v136.V.N),v1).V.Truth).V.Truth do begin
            ExCheckpoint;
            H.Call('StdIO.Write',[v3.V.Item(v136.V.N)]);
            Builtin('INC',[v136]);
          end;
        end;
        H.Call('StdIO.WriteLn',[]);
        if ArcBinary('>=',H.Lookup('fScan.ErrorCo'),v133).V.Truth then begin
          H.Call('StdIO.Show',[TextValue(#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42)]);
          H.Call('StdIO.Show',[TextValue(#32#32#243#204#201#219#203#207#205#32#205#206#207#199#207#32#207#219#201#194#207#203#46)]);
          Builtin('HALT',[]);
        end;
      end;
      function p140(const A: array of ICell): ICell; { Warning }
      var
        v141: ICell;
        v142: ICell;
        tmp143: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v141:=A[0].V.Clone;
        v142:=H.NewValue('fScan.Idname');
        H.Call('StdIO.WriteString',[TextValue(#42#42#42#32#247#206#201#205#193#206#201#197#32#33#32)]);
        tmp143 := v141.V.Clone;
        if Matches(tmp143,Num(0),nil) then begin
          H.Call('StdIO.Show',[TextValue(#240#193#210#193#205#197#212#210#207#215#32#208#210#201#32#215#217#218#207#215#197#32#205#197#206#216#219#197#44#222#197#205#32#207#208#201#211#193#206#207)]);
        end else
        if Matches(tmp143,Num(1),nil) then begin
          H.Call('StdIO.Show',[TextValue(#240#197#210#197#205#197#206#206#193#209#32#215#208#197#210#215#217#197#32#208#207#209#215#204#209#197#212#211#209)]);
          H.Call('StdIO.WriteString',[TextValue(#206#197#32#215#32#32#204#197#215#207#202#32#222#193#211#212#201#32#207#208#197#210#193#212#207#210#193#32#208#210#201#211#215#193#201#215#193#206#201#209#58)]);
          H.Call('fScan.IdStr',[H.Lookup('fScan.idno'),v142]);
          H.Call('StdIO.Show',[v142]);
        end else
        begin
          H.Call('StdIO.Show',[TextValue(#105#110#118#97#108#105#100#32#87#79#82#78#73#78#71)]);
        end;
        p135([]);
      end;
      function p144(const A: array of ICell): ICell; { Error }
      var
        v145: ICell;
        tmp146: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v145:=A[0].V.Clone;
        Builtin('INC',[H.Lookup('fScan.ErrorCo')]);
        tmp146 := v145.V.Clone;
        if Matches(tmp146,Num(0),nil) then begin
          v134.V.Put(TextValue(#238#197#218#206#193#203#207#205#193#209#32#204#201#212#197#210#193#58));
        end else
        if Matches(tmp146,Num(1),nil) then begin
          v134.V.Put(TextValue(#243#212#210#207#203#207#215#193#209#32#203#207#206#211#212#193#206#212#193#32#206#197#32#218#193#203#204#192#222#197#206#193#32#215#32#203#193#215#217#222#203#201#58));
        end else
        if Matches(tmp146,Num(2),nil) then begin
          v134.V.Put(TextValue(#239#214#201#196#193#204#207#211#216#32#207#212#206#207#219#197#206#201#197#32#204#201#194#207#32#204#207#199#201#222#197#211#203#193#209#32#207#208#197#210#193#195#201#209#40#203#207#206#211#212#193#206#212#193#41));
        end else
        if Matches(tmp146,Num(3),nil) then begin
          v134.V.Put(TextValue(#239#214#201#196#193#204#193#211#216#32#212#207#222#203#193#58));
        end else
        if Matches(tmp146,Num(4),nil) then begin
          v134.V.Put(TextValue(#238#197#208#210#193#215#201#204#216#206#193#209#32#205#197#212#203#193));
        end else
        if Matches(tmp146,Num(5),nil) then begin
          v134.V.Put(TextValue(#243#204#201#219#203#207#205#32#196#204#201#206#206#217#202#32#201#196#197#206#212#201#198#201#203#193#212#207#210));
        end else
        if Matches(tmp146,Num(6),nil) then begin
          v134.V.Put(TextValue(#247#32#208#207#204#197#32#205#197#212#203#201#32#206#197#32#195#201#198#210#193#58));
        end else
        if Matches(tmp146,Num(7),nil) then begin
          v134.V.Put(TextValue(#244#201#208#32#215#217#210#193#214#197#206#201#209#32#196#207#204#214#197#206#32#194#217#212#216#32#204#207#199#201#222#197#211#203#201#202));
        end else
        if Matches(tmp146,Num(8),nil) then begin
          H.Call('StdIO.Show',[TextValue(#240#197#210#197#196#193#222#193#32#213#208#210#193#215#204#197#206#201#209#32#215#206#213#212#210#216#32#212#197#204#193#32#68#79#45#195#201#203#204#193#44)]);
          v134.V.Put(TextValue(#73#70#32#45#32#44#69#76#83#69#73#70#32#45#32#44#69#76#83#69#45#194#204#207#203#207#215#32#218#193#208#210#197#221#197#206#193#46));
        end else
        if Matches(tmp146,Num(9),nil) then begin
          v134.V.Put(TextValue(#228#215#193#214#196#217#32#215#211#212#210#197#222#193#204#193#211#216#32#207#196#206#193#32#205#197#212#203#193));
        end else
        if Matches(tmp146,Num(10),nil) then begin
          v134.V.Put(TextValue(#237#197#212#203#193#32#215#32#210#193#218#196#197#204#197#32#207#208#201#211#193#206#201#202));
        end else
        if Matches(tmp146,Num(11),nil) then begin
          v134.V.Put(TextValue(#238#197#208#210#193#215#201#204#216#206#217#202#32#207#208#197#210#193#212#207#210));
        end else
        if Matches(tmp146,Num(12),nil) then begin
          v134.V.Put(TextValue(#238#197#196#207#208#213#211#212#201#205#193#209#32#207#208#197#210#193#195#201#209));
        end else
        if Matches(tmp146,Num(13),nil) then begin
          v134.V.Put(TextValue(#238#197#211#207#215#205#197#211#212#201#205#217#32#212#201#208#217#32#207#208#197#210#193#206#196#207#215));
        end else
        if Matches(tmp146,Num(14),nil) then begin
          v134.V.Put(TextValue(#239#214#201#196#193#204#193#211#216#32#208#197#210#197#205#197#206#206#193#209));
        end else
        if Matches(tmp146,Num(15),nil) then begin
          v134.V.Put(TextValue(#238#197#208#210#193#215#201#204#216#206#207#197#32#215#217#210#193#214#197#206#201#197));
        end else
        if Matches(tmp146,Num(16),nil) then begin
          v134.V.Put(TextValue(#239#214#201#196#193#204#211#209#32#203#207#206#197#195#32#211#212#210#207#203#201));
        end else
        if Matches(tmp146,Num(17),nil) then begin
          v134.V.Put(TextValue(#244#201#208#32#215#217#210#193#214#197#206#201#209#32#206#197#32#211#207#215#205#197#211#212#201#205#32#211#32#212#201#208#207#205#32#208#197#210#197#205#197#206#206#207#202));
        end else
        if Matches(tmp146,Num(18),nil) then begin
          v134.V.Put(TextValue(#238#197#196#207#208#213#211#212#201#205#207#32#215#32#204#207#199#201#222#197#211#203#207#205#32#73#70));
        end else
        if Matches(tmp146,Num(19),nil) then begin
          v134.V.Put(TextValue(#238#197#215#197#210#206#217#202#32#212#201#208#32#215#217#210#193#214#197#206#201#209));
        end else
        if Matches(tmp146,Num(20),nil) then begin
          v134.V.Put(TextValue(#240#207#208#217#212#203#193#32#210#193#211#208#197#222#97#212#193#212#216#32#208#213#211#212#207#202#32#207#194#39#197#203#212));
        end else
        if Matches(tmp146,Num(21),nil) then begin
          v134.V.Put(TextValue(#238#193#210#213#219#197#206#32#208#207#210#209#196#207#203#32#207#208#201#211#193#206#201#202));
        end else
        if Matches(tmp146,Num(22),nil) then begin
          v134.V.Put(TextValue(#239#214#201#196#193#204#207#211#216#32#201#205#209#32#212#201#208#193));
        end else
        if Matches(tmp146,Num(23),nil) then begin
          v134.V.Put(TextValue(#238#197#215#197#210#206#217#202#32#196#201#193#208#193#218#207#206));
        end else
        if Matches(tmp146,Num(24),nil) then begin
          v134.V.Put(TextValue(#239#214#201#196#193#204#111#211#216#32#203#207#206#211#212#193#206#212#206#207#197#32#215#217#210#193#214#197#206#201#197));
        end else
        if Matches(tmp146,Num(25),nil) then begin
          v134.V.Put(TextValue(#239#214#201#196#193#204#211#209#32#201#196#197#206#212#201#198#201#203#193#212#207#210));
        end else
        if Matches(tmp146,Num(26),nil) then begin
          v134.V.Put(TextValue(#244#201#208#32#215#217#210#193#214#197#206#201#209#32#206#197#32#211#207#215#205#197#211#212#201#205#32#211#32#212#201#208#207#205#32#208#193#210#193#205#197#212#210#193));
        end else
        if Matches(tmp146,Num(27),nil) then begin
          v134.V.Put(TextValue(#244#201#208#32#215#217#210#193#214#197#206#201#209#32#196#207#204#214#197#206#32#194#217#212#216#32#195#197#204#217#202));
        end else
        if Matches(tmp146,Num(28),nil) then begin
          v134.V.Put(TextValue(#242#193#218#205#197#210#206#207#211#212#216#32#205#193#211#211#201#215#193#32#206#197#32#205#207#214#197#212#32#194#217#212#216#32#194#207#204#216#219#197#32#212#210#197#200));
        end else
        if Matches(tmp146,Num(29),nil) then begin
          v134.V.Put(TextValue(#239#219#201#194#203#193#32#215#32#207#208#201#211#193#206#201#209#200));
        end else
        if Matches(tmp146,Num(30),nil) then begin
          v134.V.Put(TextValue(#240#193#210#193#205#197#212#210#32#206#197#32#205#207#214#197#212#32#194#217#212#216#32#203#207#206#211#212#193#206#212#207#202));
        end else
        if Matches(tmp146,Num(31),nil) then begin
          v134.V.Put(TextValue(#238#197#32#211#212#207#201#212#32#201#218#215#210#193#221#193#212#216#211#209));
        end else
        if Matches(tmp146,Num(32),nil) then begin
          v134.V.Put(TextValue(#238#193#210#213#219#197#206#193#32#210#193#218#205#197#210#206#207#211#212#216#32#205#193#211#211#201#215#193));
        end else
        if Matches(tmp146,Num(33),nil) then begin
          v134.V.Put(TextValue(#247#217#200#207#196#32#218#193#32#199#210#193#206#201#195#217#32#205#193#211#211#201#215#193));
        end else
        if Matches(tmp146,Num(34),nil) then begin
          v134.V.Put(TextValue(#227#201#203#204#32#206#197#32#205#207#214#197#212#32#218#193#203#193#206#222#201#215#193#212#216#211#209#32#212#193#203#201#205#32#207#208#197#210#193#212#207#210#207#205));
        end else
        if Matches(tmp146,Num(35),nil) then begin
          v134.V.Put(TextValue(#245#32#198#213#206#203#195#201#201#45#198#207#210#205#213#204#217#32#196#207#208#213#211#203#193#197#212#211#209#32#206#197#32#194#207#204#197#197#32#54#32#208#193#210#193#205#197#212#210#207#215));
        end else
        if Matches(tmp146,Num(36),nil) then begin
          v134.V.Put(TextValue(#244#201#208#32#198#207#210#205#213#204#217#32#206#197#32#211#207#215#205#197#211#212#201#205#32#211#32#212#201#208#207#205#32#198#213#206#203#195#201#201));
        end else
        if Matches(tmp146,Num(37),nil) then begin
          v134.V.Put(TextValue(#230#213#206#203#195#201#209#32#206#197#32#205#207#214#197#212#32#194#217#212#216#32#211#215#207#201#205#32#208#193#210#193#205#197#212#210#207#205));
        end else
        if Matches(tmp146,Num(38),nil) then begin
          v134.V.Put(TextValue(#228#215#193#32#207#196#201#206#193#203#207#215#217#200#32#208#193#210#193#205#197#212#210#193));
        end else
        if Matches(tmp146,Num(39),nil) then begin
          v134.V.Put(TextValue(#230#213#206#203#195#201#209#32#206#197#32#205#207#214#197#212#32#194#217#212#216#32#210#197#203#213#210#211#201#215#206#207#202));
        end else
        if Matches(tmp146,Num(40),nil) then begin
          v134.V.Put(TextValue(#238#197#208#210#193#215#201#204#216#206#207#197#32#222#201#211#204#207#32#208#193#210#193#205#197#212#210#207#215));
        end else
        if Matches(tmp146,Num(41),nil) then begin
          v134.V.Put(TextValue(#238#197#215#197#210#206#207#197#32#203#204#192#222#197#215#207#197#32#211#204#207#215#207));
        end else
        if Matches(tmp146,Num(42),nil) then begin
          v134.V.Put(TextValue(#245#208#210#207#211#212#201#212#197#32#215#217#210#193#214#197#206#201#197#44#32#206#197#32#200#215#193#212#193#197#212#32#211#212#197#203#193));
        end else
        if Matches(tmp146,Num(43),nil) then begin
          v134.V.Put(TextValue(#247#32#211#212#210#207#203#197#32#208#210#207#196#207#204#214#197#206#201#209#32#215#32#54#45#207#202#32#208#207#218#201#195#201#201#32#207#214#201#196#193#204#211#209#32#206#197#32#39#48#39));
        end else
        if Matches(tmp146,Num(44),nil) then begin
          v134.V.Put(TextValue(#238#197#196#207#208#213#211#212#201#205#207#32#215#32#199#204#193#215#206#207#205#32#205#207#196#213#204#197));
        end else
        if Matches(tmp146,Num(45),nil) then begin
          v134.V.Put(TextValue(#243#204#201#219#203#207#205#32#205#206#207#199#207#32#208#193#210#193#205#197#212#210#207#215#45#215#217#210#193#214#197#206#201#202));
        end else
        if Matches(tmp146,Num(46),nil) then begin
          v134.V.Put(TextValue(#238#197#32#205#207#199#213#32#201#211#208#207#204#216#218#207#215#193#216#32#208#193#210#193#205#197#212#210#32#208#207#196#208#210#207#199#210#193#205#205#217#32#215#32#220#212#207#205#32#203#193#222#197#211#212#215#197));
        end else
        if Matches(tmp146,Num(47),nil) then begin
          v134.V.Put(TextValue(#239#214#201#196#193#204#207#211#216#32#70#85#78#67#84#73#79#78#32#201#204#201#32#83#85#66#82#79#85#84#73#78#69));
        end else
        if Matches(tmp146,Num(48),nil) then begin
          v134.V.Put(TextValue(#247#32#210#193#218#196#197#204#197#32#70#79#82#87#65#82#68#32#207#214#201#196#193#204#207#211#216#32#68#73#77#69#78#83#73#79#78#44#32#207#208#201#211#193#206#201#197#32#212#201#208#193#32#201#204#201#32#69#78#68));
        end else
        if Matches(tmp146,Num(49),nil) then begin
          v134.V.Put(TextValue(#240#207#196#208#210#207#199#210#193#205#205#193#32#206#197#32#205#207#214#197#212#32#194#217#212#216#32#211#215#207#201#205#32#208#193#210#193#205#197#212#210#207#205));
        end else
        if Matches(tmp146,Num(50),nil) then begin
          v134.V.Put(TextValue(#240#207#196#208#210#207#199#210#193#205#205#193#32#83#85#66#82#79#85#84#73#78#69#32#206#197#32#205#207#196#214#197#212#32#207#194#204#193#196#193#212#216#32#212#201#208#207#205));
        end else
        if Matches(tmp146,Num(51),nil) then begin
          v134.V.Put(TextValue(#239#208#201#211#193#206#201#197#32#70#79#82#87#65#82#68#32#206#197#32#196#207#204#214#206#207#32#215#211#212#210#197#222#193#212#216#211#209#32#215#206#213#212#210#201#32#205#207#196#213#204#209));
        end else
        if Matches(tmp146,Num(52),nil) then begin
          v134.V.Put(TextValue(#244#201#208#207#205#32#205#207#214#197#212#32#207#194#204#193#196#193#212#216#32#212#207#204#216#203#207#32#208#207#196#208#210#207#199#210#193#205#205#193#45#198#213#206#203#195#201#209));
        end else
        if Matches(tmp146,Num(53),nil) then begin
          v134.V.Put(TextValue(#239#214#201#196#193#204#207#211#216#32#201#205#209#32#208#197#210#197#205#197#206#206#207#202#32#201#204#201#32#205#193#211#211#201#215#193));
        end else
        if Matches(tmp146,Num(54),nil) then begin
          v134.V.Put(TextValue(#240#193#210#193#205#197#212#210#207#215#32#213#32#208#207#196#208#210#207#199#210#193#205#205#217#32#194#207#204#216#219#197#44#32#222#197#205#32#207#208#201#211#193#206#207));
        end else
        if Matches(tmp146,Num(55),nil) then begin
          v134.V.Put(TextValue(#247#205#197#211#212#207#32#208#197#210#197#205#197#206#206#207#202#32#208#207#196#211#212#193#215#204#197#206#32#205#193#211#211#201#215));
        end else
        if Matches(tmp146,Num(56),nil) then begin
          v134.V.Put(TextValue(#247#205#197#211#212#207#32#205#193#211#211#201#215#193#32#208#207#196#211#212#193#215#204#197#206#193#32#208#197#210#197#205#197#206#206#193#209));
        end else
        if Matches(tmp146,Num(57),nil) then begin
          v134.V.Put(TextValue(#239#214#201#196#193#204#207#211#216#32#201#205#209#32#205#193#211#211#201#215#193));
        end else
        if Matches(tmp146,Num(58),nil) then begin
          v134.V.Put(TextValue(#238#197#32#206#193#202#196#197#206#193#32#205#197#212#203#193#32#198#207#210#205#193#212#193));
        end else
        if Matches(tmp146,Num(59),nil) then begin
          v134.V.Put(TextValue(#70#79#82#77#65#84#32#194#197#218#32#205#197#212#203#201));
        end else
        if Matches(tmp146,Num(60),nil) then begin
          v134.V.Put(TextValue(#239#214#201#196#193#204#193#211#216#32#211#212#210#207#203#193));
        end else
        begin
          v134.V.Put(TextValue(#238#197#218#206#193#203#207#205#193#209#32#69#114#114#111#114#44#32#203#207#205#208#44));
        end;
        H.Call('StdIO.Show',[v134]);
        p135([]);
      end;
      function p147(const A: array of ICell): ICell; { ErrorId }
      var
        v148: ICell;
        v149: ICell;
        tmp150: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v148:=A[0].V.Clone;
        v149:=H.NewValue('fScan.Idname');
        Builtin('INC',[H.Lookup('fScan.ErrorCo')]);
        tmp150 := v148.V.Clone;
        if Matches(tmp150,Num(0),nil) then begin
          v134.V.Put(TextValue(#238#197#32#205#207#214#197#212#32#207#194#204#193#196#193#212#216#32#218#206#193#222#197#206#201#197#205#58));
        end else
        if Matches(tmp150,Num(1),nil) then begin
          v134.V.Put(TextValue(#240#207#215#212#207#210#206#207#32#207#194#39#209#215#204#197#206#32#207#194#39#197#203#212#58#32));
        end else
        if Matches(tmp150,Num(3),nil) then begin
          v134.V.Put(TextValue(#238#197#212#32#207#212#203#210#217#215#193#192#221#197#199#207#32#207#208#197#210#193#212#207#210#193#32#73#70#32#201#204#201#32#69#76#83#69#32#73#70#32#196#204#209));
        end else
        if Matches(tmp150,Num(4),nil) then begin
          v134.V.Put(TextValue(#238#197#204#216#218#209#32#208#197#210#197#196#193#215#193#212#216#32#213#208#210#193#215#204#197#206#201#197#32#206#193#32#207#208#197#210#193#212#207#210));
        end else
        if Matches(tmp150,Num(5),nil) then begin
          v134.V.Put(TextValue(#252#212#207#32#206#197#32#198#213#206#203#195#201#209#58));
        end else
        if Matches(tmp150,Num(6),nil) then begin
          v134.V.Put(TextValue(#244#201#208#32#208#193#210#193#205#197#212#210#193#32#206#197#32#211#207#207#212#215#197#212#211#212#215#213#197#212#32#212#201#208#213#32#208#197#210#197#205#197#206#206#207#202));
        end else
        if Matches(tmp150,Num(7),nil) then begin
          v134.V.Put(TextValue(#240#207#196#208#210#207#199#210#193#205#205#193#32#213#214#197#32#194#217#204#193#32#207#208#201#211#193#206#193#58));
        end else
        if Matches(tmp150,Num(8),nil) then begin
          v134.V.Put(TextValue(#238#197#32#209#215#204#209#197#212#211#209#32#208#193#210#193#205#197#212#210#207#205#58));
        end else
        if Matches(tmp150,Num(9),nil) then begin
          v134.V.Put(TextValue(#238#197#207#208#201#211#193#206#206#193#209#32#208#207#196#208#210#207#199#210#193#205#205#193#58));
        end else
        if Matches(tmp150,Num(10),nil) then begin
          v134.V.Put(TextValue(#238#197#32#205#207#214#197#212#32#194#217#212#216#32#208#207#196#208#210#207#199#210#193#205#205#207#202#45#198#213#206#203#195#201#197#202#58));
        end else
        begin
          v134.V.Put(TextValue(#238#197#218#206#193#203#207#205#193#209#32#69#114#114#111#114#73#100#44#32#203#207#205#208#44));
        end;
        H.Call('StdIO.WriteString',[v134]);
        H.Call('fScan.IdStr',[H.Lookup('fScan.idno'),v149]);
        H.Call('StdIO.Write',[Character(32)]);
        H.Call('StdIO.Show',[v149]);
        p135([]);
      end;
      function p151(const A: array of ICell): ICell; { FAULT }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('StdIO.Show',[TextValue(#230#193#212#193#204#216#206#207#44#32#203#207#205#208#201#204#209#195#201#209#32#208#210#197#210#215#193#206#193)]);
        Builtin('HALT',[]);
      end;
      function p152(const A: array of ICell): ICell; { Fault }
      var
        v153: ICell;
        tmp154: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v153:=A[0].V.Clone;
        tmp154 := v153.V.Clone;
        if Matches(tmp154,Num(0),nil) then begin
          v134.V.Put(TextValue(#238#197#32#200#215#193#212#193#197#212#32#194#213#198#197#210#193#32#196#204#209#32#199#197#206#197#210#201#210#213#197#205#207#199#207#32#203#207#196#193));
        end else
        if Matches(tmp154,Num(1),nil) then begin
          v134.V.Put(TextValue(#230#213#206#203#195#201#209#32#206#197#32#205#207#214#197#212#32#194#217#212#216#32#205#193#211#211#201#215#207#205));
        end else
        if Matches(tmp154,Num(2),nil) then begin
          v134.V.Put(TextValue(#230#213#206#203#195#201#209#32#206#197#32#205#207#214#197#212#32#194#217#212#216#32#208#193#210#193#205#197#212#210#207#205));
        end else
        if Matches(tmp154,Num(3),nil) then begin
          v134.V.Put(TextValue(#240#207#196#208#210#207#199#210#193#205#205#193#32#215#211#212#210#197#222#193#197#212#211#209#32#215#212#207#210#207#202#32#210#193#218));
        end else
        if Matches(tmp154,Num(4),nil) then begin
          v134.V.Put(TextValue(#239#214#201#196#193#204#207#211#216#32#201#205#209#32#208#207#196#208#210#207#199#210#193#205#205#217));
        end else
        if Matches(tmp154,Num(5),nil) then begin
          v134.V.Put(TextValue(#240#213#211#212#207#202#32#198#193#202#204));
          H.Call('StdIO.Show',[v134]);
          Builtin('HALT',[]);
        end else
        if Matches(tmp154,Num(6),nil) then begin
          v134.V.Put(TextValue(#243#204#201#219#203#207#205#32#205#206#207#199#207#32#211#212#210#207#203#45#208#210#207#196#207#204#214#197#206#201#202));
        end else
        if Matches(tmp154,Num(7),nil) then begin
          v134.V.Put(TextValue(#238#197#32#218#193#203#210#217#212#207#32#212#197#204#207#32#68#79#45#195#201#203#204#193));
        end else
        if Matches(tmp154,Num(8),nil) then begin
          v134.V.Put(TextValue(#238#197#32#218#193#203#210#217#212#207#32#212#197#204#207#32#211#212#210#213#203#212#213#210#206#207#199#207#32#73#70#45#207#208#197#210#193#212#207#210#193));
        end else
        if Matches(tmp154,Num(9),nil) then begin
          v134.V.Put(TextValue(#238#197#196#207#208#213#211#212#201#205#217#32#196#215#193#32#199#204#193#215#206#217#200#32#205#207#196#213#204#209));
        end else
        if Matches(tmp154,Num(10),nil) then begin
          v134.V.Put(TextValue(#240#213#211#212#207#202#32#211#212#197#203#59#203#207#205#208#46));
        end else
        if Matches(tmp154,Num(11),nil) then begin
          v134.V.Put(TextValue(#228#207#204#214#197#206#32#194#217#212#216#32#200#207#212#209#32#194#217#32#207#196#201#206#32#207#208#197#210#193#212#207#210));
        end else
        if Matches(tmp154,Num(12),nil) then begin
          v134.V.Put(TextValue(#238#197#207#214#201#196#193#206#206#217#202#32#203#207#206#197#195#32#201#211#200#207#196#206#207#199#207#32#212#197#203#211#212#193#46));
        end else
        if Matches(tmp154,Num(13),nil) then begin
          v134.V.Put(TextValue(#238#197#212#32#208#193#205#209#212#201#32#196#204#209#32#203#213#222#201#59#32#203#207#205#208#46));
        end else
        if Matches(tmp154,Num(14),nil) then begin
          v134.V.Put(TextValue(#240#207#208#217#212#203#193#32#211#207#218#196#193#212#216#32#69#109#112#116#121#45#207#194#39#197#203#212#59#32#203#207#205#208#46));
        end else
        if Matches(tmp154,Num(15),nil) then begin
          v134.V.Put(TextValue(#240#207#208#217#212#203#193#32#210#193#211#208#193#203#207#215#193#212#216#32#69#109#112#116#121#45#207#194#39#197#203#212#59#32#203#207#205#208#46));
        end else
        if Matches(tmp154,Num(16),nil) then begin
          v134.V.Put(TextValue(#240#207#208#217#212#203#193#32#213#196#193#204#201#212#216#32#208#213#211#212#207#202#32#207#194#39#197#203#212#59#32#203#207#205#208#46));
        end else
        if Matches(tmp154,Num(17),nil) then begin
          v134.V.Put(TextValue(#238#229#32#242#229#225#236#233#250#239#247#225#238#239));
        end else
        begin
          v134.V.Put(TextValue(#238#197#215#197#210#206#217#202#32#208#193#210#193#205#197#212#210#32#70#97#117#108#116#59#32#203#207#205#208));
        end;
        H.Call('StdIO.Show',[v134]);
        p135([]);
        p151([]);
      end;
      function p155(const A: array of ICell): ICell; { VisSy }
      var
        v156: ICell;
        v157: ICell;
        tmp158: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v156:=A[0].V.Clone;
        v157:=A[1];
        tmp158 := v156.V.Clone;
        if Matches(tmp158,H.Lookup('fScan.lpar'),nil) then begin
          v157.V.Put(TextValue(#39#40#39));
        end else
        if Matches(tmp158,H.Lookup('fScan.rpar'),nil) then begin
          v157.V.Put(TextValue(#39#41#39));
        end else
        if Matches(tmp158,H.Lookup('fScan.coma'),nil) then begin
          v157.V.Put(TextValue(#39#44#39));
        end else
        if Matches(tmp158,H.Lookup('fScan.eqv'),nil) then begin
          v157.V.Put(TextValue(#39#61#39));
        end else
        if Matches(tmp158,H.Lookup('fScan.plus'),nil) then begin
          v157.V.Put(TextValue(#39#43#39));
        end else
        if Matches(tmp158,H.Lookup('fScan.minus'),nil) then begin
          v157.V.Put(TextValue(#39#45#39));
        end else
        if Matches(tmp158,H.Lookup('fScan.slash'),nil) then begin
          v157.V.Put(TextValue(#39#47#39));
        end else
        if Matches(tmp158,H.Lookup('fScan.times'),nil) then begin
          v157.V.Put(TextValue(#39#42#39));
        end else
        if Matches(tmp158,H.Lookup('fScan.power'),nil) then begin
          v157.V.Put(TextValue(#39#42#42#39));
        end else
        begin
          H.Call('StdIO.WriteString',[TextValue(#32#254#212#207#45#212#207#32#206#197#32#212#207#32#215#32#86#105#115#83#121#32)]);
        end;
      end;
      function p159(const A: array of ICell): ICell; { Expected }
      var
        v160: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v160:=A[0].V.Clone;
        p155([v160,v131]);
        Builtin('INC',[H.Lookup('fScan.ErrorCo')]);
        H.Call('StdIO.print',[TextValue(#207#214#201#196#193#204#207#211#216#32#37#115#92#110),v131]);
        p135([]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v133:=Num(6);
      v134:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    end;
    function p161(const A: array of ICell): ICell; { Getch }
    begin
      Result:=nil;
      CheckCount(A,0);
      v5.V.Put(v3.V.Item(v4.V.N));
      Builtin('INC',[v4]);
      while ArcBinary('=',v5,Character(32)).V.Truth do begin
        ExCheckpoint;
        v5.V.Put(v3.V.Item(v4.V.N));
        Builtin('INC',[v4]);
      end;
    end;
    function p162(const A: array of ICell): ICell; { GetKW }
    var
      v163: ICell;
      v164: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v163:=Scalar('INTEGER');
      v164:=H.NewValue('fScan.Idname');
      v164.V.Item(Num(0).V.N).V.Put(v5);
      v163.V.Put(Num(1));
      p161([]);
      v10.V.Put(Bool(False));
      while CastTo(Scalar('BOOLEAN'),v15.V.Item(v5.V.N)).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v163,Num(4)).V.Truth then begin
          v164.V.Item(Num(4).V.N).V.Put(v1);
          if ArcBinary('=',v164,v17).V.Truth then begin
            H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.call'));
            Exit;
          end;
        end;
        if ArcBinary('=',v163,Num(15)).V.Truth then begin
          H.Call('fScan.Error',[Num(5)]);
          v164.V.Item(Num(15).V.N).V.Put(v1);
          H.Call('StdIO.Show',[v164]);
          H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.invKW'));
          Exit;
        end;
        v164.V.Item(v163.V.N).V.Put(v5);
        Builtin('INC',[v163]);
        p161([]);
      end;
      v164.V.Item(v163.V.N).V.Put(v1);
      v163.V.Put(H.Call('fScan.Find',[v164]));
      H.Lookup('fScan.sy').V.Put(H.Call('fScan.WhatSy?',[v163]));
    end;
    function p165(const A: array of ICell): ICell; { GetIdent }
    var
      v166: ICell;
      v167: ICell;
      v168: ICell;
      tmp169: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v166:=H.NewValue('fScan.Idname');
      v167:=Scalar('INTEGER');
      v168:=Scalar('INTEGER');
      tmp169 := v14.V.Clone;
      if Matches(tmp169,H.Lookup('fScan.kw'),nil) then begin
        p162([]);
        if ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fScan.invKW')).V.Truth then begin
          H.Call('fScan.Error',[Num(41)]);
        end;
      end else
      if Matches(tmp169,H.Lookup('fScan.ass'),nil) then begin
        v166.V.Item(Num(0).V.N).V.Put(v5);
        v167.V.Put(Num(1));
        p161([]);
        while Bool(CastTo(Scalar('BOOLEAN'),v16.V.Item(v5.V.N)).V.Truth or CastTo(Scalar('BOOLEAN'),v15.V.Item(v5.V.N)).V.Truth).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',v167,Num(15)).V.Truth then begin
            H.Call('fScan.Error',[Num(5)]);
            v166.V.Item(Num(15).V.N).V.Put(v1);
            H.Call('StdIO.Show',[v166]);
            H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.invKW'));
            Exit;
          end;
          v166.V.Item(v167.V.N).V.Put(v5);
          Builtin('INC',[v167]);
          p161([]);
        end;
        v166.V.Item(v167.V.N).V.Put(v1);
        v10.V.Put(Bool(False));
        H.Lookup('fScan.idno').V.Put(H.Call('fScan.StrId',[v166]));
        H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.id'));
      end else
      if Matches(tmp169,H.Lookup('fScan.dcl'),nil) then begin
        v166.V.Item(Num(0).V.N).V.Put(v5);
        v167.V.Put(Num(1));
        v166.V.Item(Num(1).V.N).V.Put(v1);
        H.Lookup('fScan.sy').V.Put(H.Call('fScan.WhatSy?',[H.Call('fScan.Find',[v166])]));
        while ArcBinary('>',Builtin('ORD',[H.Lookup('fScan.sy')]),Builtin('ORD',[H.Lookup('fScan.dim')])).V.Truth do begin
          ExCheckpoint;
          p161([]);
          if Bool(ArcBinary('=',v5,v1).V.Truth or ArcBinary('=',v167,Num(11)).V.Truth).V.Truth then begin
            H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.invKW'));
            Exit;
          end;
          v166.V.Item(v167.V.N).V.Put(v5);
          Builtin('INC',[v167]);
          v166.V.Item(v167.V.N).V.Put(v1);
          v168.V.Put(H.Call('fScan.Find',[v166]));
          H.Lookup('fScan.sy').V.Put(H.Call('fScan.WhatSy?',[v168]));
        end;
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p170(const A: array of ICell): ICell; { GetString }
    var
      v171: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v171:=Scalar('INTEGER');
      v171.V.Put(Num(0));
      repeat
        ExCheckpoint;
        v5.V.Put(v3.V.Item(v4.V.N));
        Builtin('INC',[v4]);
        if ArcBinary('=',v5,v1).V.Truth then begin
          H.Call('fScan.Error',[Num(1)]);
          Exit;
        end;
        H.Lookup('fScan.Sval').V.Item(v171.V.N).V.Put(v5);
        Builtin('INC',[v171]);
      until ArcBinary('=',v5,TextValue(#39)).V.Truth;
      H.Lookup('fScan.Sval').V.Item(ArcBinary('-',v171,Num(1)).V.N).V.Put(v1);
      H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.stringconst'));
    end;
    function p172(const A: array of ICell): ICell; { Fraction }
    var
      v173: ICell;
      v174: ICell;
      v175: ICell;
      v176: ICell;
      v177: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v173:=A[0].V.Clone;
      v174:=Scalar('REAL');
      v175:=Scalar('REAL');
      v176:=Scalar('INTEGER');
      v177:=Scalar('INTEGER');
      if ArcBinary('=',v5,TextValue(#46)).V.Truth then begin
        p161([]);
      end;
      H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.realconst'));
      H.Lookup('fScan.Ival').V.Put(CastTo(Scalar('INTEGER'),ArcReal(1.0)));
      v174.V.Put(H.Call('fScan.FLOAT',[v173]));
      v175.V.Put(ArcReal(1.0));
      while ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v5]),Builtin('ORD',[TextValue(#48)])),AddRange(Scalar('BITSET'),Num(0),Num(9))).V.Truth do begin
        ExCheckpoint;
        v175.V.Put(ArcBinary('/',v175,ArcReal(10.0)));
        if ArcBinary('>=',v175,H.Lookup('CONSTS.Delta')).V.Truth then begin
          v174.V.Put(ArcBinary('+',v174,ArcBinary('*',H.Call('fScan.FLOAT',[ArcBinary('-',Builtin('ORD',[v5]),Builtin('ORD',[TextValue(#48)]))]),v175)));
        end
        else begin
          H.Call('fScan.Error',[Num(61)]);
        end;
        p161([]);
      end;
      if ArcBinary('=',Builtin('CAP',[v5]),TextValue(#69)).V.Truth then begin
        p161([]);
        v177.V.Put(ArcUnary('+',Num(1)));
        if ArcBinary('=',v5,TextValue(#45)).V.Truth then begin
          v177.V.Put(ArcUnary('-',Num(1)));
          p161([]);
        end
        else
        if ArcBinary('=',v5,TextValue(#43)).V.Truth then begin
          p161([]);
        end;
        v176.V.Put(Num(0));
        while ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v5]),Builtin('ORD',[TextValue(#48)])),AddRange(Scalar('BITSET'),Num(0),Num(9))).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('<',v176,Num(255)).V.Truth then begin
            v176.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v176,Num(10)),Builtin('ORD',[v5])),Builtin('ORD',[TextValue(#48)])));
          end;
          p161([]);
        end;
        if ArcBinary('>',v176,Num(40)).V.Truth then begin
          H.Call('fScan.Error',[Num(61)]);
          Exit;
        end;
        while ArcBinary('>',v176,Num(0)).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('>',v177,Num(0)).V.Truth then begin
            if ArcBinary('>',v174,ArcBinary('/',H.Lookup('CONSTS.MaxReal'),ArcReal(10.0))).V.Truth then begin
              H.Call('fScan.Error',[Num(61)]);
              Exit;
            end;
            v174.V.Put(ArcBinary('*',v174,ArcReal(10.0)));
          end
          else begin
            if ArcBinary('<',v174,H.Lookup('CONSTS.Delta')).V.Truth then begin
              H.Call('fScan.Error',[Num(61)]);
              Exit;
            end;
            v174.V.Put(ArcBinary('/',v174,ArcReal(10.0)));
          end;
          Builtin('DEC',[v176]);
        end;
      end;
      H.Lookup('fScan.Ival').V.Put(CastTo(Scalar('INTEGER'),v174));
      H.Lookup('fScan.Rval').V.Put(v174);
    end;
    function p178(const A: array of ICell): ICell; { GetConst }
    var
      v179: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v179:=Scalar('INTEGER');
      H.Lookup('fScan.Ival').V.Put(Num(0));
      while CastTo(Scalar('BOOLEAN'),v16.V.Item(v5.V.N)).V.Truth do begin
        ExCheckpoint;
        v179.V.Put(ArcBinary('-',Builtin('ORD',[v5]),Builtin('ORD',[TextValue(#48)])));
        if ArcBinary('>=',H.Lookup('fScan.Ival'),ArcBinary('DIV',ArcBinary('-',Builtin('MAX',[Scalar('INTEGER')]),v179),Num(10))).V.Truth then begin
          H.Call('fScan.Error',[Num(61)]);
        end
        else begin
          H.Lookup('fScan.Ival').V.Put(ArcBinary('+',ArcBinary('*',H.Lookup('fScan.Ival'),Num(10)),v179));
        end;
        p161([]);
      end;
      H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.const'));
      if Bool(ArcBinary('=',v5,TextValue(#46)).V.Truth or ArcBinary('=',Builtin('CAP',[v5]),TextValue(#69)).V.Truth).V.Truth then begin
        p172([H.Lookup('fScan.Ival')]);
      end;
      v10.V.Put(Bool(False));
    end;
    function p180(const A: array of ICell): ICell; { GetSy }
    var
      v181: ICell;
      v182: ICell;
      tmp183: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v181:=H.NewValue('fScan.Idname');
      v182:=Scalar('INTEGER');
      if v10.V.Truth then begin
        p161([]);
      end
      else begin
        v10.V.Put(Bool(True));
      end;
      tmp183 := v5.V.Clone;
      if Matches(tmp183,v1,nil) then begin
        H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.EOL'));
      end else
      if Matches(tmp183,TextValue(#40),nil) then begin
        H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.lpar'));
      end else
      if Matches(tmp183,TextValue(#44),nil) then begin
        H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.coma'));
      end else
      if Matches(tmp183,TextValue(#43),nil) then begin
        H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.plus'));
      end else
      if Matches(tmp183,TextValue(#47),nil) then begin
        H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.slash'));
      end else
      if Matches(tmp183,TextValue(#41),nil) then begin
        H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.rpar'));
      end else
      if Matches(tmp183,TextValue(#45),nil) then begin
        H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.minus'));
      end else
      if Matches(tmp183,TextValue(#58),nil) then begin
        H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.col'));
      end else
      if Matches(tmp183,TextValue(#61),nil) then begin
        H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.eqv'));
      end else
      if Matches(tmp183,TextValue(#39),nil) then begin
        p170([]);
      end else
      if Matches(tmp183,TextValue(#48),TextValue(#57)) then begin
        p178([]);
      end else
      if Matches(tmp183,TextValue(#46),nil) then begin
        p161([]);
        p162([]);
        if Bool(ArcBinary('<',Builtin('ORD',[H.Lookup('fScan.sy')]),Builtin('ORD',[H.Lookup('fScan.lt')])).V.Truth or ArcBinary('=',H.Lookup('fScan.sy'),H.Lookup('fScan.invKW')).V.Truth).V.Truth then begin
          H.Call('fScan.Error',[Num(2)]);
        end
        else begin
          v10.V.Put(Bool(True));
          if ArcBinary('#',v5,TextValue(#46)).V.Truth then begin
            H.Call('fScan.Error',[Num(3)]);
          end;
        end;
      end else
      if Matches(tmp183,TextValue(#42),nil) then begin
        p161([]);
        if ArcBinary('=',v5,TextValue(#42)).V.Truth then begin
          H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.power'));
        end
        else begin
          H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.times'));
          v10.V.Put(Bool(False));
        end;
      end else
      begin
        if ArcUnary('NOT',CastTo(Scalar('BOOLEAN'),v15.V.Item(v5.V.N))).V.Truth then begin
          H.Call('fScan.Error',[Num(0)]);
          H.Lookup('fScan.sy').V.Put(H.Lookup('fScan.invKW'));
          Exit;
        end
        else begin
          p165([]);
        end;
      end;
    end;
    function p184(const A: array of ICell): ICell; { Digit? }
    var
      v185: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v185:=A[0].V.Clone;
      Exit(ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v185]),Builtin('ORD',[TextValue(#48)])),AddRange(Scalar('BITSET'),Num(0),Num(9))).V.Clone);
    end;
    function p186(const A: array of ICell): ICell; { Letter? }
    var
      v187: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v187:=A[0].V.Clone;
      Exit(Bool(Bool(Bool(Bool(ArcBinary('>=',Builtin('ORD',[v187]),Builtin('ORD',[TextValue(#65)])).V.Truth and ArcBinary('<=',Builtin('ORD',[v187]),Builtin('ORD',[TextValue(#90)])).V.Truth).V.Truth or Bool(ArcBinary('>=',Builtin('ORD',[v187]),Builtin('ORD',[TextValue(#97)])).V.Truth and ArcBinary('<=',Builtin('ORD',[v187]),Builtin('ORD',[TextValue(#122)])).V.Truth).V.Truth).V.Truth or Bool(ArcBinary('>=',Builtin('ORD',[v187]),Num(192)).V.Truth and ArcBinary('<=',Builtin('ORD',[v187]),Builtin('ORD',[TextValue(#254)])).V.Truth).V.Truth).V.Truth or Bool(ArcBinary('>=',Builtin('ORD',[v187]),Builtin('ORD',[TextValue(#192)])).V.Truth and ArcBinary('<=',Builtin('ORD',[v187]),Builtin('ORD',[TextValue(#222)])).V.Truth).V.Truth).V.Clone);
    end;
    function p188(const A: array of ICell): ICell; { GetLetter }
    var
      v189: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v189:=A[0];
      if v10.V.Truth then begin
        p161([]);
      end
      else begin
        v10.V.Put(Bool(True));
      end;
      if CastTo(Scalar('BOOLEAN'),v15.V.Item(v5.V.N)).V.Truth then begin
        v189.V.Put(v5);
        Exit(Bool(True).V.Clone);
      end
      else begin
        H.Call('fScan.Error',[Num(0)]);
        Exit(Bool(False).V.Clone);
      end;
    end;
    function p190(const A: array of ICell): ICell; { MarkPos }
    begin
      Result:=nil;
      CheckCount(A,0);
      v8.V.Put(v4);
      v11.V.Put(v10);
    end;
    function p191(const A: array of ICell): ICell; { BackUp }
    begin
      Result:=nil;
      CheckCount(A,0);
      v4.V.Put(v8);
      v5.V.Put(v3.V.Item(ArcBinary('-',v4,Num(1)).V.N));
      v10.V.Put(v11);
    end;
    function p192(const A: array of ICell): ICell; { MarkPos1 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v9.V.Put(v4);
      v12.V.Put(v10);
    end;
    function p193(const A: array of ICell): ICell; { BackUp1 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v4.V.Put(v9);
      v5.V.Put(v3.V.Item(ArcBinary('-',v4,Num(1)).V.N));
      v10.V.Put(v12);
    end;
    function p197(const A: array of ICell): ICell; { ContinueString? }
    var
      v198: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v198:=Scalar('INTEGER');
      v195.V.Put(H.Call('StdIO.GetS',[v7,v194]));
      Builtin('INC',[v13]);
      if ArcBinary('=',v195,Num(0)).V.Truth then begin
        v196.V.Put(Bool(True));
        Exit(Bool(False).V.Clone);
      end;
      v5.V.Put(v194.V.Item(Num(0).V.N));
      v198.V.Put(Num(0));
      if Bool(ArcBinary('=',v5,TextValue(#67)).V.Truth or ArcBinary('=',v5,v1).V.Truth).V.Truth then begin
        Exit(p197([]).V.Clone);
      end;
      while ArcBinary('=',v5,Character(32)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v198]);
        v5.V.Put(v194.V.Item(v198.V.N));
      end;
      if ArcBinary('#',v198,Num(5)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end
      else
      if ArcBinary('=',v5,TextValue(#48)).V.Truth then begin
        H.Call('fScan.Error',[Num(43)]);
      end
      else begin
        Exit(Bool(True).V.Clone);
      end;
    end;
    function p199(const A: array of ICell): ICell; { GetFStr }
    var
      v200: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v200:=Scalar('INTEGER');
      H.Call('KRONOS.MOVE',[Builtin('ADR',[v3]),Builtin('ADR',[v194]),ArcBinary('DIV',ArcBinary('+',v195,Num(3)),Num(4))]);
      v4.V.Put(ArcBinary('-',v195,Num(1)));
      while p197([]).V.Truth do begin
        ExCheckpoint;
        v200.V.Put(Num(6));
        v5.V.Put(v194.V.Item(Num(6).V.N));
        while ArcBinary('#',v5,v1).V.Truth do begin
          ExCheckpoint;
          v3.V.Item(v4.V.N).V.Put(v5);
          Builtin('INC',[v200]);
          v5.V.Put(v194.V.Item(v200.V.N));
          Builtin('INC',[v4]);
          if ArcBinary('=',v4,v2).V.Truth then begin
            H.Call('fScan.Fault',[Num(6)]);
          end;
        end;
        v3.V.Item(v4.V.N).V.Put(v1);
      end;
    end;
    function p201(const A: array of ICell): ICell; { NewLine }
    var
      v202: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v202:=Scalar('INTEGER');
      if H.Lookup('fScan.BuffIsEmpty').V.Truth then begin
        H.Call('fScan.Fault',[Num(12)]);
      end;
      p199([]);
      H.Lookup('fScan.BuffIsEmpty').V.Put(v196);
      v202.V.Put(Num(0));
      v4.V.Put(Num(0));
      p161([]);
      if ArcBinary('<',v4,Num(6)).V.Truth then begin
        while Bool(CastTo(Scalar('BOOLEAN'),v16.V.Item(v5.V.N)).V.Truth and ArcBinary('<',v4,Num(6)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v202.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v202,Num(10)),Builtin('ORD',[v5])),Builtin('ORD',[TextValue(#48)])));
          v5.V.Put(v3.V.Item(v4.V.N));
          Builtin('INC',[v4]);
        end;
        if ArcBinary('=',v202,Num(0)).V.Truth then begin
          H.Call('fScan.Error',[Num(4)]);
        end;
        if ArcBinary('=',v5,Character(32)).V.Truth then begin
          p161([]);
        end;
      end;
      if ArcBinary('<',v4,Num(7)).V.Truth then begin
        H.Call('fScan.Error',[Num(6)]);
        v4.V.Put(Num(6));
        v10.V.Put(Bool(True));
        Exit;
      end;
      H.Lookup('fScan.Label').V.Put(v202);
      v10.V.Put(Bool(False));
      p190([]);
      Exit;
    end;
    function p203(const A: array of ICell): ICell; { SetWork }
    var
      v204: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v204:=A[0].V.Clone;
      v14.V.Put(v204);
    end;
    function p205(const A: array of ICell): ICell; { InitScan }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fScan.InitObjects',[]);
      H.Call('fScan.InitHeap',[]);
      H.Call('fScan.InitId',[]);
      H.Lookup('fScan.ErrorCo').V.Put(Num(0));
    end;
    function p206(const A: array of ICell): ICell; { InitZeroScan }
    var
      v207: ICell;
      v208: ICell;
      tmp209: Integer;
      tmp210: Integer;
      tmp211: Integer;
      tmp212: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v207:=Scalar('INTEGER');
      v208:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v5.V.Put(Character(0));
      tmp209 := Character(255).V.N;
      tmp210 := Num(1).V.N;
      while InLoop(v5,tmp209,tmp210) do begin
        ExCheckpoint;
        v15.V.Item(v5.V.N).V.Put(CastTo(Scalar('CHAR'),p186([v5])));
        Advance(v5,tmp210);
      end;
      v5.V.Put(Character(0));
      tmp211 := Character(255).V.N;
      tmp212 := Num(1).V.N;
      while InLoop(v5,tmp211,tmp212) do begin
        ExCheckpoint;
        v16.V.Item(v5.V.N).V.Put(CastTo(Scalar('CHAR'),p184([v5])));
        Advance(v5,tmp212);
      end;
      H.Call('StdIO.WriteLn',[]);
      H.Call('Args.ScanFlags',[]);
      H.Call('Args.TakeWord',[v6]);
      H.Call('StdIO.WriteString',[TextValue(#32#32#70#79#82#84#82#65#78#45#75#82#79#78#79#83#32#47#49#49#45#65#112#114#45#56#55#47#32)]);
      H.Call('FileNames.ChangeExt',[v6,TextValue(#102)]);
      H.Call('StdIO.print',[TextValue(#34#37#115#34#92#110),v6]);
      v7.V.Put(H.Call('StdIO.Open',[v6]));
      if ArcBinary('<',v7,Num(0)).V.Truth then begin
        H.Call('StdIO.Why?',[v7,v208]);
        H.Call('StdIO.print',[TextValue(#37#115#37#115#92#110),v6,v208]);
        Builtin('HALT',[]);
      end;
      v18.V.Put(H.Call('Args.Flag?',[TextValue(#100)]));
      v207.V.Put(Num(0));
      repeat
        ExCheckpoint;
        H.Lookup('fGen.codfile').V.Item(v207.V.N).V.Put(v6.V.Item(v207.V.N));
        Builtin('INC',[v207]);
      until ArcBinary('=',v6.V.Item(v207.V.N),TextValue(#46)).V.Truth;
      H.Lookup('fGen.codfile').V.Item(v207.V.N).V.Put(v1);
      v13.V.Put(ArcUnary('-',Num(1)));
      H.Lookup('fScan.BuffIsEmpty').V.Put(Bool(False));
      v196.V.Put(Bool(False));
      v17.V.Put(TextValue(#67#65#76#76));
      v195.V.Put(H.Call('StdIO.GetS',[v7,v194]));
      if ArcBinary('=',v195,Num(0)).V.Truth then begin
        H.Call('fScan.Fault',[Num(5)]);
      end;
      if ArcBinary('=',v195,Num(1)).V.Truth then begin
        H.Call('StdIO.Show',[TextValue(#240#197#210#215#193#209#32#211#212#210#207#203#193#32#208#213#211#212#193#209#46)]);
        H.Call('fScan.FAULT',[]);
      end;
      if ArcBinary('=',v194.V.Item(Num(0).V.N),TextValue(#67)).V.Truth then begin
        H.Call('StdIO.Show',[TextValue(#240#197#210#215#193#209#32#211#212#210#207#203#193#32#45#32#203#207#205#205#197#206#212#193#210#201#202#46)]);
        H.Call('fScan.FAULT',[]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Character(0);
    v2:=Num(255);
    v3:=ArcVector(Num(0),v2,Scalar('CHAR'));
    v4:=Scalar('INTEGER');
    v5:=Scalar('CHAR');
    v6:=H.NewValue('fScan.Filename');
    v7:=H.NewValue('StdIO.Stream');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('BOOLEAN');
    v11:=Scalar('BOOLEAN');
    v12:=Scalar('BOOLEAN');
    v13:=Scalar('INTEGER');
    v14:=H.NewValue('fScan.Work');
    v15:=ArcVector(Character(0),Character(255),Scalar('CHAR'));
    v16:=ArcVector(Character(0),Character(255),Scalar('CHAR'));
    v17:=H.NewValue('fScan.Idname');
    v18:=Scalar('BOOLEAN');
    p19([]);
    p42([]);
    p80([]);
    v131:=H.NewValue('fScan.Idname');
    p132([]);
    v194:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    v195:=Scalar('INTEGER');
    v196:=Scalar('BOOLEAN');
    if Entry='HeapSupport' then Exit(p19(Args));
    if Entry='IdentTable' then Exit(p42(Args));
    if Entry='Objects' then Exit(p80(Args));
    if Entry='ERRORS' then Exit(p132(Args));
    if Entry='Getch' then Exit(p161(Args));
    if Entry='GetKW' then Exit(p162(Args));
    if Entry='GetIdent' then Exit(p165(Args));
    if Entry='GetString' then Exit(p170(Args));
    if Entry='Fraction' then Exit(p172(Args));
    if Entry='GetConst' then Exit(p178(Args));
    if Entry='GetSy' then Exit(p180(Args));
    if Entry='Digit?' then Exit(p184(Args));
    if Entry='Letter?' then Exit(p186(Args));
    if Entry='GetLetter' then Exit(p188(Args));
    if Entry='MarkPos' then Exit(p190(Args));
    if Entry='BackUp' then Exit(p191(Args));
    if Entry='MarkPos1' then Exit(p192(Args));
    if Entry='BackUp1' then Exit(p193(Args));
    if Entry='ContinueString?' then Exit(p197(Args));
    if Entry='GetFStr' then Exit(p199(Args));
    if Entry='NewLine' then Exit(p201(Args));
    if Entry='SetWork' then Exit(p203(Args));
    if Entry='InitScan' then Exit(p205(Args));
    if Entry='InitZeroScan' then Exit(p206(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Args.Flag?']);
  H.Require(['Args.ScanFlags']);
  H.Require(['Args.TakeWord']);
  H.Require(['CONSTS.Delta']);
  H.Require(['CONSTS.MaxReal']);
  H.Require(['FileNames.ChangeExt']);
  H.Require(['KRONOS.MOVE']);
  H.Require(['StdIO.GetS']);
  H.Require(['StdIO.Open']);
  H.Require(['StdIO.Show']);
  H.Require(['StdIO.Stream']);
  H.Require(['StdIO.Why?']);
  H.Require(['StdIO.Write']);
  H.Require(['StdIO.WriteLn']);
  H.Require(['StdIO.WriteString']);
  H.Require(['StdIO.print']);
  H.Require(['fGen.codfile']);
  H.Require(['fHeap.Allocate']);
  H.Require(['fHeap.DeAllocate']);
  H.Require(['fHeap.SetAbort']);
  H.Require(['fScan.Array']);
  H.Require(['fScan.BuffIsEmpty']);
  H.Require(['fScan.Char']);
  H.Require(['fScan.Const']);
  H.Require(['fScan.Default']);
  H.Require(['fScan.EOL']);
  H.Require(['fScan.Empty']);
  H.Require(['fScan.Error']);
  H.Require(['fScan.ErrorCo']);
  H.Require(['fScan.FAULT']);
  H.Require(['fScan.FLOAT']);
  H.Require(['fScan.Fault']);
  H.Require(['fScan.Filename']);
  H.Require(['fScan.Find']);
  H.Require(['fScan.Free']);
  H.Require(['fScan.Func']);
  H.Require(['fScan.GetMode']);
  H.Require(['fScan.GetType']);
  H.Require(['fScan.Give']);
  H.Require(['fScan.IdStr']);
  H.Require(['fScan.Idname']);
  H.Require(['fScan.Info']);
  H.Require(['fScan.InitHeap']);
  H.Require(['fScan.InitId']);
  H.Require(['fScan.InitObjects']);
  H.Require(['fScan.Int']);
  H.Require(['fScan.Ival']);
  H.Require(['fScan.Label']);
  H.Require(['fScan.LocFunc']);
  H.Require(['fScan.LocVar']);
  H.Require(['fScan.Logic']);
  H.Require(['fScan.Mode']);
  H.Require(['fScan.NoIds']);
  H.Require(['fScan.Real']);
  H.Require(['fScan.Rval']);
  H.Require(['fScan.SetType']);
  H.Require(['fScan.StrId']);
  H.Require(['fScan.Subr']);
  H.Require(['fScan.Sval']);
  H.Require(['fScan.Symbol']);
  H.Require(['fScan.TSIZE']);
  H.Require(['fScan.Types']);
  H.Require(['fScan.Undef']);
  H.Require(['fScan.Var']);
  H.Require(['fScan.WhatSy?']);
  H.Require(['fScan.Work']);
  H.Require(['fScan.and']);
  H.Require(['fScan.asgn']);
  H.Require(['fScan.ass']);
  H.Require(['fScan.call']);
  H.Require(['fScan.char']);
  H.Require(['fScan.cnt']);
  H.Require(['fScan.col']);
  H.Require(['fScan.coma']);
  H.Require(['fScan.comm']);
  H.Require(['fScan.const']);
  H.Require(['fScan.data']);
  H.Require(['fScan.dcl']);
  H.Require(['fScan.dim']);
  H.Require(['fScan.do']);
  H.Require(['fScan.else']);
  H.Require(['fScan.elsif']);
  H.Require(['fScan.end']);
  H.Require(['fScan.endif']);
  H.Require(['fScan.eq']);
  H.Require(['fScan.equi']);
  H.Require(['fScan.eqv']);
  H.Require(['fScan.ext']);
  H.Require(['fScan.false']);
  H.Require(['fScan.frm']);
  H.Require(['fScan.func']);
  H.Require(['fScan.fwrd']);
  H.Require(['fScan.ge']);
  H.Require(['fScan.goto']);
  H.Require(['fScan.gt']);
  H.Require(['fScan.id']);
  H.Require(['fScan.idno']);
  H.Require(['fScan.if']);
  H.Require(['fScan.impl']);
  H.Require(['fScan.int']);
  H.Require(['fScan.invKW']);
  H.Require(['fScan.kw']);
  H.Require(['fScan.le']);
  H.Require(['fScan.log']);
  H.Require(['fScan.lpar']);
  H.Require(['fScan.lt']);
  H.Require(['fScan.minus']);
  H.Require(['fScan.ne']);
  H.Require(['fScan.not']);
  H.Require(['fScan.or']);
  H.Require(['fScan.param']);
  H.Require(['fScan.plus']);
  H.Require(['fScan.power']);
  H.Require(['fScan.pr']);
  H.Require(['fScan.prog']);
  H.Require(['fScan.rd']);
  H.Require(['fScan.real']);
  H.Require(['fScan.realconst']);
  H.Require(['fScan.rpar']);
  H.Require(['fScan.rtn']);
  H.Require(['fScan.slash']);
  H.Require(['fScan.so']);
  H.Require(['fScan.stp']);
  H.Require(['fScan.stringconst']);
  H.Require(['fScan.subr']);
  H.Require(['fScan.sy']);
  H.Require(['fScan.then']);
  H.Require(['fScan.times']);
  H.Require(['fScan.true']);
  H.Require(['fScan.wr']);
  Result:=Main([]);
end;
end.
