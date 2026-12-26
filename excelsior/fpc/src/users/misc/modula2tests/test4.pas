unit test4;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
const CaseCount=28;
function RunCase(H:TImports; Index:Integer):ICell;
implementation
uses ExArchive,ExKronos;
function Case1(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10D1 }
  var
    v1: ICell;
    v2: ICell;
    function p3(const A: array of ICell): ICell; { proc }
    var
      v4: ICell;
      v5: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v4:=A[0].V.Clone;
      v5:=Scalar('INTEGER');
      v5.V.Put(v4);
    end;
    function p6(const A: array of ICell): ICell; { F }
    var
      v7: ICell;
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v7:=A[0].V.Clone;
      v8:=Scalar('REAL');
      v8.V.Put(ArcBinary('*',v7,v7));
      Exit(v8.V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('REAL');
    v1.V.Put(Num(1));
    v2.V.Put(ArcReal(0.49));
    p3([v1]);
    v2.V.Put(ArcBinary('/',ArcReal(1.0),p6([v2])));
    H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#48#45#49),Num(11)]);
    if Entry='proc' then Exit(p3(Args));
    if Entry='F' then Exit(p6(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case4(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10D4 }
  var
    v1: ICell;
    function p2(const A: array of ICell): ICell; { P1 }
      function p3(const A: array of ICell): ICell; { P2 }
        function p4(const A: array of ICell): ICell; { P3 }
          function p5(const A: array of ICell): ICell; { P4 }
            function p6(const A: array of ICell): ICell; { P5 }
              function p7(const A: array of ICell): ICell; { P6 }
                function p8(const A: array of ICell): ICell; { P7 }
                  function p9(const A: array of ICell): ICell; { P8 }
                    function p10(const A: array of ICell): ICell; { P9 }
                      function p11(const A: array of ICell): ICell; { P10 }
                        function p12(const A: array of ICell): ICell; { P11 }
                          function p13(const A: array of ICell): ICell; { P12 }
                            function p14(const A: array of ICell): ICell; { P13 }
                              function p15(const A: array of ICell): ICell; { P14 }
                                function p16(const A: array of ICell): ICell; { P15 }
                                begin
                                  Result:=nil;
                                  CheckCount(A,0);
                                  v1.V.Put(ArcBinary('+',v1,Num(1)));
                                end;
                              begin
                                Result:=nil;
                                CheckCount(A,0);
                                p16([]);
                              end;
                            begin
                              Result:=nil;
                              CheckCount(A,0);
                              p15([]);
                            end;
                          begin
                            Result:=nil;
                            CheckCount(A,0);
                            p14([]);
                          end;
                        begin
                          Result:=nil;
                          CheckCount(A,0);
                          p13([]);
                        end;
                      begin
                        Result:=nil;
                        CheckCount(A,0);
                        p12([]);
                      end;
                    begin
                      Result:=nil;
                      CheckCount(A,0);
                      p11([]);
                    end;
                  begin
                    Result:=nil;
                    CheckCount(A,0);
                    p10([]);
                  end;
                begin
                  Result:=nil;
                  CheckCount(A,0);
                  p9([]);
                end;
              begin
                Result:=nil;
                CheckCount(A,0);
                p8([]);
              end;
            begin
              Result:=nil;
              CheckCount(A,0);
              p7([]);
            end;
          begin
            Result:=nil;
            CheckCount(A,0);
            p6([]);
          end;
        begin
          Result:=nil;
          CheckCount(A,0);
          p5([]);
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
        p4([]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      p3([]);
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v1.V.Put(Num(0));
    p2([]);
    H.Call('InOut.WriteString',[TextValue(#245#210#207#215#197#206#216#32#215#204#207#214#197#206#206#207#211#212#201#32#208#210#207#195#197#196#213#210#62#61#49#53#32#32#80#97#115#115#46#46#46#49#48#45#52),Num(32)]);
    if Entry='P1' then Exit(p2(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case5(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10D5 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    function p4(const A: array of ICell): ICell; { W1 }
    var
      v5: ICell;
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v5:=A[0].V.Clone;
      v6:=A[1].V.Clone;
      v3.V.Item(v5.V.N).V.Field('N').V.Put(v5);
      v3.V.Item(v5.V.N).V.Field('B').V.Put(v6);
    end;
    function p7(const A: array of ICell): ICell; { W2 }
    begin
      Result:=nil;
      CheckCount(A,0);
      p4([v1,v2]);
      if ArcBinary('=',v3.V.Item(Num(1).V.N).V.Field('B'),TextValue(#65)).V.Truth then begin
        H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#48#46#53),Num(11)]);
      end
      else begin
        H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#49#48#45#53),Num(11)]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(1);
    v2:=Scalar('CHAR');
    v3:=ArcVector(Num(0),H.Lookup('T10D5.HIGH._13'),ArcRecord(['N','B'],[Scalar('INTEGER'),Scalar('CHAR')]));
    v2.V.Put(TextValue(#65));
    p7([]);
    if Entry='W1' then Exit(p4(Args));
    if Entry='W2' then Exit(p7(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  H.Require(['T10D5.HIGH._13']);
  Result:=Main([]);
end;

function Case6(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10D6 }
    function p1(const A: array of ICell): ICell; { FIB }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      if Bool(ArcBinary('=',v2,Num(1)).V.Truth or ArcBinary('=',v2,Num(2)).V.Truth).V.Truth then begin
        Exit(Num(1).V.Clone);
      end
      else begin
        Exit(ArcBinary('+',p1([ArcBinary('-',v2,Num(1))]),p1([ArcBinary('-',v2,Num(2))])).V.Clone);
      end;
    end;
  begin
    Result:=nil;
    if Bool(ArcBinary('=',p1([Num(2)]),Num(1)).V.Truth and ArcBinary('=',p1([Num(4)]),Num(3)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#48#45#54),Num(11)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#49#48#45#54),Num(11)]);
    end;
    if Entry='FIB' then Exit(p1(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case7(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10D7 }
    function p1(const A: array of ICell): ICell; { fib }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      if Bool(ArcBinary('=',v2,Num(1)).V.Truth or ArcBinary('=',v2,Num(2)).V.Truth).V.Truth then begin
        Exit(Num(1).V.Clone);
      end
      else begin
        Exit(ArcBinary('+',p1([ArcBinary('-',v2,Num(1))]),p1([ArcBinary('-',v2,Num(2))])).V.Clone);
      end;
    end;
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#197#203#213#210#211#201#209#32#199#204#213#194#201#206#207#202#32#49#53),Num(22)]);
    H.Call('InOut.WriteLn',[]);
    if ArcBinary('=',p1([Num(20)]),Num(6765)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#48#45#55#46#46#46#81#85#65#76#73#84#89),Num(22)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#49#48#45#55#46#46#46#81#85#65#76#73#84#89),Num(22)]);
    end;
    if Entry='fib' then Exit(p1(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteLn']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case8(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10D8 }
    function p1(const A: array of ICell): ICell; { min_proc }
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#48#45#56),Num(11)]);
    if Entry='min_proc' then Exit(p1(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case9(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10D9 }
    function p1(const A: array of ICell): ICell; { empty }
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
  begin
    Result:=nil;
    H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#48#45#57),Num(11)]);
    if Entry='empty' then Exit(p1(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case10(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10P1D1 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    tmp8: Integer;
    tmp9: Integer;
    function p5(const A: array of ICell): ICell; { PARAM }
    var
      v6: ICell;
      v7: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v6:=A[0].V.Clone;
      v7:=A[1];
      if Bool(ArcBinary('=',v6,v1).V.Truth and ArcBinary('=',v7,v3).V.Truth).V.Truth then begin
        v4.V.Put(ArcBinary('+',v4,Num(1)));
      end;
      v7.V.Put(ArcBinary('+',v7,Num(1)));
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v4.V.Put(Num(0));
    v3.V.Put(Num(0));
    v1.V.Put(Num(0));
    tmp8 := Num(9).V.N;
    tmp9 := Num(1).V.N;
    while InLoop(v1,tmp8,tmp9) do begin
      ExCheckpoint;
      v2.V.Put(v1);
      p5([v2,v3]);
      Advance(v1,tmp9);
    end;
    if ArcBinary('=',v4,Num(10)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#48#46#49#45#49),Num(13)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#49#48#46#49#45#49),Num(13)]);
    end;
    if Entry='PARAM' then Exit(p5(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case12(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10P1D3 }
  var
    v1: ICell;
    function p2(const A: array of ICell): ICell; { proc }
    var
      v3: ICell;
      v4: ICell;
      v5: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v3:=A[0].V.Clone;
      v4:=A[1];
      v5:=Scalar('INTEGER');
      v5.V.Put(Num(0));
      v3.V.Put(v5);
      v4.V.Put(Num(1));
      if ArcBinary('=',v3,Num(0)).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end
      else begin
        Exit(Bool(False).V.Clone);
      end;
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    if Bool(p2([Num(1),v1]).V.Truth and ArcBinary('=',v1,Num(1)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#48#46#49#45#51),Num(13)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#49#48#46#49#45#51),Num(13)]);
    end;
    if Entry='proc' then Exit(p2(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case13(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10P1D4 }
  var
    v1: ICell;
    v2: ICell;
    function p3(const A: array of ICell): ICell; { proc1 }
    var
      v4: ICell;
      v5: ICell;
      v6: ICell;
      v7: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v4:=A[0];
      v5:=A[1];
      v6:=A[2].V.Clone;
      v7:=A[3];
      v4.V.Put(ArcBinary('*',v5,v5));
      v5.V.Put(ArcBinary('-',v5,ArcReal(1.0)));
      v6.V.Field('a').V.Put(v7.V.Item(Num(1).V.N));
    end;
    function p8(const A: array of ICell): ICell; { proc2 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v1.V.Put(v2);
    end;
    function p9(const A: array of ICell): ICell; { proc3 }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(Bool(True).V.Clone);
    end;
    function p10(const A: array of ICell): ICell; { proc4 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v2.V.Put(v1);
    end;
  begin
    Result:=nil;
    v1:=Scalar('REAL');
    v2:=Scalar('REAL');
    H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#48#46#49#45#52),Num(13)]);
    if Entry='proc1' then Exit(p3(Args));
    if Entry='proc2' then Exit(p8(Args));
    if Entry='proc3' then Exit(p9(Args));
    if Entry='proc4' then Exit(p10(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case14(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10P1D5 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    function p5(const A: array of ICell): ICell; { var }
    var
      v6: ICell;
      v7: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v6:=A[0];
      v7:=A[1];
      v6.V.Put(v7);
    end;
    function p8(const A: array of ICell): ICell; { val }
    var
      v9: ICell;
      v10: ICell;
      v11: ICell;
      v12: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v9:=A[0].V.Clone;
      v10:=A[1].V.Clone;
      v11:=Scalar('INTEGER');
      v12:=Scalar('INTEGER');
      v11.V.Put(v9);
      v12.V.Put(v10);
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v1.V.Put(Num(1));
    v2.V.Put(Num(0));
    v3.V.Put(Num(0));
    v4.V.Put(Num(10));
    p5([v1,v2]);
    p8([v3,v4]);
    H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#48#46#49#45#53),Num(13)]);
    if Entry='var' then Exit(p5(Args));
    if Entry='val' then Exit(p8(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case16(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10P1D8 }
  var
    v1: ICell;
    function p2(const A: array of ICell): ICell; { var }
    var
      v3: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v3:=A[0];
      v3.V.Put(Num(0));
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    p2([v1]);
    H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#48#46#49#45#56),Num(17)]);
    if Entry='var' then Exit(p2(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case19(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T10P1D11 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    tmp17: Integer;
    tmp18: Integer;
    function p6(const A: array of ICell): ICell; { PR1 }
    var
      v7: ICell;
      v8: ICell;
      tmp9: Integer;
      tmp10: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v7:=A[0];
      v8:=Scalar('INTEGER');
      v8.V.Put(Num(0));
      tmp9 := v1.V.N;
      tmp10 := Num(1).V.N;
      while InLoop(v8,tmp9,tmp10) do begin
        ExCheckpoint;
        v7.V.Item(v8.V.N).V.Put(v8);
        Advance(v8,tmp10);
      end;
    end;
    function p11(const A: array of ICell): ICell; { PR2 }
    var
      v12: ICell;
      v13: ICell;
      v14: ICell;
      tmp15: Integer;
      tmp16: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v12:=A[0];
      v13:=A[1].V.Clone;
      v14:=Scalar('INTEGER');
      v14.V.Put(Num(0));
      tmp15 := v13.V.N;
      tmp16 := Num(1).V.N;
      while InLoop(v14,tmp15,tmp16) do begin
        ExCheckpoint;
        v12.V.Item(v14.V.N).V.Put(v14);
        Advance(v14,tmp16);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(10);
    v2:=ArcVector(Num(0),v1,Scalar('INTEGER'));
    v3:=ArcVector(Num(0),v1,Scalar('INTEGER'));
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    p6([v2]);
    p11([v3,v1]);
    v4.V.Put(Num(0));
    v5.V.Put(Num(0));
    tmp17 := v1.V.N;
    tmp18 := Num(1).V.N;
    while InLoop(v5,tmp17,tmp18) do begin
      ExCheckpoint;
      if Bool(ArcBinary('=',v2.V.Item(v5.V.N),v5).V.Truth and ArcBinary('=',v3.V.Item(v5.V.N),v5).V.Truth).V.Truth then begin
        v4.V.Put(ArcBinary('+',v4,Num(1)));
      end;
      Advance(v5,tmp18);
    end;
    if ArcBinary('=',v4,Num(11)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#48#46#49#45#49#49),Num(14)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#49#48#46#49#45#49#49),Num(14)]);
    end;
    if Entry='PR1' then Exit(p6(Args));
    if Entry='PR2' then Exit(p11(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case20(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T11D1 }
    function p1(const A: array of ICell): ICell; { M2 }
      function p2(const A: array of ICell): ICell; { F }
      var
        v3: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v3:=A[0].V.Clone;
        v3.V.Put(ArcBinary('*',v3,v3));
        Exit(v3.V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p4(const A: array of ICell): ICell; { PR }
      function p5(const A: array of ICell): ICell; { M1 }
      var
        v6: ICell;
        v7: ICell;
        tmp8: Integer;
        tmp9: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v6:=Scalar('INTEGER');
        v7:=Scalar('INTEGER');
        v6.V.Put(Num(0));
        v7.V.Put(Num(1));
        tmp8 := Num(5).V.N;
        tmp9 := Num(1).V.N;
        while InLoop(v7,tmp8,tmp9) do begin
          ExCheckpoint;
          v6.V.Put(ArcBinary('+',v6,H.Call('M2.F',[v7])));
          Advance(v7,tmp9);
        end;
        if ArcBinary('=',v6,Num(55)).V.Truth then begin
          H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#49#45#49),Num(11)]);
        end
        else begin
          H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#49#49#45#49),Num(11)]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      p5([]);
    end;
  begin
    Result:=nil;
    p1([]);
    p4([]);
    if Entry='M2' then Exit(p1(Args));
    if Entry='PR' then Exit(p4(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  H.Require(['M2.F']);
  Result:=Main([]);
end;

function Case22(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T11D3 }
  var
    v1: ICell;
    function p2(const A: array of ICell): ICell; { PRO }
    var
      v3: ICell;
      v4: ICell;
      v5: ICell;
      function p6(const A: array of ICell): ICell; { M1 }
      begin
        Result:=nil;
        CheckCount(A,0);
        v4.V.Put(v3);
        v5.V.Put(Num(1));
      end;
      function p7(const A: array of ICell): ICell; { M2 }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('>',v4,v5).V.Truth then begin
          v1.V.Put(Bool(True));
        end
        else begin
          v1.V.Put(Bool(False));
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v3:=Num(10);
      v4:=Scalar('INTEGER');
      v5:=Scalar('INTEGER');
      p6([]);
      p7([]);
      if v1.V.Truth then begin
        H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#49#45#51),Num(11)]);
      end
      else begin
        H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#49#49#45#51),Num(11)]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    p2([]);
    if Entry='PRO' then Exit(p2(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case23(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T11D4 }
    function p1(const A: array of ICell): ICell; { M1 }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v2:=Scalar('CHAR');
      v2.V.Put(TextValue(#42));
    end;
    function p3(const A: array of ICell): ICell; { PRO }
    var
      v4: ICell;
      v5: ICell;
      function p6(const A: array of ICell): ICell; { M2 }
      begin
        Result:=nil;
        CheckCount(A,0);
        v5.V.Put(Callback(@p1).V.Field('S'));
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v4:=A[0].V.Clone;
      v5:=Scalar('CHAR');
      p6([]);
      if ArcBinary('=',v4,v5).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end
      else begin
        Exit(Bool(False).V.Clone);
      end;
    end;
  begin
    Result:=nil;
    p1([]);
    if Bool(p3([TextValue(#42)]).V.Truth and ArcUnary('NOT',p3([TextValue(#43)])).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#49#45#52),Num(11)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#49#49#45#52),Num(11)]);
    end;
    if Entry='M1' then Exit(p1(Args));
    if Entry='PRO' then Exit(p3(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case24(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T11D5 }
    function p1(const A: array of ICell): ICell; { M1 }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v2:=Scalar('INTEGER');
      v2.V.Put(Num(10));
    end;
    function p3(const A: array of ICell): ICell; { M2 }
    var
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v4:=Scalar('BOOLEAN');
      v4.V.Put(Bool(True));
    end;
    function p5(const A: array of ICell): ICell; { PRO }
    var
      v6: ICell;
      function p7(const A: array of ICell): ICell; { M }
      begin
        Result:=nil;
        CheckCount(A,0);
        if Bool(ArcBinary('=',Callback(@p1).V.Field('NOM'),Num(10)).V.Truth and H.Lookup('M2.NOM').V.Truth).V.Truth then begin
          v6.V.Put(Bool(True));
        end
        else begin
          v6.V.Put(Bool(False));
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v6:=Scalar('BOOLEAN');
      p7([]);
      if v6.V.Truth then begin
        H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#49#45#53),Num(11)]);
      end
      else begin
        H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#49#49#45#53),Num(11)]);
      end;
    end;
  begin
    Result:=nil;
    p1([]);
    p3([]);
    p5([]);
    if Entry='M1' then Exit(p1(Args));
    if Entry='M2' then Exit(p3(Args));
    if Entry='PRO' then Exit(p5(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  H.Require(['M2.NOM']);
  Result:=Main([]);
end;

function Case27(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T11D8 }
  var
    v1: ICell;
    v2: ICell;
    function p3(const A: array of ICell): ICell; { M1 }
      function p4(const A: array of ICell): ICell; { F }
      var
        v5: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v5:=A[0].V.Clone;
        if ArcBinary('>',v5,v1).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p6(const A: array of ICell): ICell; { M2 }
      function p7(const A: array of ICell): ICell; { F }
      var
        v8: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v8:=A[0].V.Clone;
        if ArcBinary('<',v8,v1).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p9(const A: array of ICell): ICell; { M3 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v2.V.Put(H.Call('T11D8.F',[Num(10)]));
    end;
  begin
    Result:=nil;
    v1:=Num(5);
    v2:=Scalar('BOOLEAN');
    p3([]);
    p6([]);
    p9([]);
    if v2.V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#49#45#56),Num(11)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#49#49#45#56),Num(11)]);
    end;
    if Entry='M1' then Exit(p3(Args));
    if Entry='M2' then Exit(p6(Args));
    if Entry='M3' then Exit(p9(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  H.Require(['T11D8.F']);
  Result:=Main([]);
end;

function Case28(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T11D9 }
    function p1(const A: array of ICell): ICell; { M1 }
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p2(const A: array of ICell): ICell; { M2 }
    var
      v3: ICell;
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v3:=H.NewValue('M1.REC');
      v4:=H.NewValue('M1.COLOUR');
      v4.V.Put(H.Lookup('T11D9.GREEN'));
      v3.V.Field('A').V.Put(Num(0));
      v3.V.Field('B').V.Put(Num(1));
    end;
  begin
    Result:=nil;
    p1([]);
    p2([]);
    H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#49#49#45#57),Num(11)]);
    if Entry='M1' then Exit(p1(Args));
    if Entry='M2' then Exit(p2(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  H.Require(['M1.COLOUR']);
  H.Require(['M1.REC']);
  H.Require(['T11D9.GREEN']);
  Result:=Main([]);
end;

function RunCase(H:TImports; Index:Integer):ICell;
begin
  case Index of
    1: Result:=Case1(H,'',[]);
    4: Result:=Case4(H,'',[]);
    5: Result:=Case5(H,'',[]);
    6: Result:=Case6(H,'',[]);
    7: Result:=Case7(H,'',[]);
    8: Result:=Case8(H,'',[]);
    9: Result:=Case9(H,'',[]);
    10: Result:=Case10(H,'',[]);
    12: Result:=Case12(H,'',[]);
    13: Result:=Case13(H,'',[]);
    14: Result:=Case14(H,'',[]);
    16: Result:=Case16(H,'',[]);
    19: Result:=Case19(H,'',[]);
    20: Result:=Case20(H,'',[]);
    22: Result:=Case22(H,'',[]);
    23: Result:=Case23(H,'',[]);
    24: Result:=Case24(H,'',[]);
    27: Result:=Case27(H,'',[]);
    28: Result:=Case28(H,'',[]);
  else raise EMxFault.Create('No executable test at this index') end;
end;
end.
