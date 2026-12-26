unit int;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { int }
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
    v76: ICell;
    v104: ICell;
    v105: ICell;
    function p22(const A: array of ICell): ICell; { ShowRegs }
    var
      v23: ICell;
      v24: ICell;
      tmp25: Integer;
      tmp26: Integer;
      tmp27: Integer;
      tmp28: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v23:=Scalar('INTEGER');
      v24:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      H.Call('mCode.VisCommand',[Builtin('ORD',[v19.V.Deref.V.Item(v4.V.N)]),v24]);
      H.Call('Terminal.print',[TextValue(#37#49#49#100#32#80#61#37#36#56#104#32#76#61#37#36#56#104#32#83#61#37#36#56#104#32#72#61#37#36#56#104#32#71#61#37#36#56#104#92#110#70#61#37#36#56#104#32#80#67#61#37#36#56#104#32#77#61#37#36#56#104#32#99#109#100#61#37#115),v15,v11,v8,v9,v10,v7,v6,v4,v12,v24]);
      v23.V.Put(H.Lookup('mCode.CmdLen').V.Item(Builtin('ORD',[v19.V.Deref.V.Item(v4.V.N)]).V.N));
      v23.V.Put(Num(1));
      tmp25 := v23.V.N;
      tmp26 := Num(1).V.N;
      while InLoop(v23,tmp25,tmp26) do begin
        ExCheckpoint;
        H.Call('Terminal.print',[TextValue(#37#36#50#104#32),v19.V.Deref.V.Item(ArcBinary('+',v4,v23).V.N)]);
        Advance(v23,tmp26);
      end;
      H.Call('Terminal.print',[TextValue(#92#110)]);
      v23.V.Put(Num(0));
      tmp27 := ArcBinary('-',v17,Num(1)).V.N;
      tmp28 := Num(1).V.N;
      while InLoop(v23,tmp27,tmp28) do begin
        ExCheckpoint;
        H.Call('Terminal.print',[TextValue(#37#36#56#104#32),v16.V.Item(v23.V.N)]);
        Advance(v23,tmp28);
      end;
      H.Call('Terminal.print',[TextValue(#92#110)]);
    end;
    function p29(const A: array of ICell): ICell; { t_reg }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('int.CODE.t_reg.068db88f95',A);
    end;
    function p30(const A: array of ICell): ICell; { Next }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('INC',[v4]);
      Exit(Builtin('ORD',[v19.V.Deref.V.Item(ArcBinary('-',v4,Num(1)).V.N)]).V.Clone);
    end;
    function p31(const A: array of ICell): ICell; { Next2 }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(ArcBinary('+',p30([]),ArcBinary('*',p30([]),Num(256))).V.Clone);
    end;
    function p32(const A: array of ICell): ICell; { Next4 }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),p31([])),CastTo(Scalar('BITSET'),ArcBinary('<<',p31([]),Num(16))))).V.Clone);
    end;
    function p33(const A: array of ICell): ICell; { push }
    var
      v34: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v34:=A[0].V.Clone;
      if ArcBinary('<=',v17,Builtin('HIGH',[v16])).V.Truth then begin
        v16.V.Item(v17.V.N).V.Put(v34);
        Builtin('INC',[v17]);
        Exit;
      end;
      v13.V.Put(Bool(True));
      v14.V.Put(Num(76));
    end;
    function p35(const A: array of ICell): ICell; { pop }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('>',v17,Num(0)).V.Truth then begin
        Builtin('DEC',[v17]);
        Exit(v16.V.Item(v17.V.N).V.Clone);
      end;
      v13.V.Put(Bool(True));
      v14.V.Put(Num(76));
      Exit(Num(0).V.Clone);
    end;
    function p36(const A: array of ICell): ICell; { Empty }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(ArcBinary('=',v17,Num(0)).V.Clone);
    end;
    function p37(const A: array of ICell): ICell; { Mark }
    var
      v38: ICell;
      v39: ICell;
      v40: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v38:=A[0].V.Clone;
      v39:=A[1].V.Clone;
      v40:=Scalar('INTEGER');
      v40.V.Put(v9);
      H.Call('intRAM.CoreWR',[v9,v38]);
      Builtin('INC',[v9]);
      H.Call('intRAM.CoreWR',[v9,v8]);
      Builtin('INC',[v9]);
      if v39.V.Truth then begin
        H.Call('intRAM.CoreWR',[v9,ArcBinary('+',CastTo(Scalar('BITSET'),v4),AddRange(Scalar('BITSET'),v2,nil))]);
      end
      else begin
        H.Call('intRAM.CoreWR',[v9,v4]);
      end;
      Builtin('INC',[v9,Num(2)]);
      v8.V.Put(v40);
    end;
    function p41(const A: array of ICell): ICell; { SaveAStack }
    var
      v42: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v42:=Scalar('INTEGER');
      v42.V.Put(v9);
      while ArcUnary('NOT',p36([])).V.Truth do begin
        ExCheckpoint;
        H.Call('intRAM.CoreWR',[v9,p35([])]);
        Builtin('INC',[v9]);
      end;
      H.Call('intRAM.CoreWR',[v9,ArcBinary('-',v9,v42)]);
      Builtin('INC',[v9]);
    end;
    function p43(const A: array of ICell): ICell; { RestoreAStack }
    var
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v44:=Scalar('INTEGER');
      Builtin('DEC',[v9]);
      v44.V.Put(H.Call('intRAM.CoreRD',[v9]));
      if ArcBinary('>',v44,Builtin('SIZE',[v16])).V.Truth then begin
        v44.V.Put(Builtin('SIZE',[v16]));
      end;
      while ArcBinary('>',v44,Num(0)).V.Truth do begin
        ExCheckpoint;
        Builtin('DEC',[v44]);
        Builtin('DEC',[v9]);
        p33([H.Call('intRAM.CoreRD',[v9])]);
      end;
    end;
    function p45(const A: array of ICell): ICell; { SaveRegs }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('intRAM.CoreWR',[Num(1),v11]);
      p41([]);
      H.Call('intRAM.CoreWR',[v11,v7]);
      H.Call('intRAM.CoreWR',[ArcBinary('+',v11,Num(1)),v8]);
      H.Call('intRAM.CoreWR',[ArcBinary('+',v11,Num(2)),v4]);
      H.Call('intRAM.CoreWR',[ArcBinary('+',v11,Num(3)),v12]);
      H.Call('intRAM.CoreWR',[ArcBinary('+',v11,Num(4)),v9]);
    end;
    function p46(const A: array of ICell): ICell; { RestoreRegs }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('intRAM.CoreWR',[Num(0),v11]);
      v7.V.Put(H.Call('intRAM.CoreRD',[v11]));
      v6.V.Put(H.Call('intRAM.CoreRD',[v7]));
      v19.V.Put(H.Call('intRAM.GetCode',[v6]));
      v8.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v11,Num(1))]));
      v4.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v11,Num(2))]));
      v12.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v11,Num(3))]));
      v9.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v11,Num(4))]));
      v10.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v11,Num(5))]));
      Builtin('DEC',[v10,Num(16)]);
      p43([]);
    end;
    function p47(const A: array of ICell): ICell; { Transfer }
    var
      v48: ICell;
      v49: ICell;
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v48:=A[0].V.Clone;
      v49:=A[1].V.Clone;
      v50:=Scalar('INTEGER');
      v50.V.Put(H.Call('intRAM.CoreRD',[v48]));
      H.Call('intRAM.CoreWR',[v49,v11]);
      p45([]);
      v11.V.Put(v50);
      p46([]);
    end;
    function p51(const A: array of ICell): ICell; { Trap }
    var
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v52:=A[0].V.Clone;
      v53:=Scalar('INTEGER');
      if Bool(ArcBinary('#',v52,Num(71)).V.Truth and ArcBinary('#',v52,Num(1)).V.Truth).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#84#114#97#112#32#37#50#36#104#92#110),v52]);
        Builtin('HALT',[Num(1)]);
      end;
      v14.V.Put(v52);
      if ArcBinary('>=',v52,Num(63)).V.Truth then begin
        H.Call('intRAM.CoreWR',[ArcBinary('+',v11,Num(6)),v52]);
        v52.V.Put(Num(63));
      end;
      if ArcBinary('=',v52,Num(0)).V.Truth then begin
        p51([Num(6)]);
        Exit;
      end;
      if Bool(Bool(ArcBinary('>=',v52,Num(12)).V.Truth and ArcBinary('<',v52,Num(63)).V.Truth).V.Truth and ArcUnary('NOT',ArcBinary('IN',Num(0),v12)).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(Bool(ArcBinary('>=',v52,Num(2)).V.Truth and ArcBinary('<',v52,Num(12)).V.Truth).V.Truth and ArcUnary('NOT',ArcBinary('IN',v52,v12)).V.Truth).V.Truth then begin
        H.Call('intRAM.CoreWR',[ArcBinary('+',v11,Num(6)),v52]);
        Exit;
      end;
      if Bool(ArcBinary('=',v52,Num(1)).V.Truth and ArcUnary('NOT',ArcBinary('IN',Num(1),v12)).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(ArcBinary('=',v52,Num(63)).V.Truth and ArcUnary('NOT',ArcBinary('IN',Num(31),v12)).V.Truth).V.Truth then begin
        Exit;
      end;
      p47([ArcBinary('*',v52,Num(2)),H.Call('intRAM.CoreRD',[ArcBinary('+',ArcBinary('*',v52,Num(2)),Num(1))])]);
    end;
    function p54(const A: array of ICell): ICell; { Fuck }
    var
      v55: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v55:=A[0].V.Clone;
      Builtin('DEC',[v4]);
      p51([v55]);
    end;
    function p56(const A: array of ICell): ICell; { unpack }
    var
      v57: ICell;
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v57:=A[0];
      v58:=A[1].V.Clone;
      Result:=H.Call('int.CODE.unpack.8aa3aafd79',A);
    end;
    function p59(const A: array of ICell): ICell; { pack }
    var
      v60: ICell;
      v61: ICell;
      v62: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v60:=A[0];
      v61:=A[1].V.Clone;
      v62:=A[2].V.Clone;
      Result:=H.Call('int.CODE.pack.1547c8b91f',A);
    end;
    function p63(const A: array of ICell): ICell; { Int2 }
    var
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
      tmp75: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v64:=Scalar('INTEGER');
      v65:=Scalar('INTEGER');
      v66:=Scalar('INTEGER');
      v67:=Scalar('INTEGER');
      v68:=Scalar('BITSET');
      v69:=Scalar('BITSET');
      v70:=Scalar('INTEGER');
      v71:=Scalar('INTEGER');
      v72:=Scalar('INTEGER');
      v73:=Scalar('INTEGER');
      v74:=Scalar('INTEGER');
      tmp75 := v5.V.Clone;
      if Matches(tmp75,Num(184),nil) then begin
        if ArcBinary('>',ArcBinary('+',v9,Num(2)),v10).V.Truth then begin
          p54([Num(64)]);
        end
        else begin
          v64.V.Put(p30([]));
          v72.V.Put(p35([]));
          v73.V.Put(p35([]));
          v74.V.Put(p35([]));
          v65.V.Put(ArcBinary('+',p31([]),v4));
          if Bool(Bool(ArcBinary('=',v64,Num(0)).V.Truth and ArcBinary('<=',v73,v72).V.Truth).V.Truth or Bool(ArcBinary('#',v64,Num(0)).V.Truth and ArcBinary('>=',v73,v72).V.Truth).V.Truth).V.Truth then begin
            H.Call('intRAM.CoreWR',[v74,v73]);
            H.Call('intRAM.CoreWR',[v9,v74]);
            Builtin('INC',[v9]);
            H.Call('intRAM.CoreWR',[v9,v72]);
            Builtin('INC',[v9]);
          end
          else begin
            v4.V.Put(v65);
          end;
        end;
      end else
      if Matches(tmp75,Num(185),nil) then begin
        v72.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('-',v9,Num(1))]));
        v74.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('-',v9,Num(2))]));
        v67.V.Put(p30([]));
        v65.V.Put(ArcBinary('+',ArcUnary('-',p31([])),v4));
        if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),v67)).V.Truth then begin
          v67.V.Put(ArcBinary('-',v67,Num(256)));
        end;
        v64.V.Put(H.Call('intRAM.CoreRD',[v74]));
        Builtin('INC',[v64,v67]);
        if Bool(Bool(ArcBinary('>=',v67,Num(0)).V.Truth and ArcBinary('>',v64,v72).V.Truth).V.Truth or Bool(ArcBinary('<=',v67,Num(0)).V.Truth and ArcBinary('<',v64,v72).V.Truth).V.Truth).V.Truth then begin
          Builtin('DEC',[v9,Num(2)]);
        end
        else begin
          H.Call('intRAM.CoreWR',[v74,v64]);
          v4.V.Put(v65);
        end;
      end else
      if Matches(tmp75,Num(186),nil) then begin
        if ArcBinary('>',ArcBinary('+',v9,Num(1)),v10).V.Truth then begin
          p54([Num(64)]);
        end
        else begin
          Builtin('INC',[v4,p31([])]);
          v65.V.Put(p35([]));
          v73.V.Put(p31([]));
          v72.V.Put(p31([]));
          v64.V.Put(ArcBinary('+',ArcBinary('+',v4,ArcBinary('*',Num(2),ArcBinary('-',v72,v73))),Num(4)));
          H.Call('intRAM.CoreWR',[v9,v64]);
          Builtin('INC',[v9]);
          if Bool(ArcBinary('>=',v65,v73).V.Truth and ArcBinary('<=',v65,v72).V.Truth).V.Truth then begin
            Builtin('INC',[v4,ArcBinary('*',Num(2),ArcBinary('+',ArcBinary('-',v65,v73),Num(1)))]);
          end;
          Builtin('DEC',[v4,p31([])]);
        end;
      end else
      if Matches(tmp75,Num(187),nil) then begin
        Builtin('DEC',[v9]);
        v4.V.Put(H.Call('intRAM.CoreRD',[v9]));
      end else
      if Matches(tmp75,Num(188),nil) then begin
        if ArcBinary('>',ArcBinary('+',v9,Num(1)),v10).V.Truth then begin
          p54([Num(64)]);
        end
        else begin
          H.Call('intRAM.CoreWR',[v9,ArcBinary('+',p31([]),v4)]);
          Builtin('INC',[v9]);
        end;
      end else
      if Matches(tmp75,Num(190),nil) then begin
        if ArcBinary('#',p35([]),Num(0)).V.Truth then begin
          p33([Num(1)]);
          v4.V.Put(ArcBinary('+',p30([]),v4));
        end
        else begin
          Builtin('INC',[v4]);
        end;
      end else
      if Matches(tmp75,Num(191),nil) then begin
        if ArcBinary('=',p35([]),Num(0)).V.Truth then begin
          p33([Num(0)]);
          v4.V.Put(ArcBinary('+',p30([]),v4));
        end
        else begin
          Builtin('INC',[v4]);
        end;
      end else
      if Matches(tmp75,Num(192),nil) then begin
        v67.V.Put(p35([]));
        v65.V.Put(p35([]));
        v64.V.Put(p35([]));
        while ArcBinary('>',v67,Num(0)).V.Truth do begin
          ExCheckpoint;
          H.Call('intRAM.CoreWR',[v64,H.Call('intRAM.CoreRD',[v65])]);
          Builtin('INC',[v64]);
          Builtin('INC',[v65]);
          Builtin('DEC',[v67]);
        end;
      end else
      if Matches(tmp75,Num(193),nil) then begin
        v74.V.Put(p35([]));
        v67.V.Put(p30([]));
        while ArcBinary('>',v67,Num(0)).V.Truth do begin
          ExCheckpoint;
          H.Call('intRAM.CoreWR',[v74,p32([])]);
          Builtin('INC',[v74]);
          Builtin('DEC',[v67]);
        end;
      end else
      if Matches(tmp75,Num(194),nil) then begin
        p33([ArcBinary('+',CastTo(Scalar('INTEGER'),H.Call('intRAM.CoreRD',[ArcBinary('+',v7,Num(1))])),p31([]))]);
      end else
      if Matches(tmp75,Num(195),nil) then begin
        v64.V.Put(ArcBinary('*',p35([]),Num(4)));
        v65.V.Put(ArcBinary('*',p35([]),Num(4)));
        repeat
          ExCheckpoint;
          v66.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('DIV',v64,Num(4))]));
          v70.V.Put(p56([v66,ArcBinary('MOD',v64,Num(4))]));
          v66.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('DIV',v65,Num(4))]));
          v71.V.Put(p56([v66,ArcBinary('MOD',v65,Num(4))]));
          Builtin('INC',[v64]);
          Builtin('INC',[v65]);
        until Bool(Bool(ArcBinary('=',v70,Num(0)).V.Truth or ArcBinary('=',v71,Num(0)).V.Truth).V.Truth or ArcBinary('#',v70,v71).V.Truth).V.Truth;
        p33([v70]);
        p33([v71]);
      end else
      if Matches(tmp75,Num(196),nil) then begin
        v64.V.Put(v8);
        v65.V.Put(p30([]));
        while ArcBinary('>',v65,Num(0)).V.Truth do begin
          ExCheckpoint;
          v64.V.Put(H.Call('intRAM.CoreRD',[v64]));
          Builtin('DEC',[v65]);
        end;
        p33([v64]);
      end else
      if Matches(tmp75,Num(197),nil) then begin
        p33([H.Call('intRAM.CoreRD',[v8])]);
      end else
      if Matches(tmp75,Num(198),nil) then begin
        v72.V.Put(p35([]));
        v73.V.Put(p35([]));
        v64.V.Put(p35([]));
        p33([v64]);
        if Bool(ArcBinary('<',v64,v73).V.Truth or ArcBinary('>',v64,v72).V.Truth).V.Truth then begin
          p33([v73]);
          p33([v72]);
          p51([Num(74)]);
        end;
      end else
      if Matches(tmp75,Num(199),nil) then begin
        v72.V.Put(p35([]));
        v64.V.Put(p35([]));
        p33([v64]);
        if Bool(ArcBinary('<',v64,Num(0)).V.Truth or ArcBinary('>',v64,v72).V.Truth).V.Truth then begin
          p33([v72]);
          p51([Num(74)]);
        end;
      end else
      if Matches(tmp75,Num(200),nil) then begin
        v67.V.Put(p35([]));
        if ArcBinary('>',ArcBinary('+',v9,v67),v10).V.Truth then begin
          p33([v67]);
          p54([Num(64)]);
        end
        else begin
          p33([v9]);
          Builtin('INC',[v9,v67]);
        end;
      end else
      if Matches(tmp75,Num(201),nil) then begin
        v67.V.Put(p30([]));
        if ArcBinary('>',ArcBinary('+',v9,v67),v10).V.Truth then begin
          Builtin('DEC',[v4]);
          p54([Num(64)]);
        end
        else begin
          Builtin('INC',[v9,v67]);
        end;
      end else
      if Matches(tmp75,Num(202),nil) then begin
        v9.V.Put(v8);
        v8.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v9,Num(1))]));
        v64.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v9,Num(2))]));
        v4.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v64),AddRange(Scalar('BITSET'),Num(0),Num(15)))));
        if ArcBinary('IN',v2,CastTo(Scalar('BITSET'),v64)).V.Truth then begin
          v7.V.Put(H.Call('intRAM.CoreRD',[v9]));
          v6.V.Put(H.Call('intRAM.CoreRD',[v7]));
          v19.V.Put(H.Call('intRAM.GetCode',[v6]));
        end;
        if ArcBinary('IN',v3,CastTo(Scalar('BITSET'),v64)).V.Truth then begin
          v12.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v9,Num(3))]));
        end;
      end else
      if Matches(tmp75,Num(203),nil) then begin
      end else
      if Matches(tmp75,Num(204),nil) then begin
        if ArcBinary('>',ArcBinary('+',v9,Num(4)),v10).V.Truth then begin
          p54([Num(64)]);
        end
        else begin
          v66.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('-',ArcBinary('-',v7,p30([])),Num(1))]));
          v65.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v66),AddRange(Scalar('BITSET'),Num(0),Num(21)))));
          v64.V.Put(p30([]));
          p37([v7,Bool(True)]);
          v7.V.Put(H.Call('intRAM.CoreRD',[v65]));
          v6.V.Put(H.Call('intRAM.CoreRD',[v7]));
          v19.V.Put(H.Call('intRAM.GetCode',[v6]));
          v4.V.Put(ArcBinary('*',v64,Num(4)));
          v4.V.Put(p32([]));
        end;
      end else
      if Matches(tmp75,Num(205),nil) then begin
        if ArcBinary('>',ArcBinary('+',v9,Num(4)),v10).V.Truth then begin
          p54([Num(64)]);
        end
        else begin
          v64.V.Put(p30([]));
          p37([p35([]),Bool(False)]);
          v4.V.Put(ArcBinary('*',v64,Num(4)));
          v4.V.Put(p32([]));
        end;
      end else
      if Matches(tmp75,Num(206),nil) then begin
        if ArcBinary('>',ArcBinary('+',v9,Num(3)),v10).V.Truth then begin
          p54([Num(64)]);
        end
        else begin
          Builtin('DEC',[v9]);
          v64.V.Put(H.Call('intRAM.CoreRD',[v9]));
          p37([v7,Bool(True)]);
          v65.V.Put(p56([v64,Num(3)]));
          v64.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v64),AddRange(Scalar('BITSET'),Num(0),Num(23)))));
          v7.V.Put(H.Call('intRAM.CoreRD',[v64]));
          v6.V.Put(H.Call('intRAM.CoreRD',[v7]));
          v19.V.Put(H.Call('intRAM.GetCode',[v6]));
          v4.V.Put(ArcBinary('*',v65,Num(4)));
          v4.V.Put(p32([]));
        end;
      end else
      if Matches(tmp75,Num(207),nil) then begin
        if ArcBinary('>',ArcBinary('+',v9,Num(4)),v10).V.Truth then begin
          p54([Num(64)]);
        end
        else begin
          v64.V.Put(p30([]));
          p37([v8,Bool(False)]);
          v4.V.Put(ArcBinary('*',v64,Num(4)));
          v4.V.Put(p32([]));
        end;
      end else
      if Matches(tmp75,Num(208),Num(223)) then begin
        if ArcBinary('>',ArcBinary('+',v9,Num(4)),v10).V.Truth then begin
          p54([Num(64)]);
        end
        else begin
          p37([v8,Bool(False)]);
          v4.V.Put(ArcBinary('*',ArcBinary('MOD',v5,Num(16)),Num(4)));
          v4.V.Put(p32([]));
        end;
      end else
      if Matches(tmp75,Num(224),nil) then begin
        v64.V.Put(p35([]));
        if Bool(ArcBinary('<',v64,Num(0)).V.Truth or ArcBinary('>',v64,Num(31)).V.Truth).V.Truth then begin
          p33([v64]);
          p51([Num(74)]);
        end
        else begin
          v65.V.Put(p35([]));
          H.Call('intRAM.CoreWR',[v65,ArcBinary('+',CastTo(Scalar('BITSET'),H.Call('intRAM.CoreRD',[v65])),AddRange(Scalar('BITSET'),v64,nil))]);
        end;
      end else
      if Matches(tmp75,Num(225),nil) then begin
        v64.V.Put(p35([]));
        if Bool(ArcBinary('<',v64,Num(0)).V.Truth or ArcBinary('>',v64,Num(31)).V.Truth).V.Truth then begin
          p33([v64]);
          p51([Num(74)]);
        end
        else begin
          v65.V.Put(p35([]));
          H.Call('intRAM.CoreWR',[v65,ArcBinary('-',CastTo(Scalar('BITSET'),H.Call('intRAM.CoreRD',[v65])),AddRange(Scalar('BITSET'),v64,nil))]);
        end;
      end else
      if Matches(tmp75,Num(226),nil) then begin
        v68.V.Put(CastTo(Scalar('BITSET'),p35([])));
        v69.V.Put(CastTo(Scalar('BITSET'),p35([])));
        p33([CastTo(Scalar('INTEGER'),ArcBinary('<=',v69,v68))]);
      end else
      if Matches(tmp75,Num(227),nil) then begin
        v68.V.Put(CastTo(Scalar('BITSET'),p35([])));
        v69.V.Put(CastTo(Scalar('BITSET'),p35([])));
        p33([CastTo(Scalar('INTEGER'),ArcBinary('>=',v69,v68))]);
      end else
      if Matches(tmp75,Num(228),nil) then begin
        v64.V.Put(p35([]));
        H.Call('intRAM.CoreWR',[v64,ArcBinary('+',CastTo(Scalar('INTEGER'),H.Call('intRAM.CoreRD',[v64])),Num(1))]);
      end else
      if Matches(tmp75,Num(229),nil) then begin
        v64.V.Put(p35([]));
        H.Call('intRAM.CoreWR',[v64,ArcBinary('-',CastTo(Scalar('INTEGER'),H.Call('intRAM.CoreRD',[v64])),Num(1))]);
      end else
      if Matches(tmp75,Num(230),nil) then begin
        v64.V.Put(p35([]));
        v65.V.Put(p35([]));
        H.Call('intRAM.CoreWR',[v65,ArcBinary('+',CastTo(Scalar('INTEGER'),H.Call('intRAM.CoreRD',[v65])),v64)]);
      end else
      if Matches(tmp75,Num(231),nil) then begin
        v64.V.Put(p35([]));
        v65.V.Put(p35([]));
        H.Call('intRAM.CoreWR',[v65,ArcBinary('-',CastTo(Scalar('INTEGER'),H.Call('intRAM.CoreRD',[v65])),v64)]);
      end else
      if Matches(tmp75,Num(232),nil) then begin
        if ArcBinary('>',ArcBinary('+',v9,Num(1)),v10).V.Truth then begin
          p54([Num(64)]);
        end
        else begin
          H.Call('intRAM.CoreWR',[v9,p35([])]);
          Builtin('INC',[v9]);
        end;
      end else
      if Matches(tmp75,Num(233),nil) then begin
        Builtin('DEC',[v9]);
        p33([H.Call('intRAM.CoreRD',[v9])]);
      end else
      if Matches(tmp75,Num(234),nil) then begin
        v67.V.Put(p35([]));
        v64.V.Put(p35([]));
        p33([ArcBinary('+',p35([]),ArcBinary('*',v64,v67))]);
      end else
      if Matches(tmp75,Num(235),nil) then begin
        v64.V.Put(p30([]));
        v65.V.Put(p30([]));
        v64.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('-',ArcBinary('-',v7,v64),Num(1))]));
        p59([v64,Num(3),v65]);
        p33([v64]);
      end else
      if Matches(tmp75,Num(240),nil) then begin
        v64.V.Put(p35([]));
        v65.V.Put(p35([]));
        p33([v64]);
        p33([v65]);
      end else
      if Matches(tmp75,Num(241),nil) then begin
        p33([ArcBinary('-',ArcBinary('-',v8,p30([])),Num(1))]);
      end else
      if Matches(tmp75,Num(242),nil) then begin
        p33([H.Call('intRAM.CoreRD',[ArcBinary('-',ArcBinary('-',v8,p30([])),Num(1))])]);
      end else
      if Matches(tmp75,Num(243),nil) then begin
        H.Call('intRAM.CoreWR',[ArcBinary('-',ArcBinary('-',v8,p30([])),Num(1)),p35([])]);
      end else
      if Matches(tmp75,Num(244),nil) then begin
        v64.V.Put(p35([]));
        H.Call('intRAM.CoreWR',[p35([]),v64]);
        p33([v64]);
      end else
      if Matches(tmp75,Num(250),nil) then begin
        p33([v11]);
      end else
      if Matches(tmp75,Num(254),nil) then begin
        H.Call('Terminal.print',[TextValue(#92#110#37#36#56#104),p35([])]);
      end else
      if Matches(tmp75,Num(255),nil) then begin
        p51([Num(73)]);
      end else
      begin
        p51([Num(7)]);
      end;
    end;
    function p77(const A: array of ICell): ICell; { IO }
    var
      v78: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
      v82: ICell;
      tmp83: ICell;
      tmp84: Integer;
      tmp85: Integer;
      tmp86: Integer;
      tmp87: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v78:=A[0].V.Clone;
      v79:=Scalar('INTEGER');
      v80:=Scalar('INTEGER');
      v81:=Scalar('INTEGER');
      v82:=Scalar('INTEGER');
      tmp83 := v78.V.Clone;
      if Matches(tmp83,Num(0),nil) then begin
        v82.V.Put(ArcBinary('MOD',p35([]),Num(4096)));
        if ArcBinary('=',v82,Num(4024)).V.Truth then begin
          if ArcBinary('#',H.Call('Terminal.Pressed',[]),Num(0)).V.Truth then begin
            p33([Num(128)]);
          end
          else begin
            p33([Num(0)]);
          end;
        end
        else
        if ArcBinary('=',v82,Num(4025)).V.Truth then begin
          p33([Builtin('ORD',[H.Call('Terminal.BusyRead',[])])]);
        end
        else
        if ArcBinary('=',v82,Num(4026)).V.Truth then begin
          p33([Num(128)]);
        end
        else begin
          p33([Num(0)]);
        end;
      end else
      if Matches(tmp83,Num(1),nil) then begin
        v79.V.Put(p35([]));
        v82.V.Put(ArcBinary('MOD',p35([]),Num(4096)));
        if ArcBinary('=',v82,Num(4027)).V.Truth then begin
          H.Call('Terminal.Write',[CastTo(Scalar('CHAR'),v79)]);
        end;
      end else
      if Matches(tmp83,Num(2),nil) then begin
        v79.V.Put(p35([]));
        v82.V.Put(p35([]));
        v80.V.Put(p35([]));
        if ArcBinary('#',ArcBinary('MOD',v79,Num(4)),Num(0)).V.Truth then begin
          v76.V.Item(ArcBinary('DIV',v79,Num(4)).V.N).V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v82,ArcBinary('DIV',v79,Num(4)))]));
        end;
        p33([CastTo(Scalar('INTEGER'),H.Call('BIO.bRead',[v20,v80,Builtin('ADR',[v76]),v79]))]);
        v81.V.Put(Num(0));
        tmp84 := ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v79,Num(3)),Num(4)),Num(1)).V.N;
        tmp85 := Num(1).V.N;
        while InLoop(v81,tmp84,tmp85) do begin
          ExCheckpoint;
          H.Call('intRAM.CoreWR',[ArcBinary('+',v82,v81),v76.V.Item(v81.V.N)]);
          Advance(v81,tmp85);
        end;
      end else
      if Matches(tmp83,Num(3),nil) then begin
        v79.V.Put(p35([]));
        v82.V.Put(p35([]));
        v80.V.Put(p35([]));
        v81.V.Put(Num(0));
        tmp86 := ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v79,Num(3)),Num(4)),Num(1)).V.N;
        tmp87 := Num(1).V.N;
        while InLoop(v81,tmp86,tmp87) do begin
          ExCheckpoint;
          v76.V.Item(v81.V.N).V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v82,v81)]));
          Advance(v81,tmp87);
        end;
        p33([CastTo(Scalar('INTEGER'),H.Call('BIO.bWrite',[v20,v80,Builtin('ADR',[v76]),v79]))]);
      end else
      if Matches(tmp83,Num(4),nil) then begin
        p33([CastTo(Scalar('INTEGER'),H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v20,v21]))]);
      end else
      if Matches(tmp83,Num(5),nil) then begin
        p33([CastTo(Scalar('INTEGER'),H.Call('BIO.Close',[v20]))]);
      end else
      begin
      end;
    end;
    function p88(const A: array of ICell): ICell; { lxb }
    var
      v89: ICell;
      v90: ICell;
      v91: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v89:=Scalar('INTEGER');
      v90:=Scalar('INTEGER');
      v91:=Scalar('INTEGER');
      v89.V.Put(p35([]));
      v90.V.Put(p35([]));
      v91.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v90,ArcBinary('DIV',v89,Num(4)))]));
      p33([p56([v91,ArcBinary('MOD',v89,Num(4))])]);
    end;
    function p92(const A: array of ICell): ICell; { sxb }
    var
      v93: ICell;
      v94: ICell;
      v95: ICell;
      v96: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v93:=Scalar('INTEGER');
      v94:=Scalar('INTEGER');
      v95:=Scalar('INTEGER');
      v96:=Scalar('INTEGER');
      v96.V.Put(p35([]));
      v93.V.Put(p35([]));
      v94.V.Put(p35([]));
      v95.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v94,ArcBinary('DIV',v93,Num(4)))]));
      p59([v95,ArcBinary('MOD',v93,Num(4)),v96]);
      H.Call('intRAM.CoreWR',[ArcBinary('+',v94,ArcBinary('DIV',v93,Num(4))),v95]);
    end;
    function p97(const A: array of ICell): ICell; { Interpreter }
    var
      v98: ICell;
      v99: ICell;
      v100: ICell;
      v101: ICell;
      v102: ICell;
      tmp103: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v98:=Scalar('INTEGER');
      v99:=Scalar('INTEGER');
      v100:=Scalar('CHAR');
      v101:=Scalar('CHAR');
      v102:=Scalar('INTEGER');
      v11.V.Put(H.Call('intRAM.CoreRD',[Num(1)]));
      p46([]);
      v102.V.Put(Num(0));
      v13.V.Put(Bool(False));
      while True do begin
        ExCheckpoint;
        if ArcBinary('>',v102,Num(500)).V.Truth then begin
          p51([Num(1)]);
          v102.V.Put(Num(0));
        end;
        v5.V.Put(p30([]));
        Builtin('INC',[v15]);
        Builtin('INC',[v102]);
        tmp103 := v5.V.Clone;
        if Matches(tmp103,Num(0),Num(15)) then begin
          p33([ArcBinary('MOD',v5,Num(16))]);
        end else
        if Matches(tmp103,Num(16),nil) then begin
          p33([p30([])]);
        end else
        if Matches(tmp103,Num(17),nil) then begin
          p33([p31([])]);
        end else
        if Matches(tmp103,Num(18),nil) then begin
          p33([p32([])]);
        end else
        if Matches(tmp103,Num(19),nil) then begin
          p33([v1]);
        end else
        if Matches(tmp103,Num(20),nil) then begin
          p33([ArcBinary('+',v8,p30([]))]);
        end else
        if Matches(tmp103,Num(21),nil) then begin
          p33([ArcBinary('+',v7,p30([]))]);
        end else
        if Matches(tmp103,Num(22),nil) then begin
          p33([ArcBinary('+',p35([]),p30([]))]);
        end else
        if Matches(tmp103,Num(23),nil) then begin
          p33([ArcBinary('+',CastTo(Scalar('INTEGER'),H.Call('intRAM.CoreRD',[H.Call('intRAM.CoreRD',[ArcBinary('-',ArcBinary('-',v7,p30([])),Num(1))])])),p30([]))]);
        end else
        if Matches(tmp103,Num(24),nil) then begin
          if ArcBinary('=',p35([]),Num(0)).V.Truth then begin
            Builtin('INC',[v4,p31([])]);
          end
          else begin
            Builtin('INC',[v4,Num(2)]);
          end;
        end else
        if Matches(tmp103,Num(25),nil) then begin
          Builtin('INC',[v4,p31([])]);
        end else
        if Matches(tmp103,Num(26),nil) then begin
          if ArcBinary('=',p35([]),Num(0)).V.Truth then begin
            Builtin('INC',[v4,p30([])]);
          end
          else begin
            Builtin('INC',[v4]);
          end;
        end else
        if Matches(tmp103,Num(27),nil) then begin
          Builtin('INC',[v4,p30([])]);
        end else
        if Matches(tmp103,Num(28),nil) then begin
          if ArcBinary('=',p35([]),Num(0)).V.Truth then begin
            Builtin('INC',[v4,ArcUnary('-',p31([]))]);
          end
          else begin
            Builtin('INC',[v4,Num(2)]);
          end;
        end else
        if Matches(tmp103,Num(29),nil) then begin
          Builtin('DEC',[v4,p31([])]);
        end else
        if Matches(tmp103,Num(30),nil) then begin
          if ArcBinary('=',p35([]),Num(0)).V.Truth then begin
            Builtin('INC',[v4,ArcUnary('-',p30([]))]);
          end
          else begin
            Builtin('INC',[v4]);
          end;
        end else
        if Matches(tmp103,Num(31),nil) then begin
          Builtin('DEC',[v4,p30([])]);
        end else
        if Matches(tmp103,Num(32),nil) then begin
          p33([H.Call('intRAM.CoreRD',[ArcBinary('+',v8,p30([]))])]);
        end else
        if Matches(tmp103,Num(33),nil) then begin
          p33([H.Call('intRAM.CoreRD',[ArcBinary('+',v7,p30([]))])]);
        end else
        if Matches(tmp103,Num(34),nil) then begin
          p33([H.Call('intRAM.CoreRD',[ArcBinary('+',CastTo(Scalar('INTEGER'),H.Call('intRAM.CoreRD',[H.Call('intRAM.CoreRD',[ArcBinary('-',ArcBinary('-',v7,p30([])),Num(1))])])),p30([]))])]);
        end else
        if Matches(tmp103,Num(35),nil) then begin
          p33([H.Call('intRAM.CoreRD',[ArcBinary('+',p35([]),p30([]))])]);
        end else
        if Matches(tmp103,Num(36),Num(47)) then begin
          p33([H.Call('intRAM.CoreRD',[ArcBinary('+',v8,ArcBinary('MOD',v5,Num(16)))])]);
        end else
        if Matches(tmp103,Num(48),nil) then begin
          H.Call('intRAM.CoreWR',[ArcBinary('+',v8,p30([])),p35([])]);
        end else
        if Matches(tmp103,Num(49),nil) then begin
          H.Call('intRAM.CoreWR',[ArcBinary('+',v7,p30([])),p35([])]);
        end else
        if Matches(tmp103,Num(50),nil) then begin
          H.Call('intRAM.CoreWR',[ArcBinary('+',CastTo(Scalar('INTEGER'),H.Call('intRAM.CoreRD',[H.Call('intRAM.CoreRD',[ArcBinary('-',ArcBinary('-',v7,p30([])),Num(1))])])),p30([])),p35([])]);
        end else
        if Matches(tmp103,Num(51),nil) then begin
          v98.V.Put(p35([]));
          H.Call('intRAM.CoreWR',[ArcBinary('+',p35([]),p30([])),v98]);
        end else
        if Matches(tmp103,Num(52),Num(63)) then begin
          H.Call('intRAM.CoreWR',[ArcBinary('+',v8,ArcBinary('MOD',v5,Num(16))),p35([])]);
        end else
        if Matches(tmp103,Num(64),nil) then begin
          p88([]);
        end else
        if Matches(tmp103,Num(65),nil) then begin
          p33([H.Call('intRAM.CoreRD',[ArcBinary('+',p35([]),p35([]))])]);
        end else
        if Matches(tmp103,Num(66),Num(79)) then begin
          p33([H.Call('intRAM.CoreRD',[ArcBinary('+',v7,ArcBinary('MOD',v5,Num(16)))])]);
        end else
        if Matches(tmp103,Num(80),nil) then begin
          p92([]);
        end else
        if Matches(tmp103,Num(81),nil) then begin
          v98.V.Put(p35([]));
          H.Call('intRAM.CoreWR',[ArcBinary('+',p35([]),p35([])),v98]);
        end else
        if Matches(tmp103,Num(82),Num(95)) then begin
          H.Call('intRAM.CoreWR',[ArcBinary('+',v7,ArcBinary('MOD',v5,Num(16))),p35([])]);
        end else
        if Matches(tmp103,Num(96),Num(111)) then begin
          p33([H.Call('intRAM.CoreRD',[ArcBinary('+',p35([]),ArcBinary('MOD',v5,Num(16)))])]);
        end else
        if Matches(tmp103,Num(112),Num(127)) then begin
          v98.V.Put(p35([]));
          H.Call('intRAM.CoreWR',[ArcBinary('+',p35([]),ArcBinary('MOD',v5,Num(16))),v98]);
        end else
        if Matches(tmp103,Num(128),nil) then begin
        end else
        if Matches(tmp103,Num(129),nil) then begin
          H.Call('intRAM.CoreWR',[Num(1),v11]);
          Break;
        end else
        if Matches(tmp103,Num(130),nil) then begin
          p33([CastTo(Scalar('INTEGER'),v12)]);
        end else
        if Matches(tmp103,Num(131),nil) then begin
          v98.V.Put(H.Call('intRAM.CoreRD',[ArcBinary('+',v8,Num(2))]));
          if ArcUnary('NOT',ArcBinary('IN',v3,CastTo(Scalar('BITSET'),v98))).V.Truth then begin
            H.Call('intRAM.CoreWR',[ArcBinary('+',v8,Num(2)),ArcBinary('+',CastTo(Scalar('BITSET'),v98),AddRange(Scalar('BITSET'),v3,nil))]);
            H.Call('intRAM.CoreWR',[ArcBinary('+',v8,Num(3)),v12]);
          end;
          v12.V.Put(CastTo(Scalar('BITSET'),p35([])));
        end else
        if Matches(tmp103,Num(132),nil) then begin
          p51([p35([])]);
        end else
        if Matches(tmp103,Num(133),nil) then begin
          p47([p35([]),p35([])]);
        end else
        if Matches(tmp103,Num(134),nil) then begin
          v98.V.Put(p35([]));
          p33([H.Call('intRAM.CoreRD',[v98])]);
          H.Call('intRAM.CoreWR',[v98,Num(0)]);
        end else
        if Matches(tmp103,Num(135),nil) then begin
          Builtin('DEC',[v4]);
        end else
        if Matches(tmp103,Num(136),nil) then begin
          p33([ArcBinary('+',p35([]),p35([]))]);
        end else
        if Matches(tmp103,Num(137),nil) then begin
          v98.V.Put(p35([]));
          p33([ArcBinary('-',p35([]),v98)]);
        end else
        if Matches(tmp103,Num(138),nil) then begin
          p33([ArcBinary('*',p35([]),p35([]))]);
        end else
        if Matches(tmp103,Num(139),nil) then begin
          v98.V.Put(p35([]));
          p33([ArcBinary('DIV',p35([]),v98)]);
        end else
        if Matches(tmp103,Num(140),nil) then begin
          v98.V.Put(p35([]));
          p33([H.Call('KRONOS.SHL',[p35([]),v98])]);
        end else
        if Matches(tmp103,Num(141),nil) then begin
          v98.V.Put(p35([]));
          p33([H.Call('KRONOS.SHR',[p35([]),v98])]);
        end else
        if Matches(tmp103,Num(142),nil) then begin
          v98.V.Put(p35([]));
          p33([ArcBinary('<<',p35([]),v98)]);
        end else
        if Matches(tmp103,Num(143),nil) then begin
          v98.V.Put(p35([]));
          p33([ArcBinary('>>',p35([]),v98)]);
        end else
        if Matches(tmp103,Num(144),Num(149)) then begin
          p77([ArcBinary('MOD',v5,Num(16))]);
        end else
        if Matches(tmp103,Num(160),nil) then begin
          v98.V.Put(p35([]));
          v99.V.Put(p35([]));
          p33([CastTo(Scalar('INTEGER'),ArcBinary('<',v99,v98))]);
        end else
        if Matches(tmp103,Num(161),nil) then begin
          v98.V.Put(p35([]));
          v99.V.Put(p35([]));
          p33([CastTo(Scalar('INTEGER'),ArcBinary('<=',v99,v98))]);
        end else
        if Matches(tmp103,Num(162),nil) then begin
          v98.V.Put(p35([]));
          v99.V.Put(p35([]));
          p33([CastTo(Scalar('INTEGER'),ArcBinary('>',v99,v98))]);
        end else
        if Matches(tmp103,Num(163),nil) then begin
          v98.V.Put(p35([]));
          v99.V.Put(p35([]));
          p33([CastTo(Scalar('INTEGER'),ArcBinary('>=',v99,v98))]);
        end else
        if Matches(tmp103,Num(164),nil) then begin
          v98.V.Put(p35([]));
          v99.V.Put(p35([]));
          p33([CastTo(Scalar('INTEGER'),ArcBinary('=',v99,v98))]);
        end else
        if Matches(tmp103,Num(165),nil) then begin
          v98.V.Put(p35([]));
          v99.V.Put(p35([]));
          p33([CastTo(Scalar('INTEGER'),ArcBinary('#',v99,v98))]);
        end else
        if Matches(tmp103,Num(166),nil) then begin
          p33([Builtin('ABS',[p35([])])]);
        end else
        if Matches(tmp103,Num(167),nil) then begin
          p33([ArcUnary('-',p35([]))]);
        end else
        if Matches(tmp103,Num(168),nil) then begin
          p33([CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),p35([])),CastTo(Scalar('BITSET'),p35([]))))]);
        end else
        if Matches(tmp103,Num(169),nil) then begin
          p33([CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),p35([])),CastTo(Scalar('BITSET'),p35([]))))]);
        end else
        if Matches(tmp103,Num(170),nil) then begin
          v98.V.Put(p35([]));
          p33([CastTo(Scalar('INTEGER'),ArcBinary('/',CastTo(Scalar('BITSET'),p35([])),CastTo(Scalar('BITSET'),v98)))]);
        end else
        if Matches(tmp103,Num(171),nil) then begin
          v98.V.Put(p35([]));
          p33([CastTo(Scalar('INTEGER'),ArcBinary('-',CastTo(Scalar('BITSET'),p35([])),CastTo(Scalar('BITSET'),v98)))]);
        end else
        if Matches(tmp103,Num(172),nil) then begin
          v98.V.Put(p35([]));
          p33([CastTo(Scalar('INTEGER'),ArcBinary('IN',p35([]),CastTo(Scalar('BITSET'),v98)))]);
        end else
        if Matches(tmp103,Num(173),nil) then begin
          v98.V.Put(p35([]));
          v99.V.Put(Num(0));
          Builtin('INCL',[CastTo(Scalar('BITSET'),v99),v98]);
          p33([v99]);
        end else
        if Matches(tmp103,Num(174),nil) then begin
          p33([CastTo(Scalar('INTEGER'),ArcBinary('=',p35([]),Num(0)))]);
        end else
        if Matches(tmp103,Num(175),nil) then begin
          v98.V.Put(p35([]));
          p33([ArcBinary('MOD',p35([]),v98)]);
        end else
        if Matches(tmp103,Num(176),nil) then begin
          Builtin('DEC',[v9,p35([])]);
        end else
        if Matches(tmp103,Num(177),nil) then begin
          v98.V.Put(p35([]));
        end else
        if Matches(tmp103,Num(178),nil) then begin
          v98.V.Put(p35([]));
          p43([]);
          p33([v98]);
        end else
        if Matches(tmp103,Num(179),nil) then begin
          if ArcBinary('>',ArcBinary('+',v9,Num(8)),v10).V.Truth then begin
            p54([Num(64)]);
          end
          else begin
            p41([]);
          end;
        end else
        if Matches(tmp103,Num(180),nil) then begin
          if ArcBinary('>',ArcBinary('+',v9,Num(8)),v10).V.Truth then begin
            p54([Num(64)]);
          end
          else begin
            v98.V.Put(p35([]));
            p41([]);
            H.Call('intRAM.CoreWR',[v9,v98]);
            Builtin('INC',[v9]);
          end;
        end else
        if Matches(tmp103,Num(181),nil) then begin
          v98.V.Put(p35([]));
          p33([v98]);
          p33([v98]);
        end else
        if Matches(tmp103,Num(182),nil) then begin
          v98.V.Put(p35([]));
          v99.V.Put(ArcBinary('DIV',ArcBinary('+',v98,Num(5)),Num(4)));
          if ArcBinary('>',ArcBinary('+',v99,v9),v10).V.Truth then begin
            p33([v98]);
            p54([Num(64)]);
          end
          else begin
            H.Call('intRAM.CoreWR',[ArcBinary('+',v8,p30([])),v9]);
            v98.V.Put(p35([]));
            while ArcBinary('>',v99,Num(0)).V.Truth do begin
              ExCheckpoint;
              H.Call('intRAM.CoreWR',[v9,H.Call('intRAM.CoreRD',[v98])]);
              Builtin('INC',[v9]);
              Builtin('INC',[v98]);
              Builtin('DEC',[v99]);
            end;
          end;
        end else
        if Matches(tmp103,Num(183),nil) then begin
          v99.V.Put(p35([]));
          if ArcBinary('>',ArcBinary('+',v99,v9),v10).V.Truth then begin
            p33([v99]);
            p54([Num(64)]);
          end
          else begin
            H.Call('intRAM.CoreWR',[ArcBinary('+',v8,p30([])),v9]);
            v98.V.Put(p35([]));
            while ArcBinary('>',v99,Num(0)).V.Truth do begin
              ExCheckpoint;
              H.Call('intRAM.CoreWR',[v9,H.Call('intRAM.CoreRD',[v98])]);
              Builtin('INC',[v9]);
              Builtin('INC',[v98]);
              Builtin('DEC',[v99]);
            end;
          end;
        end else
        begin
          p63([]);
        end;
      end;
      p45([]);
    end;
    function p106(const A: array of ICell): ICell; { Crash }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#92#110#233#211#208#207#204#206#197#206#207#32#37#100#32#203#207#205#193#206#196#46#92#110),v15]);
      H.Call('intRAM.ShowStat',[]);
      p45([]);
      H.Call('Terminal.print',[TextValue(#75#114#111#110#111#115#32#80#52#46#49#32#113#117#105#116#101#100#46#92#110)]);
    end;
  begin
    Result:=nil;
    v1:=Num(2147483520);
    v2:=Num(31);
    v3:=Num(30);
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=Scalar('INTEGER');
    v12:=Scalar('BITSET');
    v13:=Scalar('BOOLEAN');
    v14:=Scalar('INTEGER');
    v15:=Scalar('INTEGER');
    v16:=ArcVector(Num(0),Num(7),Scalar('INTEGER'));
    v17:=Scalar('INTEGER');
    v18:=Scalar('ADDRESS');
    v19:=Scalar('ADDRESS');
    v20:=H.NewValue('FsPublic.File');
    v21:=H.NewValue('FsPublic.FileName');
    v76:=ArcVector(Num(0),Num(1023),Scalar('INTEGER'));
    v104:=H.NewValue('FsPublic.FileName');
    v105:=H.NewValue('FsPublic.File');
    H.Call('Resource.Final',[Callback(@p106)]);
    v21.V.Put(TextValue(#73#78#84#46#68#73#83#75));
    v104.V.Put(v21);
    H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v105,v104]),v104]);
    H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v105,Num(0),H.Call('intRAM.GetCode',[Num(0)]),Num(4096)]),v104]);
    H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v105]),v104]);
    v18.V.Put(p29([]));
    v15.V.Put(Num(0));
    v17.V.Put(Num(0));
    v13.V.Put(Bool(False));
    p97([]);
    if Entry='ShowRegs' then Exit(p22(Args));
    if Entry='t_reg' then Exit(p29(Args));
    if Entry='Next' then Exit(p30(Args));
    if Entry='Next2' then Exit(p31(Args));
    if Entry='Next4' then Exit(p32(Args));
    if Entry='push' then Exit(p33(Args));
    if Entry='pop' then Exit(p35(Args));
    if Entry='Empty' then Exit(p36(Args));
    if Entry='Mark' then Exit(p37(Args));
    if Entry='SaveAStack' then Exit(p41(Args));
    if Entry='RestoreAStack' then Exit(p43(Args));
    if Entry='SaveRegs' then Exit(p45(Args));
    if Entry='RestoreRegs' then Exit(p46(Args));
    if Entry='Transfer' then Exit(p47(Args));
    if Entry='Trap' then Exit(p51(Args));
    if Entry='Fuck' then Exit(p54(Args));
    if Entry='unpack' then Exit(p56(Args));
    if Entry='pack' then Exit(p59(Args));
    if Entry='Int2' then Exit(p63(Args));
    if Entry='IO' then Exit(p77(Args));
    if Entry='lxb' then Exit(p88(Args));
    if Entry='sxb' then Exit(p92(Args));
    if Entry='Interpreter' then Exit(p97(Args));
    if Entry='Crash' then Exit(p106(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['BIO.CD']);
  H.Require(['BIO.Close']);
  H.Require(['BIO.OpenOnDir']);
  H.Require(['BIO.bRead']);
  H.Require(['BIO.bWrite']);
  H.Require(['BIO.checkHALT']);
  H.Require(['FsPublic.File']);
  H.Require(['FsPublic.FileName']);
  H.Require(['KRONOS.SHL']);
  H.Require(['KRONOS.SHR']);
  H.Require(['Resource.Final']);
  H.Require(['Terminal.BusyRead']);
  H.Require(['Terminal.Pressed']);
  H.Require(['Terminal.Write']);
  H.Require(['Terminal.print']);
  H.Require(['int.CODE.pack.1547c8b91f']);
  H.Require(['int.CODE.t_reg.068db88f95']);
  H.Require(['int.CODE.unpack.8aa3aafd79']);
  H.Require(['intRAM.CoreRD']);
  H.Require(['intRAM.CoreWR']);
  H.Require(['intRAM.GetCode']);
  H.Require(['intRAM.ShowStat']);
  H.Require(['mCode.CmdLen']);
  H.Require(['mCode.VisCommand']);
  Result:=Main([]);
end;
end.
