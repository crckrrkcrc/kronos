unit E7004;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { E7004 }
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
    v34: ICell;
    v35: ICell;
    v36: ICell;
    v37: ICell;
    v38: ICell;
    v39: ICell;
    v40: ICell;
    v41: ICell;
    v42: ICell;
    v43: ICell;
    v50: ICell;
    v51: ICell;
    v62: ICell;
    v63: ICell;
    function p22(const A: array of ICell): ICell; { inp? }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('E7004.CODE.inp?.9dd6be5294',A);
    end;
    function p23(const A: array of ICell): ICell; { out! }
    var
      v24: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v24:=A[0].V.Clone;
      Result:=H.Call('E7004.CODE.out!.41ed453fed',A);
    end;
    function p25(const A: array of ICell): ICell; { out? }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('E7004.CODE.out?.13bca5405d',A);
    end;
    function p26(const A: array of ICell): ICell; { inp! }
    var
      v27: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v27:=A[0].V.Clone;
      Result:=H.Call('E7004.CODE.inp!.7b1df596d9',A);
    end;
    function p28(const A: array of ICell): ICell; { put }
    var
      v29: ICell;
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v29:=A[0].V.Clone;
      v30:=Scalar('INTEGER');
      v31:=Scalar('INTEGER');
      v31.V.Put(p25([]));
      if ArcBinary('=',v18,v17).V.Truth then begin
        v30.V.Put(v16);
      end
      else begin
        v30.V.Put(ArcBinary('+',v18,Num(1)));
      end;
      if ArcBinary('=',v30,v31).V.Truth then begin
        Exit;
      end;
      StoreValue(v15.V.Deref.V.Item(v18.V.N),v29);
      v18.V.Put(v30);
      p26([v18]);
    end;
    function p32(const A: array of ICell): ICell; { out }
    var
      v33: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v33:=A[0].V.Clone;
      H.Lookup('E7004.Ch').V.Put(v33);
    end;
    function p44(const A: array of ICell): ICell; { lamp }
    var
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v45:=Scalar('CHAR');
      v45.V.Put(Character(224));
      v43.V.Put(Bool(ArcBinary('#',v38,v39).V.Truth or v34.V.Truth));
      v41.V.Put(ArcBinary('#',v35,v36));
      v42.V.Put(Bool(ArcBinary('#',ArcBinary('#',v35,v36),v37).V.Truth or v34.V.Truth));
      if v43.V.Truth then begin
        Builtin('INCL',[CastTo(Scalar('BITSET'),v45),Num(0)]);
      end;
      if v41.V.Truth then begin
        Builtin('INCL',[CastTo(Scalar('BITSET'),v45),Num(1)]);
      end;
      if v42.V.Truth then begin
        Builtin('INCL',[CastTo(Scalar('BITSET'),v45),Num(2)]);
      end;
      if v40.V.Truth then begin
        Builtin('INCL',[CastTo(Scalar('BITSET'),v45),Num(3)]);
      end;
      p28([v45]);
    end;
    function p46(const A: array of ICell): ICell; { cap }
    var
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v47:=A[0].V.Clone;
      if v42.V.Truth then begin
        v47.V.Put(CastTo(Scalar('CHAR'),ArcBinary('/',CastTo(Scalar('BITSET'),v47),AddRange(Scalar('BITSET'),Num(5),nil))));
      end;
      if v34.V.Truth then begin
        v47.V.Put(CastTo(Scalar('CHAR'),ArcBinary('*',CastTo(Scalar('BITSET'),v47),AddRange(Scalar('BITSET'),Num(0),Num(4)))));
      end;
      p32([v47]);
    end;
    function p48(const A: array of ICell): ICell; { ctr }
    var
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v49:=A[0].V.Clone;
      if v34.V.Truth then begin
        v49.V.Put(CastTo(Scalar('CHAR'),ArcBinary('*',CastTo(Scalar('BITSET'),v49),AddRange(Scalar('BITSET'),Num(0),Num(4)))));
      end;
      p32([v49]);
    end;
    function p52(const A: array of ICell): ICell; { get }
    var
      v53: ICell;
      v54: ICell;
      tmp56: ICell;
      tmp57: ICell;
      function p55(const A: array of ICell): ICell; { rp }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('=',v50,Character(0)).V.Truth then begin
          v51.V.Put(ArcBinary('+',H.Call('Scheduler.Ticker',[]),Num(30)));
        end
        else begin
          v51.V.Put(ArcBinary('+',H.Call('Scheduler.Ticker',[]),Num(5)));
        end;
        v50.V.Put(CastTo(Scalar('CHAR'),ArcBinary('*',CastTo(Scalar('BITSET'),v53),AddRange(Scalar('BITSET'),Num(0),Num(6)))));
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v53:=Scalar('CHAR');
      v54:=Scalar('INTEGER');
      v54.V.Put(p22([]));
      if ArcBinary('=',v54,v21).V.Truth then begin
        if ArcBinary('=',v50,Character(0)).V.Truth then begin
          Exit;
        end;
        if ArcBinary('<',H.Call('Scheduler.Ticker',[]),v51).V.Truth then begin
          Exit;
        end;
        Builtin('INC',[v51,Num(5)]);
        v53.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[v50]),Num(128))));
      end
      else begin
        v53.V.Put(v15.V.Deref.V.Item(v21.V.N));
        if ArcBinary('>=',v53,Character(128)).V.Truth then begin
          v50.V.Put(Character(0));
        end;
        if ArcBinary('=',v21,v20).V.Truth then begin
          v21.V.Put(v19);
        end
        else begin
          Builtin('INC',[v21]);
        end;
        p23([v21]);
      end;
      if ArcBinary('>=',v53,Character(128)).V.Truth then begin
        tmp56 := ArcBinary('-',Builtin('ORD',[v53]),Num(128)).V.Clone;
        if Matches(tmp56,Num(103),nil) then begin
          v34.V.Put(Bool(True));
          p44([]);
        end else
        if Matches(tmp56,Num(100),nil) or Matches(tmp56,Num(46),nil) then begin
          v35.V.Put(Bool(True));
          p44([]);
        end else
        if Matches(tmp56,Num(108),nil) then begin
          v38.V.Put(Bool(True));
          p44([]);
        end else
        if Matches(tmp56,Num(102),nil) then begin
          v37.V.Put(ArcUnary('NOT',v37));
          p44([]);
        end else
        if Matches(tmp56,Num(101),nil) then begin
          v36.V.Put(ArcUnary('NOT',v36));
          p44([]);
        end else
        if Matches(tmp56,Num(52),nil) then begin
          v39.V.Put(ArcUnary('NOT',v39));
          p44([]);
        end else
        if Matches(tmp56,Num(32),nil) then begin
          v40.V.Put(ArcUnary('NOT',v40));
          p44([]);
        end else
        if Matches(tmp56,Num(96),nil) then begin
          p32([Character(27)]);
        end else
        if Matches(tmp56,Num(99),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#33)]);
          end
          else begin
            p32([TextValue(#49)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(104),nil) then begin
          if v41.V.Truth then begin
            p48([TextValue(#64)]);
          end
          else begin
            p32([TextValue(#50)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(112),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#35)]);
          end
          else begin
            p32([TextValue(#51)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(121),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#36)]);
          end
          else begin
            p32([TextValue(#52)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(120),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#37)]);
          end
          else begin
            p32([TextValue(#53)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(89),nil) then begin
          if v41.V.Truth then begin
            p48([TextValue(#94)]);
          end
          else begin
            p32([TextValue(#54)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(81),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#38)]);
          end
          else begin
            p32([TextValue(#55)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(72),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#42)]);
          end
          else begin
            p32([TextValue(#56)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(64),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#40)]);
          end
          else begin
            p32([TextValue(#57)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(65),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#41)]);
          end
          else begin
            p32([TextValue(#48)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(56),nil) then begin
          if v41.V.Truth then begin
            p48([TextValue(#95)]);
          end
          else begin
            p32([TextValue(#45)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(59),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#43)]);
          end
          else begin
            p32([TextValue(#61)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(48),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#126)]);
          end
          else begin
            p32([TextValue(#96)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(51),nil) then begin
          p32([Character(3)]);
        end else
        if Matches(tmp56,Num(40),nil) then begin
          p32([Character(8)]);
          p55([]);
        end else
        if Matches(tmp56,Num(107),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#113)]);
          end
          else begin
            p46([TextValue(#202)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(109),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#119)]);
          end
          else begin
            p46([TextValue(#195)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(115),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#101)]);
          end
          else begin
            p46([TextValue(#213)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(123),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#114)]);
          end
          else begin
            p46([TextValue(#203)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(88),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#116)]);
          end
          else begin
            p46([TextValue(#197)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(80),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#121)]);
          end
          else begin
            p46([TextValue(#206)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(83),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#117)]);
          end
          else begin
            p46([TextValue(#199)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(75),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#105)]);
          end
          else begin
            p46([TextValue(#219)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(77),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#111)]);
          end
          else begin
            p46([TextValue(#221)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(67),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#112)]);
          end
          else begin
            p46([TextValue(#218)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(61),nil) then begin
          if v43.V.Truth then begin
            if v41.V.Truth then begin
              p32([TextValue(#123)]);
            end
            else begin
              p48([TextValue(#91)]);
            end;
          end
          else begin
            p46([TextValue(#200)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(53),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#125)]);
          end
          else begin
            p48([TextValue(#93)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(43),nil) then begin
          p32([Character(10)]);
          p55([]);
        end else
        if Matches(tmp56,Num(45),nil) then begin
          p32([Character(13)]);
          p55([]);
        end else
        if Matches(tmp56,Num(111),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#97)]);
          end
          else begin
            p46([TextValue(#198)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(117),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#115)]);
          end
          else begin
            p46([TextValue(#217)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(125),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#100)]);
          end
          else begin
            p46([TextValue(#215)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(93),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#102)]);
          end
          else begin
            p46([TextValue(#193)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(91),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#103)]);
          end
          else begin
            p46([TextValue(#208)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(85),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#104)]);
          end
          else begin
            p46([TextValue(#210)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(79),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#106)]);
          end
          else begin
            p46([TextValue(#207)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(71),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#107)]);
          end
          else begin
            p46([TextValue(#204)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(69),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#108)]);
          end
          else begin
            p46([TextValue(#196)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(63),nil) then begin
          if v43.V.Truth then begin
            if v41.V.Truth then begin
              p32([TextValue(#58)]);
            end
            else begin
              p32([TextValue(#59)]);
            end;
          end
          else begin
            p46([TextValue(#214)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(62),nil) then begin
          if v43.V.Truth then begin
            if v41.V.Truth then begin
              p32([TextValue(#34)]);
            end
            else begin
              p32([TextValue(#39)]);
            end;
          end
          else begin
            p46([TextValue(#220)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(54),nil) then begin
          p32([Character(136)]);
          p55([]);
        end else
        if Matches(tmp56,Num(55),nil) then begin
          if v42.V.Truth then begin
            p32([Character(255)]);
          end
          else begin
            p32([Character(223)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(110),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#124)]);
          end
          else begin
            p48([TextValue(#92)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(118),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#122)]);
          end
          else begin
            p46([TextValue(#209)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(119),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#120)]);
          end
          else begin
            p46([TextValue(#222)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(127),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#99)]);
          end
          else begin
            p46([TextValue(#211)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(95),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#118)]);
          end
          else begin
            p46([TextValue(#205)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(86),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#98)]);
          end
          else begin
            p46([TextValue(#201)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(87),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#110)]);
          end
          else begin
            p46([TextValue(#212)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(78),nil) then begin
          if v43.V.Truth then begin
            p46([TextValue(#109)]);
          end
          else begin
            p46([TextValue(#216)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(76),nil) then begin
          if v43.V.Truth then begin
            if v41.V.Truth then begin
              p32([TextValue(#60)]);
            end
            else begin
              p32([TextValue(#44)]);
            end;
          end
          else begin
            p46([TextValue(#194)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(70),nil) then begin
          if v43.V.Truth then begin
            if v41.V.Truth then begin
              p32([TextValue(#62)]);
            end
            else begin
              p32([TextValue(#46)]);
            end;
          end
          else begin
            p46([TextValue(#192)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(68),nil) then begin
          if v41.V.Truth then begin
            p32([TextValue(#63)]);
          end
          else begin
            p32([TextValue(#47)]);
          end;
          p55([]);
        end else
        if Matches(tmp56,Num(60),nil) then begin
          p32([Character(26)]);
        end else
        if Matches(tmp56,Num(84),nil) then begin
          p32([TextValue(#32)]);
          p55([]);
        end else
        if Matches(tmp56,Num(29),nil) then begin
          p32([Character(129)]);
          p55([]);
        end else
        if Matches(tmp56,Num(22),nil) then begin
          p32([Character(130)]);
          p55([]);
        end else
        if Matches(tmp56,Num(23),nil) then begin
          p32([Character(131)]);
          p55([]);
        end else
        if Matches(tmp56,Num(30),nil) then begin
          p32([Character(132)]);
          p55([]);
        end else
        if Matches(tmp56,Num(16),nil) then begin
          p32([Character(9)]);
          p55([]);
        end else
        if Matches(tmp56,Num(27),nil) then begin
          p32([Character(137)]);
          p55([]);
        end else
        if Matches(tmp56,Num(25),nil) then begin
          p32([Character(144)]);
          p55([]);
        end else
        if Matches(tmp56,Num(19),nil) then begin
          p32([Character(146)]);
          p55([]);
        end else
        if Matches(tmp56,Num(24),nil) then begin
          p32([Character(148)]);
          p55([]);
        end else
        if Matches(tmp56,Num(17),nil) then begin
          p32([Character(127)]);
          p55([]);
        end else
        if Matches(tmp56,Num(26),nil) then begin
          p32([Character(143)]);
          p55([]);
        end else
        if Matches(tmp56,Num(10),nil) then begin
          p32([Character(153)]);
          p55([]);
        end else
        if Matches(tmp56,Num(8),nil) then begin
          p32([Character(134)]);
          p55([]);
        end else
        if Matches(tmp56,Num(126),nil) then begin
          p32([Character(133)]);
          p55([]);
        end else
        if Matches(tmp56,Num(3),nil) then begin
          p32([Character(142)]);
          p55([]);
        end else
        if Matches(tmp56,Num(57),nil) then begin
          p32([Character(154)]);
          p55([]);
        end else
        if Matches(tmp56,Num(50),nil) then begin
          p32([Character(155)]);
          p55([]);
        end else
        if Matches(tmp56,Num(49),nil) then begin
          p32([Character(156)]);
          p55([]);
        end else
        if Matches(tmp56,Num(42),nil) then begin
          p32([Character(157)]);
          p55([]);
        end else
        if Matches(tmp56,Num(11),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#55)]);
          end;
        end else
        if Matches(tmp56,Num(5),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#56)]);
          end;
        end else
        if Matches(tmp56,Num(35),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#57)]);
          end;
        end else
        if Matches(tmp56,Num(37),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#42)]);
          end;
        end else
        if Matches(tmp56,Num(13),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#52)]);
          end;
        end else
        if Matches(tmp56,Num(7),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#53)]);
          end;
        end else
        if Matches(tmp56,Num(6),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#54)]);
          end;
        end else
        if Matches(tmp56,Num(39),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#45)]);
          end;
        end else
        if Matches(tmp56,Num(15),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#49)]);
          end;
        end else
        if Matches(tmp56,Num(14),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#50)]);
          end;
        end else
        if Matches(tmp56,Num(4),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#51)]);
          end;
        end else
        if Matches(tmp56,Num(38),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#43)]);
          end;
        end else
        if Matches(tmp56,Num(12),nil) then begin
          if v40.V.Truth then begin
            p32([TextValue(#48)]);
          end;
        end else
        if Matches(tmp56,Num(36),nil) then begin
          if v40.V.Truth then begin
            p32([Character(13)]);
          end;
        end else
        begin
        end;
      end
      else begin
        tmp57 := Builtin('ORD',[v53]).V.Clone;
        if Matches(tmp57,Num(103),nil) then begin
          v34.V.Put(Bool(False));
          p44([]);
        end else
        if Matches(tmp57,Num(100),nil) or Matches(tmp57,Num(46),nil) then begin
          v35.V.Put(Bool(False));
          p44([]);
        end else
        if Matches(tmp57,Num(108),nil) then begin
          v38.V.Put(Bool(False));
          p44([]);
        end else
        begin
          if ArcBinary('=',v53,v50).V.Truth then begin
            v50.V.Put(Character(0));
          end;
        end;
      end;
    end;
    function p58(const A: array of ICell): ICell; { Word16 }
    var
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v59:=A[0].V.Clone;
      Exit(ArcBinary('+',CastTo(Scalar('INTEGER'),v15.V.Deref.V.Item(v59.V.N)),ArcBinary('*',Num(256),CastTo(Scalar('INTEGER'),v15.V.Deref.V.Item(ArcBinary('+',v59,Num(1)).V.N)))).V.Clone);
    end;
    function p60(const A: array of ICell): ICell; { WordBCB }
    var
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v61:=A[0].V.Clone;
      Exit(ArcBinary('+',CastTo(Scalar('INTEGER'),H.Lookup('E7004.BCB_word_adr').V.Deref.V.Item(v61.V.N)),ArcBinary('*',Num(256),CastTo(Scalar('INTEGER'),H.Lookup('E7004.BCB_word_adr').V.Deref.V.Item(ArcBinary('+',v61,Num(1)).V.N)))).V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Num(0);
    v2:=Num(1);
    v3:=Num(2);
    v4:=Num(4);
    v5:=Num(6);
    v6:=Num(8);
    v7:=Num(10);
    v8:=Num(12);
    v9:=Num(13);
    v10:=Num(14);
    v11:=Num(16);
    v12:=Num(18);
    v13:=Num(20);
    v14:=Num(22);
    v15:=Scalar('ADDRESS');
    v16:=Scalar('INTEGER');
    v17:=Scalar('INTEGER');
    v18:=Scalar('INTEGER');
    v19:=Scalar('INTEGER');
    v20:=Scalar('INTEGER');
    v21:=Scalar('INTEGER');
    v34:=Scalar('BOOLEAN');
    v35:=Scalar('BOOLEAN');
    v36:=Scalar('BOOLEAN');
    v37:=Scalar('BOOLEAN');
    v38:=Scalar('BOOLEAN');
    v39:=Scalar('BOOLEAN');
    v40:=Scalar('BOOLEAN');
    v41:=Scalar('BOOLEAN');
    v42:=Scalar('BOOLEAN');
    v43:=Scalar('BOOLEAN');
    v50:=Scalar('CHAR');
    v51:=Scalar('INTEGER');
    v62:=Scalar('INTEGER');
    v63:=Scalar('INTEGER');
    v63.V.Put(Num(13));
    v15.V.Put(CastTo(Scalar('ADDRESS'),Num(770048)));
    v62.V.Put(ArcBinary('+',Num(32784),ArcBinary('*',Num(4),v63)));
    if Bool(ArcBinary('#',v15.V.Deref.V.Item(ArcBinary('+',v62,Num(2)).V.N),Character(1)).V.Truth and ArcBinary('#',v15.V.Deref.V.Item(ArcBinary('+',v62,Num(2)).V.N),Character(2)).V.Truth).V.Truth then begin
      Builtin('HALT',[Num(1)]);
    end;
    H.Lookup('E7004.BCB_i_byte_adr').V.Put(ArcBinary('+',p58([v62]),Num(3080192)));
    H.Lookup('E7004.BCB_o_byte_adr').V.Put(ArcBinary('+',H.Lookup('E7004.BCB_i_byte_adr'),Num(12)));
    H.Lookup('E7004.BCB_word_adr').V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('DIV',H.Lookup('E7004.BCB_i_byte_adr'),Num(4))));
    v16.V.Put(p60([v13]));
    v19.V.Put(p60([v6]));
    v17.V.Put(p60([v14]));
    v20.V.Put(p60([v7]));
    v18.V.Put(p60([v10]));
    v21.V.Put(p60([v4]));
    H.Lookup('E7004.Ch').V.Put(Character(0));
    v50.V.Put(Character(0));
    v51.V.Put(Num(0));
    v34.V.Put(Bool(False));
    v35.V.Put(Bool(False));
    v36.V.Put(Bool(False));
    v37.V.Put(Bool(False));
    v38.V.Put(Bool(False));
    v39.V.Put(Bool(True));
    v40.V.Put(Bool(False));
    p44([]);
    if Entry='inp?' then Exit(p22(Args));
    if Entry='out!' then Exit(p23(Args));
    if Entry='out?' then Exit(p25(Args));
    if Entry='inp!' then Exit(p26(Args));
    if Entry='put' then Exit(p28(Args));
    if Entry='out' then Exit(p32(Args));
    if Entry='lamp' then Exit(p44(Args));
    if Entry='cap' then Exit(p46(Args));
    if Entry='ctr' then Exit(p48(Args));
    if Entry='get' then Exit(p52(Args));
    if Entry='Word16' then Exit(p58(Args));
    if Entry='WordBCB' then Exit(p60(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['E7004.BCB_i_byte_adr']);
  H.Require(['E7004.BCB_o_byte_adr']);
  H.Require(['E7004.BCB_word_adr']);
  H.Require(['E7004.CODE.inp!.7b1df596d9']);
  H.Require(['E7004.CODE.inp?.9dd6be5294']);
  H.Require(['E7004.CODE.out!.41ed453fed']);
  H.Require(['E7004.CODE.out?.13bca5405d']);
  H.Require(['E7004.Ch']);
  H.Require(['Scheduler.Ticker']);
  Result:=Main([]);
end;
end.
