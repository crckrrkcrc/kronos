unit gd_e7004;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { gd }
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
    v67: ICell;
    function p20(const A: array of ICell): ICell; { put }
    var
      v21: ICell;
      v22: ICell;
      v23: ICell;
      tmp24: ICell;
      tmp25: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v21:=A[0].V.Clone;
      v22:=A[1].V.Clone;
      v23:=Scalar('INTEGER');
      tmp24 := v22.V.Clone;
      if Matches(tmp24,Num(0),nil) then begin
      end else
      if Matches(tmp24,Num(2),nil) then begin
        if ArcBinary('IN',Num(0),v19).V.Truth then begin
          v21.V.Put(CastTo(Scalar('CHAR'),ArcBinary('-',Builtin('ORD',[v21]),Num(64))));
        end
        else
        if ArcBinary('IN',Num(2),v19).V.Truth then begin
          if ArcBinary('#',ArcBinary('IN',Num(1),v19),ArcBinary('IN',Num(3),v19)).V.Truth then begin
            v21.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[v21]),Num(32))));
          end;
        end
        else begin
          v21.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[v21]),Num(128))));
          if ArcBinary('=',ArcBinary('IN',Num(1),v19),ArcBinary('IN',Num(3),v19)).V.Truth then begin
            v21.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[v21]),Num(32))));
          end;
        end;
      end else
      if Matches(tmp24,Num(1),nil) then begin
        if ArcBinary('IN',Num(1),v19).V.Truth then begin
          v21.V.Put(CastTo(Scalar('CHAR'),ArcBinary('-',Builtin('ORD',[v21]),Num(16))));
        end;
      end else
      if Matches(tmp24,Num(3),nil) then begin
        if ArcBinary('IN',Num(1),v19).V.Truth then begin
          v21.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[v21]),Num(16))));
        end;
      end else
      raise EMxFault.Create('CASE range');
      tmp25 := v21.V.Clone;
      if Matches(tmp25,Character(15),nil) then begin
        Builtin('INCL',[v19,Num(2)]);
        Exit;
      end else
      if Matches(tmp25,Character(14),nil) then begin
        Builtin('EXCL',[v19,Num(2)]);
        Exit;
      end else
      if Matches(tmp25,Character(3),nil) then begin
        if ArcUnary('NOT',ArcBinary('IN',v16,v2)).V.Truth then begin
          if ArcBinary('#',v11,Scalar('ADDRESS')).V.Truth then begin
            H.Call('Scheduler.Send',[v11.V.Deref]);
          end;
          Exit;
        end;
      end else
      if Matches(tmp25,Character(17),nil) then begin
        if Bool(ArcBinary('IN',v15,v2).V.Truth and v13.V.Truth).V.Truth then begin
          v13.V.Put(Bool(False));
          Exit;
        end;
      end else
      if Matches(tmp25,Character(19),nil) then begin
        if Bool(ArcBinary('IN',v15,v2).V.Truth and ArcUnary('NOT',v13).V.Truth).V.Truth then begin
          v13.V.Put(Bool(True));
          Exit;
        end;
      end else
      begin
      end;
      v23.V.Put(ArcBinary('MOD',ArcBinary('+',v4,Num(1)),ArcBinary('+',Builtin('HIGH',[v5]),Num(1))));
      if ArcBinary('#',v3,v23).V.Truth then begin
        v5.V.Item(v4.V.N).V.Put(v21);
        v4.V.Put(v23);
        H.Call('Scheduler.Send',[v8]);
      end;
    end;
    function p26(const A: array of ICell): ICell; { ipt_procKB }
    var
      v27: ICell;
      v28: ICell;
      tmp29: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v27:=Scalar('CHAR');
      v28:=Scalar('CHAR');
      while True do begin
        ExCheckpoint;
        v27.V.Put(H.Call('KB_GD.read',[]));
        if ArcBinary('=',v27,Character(180)).V.Truth then begin
          v27.V.Put(v28);
        end
        else begin
          v28.V.Put(v27);
        end;
        tmp29 := CastTo(Scalar('INTEGER'),v27).V.Clone;
        if Matches(tmp29,Num(146),nil) then begin
          p20([TextValue(#48),Num(0)]);
        end else
        if Matches(tmp29,Num(148),nil) then begin
          p20([TextValue(#46),Num(0)]);
        end else
        if Matches(tmp29,Num(149),nil) then begin
          p20([Character(13),Num(0)]);
        end else
        if Matches(tmp29,Num(150),nil) then begin
          p20([TextValue(#49),Num(0)]);
        end else
        if Matches(tmp29,Num(151),nil) then begin
          p20([TextValue(#50),Num(0)]);
        end else
        if Matches(tmp29,Num(152),nil) then begin
          p20([TextValue(#51),Num(0)]);
        end else
        if Matches(tmp29,Num(153),nil) then begin
          p20([TextValue(#52),Num(0)]);
        end else
        if Matches(tmp29,Num(154),nil) then begin
          p20([TextValue(#53),Num(0)]);
        end else
        if Matches(tmp29,Num(155),nil) then begin
          p20([TextValue(#54),Num(0)]);
        end else
        if Matches(tmp29,Num(156),nil) then begin
          p20([TextValue(#44),Num(0)]);
        end else
        if Matches(tmp29,Num(157),nil) then begin
          p20([TextValue(#55),Num(0)]);
        end else
        if Matches(tmp29,Num(158),nil) then begin
          p20([TextValue(#56),Num(0)]);
        end else
        if Matches(tmp29,Num(159),nil) then begin
          p20([TextValue(#57),Num(0)]);
        end else
        if Matches(tmp29,Num(160),nil) then begin
          p20([TextValue(#45),Num(0)]);
        end else
        if Matches(tmp29,Num(188),nil) then begin
          p20([Character(8),Num(0)]);
        end else
        if Matches(tmp29,Num(189),nil) then begin
          p20([Character(13),Num(0)]);
        end else
        if Matches(tmp29,Num(190),nil) then begin
          p20([Character(9),Num(0)]);
        end else
        if Matches(tmp29,Num(191),nil) then begin
          p20([TextValue(#59),Num(1)]);
        end else
        if Matches(tmp29,Num(192),nil) then begin
          p20([TextValue(#49),Num(1)]);
        end else
        if Matches(tmp29,Num(193),nil) then begin
          p20([TextValue(#74),Num(2)]);
        end else
        if Matches(tmp29,Num(194),nil) then begin
          p20([TextValue(#70),Num(2)]);
        end else
        if Matches(tmp29,Num(195),nil) then begin
          p20([TextValue(#81),Num(2)]);
        end else
        if Matches(tmp29,Num(253),nil) then begin
          p20([Character(223),Num(0)]);
        end else
        if Matches(tmp29,Num(197),nil) then begin
          p20([TextValue(#50),Num(1)]);
        end else
        if Matches(tmp29,Num(198),nil) then begin
          p20([TextValue(#67),Num(2)]);
        end else
        if Matches(tmp29,Num(199),nil) then begin
          p20([TextValue(#89),Num(2)]);
        end else
        if Matches(tmp29,Num(200),nil) then begin
          p20([TextValue(#94),Num(2)]);
        end else
        if Matches(tmp29,Num(202),nil) then begin
          p20([TextValue(#47),Num(3)]);
        end else
        if Matches(tmp29,Num(203),nil) then begin
          p20([TextValue(#51),Num(1)]);
        end else
        if Matches(tmp29,Num(204),nil) then begin
          p20([TextValue(#85),Num(2)]);
        end else
        if Matches(tmp29,Num(205),nil) then begin
          p20([TextValue(#87),Num(2)]);
        end else
        if Matches(tmp29,Num(206),nil) then begin
          p20([TextValue(#83),Num(2)]);
        end else
        if Matches(tmp29,Num(208),nil) then begin
          p20([TextValue(#52),Num(1)]);
        end else
        if Matches(tmp29,Num(209),nil) then begin
          p20([TextValue(#75),Num(2)]);
        end else
        if Matches(tmp29,Num(210),nil) then begin
          p20([TextValue(#65),Num(2)]);
        end else
        if Matches(tmp29,Num(211),nil) then begin
          p20([TextValue(#77),Num(2)]);
        end else
        if Matches(tmp29,Num(212),nil) then begin
          p20([TextValue(#32),Num(0)]);
        end else
        if Matches(tmp29,Num(214),nil) then begin
          p20([TextValue(#53),Num(1)]);
        end else
        if Matches(tmp29,Num(215),nil) then begin
          p20([TextValue(#69),Num(2)]);
        end else
        if Matches(tmp29,Num(216),nil) then begin
          p20([TextValue(#80),Num(2)]);
        end else
        if Matches(tmp29,Num(217),nil) then begin
          p20([TextValue(#73),Num(2)]);
        end else
        if Matches(tmp29,Num(219),nil) then begin
          p20([TextValue(#54),Num(1)]);
        end else
        if Matches(tmp29,Num(220),nil) then begin
          p20([TextValue(#78),Num(2)]);
        end else
        if Matches(tmp29,Num(221),nil) then begin
          p20([TextValue(#82),Num(2)]);
        end else
        if Matches(tmp29,Num(222),nil) then begin
          p20([TextValue(#84),Num(2)]);
        end else
        if Matches(tmp29,Num(224),nil) then begin
          p20([TextValue(#55),Num(1)]);
        end else
        if Matches(tmp29,Num(225),nil) then begin
          p20([TextValue(#71),Num(2)]);
        end else
        if Matches(tmp29,Num(226),nil) then begin
          p20([TextValue(#79),Num(2)]);
        end else
        if Matches(tmp29,Num(227),nil) then begin
          p20([TextValue(#88),Num(2)]);
        end else
        if Matches(tmp29,Num(229),nil) then begin
          p20([TextValue(#56),Num(1)]);
        end else
        if Matches(tmp29,Num(230),nil) then begin
          p20([TextValue(#91),Num(2)]);
        end else
        if Matches(tmp29,Num(231),nil) then begin
          p20([TextValue(#76),Num(2)]);
        end else
        if Matches(tmp29,Num(232),nil) then begin
          p20([TextValue(#66),Num(2)]);
        end else
        if Matches(tmp29,Num(234),nil) then begin
          p20([TextValue(#57),Num(1)]);
        end else
        if Matches(tmp29,Num(235),nil) then begin
          p20([TextValue(#93),Num(2)]);
        end else
        if Matches(tmp29,Num(236),nil) then begin
          p20([TextValue(#68),Num(2)]);
        end else
        if Matches(tmp29,Num(237),nil) then begin
          p20([TextValue(#64),Num(2)]);
        end else
        if Matches(tmp29,Num(239),nil) then begin
          p20([TextValue(#48),Num(0)]);
        end else
        if Matches(tmp29,Num(240),nil) then begin
          p20([TextValue(#90),Num(2)]);
        end else
        if Matches(tmp29,Num(241),nil) then begin
          p20([TextValue(#95),Num(0)]);
        end else
        if Matches(tmp29,Num(242),nil) then begin
          p20([TextValue(#86),Num(2)]);
        end else
        if Matches(tmp29,Num(243),nil) then begin
          p20([TextValue(#44),Num(3)]);
        end else
        if Matches(tmp29,Num(245),nil) then begin
        end else
        if Matches(tmp29,Num(246),nil) then begin
          p20([TextValue(#72),Num(2)]);
        end else
        if Matches(tmp29,Num(247),nil) then begin
          p20([TextValue(#46),Num(3)]);
        end else
        if Matches(tmp29,Num(249),nil) then begin
          p20([TextValue(#45),Num(3)]);
        end else
        if Matches(tmp29,Num(250),nil) then begin
          p20([TextValue(#58),Num(1)]);
        end else
        if Matches(tmp29,Num(251),nil) then begin
          p20([TextValue(#92),Num(2)]);
        end else
        if Matches(tmp29,Num(252),nil) then begin
        end else
        if Matches(tmp29,Num(196),nil) then begin
          p20([TextValue(#126),Num(0)]);
        end else
        if Matches(tmp29,Num(86),nil) then begin
          p20([Character(134),Num(0)]);
        end else
        if Matches(tmp29,Num(87),nil) then begin
          p20([Character(133),Num(0)]);
        end else
        if Matches(tmp29,Num(88),nil) then begin
          p20([Character(142),Num(0)]);
        end else
        if Matches(tmp29,Num(170),nil) then begin
          p20([Character(129),Num(0)]);
        end else
        if Matches(tmp29,Num(167),nil) then begin
          p20([Character(132),Num(0)]);
        end else
        if Matches(tmp29,Num(169),nil) then begin
          p20([Character(130),Num(0)]);
        end else
        if Matches(tmp29,Num(168),nil) then begin
          p20([Character(131),Num(0)]);
        end else
        if Matches(tmp29,Num(142),nil) then begin
          p20([Character(144),Num(0)]);
        end else
        if Matches(tmp29,Num(143),nil) then begin
          p20([Character(146),Num(0)]);
        end else
        if Matches(tmp29,Num(139),nil) then begin
          p20([Character(148),Num(0)]);
        end else
        if Matches(tmp29,Num(140),nil) then begin
          p20([Character(127),Num(0)]);
        end else
        if Matches(tmp29,Num(89),nil) then begin
          p20([Character(143),Num(0)]);
        end else
        if Matches(tmp29,Num(90),nil) then begin
          p20([Character(153),Num(0)]);
        end else
        if Matches(tmp29,Num(100),nil) then begin
          p20([Character(154),Num(0)]);
        end else
        if Matches(tmp29,Num(101),nil) then begin
          p20([Character(155),Num(0)]);
        end else
        if Matches(tmp29,Num(102),nil) then begin
          p20([Character(156),Num(0)]);
        end else
        if Matches(tmp29,Num(103),nil) then begin
          p20([Character(157),Num(0)]);
        end else
        if Matches(tmp29,Num(104),nil) then begin
          p20([Character(27),Num(0)]);
        end else
        if Matches(tmp29,Num(161),nil) then begin
          p20([Character(136),Num(0)]);
        end else
        if Matches(tmp29,Num(162),nil) then begin
          p20([Character(10),Num(0)]);
        end else
        if Matches(tmp29,Num(175),nil) then begin
          Builtin('INCL',[v19,Num(0)]);
        end else
        if Matches(tmp29,Num(174),nil) then begin
          Builtin('INCL',[v19,Num(1)]);
        end else
        if Matches(tmp29,Num(179),nil) then begin
          Builtin('EXCL',[v19,Num(0)]);
          Builtin('EXCL',[v19,Num(1)]);
        end else
        if Matches(tmp29,Num(176),nil) then begin
          v19.V.Put(ArcBinary('/',v19,AddRange(Scalar('BITSET'),Num(3),nil)));
        end else
        if Matches(tmp29,Num(178),nil) then begin
          v19.V.Put(ArcBinary('/',v19,AddRange(Scalar('BITSET'),Num(2),nil)));
        end else
        begin
        end;
      end;
    end;
    function p30(const A: array of ICell): ICell; { DrvRd }
    var
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
      tmp36: Integer;
      tmp37: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v31:=A[0].V.Clone;
      v32:=A[1].V.Clone;
      v33:=A[2].V.Clone;
      v34:=A[3].V.Clone;
      v35:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v6]);
      v35.V.Put(Num(0));
      tmp36 := ArcBinary('-',v34,Num(1)).V.N;
      tmp37 := Num(1).V.N;
      while InLoop(v35,tmp36,tmp37) do begin
        ExCheckpoint;
        H.Call('Scheduler.Wait?1',[v8]);
        StoreValue(v33.V.Deref.V.Item(v35.V.N),v5.V.Item(v3.V.N));
        v3.V.Put(ArcBinary('MOD',ArcBinary('+',v3,Num(1)),ArcBinary('+',Builtin('HIGH',[v5]),Num(1))));
        H.Call('Scheduler.?0',[]);
        Advance(v35,tmp37);
      end;
      H.Call('Scheduler.ExitGate',[v6]);
      Exit(Bool(False).V.Clone);
    end;
    function p38(const A: array of ICell): ICell; { DrvWr }
    var
      v39: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v39:=A[0].V.Clone;
      v40:=A[1].V.Clone;
      v41:=A[2].V.Clone;
      v42:=A[3].V.Clone;
      H.Call('Scheduler.EnterGate',[v7]);
      H.Call('Scheduler.?1',[]);
      while v13.V.Truth do begin
        ExCheckpoint;
        H.Call('Scheduler.Sleep',[]);
      end;
      H.Call('SCR_GD.write',[v41.V.Deref,v42]);
      H.Call('Scheduler.ExitGate',[v7]);
      H.Call('Scheduler.?0',[]);
      Exit(Bool(False).V.Clone);
    end;
    function p43(const A: array of ICell): ICell; { finish }
    begin
      Result:=nil;
      CheckCount(A,0);
      if H.Call('FsDrv.RemDriver',[v12]).V.Truth then begin
      end;
      H.Call('KB_GD.stop',[]);
      if ArcBinary('=',H.Call('Scheduler.KillProcess',[v14.V.Deref.V.Field('pp')]),Num(0)).V.Truth then begin
      end;
    end;
    function p44(const A: array of ICell): ICell; { InitTT }
    var
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v45:=Scalar('INTEGER');
      v46:=Scalar('INTEGER');
      v47:=Scalar('BOOLEAN');
      v48:=Scalar('ADDRESS');
      v49:=Scalar('BITSET');
      v3.V.Put(Num(0));
      v4.V.Put(Num(0));
      H.Call('Scheduler.InitGate',[v6]);
      H.Call('Scheduler.InitSignal',[v8]);
      v11.V.Put(Scalar('ADDRESS'));
      v2.V.Put(AddRange(Scalar('BITSET'),v15,nil));
      v13.V.Put(Bool(False));
      v19.V.Put(AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(3),nil));
      v14.V.Put(H.Call('Scheduler.MakeProcess',[Callback(@p26),Builtin('ADR',[v9]),Builtin('SIZE',[v9])]));
      H.Call('Scheduler.Start',[v14]);
      H.Call('Resource.Final',[Callback(@p43)]);
    end;
    function p50(const A: array of ICell): ICell; { DrvCFE }
    var
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
      tmp57: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v51:=A[0].V.Clone;
      v52:=A[1].V.Clone;
      v53:=A[2].V.Clone;
      v54:=Scalar('INTEGER');
      v55:=Scalar('INTEGER');
      v56:=Scalar('BITSET');
      tmp57 := v52.V.Clone;
      if Matches(tmp57,Num(4),nil) then begin
        p44([]);
      end else
      if Matches(tmp57,Num(8),nil) then begin
        if p30([Num(0),Num(0),v53,Num(1)]).V.Truth then begin
        end;
      end else
      if Matches(tmp57,Num(9),nil) then begin
        if p38([Num(0),Num(0),Builtin('ADR',[v53]),Num(1)]).V.Truth then begin
        end;
      end else
      if Matches(tmp57,Num(10),nil) then begin
      end else
      if Matches(tmp57,Num(19),nil) then begin
        H.Call('Scheduler.EnterGate',[v6]);
        H.Call('Scheduler.Wait?1',[v8]);
        H.Call('Scheduler.Send',[v8]);
        H.Call('Scheduler.?0',[]);
        H.Call('Scheduler.ExitGate',[v6]);
      end else
      if Matches(tmp57,Num(21),nil) then begin
        Builtin('INCL',[v2,CastTo(Scalar('INTEGER'),v53.V.Deref)]);
      end else
      if Matches(tmp57,Num(22),nil) then begin
        Builtin('EXCL',[v2,CastTo(Scalar('INTEGER'),v53.V.Deref)]);
        if ArcBinary('=',v53.V.Deref,v15).V.Truth then begin
          v13.V.Put(Bool(False));
        end;
      end else
      if Matches(tmp57,Num(23),nil) then begin
        H.Call('Scheduler.EnterGate',[v6]);
        if ArcBinary('>',CastTo(Scalar('INTEGER'),v8),Num(0)).V.Truth then begin
          StoreValue(v53.V.Deref,Num(0));
        end
        else begin
          StoreValue(v53.V.Deref,ArcUnary('-',CastTo(Scalar('INTEGER'),v8)));
        end;
        H.Call('Scheduler.ExitGate',[v6]);
      end else
      if Matches(tmp57,Num(28),nil) then begin
        H.Call('Scheduler.EnterGate',[v6]);
        v55.V.Put(v53.V.Deref);
        if ArcBinary('>',CastTo(Scalar('INTEGER'),v8),Num(0)).V.Truth then begin
          StoreValue(v53.V.Deref,Num(0));
          Builtin('INC',[v53]);
          StoreValue(v53.V.Deref,Num(0));
          H.Call('Scheduler.ExitGate',[v6]);
          Exit(Bool(False).V.Clone);
        end
        else begin
          StoreValue(v53.V.Deref,ArcUnary('-',CastTo(Scalar('INTEGER'),v8)));
          v54.V.Put(v53.V.Deref);
        end;
        Builtin('INC',[v53]);
        if ArcBinary('>',v55,v54).V.Truth then begin
          StoreValue(v53.V.Deref,Num(0));
        end
        else begin
          v55.V.Put(ArcBinary('MOD',ArcBinary('+',v3,v55),ArcBinary('+',Builtin('HIGH',[v5]),Num(1))));
          StoreValue(v53.V.Deref,v5.V.Item(v55.V.N));
        end;
        H.Call('Scheduler.ExitGate',[v6]);
      end else
      if Matches(tmp57,Num(24),nil) then begin
        StoreValue(v53.V.Deref,v11);
      end else
      if Matches(tmp57,Num(25),nil) then begin
        v11.V.Put(v53);
      end else
      if Matches(tmp57,Num(26),nil) then begin
        StoreValue(v53.V.Deref,v1);
      end else
      if Matches(tmp57,Num(27),nil) then begin
      end else
      begin
        Exit(H.Lookup('FsPublic.NoSuchCFE').V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p58(const A: array of ICell): ICell; { help }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#103#100#58#32#101#114#114#111#114#32#105#110#32#112#97#114#97#109#101#116#101#114#115#46#92#110)]);
      Builtin('HALT',[]);
    end;
    function p59(const A: array of ICell): ICell; { parms }
    var
      v60: ICell;
      v61: ICell;
      v62: ICell;
      v63: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v60:=Scalar('ADDRESS');
      v61:=H.NewValue('Scheduler.ProcessId');
      v62:=Scalar('INTEGER');
      v63:=Scalar('INTEGER');
      v61.V.Put(H.Call('Scheduler.MyTask',[]));
      v62.V.Put(Num(0));
      v63.V.Put(Num(0));
      v60.V.Put(v61.V.Deref.V.Field('ParmLink'));
      while Bool(ArcBinary('<',v63,Builtin('HIGH',[v60.V.Deref])).V.Truth and ArcBinary('=',v60.V.Deref.V.Item(v63.V.N),TextValue(#32)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v63]);
      end;
      if ArcBinary('#',v60.V.Deref.V.Item(v63.V.N),Character(0)).V.Truth then begin
        while Bool(Bool(Bool(ArcBinary('<',v62,Builtin('HIGH',[v12])).V.Truth and ArcBinary('<=',v63,Builtin('HIGH',[v60.V.Deref])).V.Truth).V.Truth and ArcBinary('#',v60.V.Deref.V.Item(v63.V.N),Character(0)).V.Truth).V.Truth and ArcBinary('#',v60.V.Deref.V.Item(v63.V.N),TextValue(#32)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v12.V.Item(v62.V.N).V.Put(v60.V.Deref.V.Item(v63.V.N));
          Builtin('INC',[v63]);
          Builtin('INC',[v62]);
        end;
        if ArcBinary('#',v62,Num(2)).V.Truth then begin
          p58([]);
        end;
        v12.V.Item(Num(2).V.N).V.Put(Character(0));
        v63.V.Put(H.Call('Image.PeekNum',[v60.V.Deref,v63,v10]));
        if ArcBinary('<',v63,Num(0)).V.Truth then begin
          p58([]);
        end;
      end
      else begin
        v10.V.Put(Num(0));
        v12.V.Put(TextValue(#116#116));
      end;
    end;
    function p64(const A: array of ICell): ICell; { init_driver }
    var
      v65: ICell;
      v66: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v65:=Scalar('BOOLEAN');
      v66:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      H.Call('Scheduler.InitGate',[v6]);
      H.Call('Scheduler.InitGate',[v7]);
      p59([]);
      v65.V.Put(H.Call('FsDrv.IamDriver',[v12,AddRange(Scalar('BITSET'),v10,nil),H.Lookup('gd.serial'),Callback(@p30),Callback(@p38),Callback(@p50)]));
      if v65.V.Truth then begin
        H.Call('FsPublic.VisFSerr',[v65,v66]);
        H.Call('Terminal.print',[TextValue(#103#100#58#32#37#115#92#110),v66]);
        Builtin('HALT',[Num(1)]);
      end;
      v65.V.Put(H.Call('TTYs.IamTerminal',[v10,v12]));
      if v65.V.Truth then begin
        H.Call('FsPublic.VisFSerr',[v65,v66]);
        H.Call('Terminal.print',[TextValue(#103#100#58#32#37#115#92#110),v66]);
        Builtin('HALT',[Num(1)]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(2);
    v2:=Scalar('BITSET');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v6:=H.NewValue('Scheduler.Gate');
    v7:=H.NewValue('Scheduler.Gate');
    v8:=H.NewValue('Scheduler.Signal');
    v9:=ArcVector(Num(0),Num(299),Scalar('WORD'));
    v10:=Scalar('INTEGER');
    v11:=Scalar('ADDRESS');
    v12:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
    v13:=Scalar('BOOLEAN');
    v14:=H.NewValue('Scheduler.ProcessId');
    v15:=Num(2);
    v16:=Num(5);
    v17:=Num(7);
    v18:=Num(8);
    v19:=Scalar('BITSET');
    v67:=H.NewValue('Scheduler.Signal');
    p64([]);
    H.Call('Scheduler.InitSignal',[v67]);
    H.Call('Scheduler.Wait',[v67]);
    if Entry='put' then Exit(p20(Args));
    if Entry='ipt_procKB' then Exit(p26(Args));
    if Entry='DrvRd' then Exit(p30(Args));
    if Entry='DrvWr' then Exit(p38(Args));
    if Entry='finish' then Exit(p43(Args));
    if Entry='InitTT' then Exit(p44(Args));
    if Entry='DrvCFE' then Exit(p50(Args));
    if Entry='help' then Exit(p58(Args));
    if Entry='parms' then Exit(p59(Args));
    if Entry='init_driver' then Exit(p64(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['FsDrv.IamDriver']);
  H.Require(['FsDrv.RemDriver']);
  H.Require(['FsPublic.NoSuchCFE']);
  H.Require(['FsPublic.VisFSerr']);
  H.Require(['Image.PeekNum']);
  H.Require(['KB_GD.read']);
  H.Require(['KB_GD.stop']);
  H.Require(['Resource.Final']);
  H.Require(['SCR_GD.write']);
  H.Require(['Scheduler.?0']);
  H.Require(['Scheduler.?1']);
  H.Require(['Scheduler.EnterGate']);
  H.Require(['Scheduler.ExitGate']);
  H.Require(['Scheduler.Gate']);
  H.Require(['Scheduler.InitGate']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.KillProcess']);
  H.Require(['Scheduler.MakeProcess']);
  H.Require(['Scheduler.MyTask']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Scheduler.Send']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Sleep']);
  H.Require(['Scheduler.Start']);
  H.Require(['Scheduler.Wait']);
  H.Require(['Scheduler.Wait?1']);
  H.Require(['TTYs.IamTerminal']);
  H.Require(['Terminal.print']);
  H.Require(['gd.serial']);
  Result:=Main([]);
end;
end.
