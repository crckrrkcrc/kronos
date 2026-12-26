unit ExProgramsenv;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { senv }
  var
    v1: ICell; { end }
    v2: ICell; { name }
    v5: ICell; { f }
    v6: ICell; { i }
    v7: ICell; { s }
    v8: ICell; { line }
    tmp9: Integer;
    tmp10: Integer;
    function proc3(const A: array of ICell): ICell; { bio_error }
    begin
      Result := nil;
      CheckCount(A,0);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        H.Call('StdIO.perror',[H.Lookup('BIO.error'),TextValue(#111#112#101#110#40#34#37#115#34#41#58#32#37#37#115#92#110),v2]);
        Builtin('HALT',[]);
      end;
    end;
    function proc4(const A: array of ICell): ICell; { pusage }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#34#115#101#110#118#34#32#115#97#118#101#32#101#110#118#105#114#111#110#109#101#110#116#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#40#99#41#32#75#82#79#78#79#83#92#110#117#115#97#103#101#58#92#110#32#32#32#115#101#110#118#32#91#45#104#99#93#32#123#101#110#118#95#110#97#109#101#125#92#110)]);
      H.Call('StdIO.print',[TextValue(#119#114#105#116#101#115#32#40#97#112#112#101#110#100#115#41#32#118#97#108#117#101#115#32#111#102#32#115#116#114#105#110#103#115#32#105#110#32#101#110#118#105#114#111#110#109#101#110#116#32#105#110#116#111#32#102#105#108#101#92#110#32#32#32#36#72#79#77#69#47#112#114#111#102#105#108#101#46#64#92#110#92#110#32#32#32#32#45#99#32#32#102#111#114#32#99#108#101#97#114#105#110#103#32#116#104#105#115#32#105#110#102#111#114#109#97#116#105#111#110#92#110#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#78#101#100#44#32#68#101#99#32#49#51#32#57#48#92#110)]);
    end;
  begin
    Result := nil;
    v1 := TextValue(#37#69#78#68);
    v2 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v5 := H.NewValue('BIO.FILE');
    v6 := Scalar('INTEGER');
    v7 := Scalar('STRING');
    v8 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth then begin
      proc4([]);
      Builtin('HALT',[]);
    end;
    if Bool(Binary('=',Builtin('LEN',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth and Unary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#99)])).V.Truth).V.Truth then begin
      proc4([]);
      Builtin('HALT',[]);
    end;
    H.Call('tskEnv.get_str',[TextValue(#72#79#77#69),v7]);
    if Unary('NOT',H.Lookup('tskEnv.done')).V.Truth then begin
      H.Call('StdIO.perror',[H.Lookup('tskEnv.error'),TextValue(#104#111#109#101#32#100#105#114#101#99#116#111#114#121#32#97#98#115#101#110#116#58#32#37#37#115#92#110)]);
      Builtin('HALT',[]);
    end;
    H.Call('Strings.print',[v2,TextValue(#37#115#47#37#115),v7,TextValue(#112#114#111#102#105#108#101#46#64)]);
    H.Call('BIO.open',[v5,v2,TextValue(#114#119)]);
    proc3([]);
    H.Call('BIO.check_io',[Bool(True)]);
    while True do begin
      ExCheckpoint;
      H.Call('BIO.getstr',[v5,v8,Num(0)]);
      if Binary('=',H.Lookup('BIO.iolen'),Num(0)).V.Truth then begin
        Break;
      end;
      if Binary('=',v8,v1).V.Truth then begin
        Break;
      end;
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#99)]).V.Truth then begin
      H.Call('BIO.cut',[v5,H.Call('BIO.pos',[v5])]);
      proc3([]);
    end
    else begin
      if Binary('=',H.Lookup('BIO.iolen'),Num(0)).V.Truth then begin
        H.Call('BIO.print',[v5,TextValue(#37#115#92#110),v1]);
      end;
      v6.V.Put(Num(0));
      tmp9 := Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N;
      tmp10 := Num(1).V.N;
      while InLoop(v6,tmp9,tmp10) do begin
        ExCheckpoint;
        H.Call('tskEnv.get_str',[H.Lookup('tskArgs.words').V.Item(v6.V.N),v7]);
        if H.Lookup('tskEnv.done').V.Truth then begin
          H.Call('BIO.print',[v5,TextValue(#37#115#61#34#37#115#34#92#110),H.Lookup('tskArgs.words').V.Item(v6.V.N),v7]);
        end;
        Advance(v6,tmp10);
      end;
    end;
    H.Call('BIO.close',[v5]);
    proc3([]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.check_io','BIO.close','BIO.cut','BIO.done','BIO.error','BIO.getstr','BIO.iolen','BIO.open','BIO.pos','BIO.print','StdIO.perror','StdIO.print','Strings.print','tskArgs.flag','tskArgs.words','tskEnv.done','tskEnv.error','tskEnv.get_str']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
