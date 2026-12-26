unit cdsEmul;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { cdsEmul }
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
    v26: ICell;
    v48: ICell;
    v49: ICell;
    v50: ICell;
    tmp67: Integer;
    tmp68: Integer;
    function p11(const A: array of ICell): ICell; { NewIvent }
    var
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
    begin
      Result:=nil;
      CheckCount(A,3);
      v12:=A[0].V.Clone;
      v13:=A[1].V.Clone;
      v14:=A[2].V.Clone;
      v15:=H.NewValue('Model.Object');
      v16:=H.NewValue('Model.Object');
      v17:=Scalar('BOOLEAN');
      v18:=Scalar('ADDRESS');
      v19:=Scalar('ADDRESS');
      v20:=Scalar('ADDRESS');
      v21:=Scalar('ADDRESS');
      if ArcBinary('>',v12,Num(0)).V.Truth then begin
        v15.V.Put(H.Call('Model.Lget',[v8.V.Deref.V.Field('Pins'),ArcBinary('-',v12,Num(1))]));
        v16.V.Put(v15.V.Deref.V.Field('Signal'));
        if ArcBinary('=',v16,Scalar('ADDRESS')).V.Truth then begin
          Exit;
        end;
        if ArcBinary('=',v16.V.Deref.V.Field('Name'),TextValue(#46#46#102#114#101#101#46#46)).V.Truth then begin
          Exit;
        end;
        if ArcBinary('=',v5,Num(0)).V.Truth then begin
          H.Call('Terminal.print',[v2]);
          Builtin('HALT',[]);
        end;
        Builtin('DEC',[v5]);
        v18.V.Put(v4.V.Item(v5.V.N));
        StoreValue(v18.V.Deref.V.Field('sig'),v16);
        StoreValue(v18.V.Deref.V.Field('pin'),Num(1));
      end
      else begin
        if ArcBinary('=',v5,Num(0)).V.Truth then begin
          H.Call('Terminal.print',[v2]);
          Builtin('HALT',[]);
        end;
        Builtin('DEC',[v5]);
        v18.V.Put(v4.V.Item(v5.V.N));
        StoreValue(v18.V.Deref.V.Field('sig'),v8);
        StoreValue(v18.V.Deref.V.Field('pin'),v12);
      end;
      StoreValue(v18.V.Deref.V.Field('state'),v14);
      StoreValue(v18.V.Deref.V.Field('pTime'),ArcBinary('+',H.Lookup('cdsEmul.TMps'),v13));
      StoreValue(v18.V.Deref.V.Field('mTime'),H.Lookup('cdsEmul.TMms'));
      while ArcBinary('>=',v18.V.Deref.V.Field('pTime'),v10).V.Truth do begin
        ExCheckpoint;
        Builtin('DEC',[v18.V.Deref.V.Field('pTime'),v10]);
        Builtin('INC',[v18.V.Deref.V.Field('mTime')]);
      end;
      v19.V.Put(v6);
      v21.V.Put(Builtin('ADR',[v6]));
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',v19,Scalar('ADDRESS')).V.Truth then begin
          Break;
        end;
        if ArcBinary('#',ArcBinary('+',CastTo(Scalar('BITSET'),ArcBinary('>',v19.V.Deref.V.Field('mTime'),v18.V.Deref.V.Field('mTime'))),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('=',v19.V.Deref.V.Field('mTime'),v18.V.Deref.V.Field('mTime'))),CastTo(Scalar('BITSET'),ArcBinary('>=',v19.V.Deref.V.Field('pTime'),v18.V.Deref.V.Field('pTime'))))),Scalar('BITSET')).V.Truth then begin
          Break;
        end;
        v21.V.Put(Builtin('ADR',[v19.V.Deref.V.Field('fwd')]));
        v19.V.Put(v19.V.Deref.V.Field('fwd'));
      end;
      StoreValue(v18.V.Deref.V.Field('fwd'),v19);
      StoreValue(v21.V.Deref,v18);
    end;
    function p22(const A: array of ICell): ICell; { State? }
    var
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v23:=A[0].V.Clone;
      Exit(CastTo(Scalar('BOOLEAN'),H.Call('Model.Lget',[v8.V.Deref.V.Field('Pins'),ArcBinary('-',v23,Num(1))]).V.Deref.V.Field('State')).V.Clone);
    end;
    function p24(const A: array of ICell): ICell; { InitPin }
    var
      v25: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v25:=A[0].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',H.Call('Model.Tag',[v25]),H.Lookup('cdsEmul.pin'))]);
      StoreValue(v25.V.Deref.V.Field('State'),CastTo(Scalar('INTEGER'),H.Lookup('cdsEmul.Undef')));
    end;
    function p27(const A: array of ICell): ICell; { CalcNext }
    var
      v28: ICell;
      v29: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v28:=A[0].V.Clone;
      v29:=H.NewValue('cdsEmul.JobPROC');
      v8.V.Put(v28.V.Deref.V.Field('Chip'));
      v29.V.Put(H.Call('cdsEmul.JobPROC',[v8.V.Deref.V.Field('cBefor')]));
      v29.V.Invoke([ArcBinary('+',v28.V.Deref.V.Field('No'),Num(1)),v26]);
    end;
    function p30(const A: array of ICell): ICell; { PinSt }
    var
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v31:=A[0].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',H.Call('Model.Tag',[v31]),H.Lookup('cdsEmul.pin'))]);
      StoreValue(v31.V.Deref.V.Field('State'),CastTo(Scalar('INTEGER'),v26));
    end;
    function p32(const A: array of ICell): ICell; { SetPin }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v33:=A[0].V.Clone;
      v34:=A[1].V.Clone;
      v35:=Scalar('BOOLEAN');
      v36:=H.NewValue('Model.Object');
      v37:=H.NewValue('Model.Object');
      v37.V.Put(H.Call('Model.Lget',[v8.V.Deref.V.Field('Pins'),ArcBinary('-',v33,Num(1))]));
      Builtin('ASSERT',[ArcBinary('#',v37,Scalar('ADDRESS'))]);
      if H.Call('Args.Flag?',[TextValue(#99)]).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#115#101#116#32#112#105#110#32#37#115#32#37#100#32#116#111#32#37#100#92#110),v8.V.Deref.V.Field('Name'),v33,v34]);
      end;
      if ArcBinary('#',CastTo(Scalar('BOOLEAN'),v37.V.Deref.V.Field('State')),v34).V.Truth then begin
        v35.V.Put(v26);
        v36.V.Put(v8);
        v26.V.Put(v34);
        if ArcBinary('#',v37.V.Deref.V.Field('Signal').V.Deref.V.Field('Name'),TextValue(#46#46#102#114#101#101#46#46)).V.Truth then begin
          H.Call('Model.Iterate',[v37.V.Deref.V.Field('Signal').V.Deref.V.Field('TiedPins'),Callback(@p30)]);
          H.Call('Model.Iterate',[v37.V.Deref.V.Field('Signal').V.Deref.V.Field('TiedPins'),Callback(@p27)]);
        end;
        v26.V.Put(v35);
        v8.V.Put(v36);
      end;
    end;
    function p38(const A: array of ICell): ICell; { CalcPin }
    var
      v39: ICell;
      v40: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v39:=A[0].V.Clone;
      v40:=H.NewValue('cdsEmul.JobPROC');
      Builtin('ASSERT',[ArcBinary('=',H.Call('Model.Tag',[v39]),H.Lookup('cdsEmul.pin'))]);
      if ArcBinary('=',CastTo(Scalar('BOOLEAN'),v39.V.Deref.V.Field('State')),H.Lookup('cdsEmul.Undef')).V.Truth then begin
        StoreValue(v39.V.Deref.V.Field('State'),CastTo(Scalar('INTEGER'),ArcBinary('#',v39.V.Deref.V.Field('Signal').V.Deref.V.Field('Name'),TextValue(#71#78#68))));
        v8.V.Put(v39.V.Deref.V.Field('Chip'));
        v40.V.Put(H.Call('cdsEmul.JobPROC',[v8.V.Deref.V.Field('cBefor')]));
        v40.V.Invoke([ArcBinary('+',v39.V.Deref.V.Field('No'),Num(1)),Bool(True)]);
      end;
    end;
    function p41(const A: array of ICell): ICell; { CreIvent }
    var
      v42: ICell;
      v43: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v42:=A[0].V.Clone;
      v43:=H.NewValue('cdsEmul.JobPROC');
      v8.V.Put(v42.V.Deref.V.Field('Chip'));
      v43.V.Put(H.Call('cdsEmul.JobPROC',[v8.V.Deref.V.Field('cInit')]));
      v43.V.Invoke([ArcBinary('+',v42.V.Deref.V.Field('No'),Num(1)),CastTo(Scalar('BOOLEAN'),v42.V.Deref.V.Field('State'))]);
    end;
    function p44(const A: array of ICell): ICell; { ShowPin }
    var
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v45:=A[0].V.Clone;
      H.Call('Terminal.print',[TextValue(#37#53#115#32#37#50#100#32#45#32#37#100#92#110),v45.V.Deref.V.Field('Chip').V.Deref.V.Field('Name'),ArcBinary('+',v45.V.Deref.V.Field('No'),Num(1)),v45.V.Deref.V.Field('State')]);
    end;
    function p46(const A: array of ICell): ICell; { AllPin }
    var
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v47:=A[0].V.Clone;
      if ArcBinary('#',H.Call('Model.Tag',[v47]),H.Lookup('cdsEmul.signal')).V.Truth then begin
        Exit;
      end;
      H.Call('Model.Iterate',[v47.V.Deref.V.Field('TiedPins'),v9]);
    end;
    function p51(const A: array of ICell): ICell; { CrePin }
    var
      v52: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v52:=A[0].V.Clone;
      StoreValue(v48.V.Deref.V.Item(v49.V.N),v52);
      Builtin('INC',[v49]);
    end;
    function p53(const A: array of ICell): ICell; { CreChain }
    var
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v54:=A[0].V.Clone;
      if ArcBinary('#',H.Call('Model.Tag',[v54]),H.Lookup('cdsEmul.signal')).V.Truth then begin
        Exit;
      end;
      H.Call('Model.setPoz',[v54,v49]);
      H.Call('Model.Iterate',[v54.V.Deref.V.Field('TiedPins'),Callback(@p51)]);
      Builtin('ASSERT',[ArcBinary('<',v49,v50)]);
      StoreValue(v48.V.Deref.V.Item(v49.V.N),Scalar('ADDRESS'));
      Builtin('INC',[v49]);
    end;
    function p55(const A: array of ICell): ICell; { ClcPin }
    var
      v56: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v56:=A[0].V.Clone;
      Builtin('INC',[v50]);
    end;
    function p57(const A: array of ICell): ICell; { ClcChain }
    var
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v58:=A[0].V.Clone;
      if ArcBinary('#',H.Call('Model.Tag',[v58]),H.Lookup('cdsEmul.signal')).V.Truth then begin
        Exit;
      end;
      H.Call('Model.Iterate',[v58.V.Deref.V.Field('TiedPins'),Callback(@p55)]);
      Builtin('INC',[v50]);
    end;
    function p59(const A: array of ICell): ICell; { CalculateState }
    var
      v60: ICell;
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v60:=A[0].V.Clone;
      v61:=Scalar('CHAR');
      H.Call('cdsEmulLib.InitEmulation',[v60]);
      v9.V.Put(Callback(@p24));
      H.Call('Model.Iterate',[v60.V.Deref.V.Field('All'),Callback(@p46)]);
      v9.V.Put(Callback(@p38));
      H.Call('Model.Iterate',[v60.V.Deref.V.Field('All'),Callback(@p46)]);
      if H.Call('Args.Flag?',[TextValue(#102)]).V.Truth then begin
        v9.V.Put(Callback(@p44));
        H.Call('Model.Iterate',[v60.V.Deref.V.Field('All'),Callback(@p46)]);
        H.Call('Terminal.print',[TextValue(#80#114#101#115#115#32#97#110#121#32#107#101#121#32#102#111#114#32#99#111#110#116#105#110#117#101#46#46#46#92#114)]);
        v61.V.Put(H.Call('Terminal.Read',[]));
        H.Call('Terminal.print',[TextValue(#92#110)]);
      end;
      v9.V.Put(Callback(@p41));
      H.Call('Model.Iterate',[v60.V.Deref.V.Field('All'),Callback(@p46)]);
      if ArcBinary('>',v50,Num(0)).V.Truth then begin
        H.Call('cdsHeap.Deallocate',[v48,v50]);
      end;
      v50.V.Put(Num(0));
      H.Call('Model.Iterate',[v60.V.Deref.V.Field('All'),Callback(@p57)]);
      H.Call('cdsHeap.Allocate',[v48,v50]);
      v49.V.Put(Num(0));
      H.Call('Model.Iterate',[v60.V.Deref.V.Field('All'),Callback(@p53)]);
    end;
    function p62(const A: array of ICell): ICell; { Emulate }
    var
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v63:=A[0].V.Clone;
      v64:=H.NewValue('cdsEmul.JobPROC');
      v65:=Scalar('INTEGER');
      v66:=H.NewValue('Model.Object');
      H.Lookup('cdsEmul.Stop').V.Put(Bool(False));
      while Bool(ArcBinary('#',v6,Scalar('ADDRESS')).V.Truth and ArcUnary('NOT',H.Lookup('cdsEmul.Stop')).V.Truth).V.Truth do begin
        ExCheckpoint;
        v7.V.Put(v6);
        v6.V.Put(v7.V.Deref.V.Field('fwd'));
        H.Lookup('cdsEmul.TMps').V.Put(v7.V.Deref.V.Field('pTime'));
        H.Lookup('cdsEmul.TMms').V.Put(v7.V.Deref.V.Field('mTime'));
        if ArcBinary('>',v7.V.Deref.V.Field('pin'),Num(0)).V.Truth then begin
          v65.V.Put(H.Call('Model.Poz',[v7.V.Deref.V.Field('sig')]));
          while ArcBinary('#',v48.V.Deref.V.Item(v65.V.N),Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            v66.V.Put(v48.V.Deref.V.Item(v65.V.N));
            Builtin('INC',[v65]);
            if ArcBinary('#',CastTo(Scalar('BOOLEAN'),v66.V.Deref.V.Field('State')),v7.V.Deref.V.Field('state')).V.Truth then begin
              v8.V.Put(v66.V.Deref.V.Field('Chip'));
              v64.V.Put(H.Call('cdsEmul.JobPROC',[v8.V.Deref.V.Field('cAfter')]));
              H.Lookup('cdsEmul.Value').V.Put(v8.V.Deref.V.Field('cValue'));
              v64.V.Invoke([ArcBinary('+',v66.V.Deref.V.Field('No'),Num(1)),v7.V.Deref.V.Field('state')]);
              StoreValue(v66.V.Deref.V.Field('State'),CastTo(Scalar('INTEGER'),v7.V.Deref.V.Field('state')));
            end;
          end;
        end
        else begin
          v8.V.Put(v7.V.Deref.V.Field('sig'));
          v64.V.Put(H.Call('cdsEmul.JobPROC',[v8.V.Deref.V.Field('cAfter')]));
          v64.V.Invoke([v7.V.Deref.V.Field('pin'),v7.V.Deref.V.Field('state')]);
        end;
        v4.V.Item(v5.V.N).V.Put(v7);
        Builtin('INC',[v5]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(1999);
    v2:=TextValue(#73#118#101#110#116#115#32#116#97#98#108#101#32#111#118#101#114#102#108#111#119#44#32#115#111#114#114#121#46#46#46#92#110);
    v3:=ArcVector(Num(0),v1,ArcRecord(['fwd','pTime','mTime','state','sig','pin'],[Scalar('ADDRESS'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BOOLEAN'),H.NewValue('Model.Object'),Scalar('INTEGER')]));
    v4:=ArcVector(Num(0),v1,Scalar('ADDRESS'));
    v5:=Scalar('INTEGER');
    v6:=Scalar('ADDRESS');
    v7:=Scalar('ADDRESS');
    v8:=H.NewValue('Model.Object');
    v9:=Scalar('PROC');
    v10:=Scalar('INTEGER');
    v26:=Scalar('BOOLEAN');
    v48:=Scalar('ADDRESS');
    v49:=Scalar('INTEGER');
    v50:=Scalar('INTEGER');
    v6.V.Put(Scalar('ADDRESS'));
    H.Lookup('cdsEmul.TMps').V.Put(Num(0));
    H.Lookup('cdsEmul.TMms').V.Put(Num(0));
    v10.V.Put(Num(1000000000));
    v5.V.Put(Num(0));
    tmp67 := v1.V.N;
    tmp68 := Num(1).V.N;
    while InLoop(v5,tmp67,tmp68) do begin
      ExCheckpoint;
      v4.V.Item(v5.V.N).V.Put(Builtin('ADR',[v3.V.Item(v5.V.N)]));
      Advance(v5,tmp68);
    end;
    v5.V.Put(ArcBinary('+',v1,Num(1)));
    v50.V.Put(Num(0));
    if Entry='NewIvent' then Exit(p11(Args));
    if Entry='State?' then Exit(p22(Args));
    if Entry='InitPin' then Exit(p24(Args));
    if Entry='CalcNext' then Exit(p27(Args));
    if Entry='PinSt' then Exit(p30(Args));
    if Entry='SetPin' then Exit(p32(Args));
    if Entry='CalcPin' then Exit(p38(Args));
    if Entry='CreIvent' then Exit(p41(Args));
    if Entry='ShowPin' then Exit(p44(Args));
    if Entry='AllPin' then Exit(p46(Args));
    if Entry='CrePin' then Exit(p51(Args));
    if Entry='CreChain' then Exit(p53(Args));
    if Entry='ClcPin' then Exit(p55(Args));
    if Entry='ClcChain' then Exit(p57(Args));
    if Entry='CalculateState' then Exit(p59(Args));
    if Entry='Emulate' then Exit(p62(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Args.Flag?']);
  H.Require(['Model.Iterate']);
  H.Require(['Model.Lget']);
  H.Require(['Model.Object']);
  H.Require(['Model.Poz']);
  H.Require(['Model.Tag']);
  H.Require(['Model.setPoz']);
  H.Require(['Terminal.Read']);
  H.Require(['Terminal.print']);
  H.Require(['cdsEmul.IventRec']);
  H.Require(['cdsEmul.JobPROC']);
  H.Require(['cdsEmul.Stop']);
  H.Require(['cdsEmul.TMms']);
  H.Require(['cdsEmul.TMps']);
  H.Require(['cdsEmul.Undef']);
  H.Require(['cdsEmul.Value']);
  H.Require(['cdsEmul.pin']);
  H.Require(['cdsEmul.signal']);
  H.Require(['cdsEmulLib.InitEmulation']);
  H.Require(['cdsHeap.Allocate']);
  H.Require(['cdsHeap.Deallocate']);
  Result:=Main([]);
end;
end.
