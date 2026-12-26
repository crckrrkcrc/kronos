unit ExProgramas80;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { as80 }
  var
    v1: ICell; { mem }
    v2: ICell; { sta }
    v3: ICell; { lbl }
    v4: ICell; { cpu }
    v5: ICell; { undef }
    v6: ICell; { code }
    v7: ICell; { data }
    v8: ICell; { z80 }
    v9: ICell; { i8080 }
    v10: ICell; { i8085 }
    v29: ICell; { i }
    v30: ICell; { e }
    v31: ICell; { p }
    v32: ICell; { ok }
    v33: ICell; { inp }
    tmp34: Integer;
    tmp35: Integer;
    tmp36: Integer;
    tmp37: Integer;
    tmp38: Integer;
    tmp39: Integer;
    tmp40: Integer;
    tmp41: Integer;
    tmp42: Integer;
    tmp43: Integer;
    function proc11(const A: array of ICell): ICell; { cmd_len }
    var
      v12: ICell; { pos }
      v13: ICell; { len }
      v14: ICell; { i }
      tmp15: ICell;
    begin
      Result := nil;
      CheckCount(A,1);
      v12 := A[0].V.Clone;
      v13 := ArrayValue(Scalar('INTEGER'),[Num(1),Num(3),Num(1),Num(1),Num(1),Num(1),Num(2),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(2),Num(1),Num(2),Num(3),Num(1),Num(1),Num(1),Num(1),Num(2),Num(1),Num(2),Num(1),Num(1),Num(1),Num(1),Num(1),Num(2),Num(1),Num(2),Num(3),Num(3),Num(1),Num(1),Num(1),Num(2),Num(1),Num(2),Num(1),Num(3),Num(1),Num(1),Num(1),Num(2),Num(1),Num(2),Num(3),Num(3),Num(1),Num(1),Num(1),Num(2),Num(1),Num(2),Num(1),Num(3),Num(1),Num(1),Num(1),Num(2),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(1),Num(3),Num(3),Num(3),Num(1),Num(2),Num(1),Num(1),Num(1),Num(3),Num(2),Num(3),Num(3),Num(2),Num(1),Num(1),Num(1),Num(3),Num(2),Num(3),Num(1),Num(2),Num(1),Num(1),Num(1),Num(3),Num(2),Num(3),Num(4),Num(2),Num(1),Num(1),Num(1),Num(3),Num(1),Num(3),Num(1),Num(2),Num(1),Num(1),Num(1),Num(3),Num(1),Num(3),Num(4),Num(2),Num(1),Num(1),Num(1),Num(3),Num(1),Num(3),Num(1),Num(2),Num(1),Num(1),Num(1),Num(3),Num(1),Num(3),Num(4),Num(2),Num(1)]);
      v14 := Scalar('INTEGER');
      v14.V.Put(Builtin('INTEGER',[v1.V.Item(v12.V.N)]));
      if Bool(Binary('#',v4,v8).V.Truth and Bool(Binary('=',v14,Num(24)).V.Truth or Binary('=',v14,Num(48)).V.Truth).V.Truth).V.Truth then begin
        Exit(Num(1).V.Clone);
      end;
      v14.V.Put(v13.V.Item(v14.V.N));
      if Binary('#',v14,Num(4)).V.Truth then begin
        Exit(v14.V.Clone);
      end;
      if Binary('=',Builtin('INTEGER',[v1.V.Item(v12.V.N)]),Num(221)).V.Truth then begin
        tmp15 := Builtin('INTEGER',[v1.V.Item(Binary('+',v12,Num(1)).V.N)]).V.Clone;
        if Matches(tmp15,Num(9),nil) then begin
          Exit(Num(2).V.Clone);
        end else
        if Matches(tmp15,Num(25),nil) then begin
          Exit(Num(2).V.Clone);
        end else
        if Matches(tmp15,Num(33),nil) then begin
          Exit(Num(4).V.Clone);
        end else
        if Matches(tmp15,Num(34),nil) then begin
          Exit(Num(4).V.Clone);
        end else
        if Matches(tmp15,Num(35),nil) then begin
          Exit(Num(2).V.Clone);
        end else
        if Matches(tmp15,Num(41),nil) then begin
          Exit(Num(2).V.Clone);
        end else
        if Matches(tmp15,Num(42),nil) then begin
          Exit(Num(4).V.Clone);
        end else
        if Matches(tmp15,Num(43),nil) then begin
          Exit(Num(2).V.Clone);
        end else
        begin
          Exit(Num(0).V.Clone);
        end;
      end
      else
      if Binary('=',Builtin('INTEGER',[v1.V.Item(v12.V.N)]),Num(237)).V.Truth then begin
        Exit(Num(0).V.Clone);
      end
      else begin
        Exit(Num(0).V.Clone);
      end;
    end;
    function proc16(const A: array of ICell): ICell; { mark_code }
    var
      v17: ICell; { fr }
      v18: ICell; { i }
      tmp19: ICell;
    begin
      Result := nil;
      CheckCount(A,1);
      v17 := A[0].V.Clone;
      v18 := Scalar('INTEGER');
      while True do begin
        ExCheckpoint;
        if Binary('#',v2.V.Item(v17.V.N),v7).V.Truth then begin
          Exit;
        end;
        tmp19 := Builtin('INTEGER',[v1.V.Item(v17.V.N)]).V.Clone;
        if Matches(tmp19,Num(195),nil) then begin
          v2.V.Item(v17.V.N).V.Put(v6);
          v17.V.Put(Binary('+',Builtin('INTEGER',[v1.V.Item(Binary('+',v17,Num(1)).V.N)]),Binary('*',Builtin('INTEGER',[v1.V.Item(Binary('+',v17,Num(2)).V.N)]),Num(256))));
          v3.V.Item(v17.V.N).V.Put(v6);
        end else
        if Matches(tmp19,Num(194),nil) or Matches(tmp19,Num(202),nil) or Matches(tmp19,Num(210),nil) or Matches(tmp19,Num(218),nil) or Matches(tmp19,Num(226),nil) or Matches(tmp19,Num(234),nil) or Matches(tmp19,Num(242),nil) or Matches(tmp19,Num(250),nil) or Matches(tmp19,Num(205),nil) or Matches(tmp19,Num(196),nil) or Matches(tmp19,Num(204),nil) or Matches(tmp19,Num(212),nil) or Matches(tmp19,Num(220),nil) or Matches(tmp19,Num(228),nil) or Matches(tmp19,Num(236),nil) or Matches(tmp19,Num(244),nil) or Matches(tmp19,Num(252),nil) then begin
          v2.V.Item(v17.V.N).V.Put(v6);
          v18.V.Put(Binary('+',Builtin('INTEGER',[v1.V.Item(Binary('+',v17,Num(1)).V.N)]),Binary('*',Builtin('INTEGER',[v1.V.Item(Binary('+',v17,Num(2)).V.N)]),Num(256))));
          Builtin('INC',[v17,Num(3)]);
          proc16([v17]);
          v17.V.Put(v18);
          v3.V.Item(v17.V.N).V.Put(v6);
        end else
        if Matches(tmp19,Num(24),nil) then begin
          if Binary('=',v4,v8).V.Truth then begin
            v2.V.Item(v17.V.N).V.Put(v6);
            v18.V.Put(Builtin('INTEGER',[v1.V.Item(Binary('+',v17,Num(1)).V.N)]));
            if Binary('IN',Num(7),Builtin('BITSET',[v18])).V.Truth then begin
              v18.V.Put(Builtin('INTEGER',[Binary('+',Builtin('BITSET',[v18]),AddRange(Scalar('BITSET'),Num(7),Num(31)))]));
            end;
            v17.V.Put(Binary('+',Binary('+',v17,Num(2)),v18));
            v3.V.Item(v17.V.N).V.Put(v6);
          end
          else begin
            Builtin('INC',[v17]);
          end;
        end else
        if Matches(tmp19,Num(56),nil) or Matches(tmp19,Num(48),nil) or Matches(tmp19,Num(40),nil) or Matches(tmp19,Num(32),nil) or Matches(tmp19,Num(16),nil) then begin
          if Binary('=',v4,v8).V.Truth then begin
            v2.V.Item(v17.V.N).V.Put(v6);
            v18.V.Put(Builtin('INTEGER',[v1.V.Item(Binary('+',v17,Num(1)).V.N)]));
            if Binary('IN',Num(7),Builtin('BITSET',[v18])).V.Truth then begin
              v18.V.Put(Builtin('INTEGER',[Binary('+',Builtin('BITSET',[v18]),AddRange(Scalar('BITSET'),Num(7),Num(31)))]));
            end;
            v17.V.Put(Binary('+',v17,Num(2)));
            proc16([v17]);
            v17.V.Put(Binary('+',v17,v18));
            v3.V.Item(v17.V.N).V.Put(v6);
          end
          else begin
            Builtin('INC',[v17]);
          end;
        end else
        if Matches(tmp19,Num(233),nil) or Matches(tmp19,Num(201),nil) then begin
          v2.V.Item(v17.V.N).V.Put(v6);
          Exit;
        end else
        begin
          if Bool(Binary('=',Builtin('INTEGER',[v1.V.Item(v17.V.N)]),Num(221)).V.Truth and Binary('=',Builtin('INTEGER',[v1.V.Item(Binary('+',v17,Num(1)).V.N)]),Num(233)).V.Truth).V.Truth then begin
            v2.V.Item(v17.V.N).V.Put(v6);
            Exit;
          end
          else
          if Bool(Binary('=',Builtin('INTEGER',[v1.V.Item(v17.V.N)]),Num(253)).V.Truth and Binary('=',Builtin('INTEGER',[v1.V.Item(Binary('+',v17,Num(1)).V.N)]),Num(233)).V.Truth).V.Truth then begin
            v2.V.Item(v17.V.N).V.Put(v6);
            Exit;
          end;
          v18.V.Put(proc11([v17]));
          if Binary('=',v18,Num(0)).V.Truth then begin
            H.Call('StdIO.print',[TextValue(#59#32#119#97#114#110#105#110#103#58#32#105#108#108#101#103#97#108#32#99#111#109#109#97#110#100#44#32#97#100#100#114#101#115#115#32#37#36#52#104#92#110),v17]);
          end
          else begin
            v2.V.Item(v17.V.N).V.Put(v6);
            Builtin('INC',[v17,v18]);
          end;
        end;
      end;
    end;
    function proc20(const A: array of ICell): ICell; { vis_mem }
    var
      v21: ICell; { pos }
      v25: ICell; { i }
      tmp26: ICell;
      function proc22(const A: array of ICell): ICell; { nxt }
      begin
        Result := nil;
        CheckCount(A,0);
        Builtin('INC',[v21]);
        Exit(Builtin('INTEGER',[v1.V.Item(Binary('-',v21,Num(1)).V.N)]).V.Clone);
      end;
      function proc23(const A: array of ICell): ICell; { e2 }
      var
        v24: ICell; { i }
      begin
        Result := nil;
        CheckCount(A,0);
        v24 := Scalar('INTEGER');
        v24.V.Put(proc22([]));
        if Binary('IN',Num(7),Builtin('BITSET',[v24])).V.Truth then begin
          v24.V.Put(Builtin('INTEGER',[Binary('+',Builtin('BITSET',[v24]),AddRange(Scalar('BITSET'),Num(7),Num(31)))]));
        end;
        Exit(v24.V.Clone);
      end;
    begin
      Result := nil;
      CheckCount(A,0);
      v21 := Scalar('INTEGER');
      v25 := Scalar('INTEGER');
      v21.V.Put(Num(0));
      while Binary('<=',v21,Builtin('HIGH',[v1])).V.Truth do begin
        ExCheckpoint;
        if Binary('=',v2.V.Item(v21.V.N),v5).V.Truth then begin
          repeat
            ExCheckpoint;
            Builtin('INC',[v21]);
          until Bool(Binary('>',v21,Builtin('HIGH',[v1])).V.Truth or Binary('#',v2.V.Item(v21.V.N),v5).V.Truth).V.Truth;
          if Binary('<=',v21,Builtin('HIGH',[v1])).V.Truth then begin
            H.Call('StdIO.print',[TextValue(#32#32#32#32#32#32#32#32#46#79#82#71#32#37#36#52#104#104#92#110),v21]);
          end;
        end
        else
        if Binary('=',v2.V.Item(v21.V.N),v6).V.Truth then begin
          if Binary('=',v3.V.Item(v21.V.N),v5).V.Truth then begin
            H.Call('StdIO.print',[TextValue(#32#32#32#32#32#32#32#32)]);
          end
          else begin
            H.Call('StdIO.print',[TextValue(#76#37#36#52#104#58#32#32),v21]);
          end;
          tmp26 := proc22([]).V.Clone;
          if Matches(tmp26,Num(0),nil) then begin
            H.Call('StdIO.print',[TextValue(#78#79#80#92#110)]);
          end else
          if Matches(tmp26,Num(1),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#66#67#44#35#48#37#36#52#104#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(2),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#66#67#41#44#65#92#110)]);
          end else
          if Matches(tmp26,Num(3),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#67#32#66#67#92#110)]);
          end else
          if Matches(tmp26,Num(4),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#67#32#66#92#110)]);
          end else
          if Matches(tmp26,Num(5),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#69#67#32#66#92#110)]);
          end else
          if Matches(tmp26,Num(6),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#66#44#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(7),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#76#67#65#92#110)]);
          end else
          if Matches(tmp26,Num(8),nil) then begin
            H.Call('StdIO.print',[TextValue(#69#88#32#32#65#70#44#65#70#34#92#110)]);
          end else
          if Matches(tmp26,Num(9),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#72#76#44#66#67#92#110)]);
          end else
          if Matches(tmp26,Num(10),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#65#44#40#66#67#41#92#110)]);
          end else
          if Matches(tmp26,Num(11),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#69#67#32#66#67#92#110)]);
          end else
          if Matches(tmp26,Num(12),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#67#32#67#92#110)]);
          end else
          if Matches(tmp26,Num(13),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#69#67#32#67#92#110)]);
          end else
          if Matches(tmp26,Num(14),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#67#44#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(15),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#82#67#65#92#110)]);
          end else
          if Matches(tmp26,Num(16),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#74#78#90#32#76#37#36#52#104#92#110),Binary('+',v21,proc23([]))]);
          end else
          if Matches(tmp26,Num(17),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#68#69#44#35#48#37#36#52#104#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(18),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#68#69#41#44#65#92#110)]);
          end else
          if Matches(tmp26,Num(19),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#67#32#68#69#92#110)]);
          end else
          if Matches(tmp26,Num(20),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#67#32#68#92#110)]);
          end else
          if Matches(tmp26,Num(21),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#69#67#32#68#92#110)]);
          end else
          if Matches(tmp26,Num(22),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#68#44#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(23),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#76#65#92#110)]);
          end else
          if Matches(tmp26,Num(24),nil) then begin
            if Binary('=',v4,v8).V.Truth then begin
              H.Call('StdIO.print',[TextValue(#74#82#32#32#76#37#36#52#104#92#110),Binary('+',v21,proc23([]))]);
            end
            else begin
              H.Call('StdIO.print',[TextValue(#46#66#89#84#69#32#48#49#56#104#92#110)]);
            end;
          end else
          if Matches(tmp26,Num(25),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#72#76#44#68#69#92#110)]);
          end else
          if Matches(tmp26,Num(26),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#65#44#40#68#69#41#92#110)]);
          end else
          if Matches(tmp26,Num(27),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#69#67#32#68#69#92#110)]);
          end else
          if Matches(tmp26,Num(28),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#67#32#69#92#110)]);
          end else
          if Matches(tmp26,Num(29),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#69#67#32#69#92#110)]);
          end else
          if Matches(tmp26,Num(30),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#69#44#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(31),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#82#65#92#110)]);
          end else
          if Matches(tmp26,Num(32),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#82#32#32#78#90#44#76#37#36#52#104#92#110),Binary('+',v21,proc23([]))]);
          end else
          if Matches(tmp26,Num(33),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#72#76#44#35#48#37#36#52#104#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(34),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#37#36#52#104#104#41#44#72#76#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(35),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#67#32#72#76#92#110)]);
          end else
          if Matches(tmp26,Num(36),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#67#32#72#92#110)]);
          end else
          if Matches(tmp26,Num(37),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#69#67#32#72#92#110)]);
          end else
          if Matches(tmp26,Num(38),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#72#44#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(39),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#65#65#92#110)]);
          end else
          if Matches(tmp26,Num(40),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#82#32#32#90#44#76#37#36#52#104#92#110),Binary('+',v21,proc23([]))]);
          end else
          if Matches(tmp26,Num(41),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#72#76#44#72#76#92#110)]);
          end else
          if Matches(tmp26,Num(42),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#72#76#41#44#40#37#36#52#104#104#41#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(43),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#69#67#32#72#76#92#110)]);
          end else
          if Matches(tmp26,Num(44),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#67#32#76#92#110)]);
          end else
          if Matches(tmp26,Num(45),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#69#67#32#76#92#110)]);
          end else
          if Matches(tmp26,Num(46),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#76#44#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(47),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#80#76#92#110)]);
          end else
          if Matches(tmp26,Num(48),nil) then begin
            if Binary('=',v4,v8).V.Truth then begin
              H.Call('StdIO.print',[TextValue(#74#82#32#32#78#67#44#76#37#36#52#104#92#110),Binary('+',v21,proc23([]))]);
            end
            else begin
              H.Call('StdIO.print',[TextValue(#46#66#89#84#69#32#48#51#48#104#92#110)]);
            end;
          end else
          if Matches(tmp26,Num(49),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#83#80#44#35#48#37#36#52#104#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(50),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#37#36#52#104#104#41#44#65#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(51),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#67#32#83#80#92#110)]);
          end else
          if Matches(tmp26,Num(52),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#67#32#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(53),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#69#67#32#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(54),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#72#76#41#44#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(55),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#67#70#92#110)]);
          end else
          if Matches(tmp26,Num(56),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#82#32#32#67#44#76#37#36#52#104#92#110),Binary('+',v21,proc23([]))]);
          end else
          if Matches(tmp26,Num(57),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#72#76#44#83#80#92#110)]);
          end else
          if Matches(tmp26,Num(58),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#65#44#40#37#36#52#104#104#41#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(59),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#69#67#32#83#80#92#110)]);
          end else
          if Matches(tmp26,Num(60),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#67#32#65#92#110)]);
          end else
          if Matches(tmp26,Num(61),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#69#67#32#65#92#110)]);
          end else
          if Matches(tmp26,Num(62),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#65#44#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(63),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#67#70#92#110)]);
          end else
          if Matches(tmp26,Num(64),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#66#44#66#92#110)]);
          end else
          if Matches(tmp26,Num(65),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#66#44#67#92#110)]);
          end else
          if Matches(tmp26,Num(66),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#66#44#68#92#110)]);
          end else
          if Matches(tmp26,Num(67),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#66#44#69#92#110)]);
          end else
          if Matches(tmp26,Num(68),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#66#44#72#92#110)]);
          end else
          if Matches(tmp26,Num(69),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#66#44#76#92#110)]);
          end else
          if Matches(tmp26,Num(70),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#66#44#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(71),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#66#44#65#92#110)]);
          end else
          if Matches(tmp26,Num(72),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#67#44#66#92#110)]);
          end else
          if Matches(tmp26,Num(73),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#67#44#67#92#110)]);
          end else
          if Matches(tmp26,Num(74),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#67#44#68#92#110)]);
          end else
          if Matches(tmp26,Num(75),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#67#44#69#92#110)]);
          end else
          if Matches(tmp26,Num(76),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#67#44#72#92#110)]);
          end else
          if Matches(tmp26,Num(77),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#67#44#76#92#110)]);
          end else
          if Matches(tmp26,Num(78),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#67#44#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(79),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#67#44#65#92#110)]);
          end else
          if Matches(tmp26,Num(80),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#68#44#66#92#110)]);
          end else
          if Matches(tmp26,Num(81),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#68#44#67#92#110)]);
          end else
          if Matches(tmp26,Num(82),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#68#44#68#92#110)]);
          end else
          if Matches(tmp26,Num(83),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#68#44#69#92#110)]);
          end else
          if Matches(tmp26,Num(84),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#68#44#72#92#110)]);
          end else
          if Matches(tmp26,Num(85),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#68#44#76#92#110)]);
          end else
          if Matches(tmp26,Num(86),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#68#44#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(87),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#68#44#65#92#110)]);
          end else
          if Matches(tmp26,Num(88),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#69#44#66#92#110)]);
          end else
          if Matches(tmp26,Num(89),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#69#44#67#92#110)]);
          end else
          if Matches(tmp26,Num(90),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#69#44#68#92#110)]);
          end else
          if Matches(tmp26,Num(91),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#69#44#69#92#110)]);
          end else
          if Matches(tmp26,Num(92),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#69#44#72#92#110)]);
          end else
          if Matches(tmp26,Num(93),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#69#44#76#92#110)]);
          end else
          if Matches(tmp26,Num(94),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#69#44#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(95),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#69#44#65#92#110)]);
          end else
          if Matches(tmp26,Num(96),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#72#44#66#92#110)]);
          end else
          if Matches(tmp26,Num(97),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#72#44#67#92#110)]);
          end else
          if Matches(tmp26,Num(98),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#72#44#68#92#110)]);
          end else
          if Matches(tmp26,Num(99),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#72#44#69#92#110)]);
          end else
          if Matches(tmp26,Num(100),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#72#44#72#92#110)]);
          end else
          if Matches(tmp26,Num(101),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#72#44#76#92#110)]);
          end else
          if Matches(tmp26,Num(102),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#72#44#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(103),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#72#44#65#92#110)]);
          end else
          if Matches(tmp26,Num(104),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#76#44#66#92#110)]);
          end else
          if Matches(tmp26,Num(105),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#76#44#67#92#110)]);
          end else
          if Matches(tmp26,Num(106),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#76#44#68#92#110)]);
          end else
          if Matches(tmp26,Num(107),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#76#44#69#92#110)]);
          end else
          if Matches(tmp26,Num(108),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#76#44#72#92#110)]);
          end else
          if Matches(tmp26,Num(109),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#76#44#76#92#110)]);
          end else
          if Matches(tmp26,Num(110),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#76#44#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(111),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#76#44#65#92#110)]);
          end else
          if Matches(tmp26,Num(112),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#72#76#41#44#66#92#110)]);
          end else
          if Matches(tmp26,Num(113),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#72#76#41#44#67#92#110)]);
          end else
          if Matches(tmp26,Num(114),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#72#76#41#44#68#92#110)]);
          end else
          if Matches(tmp26,Num(115),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#72#76#41#44#69#92#110)]);
          end else
          if Matches(tmp26,Num(116),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#72#76#41#44#72#92#110)]);
          end else
          if Matches(tmp26,Num(117),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#72#76#41#44#76#92#110)]);
          end else
          if Matches(tmp26,Num(118),nil) then begin
            H.Call('StdIO.print',[TextValue(#72#65#76#84#92#110)]);
          end else
          if Matches(tmp26,Num(119),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#40#72#76#41#44#65#92#110)]);
          end else
          if Matches(tmp26,Num(120),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#65#44#66#92#110)]);
          end else
          if Matches(tmp26,Num(121),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#65#44#67#92#110)]);
          end else
          if Matches(tmp26,Num(122),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#65#44#68#92#110)]);
          end else
          if Matches(tmp26,Num(123),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#65#44#69#92#110)]);
          end else
          if Matches(tmp26,Num(124),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#65#44#72#92#110)]);
          end else
          if Matches(tmp26,Num(125),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#65#44#76#92#110)]);
          end else
          if Matches(tmp26,Num(126),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#65#44#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(127),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#65#44#65#92#110)]);
          end else
          if Matches(tmp26,Num(128),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#66#92#110)]);
          end else
          if Matches(tmp26,Num(129),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#67#92#110)]);
          end else
          if Matches(tmp26,Num(130),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#68#92#110)]);
          end else
          if Matches(tmp26,Num(131),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#69#92#110)]);
          end else
          if Matches(tmp26,Num(132),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#72#92#110)]);
          end else
          if Matches(tmp26,Num(133),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#76#92#110)]);
          end else
          if Matches(tmp26,Num(134),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(135),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#65#92#110)]);
          end else
          if Matches(tmp26,Num(136),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#67#32#66#92#110)]);
          end else
          if Matches(tmp26,Num(137),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#67#32#67#92#110)]);
          end else
          if Matches(tmp26,Num(138),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#67#32#68#92#110)]);
          end else
          if Matches(tmp26,Num(139),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#67#32#69#92#110)]);
          end else
          if Matches(tmp26,Num(140),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#67#32#72#92#110)]);
          end else
          if Matches(tmp26,Num(141),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#67#32#76#92#110)]);
          end else
          if Matches(tmp26,Num(142),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#67#32#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(143),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#67#32#65#92#110)]);
          end else
          if Matches(tmp26,Num(144),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#85#66#32#66#92#110)]);
          end else
          if Matches(tmp26,Num(145),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#85#66#32#67#92#110)]);
          end else
          if Matches(tmp26,Num(146),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#85#66#32#68#92#110)]);
          end else
          if Matches(tmp26,Num(147),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#85#66#32#69#92#110)]);
          end else
          if Matches(tmp26,Num(148),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#85#66#32#72#92#110)]);
          end else
          if Matches(tmp26,Num(149),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#85#66#32#76#92#110)]);
          end else
          if Matches(tmp26,Num(150),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#85#66#32#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(151),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#85#66#32#65#92#110)]);
          end else
          if Matches(tmp26,Num(152),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#66#67#32#66#92#110)]);
          end else
          if Matches(tmp26,Num(153),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#66#67#32#67#92#110)]);
          end else
          if Matches(tmp26,Num(154),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#66#67#32#68#92#110)]);
          end else
          if Matches(tmp26,Num(155),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#66#67#32#69#92#110)]);
          end else
          if Matches(tmp26,Num(156),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#66#67#32#72#92#110)]);
          end else
          if Matches(tmp26,Num(157),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#66#67#32#76#92#110)]);
          end else
          if Matches(tmp26,Num(158),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#66#67#32#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(159),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#66#67#32#65#92#110)]);
          end else
          if Matches(tmp26,Num(160),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#78#68#32#66#92#110)]);
          end else
          if Matches(tmp26,Num(161),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#78#68#32#67#92#110)]);
          end else
          if Matches(tmp26,Num(162),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#78#68#32#68#92#110)]);
          end else
          if Matches(tmp26,Num(163),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#78#68#32#69#92#110)]);
          end else
          if Matches(tmp26,Num(164),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#78#68#32#72#92#110)]);
          end else
          if Matches(tmp26,Num(165),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#78#68#32#76#92#110)]);
          end else
          if Matches(tmp26,Num(166),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#78#68#32#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(167),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#78#68#32#65#92#110)]);
          end else
          if Matches(tmp26,Num(168),nil) then begin
            H.Call('StdIO.print',[TextValue(#88#79#82#32#66#92#110)]);
          end else
          if Matches(tmp26,Num(169),nil) then begin
            H.Call('StdIO.print',[TextValue(#88#79#82#32#67#92#110)]);
          end else
          if Matches(tmp26,Num(170),nil) then begin
            H.Call('StdIO.print',[TextValue(#88#79#82#32#68#92#110)]);
          end else
          if Matches(tmp26,Num(171),nil) then begin
            H.Call('StdIO.print',[TextValue(#88#79#82#32#69#92#110)]);
          end else
          if Matches(tmp26,Num(172),nil) then begin
            H.Call('StdIO.print',[TextValue(#88#79#82#32#72#92#110)]);
          end else
          if Matches(tmp26,Num(173),nil) then begin
            H.Call('StdIO.print',[TextValue(#88#79#82#32#76#92#110)]);
          end else
          if Matches(tmp26,Num(174),nil) then begin
            H.Call('StdIO.print',[TextValue(#88#79#82#32#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(175),nil) then begin
            H.Call('StdIO.print',[TextValue(#88#79#82#32#65#92#110)]);
          end else
          if Matches(tmp26,Num(176),nil) then begin
            H.Call('StdIO.print',[TextValue(#79#82#32#32#66#92#110)]);
          end else
          if Matches(tmp26,Num(177),nil) then begin
            H.Call('StdIO.print',[TextValue(#79#82#32#32#67#92#110)]);
          end else
          if Matches(tmp26,Num(178),nil) then begin
            H.Call('StdIO.print',[TextValue(#79#82#32#32#68#92#110)]);
          end else
          if Matches(tmp26,Num(179),nil) then begin
            H.Call('StdIO.print',[TextValue(#79#82#32#32#69#92#110)]);
          end else
          if Matches(tmp26,Num(180),nil) then begin
            H.Call('StdIO.print',[TextValue(#79#82#32#32#72#92#110)]);
          end else
          if Matches(tmp26,Num(181),nil) then begin
            H.Call('StdIO.print',[TextValue(#79#82#32#32#76#92#110)]);
          end else
          if Matches(tmp26,Num(182),nil) then begin
            H.Call('StdIO.print',[TextValue(#79#82#32#32#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(183),nil) then begin
            H.Call('StdIO.print',[TextValue(#79#82#32#32#65#92#110)]);
          end else
          if Matches(tmp26,Num(184),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#79#77#32#66#92#110)]);
          end else
          if Matches(tmp26,Num(185),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#79#77#32#67#92#110)]);
          end else
          if Matches(tmp26,Num(186),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#79#77#32#68#92#110)]);
          end else
          if Matches(tmp26,Num(187),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#79#77#32#69#92#110)]);
          end else
          if Matches(tmp26,Num(188),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#79#77#32#72#92#110)]);
          end else
          if Matches(tmp26,Num(189),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#79#77#32#76#92#110)]);
          end else
          if Matches(tmp26,Num(190),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#79#77#32#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(191),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#79#77#32#65#92#110)]);
          end else
          if Matches(tmp26,Num(192),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#69#84#32#78#90#92#110)]);
          end else
          if Matches(tmp26,Num(193),nil) then begin
            H.Call('StdIO.print',[TextValue(#80#79#80#32#66#67#92#110)]);
          end else
          if Matches(tmp26,Num(194),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#80#32#78#90#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(195),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#80#32#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(196),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#65#76#76#32#78#90#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(197),nil) then begin
            H.Call('StdIO.print',[TextValue(#80#85#83#72#32#66#67#92#110)]);
          end else
          if Matches(tmp26,Num(198),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#68#32#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(199),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#83#84#32#48#92#110)]);
          end else
          if Matches(tmp26,Num(200),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#69#84#32#90#92#110)]);
          end else
          if Matches(tmp26,Num(201),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#69#84#92#110)]);
          end else
          if Matches(tmp26,Num(202),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#80#32#90#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(203),nil) then begin
            H.Call('StdIO.print',[TextValue(#46#66#89#84#69#32#48#67#66#104#92#110)]);
          end else
          if Matches(tmp26,Num(204),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#65#76#76#32#90#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(205),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#65#76#76#32#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(206),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#68#67#32#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(207),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#83#84#32#56#92#110)]);
          end else
          if Matches(tmp26,Num(208),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#69#84#32#78#67#92#110)]);
          end else
          if Matches(tmp26,Num(209),nil) then begin
            H.Call('StdIO.print',[TextValue(#80#79#80#32#68#69#92#110)]);
          end else
          if Matches(tmp26,Num(210),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#80#32#78#67#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(211),nil) then begin
            H.Call('StdIO.print',[TextValue(#79#85#84#32#40#37#36#50#104#104#41#44#65#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(212),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#65#76#76#32#78#67#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(213),nil) then begin
            H.Call('StdIO.print',[TextValue(#80#85#83#72#32#68#69#92#110)]);
          end else
          if Matches(tmp26,Num(214),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#85#66#32#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(215),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#83#84#32#49#48#104#92#110)]);
          end else
          if Matches(tmp26,Num(216),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#69#84#32#67#92#110)]);
          end else
          if Matches(tmp26,Num(217),nil) then begin
            H.Call('StdIO.print',[TextValue(#69#88#88#92#110)]);
          end else
          if Matches(tmp26,Num(218),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#80#32#67#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(219),nil) then begin
            H.Call('StdIO.print',[TextValue(#73#78#32#65#44#40#37#36#50#104#104#41#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(220),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#65#76#76#32#67#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(221),nil) then begin
            H.Call('StdIO.print',[TextValue(#46#66#89#84#69#32#48#68#68#104#92#110)]);
          end else
          if Matches(tmp26,Num(222),nil) then begin
            H.Call('StdIO.print',[TextValue(#83#66#67#32#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(223),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#83#84#32#50#48#104#92#110)]);
          end else
          if Matches(tmp26,Num(224),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#69#84#32#80#79#92#110)]);
          end else
          if Matches(tmp26,Num(225),nil) then begin
            H.Call('StdIO.print',[TextValue(#80#79#80#32#72#76#92#110)]);
          end else
          if Matches(tmp26,Num(226),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#80#32#80#79#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(227),nil) then begin
            H.Call('StdIO.print',[TextValue(#69#88#32#40#83#80#41#44#72#76#92#110)]);
          end else
          if Matches(tmp26,Num(228),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#65#76#76#32#80#79#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(229),nil) then begin
            H.Call('StdIO.print',[TextValue(#80#85#83#72#32#72#76#92#110)]);
          end else
          if Matches(tmp26,Num(230),nil) then begin
            H.Call('StdIO.print',[TextValue(#65#78#68#32#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(231),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#83#84#32#50#48#104#92#110)]);
          end else
          if Matches(tmp26,Num(232),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#69#84#32#80#69#92#110)]);
          end else
          if Matches(tmp26,Num(233),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#80#32#40#72#76#41#92#110)]);
          end else
          if Matches(tmp26,Num(234),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#80#32#80#69#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(235),nil) then begin
            H.Call('StdIO.print',[TextValue(#69#88#32#68#69#44#72#76#92#110)]);
          end else
          if Matches(tmp26,Num(236),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#65#76#76#32#80#69#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(237),nil) then begin
            H.Call('StdIO.print',[TextValue(#46#66#89#84#69#32#48#68#68#104#92#110)]);
          end else
          if Matches(tmp26,Num(238),nil) then begin
            H.Call('StdIO.print',[TextValue(#88#79#82#32#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(239),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#83#84#32#50#56#104#92#110)]);
          end else
          if Matches(tmp26,Num(240),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#69#84#32#80#92#110)]);
          end else
          if Matches(tmp26,Num(241),nil) then begin
            H.Call('StdIO.print',[TextValue(#80#79#80#32#65#70#92#110)]);
          end else
          if Matches(tmp26,Num(242),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#80#32#80#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(243),nil) then begin
            H.Call('StdIO.print',[TextValue(#68#73#92#110)]);
          end else
          if Matches(tmp26,Num(244),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#65#76#76#32#80#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(245),nil) then begin
            H.Call('StdIO.print',[TextValue(#80#85#83#72#32#65#70#92#110)]);
          end else
          if Matches(tmp26,Num(246),nil) then begin
            H.Call('StdIO.print',[TextValue(#79#82#32#32#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(247),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#83#84#32#51#48#104#92#110)]);
          end else
          if Matches(tmp26,Num(248),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#69#84#32#77#92#110)]);
          end else
          if Matches(tmp26,Num(249),nil) then begin
            H.Call('StdIO.print',[TextValue(#76#68#32#32#83#80#44#72#76#92#110)]);
          end else
          if Matches(tmp26,Num(250),nil) then begin
            H.Call('StdIO.print',[TextValue(#74#80#32#77#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(251),nil) then begin
            H.Call('StdIO.print',[TextValue(#69#73#92#110)]);
          end else
          if Matches(tmp26,Num(252),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#65#76#76#32#77#44#76#37#36#52#104#92#110),Binary('+',proc22([]),Binary('*',proc22([]),Num(256)))]);
          end else
          if Matches(tmp26,Num(253),nil) then begin
            H.Call('StdIO.print',[TextValue(#46#66#89#84#69#32#48#70#68#104#92#110)]);
          end else
          if Matches(tmp26,Num(254),nil) then begin
            H.Call('StdIO.print',[TextValue(#67#79#77#32#35#48#37#36#50#104#104#92#110),proc22([])]);
          end else
          if Matches(tmp26,Num(255),nil) then begin
            H.Call('StdIO.print',[TextValue(#82#83#84#32#51#56#104#92#110)]);
          end else
          raise EMxFault.Create('CASE range');
        end
        else
        if Binary('=',v2.V.Item(v21.V.N),v7).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#32#32#32#32#32#32#32#32#46#66#89#84#69#32#48#37#36#50#104#104),proc22([])]);
          v25.V.Put(Num(1));
          while Bool(Binary('<',v25,Num(8)).V.Truth and Binary('=',v2.V.Item(v21.V.N),v7).V.Truth).V.Truth do begin
            ExCheckpoint;
            H.Call('StdIO.print',[TextValue(#44#48#37#36#50#104#104),proc22([])]);
            Builtin('INC',[v25]);
          end;
          H.Call('StdIO.print',[TextValue(#92#110)]);
        end;
      end;
    end;
    function proc27(const A: array of ICell): ICell; { help }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#97#115#56#48#32#60#102#105#108#101#32#110#97#109#101#62#32#123#32#60#112#114#111#103#114#97#109#32#101#110#116#114#121#32#97#100#100#114#101#115#115#62#32#125#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#122#56#48#32#97#115#115#101#109#98#108#101#114#46#92#110)]);
      Builtin('HALT',[]);
    end;
    function proc28(const A: array of ICell): ICell; { io_chk }
    begin
      Result := nil;
      CheckCount(A,0);
      if H.Lookup('BIO.done').V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#70#105#108#101#32#34#37#115#34#44#32#37#37#115#46#92#110),H.Lookup('tskArgs.words').V.Item(Num(0).V.N)]);
      Builtin('HALT',[Num(1)]);
    end;
  begin
    Result := nil;
    v1 := Vector(Num(65535).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v2 := Vector(Num(65535).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v3 := Vector(Num(65535).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v4 := Scalar('INTEGER');
    v5 := Character(0);
    v6 := Character(1);
    v7 := Character(2);
    v8 := Num(0);
    v9 := Num(1);
    v10 := Num(2);
    v29 := Scalar('INTEGER');
    v30 := Scalar('INTEGER');
    v31 := Scalar('INTEGER');
    v32 := Scalar('BOOLEAN');
    v33 := H.NewValue('BIO.FILE');
    H.Call('Terminal.print',[TextValue(#122#56#48#32#97#115#115#101#109#98#108#101#114#44#32#118#32#50#53#45#68#101#99#45#57#48#92#110)]);
    v29.V.Put(Num(0));
    tmp34 := Builtin('HIGH',[v1]).V.N;
    tmp35 := Num(1).V.N;
    while InLoop(v29,tmp34,tmp35) do begin
      ExCheckpoint;
      v1.V.Item(v29.V.N).V.Put(Character(255));
      v2.V.Item(v29.V.N).V.Put(v5);
      Advance(v29,tmp35);
    end;
    v3.V.Put(v2);
    v4.V.Put(v9);
    if Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      proc27([]);
      Builtin('HALT',[]);
    end;
    H.Call('BIO.open',[v33,H.Lookup('tskArgs.words').V.Item(Num(0).V.N),TextValue(#114)]);
    proc28([]);
    if Unary('NOT',H.Call('tskArgs.number',[TextValue(#101#111#102),v30])).V.Truth then begin
      v30.V.Put(H.Call('BIO.eof',[v33]));
    end;
    if Binary('>',v30,Builtin('BYTES',[v1])).V.Truth then begin
      v30.V.Put(Builtin('BYTES',[v1]));
    end;
    if Binary('<',v30,Num(0)).V.Truth then begin
      v30.V.Put(Num(0));
    end;
    if Binary('<=',v30,Num(12288)).V.Truth then begin
      H.Call('BIO.read',[v33,Builtin('ADR',[v1]),v30]);
      proc28([]);
      v29.V.Put(Num(0));
      tmp36 := Binary('-',v30,Num(1)).V.N;
      tmp37 := Num(1).V.N;
      while InLoop(v29,tmp36,tmp37) do begin
        ExCheckpoint;
        v2.V.Item(v29.V.N).V.Put(v7);
        Advance(v29,tmp37);
      end;
    end
    else begin
      H.Call('BIO.read',[v33,Builtin('ADR',[v1]),Num(12288)]);
      proc28([]);
      v29.V.Put(Num(0));
      tmp38 := Num(12287).V.N;
      tmp39 := Num(1).V.N;
      while InLoop(v29,tmp38,tmp39) do begin
        ExCheckpoint;
        v2.V.Item(v29.V.N).V.Put(v7);
        Advance(v29,tmp39);
      end;
      H.Call('BIO.read',[v33,Binary('+',Builtin('ADR',[v1]),Num(8192)),Binary('-',v30,Num(12288))]);
      proc28([]);
      v29.V.Put(Num(32768));
      tmp40 := Binary('+',Num(20479),v30).V.N;
      tmp41 := Num(1).V.N;
      while InLoop(v29,tmp40,tmp41) do begin
        ExCheckpoint;
        v2.V.Item(v29.V.N).V.Put(v7);
        Advance(v29,tmp41);
      end;
    end;
    H.Call('BIO.close',[v33]);
    proc28([]);
    if Binary('>',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      v29.V.Put(Num(1));
      tmp42 := Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N;
      tmp43 := Num(1).V.N;
      while InLoop(v29,tmp42,tmp43) do begin
        ExCheckpoint;
        v31.V.Put(Num(0));
        H.Call('Strings.iscan',[v30,H.Lookup('tskArgs.words').V.Item(v29.V.N),v31,v32]);
        if Bool(Bool(Bool(v32.V.Truth and Binary('=',H.Lookup('tskArgs.words').V.Item(v29.V.N).V.Item(v31.V.N),Character(0)).V.Truth).V.Truth and Binary('>=',v30,Num(0)).V.Truth).V.Truth and Binary('<=',v30,Builtin('HIGH',[v1])).V.Truth).V.Truth then begin
          proc16([v30]);
        end
        else begin
          H.Call('Terminal.print',[TextValue(#73#110#118#97#108#105#100#32#110#117#109#98#101#114#58#32#34#37#115#34#46#92#110),H.Lookup('tskArgs.words').V.Item(v29.V.N)]);
          Builtin('HALT',[Num(1)]);
        end;
        Advance(v29,tmp43);
      end;
    end
    else begin
      proc16([Num(0)]);
    end;
    proc20([]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.close','BIO.done','BIO.eof','BIO.error','BIO.open','BIO.read','StdIO.print','Strings.iscan','Terminal.perror','Terminal.print','tskArgs.number','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
