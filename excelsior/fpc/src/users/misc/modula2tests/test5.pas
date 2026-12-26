unit test5;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
const CaseCount=6;
function RunCase(H:TImports; Index:Integer):ICell;
implementation
uses ExArchive,ExKronos;
function Case2(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T14D1_D }
    function p1(const A: array of ICell): ICell; { p }
    var
      v2: ICell;
      v3: ICell;
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      v3:=Scalar('ADDRESS');
      v4:=Scalar('ADDRESS');
      v3.V.Put(v2);
      v4.V.Put(v2);
      v3.V.Put(v4);
      Exit(v4.V.Clone);
    end;
  begin
    Result:=nil;
    if Entry='p' then Exit(p1(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  Result:=Main([]);
end;

function Case3(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T14D1 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=H.NewValue('T14D1_D.hidden');
    v2:=H.NewValue('T14D1_D.hidden');
    v1.V.Put(v2);
    v2.V.Put(H.Call('T14D1_D.p',[v1]));
    Builtin('ASSERT',[ArcBinary('=',CastTo(Scalar('INTEGER'),v2),CastTo(Scalar('INTEGER'),v1))]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['T14D1_D.hidden']);
  H.Require(['T14D1_D.p']);
  Result:=Main([]);
end;

function Case4(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { Tcase_in_loop }
  var
    v1: ICell;
    v2: ICell;
    tmp3: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v1.V.Put(Num(0));
    v2.V.Put(Num(0));
    while True do begin
      ExCheckpoint;
      Builtin('INC',[v1,Num(2)]);
      tmp3 := v1.V.Clone;
      if Matches(tmp3,Num(2),nil) then begin
        Builtin('INC',[v2]);
      end else
      if Matches(tmp3,Num(3),nil) then begin
        Builtin('ASSERT',[Bool(False),Num(81)]);
      end else
      if Matches(tmp3,Num(4),nil) then begin
        Builtin('INC',[v2]);
      end else
      if Matches(tmp3,Num(6),nil) then begin
        Break;
      end else
      raise EMxFault.Create('CASE range');
    end;
    if ArcBinary('=',v2,Num(2)).V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#80#97#115#115#46#46#46#99#97#115#101#32#105#110#32#108#111#111#112)]);
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#99#97#115#101#32#105#110#32#108#111#111#112)]);
      Builtin('HALT',[Num(1)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case5(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { Tsize }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),H.Lookup('Tsize.HIGH.range'),Scalar('INTEGER'));
    v2:=ArcVector(Num(0),H.Lookup('Tsize.HIGH.range'),Scalar('CHAR'));
    v3:=Scalar('INTEGER');
    Builtin('ASSERT',[ArcBinary('=',Builtin('SIZE',[v1]),Num(13)),Num(257)]);
    Builtin('ASSERT',[ArcBinary('=',Builtin('LEN',[v1]),Num(13)),Num(258)]);
    Builtin('ASSERT',[ArcBinary('=',Builtin('BYTES',[v1]),ArcBinary('*',Num(13),Num(4))),Num(259)]);
    Builtin('ASSERT',[ArcBinary('=',H.Call('Tsize.BITS',[v1]),ArcBinary('*',Num(32),Num(13))),Num(260)]);
    Builtin('ASSERT',[ArcBinary('=',Builtin('HIGH',[v1]),Num(13)),Num(262)]);
    Builtin('ASSERT',[ArcBinary('=',Builtin('HIGH',[v1]),Builtin('MAX',[Scalar('INTEGER')])),Num(264)]);
    Builtin('ASSERT',[ArcBinary('=',Builtin('SIZE',[Scalar('INTEGER')]),Num(1)),Num(265)]);
    Builtin('ASSERT',[ArcBinary('=',Builtin('SIZE',[v2]),ArcBinary('DIV',ArcBinary('+',Num(13),Num(3)),Num(4))),Num(266)]);
    Builtin('ASSERT',[ArcBinary('=',Builtin('LEN',[v2]),Num(13)),Num(267)]);
    Builtin('ASSERT',[ArcBinary('=',Builtin('BYTES',[v2]),ArcBinary('*',Builtin('SIZE',[v2]),Num(4))),Num(268)]);
    Builtin('ASSERT',[ArcBinary('=',H.Call('Tsize.BITS',[v2]),ArcBinary('*',Builtin('SIZE',[v2]),Num(32))),Num(269)]);
    Builtin('ASSERT',[ArcBinary('=',Builtin('HIGH',[v2]),Num(13)),Num(271)]);
    Builtin('ASSERT',[ArcBinary('=',Builtin('HIGH',[v2]),Builtin('MAX',[Scalar('INTEGER')])),Num(273)]);
    Builtin('ASSERT',[ArcBinary('=',Builtin('BYTES',[ArcVector(Num(0),H.Lookup('Tsize.HIGH.range'),Scalar('CHAR'))]),Num(13)),Num(274)]);
    Builtin('ASSERT',[ArcBinary('=',H.Call('Tsize.BITS',[ArcVector(Num(0),H.Lookup('Tsize.HIGH.range'),Scalar('CHAR'))]),ArcBinary('*',Num(13),Num(8))),Num(275)]);
    H.Call('IO.WriteString',[TextValue(#80#97#115#115#46#46#46#115#105#122#101)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  H.Require(['Tsize.BITS']);
  H.Require(['Tsize.HIGH.range']);
  Result:=Main([]);
end;

function Case6(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T_MEM }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    function p5(const A: array of ICell): ICell; { a }
    var
      v6: ICell;
      v7: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v6:=A[0];
      v7:=A[1].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',Builtin('ADR',[v6]),Builtin('ADR',[v1]))]);
      Builtin('ASSERT',[ArcBinary('=',v7,Builtin('SIZE',[v1.V.Deref]))]);
      Builtin('INC',[v2]);
    end;
    function p8(const A: array of ICell): ICell; { de }
    var
      v9: ICell;
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v9:=A[0];
      v10:=A[1].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',Builtin('ADR',[v9]),Builtin('ADR',[v1]))]);
      Builtin('ASSERT',[ArcBinary('=',v10,Builtin('SIZE',[v1.V.Deref]))]);
      Builtin('INC',[v2]);
    end;
    function p11(const A: array of ICell): ICell; { re }
    var
      v12: ICell;
      v13: ICell;
      v14: ICell;
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v12:=A[0];
      v13:=A[1];
      v14:=A[2].V.Clone;
      v15:=A[3].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',v12,Builtin('ADR',[v3]))]);
      Builtin('ASSERT',[ArcBinary('=',v13,Builtin('HIGH',[v3]))]);
      v13.V.Put(ArcBinary('-',v14,Num(1)));
      Builtin('INC',[v4]);
    end;
  begin
    Result:=nil;
    v1:=Scalar('ADDRESS');
    v2:=Scalar('INTEGER');
    v3:=ArcVector(Num(0),Num(-1),Scalar('INTEGER'));
    v4:=Scalar('INTEGER');
    v2.V.Put(Num(0));
    v4.V.Put(Num(0));
    H.Call('T_MEM.STORAGE.NEW.T_MEM.a',[v3]);
    H.Call('T_MEM.STORAGE.NEW.T_MEM.a',[v3,Num(10)]);
    H.Call('T_MEM.STORAGE.RESIZE.T_MEM.re',[v3,Num(20)]);
    H.Call('T_MEM.STORAGE.DISPOSE.T_MEM.de',[v3]);
    H.Call('T_MEM.STORAGE.NEW.T_MEM.a',[v1]);
    H.Call('T_MEM.STORAGE.DISPOSE.T_MEM.de',[v1]);
    Builtin('ASSERT',[ArcBinary('=',v2,Num(2))]);
    Builtin('ASSERT',[ArcBinary('=',v4,Num(3))]);
    if Entry='a' then Exit(p5(Args));
    if Entry='de' then Exit(p8(Args));
    if Entry='re' then Exit(p11(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['T_MEM.STORAGE.DISPOSE.T_MEM.de']);
  H.Require(['T_MEM.STORAGE.NEW.T_MEM.a']);
  H.Require(['T_MEM.STORAGE.RESIZE.T_MEM.re']);
  Result:=Main([]);
end;

function RunCase(H:TImports; Index:Integer):ICell;
begin
  case Index of
    2: Result:=Case2(H,'',[]);
    3: Result:=Case3(H,'',[]);
    4: Result:=Case4(H,'',[]);
    5: Result:=Case5(H,'',[]);
    6: Result:=Case6(H,'',[]);
  else raise EMxFault.Create('No executable test at this index') end;
end;
end.
