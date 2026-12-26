unit KB_GD;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { KB_GD }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v8: ICell;
    v25: ICell;
    function p9(const A: array of ICell): ICell; { setm }
    var
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v10:=A[0].V.Clone;
      Result:=H.Call('KB_GD.CODE.setm.f6f1f148ad',A);
    end;
    function p11(const A: array of ICell): ICell; { getm }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('KB_GD.CODE.getm.30891d1675',A);
    end;
    function p12(const A: array of ICell): ICell; { inp }
    var
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v13:=A[0].V.Clone;
      Result:=H.Call('KB_GD.CODE.inp.c9a459984f',A);
    end;
    function p14(const A: array of ICell): ICell; { out }
    var
      v15: ICell;
      v16: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v15:=A[0].V.Clone;
      v16:=A[1].V.Clone;
      Result:=H.Call('KB_GD.CODE.out.3bb4221452',A);
    end;
    function p17(const A: array of ICell): ICell; { reset }
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p18(const A: array of ICell): ICell; { ipt_proc }
    var
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v19:=Scalar('INTEGER');
    end;
    function p20(const A: array of ICell): ICell; { read }
    var
      v21: ICell;
      v22: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v21:=Scalar('BITSET');
      v22:=Scalar('CHAR');
      v21.V.Put(p11([]));
      p9([ArcBinary('-',v21,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      if ArcBinary('=',v7,v6).V.Truth then begin
        H.Call('Scheduler.Wait',[v8]);
      end;
      p9([v21]);
      v22.V.Put(v5.V.Item(v6.V.N));
      v6.V.Put(ArcBinary('MOD',ArcBinary('+',v6,Num(1)),ArcBinary('+',Builtin('HIGH',[v5]),Num(1))));
      Exit(v22.V.Clone);
    end;
    function p23(const A: array of ICell): ICell; { ini_ipt }
    begin
      Result:=nil;
      CheckCount(A,0);
      if H.Call('Scheduler.InsertAction',[Callback(@p18)]).V.Truth then begin
        Builtin('HALT',[Num(1)]);
      end;
    end;
    function p24(const A: array of ICell): ICell; { stop }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Scheduler.RemoveAction',[Callback(@p18)]);
    end;
  begin
    Result:=nil;
    v1:=ArcBinary('<<',Num(70),Num(30));
    v2:=ArcBinary('<<',Num(64),Num(30));
    v3:=ArcBinary('<<',Num(66),Num(30));
    v4:=ArcBinary('<<',Num(68),Num(30));
    v5:=ArcVector(Num(0),Num(99),Scalar('CHAR'));
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=H.NewValue('Scheduler.Signal');
    v25:=Scalar('CHAR');
    H.Call('Resource.Final',[Callback(@p24)]);
    H.Call('Scheduler.InitSignal',[v8]);
    v6.V.Put(Num(0));
    v7.V.Put(Num(0));
    p17([]);
    p23([]);
    if Entry='setm' then Exit(p9(Args));
    if Entry='getm' then Exit(p11(Args));
    if Entry='inp' then Exit(p12(Args));
    if Entry='out' then Exit(p14(Args));
    if Entry='reset' then Exit(p17(Args));
    if Entry='ipt_proc' then Exit(p18(Args));
    if Entry='read' then Exit(p20(Args));
    if Entry='ini_ipt' then Exit(p23(Args));
    if Entry='stop' then Exit(p24(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['KB_GD.CODE.getm.30891d1675']);
  H.Require(['KB_GD.CODE.inp.c9a459984f']);
  H.Require(['KB_GD.CODE.out.3bb4221452']);
  H.Require(['KB_GD.CODE.setm.f6f1f148ad']);
  H.Require(['Resource.Final']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.InsertAction']);
  H.Require(['Scheduler.RemoveAction']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Wait']);
  Result:=Main([]);
end;
end.
