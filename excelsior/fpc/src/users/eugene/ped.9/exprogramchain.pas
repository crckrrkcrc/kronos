unit ExProgramchain;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { chain }
  var
    v1: ICell; { Name1 }
    v2: ICell; { Name2 }
    v3: ICell; { model }
    v21: ICell; { create }
    v22: ICell; { vis }
    v23: ICell; { insert }
    v24: ICell; { trees }
    v25: ICell; { i }
    tmp26: Integer;
    tmp27: Integer;
    tmp28: Integer;
    tmp29: Integer;
    function proc4(const A: array of ICell): ICell; { VisChip }
    var
      v5: ICell; { c }
      v6: ICell; { i }
      v7: ICell; { p }
      v8: ICell; { pn }
      tmp9: Integer;
      tmp10: Integer;
    begin
      Result := nil;
      CheckCount(A,1);
      v5 := A[0].V.Clone;
      v6 := Scalar('INTEGER');
      v7 := Scalar('INTEGER');
      v8 := H.NewValue('pedModel.pin');
      H.Call('StdIO.print',[TextValue(#37#49#53#115),v5.V.Deref.V.Field('name')]);
      if Binary('#',v5.V.Deref.V.Field('type'),Scalar('ADDRESS')).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#32#45#32#37#45#49#53#115),v5.V.Deref.V.Field('type').V.Deref.V.Field('name')]);
      end;
      H.Call('StdIO.print',[TextValue(#32#58#32#37#100#32#37#100#32#37#100#32#61#32#37#100#92#110),v5.V.Deref.V.Field('x'),v5.V.Deref.V.Field('y'),v5.V.Deref.V.Field('r'),Num(0)]);
      v7.V.Put(Num(0));
      v6.V.Put(Num(0));
      tmp9 := Binary('-',v5.V.Deref.V.Field('pno'),Num(1)).V.N;
      tmp10 := Num(1).V.N;
      while InLoop(v6,tmp9,tmp10) do begin
        ExCheckpoint;
        v8.V.Put(Builtin('ADR',[v5.V.Deref.V.Field('pins').V.Item(v6.V.N)]));
        if Binary('>',v7,Num(3)).V.Truth then begin
          v7.V.Put(Num(0));
          H.Call('StdIO.print',[TextValue(#92#110)]);
        end;
        H.Call('StdIO.print',[TextValue(#37#51#100#45#37#45#49#53#115),Binary('+',v8.V.Deref.V.Field('no'),Num(1)),v8.V.Deref.V.Field('sig').V.Deref.V.Field('name')]);
        Builtin('INC',[v7]);
        Advance(v6,tmp10);
      end;
      if Binary('>',v7,Num(0)).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#92#110)]);
      end;
      H.Call('StdIO.print',[TextValue(#59#92#110)]);
    end;
    function proc11(const A: array of ICell): ICell; { VisTree }
    var
      v12: ICell; { s }
      v13: ICell; { i }
      v14: ICell; { p }
      v15: ICell; { pn }
      tmp16: Integer;
      tmp17: Integer;
      tmp18: Integer;
      tmp19: Integer;
    begin
      Result := nil;
      CheckCount(A,1);
      v12 := A[0].V.Clone;
      v13 := Scalar('INTEGER');
      v14 := Scalar('INTEGER');
      v15 := H.NewValue('pedModel.pin');
      H.Call('StdIO.print',[TextValue(#37#115#92#110),v12.V.Deref.V.Field('name')]);
      v14.V.Put(Num(0));
      v13.V.Put(Num(0));
      tmp16 := Binary('-',v12.V.Deref.V.Field('pno'),Num(1)).V.N;
      tmp17 := Num(1).V.N;
      while InLoop(v13,tmp16,tmp17) do begin
        ExCheckpoint;
        if Binary('>',v14,Num(3)).V.Truth then begin
          v14.V.Put(Num(0));
          H.Call('StdIO.print',[TextValue(#92#110)]);
        end;
        if Binary('=',v14,Num(0)).V.Truth then begin
          Builtin('INC',[v14]);
          H.Call('StdIO.print',[TextValue(#32#32#32#32#32#32#32#32)]);
        end;
        v15.V.Put(v12.V.Deref.V.Field('pins').V.Deref.V.Item(v13.V.N));
        H.Call('StdIO.print',[TextValue(#37#52#100#32#37#45#49#52#115),Binary('+',v15.V.Deref.V.Field('no'),Num(1)),v15.V.Deref.V.Field('chp').V.Deref.V.Field('name')]);
        Builtin('INC',[v14]);
        Advance(v13,tmp17);
      end;
      if Binary('>',v14,Num(0)).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#92#110)]);
      end;
      v13.V.Put(Num(0));
      tmp18 := Num(67).V.N;
      tmp19 := Num(1).V.N;
      while InLoop(v13,tmp18,tmp19) do begin
        ExCheckpoint;
        H.Call('StdIO.print',[TextValue(#45)]);
        Advance(v13,tmp19);
      end;
      H.Call('StdIO.print',[TextValue(#92#110)]);
    end;
    function proc20(const A: array of ICell): ICell; { Help }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.WriteLn',[]);
      H.Call('StdIO.Show',[TextValue(#99#104#97#105#110#32#60#102#105#108#101#32#110#97#109#101#62#32#91#45#99#118#105#116#93)]);
      Builtin('HALT',[]);
    end;
  begin
    Result := nil;
    v1 := H.NewValue('pedModel.string');
    v2 := H.NewValue('pedModel.string');
    v3 := H.NewValue('pedModel.board');
    v21 := Scalar('BOOLEAN');
    v22 := Scalar('BOOLEAN');
    v23 := Scalar('BOOLEAN');
    v24 := Scalar('BOOLEAN');
    v25 := Scalar('INTEGER');
    H.Call('Args.ScanFlags',[]);
    v21.V.Put(H.Call('Args.Flag?',[TextValue(#99)]));
    v22.V.Put(H.Call('Args.Flag?',[TextValue(#118)]));
    v23.V.Put(H.Call('Args.Flag?',[TextValue(#105)]));
    v24.V.Put(H.Call('Args.Flag?',[TextValue(#116)]));
    if Binary('#',H.Call('Args.ArgC',[]),Num(1)).V.Truth then begin
      proc20([]);
      Builtin('HALT',[]);
    end;
    H.Call('Args.TakeWord',[v1]);
    v2.V.Put(v1);
    H.Call('Strings.AppStr',[v1,TextValue(#46#99#111#110)]);
    if v21.V.Truth then begin
      if Unary('NOT',H.Call('StdIO.QueryLn',[TextValue(#67#114#101#97#116#101#32#110#101#119#32#109#111#100#101#108#32#63)])).V.Truth then begin
        Builtin('HALT',[]);
      end;
      H.Call('pedModel.cre_board',[v3]);
      StoreValue(v3.V.Deref.V.Field('name'),v2);
    end
    else begin
      v3.V.Put(H.Call('pedModel.ReadModel',[v2]));
    end;
    if Bool(Bool(v21.V.Truth or v23.V.Truth).V.Truth or Unary('NOT',Bool(v22.V.Truth or v24.V.Truth)).V.Truth).V.Truth then begin
      H.Call('pedChain.Execute',[v3,v1]);
      if H.Call('StdIO.QueryLn',[TextValue(#87#114#105#116#101#32#109#111#100#105#102#105#101#100#32#109#111#100#101#108#32#63)]).V.Truth then begin
        H.Call('pedModel.WriteModel',[v2,v3]);
      end;
    end;
    if v22.V.Truth then begin
      v25.V.Put(Num(0));
      tmp26 := Binary('-',v3.V.Deref.V.Field('cno'),Num(1)).V.N;
      tmp27 := Num(1).V.N;
      while InLoop(v25,tmp26,tmp27) do begin
        ExCheckpoint;
        proc4([v3.V.Deref.V.Field('chps').V.Deref.V.Item(v25.V.N)]);
        Advance(v25,tmp27);
      end;
      H.Call('StdIO.print',[TextValue(#36#92#110)]);
    end;
    if v24.V.Truth then begin
      v25.V.Put(Num(0));
      tmp28 := Binary('-',v3.V.Deref.V.Field('sno'),Num(1)).V.N;
      tmp29 := Num(1).V.N;
      while InLoop(v25,tmp28,tmp29) do begin
        ExCheckpoint;
        proc11([v3.V.Deref.V.Field('sigs').V.Deref.V.Item(v25.V.N)]);
        Advance(v25,tmp29);
      end;
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.ArgC','Args.Flag?','Args.ScanFlags','Args.TakeWord','StdIO.QueryLn','StdIO.Show','StdIO.WriteLn','StdIO.print','Strings.AppStr','pedChain.Execute','pedModel.ReadModel','pedModel.WriteModel','pedModel.board','pedModel.chip','pedModel.cre_board','pedModel.pin','pedModel.signal','pedModel.string']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
