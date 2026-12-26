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
    var
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v10:=Scalar('INTEGER');
      if H.Lookup('pedWindow.InChain').V.Truth then begin
        Exit;
      end;
      H.Lookup('pedPbl.Signal').V.Put(H.Call('pedCU.FindSignal',[v5,Scalar('ADDRESS'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),H.Lookup('pedPbl.Layer'),Num(0),v10]));
    end;
    function p11(const A: array of ICell): ICell; { FindName }
    var
      v12: ICell;
      v13: ICell;
      tmp14: Integer;
      tmp15: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v12:=Scalar('INTEGER');
      v13:=H.NewValue('pedModel.signal_arr');
      if H.Lookup('pedWindow.InChain').V.Truth then begin
        Exit;
      end;
      H.Lookup('pedPbl.Signal').V.Put(Scalar('ADDRESS'));
      v13.V.Put(v5.V.Deref.V.Field('sigs'));
      v12.V.Put(Num(0));
      tmp14 := ArcBinary('-',v5.V.Deref.V.Field('sno'),Num(1)).V.N;
      tmp15 := Num(1).V.N;
      while InLoop(v12,tmp14,tmp15) do begin
        ExCheckpoint;
        if ArcBinary('=',H.Call('pedModel.signal',[v13.V.Deref.V.Item(v12.V.N)]).V.Deref.V.Field('name'),v8).V.Truth then begin
          H.Lookup('pedPbl.Signal').V.Put(H.Call('pedModel.signal',[v13.V.Deref.V.Item(v12.V.N)]));
        end;
        Advance(v12,tmp15);
      end;
    end;
    function p16(const A: array of ICell): ICell; { ShowRange }
    var
      v17: ICell;
      v18: ICell;
      v19: ICell;
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v17:=H.NewValue('pedModel.string');
      v18:=H.NewValue('pedModel.signal');
      v19:=Scalar('INTEGER');
      v20:=H.NewValue('pedCU.segment');
      v18.V.Put(H.Call('pedCU.FindSignal',[v5,Scalar('ADDRESS'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),H.Lookup('pedPbl.Layer'),Num(0),v19]));
      if ArcBinary('=',v18,Scalar('ADDRESS')).V.Truth then begin
        H.Call('Image.image0',[v4,TextValue(#67#97#110#39#116#32#102#105#110#100#32#97#110#121#32#99#111#110#100#117#99#116#111#114#32#97#116#32#116#104#105#115#32#112#111#105#110#116#46)]);
      end
      else begin
        v17.V.Put(v18.V.Deref.V.Field('name'));
        H.Call('pedCU.unpack',[v18,v19,v20]);
        H.Call('Image.image0',[v4,TextValue(#37#115#44#32#115#105#122#101#32#37#100#109#107#109#40#37#100#41),v17,ArcBinary('DIV',ArcBinary('*',ArcBinary('*',v20.V.Field('size'),Num(2)),Num(25000)),Num(960)),v20.V.Field('size')]);
        if v20.V.Field('fix').V.Truth then begin
          H.Call('Image.image',[v4,TextValue(#44#32#102#105#120#101#100)]);
        end
        else begin
          H.Call('Image.image',[v4,TextValue(#44#32#118#97#114#105#97#98#108#101)]);
        end;
        if ArcBinary('#',v20.V.Field('pipe'),Num(0)).V.Truth then begin
          H.Call('Image.image',[v4,TextValue(#44#32#112#105#112#101#32#35#37#100#109#107#109),ArcBinary('DIV',ArcBinary('*',v20.V.Field('pipe'),Num(50000)),Num(960))]);
        end;
        H.Call('Image.image',[v4,TextValue(#32#32#40#37#100#44#37#100#41#45#40#37#100#44#37#100#41),v20.V.Field('x1'),v20.V.Field('y1'),v20.V.Field('x2'),v20.V.Field('y2')]);
      end;
      H.Call('pedScreen.Text',[Num(1),v4]);
    end;
    function p21(const A: array of ICell): ICell; { Rename }
    var
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
      tmp32: Integer;
      tmp33: Integer;
      tmp34: Integer;
      tmp35: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v22:=Scalar('CARDINAL');
      v23:=Scalar('CARDINAL');
      v24:=Scalar('CARDINAL');
      v25:=Scalar('CARDINAL');
      v26:=Scalar('CARDINAL');
      v27:=Scalar('CARDINAL');
      v28:=Scalar('CARDINAL');
      v29:=Scalar('BOOLEAN');
      v30:=Scalar('BITSET');
      v31:=H.NewValue('pedModel.signal');
      if H.Lookup('pedWindow.InChain').V.Truth then begin
        Exit;
      end;
      H.Call('pedTopology.FindSignal',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),H.Lookup('pedPbl.Layer'),Num(0),v5,Scalar('ADDRESS')]);
      v31.V.Put(H.Lookup('pedTopology.Signal'));
      if ArcBinary('#',v31,Scalar('ADDRESS')).V.Truth then begin
        v23.V.Put(H.Lookup('pedTopology.X1'));
        v24.V.Put(H.Lookup('pedTopology.X2'));
        v25.V.Put(H.Lookup('pedTopology.Y1'));
        v26.V.Put(H.Lookup('pedTopology.Y2'));
        v27.V.Put(H.Lookup('pedTopology.Size'));
        v28.V.Put(H.Lookup('pedTopology.ViasSize'));
        v29.V.Put(H.Lookup('pedTopology.Fixed'));
        v30.V.Put(H.Lookup('pedTopology.Layer'));
        H.Call('pedScreen.CloseWindow',[]);
        H.Call('Terminal.ClearLine',[]);
        H.Call('Edit.ReadString',[TextValue(#83#105#103#110#97#108#32#110#97#109#101#58#32),v8]);
        p11([]);
        H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
        if Bool(ArcBinary('#',H.Lookup('pedPbl.Signal'),Scalar('ADDRESS')).V.Truth and ArcBinary('#',v31,H.Lookup('pedPbl.Signal')).V.Truth).V.Truth then begin
          H.Lookup('pedTopology.LineXs').V.Put(v23);
          H.Lookup('pedTopology.LineXe').V.Put(v24);
          H.Lookup('pedTopology.LineYs').V.Put(v25);
          H.Lookup('pedTopology.LineYe').V.Put(v26);
          v22.V.Put(Num(0));
          tmp32 := ArcBinary('-',H.Lookup('pedPbl.LayersNo'),Num(1)).V.N;
          tmp33 := Num(1).V.N;
          while InLoop(v22,tmp32,tmp33) do begin
            ExCheckpoint;
            if ArcBinary('IN',v22,v30).V.Truth then begin
              H.Call('pedTopology.DeleteRange',[v22,v31]);
            end;
            Advance(v22,tmp33);
          end;
          v22.V.Put(Num(0));
          tmp34 := ArcBinary('-',H.Lookup('pedPbl.LayersNo'),Num(1)).V.N;
          tmp35 := Num(1).V.N;
          while InLoop(v22,tmp34,tmp35) do begin
            ExCheckpoint;
            if Bool(ArcBinary('IN',v22,v30).V.Truth and H.Call('pedTopology.InsertRange',[v27,v22,v29,v5,H.Lookup('pedPbl.Signal')]).V.Truth).V.Truth then begin
              p1([TextValue(#83#104#111#116#32#99#117#114#99#117#116#46)]);
              if H.Call('pedTopology.InsertRange',[v27,v22,v29,v5,v31]).V.Truth then begin
              end;
            end;
            Advance(v22,tmp35);
          end;
        end;
      end;
    end;
    function p36(const A: array of ICell): ICell; { PinLocation }
    var
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
      tmp43: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v37:=A[0].V.Clone;
      v38:=A[1];
      v39:=A[2];
      v40:=H.NewValue('pedModel.ctype');
      v41:=Scalar('CARDINAL');
      v42:=Scalar('CARDINAL');
      v38.V.Put(Num(0));
      v39.V.Put(Num(0));
      if ArcBinary('=',v37,Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      Builtin('ASSERT',[ArcBinary('#',v37.V.Deref.V.Field('chp'),Scalar('ADDRESS'))]);
      v40.V.Put(v37.V.Deref.V.Field('chp').V.Deref.V.Field('type'));
      v41.V.Put(v37.V.Deref.V.Field('chp').V.Deref.V.Field('x'));
      v42.V.Put(v37.V.Deref.V.Field('chp').V.Deref.V.Field('y'));
      tmp43 := ArcBinary('MOD',v37.V.Deref.V.Field('chp').V.Deref.V.Field('r'),Num(4)).V.Clone;
      if Matches(tmp43,Num(0),nil) then begin
        v38.V.Put(ArcBinary('+',v41,v40.V.Deref.V.Field('pins').V.Item(v37.V.Deref.V.Field('no').V.N).V.Field('x')));
        v39.V.Put(ArcBinary('+',v42,v40.V.Deref.V.Field('pins').V.Item(v37.V.Deref.V.Field('no').V.N).V.Field('y')));
      end else
      if Matches(tmp43,Num(1),nil) then begin
        v38.V.Put(ArcBinary('+',v41,v40.V.Deref.V.Field('pins').V.Item(v37.V.Deref.V.Field('no').V.N).V.Field('x')));
        v39.V.Put(ArcBinary('-',v42,v40.V.Deref.V.Field('pins').V.Item(v37.V.Deref.V.Field('no').V.N).V.Field('y')));
      end else
      if Matches(tmp43,Num(2),nil) then begin
        v38.V.Put(ArcBinary('-',v41,v40.V.Deref.V.Field('pins').V.Item(v37.V.Deref.V.Field('no').V.N).V.Field('x')));
        v39.V.Put(ArcBinary('-',v42,v40.V.Deref.V.Field('pins').V.Item(v37.V.Deref.V.Field('no').V.N).V.Field('y')));
      end else
      if Matches(tmp43,Num(3),nil) then begin
        v38.V.Put(ArcBinary('-',v41,v40.V.Deref.V.Field('pins').V.Item(v37.V.Deref.V.Field('no').V.N).V.Field('x')));
        v39.V.Put(ArcBinary('+',v42,v40.V.Deref.V.Field('pins').V.Item(v37.V.Deref.V.Field('no').V.N).V.Field('y')));
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p44(const A: array of ICell): ICell; { PlacePin }
    var
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v50: ICell;
      v51: ICell;
      v52: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v45:=A[0].V.Clone;
      v46:=Scalar('INTEGER');
      v47:=Scalar('INTEGER');
      v48:=Scalar('INTEGER');
      v49:=Scalar('INTEGER');
      v50:=Scalar('INTEGER');
      v51:=H.NewValue('pedModel.signal');
      v52:=Scalar('BITSET');
      p36([v45,v47,v48]);
      v51.V.Put(v45.V.Deref.V.Field('sig'));
      Builtin('ASSERT',[ArcBinary('#',v51,Scalar('ADDRESS'))]);
      v47.V.Put(ArcBinary('+',v47,H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('VDefX')));
      v48.V.Put(ArcBinary('+',v48,H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('VDefY')));
      v49.V.Put(H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('VSize'));
      v50.V.Put(H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('DSize'));
      v52.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(1)));
      H.Call('pedCU.DeleteVias',[v51,v47,v48]);
      if H.Call('pedCU.InsertViasF',[v5,v51,v47,v48,v49,v50,v52]).V.Truth then begin
      end;
    end;
    function p53(const A: array of ICell): ICell; { StartChain }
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
    function p54(const A: array of ICell): ICell; { MoveChain }
    var
      v55: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v55:=H.NewValue('pedCU.range');
      if ArcUnary('NOT',H.Lookup('pedWindow.InChain')).V.Truth then begin
        Exit;
      end;
      H.Call('pedScreen.Cursor',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
      v55.V.Field('x1').V.Put(ArcBinary('+',H.Lookup('pedWindow.LastX'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('DefX')));
      v55.V.Field('y1').V.Put(ArcBinary('+',H.Lookup('pedWindow.LastY'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('DefY')));
      v55.V.Field('x2').V.Put(ArcBinary('+',H.Lookup('pedPbl.CursorX'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('DefX')));
      v55.V.Field('y2').V.Put(ArcBinary('+',H.Lookup('pedPbl.CursorY'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('DefY')));
      if v3.V.Truth then begin
        if ArcBinary('=',H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('Size'),Num(0)).V.Truth then begin
          p1([TextValue(#73#108#108#101#103#97#108#32#116#111#111#108#46)]);
          H.Lookup('pedWindow.InChain').V.Put(Bool(False));
          Exit;
        end;
        if H.Call('pedCU.InsertRange',[v5,H.Lookup('pedPbl.Signal'),v55,H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('Size'),H.Lookup('pedPbl.Layer'),H.Lookup('pedPbl.Fixed')]).V.Truth then begin
          p1([TextValue(#83#104#111#114#116#32#99#117#114#99#117#116#46)]);
          Exit;
        end;
      end
      else begin
        H.Call('pedCU.DeleteRange',[H.Lookup('pedPbl.Signal'),v55,H.Lookup('pedPbl.Layer')]);
      end;
      H.Lookup('pedWindow.LastX').V.Put(H.Lookup('pedPbl.CursorX'));
      H.Lookup('pedWindow.LastY').V.Put(H.Lookup('pedPbl.CursorY'));
    end;
    function p56(const A: array of ICell): ICell; { FinishChain }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v3.V.Truth then begin
        p54([]);
      end;
      H.Lookup('pedWindow.InChain').V.Put(Bool(False));
    end;
    function p57(const A: array of ICell): ICell; { PlaceVias }
    var
      v58: ICell;
      v59: ICell;
      v60: ICell;
      v61: ICell;
      v62: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v58:=Scalar('INTEGER');
      v59:=Scalar('INTEGER');
      v60:=Scalar('INTEGER');
      v61:=Scalar('INTEGER');
      v62:=Scalar('BITSET');
      if ArcUnary('NOT',H.Lookup('pedWindow.InChain')).V.Truth then begin
        Exit;
      end;
      p54([]);
      if Bool(ArcBinary('#',H.Lookup('pedWindow.LastX'),H.Lookup('pedPbl.CursorX')).V.Truth or ArcBinary('#',H.Lookup('pedWindow.LastY'),H.Lookup('pedPbl.CursorY')).V.Truth).V.Truth then begin
        Exit;
      end;
      v58.V.Put(ArcBinary('+',H.Lookup('pedWindow.LastX'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('VDefX')));
      v59.V.Put(ArcBinary('+',H.Lookup('pedWindow.LastY'),H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('VDefY')));
      v62.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(1)));
      if v3.V.Truth then begin
        if ArcBinary('=',H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('VSize'),Num(0)).V.Truth then begin
          p1([TextValue(#73#108#108#101#103#97#108#32#116#111#111#108#46)]);
          H.Lookup('pedWindow.InChain').V.Put(Bool(False));
          Exit;
        end;
        v60.V.Put(H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('VSize'));
        v61.V.Put(H.Lookup('pedTools.Tools').V.Item(v6.V.N).V.Field('DSize'));
        if H.Lookup('pedPbl.Fixed').V.Truth then begin
          if H.Call('pedCU.InsertViasF',[v5,H.Lookup('pedPbl.Signal'),v58,v59,v60,v61,v62]).V.Truth then begin
            p1([TextValue(#83#104#111#114#116#32#99#117#114#99#117#116#46)]);
            Exit;
          end;
        end
        else begin
          if H.Call('pedCU.InsertViasV',[v5,H.Lookup('pedPbl.Signal'),v58,v59,v60,v61,v62]).V.Truth then begin
            p1([TextValue(#83#104#111#114#116#32#99#117#114#99#117#116#46)]);
            Exit;
          end;
        end;
      end
      else begin
        H.Call('pedCU.DeleteVias',[H.Lookup('pedPbl.Signal'),v58,v59]);
      end;
      H.Lookup('pedPbl.Layer').V.Put(ArcBinary('-',Num(1),H.Lookup('pedPbl.Layer')));
    end;
    function p63(const A: array of ICell): ICell; { DeleteTrack }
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
    function p64(const A: array of ICell): ICell; { DeleteSignal }
    var
      v65: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v65:=Scalar('CHAR');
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
      v65.V.Put(H.Call('Terminal.Read',[]));
      if Bool(ArcBinary('#',v65,TextValue(#121)).V.Truth and ArcBinary('#',v65,TextValue(#89)).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('pedTopology.StartConductor',[H.Lookup('pedPbl.Signal')]);
      while ArcUnary('NOT',H.Lookup('pedTopology.Empty')).V.Truth do begin
        ExCheckpoint;
        H.Call('pedTopology.Del',[]);
        H.Call('pedTopology.NextConductor',[]);
      end;
    end;
    function p66(const A: array of ICell): ICell; { AskInt }
    var
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
      v73: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v67:=A[0].V.Clone;
      v68:=A[1];
      v69:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v70:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v71:=Scalar('CARDINAL');
      v72:=Scalar('CARDINAL');
      v73:=Scalar('CHAR');
      H.Call('Terminal.Write',[Character(13)]);
      H.Call('Terminal.ClearLine',[]);
      H.Call('Terminal.print',[TextValue(#37#115),v67]);
      H.Call('Image.image0',[v69,TextValue(#32#91#32#37#100#32#93#32),v68]);
      H.Call('Image.image0',[v70,TextValue(#37#100),v68]);
      H.Call('Edit.ReadString',[v69,v70]);
      v72.V.Put(Num(0));
      v71.V.Put(Num(0));
      while ArcBinary('=',v70.V.Item(v72.V.N),TextValue(#32)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v72]);
      end;
      if ArcBinary('=',v70.V.Item(v72.V.N),Character(0)).V.Truth then begin
        Exit;
      end;
      while Bool(ArcBinary('>=',v70.V.Item(v72.V.N),TextValue(#48)).V.Truth and ArcBinary('<=',v70.V.Item(v72.V.N),TextValue(#57)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v71.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v71,Num(10)),Builtin('ORD',[v70.V.Item(v72.V.N)])),Builtin('ORD',[TextValue(#48)])));
        Builtin('INC',[v72]);
      end;
      if ArcBinary('#',v70.V.Item(v72.V.N),Character(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#92#114#73#110#118#97#108#105#100#32#110#117#109#98#101#114#46)]);
        H.Call('Terminal.ClearLine',[]);
        v73.V.Put(H.Call('Terminal.Read',[]));
        Exit;
      end;
      v68.V.Put(v71);
    end;
    function p74(const A: array of ICell): ICell; { FindPin }
    var
      v75: ICell;
      v76: ICell;
      v77: ICell;
      v78: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
      tmp82: Integer;
      tmp83: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v75:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v76:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v77:=Scalar('INTEGER');
      v78:=Scalar('INTEGER');
      v79:=Scalar('CHAR');
      v80:=H.NewValue('pedModel.chip');
      v81:=H.NewValue('pedModel.string');
      H.Call('pedScreen.CloseWindow',[]);
      H.Call('Edit.ReadString',[TextValue(#67#104#105#112#32#110#97#109#101#32#38#32#112#105#110#32#110#111#58#32),v75]);
      H.Call('Terminal.print',[TextValue(#92#110)]);
      H.Call('Strings.GetWord',[v75,v81]);
      if ArcBinary('#',v81,TextValue('')).V.Truth then begin
        v78.V.Put(Num(0));
        tmp82 := ArcBinary('-',v5.V.Deref.V.Field('cno'),Num(1)).V.N;
        tmp83 := Num(1).V.N;
        while InLoop(v78,tmp82,tmp83) do begin
          ExCheckpoint;
          if ArcBinary('=',H.Call('pedModel.chip',[v5.V.Deref.V.Field('chps').V.Deref.V.Item(v78.V.N)]).V.Deref.V.Field('name'),v81).V.Truth then begin
            v80.V.Put(H.Call('pedModel.chip',[v5.V.Deref.V.Field('chps').V.Deref.V.Item(v78.V.N)]));
          end;
          Advance(v78,tmp83);
        end;
        if ArcBinary('#',v80,Scalar('ADDRESS')).V.Truth then begin
          H.Call('Strings.GetWord',[v75,v76]);
          if Bool(Bool(ArcBinary('>',H.Call('Image.PeekNum',[v76,Num(0),v77]),Num(0)).V.Truth and ArcBinary('>=',v77,Num(1)).V.Truth).V.Truth and ArcBinary('<=',v77,v80.V.Deref.V.Field('pno')).V.Truth).V.Truth then begin
            p36([Builtin('ADR',[v80.V.Deref.V.Field('pins').V.Item(ArcBinary('-',v77,Num(1)).V.N)]),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
            H.Lookup('pedScreen.WindowX').V.Put(H.Lookup('pedPbl.CursorX'));
            H.Lookup('pedScreen.WindowY').V.Put(H.Lookup('pedPbl.CursorY'));
          end
          else begin
            H.Call('Terminal.print',[TextValue(#73#110#118#97#108#105#100#32#112#105#110#32#110#111#58#32#37#115#59#32#112#114#101#115#32#97#110#121#32#107#101#121#46#46#46),v76]);
            v79.V.Put(H.Call('Terminal.Read',[]));
          end;
        end
        else begin
          H.Call('Terminal.print',[TextValue(#67#104#105#112#32#37#115#32#110#111#116#32#102#111#117#110#100#59#32#112#114#101#115#32#97#110#121#32#107#101#121#46#46#46),v81]);
          v79.V.Put(H.Call('Terminal.Read',[]));
        end;
      end;
      H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
    end;
    function p84(const A: array of ICell): ICell; { Help }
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
    function p85(const A: array of ICell): ICell; { DigitizeTracks }
    var
      v86: ICell;
      v87: ICell;
      v88: ICell;
      v89: ICell;
      tmp90: ICell;
      tmp91: ICell;
      tmp92: Integer;
      tmp93: Integer;
      tmp94: Integer;
      tmp95: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v86:=Scalar('CHAR');
      v87:=Scalar('CARDINAL');
      v88:=Scalar('CARDINAL');
      v89:=Scalar('CHAR');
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
        v89.V.Put(H.Call('pedWindow.Command',[]));
        tmp90 := v89.V.Clone;
        if Matches(tmp90,H.Lookup('Keyboard.insc'),nil) then begin
          if H.Lookup('pedWindow.InChain').V.Truth then begin
            p56([]);
          end;
          if ArcUnary('NOT',H.Lookup('pedWindow.InMacro')).V.Truth then begin
            p53([]);
          end;
        end else
        if Matches(tmp90,H.Lookup('Keyboard.delc'),nil) then begin
          if H.Lookup('pedWindow.InChain').V.Truth then begin
            p56([]);
          end;
          if ArcUnary('NOT',H.Lookup('pedWindow.InMacro')).V.Truth then begin
            p63([]);
          end;
        end else
        if Matches(tmp90,H.Lookup('Keyboard.insln'),nil) then begin
          if H.Lookup('pedWindow.InChain').V.Truth then begin
            p54([]);
            p57([]);
          end;
        end else
        begin
          if Bool(Bool(ArcBinary('>=',v89,Character(0)).V.Truth and ArcBinary('<=',v89,Character(126)).V.Truth).V.Truth or Bool(ArcBinary('>=',v89,Character(160)).V.Truth and ArcBinary('<=',v89,Character(255)).V.Truth).V.Truth).V.Truth then begin
            v86.V.Put(CastTo(Scalar('CHAR'),v89));
            tmp91 := v86.V.Clone;
            if Matches(tmp91,Character(13),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p54([]);
              end;
            end else
            if Matches(tmp91,Character(10),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p56([]);
              end;
            end else
            if Matches(tmp91,TextValue(#102),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p56([]);
              end;
              p9([]);
            end else
            if Matches(tmp91,TextValue(#113),nil) then begin
              p21([]);
            end else
            if Matches(tmp91,TextValue(#119),nil) then begin
              p16([]);
            end else
            if Matches(tmp91,TextValue(#114),nil) then begin
              p74([]);
            end else
            if Matches(tmp91,TextValue(#105),nil) then begin
              H.Call('pedMacro.InsertMacro',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),v5]);
            end else
            if Matches(tmp91,TextValue(#111),nil) then begin
              H.Call('pedMacro.InsertMetalMacro',[H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY'),v5]);
            end else
            if Matches(tmp91,TextValue(#100),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p56([]);
              end;
              H.Lookup('pedWindow.LastX').V.Put(H.Lookup('pedPbl.CursorX'));
              H.Lookup('pedWindow.LastY').V.Put(H.Lookup('pedPbl.CursorY'));
              H.Lookup('pedWindow.InMacro').V.Put(Bool(True));
            end else
            if Matches(tmp91,TextValue(#115),nil) then begin
              if H.Lookup('pedWindow.InMacro').V.Truth then begin
                H.Lookup('pedWindow.InMacro').V.Put(Bool(False));
                H.Call('pedMacro.DefineMacro',[v5,H.Lookup('pedWindow.LastX'),H.Lookup('pedWindow.LastY'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
              end;
            end else
            if Matches(tmp91,TextValue(#91),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p56([]);
              end;
              H.Lookup('pedWindow.LastX').V.Put(H.Lookup('pedPbl.CursorX'));
              H.Lookup('pedWindow.LastY').V.Put(H.Lookup('pedPbl.CursorY'));
              H.Lookup('pedWindow.InMacro').V.Put(Bool(True));
            end else
            if Matches(tmp91,TextValue(#93),nil) then begin
              if H.Lookup('pedWindow.InMacro').V.Truth then begin
                H.Lookup('pedWindow.InMacro').V.Put(Bool(False));
                H.Call('pedScreen.Text',[Num(1),TextValue(#68#101#108#101#116#101#32#97#108#108#32#99#111#110#100#117#99#116#111#114#115#32#105#110#32#98#111#120#63)]);
                v86.V.Put(H.Call('Terminal.Read',[]));
                if ArcBinary('=',v86,TextValue(#121)).V.Truth then begin
                  H.Call('pedMacro.DeleteBox',[v5,H.Lookup('pedWindow.LastX'),H.Lookup('pedWindow.LastY'),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
                end;
                H.Call('pedScreen.Text',[Num(1),TextValue('')]);
              end;
            end else
            if Matches(tmp91,TextValue(#110),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p56([]);
              end;
              H.Call('pedScreen.CloseWindow',[]);
              H.Call('Terminal.ClearLine',[]);
              H.Call('Edit.ReadString',[TextValue(#83#105#103#110#97#108#32#110#97#109#101#58#32),v8]);
              p11([]);
              H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
            end else
            if Matches(tmp91,TextValue(#112),nil) then begin
              if ArcBinary('=',H.Lookup('pedTools.Tools').V.Item(v7.V.N).V.Field('VSize'),Num(0)).V.Truth then begin
                p1([TextValue(#73#108#108#101#103#97#108#32#116#111#111#108#46)]);
              end
              else begin
                v87.V.Put(Num(0));
                tmp92 := ArcBinary('-',v5.V.Deref.V.Field('cno'),Num(1)).V.N;
                tmp93 := Num(1).V.N;
                while InLoop(v87,tmp92,tmp93) do begin
                  ExCheckpoint;
                  v88.V.Put(Num(0));
                  tmp94 := ArcBinary('-',v5.V.Deref.V.Field('chps').V.Deref.V.Item(v87.V.N).V.Deref.V.Field('pno'),Num(1)).V.N;
                  tmp95 := Num(1).V.N;
                  while InLoop(v88,tmp94,tmp95) do begin
                    ExCheckpoint;
                    p44([Builtin('ADR',[v5.V.Deref.V.Field('chps').V.Deref.V.Item(v87.V.N).V.Deref.V.Field('pins').V.Item(v88.V.N)])]);
                    Advance(v88,tmp95);
                  end;
                  Advance(v87,tmp93);
                end;
              end;
            end else
            if Matches(tmp91,TextValue(#116),nil) then begin
              H.Call('pedScreen.CloseWindow',[]);
              p66([TextValue(#84#111#111#108#32#102#111#114#32#116#114#101#99#107#115),v6]);
              p66([TextValue(#84#111#111#108#32#102#111#114#32#112#105#110#115),v7]);
              H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
            end else
            if Matches(tmp91,TextValue(#107),nil) then begin
              p64([]);
            end else
            if Matches(tmp91,TextValue(#101),nil) then begin
              if H.Lookup('pedWindow.InChain').V.Truth then begin
                p56([]);
              end;
              Exit;
            end else
            if Matches(tmp91,TextValue(#117),nil) then begin
              H.Lookup('pedPbl.Fixed').V.Put(ArcUnary('NOT',H.Lookup('pedPbl.Fixed')));
            end else
            if Matches(tmp91,TextValue(#104),nil) then begin
              H.Call('pedScreen.CloseWindow',[]);
              p84([]);
              v86.V.Put(H.Call('Terminal.Read',[]));
              H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedScreen.ScaleX'),H.Lookup('pedScreen.WindowX'),H.Lookup('pedScreen.WindowY')]);
            end else
            begin
            end;
          end;
        end;
      end;
    end;
    function p96(const A: array of ICell): ICell; { Editor }
    var
      v97: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v97:=A[0].V.Clone;
      if ArcBinary('=',v97,Scalar('ADDRESS')).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#78#111#32#109#111#100#101#108#32#102#111#114#32#101#100#105#116#46#92#110)]);
        Exit;
      end;
      v5.V.Put(v97);
      H.Call('pedScreen.OpenWindow',[v5,H.Lookup('pedWindow.Scales').V.Item(H.Lookup('pedWindow.Zoom').V.N),H.Lookup('pedPbl.CursorX'),H.Lookup('pedPbl.CursorY')]);
      p85([]);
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
    if Entry='FindName' then Exit(p11(Args));
    if Entry='ShowRange' then Exit(p16(Args));
    if Entry='Rename' then Exit(p21(Args));
    if Entry='PinLocation' then Exit(p36(Args));
    if Entry='PlacePin' then Exit(p44(Args));
    if Entry='StartChain' then Exit(p53(Args));
    if Entry='MoveChain' then Exit(p54(Args));
    if Entry='FinishChain' then Exit(p56(Args));
    if Entry='PlaceVias' then Exit(p57(Args));
    if Entry='DeleteTrack' then Exit(p63(Args));
    if Entry='DeleteSignal' then Exit(p64(Args));
    if Entry='AskInt' then Exit(p66(Args));
    if Entry='FindPin' then Exit(p74(Args));
    if Entry='Help' then Exit(p84(Args));
    if Entry='DigitizeTracks' then Exit(p85(Args));
    if Entry='Editor' then Exit(p96(Args));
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
  H.Require(['pedCU.DeleteRange']);
  H.Require(['pedCU.DeleteVias']);
  H.Require(['pedCU.FindSignal']);
  H.Require(['pedCU.InsertRange']);
  H.Require(['pedCU.InsertViasF']);
  H.Require(['pedCU.InsertViasV']);
  H.Require(['pedCU.range']);
  H.Require(['pedCU.segment']);
  H.Require(['pedCU.unpack']);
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
  H.Require(['pedTopology.Empty']);
  H.Require(['pedTopology.FindSignal']);
  H.Require(['pedTopology.Fixed']);
  H.Require(['pedTopology.InsertRange']);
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
