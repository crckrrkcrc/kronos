unit ExProgrammkfs;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { mkfs }
  var
    v6: ICell; { d }
    v7: ICell; { lab }
    v8: ICell; { type }
    v12: ICell; { CANT }
    v13: ICell; { BADS }
    v14: ICell; { block }
    function proc1(const A: array of ICell): ICell; { getfsname }
    var
      v2: ICell; { s }
      v3: ICell; { type }
      tmp4: ICell;
    begin
      Result := nil;
      CheckCount(A,2);
      v2 := A[0];
      v3 := A[1].V.Clone;
      tmp4 := v3.V.Clone;
      if Matches(tmp4,Num(1),nil) then begin
        v2.V.Put(TextValue(#69#120#99#101#108#115#105#111#114));
      end else
      if Matches(tmp4,Num(2),nil) then begin
        v2.V.Put(TextValue(#77#83#68#79#83));
      end else
      begin
        v2.V.Put(TextValue(#85#78#75#78#79#87#78));
      end;
    end;
    function proc5(const A: array of ICell): ICell; { pusage }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#34#109#107#102#115#34#32#32#109#97#107#101#32#102#105#108#101#32#115#121#115#116#101#109#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#32#32#32#32#40#99#41#32#75#82#79#78#79#83#92#110)]);
      H.Call('StdIO.print',[TextValue(#114#117#110#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#109#107#102#115#32#123#98#108#111#99#107#95#100#101#118#105#99#101#95#110#97#109#101#125#32#32#91#108#97#98#101#108#95#116#104#97#116#95#109#97#121#95#98#101#95#111#109#105#116#116#101#100#93#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#76#101#111#112#111#108#100#44#32#74#97#110#32#49#54#32#56#57#92#110)]);
    end;
    function proc9(const A: array of ICell): ICell; { query }
    var
      v10: ICell; { ch }
      v11: ICell; { fs }
    begin
      Result := nil;
      CheckCount(A,0);
      v10 := Scalar('CHAR');
      v11 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      proc1([v11,v8]);
      if Bool(Binary('#',v7,TextValue('')).V.Truth and Binary('#',v7,TextValue(#85#76)).V.Truth).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#109#97#107#101#32#34#37#115#34#32#102#105#108#101#32#115#121#115#116#101#109#32#97#116#32#34#37#115#34#44#32#108#97#98#101#108#32#34#37#115#34#59#32#32#97#114#101#32#121#111#117#32#115#117#114#101#63#32),v11,H.Lookup('tskArgs.words').V.Item(Num(0).V.N),v7]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#109#97#107#101#32#34#37#115#34#32#102#105#108#101#32#115#121#115#116#101#109#32#97#116#32#34#37#115#34#59#32#97#114#101#32#121#111#117#32#115#117#114#101#63#32),v11,H.Lookup('tskArgs.words').V.Item(Num(0).V.N)]);
      end;
      while True do begin
        ExCheckpoint;
        H.Call('Keyboard.read',[v10]);
        if Bool(Binary('=',v10,TextValue(#110)).V.Truth or Binary('=',v10,TextValue(#78)).V.Truth).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#37#99#92#110),v10]);
          Builtin('HALT',[]);
        end;
        if Bool(Binary('=',v10,TextValue(#121)).V.Truth or Binary('=',v10,TextValue(#89)).V.Truth).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#37#99#92#110),v10]);
          Exit;
        end;
        H.Call('Keyboard.bell',[Num(1)]);
      end;
    end;
  begin
    Result := nil;
    v6 := H.NewValue('BIO.FILE');
    v7 := Vector(Num(7).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v8 := Scalar('INTEGER');
    v12 := TextValue(#99#97#110#39#116);
    v13 := Vector(0-(0),Scalar('INTEGER'),0);
    v14 := Scalar('INTEGER');
    if Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      proc5([]);
      Builtin('HALT',[]);
    end;
    if Unary('NOT',H.Call('tskArgs.number',[TextValue(#102#115),v8])).V.Truth then begin
      H.Call('BIO.fstype',[H.Lookup('BIO.cd'),v8,v14]);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#37#115#32#103#101#116#32#102#115#116#121#112#101#32#97#116#32#34#46#34#58#32#37#37#115#92#110),v12]);
        Builtin('HALT',[H.Lookup('BIO.error')]);
      end;
    end;
    if Bool(Binary('#',v8,Num(1)).V.Truth and Binary('#',v8,Num(2)).V.Truth).V.Truth then begin
      H.Call('Terminal.perror',[H.Lookup('defErrors.bad_fsys'),TextValue(#37#115#32#115#101#116#32#102#115#116#121#112#101#32#37#100#32#58#32#37#37#115#92#110),v12,v8]);
      Builtin('HALT',[H.Lookup('defErrors.bad_fsys')]);
    end;
    H.Call('BIO.open',[v6,H.Lookup('tskArgs.words').V.Item(Num(0).V.N),TextValue(#119#114)]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#37#115#32#111#112#101#110#32#34#37#115#34#58#32#37#37#115#92#110),v12,H.Lookup('tskArgs.words').V.Item(Num(0).V.N)]);
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    if Binary('>',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      H.Call('Strings.copy',[v7,H.Lookup('tskArgs.words').V.Item(Num(1).V.N)]);
    end
    else begin
      v7.V.Put(TextValue(#85#76));
    end;
    proc9([]);
    Builtin('NEW',[v13,Num(0)]);
    H.Call('BIO.mkfs',[v6,v8,v14,v7,v13]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#37#115#32#109#107#102#115#32#97#116#32#34#37#115#34#58#32#37#37#115#92#110),v12,H.Lookup('tskArgs.words').V.Item(Num(0).V.N)]);
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.cd','BIO.done','BIO.error','BIO.fstype','BIO.mkfs','BIO.open','Keyboard.bell','Keyboard.read','StdIO.print','Strings.copy','Terminal.perror','Terminal.print','defErrors.bad_fsys','tskArgs.number','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
