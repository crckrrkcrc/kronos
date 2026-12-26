unit ExProgramdiff;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { diff }
  var
    v1: ICell; { wait }
    v2: ICell; { log }
    v33: ICell; { size }
    v34: ICell; { b1 }
    v35: ICell; { b2 }
    v74: ICell; { buf }
    v82: ICell; { b }
    function proc3(const A: array of ICell): ICell; { io_error }
    var
      v4: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v4 := A[0];
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#34#37#115#34#32#37#37#115#32#34#37#115#34#92#110),v4,H.Lookup('BIO.ename')]);
    end;
    function proc5(const A: array of ICell): ICell; { comp }
    var
      v6: ICell; { pos }
      v7: ICell; { len }
      v8: ICell; { b1 }
      v9: ICell; { b2 }
      v10: ICell; { difs }
      v11: ICell; { s }
      v12: ICell; { p }
      v13: ICell; { i }
      v14: ICell; { l }
      v24: ICell; { equ }
      v25: ICell; { n }
      v26: ICell; { p1 }
      v27: ICell; { p2 }
      v28: ICell; { end }
      tmp29: Integer;
      tmp30: Integer;
      tmp31: Integer;
      tmp32: Integer;
      function proc15(const A: array of ICell): ICell; { vis }
      var
        v16: ICell; { b }
        v17: ICell; { x }
        v18: ICell; { n }
        v19: ICell; { sp }
        tmp20: Integer;
        tmp21: Integer;
        tmp22: Integer;
        tmp23: Integer;
      begin
        Result := nil;
        CheckCount(A,2);
        v16 := A[0];
        v17 := A[1];
        v18 := Scalar('INTEGER');
        v19 := Scalar('INTEGER');
        v19.V.Put(Binary('-',Binary('+',v13,Num(7)),v14));
        v18.V.Put(v13);
        tmp20 := v14.V.N;
        tmp21 := Num(1).V.N;
        while InLoop(v18,tmp20,tmp21) do begin
          ExCheckpoint;
          H.Call('Strings.image',[v11,v12,TextValue(#37#48#50#104),v16.V.Item(v18.V.N)]);
          if Binary('#',v16.V.Item(v18.V.N),v17.V.Item(v18.V.N)).V.Truth then begin
            v11.V.Item(v12.V.N).V.Put(TextValue(#46));
          end
          else begin
            v11.V.Item(v12.V.N).V.Put(TextValue(#32));
          end;
          Builtin('INC',[v12]);
          Advance(v18,tmp21);
        end;
        H.Call('Strings.image',[v11,v12,TextValue(#37#46#42#99#124),Binary('*',v19,Num(3)),TextValue(#32)]);
        v18.V.Put(v13);
        tmp22 := v14.V.N;
        tmp23 := Num(1).V.N;
        while InLoop(v18,tmp22,tmp23) do begin
          ExCheckpoint;
          if Binary('>=',Binary('MOD',Builtin('ORD',[v16.V.Item(v18.V.N)]),Num(128)),Num(32)).V.Truth then begin
            v11.V.Item(v12.V.N).V.Put(v16.V.Item(v18.V.N));
          end
          else begin
            v11.V.Item(v12.V.N).V.Put(TextValue(#95));
          end;
          Builtin('INC',[v12]);
          Advance(v18,tmp23);
        end;
        H.Call('Strings.image',[v11,v12,TextValue(#37#46#42#99),v19,TextValue(#32)]);
      end;
    begin
      Result := nil;
      CheckCount(A,5);
      v6 := A[0].V.Clone;
      v7 := A[1].V.Clone;
      v8 := A[2];
      v9 := A[3];
      v10 := A[4];
      v11 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v12 := Scalar('INTEGER');
      v13 := Scalar('INTEGER');
      v14 := Scalar('INTEGER');
      v24 := Scalar('BOOLEAN');
      v25 := Scalar('INTEGER');
      v26 := Scalar('ADDRESS');
      v27 := Scalar('ADDRESS');
      v28 := Scalar('ADDRESS');
      if Bool(Unary('NOT',v2).V.Truth and Binary('>=',v7,Num(4)).V.Truth).V.Truth then begin
        v28.V.Put(Binary('-',Binary('+',Builtin('ADR',[v8]),Binary('DIV',v7,Num(4))),Num(1)));
        v26.V.Put(Binary('-',Builtin('ADR',[v8]),Num(1)));
        v27.V.Put(Binary('-',Builtin('ADR',[v9]),Num(1)));
        repeat
          ExCheckpoint;
          Builtin('INC',[v26]);
          Builtin('INC',[v27]);
        until Binary('#',Binary('+',Builtin('BITSET',[Binary('#',v26.V.Deref,v27.V.Deref)]),Builtin('BITSET',[Binary('=',v26,v28)])),Scalar('BITSET')).V.Truth;
        v13.V.Put(Binary('*',Binary('DIV',Binary('-',v26,Builtin('ADR',[v8])),Num(8)),Num(8)));
      end
      else begin
        v13.V.Put(Num(0));
      end;
      v13.V.Put(v13);
      tmp29 := Binary('-',v7,Num(1)).V.N;
      tmp30 := Num(8).V.N;
      while InLoop(v13,tmp29,tmp30) do begin
        ExCheckpoint;
        v24.V.Put(Bool(True));
        if Binary('<',Binary('+',v13,Num(7)),v7).V.Truth then begin
          v14.V.Put(Binary('+',v13,Num(7)));
        end
        else begin
          v14.V.Put(Binary('-',v7,Num(1)));
        end;
        v25.V.Put(v13);
        tmp31 := v14.V.N;
        tmp32 := Num(1).V.N;
        while InLoop(v25,tmp31,tmp32) do begin
          ExCheckpoint;
          if Binary('#',v8.V.Item(v25.V.N),v9.V.Item(v25.V.N)).V.Truth then begin
            Builtin('INC',[v10]);
            v24.V.Put(Bool(False));
          end;
          Advance(v25,tmp32);
        end;
        if Bool(v2.V.Truth or Unary('NOT',v24).V.Truth).V.Truth then begin
          v12.V.Put(Num(0));
          H.Call('Strings.image',[v11,v12,TextValue(#37#48#53#104#58#32),Binary('+',v6,v13)]);
          proc15([v8,v9]);
          if v24.V.Truth then begin
            H.Call('Strings.image',[v11,v12,TextValue(#32#124#32)]);
          end
          else begin
            H.Call('Strings.image',[v11,v12,TextValue(#32#35#32)]);
          end;
          proc15([v9,v8]);
          H.Call('StdIO.print',[TextValue(#37#115#92#110),v11]);
        end;
        Advance(v13,tmp30);
      end;
    end;
    function proc36(const A: array of ICell): ICell; { _compare }
    var
      v37: ICell; { s1 }
      v38: ICell; { s2 }
      v39: ICell; { f1 }
      v40: ICell; { f2 }
      v41: ICell; { eof }
      v42: ICell; { len }
      v43: ICell; { pos }
      v44: ICell; { difs }
      v45: ICell; { dir }
      v46: ICell; { path }
      v47: ICell; { name }
    begin
      Result := nil;
      CheckCount(A,4);
      v37 := A[0];
      v38 := A[1];
      v39 := A[2];
      v40 := A[3];
      v41 := Scalar('INTEGER');
      v42 := Scalar('INTEGER');
      v43 := Scalar('INTEGER');
      v44 := Scalar('INTEGER');
      v45 := H.NewValue('BIO.FILE');
      v46 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v47 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      H.Call('BIO.open',[v39,v37,TextValue(#114)]);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        proc3([v37]);
        Exit;
      end;
      H.Call('StdIO.print',[TextValue(#91#37#54#100#93#32#37#115#92#110),H.Call('BIO.eof',[v39]),v37]);
      H.Call('BIO.open',[v40,v38,TextValue(#114)]);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        proc3([v38]);
        Exit;
      end;
      if Binary('#',Binary('*',H.Call('BIO.kind',[v40]),H.Lookup('BIO.is_dir')),Scalar('BITSET')).V.Truth then begin
        H.Call('Strings.copy',[v46,v37]);
        H.Call('BIO.splitpathname',[v46,v47]);
        Builtin('ASSERT',[H.Lookup('BIO.done')]);
        H.Call('Strings.print',[v46,TextValue(#37#115#47#37#115),v38,v47]);
        v45.V.Put(v40);
        H.Call('BIO.fopen',[v45,v40,v47,TextValue(#114)]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          proc3([v46]);
          H.Call('BIO.close',[v45]);
          Exit;
        end;
        H.Call('BIO.close',[v45]);
      end
      else begin
        H.Call('Strings.copy',[v46,v38]);
      end;
      H.Call('StdIO.print',[TextValue(#91#37#54#100#93#32#37#115#92#110),H.Call('BIO.eof',[v40]),v46]);
      v41.V.Put(H.Call('BIO.eof',[v39]));
      if Binary('>',v41,H.Call('BIO.eof',[v40])).V.Truth then begin
        v41.V.Put(H.Call('BIO.eof',[v40]));
      end;
      v43.V.Put(Num(0));
      v44.V.Put(Num(0));
      while Binary('>',v41,Num(0)).V.Truth do begin
        ExCheckpoint;
        if Binary('>',v41,v33).V.Truth then begin
          v42.V.Put(v33);
        end
        else begin
          v42.V.Put(v41);
        end;
        H.Call('BIO.get',[v39,v34,v42]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          proc3([v37]);
          Exit;
        end;
        H.Call('BIO.get',[v40,v35,v42]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          proc3([v46]);
          Exit;
        end;
        proc5([v43,v42,v34,v35,v44]);
        Builtin('DEC',[v41,v42]);
        Builtin('INC',[v43,v42]);
      end;
      if Binary('>',v44,Num(0)).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#37#100#32#100#105#102#102#101#114#101#110#99#101#115#92#110),v44]);
      end;
    end;
    function proc48(const A: array of ICell): ICell; { compare }
    var
      v49: ICell; { s1 }
      v50: ICell; { s2 }
      v54: ICell; { f1 }
      v55: ICell; { f2 }
      function proc51(const A: array of ICell): ICell; { close }
      var
        v52: ICell; { f }
        v53: ICell; { s }
      begin
        Result := nil;
        CheckCount(A,2);
        v52 := A[0].V.Clone;
        v53 := A[1];
        if Binary('#',v52,H.Lookup('BIO.null')).V.Truth then begin
          H.Call('BIO.close',[v52]);
          if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
            proc3([v53]);
          end;
        end;
      end;
    begin
      Result := nil;
      CheckCount(A,2);
      v49 := A[0];
      v50 := A[1];
      v54 := H.NewValue('BIO.FILE');
      v55 := H.NewValue('BIO.FILE');
      v54.V.Put(H.Lookup('BIO.null'));
      v55.V.Put(H.Lookup('BIO.null'));
      proc36([v49,v50,v54,v55]);
      proc51([v54,v49]);
      proc51([v55,v50]);
    end;
    function proc56(const A: array of ICell): ICell; { _dump }
    var
      v57: ICell; { pos }
      v58: ICell; { len }
      v59: ICell; { b }
      v60: ICell; { s }
      v61: ICell; { x }
      v62: ICell; { p }
      v63: ICell; { i }
      v64: ICell; { n }
      v65: ICell; { l }
      v66: ICell; { sp }
      v67: ICell; { line }
      tmp68: Integer;
      tmp69: Integer;
      tmp70: Integer;
      tmp71: Integer;
      tmp72: Integer;
      tmp73: Integer;
    begin
      Result := nil;
      CheckCount(A,3);
      v57 := A[0].V.Clone;
      v58 := A[1].V.Clone;
      v59 := A[2];
      v60 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v61 := Scalar('CHAR');
      v62 := Scalar('INTEGER');
      v63 := Scalar('INTEGER');
      v64 := Scalar('INTEGER');
      v65 := Scalar('INTEGER');
      v66 := Scalar('INTEGER');
      v67 := Scalar('INTEGER');
      v67.V.Put(Num(0));
      v63.V.Put(Num(0));
      tmp68 := Binary('-',v58,Num(1)).V.N;
      tmp69 := Num(16).V.N;
      while InLoop(v63,tmp68,tmp69) do begin
        ExCheckpoint;
        v62.V.Put(Num(0));
        H.Call('Strings.image',[v60,v62,TextValue(#37#48#53#104#58#32),Binary('+',v57,v63)]);
        if Binary('<',Binary('+',v63,Num(15)),v58).V.Truth then begin
          v65.V.Put(Binary('+',v63,Num(15)));
        end
        else begin
          v65.V.Put(Binary('-',v58,Num(1)));
        end;
        v66.V.Put(Binary('-',Binary('+',v63,Num(15)),v65));
        v64.V.Put(v63);
        tmp70 := v65.V.N;
        tmp71 := Num(1).V.N;
        while InLoop(v64,tmp70,tmp71) do begin
          ExCheckpoint;
          H.Call('Strings.image',[v60,v62,TextValue(#37#48#50#104#32),v59.V.Item(v64.V.N)]);
          Advance(v64,tmp71);
        end;
        H.Call('Strings.image',[v60,v62,TextValue(#37#46#42#99#124),Binary('*',v66,Num(3)),TextValue(#32)]);
        v64.V.Put(v63);
        tmp72 := v65.V.N;
        tmp73 := Num(1).V.N;
        while InLoop(v64,tmp72,tmp73) do begin
          ExCheckpoint;
          if Binary('>=',Binary('MOD',Builtin('ORD',[v59.V.Item(v64.V.N)]),Num(128)),Num(32)).V.Truth then begin
            v60.V.Item(v62.V.N).V.Put(v59.V.Item(v64.V.N));
          end
          else begin
            v60.V.Item(v62.V.N).V.Put(TextValue(#95));
          end;
          Builtin('INC',[v62]);
          Advance(v64,tmp73);
        end;
        H.Call('Strings.image',[v60,v62,TextValue(#37#46#42#99#124),v66,TextValue(#32)]);
        H.Call('StdIO.print',[TextValue(#37#115#92#110),v60]);
        Builtin('INC',[v67]);
        if Bool(v1.V.Truth and Binary('=',v67,Num(16)).V.Truth).V.Truth then begin
          v67.V.Put(Num(0));
          H.Call('Terminal.print',[TextValue(#46#46#46#32#80#82#69#83#83#32#65#32#75#69#89)]);
          H.Call('Keyboard.read',[v61]);
          H.Call('Terminal.print',[TextValue(#92#114)]);
          H.Call('Terminal.erase_line',[Num(0)]);
          H.Call('Terminal.print',[TextValue(#92#110)]);
          if Binary('=',v61,Character(27)).V.Truth then begin
            Exit(Bool(True).V.Clone);
          end;
        end;
        Advance(v63,tmp69);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function proc75(const A: array of ICell): ICell; { dump }
    var
      v76: ICell; { pos }
      v77: ICell; { s }
      v78: ICell; { f }
      v79: ICell; { eof }
      v80: ICell; { len }
    begin
      Result := nil;
      CheckCount(A,2);
      v76 := A[0].V.Clone;
      v77 := A[1];
      v78 := H.NewValue('BIO.FILE');
      v79 := Scalar('INTEGER');
      v80 := Scalar('INTEGER');
      H.Call('BIO.open',[v78,v77,TextValue(#114)]);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        proc3([v77]);
        Exit;
      end;
      v79.V.Put(H.Call('BIO.eof',[v78]));
      H.Call('StdIO.print',[TextValue(#91#37#100#93#32#37#115#92#110),v79,v77]);
      if Binary('#',v76,Num(0)).V.Truth then begin
        H.Call('BIO.seek',[v78,v76,Num(0)]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          proc3([v77]);
          Exit;
        end;
      end;
      Builtin('DEC',[v79,v76]);
      while Binary('>',v79,Num(0)).V.Truth do begin
        ExCheckpoint;
        if Binary('>',v79,v33).V.Truth then begin
          v80.V.Put(v33);
        end
        else begin
          v80.V.Put(v79);
        end;
        H.Call('BIO.get',[v78,v74,v80]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          H.Call('BIO.close',[v78]);
          proc3([v77]);
          Exit;
        end;
        if proc56([v76,v80,v74]).V.Truth then begin
          v79.V.Put(Num(0));
        end
        else begin
          Builtin('INC',[v76,v80]);
          Builtin('DEC',[v79,v80]);
        end;
      end;
      H.Call('BIO.close',[v78]);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        proc3([v77]);
        Exit;
      end;
    end;
    function proc81(const A: array of ICell): ICell; { pusage }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#32#34#100#105#102#102#34#32#32#32#100#117#109#112#32#38#32#99#111#109#112#97#114#101#32#102#105#108#101#115#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#32#32#40#99#41#32#75#82#79#78#79#83#92#110#100#117#109#112#58#92#110#32#32#32#32#100#105#102#102#32#32#102#105#108#101#95#110#97#109#101#32#91#111#102#115#61#110#117#109#98#101#114#93#32#91#45#104#119#93#92#110#99#111#109#112#97#114#101#58#92#110#32#32#32#32#100#105#102#102#32#32#102#105#108#101#95#110#97#109#101#49#32#102#105#108#101#95#110#97#109#101#50#32#91#45#104#108#93#92#110#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#78#101#100#44#32#49#57#45#68#101#99#45#56#57#92#110)]);
    end;
  begin
    Result := nil;
    v1 := Scalar('BOOLEAN');
    v2 := Scalar('BOOLEAN');
    v33 := Binary('*',Num(16),Num(1024));
    v34 := Vector(Binary('-',v33,Num(1)).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v35 := Vector(Binary('-',v33,Num(1)).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v74 := Vector(Binary('-',v33,Num(1)).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v82 := Scalar('INTEGER');
    if Bool(Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth or H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth).V.Truth then begin
      proc81([]);
      Builtin('HALT',[]);
    end;
    v1.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#119)]));
    v2.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#108)]));
    H.Call('Terminal.set_cursor',[Num(0)]);
    if Binary('>=',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(1)).V.Truth then begin
      proc48([H.Lookup('tskArgs.words').V.Item(Num(0).V.N),H.Lookup('tskArgs.words').V.Item(Num(1).V.N)]);
    end
    else
    if Binary('=',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      if Unary('NOT',H.Call('tskArgs.number',[TextValue(#111#102#115),v82])).V.Truth then begin
        v82.V.Put(Num(0));
      end;
      proc75([v82,H.Lookup('tskArgs.words').V.Item(Num(0).V.N)]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.close','BIO.done','BIO.ename','BIO.eof','BIO.error','BIO.fopen','BIO.get','BIO.is_dir','BIO.kind','BIO.null','BIO.open','BIO.seek','BIO.splitpathname','Keyboard.read','StdIO.print','Strings.copy','Strings.image','Strings.print','Terminal.erase_line','Terminal.perror','Terminal.print','Terminal.set_cursor','tskArgs.flag','tskArgs.number','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
