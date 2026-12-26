unit intCPU;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { intCPU }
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
    function p16(const A: array of ICell): ICell; { Next }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('INC',[H.Lookup('intCPU.PC')]);
      Exit(Builtin('ORD',[v10.V.Deref.V.Item(ArcBinary('-',H.Lookup('intCPU.PC'),Num(1)).V.N)]).V.Clone);
    end;
    function p17(const A: array of ICell): ICell; { Next2 }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(ArcBinary('+',p16([]),ArcBinary('*',p16([]),Num(256))).V.Clone);
    end;
    function p18(const A: array of ICell): ICell; { Next4 }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),p17([])),CastTo(Scalar('BITSET'),ArcBinary('<<',p17([]),Num(16))))).V.Clone);
    end;
    function p19(const A: array of ICell): ICell; { push }
    var
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v20:=A[0].V.Clone;
      if ArcBinary('<=',H.Lookup('intCPU.sp'),Builtin('HIGH',[H.Lookup('intCPU.AStack')])).V.Truth then begin
        H.Lookup('intCPU.AStack').V.Item(H.Lookup('intCPU.sp').V.N).V.Put(v20);
        Builtin('INC',[H.Lookup('intCPU.sp')]);
        Exit;
      end;
      v14.V.Put(Bool(True));
    end;
    function p21(const A: array of ICell): ICell; { pop }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('>',H.Lookup('intCPU.sp'),Num(0)).V.Truth then begin
        Builtin('DEC',[H.Lookup('intCPU.sp')]);
        Exit(H.Lookup('intCPU.AStack').V.Item(H.Lookup('intCPU.sp').V.N).V.Clone);
      end;
      v14.V.Put(Bool(True));
      Exit(Num(0).V.Clone);
    end;
    function p22(const A: array of ICell): ICell; { Empty }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(ArcBinary('=',H.Lookup('intCPU.sp'),Num(0)).V.Clone);
    end;
    function p23(const A: array of ICell): ICell; { Mark }
    var
      v24: ICell;
      v25: ICell;
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v24:=A[0].V.Clone;
      v25:=A[1].V.Clone;
      v26:=Scalar('INTEGER');
      v26.V.Put(H.Lookup('intCPU.S'));
      H.Call('intCPU.CoreWRS',[v24]);
      Builtin('INC',[H.Lookup('intCPU.S')]);
      H.Call('intCPU.CoreWRS',[H.Lookup('intCPU.L')]);
      Builtin('INC',[H.Lookup('intCPU.S')]);
      if v25.V.Truth then begin
        H.Call('intCPU.CoreWRS',[ArcBinary('+',CastTo(Scalar('BITSET'),H.Lookup('intCPU.PC')),AddRange(Scalar('BITSET'),H.Lookup('intCPU.ExternalBit'),nil))]);
      end
      else begin
        H.Call('intCPU.CoreWRS',[H.Lookup('intCPU.PC')]);
      end;
      Builtin('INC',[H.Lookup('intCPU.S'),Num(2)]);
      H.Lookup('intCPU.L').V.Put(v26);
    end;
    function p27(const A: array of ICell): ICell; { unpack }
    var
      v28: ICell;
      v29: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v28:=A[0];
      v29:=A[1].V.Clone;
      Result:=H.Call('intCPU.CODE.unpack.8aa3aafd79',A);
    end;
    function p30(const A: array of ICell): ICell; { pack }
    var
      v31: ICell;
      v32: ICell;
      v33: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v31:=A[0];
      v32:=A[1].V.Clone;
      v33:=A[2].V.Clone;
      Result:=H.Call('intCPU.CODE.pack.1547c8b91f',A);
    end;
    function p34(const A: array of ICell): ICell; { CalcPH }
    var
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v35:=A[0].V.Clone;
      v36:=A[1].V.Clone;
      v37:=Scalar('INTEGER');
      v38:=Scalar('INTEGER');
      v39:=Scalar('INTEGER');
      v40:=Scalar('INTEGER');
      v41:=Scalar('INTEGER');
      Builtin('ASSERT',[ArcBinary('=',v35,CastTo(Scalar('INTEGER'),ArcBinary('-',CastTo(Scalar('BITSET'),v35),AddRange(Scalar('BITSET'),Num(29),Num(31)))))]);
      if ArcBinary('IN',Num(12),H.Lookup('intCPU.M')).V.Truth then begin
        H.Lookup('intCPU.page').V.Put(ArcBinary('DIV',v35,Num(1024)));
        H.Lookup('intCPU.segment').V.Put(ArcBinary('DIV',H.Lookup('intCPU.page'),Num(1024)));
        H.Lookup('intCPU.page').V.Put(ArcBinary('MOD',H.Lookup('intCPU.page'),Num(1024)));
        Builtin('ASSERT',[ArcBinary('<',H.Lookup('intCPU.segment'),Num(512))]);
        if ArcBinary('>',H.Lookup('intCPU.segment'),ArcBinary('MOD',H.Lookup('intCPU.ST'),Num(1024))).V.Truth then begin
          Exit(Num(12).V.Clone);
        end;
        v37.V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),ArcBinary('-',CastTo(Scalar('BITSET'),H.Lookup('intCPU.ST')),AddRange(Scalar('BITSET'),Num(0),Num(9)))),H.Lookup('intCPU.segment')));
        v40.V.Put(H.Call('intCPU.CoreRDph',[v37]));
        if ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),v40)).V.Truth then begin
          Exit(Num(12).V.Clone);
        end;
        if ArcBinary('>',H.Lookup('intCPU.page'),ArcBinary('MOD',v40,Num(1024))).V.Truth then begin
          Exit(Num(13).V.Clone);
        end;
        v38.V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),ArcBinary('-',CastTo(Scalar('BITSET'),v40),AddRange(Scalar('BITSET'),Num(0),Num(9)))),H.Lookup('intCPU.page')));
        H.Lookup('intCPU.pageAdr').V.Put(H.Call('intCPU.CoreRDph',[v38]));
        if ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),H.Lookup('intCPU.pageAdr'))).V.Truth then begin
          Exit(Num(13).V.Clone);
        end;
        if v36.V.Truth then begin
          if ArcBinary('IN',Num(30),CastTo(Scalar('BITSET'),H.Lookup('intCPU.pageAdr'))).V.Truth then begin
            Exit(Num(14).V.Clone);
          end;
          if ArcBinary('IN',Num(29),CastTo(Scalar('BITSET'),H.Lookup('intCPU.pageAdr'))).V.Truth then begin
            if ArcBinary('IN',Num(30),CastTo(Scalar('BITSET'),v40)).V.Truth then begin
              Exit(Num(14).V.Clone);
            end;
            if ArcBinary('IN',Num(29),CastTo(Scalar('BITSET'),v40)).V.Truth then begin
              Builtin('EXCL',[CastTo(Scalar('BITSET'),v40),Num(29)]);
              H.Call('intCPU.CoreWRph',[v37,v40]);
            end;
            Builtin('EXCL',[CastTo(Scalar('BITSET'),H.Lookup('intCPU.pageAdr')),Num(29)]);
            H.Call('intCPU.CoreWRph',[v38,H.Lookup('intCPU.pageAdr')]);
          end;
        end;
        H.Call('intRAM.SetAdr',[v35,H.Lookup('intCPU.pageAdr'),ArcBinary('IN',Num(29),CastTo(Scalar('BITSET'),H.Lookup('intCPU.pageAdr')))]);
        Exit(Num(0).V.Clone);
      end
      else begin
        H.Call('intRAM.SetAdr',[v35,CastTo(Scalar('INTEGER'),ArcBinary('-',CastTo(Scalar('BITSET'),v35),AddRange(Scalar('BITSET'),Num(0),Num(9)))),Bool(False)]);
        Exit(Num(0).V.Clone);
      end;
    end;
    function p42(const A: array of ICell): ICell; { CheckAdr }
    var
      v43: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v43:=A[0].V.Clone;
      if H.Lookup('intRAM.FailPH').V.Truth then begin
        Exit;
      end;
    end;
    function p44(const A: array of ICell): ICell; { SaveRegs }
    var
      v45: ICell;
      v46: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v45:=Scalar('INTEGER');
      v46:=Scalar('INTEGER');
      Builtin('ASSERT',[ArcUnary('NOT',H.Lookup('intRAM.FailPH'))]);
      Builtin('ASSERT',[ArcUnary('NOT',v11)]);
      Builtin('ASSERT',[v15]);
      H.Call('intCPU.CheckWrAdr',[H.Lookup('intCPU.P')]);
      H.Call('intCPU.CheckWrAdr',[ArcBinary('+',H.Lookup('intCPU.P'),Num(15))]);
      if v11.V.Truth then begin
        H.Call('Terminal.print',[TextValue(#228#201#211#203#210#201#208#212#207#210#32#208#210#207#195#197#211#211#193#32#37#36#56#104#32#201#211#222#197#218#32#201#218#32#198#201#218#201#222#197#211#203#207#202#32#208#193#205#209#212#201#33#92#110),H.Lookup('intCPU.P')]);
        Builtin('HALT',[Num(1)]);
      end;
      v45.V.Put(ArcBinary('+',H.Lookup('intCPU.P'),Num(8)));
      v46.V.Put(Num(0));
      while ArcUnary('NOT',p22([])).V.Truth do begin
        ExCheckpoint;
        H.Call('intRAM.CoreWR',[v45,p21([])]);
        Builtin('INC',[v45]);
        Builtin('INC',[v46]);
      end;
      H.Call('intRAM.CoreWR',[ArcBinary('+',H.Lookup('intCPU.P'),Num(7)),v46]);
      H.Call('intRAM.CoreWR',[H.Lookup('intCPU.P'),H.Lookup('intCPU.G')]);
      H.Call('intRAM.CoreWR',[ArcBinary('+',H.Lookup('intCPU.P'),Num(1)),H.Lookup('intCPU.L')]);
      H.Call('intRAM.CoreWR',[ArcBinary('+',H.Lookup('intCPU.P'),Num(2)),H.Lookup('intCPU.PC')]);
      H.Call('intRAM.CoreWR',[ArcBinary('+',H.Lookup('intCPU.P'),Num(3)),H.Lookup('intCPU.M')]);
      H.Call('intRAM.CoreWR',[ArcBinary('+',H.Lookup('intCPU.P'),Num(4)),H.Lookup('intCPU.S')]);
      Builtin('ASSERT',[ArcUnary('NOT',H.Lookup('intRAM.FailPH'))]);
      v15.V.Put(Bool(False));
    end;
    function p47(const A: array of ICell): ICell; { RestoreRegs }
    var
      v48: ICell;
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v48:=Scalar('INTEGER');
      v49:=Scalar('INTEGER');
      Builtin('ASSERT',[ArcUnary('NOT',H.Lookup('intRAM.FailPH'))]);
      Builtin('ASSERT',[ArcUnary('NOT',v11)]);
      Builtin('ASSERT',[ArcUnary('NOT',v15)]);
      p42([H.Lookup('intCPU.P')]);
      p42([ArcBinary('+',H.Lookup('intCPU.P'),Num(15))]);
      if v11.V.Truth then begin
        Exit;
      end;
      H.Lookup('intCPU.G').V.Put(H.Call('intRAM.CoreRD',[H.Lookup('intCPU.P')]));
      H.Lookup('intCPU.F').V.Put(H.Call('intRAM.CoreRD',[H.Lookup('intCPU.G')]));
      v10.V.Put(H.Call('intRAM.GetCode',[H.Lookup('intCPU.F')]));
      H.Lookup('intCPU.D').V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.G'),Num(2))]));
      H.Lookup('intCPU.L').V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.P'),Num(1))]));
      H.Lookup('intCPU.PC').V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.P'),Num(2))]));
      H.Lookup('intCPU.M').V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.P'),Num(3))]));
      H.Lookup('intCPU.S').V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.P'),Num(4))]));
      H.Lookup('intCPU.H').V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.P'),Num(5))]));
      v48.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.P'),Num(7))]));
      v49.V.Put(ArcBinary('+',ArcBinary('+',H.Lookup('intCPU.P'),Num(8)),v48));
      if ArcBinary('>',v48,Builtin('SIZE',[H.Lookup('intCPU.AStack')])).V.Truth then begin
        v48.V.Put(Builtin('SIZE',[H.Lookup('intCPU.AStack')]));
      end;
      while ArcBinary('>',v48,Num(0)).V.Truth do begin
        ExCheckpoint;
        Builtin('DEC',[v48]);
        Builtin('DEC',[v49]);
        p19([H.Call('intRAM.CoreRD',[v49])]);
      end;
      Builtin('ASSERT',[ArcUnary('NOT',H.Lookup('intRAM.FailPH'))]);
    end;
    function p50(const A: array of ICell): ICell; { VecTrap }
    var
      v51: ICell;
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v51:=A[0].V.Clone;
      v52:=Scalar('INTEGER');
      v53:=Scalar('INTEGER');
      Builtin('ASSERT',[Bool(ArcBinary('>=',v51,Num(0)).V.Truth and ArcBinary('<',v51,Num(256)).V.Truth)]);
      p44([]);
      Builtin('ASSERT',[ArcUnary('NOT',Bool(Bool(v12.V.Truth or v13.V.Truth).V.Truth or v14.V.Truth))]);
      v52.V.Put(H.Call('intCPU.CoreRDph',[Num(0)]));
      v53.V.Put(H.Call('intCPU.Tag?',[]));
      H.Call('intCPU.CoreWRph',[Num(0),H.Call('intCPU.CoreRDph',[Num(1)])]);
      H.Call('intCPU.SetTag',[Num(0)]);
      H.Call('intCPU.CheckWrAdr',[Num(0)]);
      if v11.V.Truth then begin
        H.Call('Terminal.print',[TextValue(#247#197#203#212#207#210#207#215#32#208#210#197#210#217#215#193#206#201#202#32#206#197#212#32#215#32#198#201#218#201#222#197#211#203#207#202#32#208#193#205#209#212#201#33#92#110)]);
        Builtin('HALT',[Num(1)]);
      end;
      H.Call('intRAM.CoreWR',[ArcBinary('+',ArcBinary('*',v51,Num(4)),Num(1)),H.Lookup('intCPU.P')]);
      H.Call('intRAM.CoreWR',[ArcBinary('+',ArcBinary('*',v51,Num(4)),Num(2)),v52]);
      H.Call('intRAM.CoreWR',[ArcBinary('+',ArcBinary('*',v51,Num(4)),Num(3)),v53]);
      H.Lookup('intCPU.P').V.Put(H.Call('intRAM.CoreRD',[ArcBinary('*',v51,Num(4))]));
      p47([]);
      if v11.V.Truth then begin
        v11.V.Put(Bool(False));
        v52.V.Put(H.Call('intCPU.CoreRDph',[Num(0)]));
        v53.V.Put(H.Call('intCPU.Tag?',[]));
        H.Call('intCPU.CheckWrAdr',[Num(0)]);
        Builtin('ASSERT',[ArcUnary('NOT',v11)]);
        v51.V.Put(v2);
        H.Call('intRAM.CoreWR',[ArcBinary('+',ArcBinary('*',v51,Num(4)),Num(1)),H.Lookup('intCPU.P')]);
        H.Call('intRAM.CoreWR',[ArcBinary('+',ArcBinary('*',v51,Num(4)),Num(2)),v52]);
        H.Call('intRAM.CoreWR',[ArcBinary('+',ArcBinary('*',v51,Num(4)),Num(3)),v53]);
        H.Lookup('intCPU.P').V.Put(H.Call('intRAM.CoreRD',[ArcBinary('*',v51,Num(4))]));
        p47([]);
        if v11.V.Truth then begin
          H.Call('Terminal.print',[TextValue(#247#201#210#212#213#193#204#201#218#193#212#207#210#193#32#206#197#212#32#215#32#198#201#218#201#222#197#211#203#207#202#32#208#193#205#209#212#201#33#92#110)]);
          Builtin('HALT',[Num(1)]);
        end;
      end;
    end;
    function p54(const A: array of ICell): ICell; { Transfer }
    var
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v55:=A[0].V.Clone;
      v56:=Scalar('INTEGER');
      v57:=Scalar('INTEGER');
      v58:=Scalar('INTEGER');
      v59:=Scalar('INTEGER');
      p44([]);
      H.Lookup('intCPU.P').V.Put(v56);
      p47([]);
      if v11.V.Truth then begin
        v11.V.Put(Bool(False));
        v57.V.Put(H.Call('intCPU.CoreRDph',[Num(0)]));
        v58.V.Put(H.Call('intCPU.Tag?',[]));
        H.Call('intCPU.CoreWRph',[Num(0),H.Call('intCPU.CoreRDph',[Num(1)])]);
        H.Call('intCPU.SetTag',[Num(0)]);
        H.Call('intCPU.CheckWrAdr',[Num(0)]);
        if v11.V.Truth then begin
          H.Call('Terminal.print',[TextValue(#247#197#203#212#207#210#207#215#32#208#210#197#210#217#215#193#206#201#202#32#206#197#212#32#215#32#198#201#218#201#222#197#211#203#207#202#32#208#193#205#209#212#201#33#92#110)]);
          Builtin('HALT',[Num(1)]);
        end;
        v59.V.Put(v2);
        H.Call('intRAM.CoreWR',[ArcBinary('+',ArcBinary('*',v59,Num(4)),Num(1)),H.Lookup('intCPU.P')]);
        H.Call('intRAM.CoreWR',[ArcBinary('+',ArcBinary('*',v59,Num(4)),Num(2)),v57]);
        H.Call('intRAM.CoreWR',[ArcBinary('+',ArcBinary('*',v59,Num(4)),Num(3)),v58]);
        H.Lookup('intCPU.P').V.Put(H.Call('intRAM.CoreRD',[ArcBinary('*',v59,Num(4))]));
        p47([]);
        if v11.V.Truth then begin
          H.Call('Terminal.print',[TextValue(#247#201#210#212#213#193#204#201#218#193#212#207#210#193#32#206#197#212#32#215#32#198#201#218#201#222#197#211#203#207#202#32#208#193#205#209#212#201#33#92#110)]);
          Builtin('HALT',[Num(1)]);
        end;
      end;
    end;
    function p60(const A: array of ICell): ICell; { TryExecCmd }
    var
      v61: ICell;
      v62: ICell;
      tmp63: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v61:=Scalar('INTEGER');
      v62:=Scalar('INTEGER');
      v8.V.Put(p16([]));
      tmp63 := v8.V.Clone;
      if Matches(tmp63,Num(0),Num(15)) then begin
        p19([ArcBinary('MOD',v8,Num(16))]);
      end else
      if Matches(tmp63,Num(16),nil) then begin
        p19([p16([])]);
      end else
      if Matches(tmp63,Num(17),nil) then begin
        p19([p17([])]);
      end else
      if Matches(tmp63,Num(18),nil) then begin
        p19([p18([])]);
      end else
      if Matches(tmp63,Num(19),nil) then begin
        p19([H.Lookup('intCPU.Nil')]);
      end else
      if Matches(tmp63,Num(20),nil) then begin
        p19([ArcBinary('+',H.Lookup('intCPU.L'),p16([]))]);
      end else
      if Matches(tmp63,Num(21),nil) then begin
        p19([ArcBinary('+',H.Lookup('intCPU.D'),p16([]))]);
      end else
      if Matches(tmp63,Num(22),nil) then begin
        p19([ArcBinary('+',p21([]),p16([]))]);
      end else
      if Matches(tmp63,Num(23),nil) then begin
        p19([ArcBinary('+',H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.G'),p16([]))]),p16([]))]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          v61.V.Put(p21([]));
          Builtin('DEC',[H.Lookup('intCPU.PC'),Num(3)]);
        end;
      end else
      if Matches(tmp63,Num(24),nil) then begin
        if ArcBinary('=',p21([]),Num(0)).V.Truth then begin
          Builtin('INC',[H.Lookup('intCPU.PC'),p17([])]);
        end
        else begin
          Builtin('INC',[H.Lookup('intCPU.PC'),Num(2)]);
        end;
      end else
      if Matches(tmp63,Num(25),nil) then begin
        Builtin('INC',[H.Lookup('intCPU.PC'),p17([])]);
      end else
      if Matches(tmp63,Num(26),nil) then begin
        if ArcBinary('=',p21([]),Num(0)).V.Truth then begin
          Builtin('INC',[H.Lookup('intCPU.PC'),p16([])]);
        end
        else begin
          Builtin('INC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(27),nil) then begin
        Builtin('INC',[H.Lookup('intCPU.PC'),p16([])]);
      end else
      if Matches(tmp63,Num(28),nil) then begin
        if ArcBinary('=',p21([]),Num(0)).V.Truth then begin
          Builtin('INC',[H.Lookup('intCPU.PC'),ArcUnary('-',p17([]))]);
        end
        else begin
          Builtin('INC',[H.Lookup('intCPU.PC'),Num(2)]);
        end;
      end else
      if Matches(tmp63,Num(29),nil) then begin
        Builtin('DEC',[H.Lookup('intCPU.PC'),p17([])]);
      end else
      if Matches(tmp63,Num(30),nil) then begin
        if ArcBinary('=',p21([]),Num(0)).V.Truth then begin
          Builtin('INC',[H.Lookup('intCPU.PC'),ArcUnary('-',p16([]))]);
        end
        else begin
          Builtin('INC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(31),nil) then begin
        Builtin('DEC',[H.Lookup('intCPU.PC'),p16([])]);
      end else
      if Matches(tmp63,Num(32),nil) then begin
        p19([H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.L'),p16([]))])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          v61.V.Put(p21([]));
          Builtin('DEC',[H.Lookup('intCPU.PC'),Num(2)]);
        end;
      end else
      if Matches(tmp63,Num(33),nil) then begin
        p19([H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.G'),p16([]))])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          v61.V.Put(p21([]));
          Builtin('DEC',[H.Lookup('intCPU.PC'),Num(2)]);
        end;
      end else
      if Matches(tmp63,Num(34),nil) then begin
        p19([H.Call('intRAM.CoreRD',[ArcBinary('+',p21([]),p16([]))])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          v61.V.Put(p21([]));
          Builtin('DEC',[H.Lookup('intCPU.PC'),Num(2)]);
        end;
      end else
      if Matches(tmp63,Num(35),Num(47)) then begin
        p19([H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.L'),ArcBinary('MOD',v8,Num(16)))])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          v61.V.Put(p21([]));
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(48),nil) then begin
        H.Call('intRAM.CoreWR',[ArcBinary('+',H.Lookup('intCPU.L'),p16([])),p21([])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          p19([H.Lookup('intRAM.FailDat')]);
          Builtin('DEC',[H.Lookup('intCPU.PC'),Num(2)]);
        end;
      end else
      if Matches(tmp63,Num(49),nil) then begin
        H.Call('intRAM.CoreWR',[ArcBinary('+',H.Lookup('intCPU.G'),p16([])),p21([])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          p19([H.Lookup('intRAM.FailDat')]);
          Builtin('DEC',[H.Lookup('intCPU.PC'),Num(2)]);
        end;
      end else
      if Matches(tmp63,Num(50),nil) then begin
        v61.V.Put(p21([]));
        v62.V.Put(p16([]));
        H.Lookup('intCPU.k').V.Put(p21([]));
        H.Call('intRAM.CoreWR',[ArcBinary('+',v62,H.Lookup('intCPU.k')),v61]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          p19([H.Lookup('intCPU.k')]);
          p19([v61]);
          Builtin('DEC',[H.Lookup('intCPU.PC'),Num(2)]);
        end;
      end else
      if Matches(tmp63,Num(51),Num(63)) then begin
        H.Call('intRAM.CoreWR',[ArcBinary('+',H.Lookup('intCPU.L'),ArcBinary('MOD',v8,Num(16))),p21([])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          p19([H.Lookup('intRAM.FailDat')]);
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(64),nil) then begin
        p19([H.Call('intRAM.CoreRD',[ArcBinary('+',p21([]),p21([]))])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          v61.V.Put(p21([]));
          p19([H.Lookup('intRAM.FailAdr')]);
          p19([Num(0)]);
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(65),Num(79)) then begin
        p19([H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.G'),ArcBinary('MOD',v8,Num(16)))])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          v61.V.Put(p21([]));
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(80),nil) then begin
        v61.V.Put(p21([]));
        H.Call('intRAM.CoreWR',[ArcBinary('+',p21([]),p21([])),v61]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          p19([H.Lookup('intRAM.FailAdr')]);
          p19([Num(0)]);
          p19([v61]);
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(81),Num(95)) then begin
        H.Call('intRAM.CoreWR',[ArcBinary('+',H.Lookup('intCPU.G'),ArcBinary('MOD',v8,Num(16))),p21([])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          p19([H.Lookup('intRAM.FailDat')]);
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(96),Num(111)) then begin
        v61.V.Put(p21([]));
        p19([H.Call('intRAM.CoreRD',[ArcBinary('+',v61,ArcBinary('MOD',v8,Num(16)))])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          v62.V.Put(p21([]));
          p19([v61]);
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(112),Num(127)) then begin
        v61.V.Put(p21([]));
        v62.V.Put(p21([]));
        H.Call('intRAM.CoreWR',[ArcBinary('+',v62,ArcBinary('MOD',v8,Num(16))),v61]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          p19([v62]);
          p19([v61]);
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(128),nil) then begin
        p19([H.Lookup('intCPU.P')]);
      end else
      if Matches(tmp63,Num(129),nil) then begin
      end else
      if Matches(tmp63,Num(130),nil) then begin
      end else
      if Matches(tmp63,Num(131),nil) then begin
      end else
      if Matches(tmp63,Num(132),nil) then begin
        H.Call('intCPU.TrapVec',[ArcBinary('+',ArcBinary('MOD',p21([]),Num(128)),Num(128))]);
      end else
      if Matches(tmp63,Num(133),nil) then begin
        p54([p21([])]);
      end else
      if Matches(tmp63,Num(134),nil) then begin
        v61.V.Put(p21([]));
        p19([H.Call('intRAM.CoreRD',[v61])]);
        H.Call('intRAM.CoreWR',[v61,Num(0)]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          v62.V.Put(p21([]));
          p19([v61]);
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(135),nil) then begin
        Builtin('DEC',[H.Lookup('intCPU.PC')]);
      end else
      if Matches(tmp63,Num(136),nil) then begin
        H.Call('intCPU.di',[]);
        p19([ArcBinary('+',p21([]),p21([]))]);
        H.Call('intCPU.ei',[]);
      end else
      if Matches(tmp63,Num(137),nil) then begin
        H.Call('intCPU.di',[]);
        v61.V.Put(p21([]));
        p19([ArcBinary('-',p21([]),v61)]);
        H.Call('intCPU.ei',[]);
      end else
      if Matches(tmp63,Num(138),nil) then begin
        H.Call('intCPU.di',[]);
        p19([ArcBinary('*',p21([]),p21([]))]);
        H.Call('intCPU.ei',[]);
      end else
      if Matches(tmp63,Num(139),nil) then begin
        H.Call('intCPU.di',[]);
        v61.V.Put(p21([]));
        p19([ArcBinary('DIV',p21([]),v61)]);
        H.Call('intCPU.ei',[]);
      end else
      if Matches(tmp63,Num(140),nil) then begin
        H.Call('intCPU.di',[]);
        v61.V.Put(p21([]));
        p19([H.Call('intCPU.SHL',[p21([]),v61])]);
        H.Call('intCPU.ei',[]);
      end else
      if Matches(tmp63,Num(141),nil) then begin
        H.Call('intCPU.di',[]);
        v61.V.Put(p21([]));
        p19([H.Call('intCPU.SHR',[p21([]),v61])]);
        H.Call('intCPU.ei',[]);
      end else
      if Matches(tmp63,Num(142),nil) then begin
        v61.V.Put(p21([]));
        p19([ArcBinary('<<',p21([]),v61)]);
      end else
      if Matches(tmp63,Num(143),nil) then begin
        v61.V.Put(p21([]));
        p19([ArcBinary('>>',p21([]),v61)]);
      end else
      if Matches(tmp63,Num(160),nil) then begin
        v61.V.Put(p21([]));
        p19([CastTo(Scalar('INTEGER'),ArcBinary('<',p21([]),v61))]);
      end else
      if Matches(tmp63,Num(161),nil) then begin
        v61.V.Put(p21([]));
        p19([CastTo(Scalar('INTEGER'),ArcBinary('<=',p21([]),v61))]);
      end else
      if Matches(tmp63,Num(162),nil) then begin
        v61.V.Put(p21([]));
        p19([CastTo(Scalar('INTEGER'),ArcBinary('>',p21([]),v61))]);
      end else
      if Matches(tmp63,Num(163),nil) then begin
        v61.V.Put(p21([]));
        p19([CastTo(Scalar('INTEGER'),ArcBinary('>=',p21([]),v61))]);
      end else
      if Matches(tmp63,Num(164),nil) then begin
        v61.V.Put(p21([]));
        p19([CastTo(Scalar('INTEGER'),ArcBinary('=',p21([]),v61))]);
      end else
      if Matches(tmp63,Num(165),nil) then begin
        v61.V.Put(p21([]));
        p19([CastTo(Scalar('INTEGER'),ArcBinary('#',p21([]),v61))]);
      end else
      if Matches(tmp63,Num(166),nil) then begin
        H.Call('intCPU.di',[]);
        p19([Builtin('ABS',[p21([])])]);
        H.Call('intCPU.ei',[]);
      end else
      if Matches(tmp63,Num(167),nil) then begin
        H.Call('intCPU.di',[]);
        p19([ArcUnary('-',p21([]))]);
        H.Call('intCPU.ei',[]);
      end else
      if Matches(tmp63,Num(168),nil) then begin
        p19([CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),p21([])),CastTo(Scalar('BITSET'),p21([]))))]);
      end else
      if Matches(tmp63,Num(169),nil) then begin
        p19([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),p21([])),CastTo(Scalar('BITSET'),p21([]))))]);
      end else
      if Matches(tmp63,Num(170),nil) then begin
        v61.V.Put(p21([]));
        p19([CastTo(Scalar('INTEGER'),ArcBinary('/',CastTo(Scalar('BITSET'),p21([])),CastTo(Scalar('BITSET'),v61)))]);
      end else
      if Matches(tmp63,Num(171),nil) then begin
        v61.V.Put(p21([]));
        p19([CastTo(Scalar('INTEGER'),ArcBinary('-',CastTo(Scalar('BITSET'),p21([])),CastTo(Scalar('BITSET'),v61)))]);
      end else
      if Matches(tmp63,Num(172),nil) then begin
        v61.V.Put(p21([]));
        p19([CastTo(Scalar('INTEGER'),ArcBinary('IN',p21([]),CastTo(Scalar('BITSET'),v61)))]);
      end else
      if Matches(tmp63,Num(173),nil) then begin
        v61.V.Put(p21([]));
        if Bool(ArcBinary('<',v61,Num(0)).V.Truth or ArcBinary('>=',v61,Num(32)).V.Truth).V.Truth then begin
          v13.V.Put(Bool(True));
          p19([Num(0)]);
        end
        else begin
          p19([CastTo(Scalar('INTEGER'),AddRange(Scalar('BITSET'),v61,nil))]);
        end;
      end else
      if Matches(tmp63,Num(174),nil) then begin
        p19([CastTo(Scalar('INTEGER'),ArcBinary('=',p21([]),Num(0)))]);
      end else
      if Matches(tmp63,Num(175),nil) then begin
        H.Call('intCPU.di',[]);
        v61.V.Put(p21([]));
        p19([ArcBinary('MOD',p21([]),v61)]);
        H.Call('intCPU.ei',[]);
      end else
      if Matches(tmp63,Num(176),nil) then begin
        v61.V.Put(p21([]));
        if ArcBinary('>',ArcBinary('-',H.Lookup('intCPU.S'),v61),H.Lookup('intCPU.H')).V.Truth then begin
          v12.V.Put(Bool(True));
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
          p19([v61]);
        end
        else begin
          Builtin('DEC',[H.Lookup('intCPU.S'),v61]);
        end;
      end else
      if Matches(tmp63,Num(177),nil) then begin
        v61.V.Put(p21([]));
      end else
      if Matches(tmp63,Num(178),nil) then begin
        p42([ArcBinary('-',H.Lookup('intCPU.S'),Num(1))]);
        p42([ArcBinary('-',H.Lookup('intCPU.S'),Builtin('SIZE',[H.Lookup('intCPU.AStack')]))]);
        if ArcUnary('NOT',H.Lookup('intRAM.FailPH')).V.Truth then begin
          v61.V.Put(p21([]));
          Builtin('DEC',[H.Lookup('intCPU.S')]);
          v62.V.Put(H.Call('intRAM.CoreRD',[H.Lookup('intCPU.S')]));
          if ArcBinary('>=',v62,Builtin('SIZE',[H.Lookup('intCPU.AStack')])).V.Truth then begin
            v14.V.Put(Bool(True));
          end
          else begin
            while ArcBinary('>',v62,Num(0)).V.Truth do begin
              ExCheckpoint;
              Builtin('DEC',[H.Lookup('intCPU.S')]);
              p19([H.Call('intRAM.CoreRD',[H.Lookup('intCPU.S')])]);
              Builtin('DEC',[v62]);
            end;
            p19([v61]);
          end;
        end
        else begin
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(179),nil) then begin
        if ArcBinary('>',ArcBinary('+',ArcBinary('+',H.Lookup('intCPU.S'),Builtin('SIZE',[H.Lookup('intCPU.AStack')])),Num(1)),H.Lookup('intCPU.H')).V.Truth then begin
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
          v12.V.Put(Bool(True));
        end
        else begin
          H.Call('intCPU.CheckWrAdr',[H.Lookup('intCPU.S')]);
          H.Call('intCPU.CheckWrAdr',[ArcBinary('+',H.Lookup('intCPU.S'),Builtin('SIZE',[H.Lookup('intCPU.AStack')]))]);
          if ArcUnary('NOT',H.Lookup('intRAM.FailPH')).V.Truth then begin
            v61.V.Put(Num(0));
            while ArcUnary('NOT',Callback(@p22)).V.Truth do begin
              ExCheckpoint;
              H.Call('intRAM.CoreWR',[H.Lookup('intCPU.S'),p21([])]);
              Builtin('INC',[v61]);
              Builtin('INC',[H.Lookup('intCPU.S')]);
            end;
            H.Call('intRAM.CoreWR',[H.Lookup('intCPU.S'),v61]);
            Builtin('INC',[H.Lookup('intCPU.S')]);
            Builtin('ASSERT',[ArcUnary('NOT',H.Lookup('intRAM.FailPH'))]);
          end
          else begin
            Builtin('DEC',[H.Lookup('intCPU.PC')]);
          end;
        end;
      end else
      if Matches(tmp63,Num(180),nil) then begin
        if ArcBinary('>',ArcBinary('+',ArcBinary('+',H.Lookup('intCPU.S'),Builtin('SIZE',[H.Lookup('intCPU.AStack')])),Num(1)),H.Lookup('intCPU.H')).V.Truth then begin
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
          v12.V.Put(Bool(True));
        end
        else begin
          H.Call('intCPU.CheckWrAdr',[H.Lookup('intCPU.S')]);
          H.Call('intCPU.CheckWrAdr',[ArcBinary('+',H.Lookup('intCPU.S'),Builtin('SIZE',[H.Lookup('intCPU.AStack')]))]);
          if ArcUnary('NOT',H.Lookup('intRAM.FailPH')).V.Truth then begin
            v61.V.Put(Num(0));
            v62.V.Put(p21([]));
            while ArcUnary('NOT',Callback(@p22)).V.Truth do begin
              ExCheckpoint;
              H.Call('intRAM.CoreWR',[H.Lookup('intCPU.S'),p21([])]);
              Builtin('INC',[v61]);
              Builtin('INC',[H.Lookup('intCPU.S')]);
            end;
            H.Call('intRAM.CoreWR',[H.Lookup('intCPU.S'),v61]);
            Builtin('INC',[H.Lookup('intCPU.S')]);
            H.Call('intRAM.CoreWR',[H.Lookup('intCPU.S'),v62]);
            Builtin('INC',[H.Lookup('intCPU.S')]);
            Builtin('ASSERT',[ArcUnary('NOT',H.Lookup('intRAM.FailPH'))]);
          end
          else begin
            Builtin('DEC',[H.Lookup('intCPU.PC')]);
          end;
        end;
      end else
      if Matches(tmp63,Num(181),nil) then begin
        v61.V.Put(p21([]));
        p19([v61]);
        p19([v61]);
      end else
      if Matches(tmp63,Num(182),nil) then begin
        p19([ArcBinary('+',ArcBinary('*',p21([]),p21([])),p21([]))]);
      end else
      if Matches(tmp63,Num(183),nil) then begin
        v61.V.Put(p21([]));
        p30([v61,Num(3),p16([])]);
        p19([v61]);
      end else
      if Matches(tmp63,Num(184),nil) then begin
        v61.V.Put(p21([]));
        v62.V.Put(p21([]));
        Builtin('INC',[v62,ArcBinary('DIV',v61,Num(4))]);
        v61.V.Put(ArcBinary('MOD',v61,Num(4)));
        H.Lookup('intCPU.k').V.Put(H.Call('intRAM.CoreRD',[v62]));
        p19([p27([H.Lookup('intCPU.k'),v61])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          H.Lookup('intCPU.k').V.Put(p21([]));
          p19([v62]);
          p19([v61]);
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(185),nil) then begin
        H.Lookup('intCPU.l').V.Put(p21([]));
        v61.V.Put(p21([]));
        v62.V.Put(p21([]));
        Builtin('INC',[v62,ArcBinary('DIV',v61,Num(4))]);
        v61.V.Put(ArcBinary('MOD',v61,Num(4)));
        H.Lookup('intCPU.k').V.Put(H.Call('intRAM.CoreRD',[v62]));
        p30([H.Lookup('intCPU.k'),v61,H.Lookup('intCPU.l')]);
        H.Call('intRAM.CoreWR',[v62,H.Lookup('intCPU.k')]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          p19([v62]);
          p19([v61]);
          p19([H.Lookup('intCPU.l')]);
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(186),nil) then begin
        if ArcBinary('=',H.Lookup('intCPU.S'),H.Lookup('intCPU.H')).V.Truth then begin
          v12.V.Put(Bool(True));
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end
        else begin
          H.Call('intRAM.CoreWR',[H.Lookup('intCPU.S'),p21([])]);
          Builtin('INC',[H.Lookup('intCPU.S')]);
          if H.Lookup('intRAM.FailPH').V.Truth then begin
            Builtin('DEC',[H.Lookup('intCPU.PC')]);
            Builtin('DEC',[H.Lookup('intCPU.S')]);
            p19([H.Lookup('intRAM.FailDat')]);
          end;
        end;
      end else
      if Matches(tmp63,Num(187),nil) then begin
        Builtin('DEC',[H.Lookup('intCPU.S')]);
        p19([H.Call('intRAM.CoreRD',[H.Lookup('intCPU.S')])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
          Builtin('INC',[H.Lookup('intCPU.S')]);
          v61.V.Put(p21([]));
        end;
      end else
      if Matches(tmp63,Num(188),nil) then begin
        p19([ArcBinary('+',p21([]),H.Lookup('intCPU.PC'))]);
      end else
      if Matches(tmp63,Num(189),nil) then begin
        H.Lookup('intCPU.PC').V.Put(p21([]));
      end else
      if Matches(tmp63,Num(190),nil) then begin
        if ArcBinary('#',p21([]),Num(0)).V.Truth then begin
          p19([Num(1)]);
          Builtin('INC',[H.Lookup('intCPU.PC'),p16([])]);
        end
        else begin
          Builtin('INC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(191),nil) then begin
        if ArcBinary('=',p21([]),Num(0)).V.Truth then begin
          p19([Num(0)]);
          Builtin('INC',[H.Lookup('intCPU.PC'),p16([])]);
        end
        else begin
          Builtin('INC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(192),nil) then begin
        v61.V.Put(p21([]));
        H.Lookup('intCPU.fr').V.Put(p21([]));
        H.Lookup('intCPU.to').V.Put(p21([]));
        while True do begin
          ExCheckpoint;
          if ArcBinary('=',v61,Num(0)).V.Truth then begin
            Break;
          end;
          H.Call('intRAM.CoreWR',[H.Lookup('intCPU.to'),H.Call('intRAM.CoreRD',[H.Lookup('intCPU.fr')])]);
          if H.Lookup('intRAM.FailPH').V.Truth then begin
            Builtin('DEC',[H.Lookup('intCPU.PC')]);
            p19([H.Lookup('intCPU.to')]);
            p19([H.Lookup('intCPU.fr')]);
            p19([v61]);
            Break;
          end;
          Builtin('INC',[H.Lookup('intCPU.fr')]);
          Builtin('INC',[H.Lookup('intCPU.to')]);
          Builtin('DEC',[v61]);
        end;
      end else
      if Matches(tmp63,Num(198),nil) then begin
        v61.V.Put(p21([]));
        v62.V.Put(p21([]));
        H.Lookup('intCPU.k').V.Put(p21([]));
        p19([H.Lookup('intCPU.k')]);
        if Bool(ArcBinary('<',H.Lookup('intCPU.k'),v62).V.Truth or ArcBinary('>',H.Lookup('intCPU.k'),v61).V.Truth).V.Truth then begin
          v13.V.Put(Bool(True));
        end;
      end else
      if Matches(tmp63,Num(199),nil) then begin
        v61.V.Put(p21([]));
        H.Lookup('intCPU.k').V.Put(p21([]));
        p19([H.Lookup('intCPU.k')]);
        if Bool(ArcBinary('<',H.Lookup('intCPU.k'),Num(0)).V.Truth or ArcBinary('>',H.Lookup('intCPU.k'),v61).V.Truth).V.Truth then begin
          v13.V.Put(Bool(True));
        end;
      end else
      if Matches(tmp63,Num(200),nil) then begin
        v61.V.Put(p21([]));
        if ArcBinary('>',ArcBinary('+',H.Lookup('intCPU.S'),v61),H.Lookup('intCPU.H')).V.Truth then begin
          v12.V.Put(Bool(True));
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
          p19([v61]);
        end
        else begin
          p19([H.Lookup('intCPU.S')]);
          Builtin('INC',[H.Lookup('intCPU.S'),v61]);
        end;
      end else
      if Matches(tmp63,Num(201),nil) then begin
        v61.V.Put(p21([]));
        if ArcBinary('>',ArcBinary('+',H.Lookup('intCPU.S'),v61),H.Lookup('intCPU.H')).V.Truth then begin
          v12.V.Put(Bool(True));
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
          p19([v61]);
        end
        else begin
          Builtin('INC',[H.Lookup('intCPU.S'),v61]);
        end;
      end else
      if Matches(tmp63,Num(202),nil) then begin
        v61.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.L'),Num(2))]));
        if ArcBinary('IN',Num(31),v61).V.Truth then begin
          v62.V.Put(H.Call('intRAM.CoreRD',[H.Lookup('intCPU.L')]));
          H.Lookup('intCPU.k').V.Put(H.Call('intRAM.CoreRD',[v62]));
        end;
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end
        else begin
          H.Lookup('intCPU.S').V.Put(H.Lookup('intCPU.L'));
          H.Lookup('intCPU.L').V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',H.Lookup('intCPU.S'),Num(1))]));
          H.Lookup('intCPU.PC').V.Put(v61);
          if ArcBinary('IN',Num(31),CastTo(Scalar('BITSET'),v61)).V.Truth then begin
            Builtin('EXCL',[CastTo(Scalar('BITSET'),H.Lookup('intCPU.PC')),Num(31)]);
            H.Lookup('intCPU.G').V.Put(v62);
            H.Lookup('intCPU.F').V.Put(H.Lookup('intCPU.k'));
          end;
          Builtin('ASSERT',[ArcUnary('NOT',H.Lookup('intRAM.FailPH'))]);
        end;
      end else
      if Matches(tmp63,Num(203),nil) then begin
      end else
      if Matches(tmp63,Num(204),nil) then begin
      end else
      if Matches(tmp63,Num(205),nil) then begin
      end else
      if Matches(tmp63,Num(206),nil) then begin
      end else
      if Matches(tmp63,Num(207),nil) then begin
      end else
      if Matches(tmp63,Num(208),Num(223)) then begin
      end else
      if Matches(tmp63,Num(224),nil) then begin
        v61.V.Put(p21([]));
        if Bool(ArcBinary('<',v61,Num(0)).V.Truth or ArcBinary('>',v61,Num(32)).V.Truth).V.Truth then begin
          v13.V.Put(Bool(True));
        end
        else begin
          H.Lookup('intCPU.k').V.Put(p21([]));
          Builtin('INCL',[CastTo(Scalar('BITSET'),H.Lookup('intCPU.k')),v61]);
          p19([H.Lookup('intCPU.k')]);
        end;
      end else
      if Matches(tmp63,Num(225),nil) then begin
        v61.V.Put(p21([]));
        if Bool(ArcBinary('<',v61,Num(0)).V.Truth or ArcBinary('>',v61,Num(32)).V.Truth).V.Truth then begin
          v13.V.Put(Bool(True));
        end
        else begin
          H.Lookup('intCPU.k').V.Put(p21([]));
          Builtin('EXCL',[CastTo(Scalar('BITSET'),H.Lookup('intCPU.k')),v61]);
          p19([H.Lookup('intCPU.k')]);
        end;
      end else
      if Matches(tmp63,Num(226),nil) then begin
        v61.V.Put(p21([]));
        v62.V.Put(p21([]));
        Builtin('INC',[v62,ArcBinary('DIV',v61,Num(32))]);
        v61.V.Put(ArcBinary('MOD',v61,Num(32)));
        H.Call('intCPU.CheckWrAdr',[v62]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
          p19([v62]);
          p19([v61]);
        end
        else begin
          H.Lookup('intCPU.k').V.Put(H.Call('intRAM.CoreRD',[v62]));
          Builtin('INCL',[CastTo(Scalar('BITSET'),H.Lookup('intCPU.k')),v61]);
          H.Call('intRAM.CoreWR',[v62,H.Lookup('intCPU.k')]);
        end;
      end else
      if Matches(tmp63,Num(227),nil) then begin
        v61.V.Put(p21([]));
        v62.V.Put(p21([]));
        Builtin('INC',[v62,ArcBinary('DIV',v61,Num(32))]);
        v61.V.Put(ArcBinary('MOD',v61,Num(32)));
        H.Call('intCPU.CheckWrAdr',[v62]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
          p19([v62]);
          p19([v61]);
        end
        else begin
          H.Lookup('intCPU.k').V.Put(H.Call('intRAM.CoreRD',[v62]));
          Builtin('EXCL',[CastTo(Scalar('BITSET'),H.Lookup('intCPU.k')),v61]);
          H.Call('intRAM.CoreWR',[v62,H.Lookup('intCPU.k')]);
        end;
      end else
      if Matches(tmp63,Num(228),nil) then begin
        H.Call('intCPU.di',[]);
        v61.V.Put(p21([]));
        H.Call('intRAM.CoreWR',[v61,ArcBinary('+',H.Call('intRAM.CoreRD',[v61]),Num(1))]);
        H.Call('intCPU.ei',[]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
          p19([v61]);
        end;
      end else
      if Matches(tmp63,Num(229),nil) then begin
        H.Call('intCPU.di',[]);
        v61.V.Put(p21([]));
        H.Call('intRAM.CoreWR',[v61,ArcBinary('-',H.Call('intRAM.CoreRD',[v61]),Num(1))]);
        H.Call('intCPU.ei',[]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
          p19([v61]);
        end;
      end else
      if Matches(tmp63,Num(230),nil) then begin
        H.Call('intCPU.di',[]);
        v62.V.Put(p21([]));
        v61.V.Put(p21([]));
        H.Call('intRAM.CoreWR',[v61,ArcBinary('+',H.Call('intRAM.CoreRD',[v61]),v62)]);
        H.Call('intCPU.ei',[]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
          p19([v61]);
          p19([v62]);
        end;
      end else
      if Matches(tmp63,Num(231),nil) then begin
        H.Call('intCPU.di',[]);
        v62.V.Put(p21([]));
        v61.V.Put(p21([]));
        H.Call('intRAM.CoreWR',[v61,ArcBinary('-',H.Call('intRAM.CoreRD',[v61]),v62)]);
        H.Call('intCPU.ei',[]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
          p19([v61]);
          p19([v62]);
        end;
      end else
      if Matches(tmp63,Num(240),nil) then begin
        v61.V.Put(p21([]));
        v62.V.Put(p21([]));
        p19([v61]);
        p19([v62]);
      end else
      if Matches(tmp63,Num(241),nil) then begin
        p19([ArcBinary('-',ArcBinary('-',H.Lookup('intCPU.L'),p16([])),Num(1))]);
      end else
      if Matches(tmp63,Num(242),nil) then begin
        p19([H.Call('intRAM.CoreRD',[ArcBinary('-',ArcBinary('-',H.Lookup('intCPU.L'),p16([])),Num(1))])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          v61.V.Put(p21([]));
          Builtin('DEC',[H.Lookup('intCPU.PC'),Num(2)]);
        end;
      end else
      if Matches(tmp63,Num(243),nil) then begin
        H.Call('intRAM.CoreWR',[ArcBinary('-',ArcBinary('-',H.Lookup('intCPU.L'),p16([])),Num(1)),p21([])]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          p19([H.Lookup('intRAM.FailDat')]);
          Builtin('DEC',[H.Lookup('intCPU.PC'),Num(2)]);
        end;
      end else
      if Matches(tmp63,Num(244),nil) then begin
        v61.V.Put(p21([]));
        v62.V.Put(p21([]));
        H.Call('intRAM.CoreWR',[v62,v61]);
        p19([v62]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          p19([v61]);
          Builtin('DEC',[H.Lookup('intCPU.PC')]);
        end;
      end else
      if Matches(tmp63,Num(255),nil) then begin
        p50([v3]);
      end else
      begin
        p50([v4]);
      end;
      v13.V.Put(Bool(v13.V.Truth or H.Call('intCPU.trapRNG?',[]).V.Truth));
    end;
    function p64(const A: array of ICell): ICell; { Execute }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('INC',[v9]);
      if Bool(ArcBinary('>',v9,Num(100)).V.Truth and ArcBinary('IN',Num(0),H.Lookup('intCPU.M')).V.Truth).V.Truth then begin
        Builtin('DEC',[v9,Num(100)]);
        p50([v1]);
      end
      else begin
        p60([]);
        if H.Lookup('intRAM.FailPH').V.Truth then begin
          p34([]);
          H.Lookup('intRAM.FailPH').V.Put(Bool(False));
          v13.V.Put(Bool(False));
          v12.V.Put(Bool(False));
        end;
        if v14.V.Truth then begin
          v14.V.Put(Bool(False));
          v11.V.Put(Bool(False));
          v13.V.Put(Bool(False));
          v12.V.Put(Bool(False));
          p50([v5]);
        end
        else
        if v11.V.Truth then begin
          v11.V.Put(Bool(False));
          v13.V.Put(Bool(False));
          v12.V.Put(Bool(False));
          p50([v2]);
        end
        else
        if H.Lookup('intCPU.trapRGN').V.Truth then begin
          v13.V.Put(Bool(False));
          v12.V.Put(Bool(False));
          if ArcBinary('IN',Num(1),H.Lookup('intCPU.M')).V.Truth then begin
            p50([v6]);
          end;
        end
        else
        if v12.V.Truth then begin
          v12.V.Put(Bool(False));
          p50([v7]);
        end;
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(1);
    v2:=Num(2);
    v3:=Num(3);
    v4:=Num(4);
    v5:=Num(5);
    v6:=Num(6);
    v7:=Num(7);
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('ADDRESS');
    v11:=Scalar('BOOLEAN');
    v12:=Scalar('BOOLEAN');
    v13:=Scalar('BOOLEAN');
    v14:=Scalar('BOOLEAN');
    v15:=Scalar('BOOLEAN');
    v9.V.Put(Num(0));
    if Entry='Next' then Exit(p16(Args));
    if Entry='Next2' then Exit(p17(Args));
    if Entry='Next4' then Exit(p18(Args));
    if Entry='push' then Exit(p19(Args));
    if Entry='pop' then Exit(p21(Args));
    if Entry='Empty' then Exit(p22(Args));
    if Entry='Mark' then Exit(p23(Args));
    if Entry='unpack' then Exit(p27(Args));
    if Entry='pack' then Exit(p30(Args));
    if Entry='CalcPH' then Exit(p34(Args));
    if Entry='CheckAdr' then Exit(p42(Args));
    if Entry='SaveRegs' then Exit(p44(Args));
    if Entry='RestoreRegs' then Exit(p47(Args));
    if Entry='VecTrap' then Exit(p50(Args));
    if Entry='Transfer' then Exit(p54(Args));
    if Entry='TryExecCmd' then Exit(p60(Args));
    if Entry='Execute' then Exit(p64(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Terminal.print']);
  H.Require(['intCPU.AStack']);
  H.Require(['intCPU.CODE.pack.1547c8b91f']);
  H.Require(['intCPU.CODE.unpack.8aa3aafd79']);
  H.Require(['intCPU.CheckWrAdr']);
  H.Require(['intCPU.CoreRDph']);
  H.Require(['intCPU.CoreWRS']);
  H.Require(['intCPU.CoreWRph']);
  H.Require(['intCPU.D']);
  H.Require(['intCPU.ExternalBit']);
  H.Require(['intCPU.F']);
  H.Require(['intCPU.G']);
  H.Require(['intCPU.H']);
  H.Require(['intCPU.L']);
  H.Require(['intCPU.M']);
  H.Require(['intCPU.Nil']);
  H.Require(['intCPU.P']);
  H.Require(['intCPU.PC']);
  H.Require(['intCPU.S']);
  H.Require(['intCPU.SHL']);
  H.Require(['intCPU.SHR']);
  H.Require(['intCPU.ST']);
  H.Require(['intCPU.SetTag']);
  H.Require(['intCPU.Tag?']);
  H.Require(['intCPU.TrapVec']);
  H.Require(['intCPU.di']);
  H.Require(['intCPU.ei']);
  H.Require(['intCPU.fr']);
  H.Require(['intCPU.k']);
  H.Require(['intCPU.l']);
  H.Require(['intCPU.page']);
  H.Require(['intCPU.pageAdr']);
  H.Require(['intCPU.segment']);
  H.Require(['intCPU.sp']);
  H.Require(['intCPU.to']);
  H.Require(['intCPU.trapRGN']);
  H.Require(['intCPU.trapRNG?']);
  H.Require(['intRAM.CoreRD']);
  H.Require(['intRAM.CoreWR']);
  H.Require(['intRAM.FailAdr']);
  H.Require(['intRAM.FailDat']);
  H.Require(['intRAM.FailPH']);
  H.Require(['intRAM.GetCode']);
  H.Require(['intRAM.SetAdr']);
  Result:=Main([]);
end;
end.
