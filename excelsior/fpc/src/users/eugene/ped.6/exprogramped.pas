unit ExProgramped;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { ped }
  var
    v1: ICell; { Name }
    v2: ICell; { mdl }
    v3: ICell; { sht }
    function proc4(const A: array of ICell): ICell; { main }
    var
      v5: ICell; { w }
      v6: ICell; { n }
      v7: ICell; { m }
      v8: ICell; { e }
      tmp9: ICell;
    begin
      Result := nil;
      CheckCount(A,3);
      v5 := A[0].V.Clone;
      v6 := A[1].V.Clone;
      v7 := A[2].V.Clone;
      v8 := H.NewValue('ModelPbl.Reaction');
      if H.Call('ModelPbl.Exception?',[v8]).V.Truth then begin
        H.Call('Menu.alarm',[H.Lookup('ModelPbl.Message')]);
      end
      else begin
        tmp9 := v6.V.Clone;
        if Matches(tmp9,Num(0),nil) then begin
        end else
        if Matches(tmp9,Num(1),nil) then begin
          H.Call('Menu.alarm',[TextValue(#238#213#32#222#212#207#32#218#196#197#211#216#32#206#197#32#208#207#206#209#212#206#207#63)]);
        end else
        if Matches(tmp9,Num(2),nil) then begin
          v1.V.Item(Num(0).V.N).V.Put(Character(0));
          H.Call('Menu.readln',[Num(5),Num(100),TextValue(#109#111#100#101#108#32#110#97#109#101),v1]);
          if Binary('#',v1.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
            v2.V.Put(H.Call('ModelIO.ReadModel',[v1]));
            if Binary('#',v2,Scalar('ADDRESS')).V.Truth then begin
              H.Call('cdsHeap.Allocate',[v3,Builtin('SIZE',[v3.V.Deref])]);
              StoreValue(v3.V.Deref.V.Field('mdl'),v2);
              StoreValue(v3.V.Deref.V.Field('wnd'),Scalar('ADDRESS'));
              StoreValue(v3.V.Deref.V.Field('EditorContext'),H.Call('pedEditor.EdtContext',[Scalar('ADDRESS')]));
              StoreValue(v3.V.Deref.V.Field('PublicContext'),Scalar('ADDRESS'));
              StoreValue(v3.V.Deref.V.Field('ScreenContext'),Scalar('ADDRESS'));
              H.Call('pedEditor.Editor',[v3]);
            end;
          end;
        end else
        if Matches(tmp9,Num(3),nil) then begin
          H.Call('Menu.alarm',[TextValue(#238#197#32#210#197#193#204#201#218#207#215#193#206#207)]);
        end else
        if Matches(tmp9,Num(4),nil) then begin
          H.Call('pedTools.ToolsMenu',[]);
        end else
        if Matches(tmp9,Num(5),nil) then begin
          if H.Call('Menu.qwest',[Num(5),Num(100),TextValue(#67#97#110#115#101#108#32#33#33#33#32#32#65#114#101#32#121#111#117#32#115#117#114#101#32#63)]).V.Truth then begin
            Builtin('HALT',[]);
          end;
        end else
        raise EMxFault.Create('CASE range');
        H.Call('ModelPbl.KillReaction',[v8]);
      end;
    end;
    function proc10(const A: array of ICell): ICell; { init_palette }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('VG.color',[Num(0),Num(0),Num(0),Num(0)]);
      H.Call('VG.color',[Num(1),Num(11),Num(7),Num(0)]);
      H.Call('VG.color',[Num(2),Num(0),Num(8),Num(0)]);
      H.Call('VG.color',[Num(3),Num(8),Num(8),Num(8)]);
      H.Call('VG.color',[Num(4),Num(8),Num(8),Num(8)]);
      H.Call('VG.color',[Num(5),Num(12),Num(0),Num(8)]);
      H.Call('VG.color',[Num(6),Num(0),Num(8),Num(8)]);
      H.Call('VG.color',[Num(7),Num(12),Num(12),Num(0)]);
      H.Call('VG.color',[Num(8),Num(13),Num(13),Num(13)]);
      H.Call('VG.color',[Num(9),Num(13),Num(11),Num(11)]);
      H.Call('VG.color',[Num(10),Num(11),Num(13),Num(11)]);
      H.Call('VG.color',[Num(11),Num(13),Num(13),Num(13)]);
      H.Call('VG.color',[Num(12),Num(11),Num(11),Num(13)]);
      H.Call('VG.color',[Num(13),Num(13),Num(11),Num(13)]);
      H.Call('VG.color',[Num(14),Num(11),Num(13),Num(13)]);
      H.Call('VG.color',[Num(15),Num(13),Num(13),Num(13)]);
      H.Call('VG.paint',[Bool(False)]);
    end;
  begin
    Result := nil;
    v1 := Vector(Num(15).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v2 := H.NewValue('Model.Object');
    v3 := H.NewValue('pedEditor.Sheet');
    proc10([]);
    H.Call('Menu.menu',[Num(4),Num(100),TextValue(#112#101#100#124#104#101#108#112#124#114#101#97#100#32#109#111#100#101#108#124#110#101#119#32#109#111#100#101#108#124#116#111#111#108#115#32#109#101#110#117#124#99#97#110#115#101#108),Callback(@proc4)]);
    H.Call('Windows.job',[]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Menu.alarm','Menu.menu','Menu.qwest','Menu.readln','Model.Object','ModelIO.ReadModel','ModelPbl.Exception?','ModelPbl.KillReaction','ModelPbl.Message','ModelPbl.Reaction','VG.color','VG.paint','Windows.job','Windows.window','cdsHeap.Allocate','pedEditor.Editor','pedEditor.EdtContext','pedEditor.Sheet','pedTools.ToolsMenu']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
