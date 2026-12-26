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
      tmp9: Integer;
      tmp10: Integer;
    begin
      Result := nil;
      CheckCount(A,3);
      v6 := A[0].V.Clone;
      v7 := A[1].V.Clone;
      v8 := A[2].V.Clone;
      H.Call('StdIO.Show',[v6]);
      H.Call('Strings.Str1',[v4,v6]);
      v1.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.chiptype')]));
      StoreValue(v1.V.Deref.V.Field('Name'),v4);
      StoreValue(v1.V.Deref.V.Field('ctX'),Binary('*',Binary('-',Binary('DIV',v8,Num(2)),Num(1)),Num(96)));
      StoreValue(v1.V.Deref.V.Field('ctY'),Binary('*',Num(96),v7));
      v3.V.Put(Num(0));
      tmp9 := Binary('-',v8,Num(1)).V.N;
      tmp10 := Num(1).V.N;
      while InLoop(v3,tmp9,tmp10) do begin
        ExCheckpoint;
        v2.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.externalpin')]));
        H.Call('Model.Tie',[v1.V.Deref.V.Field('All'),v2]);
        H.Call('Model.Lset',[v1.V.Deref.V.Field('ExternalPins'),v3,v2]);
        StoreValue(v2.V.Deref.V.Field('EPinNo'),v3);
        StoreValue(v2.V.Deref.V.Field('Host'),v1);
        if Binary('<',v3,Binary('DIV',v8,Num(2))).V.Truth then begin
          StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',v3,Num(96)));
          StoreValue(v2.V.Deref.V.Field('PinY'),Num(0));
        end
        else begin
          StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',Binary('-',Binary('-',v8,v3),Num(1)),Num(96)));
          StoreValue(v2.V.Deref.V.Field('PinY'),Binary('*',Num(96),v7));
        end;
        Advance(v3,tmp10);
      end;
      H.Call('ModelIO.WriteModel',[v1]);
    end;
    function proc11(const A: array of ICell): ICell; { sip }
    var
      v12: ICell; { nm }
      v13: ICell; { size }
      v14: ICell; { no }
      tmp15: Integer;
      tmp16: Integer;
    begin
      Result := nil;
      CheckCount(A,3);
      v12 := A[0].V.Clone;
      v13 := A[1].V.Clone;
      v14 := A[2].V.Clone;
      H.Call('StdIO.Show',[v12]);
      H.Call('Strings.Str1',[v4,v12]);
      v1.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.chiptype')]));
      StoreValue(v1.V.Deref.V.Field('Name'),v4);
      StoreValue(v1.V.Deref.V.Field('ctX'),Binary('*',Binary('-',v14,Num(1)),Num(96)));
      StoreValue(v1.V.Deref.V.Field('ctY'),Binary('*',Num(96),v13));
      v3.V.Put(Num(0));
      tmp15 := Binary('-',v14,Num(1)).V.N;
      tmp16 := Num(1).V.N;
      while InLoop(v3,tmp15,tmp16) do begin
        ExCheckpoint;
        v2.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.externalpin')]));
        H.Call('Model.Tie',[v1.V.Deref.V.Field('All'),v2]);
        H.Call('Model.Lset',[v1.V.Deref.V.Field('ExternalPins'),v3,v2]);
        StoreValue(v2.V.Deref.V.Field('EPinNo'),v3);
        StoreValue(v2.V.Deref.V.Field('Host'),v1);
        StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',v3,Num(96)));
        StoreValue(v2.V.Deref.V.Field('PinY'),Num(0));
        Advance(v3,tmp16);
      end;
      H.Call('ModelIO.WriteModel',[v1]);
    end;
    function proc17(const A: array of ICell): ICell; { snp59 }
    var
      tmp18: Integer;
      tmp19: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('Strings.Str1',[v4,TextValue(#83#78#80#53#57)]);
      H.Call('StdIO.Show',[v4]);
      v1.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.chiptype')]));
      StoreValue(v1.V.Deref.V.Field('Name'),v4);
      StoreValue(v1.V.Deref.V.Field('ctX'),Binary('*',Num(31),Num(96)));
      StoreValue(v1.V.Deref.V.Field('ctY'),Binary('*',Num(96),Num(2)));
      v3.V.Put(Num(0));
      tmp18 := Num(31).V.N;
      tmp19 := Num(1).V.N;
      while InLoop(v3,tmp18,tmp19) do begin
        ExCheckpoint;
        v2.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.externalpin')]));
        H.Call('Model.Tie',[v1.V.Deref.V.Field('All'),v2]);
        H.Call('Model.Lset',[v1.V.Deref.V.Field('ExternalPins'),v3,v2]);
        StoreValue(v2.V.Deref.V.Field('EPinNo'),v3);
        StoreValue(v2.V.Deref.V.Field('Host'),v1);
        StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',v3,Num(96)));
        StoreValue(v2.V.Deref.V.Field('PinY'),Num(0));
        v2.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.externalpin')]));
        H.Call('Model.Tie',[v1.V.Deref.V.Field('All'),v2]);
        H.Call('Model.Lset',[v1.V.Deref.V.Field('ExternalPins'),Binary('+',v3,Num(32)),v2]);
        StoreValue(v2.V.Deref.V.Field('EPinNo'),Binary('+',v3,Num(32)));
        StoreValue(v2.V.Deref.V.Field('Host'),v1);
        StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',v3,Num(96)));
        StoreValue(v2.V.Deref.V.Field('PinY'),Num(96));
        v2.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.externalpin')]));
        H.Call('Model.Tie',[v1.V.Deref.V.Field('All'),v2]);
        H.Call('Model.Lset',[v1.V.Deref.V.Field('ExternalPins'),Binary('+',v3,Num(64)),v2]);
        StoreValue(v2.V.Deref.V.Field('EPinNo'),Binary('+',v3,Num(64)));
        StoreValue(v2.V.Deref.V.Field('Host'),v1);
        StoreValue(v2.V.Deref.V.Field('PinX'),Binary('*',v3,Num(96)));
        StoreValue(v2.V.Deref.V.Field('PinY'),Binary('*',Num(96),Num(2)));
        Advance(v3,tmp19);
      end;
      H.Call('ModelIO.WriteModel',[v1]);
    end;
    function proc20(const A: array of ICell): ICell; { plan18 }
      function proc21(const A: array of ICell): ICell; { pn }
      var
        v22: ICell; { n }
        v23: ICell; { x }
        v24: ICell; { y }
      begin
        Result := nil;
        CheckCount(A,3);
        v22 := A[0].V.Clone;
        v23 := A[1].V.Clone;
        v24 := A[2].V.Clone;
        v2.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.externalpin')]));
        H.Call('Model.Tie',[v1.V.Deref.V.Field('All'),v2]);
        H.Call('Model.Lset',[v1.V.Deref.V.Field('ExternalPins'),v22,v2]);
        StoreValue(v2.V.Deref.V.Field('EPinNo'),v22);
        StoreValue(v2.V.Deref.V.Field('Host'),v1);
        StoreValue(v2.V.Deref.V.Field('PinX'),v23);
        StoreValue(v2.V.Deref.V.Field('PinY'),v24);
      end;
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('Strings.Str1',[v4,TextValue(#80#76#65#78#49#56)]);
      H.Call('StdIO.Show',[v4]);
      v1.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.chiptype')]));
      StoreValue(v1.V.Deref.V.Field('Name'),v4);
      StoreValue(v1.V.Deref.V.Field('ctX'),Binary('*',Num(4),Num(96)));
      StoreValue(v1.V.Deref.V.Field('ctY'),Binary('*',Num(96),Num(8)));
      proc21([Num(0),Binary('*',Num(0),Num(96)),Num(0)]);
      proc21([Num(1),Binary('-',Binary('*',Num(1),Num(96)),Num(48)),Num(144)]);
      proc21([Num(2),Binary('*',Num(1),Num(96)),Num(0)]);
      proc21([Num(3),Binary('-',Binary('*',Num(2),Num(96)),Num(48)),Num(144)]);
      proc21([Num(4),Binary('*',Num(2),Num(96)),Num(0)]);
      proc21([Num(5),Binary('-',Binary('*',Num(3),Num(96)),Num(48)),Num(144)]);
      proc21([Num(6),Binary('*',Num(3),Num(96)),Num(0)]);
      proc21([Num(7),Binary('-',Binary('*',Num(4),Num(96)),Num(48)),Num(144)]);
      proc21([Num(8),Binary('*',Num(4),Num(96)),Num(0)]);
      proc21([Num(17),Binary('*',Num(0),Num(96)),Binary('+',Num(0),Binary('*',Num(8),Num(96)))]);
      proc21([Num(16),Binary('-',Binary('*',Num(1),Num(96)),Num(48)),Binary('+',Unary('-',Num(144)),Binary('*',Num(8),Num(96)))]);
      proc21([Num(15),Binary('*',Num(1),Num(96)),Binary('+',Num(0),Binary('*',Num(8),Num(96)))]);
      proc21([Num(14),Binary('-',Binary('*',Num(2),Num(96)),Num(48)),Binary('+',Unary('-',Num(144)),Binary('*',Num(8),Num(96)))]);
      proc21([Num(13),Binary('*',Num(2),Num(96)),Binary('+',Num(0),Binary('*',Num(8),Num(96)))]);
      proc21([Num(12),Binary('-',Binary('*',Num(3),Num(96)),Num(48)),Binary('+',Unary('-',Num(144)),Binary('*',Num(8),Num(96)))]);
      proc21([Num(11),Binary('*',Num(3),Num(96)),Binary('+',Num(0),Binary('*',Num(8),Num(96)))]);
      proc21([Num(10),Binary('-',Binary('*',Num(4),Num(96)),Num(48)),Binary('+',Unary('-',Num(144)),Binary('*',Num(8),Num(96)))]);
      proc21([Num(9),Binary('*',Num(4),Num(96)),Binary('+',Num(0),Binary('*',Num(8),Num(96)))]);
      H.Call('ModelIO.WriteModel',[v1]);
    end;
  begin
    Result := nil;
    v1 := H.NewValue('Model.Object');
    v2 := H.NewValue('Model.Object');
    v3 := Scalar('CARDINAL');
    v4 := H.NewValue('Model.String');
    proc17([]);
    proc20([]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Model.Lset','Model.NewObject','Model.Object','Model.String','Model.Tie','Model.chiptype','Model.externalpin','ModelIO.WriteModel','StdIO.Show','Strings.Str1']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
