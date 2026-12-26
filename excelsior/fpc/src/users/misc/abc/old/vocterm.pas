unit vocterm;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { abcTerm }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v8: ICell;
    v9: ICell;
    v10: ICell;
    v11: ICell;
    v12: ICell;
    v13: ICell;
    v14: ICell;
    v15: ICell;
    v16: ICell;
    v17: ICell;
    v18: ICell;
    v19: ICell;
    v20: ICell;
    v21: ICell;
    v22: ICell;
    v23: ICell;
    v85: ICell;
    v162: ICell;
    function p24(const A:array of ICell):ICell; forward;
    function p25(const A: array of ICell): ICell; { Info! }
    var
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v26:=A[0].V.Clone;
      v15.V.Put(v26);
      H.Call('abcTerm.RefreshInfo',[]);
      p24([]);
    end;
    function p27(const A: array of ICell): ICell; { Info? }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v15.V.Clone);
    end;
    function p28(const A: array of ICell): ICell; { insStr }
    var
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
      tmp33: Integer;
      tmp34: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v29:=A[0].V.Clone;
      v30:=A[1].V.Clone;
      v31:=A[2].V.Clone;
      v32:=Scalar('INTEGER');
      v32.V.Put(Num(0));
      tmp33 := v31.V.N;
      tmp34 := Num(1).V.N;
      while InLoop(v32,tmp33,tmp34) do begin
        ExCheckpoint;
        v9.V.Item(ArcBinary('+',v32,v30).V.N).V.Put(v29.V.Item(v32.V.N));
        Advance(v32,tmp34);
      end;
      if v15.V.Truth then begin
        v32.V.Put(H.Call('Terminal.Reverse',[Num(1)]));
        H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.INFO'),v30]);
        H.Call('Terminal.WriteString',[v29]);
        v32.V.Put(H.Call('Terminal.Reverse',[v32]));
      end;
      p24([]);
    end;
    function p35(const A: array of ICell): ICell; { Write! }
    var
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v36:=A[0].V.Clone;
      p28([v2.V.Item(v36.V.N),Num(27),Num(2)]);
    end;
    function p37(const A: array of ICell): ICell; { Roll! }
    var
      v38: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v38:=A[0].V.Clone;
      v14.V.Put(v38);
      p28([v2.V.Item(v14.V.N),Num(53),Num(2)]);
    end;
    function p39(const A: array of ICell): ICell; { Roll? }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v14.V.Clone);
    end;
    function p40(const A: array of ICell): ICell; { File! }
    var
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v41:=A[0].V.Clone;
      v42:=Scalar('INTEGER');
      v43:=ArcVector(Num(0),Num(15),Scalar('CHAR'));
      v44:=ArcVector(Num(0),Num(15),Scalar('CHAR'));
      if ArcBinary('=',v41.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
        v42.V.Put(Num(0));
        H.Call('Strings.Str0',[v43]);
        while ArcBinary('<',v42,Num(14)).V.Truth do begin
          ExCheckpoint;
          H.Call('Strings.App',[v43,TextValue(#32)]);
          Builtin('INC',[v42]);
        end;
      end
      else begin
        H.Call('Strings.Str1',[v44,v41]);
        H.Call('Strings.Str0',[v43]);
        v42.V.Put(ArcBinary('DIV',ArcBinary('-',Num(14),H.Call('Strings.Len',[v44])),Num(2)));
        while ArcBinary('>',v42,Num(0)).V.Truth do begin
          ExCheckpoint;
          H.Call('Strings.App',[v43,TextValue(#32)]);
          Builtin('DEC',[v42]);
        end;
        H.Call('Strings.AppStr',[v43,v44]);
        v42.V.Put(H.Call('Strings.Len',[v43]));
        while ArcBinary('<',v42,Num(14)).V.Truth do begin
          ExCheckpoint;
          H.Call('Strings.App',[v43,TextValue(#32)]);
          Builtin('INC',[v42]);
        end;
      end;
      p28([v43,Num(62),Num(14)]);
    end;
    function p45(const A: array of ICell): ICell; { Bell! }
    var
      v46: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v46:=A[0].V.Clone;
      v12.V.Put(v46);
      p28([v2.V.Item(v12.V.N),Num(44),Num(2)]);
    end;
    function p47(const A: array of ICell): ICell; { Bell? }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v12.V.Clone);
    end;
    function p48(const A: array of ICell): ICell; { latin! }
    var
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v49:=A[0].V.Clone;
      v13.V.Put(v49);
      if v13.V.Truth then begin
        v22.V.Put(Builtin('ADR',[v20]));
      end
      else begin
        v22.V.Put(Builtin('ADR',[v21]));
      end;
      p28([v3.V.Item(v13.V.N),Num(32),Num(4)]);
    end;
    function p50(const A: array of ICell): ICell; { latin? }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v13.V.Clone);
    end;
    function p51(const A: array of ICell): ICell; { RefreshInfo }
    var
      v52: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v52:=Scalar('INTEGER');
      H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.INFO'),Num(0)]);
      if v15.V.Truth then begin
        v52.V.Put(H.Call('Terminal.Reverse',[Num(1)]));
        H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.INFO'),Num(0)]);
        H.Call('Terminal.WriteString',[v9]);
        v52.V.Put(H.Call('Terminal.Reverse',[v52]));
        H.Call('Terminal.Clear',[]);
      end
      else begin
        H.Call('Terminal.Clear',[]);
      end;
    end;
    function p53(const A: array of ICell): ICell; { SaveWrk }
    var
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v54:=Scalar('ADDRESS');
      H.Call('Heap.ALLOCATE',[v54,Builtin('SIZE',[ArcRecord(['pmt','str','crs','shad','fin','next'],[ArcVector(Num(0),Num(31),Scalar('CHAR')),ArcVector(Num(0),Num(255),Scalar('CHAR')),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS')])])]);
      Builtin('ASSERT',[ArcBinary('#',v54,Scalar('ADDRESS'))]);
      StoreValue(v54.V.Deref.V.Field('pmt'),v19);
      StoreValue(v54.V.Deref.V.Field('str'),H.Lookup('abcTerm.str_work'));
      StoreValue(v54.V.Deref.V.Field('crs'),v16);
      StoreValue(v54.V.Deref.V.Field('shad'),v18);
      StoreValue(v54.V.Deref.V.Field('fin'),H.Lookup('abcTerm.FINAL'));
      StoreValue(v54.V.Deref.V.Field('next'),v23);
      v23.V.Put(v54);
    end;
    function p55(const A: array of ICell): ICell; { RestoreWrk }
    var
      v56: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v56:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('#',v23,Scalar('ADDRESS'))]);
      v19.V.Put(v23.V.Deref.V.Field('pmt'));
      v16.V.Put(v23.V.Deref.V.Field('crs'));
      v18.V.Put(v23.V.Deref.V.Field('shad'));
      H.Lookup('abcTerm.FINAL').V.Put(v23.V.Deref.V.Field('fin'));
      H.Lookup('abcTerm.pos').V.Put(ArcBinary('+',v16,v18));
      H.Lookup('abcTerm.str_work').V.Put(v23.V.Deref.V.Field('str'));
      v17.V.Put(H.Call('Strings.Len',[v19]));
      v56.V.Put(v23);
      v23.V.Put(v23.V.Deref.V.Field('next'));
      H.Call('Heap.DEALLOCATE',[v56,Builtin('SIZE',[ArcRecord(['pmt','str','crs','shad','fin','next'],[ArcVector(Num(0),Num(31),Scalar('CHAR')),ArcVector(Num(0),Num(255),Scalar('CHAR')),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS')])])]);
      H.Call('abcTerm.RefreshWrk',[]);
    end;
    function p57(const A: array of ICell): ICell; { RefreshWrk }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),Num(0)]);
      if H.Lookup('abcTerm.REFRESH').V.Truth then begin
        H.Call('Strings.SubStr',[H.Lookup('abcTerm.str_work'),v18,H.Call('Strings.Len',[H.Lookup('abcTerm.str_work')]),v4]);
        H.Call('Terminal.WriteString',[v19]);
        H.Call('Terminal.WriteString',[v4]);
        H.Call('Terminal.ClearLine',[]);
        H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),ArcBinary('+',v16,v17)]);
      end
      else begin
        H.Call('Terminal.ClearLine',[]);
      end;
    end;
    function p58(const A: array of ICell): ICell; { Prompt }
    var
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v59:=A[0].V.Clone;
      H.Call('Strings.Str1',[v19,v59]);
      v17.V.Put(H.Call('Strings.Len',[v19]));
      H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),Num(0)]);
      H.Call('Terminal.WriteString',[v59]);
      H.Call('Terminal.ClearLine',[]);
    end;
    function p24(const A: array of ICell): ICell; { onWrk }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),ArcBinary('+',v16,v17)]);
    end;
    function p60(const A: array of ICell): ICell; { ChoosLine }
    var
      v61: ICell;
      v62: ICell;
      v63: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v61:=A[0].V.Clone;
      v62:=Scalar('INTEGER');
      v63:=Scalar('INTEGER');
      v63.V.Put(ArcBinary('MOD',ArcBinary('+',v61,v11),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1))));
      H.Call('Terminal.SetCrs',[ArcBinary('+',v10,H.Lookup('abcDefs.SCR')),Num(0)]);
      H.Call('Terminal.Write',[TextValue(#32)]);
      H.Call('Terminal.SetCrs',[ArcBinary('+',v61,H.Lookup('abcDefs.SCR')),Num(0)]);
      if v5.V.Truth then begin
        v62.V.Put(H.Call('Terminal.Reverse',[Num(1)]));
        H.Call('Terminal.Write',[v8.V.Item(v63.V.N)]);
        v62.V.Put(H.Call('Terminal.Reverse',[v62]));
      end
      else begin
        if ArcBinary('=',v8.V.Item(v63.V.N),TextValue(#32)).V.Truth then begin
          H.Call('Terminal.Write',[H.Lookup('ASCII.DEL')]);
        end
        else begin
          H.Call('Terminal.Write',[v8.V.Item(v63.V.N)]);
        end;
      end;
      v10.V.Put(v61);
      p24([]);
    end;
    function p64(const A: array of ICell): ICell; { Home! }
    begin
      Result:=nil;
      CheckCount(A,0);
      p60([Num(0)]);
    end;
    function p65(const A: array of ICell): ICell; { UP }
    begin
      Result:=nil;
      CheckCount(A,0);
      p60([ArcBinary('MOD',ArcBinary('+',v10,H.Lookup('abcDefs.SCRH')),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1)))]);
    end;
    function p66(const A: array of ICell): ICell; { DW }
    begin
      Result:=nil;
      CheckCount(A,0);
      p60([ArcBinary('MOD',ArcBinary('+',v10,Num(1)),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1)))]);
    end;
    function p67(const A: array of ICell): ICell; { WriteStr }
    var
      v68: ICell;
      v69: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v68:=A[0].V.Clone;
      v69:=Scalar('INTEGER');
      v69.V.Put(ArcBinary('MOD',ArcBinary('+',v10,v11),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1))));
      H.Call('Strings.Str1',[v6.V.Item(v69.V.N),v68]);
      v7.V.Item(v69.V.N).V.Put(Num(0));
      v8.V.Item(v69.V.N).V.Put(TextValue(#32));
      if ArcBinary('>',H.Call('Strings.Len',[v6.V.Item(v69.V.N)]),H.Lookup('abcDefs.SCRW')).V.Truth then begin
        H.Call('Strings.Truncate',[v68,H.Lookup('abcDefs.SCRW')]);
      end;
      H.Call('Terminal.SetCrs',[ArcBinary('+',v10,H.Lookup('abcDefs.SCR')),H.Lookup('abcDefs.LFTM')]);
      H.Call('Terminal.WriteString',[v68]);
      H.Call('Terminal.ClearLine',[]);
    end;
    function p70(const A: array of ICell): ICell; { RefreshScreen }
    var
      v71: ICell;
      v72: ICell;
      v73: ICell;
      tmp74: Integer;
      tmp75: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v71:=Scalar('INTEGER');
      v72:=Scalar('INTEGER');
      v73:=ArcVector(Num(0),ArcBinary('+',H.Lookup('abcDefs.SCRW'),Num(1)),Scalar('CHAR'));
      p51([]);
      H.Call('Terminal.SetCrs',[ArcBinary('+',H.Lookup('abcDefs.WRK'),Num(1)),Num(0)]);
      H.Call('Terminal.ClearLine',[]);
      v71.V.Put(Num(0));
      tmp74 := H.Lookup('abcDefs.SCRH').V.N;
      tmp75 := Num(1).V.N;
      while InLoop(v71,tmp74,tmp75) do begin
        ExCheckpoint;
        v72.V.Put(ArcBinary('MOD',ArcBinary('+',v71,v11),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1))));
        H.Call('Strings.SubStr',[v6.V.Item(v72.V.N),v7.V.Item(v72.V.N),ArcBinary('-',ArcBinary('+',H.Lookup('abcDefs.SCRW'),v7.V.Item(v72.V.N)),Num(1)),v73]);
        H.Call('Terminal.SetCrs',[ArcBinary('+',v71,H.Lookup('abcDefs.SCR')),H.Lookup('abcDefs.LFTM')]);
        H.Call('Terminal.WriteString',[v73]);
        H.Call('Terminal.ClearLine',[]);
        Advance(v71,tmp75);
      end;
      p60([v10]);
    end;
    function p76(const A: array of ICell): ICell; { GetLine }
    var
      v77: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v77:=A[0];
      H.Call('Strings.Str1',[v77,v6.V.Item(ArcBinary('MOD',ArcBinary('+',v10,v11),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1))).V.N)]);
    end;
    function p78(const A: array of ICell): ICell; { Bell }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v12.V.Truth then begin
        H.Call('Terminal.Write',[H.Lookup('ASCII.BEL')]);
      end;
    end;
    function p79(const A: array of ICell): ICell; { WriteMess }
    var
      v80: ICell;
      v81: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v80:=A[0].V.Clone;
      v81:=Scalar('INTEGER');
      v81.V.Put(H.Call('Terminal.Reverse',[Num(1)]));
      H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.INFO'),Num(0)]);
      H.Call('Terminal.print',[TextValue(#62#62#62#32#37#54#48#46#54#48#115#32#62#62#62#32#32#32#32#32#32#32#32#32),v80]);
      v81.V.Put(H.Call('Terminal.Reverse',[v81]));
    end;
    function p82(const A: array of ICell): ICell; { MarkString }
    var
      v83: ICell;
      v84: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v83:=A[0].V.Clone;
      v84:=Scalar('INTEGER');
      v84.V.Put(H.Call('Terminal.Reverse',[Num(1)]));
      H.Call('Terminal.SetCrs',[ArcBinary('+',v10,H.Lookup('abcDefs.SCR')),Num(0)]);
      H.Call('Terminal.Write',[v83]);
      v84.V.Put(H.Call('Terminal.Reverse',[v84]));
      p24([]);
      v8.V.Item(ArcBinary('MOD',ArcBinary('+',v10,v11),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1))).V.N).V.Put(v83);
    end;
    function p86(const A: array of ICell): ICell; { InitChars }
    var
      v87: ICell;
      v88: ICell;
      tmp89: Integer;
      tmp90: Integer;
      tmp91: Integer;
      tmp92: Integer;
      tmp93: Integer;
      tmp94: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v87:=Scalar('CHAR');
      v88:=Scalar('CHAR');
      v87.V.Put(Character(0));
      tmp89 := Character(255).V.N;
      tmp90 := Num(1).V.N;
      while InLoop(v87,tmp89,tmp90) do begin
        ExCheckpoint;
        v20.V.Item(v87.V.N).V.Put(v87);
        v21.V.Item(v87.V.N).V.Put(v87);
        Advance(v87,tmp90);
      end;
      v87.V.Put(Character(0));
      tmp91 := Character(127).V.N;
      tmp92 := Num(1).V.N;
      while InLoop(v87,tmp91,tmp92) do begin
        ExCheckpoint;
        v88.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',CastTo(Scalar('INTEGER'),v87),Num(128))));
        if Bool(H.Call('Misc.Latin?',[v87]).V.Truth or H.Call('Misc.Special?',[v87]).V.Truth).V.Truth then begin
          v20.V.Item(v87.V.N).V.Put(H.Call('Misc.Bold',[v87]));
          v20.V.Item(v88.V.N).V.Put(v20.V.Item(v87.V.N));
        end
        else begin
          v20.V.Item(v87.V.N).V.Put(Character(0));
          v20.V.Item(v88.V.N).V.Put(Character(0));
        end;
        Advance(v87,tmp92);
      end;
      v87.V.Put(Character(128));
      tmp93 := Character(255).V.N;
      tmp94 := Num(1).V.N;
      while InLoop(v87,tmp93,tmp94) do begin
        ExCheckpoint;
        v88.V.Put(CastTo(Scalar('CHAR'),ArcBinary('-',CastTo(Scalar('INTEGER'),v87),Num(128))));
        if H.Call('Misc.Kiril?',[v87]).V.Truth then begin
          v21.V.Item(v87.V.N).V.Put(H.Call('Misc.Bold',[v87]));
          v21.V.Item(v88.V.N).V.Put(v21.V.Item(v87.V.N));
        end
        else
        if ArcUnary('NOT',H.Call('Misc.Special?',[v87])).V.Truth then begin
          v21.V.Item(v87.V.N).V.Put(Character(0));
          v21.V.Item(v88.V.N).V.Put(Character(0));
        end
        else begin
          v21.V.Item(v87.V.N).V.Put(v87);
        end;
        Advance(v87,tmp94);
      end;
    end;
    function p95(const A: array of ICell): ICell; { MoveStart }
    begin
      Result:=nil;
      CheckCount(A,0);
      v16.V.Put(Num(0));
      H.Lookup('abcTerm.pos').V.Put(Num(0));
      if ArcBinary('=',v18,Num(0)).V.Truth then begin
        H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),v17]);
      end
      else begin
        H.Call('Strings.Str1',[v4,H.Lookup('abcTerm.str_work')]);
        H.Call('Strings.Truncate',[v4,ArcBinary('-',H.Lookup('abcDefs.SCRW'),v17)]);
        H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),v17]);
        H.Call('Terminal.WriteString',[v4]);
        H.Call('Terminal.ClearLine',[]);
        H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),v17]);
        v18.V.Put(Num(0));
      end;
    end;
    function p96(const A: array of ICell): ICell; { MoveFin }
    var
      v97: ICell;
      v98: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v97:=Scalar('INTEGER');
      v98:=Scalar('BOOLEAN');
      v97.V.Put(H.Lookup('abcTerm.pos'));
      H.Lookup('abcTerm.pos').V.Put(H.Call('Strings.Len',[H.Lookup('abcTerm.str_work')]));
      v98.V.Put(Bool(False));
      while ArcBinary('>',ArcBinary('-',ArcBinary('+',H.Lookup('abcTerm.pos'),v17),v18),H.Lookup('abcDefs.SCRW')).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v18]);
        v98.V.Put(Bool(True));
      end;
      if v98.V.Truth then begin
        H.Call('Strings.SubStr',[H.Lookup('abcTerm.str_work'),v18,H.Lookup('abcTerm.pos'),v4]);
        H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),v17]);
        H.Call('Terminal.WriteString',[v4]);
        H.Call('Terminal.ClearLine',[]);
      end
      else begin
        H.Call('Strings.SubStr',[H.Lookup('abcTerm.str_work'),v97,ArcBinary('-',H.Lookup('abcTerm.pos'),Num(1)),v4]);
        H.Call('Terminal.WriteString',[v4]);
      end;
      v16.V.Put(ArcBinary('-',H.Lookup('abcTerm.pos'),v18));
    end;
    function p99(const A: array of ICell): ICell; { MoveRight }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('>=',H.Lookup('abcTerm.pos'),ArcBinary('-',Builtin('HIGH',[H.Lookup('abcTerm.str_work')]),Num(2))).V.Truth then begin
        Exit;
      end;
      if ArcBinary('<',H.Lookup('abcTerm.pos'),H.Call('Strings.Len',[H.Lookup('abcTerm.str_work')])).V.Truth then begin
      end
      else begin
        H.Lookup('abcTerm.str_work').V.Item(H.Lookup('abcTerm.pos').V.N).V.Put(TextValue(#32));
        H.Lookup('abcTerm.str_work').V.Item(Builtin('HIGH',[H.Lookup('abcTerm.str_work')]).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',H.Lookup('abcTerm.pos'),Num(1))));
      end;
      if ArcBinary('>=',ArcBinary('+',v16,v17),H.Lookup('abcDefs.SCRW')).V.Truth then begin
        H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),v17]);
        if H.Call('Terminal.DC',[]).V.Truth then begin
        end;
        Builtin('INC',[v18]);
        H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),ArcBinary('-',ArcBinary('+',v17,v16),Num(1))]);
        H.Call('Terminal.Write',[H.Lookup('abcTerm.str_work').V.Item(H.Lookup('abcTerm.pos').V.N)]);
      end
      else begin
        H.Call('Terminal.Write',[H.Lookup('abcTerm.str_work').V.Item(H.Lookup('abcTerm.pos').V.N)]);
        Builtin('INC',[v16]);
      end;
      Builtin('INC',[H.Lookup('abcTerm.pos')]);
    end;
    function p100(const A: array of ICell): ICell; { MoveLeft }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('>',H.Lookup('abcTerm.pos'),Num(0)).V.Truth then begin
        Builtin('DEC',[H.Lookup('abcTerm.pos')]);
        if ArcBinary('=',v16,Num(0)).V.Truth then begin
          H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),v17]);
          if H.Call('Terminal.IC',[]).V.Truth then begin
          end;
          Builtin('DEC',[v18]);
          H.Call('Terminal.Write',[H.Lookup('abcTerm.str_work').V.Item(H.Lookup('abcTerm.pos').V.N)]);
          H.Call('Terminal.Left',[]);
        end
        else begin
          H.Call('Terminal.Left',[]);
          Builtin('DEC',[v16]);
        end;
      end;
    end;
    function p101(const A: array of ICell): ICell; { TabLeft }
    var
      v102: ICell;
      tmp103: Integer;
      tmp104: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v102:=Scalar('INTEGER');
      v102.V.Put(Num(0));
      tmp103 := Num(7).V.N;
      tmp104 := Num(1).V.N;
      while InLoop(v102,tmp103,tmp104) do begin
        ExCheckpoint;
        p100([]);
        Advance(v102,tmp104);
      end;
    end;
    function p105(const A: array of ICell): ICell; { TabRight }
    var
      v106: ICell;
      tmp107: Integer;
      tmp108: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v106:=Scalar('INTEGER');
      v106.V.Put(Num(0));
      tmp107 := Num(7).V.N;
      tmp108 := Num(1).V.N;
      while InLoop(v106,tmp107,tmp108) do begin
        ExCheckpoint;
        p99([]);
        Advance(v106,tmp108);
      end;
    end;
    function p109(const A: array of ICell): ICell; { CharIns }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('abcTerm.str_work').V.Item(H.Call('Strings.Len',[H.Lookup('abcTerm.str_work')]).V.N).V.Put(Character(0));
      H.Call('Strings.InsCh',[H.Lookup('abcTerm.str_work'),H.Lookup('abcTerm.pos')]);
      if H.Call('Terminal.IC',[]).V.Truth then begin
      end;
    end;
    function p110(const A: array of ICell): ICell; { CharDel }
    var
      v111: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v111:=Scalar('INTEGER');
      H.Lookup('abcTerm.str_work').V.Item(H.Call('Strings.Len',[H.Lookup('abcTerm.str_work')]).V.N).V.Put(Character(0));
      H.Call('Strings.DelCh',[H.Lookup('abcTerm.str_work'),H.Lookup('abcTerm.pos')]);
      if H.Call('Terminal.DC',[]).V.Truth then begin
      end;
      if ArcBinary('>=',H.Call('Strings.Len',[H.Lookup('abcTerm.str_work')]),ArcBinary('-',ArcBinary('+',H.Lookup('abcDefs.SCRW'),v18),v17)).V.Truth then begin
        H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),ArcBinary('-',H.Lookup('abcDefs.SCRW'),Num(1))]);
        H.Call('Terminal.Write',[H.Lookup('abcTerm.str_work').V.Item(ArcBinary('-',ArcBinary('-',ArcBinary('+',H.Lookup('abcDefs.SCRW'),v18),v17),Num(1)).V.N)]);
        H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),ArcBinary('+',v16,v17)]);
      end;
    end;
    function p112(const A: array of ICell): ICell; { Deleet }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('>',H.Lookup('abcTerm.pos'),Num(0)).V.Truth then begin
        Builtin('DEC',[H.Lookup('abcTerm.pos')]);
        H.Lookup('abcTerm.str_work').V.Item(H.Lookup('abcTerm.pos').V.N).V.Put(TextValue(#32));
        if ArcBinary('=',v16,Num(0)).V.Truth then begin
          if H.Call('Terminal.IC',[]).V.Truth then begin
          end;
          Builtin('DEC',[v18]);
        end
        else begin
          H.Call('Terminal.Left',[]);
          H.Call('Terminal.Write',[TextValue(#32)]);
          H.Call('Terminal.Left',[]);
          Builtin('DEC',[v16]);
        end;
      end;
    end;
    function p113(const A: array of ICell): ICell; { dummyKEY }
    var
      v114: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v114:=A[0].V.Clone;
      Exit(Bool(False).V.Clone);
    end;
    function p115(const A: array of ICell): ICell; { Char }
    var
      v116: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v116:=A[0].V.Clone;
      if ArcBinary('=',v116,Character(0)).V.Truth then begin
        Exit;
      end;
      if ArcBinary('<',H.Lookup('abcTerm.pos'),ArcBinary('-',Builtin('HIGH',[H.Lookup('abcTerm.str_work')]),Num(2))).V.Truth then begin
        H.Lookup('abcTerm.str_work').V.Item(H.Lookup('abcTerm.pos').V.N).V.Put(v116);
        if ArcBinary('>=',ArcBinary('+',v16,v17),H.Lookup('abcDefs.SCRW')).V.Truth then begin
          H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),v17]);
          if H.Call('Terminal.DC',[]).V.Truth then begin
          end;
          Builtin('INC',[v18]);
          H.Call('Terminal.SetCrs',[H.Lookup('abcDefs.WRK'),ArcBinary('-',ArcBinary('+',v17,v16),Num(1))]);
          H.Call('Terminal.Write',[v116]);
        end
        else begin
          Builtin('INC',[v16]);
          H.Call('Terminal.Write',[v116]);
        end;
        Builtin('INC',[H.Lookup('abcTerm.pos')]);
        if ArcBinary('>=',H.Lookup('abcTerm.pos'),H.Call('Strings.Len',[H.Lookup('abcTerm.str_work')])).V.Truth then begin
          H.Lookup('abcTerm.str_work').V.Item(Builtin('HIGH',[H.Lookup('abcTerm.str_work')]).V.N).V.Put(CastTo(Scalar('CHAR'),H.Lookup('abcTerm.pos')));
        end;
      end;
    end;
    function p117(const A: array of ICell): ICell; { SwitchLat }
    begin
      Result:=nil;
      CheckCount(A,0);
      p48([ArcUnary('NOT',v13)]);
    end;
    function p118(const A: array of ICell): ICell; { final }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Strings.Truncate',[H.Lookup('abcTerm.str_work'),H.Lookup('abcTerm.pos')]);
      H.Call('Terminal.ClearLine',[]);
      H.Lookup('abcTerm.FINAL').V.Put(H.Lookup('abcTerm.normal'));
    end;
    function p119(const A: array of ICell): ICell; { dummy }
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p120(const A: array of ICell): ICell; { StandReaction }
    var
      v121: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v121:=A[0].V.Clone;
      v85.V.Item(v121.V.N).V.Invoke([]);
    end;
    function p122(const A: array of ICell): ICell; { StandRead }
    var
      v123: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v123:=Scalar('CHAR');
      H.Lookup('abcTerm.char').V.Put(H.Call('Keyboard.ReadKey',[]));
      v123.V.Put(v22.V.Deref.V.Item(H.Lookup('abcTerm.char').V.N));
      if ArcBinary('#',v123,Character(0)).V.Truth then begin
        Exit(H.Lookup('abcTerm.char').V.Clone);
      end
      else begin
        v85.V.Item(H.Lookup('abcTerm.char').V.N).V.Invoke([]);
        Exit(Character(0).V.Clone);
      end;
    end;
    function p124(const A: array of ICell): ICell; { ReadWork }
    var
      v125: ICell;
      v126: ICell;
      v127: ICell;
      v128: ICell;
      tmp129: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v125:=A[0].V.Clone;
      v126:=A[1];
      v127:=A[2].V.Clone;
      v128:=Scalar('CHAR');
      p58([v125]);
      H.Lookup('abcTerm.FINAL').V.Put(ArcUnary('-',Num(1)));
      tmp129 := v127.V.Clone;
      if Matches(tmp129,H.Lookup('abcTerm.old'),nil) then begin
        H.Call('Strings.Str1',[H.Lookup('abcTerm.str_work'),v126]);
      end else
      if Matches(tmp129,H.Lookup('abcTerm.new'),nil) then begin
        H.Call('Strings.Str0',[H.Lookup('abcTerm.str_work')]);
      end else
      if Matches(tmp129,H.Lookup('abcTerm.conf'),nil) then begin
        H.Call('Strings.Str1',[H.Lookup('abcTerm.str_work'),v126]);
        H.Lookup('abcTerm.pos').V.Put(H.Call('Strings.Len',[H.Lookup('abcTerm.str_work')]));
        v18.V.Put(Num(0));
        if ArcBinary('>',ArcBinary('+',H.Lookup('abcTerm.pos'),v17),H.Lookup('abcDefs.SCRW')).V.Truth then begin
          while ArcBinary('>',ArcBinary('-',H.Lookup('abcTerm.pos'),v18),ArcBinary('-',H.Lookup('abcDefs.SCRW'),v17)).V.Truth do begin
            ExCheckpoint;
            Builtin('INC',[v18]);
          end;
          H.Call('Strings.SubStr',[H.Lookup('abcTerm.str_work'),v18,H.Lookup('abcTerm.pos'),v4]);
          H.Call('Terminal.WriteString',[v4]);
          v16.V.Put(H.Call('Strings.Len',[v4]));
        end
        else begin
          v16.V.Put(H.Lookup('abcTerm.pos'));
          H.Call('Terminal.WriteString',[H.Lookup('abcTerm.str_work')]);
        end;
      end else
      begin
        Builtin('ASSERT',[Bool(False),Num(74)]);
      end;
      repeat
        ExCheckpoint;
        p115([p122([])]);
      until ArcBinary('>',H.Lookup('abcTerm.FINAL'),Num(0)).V.Truth;
      if ArcBinary('=',H.Lookup('abcTerm.FINAL'),H.Lookup('abcTerm.update')).V.Truth then begin
        H.Call('Strings.Str0',[v126]);
      end
      else begin
        H.Call('Strings.Str1',[v126,H.Lookup('abcTerm.str_work')]);
      end;
      H.Call('Strings.Str0',[H.Lookup('abcTerm.str_work')]);
      H.Lookup('abcTerm.pos').V.Put(Num(0));
      v18.V.Put(Num(0));
      v16.V.Put(Num(0));
    end;
    function p130(const A: array of ICell): ICell; { RollDown }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.Home',[]);
      if H.Lookup('abcTerm.REFRESH').V.Truth then begin
        H.Call('Terminal.ClearLine',[]);
      end;
      H.Call('Terminal.RollDw',[]);
      if H.Lookup('abcTerm.REFRESH').V.Truth then begin
        p57([]);
        p51([]);
      end;
      v11.V.Put(ArcBinary('MOD',ArcBinary('+',v11,H.Lookup('abcDefs.SCRH')),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1))));
    end;
    function p131(const A: array of ICell): ICell; { ShowString }
    var
      v132: ICell;
      v133: ICell;
      v134: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v132:=A[0].V.Clone;
      v133:=ArcVector(Num(0),ArcBinary('+',H.Lookup('abcDefs.SCRW'),Num(1)),Scalar('CHAR'));
      v134:=Scalar('INTEGER');
      if v14.V.Truth then begin
        H.Call('Terminal.SetCrs',[ArcBinary('+',v10,H.Lookup('abcDefs.SCR')),Num(0)]);
        H.Call('Terminal.Write',[TextValue(#32)]);
        p130([]);
        p60([Num(0)]);
      end
      else begin
        p66([]);
      end;
      v134.V.Put(ArcBinary('MOD',ArcBinary('+',v10,v11),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1))));
      H.Call('Strings.Str1',[v6.V.Item(v134.V.N),v132]);
      v7.V.Item(v134.V.N).V.Put(Num(0));
      v8.V.Item(v134.V.N).V.Put(TextValue(#32));
      H.Call('Terminal.SetCrs',[ArcBinary('+',v10,H.Lookup('abcDefs.SCR')),H.Lookup('abcDefs.LFTM')]);
      if ArcBinary('>',H.Call('Strings.Len',[v6.V.Item(v134.V.N)]),H.Lookup('abcDefs.SCRW')).V.Truth then begin
        H.Call('Strings.Str1',[v133,v132]);
        H.Call('Terminal.WriteString',[v133]);
      end
      else begin
        H.Call('Terminal.WriteString',[v132]);
      end;
      H.Call('Terminal.ClearLine',[]);
    end;
    function p135(const A: array of ICell): ICell; { PoolString }
    var
      v136: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v136:=Scalar('INTEGER');
      v136.V.Put(ArcBinary('MOD',ArcBinary('+',v10,v11),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1))));
      if ArcBinary('<',ArcBinary('+',v7.V.Item(v136.V.N),v1),H.Call('Strings.Len',[v6.V.Item(v136.V.N)])).V.Truth then begin
        Builtin('INC',[v7.V.Item(v136.V.N),v1]);
        H.Call('Strings.SubStr',[v6.V.Item(v136.V.N),v7.V.Item(v136.V.N),ArcBinary('-',ArcBinary('+',v7.V.Item(v136.V.N),H.Lookup('abcDefs.SCRW')),Num(1)),v4]);
        H.Call('Terminal.SetCrs',[ArcBinary('+',v10,H.Lookup('abcDefs.SCR')),H.Lookup('abcDefs.LFTM')]);
        H.Call('Terminal.WriteString',[v4]);
        H.Call('Terminal.ClearLine',[]);
      end;
      p24([]);
    end;
    function p137(const A: array of ICell): ICell; { PushString }
    var
      v138: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v138:=Scalar('INTEGER');
      v138.V.Put(ArcBinary('MOD',ArcBinary('+',v10,v11),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1))));
      if ArcBinary('>=',v7.V.Item(v138.V.N),v1).V.Truth then begin
        Builtin('DEC',[v7.V.Item(v138.V.N),v1]);
        H.Call('Strings.SubStr',[v6.V.Item(v138.V.N),v7.V.Item(v138.V.N),ArcBinary('-',ArcBinary('+',v7.V.Item(v138.V.N),H.Lookup('abcDefs.SCRW')),Num(1)),v4]);
        H.Call('Terminal.SetCrs',[ArcBinary('+',v10,H.Lookup('abcDefs.SCR')),H.Lookup('abcDefs.LFTM')]);
        H.Call('Terminal.WriteString',[v4]);
        H.Call('Terminal.ClearLine',[]);
      end;
      p24([]);
    end;
    function p139(const A: array of ICell): ICell; { InitInfo }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Strings.Str1',[v9,TextValue(#60#60#60#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#87#82#73#84#69#32#32#32#32#32#32#32#32#32#32#32#32#32#66#69#76#76#32#32#32#32#32#82#79#76#76#32#32#32#32#32#70#73#76#69#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#62#62#62)]);
      v15.V.Put(Bool(False));
      p45([Bool(True)]);
      p48([Bool(True)]);
      p37([Bool(True)]);
      p35([Bool(False)]);
      v15.V.Put(Bool(True));
      p51([]);
    end;
    function p140(const A: array of ICell): ICell; { SetReaction }
    var
      v141: ICell;
      v142: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v141:=A[0].V.Clone;
      v142:=A[1].V.Clone;
      v85.V.Item(v141.V.N).V.Put(v142);
    end;
    function p143(const A: array of ICell): ICell; { InitOperate_Key }
    var
      v144: ICell;
      tmp145: Integer;
      tmp146: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v144:=Scalar('CHAR');
      v144.V.Put(Character(0));
      tmp145 := Character(255).V.N;
      tmp146 := Num(1).V.N;
      while InLoop(v144,tmp145,tmp146) do begin
        ExCheckpoint;
        v85.V.Item(v144.V.N).V.Put(Callback(@p119));
        Advance(v144,tmp146);
      end;
      v85.V.Item(H.Lookup('Keyboard.uppg').V.N).V.Put(Callback(@p95));
      v85.V.Item(H.Lookup('Keyboard.dwpg').V.N).V.Put(Callback(@p96));
      v85.V.Item(H.Lookup('Keyboard.left').V.N).V.Put(Callback(@p100));
      v85.V.Item(H.Lookup('Keyboard.right').V.N).V.Put(Callback(@p99));
      v85.V.Item(H.Lookup('Keyboard.rtab').V.N).V.Put(Callback(@p105));
      v85.V.Item(H.Lookup('Keyboard.ltab').V.N).V.Put(Callback(@p101));
      v85.V.Item(H.Lookup('Keyboard.cr').V.N).V.Put(Callback(@p118));
      v85.V.Item(H.Lookup('Keyboard.lf').V.N).V.Put(Callback(@p118));
      v85.V.Item(H.Lookup('Keyboard.newln').V.N).V.Put(Callback(@p118));
      v85.V.Item(H.Lookup('Keyboard.up').V.N).V.Put(Callback(@p65));
      v85.V.Item(H.Lookup('Keyboard.dw').V.N).V.Put(Callback(@p66));
      v85.V.Item(H.Lookup('Keyboard.insc').V.N).V.Put(Callback(@p109));
      v85.V.Item(H.Lookup('Keyboard.delc').V.N).V.Put(Callback(@p110));
      v85.V.Item(H.Lookup('Keyboard.del').V.N).V.Put(Callback(@p112));
      v85.V.Item(H.Lookup('Keyboard.bronze').V.N).V.Put(Callback(@p117));
      v85.V.Item(H.Lookup('Keyboard.rpull').V.N).V.Put(Callback(@p137));
      v85.V.Item(H.Lookup('Keyboard.lpull').V.N).V.Put(Callback(@p135));
    end;
    function p147(const A: array of ICell): ICell; { InitScreen }
    var
      v148: ICell;
      tmp149: Integer;
      tmp150: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v148:=Scalar('INTEGER');
      H.Call('Terminal.Home',[]);
      H.Call('Terminal.Clear',[]);
      v148.V.Put(Num(0));
      tmp149 := H.Lookup('abcDefs.SCRH').V.N;
      tmp150 := Num(1).V.N;
      while InLoop(v148,tmp149,tmp150) do begin
        ExCheckpoint;
        H.Call('Strings.Str0',[v6.V.Item(v148.V.N)]);
        v7.V.Item(v148.V.N).V.Put(Num(0));
        v8.V.Item(v148.V.N).V.Put(TextValue(#32));
        Advance(v148,tmp150);
      end;
      v16.V.Put(Num(0));
      v18.V.Put(Num(0));
      H.Lookup('abcTerm.pos').V.Put(Num(0));
      v11.V.Put(Num(0));
      p58([TextValue('')]);
      p139([]);
      p60([Num(0)]);
      H.Lookup('abcTerm.REFRESH').V.Put(Bool(True));
      p143([]);
      p86([]);
      v22.V.Put(Builtin('ADR',[v20]));
      v148.V.Put(H.Call('Terminal.Reverse',[Num(1)]));
      if ArcBinary('>=',v148,Num(0)).V.Truth then begin
        v5.V.Put(Bool(True));
        v148.V.Put(H.Call('Terminal.Reverse',[v148]));
      end
      else begin
        v5.V.Put(Bool(False));
      end;
    end;
    function p151(const A: array of ICell): ICell; { SaveScreen }
    var
      v152: ICell;
      v153: ICell;
      v154: ICell;
      tmp155: Integer;
      tmp156: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v152:=A[0].V.Clone;
      v153:=Scalar('INTEGER');
      v154:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      H.Call('Image.image0',[v154,TextValue(#37#100),v11]);
      v152.V.Invoke([v154]);
      v153.V.Put(Num(0));
      tmp155 := H.Lookup('abcDefs.SCRH').V.N;
      tmp156 := Num(1).V.N;
      while InLoop(v153,tmp155,tmp156) do begin
        ExCheckpoint;
        v152.V.Invoke([v6.V.Item(ArcBinary('MOD',ArcBinary('+',v153,v11),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1))).V.N)]);
        Advance(v153,tmp156);
      end;
      H.Call('Strings.Str1',[v154,v8]);
      v153.V.Put(Num(0));
      while Bool(ArcBinary('<',v153,Builtin('HIGH',[v154])).V.Truth and ArcBinary('#',v154.V.Item(v153.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v154.V.Item(v153.V.N),TextValue(#32)).V.Truth then begin
          v154.V.Item(v153.V.N).V.Put(TextValue(#95));
        end;
        Builtin('INC',[v153]);
      end;
      v152.V.Invoke([v154]);
    end;
    function p157(const A: array of ICell): ICell; { resScreen }
    var
      v158: ICell;
      v159: ICell;
      v160: ICell;
      v161: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v158:=A[0].V.Clone;
      v159:=Scalar('INTEGER');
      v160:=Scalar('INTEGER');
      v161:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v160.V.Put(v158.V.Invoke([v161]));
      if ArcBinary('<',v160,Num(0)).V.Truth then begin
        Exit(v160.V.Clone);
      end;
      v160.V.Put(H.Call('Image.GetNum',[v161,v159]));
      if ArcBinary('>=',v160,Num(0)).V.Truth then begin
        v11.V.Put(v159);
      end
      else begin
        Exit(ArcUnary('-',Num(1)).V.Clone);
      end;
      v159.V.Put(Num(0));
      while ArcBinary('<=',v159,H.Lookup('abcDefs.SCRH')).V.Truth do begin
        ExCheckpoint;
        v160.V.Put(v158.V.Invoke([v161]));
        if ArcBinary('<',v160,Num(0)).V.Truth then begin
          Exit(v160.V.Clone);
        end;
        H.Call('Strings.Str1',[v6.V.Item(ArcBinary('MOD',ArcBinary('+',v11,v159),ArcBinary('+',H.Lookup('abcDefs.SCRH'),Num(1))).V.N),v161]);
        Builtin('INC',[v159]);
      end;
      v160.V.Put(v158.V.Invoke([v161]));
      if ArcBinary('<',v160,Num(0)).V.Truth then begin
        Exit(v160.V.Clone);
      end;
      v159.V.Put(Num(0));
      while Bool(Bool(ArcBinary('<',v159,Builtin('HIGH',[v161])).V.Truth and ArcBinary('<=',v159,Builtin('HIGH',[v8])).V.Truth).V.Truth and ArcBinary('#',v161.V.Item(v159.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v161.V.Item(v159.V.N),TextValue(#95)).V.Truth then begin
          v8.V.Item(v159.V.N).V.Put(TextValue(#32));
        end
        else begin
          v8.V.Item(v159.V.N).V.Put(v161.V.Item(v159.V.N));
        end;
        Builtin('INC',[v159]);
      end;
      p70([]);
      Exit(Num(0).V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Num(16);
    v2:=ArcVector(Num(0),H.Lookup('abcTerm.HIGH.BOOLEAN'),ArcVector(Num(0),Num(4),Scalar('CHAR')));
    v3:=ArcVector(Num(0),H.Lookup('abcTerm.HIGH.BOOLEAN'),ArcVector(Num(0),Num(7),Scalar('CHAR')));
    v4:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v5:=Scalar('BOOLEAN');
    v6:=ArcVector(Num(0),H.Lookup('abcTerm.HIGH.Lines'),ArcVector(Num(0),Num(255),Scalar('CHAR')));
    v7:=ArcVector(Num(0),H.Lookup('abcTerm.HIGH.Lines'),Scalar('INTEGER'));
    v8:=ArcVector(Num(0),H.Lookup('abcTerm.HIGH.Lines'),Scalar('CHAR'));
    v9:=ArcVector(Num(0),Num(80),Scalar('CHAR'));
    v10:=Scalar('INTEGER');
    v11:=Scalar('INTEGER');
    v12:=Scalar('BOOLEAN');
    v13:=Scalar('BOOLEAN');
    v14:=Scalar('BOOLEAN');
    v15:=Scalar('BOOLEAN');
    v16:=Scalar('INTEGER');
    v17:=Scalar('INTEGER');
    v18:=Scalar('INTEGER');
    v19:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
    v20:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v21:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v22:=Scalar('ADDRESS');
    v23:=Scalar('ADDRESS');
    v85:=ArcVector(Num(0),Num(255),H.NewValue('abcTerm.keyProc'));
    v162:=Scalar('INTEGER');
    H.Call('Strings.Str1',[v2.V.Item(Bool(False).V.N),TextValue(#111#102#102)]);
    H.Call('Strings.Str1',[v2.V.Item(Bool(True).V.N),TextValue(#32#111#110)]);
    H.Call('Strings.Str1',[v3.V.Item(Bool(False).V.N),TextValue(#75#105#114#105#108)]);
    H.Call('Strings.Str1',[v3.V.Item(Bool(True).V.N),TextValue(#76#97#116#105#110)]);
    if Entry='onWrk' then Exit(p24(Args));
    if Entry='Info!' then Exit(p25(Args));
    if Entry='Info?' then Exit(p27(Args));
    if Entry='insStr' then Exit(p28(Args));
    if Entry='Write!' then Exit(p35(Args));
    if Entry='Roll!' then Exit(p37(Args));
    if Entry='Roll?' then Exit(p39(Args));
    if Entry='File!' then Exit(p40(Args));
    if Entry='Bell!' then Exit(p45(Args));
    if Entry='Bell?' then Exit(p47(Args));
    if Entry='latin!' then Exit(p48(Args));
    if Entry='latin?' then Exit(p50(Args));
    if Entry='RefreshInfo' then Exit(p51(Args));
    if Entry='SaveWrk' then Exit(p53(Args));
    if Entry='RestoreWrk' then Exit(p55(Args));
    if Entry='RefreshWrk' then Exit(p57(Args));
    if Entry='Prompt' then Exit(p58(Args));
    if Entry='ChoosLine' then Exit(p60(Args));
    if Entry='Home!' then Exit(p64(Args));
    if Entry='UP' then Exit(p65(Args));
    if Entry='DW' then Exit(p66(Args));
    if Entry='WriteStr' then Exit(p67(Args));
    if Entry='RefreshScreen' then Exit(p70(Args));
    if Entry='GetLine' then Exit(p76(Args));
    if Entry='Bell' then Exit(p78(Args));
    if Entry='WriteMess' then Exit(p79(Args));
    if Entry='MarkString' then Exit(p82(Args));
    if Entry='InitChars' then Exit(p86(Args));
    if Entry='MoveStart' then Exit(p95(Args));
    if Entry='MoveFin' then Exit(p96(Args));
    if Entry='MoveRight' then Exit(p99(Args));
    if Entry='MoveLeft' then Exit(p100(Args));
    if Entry='TabLeft' then Exit(p101(Args));
    if Entry='TabRight' then Exit(p105(Args));
    if Entry='CharIns' then Exit(p109(Args));
    if Entry='CharDel' then Exit(p110(Args));
    if Entry='Deleet' then Exit(p112(Args));
    if Entry='dummyKEY' then Exit(p113(Args));
    if Entry='Char' then Exit(p115(Args));
    if Entry='SwitchLat' then Exit(p117(Args));
    if Entry='final' then Exit(p118(Args));
    if Entry='dummy' then Exit(p119(Args));
    if Entry='StandReaction' then Exit(p120(Args));
    if Entry='StandRead' then Exit(p122(Args));
    if Entry='ReadWork' then Exit(p124(Args));
    if Entry='RollDown' then Exit(p130(Args));
    if Entry='ShowString' then Exit(p131(Args));
    if Entry='PoolString' then Exit(p135(Args));
    if Entry='PushString' then Exit(p137(Args));
    if Entry='InitInfo' then Exit(p139(Args));
    if Entry='SetReaction' then Exit(p140(Args));
    if Entry='InitOperate_Key' then Exit(p143(Args));
    if Entry='InitScreen' then Exit(p147(Args));
    if Entry='SaveScreen' then Exit(p151(Args));
    if Entry='resScreen' then Exit(p157(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['ASCII.BEL']);
  H.Require(['ASCII.DEL']);
  H.Require(['Heap.ALLOCATE']);
  H.Require(['Heap.DEALLOCATE']);
  H.Require(['Image.GetNum']);
  H.Require(['Image.image0']);
  H.Require(['Keyboard.ReadKey']);
  H.Require(['Keyboard.bronze']);
  H.Require(['Keyboard.cr']);
  H.Require(['Keyboard.del']);
  H.Require(['Keyboard.delc']);
  H.Require(['Keyboard.dw']);
  H.Require(['Keyboard.dwpg']);
  H.Require(['Keyboard.insc']);
  H.Require(['Keyboard.left']);
  H.Require(['Keyboard.lf']);
  H.Require(['Keyboard.lpull']);
  H.Require(['Keyboard.ltab']);
  H.Require(['Keyboard.newln']);
  H.Require(['Keyboard.right']);
  H.Require(['Keyboard.rpull']);
  H.Require(['Keyboard.rtab']);
  H.Require(['Keyboard.up']);
  H.Require(['Keyboard.uppg']);
  H.Require(['Misc.Bold']);
  H.Require(['Misc.Kiril?']);
  H.Require(['Misc.Latin?']);
  H.Require(['Misc.Special?']);
  H.Require(['Strings.App']);
  H.Require(['Strings.AppStr']);
  H.Require(['Strings.DelCh']);
  H.Require(['Strings.InsCh']);
  H.Require(['Strings.Len']);
  H.Require(['Strings.Str0']);
  H.Require(['Strings.Str1']);
  H.Require(['Strings.SubStr']);
  H.Require(['Strings.Truncate']);
  H.Require(['Terminal.Clear']);
  H.Require(['Terminal.ClearLine']);
  H.Require(['Terminal.DC']);
  H.Require(['Terminal.Home']);
  H.Require(['Terminal.IC']);
  H.Require(['Terminal.Left']);
  H.Require(['Terminal.Reverse']);
  H.Require(['Terminal.RollDw']);
  H.Require(['Terminal.SetCrs']);
  H.Require(['Terminal.Write']);
  H.Require(['Terminal.WriteString']);
  H.Require(['Terminal.print']);
  H.Require(['abcDefs.INFO']);
  H.Require(['abcDefs.LFTM']);
  H.Require(['abcDefs.SCR']);
  H.Require(['abcDefs.SCRH']);
  H.Require(['abcDefs.SCRW']);
  H.Require(['abcDefs.WRK']);
  H.Require(['abcTerm.FINAL']);
  H.Require(['abcTerm.HIGH.BOOLEAN']);
  H.Require(['abcTerm.HIGH.Lines']);
  H.Require(['abcTerm.REFRESH']);
  H.Require(['abcTerm.RefreshInfo']);
  H.Require(['abcTerm.RefreshWrk']);
  H.Require(['abcTerm.State']);
  H.Require(['abcTerm.Way']);
  H.Require(['abcTerm.char']);
  H.Require(['abcTerm.conf']);
  H.Require(['abcTerm.getString']);
  H.Require(['abcTerm.keyProc']);
  H.Require(['abcTerm.new']);
  H.Require(['abcTerm.normal']);
  H.Require(['abcTerm.old']);
  H.Require(['abcTerm.pos']);
  H.Require(['abcTerm.strProc']);
  H.Require(['abcTerm.str_work']);
  H.Require(['abcTerm.update']);
  Result:=Main([]);
end;
end.
