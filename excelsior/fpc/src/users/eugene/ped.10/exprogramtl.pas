unit ExProgramtl;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { tl }
  var
    v1: ICell; { DefTool }
    v2: ICell; { e }
    v3: ICell; { Name }
    v4: ICell; { mdl }
    v5: ICell; { Tool }
    v6: ICell; { WriteTime }
    v7: ICell; { Abort }
    v8: ICell; { CrsX }
    v9: ICell; { CrsY }
    v22: ICell; { i }
    function proc10(const A: array of ICell): ICell; { Calc }
    var
      v11: ICell; { s }
      v12: ICell; { i }
    begin
      Result := nil;
      CheckCount(A,1);
      v11 := A[0].V.Clone;
      v12 := Scalar('INTEGER');
      if Binary('#',H.Call('Model.Tag',[v11]),H.Lookup('Model.signal')).V.Truth then begin
        Exit;
      end;
      if Bool(Binary('IN',H.Lookup('Model.fixed'),v11.V.Deref.V.Field('sType')).V.Truth or Binary('IN',H.Lookup('Model.power'),v11.V.Deref.V.Field('sType')).V.Truth).V.Truth then begin
        v12.V.Put(Num(1));
      end
      else begin
        v12.V.Put(H.Call('pedTopology.Areas',[v11]));
      end;
      StoreValue(v11.V.Deref.V.Field('sGang'),v12);
      Builtin('INC',[H.Lookup('Layout.TotalGang'),Binary('-',v12,Num(1))]);
      StoreValue(v11.V.Deref.V.Field('sHard'),Num(0));
    end;
    function proc13(const A: array of ICell): ICell; { LayoutSignal }
    var
      v14: ICell; { s }
      v15: ICell; { i }
      v16: ICell; { j }
      v17: ICell; { ln }
      v18: ICell; { re }
      v19: ICell; { r }
    begin
      Result := nil;
      CheckCount(A,1);
      v14 := A[0].V.Clone;
      v15 := Scalar('INTEGER');
      v16 := Scalar('INTEGER');
      v17 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v18 := H.NewValue('ModelPbl.Reaction');
      v19 := Scalar('BOOLEAN');
      if Bool(Binary('#',H.Call('Model.Tag',[v14]),H.Lookup('Model.signal')).V.Truth or v7.V.Truth).V.Truth then begin
        Exit;
      end;
      if Binary('=',v14.V.Deref.V.Field('sGang'),Num(1)).V.Truth then begin
        Exit;
      end;
      v15.V.Put(H.Call('Clock.SystemClock',[]));
      v16.V.Put(v6);
      H.Call('Image.image0',[v17,TextValue(#37#50#100#58#37#50#36#100#58#37#50#36#100#32#45#45#32#37#50#100#58#37#50#36#100#58#37#50#36#100#32#37#51#100#32#37#115),Binary('MOD',Binary('DIV',v15,Num(3600)),Num(24)),Binary('MOD',Binary('DIV',v15,Num(60)),Num(60)),Binary('MOD',v15,Num(60)),Binary('MOD',Binary('DIV',v16,Num(3600)),Num(24)),Binary('MOD',Binary('DIV',v16,Num(60)),Num(60)),Binary('MOD',v16,Num(60)),H.Lookup('Layout.TotalGang'),v14.V.Deref.V.Field('Name')]);
      H.Call('pedScreen.Text',[Num(0),v17]);
      if Binary('>=',Binary('-',v15,v16),Binary('*',Num(30),Num(60))).V.Truth then begin
        H.Call('Image.image0',[v17,TextValue(#87#114#105#116#101#32#109#111#100#101#108#46#46#46)]);
        H.Call('pedScreen.Text',[Num(1),v17]);
        H.Call('Points.DeallocPoints',[]);
        H.Call('ModelIO.WriteModel',[v4]);
        v6.V.Put(H.Call('Clock.SystemClock',[]));
      end;
      H.Call('Layout.Layouter',[v4,v14,v5,v8,v9]);
      v7.V.Put(Binary('=',H.Call('Terminal.BusyRead',[]),TextValue(#227)));
    end;
    function proc20(const A: array of ICell): ICell; { Clear }
    var
      v21: ICell; { o }
    begin
      Result := nil;
      CheckCount(A,1);
      v21 := A[0].V.Clone;
      if Binary('#',H.Call('Model.Tag',[v21]),H.Lookup('Model.signal')).V.Truth then begin
        Exit;
      end;
      H.Call('ModelMisc.StartConductor',[v21]);
      while Unary('NOT',H.Lookup('ModelMisc.Empty')).V.Truth do begin
        ExCheckpoint;
        if Unary('NOT',H.Lookup('ModelMisc.Fixed')).V.Truth then begin
          H.Call('ModelMisc.DelConductor',[]);
        end;
        H.Call('ModelMisc.NextConductor',[]);
      end;
    end;
  begin
    Result := nil;
    v1 := Num(4);
    v2 := H.NewValue('ModelPbl.Reaction');
    v3 := Vector(Num(80).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v4 := H.NewValue('Model.Object');
    v5 := Scalar('INTEGER');
    v6 := Scalar('INTEGER');
    v7 := Scalar('BOOLEAN');
    v8 := Scalar('INTEGER');
    v9 := Scalar('INTEGER');
    v22 := Scalar('INTEGER');
    H.Call('Args.ScanFlags',[]);
    if H.Call('Args.NumFlag?',[TextValue(#116),v5]).V.Truth then begin
      v5.V.Put(v1);
    end;
    if H.Call('Args.NumFlag?',[TextValue(#118),H.Lookup('Layout.maxV')]).V.Truth then begin
      H.Lookup('Layout.maxV').V.Put(Num(1000000));
    end;
    H.Call('Args.TakeWord',[v3]);
    if Binary('=',v3.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
      H.Call('StdIO.print',[TextValue(#32#32#32#32#116#108#32#60#109#111#100#101#108#32#110#97#109#101#62#32#91#116#61#60#116#111#111#108#62#93#92#110#32#32#225#215#212#207#205#193#212#201#222#197#211#203#193#209#32#212#210#193#211#211#201#210#207#215#203#193#32#211#215#209#218#197#202#32#215#32#205#207#196#197#204#201#32#208#197#222#193#212#206#207#202#32#208#204#193#212#217#46#92#110#32#32#235#204#192#222#201#58#92#110#116#61#60#116#111#111#108#62#32#32#215#217#194#207#210#32#201#206#211#212#210#213#205#197#206#212#193#46#92#110)]);
      H.Call('StdIO.print',[TextValue(#45#110#32#32#32#32#32#32#32#32#213#196#193#204#201#212#216#32#210#197#218#213#204#216#212#193#212#217#32#208#210#197#196#201#196#213#221#201#200#32#201#212#197#210#193#195#201#202#46#92#110#45#99#32#32#32#32#32#32#32#32#213#196#193#204#201#212#216#32#210#197#218#213#204#216#212#193#212#217#32#208#210#197#196#201#196#213#221#201#200#32#201#212#197#210#193#195#201#202#32#201#32#203#207#206#222#201#212#216#46#92#110#45#103#32#32#32#32#32#32#32#32#207#211#213#221#197#211#212#215#201#212#216#32#211#199#204#193#214#201#215#193#206#201#197#46#92#110)]);
      Builtin('HALT',[]);
    end;
    H.Call('StdIO.print',[TextValue(#244#210#193#211#211#201#210#207#215#203#193#32#194#213#196#197#212#32#215#197#211#212#201#211#216#32#201#206#211#212#210#213#205#197#206#212#207#205#32#35#37#100#58#92#110#92#110#32#32#32#219#201#210#201#206#193#32#212#210#193#211#211#217#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#58#32#37#53#100#109#107#109#92#110#32#32#32#196#201#193#205#197#212#210#32#208#197#210#197#200#207#196#206#217#200#32#207#212#215#197#210#211#212#201#202#58#32#37#53#100#109#107#109#92#110#32#32#32#206#207#205#197#210#32#211#215#197#210#204#193#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#58#32#37#53#100#92#110#92#110),v5,Binary('DIV',Binary('*',H.Lookup('pedTools.Tools').V.Item(v5.V.N).V.Field('Size'),Num(625)),Num(12)),Binary('DIV',Binary('*',H.Lookup('pedTools.Tools').V.Item(v5.V.N).V.Field('VSize'),Num(625)),Num(12)),H.Lookup('pedTools.Tools').V.Item(v5.V.N).V.Field('DSize')]);
    if Unary('NOT',H.Call('StdIO.Query',[TextValue(#247#217#32#211#207#199#204#193#211#206#217#32#211#32#215#217#194#207#210#207#205#32#201#206#211#212#210#213#205#197#206#212#193#63)])).V.Truth then begin
      Builtin('HALT',[]);
    end;
    H.Call('StdIO.print',[TextValue(#92#110)]);
    if H.Call('ModelPbl.Exception?',[v2]).V.Truth then begin
      H.Call('pedScreen.CloseWindow',[]);
      H.Call('StdIO.Show',[H.Lookup('ModelPbl.Message')]);
      Builtin('HALT',[]);
    end;
    v4.V.Put(H.Call('ModelIO.ReadModel',[v3]));
    v6.V.Put(H.Call('Clock.SystemClock',[]));
    if Bool(H.Call('Args.Flag?',[TextValue(#110)]).V.Truth or H.Call('Args.Flag?',[TextValue(#99)]).V.Truth).V.Truth then begin
      H.Call('Model.Iterate',[v4.V.Deref.V.Field('All'),Callback(@proc20)]);
      H.Call('ModelIO.WriteModel',[v4]);
      v6.V.Put(H.Call('Clock.SystemClock',[]));
      if H.Call('Args.Flag?',[TextValue(#99)]).V.Truth then begin
        Builtin('HALT',[]);
      end;
    end;
    if H.Call('Args.Flag?',[TextValue(#103)]).V.Truth then begin
      H.Call('pedScreen.OpenWindow',[v4,Num(12),Binary('DIV',v4.V.Deref.V.Field('ctX'),Num(2)),Binary('DIV',v4.V.Deref.V.Field('ctY'),Num(2))]);
      H.Call('Scheduler.Wait',[H.Lookup('Scheduler.TimeSignal')]);
      H.Call('Scheduler.Wait',[H.Lookup('Scheduler.TimeSignal')]);
      H.Call('Model.Iterate',[v4.V.Deref.V.Field('All'),H.Lookup('cdsImp.Bril')]);
      H.Call('ModelIO.WriteModel',[v4]);
      v6.V.Put(H.Call('Clock.SystemClock',[]));
      Builtin('HALT',[]);
    end;
    H.Lookup('Layout.TotalGang').V.Put(Num(0));
    H.Call('Model.Iterate',[v4.V.Deref.V.Field('All'),Callback(@proc10)]);
    if Binary('=',H.Lookup('Layout.TotalGang'),Num(0)).V.Truth then begin
      Builtin('HALT',[]);
    end;
    H.Call('DWS.InitDWS',[v4,v5]);
    H.Call('pedScreen.OpenWindow',[v4,Num(12),Binary('DIV',v4.V.Deref.V.Field('ctX'),Num(2)),Binary('DIV',Binary('*',v4.V.Deref.V.Field('ctY'),Num(3)),Num(4))]);
    v8.V.Put(Binary('DIV',v4.V.Deref.V.Field('ctX'),Num(2)));
    v8.V.Put(Binary('DIV',v4.V.Deref.V.Field('ctY'),Num(2)));
    v7.V.Put(Bool(False));
    while Bool(Binary('>',H.Lookup('Layout.TotalGang'),Num(0)).V.Truth and Unary('NOT',v7).V.Truth).V.Truth do begin
      ExCheckpoint;
      H.Call('Model.Iterate',[v4.V.Deref.V.Field('All'),Callback(@proc13)]);
    end;
    H.Call('ModelIO.WriteModel',[v4]);
    H.Call('DWS.RemoveDWS',[]);
    H.Call('pedScreen.CloseWindow',[]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.Flag?','Args.NumFlag?','Args.ScanFlags','Args.TakeWord','Clock.SystemClock','DWS.InitDWS','DWS.RemoveDWS','Image.image0','Layout.Layouter','Layout.TotalGang','Layout.maxV','Model.Iterate','Model.Object','Model.Tag','Model.fixed','Model.power','Model.signal','ModelIO.ReadModel','ModelIO.WriteModel','ModelMisc.DelConductor','ModelMisc.Empty','ModelMisc.Fixed','ModelMisc.NextConductor','ModelMisc.StartConductor','ModelPbl.Exception?','ModelPbl.Message','ModelPbl.Reaction','Points.DeallocPoints','Scheduler.TimeSignal','Scheduler.Wait','StdIO.Query','StdIO.Show','StdIO.print','Terminal.BusyRead','cdsImp.Bril','pedScreen.CloseWindow','pedScreen.OpenWindow','pedScreen.Text','pedTools.Tools','pedTopology.Areas']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
