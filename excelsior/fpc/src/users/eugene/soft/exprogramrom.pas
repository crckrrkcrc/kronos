unit ExProgramrom;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { rom }
  var
    v1: ICell; { pos }
    v2: ICell; { Rom }
    v3: ICell; { Name }
    v4: ICell; { inp }
    v5: ICell; { out }
    v32: ICell; { str }
    v33: ICell; { j }
    v34: ICell; { i }
    v35: ICell; { k }
    v36: ICell; { cnt }
    v37: ICell; { ch }
    tmp38: Integer;
    tmp39: Integer;
    tmp40: Integer;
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
    tmp53: Integer;
    tmp54: Integer;
    tmp55: Integer;
    tmp56: Integer;
    tmp57: Integer;
    tmp58: Integer;
    tmp59: Integer;
    tmp60: Integer;
    tmp61: Integer;
    tmp62: Integer;
    tmp63: Integer;
    function proc6(const A: array of ICell): ICell; { AskInt }
    var
      v7: ICell; { s }
      v8: ICell; { i }
      v9: ICell; { ln }
      v10: ICell; { n }
    begin
      Result := nil;
      CheckCount(A,2);
      v7 := A[0].V.Clone;
      v8 := A[1];
      v9 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v10 := Scalar('INTEGER');
      H.Call('Edit.ReadString',[v7,v9]);
      H.Call('StdIO.WriteLn',[]);
      if Binary('=',v9.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      v8.V.Put(Num(0));
      v10.V.Put(Num(0));
      while Bool(Binary('>=',v9.V.Item(v10.V.N),TextValue(#48)).V.Truth and Binary('<=',v9.V.Item(v10.V.N),TextValue(#57)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v8.V.Put(Binary('-',Binary('+',Binary('*',v8,Num(10)),Builtin('ORD',[v9.V.Item(v10.V.N)])),Builtin('ORD',[TextValue(#48)])));
        Builtin('INC',[v10]);
      end;
      Exit(Binary('#',v9.V.Item(v10.V.N),Character(0)).V.Clone);
    end;
    function proc11(const A: array of ICell): ICell; { Check }
    var
      v12: ICell; { i }
      v13: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v12 := A[0].V.Clone;
      v13 := Vector(Num(80).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      if Binary('>=',v12,Num(0)).V.Truth then begin
        Exit(v12.V.Clone);
      end;
      H.Call('StdIO.Why?',[v12,v13]);
      H.Call('StdIO.print',[TextValue(#114#111#109#58#32#105#111#32#101#114#114#111#114#32#34#37#115#34#44#32#102#105#108#101#32#110#97#109#101#32#34#37#115#34#46#92#110),v13,v3]);
      Builtin('HALT',[]);
    end;
    function proc14(const A: array of ICell): ICell; { Bc }
    var
      v15: ICell; { s }
      v16: ICell; { i }
      tmp17: Integer;
      tmp18: Integer;
    begin
      Result := nil;
      CheckCount(A,1);
      v15 := A[0];
      v16 := Scalar('CARDINAL');
      v16.V.Put(Num(0));
      tmp17 := Builtin('HIGH',[v15]).V.N;
      tmp18 := Num(1).V.N;
      while InLoop(v16,tmp17,tmp18) do begin
        ExCheckpoint;
        v15.V.Item(v16.V.N).V.Put(H.Call('Misc.Capital',[v15.V.Item(v16.V.N)]));
        Advance(v16,tmp18);
      end;
    end;
    function proc19(const A: array of ICell): ICell; { wrRom }
    var
      v20: ICell; { a }
      v21: ICell; { n }
      v22: ICell; { v }
      v23: ICell; { i }
      v24: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,3);
      v20 := A[0].V.Clone;
      v21 := A[1].V.Clone;
      v22 := A[2].V.Clone;
      v23 := Scalar('INTEGER');
      v24 := Scalar('BITSET');
      if Binary('=',v21,Num(6)).V.Truth then begin
        v24.V.Put(Scalar('BITSET'));
        if Binary('IN',Num(0),Builtin('BITSET',[v22])).V.Truth then begin
          Builtin('INCL',[v24,Num(0)]);
        end;
        if Binary('IN',Num(1),Builtin('BITSET',[v22])).V.Truth then begin
          Builtin('INCL',[v24,Num(1)]);
        end;
        if Binary('IN',Num(2),Builtin('BITSET',[v22])).V.Truth then begin
          Builtin('INCL',[v24,Num(2)]);
        end;
        if Binary('IN',Num(3),Builtin('BITSET',[v22])).V.Truth then begin
          Builtin('INCL',[v24,Num(3)]);
        end;
        if Binary('IN',Num(4),Builtin('BITSET',[v22])).V.Truth then begin
          Builtin('INCL',[v24,Num(7)]);
        end;
        if Binary('IN',Num(5),Builtin('BITSET',[v22])).V.Truth then begin
          Builtin('INCL',[v24,Num(6)]);
        end;
        if Binary('IN',Num(6),Builtin('BITSET',[v22])).V.Truth then begin
          Builtin('INCL',[v24,Num(5)]);
        end;
        if Binary('IN',Num(7),Builtin('BITSET',[v22])).V.Truth then begin
          Builtin('INCL',[v24,Num(4)]);
        end;
        v22.V.Put(Builtin('CHAR',[v24]));
      end;
      v21.V.Put(v1.V.Item(v21.V.N));
      v20.V.Put(Builtin('INTEGER',[Binary('/',Builtin('BITSET',[v20]),AddRange(Scalar('BITSET'),Num(0),Num(9)))]));
      H.Call('Qbus.QOUT',[Binary('DIV',Num(61400),Num(2)),v20]);
      v23.V.Put(H.Call('Qbus.QIN',[Binary('+',Binary('DIV',Num(61392),Num(2)),Binary('DIV',v21,Num(2)))]));
      H.Call('KRONOS.PACK',[v23,Binary('MOD',v21,Num(2)),Binary('/',Builtin('BITSET',[v22]),AddRange(Scalar('BITSET'),Num(0),Num(7)))]);
      H.Call('Qbus.QOUT',[Binary('+',Binary('DIV',Num(61392),Num(2)),Binary('DIV',v21,Num(2))),v23]);
    end;
    function proc25(const A: array of ICell): ICell; { rdRom }
    var
      v26: ICell; { a }
      v27: ICell; { n }
      v28: ICell; { i }
      v29: ICell; { n1 }
      v30: ICell; { s }
      v31: ICell; { v }
    begin
      Result := nil;
      CheckCount(A,2);
      v26 := A[0].V.Clone;
      v27 := A[1].V.Clone;
      v28 := Scalar('INTEGER');
      v29 := Scalar('INTEGER');
      v30 := Scalar('BITSET');
      v31 := Scalar('CHAR');
      v29.V.Put(v27);
      v27.V.Put(v1.V.Item(v27.V.N));
      v26.V.Put(Builtin('INTEGER',[Binary('/',Builtin('BITSET',[v26]),AddRange(Scalar('BITSET'),Num(0),Num(9)))]));
      H.Call('Qbus.QOUT',[Binary('DIV',Num(61400),Num(2)),v26]);
      v28.V.Put(H.Call('Qbus.QIN',[Binary('+',Binary('DIV',Num(61392),Num(2)),Binary('DIV',v27,Num(2)))]));
      v31.V.Put(Builtin('CHAR',[Binary('/',Builtin('BITSET',[H.Call('KRONOS.UNPACK',[v28,Binary('MOD',v27,Num(2))])]),AddRange(Scalar('BITSET'),Num(0),Num(7)))]));
      if Binary('=',v29,Num(6)).V.Truth then begin
        v30.V.Put(Scalar('BITSET'));
        if Binary('IN',Num(0),Builtin('BITSET',[v31])).V.Truth then begin
          Builtin('INCL',[v30,Num(0)]);
        end;
        if Binary('IN',Num(1),Builtin('BITSET',[v31])).V.Truth then begin
          Builtin('INCL',[v30,Num(1)]);
        end;
        if Binary('IN',Num(2),Builtin('BITSET',[v31])).V.Truth then begin
          Builtin('INCL',[v30,Num(2)]);
        end;
        if Binary('IN',Num(3),Builtin('BITSET',[v31])).V.Truth then begin
          Builtin('INCL',[v30,Num(3)]);
        end;
        if Binary('IN',Num(4),Builtin('BITSET',[v31])).V.Truth then begin
          Builtin('INCL',[v30,Num(7)]);
        end;
        if Binary('IN',Num(5),Builtin('BITSET',[v31])).V.Truth then begin
          Builtin('INCL',[v30,Num(6)]);
        end;
        if Binary('IN',Num(6),Builtin('BITSET',[v31])).V.Truth then begin
          Builtin('INCL',[v30,Num(5)]);
        end;
        if Binary('IN',Num(7),Builtin('BITSET',[v31])).V.Truth then begin
          Builtin('INCL',[v30,Num(4)]);
        end;
        v31.V.Put(Builtin('CHAR',[v30]));
      end;
      Exit(v31.V.Clone);
    end;
  begin
    Result := nil;
    v1 := Vector(Num(7).V.N+1-(Num(0).V.N),Scalar('INTEGER'),Num(0).V.N);
    v2 := Vector(Num(1023).V.N+1-(Num(0).V.N),Vector(Num(7).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N),Num(0).V.N);
    v3 := Vector(Num(80).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v4 := H.NewValue('StdIO.Stream');
    v5 := H.NewValue('StdIO.Stream');
    v32 := Vector(Num(80).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v33 := Scalar('CARDINAL');
    v34 := Scalar('CARDINAL');
    v35 := Scalar('CARDINAL');
    v36 := Scalar('CARDINAL');
    v37 := Scalar('CHAR');
    H.Call('Args.ScanFlags',[]);
    if H.Call('Args.Flag?',[TextValue(#48)]).V.Truth then begin
      H.Call('Qbus.QOUT',[Binary('DIV',Num(61402),Num(2)),AddRange(Scalar('BITSET'),Num(2),nil)]);
      v34.V.Put(Num(0));
      tmp38 := Num(1000).V.N;
      tmp39 := Num(1).V.N;
      while InLoop(v34,tmp38,tmp39) do begin
        ExCheckpoint;
        Advance(v34,tmp39);
      end;
      H.Call('Qbus.QOUT',[Binary('DIV',Num(61402),Num(2)),Scalar('BITSET')]);
      Builtin('HALT',[]);
    end;
    if Binary('>',H.Call('Args.ArgC',[]),Num(0)).V.Truth then begin
      H.Call('Args.TakeWord',[v3]);
      v4.V.Put(proc11([H.Call('StdIO.Open',[v3])]));
      v34.V.Put(Num(0));
      tmp40 := Builtin('HIGH',[v2]).V.N;
      tmp41 := Num(1).V.N;
      while InLoop(v34,tmp40,tmp41) do begin
        ExCheckpoint;
        v33.V.Put(Num(0));
        tmp42 := Num(7).V.N;
        tmp43 := Num(1).V.N;
        while InLoop(v33,tmp42,tmp43) do begin
          ExCheckpoint;
          v2.V.Item(v34.V.N).V.Item(v33.V.N).V.Put(Character(255));
          Advance(v33,tmp43);
        end;
        Advance(v34,tmp41);
      end;
      v34.V.Put(proc11([H.Call('StdIO.Seek',[v4,Num(0),Num(2)])]));
      if Binary('>',v34,Binary('*',Builtin('SIZE',[v2]),Num(4))).V.Truth then begin
        v34.V.Put(Binary('*',Builtin('SIZE',[v2]),Num(4)));
      end;
      H.Call('KRONOS.DROP',[proc11([H.Call('StdIO.Seek',[v4,Num(0),Num(0)])])]);
      H.Call('KRONOS.DROP',[proc11([H.Call('StdIO.sRead',[v4,Builtin('ADR',[v2]),v34])])]);
      H.Call('KRONOS.DROP',[proc11([H.Call('StdIO.Close',[v4])])]);
      v34.V.Put(Num(0));
      tmp44 := Builtin('HIGH',[v2]).V.N;
      tmp45 := Num(1).V.N;
      while InLoop(v34,tmp44,tmp45) do begin
        ExCheckpoint;
        v36.V.Put(Num(0));
        v33.V.Put(Num(0));
        tmp46 := Num(7).V.N;
        tmp47 := Num(1).V.N;
        while InLoop(v33,tmp46,tmp47) do begin
          ExCheckpoint;
          v35.V.Put(Num(0));
          tmp48 := Num(7).V.N;
          tmp49 := Num(1).V.N;
          while InLoop(v35,tmp48,tmp49) do begin
            ExCheckpoint;
            if Binary('IN',v35,Builtin('BITSET',[v2.V.Item(v34.V.N).V.Item(v33.V.N)])).V.Truth then begin
              Builtin('INC',[v36]);
            end;
            Advance(v35,tmp49);
          end;
          Advance(v33,tmp47);
        end;
        if Binary('#',Binary('MOD',v36,Num(2)),Num(1)).V.Truth then begin
          if Binary('IN',Num(7),Builtin('BITSET',[v2.V.Item(v34.V.N).V.Item(Num(7).V.N)])).V.Truth then begin
            v2.V.Item(v34.V.N).V.Item(Num(7).V.N).V.Put(Builtin('CHAR',[Binary('-',Builtin('CARDINAL',[v2.V.Item(v34.V.N).V.Item(Num(7).V.N)]),Num(128))]));
          end
          else begin
            v2.V.Item(v34.V.N).V.Item(Num(7).V.N).V.Put(Builtin('CHAR',[Binary('+',Builtin('CARDINAL',[v2.V.Item(v34.V.N).V.Item(Num(7).V.N)]),Num(128))]));
          end;
        end;
        Advance(v34,tmp45);
      end;
      H.Call('StdIO.print',[TextValue(#70#105#108#101#32#37#115#32#108#111#97#100#101#100#46#92#110),v3]);
    end;
    v1.V.Item(Num(0).V.N).V.Put(Num(6));
    v1.V.Item(Num(1).V.N).V.Put(Num(4));
    v1.V.Item(Num(2).V.N).V.Put(Num(2));
    v1.V.Item(Num(3).V.N).V.Put(Num(0));
    v1.V.Item(Num(4).V.N).V.Put(Num(7));
    v1.V.Item(Num(5).V.N).V.Put(Num(5));
    v1.V.Item(Num(6).V.N).V.Put(Num(3));
    v1.V.Item(Num(7).V.N).V.Put(Num(1));
    H.Call('Qbus.QOUT',[Binary('DIV',Num(61402),Num(2)),AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(5),nil),Num(2),nil)]);
    if H.Call('Args.Flag?',[TextValue(#102)]).V.Truth then begin
      v34.V.Put(Num(0));
      tmp50 := Num(63).V.N;
      tmp51 := Num(1).V.N;
      while InLoop(v34,tmp50,tmp51) do begin
        ExCheckpoint;
        v33.V.Put(Num(0));
        tmp52 := Num(7).V.N;
        tmp53 := Num(1).V.N;
        while InLoop(v33,tmp52,tmp53) do begin
          ExCheckpoint;
          proc19([Num(0),v33,Character(0)]);
          Advance(v33,tmp53);
        end;
        proc19([Num(0),Binary('DIV',v34,Num(8)),Builtin('CHAR',[AddRange(Scalar('BITSET'),Binary('MOD',v34,Num(8)),nil)])]);
        H.Call('StdIO.print',[TextValue(#37#50#100#44#32#99#111#110#116#105#110#117#101#63),v34]);
        repeat
          ExCheckpoint;
        until Binary('=',H.Call('StdIO.Read',[]),TextValue(#121)).V.Truth;
        H.Call('StdIO.print',[TextValue(#121#92#110)]);
        Advance(v34,tmp51);
      end;
    end;
    if Unary('NOT',H.Call('Args.Flag?',[TextValue(#99)])).V.Truth then begin
      v33.V.Put(Num(0));
      tmp54 := Num(7).V.N;
      tmp55 := Num(1).V.N;
      while InLoop(v33,tmp54,tmp55) do begin
        ExCheckpoint;
        v34.V.Put(Num(0));
        tmp56 := Builtin('HIGH',[v2]).V.N;
        tmp57 := Num(1).V.N;
        while InLoop(v34,tmp56,tmp57) do begin
          ExCheckpoint;
          proc19([v34,v33,v2.V.Item(v34.V.N).V.Item(v33.V.N)]);
          Advance(v34,tmp57);
        end;
        Advance(v33,tmp55);
      end;
      H.Call('StdIO.print',[TextValue(#77#101#109#111#114#121#32#119#114#105#116#101#100#46#92#110)]);
    end;
    v33.V.Put(Num(0));
    tmp58 := Num(7).V.N;
    tmp59 := Num(1).V.N;
    while InLoop(v33,tmp58,tmp59) do begin
      ExCheckpoint;
      v34.V.Put(Num(0));
      tmp60 := Builtin('HIGH',[v2]).V.N;
      tmp61 := Num(1).V.N;
      while InLoop(v34,tmp60,tmp61) do begin
        ExCheckpoint;
        v37.V.Put(proc25([v34,v33]));
        if Binary('#',v37,v2.V.Item(v34.V.N).V.Item(v33.V.N)).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#69#114#114#111#114#32#105#110#32#109#101#109#111#114#121#58#32#37#52#100#32#37#50#100#58#32#37#36#50#104#35#37#36#50#104#32#45#32#37#36#50#104#92#110),v34,v33,v37,v2.V.Item(v34.V.N).V.Item(v33.V.N),Binary('/',Builtin('BITSET',[v37]),Builtin('BITSET',[v2.V.Item(v34.V.N).V.Item(v33.V.N)]))]);
        end;
        Advance(v34,tmp61);
      end;
      Advance(v33,tmp59);
    end;
    H.Call('Qbus.QOUT',[Binary('DIV',Num(61402),Num(2)),AddRange(AddRange(Scalar('BITSET'),Num(5),nil),Num(2),nil)]);
    H.Call('Qbus.QOUT',[Binary('DIV',Num(61402),Num(2)),AddRange(Scalar('BITSET'),Num(2),nil)]);
    v34.V.Put(Num(0));
    tmp62 := Num(1000).V.N;
    tmp63 := Num(1).V.N;
    while InLoop(v34,tmp62,tmp63) do begin
      ExCheckpoint;
      Advance(v34,tmp63);
    end;
    H.Call('Qbus.QOUT',[Binary('DIV',Num(61402),Num(2)),Scalar('BITSET')]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.ArgC','Args.Flag?','Args.ScanFlags','Args.TakeWord','Edit.ReadString','KRONOS.DROP','KRONOS.PACK','KRONOS.UNPACK','Misc.Capital','Qbus.QIN','Qbus.QOUT','StdIO.Close','StdIO.Open','StdIO.Read','StdIO.Seek','StdIO.Stream','StdIO.Why?','StdIO.WriteLn','StdIO.print','StdIO.sRead']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
