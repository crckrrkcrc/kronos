unit Gtek;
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
    v25: ICell;
    function p2(const A: array of ICell): ICell; { ReadChar }
    var
      v3: ICell;
      v4: ICell;
      v5: ICell;
      v6: ICell;
      v7: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v3:=A[0].V.Clone;
      v4:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
      v5:=Scalar('INTEGER');
      v6:=Scalar('INTEGER');
      v7:=Scalar('INTEGER');
      v5.V.Put(Num(0));
      v6.V.Put(Num(1));
      v3.V.Put(ArcBinary('+',H.Call('Time.sys_time',[H.Lookup('Time.tick')]),v3));
      while True do begin
        ExCheckpoint;
        H.Call('SIOmBUS.read',[v4,v5,v6]);
        if ArcBinary('=',v6,Num(0)).V.Truth then begin
          Exit(v4.V.Item(Num(0).V.N).V.Clone);
        end;
        if ArcBinary('>=',H.Call('Time.sys_time',[H.Lookup('Time.tick')]),v3).V.Truth then begin
          Exit(Character(1).V.Clone);
        end;
      end;
    end;
    function p8(const A: array of ICell): ICell; { Put }
    var
      v9: ICell;
      v10: ICell;
      v11: ICell;
      v12: ICell;
      v13: ICell;
      tmp14: Integer;
      tmp15: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v9:=A[0].V.Clone;
      v10:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
      v11:=Scalar('INTEGER');
      v12:=Scalar('INTEGER');
      v13:=Scalar('INTEGER');
      v11.V.Put(Num(0));
      v12.V.Put(Num(1));
      v10.V.Item(Num(0).V.N).V.Put(v9);
      while True do begin
        ExCheckpoint;
        H.Call('SIOmBUS.write',[v10,v11,v12]);
        if ArcBinary('=',v12,Num(0)).V.Truth then begin
          Exit;
        end;
        v13.V.Put(Num(0));
        tmp14 := Num(4000).V.N;
        tmp15 := Num(1).V.N;
        while InLoop(v13,tmp14,tmp15) do begin
          ExCheckpoint;
          Advance(v13,tmp15);
        end;
      end;
    end;
    function p16(const A: array of ICell): ICell; { PutGet }
    var
      v17: ICell;
      v18: ICell;
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v17:=A[0].V.Clone;
      v18:=A[1].V.Clone;
      v19:=Scalar('CHAR');
      p8([v17]);
      v19.V.Put(p2([Num(50)]));
      if ArcBinary('=',v19,Character(1)).V.Truth then begin
        v18.V.Invoke([TextValue(#238#197#212#32#207#212#215#197#212#193#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('#',v19,v17).V.Truth then begin
        v18.V.Invoke([TextValue(#238#197#215#197#210#206#217#202#32#207#212#215#197#212#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p20(const A: array of ICell): ICell; { Clear? }
    var
      v21: ICell;
      v22: ICell;
      v23: ICell;
      v24: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v21:=A[0].V.Clone;
      v22:=Scalar('CHAR');
      v23:=Scalar('INTEGER');
      v24:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      repeat
        ExCheckpoint;
        v22.V.Put(p2([Num(10)]));
      until ArcBinary('=',v22,Character(1)).V.Truth;
      if p16([TextValue(#86),v21]).V.Truth then begin
        Exit;
      end;
      p8([Character(13)]);
      v23.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        v22.V.Put(p2([Num(3000)]));
        if ArcBinary('=',v22,TextValue(#62)).V.Truth then begin
          Exit;
        end;
        if Bool(ArcBinary('=',v22,Character(13)).V.Truth or ArcBinary('=',v22,Character(10)).V.Truth).V.Truth then begin
          v24.V.Item(v23.V.N).V.Put(Character(0));
          if ArcBinary('>',v23,Num(0)).V.Truth then begin
            v21.V.Invoke([v24]);
            v23.V.Put(Num(0));
          end;
        end
        else
        if ArcBinary('=',v22,Character(1)).V.Truth then begin
          v21.V.Invoke([TextValue(#238#197#212#32#207#212#215#197#212#193#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
          Exit;
        end
        else
        if ArcBinary('<',v23,Builtin('HIGH',[v24])).V.Truth then begin
          v24.V.Item(v23.V.N).V.Put(v22);
          Builtin('INC',[v23]);
        end;
      end;
    end;
    function p26(const A: array of ICell): ICell; { WriteDig }
    var
      v27: ICell;
      v28: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v27:=A[0].V.Clone;
      v28:=Scalar('CHAR');
      v27.V.Put(ArcBinary('MOD',v27,Num(16)));
      if ArcBinary('>',v27,Num(9)).V.Truth then begin
        Builtin('INC',[v27,Num(7)]);
      end;
      v28.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v27,Builtin('ORD',[TextValue(#48)]))));
      Exit(p16([v28,v25]).V.Clone);
    end;
    function p29(const A: array of ICell): ICell; { WriteHex }
    var
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v30:=A[0].V.Clone;
      v31:=Scalar('INTEGER');
      if p26([Num(0)]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      v31.V.Put(Num(0));
      repeat
        ExCheckpoint;
        Builtin('INC',[v31]);
        v30.V.Put(ArcBinary('<<',v30,Num(4)));
      until Bool(ArcBinary('=',v31,Num(9)).V.Truth or ArcBinary('#',ArcBinary('MOD',v30,Num(16)),Num(0)).V.Truth).V.Truth;
      while ArcBinary('<',v31,Num(9)).V.Truth do begin
        ExCheckpoint;
        if p26([ArcBinary('MOD',v30,Num(16))]).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        Builtin('INC',[v31]);
        v30.V.Put(ArcBinary('<<',v30,Num(4)));
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p32(const A: array of ICell): ICell; { PutByte }
    var
      v33: ICell;
      v34: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v33:=A[0].V.Clone;
      v34:=Scalar('INTEGER');
      v34.V.Put(ArcBinary('MOD',ArcBinary('DIV',v33,Num(16)),Num(16)));
      if ArcBinary('>',v34,Num(9)).V.Truth then begin
        Builtin('INC',[v34,Num(7)]);
      end;
      p8([CastTo(Scalar('CHAR'),ArcBinary('+',v34,Builtin('ORD',[TextValue(#48)])))]);
      v34.V.Put(ArcBinary('MOD',v33,Num(16)));
      if ArcBinary('>',v34,Num(9)).V.Truth then begin
        Builtin('INC',[v34,Num(7)]);
      end;
      p8([CastTo(Scalar('CHAR'),ArcBinary('+',v34,Builtin('ORD',[TextValue(#48)])))]);
    end;
    function p35(const A: array of ICell): ICell; { Line }
    var
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v36:=A[0].V.Clone;
      v37:=Scalar('INTEGER');
      v38:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v39:=Scalar('CHAR');
      v37.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        v39.V.Put(p2([Num(25)]));
        if Bool(Bool(ArcBinary('=',v39,Character(1)).V.Truth or ArcBinary('=',v39,Character(13)).V.Truth).V.Truth or ArcBinary('=',v39,Character(10)).V.Truth).V.Truth then begin
          Break;
        end;
        if ArcBinary('<',v37,Builtin('HIGH',[v38])).V.Truth then begin
          v38.V.Item(v37.V.N).V.Put(v39);
          Builtin('INC',[v37]);
        end;
      end;
      v38.V.Item(v37.V.N).V.Put(Character(0));
      v36.V.Invoke([v38]);
      if ArcBinary('=',v39,Character(1)).V.Truth then begin
        Exit;
      end;
      repeat
        ExCheckpoint;
        v39.V.Put(p2([Num(25)]));
      until Bool(ArcBinary('=',v39,Character(1)).V.Truth or ArcBinary('=',v39,TextValue(#62)).V.Truth).V.Truth;
    end;
    function p40(const A: array of ICell): ICell; { Skip }
    var
      v41: ICell;
      v42: ICell;
      v43: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v41:=A[0].V.Clone;
      v42:=A[1].V.Clone;
      v43:=Scalar('CHAR');
      v43.V.Put(p2([Num(50)]));
      if ArcBinary('=',v43,TextValue(#42)).V.Truth then begin
        p35([v42]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('=',v43,Character(1)).V.Truth then begin
        v42.V.Invoke([TextValue(#238#197#212#32#207#212#215#197#212#193#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('#',v43,v41).V.Truth then begin
        v42.V.Invoke([TextValue(#238#197#215#197#210#206#217#202#32#207#212#215#197#212#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p44(const A: array of ICell): ICell; { Check }
    var
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v45:=A[0].V.Clone;
      v46:=A[1].V.Clone;
      v47:=Scalar('INTEGER');
      v48:=Scalar('CHAR');
      v47.V.Put(ArcBinary('MOD',ArcBinary('DIV',v45,Num(16)),Num(16)));
      if ArcBinary('>',v47,Num(9)).V.Truth then begin
        Builtin('INC',[v47,Num(7)]);
      end;
      v48.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v47,Builtin('ORD',[TextValue(#48)]))));
      if p40([v48,v46]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      v47.V.Put(ArcBinary('MOD',v45,Num(16)));
      if ArcBinary('>',v47,Num(9)).V.Truth then begin
        Builtin('INC',[v47,Num(7)]);
      end;
      v48.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v47,Builtin('ORD',[TextValue(#48)]))));
      Exit(p40([v48,v46]).V.Clone);
    end;
    function p49(const A: array of ICell): ICell; { Write }
    var
      v50: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      tmp56: Integer;
      tmp57: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v50:=A[0].V.Clone;
      v51:=A[1].V.Clone;
      v52:=A[2].V.Clone;
      v53:=A[3].V.Clone;
      v54:=Scalar('INTEGER');
      v55:=Scalar('CHAR');
      v25.V.Put(v53);
      repeat
        ExCheckpoint;
        v55.V.Put(p2([Num(10)]));
      until ArcBinary('=',v55,Character(1)).V.Truth;
      if Bool(Bool(p16([TextValue(#80),v53]).V.Truth or p29([v50]).V.Truth).V.Truth or p16([TextValue(#45),v53]).V.Truth).V.Truth then begin
        Exit;
      end;
      v54.V.Put(v50);
      tmp56 := v51.V.N;
      tmp57 := Num(1).V.N;
      while InLoop(v54,tmp56,tmp57) do begin
        ExCheckpoint;
        if ArcBinary('=',v54,v50).V.Truth then begin
          p32([v52.V.Invoke([v54])]);
        end;
        if ArcBinary('#',v54,v51).V.Truth then begin
          p32([v52.V.Invoke([ArcBinary('+',v54,Num(1))])]);
        end;
        if Bool(ArcBinary('>',v54,v50).V.Truth and p44([v52.V.Invoke([ArcBinary('-',v54,Num(1))]),v53]).V.Truth).V.Truth then begin
          Exit;
        end;
        if Bool(ArcBinary('=',v54,v51).V.Truth and p44([v52.V.Invoke([v54]),v53]).V.Truth).V.Truth then begin
          Exit;
        end;
        Advance(v54,tmp57);
      end;
      repeat
        ExCheckpoint;
        v55.V.Put(p2([Num(50)]));
      until Bool(ArcBinary('#',v55,Character(10)).V.Truth and ArcBinary('#',v55,Character(13)).V.Truth).V.Truth;
      if ArcBinary('=',v55,TextValue(#42)).V.Truth then begin
        p35([v53]);
      end
      else begin
        if p16([TextValue(#36),v53]).V.Truth then begin
          Exit;
        end;
      end;
      repeat
        ExCheckpoint;
        v55.V.Put(p2([Num(50)]));
      until Bool(ArcBinary('=',v55,Character(1)).V.Truth or ArcBinary('=',v55,TextValue(#62)).V.Truth).V.Truth;
    end;
    function p58(const A: array of ICell): ICell; { GetDig }
    var
      v59: ICell;
      v60: ICell;
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v59:=A[0];
      v60:=A[1].V.Clone;
      v61:=Scalar('CHAR');
      v61.V.Put(p2([Num(25)]));
      if Bool(ArcBinary('>=',v61,TextValue(#48)).V.Truth and ArcBinary('<=',v61,TextValue(#57)).V.Truth).V.Truth then begin
        v59.V.Put(ArcBinary('-',Builtin('ORD',[v61]),Builtin('ORD',[TextValue(#48)])));
        Exit(Bool(False).V.Clone);
      end;
      if Bool(ArcBinary('>=',v61,TextValue(#65)).V.Truth and ArcBinary('<=',v61,TextValue(#70)).V.Truth).V.Truth then begin
        v59.V.Put(ArcBinary('+',ArcBinary('-',Builtin('ORD',[v61]),Builtin('ORD',[TextValue(#65)])),Num(10)));
        Exit(Bool(False).V.Clone);
      end;
      if ArcBinary('=',v61,Character(1)).V.Truth then begin
        v60.V.Invoke([TextValue(#238#197#212#32#207#212#215#197#212#193#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('=',v61,TextValue(#42)).V.Truth then begin
        p35([v60]);
        Exit(Bool(True).V.Clone);
      end;
      v60.V.Invoke([TextValue(#238#197#215#197#210#206#217#202#32#207#212#215#197#212#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
      Exit(Bool(True).V.Clone);
    end;
    function p62(const A: array of ICell): ICell; { Read }
    var
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
      tmp71: Integer;
      tmp72: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v63:=A[0].V.Clone;
      v64:=A[1].V.Clone;
      v65:=A[2].V.Clone;
      v66:=A[3].V.Clone;
      v67:=Scalar('CHAR');
      v68:=Scalar('INTEGER');
      v69:=Scalar('INTEGER');
      v70:=Scalar('INTEGER');
      repeat
        ExCheckpoint;
        v67.V.Put(p2([Num(10)]));
      until ArcBinary('=',v67,Character(1)).V.Truth;
      if Bool(p16([TextValue(#82),v66]).V.Truth or p29([v63]).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(p16([TextValue(#44),v66]).V.Truth or p29([v64]).V.Truth).V.Truth then begin
        Exit;
      end;
      if p16([Character(13),v66]).V.Truth then begin
        Exit;
      end;
      v70.V.Put(v63);
      tmp71 := v64.V.N;
      tmp72 := Num(1).V.N;
      while InLoop(v70,tmp71,tmp72) do begin
        ExCheckpoint;
        if Bool(p58([v68,v66]).V.Truth or p58([v69,v66]).V.Truth).V.Truth then begin
          Exit;
        end;
        v65.V.Invoke([v70,ArcBinary('+',ArcBinary('*',v68,Num(16)),v69)]);
        Advance(v70,tmp72);
      end;
      repeat
        ExCheckpoint;
        v67.V.Put(p2([Num(50)]));
      until Bool(ArcBinary('=',v67,Character(1)).V.Truth or ArcBinary('=',v67,TextValue(#62)).V.Truth).V.Truth;
    end;
    function p73(const A: array of ICell): ICell; { SetType }
    var
      v74: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v74:=A[0].V.Clone;
    end;
    function p75(const A: array of ICell): ICell; { IllegalType }
    var
      v76: ICell;
      tmp77: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v76:=A[0].V.Clone;
      tmp77 := v76.V.Clone;
      if Matches(tmp77,TextValue(#65),nil) or Matches(tmp77,TextValue(#71),nil) or Matches(tmp77,TextValue(#76),nil) or Matches(tmp77,TextValue(#80),nil) or Matches(tmp77,TextValue(#82),nil) or Matches(tmp77,TextValue(#66),nil) or Matches(tmp77,TextValue(#72),nil) or Matches(tmp77,TextValue(#77),nil) or Matches(tmp77,TextValue(#81),nil) or Matches(tmp77,TextValue(#83),nil) or Matches(tmp77,TextValue(#67),nil) or Matches(tmp77,TextValue(#73),nil) or Matches(tmp77,TextValue(#78),nil) or Matches(tmp77,TextValue(#88),nil) or Matches(tmp77,TextValue(#84),nil) or Matches(tmp77,TextValue(#68),nil) or Matches(tmp77,TextValue(#74),nil) or Matches(tmp77,TextValue(#79),nil) or Matches(tmp77,TextValue(#89),nil) or Matches(tmp77,TextValue(#85),nil) or Matches(tmp77,TextValue(#69),nil) or Matches(tmp77,TextValue(#75),nil) or Matches(tmp77,TextValue(#48),nil) or Matches(tmp77,TextValue(#51),nil) or Matches(tmp77,TextValue(#86),nil) or Matches(tmp77,TextValue(#49),nil) or Matches(tmp77,TextValue(#56),nil) or Matches(tmp77,TextValue(#57),nil) or Matches(tmp77,TextValue(#87),nil) or Matches(tmp77,TextValue(#70),nil) or Matches(tmp77,TextValue(#50),nil) or Matches(tmp77,TextValue(#90),nil) or Matches(tmp77,TextValue(#55),nil) then begin
        Exit(Bool(False).V.Clone);
      end else
      begin
        Exit(Bool(True).V.Clone);
      end;
    end;
    function p78(const A: array of ICell): ICell; { Init }
    var
      v79: ICell;
      v80: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v79:=A[0].V.Clone;
      v80:=Scalar('CHAR');
      if p75([v79]).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if ArcUnary('NOT',v1).V.Truth then begin
        v1.V.Put(Bool(True));
        H.Call('SIOmBUS.init',[Num(2)]);
      end;
      repeat
        ExCheckpoint;
        repeat
          ExCheckpoint;
          repeat
            ExCheckpoint;
            repeat
              ExCheckpoint;
              v80.V.Put(p2([Num(25)]));
              if ArcBinary('=',v80,Character(1)).V.Truth then begin
                p8([TextValue(#32)]);
              end;
            until ArcBinary('=',v80,TextValue(#62)).V.Truth;
            p8([TextValue(#77)]);
            v80.V.Put(p2([Num(25)]));
          until ArcBinary('=',v80,TextValue(#77)).V.Truth;
          p8([Character(13)]);
          repeat
            ExCheckpoint;
            v80.V.Put(p2([Num(25)]));
          until Bool(ArcBinary('=',v80,Character(1)).V.Truth or ArcBinary('=',v80,TextValue(#62)).V.Truth).V.Truth;
        until ArcBinary('=',v80,TextValue(#62)).V.Truth;
        p8([v79]);
        v80.V.Put(p2([Num(25)]));
      until ArcBinary('=',v80,v79).V.Truth;
      repeat
        ExCheckpoint;
        v80.V.Put(p2([Num(50)]));
      until Bool(ArcBinary('=',v80,Character(1)).V.Truth or ArcBinary('=',v80,TextValue(#62)).V.Truth).V.Truth;
      Exit(Bool(True).V.Clone);
    end;
    function p81(const A: array of ICell): ICell; { Stop }
    begin
      Result:=nil;
      CheckCount(A,0);
      v1.V.Put(Bool(False));
    end;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v25:=H.NewValue('Gtek.ErrProc');
    v1.V.Put(Bool(False));
    if Entry='ReadChar' then Exit(p2(Args));
    if Entry='Put' then Exit(p8(Args));
    if Entry='PutGet' then Exit(p16(Args));
    if Entry='Clear?' then Exit(p20(Args));
    if Entry='WriteDig' then Exit(p26(Args));
    if Entry='WriteHex' then Exit(p29(Args));
    if Entry='PutByte' then Exit(p32(Args));
    if Entry='Line' then Exit(p35(Args));
    if Entry='Skip' then Exit(p40(Args));
    if Entry='Check' then Exit(p44(Args));
    if Entry='Write' then Exit(p49(Args));
    if Entry='GetDig' then Exit(p58(Args));
    if Entry='Read' then Exit(p62(Args));
    if Entry='SetType' then Exit(p73(Args));
    if Entry='IllegalType' then Exit(p75(Args));
    if Entry='Init' then Exit(p78(Args));
    if Entry='Stop' then Exit(p81(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Gtek.ErrProc']);
  H.Require(['Gtek.GetProc']);
  H.Require(['Gtek.SetProc']);
  H.Require(['SIOmBUS.init']);
  H.Require(['SIOmBUS.read']);
  H.Require(['SIOmBUS.write']);
  H.Require(['Time.sys_time']);
  H.Require(['Time.tick']);
  Result:=Main([]);
end;
end.
