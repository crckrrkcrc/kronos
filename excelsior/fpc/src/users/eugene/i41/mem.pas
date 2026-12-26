unit mem;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { mem }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    function p6(const A: array of ICell): ICell; { MOVE }
    var
      v7: ICell;
      v8: ICell;
      v9: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v7:=A[0].V.Clone;
      v8:=A[1].V.Clone;
      v9:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p10(const A: array of ICell): ICell; { MySelf }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('mem.CODE.MySelf.75f69d0c65',A);
    end;
    function p11(const A: array of ICell): ICell; { GETM }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('mem.CODE.GETM.30891d1675',A);
    end;
    function p12(const A: array of ICell): ICell; { TRANSFER }
    var
      v13: ICell;
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v13:=A[0];
      v14:=A[1];
      Result:=H.Call('mem.CODE.TRANSFER.44a41caa8b',A);
    end;
    function p15(const A: array of ICell): ICell; { out }
    var
      v16: ICell;
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v16:=A[0].V.Clone;
      v17:=A[1].V.Clone;
      Result:=H.Call('mem.CODE.out.4e87382601',A);
    end;
    function p18(const A: array of ICell): ICell; { inp }
    var
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v19:=A[0].V.Clone;
      Result:=H.Call('mem.CODE.inp.33e13eec7b',A);
    end;
    function p20(const A: array of ICell): ICell; { set_hem }
    var
      v21: ICell;
      v22: ICell;
      v23: ICell;
      tmp24: Integer;
      tmp25: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v21:=A[0].V.Clone;
      v22:=Scalar('INTEGER');
      v23:=Scalar('BITSET');
      v5.V.Put(v21);
      if v21.V.Truth then begin
        v23.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(3)));
      end
      else begin
        v23.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(3),nil));
      end;
      v22.V.Put(Num(0));
      tmp24 := Num(31).V.N;
      tmp25 := Num(1).V.N;
      while InLoop(v22,tmp24,tmp25) do begin
        ExCheckpoint;
        if ArcBinary('IN',v22,v2).V.Truth then begin
          p15([ArcBinary('+',v1,v22),v23]);
        end;
        Advance(v22,tmp25);
      end;
    end;
    function p26(const A: array of ICell): ICell; { Err }
    var
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v27:=A[0].V.Clone;
      v28:=A[1].V.Clone;
      v29:=A[2].V.Clone;
      v30:=Scalar('WORD');
      v30.V.Put(ArcBinary('/',CastTo(Scalar('BITSET'),v28),CastTo(Scalar('BITSET'),v29)));
      H.Call('Terminal.print',[TextValue(#92#114#97#100#114#32#37#36#53#104#44#32#119#114#105#116#101#32#37#36#56#104#44#32#114#101#97#100#32#37#36#56#104#92#110#32#32#32#32#32#32#32#32#32#32#32#100#105#102#102#32#37#36#56#104#44#32#110#101#120#116#32#114#101#97#100#32#37#36#56#104),v27,v29,v28,v30,v27.V.Deref]);
      if ArcUnary('NOT',v5).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#44#32#104#101#109#109#105#110#103#32#111#102#102#92#110)]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#92#110)]);
      end;
    end;
    function p31(const A: array of ICell): ICell; { CheckPeace }
    var
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
      tmp41: Integer;
      tmp42: Integer;
      tmp43: Integer;
      tmp44: Integer;
      tmp45: Integer;
      tmp46: Integer;
      tmp47: Integer;
      tmp48: Integer;
      tmp49: Integer;
      tmp50: Integer;
      tmp51: Integer;
      tmp52: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v32:=A[0].V.Clone;
      v33:=A[1].V.Clone;
      v34:=A[2].V.Clone;
      v35:=Scalar('ADDRESS');
      v36:=Scalar('ADDRESS');
      v37:=Scalar('WORD');
      v38:=Scalar('WORD');
      v39:=Scalar('INTEGER');
      v40:=Scalar('INTEGER');
      if ArcBinary('>',v32,v33).V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.print',[TextValue(#32#32#37#36#53#104#46#46#37#36#53#104),v32,v33]);
      v36.V.Put(v32);
      tmp41 := v33.V.N;
      tmp42 := Num(33).V.N;
      while InLoop(v36,tmp41,tmp42) do begin
        ExCheckpoint;
        v37.V.Put(v34);
        if ArcBinary('>',v33,ArcBinary('+',v36,Num(32))).V.Truth then begin
          v35.V.Put(v36);
          v40.V.Put(Num(0));
          tmp43 := Num(3).V.N;
          tmp44 := Num(1).V.N;
          while InLoop(v40,tmp43,tmp44) do begin
            ExCheckpoint;
            StoreValue(v35.V.Deref,v37);
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Builtin('INC',[v35]);
            StoreValue(v35.V.Deref,v37);
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Builtin('INC',[v35]);
            StoreValue(v35.V.Deref,v37);
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Builtin('INC',[v35]);
            StoreValue(v35.V.Deref,v37);
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Builtin('INC',[v35]);
            StoreValue(v35.V.Deref,v37);
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Builtin('INC',[v35]);
            StoreValue(v35.V.Deref,v37);
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Builtin('INC',[v35]);
            StoreValue(v35.V.Deref,v37);
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Builtin('INC',[v35]);
            StoreValue(v35.V.Deref,v37);
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Builtin('INC',[v35]);
            Advance(v40,tmp44);
          end;
          StoreValue(v35.V.Deref,v37);
        end
        else begin
          v39.V.Put(v33);
          v35.V.Put(v36);
          tmp45 := v39.V.N;
          tmp46 := Num(1).V.N;
          while InLoop(v35,tmp45,tmp46) do begin
            ExCheckpoint;
            StoreValue(v35.V.Deref,v37);
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Advance(v35,tmp46);
          end;
        end;
        Advance(v36,tmp42);
      end;
      v36.V.Put(v32);
      tmp47 := v33.V.N;
      tmp48 := Num(33).V.N;
      while InLoop(v36,tmp47,tmp48) do begin
        ExCheckpoint;
        v37.V.Put(v34);
        if ArcBinary('>',v33,ArcBinary('+',v36,Num(32))).V.Truth then begin
          v35.V.Put(v36);
          v40.V.Put(Num(0));
          tmp49 := Num(7).V.N;
          tmp50 := Num(1).V.N;
          while InLoop(v40,tmp49,tmp50) do begin
            ExCheckpoint;
            v38.V.Put(v35.V.Deref);
            if ArcBinary('#',v38,v37).V.Truth then begin
              p26([v35,v38,v37]);
            end;
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Builtin('INC',[v35]);
            v38.V.Put(v35.V.Deref);
            if ArcBinary('#',v38,v37).V.Truth then begin
              p26([v35,v38,v37]);
            end;
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Builtin('INC',[v35]);
            v38.V.Put(v35.V.Deref);
            if ArcBinary('#',v38,v37).V.Truth then begin
              p26([v35,v38,v37]);
            end;
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Builtin('INC',[v35]);
            v38.V.Put(v35.V.Deref);
            if ArcBinary('#',v38,v37).V.Truth then begin
              p26([v35,v38,v37]);
            end;
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Builtin('INC',[v35]);
            Advance(v40,tmp50);
          end;
          v38.V.Put(v35.V.Deref);
          if ArcBinary('#',v38,v37).V.Truth then begin
            p26([v35,v38,v37]);
          end;
        end
        else begin
          v39.V.Put(v33);
          v35.V.Put(v36);
          tmp51 := v39.V.N;
          tmp52 := Num(1).V.N;
          while InLoop(v35,tmp51,tmp52) do begin
            ExCheckpoint;
            v38.V.Put(v35.V.Deref);
            if ArcBinary('#',v38,v37).V.Truth then begin
              p26([v35,v38,v37]);
            end;
            v37.V.Put(ArcBinary('<<',v37,Num(1)));
            Advance(v35,tmp52);
          end;
        end;
        Advance(v36,tmp48);
      end;
    end;
    function p53(const A: array of ICell): ICell; { CheckPeaceA }
    var
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      v60: ICell;
      v61: ICell;
      v62: ICell;
      tmp63: Integer;
      tmp64: Integer;
      tmp65: Integer;
      tmp66: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v54:=A[0].V.Clone;
      v55:=A[1].V.Clone;
      v56:=A[2].V.Clone;
      v57:=Scalar('ADDRESS');
      v58:=Scalar('ADDRESS');
      v59:=Scalar('WORD');
      v60:=Scalar('WORD');
      v61:=Scalar('INTEGER');
      v62:=Scalar('INTEGER');
      if ArcBinary('>',v54,v55).V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.print',[TextValue(#32#32#37#36#53#104#46#46#37#36#53#104),v54,v55]);
      v58.V.Put(v54);
      tmp63 := v55.V.N;
      tmp64 := Num(1).V.N;
      while InLoop(v58,tmp63,tmp64) do begin
        ExCheckpoint;
        StoreValue(v58.V.Deref,ArcUnary('-',v58));
        Advance(v58,tmp64);
      end;
      v58.V.Put(v54);
      tmp65 := v55.V.N;
      tmp66 := Num(1).V.N;
      while InLoop(v58,tmp65,tmp66) do begin
        ExCheckpoint;
        v60.V.Put(v58.V.Deref);
        if ArcBinary('#',v60,ArcUnary('-',v58)).V.Truth then begin
          p26([v58,v60,ArcUnary('-',v58)]);
        end;
        Advance(v58,tmp66);
      end;
    end;
    function p67(const A: array of ICell): ICell; { check_hem }
    var
      v68: ICell;
      v72: ICell;
      v73: ICell;
      tmp74: Integer;
      tmp75: Integer;
      tmp76: ICell;
      function p69(const A: array of ICell): ICell; { c }
      var
        v70: ICell;
        v71: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v70:=A[0].V.Clone;
        v71:=Scalar('INTEGER');
        v71.V.Put(CastTo(Scalar('INTEGER'),p18([ArcBinary('+',v1,v68)])));
        if ArcBinary('#',v71,v70).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#101#114#114#111#114#32#105#110#32#99#111#114#114#101#99#116#105#111#110#32#99#111#100#101#58#32#37#36#50#104#32#37#36#50#104#92#110),v70,v71]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v68:=A[0].V.Clone;
      v72:=Scalar('INTEGER');
      v73:=Scalar('ADDRESS');
      if ArcBinary('#',v68,Num(0)).V.Truth then begin
        Exit;
      end;
      p15([ArcBinary('+',v1,v68),AddRange(Scalar('BITSET'),Num(0),Num(2))]);
      v73.V.Put(ArcBinary('+',Num(15728640),ArcBinary('*',ArcBinary('*',v68,Num(256)),Num(256))));
      v72.V.Put(Num(0));
      tmp74 := Num(31).V.N;
      tmp75 := Num(1).V.N;
      while InLoop(v72,tmp74,tmp75) do begin
        ExCheckpoint;
        StoreValue(v73.V.Deref,AddRange(Scalar('BITSET'),v72,nil));
        tmp76 := v72.V.Clone;
        if Matches(tmp76,Num(16),nil) then begin
          p69([Num(72)]);
        end else
        if Matches(tmp76,Num(17),nil) then begin
          p69([Num(78)]);
        end else
        if Matches(tmp76,Num(18),nil) then begin
          p69([Num(77)]);
        end else
        if Matches(tmp76,Num(19),nil) then begin
          p69([Num(80)]);
        end else
        if Matches(tmp76,Num(20),nil) then begin
          p69([Num(86)]);
        end else
        if Matches(tmp76,Num(21),nil) then begin
          p69([Num(85)]);
        end else
        if Matches(tmp76,Num(22),nil) then begin
          p69([Num(89)]);
        end else
        if Matches(tmp76,Num(23),nil) then begin
          p69([Num(95)]);
        end else
        if Matches(tmp76,Num(24),nil) then begin
          p69([Num(96)]);
        end else
        if Matches(tmp76,Num(25),nil) then begin
          p69([Num(102)]);
        end else
        if Matches(tmp76,Num(26),nil) then begin
          p69([Num(106)]);
        end else
        if Matches(tmp76,Num(27),nil) then begin
          p69([Num(105)]);
        end else
        if Matches(tmp76,Num(28),nil) then begin
          p69([Num(111)]);
        end else
        if Matches(tmp76,Num(29),nil) then begin
          p69([Num(114)]);
        end else
        if Matches(tmp76,Num(30),nil) then begin
          p69([Num(113)]);
        end else
        if Matches(tmp76,Num(31),nil) then begin
          p69([Num(119)]);
        end else
        begin
          p69([Num(67)]);
        end;
        Advance(v72,tmp75);
      end;
      p15([ArcBinary('+',v1,v68),AddRange(Scalar('BITSET'),Num(0),Num(3))]);
    end;
    function p77(const A: array of ICell): ICell; { Test }
    var
      v78: ICell;
      v79: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v78:=Scalar('INTEGER');
      v79:=Scalar('INTEGER');
      v4.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        H.Call('Terminal.print',[TextValue(#92#110#112#97#115#115#32#37#52#100#44),v4]);
        v3.V.Put(ArcBinary('/',AddRange(Scalar('BITSET'),Num(0),Num(31)),CastTo(Scalar('BITSET'),ArcBinary('<<',v3,Num(1)))));
        p20([Bool(True)]);
        v78.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          while ArcUnary('NOT',ArcBinary('IN',v78,v2)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('=',v78,Num(31)).V.Truth then begin
              Break;
            end;
            Builtin('INC',[v78]);
          end;
          v79.V.Put(v78);
          while ArcBinary('IN',v79,v2).V.Truth do begin
            ExCheckpoint;
            Builtin('INC',[v79]);
          end;
          p31([ArcBinary('+',CastTo(Scalar('ADDRESS'),Num(15728640)),ArcBinary('*',ArcBinary('*',v78,Num(256)),Num(256))),ArcBinary('-',ArcBinary('+',CastTo(Scalar('ADDRESS'),Num(15728640)),ArcBinary('*',ArcBinary('*',v79,Num(256)),Num(256))),Num(1)),v3]);
          v78.V.Put(v79);
        end;
        p20([Bool(False)]);
        v78.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          while ArcUnary('NOT',ArcBinary('IN',v78,v2)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('=',v78,Num(31)).V.Truth then begin
              Break;
            end;
            Builtin('INC',[v78]);
          end;
          v79.V.Put(v78);
          while ArcBinary('IN',v79,v2).V.Truth do begin
            ExCheckpoint;
            Builtin('INC',[v79]);
          end;
          p31([ArcBinary('+',CastTo(Scalar('ADDRESS'),Num(15728640)),ArcBinary('*',ArcBinary('*',v78,Num(256)),Num(256))),ArcBinary('-',ArcBinary('+',CastTo(Scalar('ADDRESS'),Num(15728640)),ArcBinary('*',ArcBinary('*',v79,Num(256)),Num(256))),Num(1)),v3]);
          v78.V.Put(v79);
        end;
        Builtin('INC',[v4]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(49600);
    v2:=Scalar('BITSET');
    v3:=Scalar('BITSET');
    v4:=Scalar('INTEGER');
    v5:=Scalar('BOOLEAN');
    v3.V.Put(AddRange(Scalar('BITSET'),Num(1),Num(31)));
    H.Call('Terminal.print',[TextValue(#32#73#52#49#32#77#101#109#111#114#121#32#116#101#115#116#32#40#99#41#32#75#82#79#78#79#83#92#110)]);
    v2.V.Put(AddRange(Scalar('BITSET'),Num(0),nil));
    p77([]);
    if Entry='MOVE' then Exit(p6(Args));
    if Entry='MySelf' then Exit(p10(Args));
    if Entry='GETM' then Exit(p11(Args));
    if Entry='TRANSFER' then Exit(p12(Args));
    if Entry='out' then Exit(p15(Args));
    if Entry='inp' then Exit(p18(Args));
    if Entry='set_hem' then Exit(p20(Args));
    if Entry='Err' then Exit(p26(Args));
    if Entry='CheckPeace' then Exit(p31(Args));
    if Entry='CheckPeaceA' then Exit(p53(Args));
    if Entry='check_hem' then Exit(p67(Args));
    if Entry='Test' then Exit(p77(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Scheduler.PROCESS']);
  H.Require(['Terminal.print']);
  H.Require(['mem.CODE.GETM.30891d1675']);
  H.Require(['mem.CODE.MySelf.75f69d0c65']);
  H.Require(['mem.CODE.TRANSFER.44a41caa8b']);
  H.Require(['mem.CODE.inp.33e13eec7b']);
  H.Require(['mem.CODE.out.4e87382601']);
  Result:=Main([]);
end;
end.
