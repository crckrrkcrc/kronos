unit ExProgramt;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { t }
  var
    v1: ICell; { cnt }
    v2: ICell; { dic }
    v3: ICell; { new }
    v4: ICell; { old }
    v5: ICell; { key }
    v6: ICell; { out }
    function proc7(const A: array of ICell): ICell; { one_old }
    var
      v8: ICell; { ch }
      v9: ICell; { r }
    begin
      Result := nil;
      CheckCount(A,0);
      v8 := Scalar('CHAR');
      v9 := Scalar('BOOLEAN');
      if H.Call('dicFile.get',[v2,H.Lookup('vocVoc.word'),v6]).V.Truth then begin
        if Binary('#',v6,H.Lookup('vocVoc.trn')).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#37#115#92#110),H.Lookup('vocVoc.word')]);
          H.Call('Terminal.print',[TextValue(#32#32#37#115#92#110),v6]);
          H.Call('Terminal.print',[TextValue(#32#32#37#115#92#110),H.Lookup('vocVoc.trn')]);
          H.Call('Terminal.print',[TextValue(#32#32#32#32#32#102#105#114#115#116#63)]);
          repeat
            ExCheckpoint;
            v8.V.Put(H.Call('Terminal.Read',[]));
          until Bool(Binary('=',v8,TextValue(#121)).V.Truth or Binary('=',v8,TextValue(#110)).V.Truth).V.Truth;
          H.Call('Terminal.print',[TextValue(#92#110)]);
          v9.V.Put(Binary('=',v8,TextValue(#110)));
        end
        else begin
          v9.V.Put(Bool(False));
        end;
      end
      else begin
        v9.V.Put(Bool(True));
      end;
      if v9.V.Truth then begin
        H.Call('dicFile.put',[v2,H.Lookup('vocVoc.word'),H.Lookup('vocVoc.trn')]);
        Builtin('INC',[v1]);
        H.Call('Terminal.print',[TextValue(#37#100#92#114),v1]);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function proc10(const A: array of ICell): ICell; { get_old }
    var
      v11: ICell; { nm }
    begin
      Result := nil;
      CheckCount(A,0);
      v11 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      while True do begin
        ExCheckpoint;
        v1.V.Put(Num(0));
        H.Call('Args.TakeWord',[v11]);
        if Binary('=',v11,TextValue('')).V.Truth then begin
          Exit;
        end;
        H.Call('BIO.checkHALT',[H.Call('vocVoc.open',[v4,v11]),TextValue(#111#112#101#110)]);
        H.Lookup('vocVoc.key').V.Put(TextValue(#42));
        H.Call('BIO.checkHALT',[H.Call('vocVoc.find',[v4,Callback(@proc7)]),TextValue(#102#105#110#100)]);
        H.Call('BIO.checkHALT',[H.Call('vocVoc.close',[v4]),TextValue(#99#108#111#115#101)]);
        H.Call('Terminal.print',[TextValue(#37#56#115#32#37#52#100#32#119#111#114#100#115#92#110),v11,v1]);
      end;
    end;
    function proc12(const A: array of ICell): ICell; { one_new }
    var
      v13: ICell; { i }
      v14: ICell; { o }
    begin
      Result := nil;
      CheckCount(A,2);
      v13 := A[0].V.Clone;
      v14 := A[1].V.Clone;
      H.Call('dicFile.put',[v2,v13,v14]);
      Builtin('INC',[v1]);
      H.Call('Terminal.print',[TextValue(#37#100#92#114),v1]);
      Exit(Bool(False).V.Clone);
    end;
    function proc15(const A: array of ICell): ICell; { get_new }
    var
      v16: ICell; { nm }
    begin
      Result := nil;
      CheckCount(A,0);
      v16 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      while True do begin
        ExCheckpoint;
        v1.V.Put(Num(0));
        H.Call('Args.TakeWord',[v16]);
        if Binary('=',v16,TextValue('')).V.Truth then begin
          Exit;
        end;
        H.Call('dicFile.open',[v3,v16]);
        H.Call('dicFile.rebalance',[v3,Callback(@proc12)]);
        H.Call('dicFile.close',[v3]);
        H.Call('Terminal.print',[TextValue(#37#56#115#32#37#52#100#32#119#111#114#100#115#92#110),v16,v1]);
      end;
    end;
    function proc17(const A: array of ICell): ICell; { show }
    var
      v18: ICell; { i }
      v19: ICell; { o }
    begin
      Result := nil;
      CheckCount(A,2);
      v18 := A[0].V.Clone;
      v19 := A[1].V.Clone;
      H.Call('Terminal.print',[TextValue(#37#115#32#61#32#37#115#92#110),v18,v19]);
      Builtin('INC',[v1]);
      Exit(Bool(False).V.Clone);
    end;
  begin
    Result := nil;
    v1 := Scalar('INTEGER');
    v2 := H.NewValue('dicFile.dictionary');
    v3 := H.NewValue('dicFile.dictionary');
    v4 := H.NewValue('vocVoc.dictionary');
    v5 := H.NewValue('dicFile.text');
    v6 := H.NewValue('dicFile.text');
    H.Call('Args.ScanFlags',[]);
    if H.Call('Args.Flag?',[TextValue(#99)]).V.Truth then begin
      H.Call('dicFile.create',[v2,TextValue(#118#118#118)]);
      H.Call('dicFile.close',[v2]);
      Builtin('HALT',[]);
    end;
    H.Call('dicFile.open',[v2,TextValue(#118#118#118)]);
    if H.Call('Args.Flag?',[TextValue(#109)]).V.Truth then begin
      if H.Call('Args.Flag?',[TextValue(#111)]).V.Truth then begin
        proc10([]);
      end
      else begin
        proc15([]);
      end;
    end
    else begin
      H.Call('Args.TakeWord',[v5]);
      H.Call('dicFile.find',[v2,v5,Callback(@proc17)]);
    end;
    H.Call('dicFile.close',[v2]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.Flag?','Args.ScanFlags','Args.TakeWord','BIO.checkHALT','Terminal.Read','Terminal.print','dicFile.close','dicFile.create','dicFile.dictionary','dicFile.find','dicFile.get','dicFile.open','dicFile.put','dicFile.rebalance','dicFile.text','vocVoc.close','vocVoc.dictionary','vocVoc.find','vocVoc.key','vocVoc.open','vocVoc.trn','vocVoc.word']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
