unit cdsHeap;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { cdsHeap }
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
    v17: ICell;
    v18: ICell;
    v58: ICell;
    function p10(const A: array of ICell): ICell; { Setter }
    var
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v11:=H.NewValue('Universe.ProcessDesc');
      while True do begin
        ExCheckpoint;
        v11.V.Put(H.Call('Universe.ProcessDesc',[v6]));
        StoreValue(v11.V.Deref.V.Field('H_reg'),v8);
        H.Call('SYSTEM.TRANSFER',[v5,v7]);
      end;
    end;
    function p12(const A: array of ICell): ICell; { SetH }
    var
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v13:=A[0].V.Clone;
      v8.V.Put(v13);
      H.Call('SYSTEM.TRANSFER',[v7,v5]);
    end;
    function p14(const A: array of ICell): ICell; { GetH }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(H.Call('Universe.ProcessDesc',[v6]).V.Deref.V.Field('H_reg').V.Clone);
    end;
    function p15(const A: array of ICell): ICell; { GetMyS }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('cdsHeap.CODE.GetMyS.2ce14c31ac',A);
    end;
    function p16(const A: array of ICell): ICell; { GetS }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('=',H.Call('KRONOS.MySelf',[]),v6).V.Truth then begin
        Exit(p15([]).V.Clone);
      end
      else begin
        Exit(H.Call('Universe.ProcessDesc',[v6]).V.Deref.V.Field('S_reg').V.Clone);
      end;
    end;
    function p19(const A: array of ICell): ICell; { next }
    var
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v20:=A[0].V.Clone;
      Result:=H.Call('cdsHeap.CODE.next.9d4df83d23',A);
    end;
    function p21(const A: array of ICell): ICell; { adr }
    var
      v22: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v22:=A[0].V.Clone;
      Result:=H.Call('cdsHeap.CODE.adr.78da4a596a',A);
    end;
    function p23(const A: array of ICell): ICell; { size }
    var
      v24: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v24:=A[0].V.Clone;
      Result:=H.Call('cdsHeap.CODE.size.9653f81093',A);
    end;
    function p25(const A: array of ICell): ICell; { ShowMem }
    var
      v26: ICell;
      v27: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v26:=Scalar('ADDRESS');
      v27:=Scalar('INTEGER');
      v26.V.Put(v17);
      v27.V.Put(ArcBinary('+',ArcBinary('-',p14([]),p16([])),Num(1)));
      H.Call('Terminal.print',[TextValue(#70#114#101#101#32#109#101#109#111#114#121#32#105#110#32#104#101#97#112#58#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#109#97#105#110#32#97#114#101#97#58#32#97#100#114#61#37#56#36#104#32#115#105#122#101#61#37#56#36#104#32#40#37#100#41#46#92#110),p16([]),v27,v27]);
      while ArcBinary('#',v26,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        H.Call('Terminal.print',[TextValue(#32#32#97#100#114#61#37#56#36#104#32#115#105#122#101#61#37#56#36#104#32#110#101#120#116#61#37#56#36#104#46#92#110),p21([v26]),p23([v26]),p19([v26])]);
        Builtin('INC',[v27,p23([v26])]);
        v26.V.Put(p19([v26]));
      end;
      H.Call('Terminal.print',[TextValue(#84#111#116#97#108#32#37#100#32#119#111#114#100#115#32#102#114#101#101#46#92#110),v27]);
    end;
    function p28(const A: array of ICell): ICell; { ALLOCATE }
    var
      v29: ICell;
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v29:=A[0];
      v30:=A[1].V.Clone;
      v31:=Scalar('INTEGER');
      v31.V.Put(p14([]));
      v29.V.Put(ArcBinary('+',ArcBinary('-',v31,v30),Num(1)));
      if ArcBinary('<',ArcBinary('-',v29,p16([])),v1).V.Truth then begin
        v29.V.Put(Scalar('ADDRESS'));
        Exit;
      end;
      p12([ArcBinary('-',v29,Num(1))]);
    end;
    function p32(const A: array of ICell): ICell; { rALLOCATE }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v33:=A[0];
      v34:=A[1].V.Clone;
      v35:=Scalar('INTEGER');
      v35.V.Put(p14([]));
      v33.V.Put(ArcBinary('+',ArcBinary('-',v35,v34),Num(1)));
      if ArcBinary('<',ArcBinary('-',v33,p16([])),v2).V.Truth then begin
        v33.V.Put(Scalar('ADDRESS'));
        Exit;
      end;
      p12([ArcBinary('-',v35,v34)]);
    end;
    function p36(const A: array of ICell): ICell; { Allocate }
    var
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v37:=A[0];
      v38:=A[1].V.Clone;
      v39:=Scalar('ADDRESS');
      v40:=Scalar('INTEGER');
      v41:=Scalar('ADDRESS');
      v42:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('>=',v38,Num(0))]);
      if ArcBinary('=',v38,Num(0)).V.Truth then begin
        v37.V.Put(Scalar('ADDRESS'));
        Exit;
      end;
      v42.V.Put(Builtin('ADR',[v17]));
      v39.V.Put(v17);
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',v39,Scalar('ADDRESS')).V.Truth then begin
          v40.V.Put(CastTo(Scalar('CARDINAL'),ArcBinary('-',CastTo(Scalar('BITSET'),ArcBinary('+',v38,Num(4095))),AddRange(Scalar('BITSET'),Num(0),Num(11)))));
          p28([v39,v40]);
          if ArcBinary('=',v39,Scalar('ADDRESS')).V.Truth then begin
            H.Lookup('ModelPbl.Message').V.Put(v3);
            v37.V.Put(Scalar('ADDRESS'));
            H.Call('ModelPbl.RaiseInMe',[H.Lookup('ModelPbl.MemoryOverflow')]);
          end;
          StoreValue(v39.V.Deref.V.Field('size'),v40);
          Break;
        end;
        if ArcBinary('>=',p23([v39]),v38).V.Truth then begin
          StoreValue(v42.V.Deref,p19([v39]));
          Break;
        end;
        v42.V.Put(p21([v39]));
        v39.V.Put(p19([v39]));
      end;
      v37.V.Put(ArcBinary('-',ArcBinary('+',p21([v39]),p23([v39])),v38));
      if ArcBinary('>',p23([v39]),v38).V.Truth then begin
        v41.V.Put(p21([v39]));
        H.Call('cdsHeap.Deallocate',[v41,ArcBinary('-',p23([v39]),v38)]);
      end;
      Exit;
    end;
    function p43(const A: array of ICell): ICell; { HardAllocate }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v44:=A[0];
      v45:=A[1].V.Clone;
      v46:=Scalar('ADDRESS');
      v47:=Scalar('INTEGER');
      v48:=Scalar('ADDRESS');
      v49:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('>',v45,Num(0))]);
      v49.V.Put(Builtin('ADR',[v17]));
      v46.V.Put(v17);
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',v46,Scalar('ADDRESS')).V.Truth then begin
          v47.V.Put(CastTo(Scalar('CARDINAL'),ArcBinary('-',CastTo(Scalar('BITSET'),ArcBinary('+',v45,Num(4095))),AddRange(Scalar('BITSET'),Num(0),Num(11)))));
          p32([v46,v47]);
          if ArcBinary('=',v46,Scalar('ADDRESS')).V.Truth then begin
            H.Lookup('ModelPbl.Message').V.Put(v4);
            v44.V.Put(Scalar('ADDRESS'));
            H.Call('ModelPbl.RaiseInMe',[H.Lookup('ModelPbl.MemoryOverflow')]);
          end;
          StoreValue(v46.V.Deref.V.Field('size'),v47);
          Break;
        end;
        if ArcBinary('>=',p23([v46]),v45).V.Truth then begin
          StoreValue(v49.V.Deref,p19([v46]));
          Break;
        end;
        v49.V.Put(p21([v46]));
        v46.V.Put(p19([v46]));
      end;
      if ArcBinary('>',p23([v46]),v45).V.Truth then begin
        v48.V.Put(ArcBinary('+',p21([v46]),v45));
        H.Call('cdsHeap.Deallocate',[v48,ArcBinary('-',p23([v46]),v45)]);
      end;
      v44.V.Put(p21([v46]));
      Exit;
    end;
    function p50(const A: array of ICell): ICell; { Deallocate }
    var
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v51:=A[0];
      v52:=A[1].V.Clone;
      v53:=Scalar('ADDRESS');
      v54:=Scalar('INTEGER');
      v55:=Scalar('ADDRESS');
      v56:=Scalar('ADDRESS');
      v57:=Scalar('ADDRESS');
      if ArcBinary('=',v52,Num(0)).V.Truth then begin
        v51.V.Put(Scalar('ADDRESS'));
        Exit;
      end;
      v56.V.Put(v17);
      v57.V.Put(Builtin('ADR',[v17]));
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',ArcBinary('+',v51,v52),p21([v56])).V.Truth then begin
          Builtin('INC',[v52,p23([v56])]);
          StoreValue(v57.V.Deref,p19([v56]));
          v56.V.Put(v57.V.Deref);
        end
        else
        if ArcBinary('<',v51,p21([v56])).V.Truth then begin
          Break;
        end
        else
        if ArcBinary('=',ArcBinary('+',p21([v56]),p23([v56])),v51).V.Truth then begin
          Builtin('INC',[v52,p23([v56])]);
          v51.V.Put(p21([v56]));
          StoreValue(v57.V.Deref,p19([v56]));
          v56.V.Put(v57.V.Deref);
        end
        else begin
          v57.V.Put(p21([v56]));
          v56.V.Put(p19([v56]));
        end;
      end;
      if ArcBinary('>',v52,Num(1)).V.Truth then begin
        StoreValue(v57.V.Deref,v51);
        StoreValue(v57.V.Deref.V.Deref.V.Field('next'),v56);
        StoreValue(v57.V.Deref.V.Deref.V.Field('size'),v52);
      end
      else begin
        StoreValue(v57.V.Deref,ArcUnary('-',v51));
        StoreValue(v51.V.Deref,v56);
      end;
      v51.V.Put(Scalar('ADDRESS'));
      if ArcBinary('>=',p23([v17]),Num(4096)).V.Truth then begin
        v8.V.Put(p14([]));
        if ArcBinary('=',ArcBinary('+',v8,Num(1)),p21([v17])).V.Truth then begin
          p12([ArcBinary('+',v8,p23([v17]))]);
          v17.V.Put(p19([v17]));
        end;
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(10000);
    v2:=Num(5000);
    v3:=TextValue(#240#197#210#197#208#207#204#206#197#206#193#32#196#201#206#193#205#201#222#197#211#203#193#209#32#208#193#205#209#212#216#44#32#207#222#197#206#216#32#214#193#204#216#46#46#46#92#110);
    v4:=TextValue(#240#197#210#197#208#207#204#206#197#206#193#32#196#201#206#193#205#201#222#197#211#203#193#209#32#208#193#205#209#212#216#32#40#215#203#204#192#222#193#209#32#238#46#250#46#41#44#32#207#222#197#206#216#32#214#193#204#216#46#46#46#92#110);
    v5:=H.NewValue('SYSTEM.PROCESS');
    v6:=H.NewValue('SYSTEM.PROCESS');
    v7:=H.NewValue('SYSTEM.PROCESS');
    v8:=Scalar('INTEGER');
    v9:=ArcVector(Num(0),Num(49),Scalar('INTEGER'));
    v17:=Scalar('ADDRESS');
    v18:=Scalar('ADDRESS');
    v58:=Scalar('INTEGER');
    H.Call('Universe.NewPrs',[Callback(@p10),Builtin('ADR',[v9]),Builtin('SIZE',[v9]),v5]);
    v6.V.Put(H.Call('KRONOS.MySelf',[]));
    v17.V.Put(Scalar('ADDRESS'));
    v58.V.Put(ArcBinary('-',ArcBinary('-',ArcBinary('+',ArcBinary('-',p14([]),p16([])),Num(1)),v1),Num(100000)));
    if ArcBinary('>',v58,Num(1)).V.Truth then begin
      p28([v17,v58]);
    end;
    if ArcBinary('#',v17,Scalar('ADDRESS')).V.Truth then begin
      StoreValue(v17.V.Deref.V.Field('size'),v58);
      StoreValue(v17.V.Deref.V.Field('next'),Scalar('ADDRESS'));
    end;
    if Entry='Setter' then Exit(p10(Args));
    if Entry='SetH' then Exit(p12(Args));
    if Entry='GetH' then Exit(p14(Args));
    if Entry='GetMyS' then Exit(p15(Args));
    if Entry='GetS' then Exit(p16(Args));
    if Entry='next' then Exit(p19(Args));
    if Entry='adr' then Exit(p21(Args));
    if Entry='size' then Exit(p23(Args));
    if Entry='ShowMem' then Exit(p25(Args));
    if Entry='ALLOCATE' then Exit(p28(Args));
    if Entry='rALLOCATE' then Exit(p32(Args));
    if Entry='Allocate' then Exit(p36(Args));
    if Entry='HardAllocate' then Exit(p43(Args));
    if Entry='Deallocate' then Exit(p50(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['KRONOS.MySelf']);
  H.Require(['ModelPbl.MemoryOverflow']);
  H.Require(['ModelPbl.Message']);
  H.Require(['ModelPbl.RaiseInMe']);
  H.Require(['SYSTEM.PROCESS']);
  H.Require(['SYSTEM.TRANSFER']);
  H.Require(['Terminal.print']);
  H.Require(['Universe.NewPrs']);
  H.Require(['Universe.ProcessDesc']);
  H.Require(['cdsHeap.CODE.GetMyS.2ce14c31ac']);
  H.Require(['cdsHeap.CODE.adr.78da4a596a']);
  H.Require(['cdsHeap.CODE.next.9d4df83d23']);
  H.Require(['cdsHeap.CODE.size.9653f81093']);
  H.Require(['cdsHeap.Deallocate']);
  H.Require(['cdsHeap.body']);
  Result:=Main([]);
end;
end.
