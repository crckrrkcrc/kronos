unit ExProgramtmspo;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { tmspo }
  var
    v1: ICell; { f }
    v2: ICell; { t }
    function proc3(const A: array of ICell): ICell; { check }
    var
      v4: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v4 := A[0];
      if H.Lookup('BIO.done').V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#116#109#115#112#111#46#37#115#40#41#58#32#37#37#115#92#110),v4]);
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    function proc5(const A: array of ICell): ICell; { create }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('BIO.create',[v1,H.Lookup('tskArgs.words').V.Item(Num(0).V.N),TextValue(#114#119#104),Num(4)]);
      proc3([TextValue(#99#114#101#97#116#101)]);
      v2.V.Put(H.Call('Time.time',[]));
      H.Call('BIO.write',[v1,Builtin('ADR',[v2]),Num(4)]);
      proc3([TextValue(#119#114#105#116#101)]);
      H.Call('BIO.seek',[v1,Num(0),Num(0)]);
      proc3([TextValue(#115#101#101#107)]);
    end;
    function proc6(const A: array of ICell): ICell; { try_save_time }
    var
      v7: ICell; { t }
    begin
      Result := nil;
      CheckCount(A,0);
      v7 := Scalar('INTEGER');
      H.Call('BIO.open',[v1,H.Lookup('tskArgs.words').V.Item(Num(0).V.N),TextValue(#119)]);
      if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        Exit;
      end;
      v7.V.Put(H.Call('Time.time',[]));
      H.Call('BIO.write',[v1,Builtin('ADR',[v7]),Num(4)]);
      proc3([TextValue(#119#114#105#116#101)]);
      H.Call('BIO.close',[v1]);
      proc3([TextValue(#99#108#111#115#101)]);
    end;
    function proc8(const A: array of ICell): ICell; { TimeSaver }
    var
      v9: ICell; { t }
    begin
      Result := nil;
      CheckCount(A,0);
      v9 := Scalar('INTEGER');
      H.Call('tskEnv.become_ipr',[]);
      while True do begin
        ExCheckpoint;
        v9.V.Put(H.Call('Time.time',[]));
        repeat
          ExCheckpoint;
          H.Call('Time.delay',[Num(10),H.Lookup('Time.sec')]);
        until Binary('>=',Binary('-',H.Call('Time.time',[]),Binary('*',Num(3),Num(60))),v9).V.Truth;
        proc6([]);
      end;
    end;
    function proc10(const A: array of ICell): ICell; { start_spooler }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('BIO.open',[v1,H.Lookup('tskArgs.words').V.Item(Num(0).V.N),TextValue(#114#119)]);
      if H.Lookup('BIO.done').V.Truth then begin
      end
      else
      if Binary('=',H.Lookup('BIO.error'),H.Lookup('defErrors.no_entry')).V.Truth then begin
        proc5([]);
      end
      else begin
        proc3([TextValue(#111#112#101#110)]);
      end;
      H.Call('BIO.read',[v1,Builtin('ADR',[v2]),Num(4)]);
      proc3([TextValue(#114#101#97#100)]);
      H.Call('BIO.close',[v1]);
      proc3([TextValue(#99#108#111#115#101)]);
      H.Call('Time.set_time',[v2]);
      proc8([]);
    end;
  begin
    Result := nil;
    v1 := H.NewValue('BIO.FILE');
    v2 := Scalar('INTEGER');
    if Bool(Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth or H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth).V.Truth then begin
      H.Call('StdIO.print',[TextValue(#32#32#34#116#109#115#112#111#34#32#116#105#109#101#32#115#112#111#111#108#101#114#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#32#32#32#40#99#41#32#75#82#79#78#79#83#92#110#117#115#97#103#101#58#92#110#32#32#32#116#109#115#112#111#32#102#105#108#101#110#97#109#101#32#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#114#101#97#100#32#116#105#109#101#32#102#114#111#109#32#115#112#101#99#105#102#105#101#100#32#102#105#108#101#32#98#101#105#110#103#32#115#116#97#114#116#101#100#92#110#32#97#110#100#32#115#97#118#101#32#99#117#114#114#101#110#116#32#116#105#109#101#32#116#111#32#105#116#32#101#118#101#114#121#32#109#105#110#117#116#101)]);
      Builtin('HALT',[]);
    end
    else begin
      proc10([]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.close','BIO.create','BIO.done','BIO.error','BIO.open','BIO.read','BIO.seek','BIO.write','StdIO.print','Terminal.perror','Time.delay','Time.sec','Time.set_time','Time.time','defErrors.no_entry','tskArgs.flag','tskArgs.words','tskEnv.become_ipr']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
