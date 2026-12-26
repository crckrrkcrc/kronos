unit ww_lp;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { ww_lp }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v43: ICell;
    function p8(const A: array of ICell): ICell; { out }
    var
      v9: ICell;
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v9:=A[0].V.Clone;
      v10:=A[1].V.Clone;
      Result:=H.Call('ww_lp.CODE.out.3bb4221452',A);
    end;
    function p11(const A: array of ICell): ICell; { inp }
    var
      v12: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v12:=A[0].V.Clone;
      Result:=H.Call('ww_lp.CODE.inp.c9a459984f',A);
    end;
    function p13(const A: array of ICell): ICell; { write }
    var
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v14:=A[0].V.Clone;
      if ArcBinary('IN',Num(2),p11([v7])).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#76#80#32#105#115#32#105#110#32#101#114#114#111#114#32#115#116#97#116#101#46#92#110)]);
        repeat
          ExCheckpoint;
        until ArcUnary('NOT',ArcBinary('IN',Num(2),p11([v7]))).V.Truth;
      end;
      p8([v5,v14]);
      repeat
        ExCheckpoint;
      until ArcBinary('IN',Num(1),p11([v7])).V.Truth;
      p8([v4,AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(3),nil),Num(2),nil),Num(1),nil),Num(0),nil)]);
      repeat
        ExCheckpoint;
      until ArcUnary('NOT',ArcBinary('IN',Num(1),p11([v7]))).V.Truth;
      p8([v4,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(3),nil),Num(2),nil),Num(1),nil)]);
    end;
    function p15(const A: array of ICell): ICell; { Init_LP }
    begin
      Result:=nil;
      CheckCount(A,0);
      p8([v4,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(1),nil),Num(0),nil)]);
      p8([v4,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(3),nil),Num(2),nil),Num(1),nil)]);
      p8([v4,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(3),nil),Num(2),nil),Num(0),nil)]);
      p8([v4,AddRange(AddRange(Scalar('BITSET'),Num(3),nil),Num(0),nil)]);
      p8([v4,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(3),nil),Num(1),nil),Num(0),nil)]);
    end;
    function p16(const A: array of ICell): ICell; { DrvRd }
    var
      v17: ICell;
      v18: ICell;
      v19: ICell;
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v17:=A[0].V.Clone;
      v18:=A[1].V.Clone;
      v19:=A[2].V.Clone;
      v20:=A[3].V.Clone;
      Exit(Bool(False).V.Clone);
    end;
    function p21(const A: array of ICell): ICell; { DrvWr }
    var
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
      tmp27: Integer;
      tmp28: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v22:=A[0].V.Clone;
      v23:=A[1].V.Clone;
      v24:=A[2].V.Clone;
      v25:=A[3].V.Clone;
      v26:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v1]);
      v26.V.Put(Num(0));
      tmp27 := ArcBinary('-',v25,Num(1)).V.N;
      tmp28 := Num(1).V.N;
      while InLoop(v26,tmp27,tmp28) do begin
        ExCheckpoint;
        p13([v24.V.Deref.V.Item(v26.V.N)]);
        Advance(v26,tmp28);
      end;
      H.Call('Scheduler.ExitGate',[v1]);
      Exit(Bool(False).V.Clone);
    end;
    function p29(const A: array of ICell): ICell; { DrvCFE }
    var
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
      tmp36: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v30:=A[0].V.Clone;
      v31:=A[1].V.Clone;
      v32:=A[2].V.Clone;
      v33:=Scalar('ADDRESS');
      v34:=Scalar('INTEGER');
      v35:=Scalar('INTEGER');
      tmp36 := v31.V.Clone;
      if Matches(tmp36,Num(0),nil) then begin
        StoreValue(v32.V.Deref,Num(0));
      end else
      if Matches(tmp36,Num(1),nil) then begin
        if ArcBinary('#',v32,Scalar('ADDRESS')).V.Truth then begin
          v33.V.Put(v32);
          StoreValue(v33.V.Deref,v3);
        end;
      end else
      if Matches(tmp36,Num(4),nil) then begin
        p15([]);
      end else
      if Matches(tmp36,Num(10),nil) then begin
      end else
      if Matches(tmp36,Num(21),nil) then begin
        H.Call('Scheduler.EnterGate',[v2]);
      end else
      if Matches(tmp36,Num(22),nil) then begin
        H.Call('Scheduler.ExitGate',[v2]);
      end else
      begin
        Exit(H.Lookup('FsPublic.NoSuchCFE').V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p37(const A: array of ICell): ICell; { parms }
    var
      v38: ICell;
      v39: ICell;
      v40: ICell;
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v38:=H.NewValue('Scheduler.ProcessId');
      v39:=Scalar('INTEGER');
      v40:=Scalar('INTEGER');
      v41:=Scalar('ADDRESS');
      v38.V.Put(H.Call('Scheduler.MyTask',[]));
      v39.V.Put(Num(0));
      v40.V.Put(Num(0));
      v41.V.Put(v38.V.Deref.V.Field('ParmLink'));
      while Bool(ArcBinary('<',v40,Builtin('HIGH',[v41.V.Deref])).V.Truth and ArcBinary('=',v41.V.Deref.V.Item(v40.V.N),TextValue(#32)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v40]);
      end;
      while Bool(Bool(Bool(ArcBinary('<',v39,Num(2)).V.Truth and ArcBinary('<=',v40,Builtin('HIGH',[v41.V.Deref])).V.Truth).V.Truth and ArcBinary('#',v41.V.Deref.V.Item(v40.V.N),Character(0)).V.Truth).V.Truth and ArcBinary('#',v41.V.Deref.V.Item(v40.V.N),TextValue(#32)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v3.V.Item(v39.V.N).V.Put(v41.V.Deref.V.Item(v40.V.N));
        Builtin('INC',[v40]);
        Builtin('INC',[v39]);
      end;
      if ArcBinary('=',v3,TextValue('')).V.Truth then begin
        v3.V.Put(TextValue(#108#112));
      end
      else begin
        v3.V.Item(Num(2).V.N).V.Put(Character(0));
      end;
    end;
    function p42(const A: array of ICell): ICell; { Finish }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Scheduler.EnterGate',[v1]);
      if H.Call('FsDrv.RemDriver',[v3]).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#76#80#73#54#69#80#83#79#78#58#32#67#97#110#39#116#32#114#101#109#111#118#101#32#109#121#115#101#108#102#33#92#110)]);
      end;
      p8([v4,AddRange(AddRange(Scalar('BITSET'),Num(3),nil),Num(2),nil)]);
      H.Call('Scheduler.ExitGate',[v1]);
    end;
  begin
    Result:=nil;
    v1:=H.NewValue('Scheduler.Gate');
    v2:=H.NewValue('Scheduler.Gate');
    v3:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
    v4:=ArcBinary('<<',Num(22),Num(30));
    v5:=ArcBinary('<<',Num(16),Num(30));
    v6:=ArcBinary('<<',Num(18),Num(30));
    v7:=ArcBinary('<<',Num(20),Num(30));
    v43:=H.NewValue('Scheduler.Signal');
    H.Call('Scheduler.InitGate',[v2]);
    H.Call('Scheduler.InitGate',[v1]);
    p37([]);
    if H.Call('FsDrv.IamDriver',[v3,AddRange(Scalar('BITSET'),Num(0),nil),H.Lookup('FsDrv.serial'),Callback(@p16),Callback(@p21),Callback(@p29)]).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#67#97#110#32#110#111#116#32#105#110#115#116#97#108#97#116#101#32#100#114#105#118#101#114#46#92#110)]);
      Builtin('HALT',[Num(1)]);
    end;
    H.Call('Resource.Final',[Callback(@p42)]);
    H.Call('Scheduler.InitSignal',[v43]);
    H.Call('Scheduler.Wait',[v43]);
    if Entry='out' then Exit(p8(Args));
    if Entry='inp' then Exit(p11(Args));
    if Entry='write' then Exit(p13(Args));
    if Entry='Init_LP' then Exit(p15(Args));
    if Entry='DrvRd' then Exit(p16(Args));
    if Entry='DrvWr' then Exit(p21(Args));
    if Entry='DrvCFE' then Exit(p29(Args));
    if Entry='parms' then Exit(p37(Args));
    if Entry='Finish' then Exit(p42(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['FsDrv.IamDriver']);
  H.Require(['FsDrv.RemDriver']);
  H.Require(['FsDrv.serial']);
  H.Require(['FsPublic.NoSuchCFE']);
  H.Require(['Resource.Final']);
  H.Require(['Scheduler.EnterGate']);
  H.Require(['Scheduler.ExitGate']);
  H.Require(['Scheduler.Gate']);
  H.Require(['Scheduler.InitGate']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.MyTask']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Wait']);
  H.Require(['Terminal.print']);
  H.Require(['ww_lp.CODE.inp.c9a459984f']);
  H.Require(['ww_lp.CODE.out.3bb4221452']);
  Result:=Main([]);
end;
end.
