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
    v5: ICell; { e }
    v6: ICell; { Name }
    v7: ICell; { mdl }
    v8: ICell; { Cmd }
    v9: ICell; { CmdName }
    v10: ICell; { MustBeRead }
    tmp11: ICell;
    function proc1(const A: array of ICell): ICell; { Query }
    var
      v2: ICell; { s }
      v3: ICell; { Ch }
    begin
      Result := nil;
      CheckCount(A,1);
      v2 := A[0].V.Clone;
      v3 := Scalar('CHAR');
      H.Call('Terminal.print',[TextValue(#37#115#32),v2]);
      repeat
        ExCheckpoint;
        v3.V.Put(H.Call('Terminal.Read',[]));
      until Bool(Bool(Bool(Binary('=',v3,TextValue(#121)).V.Truth or Binary('=',v3,TextValue(#89)).V.Truth).V.Truth or Binary('=',v3,TextValue(#110)).V.Truth).V.Truth or Binary('=',v3,TextValue(#78)).V.Truth).V.Truth;
      H.Call('Terminal.print',[TextValue(#37#99#92#110),v3]);
      Exit(Bool(Binary('=',v3,TextValue(#121)).V.Truth or Binary('=',v3,TextValue(#89)).V.Truth).V.Clone);
    end;
    function proc4(const A: array of ICell): ICell; { Help }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#118#32#32#32#32#32#32#32#32#45#32#101#100#105#116#32#98#111#97#114#100#92#110#99#32#32#32#32#32#32#32#32#45#32#99#97#110#115#101#108#92#110#114#32#60#110#97#109#101#62#32#45#32#114#101#97#100#32#109#111#100#101#108#92#110#119#32#60#110#97#109#101#62#32#45#32#119#114#105#116#101#32#109#111#100#101#108#92#110#101#32#32#32#32#32#32#32#32#45#32#119#114#105#116#101#32#109#111#100#101#108#32#38#32#101#120#105#116#92#110#110#32#32#32#32#32#32#32#32#45#32#114#101#109#111#118#101#32#109#111#100#101#108#32#102#114#111#109#32#109#101#109#111#114#121#92#110#116#32#32#32#32#32#32#32#32#45#32#116#111#111#108#115#32#109#101#110#117#92#110#104#32#32#32#32#32#32#32#32#45#32#104#101#108#112#92#110)]);
    end;
  begin
    Result := nil;
    v5 := H.NewValue('ModelPbl.Reaction');
    v6 := Vector(Num(80).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v7 := H.NewValue('Model.Object');
    v8 := Vector(Num(70).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v9 := Vector(Num(70).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v10 := Scalar('BOOLEAN');
    H.Call('Args.TakeWord',[v6]);
    v10.V.Put(Binary('#',v6.V.Item(Num(0).V.N),Character(0)));
    v7.V.Put(Scalar('ADDRESS'));
    while True do begin
      ExCheckpoint;
      if H.Call('ModelPbl.Exception?',[v5]).V.Truth then begin
        H.Call('pedScreen.CloseWindow',[]);
        H.Call('Terminal.print',[TextValue(#37#115#92#110),H.Lookup('ModelPbl.Message')]);
      end
      else begin
        while True do begin
          ExCheckpoint;
          if v10.V.Truth then begin
            v10.V.Put(Bool(False));
            if Binary('#',v7,Scalar('ADDRESS')).V.Truth then begin
              H.Call('Model.RemoveModel',[v7]);
            end;
            v7.V.Put(H.Call('ModelIO.ReadModel',[v6]));
          end;
          H.Call('Edit.ReadString',[TextValue(#112#101#100#62),v8]);
          H.Call('Terminal.print',[TextValue(#92#110)]);
          H.Call('Strings.GetWord',[v8,v9]);
          if Binary('#',v9.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
            tmp11 := v9.V.Item(Num(0).V.N).V.Clone;
            if Matches(tmp11,TextValue(#118),nil) then begin
              H.Call('pedEditor.Editor',[v7]);
            end else
            if Matches(tmp11,TextValue(#99),nil) then begin
              if proc1([TextValue(#67#97#110#115#101#108#63)]).V.Truth then begin
                Builtin('HALT',[]);
              end;
            end else
            if Matches(tmp11,TextValue(#114),nil) then begin
              H.Call('Strings.GetWord',[v8,v6]);
              v10.V.Put(Bool(True));
            end else
            if Matches(tmp11,TextValue(#119),nil) then begin
              if Binary('#',v7,Scalar('ADDRESS')).V.Truth then begin
                H.Call('Strings.GetWord',[v8,v9]);
                if Binary('#',v9.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
                  H.Call('Strings.Str1',[v7.V.Deref.V.Field('Name'),v9]);
                end;
                H.Call('Terminal.print',[TextValue(#87#114#105#116#101#32#116#111#32#102#105#108#101#32#37#115),v7.V.Deref.V.Field('Name')]);
                if proc1([TextValue(#63)]).V.Truth then begin
                  H.Call('ModelIO.WriteModel',[v7]);
                end;
              end
              else begin
                H.Call('Terminal.print',[TextValue(#78#111#32#109#111#100#101#108#32#102#111#114#32#119#114#105#116#101#46#92#110)]);
              end;
            end else
            if Matches(tmp11,TextValue(#101),nil) then begin
              if Binary('#',v7,Scalar('ADDRESS')).V.Truth then begin
                H.Call('ModelIO.WriteModel',[v7]);
              end;
              Builtin('HALT',[]);
            end else
            if Matches(tmp11,TextValue(#110),nil) then begin
              if Bool(Binary('#',v7,Scalar('ADDRESS')).V.Truth and proc1([TextValue(#82#101#109#111#118#101#32#109#111#100#101#108#63)]).V.Truth).V.Truth then begin
                H.Call('Model.RemoveModel',[v7]);
              end;
            end else
            if Matches(tmp11,TextValue(#116),nil) then begin
              H.Call('pedTools.ToolsMenu',[]);
            end else
            if Matches(tmp11,TextValue(#104),nil) then begin
              proc4([]);
            end else
            begin
              H.Call('Terminal.print',[TextValue(#73#108#108#101#103#97#108#32#99#111#109#109#97#110#100#46#92#110)]);
            end;
          end;
        end;
      end;
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.TakeWord','Edit.ReadString','Model.Object','Model.RemoveModel','ModelIO.ReadModel','ModelIO.WriteModel','ModelPbl.Exception?','ModelPbl.Message','ModelPbl.Reaction','Strings.GetWord','Strings.Str1','Terminal.Read','Terminal.print','pedEditor.Editor','pedScreen.CloseWindow','pedTools.ToolsMenu']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
