unit gtekwsq;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { Gtek }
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
    v48: ICell;
    function p13(const A: array of ICell): ICell; { QIN }
    var
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v14:=A[0].V.Clone;
      Result:=H.Call('Gtek.CODE.QIN.e01f0ec0ae',A);
    end;
    function p15(const A: array of ICell): ICell; { QOUT }
    var
      v16: ICell;
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v16:=A[0].V.Clone;
      v17:=A[1].V.Clone;
      Result:=H.Call('Gtek.CODE.QOUT.577a97afab',A);
    end;
    function p18(const A: array of ICell): ICell; { SETM }
    var
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v19:=A[0].V.Clone;
      Result:=H.Call('Gtek.CODE.SETM.0b9ad13b44',A);
    end;
    function p20(const A: array of ICell): ICell; { GETM }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('Gtek.CODE.GETM.a66b56f450',A);
    end;
    function p21(const A: array of ICell): ICell; { TRANSFER }
    var
      v22: ICell;
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v22:=A[0];
      v23:=A[1];
      Result:=H.Call('Gtek.CODE.TRANSFER.ecb09ad4c6',A);
    end;
    function p24(const A: array of ICell): ICell; { Driver }
    var
      v25: ICell;
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v25:=Scalar('CHAR');
      v26:=Scalar('INTEGER');
      p18([ArcBinary('-',p20([]),AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      while True do begin
        ExCheckpoint;
        v25.V.Put(CastTo(Scalar('CHAR'),ArcBinary('*',CastTo(Scalar('BITSET'),p13([ArcBinary('+',v1,Num(1))])),AddRange(Scalar('BITSET'),Num(0),Num(6)))));
        v26.V.Put(ArcBinary('MOD',ArcBinary('+',v5,Num(1)),v3));
        if ArcBinary('#',v26,v6).V.Truth then begin
          v4.V.Item(v5.V.N).V.Put(v25);
          v5.V.Put(v26);
          H.Call('osKernel.send',[v7]);
        end;
        v11.V.Put(Num(0));
        p21([v9,v10]);
      end;
    end;
    function p27(const A: array of ICell): ICell; { Argus }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('>',v11,Num(0)).V.Truth then begin
        Builtin('DEC',[v11]);
        if ArcBinary('=',v11,Num(0)).V.Truth then begin
          v4.V.Item(v5.V.N).V.Put(Character(1));
          v5.V.Put(ArcBinary('MOD',ArcBinary('+',v5,Num(1)),v3));
          H.Call('osKernel.send',[v7]);
          Builtin('ASSERT',[ArcBinary('#',v5,v6)]);
        end;
      end;
    end;
    function p28(const A: array of ICell): ICell; { ReadChar1 }
    var
      v29: ICell;
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v29:=A[0].V.Clone;
      v30:=Scalar('CHAR');
      v31:=Scalar('BITSET');
      v31.V.Put(p20([]));
      p18([ArcBinary('-',v31,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      v11.V.Put(v29);
      H.Call('osKernel.wait',[v7]);
      v11.V.Put(Num(0));
      v30.V.Put(v4.V.Item(v6.V.N));
      v6.V.Put(ArcBinary('MOD',ArcBinary('+',v6,Num(1)),v3));
      p18([v31]);
      Exit(v30.V.Clone);
    end;
    function p32(const A: array of ICell): ICell; { sh }
    var
      v33: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v33:=A[0].V.Clone;
      if ArcBinary('<',v33,Character(32)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#98#99#92#110),v33]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#99#92#110),v33]);
      end;
    end;
    function p34(const A: array of ICell): ICell; { ReadChar }
    var
      v35: ICell;
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v35:=A[0].V.Clone;
      v36:=Scalar('CHAR');
      v36.V.Put(p28([v35]));
      Exit(v36.V.Clone);
    end;
    function p37(const A: array of ICell): ICell; { Put }
    var
      v38: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v38:=A[0].V.Clone;
      repeat
        ExCheckpoint;
      until ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),p13([ArcBinary('+',v1,Num(2))]))).V.Truth;
      p15([ArcBinary('+',v1,Num(3)),v38]);
    end;
    function p39(const A: array of ICell): ICell; { PutGet }
    var
      v40: ICell;
      v41: ICell;
      v42: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v40:=A[0].V.Clone;
      v41:=A[1].V.Clone;
      v42:=Scalar('CHAR');
      p37([v40]);
      v42.V.Put(p34([Num(50)]));
      if ArcBinary('=',v42,Character(1)).V.Truth then begin
        v41.V.Invoke([TextValue(#238#197#212#32#207#212#215#197#212#193#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('#',v42,v40).V.Truth then begin
        v41.V.Invoke([TextValue(#238#197#215#197#210#206#217#202#32#207#212#215#197#212#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p43(const A: array of ICell): ICell; { Clear? }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v44:=A[0].V.Clone;
      v45:=Scalar('CHAR');
      v46:=Scalar('INTEGER');
      v47:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      repeat
        ExCheckpoint;
        v45.V.Put(p34([Num(10)]));
      until ArcBinary('=',v45,Character(1)).V.Truth;
      if p39([TextValue(#86),v44]).V.Truth then begin
        Exit;
      end;
      p37([Character(13)]);
      v46.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        v45.V.Put(p34([Num(3000)]));
        if ArcBinary('=',v45,TextValue(#62)).V.Truth then begin
          Exit;
        end;
        if Bool(ArcBinary('=',v45,Character(13)).V.Truth or ArcBinary('=',v45,Character(10)).V.Truth).V.Truth then begin
          v47.V.Item(v46.V.N).V.Put(Character(0));
          if ArcBinary('>',v46,Num(0)).V.Truth then begin
            v44.V.Invoke([v47]);
            v46.V.Put(Num(0));
          end;
        end
        else
        if ArcBinary('=',v45,Character(1)).V.Truth then begin
          v44.V.Invoke([TextValue(#238#197#212#32#207#212#215#197#212#193#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
          Exit;
        end
        else
        if ArcBinary('<',v46,Builtin('HIGH',[v47])).V.Truth then begin
          v47.V.Item(v46.V.N).V.Put(v45);
          Builtin('INC',[v46]);
        end;
      end;
    end;
    function p49(const A: array of ICell): ICell; { WriteDig }
    var
      v50: ICell;
      v51: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v50:=A[0].V.Clone;
      v51:=Scalar('CHAR');
      v50.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v50),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
      if ArcBinary('>',v50,Num(9)).V.Truth then begin
        Builtin('INC',[v50,Num(7)]);
      end;
      v51.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v50,Builtin('ORD',[TextValue(#48)]))));
      Exit(p39([v51,v48]).V.Clone);
    end;
    function p52(const A: array of ICell): ICell; { WriteHex }
    var
      v53: ICell;
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v53:=A[0].V.Clone;
      v54:=Scalar('INTEGER');
      if p49([Num(0)]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      v54.V.Put(Num(0));
      repeat
        ExCheckpoint;
        Builtin('INC',[v54]);
        v53.V.Put(ArcBinary('<<',v53,Num(4)));
      until Bool(ArcBinary('=',v54,Num(9)).V.Truth or ArcBinary('#',ArcBinary('*',CastTo(Scalar('BITSET'),v53),AddRange(Scalar('BITSET'),Num(0),Num(3))),Scalar('BITSET')).V.Truth).V.Truth;
      while ArcBinary('<',v54,Num(9)).V.Truth do begin
        ExCheckpoint;
        if p49([v53]).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        Builtin('INC',[v54]);
        v53.V.Put(ArcBinary('<<',v53,Num(4)));
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p55(const A: array of ICell): ICell; { PutByte }
    var
      v56: ICell;
      v57: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v56:=A[0].V.Clone;
      v57:=Scalar('INTEGER');
      v57.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v56,Num(4))),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
      if ArcBinary('>',v57,Num(9)).V.Truth then begin
        Builtin('INC',[v57,Num(7)]);
      end;
      p37([CastTo(Scalar('CHAR'),ArcBinary('+',v57,Builtin('ORD',[TextValue(#48)])))]);
      v57.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v56),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
      if ArcBinary('>',v57,Num(9)).V.Truth then begin
        Builtin('INC',[v57,Num(7)]);
      end;
      p37([CastTo(Scalar('CHAR'),ArcBinary('+',v57,Builtin('ORD',[TextValue(#48)])))]);
    end;
    function p58(const A: array of ICell): ICell; { Line }
    var
      v59: ICell;
      v60: ICell;
      v61: ICell;
      v62: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v59:=A[0].V.Clone;
      v60:=Scalar('INTEGER');
      v61:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v62:=Scalar('CHAR');
      v60.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        v62.V.Put(p34([Num(25)]));
        if Bool(Bool(ArcBinary('=',v62,Character(1)).V.Truth or ArcBinary('=',v62,Character(13)).V.Truth).V.Truth or ArcBinary('=',v62,Character(10)).V.Truth).V.Truth then begin
          Break;
        end;
        if ArcBinary('<',v60,Builtin('HIGH',[v61])).V.Truth then begin
          v61.V.Item(v60.V.N).V.Put(v62);
          Builtin('INC',[v60]);
        end;
      end;
      v61.V.Item(v60.V.N).V.Put(Character(0));
      v59.V.Invoke([v61]);
      if ArcBinary('=',v62,Character(1)).V.Truth then begin
        Exit;
      end;
      repeat
        ExCheckpoint;
        v62.V.Put(p34([Num(25)]));
      until Bool(ArcBinary('=',v62,Character(1)).V.Truth or ArcBinary('=',v62,TextValue(#62)).V.Truth).V.Truth;
    end;
    function p63(const A: array of ICell): ICell; { Skip }
    var
      v64: ICell;
      v65: ICell;
      v66: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v64:=A[0].V.Clone;
      v65:=A[1].V.Clone;
      v66:=Scalar('CHAR');
      v66.V.Put(p34([Num(50)]));
      if ArcBinary('=',v66,TextValue(#42)).V.Truth then begin
        p58([v65]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('=',v66,Character(1)).V.Truth then begin
        v65.V.Invoke([TextValue(#238#197#212#32#207#212#215#197#212#193#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('#',v66,v64).V.Truth then begin
        v65.V.Invoke([TextValue(#238#197#215#197#210#206#217#202#32#207#212#215#197#212#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p67(const A: array of ICell): ICell; { Check }
    var
      v68: ICell;
      v69: ICell;
      v70: ICell;
      v71: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v68:=A[0].V.Clone;
      v69:=A[1].V.Clone;
      v70:=Scalar('INTEGER');
      v71:=Scalar('CHAR');
      v70.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v68,Num(4))),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
      if ArcBinary('>',v70,Num(9)).V.Truth then begin
        Builtin('INC',[v70,Num(7)]);
      end;
      v71.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v70,Builtin('ORD',[TextValue(#48)]))));
      if p63([v71,v69]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      v70.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v68),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
      if ArcBinary('>',v70,Num(9)).V.Truth then begin
        Builtin('INC',[v70,Num(7)]);
      end;
      v71.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v70,Builtin('ORD',[TextValue(#48)]))));
      Exit(p63([v71,v69]).V.Clone);
    end;
    function p72(const A: array of ICell): ICell; { Write }
    var
      v73: ICell;
      v74: ICell;
      v75: ICell;
      v76: ICell;
      v77: ICell;
      v78: ICell;
      tmp79: Integer;
      tmp80: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v73:=A[0].V.Clone;
      v74:=A[1].V.Clone;
      v75:=A[2].V.Clone;
      v76:=A[3].V.Clone;
      v77:=Scalar('INTEGER');
      v78:=Scalar('CHAR');
      v48.V.Put(v76);
      repeat
        ExCheckpoint;
        v78.V.Put(p34([Num(10)]));
      until ArcBinary('=',v78,Character(1)).V.Truth;
      if Bool(Bool(p39([TextValue(#80),v76]).V.Truth or p52([v73]).V.Truth).V.Truth or p39([TextValue(#45),v76]).V.Truth).V.Truth then begin
        Exit;
      end;
      v77.V.Put(v73);
      tmp79 := v74.V.N;
      tmp80 := Num(1).V.N;
      while InLoop(v77,tmp79,tmp80) do begin
        ExCheckpoint;
        if ArcBinary('=',v77,v73).V.Truth then begin
          p55([v75.V.Invoke([v77])]);
        end;
        if ArcBinary('#',v77,v74).V.Truth then begin
          p55([v75.V.Invoke([ArcBinary('+',v77,Num(1))])]);
        end;
        if p67([v75.V.Invoke([v77]),v76]).V.Truth then begin
          Exit;
        end;
        Advance(v77,tmp80);
      end;
      repeat
        ExCheckpoint;
        v78.V.Put(p34([Num(50)]));
      until Bool(ArcBinary('#',v78,Character(10)).V.Truth and ArcBinary('#',v78,Character(13)).V.Truth).V.Truth;
      if ArcBinary('=',v78,TextValue(#42)).V.Truth then begin
        p58([v76]);
      end
      else begin
        if p39([TextValue(#36),v76]).V.Truth then begin
          Exit;
        end;
      end;
      repeat
        ExCheckpoint;
        v78.V.Put(p34([Num(50)]));
      until Bool(ArcBinary('=',v78,Character(1)).V.Truth or ArcBinary('=',v78,TextValue(#62)).V.Truth).V.Truth;
    end;
    function p81(const A: array of ICell): ICell; { GetDig }
    var
      v82: ICell;
      v83: ICell;
      v84: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v82:=A[0];
      v83:=A[1].V.Clone;
      v84:=Scalar('CHAR');
      v84.V.Put(p34([Num(25)]));
      if Bool(ArcBinary('>=',v84,TextValue(#48)).V.Truth and ArcBinary('<=',v84,TextValue(#57)).V.Truth).V.Truth then begin
        v82.V.Put(ArcBinary('-',Builtin('ORD',[v84]),Builtin('ORD',[TextValue(#48)])));
        Exit(Bool(False).V.Clone);
      end;
      if Bool(ArcBinary('>=',v84,TextValue(#65)).V.Truth and ArcBinary('<=',v84,TextValue(#70)).V.Truth).V.Truth then begin
        v82.V.Put(ArcBinary('+',ArcBinary('-',Builtin('ORD',[v84]),Builtin('ORD',[TextValue(#65)])),Num(10)));
        Exit(Bool(False).V.Clone);
      end;
      if ArcBinary('=',v84,Character(1)).V.Truth then begin
        v83.V.Invoke([TextValue(#238#197#212#32#207#212#215#197#212#193#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('=',v84,TextValue(#42)).V.Truth then begin
        p58([v83]);
        Exit(Bool(True).V.Clone);
      end;
      v83.V.Invoke([TextValue(#238#197#215#197#210#206#217#202#32#207#212#215#197#212#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
      Exit(Bool(True).V.Clone);
    end;
    function p85(const A: array of ICell): ICell; { Read }
    var
      v86: ICell;
      v87: ICell;
      v88: ICell;
      v89: ICell;
      v90: ICell;
      v91: ICell;
      v92: ICell;
      v93: ICell;
      tmp94: Integer;
      tmp95: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v86:=A[0].V.Clone;
      v87:=A[1].V.Clone;
      v88:=A[2].V.Clone;
      v89:=A[3].V.Clone;
      v90:=Scalar('CHAR');
      v91:=Scalar('INTEGER');
      v92:=Scalar('INTEGER');
      v93:=Scalar('INTEGER');
      repeat
        ExCheckpoint;
        v90.V.Put(p34([Num(10)]));
      until ArcBinary('=',v90,Character(1)).V.Truth;
      if Bool(p39([TextValue(#82),v89]).V.Truth or p52([v86]).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(p39([TextValue(#44),v89]).V.Truth or p52([v87]).V.Truth).V.Truth then begin
        Exit;
      end;
      if p39([Character(13),v89]).V.Truth then begin
        Exit;
      end;
      v93.V.Put(v86);
      tmp94 := v87.V.N;
      tmp95 := Num(1).V.N;
      while InLoop(v93,tmp94,tmp95) do begin
        ExCheckpoint;
        if Bool(p81([v91,v89]).V.Truth or p81([v92,v89]).V.Truth).V.Truth then begin
          Exit;
        end;
        v88.V.Invoke([v93,ArcBinary('+',ArcBinary('*',v91,Num(16)),v92)]);
        Advance(v93,tmp95);
      end;
      repeat
        ExCheckpoint;
        v90.V.Put(p34([Num(50)]));
      until Bool(ArcBinary('=',v90,Character(1)).V.Truth or ArcBinary('=',v90,TextValue(#62)).V.Truth).V.Truth;
    end;
    function p96(const A: array of ICell): ICell; { SetType }
    var
      v97: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v97:=A[0].V.Clone;
    end;
    function p98(const A: array of ICell): ICell; { IllegalType }
    var
      v99: ICell;
      tmp100: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v99:=A[0].V.Clone;
      tmp100 := v99.V.Clone;
      if Matches(tmp100,TextValue(#65),nil) or Matches(tmp100,TextValue(#71),nil) or Matches(tmp100,TextValue(#76),nil) or Matches(tmp100,TextValue(#80),nil) or Matches(tmp100,TextValue(#82),nil) or Matches(tmp100,TextValue(#66),nil) or Matches(tmp100,TextValue(#72),nil) or Matches(tmp100,TextValue(#77),nil) or Matches(tmp100,TextValue(#81),nil) or Matches(tmp100,TextValue(#83),nil) or Matches(tmp100,TextValue(#67),nil) or Matches(tmp100,TextValue(#73),nil) or Matches(tmp100,TextValue(#78),nil) or Matches(tmp100,TextValue(#88),nil) or Matches(tmp100,TextValue(#84),nil) or Matches(tmp100,TextValue(#68),nil) or Matches(tmp100,TextValue(#74),nil) or Matches(tmp100,TextValue(#79),nil) or Matches(tmp100,TextValue(#89),nil) or Matches(tmp100,TextValue(#85),nil) or Matches(tmp100,TextValue(#69),nil) or Matches(tmp100,TextValue(#75),nil) or Matches(tmp100,TextValue(#48),nil) or Matches(tmp100,TextValue(#51),nil) or Matches(tmp100,TextValue(#86),nil) or Matches(tmp100,TextValue(#49),nil) or Matches(tmp100,TextValue(#56),nil) or Matches(tmp100,TextValue(#57),nil) or Matches(tmp100,TextValue(#87),nil) or Matches(tmp100,TextValue(#70),nil) or Matches(tmp100,TextValue(#50),nil) or Matches(tmp100,TextValue(#90),nil) or Matches(tmp100,TextValue(#55),nil) then begin
        Exit(Bool(False).V.Clone);
      end else
      begin
        Exit(Bool(True).V.Clone);
      end;
    end;
    function p101(const A: array of ICell): ICell; { Init }
    var
      v102: ICell;
      v103: ICell;
      v104: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v102:=A[0].V.Clone;
      v103:=Scalar('CHAR');
      v104:=Scalar('ADDRESS');
      if p98([v102]).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if ArcUnary('NOT',v12).V.Truth then begin
        v12.V.Put(Bool(True));
        H.Call('osKernel.new_process',[Callback(@p24),Builtin('ADR',[v8]),Builtin('SIZE',[v8]),v9]);
        v104.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('*',v2,Num(2))));
        StoreValue(v104.V.Deref,v9);
        Builtin('INC',[v104]);
        StoreValue(v104.V.Deref,Builtin('ADR',[v10]));
        H.Call('osKernel.ini_signal',[v7,Scalar('BITSET'),Num(0)]);
        v5.V.Put(Num(0));
        v6.V.Put(Num(0));
        v11.V.Put(Num(0));
        if ArcBinary('#',H.Call('osKernel.insert_action',[Callback(@p27)]),Num(0)).V.Truth then begin
          H.Call('Gtek.Stop',[]);
          Builtin('HALT',[Num(1)]);
        end;
        p15([v1,Num(64)]);
      end;
      repeat
        ExCheckpoint;
        repeat
          ExCheckpoint;
          repeat
            ExCheckpoint;
            repeat
              ExCheckpoint;
              v103.V.Put(p34([Num(25)]));
              if ArcBinary('=',v103,Character(1)).V.Truth then begin
                H.Call('Terminal.print',[TextValue(#73#110#105#116#32#71#116#101#107#46#46#46#92#110)]);
                p37([TextValue(#32)]);
              end;
            until ArcBinary('=',v103,TextValue(#62)).V.Truth;
            p37([TextValue(#77)]);
            v103.V.Put(p34([Num(25)]));
          until ArcBinary('=',v103,TextValue(#77)).V.Truth;
          p37([Character(13)]);
          repeat
            ExCheckpoint;
            v103.V.Put(p34([Num(25)]));
          until Bool(ArcBinary('=',v103,Character(1)).V.Truth or ArcBinary('=',v103,TextValue(#62)).V.Truth).V.Truth;
        until ArcBinary('=',v103,TextValue(#62)).V.Truth;
        p37([v102]);
        v103.V.Put(p34([Num(25)]));
      until ArcBinary('=',v103,v102).V.Truth;
      repeat
        ExCheckpoint;
        v103.V.Put(p34([Num(50)]));
      until Bool(ArcBinary('=',v103,Character(1)).V.Truth or ArcBinary('=',v103,TextValue(#62)).V.Truth).V.Truth;
      Exit(Bool(True).V.Clone);
    end;
    function p105(const A: array of ICell): ICell; { Stop }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v12.V.Truth then begin
        v12.V.Put(Bool(False));
        p15([v1,Num(0)]);
        H.Call('osKernel.remove_action',[Callback(@p27)]);
      end;
    end;
  begin
    Result:=nil;
    v1:=ArcBinary('DIV',Num(65352),Num(2));
    v2:=ArcBinary('DIV',Num(200),Num(4));
    v3:=Num(1024);
    v4:=ArcVector(Num(0),ArcBinary('-',v3,Num(1)),Scalar('CHAR'));
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=H.NewValue('osKernel.signal_rec');
    v8:=ArcVector(Num(0),Num(199),Scalar('INTEGER'));
    v9:=H.NewValue('osKernel.PROCESS');
    v10:=H.NewValue('osKernel.PROCESS');
    v11:=Scalar('INTEGER');
    v12:=Scalar('BOOLEAN');
    v48:=H.NewValue('Gtek.ErrProc');
    v12.V.Put(Bool(False));
    if ArcBinary('=',H.Call('osKernel.final',[H.Call('osKernel.self',[]),Callback(@p105)]),Num(0)).V.Truth then begin
    end;
    if Entry='QIN' then Exit(p13(Args));
    if Entry='QOUT' then Exit(p15(Args));
    if Entry='SETM' then Exit(p18(Args));
    if Entry='GETM' then Exit(p20(Args));
    if Entry='TRANSFER' then Exit(p21(Args));
    if Entry='Driver' then Exit(p24(Args));
    if Entry='Argus' then Exit(p27(Args));
    if Entry='ReadChar1' then Exit(p28(Args));
    if Entry='sh' then Exit(p32(Args));
    if Entry='ReadChar' then Exit(p34(Args));
    if Entry='Put' then Exit(p37(Args));
    if Entry='PutGet' then Exit(p39(Args));
    if Entry='Clear?' then Exit(p43(Args));
    if Entry='WriteDig' then Exit(p49(Args));
    if Entry='WriteHex' then Exit(p52(Args));
    if Entry='PutByte' then Exit(p55(Args));
    if Entry='Line' then Exit(p58(Args));
    if Entry='Skip' then Exit(p63(Args));
    if Entry='Check' then Exit(p67(Args));
    if Entry='Write' then Exit(p72(Args));
    if Entry='GetDig' then Exit(p81(Args));
    if Entry='Read' then Exit(p85(Args));
    if Entry='SetType' then Exit(p96(Args));
    if Entry='IllegalType' then Exit(p98(Args));
    if Entry='Init' then Exit(p101(Args));
    if Entry='Stop' then Exit(p105(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Gtek.CODE.GETM.a66b56f450']);
  H.Require(['Gtek.CODE.QIN.e01f0ec0ae']);
  H.Require(['Gtek.CODE.QOUT.577a97afab']);
  H.Require(['Gtek.CODE.SETM.0b9ad13b44']);
  H.Require(['Gtek.CODE.TRANSFER.ecb09ad4c6']);
  H.Require(['Gtek.ErrProc']);
  H.Require(['Gtek.GetProc']);
  H.Require(['Gtek.SetProc']);
  H.Require(['Gtek.Stop']);
  H.Require(['Terminal.print']);
  H.Require(['osKernel.PROCESS']);
  H.Require(['osKernel.final']);
  H.Require(['osKernel.ini_signal']);
  H.Require(['osKernel.insert_action']);
  H.Require(['osKernel.new_process']);
  H.Require(['osKernel.remove_action']);
  H.Require(['osKernel.self']);
  H.Require(['osKernel.send']);
  H.Require(['osKernel.signal_rec']);
  H.Require(['osKernel.wait']);
  Result:=Main([]);
end;
end.
