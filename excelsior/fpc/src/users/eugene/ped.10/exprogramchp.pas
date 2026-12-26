unit ExProgramchp;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { chp }
  var
    v1: ICell; { e }
    v2: ICell; { Name }
    v3: ICell; { mdl }
    v4: ICell; { Patt }
    v5: ICell; { FindName }
    v6: ICell; { FindCp }
    v7: ICell; { cmds }
    function proc8(const A: array of ICell): ICell; { FindCmd }
    var
      v9: ICell; { cmd }
      v10: ICell; { i }
      v11: ICell; { j }
      v12: ICell; { k }
      tmp13: Integer;
      tmp14: Integer;
    begin
      Result := nil;
      CheckCount(A,1);
      v9 := A[0].V.Clone;
      v10 := Scalar('INTEGER');
      v11 := Scalar('INTEGER');
      v12 := Scalar('INTEGER');
      v11.V.Put(Unary('-',Num(1)));
      v10.V.Put(Num(0));
      tmp13 := Builtin('HIGH',[v7]).V.N;
      tmp14 := Num(1).V.N;
      while InLoop(v10,tmp13,tmp14) do begin
        ExCheckpoint;
        v12.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          if Binary('=',v7.V.Item(v10.V.N).V.Item(v12.V.N),Character(0)).V.Truth then begin
            if Binary('#',v9.V.Item(v12.V.N),Character(0)).V.Truth then begin
              Break;
            end;
            if Binary('>=',v11,Num(0)).V.Truth then begin
              Exit(Unary('-',Num(2)).V.Clone);
            end;
            v11.V.Put(v10);
            Break;
          end
          else begin
            if Binary('=',v9.V.Item(v12.V.N),Character(0)).V.Truth then begin
              if Binary('>=',v11,Num(0)).V.Truth then begin
                Exit(Unary('-',Num(2)).V.Clone);
              end
              else begin
                v11.V.Put(v10);
                Break;
              end;
            end;
            if Binary('=',v9.V.Item(v12.V.N),v7.V.Item(v10.V.N).V.Item(v12.V.N)).V.Truth then begin
              Builtin('INC',[v12]);
            end
            else begin
              Break;
            end;
          end;
        end;
        Advance(v10,tmp14);
      end;
      Exit(v11.V.Clone);
    end;
    function proc15(const A: array of ICell): ICell; { DelPin }
    var
      v16: ICell; { o }
      v17: ICell; { x }
      v18: ICell; { y }
    begin
      Result := nil;
      CheckCount(A,1);
      v16 := A[0].V.Clone;
      v17 := Scalar('INTEGER');
      v18 := Scalar('INTEGER');
      H.Call('ModelMisc.PinLocation',[v16,v17,v18]);
      if Binary('=',v16.V.Deref.V.Field('Signal'),Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      H.Call('ModelMisc.StartConductor',[v16.V.Deref.V.Field('Signal')]);
      while Unary('NOT',H.Lookup('ModelMisc.Empty')).V.Truth do begin
        ExCheckpoint;
        if Bool(Bool(Bool(Binary('=',H.Lookup('ModelMisc.X1'),v17).V.Truth and Binary('=',H.Lookup('ModelMisc.X2'),v17).V.Truth).V.Truth and Binary('=',H.Lookup('ModelMisc.Y1'),v18).V.Truth).V.Truth and Binary('=',H.Lookup('ModelMisc.Y2'),v18).V.Truth).V.Truth then begin
          H.Call('ModelMisc.DelConductor',[]);
        end;
        H.Call('ModelMisc.NextConductor',[]);
      end;
    end;
    function proc19(const A: array of ICell): ICell; { CrePin }
    var
      v20: ICell; { o }
      v21: ICell; { x }
      v22: ICell; { y }
    begin
      Result := nil;
      CheckCount(A,1);
      v20 := A[0].V.Clone;
      v21 := Scalar('INTEGER');
      v22 := Scalar('INTEGER');
      H.Call('ModelMisc.PinLocation',[v20,v21,v22]);
      if Binary('=',v20.V.Deref.V.Field('Signal'),Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      H.Call('ModelMisc.StartConductor',[v20.V.Deref.V.Field('Signal')]);
      H.Lookup('ModelMisc.X1').V.Put(v21);
      H.Lookup('ModelMisc.X2').V.Put(v21);
      H.Lookup('ModelMisc.Y1').V.Put(v22);
      H.Lookup('ModelMisc.Y2').V.Put(v22);
      H.Lookup('ModelMisc.Size').V.Put(Num(26));
      H.Lookup('ModelMisc.ViasSize').V.Put(Num(1));
      H.Lookup('ModelMisc.Fixed').V.Put(Bool(True));
      H.Lookup('ModelMisc.Layer').V.Put(AddRange(Scalar('BITSET'),Num(0),Num(1)));
      H.Call('ModelMisc.AppConductor',[]);
    end;
    function proc23(const A: array of ICell): ICell; { KillPin }
    var
      v24: ICell; { p }
    begin
      Result := nil;
      CheckCount(A,1);
      v24 := A[0].V.Clone;
      H.Call('Model.UnTie',[v24.V.Deref.V.Field('Signal').V.Deref.V.Field('TiedPins'),v24]);
      H.Call('Model.UnTie',[v3.V.Deref.V.Field('All'),v24]);
      H.Call('Model.KillObject',[v24]);
    end;
    function proc25(const A: array of ICell): ICell; { EditChip }
    var
      v26: ICell; { cmd }
      v27: ICell; { i }
      v28: ICell; { x }
      v29: ICell; { y }
      v30: ICell; { r }
      tmp31: ICell;
    begin
      Result := nil;
      CheckCount(A,0);
      v26 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v27 := Scalar('INTEGER');
      v28 := Scalar('INTEGER');
      v29 := Scalar('INTEGER');
      v30 := Scalar('INTEGER');
      v7.V.Item(Num(0).V.N).V.Put(TextValue(#109#111#118#101));
      v7.V.Item(Num(1).V.N).V.Put(TextValue(#100#101#108#101#116#101));
      v7.V.Item(Num(2).V.N).V.Put(TextValue(#105#110#115#101#114#116));
      v7.V.Item(Num(3).V.N).V.Put(TextValue(#112#111#115#105#116#105#111#110));
      v7.V.Item(Num(4).V.N).V.Put(TextValue(#98#121#101));
      v7.V.Item(Num(5).V.N).V.Put(TextValue(#107#105#108#108));
      while True do begin
        ExCheckpoint;
        H.Call('Terminal.print',[TextValue(#235#207#205#208#207#206#197#206#212#32#37#115#92#110),v5]);
        H.Call('Terminal.print',[TextValue(#235#207#207#210#196#201#206#193#212#217#58#32#37#100#32#37#100#59#32#207#210#201#197#206#212#193#195#201#209#58#32#37#100#46#92#110),v6.V.Deref.V.Field('XB'),v6.V.Deref.V.Field('YB'),v6.V.Deref.V.Field('RB')]);
        H.Call('Edit.ReadString',[TextValue(#62),v26]);
        H.Call('Terminal.print',[TextValue(#92#110)]);
        v27.V.Put(proc8([v26]));
        tmp31 := v27.V.Clone;
        if Matches(tmp31,Num(0),nil) then begin
          H.Call('Edit.ReadString',[TextValue(#88#61),v26]);
          H.Call('Terminal.print',[TextValue(#92#110)]);
          v27.V.Put(H.Call('Image.GetNum',[v26,v28]));
          H.Call('Edit.ReadString',[TextValue(#89#61),v26]);
          H.Call('Terminal.print',[TextValue(#92#110)]);
          v27.V.Put(H.Call('Image.GetNum',[v26,v29]));
          H.Call('Edit.ReadString',[TextValue(#82#61),v26]);
          H.Call('Terminal.print',[TextValue(#92#110)]);
          v27.V.Put(H.Call('Image.GetNum',[v26,v30]));
          H.Call('Terminal.print',[TextValue(#240#197#210#197#205#197#211#212#201#212#216#32#215#32#37#100#32#37#100#32#37#100#63),v28,v29,v30]);
          if Binary('=',H.Call('Terminal.Read',[]),TextValue(#121)).V.Truth then begin
            H.Call('Model.Iterate',[v6.V.Deref.V.Field('Pins'),Callback(@proc15)]);
            StoreValue(v6.V.Deref.V.Field('XB'),v28);
            StoreValue(v6.V.Deref.V.Field('YB'),v29);
            StoreValue(v6.V.Deref.V.Field('RB'),v30);
            H.Call('Model.Iterate',[v6.V.Deref.V.Field('Pins'),Callback(@proc19)]);
          end;
          H.Call('Terminal.print',[TextValue(#92#110)]);
        end else
        if Matches(tmp31,Num(1),nil) then begin
          H.Call('Model.Iterate',[v6.V.Deref.V.Field('Pins'),Callback(@proc15)]);
        end else
        if Matches(tmp31,Num(2),nil) then begin
          H.Call('Model.Iterate',[v6.V.Deref.V.Field('Pins'),Callback(@proc19)]);
        end else
        if Matches(tmp31,Num(3),nil) then begin
          H.Call('Edit.ReadString',[TextValue(#88#61),v26]);
          H.Call('Terminal.print',[TextValue(#92#110)]);
          v27.V.Put(H.Call('Image.GetNum',[v26,v28]));
          H.Call('Edit.ReadString',[TextValue(#89#61),v26]);
          H.Call('Terminal.print',[TextValue(#92#110)]);
          v27.V.Put(H.Call('Image.GetNum',[v26,v29]));
          H.Call('Edit.ReadString',[TextValue(#82#61),v26]);
          H.Call('Terminal.print',[TextValue(#92#110)]);
          v27.V.Put(H.Call('Image.GetNum',[v26,v30]));
          H.Call('Terminal.print',[TextValue(#240#197#210#197#205#197#211#212#201#212#216#32#215#32#37#100#32#37#100#32#37#100#63),v28,v29,v30]);
          if Binary('=',H.Call('Terminal.Read',[]),TextValue(#121)).V.Truth then begin
            StoreValue(v6.V.Deref.V.Field('XB'),v28);
            StoreValue(v6.V.Deref.V.Field('YB'),v29);
            StoreValue(v6.V.Deref.V.Field('RB'),v30);
          end;
          H.Call('Terminal.print',[TextValue(#92#110)]);
        end else
        if Matches(tmp31,Num(4),nil) then begin
          Exit;
        end else
        if Matches(tmp31,Num(5),nil) then begin
          H.Call('Model.Iterate',[v6.V.Deref.V.Field('Pins'),Callback(@proc15)]);
          H.Call('Model.Iterate',[v6.V.Deref.V.Field('Pins'),Callback(@proc23)]);
          H.Call('Model.UnTie',[v3.V.Deref.V.Field('All'),v6]);
          H.Call('Model.KillObject',[v6]);
          Exit;
        end else
        begin
          H.Call('Terminal.print',[TextValue(#238#197#208#207#206#209#212#206#193#209#32#203#207#205#193#206#196#193#46#92#110)]);
        end;
      end;
    end;
    function proc32(const A: array of ICell): ICell; { FindChip }
    var
      v33: ICell; { o }
    begin
      Result := nil;
      CheckCount(A,1);
      v33 := A[0].V.Clone;
      if Binary('#',H.Call('Model.Tag',[v33]),H.Lookup('Model.chip')).V.Truth then begin
        Exit;
      end;
      if Binary('#',v33.V.Deref.V.Field('Name'),v5).V.Truth then begin
        Exit;
      end;
      v6.V.Put(v33);
    end;
  begin
    Result := nil;
    v1 := H.NewValue('ModelPbl.Reaction');
    v2 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v3 := H.NewValue('Model.Object');
    v4 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v5 := H.NewValue('Model.String');
    v6 := H.NewValue('Model.Object');
    v7 := Vector(Num(5).V.N+1-(Num(0).V.N),Vector(Num(15).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N),Num(0).V.N);
    H.Call('Args.ScanFlags',[]);
    H.Call('Args.TakeWord',[v2]);
    if Binary('=',v2.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
      Builtin('HALT',[]);
    end;
    if H.Call('ModelPbl.Exception?',[v1]).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#37#115),H.Lookup('ModelPbl.Message')]);
      Builtin('HALT',[]);
    end;
    v3.V.Put(H.Call('ModelIO.ReadModel',[v2]));
    H.Call('Image.image0',[v5,TextValue(#68#49)]);
    while True do begin
      ExCheckpoint;
      H.Call('Edit.ReadString',[TextValue(#233#205#209#32#203#207#205#208#207#206#197#206#212#193#58#32),v5]);
      H.Call('Terminal.print',[TextValue(#92#110)]);
      if Binary('=',v5.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
        Break;
      end;
      v6.V.Put(Scalar('ADDRESS'));
      H.Call('Model.Iterate',[v3.V.Deref.V.Field('All'),Callback(@proc32)]);
      if Binary('#',v6,Scalar('ADDRESS')).V.Truth then begin
        proc25([]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#238#197#212#32#203#207#205#208#207#206#197#206#212#193#32#37#115#92#110),v5]);
      end;
    end;
    H.Call('ModelIO.WriteModel',[v3]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.ScanFlags','Args.TakeWord','Edit.ReadString','Image.GetNum','Image.image0','Model.Iterate','Model.KillObject','Model.Object','Model.String','Model.Tag','Model.UnTie','Model.chip','ModelIO.ReadModel','ModelIO.WriteModel','ModelMisc.AppConductor','ModelMisc.DelConductor','ModelMisc.Empty','ModelMisc.Fixed','ModelMisc.Layer','ModelMisc.NextConductor','ModelMisc.PinLocation','ModelMisc.Size','ModelMisc.StartConductor','ModelMisc.ViasSize','ModelMisc.X1','ModelMisc.X2','ModelMisc.Y1','ModelMisc.Y2','ModelPbl.Exception?','ModelPbl.Message','ModelPbl.Reaction','Terminal.Read','Terminal.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
