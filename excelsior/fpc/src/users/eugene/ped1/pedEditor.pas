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
      H.Lookup('pedPbl.Signal').V.Put(H.Lookup('pedTopology.Signal'));
    end;
    function p10(const A: array of ICell): ICell; { FindName }
    var
      v11: ICell;
      v12: ICell;
      tmp13: Integer;
      tmp14: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v11:=Scalar('INTEGER');
      v12:=H.NewValue('pedModel.signal_arr');
      if H.Lookup('pedWindow.InChain').V.Truth then begin
        Exit;
      end;
      H.Lookup('pedPbl.Signal').V.Put(Scalar('ADDRESS'));
      v12.V.Put(v5.V.Deref.V.Field('sigs'));
      v11.V.Put(Num(0));
      tmp13 := ArcBinary('-',v5.V.Deref.V.Field('sno'),Num(1)).V.N;
      tmp14 := Num(1).V.N;
      while InLoop(v11,tmp13,tmp14) do begin
        ExCheckpoint;
        if ArcBinary('=',H.Call('pedModel.signal',[v12.V.Deref.V.Item(v11.V.N)]).V.Deref.V.Field('name'),v8).V.Truth then begin
          H.Lookup('pedPbl.Signal').V.Put(H.Call('pedModel.signal',[v12.V.Deref.V.Item(v11.V.N)]));
        end;
        Advance(v11,tmp14);
      end;
    end;
    function p15(const A: array of ICell): ICell; { ShowRange }
    var
      v16: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v16:=H.NewValue('pedModel.string');
      H.Call('pedTopology.FindSignal',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),H.Lookup('pedPbl.Layer'),Num(0),v5,Scalar('ADDRESS')]);
      if ArcBinary('=',H.Lookup('pedTopology.Signal'),Scalar('ADDRESS')).V.Truth then begin
        H.Call('Image.image0',[v4,TextValue(#67#97#110#39#116#32#102#105#110#100#32#97#110#121#32#99#111#110#100#117#99#116#111#114#32#97#116#32#116#104#105#115#32#112#111#105#110#116#46)]);
      end
      else begin
        v16.V.Put(H.Lookup('pedTopology.Signal').V.Deref.V.Field('name'));
        H.Call('Image.image0',[v4,TextValue(#37#115#44#32#115#105#122#101#32#37#100#109#107#109#40#37#100#41),v16,ArcBinary('DIV',ArcBinary('*',ArcBinary('*',H.Lookup('pedTopology.Size'),Num(2)),Num(25000)),Num(960)),H.Lookup('pedTopology.Size')]);
        if H.Lookup('pedTopology.Fixed').V.Truth then begin
          H.Call('Image.image',[v4,TextValue(#44#32#102#105#120#101#100)]);
        end
        else begin
          H.Call('Image.image',[v4,TextValue(#44#32#118#97#114#105#97#98#108#101)]);
        end;
        if ArcBinary('#',H.Lookup('pedTopology.ViasSize'),Num(0)).V.Truth then begin
          H.Call('Image.image',[v4,TextValue(#44#32#100#114#105#108#108#105#110#103#32#116#111#111#108#32#35#37#100),H.Lookup('pedTopology.ViasSize')]);
        end;
        H.Call('Image.image',[v4,TextValue(#32#32#40#37#100#44#37#100#41#45#40#37#100#44#37#100#41),H.Lookup('pedTopology.X1'),H.Lookup('pedTopology.Y1'),H.Lookup('pedTopology.X2'),H.Lookup('pedTopology.Y2')]);
      end;
      H.Call('pedScreen.Text',[Num(1),v4]);
    end;
    function p17(const A: array of ICell): ICell; { Rename }
    var
      v18: ICell;
      v19: ICell;
      v20: ICell;
      v21: ICell;
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
      tmp28: Integer;
      tmp29: Integer;
      tmp30: Integer;
      tmp31: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v18:=Scalar('CARDINAL');
      v19:=Scalar('CARDINAL');
      v20:=Scalar('CARDINAL');
      v21:=Scalar('CARDINAL');
      v22:=Scalar('CARDINAL');
      v23:=Scalar('CARDINAL');
      v24:=Scalar('CARDINAL');
      v25:=Scalar('BOOLEAN');
      v26:=Scalar('BITSET');
      v27:=H.NewValue('pedModel.signal');
      if H.Lookup('pedWindow.InChain').V.Truth then begin
        Exit;
      end;
      H.Call('pedTopology.FindSignal',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),H.Lookup('pedPbl.Layer'),Num(0),v5,Scalar('ADDRESS')]);
      v27.V.Put(H.Lookup('pedTopology.Signal'));
      if ArcBinary('#',v27,Scalar('ADDRESS')).V.Truth then begin
        v19.V.Put(H.Lookup('pedTopology.X1'));
        v20.V.Put(H.Lookup('pedTopology.X2'));
        v21.V.Put(H.Lookup('pedTopology.Y1'));
        v22.V.Put(H.Lookup('pedTopology.Y2'));
        v23.V.Put(H.Lookup('pedTopology.Size'));
        v24.V.Put(H.Lookup('pedTopology.ViasSize'));
        v25.V.Put(H.Lookup('pedTopology.Fixed'));
        v26.V.Put(H.Lookup('pedTopology.Layer'));
        H.Call('pedScreen.CloseWindow',[]);
        H.Call('Terminal.ClearLine',[]);
        H.Call('Edit.ReadString',[TextValue(#83#105#103#110#97#108#32#110#97#109#101#58#32),v8]);
        p10([]);
        H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
        if Bool(ArcBinary('#',H.Lookup('pedPbl.Signal'),Scalar('ADDRESS')).V.Truth and ArcBinary('#',v27,H.Lookup('pedPbl.Signal')).V.Truth).V.Truth then begin
          H.Lookup('pedTopology.LineXs').V.Put(v19);
          H.Lookup('pedTopology.LineXe').V.Put(v20);
          H.Lookup('pedTopology.LineYs').V.Put(v21);
          H.Lookup('pedTopology.LineYe').V.Put(v22);
          v18.V.Put(Num(0));
          tmp28 := ArcBinary('-',H.Lookup('pedPbl.LayersNo'),Num(1)).V.N;
          tmp29 := Num(1).V.N;
          while InLoop(v18,tmp28,tmp29) do begin
            ExCheckpoint;
            if ArcBinary('IN',v18,v26).V.Truth then begin
              H.Call('pedTopology.DeleteRange',[v18,v27]);
            end;
            Advance(v18,tmp29);
          end;
          v18.V.Put(Num(0));
          tmp30 := ArcBinary('-',H.Lookup('pedPbl.LayersNo'),Num(1)).V.N;
          tmp31 := Num(1).V.N;
          while InLoop(v18,tmp30,tmp31) do begin
            ExCheckpoint;
            if Bool(ArcBinary('IN',v18,v26).V.Truth and H.Call('pedTopology.InsertRange',[v23,v18,v25,v5,H.Lookup('pedPbl.Signal')]).V.Truth).V.Truth then begin
              p1([TextValue(#83#104#111#116#32#99#117#114#99#117#116#46)]);
              if H.Call('pedTopology.InsertRange',[v23,v18,v25,v5,v27]).V.Truth then begin
              end;
            end;
            Advance(v18,tmp31);
          end;
        end;
      end;
    end;
    function p32(const A: array of ICell): ICell; { PinLocation }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
      tmp39: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v33:=A[0].V.Clone;
      v34:=A[1];
      v35:=A[2];
      v36:=H.NewValue('pedModel.ctype');
      v37:=Scalar('CARDINAL');
      v38:=Scalar('CARDINAL');
      v34.V.Put(Num(0));
      v35.V.Put(Num(0));
      if ArcBinary('=',v33,Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      Builtin('ASSERT',[ArcBinary('#',v33.V.Deref.V.Field('chp'),Scalar('ADDRESS'))]);
      v36.V.Put(v33.V.Deref.V.Field('chp').V.Deref.V.Field('type'));
      v37.V.Put(v33.V.Deref.V.Field('chp').V.Deref.V.Field('x'));
      v38.V.Put(v33.V.Deref.V.Field('chp').V.Deref.V.Field('y'));
      tmp39 := ArcBinary('MOD',v33.V.Deref.V.Field('chp').V.Deref.V.Field('r'),Num(4)).V.Clone;
      if Matches(tmp39,Num(0),nil) then begin
        v34.V.Put(ArcBinary('+',v37,v36.V.Deref.V.Field('pins').V.Item(v33.V.Deref.V.Field('no').V.N).V.Field('x')));
        v35.V.Put(ArcBinary('+',v38,v36.V.Deref.V.Field('pins').V.Item(v33.V.Deref.V.Field('no').V.N).V.Field('y')));
      end else
      if Matches(tmp39,Num(1),nil) then begin
        v34.V.Put(ArcBinary('+',v37,v36.V.Deref.V.Field('pins').V.Item(v33.V.Deref.V.Field('no').V.N).V.Field('x')));
        v35.V.Put(ArcBinary('-',v38,v36.V.Deref.V.Field('pins').V.Item(v33.V.Deref.V.Field('no').V.N).V.Field('y')));
      end else
      if Matches(tmp39,Num(2),nil) then begin
        v34.V.Put(ArcBinary('-',v37,v36.V.Deref.V.Field('pins').V.Item(v33.V.Deref.V.Field('no').V.N).V.Field('x')));
        v35.V.Put(ArcBinary('-',v38,v36.V.Deref.V.Field('pins').V.Item(v33.V.Deref.V.Field('no').V.N).V.Field('y')));
      end else
      if Matches(tmp39,Num(3),nil) then begin
        v34.V.Put(ArcBinary('-',v37,v36.V.Deref.V.Field('pins').V.Item(v33.V.Deref.V.Field('no').V.N).V.Field('x')));
        v35.V.Put(ArcBinary('+',v38,v36.V.Deref.V.Field('pins').V.Item(v33.V.Deref.V.Field('no').V.N).V.Field('y')));
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p40(const A: array of ICell): ICell; { PlacePin }
    var
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v41:=A[0].V.Clone;
      v42:=Scalar('INTEGER');
      v43:=Scalar('INTEGER');
      v44:=Scalar('INTEGER');
      v45:=H.NewValue('pedModel.signal');
      p32([v41,v43,v44]);
      v45.V.Put(v41.V.Deref.V.Field('sig'));
      Builtin('ASSERT',[ArcBinary('#',v45,Scalar('ADDRESS'))]);
      H.Lookup('pedTopology.LineXs').V.Put(ArcBinary('+',v43,H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('VDefX')));
      H.Lookup('pedTopology.LineYs').V.Put(ArcBinary('+',v44,H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('VDefY')));
      H.Lookup('pedTopology.LineXe').V.Put(H.Lookup('pedTopology.LineXs'));
      H.Lookup('pedTopology.LineYe').V.Put(H.Lookup('pedTopology.LineYs'));
      H.Call('pedTopology.DeleteVias',[v45]);
      if H.Call('pedTopology.InsertVias',[H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('VSize'),H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('DSize'),Bool(True),v5,v45]).V.Truth then begin
      end;
    end;
    function p46(const A: array of ICell): ICell; { StartChain }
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
    function p47(const A: array of ICell): ICell; { MoveChain }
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
    function p48(const A: array of ICell): ICell; { FinishChain }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v3.V.Truth then begin
        p47([]);
      end;
      H.Lookup('pedWindow.InChain').V.Put(Bool(False));
    end;
    function p49(const A: array of ICell): ICell; { PlaceVias }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcUnary('NOT',H.Lookup('pedWindow.InChain')).V.Truth then begin
        Exit;
      end;
      p47([]);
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
    function p50(const A: array of ICell): ICell; { DeleteTrack }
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
    function p51(const A: array of ICell): ICell; { DeleteSignal }
    var
      v52: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v52:=Scalar('CHAR');
      if ArcBinary('=',H.Lookup('pedPbl.Signal'),Scalar('ADDRESS')).V.Truth then begin
        p9([]);
        if ArcBinary('=',H.Lookup('pedPbl.Signal'),Scalar('ADDRESS')).V.Truth then begin
          p1([TextValue(#65#98#115#101#110#116#32#115#105#103#110#97#108#32#110#97#109#101#46)]);
          Exit;
        end;
      end;
      H.Call('pedScreen.CloseWindow',[]);
      H.Call('Terminal.ClearLine',[]);
      H.Call('Terminal.print',[TextValue(#37#115#32#45#32#100#101#108#101#116#101#32#97#108#108#32#115#101#103#109#101#110#116#115#63),H.Lookup('pedPbl.Signal').V.Deref.V.Field('name')]);
      v52.V.Put(H.Call('Terminal.Read',[]));
      if Bool(ArcBinary('#',v52,TextValue(#121)).V.Truth and ArcBinary('#',v52,TextValue(#89)).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('pedTopology.StartConductor',[H.Lookup('pedPbl.Signal')]);
      while ArcUnary('NOT',H.Lookup('pedTopology.Empty')).V.Truth do begin
        ExCheckpoint;
        H.Call('pedTopology.Del',[]);
        H.Call('pedTopology.NextConductor',[]);
      end;
    end;
    function p53(const A: array of ICell): ICell; { AskInt }
    var
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      v60: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v54:=A[0].V.Clone;
      v55:=A[1];
      v56:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v57:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v58:=Scalar('CARDINAL');
      v59:=Scalar('CARDINAL');
      v60:=Scalar('CHAR');
      H.Call('Terminal.Write',[Character(13)]);
      H.Call('Terminal.ClearLine',[]);
      H.Call('Terminal.print',[TextValue(#37#115),v54]);
      H.Call('Image.image0',[v56,TextValue(#32#91#32#37#100#32#93#32),v55]);
      H.Call('Image.image0',[v57,TextValue(#37#100),v55]);
      H.Call('Edit.ReadString',[v56,v57]);
      v59.V.Put(Num(0));
      v58.V.Put(Num(0));
      while ArcBinary('=',v57.V.Item(v59.V.N),TextValue(#32)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v59]);
      end;
      if ArcBinary('=',v57.V.Item(v59.V.N),Character(0)).V.Truth then begin
        Exit;
      end;
      while Bool(ArcBinary('>=',v57.V.Item(v59.V.N),TextValue(#48)).V.Truth and ArcBinary('<=',v57.V.Item(v59.V.N),TextValue(#57)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v58.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v58,Num(10)),Builtin('ORD',[v57.V.Item(v59.V.N)])),Builtin('ORD',[TextValue(#48)])));
        Builtin('INC',[v59]);
      end;
      if ArcBinary('#',v57.V.Item(v59.V.N),Character(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#92#114#73#110#118#97#108#105#100#32#110#117#109#98#101#114#46)]);
        H.Call('Terminal.ClearLine',[]);
        v60.V.Put(H.Call('Terminal.Read',[]));
        Exit;
      end;
      v55.V.Put(v58);
    end;
    function p61(const A: array of ICell): ICell; { FindPin }
    var
      v62: ICell;
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      tmp69: Integer;
      tmp70: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v62:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v63:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v64:=Scalar('INTEGER');
      v65:=Scalar('INTEGER');
      v66:=Scalar('CHAR');
      v67:=H.NewValue('pedModel.chip');
      v68:=H.NewValue('pedModel.string');
      H.Call('pedScreen.CloseWindow',[]);
      H.Call('Edit.ReadString',[TextValue(#67#104#105#112#32#110#97#109#101#32#38#32#112#105#110#32#110#111#58#32),v62]);
      H.Call('Terminal.print',[TextValue(#92#110)]);
      H.Call('Strings.GetWord',[v62,v68]);
      if ArcBinary('#',v68,TextValue('')).V.Truth then begin
        v65.V.Put(Num(0));
        tmp69 := ArcBinary('-',v5.V.Deref.V.Field('cno'),Num(1)).V.N;
        tmp70 := Num(1).V.N;
        while InLoop(v65,tmp69,tmp70) do begin
          ExCheckpoint;
          if ArcBinary('=',H.Call('pedModel.chip',[v5.V.Deref.V.Field('chps').V.Deref.V.Item(v65.V.N)]).V.Deref.V.Field('name'),v68).V.Truth then begin
            v67.V.Put(H.Call('pedModel.chip',[v5.V.Deref.V.Field('chps').V.Deref.V.Item(v65.V.N)]));
          end;
          Advance(v65,tmp70);
        end;
        if ArcBinary('#',v67,Scalar('ADDRESS')).V.Truth then begin
          H.Call('Strings.GetWord',[v62,v63]);
          if Bool(Bool(ArcBinary('>',H.Call('Image.PeekNum',[v63,Num(0),v64]),Num(0)).V.Truth and ArcBinary('>=',v64,Num(1)).V.Truth).V.Truth and ArcBinary('<=',v64,v67.V.Deref.V.Field('pno')).V.Truth).V.Truth then begin
            p32([Builtin('ADR',[v67.V.Deref.V.Field('pins').V.Item(ArcBinary('-',v64,Num(1)).V.N)]),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
            H.Lookup('pedScreen.WindowX').V.Put(H.Lookup('pedPbl.CursorX'));
            H.Lookup('pedScreen.WindowY').V.Put(H.Lookup('pedPbl.CursorY'));
          end
          else begin
            H.Call('Terminal.print',[TextValue(#73#110#118#97#108#105#100#32#112#105#110#32#110#111#58#32#37#115#59#32#112#114#101#115#32#97#110#121#32#107#101#121#46#46#46),v63]);
            v66.V.Put(H.Call('Terminal.Read',[]));
          end;
        end
        else begin
          H.Call('Terminal.print',[TextValue(#67#104#105#112#32#37#115#32#110#111#116#32#102#111#117#110#100#59#32#112#114#101#115#32#97#110#121#32#107#101#121#46#46#46),v68]);
          v66.V.Put(H.Call('Terminal.Read',[]));
        end;
      end;
      H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
    end;
    function p71(const A: array of ICell): ICell; { Help }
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
    function p72(const A: array of ICell): ICell; { DigitizeTracks }
    var
      v73: ICell;
      v74: ICell;
      v75: ICell;
      v76: ICell;
      tmp77: ICell;
      tmp78: ICell;
      tmp79: Integer;
      tmp80: Integer;
      tmp81: Integer;
      tmp82: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v73:=Scalar('CHAR');
      v74:=Scalar('CARDINAL');
      v75:=Scalar('CARDINAL');
      v76:=Scalar('CHAR');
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
        v76.V.Put(H.Call('pedWindow.Command',[]));
        tmp77 := v76.V.Clone;
        if Matches(tmp77,H.Lookup('Keyboard.insc'),nil) then begin
          if H.Lookup('pedWindow.InChain').V.Truth then begin
            p48([]);
          end;
          if ArcUnary('NOT',H.Lookup('pedWindow.InMacro')).V.Truth then begin
            p46([]);
          end;
        end else
        if Matches(tmp77,H.Lookup('Keyboard.delc'),nil) then begin
          if H.Lookup('pedWindow.InChain').V.Truth then begin
            p48([]);
          end;
          if ArcUnary('NOT',H.Lookup('pedWindow.InMacro')).V.Truth then begin
            p50([]);
          end;
        end else
        if Matches(tmp77,H.Lookup('Keyboard.insln'),nil) then begin
          if H.Lookup('pedWindow.InChain').V.Truth then begin
            p47([]);
            p49([]);
          end;
        end else
        begin
          if Bool(Bool(ArcBinary('>=',v76,Character(0)).V.Truth and ArcBinary('<=',v76,Character(126)).V.Truth).V.Truth or Bool(ArcBinary('>=',v76,Character(160)).V.Truth and ArcBinary('<=',v76,Character(255)).V.Truth).V.Truth).V.Truth then begin
            v73.V.Put(CastTo(Scalar('CHAR'),v76));
            tmp78 := v73.V.Clone;
            if Matches(tmp78,Character(13),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p47([]);
              end;
            end else
            if Matches(tmp78,Character(10),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p48([]);
              end;
            end else
            if Matches(tmp78,TextValue(#102),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p48([]);
              end;
              p9([]);
            end else
            if Matches(tmp78,TextValue(#113),nil) then begin
              p17([]);
            end else
            if Matches(tmp78,TextValue(#119),nil) then begin
              p15([]);
            end else
            if Matches(tmp78,TextValue(#114),nil) then begin
              p61([]);
            end else
            if Matches(tmp78,TextValue(#105),nil) then begin
              H.Call('pedMacro.InsertMacro',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),v5]);
            end else
            if Matches(tmp78,TextValue(#111),nil) then begin
              H.Call('pedMacro.InsertMetalMacro',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),v5]);
            end else
            if Matches(tmp78,TextValue(#100),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p48([]);
              end;
              H.Lookup('pedWindow.LastX').V.Put(H.Lookup('pedPbl.CursorX'));
              H.Lookup('pedWindow.LastY').V.Put(H.Lookup('pedPbl.CursorY'));
              H.Lookup('pedWindow.InMacro').V.Put(Bool(True));
            end else
            if Matches(tmp78,TextValue(#115),nil) then begin
              if H.Lookup('pedWindow.InMacro').V.Truth then begin
                H.Lookup('pedWindow.InMacro').V.Put(Bool(False));
                H.Call('pedMacro.DefineMacro',[v5,H.Lookup('pedWindow.LastX'),H.Lookup('pedWindow.LastY'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
              end;
            end else
            if Matches(tmp78,TextValue(#91),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p48([]);
              end;
              H.Lookup('pedWindow.LastX').V.Put(H.Lookup('pedPbl.CursorX'));
              H.Lookup('pedWindow.LastY').V.Put(H.Lookup('pedPbl.CursorY'));
              H.Lookup('pedWindow.InMacro').V.Put(Bool(True));
            end else
            if Matches(tmp78,TextValue(#93),nil) then begin
              if H.Lookup('pedWindow.InMacro').V.Truth then begin
                H.Lookup('pedWindow.InMacro').V.Put(Bool(False));
                H.Call('pedScreen.Text',[Num(1),TextValue(#68#101#108#101#116#101#32#97#108#108#32#99#111#110#100#117#99#116#111#114#115#32#105#110#32#98#111#120#63)]);
                v73.V.Put(H.Call('Terminal.Read',[]));
                if ArcBinary('=',v73,TextValue(#121)).V.Truth then begin
                  H.Call('pedMacro.DeleteBox',[v5,H.Lookup('pedWindow.LastX'),H.Lookup('pedWindow.LastY'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
                end;
                H.Call('pedScreen.Text',[Num(1),TextValue('')]);
              end;
            end else
            if Matches(tmp78,TextValue(#110),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p48([]);
              end;
              H.Call('pedScreen.CloseWindow',[]);
              H.Call('Terminal.ClearLine',[]);
              H.Call('Edit.ReadString',[TextValue(#83#105#103#110#97#108#32#110#97#109#101#58#32),v8]);
              p10([]);
              H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
            end else
            if Matches(tmp78,TextValue(#112),nil) then begin
              if ArcBinary('=',H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('VSize'),Num(0)).V.Truth then begin
                p1([TextValue(#73#108#108#101#103#97#108#32#116#111#111#108#46)]);
              end
              else begin
                v74.V.Put(Num(0));
                tmp79 := ArcBinary('-',v5.V.Deref.V.Field('cno'),Num(1)).V.N;
                tmp80 := Num(1).V.N;
                while InLoop(v74,tmp79,tmp80) do begin
                  ExCheckpoint;
                  v75.V.Put(Num(0));
                  tmp81 := ArcBinary('-',v5.V.Deref.V.Field('chps').V.Deref.V.Item(v74.V.N).V.Deref.V.Field('pno'),Num(1)).V.N;
                  tmp82 := Num(1).V.N;
                  while InLoop(v75,tmp81,tmp82) do begin
                    ExCheckpoint;
                    p40([Builtin('ADR',[v5.V.Deref.V.Field('chps').V.Deref.V.Item(v74.V.N).V.Deref.V.Field('pins').V.Item(v75.V.N)])]);
                    Advance(v75,tmp82);
                  end;
                  Advance(v74,tmp80);
                end;
              end;
            end else
            if Matches(tmp78,TextValue(#116),nil) then begin
              H.Call('pedScreen.CloseWindow',[]);
              p53([TextValue(#84#111#111#108#32#102#111#114#32#116#114#101#99#107#115),v6]);
              p53([TextValue(#84#111#111#108#32#102#111#114#32#112#105#110#115),v7]);
              H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
            end else
            if Matches(tmp78,TextValue(#107),nil) then begin
              p51([]);
            end else
            if Matches(tmp78,TextValue(#101),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p48([]);
              end;
              Exit;
            end else
            if Matches(tmp78,TextValue(#117),nil) then begin
              H.Lookup('pedPbl.Fixed').V.Put(ArcUnary('NOT',H.Lookup('pedPbl.Fixed')));
            end else
            if Matches(tmp78,TextValue(#104),nil) then begin
              H.Call('pedScreen.CloseWindow',[]);
              p71([]);
              v73.V.Put(H.Call('Terminal.Read',[]));
              H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
            end else
            begin
            end;
          end;
        end;
      end;
    end;
    function p83(const A: array of ICell): ICell; { Editor }
    var
      v84: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v84:=A[0].V.Clone;
      if ArcBinary('=',v84,Scalar('ADDRESS')).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#78#111#32#109#111#100#101#108#32#102#111#114#32#101#100#105#116#46#92#110)]);
        Exit;
      end;
      v5.V.Put(v84);
      H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedWindow.Scales').V.Item(H.Lookup('pedWindow.Zoom').V.N),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
      p72([]);
      H.Call('pedScreen.CloseWindow',[]);
    end;
  begin
    Result:=nil;
    v3:=Scalar('BOOLEAN');
    v4:=ArcVector(Num(0),Num(199),Scalar('CHAR'));
    v5:=H.NewValue('pedModel.board');
    v6:=Scalar('CARDINAL');
    v7:=Scalar('CARDINAL');
    v8:=H.NewValue('pedModel.string');
    v5.V.Put(Scalar('ADDRESS'));
    H.Lookup('pedWindow.Speed').V.Put(Num(48));
    H.Lookup('pedWindow.Zoom').V.Put(Num(3));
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
    if Entry='FindName' then Exit(p10(Args));
    if Entry='ShowRange' then Exit(p15(Args));
    if Entry='Rename' then Exit(p17(Args));
    if Entry='PinLocation' then Exit(p32(Args));
    if Entry='PlacePin' then Exit(p40(Args));
    if Entry='StartChain' then Exit(p46(Args));
    if Entry='MoveChain' then Exit(p47(Args));
    if Entry='FinishChain' then Exit(p48(Args));
    if Entry='PlaceVias' then Exit(p49(Args));
    if Entry='DeleteTrack' then Exit(p50(Args));
    if Entry='DeleteSignal' then Exit(p51(Args));
    if Entry='AskInt' then Exit(p53(Args));
    if Entry='FindPin' then Exit(p61(Args));
    if Entry='Help' then Exit(p71(Args));
    if Entry='DigitizeTracks' then Exit(p72(Args));
    if Entry='Editor' then Exit(p83(Args));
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
  H.Require(['Strings.GetWord']);
  H.Require(['Terminal.Clear']);
  H.Require(['Terminal.ClearLine']);
  H.Require(['Terminal.Home']);
  H.Require(['Terminal.Read']);
  H.Require(['Terminal.Write']);
  H.Require(['Terminal.print']);
  H.Require(['pedMacro.DefineMacro']);
  H.Require(['pedMacro.DeleteBox']);
  H.Require(['pedMacro.InsertMacro']);
  H.Require(['pedMacro.InsertMetalMacro']);
  H.Require(['pedModel.board']);
  H.Require(['pedModel.chip']);
  H.Require(['pedModel.ctype']);
  H.Require(['pedModel.pin']);
  H.Require(['pedModel.signal']);
  H.Require(['pedModel.signal_arr']);
  H.Require(['pedModel.string']);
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
  H.Require(['pedScreen.Text']);
  H.Require(['pedScreen.WindowX']);
  H.Require(['pedScreen.WindowY']);
  H.Require(['pedTools.Tools']);
  H.Require(['pedTopology.Del']);
  H.Require(['pedTopology.DeleteRange']);
  H.Require(['pedTopology.DeleteVias']);
  H.Require(['pedTopology.Empty']);
  H.Require(['pedTopology.FindSignal']);
  H.Require(['pedTopology.Fixed']);
  H.Require(['pedTopology.InsertRange']);
  H.Require(['pedTopology.InsertVias']);
  H.Require(['pedTopology.Layer']);
  H.Require(['pedTopology.LineXe']);
  H.Require(['pedTopology.LineXs']);
  H.Require(['pedTopology.LineYe']);
  H.Require(['pedTopology.LineYs']);
  H.Require(['pedTopology.NextConductor']);
  H.Require(['pedTopology.Signal']);
  H.Require(['pedTopology.Size']);
  H.Require(['pedTopology.StartConductor']);
  H.Require(['pedTopology.ViasSize']);
  H.Require(['pedTopology.X1']);
  H.Require(['pedTopology.X2']);
  H.Require(['pedTopology.Y1']);
  H.Require(['pedTopology.Y2']);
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
