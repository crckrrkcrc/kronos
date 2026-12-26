unit ExProgramTTwsMKBlrm;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { TTwsMKBlrm }
  var
    v1: ICell; { t0 }
    v2: ICell; { t1 }
    v3: ICell; { t2 }
    v4: ICell; { t3 }
    v5: ICell; { nm }
    v6: ICell; { n0 }
    v7: ICell; { n1 }
    v8: ICell; { n2 }
    v9: ICell; { n3 }
    v10: ICell; { cs }
    v33: ICell; { b }
    v34: ICell; { z }
    function proc11(const A: array of ICell): ICell; { csi }
    var
      v12: ICell; { name }
      v13: ICell; { key }
      v14: ICell; { cod }
      v15: ICell; { i }
      v16: ICell; { lname }
    begin
      Result := nil;
      CheckCount(A,3);
      v12 := A[0];
      v13 := A[1].V.Clone;
      v14 := A[2].V.Clone;
      v15 := Scalar('INTEGER');
      v16 := Vector(Num(15).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      if Binary('>',v14,Num(0)).V.Truth then begin
        v15.V.Put(Num(0));
        repeat
          ExCheckpoint;
          if Bool(Binary('<=',TextValue(#65),v12.V.Item(v15.V.N)).V.Truth and Binary('<=',v12.V.Item(v15.V.N),TextValue(#90)).V.Truth).V.Truth then begin
            v16.V.Item(v15.V.N).V.Put(Builtin('CHAR',[Binary('+',Builtin('ORD',[v12.V.Item(v15.V.N)]),Num(32))]));
          end
          else begin
            v16.V.Item(v15.V.N).V.Put(v12.V.Item(v15.V.N));
          end;
          Builtin('INC',[v15]);
        until Binary('=',v12.V.Item(Binary('-',v15,Num(1)).V.N),Character(0)).V.Truth;
        H.Call('StdIO.print',[TextValue(#32#32#37#45#56#115#32#61#32#37#48#51#98#99#59#32#32#32#95#37#45#56#115#32#61#32#37#100#59#92#110),v12,v13,v16,v14]);
      end
      else begin
        H.Call('StdIO.print',[TextValue(#32#32#37#45#56#115#32#61#32#37#48#51#98#99#59#92#110),v12,v13]);
      end;
      v10.V.Item(v13.V.N).V.Put(Builtin('CHAR',[v14]));
    end;
    function proc17(const A: array of ICell): ICell; { make }
    var
      v18: ICell; { i }
      tmp19: Integer;
      tmp20: Integer;
      tmp21: Integer;
      tmp22: Integer;
      tmp23: Integer;
      tmp24: Integer;
      tmp25: Integer;
      tmp26: Integer;
      tmp27: Integer;
      tmp28: Integer;
      tmp29: Integer;
      tmp30: Integer;
      tmp31: Integer;
      tmp32: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      v18 := Scalar('INTEGER');
      v18.V.Put(Num(0));
      tmp19 := Num(255).V.N;
      tmp20 := Num(1).V.N;
      while InLoop(v18,tmp19,tmp20) do begin
        ExCheckpoint;
        v10.V.Item(v18.V.N).V.Put(Character(0));
        Advance(v18,tmp20);
      end;
      v1.V.Put(v10);
      v5.V.Put(v10);
      proc11([TextValue(#108#83#72#73#70#84),Num(100),Num(1)]);
      proc11([TextValue(#114#83#72#73#70#84),Num(46),Num(2)]);
      proc11([TextValue(#65#76#84),Num(108),Num(3)]);
      proc11([TextValue(#67#65#80#83),Num(102),Num(4)]);
      proc11([TextValue(#78#85#77#83),Num(8),Num(5)]);
      proc11([TextValue(#83#67#82#79#76#76),Num(126),Num(6)]);
      proc11([TextValue(#67#78#84#82#76),Num(103),Num(7)]);
      proc11([TextValue(#78#65#84#73#79),Num(110),Num(8)]);
      v1.V.Item(Num(33).V.N).V.Put(H.Lookup('Keyboard.break'));
      v1.V.Item(Num(84).V.N).V.Put(TextValue(#32));
      v1.V.Item(Num(97).V.N).V.Put(H.Lookup('Keyboard.f1'));
      v1.V.Item(Num(98).V.N).V.Put(H.Lookup('Keyboard.f2'));
      v1.V.Item(Num(106).V.N).V.Put(H.Lookup('Keyboard.f3'));
      v1.V.Item(Num(105).V.N).V.Put(H.Lookup('Keyboard.f4'));
      v1.V.Item(Num(114).V.N).V.Put(H.Lookup('Keyboard.f5'));
      v1.V.Item(Num(90).V.N).V.Put(H.Lookup('Keyboard.f6'));
      v1.V.Item(Num(82).V.N).V.Put(H.Lookup('Keyboard.f7'));
      v1.V.Item(Num(74).V.N).V.Put(H.Lookup('Keyboard.f8'));
      v1.V.Item(Num(73).V.N).V.Put(H.Lookup('Keyboard.f9'));
      v1.V.Item(Num(66).V.N).V.Put(H.Lookup('Keyboard.f10'));
      v1.V.Item(Num(57).V.N).V.Put(H.Lookup('Keyboard.f11'));
      v1.V.Item(Num(50).V.N).V.Put(H.Lookup('Keyboard.f12'));
      v1.V.Item(Num(49).V.N).V.Put(H.Lookup('Keyboard.f13'));
      v1.V.Item(Num(42).V.N).V.Put(H.Lookup('Keyboard.f14'));
      v1.V.Item(Num(101).V.N).V.Put(H.Lookup('Keyboard.tab'));
      v1.V.Item(Num(40).V.N).V.Put(H.Lookup('Keyboard.back'));
      v1.V.Item(Num(45).V.N).V.Put(Character(13));
      v1.V.Item(Num(51).V.N).V.Put(Character(27));
      v1.V.Item(Num(32).V.N).V.Put(Character(10));
      v1.V.Item(Num(37).V.N).V.Put(TextValue(#44));
      v1.V.Item(Num(39).V.N).V.Put(TextValue(#45));
      v1.V.Item(Num(38).V.N).V.Put(TextValue(#46));
      v1.V.Item(Num(36).V.N).V.Put(H.Lookup('Keyboard.newln'));
      v1.V.Item(Num(11).V.N).V.Put(H.Lookup('Keyboard.home'));
      v1.V.Item(Num(5).V.N).V.Put(H.Lookup('Keyboard.up'));
      v1.V.Item(Num(35).V.N).V.Put(H.Lookup('Keyboard.pgup'));
      v1.V.Item(Num(13).V.N).V.Put(H.Lookup('Keyboard.left'));
      v1.V.Item(Num(7).V.N).V.Put(H.Lookup('Keyboard.center'));
      v1.V.Item(Num(6).V.N).V.Put(H.Lookup('Keyboard.right'));
      v1.V.Item(Num(15).V.N).V.Put(H.Lookup('Keyboard.end'));
      v1.V.Item(Num(14).V.N).V.Put(H.Lookup('Keyboard.dw'));
      v1.V.Item(Num(4).V.N).V.Put(H.Lookup('Keyboard.pgdw'));
      v1.V.Item(Num(12).V.N).V.Put(H.Lookup('Keyboard.ins'));
      v1.V.Item(Num(26).V.N).V.Put(H.Lookup('Keyboard.f1'));
      v1.V.Item(Num(10).V.N).V.Put(Character(10));
      v1.V.Item(Num(24).V.N).V.Put(H.Lookup('Keyboard.home'));
      v1.V.Item(Num(25).V.N).V.Put(H.Lookup('Keyboard.ins'));
      v1.V.Item(Num(17).V.N).V.Put(H.Lookup('Keyboard.del'));
      v1.V.Item(Num(27).V.N).V.Put(H.Lookup('Keyboard.end'));
      v1.V.Item(Num(19).V.N).V.Put(H.Lookup('Keyboard.pgup'));
      v1.V.Item(Num(16).V.N).V.Put(H.Lookup('Keyboard.pgdw'));
      v1.V.Item(Num(29).V.N).V.Put(H.Lookup('Keyboard.up'));
      v1.V.Item(Num(30).V.N).V.Put(H.Lookup('Keyboard.left'));
      v1.V.Item(Num(22).V.N).V.Put(H.Lookup('Keyboard.dw'));
      v1.V.Item(Num(23).V.N).V.Put(H.Lookup('Keyboard.right'));
      v5.V.Item(Num(11).V.N).V.Put(TextValue(#55));
      v5.V.Item(Num(5).V.N).V.Put(TextValue(#56));
      v5.V.Item(Num(35).V.N).V.Put(TextValue(#57));
      v5.V.Item(Num(13).V.N).V.Put(TextValue(#52));
      v5.V.Item(Num(7).V.N).V.Put(TextValue(#53));
      v5.V.Item(Num(6).V.N).V.Put(TextValue(#54));
      v5.V.Item(Num(15).V.N).V.Put(TextValue(#49));
      v5.V.Item(Num(14).V.N).V.Put(TextValue(#50));
      v5.V.Item(Num(4).V.N).V.Put(TextValue(#51));
      v5.V.Item(Num(12).V.N).V.Put(TextValue(#48));
      v1.V.Item(Num(96).V.N).V.Put(TextValue(#123));
      v1.V.Item(Num(99).V.N).V.Put(TextValue(#59));
      v1.V.Item(Num(104).V.N).V.Put(TextValue(#49));
      v1.V.Item(Num(112).V.N).V.Put(TextValue(#50));
      v1.V.Item(Num(121).V.N).V.Put(TextValue(#51));
      v1.V.Item(Num(120).V.N).V.Put(TextValue(#52));
      v1.V.Item(Num(89).V.N).V.Put(TextValue(#53));
      v1.V.Item(Num(81).V.N).V.Put(TextValue(#54));
      v1.V.Item(Num(72).V.N).V.Put(TextValue(#55));
      v1.V.Item(Num(64).V.N).V.Put(TextValue(#56));
      v1.V.Item(Num(65).V.N).V.Put(TextValue(#57));
      v1.V.Item(Num(56).V.N).V.Put(TextValue(#48));
      v1.V.Item(Num(59).V.N).V.Put(TextValue(#45));
      v1.V.Item(Num(48).V.N).V.Put(TextValue(#125));
      v1.V.Item(Num(107).V.N).V.Put(TextValue(#106));
      v1.V.Item(Num(109).V.N).V.Put(TextValue(#99));
      v1.V.Item(Num(115).V.N).V.Put(TextValue(#117));
      v1.V.Item(Num(123).V.N).V.Put(TextValue(#107));
      v1.V.Item(Num(88).V.N).V.Put(TextValue(#101));
      v1.V.Item(Num(80).V.N).V.Put(TextValue(#110));
      v1.V.Item(Num(83).V.N).V.Put(TextValue(#103));
      v1.V.Item(Num(75).V.N).V.Put(TextValue(#91));
      v1.V.Item(Num(77).V.N).V.Put(TextValue(#93));
      v1.V.Item(Num(67).V.N).V.Put(TextValue(#122));
      v1.V.Item(Num(61).V.N).V.Put(TextValue(#104));
      v1.V.Item(Num(53).V.N).V.Put(TextValue(#42));
      v1.V.Item(Num(43).V.N).V.Put(TextValue(#126));
      v1.V.Item(Num(111).V.N).V.Put(TextValue(#102));
      v1.V.Item(Num(117).V.N).V.Put(TextValue(#121));
      v1.V.Item(Num(125).V.N).V.Put(TextValue(#119));
      v1.V.Item(Num(93).V.N).V.Put(TextValue(#97));
      v1.V.Item(Num(91).V.N).V.Put(TextValue(#112));
      v1.V.Item(Num(85).V.N).V.Put(TextValue(#114));
      v1.V.Item(Num(79).V.N).V.Put(TextValue(#111));
      v1.V.Item(Num(71).V.N).V.Put(TextValue(#108));
      v1.V.Item(Num(69).V.N).V.Put(TextValue(#100));
      v1.V.Item(Num(63).V.N).V.Put(TextValue(#118));
      v1.V.Item(Num(62).V.N).V.Put(TextValue(#92));
      v1.V.Item(Num(54).V.N).V.Put(TextValue(#95));
      v1.V.Item(Num(55).V.N).V.Put(TextValue(#223));
      v1.V.Item(Num(118).V.N).V.Put(TextValue(#113));
      v1.V.Item(Num(119).V.N).V.Put(TextValue(#94));
      v1.V.Item(Num(127).V.N).V.Put(TextValue(#115));
      v1.V.Item(Num(95).V.N).V.Put(TextValue(#109));
      v1.V.Item(Num(86).V.N).V.Put(TextValue(#105));
      v1.V.Item(Num(87).V.N).V.Put(TextValue(#116));
      v1.V.Item(Num(78).V.N).V.Put(TextValue(#120));
      v1.V.Item(Num(76).V.N).V.Put(TextValue(#98));
      v1.V.Item(Num(70).V.N).V.Put(TextValue(#64));
      v1.V.Item(Num(68).V.N).V.Put(TextValue(#60));
      v1.V.Item(Num(60).V.N).V.Put(TextValue(#62));
      v1.V.Item(Num(52).V.N).V.Put(TextValue(#63));
      v1.V.Item(Num(3).V.N).V.Put(H.Lookup('Keyboard.bcktab'));
      v2.V.Put(v1);
      v2.V.Item(Num(96).V.N).V.Put(TextValue(#124));
      v2.V.Item(Num(99).V.N).V.Put(TextValue(#43));
      v2.V.Item(Num(104).V.N).V.Put(TextValue(#33));
      v2.V.Item(Num(112).V.N).V.Put(TextValue(#34));
      v2.V.Item(Num(121).V.N).V.Put(TextValue(#35));
      v2.V.Item(Num(120).V.N).V.Put(TextValue(#36));
      v2.V.Item(Num(89).V.N).V.Put(TextValue(#37));
      v2.V.Item(Num(81).V.N).V.Put(TextValue(#38));
      v2.V.Item(Num(72).V.N).V.Put(TextValue(#39));
      v2.V.Item(Num(64).V.N).V.Put(TextValue(#40));
      v2.V.Item(Num(65).V.N).V.Put(TextValue(#41));
      v2.V.Item(Num(56).V.N).V.Put(TextValue(#48));
      v2.V.Item(Num(59).V.N).V.Put(TextValue(#61));
      v2.V.Item(Num(48).V.N).V.Put(TextValue(#125));
      v2.V.Item(Num(75).V.N).V.Put(TextValue(#123));
      v2.V.Item(Num(77).V.N).V.Put(TextValue(#125));
      v2.V.Item(Num(53).V.N).V.Put(TextValue(#58));
      v2.V.Item(Num(43).V.N).V.Put(TextValue(#96));
      v2.V.Item(Num(68).V.N).V.Put(TextValue(#44));
      v2.V.Item(Num(60).V.N).V.Put(TextValue(#46));
      v2.V.Item(Num(52).V.N).V.Put(TextValue(#47));
      v2.V.Item(Num(55).V.N).V.Put(Character(255));
      v18.V.Put(Num(0));
      tmp21 := Num(255).V.N;
      tmp22 := Num(1).V.N;
      while InLoop(v18,tmp21,tmp22) do begin
        ExCheckpoint;
        if Bool(Binary('<=',TextValue(#97),v1.V.Item(v18.V.N)).V.Truth and Binary('<=',v1.V.Item(v18.V.N),TextValue(#122)).V.Truth).V.Truth then begin
          v2.V.Item(v18.V.N).V.Put(Builtin('CHAR',[Binary('-',Builtin('ORD',[v2.V.Item(v18.V.N)]),Num(32))]));
        end;
        Advance(v18,tmp22);
      end;
      v3.V.Put(v1);
      v18.V.Put(Num(0));
      tmp23 := Num(255).V.N;
      tmp24 := Num(1).V.N;
      while InLoop(v18,tmp23,tmp24) do begin
        ExCheckpoint;
        if Bool(Binary('<=',Character(96),v3.V.Item(v18.V.N)).V.Truth and Binary('<=',v3.V.Item(v18.V.N),Character(127)).V.Truth).V.Truth then begin
          v3.V.Item(v18.V.N).V.Put(Builtin('CHAR',[Binary('-',Binary('+',Num(128),Builtin('ORD',[v3.V.Item(v18.V.N)])),Num(96))]));
        end;
        Advance(v18,tmp24);
      end;
      v4.V.Put(v2);
      v18.V.Put(Num(0));
      tmp25 := Num(255).V.N;
      tmp26 := Num(1).V.N;
      while InLoop(v18,tmp25,tmp26) do begin
        ExCheckpoint;
        if Bool(Binary('<=',Character(96),v1.V.Item(v18.V.N)).V.Truth and Binary('<=',v4.V.Item(v18.V.N),Character(127)).V.Truth).V.Truth then begin
          v4.V.Item(v18.V.N).V.Put(Builtin('CHAR',[Binary('-',Binary('+',Num(160),Builtin('ORD',[v1.V.Item(v18.V.N)])),Num(96))]));
        end;
        Advance(v18,tmp26);
      end;
      v6.V.Put(v1);
      v6.V.Item(Num(107).V.N).V.Put(TextValue(#202));
      v6.V.Item(Num(109).V.N).V.Put(TextValue(#195));
      v6.V.Item(Num(115).V.N).V.Put(TextValue(#213));
      v6.V.Item(Num(123).V.N).V.Put(TextValue(#203));
      v6.V.Item(Num(88).V.N).V.Put(TextValue(#197));
      v6.V.Item(Num(80).V.N).V.Put(TextValue(#206));
      v6.V.Item(Num(83).V.N).V.Put(TextValue(#199));
      v6.V.Item(Num(75).V.N).V.Put(TextValue(#219));
      v6.V.Item(Num(77).V.N).V.Put(TextValue(#221));
      v6.V.Item(Num(67).V.N).V.Put(TextValue(#218));
      v6.V.Item(Num(61).V.N).V.Put(TextValue(#200));
      v6.V.Item(Num(111).V.N).V.Put(TextValue(#198));
      v6.V.Item(Num(117).V.N).V.Put(TextValue(#217));
      v6.V.Item(Num(125).V.N).V.Put(TextValue(#215));
      v6.V.Item(Num(93).V.N).V.Put(TextValue(#193));
      v6.V.Item(Num(91).V.N).V.Put(TextValue(#208));
      v6.V.Item(Num(85).V.N).V.Put(TextValue(#210));
      v6.V.Item(Num(79).V.N).V.Put(TextValue(#207));
      v6.V.Item(Num(71).V.N).V.Put(TextValue(#204));
      v6.V.Item(Num(69).V.N).V.Put(TextValue(#196));
      v6.V.Item(Num(63).V.N).V.Put(TextValue(#214));
      v6.V.Item(Num(62).V.N).V.Put(TextValue(#220));
      v6.V.Item(Num(55).V.N).V.Put(TextValue(#223));
      v6.V.Item(Num(118).V.N).V.Put(TextValue(#209));
      v6.V.Item(Num(119).V.N).V.Put(TextValue(#222));
      v6.V.Item(Num(127).V.N).V.Put(TextValue(#211));
      v6.V.Item(Num(95).V.N).V.Put(TextValue(#205));
      v6.V.Item(Num(86).V.N).V.Put(TextValue(#201));
      v6.V.Item(Num(87).V.N).V.Put(TextValue(#212));
      v6.V.Item(Num(78).V.N).V.Put(TextValue(#216));
      v6.V.Item(Num(76).V.N).V.Put(TextValue(#194));
      v6.V.Item(Num(70).V.N).V.Put(TextValue(#192));
      v7.V.Put(v2);
      v18.V.Put(Num(0));
      tmp27 := Num(255).V.N;
      tmp28 := Num(1).V.N;
      while InLoop(v18,tmp27,tmp28) do begin
        ExCheckpoint;
        if Bool(Binary('<=',Character(192),v6.V.Item(v18.V.N)).V.Truth and Binary('<=',v6.V.Item(v18.V.N),Character(223)).V.Truth).V.Truth then begin
          v7.V.Item(v18.V.N).V.Put(Builtin('CHAR',[Binary('+',Builtin('ORD',[v6.V.Item(v18.V.N)]),Num(32))]));
        end;
        Advance(v18,tmp28);
      end;
      v8.V.Put(v3);
      v18.V.Put(Num(0));
      tmp29 := Num(255).V.N;
      tmp30 := Num(1).V.N;
      while InLoop(v18,tmp29,tmp30) do begin
        ExCheckpoint;
        if Bool(Binary('<=',Character(192),v6.V.Item(v18.V.N)).V.Truth and Binary('<=',v6.V.Item(v18.V.N),Character(255)).V.Truth).V.Truth then begin
          v8.V.Item(v18.V.N).V.Put(v1.V.Item(v18.V.N));
        end;
        Advance(v18,tmp30);
      end;
      v9.V.Put(v8);
      v18.V.Put(Num(0));
      tmp31 := Num(255).V.N;
      tmp32 := Num(1).V.N;
      while InLoop(v18,tmp31,tmp32) do begin
        ExCheckpoint;
        if Bool(Binary('<=',Character(192),v6.V.Item(v18.V.N)).V.Truth and Binary('<=',v6.V.Item(v18.V.N),Character(255)).V.Truth).V.Truth then begin
          v9.V.Item(v18.V.N).V.Put(v2.V.Item(v18.V.N));
        end;
        Advance(v18,tmp32);
      end;
    end;
    function proc35(const A: array of ICell): ICell; { output }
    var
      v36: ICell; { name }
      v37: ICell; { t }
      v38: ICell; { cmnt }
      v39: ICell; { i }
      v40: ICell; { h }
      tmp41: Integer;
      tmp42: Integer;
    begin
      Result := nil;
      CheckCount(A,3);
      v36 := A[0];
      v37 := A[1].V.Clone;
      v38 := A[2];
      v39 := Scalar('INTEGER');
      v40 := Scalar('INTEGER');
      H.Call('StdIO.print',[TextValue(#92#110#32#32#37#115#32#61#32#65#82#82#65#89#32#79#70#32#67#72#65#82#32#32#40#42#32#32#37#115#32#32#42#41#92#110#32#32#123#32),v36,v38]);
      v40.V.Put(Builtin('HIGH',[v37]));
      while Binary('=',v37.V.Item(v40.V.N),Character(0)).V.Truth do begin
        ExCheckpoint;
        Builtin('DEC',[v40]);
      end;
      v39.V.Put(Num(0));
      tmp41 := v40.V.N;
      tmp42 := Num(1).V.N;
      while InLoop(v39,tmp41,tmp42) do begin
        ExCheckpoint;
        H.Call('StdIO.print',[TextValue(#37#48#51#98#99),v37.V.Item(v39.V.N)]);
        if Binary('=',v39,v40).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#92#110)]);
        end
        else begin
          H.Call('StdIO.print',[TextValue(#44)]);
          if Binary('=',Binary('MOD',v39,Num(14)),Num(13)).V.Truth then begin
            H.Call('StdIO.print',[TextValue(#92#110#32#32#32#32)]);
          end;
        end;
        Builtin('INC',[v34,Builtin('ORD',[Binary('=',v37.V.Item(v39.V.N),Character(0))])]);
        Advance(v39,tmp42);
      end;
      Builtin('INC',[v33,v40]);
      H.Call('StdIO.print',[TextValue(#32#32#125#59#92#110)]);
    end;
  begin
    Result := nil;
    v1 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v2 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v3 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v4 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v5 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v6 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v7 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v8 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v9 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v10 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v33 := Scalar('INTEGER');
    v34 := Scalar('INTEGER');
    H.Call('StdIO.print',[TextValue(#67#79#78#83#84#92#110)]);
    proc17([]);
    v33.V.Put(Num(0));
    v34.V.Put(Num(0));
    proc35([TextValue(#67#83#73),v10,TextValue(#67#72#65#78#71#69#32#32#83#84#65#84#69#32#73#78#84#82#79#68#85#67#69#82#83)]);
    proc35([TextValue(#78#85#77),v5,TextValue(#78#85#77#76#79#67#75#32#115#116#97#116#101)]);
    proc35([TextValue(#76#84#48),v1,TextValue(#76#65#84#73#78#32#32#32#115#116#97#116#101#32#78#79#82#77#65#76)]);
    proc35([TextValue(#76#84#49),v2,TextValue(#76#65#84#73#78#32#32#32#115#116#97#116#101#32#83#72#73#70#84)]);
    proc35([TextValue(#76#84#50),v3,TextValue(#76#65#84#73#78#32#32#32#115#116#97#116#101#32#65#76#84)]);
    proc35([TextValue(#76#84#51),v4,TextValue(#76#65#84#73#78#32#32#32#115#116#97#116#101#32#65#76#84#43#83#72#73#70#84)]);
    proc35([TextValue(#78#84#48),v6,TextValue(#78#65#84#73#79#32#32#32#115#116#97#116#101#32#78#79#82#77#65#76)]);
    proc35([TextValue(#78#84#49),v7,TextValue(#78#65#84#73#79#32#32#32#115#116#97#116#101#32#83#72#73#70#84)]);
    proc35([TextValue(#78#84#50),v8,TextValue(#78#65#84#73#79#32#32#32#115#116#97#116#101#32#65#76#84)]);
    proc35([TextValue(#78#84#51),v9,TextValue(#78#65#84#73#79#32#32#32#115#116#97#116#101#32#65#76#84#43#83#72#73#70#84)]);
    H.Call('Terminal.print',[TextValue(#116#111#116#97#108#32#98#121#116#101#115#58#32#37#100#32#40#37#100#32#122#101#114#111#115#41#92#110),v33,v34]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Keyboard.back','Keyboard.bcktab','Keyboard.break','Keyboard.center','Keyboard.del','Keyboard.dw','Keyboard.end','Keyboard.f1','Keyboard.f10','Keyboard.f11','Keyboard.f12','Keyboard.f13','Keyboard.f14','Keyboard.f2','Keyboard.f3','Keyboard.f4','Keyboard.f5','Keyboard.f6','Keyboard.f7','Keyboard.f8','Keyboard.f9','Keyboard.home','Keyboard.ins','Keyboard.left','Keyboard.newln','Keyboard.pgdw','Keyboard.pgup','Keyboard.right','Keyboard.tab','Keyboard.up','StdIO.print','Terminal.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.
