unit ns_bcb;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { ns_bcb }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    function p5(const A: array of ICell): ICell; { vis_bcb }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#109#97#103#105#99#32#61#32#37#56#36#104#92#110),H.Lookup('ns_bcb.bcb').V.Deref.V.Field('magic')]);
      if ArcBinary('#',H.Lookup('ns_bcb.bcb').V.Deref.V.Field('magic'),Num(1879535623)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#42#42#42#32#105#108#108#101#103#97#108#32#109#97#103#105#99#32#42#42#42#92#110)]);
      end;
      H.Call('Terminal.print',[TextValue(#102#114#101#101#32#32#61#32#37#56#36#104#92#110),H.Lookup('ns_bcb.bcb').V.Deref.V.Field('free')]);
      H.Call('Terminal.print',[TextValue(#99#121#99#108#101#32#61#32#37#56#36#104#92#110),H.Lookup('ns_bcb.bcb').V.Deref.V.Field('cycle')]);
      H.Call('Terminal.print',[TextValue(#99#109#100#32#32#32#61#32#37#56#36#104#92#110),H.Lookup('ns_bcb.bcb').V.Deref.V.Field('cmd')]);
      H.Call('Terminal.print',[TextValue(#116#111#32#32#32#32#61#32#37#56#36#104#92#110),H.Lookup('ns_bcb.bcb').V.Deref.V.Field('to')]);
      H.Call('Terminal.print',[TextValue(#102#114#111#109#32#32#61#32#37#56#36#104#92#110),H.Lookup('ns_bcb.bcb').V.Deref.V.Field('from')]);
      H.Call('Terminal.print',[TextValue(#108#101#110#32#32#32#61#32#37#56#36#104#92#110),H.Lookup('ns_bcb.bcb').V.Deref.V.Field('len')]);
      H.Call('Terminal.print',[TextValue(#114#101#115#32#32#32#61#32#37#56#36#104#92#110),H.Lookup('ns_bcb.bcb').V.Deref.V.Field('res')]);
    end;
    function p6(const A: array of ICell): ICell; { trb }
    var
      v7: ICell;
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v7:=A[0].V.Clone;
      v8:=A[1].V.Clone;
      Result:=H.Call('ns_bcb.CODE.trb.1735130509',A);
    end;
    function p9(const A: array of ICell): ICell; { wait }
    var
      v10: ICell;
      tmp11: Integer;
      tmp12: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v10:=Scalar('INTEGER');
      while ArcBinary('=',p6([Num(0),v4]),Num(0)).V.Truth do begin
        ExCheckpoint;
        v10.V.Put(Num(0));
        tmp11 := Num(100).V.N;
        tmp12 := Num(1).V.N;
        while InLoop(v10,tmp11,tmp12) do begin
          ExCheckpoint;
          Advance(v10,tmp12);
        end;
      end;
    end;
    function p13(const A: array of ICell): ICell; { exec }
    begin
      Result:=nil;
      CheckCount(A,0);
      StoreValue(v3.V.Deref.V.Item(v4.V.N),Character(1));
    end;
    function p14(const A: array of ICell): ICell; { move }
    var
      v15: ICell;
      v16: ICell;
      v17: ICell;
      v18: ICell;
      tmp19: Integer;
      tmp20: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v15:=A[0].V.Clone;
      v16:=A[1].V.Clone;
      v17:=A[2].V.Clone;
      v18:=Scalar('INTEGER');
      p9([]);
      StoreValue(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('to'),v15);
      StoreValue(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('from'),v16);
      StoreValue(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('len'),v17);
      StoreValue(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('cmd'),Num(2));
      StoreValue(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('free'),Bool(True));
      repeat
        ExCheckpoint;
        v18.V.Put(Num(0));
        tmp19 := Num(1000).V.N;
        tmp20 := Num(1).V.N;
        while InLoop(v18,tmp19,tmp20) do begin
          ExCheckpoint;
          Advance(v18,tmp20);
        end;
        p9([]);
        v18.V.Put(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('cmd'));
        StoreValue(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('free'),Bool(True));
      until ArcBinary('=',v18,Num(0)).V.Truth;
    end;
    function p21(const A: array of ICell): ICell; { call }
    var
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
      tmp26: Integer;
      tmp27: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v22:=A[0].V.Clone;
      v23:=A[1];
      v24:=A[2];
      v25:=Scalar('INTEGER');
      p9([]);
      StoreValue(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('to'),v22);
      StoreValue(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('cmd'),Num(1));
      StoreValue(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('free'),Bool(True));
      v24.V.Put(H.Call('Time.sys_time',[H.Lookup('Time.milisec')]));
      repeat
        ExCheckpoint;
        v25.V.Put(Num(0));
        tmp26 := Num(1000).V.N;
        tmp27 := Num(1).V.N;
        while InLoop(v25,tmp26,tmp27) do begin
          ExCheckpoint;
          Advance(v25,tmp27);
        end;
        p9([]);
        v25.V.Put(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('cmd'));
        v23.V.Put(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('res'));
        StoreValue(H.Lookup('ns_bcb.bcb').V.Deref.V.Field('free'),Bool(True));
      until ArcBinary('=',v25,Num(0)).V.Truth;
      v24.V.Put(ArcBinary('-',H.Call('Time.sys_time',[H.Lookup('Time.milisec')]),v24));
    end;
    function p28(const A: array of ICell): ICell; { buf_def }
    var
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v29:=A[0].V.Clone;
      v30:=A[1];
      v31:=A[2];
      v32:=Scalar('INTEGER');
      v33:=Scalar('BOOLEAN');
      v32.V.Put(Num(1));
      H.Call('Strings.skip',[v29,v32,TextValue(#32)]);
      if ArcBinary('>',ArcBinary('+',v32,Num(4)),Builtin('HIGH',[v29])).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if Bool(Bool(Bool(Bool(ArcBinary('=',v29.V.Item(v32.V.N),TextValue(#78)).V.Truth and ArcBinary('=',v29.V.Item(ArcBinary('+',v32,Num(1)).V.N),TextValue(#83)).V.Truth).V.Truth and ArcBinary('=',v29.V.Item(ArcBinary('+',v32,Num(2)).V.N),TextValue(#51)).V.Truth).V.Truth and ArcBinary('=',v29.V.Item(ArcBinary('+',v32,Num(3)).V.N),TextValue(#50)).V.Truth).V.Truth and ArcBinary('=',v29.V.Item(ArcBinary('+',v32,Num(4)).V.N),TextValue(#32)).V.Truth).V.Truth then begin
        v32.V.Put(ArcBinary('+',v32,Num(5)));
      end
      else begin
        Exit(Bool(False).V.Clone);
      end;
      H.Call('Strings.skip',[v29,v32,TextValue(#32)]);
      H.Call('Strings.iscan',[v30,v29,v32,v33]);
      if ArcUnary('NOT',v33).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      H.Call('Strings.skip',[v29,v32,TextValue(#32)]);
      H.Call('Strings.iscan',[v31,v29,v32,v33]);
      if ArcUnary('NOT',v33).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if Bool(ArcBinary('<=',v32,Builtin('HIGH',[v29])).V.Truth and ArcBinary('=',v29.V.Item(v32.V.N),TextValue(#75)).V.Truth).V.Truth then begin
        v31.V.Put(ArcBinary('*',v31,Num(1024)));
      end;
      if ArcBinary('<=',v31,Num(0)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      Exit(Bool(True).V.Clone);
    end;
    function p34(const A: array of ICell): ICell; { init_buf }
    var
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v35:=Scalar('INTEGER');
      v36:=Scalar('ADDRESS');
      v37:=Scalar('STRING');
      v38:=Scalar('INTEGER');
      v35.V.Put(Num(0));
      while H.Call('osKernel.get_sys_parm',[v35,v37]).V.Truth do begin
        ExCheckpoint;
        if p28([v37,v36,v38]).V.Truth then begin
          H.Lookup('ns_bcb.buffer').V.Field('HIGH').V.Put(ArcBinary('-',v38,Num(1)));
          H.Lookup('ns_bcb.buffer').V.Field('ADR').V.Put(v36);
          H.Lookup('ns_bcb.buf_ma').V.Put(ArcBinary('+',ArcBinary('*',ArcBinary('-',v36,v1),Num(4)),Num(12582912)));
          H.Call('Terminal.print',[TextValue(#98#117#102#102#101#114#32#97#100#114#61#37#36#56#104#104#44#32#98#121#116#101#115#61#37#36#56#104#104#46#92#110),v36,v38]);
          Exit;
        end;
      end;
      H.Call('Terminal.print',[TextValue(#98#117#102#102#101#114#32#110#111#116#32#102#111#117#110#100#46#92#110)]);
      Builtin('HALT',[]);
    end;
    function p39(const A: array of ICell): ICell; { get_bcb }
    var
      v40: ICell;
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v40:=A[0].V.Clone;
      v41:=Scalar('INTEGER');
      v41.V.Put(ArcBinary('+',Num(1015824),ArcBinary('*',v40,Num(4))));
      v41.V.Put(ArcBinary('+',ArcBinary('+',Builtin('ORD',[v2.V.Deref.V.Item(v41.V.N)]),ArcBinary('*',Builtin('ORD',[v2.V.Deref.V.Item(ArcBinary('+',v41,Num(1)).V.N)]),Num(256))),Num(983040)));
      Builtin('ASSERT',[ArcBinary('=',ArcBinary('MOD',v41,Num(4)),Num(0))]);
      Exit(ArcBinary('+',v1,ArcBinary('DIV',v41,Num(4))).V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Num(15728640);
    v2:=Scalar('ADDRESS');
    v3:=Scalar('ADDRESS');
    v4:=Scalar('INTEGER');
    v3.V.Put(CastTo(Scalar('ADDRESS'),Num(0)));
    v2.V.Put(CastTo(Scalar('ADDRESS'),v1));
    H.Lookup('ns_bcb.bcb').V.Put(p39([Num(15)]));
    v4.V.Put(ArcBinary('+',ArcBinary('*',CastTo(Scalar('INTEGER'),H.Lookup('ns_bcb.bcb')),Num(4)),Num(4)));
    p34([]);
    if Entry='vis_bcb' then Exit(p5(Args));
    if Entry='trb' then Exit(p6(Args));
    if Entry='wait' then Exit(p9(Args));
    if Entry='exec' then Exit(p13(Args));
    if Entry='move' then Exit(p14(Args));
    if Entry='call' then Exit(p21(Args));
    if Entry='buf_def' then Exit(p28(Args));
    if Entry='init_buf' then Exit(p34(Args));
    if Entry='get_bcb' then Exit(p39(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Strings.iscan']);
  H.Require(['Strings.skip']);
  H.Require(['Terminal.print']);
  H.Require(['Time.milisec']);
  H.Require(['Time.sys_time']);
  H.Require(['ns_bcb.CODE.trb.1735130509']);
  H.Require(['ns_bcb.bcb']);
  H.Require(['ns_bcb.buf_ma']);
  H.Require(['ns_bcb.buffer']);
  H.Require(['osKernel.get_sys_parm']);
  Result:=Main([]);
end;
end.
