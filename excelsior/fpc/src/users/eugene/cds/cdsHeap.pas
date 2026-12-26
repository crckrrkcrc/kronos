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
    v7: ICell;
    v8: ICell;
    v9: ICell;
    v10: ICell;
    v11: ICell;
    v19: ICell;
    v20: ICell;
    function p5(const A: array of ICell): ICell; { Error }
    var
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v6:=A[0].V.Clone;
      H.Call('Image.image0',[H.Lookup('ModelPbl.Message'),TextValue(#37#115),v6]);
    end;
    function p12(const A: array of ICell): ICell; { Setter }
    var
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v13:=H.NewValue('Universe.ProcessDesc');
      while True do begin
        ExCheckpoint;
        v13.V.Put(H.Call('Universe.ProcessDesc',[v8]));
        StoreValue(v13.V.Deref.V.Field('H_reg'),v10);
        H.Call('SYSTEM.TRANSFER',[v7,v9]);
      end;
    end;
    function p14(const A: array of ICell): ICell; { SetH }
    var
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v15:=A[0].V.Clone;
      v10.V.Put(v15);
      H.Call('SYSTEM.TRANSFER',[v9,v7]);
    end;
    function p16(const A: array of ICell): ICell; { GetH }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(H.Call('Universe.ProcessDesc',[v8]).V.Deref.V.Field('H_reg').V.Clone);
    end;
    function p17(const A: array of ICell): ICell; { GetMyS }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('cdsHeap.CODE.GetMyS.2ce14c31ac',A);
    end;
    function p18(const A: array of ICell): ICell; { GetS }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('=',H.Call('KRONOS.MySelf',[]),v8).V.Truth then begin
        Exit(p17([]).V.Clone);
      end
      else begin
        Exit(H.Call('Universe.ProcessDesc',[v8]).V.Deref.V.Field('S_reg').V.Clone);
      end;
    end;
    function p21(const A: array of ICell): ICell; { next }
    var
      v22: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v22:=A[0].V.Clone;
      Result:=H.Call('cdsHeap.CODE.next.9d4df83d23',A);
    end;
    function p23(const A: array of ICell): ICell; { adr }
    var
      v24: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v24:=A[0].V.Clone;
      Result:=H.Call('cdsHeap.CODE.adr.78da4a596a',A);
    end;
    function p25(const A: array of ICell): ICell; { size }
    var
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v26:=A[0].V.Clone;
      Result:=H.Call('cdsHeap.CODE.size.9653f81093',A);
    end;
    function p27(const A: array of ICell): ICell; { ShowMem }
    var
      v28: ICell;
      v29: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v28:=Scalar('ADDRESS');
      v29:=Scalar('INTEGER');
      v28.V.Put(v19);
      v29.V.Put(ArcBinary('+',ArcBinary('-',p16([]),p18([])),Num(1)));
      H.Call('Terminal.print',[TextValue(#70#114#101#101#32#109#101#109#111#114#121#32#105#110#32#104#101#97#112#58#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#109#97#105#110#32#97#114#101#97#58#32#97#100#114#61#37#56#36#104#32#115#105#122#101#61#37#56#36#104#32#40#37#100#41#46#92#110),p18([]),v29,v29]);
      while ArcBinary('#',v28,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        H.Call('Terminal.print',[TextValue(#32#32#97#100#114#61#37#56#36#104#32#115#105#122#101#61#37#56#36#104#32#110#101#120#116#61#37#56#36#104#46#92#110),p23([v28]),p25([v28]),p21([v28])]);
        Builtin('INC',[v29,p25([v28])]);
        v28.V.Put(p21([v28]));
      end;
      H.Call('Terminal.print',[TextValue(#84#111#116#97#108#32#37#100#32#119#111#114#100#115#32#102#114#101#101#46#92#110),v29]);
    end;
    function p30(const A: array of ICell): ICell; { ALLOCATE }
    var
      v31: ICell;
      v32: ICell;
      v33: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v31:=A[0];
      v32:=A[1].V.Clone;
      v33:=Scalar('INTEGER');
      v33.V.Put(p16([]));
      v31.V.Put(ArcBinary('+',ArcBinary('-',v33,v32),Num(1)));
      if ArcBinary('<',ArcBinary('-',v31,p18([])),v1).V.Truth then begin
        v31.V.Put(Scalar('ADDRESS'));
        Exit;
      end;
      p14([ArcBinary('-',v31,Num(1))]);
    end;
    function p34(const A: array of ICell): ICell; { rALLOCATE }
    var
      v35: ICell;
      v36: ICell;
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v35:=A[0];
      v36:=A[1].V.Clone;
      v37:=Scalar('INTEGER');
      v37.V.Put(p16([]));
      v35.V.Put(ArcBinary('+',ArcBinary('-',v37,v36),Num(1)));
      if ArcBinary('<',ArcBinary('-',v35,p18([])),v2).V.Truth then begin
        v35.V.Put(Scalar('ADDRESS'));
        Exit;
      end;
      p14([ArcBinary('-',v37,v36)]);
    end;
    function p38(const A: array of ICell): ICell; { Allocate }
    var
      v39: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v39:=A[0];
      v40:=A[1].V.Clone;
      v41:=Scalar('ADDRESS');
      v42:=Scalar('INTEGER');
      v43:=Scalar('ADDRESS');
      v44:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('>',v40,Num(0))]);
      v44.V.Put(Builtin('ADR',[v19]));
      v41.V.Put(v19);
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',v41,Scalar('ADDRESS')).V.Truth then begin
          v42.V.Put(CastTo(Scalar('CARDINAL'),ArcBinary('-',CastTo(Scalar('BITSET'),ArcBinary('+',v40,Num(4095))),AddRange(Scalar('BITSET'),Num(0),Num(11)))));
          p30([v41,v42]);
          if ArcBinary('=',v41,Scalar('ADDRESS')).V.Truth then begin
            p5([v3]);
            v39.V.Put(Scalar('ADDRESS'));
            H.Call('ModelPbl.RaiseInMe',[H.Lookup('ModelPbl.MemoryOverflow')]);
          end;
          StoreValue(v41.V.Deref.V.Field('size'),v42);
          Break;
        end;
        if ArcBinary('>=',p25([v41]),v40).V.Truth then begin
          StoreValue(v44.V.Deref,p21([v41]));
          Break;
        end;
        v44.V.Put(p23([v41]));
        v41.V.Put(p21([v41]));
      end;
      v39.V.Put(ArcBinary('-',ArcBinary('+',p23([v41]),p25([v41])),v40));
      if ArcBinary('>',p25([v41]),v40).V.Truth then begin
        v43.V.Put(p23([v41]));
        H.Call('cdsHeap.Deallocate',[v43,ArcBinary('-',p25([v41]),v40)]);
      end;
      Exit;
    end;
    function p45(const A: array of ICell): ICell; { HardAllocate }
    var
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v50: ICell;
      v51: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v46:=A[0];
      v47:=A[1].V.Clone;
      v48:=Scalar('ADDRESS');
      v49:=Scalar('INTEGER');
      v50:=Scalar('ADDRESS');
      v51:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('>',v47,Num(0))]);
      v51.V.Put(Builtin('ADR',[v19]));
      v48.V.Put(v19);
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',v48,Scalar('ADDRESS')).V.Truth then begin
          v49.V.Put(CastTo(Scalar('CARDINAL'),ArcBinary('-',CastTo(Scalar('BITSET'),ArcBinary('+',v47,Num(4095))),AddRange(Scalar('BITSET'),Num(0),Num(11)))));
          p34([v48,v49]);
          if ArcBinary('=',v48,Scalar('ADDRESS')).V.Truth then begin
            p5([v3]);
            v46.V.Put(Scalar('ADDRESS'));
            H.Call('ModelPbl.RaiseInMe',[H.Lookup('ModelPbl.MemoryOverflow')]);
          end;
          StoreValue(v48.V.Deref.V.Field('size'),v49);
          Break;
        end;
        if ArcBinary('>=',p25([v48]),v47).V.Truth then begin
          StoreValue(v51.V.Deref,p21([v48]));
          Break;
        end;
        v51.V.Put(p23([v48]));
        v48.V.Put(p21([v48]));
      end;
      if ArcBinary('>',p25([v48]),v47).V.Truth then begin
        v50.V.Put(ArcBinary('+',p23([v48]),v47));
        H.Call('cdsHeap.Deallocate',[v50,ArcBinary('-',p25([v48]),v47)]);
      end;
      v46.V.Put(p23([v48]));
      Exit;
    end;
    function p52(const A: array of ICell): ICell; { Deallocate }
    var
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v53:=A[0];
      v54:=A[1].V.Clone;
      v55:=Scalar('ADDRESS');
      v56:=Scalar('INTEGER');
      v57:=Scalar('ADDRESS');
      v58:=Scalar('ADDRESS');
      v59:=Scalar('ADDRESS');
      Builtin('ASSERT',[ArcBinary('>',v54,Num(0))]);
      Builtin('ASSERT',[ArcBinary('#',v53,Scalar('ADDRESS'))]);
      v58.V.Put(v19);
      v59.V.Put(Builtin('ADR',[v19]));
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',p23([v58]),Scalar('ADDRESS')).V.Truth then begin
          Break;
        end
        else
        if ArcBinary('=',ArcBinary('+',v53,v54),p23([v58])).V.Truth then begin
          Builtin('INC',[v54,p25([v58])]);
          StoreValue(v59.V.Deref,p21([v58]));
          v58.V.Put(v59.V.Deref);
        end
        else
        if ArcBinary('<',v53,p23([v58])).V.Truth then begin
          Break;
        end
        else
        if ArcBinary('=',ArcBinary('+',p23([v58]),p25([v58])),v53).V.Truth then begin
          Builtin('INC',[v54,p25([v58])]);
          v53.V.Put(p23([v58]));
          StoreValue(v59.V.Deref,p21([v58]));
          v58.V.Put(v59.V.Deref);
        end
        else begin
          v59.V.Put(p23([v58]));
          v58.V.Put(p21([v58]));
        end;
      end;
      if ArcBinary('>',v54,Num(1)).V.Truth then begin
        StoreValue(v59.V.Deref,v53);
        StoreValue(v59.V.Deref.V.Deref.V.Field('next'),v58);
        StoreValue(v59.V.Deref.V.Deref.V.Field('size'),v54);
      end
      else begin
        StoreValue(v59.V.Deref,ArcUnary('-',v53));
        StoreValue(v53.V.Deref,v58);
      end;
      v53.V.Put(Scalar('ADDRESS'));
    end;
  begin
    Result:=nil;
    v1:=Num(5000);
    v2:=Num(4000);
    v3:=TextValue(#240#197#210#197#208#207#204#206#197#206#193#32#196#201#206#193#205#201#222#197#211#203#193#209#32#208#193#205#209#212#216#44#32#207#222#197#206#216#32#214#193#204#216#46#46#46#92#110);
    v4:=TextValue(#240#197#210#197#208#207#204#206#197#206#193#32#196#201#206#193#205#201#222#197#211#203#193#209#32#208#193#205#209#212#216#32#40#215#203#204#192#222#193#209#32#238#46#250#46#41#44#32#207#222#197#206#216#32#214#193#204#216#46#46#46#92#110);
    v7:=H.NewValue('SYSTEM.PROCESS');
    v8:=H.NewValue('SYSTEM.PROCESS');
    v9:=H.NewValue('SYSTEM.PROCESS');
    v10:=Scalar('INTEGER');
    v11:=ArcVector(Num(0),Num(49),Scalar('INTEGER'));
    v19:=Scalar('ADDRESS');
    v20:=Scalar('ADDRESS');
    H.Call('Universe.NewPrs',[Callback(@p12),Builtin('ADR',[v11]),Builtin('SIZE',[v11]),v7]);
    v8.V.Put(H.Call('KRONOS.MySelf',[]));
    v19.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(524288),ArcBinary('DIV',Num(0),Num(4)))));
    StoreValue(v19.V.Deref.V.Field('size'),ArcBinary('DIV',ArcBinary('-',Num(851952),Num(0)),Num(4)));
    StoreValue(v19.V.Deref.V.Field('next'),Scalar('ADDRESS'));
    if Entry='Error' then Exit(p5(Args));
    if Entry='Setter' then Exit(p12(Args));
    if Entry='SetH' then Exit(p14(Args));
    if Entry='GetH' then Exit(p16(Args));
    if Entry='GetMyS' then Exit(p17(Args));
    if Entry='GetS' then Exit(p18(Args));
    if Entry='next' then Exit(p21(Args));
    if Entry='adr' then Exit(p23(Args));
    if Entry='size' then Exit(p25(Args));
    if Entry='ShowMem' then Exit(p27(Args));
    if Entry='ALLOCATE' then Exit(p30(Args));
    if Entry='rALLOCATE' then Exit(p34(Args));
    if Entry='Allocate' then Exit(p38(Args));
    if Entry='HardAllocate' then Exit(p45(Args));
    if Entry='Deallocate' then Exit(p52(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Image.image0']);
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
