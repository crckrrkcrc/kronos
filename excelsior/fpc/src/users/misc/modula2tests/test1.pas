unit test1;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
const CaseCount=69;
function RunCase(H:TImports; Index:Integer):ICell;
implementation
uses ExArchive,ExKronos;
function Case1(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D2 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('REAL');
    v4:=Scalar('BOOLEAN');
    v5:=Scalar('CHAR');
    v2.V.Put(ArcBinary('+',ArcBinary('*',Num(2),Num(6)),Num(3)));
    v1.V.Put(ArcUnary('-',Num(5)));
    v3.V.Put(ArcReal(3.14));
    v4.V.Put(ArcBinary('=',v1,Num(15)));
    v5.V.Put(TextValue(#48));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#49#45#50),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case2(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D3 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v1.V.Put(ArcUnary('-',Builtin('MAX',[Scalar('INTEGER')])));
    v4.V.Put(ArcUnary('-',Builtin('MAX',[Scalar('INTEGER')])));
    v2.V.Put(Builtin('MAX',[Scalar('INTEGER')]));
    v3.V.Put(Builtin('MAX',[Scalar('INTEGER')]));
    H.Call('InOut.WriteInt',[v1,Num(16)]);
    H.Call('InOut.WriteLn',[]);
    H.Call('InOut.WriteInt',[v3,Num(16)]);
    H.Call('InOut.WriteLn',[]);
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#49#45#51),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteInt']);
  H.Require(['InOut.WriteLn']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case4(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D5 }
  begin
    Result:=nil;
    if ArcBinary('<',Bool(False),Bool(True)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#49#45#53),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#68#69#86#73#65#84#69#83#46#46#46#54#46#49#45#53),Num(16)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case5(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D6 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v2:=Scalar('BOOLEAN');
    v3:=Scalar('CHAR');
    v1.V.Put(Bool(True));
    v3.V.Put(TextValue(#48));
    Builtin('INC',[v3]);
    if ArcBinary('#',v3,TextValue(#49)).V.Truth then begin
      v1.V.Put(Bool(False));
    end;
    Builtin('INC',[v3]);
    if ArcBinary('#',v3,TextValue(#50)).V.Truth then begin
      v1.V.Put(Bool(False));
    end;
    Builtin('INC',[v3]);
    if ArcBinary('#',v3,TextValue(#51)).V.Truth then begin
      v1.V.Put(Bool(False));
    end;
    Builtin('INC',[v3]);
    if ArcBinary('#',v3,TextValue(#52)).V.Truth then begin
      v1.V.Put(Bool(False));
    end;
    Builtin('INC',[v3]);
    if ArcBinary('#',v3,TextValue(#53)).V.Truth then begin
      v1.V.Put(Bool(False));
    end;
    Builtin('INC',[v3]);
    if ArcBinary('#',v3,TextValue(#54)).V.Truth then begin
      v1.V.Put(Bool(False));
    end;
    Builtin('INC',[v3]);
    if ArcBinary('#',v3,TextValue(#55)).V.Truth then begin
      v1.V.Put(Bool(False));
    end;
    Builtin('INC',[v3]);
    if ArcBinary('#',v3,TextValue(#56)).V.Truth then begin
      v1.V.Put(Bool(False));
    end;
    Builtin('INC',[v3]);
    if ArcBinary('#',v3,TextValue(#57)).V.Truth then begin
      v1.V.Put(Bool(False));
    end;
    v2.V.Put(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(ArcBinary('<',TextValue(#48),TextValue(#49)).V.Truth and ArcBinary('<',TextValue(#49),TextValue(#50)).V.Truth).V.Truth and ArcBinary('<',TextValue(#50),TextValue(#51)).V.Truth).V.Truth and ArcBinary('<',TextValue(#51),TextValue(#52)).V.Truth).V.Truth and ArcBinary('<',TextValue(#52),TextValue(#53)).V.Truth).V.Truth and ArcBinary('<',TextValue(#53),TextValue(#54)).V.Truth).V.Truth and ArcBinary('<',TextValue(#54),TextValue(#55)).V.Truth).V.Truth and ArcBinary('<',TextValue(#55),TextValue(#56)).V.Truth).V.Truth and ArcBinary('<',TextValue(#56),TextValue(#57)).V.Truth));
    if Bool(v1.V.Truth and v2.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#49#45#54),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#68#69#86#73#65#84#69#83#46#46#46#54#46#49#45#54),Num(16)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case6(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D7 }
  begin
    Result:=nil;
    if Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(Bool(ArcBinary('<',TextValue(#65),TextValue(#66)).V.Truth and ArcBinary('<',TextValue(#66),TextValue(#67)).V.Truth).V.Truth and ArcBinary('<',TextValue(#67),TextValue(#68)).V.Truth).V.Truth and ArcBinary('<',TextValue(#68),TextValue(#69)).V.Truth).V.Truth and ArcBinary('<',TextValue(#69),TextValue(#70)).V.Truth).V.Truth and ArcBinary('<',TextValue(#70),TextValue(#71)).V.Truth).V.Truth and ArcBinary('<',TextValue(#71),TextValue(#72)).V.Truth).V.Truth and ArcBinary('<',TextValue(#72),TextValue(#73)).V.Truth).V.Truth and ArcBinary('<',TextValue(#73),TextValue(#74)).V.Truth).V.Truth and ArcBinary('<',TextValue(#74),TextValue(#75)).V.Truth).V.Truth and ArcBinary('<',TextValue(#75),TextValue(#76)).V.Truth).V.Truth and ArcBinary('<',TextValue(#76),TextValue(#77)).V.Truth).V.Truth and ArcBinary('<',TextValue(#77),TextValue(#78)).V.Truth).V.Truth and ArcBinary('<',TextValue(#78),TextValue(#79)).V.Truth).V.Truth and ArcBinary('<',TextValue(#79),TextValue(#80)).V.Truth).V.Truth and ArcBinary('<',TextValue(#80),TextValue(#81)).V.Truth).V.Truth and ArcBinary('<',TextValue(#81),TextValue(#82)).V.Truth).V.Truth and ArcBinary('<',TextValue(#82),TextValue(#83)).V.Truth).V.Truth and ArcBinary('<',TextValue(#83),TextValue(#84)).V.Truth).V.Truth and ArcBinary('<',TextValue(#84),TextValue(#85)).V.Truth).V.Truth and ArcBinary('<',TextValue(#85),TextValue(#86)).V.Truth).V.Truth and ArcBinary('<',TextValue(#86),TextValue(#87)).V.Truth).V.Truth and ArcBinary('<',TextValue(#87),TextValue(#88)).V.Truth).V.Truth and ArcBinary('<',TextValue(#88),TextValue(#89)).V.Truth).V.Truth and ArcBinary('<',TextValue(#89),TextValue(#90)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#49#45#55),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#54#46#49#45#55#46#46#46#78#79#32#79#82#68#69#82#73#78#71),Num(26)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case7(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P1D8 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#84#72#69#32#73#77#80#76#69#77#69#78#84#65#84#73#79#78#32#68#69#70#73#78#69#68#32#86#65#76#85#69#32#79#70#32#77#65#88#73#78#84#32#73#83),Num(45)]);
    H.Call('InOut.WriteInt',[Builtin('MAX',[Scalar('INTEGER')]),Num(20)]);
    H.Call('InOut.WriteLn',[]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteInt']);
  H.Require(['InOut.WriteLn']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case9(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P2D1 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v1.V.Put(Num(0));
    v2.V.Put(Num(0));
    Builtin('INC',[v2]);
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#50#45#49),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case15(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P2D7 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v2:=Scalar('BOOLEAN');
    v3:=Scalar('INTEGER');
    v1.V.Put(Bool(True));
    v3.V.Put(Num(0));
    Builtin('INC',[v3]);
    if ArcBinary('#',v3,Num(1)).V.Truth then begin
      v1.V.Put(Bool(True));
    end;
    Builtin('INC',[v3]);
    if ArcBinary('#',v3,Num(2)).V.Truth then begin
      v1.V.Put(Bool(True));
    end;
    v2.V.Put(Bool(ArcBinary('<',Num(0),Num(1)).V.Truth and ArcBinary('<',Num(1),Num(2)).V.Truth));
    if Bool(v1.V.Truth and v2.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#50#45#55),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#54#46#50#45#55),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case20(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P3D1 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#51#45#49),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case21(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P3D2 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#51#45#50),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case26(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P3D7 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v1.V.Put(ArcUnary('-',Num(1)));
    v2.V.Put(Num(0));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#51#45#55),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case28(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P3D8_1 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v2.V.Put(ArcUnary('-',Num(4)));
    v1.V.Put(v2);
    H.Call('InOut.WriteString',[TextValue(#68#69#86#73#65#84#69#83#46#46#46#54#46#51#45#56),Num(16)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case29(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P3D9 }
  var
    v1: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v1.V.Put(Num(10));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#51#45#57),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case31(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P3D11 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
  begin
    Result:=nil;
    v1:=Num(1);
    v2:=Num(10);
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v3.V.Put(Num(2));
    v4.V.Put(v2);
    v5.V.Put(Num(5));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#51#45#49#49),Num(13)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case35(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P4D1 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(2),Scalar('INTEGER'));
    v2:=ArcVector(ArcUnary('-',Num(5)),Num(5),Scalar('REAL'));
    v3:=ArcVector(Num(0),Num(255),Scalar('INTEGER'));
    v4:=ArcVector(Num(0),H.Lookup('T6P4D1.HIGH.BOOLEAN'),Scalar('REAL'));
    v1.V.Item(Num(2).V.N).V.Put(Num(1));
    v2.V.Item(ArcUnary('-',Num(1)).V.N).V.Put(ArcReal(0.1));
    v3.V.Item(TextValue(#59).V.N).V.Put(Num(26));
    v4.V.Item(Bool(True).V.N).V.Put(ArcReal(1.1));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#52#45#49),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  H.Require(['T6P4D1.HIGH.BOOLEAN']);
  Result:=Main([]);
end;

function Case36(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P4D2 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),H.Lookup('T6P4D2.HIGH.BOOLEAN'),Scalar('BOOLEAN'));
    v2:=ArcVector(Num(0),H.Lookup('T6P4D2.HIGH.Digits'),Scalar('INTEGER'));
    v3:=ArcVector(Num(0),H.Lookup('T6P4D2.HIGH.Color'),Scalar('INTEGER'));
    v4:=ArcVector(Num(0),Num(255),Scalar('INTEGER'));
    v2.V.Item(TextValue(#48).V.N).V.Put(Num(0));
    v3.V.Item(Num(1).V.N).V.Put(Num(0));
    v1.V.Item(Bool(True).V.N).V.Put(Bool(False));
    v4.V.Item(TextValue(#65).V.N).V.Put(TextValue(#48));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#52#45#50),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  H.Require(['T6P4D2.HIGH.BOOLEAN']);
  H.Require(['T6P4D2.HIGH.Color']);
  H.Require(['T6P4D2.HIGH.Digits']);
  Result:=Main([]);
end;

function Case40(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P4D6 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=ArcVector(Num(1),Num(10),ArcVector(Num(1),Num(10),Scalar('REAL')));
    v2:=ArcVector(Num(1),Num(5),ArcVector(Num(1),Num(5),Scalar('REAL')));
    v1.V.Item(Num(1).V.N).V.Item(Num(1).V.N).V.Put(ArcReal(1.1));
    v1.V.Item(Num(1).V.N).V.Item(Num(1).V.N).V.Put(ArcReal(1.1));
    v2.V.Item(Num(5).V.N).V.Item(Num(5).V.N).V.Put(ArcReal(2.2));
    v2.V.Item(Num(5).V.N).V.Item(Num(5).V.N).V.Put(ArcReal(2.2));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#52#45#54),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case42(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P5D1 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#53#45#49),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  H.Require(['T6P5D1.variant.24']);
  H.Require(['T6P5D1.variant.31']);
  H.Require(['T6P5D1.variant.37']);
  Result:=Main([]);
end;

function Case43(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P5D2 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#53#45#50),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  H.Require(['T6P5D2.variant.23']);
  Result:=Main([]);
end;

function Case44(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P5D3 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#53#45#51),Num(16)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case46(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P5D5 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#53#45#53),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case47(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P6D1 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=Scalar('BITSET');
    v2:=Scalar('BITSET');
    v3:=Scalar('BITSET');
    v1.V.Put(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil));
    v2.V.Put(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(3),nil),Num(6),nil),Num(9),nil));
    v3.V.Put(AddRange(Scalar('BITSET'),Num(2),nil));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#54#45#49),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case49(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P6D3 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#54#45#51),Num(16)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case50(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P6D4 }
  var
    v1: ICell;
  begin
    Result:=nil;
    v1:=Scalar('BITSET');
    v1.V.Put(AddRange(AddRange(Scalar('BITSET'),Bool(True),nil),Bool(False),nil));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#54#45#52),Num(16)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case55(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P6D9 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Scalar('BITSET');
    v2:=Scalar('BITSET');
    v1.V.Put(ArcBinary('-',AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(3),nil),AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(3),nil)));
    v2.V.Put(Scalar('BITSET'));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#54#45#57),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case56(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P6D10 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#54#45#49#48),Num(17)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case58(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P6D12 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#54#45#49#50),Num(17)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case59(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P6D13 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#54#45#49#51),Num(13)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case61(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P7D1 }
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
  begin
    Result:=nil;
    v1:=Scalar('ADDRESS');
    v2:=Scalar('ADDRESS');
    v3:=Scalar('ADDRESS');
    v4:=Scalar('ADDRESS');
    v5:=Scalar('ADDRESS');
    v6:=Scalar('ADDRESS');
    v7:=Scalar('ADDRESS');
    v8:=Scalar('ADDRESS');
    v9:=Scalar('ADDRESS');
    v10:=Scalar('ADDRESS');
    v11:=Scalar('ADDRESS');
    H.Call('Heap.ALLOCATE',[v1,Builtin('SIZE',[v1.V.Deref])]);
    H.Call('Heap.ALLOCATE',[v2,Builtin('SIZE',[v2.V.Deref])]);
    H.Call('Heap.ALLOCATE',[v3,Builtin('SIZE',[v3.V.Deref])]);
    H.Call('Heap.ALLOCATE',[v4,Builtin('SIZE',[v4.V.Deref])]);
    H.Call('Heap.ALLOCATE',[v5,Builtin('SIZE',[v5.V.Deref])]);
    H.Call('Heap.ALLOCATE',[v6,Builtin('SIZE',[v6.V.Deref])]);
    H.Call('Heap.ALLOCATE',[v7,Builtin('SIZE',[v7.V.Deref])]);
    H.Call('Heap.ALLOCATE',[v8,Builtin('SIZE',[v8.V.Deref])]);
    H.Call('Heap.ALLOCATE',[v9,Builtin('SIZE',[v9.V.Deref])]);
    H.Call('Heap.ALLOCATE',[v10,Builtin('SIZE',[v10.V.Deref])]);
    H.Call('Heap.ALLOCATE',[v11,Builtin('SIZE',[v11.V.Deref])]);
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#55#45#49),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Heap.ALLOCATE']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case63(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P7D3 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#55#45#51),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  H.Require(['T6P7D3.P']);
  H.Require(['T6P7D3.V']);
  Result:=Main([]);
end;

function Case64(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P7D4 }
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#55#45#52),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  H.Require(['T6P7D4.T1']);
  Result:=Main([]);
end;

function Case66(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T6P8D1 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    function p8(const A: array of ICell): ICell; { p1 }
    var
      v9: ICell;
      v10: ICell;
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v9:=A[0];
      v10:=A[1].V.Clone;
      v11:=A[2];
      if Bool(ArcBinary('>',v9,Num(0)).V.Truth and ArcBinary('>',v10,ArcReal(1.0)).V.Truth).V.Truth then begin
        v10.V.Put(ArcBinary('/',v10,ArcReal(2.0)));
        v9.V.Put(ArcBinary('-',v9,Num(1)));
      end;
    end;
    function p12(const A: array of ICell): ICell; { p2 }
    var
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v13:=A[0].V.Clone;
      v6.V.Item(Num(1).V.N).V.Put(v13);
    end;
    function p14(const A: array of ICell): ICell; { p3 }
    var
      v15: ICell;
      v16: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v15:=A[0].V.Clone;
      v16:=A[1];
      if ArcBinary('>',v15,Num(0)).V.Truth then begin
        v16.V.Put(ArcBinary('-',v16,ArcBinary('/',v16,ArcReal(2.0))));
        Exit(Bool(True).V.Clone);
      end
      else begin
        v16.V.Put(ArcBinary('+',v16,ArcBinary('/',v16,ArcReal(2.0))));
        Exit(Bool(False).V.Clone);
      end;
    end;
    function p17(const A: array of ICell): ICell; { p4 }
    var
      v18: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v18:=A[0];
      if v7.V.Truth then begin
        v18.V.Item(Num(2).V.N).V.Put(ArcReal(5.0));
      end
      else begin
        v18.V.Item(Num(2).V.N).V.Put(ArcUnary('-',ArcReal(5.0)));
      end;
    end;
    function p19(const A: array of ICell): ICell; { p5 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v6.V.Item(Num(2).V.N).V.Put(ArcBinary('/',v6.V.Item(Num(2).V.N),ArcReal(2.0)));
    end;
  begin
    Result:=nil;
    v1:=Scalar('PROC');
    v2:=Scalar('PROC');
    v3:=Scalar('PROC');
    v4:=Scalar('PROC');
    v5:=Scalar('PROC');
    v6:=ArcVector(Num(1),Num(10),Scalar('REAL'));
    v7:=Scalar('BOOLEAN');
    v1.V.Put(Callback(@p8));
    v2.V.Put(Callback(@p12));
    v3.V.Put(Callback(@p14));
    v4.V.Put(Callback(@p17));
    v5.V.Put(Callback(@p19));
    H.Call('InOut.WriteString',[TextValue(#80#65#83#83#46#46#46#54#46#56#45#49),Num(12)]);
    if Entry='p1' then Exit(p8(Args));
    if Entry='p2' then Exit(p12(Args));
    if Entry='p3' then Exit(p14(Args));
    if Entry='p4' then Exit(p17(Args));
    if Entry='p5' then Exit(p19(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function RunCase(H:TImports; Index:Integer):ICell;
begin
  case Index of
    1: Result:=Case1(H,'',[]);
    2: Result:=Case2(H,'',[]);
    4: Result:=Case4(H,'',[]);
    5: Result:=Case5(H,'',[]);
    6: Result:=Case6(H,'',[]);
    7: Result:=Case7(H,'',[]);
    9: Result:=Case9(H,'',[]);
    15: Result:=Case15(H,'',[]);
    20: Result:=Case20(H,'',[]);
    21: Result:=Case21(H,'',[]);
    26: Result:=Case26(H,'',[]);
    28: Result:=Case28(H,'',[]);
    29: Result:=Case29(H,'',[]);
    31: Result:=Case31(H,'',[]);
    35: Result:=Case35(H,'',[]);
    36: Result:=Case36(H,'',[]);
    40: Result:=Case40(H,'',[]);
    42: Result:=Case42(H,'',[]);
    43: Result:=Case43(H,'',[]);
    44: Result:=Case44(H,'',[]);
    46: Result:=Case46(H,'',[]);
    47: Result:=Case47(H,'',[]);
    49: Result:=Case49(H,'',[]);
    50: Result:=Case50(H,'',[]);
    55: Result:=Case55(H,'',[]);
    56: Result:=Case56(H,'',[]);
    58: Result:=Case58(H,'',[]);
    59: Result:=Case59(H,'',[]);
    61: Result:=Case61(H,'',[]);
    63: Result:=Case63(H,'',[]);
    64: Result:=Case64(H,'',[]);
    66: Result:=Case66(H,'',[]);
  else raise EMxFault.Create('No executable test at this index') end;
end;
end.
