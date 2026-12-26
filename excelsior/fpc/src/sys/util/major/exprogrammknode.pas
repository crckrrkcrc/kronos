unit ExProgrammknode;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { mknode }
  var
    v13: ICell; { PATT }
    v41: ICell; { i }
    v42: ICell; { mask }
    v43: ICell; { pro }
    v44: ICell; { s }
    tmp45: Integer;
    tmp46: Integer;
    function proc1(const A: array of ICell): ICell; { pusage }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#34#109#107#110#111#100#101#34#32#32#109#97#107#101#32#100#101#118#105#99#101#32#110#111#100#101#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#32#32#32#40#99#41#32#75#82#79#78#79#83#92#110)]);
      H.Call('StdIO.print',[TextValue(#114#117#110#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#109#107#110#111#100#101#32#32#32#112#97#116#104#32#100#101#118#105#99#101#95#110#97#109#101#32#91#34#112#114#111#61#34#112#114#111#48#32#124#32#123#112#114#111#49#125#93#92#110)]);
      H.Call('StdIO.print',[TextValue(#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#112#114#111#48#32#61#32#80#32#85#32#82#32#87#32#88#32#82#32#87#32#88#32#82#32#87#32#88#32#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#80#32#32#32#32#61#32#40#34#80#34#32#124#32#34#112#34#32#124#32#34#45#34#32#124#32#34#43#34#41#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#85#32#32#32#32#61#32#40#34#85#34#32#124#32#34#117#34#32#124#32#34#45#34#32#124#32#34#43#34#41#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#82#32#32#32#32#61#32#40#34#82#34#32#124#32#34#114#34#32#124#32#34#45#34#32#124#32#34#43#34#41#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#87#32#32#32#32#61#32#40#34#87#34#32#124#32#34#119#34#32#124#32#34#45#34#32#124#32#34#43#34#41#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#88#32#32#32#32#61#32#40#34#88#34#32#124#32#34#120#34#32#124#32#34#45#34#32#124#32#34#43#34#41#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#112#114#111#49#32#61#32#40#34#111#34#124#34#97#34#124#34#103#34#41#32#123#40#34#43#34#124#34#45#34#41#32#40#34#114#34#124#34#119#34#124#34#120#34#124#34#112#34#124#34#117#34#41#125#92#110)]);
      H.Call('StdIO.print',[TextValue(#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#76#101#103#44#32#50#51#45#78#111#118#45#57#48#92#110)]);
    end;
    function proc2(const A: array of ICell): ICell; { unpack_pro }
    var
      v3: ICell; { s }
      v4: ICell; { p }
      v5: ICell; { i }
      v6: ICell; { j }
      tmp7: Integer;
      tmp8: Integer;
      tmp9: Integer;
      tmp10: Integer;
    begin
      Result := nil;
      CheckCount(A,2);
      v3 := A[0];
      v4 := A[1].V.Clone;
      v5 := Scalar('INTEGER');
      v6 := Scalar('INTEGER');
      v3.V.Put(TextValue(#112#117#114#119#120#114#119#120#114#119#120));
      if Binary('=',Binary('*',v4,H.Lookup('BIO.run_priv')),Scalar('BITSET')).V.Truth then begin
        v3.V.Item(Num(0).V.N).V.Put(TextValue(#45));
      end;
      if Binary('=',Binary('*',v4,H.Lookup('BIO.run_uid')),Scalar('BITSET')).V.Truth then begin
        v3.V.Item(Num(1).V.N).V.Put(TextValue(#45));
      end;
      v6.V.Put(Num(0));
      tmp7 := Num(2).V.N;
      tmp8 := Num(1).V.N;
      while InLoop(v6,tmp7,tmp8) do begin
        ExCheckpoint;
        v5.V.Put(Num(0));
        tmp9 := Num(2).V.N;
        tmp10 := Num(1).V.N;
        while InLoop(v5,tmp9,tmp10) do begin
          ExCheckpoint;
          if Binary('IN',v5,v4).V.Truth then begin
            v3.V.Item(Binary('-',Binary('+',Binary('+',Binary('*',v6,Num(3)),Num(2)),Num(2)),v5).V.N).V.Put(TextValue(#45));
          end;
          Advance(v5,tmp10);
        end;
        v4.V.Put(Binary('>>',v4,Num(4)));
        Advance(v6,tmp8);
      end;
    end;
    function proc11(const A: array of ICell): ICell; { cap }
    var
      v12: ICell; { ch }
    begin
      Result := nil;
      CheckCount(A,1);
      v12 := A[0].V.Clone;
      if Bool(Binary('>=',v12,Character(97)).V.Truth and Binary('<=',v12,Character(122)).V.Truth).V.Truth then begin
        Exit(Builtin('CHAR',[Binary('-',Builtin('ORD',[v12]),Num(32))]).V.Clone);
      end;
      if Bool(Binary('>=',v12,Character(192)).V.Truth and Binary('<=',v12,Character(223)).V.Truth).V.Truth then begin
        Exit(Builtin('CHAR',[Binary('+',Builtin('ORD',[v12]),Num(32))]).V.Clone);
      end;
      Exit(v12.V.Clone);
    end;
    function proc14(const A: array of ICell): ICell; { pars_I }
    var
      v15: ICell; { pro }
      v16: ICell; { w }
      v17: ICell; { i }
      v18: ICell; { j }
      v19: ICell; { set }
      v20: ICell; { run }
      v21: ICell; { len }
      v22: ICell; { pos }
      tmp24: Integer;
      tmp25: Integer;
      tmp26: Integer;
      tmp27: Integer;
      tmp28: ICell;
      function proc23(const A: array of ICell): ICell; { ilg }
      begin
        Result := nil;
        CheckCount(A,0);
        H.Call('Terminal.print',[TextValue(#32#32#73#108#108#101#103#97#108#32#115#112#101#99#105#102#105#99#97#116#105#111#110#32#32#32#32#32#32#32#32#32#32#32#58#32#34#37#115#34#92#110#32#32#109#117#115#116#32#98#101#32#34#37#99#34#32#111#114#32#34#37#99#34#32#111#114#32#34#45#34#32#111#114#32#34#43#34#58#32#32#37#42#99#92#110),v16,v13.V.Item(v22.V.N),proc11([v13.V.Item(v22.V.N)]),Binary('+',v22,Num(1)),TextValue(#94)]);
        Builtin('HALT',[Num(1)]);
      end;
    begin
      Result := nil;
      CheckCount(A,2);
      v15 := A[0];
      v16 := A[1].V.Clone;
      v17 := Scalar('INTEGER');
      v18 := Scalar('INTEGER');
      v19 := Scalar('BITSET');
      v20 := Scalar('BITSET');
      v21 := Scalar('INTEGER');
      v22 := Scalar('INTEGER');
      v21.V.Put(Num(0));
      while Bool(Binary('<=',v21,Builtin('HIGH',[v16])).V.Truth and Binary('#',v16.V.Item(v21.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v21]);
      end;
      if Binary('<',v21,Num(11)).V.Truth then begin
        v22.V.Put(v21);
        proc23([]);
      end;
      v19.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(11)));
      v20.V.Put(Scalar('BITSET'));
      v22.V.Put(Num(0));
      if Bool(Binary('=',proc11([v16.V.Item(v22.V.N)]),proc11([v13.V.Item(v22.V.N)])).V.Truth or Binary('=',v16.V.Item(v22.V.N),TextValue(#43)).V.Truth).V.Truth then begin
        v20.V.Put(Binary('+',v20,H.Lookup('BIO.run_priv')));
      end
      else
      if Binary('#',v16.V.Item(v22.V.N),TextValue(#45)).V.Truth then begin
        proc23([]);
      end;
      Builtin('INC',[v22]);
      if Bool(Binary('=',proc11([v16.V.Item(v22.V.N)]),proc11([v13.V.Item(v22.V.N)])).V.Truth or Binary('=',v16.V.Item(v22.V.N),TextValue(#43)).V.Truth).V.Truth then begin
        v20.V.Put(Binary('+',v20,H.Lookup('BIO.run_uid')));
      end
      else
      if Binary('#',v16.V.Item(v22.V.N),TextValue(#45)).V.Truth then begin
        proc23([]);
      end;
      Builtin('INC',[v22]);
      v17.V.Put(Num(0));
      tmp24 := Num(2).V.N;
      tmp25 := Num(1).V.N;
      while InLoop(v17,tmp24,tmp25) do begin
        ExCheckpoint;
        v18.V.Put(Num(0));
        tmp26 := Num(2).V.N;
        tmp27 := Num(1).V.N;
        while InLoop(v18,tmp26,tmp27) do begin
          ExCheckpoint;
          tmp28 := v18.V.Clone;
          if Matches(tmp28,Num(0),nil) then begin
            if Bool(Binary('=',proc11([v16.V.Item(v22.V.N)]),proc11([v13.V.Item(v22.V.N)])).V.Truth or Binary('=',v16.V.Item(v22.V.N),TextValue(#43)).V.Truth).V.Truth then begin
              v19.V.Put(Binary('-',v19,H.Lookup('BIO.own_read')));
            end
            else
            if Binary('#',v16.V.Item(v22.V.N),TextValue(#45)).V.Truth then begin
              proc23([]);
            end;
            Builtin('INC',[v22]);
          end else
          if Matches(tmp28,Num(1),nil) then begin
            if Bool(Binary('=',proc11([v16.V.Item(v22.V.N)]),proc11([v13.V.Item(v22.V.N)])).V.Truth or Binary('=',v16.V.Item(v22.V.N),TextValue(#43)).V.Truth).V.Truth then begin
              v19.V.Put(Binary('-',v19,H.Lookup('BIO.own_write')));
            end
            else
            if Binary('#',v16.V.Item(v22.V.N),TextValue(#45)).V.Truth then begin
              proc23([]);
            end;
            Builtin('INC',[v22]);
          end else
          if Matches(tmp28,Num(2),nil) then begin
            if Bool(Binary('=',proc11([v16.V.Item(v22.V.N)]),proc11([v13.V.Item(v22.V.N)])).V.Truth or Binary('=',v16.V.Item(v22.V.N),TextValue(#43)).V.Truth).V.Truth then begin
              v19.V.Put(Binary('-',v19,H.Lookup('BIO.own_exec')));
            end
            else
            if Binary('#',v16.V.Item(v22.V.N),TextValue(#45)).V.Truth then begin
              proc23([]);
            end;
            Builtin('INC',[v22]);
          end else
          raise EMxFault.Create('CASE range');
          Advance(v18,tmp27);
        end;
        v19.V.Put(Binary('>>',v19,Num(4)));
        Advance(v17,tmp25);
      end;
      v19.V.Put(Binary('<<',v19,Num(12)));
      v15.V.Put(Binary('+',v20,v19));
    end;
    function proc29(const A: array of ICell): ICell; { pars_II }
    var
      v30: ICell; { pro }
      v31: ICell; { w }
      v32: ICell; { x }
      v33: ICell; { i }
      v34: ICell; { j }
      v35: ICell; { set }
      v36: ICell; { run }
      v37: ICell; { shift }
      tmp39: ICell;
      tmp40: ICell;
      function proc38(const A: array of ICell): ICell; { ilg }
      begin
        Result := nil;
        CheckCount(A,0);
        H.Call('Terminal.print',[TextValue(#99#104#109#111#100#101#58#32#105#108#108#101#103#97#108#32#115#112#101#99#105#102#105#99#97#116#105#111#110#32#34#37#115#34#92#110),v31]);
        Builtin('HALT',[Num(1)]);
      end;
    begin
      Result := nil;
      CheckCount(A,2);
      v30 := A[0];
      v31 := A[1].V.Clone;
      v32 := Scalar('BOOLEAN');
      v33 := Scalar('INTEGER');
      v34 := Scalar('INTEGER');
      v35 := Scalar('BITSET');
      v36 := Scalar('BITSET');
      v37 := Scalar('INTEGER');
      if Binary('<',Builtin('HIGH',[v31]),Num(2)).V.Truth then begin
        proc38([]);
      end;
      tmp39 := v31.V.Item(Num(0).V.N).V.Clone;
      if Matches(tmp39,TextValue(#111),nil) then begin
        v37.V.Put(Num(0));
      end else
      if Matches(tmp39,TextValue(#103),nil) then begin
        v37.V.Put(Num(1));
      end else
      if Matches(tmp39,TextValue(#97),nil) then begin
        v37.V.Put(Num(2));
      end else
      begin
        proc38([]);
      end;
      if Bool(Binary('#',v31.V.Item(Num(1).V.N),TextValue(#43)).V.Truth and Binary('#',v31.V.Item(Num(1).V.N),TextValue(#45)).V.Truth).V.Truth then begin
        proc38([]);
      end;
      v32.V.Put(Binary('=',v31.V.Item(Num(1).V.N),TextValue(#45)));
      v35.V.Put(Scalar('BITSET'));
      v36.V.Put(Scalar('BITSET'));
      v34.V.Put(Num(2));
      while Bool(Binary('<=',v34,Builtin('HIGH',[v31])).V.Truth and Binary('#',v31.V.Item(v34.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        tmp40 := proc11([v31.V.Item(v34.V.N)]).V.Clone;
        if Matches(tmp40,TextValue(#82),nil) then begin
          v35.V.Put(Binary('+',v35,H.Lookup('BIO.own_read')));
        end else
        if Matches(tmp40,TextValue(#87),nil) then begin
          v35.V.Put(Binary('+',v35,H.Lookup('BIO.own_write')));
        end else
        if Matches(tmp40,TextValue(#88),nil) then begin
          v35.V.Put(Binary('+',v35,H.Lookup('BIO.own_exec')));
        end else
        if Matches(tmp40,TextValue(#80),nil) then begin
          v36.V.Put(Binary('+',v36,H.Lookup('BIO.run_priv')));
        end else
        if Matches(tmp40,TextValue(#85),nil) then begin
          v36.V.Put(Binary('+',v36,H.Lookup('BIO.run_uid')));
        end else
        begin
          proc38([]);
        end;
        Builtin('INC',[v34]);
      end;
      v35.V.Put(Binary('<<',v35,Binary('*',v37,Num(4))));
      if v32.V.Truth then begin
        v30.V.Put(Binary('-',v30,v36));
      end
      else begin
        v30.V.Put(Binary('+',v30,v36));
      end;
      if v32.V.Truth then begin
        v30.V.Put(Binary('+',v30,v35));
      end
      else begin
        v30.V.Put(Binary('-',v30,v35));
      end;
    end;
  begin
    Result := nil;
    v13 := TextValue(#112#117#114#119#120#114#119#120#114#119#120);
    v41 := Scalar('INTEGER');
    v42 := Scalar('BITSET');
    v43 := Vector(Num(15).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v44 := Scalar('STRING');
    if Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(1)).V.Truth then begin
      proc1([]);
      Builtin('HALT',[]);
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth then begin
      proc1([]);
      Builtin('HALT',[]);
    end;
    if H.Call('tskArgs.string',[TextValue(#112#114#111),v44]).V.Truth then begin
      proc14([v42,v44]);
    end
    else begin
      v42.V.Put(Binary('+',Binary('+',Binary('+',Binary('+',Binary('+',Binary('+',Binary('+',Binary('+',H.Lookup('BIO.own_read'),H.Lookup('BIO.own_write')),H.Lookup('BIO.own_exec')),H.Lookup('BIO.gro_read')),H.Lookup('BIO.gro_write')),H.Lookup('BIO.gro_exec')),H.Lookup('BIO.oth_read')),H.Lookup('BIO.oth_write')),H.Lookup('BIO.oth_exec')));
      v42.V.Put(Binary('/',AddRange(Scalar('BITSET'),Num(0),Num(11)),v42));
      v41.V.Put(Num(2));
      tmp45 := Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N;
      tmp46 := Num(1).V.N;
      while InLoop(v41,tmp45,tmp46) do begin
        ExCheckpoint;
        proc29([v42,H.Lookup('tskArgs.words').V.Item(v41.V.N)]);
        Advance(v41,tmp46);
      end;
    end;
    H.Call('BIO.chcmask',[v42]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      proc2([v43,v42]);
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#115#101#116#95#109#97#115#107#40#34#37#115#34#41#58#32#37#37#115#92#110),v43]);
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    H.Call('BIO.mknode',[H.Lookup('tskArgs.words').V.Item(Num(0).V.N),H.Lookup('tskArgs.words').V.Item(Num(1).V.N)]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#109#107#110#111#100#101#40#34#37#115#34#44#34#37#115#34#41#58#32#37#37#115#92#110),H.Lookup('tskArgs.words').V.Item(Num(0).V.N),H.Lookup('tskArgs.words').V.Item(Num(1).V.N)]);
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.chcmask','BIO.done','BIO.error','BIO.gro_exec','BIO.gro_read','BIO.gro_write','BIO.mknode','BIO.oth_exec','BIO.oth_read','BIO.oth_write','BIO.own_exec','BIO.own_read','BIO.own_write','BIO.run_priv','BIO.run_uid','StdIO.print','Terminal.perror','Terminal.print','tskArgs.flag','tskArgs.string','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
