unit ExProgramcremdl;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { cremdl }
  var
    v2: ICell; { mdl }
    v3: ICell; { p }
    v4: ICell; { i }
    v5: ICell; { n }
    v6: ICell; { s }
    v7: ICell; { Name }
    v8: ICell; { x }
    v9: ICell; { y }
    v10: ICell; { d }
    v11: ICell; { ch }
    tmp12: Integer;
    tmp13: Integer;
    function proc1(const A: array of ICell): ICell; { Help }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#235#204#192#222#201#58#92#110)]);
      H.Call('Terminal.print',[TextValue(#112#61#110#32#32#203#207#204#201#222#197#211#212#215#207#32#215#217#215#207#196#207#215#59#92#110)]);
      H.Call('Terminal.print',[TextValue(#100#61#110#32#32#196#215#213#210#209#196#206#217#202#32#203#207#210#208#213#211#44#32#210#193#211#211#212#207#209#206#201#197#32#205#197#214#196#213#32#210#209#196#193#205#201#32#110#42#50#46#53#109#109#59#92#110)]);
      H.Call('Terminal.print',[TextValue(#115#61#110#32#32#207#196#206#207#210#209#196#206#217#202#32#203#207#210#208#213#211#44#32#210#193#211#211#212#207#209#206#201#197#32#205#197#214#196#213#32#215#217#215#207#196#193#205#201#32#110#42#49#46#50#53#109#109#59#92#110)]);
      H.Call('Terminal.print',[TextValue(#120#61#110#32#32#196#204#201#206#193#32#203#207#210#208#213#211#193#32#110#42#49#46#50#53#109#109#59#92#110)]);
      H.Call('Terminal.print',[TextValue(#121#61#110#32#32#219#201#210#201#206#193#32#203#207#210#208#213#211#193#32#110#42#49#46#50#53#109#109#59#92#110)]);
      H.Call('Terminal.print',[TextValue(#45#113#32#32#32#207#212#205#197#206#193#32#218#193#208#210#207#211#193#32#208#207#196#212#215#197#210#214#196#197#206#201#209#46#92#110)]);
    end;
  begin
    Result := nil;
    v2 := H.NewValue('Model.Object');
    v3 := H.NewValue('Model.Object');
    v4 := Scalar('INTEGER');
    v5 := Scalar('INTEGER');
    v6 := Scalar('INTEGER');
    v7 := H.NewValue('Model.String');
    v8 := Scalar('INTEGER');
    v9 := Scalar('INTEGER');
    v10 := Scalar('INTEGER');
    v11 := Scalar('CHAR');
    H.Call('Args.ScanFlags',[]);
    if H.Call('Args.Flag?',[TextValue(#104)]).V.Truth then begin
      proc1([]);
      Builtin('HALT',[]);
    end;
    if H.Call('Args.NumFlag?',[TextValue(#112),v5]).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#245#203#193#214#201#212#197#32#203#207#204#201#222#197#211#212#215#207#32#215#217#215#207#196#207#215#58#32#112#61#46#46#46#92#110)]);
      Builtin('HALT',[]);
    end;
    if H.Call('Args.NumFlag?',[TextValue(#120),v8]).V.Truth then begin
      v8.V.Put(Unary('-',Num(1)));
    end;
    if H.Call('Args.NumFlag?',[TextValue(#121),v9]).V.Truth then begin
      v9.V.Put(Unary('-',Num(1)));
    end;
    if H.Call('Args.NumFlag?',[TextValue(#100),v10]).V.Truth then begin
      v10.V.Put(Unary('-',Num(1)));
    end;
    if H.Call('Args.NumFlag?',[TextValue(#115),v6]).V.Truth then begin
      v6.V.Put(Unary('-',Num(1)));
    end;
    H.Call('Args.TakeWord',[v7]);
    if Binary('=',v7.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#245#203#193#214#201#212#197#32#201#205#209#32#205#207#196#197#204#201#46#92#110)]);
      Builtin('HALT',[]);
    end;
    if H.Call('Args.Flag?',[TextValue(#113)]).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#37#115#92#110),v7]);
    end
    else begin
      H.Call('Terminal.print',[TextValue(#243#207#218#196#193#212#216#32#205#207#196#197#204#216#32#37#115#63#32),v7]);
      while True do begin
        ExCheckpoint;
        v11.V.Put(H.Call('Terminal.Read',[]));
        if Bool(Binary('=',v11,TextValue(#121)).V.Truth or Binary('=',v11,TextValue(#89)).V.Truth).V.Truth then begin
          Break;
        end;
        if Bool(Binary('=',v11,TextValue(#110)).V.Truth or Binary('=',v11,TextValue(#78)).V.Truth).V.Truth then begin
          Builtin('HALT',[]);
        end;
        H.Call('Terminal.print',[TextValue(#37#99),Character(7)]);
      end;
      H.Call('Terminal.print',[TextValue(#37#99#92#110),v11]);
    end;
    v2.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.chiptype')]));
    StoreValue(v2.V.Deref.V.Field('Name'),v7);
    if Binary('>',v8,Num(0)).V.Truth then begin
      StoreValue(v2.V.Deref.V.Field('ctX'),Binary('*',v8,Num(48)));
    end;
    if Binary('>',v9,Num(0)).V.Truth then begin
      StoreValue(v2.V.Deref.V.Field('ctY'),Binary('*',v9,Num(48)));
    end;
    v4.V.Put(Num(0));
    tmp12 := Binary('-',v5,Num(1)).V.N;
    tmp13 := Num(1).V.N;
    while InLoop(v4,tmp12,tmp13) do begin
      ExCheckpoint;
      v3.V.Put(H.Call('Model.NewObject',[H.Lookup('Model.externalpin')]));
      H.Call('Model.Tie',[v2.V.Deref.V.Field('All'),v3]);
      H.Call('Model.Lset',[v2.V.Deref.V.Field('ExternalPins'),v4,v3]);
      StoreValue(v3.V.Deref.V.Field('EPinNo'),v4);
      StoreValue(v3.V.Deref.V.Field('Host'),v2);
      if Binary('>',v10,Num(0)).V.Truth then begin
        if Binary('<',v4,Binary('DIV',v5,Num(2))).V.Truth then begin
          StoreValue(v3.V.Deref.V.Field('PinX'),Binary('*',v4,Num(96)));
          StoreValue(v3.V.Deref.V.Field('PinY'),Num(0));
        end
        else begin
          StoreValue(v3.V.Deref.V.Field('PinX'),Binary('*',Binary('-',Binary('-',v5,v4),Num(1)),Num(96)));
          StoreValue(v3.V.Deref.V.Field('PinY'),Binary('*',v10,Num(96)));
        end;
      end
      else
      if Binary('>',v6,Num(0)).V.Truth then begin
        StoreValue(v3.V.Deref.V.Field('PinX'),Binary('*',Binary('*',v4,Num(48)),v6));
        StoreValue(v3.V.Deref.V.Field('PinY'),Num(0));
      end;
      Advance(v4,tmp13);
    end;
    H.Call('ModelIO.WriteModel',[v2]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.Flag?','Args.NumFlag?','Args.ScanFlags','Args.TakeWord','Model.Lset','Model.NewObject','Model.Object','Model.String','Model.Tie','Model.chiptype','Model.externalpin','ModelIO.WriteModel','Terminal.Read','Terminal.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
