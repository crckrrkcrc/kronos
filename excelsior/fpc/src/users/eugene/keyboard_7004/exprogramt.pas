unit ExProgramt;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { t }
  var
    v3: ICell; { ctrl }
    v4: ICell; { shft }
    v5: ICell; { shftlock }
    v6: ICell; { capslock }
    v7: ICell; { lat }
    v8: ICell; { latlock }
    v9: ICell; { numlock }
    v10: ICell; { SH }
    v11: ICell; { CP }
    v12: ICell; { LT }
    function proc1(const A: array of ICell): ICell; { out }
    var
      v2: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,1);
      v2 := A[0].V.Clone;
      H.Call('Terminal.SetTermNo',[Num(0)]);
      if Binary('<',v2,Character(32)).V.Truth then begin
        H.Call('Terminal.Write',[TextValue(#94)]);
        v2.V.Put(Builtin('CHAR',[Binary('+',Builtin('BITSET',[v2]),AddRange(Scalar('BITSET'),Num(6),nil))]));
      end;
      if Bool(Binary('>=',v2,Character(128)).V.Truth and Binary('<',v2,Character(160)).V.Truth).V.Truth then begin
        H.Call('Terminal.Write',[TextValue(#126)]);
        v2.V.Put(Builtin('CHAR',[Binary('+',Binary('-',Builtin('BITSET',[v2]),AddRange(Scalar('BITSET'),Num(7),nil)),AddRange(Scalar('BITSET'),Num(6),nil))]));
      end;
      H.Call('Terminal.Write',[v2]);
      H.Call('Terminal.SetTermNo',[Num(3)]);
    end;
    function proc13(const A: array of ICell): ICell; { lamp }
    var
      v14: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,0);
      v14 := Scalar('CHAR');
      v14.V.Put(Character(224));
      v12.V.Put(Bool(Binary('#',v7,v8).V.Truth or v3.V.Truth));
      v10.V.Put(Binary('#',v4,v5));
      v11.V.Put(Bool(Binary('#',Binary('#',v4,v5),v6).V.Truth or v3.V.Truth));
      if v12.V.Truth then begin
        Builtin('INCL',[Builtin('BITSET',[v14]),Num(0)]);
      end;
      if v10.V.Truth then begin
        Builtin('INCL',[Builtin('BITSET',[v14]),Num(1)]);
      end;
      if v11.V.Truth then begin
        Builtin('INCL',[Builtin('BITSET',[v14]),Num(2)]);
      end;
      if v9.V.Truth then begin
        Builtin('INCL',[Builtin('BITSET',[v14]),Num(3)]);
      end;
      H.Call('Terminal.Write',[v14]);
    end;
    function proc15(const A: array of ICell): ICell; { cap }
    var
      v16: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,1);
      v16 := A[0].V.Clone;
      if v11.V.Truth then begin
        v16.V.Put(Builtin('CHAR',[Binary('/',Builtin('BITSET',[v16]),AddRange(Scalar('BITSET'),Num(5),nil))]));
      end;
      if v3.V.Truth then begin
        v16.V.Put(Builtin('CHAR',[Binary('*',Builtin('BITSET',[v16]),AddRange(Scalar('BITSET'),Num(0),Num(4)))]));
      end;
      proc1([v16]);
    end;
    function proc17(const A: array of ICell): ICell; { ctr }
    var
      v18: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,1);
      v18 := A[0].V.Clone;
      if v3.V.Truth then begin
        v18.V.Put(Builtin('CHAR',[Binary('*',Builtin('BITSET',[v18]),AddRange(Scalar('BITSET'),Num(0),Num(4)))]));
      end;
      proc1([v18]);
    end;
    function proc19(const A: array of ICell): ICell; { in }
    var
      v20: ICell; { c }
      tmp21: ICell;
      tmp22: ICell;
    begin
      Result := nil;
      CheckCount(A,1);
      v20 := A[0].V.Clone;
      if Binary('>=',v20,Character(128)).V.Truth then begin
        tmp21 := Binary('-',Builtin('ORD',[v20]),Num(128)).V.Clone;
        if Matches(tmp21,Num(103),nil) then begin
          v3.V.Put(Bool(True));
          proc13([]);
        end else
        if Matches(tmp21,Num(100),nil) or Matches(tmp21,Num(46),nil) then begin
          v4.V.Put(Bool(True));
          proc13([]);
        end else
        if Matches(tmp21,Num(108),nil) then begin
          v7.V.Put(Bool(True));
          proc13([]);
        end else
        if Matches(tmp21,Num(102),nil) then begin
          v6.V.Put(Unary('NOT',v6));
          proc13([]);
        end else
        if Matches(tmp21,Num(101),nil) then begin
          v5.V.Put(Unary('NOT',v5));
          proc13([]);
        end else
        if Matches(tmp21,Num(52),nil) then begin
          v8.V.Put(Unary('NOT',v8));
          proc13([]);
        end else
        if Matches(tmp21,Num(32),nil) then begin
          v9.V.Put(Unary('NOT',v9));
          proc13([]);
        end else
        if Matches(tmp21,Num(96),nil) then begin
          proc1([Character(27)]);
        end else
        if Matches(tmp21,Num(99),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#33)]);
          end
          else begin
            proc1([TextValue(#49)]);
          end;
        end else
        if Matches(tmp21,Num(104),nil) then begin
          if v10.V.Truth then begin
            proc17([TextValue(#64)]);
          end
          else begin
            proc1([TextValue(#50)]);
          end;
        end else
        if Matches(tmp21,Num(112),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#35)]);
          end
          else begin
            proc1([TextValue(#51)]);
          end;
        end else
        if Matches(tmp21,Num(121),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#36)]);
          end
          else begin
            proc1([TextValue(#52)]);
          end;
        end else
        if Matches(tmp21,Num(120),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#37)]);
          end
          else begin
            proc1([TextValue(#53)]);
          end;
        end else
        if Matches(tmp21,Num(89),nil) then begin
          if v10.V.Truth then begin
            proc17([TextValue(#94)]);
          end
          else begin
            proc1([TextValue(#54)]);
          end;
        end else
        if Matches(tmp21,Num(81),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#38)]);
          end
          else begin
            proc1([TextValue(#55)]);
          end;
        end else
        if Matches(tmp21,Num(72),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#42)]);
          end
          else begin
            proc1([TextValue(#56)]);
          end;
        end else
        if Matches(tmp21,Num(64),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#40)]);
          end
          else begin
            proc1([TextValue(#57)]);
          end;
        end else
        if Matches(tmp21,Num(65),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#41)]);
          end
          else begin
            proc1([TextValue(#48)]);
          end;
        end else
        if Matches(tmp21,Num(56),nil) then begin
          if v10.V.Truth then begin
            proc17([TextValue(#95)]);
          end
          else begin
            proc1([TextValue(#45)]);
          end;
        end else
        if Matches(tmp21,Num(59),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#43)]);
          end
          else begin
            proc1([TextValue(#61)]);
          end;
        end else
        if Matches(tmp21,Num(48),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#126)]);
          end
          else begin
            proc1([TextValue(#96)]);
          end;
        end else
        if Matches(tmp21,Num(51),nil) then begin
          proc1([Character(3)]);
        end else
        if Matches(tmp21,Num(40),nil) then begin
          proc1([Character(8)]);
        end else
        if Matches(tmp21,Num(107),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#113)]);
          end
          else begin
            proc15([TextValue(#202)]);
          end;
        end else
        if Matches(tmp21,Num(109),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#119)]);
          end
          else begin
            proc15([TextValue(#195)]);
          end;
        end else
        if Matches(tmp21,Num(115),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#101)]);
          end
          else begin
            proc15([TextValue(#213)]);
          end;
        end else
        if Matches(tmp21,Num(123),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#114)]);
          end
          else begin
            proc15([TextValue(#203)]);
          end;
        end else
        if Matches(tmp21,Num(88),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#116)]);
          end
          else begin
            proc15([TextValue(#197)]);
          end;
        end else
        if Matches(tmp21,Num(80),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#121)]);
          end
          else begin
            proc15([TextValue(#206)]);
          end;
        end else
        if Matches(tmp21,Num(83),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#117)]);
          end
          else begin
            proc15([TextValue(#199)]);
          end;
        end else
        if Matches(tmp21,Num(75),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#105)]);
          end
          else begin
            proc15([TextValue(#219)]);
          end;
        end else
        if Matches(tmp21,Num(77),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#111)]);
          end
          else begin
            proc15([TextValue(#221)]);
          end;
        end else
        if Matches(tmp21,Num(67),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#112)]);
          end
          else begin
            proc15([TextValue(#218)]);
          end;
        end else
        if Matches(tmp21,Num(61),nil) then begin
          if v12.V.Truth then begin
            if v10.V.Truth then begin
              proc1([TextValue(#123)]);
            end
            else begin
              proc17([TextValue(#91)]);
            end;
          end
          else begin
            proc15([TextValue(#200)]);
          end;
        end else
        if Matches(tmp21,Num(53),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#123)]);
          end
          else begin
            proc17([TextValue(#93)]);
          end;
        end else
        if Matches(tmp21,Num(43),nil) then begin
          proc1([Character(10)]);
        end else
        if Matches(tmp21,Num(45),nil) then begin
          proc1([Character(13)]);
        end else
        if Matches(tmp21,Num(111),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#97)]);
          end
          else begin
            proc15([TextValue(#198)]);
          end;
        end else
        if Matches(tmp21,Num(117),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#115)]);
          end
          else begin
            proc15([TextValue(#217)]);
          end;
        end else
        if Matches(tmp21,Num(125),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#100)]);
          end
          else begin
            proc15([TextValue(#215)]);
          end;
        end else
        if Matches(tmp21,Num(93),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#102)]);
          end
          else begin
            proc15([TextValue(#193)]);
          end;
        end else
        if Matches(tmp21,Num(91),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#103)]);
          end
          else begin
            proc15([TextValue(#208)]);
          end;
        end else
        if Matches(tmp21,Num(85),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#104)]);
          end
          else begin
            proc15([TextValue(#210)]);
          end;
        end else
        if Matches(tmp21,Num(79),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#106)]);
          end
          else begin
            proc15([TextValue(#207)]);
          end;
        end else
        if Matches(tmp21,Num(71),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#107)]);
          end
          else begin
            proc15([TextValue(#204)]);
          end;
        end else
        if Matches(tmp21,Num(69),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#108)]);
          end
          else begin
            proc15([TextValue(#196)]);
          end;
        end else
        if Matches(tmp21,Num(63),nil) then begin
          if v12.V.Truth then begin
            if v10.V.Truth then begin
              proc1([TextValue(#58)]);
            end
            else begin
              proc1([TextValue(#59)]);
            end;
          end
          else begin
            proc15([TextValue(#214)]);
          end;
        end else
        if Matches(tmp21,Num(62),nil) then begin
          if v12.V.Truth then begin
            if v10.V.Truth then begin
              proc1([TextValue(#34)]);
            end
            else begin
              proc1([TextValue(#39)]);
            end;
          end
          else begin
            proc15([TextValue(#220)]);
          end;
        end else
        if Matches(tmp21,Num(54),nil) then begin
          proc1([Character(136)]);
        end else
        if Matches(tmp21,Num(55),nil) then begin
          if v11.V.Truth then begin
            proc1([Character(255)]);
          end
          else begin
            proc1([Character(223)]);
          end;
        end else
        if Matches(tmp21,Num(110),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#124)]);
          end
          else begin
            proc17([TextValue(#92)]);
          end;
        end else
        if Matches(tmp21,Num(118),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#122)]);
          end
          else begin
            proc15([TextValue(#209)]);
          end;
        end else
        if Matches(tmp21,Num(119),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#120)]);
          end
          else begin
            proc15([TextValue(#222)]);
          end;
        end else
        if Matches(tmp21,Num(127),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#99)]);
          end
          else begin
            proc15([TextValue(#211)]);
          end;
        end else
        if Matches(tmp21,Num(95),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#118)]);
          end
          else begin
            proc15([TextValue(#205)]);
          end;
        end else
        if Matches(tmp21,Num(86),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#98)]);
          end
          else begin
            proc15([TextValue(#201)]);
          end;
        end else
        if Matches(tmp21,Num(87),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#110)]);
          end
          else begin
            proc15([TextValue(#212)]);
          end;
        end else
        if Matches(tmp21,Num(78),nil) then begin
          if v12.V.Truth then begin
            proc15([TextValue(#109)]);
          end
          else begin
            proc15([TextValue(#216)]);
          end;
        end else
        if Matches(tmp21,Num(76),nil) then begin
          if v12.V.Truth then begin
            if v10.V.Truth then begin
              proc1([TextValue(#60)]);
            end
            else begin
              proc1([TextValue(#44)]);
            end;
          end
          else begin
            proc15([TextValue(#194)]);
          end;
        end else
        if Matches(tmp21,Num(70),nil) then begin
          if v12.V.Truth then begin
            if v10.V.Truth then begin
              proc1([TextValue(#62)]);
            end
            else begin
              proc1([TextValue(#46)]);
            end;
          end
          else begin
            proc15([TextValue(#192)]);
          end;
        end else
        if Matches(tmp21,Num(68),nil) then begin
          if v10.V.Truth then begin
            proc1([TextValue(#63)]);
          end
          else begin
            proc1([TextValue(#47)]);
          end;
        end else
        if Matches(tmp21,Num(60),nil) then begin
          proc1([Character(26)]);
        end else
        if Matches(tmp21,Num(84),nil) then begin
          proc1([TextValue(#32)]);
        end else
        if Matches(tmp21,Num(29),nil) then begin
          proc1([Character(129)]);
        end else
        if Matches(tmp21,Num(22),nil) then begin
          proc1([Character(130)]);
        end else
        if Matches(tmp21,Num(23),nil) then begin
          proc1([Character(131)]);
        end else
        if Matches(tmp21,Num(30),nil) then begin
          proc1([Character(132)]);
        end else
        if Matches(tmp21,Num(16),nil) then begin
          proc1([Character(9)]);
        end else
        if Matches(tmp21,Num(27),nil) then begin
          proc1([Character(137)]);
        end else
        if Matches(tmp21,Num(25),nil) then begin
          proc1([Character(144)]);
        end else
        if Matches(tmp21,Num(19),nil) then begin
          proc1([Character(146)]);
        end else
        if Matches(tmp21,Num(24),nil) then begin
          proc1([Character(148)]);
        end else
        if Matches(tmp21,Num(17),nil) then begin
          proc1([Character(127)]);
        end else
        if Matches(tmp21,Num(26),nil) then begin
          proc1([Character(143)]);
        end else
        if Matches(tmp21,Num(10),nil) then begin
          proc1([Character(153)]);
        end else
        if Matches(tmp21,Num(8),nil) then begin
          proc1([Character(134)]);
        end else
        if Matches(tmp21,Num(126),nil) then begin
          proc1([Character(133)]);
        end else
        if Matches(tmp21,Num(3),nil) then begin
          proc1([Character(142)]);
        end else
        if Matches(tmp21,Num(11),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#55)]);
          end;
        end else
        if Matches(tmp21,Num(5),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#56)]);
          end;
        end else
        if Matches(tmp21,Num(35),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#57)]);
          end;
        end else
        if Matches(tmp21,Num(37),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#42)]);
          end;
        end else
        if Matches(tmp21,Num(13),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#52)]);
          end;
        end else
        if Matches(tmp21,Num(7),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#53)]);
          end;
        end else
        if Matches(tmp21,Num(6),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#54)]);
          end;
        end else
        if Matches(tmp21,Num(39),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#45)]);
          end;
        end else
        if Matches(tmp21,Num(15),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#49)]);
          end;
        end else
        if Matches(tmp21,Num(14),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#50)]);
          end;
        end else
        if Matches(tmp21,Num(4),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#51)]);
          end;
        end else
        if Matches(tmp21,Num(38),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#43)]);
          end;
        end else
        if Matches(tmp21,Num(12),nil) then begin
          if v9.V.Truth then begin
            proc1([TextValue(#48)]);
          end;
        end else
        if Matches(tmp21,Num(36),nil) then begin
          if v9.V.Truth then begin
            proc1([Character(13)]);
          end;
        end else
        begin
        end;
      end
      else begin
        tmp22 := Builtin('ORD',[v20]).V.Clone;
        if Matches(tmp22,Num(103),nil) then begin
          v3.V.Put(Bool(False));
          proc13([]);
        end else
        if Matches(tmp22,Num(100),nil) or Matches(tmp22,Num(46),nil) then begin
          v4.V.Put(Bool(False));
          proc13([]);
        end else
        if Matches(tmp22,Num(108),nil) then begin
          v7.V.Put(Bool(False));
          proc13([]);
        end else
        begin
        end;
      end;
    end;
  begin
    Result := nil;
    v3 := Scalar('BOOLEAN');
    v4 := Scalar('BOOLEAN');
    v5 := Scalar('BOOLEAN');
    v6 := Scalar('BOOLEAN');
    v7 := Scalar('BOOLEAN');
    v8 := Scalar('BOOLEAN');
    v9 := Scalar('BOOLEAN');
    v10 := Scalar('BOOLEAN');
    v11 := Scalar('BOOLEAN');
    v12 := Scalar('BOOLEAN');
    v3.V.Put(Bool(False));
    v4.V.Put(Bool(False));
    v5.V.Put(Bool(False));
    v6.V.Put(Bool(False));
    v7.V.Put(Bool(False));
    v8.V.Put(Bool(True));
    v9.V.Put(Bool(False));
    H.Call('Terminal.SetTermNo',[Num(3)]);
    H.Call('Terminal.TransparentIn',[Bool(True)]);
    H.Call('Terminal.TransparentOut',[Bool(True)]);
    proc13([]);
    while True do begin
      ExCheckpoint;
      proc19([H.Call('Terminal.Read',[])]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Terminal.Read','Terminal.SetTermNo','Terminal.TransparentIn','Terminal.TransparentOut','Terminal.Write']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
