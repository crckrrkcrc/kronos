unit ExProgramgenlib;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { genlib }
  var
    v1: ICell; { mdl }
    v2: ICell; { p }
    v3: ICell; { i }
    v4: ICell; { Name }
    function proc5(const A: array of ICell): ICell; { dip }
    var
      v6: ICell; { nm }
      v7: ICell; { size }
      v8: ICell; { no }
      v9: ICell; { i }
      tmp10: Integer;
      tmp11: Integer;
    begin
      Result := nil;
      CheckCount(A,3);
      v6 := A[0].V.Clone;
      v7 := A[1].V.Clone;
      v8 := A[2].V.Clone;
      v9 := Scalar('INTEGER');
      H.Call('StdIO.print',[TextValue(#37#115#92#110),v6]);
      H.Call('Strings.print',[v4,TextValue(#37#115),v6]);
      v1.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.chiptype')]));
      StoreValue(v1.V.Deref.V.Field('Name'),v4);
      StoreValue(v1.V.Deref.V.Field('ctX'),Binary('*',Binary('-',Binary('DIV',v8,Num(2)),Num(1)),Num(96)));
      StoreValue(v1.V.Deref.V.Field('ctY'),Binary('*',Num(96),v7));
      v9.V.Put(Num(0));
      tmp10 := Binary('-',v8,Num(1)).V.N;
      tmp11 := Num(1).V.N;
      while InLoop(v9,tmp10,tmp11) do begin
        ExCheckpoint;
        v2.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.externalpin')]));
        H.Call('Model.Lset',[v1.V.Deref.V.Field('ExternalPins'),v9,v2]);
        StoreValue(v2.V.Deref.V.Field('EPinNo'),v9);
        StoreValue(v2.V.Deref.V.Field('Host'),v1);
        if Binary('<',v9,Binary('DIV',v8,Num(2))).V.Truth then begin
          StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',v9,Num(96)));
          StoreValue(v2.V.Deref.V.Field('PinY'),Num(0));
        end
        else begin
          StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',Binary('-',Binary('-',v8,v9),Num(1)),Num(96)));
          StoreValue(v2.V.Deref.V.Field('PinY'),Binary('*',Num(96),v7));
        end;
        H.Call('ModelMisc.StartConductor',[v2,Bool(True)]);
        H.Lookup('ModelMisc.X1').V.Put(v2.V.Deref.V.Field('PinX'));
        H.Lookup('ModelMisc.X2').V.Put(v2.V.Deref.V.Field('PinX'));
        H.Lookup('ModelMisc.Y1').V.Put(v2.V.Deref.V.Field('PinY'));
        H.Lookup('ModelMisc.Y2').V.Put(v2.V.Deref.V.Field('PinY'));
        H.Lookup('ModelMisc.Size').V.Put(H.Lookup('pedTools.Tools').V.Item(Num(5).V.N).V.Field('VSize'));
        H.Lookup('ModelMisc.ViasSize').V.Put(H.Lookup('pedTools.Tools').V.Item(Num(5).V.N).V.Field('DSize'));
        H.Lookup('ModelMisc.Layer').V.Put(AddRange(Scalar('BITSET'),Num(0),Num(1)));
        H.Lookup('ModelMisc.Fixed').V.Put(Bool(True));
        H.Call('ModelMisc.AppConductor',[Bool(True)]);
        H.Call('Strings.print',[v2.V.Deref.V.Field('Name'),TextValue(#101#120#116#32#112#105#110#32#37#100),Binary('+',v2.V.Deref.V.Field('EPinNo'),Num(1))]);
        Advance(v9,tmp11);
      end;
      H.Call('ModelIO.WriteModel',[v1]);
    end;
    function proc12(const A: array of ICell): ICell; { sip }
    var
      v13: ICell; { nm }
      v14: ICell; { size }
      v15: ICell; { no }
      v16: ICell; { i }
      tmp17: Integer;
      tmp18: Integer;
    begin
      Result := nil;
      CheckCount(A,3);
      v13 := A[0].V.Clone;
      v14 := A[1].V.Clone;
      v15 := A[2].V.Clone;
      v16 := Scalar('INTEGER');
      H.Call('StdIO.print',[TextValue(#37#115#92#110),v13]);
      H.Call('Strings.print',[v4,TextValue(#37#115),v13]);
      v1.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.chiptype')]));
      StoreValue(v1.V.Deref.V.Field('Name'),v4);
      StoreValue(v1.V.Deref.V.Field('ctX'),Binary('*',Binary('-',v15,Num(1)),Num(96)));
      StoreValue(v1.V.Deref.V.Field('ctY'),Binary('*',Num(96),v14));
      v16.V.Put(Num(0));
      tmp17 := Binary('-',v15,Num(1)).V.N;
      tmp18 := Num(1).V.N;
      while InLoop(v16,tmp17,tmp18) do begin
        ExCheckpoint;
        v2.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.externalpin')]));
        H.Call('Model.Lset',[v1.V.Deref.V.Field('ExternalPins'),v16,v2]);
        StoreValue(v2.V.Deref.V.Field('EPinNo'),v16);
        StoreValue(v2.V.Deref.V.Field('Host'),v1);
        StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',v16,Num(96)));
        StoreValue(v2.V.Deref.V.Field('PinY'),Num(0));
        H.Call('ModelMisc.StartConductor',[v2,Bool(True)]);
        H.Lookup('ModelMisc.X1').V.Put(v2.V.Deref.V.Field('PinX'));
        H.Lookup('ModelMisc.X2').V.Put(v2.V.Deref.V.Field('PinX'));
        H.Lookup('ModelMisc.Y1').V.Put(v2.V.Deref.V.Field('PinY'));
        H.Lookup('ModelMisc.Y2').V.Put(v2.V.Deref.V.Field('PinY'));
        H.Lookup('ModelMisc.Size').V.Put(H.Lookup('pedTools.Tools').V.Item(Num(5).V.N).V.Field('VSize'));
        H.Lookup('ModelMisc.ViasSize').V.Put(H.Lookup('pedTools.Tools').V.Item(Num(5).V.N).V.Field('DSize'));
        H.Lookup('ModelMisc.Layer').V.Put(AddRange(Scalar('BITSET'),Num(0),Num(1)));
        H.Lookup('ModelMisc.Fixed').V.Put(Bool(True));
        H.Call('ModelMisc.AppConductor',[Bool(True)]);
        H.Call('Strings.print',[v2.V.Deref.V.Field('Name'),TextValue(#101#120#116#32#112#105#110#32#37#100),Binary('+',v2.V.Deref.V.Field('EPinNo'),Num(1))]);
        Advance(v16,tmp18);
      end;
      H.Call('ModelIO.WriteModel',[v1]);
    end;
    function proc19(const A: array of ICell): ICell; { matrix }
    var
      v20: ICell; { nm }
      v21: ICell; { pins }
      v22: ICell; { lines }
      v23: ICell; { l }
      v24: ICell; { k }
      tmp25: Integer;
      tmp26: Integer;
      tmp27: Integer;
      tmp28: Integer;
    begin
      Result := nil;
      CheckCount(A,3);
      v20 := A[0].V.Clone;
      v21 := A[1].V.Clone;
      v22 := A[2].V.Clone;
      v23 := Scalar('INTEGER');
      v24 := Scalar('INTEGER');
      H.Call('StdIO.print',[TextValue(#37#115#92#110),v20]);
      H.Call('Strings.print',[v4,TextValue(#37#115),v20]);
      v1.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.chiptype')]));
      StoreValue(v1.V.Deref.V.Field('Name'),v4);
      StoreValue(v1.V.Deref.V.Field('ctY'),Binary('*',Binary('-',v22,Num(1)),Num(96)));
      StoreValue(v1.V.Deref.V.Field('ctX'),Binary('*',Binary('-',v21,Num(1)),Num(96)));
      v23.V.Put(Num(0));
      tmp25 := Binary('-',v22,Num(1)).V.N;
      tmp26 := Num(1).V.N;
      while InLoop(v23,tmp25,tmp26) do begin
        ExCheckpoint;
        v24.V.Put(Num(0));
        tmp27 := Binary('-',v21,Num(1)).V.N;
        tmp28 := Num(1).V.N;
        while InLoop(v24,tmp27,tmp28) do begin
          ExCheckpoint;
          v2.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.externalpin')]));
          H.Call('Model.Lset',[v1.V.Deref.V.Field('ExternalPins'),Binary('+',Binary('*',v23,v21),v24),v2]);
          StoreValue(v2.V.Deref.V.Field('EPinNo'),Binary('+',Binary('*',v23,v21),v24));
          StoreValue(v2.V.Deref.V.Field('Host'),v1);
          StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',v24,Num(96)));
          StoreValue(v2.V.Deref.V.Field('PinY'),Binary('*',Binary('-',Binary('-',v22,Num(1)),v23),Num(96)));
          H.Call('ModelMisc.StartConductor',[v2,Bool(True)]);
          H.Lookup('ModelMisc.X1').V.Put(v2.V.Deref.V.Field('PinX'));
          H.Lookup('ModelMisc.X2').V.Put(v2.V.Deref.V.Field('PinX'));
          H.Lookup('ModelMisc.Y1').V.Put(v2.V.Deref.V.Field('PinY'));
          H.Lookup('ModelMisc.Y2').V.Put(v2.V.Deref.V.Field('PinY'));
          H.Lookup('ModelMisc.Size').V.Put(H.Lookup('pedTools.Tools').V.Item(Num(5).V.N).V.Field('VSize'));
          H.Lookup('ModelMisc.ViasSize').V.Put(H.Lookup('pedTools.Tools').V.Item(Num(5).V.N).V.Field('DSize'));
          H.Lookup('ModelMisc.Layer').V.Put(AddRange(Scalar('BITSET'),Num(0),Num(1)));
          H.Lookup('ModelMisc.Fixed').V.Put(Bool(True));
          H.Call('ModelMisc.AppConductor',[Bool(True)]);
          H.Call('Strings.print',[v2.V.Deref.V.Field('Name'),TextValue(#101#120#116#32#112#105#110#32#37#100),Binary('+',v2.V.Deref.V.Field('EPinNo'),Num(1))]);
          Advance(v24,tmp28);
        end;
        Advance(v23,tmp26);
      end;
      H.Call('ModelIO.WriteModel',[v1]);
    end;
    function proc29(const A: array of ICell): ICell; { rh }
    var
      v30: ICell; { nm }
      v31: ICell; { size }
      v32: ICell; { i }
      tmp33: Integer;
      tmp34: Integer;
    begin
      Result := nil;
      CheckCount(A,2);
      v30 := A[0].V.Clone;
      v31 := A[1].V.Clone;
      v32 := Scalar('INTEGER');
      H.Call('StdIO.print',[TextValue(#37#115#92#110),v30]);
      H.Call('Strings.print',[v4,TextValue(#37#115),v30]);
      v1.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.chiptype')]));
      StoreValue(v1.V.Deref.V.Field('Name'),v4);
      StoreValue(v1.V.Deref.V.Field('ctY'),Num(96));
      StoreValue(v1.V.Deref.V.Field('ctX'),Binary('*',Num(96),v31));
      v32.V.Put(Num(0));
      tmp33 := Num(1).V.N;
      tmp34 := Num(1).V.N;
      while InLoop(v32,tmp33,tmp34) do begin
        ExCheckpoint;
        v2.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.externalpin')]));
        H.Call('Model.Lset',[v1.V.Deref.V.Field('ExternalPins'),v32,v2]);
        StoreValue(v2.V.Deref.V.Field('EPinNo'),v32);
        StoreValue(v2.V.Deref.V.Field('Host'),v1);
        StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',Binary('*',v32,v31),Num(96)));
        StoreValue(v2.V.Deref.V.Field('PinY'),Num(0));
        H.Call('ModelMisc.StartConductor',[v2,Bool(True)]);
        H.Lookup('ModelMisc.X1').V.Put(v2.V.Deref.V.Field('PinX'));
        H.Lookup('ModelMisc.X2').V.Put(v2.V.Deref.V.Field('PinX'));
        H.Lookup('ModelMisc.Y1').V.Put(v2.V.Deref.V.Field('PinY'));
        H.Lookup('ModelMisc.Y2').V.Put(v2.V.Deref.V.Field('PinY'));
        H.Lookup('ModelMisc.Size').V.Put(H.Lookup('pedTools.Tools').V.Item(Num(5).V.N).V.Field('VSize'));
        H.Lookup('ModelMisc.ViasSize').V.Put(H.Lookup('pedTools.Tools').V.Item(Num(5).V.N).V.Field('DSize'));
        H.Lookup('ModelMisc.Layer').V.Put(AddRange(Scalar('BITSET'),Num(0),Num(1)));
        H.Lookup('ModelMisc.Fixed').V.Put(Bool(True));
        H.Call('ModelMisc.AppConductor',[Bool(True)]);
        H.Call('Strings.print',[v2.V.Deref.V.Field('Name'),TextValue(#101#120#116#32#112#105#110#32#37#100),Binary('+',v2.V.Deref.V.Field('EPinNo'),Num(1))]);
        H.Call('ModelIO.WriteModel',[v1]);
        Advance(v32,tmp34);
      end;
    end;
    function proc35(const A: array of ICell): ICell; { pln }
    var
      v36: ICell; { nm }
      v37: ICell; { size }
      v38: ICell; { no }
      v39: ICell; { i }
      tmp40: Integer;
      tmp41: Integer;
    begin
      Result := nil;
      CheckCount(A,3);
      v36 := A[0].V.Clone;
      v37 := A[1].V.Clone;
      v38 := A[2].V.Clone;
      v39 := Scalar('INTEGER');
      H.Call('StdIO.print',[TextValue(#37#115#92#110),v36]);
      H.Call('Strings.print',[v4,TextValue(#37#115),v36]);
      v1.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.chiptype')]));
      StoreValue(v1.V.Deref.V.Field('Name'),v4);
      StoreValue(v1.V.Deref.V.Field('ctX'),Binary('*',Binary('-',Binary('DIV',Binary('+',Binary('DIV',v38,Num(2)),Num(1)),Num(2)),Num(1)),Num(96)));
      StoreValue(v1.V.Deref.V.Field('ctY'),Binary('*',Num(96),v37));
      v39.V.Put(Num(0));
      tmp40 := Binary('-',v38,Num(1)).V.N;
      tmp41 := Num(1).V.N;
      while InLoop(v39,tmp40,tmp41) do begin
        ExCheckpoint;
        v2.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.externalpin')]));
        H.Call('Model.Lset',[v1.V.Deref.V.Field('ExternalPins'),v39,v2]);
        StoreValue(v2.V.Deref.V.Field('EPinNo'),v39);
        StoreValue(v2.V.Deref.V.Field('Host'),v1);
        if Binary('<',v39,Binary('DIV',v38,Num(2))).V.Truth then begin
          StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',v39,Num(48)));
          StoreValue(v2.V.Deref.V.Field('PinY'),Binary('*',Binary('MOD',Binary('+',v39,Num(1)),Num(2)),Num(96)));
        end
        else begin
          StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',Binary('-',Binary('-',v38,v39),Num(1)),Num(48)));
          StoreValue(v2.V.Deref.V.Field('PinY'),Binary('*',Num(96),Binary('-',v37,Binary('MOD',v39,Num(2)))));
        end;
        H.Call('ModelMisc.StartConductor',[v2,Bool(True)]);
        H.Lookup('ModelMisc.X1').V.Put(v2.V.Deref.V.Field('PinX'));
        H.Lookup('ModelMisc.X2').V.Put(v2.V.Deref.V.Field('PinX'));
        H.Lookup('ModelMisc.Y1').V.Put(v2.V.Deref.V.Field('PinY'));
        H.Lookup('ModelMisc.Y2').V.Put(v2.V.Deref.V.Field('PinY'));
        H.Lookup('ModelMisc.Size').V.Put(H.Lookup('pedTools.Tools').V.Item(Num(5).V.N).V.Field('VSize'));
        H.Lookup('ModelMisc.ViasSize').V.Put(H.Lookup('pedTools.Tools').V.Item(Num(5).V.N).V.Field('DSize'));
        H.Lookup('ModelMisc.Layer').V.Put(AddRange(Scalar('BITSET'),Num(0),Num(1)));
        H.Lookup('ModelMisc.Fixed').V.Put(Bool(True));
        H.Call('ModelMisc.AppConductor',[Bool(True)]);
        H.Call('Strings.print',[v2.V.Deref.V.Field('Name'),TextValue(#101#120#116#32#112#105#110#32#37#100),Binary('+',v2.V.Deref.V.Field('EPinNo'),Num(1))]);
        Advance(v39,tmp41);
      end;
      H.Call('ModelIO.WriteModel',[v1]);
    end;
    function proc42(const A: array of ICell): ICell; { brd }
    var
      v43: ICell; { nm }
    begin
      Result := nil;
      CheckCount(A,1);
      v43 := A[0].V.Clone;
      H.Call('StdIO.print',[TextValue(#37#115#92#110),v43]);
      H.Call('Strings.print',[v4,TextValue(#37#115),v43]);
      v1.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.chiptype')]));
      StoreValue(v1.V.Deref.V.Field('Name'),v4);
      StoreValue(v1.V.Deref.V.Field('ctX'),Num(0));
      StoreValue(v1.V.Deref.V.Field('ctY'),Num(0));
      H.Call('ModelIO.WriteModel',[v1]);
    end;
  begin
    Result := nil;
    v1 := H.NewValue('Model.Object');
    v2 := H.NewValue('Model.Object');
    v3 := Scalar('INTEGER');
    v4 := H.NewValue('Model.String');
    proc19([TextValue(#83#78#80#53#57),Num(32),Num(3)]);
    proc5([TextValue(#68#73#80#56),Num(3),Num(8)]);
    proc5([TextValue(#68#73#80#49#52),Num(3),Num(14)]);
    proc5([TextValue(#68#73#80#49#54),Num(3),Num(16)]);
    proc5([TextValue(#68#73#80#49#56),Num(3),Num(18)]);
    proc5([TextValue(#68#73#80#50#48),Num(3),Num(20)]);
    proc5([TextValue(#68#73#80#50#52),Num(6),Num(24)]);
    proc5([TextValue(#68#73#80#50#56),Num(6),Num(28)]);
    proc5([TextValue(#68#73#80#52#48),Num(6),Num(40)]);
    proc12([TextValue(#83#73#80#56),Num(1),Num(10)]);
    proc12([TextValue(#83#73#80#49#48),Num(1),Num(10)]);
    proc35([TextValue(#80#76#78#52#50),Num(10),Num(42)]);
    proc35([TextValue(#80#76#78#52#56),Num(10),Num(48)]);
    proc12([TextValue(#77#76#84#49#50#53),Num(1),Num(2)]);
    proc12([TextValue(#83#84#82#51),Num(1),Num(3)]);
    proc12([TextValue(#80#73#78),Num(1),Num(1)]);
    proc29([TextValue(#82#72),Num(4)]);
    proc12([TextValue(#83#84#82#51#50),Num(1),Num(32)]);
    proc5([TextValue(#68#73#80#54#52),Num(9),Num(64)]);
    proc5([TextValue(#67#79#78#54),Num(1),Num(6)]);
    proc5([TextValue(#67#79#78#49#54),Num(1),Num(16)]);
    proc5([TextValue(#68#73#80#49#56#87),Num(4),Num(18)]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Model.Lset','Model.NewObject','Model.Object','Model.String','Model.chiptype','Model.externalpin','ModelIO.WriteModel','ModelMisc.AppConductor','ModelMisc.Fixed','ModelMisc.Layer','ModelMisc.Size','ModelMisc.StartConductor','ModelMisc.ViasSize','ModelMisc.X1','ModelMisc.X2','ModelMisc.Y1','ModelMisc.Y2','StdIO.print','Strings.print','pedTools.Tools']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
