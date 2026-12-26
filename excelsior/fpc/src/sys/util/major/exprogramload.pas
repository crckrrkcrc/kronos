unit ExProgramload;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { load }
  var
    v2: ICell; { T }
    v3: ICell; { i }
    v4: ICell; { n }
    v5: ICell; { s }
    tmp6: Integer;
    tmp7: Integer;
    function proc1(const A: array of ICell): ICell; { help }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#32#34#108#111#97#100#34#32#32#108#111#97#100#32#99#111#100#101#115#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#32#32#32#40#99#41#32#75#82#79#78#79#83#92#110#117#115#97#103#101#58#92#110#32#32#32#32#108#111#97#100#32#91#45#104#93#32#123#109#111#100#117#108#101#95#110#97#109#101#125#32#91#65#76#73#65#83#61#97#108#105#97#115#93#32#91#70#65#84#72#69#82#61#102#97#116#104#101#114#93#92#110)]);
    end;
  begin
    Result := nil;
    v2 := H.NewValue('Tasks.TASK');
    v3 := Scalar('INTEGER');
    v4 := Scalar('INTEGER');
    v5 := Scalar('STRING');
    try
      if Bool(Binary('=',Builtin('LEN',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth or H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth).V.Truth then begin
        proc1([]);
        Builtin('HALT',[]);
      end;
      if Bool(H.Call('tskArgs.number',[TextValue(#70#65#84#72#69#82),v4]).V.Truth and Binary('>',v4,Num(0)).V.Truth).V.Truth then begin
        H.Call('Tasks.open',[v2,H.Lookup('Tasks.task0'),v4]);
        if Unary('NOT',H.Lookup('Tasks.done')).V.Truth then begin
          H.Call('Terminal.perror',[H.Lookup('Tasks.error'),TextValue(#84#65#83#75#32#37#100#32#37#37#115#92#110),v4]);
          Builtin('HALT',[H.Lookup('Tasks.error')]);
        end;
      end
      else begin
        v4.V.Put(Num(0));
        v2.V.Put(H.Lookup('Tasks.task0'));
      end;
      if H.Call('tskArgs.string',[TextValue(#65#76#73#65#83),v5]).V.Truth then begin
        Builtin('NEW',[v5]);
      end;
      v3.V.Put(Num(0));
      tmp6 := Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N;
      tmp7 := Num(1).V.N;
      while InLoop(v3,tmp6,tmp7) do begin
        ExCheckpoint;
        H.Call('Tasks.load_codes',[v2,H.Lookup('tskArgs.words').V.Item(v3.V.N),v5]);
        if Unary('NOT',H.Lookup('Tasks.done')).V.Truth then begin
          H.Call('Terminal.perror',[H.Lookup('Tasks.error'),TextValue(#37#115#32#37#37#115#92#110),H.Lookup('Tasks.note')]);
          Builtin('HALT',[H.Lookup('Tasks.error')]);
        end;
        Advance(v3,tmp7);
      end;
    finally
      H.RunFinals;
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['StdIO.print','Tasks.TASK','Tasks.done','Tasks.error','Tasks.load_codes','Tasks.note','Tasks.open','Tasks.task0','Terminal.perror','tskArgs.flag','tskArgs.number','tskArgs.string','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
