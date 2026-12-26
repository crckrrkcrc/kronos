unit test0;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
const CaseCount=80;
function RunCase(H:TImports; Index:Integer):ICell;
implementation
uses ExArchive,ExKronos;
function Case2(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P1D2 }
  var
    v1: ICell;
    function p2(const A: array of ICell): ICell; { P }
    var
      v3: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v3:=Scalar('INTEGER');
      v3.V.Put(Num(11));
      if ArcBinary('#',v1,v3).V.Truth then begin
        H.Call('IO.WriteString',[TextValue(#73#100#101#110#116#105#102#105#101#114#115#32#100#105#115#116#105#110#103#117#105#115#104#101#100#46#46#46#51#46#49#45#50)]);
      end
      else begin
        H.Call('IO.WriteString',[TextValue(#73#100#101#110#116#105#102#105#101#114#115#32#78#79#84#32#100#105#115#116#105#110#103#117#105#115#104#101#100#46#46#46#51#46#49#45#50)]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(10);
    p2([]);
    if Entry='P' then Exit(p2(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case3(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P1D3 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
  begin
    Result:=nil;
    v1:=Num(10);
    v2:=Num(20);
    v3:=Num(30);
    v4:=Num(40);
    v5:=Num(50);
    v6:=Num(60);
    v7:=Num(70);
    if ArcBinary('#',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',v1,v2),v3),v4),v5),v6),v7),Num(280)).V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#32#46#46#46#32#49#46#49#45#51)]);
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#32#46#46#46#32#49#46#49#45#51)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case4(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P1D4 }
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
    function p11(const A: array of ICell): ICell; { SIGNIFICANCE }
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
      v22: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v12:=Num(0);
      v13:=Num(0);
      v14:=Num(0);
      v15:=Num(0);
      v16:=Num(0);
      v17:=Num(0);
      v18:=Num(0);
      v19:=Num(0);
      v20:=Num(0);
      v21:=Num(0);
      v22:=Scalar('INTEGER');
      v22.V.Put(ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',v1,v2),v3),v4),v5),v6),v7),v8),v9),v10));
      if ArcBinary('=',v22,Num(50)).V.Truth then begin
        H.Call('IO.WriteString',[TextValue(#77#97#120#32#105#100#101#110#116#105#102#105#101#114#32#108#101#110#103#104#116#32#62#61#32#53#48#32)]);
      end
      else begin
        H.Call('IO.WriteInt',[v22,Num(4)]);
        v22.V.Put(ArcBinary('+',v22,Num(5)));
        H.Call('IO.WriteString',[TextValue(#60#61#32#77#97#120#32#105#100#101#110#116#105#102#105#101#114#32#108#101#110#103#104#116#32#60#61)]);
        H.Call('IO.WriteInt',[v22,Num(4)]);
      end;
      H.Call('IO.WriteLn',[]);
      H.Call('IO.WriteString',[TextValue(#32#46#46#46#51#46#49#45#52#46#46#46#81#85#65#76#73#84#89)]);
    end;
  begin
    Result:=nil;
    v1:=Num(5);
    v2:=Num(5);
    v3:=Num(5);
    v4:=Num(5);
    v5:=Num(5);
    v6:=Num(5);
    v7:=Num(5);
    v8:=Num(5);
    v9:=Num(5);
    v10:=Num(5);
    p11([]);
    if Entry='SIGNIFICANCE' then Exit(p11(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteInt']);
  H.Require(['IO.WriteLn']);
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case5(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P2D1 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v8: ICell;
  begin
    Result:=nil;
    v1:=Num(1);
    v2:=Num(123);
    v3:=Num(123);
    v4:=Num(1);
    v5:=Num(83);
    v6:=Num(1);
    v7:=Num(291);
    v8:=Num(298);
    H.Call('IO.WriteInt',[v1,Num(1)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteInt',[v2,Num(3)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteInt',[v3,Num(4)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteInt',[v4,Num(2)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteInt',[v5,Num(4)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteInt',[v6,Num(2)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteInt',[v7,Num(4)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteInt',[v8,Num(4)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#50#45#49)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteInt']);
  H.Require(['IO.WriteLn']);
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case7(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P2D3 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=ArcReal(123.123);
    v2:=ArcReal(123.0123);
    v3:=ArcReal(123.0);
    H.Call('IO.WriteFix',[v1,Num(6),Num(3)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteFix',[v2,Num(7),Num(4)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteFix',[v3,Num(3),Num(0)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#50#45#51)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteFix']);
  H.Require(['IO.WriteLn']);
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case8(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P2D4 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
  begin
    Result:=nil;
    v1:=ArcReal(12312.3);
    v2:=ArcReal(1.23123);
    v3:=ArcReal(12312.3);
    v4:=ArcReal(12300.0);
    v5:=ArcReal(12.3);
    v6:=ArcReal(12300.0);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#50#45#52)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case12(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P2D8 }
  var
    v1: ICell;
  begin
    Result:=nil;
    v1:=ArcReal(123.45678901234568);
    H.Call('IO.WriteFix',[v1,Num(39),Num(36)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#50#45#56)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteFix']);
  H.Require(['IO.WriteLn']);
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case13(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P3D1 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=TextValue(#49);
    v2:=TextValue(#50);
    v3:=Scalar('CHAR');
    if Bool(ArcBinary('#',v1,v2).V.Truth and ArcBinary('=',v2,TextValue(#50)).V.Truth).V.Truth then begin
      v3.V.Put(TextValue(#50));
      if ArcBinary('=',v3,v2).V.Truth then begin
        H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#51#45#49)]);
      end
      else begin
        H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#51#46#51#45#49)]);
      end;
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#51#46#51#45#49)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case14(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P3D2 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(65),Scalar('CHAR'));
    v2:=ArcVector(Num(0),Num(32),Scalar('CHAR'));
    v1.V.Put(TextValue(#65#66#67#68#69#70#65#66#67#68#69#70#65#66#67#68#69#70#65#66#67#68#69#70#65#66#67#68#69#70#65#66#67#68#69#70#65#66#67#68#69#70#65#66#67#68#69#70#65#66#67#68#69#70#65#66#67#68#69#70#65#66#67#68#69#70));
    v2.V.Put(TextValue(#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73#73));
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#51#45#50)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case15(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P3D3 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=TextValue(#65#66#67#68);
    v2:=ArcVector(Num(0),Num(4),Scalar('CHAR'));
    v2.V.Put(TextValue(#65#66#67#68));
    if ArcBinary('=',v1,v2).V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#51#45#51)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case16(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P3D4 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(4),Scalar('CHAR'));
    v2:=ArcVector(Num(0),Num(4),Scalar('CHAR'));
    v1.V.Put(TextValue(#67#65#78#39#84));
    H.Call('IO.WriteString',[v1]);
    H.Call('IO.WriteLn',[]);
    v2.V.Put(TextValue(#67#65#78#34#84));
    H.Call('IO.WriteString',[v2]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#51#45#52)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteLn']);
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case19(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P3D7 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(9),Scalar('CHAR'));
    v2:=ArcVector(Num(0),Num(5),Scalar('CHAR'));
    v2.V.Put(TextValue(#65#66#67#68#69#70));
    v1.V.Put(v2);
    v2.V.Put(TextValue(#77#77#77));
    H.Call('IO.WriteString',[v1]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[v2]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#51#45#55)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteLn']);
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case21(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P3D10 }
  var
    v1: ICell;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(9),Scalar('CHAR'));
    v1.V.Put(TextValue(#49#49#49#49#49#49#49#49#49#49));
    v1.V.Item(Num(5).V.N).V.Put(TextValue(#48));
    H.Call('IO.WriteString',[v1]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#51#45#49#48)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteLn']);
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case22(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P3D13 }
  begin
    Result:=nil;
    H.Call('IO.WriteString',[TextValue('')]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#51#45#49#51)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteLn']);
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case26(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P4D3 }
  var
    v1: ICell;
  begin
    Result:=nil;
    v1:=TextValue(#65#82#82#65#89);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#52#45#51)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case27(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P4D4 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('CHAR');
    v5:=Scalar('CHAR');
    v6:=Scalar('CHAR');
    v7:=Scalar('BOOLEAN');
    v1.V.Put(Num(0));
    v2.V.Put(Num(1));
    v3.V.Put(Num(2));
    v4.V.Put(TextValue(#48));
    v5.V.Put(TextValue(#49));
    v6.V.Put(TextValue(#50));
    v7.V.Put(Bool(True));
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#52#45#52)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case32(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P5D4 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=TextValue(#65#65#32#65#65);
    v2:=TextValue(#32#65#65#65#65);
    v3:=TextValue(#65#65#65#65#32);
    H.Call('IO.WriteString',[v1]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[v2]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[v3]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#53#45#52)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteLn']);
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case33(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P6D1 }
  var
    v1: ICell;
    tmp2: Integer;
    tmp3: Integer;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v1.V.Put(Num(1));
    tmp2 := Num(1).V.N;
    tmp3 := Num(1).V.N;
    while InLoop(v1,tmp2,tmp3) do begin
      ExCheckpoint;
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#54#45#49)]);
      Advance(v1,tmp3);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case35(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T3P6D3 }
  begin
    Result:=nil;
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#51#46#54#45#51)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case38(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T4D1 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    function p4(const A: array of ICell): ICell; { Func }
    var
      v5: ICell;
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v5:=A[0].V.Clone;
      v6:=Scalar('BOOLEAN');
      if ArcBinary('>',v5,Num(0)).V.Truth then begin
        v6.V.Put(Bool(True));
      end
      else begin
        v6.V.Put(Bool(False));
      end;
      Exit(v6.V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Num(10);
    v2:=Scalar('BOOLEAN');
    v3:=Scalar('BOOLEAN');
    v2.V.Put(Bool(False));
    v3.V.Put(p4([v1]));
    if ArcBinary('#',v2,v3).V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#52#45#49)]);
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#52#45#49)]);
    end;
    if Entry='Func' then Exit(p4(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case40(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T4D3 }
  var
    v1: ICell;
    function p2(const A: array of ICell): ICell; { pr }
    var
      v3: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v3:=A[0].V.Clone;
      if ArcBinary('>',v3,Num(0)).V.Truth then begin
        v1.V.Put(Bool(True));
      end
      else begin
        v1.V.Put(Bool(False));
      end;
    end;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v1.V.Put(Bool(False));
    p2([Num(1)]);
    if v1.V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#52#45#51)]);
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#52#45#51)]);
    end;
    if Entry='pr' then Exit(p2(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case43(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T4D6 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
  begin
    Result:=nil;
    v1:=Num(1);
    v2:=ArcBinary('*',v1,Num(2));
    v3:=ArcVector(v1,Num(20),Scalar('CHAR'));
    v4:=ArcRecord(['n','name'],[Scalar('INTEGER'),ArcVector(v1,Num(20),Scalar('CHAR'))]);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#52#45#54)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case48(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T4D11 }
  begin
    Result:=nil;
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#52#45#49#49)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  H.Require(['T4D11.T1']);
  Result:=Main([]);
end;

function Case51(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T4D14 }
  var
    v1: ICell;
    tmp2: ICell;
  begin
    Result:=nil;
    v1:=ArcRecord(['n','b'],[Scalar('INTEGER'),Scalar('BOOLEAN')]);
    v1.V.Field('n').V.Put(Num(0));
    v1.V.Field('b').V.Put(Bool(False));
    tmp2:=v1;
    ArcField(H,[tmp2],'n','T4D14.n').V.Put(Num(1));
    ArcField(H,[tmp2],'b','T4D14.b').V.Put(Bool(True));
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#52#45#49#52)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case53(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T4D16 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=ArcRecord(['n','b'],[Scalar('INTEGER'),Scalar('BOOLEAN')]);
    v1.V.Put(Num(10));
    v2.V.Field('n').V.Put(Num(0));
    if ArcBinary('=',v1,Num(10)).V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#52#45#49#54)]);
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#52#45#49#54)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case54(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T5P1D1 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
  begin
    Result:=nil;
    v1:=Num(123);
    v2:=TextValue(#66#66#66#66#66);
    v3:=AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil),Num(3),nil);
    v4:=v1;
    v5:=Bool(True);
    v6:=ArcUnary('NOT',v5);
    v7:=Builtin('ABS',[ArcUnary('-',ArcReal(4.0))]);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#53#46#49#45#49)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case55(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T5P1D2 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=ArcBinary('-',ArcBinary('/',ArcReal(10.0),ArcReal(2.0)),ArcReal(1.0));
    v2:=ArcBinary('+',ArcBinary('*',Num(2),Num(3)),Num(1));
    v3:=ArcBinary('*',ArcBinary('+',Num(1),v2),Num(2));
    if Bool(Bool(ArcBinary('=',v2,Num(7)).V.Truth and ArcBinary('=',v3,Num(16)).V.Truth).V.Truth and ArcBinary('=',v1,ArcReal(4.0)).V.Truth).V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#53#46#49#45#50)]);
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#53#46#49#45#50)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case56(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T5P1D3 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=Bool(True);
    v2:=Bool(False);
    v3:=Bool(v1.V.Truth and v2.V.Truth);
    if Bool(Bool(v1.V.Truth and ArcUnary('NOT',v2).V.Truth).V.Truth and ArcUnary('NOT',v3).V.Truth).V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#53#46#49#45#51)]);
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#53#46#49#45#51)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case57(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T5P1D4 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
  begin
    Result:=nil;
    v1:=AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil),Num(3),nil),Num(4),nil);
    v2:=AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(5),nil),Num(6),nil),Num(7),nil),Num(8),nil);
    v3:=AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(4),nil),Num(6),nil),Num(8),nil);
    v4:=ArcBinary('-',ArcBinary('+',v1,v2),v3);
    if ArcBinary('=',v4,AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),Num(5),nil),Num(7),nil)).V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#53#46#49#45#52)]);
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#53#46#49#45#52)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case58(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T5P1D5 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
  begin
    Result:=nil;
    v1:=Num(10);
    v2:=Num(5);
    v3:=ArcBinary('<',v1,v2);
    v4:=AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(5),nil);
    v5:=ArcBinary('IN',v2,v4);
    if v3.V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#53#46#49#45#53)]);
    end
    else
    if v5.V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#53#46#49#45#53)]);
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#53#46#49#45#53)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case59(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T5P2D1 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=Num(10);
    v2:=ArcUnary('+',v1);
    v3:=ArcUnary('-',v1);
    if Bool(ArcBinary('#',ArcBinary('-',v1,v2),Num(0)).V.Truth or ArcBinary('#',ArcBinary('+',v1,v3),Num(0)).V.Truth).V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#53#46#50#45#49)]);
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#53#46#50#45#49)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case63(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T5P3D2 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=TextValue(#83#116#114#105#110#103);
    v2:=v1.V.Item(Num(0).V.N);
    if ArcBinary('=',v2,v1.V.Item(Num(0).V.N)).V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#53#46#51#45#50)]);
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#53#46#51#45#50)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case65(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T5P3D4 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(15),Scalar('INTEGER'));
    v2:=ArcBinary('+',Builtin('ORD',[Builtin('ODD',[Num(1)])]),Builtin('HIGH',[v1]));
    if ArcBinary('=',v2,Num(16)).V.Truth then begin
      H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#53#46#51#45#49)]);
    end
    else begin
      H.Call('IO.WriteString',[TextValue(#70#65#73#76#46#46#46#53#46#51#45#49)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case69(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T5P5D1 }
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
    v24: ICell;
    v25: ICell;
    v26: ICell;
    v27: ICell;
    v28: ICell;
    v29: ICell;
    v30: ICell;
    v31: ICell;
    v32: ICell;
    v33: ICell;
    v34: ICell;
    v35: ICell;
    v36: ICell;
    v37: ICell;
    v38: ICell;
    v39: ICell;
    v40: ICell;
    v41: ICell;
    v42: ICell;
    v43: ICell;
    v44: ICell;
    v45: ICell;
    v46: ICell;
    v47: ICell;
    v48: ICell;
    v49: ICell;
    v50: ICell;
    v51: ICell;
    v52: ICell;
    v53: ICell;
    v54: ICell;
    v55: ICell;
    v56: ICell;
    v57: ICell;
    v58: ICell;
    v59: ICell;
    v60: ICell;
    v61: ICell;
    v62: ICell;
    v63: ICell;
    v64: ICell;
    v65: ICell;
    v66: ICell;
    v67: ICell;
    v68: ICell;
    v69: ICell;
    v70: ICell;
    v71: ICell;
    v72: ICell;
    v73: ICell;
    v74: ICell;
    v75: ICell;
    v76: ICell;
    v77: ICell;
    v78: ICell;
    v79: ICell;
    v80: ICell;
  begin
    Result:=nil;
    v1:=Num(1);
    v2:=Num(2);
    v3:=Num(3);
    v4:=Num(4);
    v5:=Num(5);
    v6:=Num(6);
    v7:=Num(7);
    v8:=Num(8);
    v9:=Num(9);
    v10:=Num(10);
    v11:=Num(11);
    v12:=Num(12);
    v13:=Num(13);
    v14:=Num(14);
    v15:=Num(15);
    v16:=Num(16);
    v17:=Num(17);
    v18:=Num(18);
    v19:=Num(19);
    v20:=Num(20);
    v21:=Num(21);
    v22:=Num(22);
    v23:=Num(23);
    v24:=Num(24);
    v25:=Num(25);
    v26:=Num(26);
    v27:=Num(27);
    v28:=Num(28);
    v29:=Num(29);
    v30:=Num(30);
    v31:=Num(31);
    v32:=Num(32);
    v33:=Num(33);
    v34:=Num(34);
    v35:=Num(35);
    v36:=Num(36);
    v37:=Num(37);
    v38:=Num(38);
    v39:=Num(39);
    v40:=Num(40);
    v41:=Num(41);
    v42:=Num(42);
    v43:=Num(43);
    v44:=Num(44);
    v45:=Num(45);
    v46:=Num(46);
    v47:=Num(47);
    v48:=Num(48);
    v49:=Num(49);
    v50:=Num(50);
    v51:=Num(51);
    v52:=Num(52);
    v53:=Num(53);
    v54:=Num(54);
    v55:=Num(55);
    v56:=Num(56);
    v57:=Num(57);
    v58:=Num(58);
    v59:=Num(59);
    v60:=Num(60);
    v61:=Num(61);
    v62:=Num(62);
    v63:=Num(63);
    v64:=Num(64);
    v65:=Num(65);
    v66:=Num(66);
    v67:=Num(67);
    v68:=Num(68);
    v69:=Num(69);
    v70:=Num(70);
    v71:=Num(71);
    v72:=Num(72);
    v73:=Num(73);
    v74:=Num(74);
    v75:=Num(75);
    v76:=Num(76);
    v77:=Num(77);
    v78:=Num(78);
    v79:=Num(79);
    v80:=Num(80);
    H.Call('IO.WriteString',[TextValue(#56#48#32#67#79#78#83#84#65#78#84#83#46#46#46#80#65#83#83#46#46#46#53#46#53#45#49)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case73(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T5P5D6 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Num(1);
    v2:=Num(2);
    H.Call('IO.WriteString',[TextValue(#67#49#61)]);
    H.Call('IO.WriteInt',[v1,Num(1)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[TextValue(#67#50#61)]);
    H.Call('IO.WriteInt',[v2,Num(1)]);
    H.Call('IO.WriteLn',[]);
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#53#46#53#45#54)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteInt']);
  H.Require(['IO.WriteLn']);
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case74(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T4P1D1 }
  begin
    Result:=nil;
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#52#46#49#45#49)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case75(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T4P1D2 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v1.V.Put(Num(5));
    v2.V.Put(Num(0));
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#52#46#49#45#50)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  Result:=Main([]);
end;

function Case76(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T4P1D3 }
  var
    v1: ICell;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),H.Lookup('T4P1D3.HIGH.Index'),Scalar('INTEGER'));
    v1.V.Item(Num(1).V.N).V.Put(Num(1));
    H.Call('IO.WriteString',[TextValue(#80#65#83#83#46#46#46#52#46#49#45#51)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['IO.WriteString']);
  H.Require(['T4P1D3.HIGH.Index']);
  Result:=Main([]);
end;

function RunCase(H:TImports; Index:Integer):ICell;
begin
  case Index of
    2: Result:=Case2(H,'',[]);
    3: Result:=Case3(H,'',[]);
    4: Result:=Case4(H,'',[]);
    5: Result:=Case5(H,'',[]);
    7: Result:=Case7(H,'',[]);
    8: Result:=Case8(H,'',[]);
    12: Result:=Case12(H,'',[]);
    13: Result:=Case13(H,'',[]);
    14: Result:=Case14(H,'',[]);
    15: Result:=Case15(H,'',[]);
    16: Result:=Case16(H,'',[]);
    19: Result:=Case19(H,'',[]);
    21: Result:=Case21(H,'',[]);
    22: Result:=Case22(H,'',[]);
    26: Result:=Case26(H,'',[]);
    27: Result:=Case27(H,'',[]);
    32: Result:=Case32(H,'',[]);
    33: Result:=Case33(H,'',[]);
    35: Result:=Case35(H,'',[]);
    38: Result:=Case38(H,'',[]);
    40: Result:=Case40(H,'',[]);
    43: Result:=Case43(H,'',[]);
    48: Result:=Case48(H,'',[]);
    51: Result:=Case51(H,'',[]);
    53: Result:=Case53(H,'',[]);
    54: Result:=Case54(H,'',[]);
    55: Result:=Case55(H,'',[]);
    56: Result:=Case56(H,'',[]);
    57: Result:=Case57(H,'',[]);
    58: Result:=Case58(H,'',[]);
    59: Result:=Case59(H,'',[]);
    63: Result:=Case63(H,'',[]);
    65: Result:=Case65(H,'',[]);
    69: Result:=Case69(H,'',[]);
    73: Result:=Case73(H,'',[]);
    74: Result:=Case74(H,'',[]);
    75: Result:=Case75(H,'',[]);
    76: Result:=Case76(H,'',[]);
  else raise EMxFault.Create('No executable test at this index') end;
end;
end.
