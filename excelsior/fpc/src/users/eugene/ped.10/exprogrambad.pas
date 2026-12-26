unit ExProgrambad;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { bad }
  var
    v1: ICell; { Name }
    v2: ICell; { mdl }
    v3: ICell; { CheckedChip }
    v4: ICell; { FreeSignal }
    v5: ICell; { CurSig }
    v6: ICell; { CurChp }
    function proc7(const A: array of ICell): ICell; { SetSig }
    var
      v8: ICell; { p }
    begin
      Result := nil;
      CheckCount(A,1);
      v8 := A[0].V.Clone;
      if Binary('#',H.Call('Model.Tag',[v8]),H.Lookup('Model.pin')).V.Truth then begin
        H.Call('Model.UnTie',[v5.V.Deref.V.Field('TiedPins'),v8]);
        Exit;
      end;
      StoreValue(v8.V.Deref.V.Field('Signal'),v5);
    end;
    function proc9(const A: array of ICell): ICell; { SetChp }
    var
      v10: ICell; { p }
    begin
      Result := nil;
      CheckCount(A,1);
      v10 := A[0].V.Clone;
      if Binary('#',H.Call('Model.Tag',[v10]),H.Lookup('Model.pin')).V.Truth then begin
        H.Call('Model.UnTie',[v6.V.Deref.V.Field('Pins'),v10]);
        Exit;
      end;
      StoreValue(v10.V.Deref.V.Field('Chip'),v6);
    end;
    function proc11(const A: array of ICell): ICell; { SetRel }
    var
      v12: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v12 := A[0].V.Clone;
      if Binary('=',H.Call('Model.Tag',[v12]),H.Lookup('Model.signal')).V.Truth then begin
        v5.V.Put(v12);
        H.Call('Model.Iterate',[v12.V.Deref.V.Field('TiedPins'),Callback(@proc7)]);
      end
      else
      if Binary('=',H.Call('Model.Tag',[v12]),H.Lookup('Model.chip')).V.Truth then begin
        v6.V.Put(v12);
        H.Call('Model.Iterate',[v12.V.Deref.V.Field('Pins'),Callback(@proc9)]);
      end;
    end;
    function proc13(const A: array of ICell): ICell; { ChkSig }
    var
      v14: ICell; { p }
    begin
      Result := nil;
      CheckCount(A,1);
      v14 := A[0].V.Clone;
      Builtin('ASSERT',[Binary('=',H.Call('Model.Tag',[v14]),H.Lookup('Model.pin'))]);
      if Binary('#',v14.V.Deref.V.Field('Signal'),v5).V.Truth then begin
        H.Call('Model.UnTie',[v5.V.Deref.V.Field('TiedPins'),v14]);
      end;
    end;
    function proc15(const A: array of ICell): ICell; { ChkChp }
    var
      v16: ICell; { p }
    begin
      Result := nil;
      CheckCount(A,1);
      v16 := A[0].V.Clone;
      Builtin('ASSERT',[Binary('=',H.Call('Model.Tag',[v16]),H.Lookup('Model.pin'))]);
      if Binary('#',v16.V.Deref.V.Field('Chip'),v6).V.Truth then begin
        H.Call('Model.UnTie',[v6.V.Deref.V.Field('Pins'),v16]);
      end;
    end;
    function proc17(const A: array of ICell): ICell; { ChkRel }
    var
      v18: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v18 := A[0].V.Clone;
      if Binary('=',H.Call('Model.Tag',[v18]),H.Lookup('Model.signal')).V.Truth then begin
        v5.V.Put(v18);
        H.Call('Model.Iterate',[v18.V.Deref.V.Field('TiedPins'),Callback(@proc13)]);
      end
      else
      if Binary('=',H.Call('Model.Tag',[v18]),H.Lookup('Model.chip')).V.Truth then begin
        v6.V.Put(v18);
        H.Call('Model.Iterate',[v18.V.Deref.V.Field('Pins'),Callback(@proc15)]);
      end;
    end;
    function proc19(const A: array of ICell): ICell; { FreeSig }
    var
      v20: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v20 := A[0].V.Clone;
      if Binary('#',H.Call('Model.Tag',[v20]),H.Lookup('Model.signal')).V.Truth then begin
        Exit;
      end;
      if Binary('=',v20.V.Deref.V.Field('Name'),TextValue(#46#46#102#114#101#101#46#46)).V.Truth then begin
        v4.V.Put(v20);
      end;
    end;
    function proc21(const A: array of ICell): ICell; { CheckPin }
    var
      v22: ICell; { o }
      v23: ICell; { i }
      v24: ICell; { p }
    begin
      Result := nil;
      CheckCount(A,1);
      v22 := A[0].V.Clone;
      v23 := Scalar('INTEGER');
      v24 := H.NewValue('Model.Object');
      if Binary('#',H.Call('Model.Tag',[v22]),H.Lookup('Model.externalpin')).V.Truth then begin
        H.Call('Model.UnTie',[v3.V.Deref.V.Field('ChipType').V.Deref.V.Field('ExternalPins'),v22]);
        Exit;
      end;
      v23.V.Put(v22.V.Deref.V.Field('EPinNo'));
      v24.V.Put(H.Call('Model.Lget',[v3.V.Deref.V.Field('Pins'),v23]));
      if Binary('=',v24,Scalar('ADDRESS')).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#99#114#101#97#116#101#32#102#114#101#101#32#112#105#110#32#105#110#32#99#104#105#112#32#37#115#92#110),v3.V.Deref.V.Field('Name')]);
        v24.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.pin')]));
        if Binary('=',v4,Scalar('ADDRESS')).V.Truth then begin
          H.Call('Model.Iterate',[v2.V.Deref.V.Field('All'),Callback(@proc19)]);
        end;
        Builtin('ASSERT',[Binary('#',v4,Scalar('ADDRESS'))]);
        StoreValue(v24.V.Deref.V.Field('Signal'),v4);
        H.Call('Model.Lset',[v3.V.Deref.V.Field('Pins'),v23,v24]);
        H.Call('Model.Tie',[v2.V.Deref.V.Field('All'),v24]);
      end;
      StoreValue(v24.V.Deref.V.Field('No'),v23);
      StoreValue(v24.V.Deref.V.Field('Chip'),v3);
    end;
    function proc25(const A: array of ICell): ICell; { Component }
    var
      v26: ICell; { o }
    begin
      Result := nil;
      CheckCount(A,1);
      v26 := A[0].V.Clone;
      if Binary('#',H.Call('Model.Tag',[v26]),H.Lookup('Model.chip')).V.Truth then begin
        Exit;
      end;
      v3.V.Put(v26);
      H.Call('Model.Iterate',[v26.V.Deref.V.Field('ChipType').V.Deref.V.Field('ExternalPins'),Callback(@proc21)]);
    end;
    function proc27(const A: array of ICell): ICell; { DelSig }
    var
      v28: ICell; { p }
      v29: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v28 := A[0].V.Clone;
      v29 := H.NewValue('Model.Object');
      v29.V.Put(v28.V.Deref.V.Field('Signal'));
      if Binary('=',v29,Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      H.Call('Model.UnTie',[v29.V.Deref.V.Field('TiedPins'),v28]);
    end;
    function proc30(const A: array of ICell): ICell; { Pin }
    var
      v31: ICell; { p }
      v32: ICell; { c }
      v33: ICell; { pc }
    begin
      Result := nil;
      CheckCount(A,1);
      v31 := A[0].V.Clone;
      v32 := H.NewValue('Model.Object');
      v33 := H.NewValue('Model.Object');
      if Binary('#',H.Call('Model.Tag',[v31]),H.Lookup('Model.pin')).V.Truth then begin
        Exit;
      end;
      v32.V.Put(v31.V.Deref.V.Field('Chip'));
      if Binary('=',v32,Scalar('ADDRESS')).V.Truth then begin
        proc27([v31]);
        H.Call('Model.UnTie',[v2.V.Deref.V.Field('All'),v31]);
        Exit;
      end;
      v33.V.Put(H.Call('Model.Lget',[v32.V.Deref.V.Field('Pins'),v31.V.Deref.V.Field('No')]));
      if Binary('=',v33,Scalar('ADDRESS')).V.Truth then begin
        H.Call('Model.Lset',[v32.V.Deref.V.Field('Pins'),v31.V.Deref.V.Field('No'),v31]);
        Exit;
      end;
      if Binary('#',v33,v31).V.Truth then begin
        proc27([v31]);
        H.Call('Model.UnTie',[v2.V.Deref.V.Field('All'),v31]);
      end;
    end;
  begin
    Result := nil;
    v1 := H.NewValue('Model.String');
    v2 := H.NewValue('Model.Object');
    v3 := H.NewValue('Model.Object');
    v4 := H.NewValue('Model.Object');
    v5 := H.NewValue('Model.Object');
    v6 := H.NewValue('Model.Object');
    v4.V.Put(Scalar('ADDRESS'));
    H.Call('Args.TakeWord',[v1]);
    v2.V.Put(H.Call('ModelIO.ReadModel',[v1]));
    H.Call('Model.Iterate',[v2.V.Deref.V.Field('All'),Callback(@proc11)]);
    H.Call('Model.Iterate',[v2.V.Deref.V.Field('All'),Callback(@proc17)]);
    H.Call('Model.Iterate',[v2.V.Deref.V.Field('All'),Callback(@proc25)]);
    H.Call('Model.Iterate',[v2.V.Deref.V.Field('All'),Callback(@proc30)]);
    H.Call('ModelIO.WriteModel',[v2]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.TakeWord','Model.Iterate','Model.Lget','Model.Lset','Model.NewObject','Model.Object','Model.String','Model.Tag','Model.Tie','Model.UnTie','Model.chip','Model.externalpin','Model.pin','Model.signal','ModelIO.ReadModel','ModelIO.WriteModel','Terminal.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
