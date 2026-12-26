unit ExProgramtxc;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { txc }
  var
    v1: ICell; { pc }
    v2: ICell; { kr }
    v4: ICell; { r_fil }
    v5: ICell; { r_buf }
    v6: ICell; { r_pos }
    v7: ICell; { r_bp }
    v8: ICell; { r_eof }
    v9: ICell; { r_hb }
    v15: ICell; { w_fil }
    v16: ICell; { w_buf }
    v17: ICell; { w_bp }
    v18: ICell; { w_hb }
    v31: ICell; { To }
    v32: ICell; { From }
    function proc3(const A: array of ICell): ICell; { check }
    begin
      Result := nil;
      CheckCount(A,0);
      if H.Lookup('BIO.done').V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#34#37#115#34#58#32#37#37#115#92#110),H.Lookup('BIO.ename')]);
      Builtin('HALT',[Num(1)]);
    end;
    function proc10(const A: array of ICell): ICell; { init_read }
    var
      v11: ICell; { len }
    begin
      Result := nil;
      CheckCount(A,0);
      v11 := Scalar('INTEGER');
      v7.V.Put(Num(0));
      v6.V.Put(Num(0));
      v8.V.Put(H.Call('BIO.eof',[v4]));
      v11.V.Put(Binary('-',v8,v6));
      if Binary('>',v11,v9).V.Truth then begin
        v11.V.Put(v9);
      end;
      H.Call('BIO.get',[v4,v5,v11]);
      proc3([]);
    end;
    function proc12(const A: array of ICell): ICell; { get }
    var
      v13: ICell; { ch }
      v14: ICell; { len }
    begin
      Result := nil;
      CheckCount(A,1);
      v13 := A[0];
      v14 := Scalar('INTEGER');
      if Binary('=',v6,v8).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v13.V.Put(v5.V.Item(v7.V.N));
      Builtin('INC',[v7]);
      Builtin('INC',[v6]);
      if Binary('>',v7,Builtin('HIGH',[v5])).V.Truth then begin
        v14.V.Put(Binary('-',v8,v6));
        if Binary('>',v14,v9).V.Truth then begin
          v14.V.Put(v9);
        end;
        H.Call('BIO.get',[v4,v5,v14]);
        proc3([]);
        v7.V.Put(Num(0));
      end;
      Exit(Bool(True).V.Clone);
    end;
    function proc19(const A: array of ICell): ICell; { init_write }
    begin
      Result := nil;
      CheckCount(A,0);
      v17.V.Put(Num(0));
    end;
    function proc20(const A: array of ICell): ICell; { put }
    var
      v21: ICell; { ch }
    begin
      Result := nil;
      CheckCount(A,1);
      v21 := A[0].V.Clone;
      v16.V.Item(v17.V.N).V.Put(v21);
      Builtin('INC',[v17]);
      if Binary('>',v17,v18).V.Truth then begin
        H.Call('BIO.put',[v15,v16,v18]);
        proc3([]);
        v17.V.Put(Num(0));
      end;
    end;
    function proc22(const A: array of ICell): ICell; { finish }
    begin
      Result := nil;
      CheckCount(A,0);
      if Binary('#',v17,Num(0)).V.Truth then begin
        H.Call('BIO.put',[v15,v16,v17]);
        v17.V.Put(Num(0));
        proc3([]);
      end;
    end;
    function proc23(const A: array of ICell): ICell; { help }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#32#32#34#116#120#99#34#32#32#116#101#120#116#32#99#111#110#118#101#114#116#101#114#32#117#116#105#108#105#116#121#32#32#32#40#99#41#32#75#82#79#78#79#83#92#110#32#117#115#97#103#101#58#92#110#32#32#32#32#32#116#120#99#32#105#110#112#117#116#95#102#105#108#101#95#110#97#109#101#32#91#111#117#116#112#117#116#95#102#105#108#101#95#110#97#109#101#93#32#45#70#124#45#84#32#45#112#92#110#92#110#32#32#32#32#32#32#32#45#70#32#32#70#114#111#109#32#97#110#121#32#116#101#120#116#32#102#111#114#109#32#116#111#32#75#82#79#78#79#83#32#116#101#120#116#32#102#111#114#109#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#32#32#32#32#45#84#32#32#102#114#111#109#32#75#82#79#78#79#83#32#116#101#120#116#32#102#111#114#109#32#84#111#32#97#110#121#32#116#101#120#116#32#102#111#114#109#92#110#92#110#32#32#32#32#32#32#32#45#112#32#32#99#111#110#118#101#114#116#105#110#103#32#75#82#79#78#79#83#32#60#45#45#62#32#73#66#77#32#80#67#92#110#92#110#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#76#101#103#44#32#48#50#45#48#53#45#57#48#92#110)]);
      Builtin('HALT',[]);
    end;
    function proc24(const A: array of ICell): ICell; { kr_pc }
    var
      v25: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,0);
      v25 := Scalar('CHAR');
      while proc12([v25]).V.Truth do begin
        ExCheckpoint;
        if Bool(Bool(Bool(Binary('=',v25,H.Lookup('ASCII.NL')).V.Truth or Binary('=',v25,Character(10)).V.Truth).V.Truth or Binary('=',v25,Character(0)).V.Truth).V.Truth or Bool(Binary('=',v25,Character(13)).V.Truth and Binary('#',v5.V.Item(v7.V.N),Character(10)).V.Truth).V.Truth).V.Truth then begin
          proc20([Character(13)]);
          v25.V.Put(Character(10));
        end
        else
        if Binary('>',v25,Character(127)).V.Truth then begin
          v25.V.Put(v1.V.Item(Builtin('ORD',[v25]).V.N));
        end;
        proc20([v25]);
      end;
    end;
    function proc26(const A: array of ICell): ICell; { pc_kr }
    var
      v27: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,0);
      v27 := Scalar('CHAR');
      while proc12([v27]).V.Truth do begin
        ExCheckpoint;
        if Binary('>',v27,Character(127)).V.Truth then begin
          v27.V.Put(v2.V.Item(Builtin('ORD',[v27]).V.N));
        end
        else
        if Bool(Binary('=',v27,Character(0)).V.Truth or Binary('=',v27,Character(10)).V.Truth).V.Truth then begin
          v27.V.Put(H.Lookup('ASCII.NL'));
        end
        else
        if Binary('=',v27,Character(13)).V.Truth then begin
          if Bool(Binary('=',v5.V.Item(v7.V.N),Character(10)).V.Truth and proc12([v27]).V.Truth).V.Truth then begin
          end;
          v27.V.Put(H.Lookup('ASCII.NL'));
        end;
        proc20([v27]);
      end;
    end;
    function proc28(const A: array of ICell): ICell; { conv }
    var
      v29: ICell; { to }
      v30: ICell; { i }
    begin
      Result := nil;
      CheckCount(A,1);
      v29 := A[0].V.Clone;
      v30 := Scalar('INTEGER');
      v30.V.Put(Num(0));
      if Binary('>',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
        v30.V.Put(Num(1));
      end;
      H.Call('BIO.open',[v4,H.Lookup('tskArgs.words').V.Item(Num(0).V.N),TextValue(#114)]);
      proc3([]);
      H.Call('BIO.create',[v15,H.Lookup('tskArgs.words').V.Item(v30.V.N),TextValue(#119),Num(0)]);
      proc3([]);
      proc10([]);
      proc19([]);
      v29.V.Invoke([]);
      proc22([]);
      H.Call('BIO.close',[v15]);
      proc3([]);
      H.Call('BIO.close',[v4]);
    end;
  begin
    Result := nil;
    v1 := ArrayValue(Scalar('CHAR'),[Character(0),Character(1),Character(2),Character(3),Character(4),Character(5),Character(6),Character(7),Character(8),Character(9),Character(10),Character(11),Character(12),Character(13),Character(14),Character(15),Character(16),Character(17),Character(18),Character(19),Character(20),Character(21),Character(22),Character(23),Character(24),Character(25),Character(26),Character(27),Character(28),Character(29),Character(30),Character(31),Character(32),Character(33),Character(34),Character(35),Character(36),Character(37),Character(38),Character(39),Character(40),Character(41),Character(42),Character(43),Character(44),Character(45),Character(46),Character(47),Character(48),Character(49),Character(50),Character(51),Character(52),Character(53),Character(54),Character(55),Character(56),Character(57),Character(58),Character(59),Character(60),Character(61),Character(62),Character(63),Character(64),Character(65),Character(66),Character(67),Character(68),Character(69),Character(70),Character(71),Character(72),Character(73),Character(74),Character(75),Character(76),Character(77),Character(78),Character(79),Character(80),Character(81),Character(82),Character(83),Character(84),Character(85),Character(86),Character(87),Character(88),Character(89),Character(90),Character(91),Character(92),Character(93),Character(94),Character(95),Character(96),Character(97),Character(98),Character(99),Character(100),Character(101),Character(102),Character(103),Character(104),Character(105),Character(106),Character(107),Character(108),Character(109),Character(110),Character(111),Character(112),Character(113),Character(114),Character(115),Character(116),Character(117),Character(118),Character(119),Character(120),Character(121),Character(122),Character(123),Character(124),Character(125),Character(126),Character(127),Character(128),Character(129),Character(130),Character(131),Character(132),Character(133),Character(134),Character(135),Character(136),Character(137),Character(138),Character(139),Character(140),Character(141),Character(142),Character(143),Character(144),Character(145),Character(146),Character(147),Character(148),Character(149),Character(150),Character(151),Character(152),Character(153),Character(154),Character(155),Character(156),Character(157),Character(158),Character(159),Character(160),Character(161),Character(162),Character(163),Character(164),Character(165),Character(166),Character(167),Character(168),Character(169),Character(170),Character(171),Character(172),Character(173),Character(174),Character(175),Character(176),Character(177),Character(178),Character(179),Character(180),Character(181),Character(182),Character(183),Character(184),Character(185),Character(186),Character(187),Character(188),Character(189),Character(190),Character(191),Character(238),Character(160),Character(161),Character(230),Character(164),Character(165),Character(228),Character(163),Character(229),Character(168),Character(169),Character(170),Character(171),Character(172),Character(173),Character(174),Character(175),Character(239),Character(224),Character(225),Character(226),Character(227),Character(166),Character(162),Character(236),Character(235),Character(167),Character(232),Character(237),Character(233),Character(231),Character(234),Character(158),Character(128),Character(129),Character(150),Character(132),Character(133),Character(148),Character(131),Character(149),Character(136),Character(137),Character(138),Character(139),Character(140),Character(141),Character(142),Character(143),Character(159),Character(144),Character(145),Character(146),Character(147),Character(134),Character(130),Character(156),Character(155),Character(135),Character(152),Character(157),Character(153),Character(151),Character(154)]);
    v2 := ArrayValue(Scalar('CHAR'),[Character(0),Character(1),Character(2),Character(3),Character(4),Character(5),Character(6),Character(7),Character(8),Character(9),Character(10),Character(11),Character(12),Character(13),Character(14),Character(15),Character(16),Character(17),Character(18),Character(19),Character(20),Character(21),Character(22),Character(23),Character(24),Character(25),Character(26),Character(27),Character(28),Character(29),Character(30),Character(31),Character(32),Character(33),Character(34),Character(35),Character(36),Character(37),Character(38),Character(39),Character(40),Character(41),Character(42),Character(43),Character(44),Character(45),Character(46),Character(47),Character(48),Character(49),Character(50),Character(51),Character(52),Character(53),Character(54),Character(55),Character(56),Character(57),Character(58),Character(59),Character(60),Character(61),Character(62),Character(63),Character(64),Character(65),Character(66),Character(67),Character(68),Character(69),Character(70),Character(71),Character(72),Character(73),Character(74),Character(75),Character(76),Character(77),Character(78),Character(79),Character(80),Character(81),Character(82),Character(83),Character(84),Character(85),Character(86),Character(87),Character(88),Character(89),Character(90),Character(91),Character(92),Character(93),Character(94),Character(95),Character(96),Character(97),Character(98),Character(99),Character(100),Character(101),Character(102),Character(103),Character(104),Character(105),Character(106),Character(107),Character(108),Character(109),Character(110),Character(111),Character(112),Character(113),Character(114),Character(115),Character(116),Character(117),Character(118),Character(119),Character(120),Character(121),Character(122),Character(123),Character(124),Character(125),Character(126),Character(127),Character(225),Character(226),Character(247),Character(231),Character(228),Character(229),Character(246),Character(250),Character(233),Character(234),Character(235),Character(236),Character(237),Character(238),Character(239),Character(240),Character(242),Character(243),Character(244),Character(245),Character(230),Character(232),Character(227),Character(254),Character(251),Character(253),Character(255),Character(249),Character(248),Character(252),Character(224),Character(241),Character(193),Character(194),Character(215),Character(199),Character(196),Character(197),Character(214),Character(218),Character(201),Character(202),Character(203),Character(204),Character(205),Character(206),Character(207),Character(208),Character(176),Character(177),Character(178),Character(179),Character(180),Character(181),Character(182),Character(183),Character(184),Character(185),Character(186),Character(187),Character(188),Character(189),Character(190),Character(191),Character(192),Character(193),Character(194),Character(195),Character(196),Character(197),Character(198),Character(199),Character(200),Character(201),Character(202),Character(203),Character(204),Character(205),Character(206),Character(207),Character(208),Character(209),Character(210),Character(211),Character(212),Character(213),Character(214),Character(215),Character(216),Character(217),Character(218),Character(219),Character(220),Character(221),Character(222),Character(223),Character(210),Character(211),Character(212),Character(213),Character(198),Character(200),Character(195),Character(222),Character(219),Character(221),Character(223),Character(217),Character(216),Character(220),Character(192),Character(209),Character(240),Character(241),Character(242),Character(243),Character(244),Character(245),Character(246),Character(247),Character(248),Character(249),Character(250),Character(251),Character(252),Character(253),Character(254),Character(255)]);
    v4 := H.NewValue('BIO.FILE');
    v5 := Vector(Binary('-',Binary('*',Num(4096),Num(4)),Num(1)).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v6 := Scalar('INTEGER');
    v7 := Scalar('INTEGER');
    v8 := Scalar('INTEGER');
    v9 := Binary('+',Builtin('HIGH',[v5]),Num(1));
    v15 := H.NewValue('BIO.FILE');
    v16 := Vector(Binary('-',Binary('*',Num(4096),Num(4)),Num(1)).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v17 := Scalar('INTEGER');
    v18 := Builtin('HIGH',[v16]);
    v31 := Scalar('BOOLEAN');
    v32 := Scalar('BOOLEAN');
    if Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      proc23([]);
    end;
    v31.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#84)]));
    v32.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#70)]));
    if Bool(v31.V.Truth and v32.V.Truth).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#73#108#108#101#103#97#108#32#102#108#97#103#115#32#99#111#109#98#105#110#97#116#105#111#110#58#32#45#84#32#38#32#45#70#92#110)]);
      Builtin('HALT',[]);
    end;
    if v31.V.Truth then begin
      if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#112)]).V.Truth then begin
        proc28([Callback(@proc24)]);
      end
      else begin
        proc23([]);
      end;
    end
    else
    if v32.V.Truth then begin
      if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#112)]).V.Truth then begin
        proc28([Callback(@proc26)]);
      end
      else begin
        proc23([]);
      end;
    end
    else begin
      proc23([]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['ASCII.NL','BIO.FILE','BIO.close','BIO.create','BIO.done','BIO.ename','BIO.eof','BIO.error','BIO.get','BIO.open','BIO.put','StdIO.print','Terminal.perror','Terminal.print','tskArgs.flag','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
