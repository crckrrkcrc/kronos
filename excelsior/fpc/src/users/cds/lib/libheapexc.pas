unit libheapexc;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { libHeap }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    function p4(const A: array of ICell): ICell; { adr }
    var
      v5: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v5:=A[0].V.Clone;
      Result:=H.Call('libHeap.CODE.adr.5704ea52d0',A);
    end;
    function p6(const A: array of ICell): ICell; { move }
    var
      v7: ICell;
      v8: ICell;
      v9: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v7:=A[0].V.Clone;
      v8:=A[1].V.Clone;
      v9:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p10(const A: array of ICell): ICell; { fail }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('libCrash.raise',[TextValue(#77#101#109#111#114#121#32#111#118#101#114#102#108#111#119#46)]);
    end;
    function p11(const A: array of ICell): ICell; { show_mem }
    var
      v12: ICell;
      v13: ICell;
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v12:=A[0].V.Clone;
      v13:=A[1].V.Clone;
      v14:=Scalar('ADDRESS');
      H.Call('osKernel.acquire',[v2]);
      if ArcBinary('#',v12,Scalar('ADDRESS')).V.Truth then begin
        v14.V.Put(v12);
        repeat
          ExCheckpoint;
          v13.V.Invoke([p4([v14]),v14.V.Deref.V.Field('sz')]);
          v14.V.Put(v14.V.Deref.V.Field('fwd'));
        until ArcBinary('=',v14,v12).V.Truth;
      end;
      H.Call('osKernel.release',[v2]);
    end;
    function p15(const A: array of ICell): ICell; { Dealloc_seg }
    var
      v16: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v16:=A[0].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',v16.V.Deref.V.Field('mag'),v1)]);
      Builtin('ASSERT',[ArcBinary('=',v16.V.Deref.V.Field('tag').V.Deref.V.Deref.V.Field('mag'),v1)]);
      if ArcBinary('=',v16.V.Deref.V.Field('tag').V.Deref,v16).V.Truth then begin
        StoreValue(v16.V.Deref.V.Field('tag').V.Deref,v16.V.Deref.V.Field('fwd'));
      end;
      if ArcBinary('=',v16.V.Deref.V.Field('tag').V.Deref,v16).V.Truth then begin
        StoreValue(v16.V.Deref.V.Field('tag').V.Deref,Scalar('ADDRESS'));
      end
      else begin
        StoreValue(v16.V.Deref.V.Field('fwd').V.Deref.V.Field('bck'),v16.V.Deref.V.Field('bck'));
        StoreValue(v16.V.Deref.V.Field('bck').V.Deref.V.Field('fwd'),v16.V.Deref.V.Field('fwd'));
      end;
      StoreValue(v16.V.Deref.V.Field('mag'),Num(0));
      H.Call('Heap.deallocate',[v16,ArcBinary('+',v16.V.Deref.V.Field('sz'),Builtin('SIZE',[v16.V.Deref]))]);
    end;
    function p17(const A: array of ICell): ICell; { Alloc_tg }
    var
      v18: ICell;
      v19: ICell;
      v20: ICell;
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v18:=A[0];
      v19:=A[1];
      v20:=A[2].V.Clone;
      v21:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('>',v20,Num(0))]);
      H.Call('Heap.allocate',[v21,ArcBinary('+',v20,Builtin('SIZE',[v21.V.Deref]))]);
      if ArcBinary('=',v21,Scalar('ADDRESS')).V.Truth then begin
        v19.V.Put(Scalar('ADDRESS'));
        Exit;
      end;
      StoreValue(v21.V.Deref.V.Field('mag'),v1);
      StoreValue(v21.V.Deref.V.Field('sz'),v20);
      StoreValue(v21.V.Deref.V.Field('tag'),Builtin('ADR',[v18]));
      if ArcBinary('=',v18,Scalar('ADDRESS')).V.Truth then begin
        v18.V.Put(v21);
        StoreValue(v21.V.Deref.V.Field('fwd'),v21);
        StoreValue(v21.V.Deref.V.Field('bck'),v21);
      end
      else begin
        Builtin('ASSERT',[ArcBinary('=',v18.V.Deref.V.Field('mag'),v1)]);
        StoreValue(v21.V.Deref.V.Field('fwd'),v18);
        StoreValue(v21.V.Deref.V.Field('bck'),v18.V.Deref.V.Field('bck'));
        StoreValue(v21.V.Deref.V.Field('fwd').V.Deref.V.Field('bck'),v21);
        StoreValue(v21.V.Deref.V.Field('bck').V.Deref.V.Field('fwd'),v21);
      end;
      v19.V.Put(p4([v21]));
    end;
    function p22(const A: array of ICell): ICell; { alloc_tag }
    var
      v23: ICell;
      v24: ICell;
      v25: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v23:=A[0];
      v24:=A[1].V.Clone;
      v25:=A[2];
      if ArcBinary('=',v24,Num(0)).V.Truth then begin
        v23.V.Put(Scalar('ADDRESS'));
        Exit;
      end;
      H.Call('osKernel.acquire',[v2]);
      p17([v25,v23,v24]);
      H.Call('osKernel.release',[v2]);
    end;
    function p26(const A: array of ICell): ICell; { ALLOCATE }
    var
      v27: ICell;
      v28: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v27:=A[0];
      v28:=A[1].V.Clone;
      if ArcBinary('=',v28,Num(0)).V.Truth then begin
        v27.V.Put(Scalar('ADDRESS'));
        Exit;
      end;
      H.Call('osKernel.acquire',[v2]);
      p17([v3,v27,v28]);
      H.Call('osKernel.release',[v2]);
      if ArcBinary('=',v27,Scalar('ADDRESS')).V.Truth then begin
        p10([]);
      end;
    end;
    function p29(const A: array of ICell): ICell; { allocate }
    var
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v30:=A[0];
      v31:=A[1].V.Clone;
      if ArcBinary('=',v31,Num(0)).V.Truth then begin
        v30.V.Put(Scalar('ADDRESS'));
        Exit;
      end;
      H.Call('osKernel.acquire',[v2]);
      p17([v3,v30,v31]);
      H.Call('osKernel.release',[v2]);
    end;
    function p32(const A: array of ICell): ICell; { dealloc_tag }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v33:=A[0];
      v34:=A[1].V.Clone;
      v35:=A[2];
      v36:=Scalar('ADDRESS');
      if ArcBinary('=',v33,Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      H.Call('osKernel.acquire',[v2]);
      v36.V.Put(ArcBinary('-',v33,Builtin('SIZE',[ArcRecord(['mag','sz','tag','fwd','bck'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS')])])));
      v33.V.Put(Scalar('ADDRESS'));
      Builtin('ASSERT',[ArcBinary('=',v34,v36.V.Deref.V.Field('sz'))]);
      Builtin('ASSERT',[ArcBinary('=',v36.V.Deref.V.Field('tag'),Builtin('ADR',[v35]))]);
      p15([v36]);
      H.Call('osKernel.release',[v2]);
    end;
    function p37(const A: array of ICell): ICell; { dealloc_adr }
    var
      v38: ICell;
      v39: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v38:=A[0];
      v39:=Scalar('ADDRESS');
      if ArcBinary('=',v38,Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      H.Call('osKernel.acquire',[v2]);
      v39.V.Put(ArcBinary('-',v38,Builtin('SIZE',[ArcRecord(['mag','sz','tag','fwd','bck'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS')])])));
      v38.V.Put(Scalar('ADDRESS'));
      p15([v39]);
      H.Call('osKernel.release',[v2]);
    end;
    function p40(const A: array of ICell): ICell; { DEALLOCATE }
    var
      v41: ICell;
      v42: ICell;
      v43: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v41:=A[0];
      v42:=A[1].V.Clone;
      v43:=Scalar('ADDRESS');
      if ArcBinary('=',v41,Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      H.Call('osKernel.acquire',[v2]);
      v43.V.Put(ArcBinary('-',v41,Builtin('SIZE',[ArcRecord(['mag','sz','tag','fwd','bck'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('ADDRESS'),Scalar('ADDRESS')])])));
      v41.V.Put(Scalar('ADDRESS'));
      Builtin('ASSERT',[ArcBinary('=',v43.V.Deref.V.Field('sz'),v42)]);
      Builtin('ASSERT',[ArcBinary('=',v43.V.Deref.V.Field('tag'),Builtin('ADR',[v3]))]);
      Builtin('ASSERT',[ArcBinary('=',v43.V.Deref.V.Field('fwd').V.Deref.V.Field('bck'),v43)]);
      Builtin('ASSERT',[ArcBinary('=',v43.V.Deref.V.Field('fwd').V.Deref.V.Field('tag'),Builtin('ADR',[v3]))]);
      p15([v43]);
      H.Call('osKernel.release',[v2]);
    end;
    function p44(const A: array of ICell): ICell; { resize }
    var
      v45: ICell;
      v46: ICell;
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v45:=A[0].V.Clone;
      v46:=A[1].V.Clone;
      v47:=A[2];
      v47.V.Put(v46);
    end;
    function p48(const A: array of ICell): ICell; { realloc }
    var
      v49: ICell;
      v50: ICell;
      v51: ICell;
      v52: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v49:=A[0];
      v50:=A[1].V.Clone;
      v51:=Scalar('BOOLEAN');
      v52:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('#',v49,Scalar('ADDRESS'))]);
      H.Call('osKernel.acquire',[v2]);
      v52.V.Put(ArcBinary('-',v49,Builtin('SIZE',[v52.V.Deref])));
      v51.V.Put(Bool(True));
      if ArcBinary('<=',v50,Num(0)).V.Truth then begin
        p15([v52]);
        v49.V.Put(Scalar('ADDRESS'));
      end
      else
      if ArcBinary('#',v52.V.Deref.V.Field('sz'),v50).V.Truth then begin
        p17([v52.V.Deref.V.Field('tag').V.Deref,v49,v50]);
        if ArcBinary('#',v49,Scalar('ADDRESS')).V.Truth then begin
          if ArcBinary('<',v50,v52.V.Deref.V.Field('sz')).V.Truth then begin
            p6([v49,p4([v52]),v50]);
          end
          else begin
            p6([v49,p4([v52]),v52.V.Deref.V.Field('sz')]);
          end;
          p15([v52]);
        end
        else begin
          v51.V.Put(Bool(False));
          v49.V.Put(p4([v52]));
        end;
      end;
      H.Call('osKernel.release',[v2]);
      Exit(v51.V.Clone);
    end;
    function p53(const A: array of ICell): ICell; { REALLOCATE }
    var
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v54:=A[0];
      v55:=A[1];
      v56:=A[2].V.Clone;
      v57:=A[3].V.Clone;
      if ArcBinary('<',v55,Num(0)).V.Truth then begin
        p26([v54,ArcBinary('DIV',ArcBinary('+',ArcBinary('*',v56,v57),Num(3)),Num(4))]);
        v55.V.Put(ArcBinary('-',v56,Num(1)));
      end
      else begin
        if p48([v54,ArcBinary('DIV',ArcBinary('+',ArcBinary('*',v56,v57),Num(3)),Num(4))]).V.Truth then begin
          v55.V.Put(ArcBinary('-',v56,Num(1)));
        end
        else begin
          p10([]);
        end;
      end;
    end;
    function p58(const A: array of ICell): ICell; { dealloc_all }
    var
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v59:=A[0];
      H.Call('osKernel.acquire',[v2]);
      while ArcBinary('#',v59,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        p15([v59]);
      end;
      H.Call('osKernel.release',[v2]);
    end;
    function p60(const A: array of ICell): ICell; { tag? }
    var
      v61: ICell;
      v62: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v61:=A[0].V.Clone;
      v62:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('#',v61,Scalar('ADDRESS'))]);
      v62.V.Put(ArcBinary('-',v61,Builtin('SIZE',[v62.V.Deref])));
      Exit(H.Call('libHeap.pAREA',[v62.V.Deref.V.Field('tag')]).V.Clone);
    end;
    function p63(const A: array of ICell): ICell; { change_tag }
    var
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v64:=A[0].V.Clone;
      v65:=A[1];
      v66:=Scalar('ADDRESS');
      v67:=Scalar('ADDRESS');
      if ArcBinary('=',v64,Scalar('ADDRESS')).V.Truth then begin
        Exit;
      end;
      v66.V.Put(ArcBinary('-',v64,Builtin('SIZE',[v66.V.Deref])));
      v67.V.Put(CastTo(Scalar('ADDRESS'),v66.V.Deref.V.Field('tag')));
      Builtin('ASSERT',[ArcBinary('=',v66.V.Deref.V.Field('mag'),v1)]);
      Builtin('ASSERT',[ArcBinary('=',v67.V.Deref.V.Deref.V.Field('mag'),v1)]);
      H.Call('osKernel.acquire',[v2]);
      if ArcBinary('=',v67.V.Deref,v66).V.Truth then begin
        StoreValue(v67.V.Deref,v66.V.Deref.V.Field('fwd'));
      end;
      if ArcBinary('=',v67.V.Deref,v66).V.Truth then begin
        StoreValue(v67.V.Deref,Scalar('ADDRESS'));
      end
      else begin
        StoreValue(v66.V.Deref.V.Field('fwd').V.Deref.V.Field('bck'),v66.V.Deref.V.Field('bck'));
        StoreValue(v66.V.Deref.V.Field('bck').V.Deref.V.Field('fwd'),v66.V.Deref.V.Field('fwd'));
      end;
      if ArcBinary('=',v65,Scalar('ADDRESS')).V.Truth then begin
        StoreValue(v66.V.Deref.V.Field('fwd'),v66);
        StoreValue(v66.V.Deref.V.Field('bck'),v66);
        v65.V.Put(v66);
      end
      else begin
        Builtin('ASSERT',[ArcBinary('=',v65.V.Deref.V.Field('mag'),v1)]);
        StoreValue(v66.V.Deref.V.Field('fwd'),v65);
        StoreValue(v66.V.Deref.V.Field('bck'),v65.V.Deref.V.Field('bck'));
        StoreValue(v66.V.Deref.V.Field('fwd').V.Deref.V.Field('bck'),v66);
        StoreValue(v66.V.Deref.V.Field('bck').V.Deref.V.Field('fwd'),v66);
      end;
      StoreValue(v66.V.Deref.V.Field('tag'),Builtin('ADR',[v65]));
      H.Call('osKernel.release',[v2]);
    end;
    function p68(const A: array of ICell): ICell; { change_all }
    var
      v69: ICell;
      v70: ICell;
      v71: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v69:=A[0];
      v70:=A[1];
      v71:=Scalar('ADDRESS');
      H.Call('osKernel.acquire',[v2]);
      while ArcBinary('#',v69,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        v71.V.Put(p4([v69]));
        p63([v71,v70]);
      end;
      H.Call('osKernel.release',[v2]);
    end;
  begin
    Result:=nil;
    v1:=Num(1199806731);
    v2:=H.NewValue('osKernel.mutex_rec');
    v3:=Scalar('ADDRESS');
    H.Call('osKernel.ini_mutex',[v2]);
    v3.V.Put(Scalar('ADDRESS'));
    if Entry='adr' then Exit(p4(Args));
    if Entry='move' then Exit(p6(Args));
    if Entry='fail' then Exit(p10(Args));
    if Entry='show_mem' then Exit(p11(Args));
    if Entry='Dealloc_seg' then Exit(p15(Args));
    if Entry='Alloc_tg' then Exit(p17(Args));
    if Entry='alloc_tag' then Exit(p22(Args));
    if Entry='ALLOCATE' then Exit(p26(Args));
    if Entry='allocate' then Exit(p29(Args));
    if Entry='dealloc_tag' then Exit(p32(Args));
    if Entry='dealloc_adr' then Exit(p37(Args));
    if Entry='DEALLOCATE' then Exit(p40(Args));
    if Entry='resize' then Exit(p44(Args));
    if Entry='realloc' then Exit(p48(Args));
    if Entry='REALLOCATE' then Exit(p53(Args));
    if Entry='dealloc_all' then Exit(p58(Args));
    if Entry='tag?' then Exit(p60(Args));
    if Entry='change_tag' then Exit(p63(Args));
    if Entry='change_all' then Exit(p68(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Heap.allocate']);
  H.Require(['Heap.deallocate']);
  H.Require(['libCrash.raise']);
  H.Require(['libHeap.CODE.adr.5704ea52d0']);
  H.Require(['libHeap.body']);
  H.Require(['libHeap.pAREA']);
  H.Require(['libHeap.proc']);
  H.Require(['osKernel.acquire']);
  H.Require(['osKernel.ini_mutex']);
  H.Require(['osKernel.mutex_rec']);
  H.Require(['osKernel.release']);
  Result:=Main([]);
end;
end.
