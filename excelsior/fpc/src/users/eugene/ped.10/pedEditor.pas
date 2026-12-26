unit pedEditor;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { pedEditor }
  var
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v8: ICell;
    v51: ICell;
    v52: ICell;
    function p1(const A: array of ICell): ICell; { Error }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      H.Call('pedScreen.Text',[Num(0),v2]);
    end;
    function p9(const A: array of ICell): ICell; { LookUpSignal }
    begin
      Result:=nil;
      CheckCount(A,0);
      if H.Lookup('pedWindow.InChain').V.Truth then begin
        Exit;
      end;
      H.Call('pedScreen.Text',[Num(1),TextValue(#46#46#46#46#46#46#32#87#111#114#107#105#110#103#32#46#46#46#46#46#46)]);
      H.Call('pedTopology.FindSignal',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),H.Lookup('pedPbl.Layer'),Num(0),v5,Scalar('ADDRESS')]);
      H.Lookup('pedPbl.Signal').V.Put(H.Lookup('ModelMisc.Signal'));
    end;
    function p10(const A: array of ICell): ICell; { FindName1 }
    var
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v11:=A[0].V.Clone;
      if ArcBinary('#',H.Call('Model.Tag',[v11]),H.Lookup('pedEditor.signal')).V.Truth then begin
        Exit;
      end;
      if ArcBinary('#',v11.V.Deref.V.Field('Name'),v8).V.Truth then begin
        Exit;
      end;
      H.Lookup('pedPbl.Signal').V.Put(v11);
    end;
    function p12(const A: array of ICell): ICell; { FindName }
    begin
      Result:=nil;
      CheckCount(A,0);
      if H.Lookup('pedWindow.InChain').V.Truth then begin
        Exit;
      end;
      H.Call('pedScreen.Text',[Num(1),TextValue(#46#46#46#46#46#46#32#87#111#114#107#105#110#103#32#46#46#46#46#46#46)]);
      H.Lookup('pedPbl.Signal').V.Put(Scalar('ADDRESS'));
      H.Call('Model.Iterate',[v5.V.Deref.V.Field('All'),Callback(@p10)]);
    end;
    function p13(const A: array of ICell): ICell; { ShowRange }
    var
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v14:=H.NewValue('Model.String');
      H.Call('pedTopology.FindSignal',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),H.Lookup('pedPbl.Layer'),Num(0),v5,Scalar('ADDRESS')]);
      if ArcBinary('=',H.Lookup('ModelMisc.Signal'),Scalar('ADDRESS')).V.Truth then begin
        H.Call('Image.image0',[v4,TextValue(#67#97#110#39#116#32#102#105#110#100#32#97#110#121#32#99#111#110#100#117#99#116#111#114#32#97#116#32#116#104#105#115#32#112#111#105#110#116#46)]);
      end
      else begin
        v14.V.Put(H.Lookup('ModelMisc.Signal').V.Deref.V.Field('Name'));
        H.Call('Image.image0',[v4,TextValue(#37#115#44#32#115#105#122#101#32#37#100#109#107#109#40#37#100#41),v14,ArcBinary('DIV',ArcBinary('*',ArcBinary('*',H.Lookup('ModelMisc.Size'),Num(2)),Num(25000)),Num(960)),H.Lookup('ModelMisc.Size')]);
        if H.Lookup('ModelMisc.Fixed').V.Truth then begin
          H.Call('Image.image',[v4,TextValue(#44#32#102#105#120#101#100)]);
        end
        else begin
          H.Call('Image.image',[v4,TextValue(#44#32#118#97#114#105#97#98#108#101)]);
        end;
        if ArcBinary('#',H.Lookup('ModelMisc.ViasSize'),Num(0)).V.Truth then begin
          H.Call('Image.image',[v4,TextValue(#44#32#100#114#105#108#108#105#110#103#32#116#111#111#108#32#35#37#100),H.Lookup('ModelMisc.ViasSize')]);
        end;
        H.Call('Image.image',[v4,TextValue(#32#32#40#37#100#44#37#100#41#45#40#37#100#44#37#100#41),H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2')]);
      end;
      H.Call('pedScreen.Text',[Num(1),v4]);
    end;
    function p15(const A: array of ICell): ICell; { Rename }
    var
      v16: ICell;
      v17: ICell;
      v18: ICell;
      v19: ICell;
      v20: ICell;
      v21: ICell;
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
      tmp26: Integer;
      tmp27: Integer;
      tmp28: Integer;
      tmp29: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v16:=Scalar('CARDINAL');
      v17:=Scalar('CARDINAL');
      v18:=Scalar('CARDINAL');
      v19:=Scalar('CARDINAL');
      v20:=Scalar('CARDINAL');
      v21:=Scalar('CARDINAL');
      v22:=Scalar('CARDINAL');
      v23:=Scalar('BOOLEAN');
      v24:=Scalar('BITSET');
      v25:=H.NewValue('Model.Object');
      if H.Lookup('pedWindow.InChain').V.Truth then begin
        Exit;
      end;
      H.Call('pedTopology.FindSignal',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),H.Lookup('pedPbl.Layer'),Num(0),v5,Scalar('ADDRESS')]);
      v25.V.Put(H.Lookup('ModelMisc.Signal'));
      if ArcBinary('#',v25,Scalar('ADDRESS')).V.Truth then begin
        v17.V.Put(H.Lookup('ModelMisc.X1'));
        v18.V.Put(H.Lookup('ModelMisc.X2'));
        v19.V.Put(H.Lookup('ModelMisc.Y1'));
        v20.V.Put(H.Lookup('ModelMisc.Y2'));
        v21.V.Put(H.Lookup('ModelMisc.Size'));
        v22.V.Put(H.Lookup('ModelMisc.ViasSize'));
        v23.V.Put(H.Lookup('ModelMisc.Fixed'));
        v24.V.Put(H.Lookup('ModelMisc.Layer'));
        H.Call('pedScreen.CloseWindow',[]);
        H.Call('Terminal.ClearLine',[]);
        H.Call('Edit.ReadString',[TextValue(#83#105#103#110#97#108#32#110#97#109#101#58#32),v8]);
        p12([]);
        H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
        if Bool(ArcBinary('#',H.Lookup('pedPbl.Signal'),Scalar('ADDRESS')).V.Truth and ArcBinary('#',v25,H.Lookup('pedPbl.Signal')).V.Truth).V.Truth then begin
          H.Lookup('pedTopology.LineXs').V.Put(v17);
          H.Lookup('pedTopology.LineXe').V.Put(v18);
          H.Lookup('pedTopology.LineYs').V.Put(v19);
          H.Lookup('pedTopology.LineYe').V.Put(v20);
          v16.V.Put(Num(0));
          tmp26 := ArcBinary('-',H.Lookup('pedPbl.LayersNo'),Num(1)).V.N;
          tmp27 := Num(1).V.N;
          while InLoop(v16,tmp26,tmp27) do begin
            ExCheckpoint;
            if ArcBinary('IN',v16,v24).V.Truth then begin
              H.Call('pedTopology.DeleteRange',[v16,v25]);
            end;
            Advance(v16,tmp27);
          end;
          v16.V.Put(Num(0));
          tmp28 := ArcBinary('-',H.Lookup('pedPbl.LayersNo'),Num(1)).V.N;
          tmp29 := Num(1).V.N;
          while InLoop(v16,tmp28,tmp29) do begin
            ExCheckpoint;
            if Bool(ArcBinary('IN',v16,v24).V.Truth and H.Call('pedTopology.InsertRange',[v21,v16,v23,v5,H.Lookup('pedPbl.Signal')]).V.Truth).V.Truth then begin
              p1([TextValue(#83#104#111#116#32#99#117#114#99#117#116#46)]);
              if H.Call('pedTopology.InsertRange',[v21,v16,v23,v5,v25]).V.Truth then begin
              end;
            end;
            Advance(v16,tmp29);
          end;
        end;
      end;
    end;
    function p30(const A: array of ICell): ICell; { PlacePin }
    var
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v31:=A[0].V.Clone;
      v32:=Scalar('CARDINAL');
      v33:=Scalar('CARDINAL');
      v34:=Scalar('CARDINAL');
      v35:=H.NewValue('Model.Object');
      if ArcBinary('#',H.Call('Model.Tag',[v31]),H.Lookup('pedEditor.pin')).V.Truth then begin
        Exit;
      end;
      H.Call('ModelMisc.PinLocation',[v31,v33,v34]);
      v35.V.Put(v31.V.Deref.V.Field('Signal'));
      if ArcBinary('=',v35,Scalar('ADDRESS')).V.Truth then begin
        v35.V.Put(H.Call('Model.NewObject',[H.Lookup('pedEditor.signal')]));
        StoreValue(v31.V.Deref.V.Field('Signal'),v35);
        H.Call('Model.Tie',[v35.V.Deref.V.Field('TiedPins'),v31]);
        H.Call('Model.Tie',[v5.V.Deref.V.Field('All'),v35]);
        H.Call('Image.image0',[v35.V.Deref.V.Field('Name'),TextValue(#37#115#34#37#100),v31.V.Deref.V.Field('Chip').V.Deref.V.Field('Name'),ArcBinary('+',v31.V.Deref.V.Field('No'),Num(1))]);
      end;
      H.Lookup('pedTopology.LineXs').V.Put(ArcBinary('+',v33,H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('VDefX')));
      H.Lookup('pedTopology.LineYs').V.Put(ArcBinary('+',v34,H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('VDefY')));
      H.Lookup('pedTopology.LineXe').V.Put(H.Lookup('pedTopology.LineXs'));
      H.Lookup('pedTopology.LineYe').V.Put(H.Lookup('pedTopology.LineYs'));
      H.Call('pedTopology.DeleteVias',[v35]);
      if H.Call('pedTopology.InsertVias',[H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('VSize'),H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('DSize'),Bool(True),v5,v35]).V.Truth then begin
      end;
    end;
    function p36(const A: array of ICell): ICell; { StartChain }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('=',H.Lookup('pedPbl.Signal'),Scalar('ADDRESS')).V.Truth then begin
        p1([TextValue(#65#98#115#101#110#116#32#115#105#103#110#97#108#32#110#97#109#101#46)]);
        Exit;
      end;
      H.Lookup('pedWindow.LastX').V.Put(H.Lookup('pedPbl.CursorX'));
      H.Lookup('pedWindow.LastY').V.Put(H.Lookup('pedPbl.CursorY'));
      H.Lookup('pedWindow.InChain').V.Put(Bool(True));
      v3.V.Put(Bool(True));
    end;
    function p37(const A: array of ICell): ICell; { MoveChain }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcUnary('NOT',H.Lookup('pedWindow.InChain')).V.Truth then begin
        Exit;
      end;
      H.Call('pedScreen.Cursor',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
      H.Lookup('pedTopology.LineXs').V.Put(ArcBinary('+',H.Lookup('pedWindow.LastX'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('DefX')));
      H.Lookup('pedTopology.LineYs').V.Put(ArcBinary('+',H.Lookup('pedWindow.LastY'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('DefY')));
      H.Lookup('pedTopology.LineXe').V.Put(ArcBinary('+',H.Lookup('pedPbl.CursorX'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('DefX')));
      H.Lookup('pedTopology.LineYe').V.Put(ArcBinary('+',H.Lookup('pedPbl.CursorY'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('DefY')));
      if v3.V.Truth then begin
        if ArcBinary('=',H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('Size'),Num(0)).V.Truth then begin
          p1([TextValue(#73#108#108#101#103#97#108#32#116#111#111#108#46)]);
          H.Lookup('pedWindow.InChain').V.Put(Bool(False));
          Exit;
        end;
        if H.Call('pedTopology.InsertRange',[H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('Size'),H.Lookup('pedPbl.Layer'),H.Lookup('pedPbl.Fixed'),v5,H.Lookup('pedPbl.Signal')]).V.Truth then begin
          p1([TextValue(#83#104#111#114#116#32#99#117#114#99#117#116#46)]);
          Exit;
        end;
      end
      else begin
        H.Call('pedTopology.DeleteRange',[H.Lookup('pedPbl.Layer'),H.Lookup('pedPbl.Signal')]);
      end;
      H.Lookup('pedWindow.LastX').V.Put(H.Lookup('pedPbl.CursorX'));
      H.Lookup('pedWindow.LastY').V.Put(H.Lookup('pedPbl.CursorY'));
    end;
    function p38(const A: array of ICell): ICell; { FinishChain }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v3.V.Truth then begin
        p37([]);
      end;
      H.Lookup('pedWindow.InChain').V.Put(Bool(False));
    end;
    function p39(const A: array of ICell): ICell; { PlaceVias }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcUnary('NOT',H.Lookup('pedWindow.InChain')).V.Truth then begin
        Exit;
      end;
      p37([]);
      if Bool(ArcBinary('#',H.Lookup('pedWindow.LastX'),H.Lookup('pedPbl.CursorX')).V.Truth or ArcBinary('#',H.Lookup('pedWindow.LastY'),H.Lookup('pedPbl.CursorY')).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Lookup('pedTopology.LineXs').V.Put(ArcBinary('+',H.Lookup('pedWindow.LastX'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('VDefX')));
      H.Lookup('pedTopology.LineYs').V.Put(ArcBinary('+',H.Lookup('pedWindow.LastY'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('VDefY')));
      H.Lookup('pedTopology.LineXe').V.Put(H.Lookup('pedTopology.LineXs'));
      H.Lookup('pedTopology.LineYe').V.Put(H.Lookup('pedTopology.LineYs'));
      if v3.V.Truth then begin
        if ArcBinary('=',H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('VSize'),Num(0)).V.Truth then begin
          p1([TextValue(#73#108#108#101#103#97#108#32#116#111#111#108#46)]);
          H.Lookup('pedWindow.InChain').V.Put(Bool(False));
          Exit;
        end;
        if H.Call('pedTopology.InsertVias',[H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('VSize'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('DSize'),H.Lookup('pedPbl.Fixed'),v5,H.Lookup('pedPbl.Signal')]).V.Truth then begin
          p1([TextValue(#83#104#111#114#116#32#99#117#114#99#117#116#46)]);
          Exit;
        end;
      end
      else begin
        H.Call('pedTopology.DeleteVias',[H.Lookup('pedPbl.Signal')]);
      end;
      H.Lookup('pedPbl.Layer').V.Put(ArcBinary('-',Num(1),H.Lookup('pedPbl.Layer')));
    end;
    function p40(const A: array of ICell): ICell; { DeleteTrack }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('=',H.Lookup('pedPbl.Signal'),Scalar('ADDRESS')).V.Truth then begin
        p1([TextValue(#65#98#115#101#110#116#32#115#105#103#110#97#108#32#110#97#109#101#46)]);
        Exit;
      end;
      H.Lookup('pedWindow.LastX').V.Put(H.Lookup('pedPbl.CursorX'));
      H.Lookup('pedWindow.LastY').V.Put(H.Lookup('pedPbl.CursorY'));
      H.Lookup('pedWindow.InChain').V.Put(Bool(True));
      v3.V.Put(Bool(False));
    end;
    function p41(const A: array of ICell): ICell; { DeleteSignal }
    var
      v42: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v42:=Scalar('CHAR');
      if ArcBinary('=',H.Lookup('pedPbl.Signal'),Scalar('ADDRESS')).V.Truth then begin
        p9([]);
        if ArcBinary('=',H.Lookup('pedPbl.Signal'),Scalar('ADDRESS')).V.Truth then begin
          p1([TextValue(#65#98#115#101#110#116#32#115#105#103#110#97#108#32#110#97#109#101#46)]);
          Exit;
        end;
      end;
      H.Call('pedScreen.CloseWindow',[]);
      H.Call('Terminal.ClearLine',[]);
      H.Call('Terminal.print',[TextValue(#37#115#32#45#32#100#101#108#101#116#101#32#97#108#108#32#115#101#103#109#101#110#116#115#63),H.Lookup('pedPbl.Signal').V.Deref.V.Field('Name')]);
      v42.V.Put(H.Call('Terminal.Read',[]));
      if Bool(ArcBinary('#',v42,TextValue(#121)).V.Truth and ArcBinary('#',v42,TextValue(#89)).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('ModelMisc.StartConductor',[H.Lookup('pedPbl.Signal')]);
      while ArcUnary('NOT',H.Lookup('ModelMisc.Empty')).V.Truth do begin
        ExCheckpoint;
        H.Call('pedTopology.Del',[]);
        H.Call('ModelMisc.NextConductor',[]);
      end;
    end;
    function p43(const A: array of ICell): ICell; { AskInt }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v44:=A[0].V.Clone;
      v45:=A[1];
      v46:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v47:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v48:=Scalar('CARDINAL');
      v49:=Scalar('CARDINAL');
      v50:=Scalar('CHAR');
      H.Call('Terminal.Write',[Character(13)]);
      H.Call('Terminal.ClearLine',[]);
      H.Call('Terminal.print',[TextValue(#37#115),v44]);
      H.Call('Image.image0',[v46,TextValue(#32#91#32#37#100#32#93#32),v45]);
      H.Call('Image.image0',[v47,TextValue(#37#100),v45]);
      H.Call('Edit.ReadString',[v46,v47]);
      v49.V.Put(Num(0));
      v48.V.Put(Num(0));
      while ArcBinary('=',v47.V.Item(v49.V.N),TextValue(#32)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v49]);
      end;
      if ArcBinary('=',v47.V.Item(v49.V.N),Character(0)).V.Truth then begin
        Exit;
      end;
      while Bool(ArcBinary('>=',v47.V.Item(v49.V.N),TextValue(#48)).V.Truth and ArcBinary('<=',v47.V.Item(v49.V.N),TextValue(#57)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v48.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v48,Num(10)),Builtin('ORD',[v47.V.Item(v49.V.N)])),Builtin('ORD',[TextValue(#48)])));
        Builtin('INC',[v49]);
      end;
      if ArcBinary('#',v47.V.Item(v49.V.N),Character(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#92#114#73#110#118#97#108#105#100#32#110#117#109#98#101#114#46)]);
        H.Call('Terminal.ClearLine',[]);
        v50.V.Put(H.Call('Terminal.Read',[]));
        Exit;
      end;
      v45.V.Put(v48);
    end;
    function p53(const A: array of ICell): ICell; { FindChip }
    var
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v54:=A[0].V.Clone;
      if ArcBinary('#',H.Call('Model.Tag',[v54]),H.Lookup('pedEditor.chip')).V.Truth then begin
        Exit;
      end;
      if ArcBinary('=',v54.V.Deref.V.Field('Name'),v51).V.Truth then begin
        v52.V.Put(v54);
      end;
    end;
    function p55(const A: array of ICell): ICell; { FindPin }
    var
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v56:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v57:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v58:=Scalar('INTEGER');
      v59:=Scalar('CHAR');
      H.Call('pedScreen.CloseWindow',[]);
      H.Call('Edit.ReadString',[TextValue(#67#104#105#112#32#110#97#109#101#32#38#32#112#105#110#32#110#111#58#32),v56]);
      H.Call('Terminal.print',[TextValue(#92#110)]);
      H.Call('Strings.GetWord',[v56,v51]);
      if ArcBinary('#',v51.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
        v52.V.Put(Scalar('ADDRESS'));
        H.Call('Model.Iterate',[v5.V.Deref.V.Field('All'),Callback(@p53)]);
        if ArcBinary('#',v52,Scalar('ADDRESS')).V.Truth then begin
          H.Call('Strings.GetWord',[v56,v57]);
          if Bool(Bool(ArcBinary('>',H.Call('Image.PeekNum',[v57,Num(0),v58]),Num(0)).V.Truth and ArcBinary('>=',v58,Num(1)).V.Truth).V.Truth and ArcBinary('#',H.Call('Model.Lget',[v52.V.Deref.V.Field('Pins'),ArcBinary('-',v58,Num(1))]),Scalar('ADDRESS')).V.Truth).V.Truth then begin
            H.Call('ModelMisc.PinLocation',[H.Call('Model.Lget',[v52.V.Deref.V.Field('Pins'),ArcBinary('-',v58,Num(1))]),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
            H.Lookup('pedScreen.WindowX').V.Put(H.Lookup('pedPbl.CursorX'));
            H.Lookup('pedScreen.WindowY').V.Put(H.Lookup('pedPbl.CursorY'));
          end
          else begin
            H.Call('Terminal.print',[TextValue(#73#110#118#97#108#105#100#32#112#105#110#32#110#111#58#32#37#115#59#32#112#114#101#115#32#97#110#121#32#107#101#121#46#46#46),v57]);
            v59.V.Put(H.Call('Terminal.Read',[]));
          end;
        end
        else begin
          H.Call('Terminal.print',[TextValue(#67#104#105#112#32#37#115#32#110#111#116#32#102#111#117#110#100#59#32#112#114#101#115#32#97#110#121#32#107#101#121#46#46#46),v51]);
          v59.V.Put(H.Call('Terminal.Read',[]));
        end;
      end;
      H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
    end;
    function p60(const A: array of ICell): ICell; { Help }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.Home',[]);
      H.Call('Terminal.print',[TextValue(#211#212#210#197#204#203#201#32#201#32#195#201#198#210#217#32#49#46#46#52#44#54#46#46#57#32#45#32#196#215#201#214#197#206#201#197#32#203#213#210#211#207#210#193#92#110)]);
      H.Call('Terminal.print',[TextValue(#103#111#108#100#32#43#32#211#212#210#197#204#203#193#32#32#32#32#32#32#32#32#32#32#32#32#45#32#196#215#201#214#197#206#201#197#32#207#203#206#193#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#43#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#213#215#197#204#201#222#197#206#201#197#32#219#193#199#193#32#203#213#210#211#207#210#193#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#45#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#213#205#197#206#216#219#197#206#201#197#32#219#193#199#193#32#203#213#210#211#207#210#193#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#42#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#213#211#212#193#206#207#215#203#193#32#203#213#210#211#207#210#193#32#215#32#194#204#201#214#193#202#219#201#202#32#213#218#197#204#32#211#197#212#203#201#92#110)]);
      H.Call('Terminal.print',[TextValue(#112#97#103#101#32#100#111#119#110#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#208#197#210#197#200#207#196#32#206#193#32#211#204#207#202#32#48#92#110)]);
      H.Call('Terminal.print',[TextValue(#112#97#103#101#32#117#112#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#208#197#210#197#200#207#196#32#206#193#32#211#204#207#202#32#49#92#110)]);
      H.Call('Terminal.print',[TextValue(#105#110#115#101#114#116#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#206#193#222#193#204#207#32#212#210#193#211#211#217#92#110)]);
      H.Call('Terminal.print',[TextValue(#100#101#108#101#116#101#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#206#193#222#193#204#207#32#213#196#193#204#197#206#201#209#32#212#210#193#211#211#217#92#110)]);
      H.Call('Terminal.print',[TextValue(#67#82#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#212#207#222#203#193#32#208#207#215#207#210#207#212#193#92#110)]);
      H.Call('Terminal.print',[TextValue(#105#110#115#32#108#105#110#101#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#208#197#210#197#200#207#196#206#207#197#32#207#212#215#197#210#211#212#201#197#92#110)]);
      H.Call('Terminal.print',[TextValue(#76#70#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#203#207#206#197#195#32#212#210#193#211#211#217#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#102#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#208#207#201#211#203#32#211#201#199#206#193#204#193#32#208#207#32#203#213#210#211#207#210#213#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#110#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#208#207#201#211#203#32#211#201#199#206#193#204#193#32#208#207#32#201#205#197#206#201#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#113#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#208#197#210#197#201#205#197#206#207#215#193#206#201#197#32#211#197#199#205#197#206#212#193#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#119#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#215#217#215#207#196#32#201#206#198#207#210#205#193#195#201#201#32#207#32#211#197#199#205#197#206#212#197#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#114#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#208#197#210#197#205#197#221#197#206#201#197#32#203#213#210#211#207#210#193#32#206#193#32#218#193#196#193#206#206#217#202#32#208#201#206#92#110)]);
      H.Call('Terminal.print',[TextValue(#42#42#42#42#32#196#204#209#32#208#210#207#196#207#204#214#197#206#201#209#32#206#193#214#205#201#212#197#32#204#192#194#213#192#32#203#204#193#215#201#219#213#32#42#42#42#42#42)]);
      if ArcBinary('=',H.Call('Terminal.Read',[]),Character(0)).V.Truth then begin
      end;
      H.Call('Terminal.Home',[]);
      H.Call('Terminal.Clear',[]);
      H.Call('Terminal.print',[TextValue(#32#105#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#215#211#212#193#215#204#197#206#201#197#32#205#193#203#210#207#211#193#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#111#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#215#211#212#193#215#204#197#206#201#197#32#205#193#203#210#207#211#193#32#211#32#208#197#210#197#201#205#197#206#207#215#193#206#201#197#205#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#100#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#206#193#222#193#204#207#32#207#208#210#197#196#197#204#197#206#201#209#32#205#193#203#210#207#211#193#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#115#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#203#207#206#197#195#32#207#208#210#197#196#197#204#197#206#201#209#32#205#193#203#210#207#211#193#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#91#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#206#193#222#193#204#207#32#213#196#193#204#209#197#205#207#202#32#207#194#204#193#211#212#201#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#93#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#203#207#206#197#195#32#213#196#193#204#209#197#205#207#202#32#207#194#204#193#211#212#201#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#112#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#211#207#218#196#193#206#201#197#32#208#204#207#221#193#196#207#203#32#208#207#196#32#208#201#206#217#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#116#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#211#205#197#206#193#32#201#211#212#210#213#205#197#206#212#193#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#107#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#213#196#193#204#197#206#201#197#32#215#211#197#202#32#205#197#212#193#204#201#218#193#195#201#201#32#212#197#203#46#32#211#201#199#206#193#204#193#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#101#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#215#217#200#207#196#32#215#32#203#207#205#193#206#196#206#217#202#32#210#197#214#201#205#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#117#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#215#203#204#192#222#197#206#201#197#47#215#217#203#204#192#222#197#206#201#197#32#102#105#120#101#100#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#103#32#32#32#32#32#32#32#32#32#32#32#32#32#45#32#208#207#201#211#203#32#206#197#208#207#196#203#204#192#222#197#206#206#217#200#32#208#201#206#207#215#92#110)]);
    end;
    function p61(const A: array of ICell): ICell; { DigitizeTracks }
    var
      v62: ICell;
      v63: ICell;
      v64: ICell;
      tmp65: ICell;
      tmp66: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v62:=Scalar('CHAR');
      v63:=Scalar('CARDINAL');
      v64:=Scalar('CHAR');
      H.Lookup('pedPbl.Layer').V.Put(Num(0));
      H.Lookup('pedWindow.InChain').V.Put(Bool(False));
      H.Lookup('pedPbl.Signal').V.Put(Scalar('ADDRESS'));
      H.Lookup('pedWindow.InMacro').V.Put(Bool(False));
      while True do begin
        ExCheckpoint;
        H.Call('pedPbl.ShowStat',[]);
        if Bool(H.Lookup('pedWindow.InChain').V.Truth or H.Lookup('pedWindow.InMacro').V.Truth).V.Truth then begin
          H.Call('pedScreen.Cursor',[H.Lookup('pedWindow.LastX'),H.Lookup('pedWindow.LastY'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
        end
        else begin
          H.Call('pedScreen.Cursor',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
        end;
        v64.V.Put(H.Call('pedWindow.Command',[]));
        tmp65 := v64.V.Clone;
        if Matches(tmp65,H.Lookup('Keyboard.insc'),nil) then begin
          if H.Lookup('pedWindow.InChain').V.Truth then begin
            p38([]);
          end;
          if ArcUnary('NOT',H.Lookup('pedWindow.InMacro')).V.Truth then begin
            p36([]);
          end;
        end else
        if Matches(tmp65,H.Lookup('Keyboard.delc'),nil) then begin
          if H.Lookup('pedWindow.InChain').V.Truth then begin
            p38([]);
          end;
          if ArcUnary('NOT',H.Lookup('pedWindow.InMacro')).V.Truth then begin
            p40([]);
          end;
        end else
        if Matches(tmp65,H.Lookup('Keyboard.insln'),nil) then begin
          if H.Lookup('pedWindow.InChain').V.Truth then begin
            p37([]);
            p39([]);
          end;
        end else
        begin
          if Bool(Bool(ArcBinary('>=',v64,Character(0)).V.Truth and ArcBinary('<=',v64,Character(126)).V.Truth).V.Truth or Bool(ArcBinary('>=',v64,Character(160)).V.Truth and ArcBinary('<=',v64,Character(255)).V.Truth).V.Truth).V.Truth then begin
            v62.V.Put(CastTo(Scalar('CHAR'),v64));
            tmp66 := v62.V.Clone;
            if Matches(tmp66,Character(13),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p37([]);
              end;
            end else
            if Matches(tmp66,Character(10),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p38([]);
              end;
            end else
            if Matches(tmp66,TextValue(#99),nil) then begin
              H.Lookup('pedTopology.check_on').V.Put(ArcUnary('NOT',H.Lookup('pedTopology.check_on')));
            end else
            if Matches(tmp66,TextValue(#102),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p38([]);
              end;
              p9([]);
            end else
            if Matches(tmp66,TextValue(#113),nil) then begin
              p15([]);
            end else
            if Matches(tmp66,TextValue(#119),nil) then begin
              p13([]);
            end else
            if Matches(tmp66,TextValue(#114),nil) then begin
              p55([]);
            end else
            if Matches(tmp66,TextValue(#105),nil) then begin
              H.Call('pedMacro.InsertMacro',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),v5]);
            end else
            if Matches(tmp66,TextValue(#111),nil) then begin
              H.Call('pedMacro.InsertMetalMacro',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),v5]);
            end else
            if Matches(tmp66,TextValue(#100),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p38([]);
              end;
              H.Lookup('pedWindow.LastX').V.Put(H.Lookup('pedPbl.CursorX'));
              H.Lookup('pedWindow.LastY').V.Put(H.Lookup('pedPbl.CursorY'));
              H.Lookup('pedWindow.InMacro').V.Put(Bool(True));
            end else
            if Matches(tmp66,TextValue(#115),nil) then begin
              if H.Lookup('pedWindow.InMacro').V.Truth then begin
                H.Lookup('pedWindow.InMacro').V.Put(Bool(False));
                H.Call('pedMacro.DefineMacro',[v5,H.Lookup('pedWindow.LastX'),H.Lookup('pedWindow.LastY'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
              end;
            end else
            if Matches(tmp66,TextValue(#91),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p38([]);
              end;
              H.Lookup('pedWindow.LastX').V.Put(H.Lookup('pedPbl.CursorX'));
              H.Lookup('pedWindow.LastY').V.Put(H.Lookup('pedPbl.CursorY'));
              H.Lookup('pedWindow.InMacro').V.Put(Bool(True));
            end else
            if Matches(tmp66,TextValue(#93),nil) then begin
              if H.Lookup('pedWindow.InMacro').V.Truth then begin
                H.Lookup('pedWindow.InMacro').V.Put(Bool(False));
                H.Call('pedScreen.Text',[Num(1),TextValue(#68#101#108#101#116#101#32#97#108#108#32#99#111#110#100#117#99#116#111#114#115#32#105#110#32#98#111#120#63)]);
                v62.V.Put(H.Call('Terminal.Read',[]));
                if ArcBinary('=',v62,TextValue(#121)).V.Truth then begin
                  H.Call('pedMacro.DeleteBox',[v5,H.Lookup('pedWindow.LastX'),H.Lookup('pedWindow.LastY'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
                end;
                H.Call('pedScreen.Text',[Num(1),TextValue('')]);
              end;
            end else
            if Matches(tmp66,TextValue(#110),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p38([]);
              end;
              H.Call('pedScreen.CloseWindow',[]);
              H.Call('Terminal.ClearLine',[]);
              H.Call('Edit.ReadString',[TextValue(#83#105#103#110#97#108#32#110#97#109#101#58#32),v8]);
              p12([]);
              H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
            end else
            if Matches(tmp66,TextValue(#112),nil) then begin
              if ArcBinary('=',H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('VSize'),Num(0)).V.Truth then begin
                p1([TextValue(#73#108#108#101#103#97#108#32#116#111#111#108#46)]);
              end
              else begin
                H.Call('Model.Iterate',[v5.V.Deref.V.Field('All'),Callback(@p30)]);
              end;
            end else
            if Matches(tmp66,TextValue(#116),nil) then begin
              H.Call('pedScreen.CloseWindow',[]);
              p43([TextValue(#84#111#111#108#32#102#111#114#32#116#114#101#99#107#115),v6]);
              p43([TextValue(#84#111#111#108#32#102#111#114#32#112#105#110#115),v7]);
              H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
            end else
            if Matches(tmp66,TextValue(#107),nil) then begin
              p41([]);
            end else
            if Matches(tmp66,TextValue(#101),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p38([]);
              end;
              Exit;
            end else
            if Matches(tmp66,TextValue(#117),nil) then begin
              H.Lookup('pedPbl.Fixed').V.Put(ArcUnary('NOT',H.Lookup('pedPbl.Fixed')));
            end else
            if Matches(tmp66,TextValue(#97),nil) then begin
              if ArcBinary('#',H.Lookup('pedPbl.Signal'),Scalar('ADDRESS')).V.Truth then begin
                H.Call('cdsImp.Bril',[H.Lookup('pedPbl.Signal')]);
              end;
            end else
            if Matches(tmp66,TextValue(#103),nil) then begin
              if ArcBinary('#',H.Lookup('pedPbl.Signal'),Scalar('ADDRESS')).V.Truth then begin
                H.Call('cdsSeq.Next',[H.Lookup('pedPbl.Signal'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
                H.Call('pedScreen.SetWindow',[H.Lookup('pedWindow.Scales').V.Item(H.Lookup('pedWindow.Zoom').V.N),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
              end;
            end else
            if Matches(tmp66,TextValue(#104),nil) then begin
              H.Call('pedScreen.CloseWindow',[]);
              p60([]);
              v62.V.Put(H.Call('Terminal.Read',[]));
              H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
            end else
            begin
            end;
          end;
        end;
      end;
    end;
    function p67(const A: array of ICell): ICell; { Editor }
    var
      v68: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v68:=A[0].V.Clone;
      if ArcBinary('=',v68,Scalar('ADDRESS')).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#78#111#32#109#111#100#101#108#32#102#111#114#32#101#100#105#116#46#92#110)]);
        Exit;
      end;
      if ArcBinary('#',v5,v68).V.Truth then begin
        H.Lookup('pedWindow.Zoom').V.Put(Num(2));
        H.Lookup('pedPbl.CursorX').V.Put(ArcBinary('DIV',v68.V.Deref.V.Field('ctX'),Num(2)));
        H.Lookup('pedPbl.CursorY').V.Put(ArcBinary('DIV',v68.V.Deref.V.Field('ctY'),Num(2)));
        H.Lookup('pedPbl.CursorX').V.Put(ArcBinary('-',H.Lookup('pedPbl.CursorX'),ArcBinary('MOD',H.Lookup('pedPbl.CursorX'),Num(48))));
        H.Lookup('pedPbl.CursorY').V.Put(ArcBinary('-',H.Lookup('pedPbl.CursorY'),ArcBinary('MOD',H.Lookup('pedPbl.CursorY'),Num(48))));
      end;
      v5.V.Put(v68);
      H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedWindow.Scales').V.Item(H.Lookup('pedWindow.Zoom').V.N),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
      p61([]);
      H.Call('pedScreen.CloseWindow',[]);
    end;
  begin
    Result:=nil;
    v3:=Scalar('BOOLEAN');
    v4:=ArcVector(Num(0),Num(199),Scalar('CHAR'));
    v5:=H.NewValue('Model.Object');
    v6:=Scalar('CARDINAL');
    v7:=Scalar('CARDINAL');
    v8:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    v51:=H.NewValue('Model.String');
    v52:=H.NewValue('Model.Object');
    v5.V.Put(Scalar('ADDRESS'));
    H.Lookup('pedWindow.Speed').V.Put(Num(48));
    H.Lookup('pedWindow.Zoom').V.Put(Num(2));
    H.Lookup('pedWindow.Scales').V.Item(Num(0).V.N).V.Put(Num(48));
    H.Lookup('pedWindow.Scales').V.Item(Num(1).V.N).V.Put(Num(24));
    H.Lookup('pedWindow.Scales').V.Item(Num(2).V.N).V.Put(Num(12));
    H.Lookup('pedWindow.Scales').V.Item(Num(3).V.N).V.Put(Num(6));
    H.Lookup('pedWindow.Scales').V.Item(Num(4).V.N).V.Put(Num(3));
    H.Lookup('pedWindow.Scales').V.Item(Num(5).V.N).V.Put(Num(1));
    v6.V.Put(Num(4));
    v7.V.Put(Num(5));
    H.Lookup('pedPbl.Fixed').V.Put(Bool(True));
    if Entry='Error' then Exit(p1(Args));
    if Entry='LookUpSignal' then Exit(p9(Args));
    if Entry='FindName1' then Exit(p10(Args));
    if Entry='FindName' then Exit(p12(Args));
    if Entry='ShowRange' then Exit(p13(Args));
    if Entry='Rename' then Exit(p15(Args));
    if Entry='PlacePin' then Exit(p30(Args));
    if Entry='StartChain' then Exit(p36(Args));
    if Entry='MoveChain' then Exit(p37(Args));
    if Entry='FinishChain' then Exit(p38(Args));
    if Entry='PlaceVias' then Exit(p39(Args));
    if Entry='DeleteTrack' then Exit(p40(Args));
    if Entry='DeleteSignal' then Exit(p41(Args));
    if Entry='AskInt' then Exit(p43(Args));
    if Entry='FindChip' then Exit(p53(Args));
    if Entry='FindPin' then Exit(p55(Args));
    if Entry='Help' then Exit(p60(Args));
    if Entry='DigitizeTracks' then Exit(p61(Args));
    if Entry='Editor' then Exit(p67(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Edit.ReadString']);
  H.Require(['Image.PeekNum']);
  H.Require(['Image.image']);
  H.Require(['Image.image0']);
  H.Require(['Keyboard.delc']);
  H.Require(['Keyboard.insc']);
  H.Require(['Keyboard.insln']);
  H.Require(['Model.Iterate']);
  H.Require(['Model.Lget']);
  H.Require(['Model.NewObject']);
  H.Require(['Model.Object']);
  H.Require(['Model.String']);
  H.Require(['Model.Tag']);
  H.Require(['Model.Tie']);
  H.Require(['ModelMisc.Empty']);
  H.Require(['ModelMisc.Fixed']);
  H.Require(['ModelMisc.Layer']);
  H.Require(['ModelMisc.NextConductor']);
  H.Require(['ModelMisc.PinLocation']);
  H.Require(['ModelMisc.Signal']);
  H.Require(['ModelMisc.Size']);
  H.Require(['ModelMisc.StartConductor']);
  H.Require(['ModelMisc.ViasSize']);
  H.Require(['ModelMisc.X1']);
  H.Require(['ModelMisc.X2']);
  H.Require(['ModelMisc.Y1']);
  H.Require(['ModelMisc.Y2']);
  H.Require(['Strings.GetWord']);
  H.Require(['Terminal.Clear']);
  H.Require(['Terminal.ClearLine']);
  H.Require(['Terminal.Home']);
  H.Require(['Terminal.Read']);
  H.Require(['Terminal.Write']);
  H.Require(['Terminal.print']);
  H.Require(['cdsImp.Bril']);
  H.Require(['cdsSeq.Next']);
  H.Require(['pedEditor.chip']);
  H.Require(['pedEditor.pin']);
  H.Require(['pedEditor.signal']);
  H.Require(['pedMacro.DefineMacro']);
  H.Require(['pedMacro.DeleteBox']);
  H.Require(['pedMacro.InsertMacro']);
  H.Require(['pedMacro.InsertMetalMacro']);
  H.Require(['pedPbl.CursorX']);
  H.Require(['pedPbl.CursorY']);
  H.Require(['pedPbl.Fixed']);
  H.Require(['pedPbl.Layer']);
  H.Require(['pedPbl.LayersNo']);
  H.Require(['pedPbl.ShowStat']);
  H.Require(['pedPbl.Signal']);
  H.Require(['pedScreen.CloseWindow']);
  H.Require(['pedScreen.Cursor']);
  H.Require(['pedScreen.OpenWindow']);
  H.Require(['pedScreen.ScaleX']);
  H.Require(['pedScreen.SetWindow']);
  H.Require(['pedScreen.Text']);
  H.Require(['pedScreen.WindowX']);
  H.Require(['pedScreen.WindowY']);
  H.Require(['pedTools.Tools']);
  H.Require(['pedTopology.Del']);
  H.Require(['pedTopology.DeleteRange']);
  H.Require(['pedTopology.DeleteVias']);
  H.Require(['pedTopology.FindSignal']);
  H.Require(['pedTopology.InsertRange']);
  H.Require(['pedTopology.InsertVias']);
  H.Require(['pedTopology.LineXe']);
  H.Require(['pedTopology.LineXs']);
  H.Require(['pedTopology.LineYe']);
  H.Require(['pedTopology.LineYs']);
  H.Require(['pedTopology.check_on']);
  H.Require(['pedWindow.Command']);
  H.Require(['pedWindow.InChain']);
  H.Require(['pedWindow.InMacro']);
  H.Require(['pedWindow.LastX']);
  H.Require(['pedWindow.LastY']);
  H.Require(['pedWindow.Scales']);
  H.Require(['pedWindow.Speed']);
  H.Require(['pedWindow.Zoom']);
  Result:=Main([]);
end;
end.
