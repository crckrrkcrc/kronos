unit mxObj;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { mxObj }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v24: ICell;
    v25: ICell;
    v94: ICell;
    v135: ICell;
    v136: ICell;
    tmp237: ICell;
    tmp238: ICell;
    function p4(const A: array of ICell): ICell; { NewObj }
    var
      v5: ICell;
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v5:=A[0];
      v6:=A[1].V.Clone;
      H.Call('mxObj.STORAGE.NEW.coolSystem.NEW',[v5]);
      StoreValue(v5.V.Deref,v2);
      StoreValue(v5.V.Deref.V.Field('mode'),v6);
    end;
    function p7(const A: array of ICell): ICell; { NewType }
    var
      v8: ICell;
      v9: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v8:=A[0];
      v9:=A[1].V.Clone;
      H.Call('mxObj.STORAGE.NEW.coolSystem.NEW',[v8]);
      StoreValue(v8.V.Deref,v3);
      StoreValue(v8.V.Deref.V.Field('mode'),v9);
      StoreValue(v8.V.Deref.V.Field('next'),v1);
      v1.V.Put(v8);
    end;
    function p10(const A: array of ICell): ICell; { NewHeader }
    var
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v11:=A[0];
      H.Call('mxObj.STORAGE.NEW.coolSystem.NEW',[v11]);
      StoreValue(v11.V.Deref.V.Field('next'),Scalar('ADDRESS'));
      StoreValue(v11.V.Deref.V.Field('bound'),Scalar('ADDRESS'));
      StoreValue(v11.V.Deref.V.Field('self'),Scalar('ADDRESS'));
      StoreValue(v11.V.Deref.V.Field('locals'),Scalar('ADDRESS'));
      StoreValue(v11.V.Deref.V.Field('extno'),Num(0));
      StoreValue(v11.V.Deref.V.Field('ctime'),ArcUnary('-',Num(1)));
    end;
    function p12(const A: array of ICell): ICell; { RemType }
    var
      v13: ICell;
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v13:=A[0];
      v14:=H.NewValue('mxObj.TypePtr');
      if ArcBinary('=',v1,v13).V.Truth then begin
        v1.V.Put(v13.V.Deref.V.Field('next'));
      end
      else begin
        v14.V.Put(v1);
        Builtin('ASSERT',[ArcBinary('#',v14,Scalar('ADDRESS'))]);
        while ArcBinary('#',v14.V.Deref.V.Field('next'),v13).V.Truth do begin
          ExCheckpoint;
          v14.V.Put(v14.V.Deref.V.Field('next'));
          Builtin('ASSERT',[ArcBinary('#',v14,Scalar('ADDRESS'))]);
        end;
        StoreValue(v14.V.Deref.V.Field('next'),v13.V.Deref.V.Field('next'));
      end;
      H.Call('mxObj.STORAGE.DISPOSE.coolSystem.DISPOSE',[v13]);
    end;
    function p15(const A:array of ICell):ICell; forward;
    function p16(const A: array of ICell): ICell; { release_types }
    var
      v17: ICell;
      v18: ICell;
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v17:=A[0].V.Clone;
      v18:=H.NewValue('mxObj.TypePtr');
      v19:=H.NewValue('mxObj.TypePtr');
      v18.V.Put(v1);
      while ArcBinary('#',v18,v17).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v18.V.Deref.V.Field('mode'),H.Lookup('mxObj.rec')).V.Truth then begin
          p15([v18.V.Deref.V.Field('head').V.Deref.V.Field('locals')]);
          H.Call('mxObj.STORAGE.DISPOSE.coolSystem.DISPOSE',[v18.V.Deref.V.Field('head')]);
        end
        else
        if ArcBinary('IN',v18.V.Deref.V.Field('mode'),H.Lookup('mxObj.PROCs')).V.Truth then begin
          p15([v18.V.Deref.V.Field('plist')]);
        end;
        v19.V.Put(v18.V.Deref.V.Field('next'));
        H.Call('mxObj.STORAGE.DISPOSE.coolSystem.DISPOSE',[v18]);
        v18.V.Put(v19);
      end;
      v1.V.Put(v17);
    end;
    function p20(const A: array of ICell): ICell; { release_obj }
    var
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v21:=A[0].V.Clone;
      Builtin('ASSERT',[ArcBinary('#',v21,Scalar('ADDRESS'))]);
      if Bool(ArcBinary('=',v21.V.Deref.V.Field('mode'),H.Lookup('mxObj.modul')).V.Truth and ArcUnary('NOT',ArcBinary('IN',H.Lookup('mxObj.duplicate'),v21.V.Deref.V.Field('tags'))).V.Truth).V.Truth then begin
        p15([v21.V.Deref.V.Field('head').V.Deref.V.Field('locals')]);
        H.Call('mxObj.STORAGE.DISPOSE.coolSystem.DISPOSE',[v21.V.Deref.V.Field('head')]);
      end;
      if ArcBinary('#',v21.V.Deref.V.Field('mode'),H.Lookup('mxObj.param')).V.Truth then begin
        H.Call('mxObj.undoDcl',[v21]);
      end;
      H.Call('mxObj.STORAGE.DISPOSE.coolSystem.DISPOSE',[v21]);
    end;
    function p15(const A: array of ICell): ICell; { release_list }
    var
      v22: ICell;
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v22:=A[0].V.Clone;
      v23:=H.NewValue('mxObj.ObjPtr');
      while ArcBinary('#',v22,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        v23.V.Put(v22.V.Deref.V.Field('next'));
        p20([v22]);
        v22.V.Put(v23);
      end;
    end;
    function p26(const A: array of ICell): ICell; { ini_vis }
    var
      v27: ICell;
      tmp28: Integer;
      tmp29: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v27:=Scalar('INTEGER');
      v25.V.Put(Scalar('ADDRESS'));
      v27.V.Put(Num(0));
      tmp28 := Builtin('HIGH',[v24]).V.N;
      tmp29 := Num(1).V.N;
      while InLoop(v27,tmp28,tmp29) do begin
        ExCheckpoint;
        v24.V.Item(v27.V.N).V.Put(Scalar('ADDRESS'));
        Advance(v27,tmp29);
      end;
    end;
    function p30(const A: array of ICell): ICell; { flush }
    var
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v31:=A[0].V.Clone;
      StoreValue(v31.V.Deref.V.Field('mode'),H.Lookup('mxObj.inv'));
      StoreValue(v31.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
    end;
    function p32(const A: array of ICell): ICell; { Vis? }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v33:=A[0].V.Clone;
      v34:=A[1];
      v35:=H.NewValue('mxObj.ObjPtr');
      v36:=H.NewValue('mxObj.header_ptr');
      v36.V.Put(v25);
      repeat
        ExCheckpoint;
        v35.V.Put(v24.V.Item(v33.V.N));
        while ArcBinary('#',v35,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',v35.V.Deref.V.Field('host'),v36).V.Truth then begin
            if ArcBinary('IN',H.Lookup('mxObj.undefined'),v35.V.Deref.V.Field('tags')).V.Truth then begin
              H.Call('mxScan.err_id',[Num(17),v33]);
              p30([v35]);
            end;
            v34.V.Put(v35);
            Exit(Bool(True).V.Clone);
          end;
          v35.V.Put(v35.V.Deref.V.Field('sake'));
        end;
        if ArcBinary('=',v36.V.Deref.V.Field('self').V.Deref.V.Field('mode'),H.Lookup('mxObj.modul')).V.Truth then begin
          v35.V.Put(v24.V.Item(v33.V.N));
          v36.V.Put(H.Lookup('mxObj.SuperProc').V.Deref.V.Field('head'));
          while ArcBinary('#',v35,Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            if Bool(ArcBinary('=',v35.V.Deref.V.Field('host'),v36).V.Truth and ArcBinary('IN',H.Lookup('mxObj.penetrate'),v35.V.Deref.V.Field('tags')).V.Truth).V.Truth then begin
              if ArcBinary('IN',H.Lookup('mxObj.undefined'),v35.V.Deref.V.Field('tags')).V.Truth then begin
                H.Call('mxScan.err_id',[Num(17),v33]);
                p30([v35]);
              end;
              v34.V.Put(v35);
              Exit(Bool(True).V.Clone);
            end;
            v35.V.Put(v35.V.Deref.V.Field('sake'));
          end;
          v34.V.Put(H.Lookup('mxObj.Ilg'));
          Exit(Bool(False).V.Clone);
        end
        else begin
          v36.V.Put(v36.V.Deref.V.Field('next'));
        end;
      until ArcBinary('=',v36,Scalar('ADDRESS')).V.Truth;
      v34.V.Put(H.Lookup('mxObj.Ilg'));
      Exit(Bool(False).V.Clone);
    end;
    function p37(const A: array of ICell): ICell; { Vis }
    var
      v38: ICell;
      v39: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v38:=A[0].V.Clone;
      v39:=H.NewValue('mxObj.ObjPtr');
      if ArcUnary('NOT',p32([v38,v39])).V.Truth then begin
        p4([v39,H.Lookup('mxObj.inv')]);
        StoreValue(v39.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
        H.Call('mxObj.Dcl',[v38,v39]);
        H.Call('mxScan.err_id',[Num(14),v38]);
      end;
      Exit(v39.V.Clone);
    end;
    function p40(const A: array of ICell): ICell; { VisInScope? }
    var
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v41:=A[0].V.Clone;
      v42:=A[1].V.Clone;
      v43:=A[2];
      v44:=H.NewValue('mxObj.ObjPtr');
      v44.V.Put(v24.V.Item(v42.V.N));
      while ArcBinary('#',v44,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v44.V.Deref.V.Field('host'),v41).V.Truth then begin
          if ArcBinary('IN',H.Lookup('mxObj.undefined'),v44.V.Deref.V.Field('tags')).V.Truth then begin
            H.Call('mxScan.err_id',[Num(17),v42]);
            p30([v44]);
          end;
          v43.V.Put(v44);
          Exit(Bool(True).V.Clone);
        end;
        v44.V.Put(v44.V.Deref.V.Field('sake'));
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p45(const A: array of ICell): ICell; { VisInScope }
    var
      v46: ICell;
      v47: ICell;
      v48: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v46:=A[0].V.Clone;
      v47:=A[1].V.Clone;
      v48:=H.NewValue('mxObj.ObjPtr');
      if ArcUnary('NOT',p40([v46,v47,v48])).V.Truth then begin
        p4([v48,H.Lookup('mxObj.inv')]);
        StoreValue(v48.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
        H.Call('mxObj.DclInScope',[v46,v47,v48]);
        H.Call('mxScan.err_id',[Num(14),v47]);
      end;
      Exit(v48.V.Clone);
    end;
    function p49(const A: array of ICell): ICell; { VisOut }
    var
      v50: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v50:=A[0].V.Clone;
      v51:=H.NewValue('mxObj.ObjPtr');
      v52:=H.NewValue('mxObj.header_ptr');
      v53:=Scalar('BOOLEAN');
      v52.V.Put(v25);
      v25.V.Put(v25.V.Deref.V.Field('next'));
      v53.V.Put(p32([v50,v51]));
      v25.V.Put(v52);
      if ArcUnary('NOT',v53).V.Truth then begin
        H.Call('mxScan.err_id',[Num(14),v50]);
        Exit(H.Lookup('mxObj.Ilg').V.Clone);
      end;
      Exit(v51.V.Clone);
    end;
    function p54(const A: array of ICell): ICell; { Dcl }
    var
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v55:=A[0].V.Clone;
      v56:=A[1].V.Clone;
      v57:=H.NewValue('mxObj.ObjPtr');
      v58:=H.NewValue('mxObj.ObjPtr');
      if p32([v55,v57]).V.Truth then begin
        if ArcBinary('=',v57.V.Deref.V.Field('host'),v25).V.Truth then begin
          H.Call('mxScan.err_id',[Num(15),v55]);
          Exit;
        end;
      end;
      StoreValue(v56.V.Deref.V.Field('id'),v55);
      StoreValue(v56.V.Deref.V.Field('host'),v25);
      StoreValue(v56.V.Deref.V.Field('next'),v25.V.Deref.V.Field('locals'));
      StoreValue(v25.V.Deref.V.Field('locals'),v56);
      StoreValue(v56.V.Deref.V.Field('sake'),v24.V.Item(v55.V.N));
      v24.V.Item(v55.V.N).V.Put(v56);
    end;
    function p59(const A: array of ICell): ICell; { DclInScope }
    var
      v60: ICell;
      v61: ICell;
      v62: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v60:=A[0].V.Clone;
      v61:=A[1].V.Clone;
      v62:=A[2].V.Clone;
      if p40([v60,v61,v62]).V.Truth then begin
        H.Call('mxScan.err_id',[Num(15),v61]);
        Exit;
      end;
      StoreValue(v62.V.Deref.V.Field('id'),v61);
      StoreValue(v62.V.Deref.V.Field('sake'),v24.V.Item(v61.V.N));
      v24.V.Item(v61.V.N).V.Put(v62);
      StoreValue(v62.V.Deref.V.Field('host'),v60);
      StoreValue(v62.V.Deref.V.Field('next'),v60.V.Deref.V.Field('locals'));
      StoreValue(v60.V.Deref.V.Field('locals'),v62);
    end;
    function p63(const A: array of ICell): ICell; { undoDcl }
    var
      v64: ICell;
      v65: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v64:=A[0].V.Clone;
      v65:=H.NewValue('mxObj.ObjPtr');
      if ArcBinary('=',v24.V.Item(v64.V.Deref.V.Field('id').V.N),v64).V.Truth then begin
        StoreValue(v24.V.Item(v64.V.Deref.V.Field('id').V.N),v64.V.Deref.V.Field('sake'));
        Exit;
      end;
      v65.V.Put(v24.V.Item(v64.V.Deref.V.Field('id').V.N));
      if ArcBinary('#',v65,Scalar('ADDRESS')).V.Truth then begin
        while ArcBinary('#',v65.V.Deref.V.Field('sake'),Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',v64,v65.V.Deref.V.Field('sake')).V.Truth then begin
            StoreValue(v65.V.Deref.V.Field('sake'),v64.V.Deref.V.Field('sake'));
            Exit;
          end;
          v65.V.Put(v65.V.Deref.V.Field('sake'));
        end;
      end;
      Builtin('ASSERT',[ArcBinary('=',v64.V.Deref.V.Field('id'),H.Lookup('mxScan.DmId'))]);
    end;
    function p66(const A: array of ICell): ICell; { locals }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v25.V.Deref.V.Field('locals').V.Clone);
    end;
    function p67(const A: array of ICell): ICell; { EnterBlock }
    var
      v68: ICell;
      v69: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v68:=A[0].V.Clone;
      v69:=H.NewValue('mxObj.header_ptr');
      Builtin('ASSERT',[ArcBinary('IN',v68.V.Deref.V.Field('mode'),AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.inv'),nil),H.Lookup('mxObj.proc'),nil),H.Lookup('mxObj.modul'),nil))]);
      p10([v69]);
      StoreValue(v69.V.Deref.V.Field('self'),v68);
      StoreValue(v69.V.Deref.V.Field('bound'),v1);
      StoreValue(v69.V.Deref.V.Field('next'),v25);
      v25.V.Put(v69);
      StoreValue(v68.V.Deref.V.Field('head'),v69);
      H.Lookup('mxObj.CurBlock').V.Put(v68);
    end;
    function p70(const A: array of ICell): ICell; { ExitProc }
    var
      v71: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v71:=H.NewValue('mxObj.header_ptr');
      Builtin('ASSERT',[ArcBinary('IN',H.Lookup('mxObj.CurBlock').V.Deref.V.Field('mode'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.proc'),nil),H.Lookup('mxObj.inv'),nil))]);
      v71.V.Put(v25);
      v25.V.Put(v25.V.Deref.V.Field('next'));
      if ArcBinary('#',v25,Scalar('ADDRESS')).V.Truth then begin
        H.Lookup('mxObj.CurBlock').V.Put(v25.V.Deref.V.Field('self'));
      end
      else begin
        H.Lookup('mxObj.CurBlock').V.Put(H.Lookup('mxObj.Ilg'));
      end;
      p15([v71.V.Deref.V.Field('locals')]);
      p16([v71.V.Deref.V.Field('bound')]);
      H.Call('mxObj.STORAGE.DISPOSE.coolSystem.DISPOSE',[v71]);
    end;
    function p72(const A: array of ICell): ICell; { ExitModule }
    var
      v73: ICell;
      v74: ICell;
      v75: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
      function p76(const A: array of ICell): ICell; { export }
      var
        v77: ICell;
        v78: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v77:=A[0].V.Clone;
        v78:=H.NewValue('mxObj.ObjPtr');
        Builtin('EXCL',[v77.V.Deref.V.Field('tags'),H.Lookup('mxObj.exported')]);
        StoreValue(v77.V.Deref.V.Field('next'),v74);
        v74.V.Put(v77);
        if v75.V.Truth then begin
          if p32([v77.V.Deref.V.Field('id'),v78]).V.Truth then begin
            v73.V.Invoke([v78,v77]);
          end
          else begin
            p4([v78,v77.V.Deref.V.Field('mode')]);
            StoreValue(v78.V.Deref,v77.V.Deref);
            p54([v77.V.Deref.V.Field('id'),v78]);
            Builtin('INCL',[v78.V.Deref.V.Field('tags'),H.Lookup('mxObj.duplicate')]);
          end;
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v73:=A[0].V.Clone;
      v74:=H.NewValue('mxObj.ObjPtr');
      v75:=Scalar('BOOLEAN');
      v79:=H.NewValue('mxObj.ObjPtr');
      v80:=H.NewValue('mxObj.ObjPtr');
      v81:=H.NewValue('mxObj.header_ptr');
      Builtin('ASSERT',[ArcBinary('IN',H.Lookup('mxObj.CurBlock').V.Deref.V.Field('mode'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.modul'),nil),H.Lookup('mxObj.inv'),nil))]);
      v81.V.Put(v25);
      v25.V.Put(v25.V.Deref.V.Field('next'));
      Builtin('ASSERT',[ArcBinary('#',v25,Scalar('ADDRESS'))]);
      H.Lookup('mxObj.CurBlock').V.Put(v25.V.Deref.V.Field('self'));
      v79.V.Put(v81.V.Deref.V.Field('locals'));
      v74.V.Put(Scalar('ADDRESS'));
      v75.V.Put(ArcUnary('NOT',ArcBinary('IN',H.Lookup('mxObj.qualified'),v81.V.Deref.V.Field('self').V.Deref.V.Field('tags'))));
      while ArcBinary('#',v79,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        v80.V.Put(v79.V.Deref.V.Field('next'));
        if ArcBinary('IN',H.Lookup('mxObj.exported'),v79.V.Deref.V.Field('tags')).V.Truth then begin
          p76([v79]);
        end
        else begin
          p20([v79]);
        end;
        v79.V.Put(v80);
      end;
      StoreValue(v81.V.Deref.V.Field('locals'),v74);
    end;
    function p82(const A: array of ICell): ICell; { Import }
    var
      v83: ICell;
      v84: ICell;
      v85: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v83:=A[0].V.Clone;
      v84:=A[1].V.Clone;
      v85:=H.NewValue('mxObj.ObjPtr');
      p4([v85,v83.V.Deref.V.Field('mode')]);
      StoreValue(v85.V.Deref,v83.V.Deref);
      p54([v84,v85]);
      Builtin('INCL',[v85.V.Deref.V.Field('tags'),H.Lookup('mxObj.duplicate')]);
      if Bool(ArcBinary('=',v83.V.Deref.V.Field('mode'),H.Lookup('mxObj.typ')).V.Truth and ArcBinary('=',v83.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.enum')).V.Truth).V.Truth then begin
        v85.V.Put(v83.V.Deref.V.Field('type').V.Deref.V.Field('list'));
        while ArcBinary('#',v85,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          p82([v85,v85.V.Deref.V.Field('id')]);
          v85.V.Put(v85.V.Deref.V.Field('list'));
        end;
      end;
    end;
    function p86(const A: array of ICell): ICell; { FromImport }
    var
      v87: ICell;
      v88: ICell;
      v89: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v87:=A[0].V.Clone;
      v88:=A[1].V.Clone;
      v89:=H.NewValue('mxObj.ObjPtr');
      if p40([v87.V.Deref.V.Field('head'),v88,v89]).V.Truth then begin
        p82([v89,v89.V.Deref.V.Field('id')]);
      end
      else begin
        p4([v89,H.Lookup('mxObj.inv')]);
        StoreValue(v89.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
        H.Call('mxScan.err_id',[Num(14),v88]);
      end;
    end;
    function p90(const A: array of ICell): ICell; { Export }
    var
      v91: ICell;
      v92: ICell;
      v93: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v91:=A[0].V.Clone;
      v92:=H.NewValue('mxObj.ObjPtr');
      v93:=H.NewValue('mxObj.ObjPtr');
      if ArcUnary('NOT',p32([v91,v92])).V.Truth then begin
        H.Call('mxScan.err_id',[Num(14),v91]);
        Exit;
      end;
      Builtin('INCL',[v92.V.Deref.V.Field('tags'),H.Lookup('mxObj.exported')]);
      if Bool(ArcBinary('=',v92.V.Deref.V.Field('mode'),H.Lookup('mxObj.typ')).V.Truth and ArcBinary('=',v92.V.Deref.V.Field('type').V.Deref.V.Field('mode'),H.Lookup('mxObj.enum')).V.Truth).V.Truth then begin
        v93.V.Put(v92.V.Deref.V.Field('type').V.Deref.V.Field('list'));
        while ArcBinary('#',v93,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          Builtin('INCL',[v93.V.Deref.V.Field('tags'),H.Lookup('mxObj.exported')]);
          v93.V.Put(v93.V.Deref.V.Field('list'));
        end;
      end;
    end;
    function p95(const A: array of ICell): ICell; { lookupModule }
    var
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v99: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v96:=A[0].V.Clone;
      v97:=A[1];
      v98:=H.NewValue('mxObj.header_ptr');
      v99:=H.NewValue('mxObj.header_ptr');
      if p40([H.Lookup('mxObj.SuperProc').V.Deref.V.Field('head'),v96,v97]).V.Truth then begin
        if ArcBinary('#',v97.V.Deref.V.Field('mode'),H.Lookup('mxObj.modul')).V.Truth then begin
          H.Call('mxScan.Fault',[Num(42),TextValue('')]);
          v97.V.Put(H.Lookup('mxObj.Ilg'));
        end;
        Exit;
      end;
      p10([v99]);
      p4([v97,H.Lookup('mxObj.modul')]);
      StoreValue(v97.V.Deref.V.Field('head'),v99);
      StoreValue(v97.V.Deref.V.Field('addr'),Num(0));
      StoreValue(v99.V.Deref.V.Field('self'),v97);
      StoreValue(v99.V.Deref.V.Field('extno'),H.Lookup('mxObj.extNo'));
      Builtin('INC',[H.Lookup('mxObj.extNo')]);
      v98.V.Put(v94);
      if ArcBinary('=',v98,Scalar('ADDRESS')).V.Truth then begin
        v94.V.Put(v99);
      end
      else begin
        while ArcBinary('#',v98.V.Deref.V.Field('next'),Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          v98.V.Put(v98.V.Deref.V.Field('next'));
        end;
        StoreValue(v98.V.Deref.V.Field('next'),v99);
      end;
      p59([H.Lookup('mxObj.SuperProc').V.Deref.V.Field('head'),v96,v97]);
    end;
    function p100(const A: array of ICell): ICell; { iterModules }
    var
      v101: ICell;
      v102: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v101:=A[0].V.Clone;
      v102:=H.NewValue('mxObj.header_ptr');
      v102.V.Put(v94);
      while ArcBinary('#',v102,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        v101.V.Invoke([v102.V.Deref.V.Field('self')]);
        v102.V.Put(v102.V.Deref.V.Field('next'));
      end;
    end;
    function p103(const A: array of ICell): ICell; { ini_externals }
    begin
      Result:=nil;
      CheckCount(A,0);
      v94.V.Put(Scalar('ADDRESS'));
      H.Lookup('mxObj.extNo').V.Put(Num(1));
    end;
    function p104(const A: array of ICell): ICell; { chkType }
    var
      v105: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v105:=A[0].V.Clone;
      if ArcUnary('NOT',ArcBinary('IN',v105.V.Deref.V.Field('mode'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.inv'),nil),H.Lookup('mxObj.typ'),nil))).V.Truth then begin
        H.Call('mxScan.err_id',[Num(19),v105.V.Deref.V.Field('id')]);
        StoreValue(v105.V.Deref.V.Field('mode'),H.Lookup('mxObj.inv'));
        StoreValue(v105.V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
      end;
    end;
    function p106(const A: array of ICell): ICell; { Scalar? }
    var
      v107: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v107:=A[0].V.Clone;
      Exit(ArcBinary('IN',v107.V.Deref.V.Field('mode'),H.Lookup('mxObj.ScalarTypes')).V.Clone);
    end;
    function p108(const A: array of ICell): ICell; { chkScalar }
    var
      v109: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v109:=A[0];
      if ArcUnary('NOT',ArcBinary('IN',v109.V.Deref.V.Field('mode'),H.Lookup('mxObj.ScalarTypes'))).V.Truth then begin
        H.Call('mxScan.err',[Num(22)]);
        v109.V.Put(H.Lookup('mxObj.Any'));
      end;
    end;
    function p110(const A: array of ICell): ICell; { Simple? }
    var
      v111: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v111:=A[0].V.Clone;
      Exit(ArcBinary('IN',v111.V.Deref.V.Field('mode'),H.Lookup('mxObj.SimpleTypes')).V.Clone);
    end;
    function p112(const A: array of ICell): ICell; { chkSimple }
    var
      v113: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v113:=A[0];
      if ArcUnary('NOT',ArcBinary('IN',v113.V.Deref.V.Field('mode'),H.Lookup('mxObj.SimpleTypes'))).V.Truth then begin
        H.Call('mxScan.err',[Num(24)]);
        v113.V.Put(H.Lookup('mxObj.Any'));
      end;
    end;
    function p114(const A: array of ICell): ICell; { LoHi }
    var
      v115: ICell;
      v116: ICell;
      v117: ICell;
      tmp118: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v115:=A[0].V.Clone;
      v116:=A[1];
      v117:=A[2];
      tmp118 := v115.V.Deref.V.Field('mode').V.Clone;
      if Matches(tmp118,H.Lookup('mxObj.invtype'),nil) then begin
        v116.V.Put(Num(0));
        v117.V.Put(Num(0));
      end else
      if Matches(tmp118,H.Lookup('mxObj.int'),nil) or Matches(tmp118,H.Lookup('mxObj.word'),nil) then begin
        v116.V.Put(Builtin('MIN',[Scalar('INTEGER')]));
        v117.V.Put(Builtin('MAX',[Scalar('INTEGER')]));
      end else
      if Matches(tmp118,H.Lookup('mxObj.addr'),nil) then begin
        v116.V.Put(Num(0));
        v117.V.Put(Builtin('MAX',[Scalar('INTEGER')]));
      end else
      if Matches(tmp118,H.Lookup('mxObj.char'),nil) then begin
        v116.V.Put(Num(0));
        v117.V.Put(Num(255));
      end else
      if Matches(tmp118,H.Lookup('mxObj.bool'),nil) then begin
        v116.V.Put(Num(0));
        v117.V.Put(Num(1));
      end else
      if Matches(tmp118,H.Lookup('mxObj.enum'),nil) then begin
        v116.V.Put(Num(0));
        v117.V.Put(ArcBinary('-',v115.V.Deref.V.Field('size'),Num(1)));
      end else
      if Matches(tmp118,H.Lookup('mxObj.rang'),nil) then begin
        v116.V.Put(v115.V.Deref.V.Field('min'));
        v117.V.Put(v115.V.Deref.V.Field('size'));
      end else
      begin
        H.Call('mxScan.err',[Num(22)]);
        v116.V.Put(Num(0));
        v117.V.Put(Num(0));
      end;
    end;
    function p119(const A: array of ICell): ICell; { tsize }
    var
      v120: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v120:=A[0].V.Clone;
      if ArcBinary('IN',v120.V.Deref.V.Field('mode'),H.Lookup('mxObj.SimpleTypes')).V.Truth then begin
        Exit(Num(1).V.Clone);
      end
      else
      if ArcBinary('IN',v120.V.Deref.V.Field('mode'),AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.arr'),nil),H.Lookup('mxObj.rec'),nil),H.Lookup('mxObj.dynarr'),nil)).V.Truth then begin
        Exit(v120.V.Deref.V.Field('size').V.Clone);
      end
      else begin
        Builtin('ASSERT',[Bool(False),ArcBinary('+',Num(256),Builtin('ORD',[v120.V.Deref.V.Field('mode')]))]);
      end;
    end;
    function p121(const A: array of ICell): ICell; { Char? }
    var
      v122: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v122:=A[0].V.Clone;
      if ArcBinary('=',v122.V.Deref.V.Field('mode'),H.Lookup('mxObj.rang')).V.Truth then begin
        v122.V.Put(v122.V.Deref.V.Field('base'));
      end;
      Exit(ArcBinary('=',v122.V.Deref.V.Field('mode'),H.Lookup('mxObj.char')).V.Clone);
    end;
    function p123(const A: array of ICell): ICell; { set_hidden }
    var
      v124: ICell;
      v125: ICell;
      function p126(const A: array of ICell): ICell; { scan_obj_list }
      var
        v127: ICell;
        v128: ICell;
        v129: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v127:=A[0].V.Clone;
        v128:=A[1].V.Clone;
        v129:=A[2].V.Clone;
        while ArcBinary('#',v127,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',v127.V.Deref.V.Field('mode'),H.Lookup('mxObj.modul')).V.Truth then begin
            p126([v127.V.Deref.V.Field('head').V.Deref.V.Field('locals'),v128,v129]);
          end
          else
          if Bool(ArcBinary('IN',v127.V.Deref.V.Field('mode'),AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.vari'),nil),H.Lookup('mxObj.field'),nil),H.Lookup('mxObj.typ'),nil),H.Lookup('mxObj.param'),nil)).V.Truth and ArcBinary('=',v127.V.Deref.V.Field('type'),v128).V.Truth).V.Truth then begin
            StoreValue(v127.V.Deref.V.Field('type'),v129);
          end;
          v127.V.Put(v127.V.Deref.V.Field('next'));
        end;
      end;
      function p130(const A: array of ICell): ICell; { scan_type_list }
      var
        v131: ICell;
        v132: ICell;
        v133: ICell;
        tmp134: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v131:=A[0].V.Clone;
        v132:=A[1].V.Clone;
        v133:=H.NewValue('mxObj.TypePtr');
        v133.V.Put(v1);
        while ArcBinary('#',v133,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          tmp134 := v133.V.Deref.V.Field('mode').V.Clone;
          if Matches(tmp134,H.Lookup('mxObj.functype'),nil) then begin
            p126([v133.V.Deref.V.Field('plist'),v131,v132]);
            if ArcBinary('=',v133.V.Deref.V.Field('base'),v131).V.Truth then begin
              StoreValue(v133.V.Deref.V.Field('base'),v132);
            end;
          end else
          if Matches(tmp134,H.Lookup('mxObj.proctype'),nil) then begin
            p126([v133.V.Deref.V.Field('plist'),v131,v132]);
          end else
          if Matches(tmp134,H.Lookup('mxObj.arr'),nil) then begin
            if ArcBinary('=',v133.V.Deref.V.Field('base'),v131).V.Truth then begin
              StoreValue(v133.V.Deref.V.Field('base'),v132);
            end;
            if ArcBinary('=',v133.V.Deref.V.Field('inx'),v131).V.Truth then begin
              StoreValue(v133.V.Deref.V.Field('inx'),v132);
            end;
          end else
          if Matches(tmp134,H.Lookup('mxObj.rec'),nil) then begin
            p126([v133.V.Deref.V.Field('head').V.Deref.V.Field('locals'),v131,v132]);
          end else
          if Matches(tmp134,H.Lookup('mxObj.ptr'),nil) or Matches(tmp134,H.Lookup('mxObj.settype'),nil) or Matches(tmp134,H.Lookup('mxObj.farr'),nil) or Matches(tmp134,H.Lookup('mxObj.dynarr'),nil) then begin
            if ArcBinary('=',v133.V.Deref.V.Field('base'),v131).V.Truth then begin
              StoreValue(v133.V.Deref.V.Field('base'),v132);
            end;
          end else
          begin
          end;
          v133.V.Put(v133.V.Deref.V.Field('next'));
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v124:=A[0].V.Clone;
      v125:=A[1].V.Clone;
      if Bool(ArcUnary('NOT',p110([v125])).V.Truth or p121([v125]).V.Truth).V.Truth then begin
        H.Call('mxScan.err',[Num(59)]);
        Exit;
      end;
      p130([v124,v125]);
      p126([v25.V.Deref.V.Field('locals'),v124,v125]);
    end;
    function p137(const A: array of ICell): ICell; { MakeArr }
    var
      v138: ICell;
      v139: ICell;
      v140: ICell;
      v141: ICell;
      v142: ICell;
      v143: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v138:=A[0].V.Clone;
      v139:=A[1].V.Clone;
      v140:=Scalar('INTEGER');
      v141:=Scalar('INTEGER');
      v142:=Scalar('INTEGER');
      v143:=H.NewValue('mxObj.TypePtr');
      p108([v138]);
      if ArcBinary('IN',v138.V.Deref.V.Field('mode'),AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.addr'),nil),H.Lookup('mxObj.word'),nil),H.Lookup('mxObj.int'),nil)).V.Truth then begin
        H.Call('mxScan.err',[Num(23)]);
        Exit(H.Lookup('mxObj.Any').V.Clone);
      end;
      p114([v138,v140,v141]);
      v142.V.Put(ArcBinary('+',ArcBinary('-',v141,v140),Num(1)));
      if p121([v139]).V.Truth then begin
        if ArcBinary('>',v142,ArcBinary('*',v135,Num(4))).V.Truth then begin
          H.Call('mxScan.err',[Num(60)]);
          Exit(H.Lookup('mxObj.Any').V.Clone);
        end;
        v142.V.Put(ArcBinary('DIV',ArcBinary('+',v142,Num(3)),Num(4)));
      end
      else
      if ArcBinary('>',v142,ArcBinary('DIV',v135,p119([v139]))).V.Truth then begin
        H.Call('mxScan.err',[Num(60)]);
        Exit(H.Lookup('mxObj.Any').V.Clone);
      end
      else begin
        v142.V.Put(ArcBinary('*',v142,p119([v139])));
      end;
      p7([v143,H.Lookup('mxObj.arr')]);
      StoreValue(v143.V.Deref.V.Field('base'),v139);
      StoreValue(v143.V.Deref.V.Field('inx'),v138);
      StoreValue(v143.V.Deref.V.Field('size'),v142);
      Exit(v143.V.Clone);
    end;
    function p144(const A: array of ICell): ICell; { MakeSet }
    var
      v145: ICell;
      v146: ICell;
      v147: ICell;
      v148: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v145:=A[0].V.Clone;
      v146:=Scalar('INTEGER');
      v147:=Scalar('INTEGER');
      v148:=H.NewValue('mxObj.TypePtr');
      p108([v145]);
      p114([v145,v146,v147]);
      if Bool(ArcBinary('<',v146,Num(0)).V.Truth or ArcBinary('>=',v147,v136).V.Truth).V.Truth then begin
        H.Call('mxScan.err',[Num(23)]);
        Exit(H.Lookup('mxObj.Any').V.Clone);
      end;
      p7([v148,H.Lookup('mxObj.settype')]);
      StoreValue(v148.V.Deref.V.Field('base'),v145);
      Exit(v148.V.Clone);
    end;
    function p149(const A: array of ICell): ICell; { MakeFlx }
    var
      v150: ICell;
      v151: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v150:=A[0].V.Clone;
      v151:=H.NewValue('mxObj.TypePtr');
      p7([v151,H.Lookup('mxObj.farr')]);
      StoreValue(v151.V.Deref.V.Field('base'),v150);
      Exit(v151.V.Clone);
    end;
    function p152(const A: array of ICell): ICell; { MakePtr }
    var
      v153: ICell;
      v154: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v153:=A[0].V.Clone;
      v154:=H.NewValue('mxObj.TypePtr');
      p7([v154,H.Lookup('mxObj.ptr')]);
      StoreValue(v154.V.Deref.V.Field('base'),v153);
      StoreValue(v154.V.Deref.V.Field('tid'),ArcUnary('-',Num(1)));
      Exit(v154.V.Clone);
    end;
    function p155(const A: array of ICell): ICell; { MakeFwdPtr }
    var
      v156: ICell;
      v157: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v156:=A[0].V.Clone;
      v157:=H.NewValue('mxObj.TypePtr');
      p7([v157,H.Lookup('mxObj.ptr')]);
      StoreValue(v157.V.Deref.V.Field('base'),Scalar('ADDRESS'));
      StoreValue(v157.V.Deref.V.Field('tid'),v156);
      Exit(v157.V.Clone);
    end;
    function p158(const A: array of ICell): ICell; { MakeRange }
    var
      v159: ICell;
      v160: ICell;
      v161: ICell;
      v162: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v159:=A[0].V.Clone;
      v160:=A[1].V.Clone;
      v161:=A[2].V.Clone;
      v162:=H.NewValue('mxObj.TypePtr');
      p108([v159]);
      if ArcBinary('>',v160,v161).V.Truth then begin
        v160.V.Put(Num(0));
        v161.V.Put(Num(0));
        H.Call('mxScan.err',[Num(9)]);
      end;
      p7([v162,H.Lookup('mxObj.rang')]);
      if ArcBinary('=',v159.V.Deref.V.Field('mode'),H.Lookup('mxObj.rang')).V.Truth then begin
        StoreValue(v162.V.Deref.V.Field('base'),v159.V.Deref.V.Field('base'));
      end
      else begin
        StoreValue(v162.V.Deref.V.Field('base'),v159);
      end;
      StoreValue(v162.V.Deref.V.Field('min'),v160);
      StoreValue(v162.V.Deref.V.Field('size'),v161);
      Exit(v162.V.Clone);
    end;
    function p163(const A: array of ICell): ICell; { MakeHidden }
    var
      v164: ICell;
      v165: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v164:=A[0].V.Clone;
      v165:=H.NewValue('mxObj.TypePtr');
      Builtin('ASSERT',[ArcBinary('=',v164,Num(1))]);
      p7([v165,H.Lookup('mxObj.hidden')]);
      StoreValue(v165.V.Deref.V.Field('size'),Num(1));
      Exit(v165.V.Clone);
    end;
    function p166(const A: array of ICell): ICell; { MakeEnum }
    var
      v167: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v167:=H.NewValue('mxObj.TypePtr');
      p7([v167,H.Lookup('mxObj.enum')]);
      StoreValue(v167.V.Deref.V.Field('size'),Num(0));
      StoreValue(v167.V.Deref.V.Field('list'),Scalar('ADDRESS'));
      Exit(v167.V.Clone);
    end;
    function p168(const A: array of ICell): ICell; { AppEnum }
    var
      v169: ICell;
      v170: ICell;
      v171: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v169:=A[0].V.Clone;
      v170:=A[1].V.Clone;
      v171:=H.NewValue('mxObj.ObjPtr');
      p4([v171,H.Lookup('mxObj.econs')]);
      StoreValue(v171.V.Deref.V.Field('type'),v169);
      StoreValue(v171.V.Deref.V.Field('addr'),v170);
      Builtin('INC',[v169.V.Deref.V.Field('size')]);
      StoreValue(v171.V.Deref.V.Field('list'),Scalar('ADDRESS'));
      Exit(v171.V.Clone);
    end;
    function p172(const A: array of ICell): ICell; { MakeRec }
    var
      v173: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v173:=H.NewValue('mxObj.TypePtr');
      p7([v173,H.Lookup('mxObj.rec')]);
      StoreValue(v173.V.Deref.V.Field('size'),Num(0));
      p10([v173.V.Deref.V.Field('head')]);
      Exit(v173.V.Clone);
    end;
    function p174(const A: array of ICell): ICell; { AppField }
    var
      v175: ICell;
      v176: ICell;
      v177: ICell;
      v178: ICell;
      v179: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v175:=A[0].V.Clone;
      v176:=A[1].V.Clone;
      v177:=A[2].V.Clone;
      v178:=A[3].V.Clone;
      v179:=H.NewValue('mxObj.ObjPtr');
      p4([v179,H.Lookup('mxObj.field')]);
      StoreValue(v179.V.Deref.V.Field('type'),v177);
      StoreValue(v179.V.Deref.V.Field('addr'),v178);
      Builtin('INC',[v178,p119([v177])]);
      if ArcBinary('<',v175.V.Deref.V.Field('size'),v178).V.Truth then begin
        StoreValue(v175.V.Deref.V.Field('size'),v178);
      end;
      p59([v175.V.Deref.V.Field('head'),v176,v179]);
    end;
    function p180(const A: array of ICell): ICell; { MakeDynArr }
    var
      v181: ICell;
      v182: ICell;
      v183: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v181:=A[0].V.Clone;
      v182:=A[1].V.Clone;
      v183:=H.NewValue('mxObj.TypePtr');
      Builtin('ASSERT',[ArcBinary('=',v182,Num(1))]);
      p7([v183,H.Lookup('mxObj.dynarr')]);
      StoreValue(v183.V.Deref.V.Field('base'),v181);
      StoreValue(v183.V.Deref.V.Field('size'),ArcBinary('+',v182,Num(1)));
      StoreValue(v183.V.Deref.V.Field('desc'),p172([]));
      p174([v183.V.Deref.V.Field('desc'),H.Call('mxScan.str_id',[TextValue(#65#68#82)]),H.Lookup('mxObj.addrp'),Num(0)]);
      p174([v183.V.Deref.V.Field('desc'),H.Call('mxScan.str_id',[TextValue(#72#73#71#72)]),H.Lookup('mxObj.intp'),Num(1)]);
      Exit(v183.V.Clone);
    end;
    function p184(const A: array of ICell): ICell; { MakeProcType }
    var
      v185: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v185:=H.NewValue('mxObj.TypePtr');
      p7([v185,H.Lookup('mxObj.invtype')]);
      StoreValue(v185.V.Deref.V.Field('base'),Scalar('ADDRESS'));
      StoreValue(v185.V.Deref.V.Field('plist'),Scalar('ADDRESS'));
      Exit(v185.V.Clone);
    end;
    function p186(const A: array of ICell): ICell; { AppParm }
    var
      v187: ICell;
      v188: ICell;
      v189: ICell;
      v190: ICell;
      v191: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v187:=A[0].V.Clone;
      v188:=A[1].V.Clone;
      v189:=A[2].V.Clone;
      v190:=A[3].V.Clone;
      v191:=H.NewValue('mxObj.ObjPtr');
      p4([v191,H.Lookup('mxObj.param')]);
      StoreValue(v191.V.Deref.V.Field('tags'),v190);
      StoreValue(v191.V.Deref.V.Field('type'),v189);
      StoreValue(v191.V.Deref.V.Field('id'),v188);
      StoreValue(v191.V.Deref.V.Field('next'),v187.V.Deref.V.Field('plist'));
      StoreValue(v187.V.Deref.V.Field('plist'),v191);
      Exit(v191.V.Clone);
    end;
    function p192(const A: array of ICell): ICell; { inverse }
    var
      v193: ICell;
      v194: ICell;
      v195: ICell;
      v196: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v193:=A[0].V.Clone;
      v194:=H.NewValue('mxObj.ObjPtr');
      v195:=H.NewValue('mxObj.ObjPtr');
      v196:=H.NewValue('mxObj.ObjPtr');
      v195.V.Put(v193.V.Deref.V.Field('plist'));
      if ArcBinary('=',v195,Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      v194.V.Put(Scalar('ADDRESS'));
      v196.V.Put(v195.V.Deref.V.Field('next'));
      while ArcBinary('#',v196,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        StoreValue(v195.V.Deref.V.Field('next'),v194);
        v194.V.Put(v195);
        v195.V.Put(v196);
        v196.V.Put(v195.V.Deref.V.Field('next'));
      end;
      StoreValue(v195.V.Deref.V.Field('next'),v194);
      StoreValue(v193.V.Deref.V.Field('plist'),v195);
    end;
    function p197(const A: array of ICell): ICell; { ProcType }
    var
      v198: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v198:=A[0].V.Clone;
      p192([v198]);
      StoreValue(v198.V.Deref.V.Field('mode'),H.Lookup('mxObj.proctype'));
    end;
    function p199(const A: array of ICell): ICell; { FuncType }
    var
      v200: ICell;
      v201: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v200:=A[0].V.Clone;
      v201:=A[1].V.Clone;
      p192([v200]);
      StoreValue(v200.V.Deref.V.Field('base'),v201);
      StoreValue(v200.V.Deref.V.Field('mode'),H.Lookup('mxObj.functype'));
    end;
    function p202(const A: array of ICell): ICell; { TypeCmp0 }
    var
      v203: ICell;
      v204: ICell;
      v205: ICell;
      v206: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v203:=A[0];
      v204:=A[1];
      v205:=H.NewValue('mxObj.TypeMode');
      v206:=H.NewValue('mxObj.TypeMode');
      Builtin('ASSERT',[Bool(ArcBinary('#',v203,Scalar('ADDRESS')).V.Truth and ArcBinary('#',v204,Scalar('ADDRESS')).V.Truth)]);
      if ArcBinary('=',v203.V.Deref.V.Field('mode'),H.Lookup('mxObj.rang')).V.Truth then begin
        v203.V.Put(v203.V.Deref.V.Field('base'));
      end;
      if ArcBinary('=',v204.V.Deref.V.Field('mode'),H.Lookup('mxObj.rang')).V.Truth then begin
        v204.V.Put(v204.V.Deref.V.Field('base'));
      end;
      v205.V.Put(v203.V.Deref.V.Field('mode'));
      v206.V.Put(v204.V.Deref.V.Field('mode'));
      if Bool(Bool(ArcBinary('=',v203,v204).V.Truth or ArcBinary('=',v205,H.Lookup('mxObj.invtype')).V.Truth).V.Truth or ArcBinary('=',v206,H.Lookup('mxObj.invtype')).V.Truth).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(Bool(ArcBinary('=',v205,H.Lookup('mxObj.addr')).V.Truth and ArcBinary('IN',v206,AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.int'),nil),H.Lookup('mxObj.ptr'),nil)).V.Truth).V.Truth or Bool(ArcBinary('=',v206,H.Lookup('mxObj.addr')).V.Truth and ArcBinary('IN',v205,AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.int'),nil),H.Lookup('mxObj.ptr'),nil)).V.Truth).V.Truth).V.Clone);
    end;
    function p207(const A: array of ICell): ICell; { TypeCmp }
    var
      v208: ICell;
      v209: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v208:=A[0].V.Clone;
      v209:=A[1].V.Clone;
      if Bool(ArcBinary('=',v208,v209).V.Truth or p202([v208,v209]).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('mxScan.err',[Num(21)]);
    end;
    function p210(const A: array of ICell): ICell; { ProcCmp? }
    var
      v211: ICell;
      v212: ICell;
      v217: ICell;
      v218: ICell;
      v219: ICell;
      v220: ICell;
      function p213(const A: array of ICell): ICell; { GeneralCmp }
      var
        v214: ICell;
        v215: ICell;
        v216: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v214:=A[0].V.Clone;
        v215:=A[1].V.Clone;
        v216:=A[2];
        v216.V.Put(Num(0));
        if ArcBinary('=',v214,v215).V.Truth then begin
        end
        else
        if ArcBinary('IN',v214.V.Deref.V.Field('mode'),H.Lookup('mxObj.PROCs')).V.Truth then begin
          v216.V.Put(p210([v214,v215]));
        end
        else
        if ArcBinary('=',v214,H.Lookup('mxObj.wordp')).V.Truth then begin
          p112([v215]);
        end
        else
        if ArcBinary('=',v215,H.Lookup('mxObj.wordp')).V.Truth then begin
          p112([v214]);
        end
        else
        if ArcUnary('NOT',p202([v214,v215])).V.Truth then begin
          v216.V.Put(Num(21));
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v211:=A[0].V.Clone;
      v212:=A[1].V.Clone;
      v217:=AddRange(AddRange(Scalar('BITSET'),H.Lookup('mxObj.varpar'),nil),H.Lookup('mxObj.seqpar'),nil);
      v218:=H.NewValue('mxObj.ObjPtr');
      v219:=H.NewValue('mxObj.ObjPtr');
      v220:=Scalar('INTEGER');
      if Bool(ArcBinary('#',v211.V.Deref.V.Field('mode'),v212.V.Deref.V.Field('mode')).V.Truth or ArcUnary('NOT',ArcBinary('IN',v211.V.Deref.V.Field('mode'),H.Lookup('mxObj.PROCs'))).V.Truth).V.Truth then begin
        Exit(Num(21).V.Clone);
      end
      else
      if ArcBinary('=',v211.V.Deref.V.Field('mode'),H.Lookup('mxObj.functype')).V.Truth then begin
        p213([v211.V.Deref.V.Field('base'),v212.V.Deref.V.Field('base'),v220]);
        if ArcBinary('#',v220,Num(0)).V.Truth then begin
          Exit(v220.V.Clone);
        end;
      end;
      v218.V.Put(v211.V.Deref.V.Field('plist'));
      v219.V.Put(v212.V.Deref.V.Field('plist'));
      while Bool(ArcBinary('#',v218,Scalar('ADDRESS')).V.Truth and ArcBinary('#',v219,Scalar('ADDRESS')).V.Truth).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('#',ArcBinary('*',v218.V.Deref.V.Field('tags'),v217),ArcBinary('*',v219.V.Deref.V.Field('tags'),v217)).V.Truth then begin
          Exit(Num(21).V.Clone);
        end;
        v211.V.Put(v218.V.Deref.V.Field('type'));
        v212.V.Put(v219.V.Deref.V.Field('type'));
        if ArcBinary('=',v211.V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
          if ArcBinary('=',v212.V.Deref.V.Field('mode'),H.Lookup('mxObj.farr')).V.Truth then begin
            v211.V.Put(v211.V.Deref.V.Field('base'));
            v212.V.Put(v212.V.Deref.V.Field('base'));
            p213([v211,v212,v220]);
            if ArcBinary('#',v220,Num(0)).V.Truth then begin
              Exit(v220.V.Clone);
            end;
          end
          else begin
            Exit(Num(21).V.Clone);
          end;
        end
        else begin
          p213([v211,v212,v220]);
          if ArcBinary('#',v220,Num(0)).V.Truth then begin
            Exit(v220.V.Clone);
          end;
        end;
        if ArcBinary('#',v218.V.Deref.V.Field('addr'),v219.V.Deref.V.Field('addr')).V.Truth then begin
          Exit(Num(74).V.Clone);
        end;
        v218.V.Put(v218.V.Deref.V.Field('next'));
        v219.V.Put(v219.V.Deref.V.Field('next'));
      end;
      if ArcBinary('#',v218,v219).V.Truth then begin
        Exit(Num(49).V.Clone);
      end;
      Exit(Num(0).V.Clone);
    end;
    function p221(const A: array of ICell): ICell; { ProcCmp }
    var
      v222: ICell;
      v223: ICell;
      v224: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v222:=A[0].V.Clone;
      v223:=A[1].V.Clone;
      v224:=Scalar('INTEGER');
      v224.V.Put(p210([v222,v223]));
      if ArcBinary('#',v224,Num(0)).V.Truth then begin
        H.Call('mxScan.err',[v224]);
      end;
    end;
    function p225(const A: array of ICell): ICell; { BaseCmp }
    var
      v226: ICell;
      v227: ICell;
      v228: ICell;
      v229: ICell;
      v230: ICell;
      v231: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v226:=A[0].V.Clone;
      v227:=A[1].V.Clone;
      v228:=Scalar('INTEGER');
      v229:=Scalar('INTEGER');
      v230:=Scalar('INTEGER');
      v231:=Scalar('INTEGER');
      if Bool(ArcBinary('=',v226.V.Deref.V.Field('mode'),H.Lookup('mxObj.rang')).V.Truth or ArcBinary('=',v227.V.Deref.V.Field('mode'),H.Lookup('mxObj.rang')).V.Truth).V.Truth then begin
        p114([v226,v228,v229]);
        p114([v227,v230,v231]);
        if Bool(ArcBinary('<',v230,v228).V.Truth or ArcBinary('>',v231,v229).V.Truth).V.Truth then begin
          H.Call('mxScan.err',[Num(21)]);
        end;
      end
      else begin
        p207([v226,v227]);
      end;
    end;
    function p232(const A: array of ICell): ICell; { AsgCmp }
    var
      v233: ICell;
      v234: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v233:=A[0].V.Clone;
      v234:=A[1].V.Clone;
      if Bool(ArcBinary('=',v233,v234).V.Truth or p202([v233,v234]).V.Truth).V.Truth then begin
      end
      else
      if ArcBinary('=',v233.V.Deref.V.Field('mode'),H.Lookup('mxObj.word')).V.Truth then begin
        p112([v234]);
      end
      else
      if ArcBinary('=',v234.V.Deref.V.Field('mode'),H.Lookup('mxObj.word')).V.Truth then begin
        p112([v233]);
      end
      else
      if ArcBinary('IN',v233.V.Deref.V.Field('mode'),H.Lookup('mxObj.PROCs')).V.Truth then begin
        p221([v233,v234]);
      end
      else
      if Bool(ArcBinary('IN',v233.V.Deref.V.Field('mode'),H.Lookup('mxObj.ARRs')).V.Truth and ArcBinary('IN',v234.V.Deref.V.Field('mode'),H.Lookup('mxObj.ARRs')).V.Truth).V.Truth then begin
        if Bool(ArcBinary('IN',v233.V.Deref.V.Field('mode'),H.Lookup('mxObj.DYNs')).V.Truth or ArcBinary('IN',v234.V.Deref.V.Field('mode'),H.Lookup('mxObj.DYNs')).V.Truth).V.Truth then begin
          p225([v233.V.Deref.V.Field('base'),v234.V.Deref.V.Field('base')]);
        end
        else
        if Bool(Bool(p121([v233.V.Deref.V.Field('base')]).V.Truth and p121([v234.V.Deref.V.Field('base')]).V.Truth).V.Truth and ArcBinary('>=',p119([v233]),p119([v234])).V.Truth).V.Truth then begin
          p225([v233.V.Deref.V.Field('base'),v234.V.Deref.V.Field('base')]);
        end
        else begin
          H.Call('mxScan.err',[Num(21)]);
        end;
      end
      else begin
        H.Call('mxScan.err',[Num(21)]);
      end;
    end;
    function p235(const A: array of ICell): ICell; { Ini }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('mxObj.STORAGE.NEW.coolSystem.NEW',[v24,H.Lookup('mxScan.noIdents')]);
      v1.V.Put(Scalar('ADDRESS'));
      p26([]);
      p103([]);
      p4([H.Lookup('mxObj.SuperProc'),H.Lookup('mxObj.proc')]);
      StoreValue(H.Lookup('mxObj.SuperProc').V.Deref.V.Field('type'),Scalar('ADDRESS'));
      StoreValue(H.Lookup('mxObj.SuperProc').V.Deref.V.Field('addr'),Num(0));
      p67([H.Lookup('mxObj.SuperProc')]);
      p7([H.Lookup('mxObj.Any'),H.Lookup('mxObj.invtype')]);
      StoreValue(H.Lookup('mxObj.Any').V.Deref.V.Field('base'),H.Lookup('mxObj.Any'));
      p4([H.Lookup('mxObj.Ilg'),H.Lookup('mxObj.inv')]);
      StoreValue(H.Lookup('mxObj.Ilg').V.Deref.V.Field('type'),H.Lookup('mxObj.Any'));
    end;
    function p236(const A: array of ICell): ICell; { Exi }
    begin
      Result:=nil;
      CheckCount(A,0);
      p70([]);
      H.Call('mxObj.STORAGE.DISPOSE.coolSystem.DISPOSE',[H.Lookup('mxObj.SuperProc')]);
      H.Call('mxObj.STORAGE.DISPOSE.coolSystem.DISPOSE',[H.Lookup('mxObj.Ilg')]);
      H.Call('mxObj.STORAGE.DISPOSE.coolSystem.DISPOSE',[v24]);
    end;
  begin
    Result:=nil;
    v1:=H.NewValue('mxObj.TypePtr');
    v2:=H.NewValue('mxObj.Obj');
    v3:=H.NewValue('mxObj.TypeVal');
    v24:=ArcVector(Num(0),Num(-1),H.NewValue('mxObj.ObjPtr'));
    v25:=H.NewValue('mxObj.header_ptr');
    v94:=H.NewValue('mxObj.header_ptr');
    v135:=Num(16777216);
    v136:=Num(32);
    tmp237:=v2;
    ArcField(H,[tmp237],'mode','mxObj.mode').V.Put(ArcField(H,[tmp237],'inv','mxObj.inv'));
    ArcField(H,[tmp237],'id','mxObj.id').V.Put(H.Lookup('mxScan.DmId'));
    ArcField(H,[tmp237],'tags','mxObj.tags').V.Put(Scalar('BITSET'));
    ArcField(H,[tmp237],'sake','mxObj.sake').V.Put(Scalar('ADDRESS'));
    ArcField(H,[tmp237],'next','mxObj.next').V.Put(Scalar('ADDRESS'));
    ArcField(H,[tmp237],'host','mxObj.host').V.Put(Scalar('ADDRESS'));
    ArcField(H,[tmp237],'scope','mxObj.scope').V.Put(Num(0));
    ArcField(H,[tmp237],'addr','mxObj.addr').V.Put(Num(0));
    ArcField(H,[tmp237],'head','mxObj.head').V.Put(Scalar('ADDRESS'));
    tmp238:=v3;
    ArcField(H,[tmp238],'mode','mxObj.mode').V.Put(ArcField(H,[tmp238],'invtype','mxObj.invtype'));
    ArcField(H,[tmp238],'obj','mxObj.obj').V.Put(Scalar('ADDRESS'));
    ArcField(H,[tmp238],'ref','mxObj.ref').V.Put(ArcUnary('-',Num(1)));
    ArcField(H,[tmp238],'size','mxObj.size').V.Put(Num(1));
    ArcField(H,[tmp238],'next','mxObj.next').V.Put(Scalar('ADDRESS'));
    ArcField(H,[tmp238],'base','mxObj.base').V.Put(Scalar('ADDRESS'));
    ArcField(H,[tmp238],'head','mxObj.head').V.Put(Scalar('ADDRESS'));
    if Entry='NewObj' then Exit(p4(Args));
    if Entry='NewType' then Exit(p7(Args));
    if Entry='NewHeader' then Exit(p10(Args));
    if Entry='RemType' then Exit(p12(Args));
    if Entry='release_list' then Exit(p15(Args));
    if Entry='release_types' then Exit(p16(Args));
    if Entry='release_obj' then Exit(p20(Args));
    if Entry='ini_vis' then Exit(p26(Args));
    if Entry='flush' then Exit(p30(Args));
    if Entry='Vis?' then Exit(p32(Args));
    if Entry='Vis' then Exit(p37(Args));
    if Entry='VisInScope?' then Exit(p40(Args));
    if Entry='VisInScope' then Exit(p45(Args));
    if Entry='VisOut' then Exit(p49(Args));
    if Entry='Dcl' then Exit(p54(Args));
    if Entry='DclInScope' then Exit(p59(Args));
    if Entry='undoDcl' then Exit(p63(Args));
    if Entry='locals' then Exit(p66(Args));
    if Entry='EnterBlock' then Exit(p67(Args));
    if Entry='ExitProc' then Exit(p70(Args));
    if Entry='ExitModule' then Exit(p72(Args));
    if Entry='Import' then Exit(p82(Args));
    if Entry='FromImport' then Exit(p86(Args));
    if Entry='Export' then Exit(p90(Args));
    if Entry='lookupModule' then Exit(p95(Args));
    if Entry='iterModules' then Exit(p100(Args));
    if Entry='ini_externals' then Exit(p103(Args));
    if Entry='chkType' then Exit(p104(Args));
    if Entry='Scalar?' then Exit(p106(Args));
    if Entry='chkScalar' then Exit(p108(Args));
    if Entry='Simple?' then Exit(p110(Args));
    if Entry='chkSimple' then Exit(p112(Args));
    if Entry='LoHi' then Exit(p114(Args));
    if Entry='tsize' then Exit(p119(Args));
    if Entry='Char?' then Exit(p121(Args));
    if Entry='set_hidden' then Exit(p123(Args));
    if Entry='MakeArr' then Exit(p137(Args));
    if Entry='MakeSet' then Exit(p144(Args));
    if Entry='MakeFlx' then Exit(p149(Args));
    if Entry='MakePtr' then Exit(p152(Args));
    if Entry='MakeFwdPtr' then Exit(p155(Args));
    if Entry='MakeRange' then Exit(p158(Args));
    if Entry='MakeHidden' then Exit(p163(Args));
    if Entry='MakeEnum' then Exit(p166(Args));
    if Entry='AppEnum' then Exit(p168(Args));
    if Entry='MakeRec' then Exit(p172(Args));
    if Entry='AppField' then Exit(p174(Args));
    if Entry='MakeDynArr' then Exit(p180(Args));
    if Entry='MakeProcType' then Exit(p184(Args));
    if Entry='AppParm' then Exit(p186(Args));
    if Entry='inverse' then Exit(p192(Args));
    if Entry='ProcType' then Exit(p197(Args));
    if Entry='FuncType' then Exit(p199(Args));
    if Entry='TypeCmp0' then Exit(p202(Args));
    if Entry='TypeCmp' then Exit(p207(Args));
    if Entry='ProcCmp?' then Exit(p210(Args));
    if Entry='ProcCmp' then Exit(p221(Args));
    if Entry='BaseCmp' then Exit(p225(Args));
    if Entry='AsgCmp' then Exit(p232(Args));
    if Entry='Ini' then Exit(p235(Args));
    if Entry='Exi' then Exit(p236(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['mxObj.ARRs']);
  H.Require(['mxObj.Any']);
  H.Require(['mxObj.Conflict']);
  H.Require(['mxObj.CurBlock']);
  H.Require(['mxObj.DYNs']);
  H.Require(['mxObj.Dcl']);
  H.Require(['mxObj.DclInScope']);
  H.Require(['mxObj.Ilg']);
  H.Require(['mxObj.Mode']);
  H.Require(['mxObj.Obj']);
  H.Require(['mxObj.ObjPtr']);
  H.Require(['mxObj.PROCs']);
  H.Require(['mxObj.STORAGE.DISPOSE.coolSystem.DISPOSE']);
  H.Require(['mxObj.STORAGE.NEW.coolSystem.NEW']);
  H.Require(['mxObj.ScalarTypes']);
  H.Require(['mxObj.SimpleTypes']);
  H.Require(['mxObj.SuperProc']);
  H.Require(['mxObj.TypeMode']);
  H.Require(['mxObj.TypePtr']);
  H.Require(['mxObj.TypeVal']);
  H.Require(['mxObj.addr']);
  H.Require(['mxObj.addrp']);
  H.Require(['mxObj.arr']);
  H.Require(['mxObj.bool']);
  H.Require(['mxObj.char']);
  H.Require(['mxObj.duplicate']);
  H.Require(['mxObj.dynarr']);
  H.Require(['mxObj.econs']);
  H.Require(['mxObj.enum']);
  H.Require(['mxObj.exported']);
  H.Require(['mxObj.extNo']);
  H.Require(['mxObj.farr']);
  H.Require(['mxObj.field']);
  H.Require(['mxObj.functype']);
  H.Require(['mxObj.header_ptr']);
  H.Require(['mxObj.hidden']);
  H.Require(['mxObj.int']);
  H.Require(['mxObj.intp']);
  H.Require(['mxObj.inv']);
  H.Require(['mxObj.invtype']);
  H.Require(['mxObj.iterProc']);
  H.Require(['mxObj.modul']);
  H.Require(['mxObj.param']);
  H.Require(['mxObj.penetrate']);
  H.Require(['mxObj.proc']);
  H.Require(['mxObj.proctype']);
  H.Require(['mxObj.ptr']);
  H.Require(['mxObj.qualified']);
  H.Require(['mxObj.rang']);
  H.Require(['mxObj.rec']);
  H.Require(['mxObj.seqpar']);
  H.Require(['mxObj.settype']);
  H.Require(['mxObj.typ']);
  H.Require(['mxObj.undefined']);
  H.Require(['mxObj.undoDcl']);
  H.Require(['mxObj.vari']);
  H.Require(['mxObj.varpar']);
  H.Require(['mxObj.word']);
  H.Require(['mxObj.wordp']);
  H.Require(['mxScan.DmId']);
  H.Require(['mxScan.Fault']);
  H.Require(['mxScan.err']);
  H.Require(['mxScan.err_id']);
  H.Require(['mxScan.noIdents']);
  H.Require(['mxScan.str_id']);
  Result:=Main([]);
end;
end.
