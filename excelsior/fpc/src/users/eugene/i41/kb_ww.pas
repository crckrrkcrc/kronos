unit kb_ww;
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
    v38: ICell;
    function p22(const A: array of ICell): ICell; { setm }
    var
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v23:=A[0].V.Clone;
      Result:=H.Call('KB_GD.CODE.setm.f6f1f148ad',A);
    end;
    function p24(const A: array of ICell): ICell; { getm }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('KB_GD.CODE.getm.30891d1675',A);
    end;
    function p25(const A: array of ICell): ICell; { inp }
    var
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v26:=A[0].V.Clone;
      Result:=H.Call('KB_GD.CODE.inp.c9a459984f',A);
    end;
    function p27(const A: array of ICell): ICell; { out }
    var
      v28: ICell;
      v29: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v28:=A[0].V.Clone;
      v29:=A[1].V.Clone;
      Result:=H.Call('KB_GD.CODE.out.3bb4221452',A);
    end;
    function p30(const A: array of ICell): ICell; { reset }
    begin
      Result:=nil;
      CheckCount(A,0);
      p27([v3,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil),Num(2),nil)]);
      p27([v3,AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(6),nil),Num(4),nil),Num(5),nil),Num(2),nil),Num(1),nil)]);
      p27([v3,AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(4),nil),Num(5),nil),Num(2),nil),Num(1),nil)]);
      p27([v4,Num(26)]);
      p27([v4,Num(0)]);
      p27([v1,Scalar('BITSET')]);
      p27([v1,Scalar('BITSET')]);
      p27([v1,Scalar('BITSET')]);
      p27([v1,Scalar('BITSET')]);
      p27([v1,AddRange(Scalar('BITSET'),Num(6),nil)]);
      p27([v1,ArcBinary('+',ArcBinary('+',ArcBinary('+',v13,v18),v19),v12)]);
      v5.V.Put(AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(1),nil));
      p27([v1,v5]);
    end;
    function p31(const A: array of ICell): ICell; { ipt_proc }
    var
      v32: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v32:=Scalar('INTEGER');
      if ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),p25([v1]))).V.Truth then begin
        v6.V.Item(v8.V.N).V.Put(p25([v2]));
        p27([v1,ArcBinary('+',v5,AddRange(Scalar('BITSET'),Num(4),nil))]);
        v32.V.Put(ArcBinary('MOD',ArcBinary('+',v8,Num(1)),ArcBinary('+',Builtin('HIGH',[v6]),Num(1))));
        if ArcBinary('#',v32,v7).V.Truth then begin
          v8.V.Put(v32);
        end;
        if ArcBinary('#',v9,Scalar('ADDRESS')).V.Truth then begin
          H.Call('Scheduler.Send',[v9]);
        end;
      end;
    end;
    function p33(const A: array of ICell): ICell; { read }
    var
      v34: ICell;
      v35: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v34:=Scalar('BITSET');
      v35:=Scalar('CHAR');
      v34.V.Put(p24([]));
      p22([ArcBinary('-',v34,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      if ArcBinary('=',v8,v7).V.Truth then begin
        H.Call('Scheduler.Wait',[v9]);
      end;
      p22([v34]);
      v35.V.Put(v6.V.Item(v7.V.N));
      v7.V.Put(ArcBinary('MOD',ArcBinary('+',v7,Num(1)),ArcBinary('+',Builtin('HIGH',[v6]),Num(1))));
      Exit(v35.V.Clone);
    end;
    function p36(const A: array of ICell): ICell; { ini_ipt }
    begin
      Result:=nil;
      CheckCount(A,0);
      if H.Call('Scheduler.InsertAction',[Callback(@p31)]).V.Truth then begin
        Builtin('HALT',[Num(1)]);
      end;
    end;
    function p37(const A: array of ICell): ICell; { stop }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Scheduler.RemoveAction',[Callback(@p31)]);
    end;
  begin
    Result:=nil;
    v1:=ArcBinary('<<',Num(10),Num(30));
    v2:=ArcBinary('<<',Num(8),Num(30));
    v3:=ArcBinary('<<',Num(30),Num(30));
    v4:=ArcBinary('<<',Num(24),Num(30));
    v5:=Scalar('BITSET');
    v6:=ArcVector(Num(0),Num(99),Scalar('CHAR'));
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=H.NewValue('Scheduler.Signal');
    v10:=AddRange(Scalar('BITSET'),Num(0),nil);
    v11:=Scalar('BITSET');
    v12:=AddRange(Scalar('BITSET'),Num(4),nil);
    v13:=AddRange(Scalar('BITSET'),Num(1),nil);
    v14:=AddRange(Scalar('BITSET'),Num(2),nil);
    v15:=AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil);
    v16:=AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil);
    v17:=AddRange(Scalar('BITSET'),Num(3),nil);
    v18:=AddRange(Scalar('BITSET'),Num(6),nil);
    v19:=AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(3),nil);
    v20:=AddRange(Scalar('BITSET'),Num(7),nil);
    v21:=AddRange(AddRange(Scalar('BITSET'),Num(6),nil),Num(7),nil);
    v38:=Scalar('CHAR');
    H.Call('Resource.Final',[Callback(@p37)]);
    H.Call('Scheduler.InitSignal',[v9]);
    v7.V.Put(Num(0));
    v8.V.Put(Num(0));
    p30([]);
    p36([]);
    if Entry='setm' then Exit(p22(Args));
    if Entry='getm' then Exit(p24(Args));
    if Entry='inp' then Exit(p25(Args));
    if Entry='out' then Exit(p27(Args));
    if Entry='reset' then Exit(p30(Args));
    if Entry='ipt_proc' then Exit(p31(Args));
    if Entry='read' then Exit(p33(Args));
    if Entry='ini_ipt' then Exit(p36(Args));
    if Entry='stop' then Exit(p37(Args));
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
  H.Require(['Scheduler.Send']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Wait']);
  Result:=Main([]);
end;
end.
