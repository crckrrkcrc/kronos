unit ExAot536_fed;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/fed.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init536(var Image: TCodeModule);
procedure Run536(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init536(var Image: TCodeModule);
  const DataBytes: array[0..119] of Byte = (
    102,101,100,0,235,0,0,0,242,0,0,0,15,1,0,0,114,119,0,0,119,0,0,0,22,5,0,0,57,5,0,0,
    114,0,0,0,102,101,100,32,102,105,108,101,95,110,97,109,101,92,110,0,104,0,0,0,119,0,0,0,67,114,101,97,
    116,101,32,110,101,119,32,102,111,110,116,32,37,100,120,37,100,46,92,110,0,0,0,0,186,7,0,0,156,1,0,0,
    32,0,0,0,113,3,0,0,35,4,0,0,215,4,0,0,132,5,0,0,33,7,0,0);

  begin with Image do begin
    Name := 'fed'; Path := Name+'.pas';
    Pool := 22; Procs := 8; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 21; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 533;
    Imports[1].Target := 45;
    Imports[2].Target := 7;
    Imports[3].Target := 36;
    Imports[4].Target := 723;
    Imports[5].Target := 544;
  end end;

procedure Run536(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B32, B53, B56, B74, B83, B85, B86, B91, B95, B97, B98, B104, B114, B118, B119, B121, B126, B128, B133, B157, B160, B169, B176, B186, B187, B193, B199, B205, B208, B213, B218, B232, B235, B241, B242, B253, B254, B261, B270, B271, B282, B283, B290, B299, B300, B302, B320, B329, B331, B332, B337, B341, B343, B344, B364, B369, B393, B404;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      32: goto B32;
      53: goto B53;
      56: goto B56;
      74: goto B74;
      83: goto B83;
      85: goto B85;
      86: goto B86;
      91: goto B91;
      95: goto B95;
      97: goto B97;
      98: goto B98;
      104: goto B104;
      114: goto B114;
      118: goto B118;
      119: goto B119;
      121: goto B121;
      126: goto B126;
      128: goto B128;
      133: goto B133;
      157: goto B157;
      160: goto B160;
      169: goto B169;
      176: goto B176;
      186: goto B186;
      187: goto B187;
      193: goto B193;
      199: goto B199;
      205: goto B205;
      208: goto B208;
      213: goto B213;
      218: goto B218;
      232: goto B232;
      235: goto B235;
      241: goto B241;
      242: goto B242;
      253: goto B253;
      254: goto B254;
      261: goto B261;
      270: goto B270;
      271: goto B271;
      282: goto B282;
      283: goto B283;
      290: goto B290;
      299: goto B299;
      300: goto B300;
      302: goto B302;
      320: goto B320;
      329: goto B329;
      331: goto B331;
      332: goto B332;
      337: goto B337;
      341: goto B341;
      343: goto B343;
      344: goto B344;
      364: goto B364;
      369: goto B369;
      393: goto B393;
      404: goto B404;
    else D.Trap('invalid continuation') end;
  B32:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(187); goto B187 end else begin D.Step(53); goto B53 end;
  B53:
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(187); goto B187 end else begin D.Step(56); goto B56 end;
  B56:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (10));
    v3 := KronosDivide(v2,11,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (20));
    v6 := KronosDivide(v5,11,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 < 0);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(83); goto B83 end end else begin D.Step(74); goto B74 end;
  B74:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Global(3)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v1 >= v5);
    D.ResultWord(v6);
    begin D.Step(83); goto B83 end;
  B83:
    v1 := D.Argument();
    if v1=0 then begin D.Step(86); goto B86 end else begin D.Step(85); goto B85 end;
  B85:
    D.ReturnFrame();
    Exit;
  B86:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(95); goto B95 end end else begin D.Step(91); goto B91 end;
  B91:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(95); goto B95 end;
  B95:
    v1 := D.Argument();
    if v1=0 then begin D.Step(98); goto B98 end else begin D.Step(97); goto B97 end;
  B97:
    D.ReturnFrame();
    Exit;
  B98:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) * (v5));
    D.ResultWord(v2);
    D.ResultWord(v6);
    begin D.Step(104); goto B104 end;
  B104:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v10);
    begin D.Step(114); goto B114 end;
  B114:
    D.ResultWord(2);
    PC := 118;
    D.Invoke(D.Target(6),2);
    Exit;
  B118:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Argument();
    if v1=0 then begin D.Step(128); goto B128 end else begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 126;
    D.Invoke(D.Target(6),1);
    Exit;
  B126:
    begin D.Step(133); goto B133 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 133;
    D.Invoke(D.Target(6),1);
    Exit;
  B133:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) * (11));
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) * (11));
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) * (11));
    v10 := D.Check(Int64(v9)+19);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) * (11));
    v13 := D.Check(Int64(v12)+29);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 157;
    D.Invoke(D.Target(6),11);
    Exit;
  B157:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(169); goto B169 end else begin D.Step(160); goto B160 end;
  B160:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v2 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(176); goto B176 end;
  B169:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v2 and not (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) * (11));
    v4 := D.Check(Int64(v3)+20);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(10);
    PC := 186;
    D.Invoke(D.Target(2),3);
    Exit;
  B186:
    D.ReturnFrame();
    Exit;
  B187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 141);
    if v2=0 then begin D.Step(208); goto B208 end else begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 151);
    if v2=0 then begin D.Step(208); goto B208 end else begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 150);
    if v2=0 then begin D.Step(208); goto B208 end else begin D.Step(205); goto B205 end;
  B205:
    D.Words[D.Global(8)] := 0;
    D.ReturnFrame();
    Exit;
  B208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 5);
    if v2=0 then begin D.Step(302); goto B302 end else begin D.Step(213); goto B213 end;
  B213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 14);
    if v2=0 then begin D.Step(302); goto B302 end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (10));
    v3 := D.ExternalWord(D.Target(6),4);
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord((v4>=0) and (v4<=2));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(300); goto B300 end else begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B235:
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 241;
    D.Invoke(D.Target(2),6);
    Exit;
  B241:
    D.ReturnFrame();
    Exit;
  B242:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <= 3);
    if v5=0 then begin D.Step(254); goto B254 end else begin D.Step(253); goto B253 end;
  B253:
    D.ReturnFrame();
    Exit;
  B254:
    D.Words[D.Global(4)] := 0;
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 261;
    D.Invoke(D.Target(2),2);
    Exit;
  B261:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    Dec(D.Words[D.Check(v4)],1);
    PC := 270;
    D.Enter(1,D.Frame^);
    Exit;
  B270:
    D.ReturnFrame();
    Exit;
  B271:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 >= 15);
    if v5=0 then begin D.Step(283); goto B283 end else begin D.Step(282); goto B282 end;
  B282:
    D.ReturnFrame();
    Exit;
  B283:
    D.Words[D.Global(4)] := 0;
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 290;
    D.Invoke(D.Target(2),2);
    Exit;
  B290:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    Inc(D.Words[D.Check(v4)],1);
    PC := 299;
    D.Enter(1,D.Frame^);
    Exit;
  B299:
    D.ReturnFrame();
    Exit;
  B300:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (10));
    v3 := KronosDivide(v2,11,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (20));
    v6 := KronosDivide(v5,11,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 < 0);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(329); goto B329 end end else begin D.Step(320); goto B320 end;
  B320:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Global(3)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v1 >= v5);
    D.ResultWord(v6);
    begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Argument();
    if v1=0 then begin D.Step(332); goto B332 end else begin D.Step(331); goto B331 end;
  B331:
    D.ReturnFrame();
    Exit;
  B332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(341); goto B341 end end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Argument();
    if v1=0 then begin D.Step(344); goto B344 end else begin D.Step(343); goto B343 end;
  B343:
    D.ReturnFrame();
    Exit;
  B344:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v11) - (v12));
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v14);
    D.ResultWord(2);
    PC := 364;
    D.Invoke(D.Target(6),2);
    Exit;
  B364:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 369;
    D.Invoke(D.Target(6),1);
    Exit;
  B369:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) * (11));
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) * (11));
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) * (11));
    v10 := D.Check(Int64(v9)+19);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) * (11));
    v13 := D.Check(Int64(v12)+29);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 393;
    D.Invoke(D.Target(6),11);
    Exit;
  B393:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v2 xor (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    PC := 404;
    D.Invoke(D.Target(2),4);
    Exit;
  B404:
    D.Words[D.Global(8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    D.Words[D.Global(9)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B412, B427, B435, B447, B456, B486, B492, B502, B516, B527, B541, B558, B575, B584, B596, B613, B622, B627, B638, B652, B666, B677, B697, B714, B720, B744, B753, B765, B770, B780, B794, B806, B821, B826, B833, B845, B858, B874;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      412: goto B412;
      427: goto B427;
      435: goto B435;
      447: goto B447;
      456: goto B456;
      486: goto B486;
      492: goto B492;
      502: goto B502;
      516: goto B516;
      527: goto B527;
      541: goto B541;
      558: goto B558;
      575: goto B575;
      584: goto B584;
      596: goto B596;
      613: goto B613;
      622: goto B622;
      627: goto B627;
      638: goto B638;
      652: goto B652;
      666: goto B666;
      677: goto B677;
      697: goto B697;
      714: goto B714;
      720: goto B720;
      744: goto B744;
      753: goto B753;
      765: goto B765;
      770: goto B770;
      780: goto B780;
      794: goto B794;
      806: goto B806;
      821: goto B821;
      826: goto B826;
      833: goto B833;
      845: goto B845;
      858: goto B858;
      874: goto B874;
    else D.Trap('invalid continuation') end;
  B412:
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 < 3);
    if v5=0 then begin D.Step(435); goto B435 end else begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 3;
    begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 > 31);
    if v5=0 then begin D.Step(456); goto B456 end else begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 31;
    begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := LongInt(Int64(v5) * (11));
    v7 := LongInt(Int64(30) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := LongInt(Int64(v10) * (11));
    v12 := LongInt(Int64(40) + (v11));
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 486;
    D.Invoke(D.Target(2),1);
    Exit;
  B486:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 492;
    D.Invoke(D.Target(6),2);
    Exit;
  B492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 502;
    D.Invoke(D.Target(6),6);
    Exit;
  B502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 516;
    D.Invoke(D.Target(6),6);
    Exit;
  B516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (10));
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(19);
    D.ResultWord(9);
    D.ResultWord(v3);
    PC := 527;
    D.Invoke(D.Target(6),6);
    Exit;
  B527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (10));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (10));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (10));
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 541;
    D.Invoke(D.Target(6),6);
    Exit;
  B541:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := Ord(v5 >= 1);
    if v6=0 then begin D.Step(584); goto B584 end else begin D.Step(558); goto B558 end;
  B558:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(11) * (v1));
    v3 := LongInt(Int64(9) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) - (11));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(20);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 575;
    D.Invoke(D.Target(6),6);
    Exit;
  B575:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(558); goto B558 end else begin D.Step(584); goto B584 end;
  B584:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(622); goto B622 end else begin D.Step(596); goto B596 end;
  B596:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(11) * (v1));
    v3 := LongInt(Int64(19) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) - (11));
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(10);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 613;
    D.Invoke(D.Target(6),6);
    Exit;
  B613:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(596); goto B596 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 627;
    D.Invoke(D.Target(6),2);
    Exit;
  B627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (10));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(18);
    PC := 638;
    D.Invoke(D.Target(6),11);
    Exit;
  B638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (9));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (10));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 652;
    D.Invoke(D.Target(6),11);
    Exit;
  B652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (9));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (2));
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 666;
    D.Invoke(D.Target(6),11);
    Exit;
  B666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (2));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(19);
    D.ResultWord(8);
    D.ResultWord(v3);
    PC := 677;
    D.Invoke(D.Target(6),11);
    Exit;
  B677:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+7)] := v10;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v11 := Ord(v10 >= 0);
    if v11=0 then begin D.Step(765); goto B765 end else begin D.Step(697); goto B697 end;
  B697:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(753); goto B753 end else begin D.Step(714); goto B714 end;
  B714:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(744); goto B744 end else begin D.Step(720); goto B720 end;
  B720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) * (11));
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) * (11));
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) * (11));
    v10 := D.Check(Int64(v9)+19);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) * (11));
    v13 := D.Check(Int64(v12)+29);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 744;
    D.Invoke(D.Target(6),11);
    Exit;
  B744:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(714); goto B714 end else begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(697); goto B697 end else begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 770;
    D.Invoke(D.Target(6),2);
    Exit;
  B770:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 780;
    D.Invoke(D.Target(6),6);
    Exit;
  B780:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 794;
    D.Invoke(D.Target(6),6);
    Exit;
  B794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (10));
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(19);
    D.ResultWord(v3);
    D.ResultWord(19);
    PC := 806;
    D.Invoke(D.Target(6),6);
    Exit;
  B806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (10));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (10));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(20);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 821;
    D.Invoke(D.Target(6),6);
    Exit;
  B821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 826;
    D.Invoke(D.Target(6),1);
    Exit;
  B826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2);
    D.ResultWord(8);
    PC := 833;
    D.Invoke(D.Target(6),13);
    Exit;
  B833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(10) + (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(16);
    PC := 845;
    D.Invoke(D.Target(6),13);
    Exit;
  B845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(10) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 858;
    D.Invoke(D.Target(6),13);
    Exit;
  B858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Token(0,2);
    D.Words[D.Check(Int64(v5)+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 874;
    D.Invoke(D.Target(2),5);
    Exit;
  B874:
    D.Words[D.Global(4)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v1;
    D.Words[D.Global(8)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B881, B894, B905, B913, B922, B936, B942, B955, B957, B963, B969, B976, B982, B988, B998, B1004, B1010, B1019, B1025, B1031, B1037, B1041, B1046, B1052, B1058;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      881: goto B881;
      894: goto B894;
      905: goto B905;
      913: goto B913;
      922: goto B922;
      936: goto B936;
      942: goto B942;
      955: goto B955;
      957: goto B957;
      963: goto B963;
      969: goto B969;
      976: goto B976;
      982: goto B982;
      988: goto B988;
      998: goto B998;
      1004: goto B1004;
      1010: goto B1010;
      1019: goto B1019;
      1025: goto B1025;
      1031: goto B1031;
      1037: goto B1037;
      1041: goto B1041;
      1046: goto B1046;
      1052: goto B1052;
      1058: goto B1058;
    else D.Trap('invalid continuation') end;
  B881:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 255;
    begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(913); goto B913 end else begin D.Step(905); goto B905 end;
  B905:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(894); goto B894 end else begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Pool()+4;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 936;
    D.Invoke(D.Target(3),1);
    Exit;
  B936:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(957); goto B957 end else begin D.Step(942); goto B942 end;
  B942:
    v1 := D.Check(D.Frame^+6);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+5;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 955;
    D.Invoke(D.Target(3),2);
    Exit;
  B955:
    D.Release(1);
    begin D.Step(957); goto B957 end;
  B957:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(969); goto B969 end else begin D.Step(963); goto B963 end;
  B963:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B969:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    PC := 976;
    D.Invoke(D.Target(3),31);
    Exit;
  B976:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(988); goto B988 end else begin D.Step(982); goto B982 end;
  B982:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B988:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Cardinal(v5) shl (10 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 998;
    D.Invoke(D.Target(3),31);
    Exit;
  B998:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1010); goto B1010 end else begin D.Step(1004); goto B1004 end;
  B1004:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(1024);
    PC := 1019;
    D.Invoke(D.Target(3),31);
    Exit;
  B1019:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 1037;
    D.Invoke(D.Target(3),17);
    Exit;
  B1037:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1041;
    D.Invoke(D.Target(3),20);
    Exit;
  B1041:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1046;
    D.Invoke(D.Target(3),3);
    Exit;
  B1046:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1058); goto B1058 end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1058:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1059, B1066, B1092, B1097, B1103, B1108, B1110, B1115, B1117, B1126, B1138, B1158, B1169, B1175, B1184, B1193, B1208, B1219, B1221, B1238;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1059: goto B1059;
      1066: goto B1066;
      1092: goto B1092;
      1097: goto B1097;
      1103: goto B1103;
      1108: goto B1108;
      1110: goto B1110;
      1115: goto B1115;
      1117: goto B1117;
      1126: goto B1126;
      1138: goto B1138;
      1158: goto B1158;
      1169: goto B1169;
      1175: goto B1175;
      1184: goto B1184;
      1193: goto B1193;
      1208: goto B1208;
      1219: goto B1219;
      1221: goto B1221;
      1238: goto B1238;
    else D.Trap('invalid continuation') end;
  B1059:
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 173;
    begin D.Step(1066); goto B1066 end;
  B1066:
    D.Words[D.Check(D.Frame^+7)] := 1000;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(D.Frame^+9)] := v7;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := Ord(v10 >= 0);
    if v11=0 then begin D.Step(1138); goto B1138 end else begin D.Step(1092); goto B1092 end;
  B1092:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 31;
    begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(1117); goto B1117 end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1110); goto B1110 end else begin D.Step(1108); goto B1108 end;
  B1108:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1117); goto B1117 end else begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1117); goto B1117 end;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1097); goto B1097 end else begin D.Step(1126); goto B1126 end;
  B1126:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(D.Frame^+9)] := v7;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := Ord(v10 >= 0);
    if v11=0 then begin D.Step(1208); goto B1208 end else begin D.Step(1158); goto B1158 end;
  B1158:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1193); goto B1193 end else begin D.Step(1169); goto B1169 end;
  B1169:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(1184); goto B1184 end else begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Check(v1);
    if Cardinal(v4)>31 then D.Trap('set element');
    D.Words[v5] := D.Words[v5] or (1 shl v4);
    begin D.Step(1184); goto B1184 end;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1169); goto B1169 end else begin D.Step(1193); goto B1193 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1208); goto B1208 end;
  B1208:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 < 3);
    if v5=0 then begin D.Step(1221); goto B1221 end else begin D.Step(1219); goto B1219 end;
  B1219:
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(1221); goto B1221 end;
  B1221:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1238); goto B1238 end;
  B1238:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1239, B1250, B1256, B1262, B1263, B1278, B1283, B1299, B1302, B1318, B1323, B1326, B1331, B1333, B1336, B1337, B1340, B1345, B1347, B1348, B1349, B1351, B1377, B1380, B1382, B1383, B1388, B1391, B1393, B1394, B1397, B1402, B1404, B1411;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1239: goto B1239;
      1250: goto B1250;
      1256: goto B1256;
      1262: goto B1262;
      1263: goto B1263;
      1278: goto B1278;
      1283: goto B1283;
      1299: goto B1299;
      1302: goto B1302;
      1318: goto B1318;
      1323: goto B1323;
      1326: goto B1326;
      1331: goto B1331;
      1333: goto B1333;
      1336: goto B1336;
      1337: goto B1337;
      1340: goto B1340;
      1345: goto B1345;
      1347: goto B1347;
      1348: goto B1348;
      1349: goto B1349;
      1351: goto B1351;
      1377: goto B1377;
      1380: goto B1380;
      1382: goto B1382;
      1383: goto B1383;
      1388: goto B1388;
      1391: goto B1391;
      1393: goto B1393;
      1394: goto B1394;
      1397: goto B1397;
      1402: goto B1402;
      1404: goto B1404;
      1411: goto B1411;
    else D.Trap('invalid continuation') end;
  B1239:
    D.SaveValues();
    v1 := D.Pool()+6;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 141);
    if v3=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 151);
    if v2=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 150);
    if v2=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1262); goto B1262 end;
  B1262:
    D.ReturnFrame();
    Exit;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := Ord(v8 >= 5);
    if v9=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1278); goto B1278 end;
  B1278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 14);
    if v2=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1283); goto B1283 end;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) + (4));
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord((v5>=0) and (v5<=1));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1299); goto B1299 end;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1302:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.ExternalWord(D.Target(5),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1318;
    D.Enter(3,D.Frame^);
    Exit;
  B1318:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1323;
    D.Invoke(D.Target(2),2);
    Exit;
  B1323:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1333); goto B1333 end else begin D.Step(1326); goto B1326 end;
  B1326:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 1331;
    D.Invoke(D.Target(2),2);
    Exit;
  B1331:
    D.Words[D.Global(4)] := 0;
    begin D.Step(1333); goto B1333 end;
  B1333:
    D.Finished^ := True;
    Exit;
  B1336:
    D.ReturnFrame();
    Exit;
  B1337:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1347); goto B1347 end else begin D.Step(1340); goto B1340 end;
  B1340:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 1345;
    D.Invoke(D.Target(2),2);
    Exit;
  B1345:
    D.Words[D.Global(4)] := 0;
    begin D.Step(1347); goto B1347 end;
  B1347:
    PC := 1348;
    D.Enter(4,D.Frame^);
    Exit;
  B1348:
    D.ReturnFrame();
    Exit;
  B1349:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (10));
    v3 := D.ExternalWord(D.Target(6),3);
    v4 := LongInt(Int64(v3) + (1));
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) - (20));
    v8 := D.ExternalWord(D.Target(6),3);
    v9 := LongInt(Int64(v8) + (1));
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v11 < 0);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(1380); goto B1380 end end else begin D.Step(1377); goto B1377 end;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 15);
    D.ResultWord(v2);
    begin D.Step(1380); goto B1380 end;
  B1380:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1383); goto B1383 end else begin D.Step(1382); goto B1382 end;
  B1382:
    D.ReturnFrame();
    Exit;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1391); goto B1391 end end else begin D.Step(1388); goto B1388 end;
  B1388:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 15);
    D.ResultWord(v2);
    begin D.Step(1391); goto B1391 end;
  B1391:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1394); goto B1394 end else begin D.Step(1393); goto B1393 end;
  B1393:
    D.ReturnFrame();
    Exit;
  B1394:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1404); goto B1404 end else begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 1402;
    D.Invoke(D.Target(2),2);
    Exit;
  B1402:
    D.Words[D.Global(4)] := 0;
    begin D.Step(1404); goto B1404 end;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Global(3)] := v4;
    PC := 1411;
    D.Enter(1,D.Frame^);
    Exit;
  B1411:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1412, B1439, B1445, B1455, B1469, B1480, B1494, B1498, B1519, B1533, B1542, B1547, B1558, B1572, B1586, B1597, B1601, B1605, B1633, B1642, B1651, B1656, B1666, B1680, B1692, B1707, B1712, B1717, B1721, B1738, B1747, B1765, B1773, B1778, B1783, B1803, B1812, B1824;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1412: goto B1412;
      1439: goto B1439;
      1445: goto B1445;
      1455: goto B1455;
      1469: goto B1469;
      1480: goto B1480;
      1494: goto B1494;
      1498: goto B1498;
      1519: goto B1519;
      1533: goto B1533;
      1542: goto B1542;
      1547: goto B1547;
      1558: goto B1558;
      1572: goto B1572;
      1586: goto B1586;
      1597: goto B1597;
      1601: goto B1601;
      1605: goto B1605;
      1633: goto B1633;
      1642: goto B1642;
      1651: goto B1651;
      1656: goto B1656;
      1666: goto B1666;
      1680: goto B1680;
      1692: goto B1692;
      1707: goto B1707;
      1712: goto B1712;
      1717: goto B1717;
      1721: goto B1721;
      1738: goto B1738;
      1747: goto B1747;
      1765: goto B1765;
      1773: goto B1773;
      1778: goto B1778;
      1783: goto B1783;
      1803: goto B1803;
      1812: goto B1812;
      1824: goto B1824;
    else D.Trap('invalid continuation') end;
  B1412:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := LongInt(Int64(16) * (v1));
    v3 := D.Check(Int64(v2)+35);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.ExternalWord(D.Target(6),3);
    v5 := LongInt(Int64(16) * (v4));
    v6 := D.Check(Int64(v5)+45);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1439;
    D.Invoke(D.Target(2),1);
    Exit;
  B1439:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1445;
    D.Invoke(D.Target(6),2);
    Exit;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1455;
    D.Invoke(D.Target(6),6);
    Exit;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1469;
    D.Invoke(D.Target(6),6);
    Exit;
  B1469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (10));
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(19);
    D.ResultWord(9);
    D.ResultWord(v3);
    PC := 1480;
    D.Invoke(D.Target(6),6);
    Exit;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (10));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (10));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (10));
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1494;
    D.Invoke(D.Target(6),6);
    Exit;
  B1494:
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(1498); goto B1498 end;
  B1498:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(9) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) - (11));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(20);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 1519;
    D.Invoke(D.Target(6),6);
    Exit;
  B1519:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (11));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (10));
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1533;
    D.Invoke(D.Target(6),6);
    Exit;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1498); goto B1498 end else begin D.Step(1542); goto B1542 end;
  B1542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1547;
    D.Invoke(D.Target(6),2);
    Exit;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (10));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(18);
    PC := 1558;
    D.Invoke(D.Target(6),11);
    Exit;
  B1558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (9));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (10));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1572;
    D.Invoke(D.Target(6),11);
    Exit;
  B1572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (9));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (2));
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1586;
    D.Invoke(D.Target(6),11);
    Exit;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (2));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(19);
    D.ResultWord(8);
    D.ResultWord(v3);
    PC := 1597;
    D.Invoke(D.Target(6),11);
    Exit;
  B1597:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(1601); goto B1601 end;
  B1601:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 15;
    begin D.Step(1605); goto B1605 end;
  B1605:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(6),3);
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v2) * (v4));
    v6 := LongInt(Int64(11) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.ExternalWord(D.Target(6),3);
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v7) * (v9));
    v11 := LongInt(Int64(20) + (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Cardinal(v13) shl (4 and 31));
    v15 := LongInt(Int64(v12) + (v14));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v15);
    PC := 1633;
    D.Invoke(D.Target(6),16);
    Exit;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1605); goto B1605 end else begin D.Step(1642); goto B1642 end;
  B1642:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1651); goto B1651 end;
  B1651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1656;
    D.Invoke(D.Target(6),2);
    Exit;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1666;
    D.Invoke(D.Target(6),6);
    Exit;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1680;
    D.Invoke(D.Target(6),6);
    Exit;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (10));
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(19);
    D.ResultWord(v3);
    D.ResultWord(19);
    PC := 1692;
    D.Invoke(D.Target(6),6);
    Exit;
  B1692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (10));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (10));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(20);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1707;
    D.Invoke(D.Target(6),6);
    Exit;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1712;
    D.Invoke(D.Target(6),2);
    Exit;
  B1712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1717;
    D.Invoke(D.Target(6),1);
    Exit;
  B1717:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(1721); goto B1721 end;
  B1721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) + (4));
    v5 := LongInt(Int64(v2) * (v4));
    v6 := LongInt(Int64(2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.ResultWord(v8);
    PC := 1738;
    D.Invoke(D.Target(6),13);
    Exit;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1721); goto B1721 end else begin D.Step(1747); goto B1747 end;
  B1747:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,5);
    D.Words[D.Check(Int64(v1)+18)] := v2;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(6)] := 200;
    D.Words[D.Global(7)] := 100;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1765;
    D.Invoke(D.Target(2),5);
    Exit;
  B1765:
    D.ResultWord(300);
    D.ResultWord(20);
    PC := 1773;
    D.Invoke(D.Target(2),1);
    Exit;
  B1773:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(1778); goto B1778 end;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1783;
    D.Invoke(D.Target(6),2);
    Exit;
  B1783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) * (20));
    v4 := LongInt(Int64(v3) - (20));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) * (20));
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(19);
    PC := 1803;
    D.Invoke(D.Target(6),11);
    Exit;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1812); goto B1812 end;
  B1812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+9)] := 340;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1824;
    D.Invoke(D.Target(2),5);
    Exit;
  B1824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1825, B1846, B1852, B1858, B1862, B1873, B1880, B1884, B1890, B1896, B1901, B1907, B1913, B1932, B1941, B1949, B1965, B1967, B1976;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1825: goto B1825;
      1846: goto B1846;
      1852: goto B1852;
      1858: goto B1858;
      1862: goto B1862;
      1873: goto B1873;
      1880: goto B1880;
      1884: goto B1884;
      1890: goto B1890;
      1896: goto B1896;
      1901: goto B1901;
      1907: goto B1907;
      1913: goto B1913;
      1932: goto B1932;
      1941: goto B1941;
      1949: goto B1949;
      1965: goto B1965;
      1967: goto B1967;
      1976: goto B1976;
    else D.Trap('invalid continuation') end;
  B1825:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Pool()+8;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 1846;
    D.Invoke(D.Target(3),1);
    Exit;
  B1846:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1858); goto B1858 end else begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1858:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1862;
    D.Invoke(D.Target(3),18);
    Exit;
  B1862:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Check(D.Frame^+9);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1873;
    D.Invoke(D.Target(1),1);
    Exit;
  B1873:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 1880;
    D.Invoke(D.Target(3),18);
    Exit;
  B1880:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1884;
    D.Invoke(D.Target(3),30);
    Exit;
  B1884:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1896); goto B1896 end else begin D.Step(1890); goto B1890 end;
  B1890:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1896:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1901;
    D.Invoke(D.Target(3),3);
    Exit;
  B1901:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1913); goto B1913 end else begin D.Step(1907); goto B1907 end;
  B1907:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1913:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(4) + (v6));
    v8 := LongInt(Int64(v7) + (256));
    v9 := Ord(v3 < v8);
    if v9=0 then begin D.Step(1967); goto B1967 end else begin D.Step(1932); goto B1932 end;
  B1932:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 1941;
    D.Invoke(D.Target(1),1);
    Exit;
  B1941:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 255;
    begin D.Step(1949); goto B1949 end;
  B1949:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1949); goto B1949 end else begin D.Step(1965); goto B1965 end;
  B1965:
    begin D.Step(1976); goto B1976 end;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Cardinal(v4) shl (8 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(Int64(v1)+3)] := v6;
    begin D.Step(1976); goto B1976 end;
  B1976:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1978, B1989, B1999, B2002, B2004, B2011, B2013, B2019, B2028, B2038, B2041, B2044, B2052, B2055, B2058, B2075, B2089, B2094, B2112, B2129, B2144, B2146, B2162, B2163, B2164, B2167;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1978: goto B1978;
      1989: goto B1989;
      1999: goto B1999;
      2002: goto B2002;
      2004: goto B2004;
      2011: goto B2011;
      2013: goto B2013;
      2019: goto B2019;
      2028: goto B2028;
      2038: goto B2038;
      2041: goto B2041;
      2044: goto B2044;
      2052: goto B2052;
      2055: goto B2055;
      2058: goto B2058;
      2075: goto B2075;
      2089: goto B2089;
      2094: goto B2094;
      2112: goto B2112;
      2129: goto B2129;
      2144: goto B2144;
      2146: goto B2146;
      2162: goto B2162;
      2163: goto B2163;
      2164: goto B2164;
      2167: goto B2167;
    else D.Trap('invalid continuation') end;
  B1978:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2004); goto B2004 end else begin D.Step(1989); goto B1989 end;
  B1989:
    v1 := D.Pool()+9;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1999;
    D.Invoke(D.Target(4),5);
    Exit;
  B1999:
    D.Finished^ := True;
    Exit;
  B2002:
    begin D.Step(2163); goto B2163 end;
  B2004:
    D.ResultWord(45);
    D.ResultWord(110);
    PC := 2011;
    D.Invoke(D.Target(5),3);
    Exit;
  B2011:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2146); goto B2146 end else begin D.Step(2013); goto B2013 end;
  B2013:
    v1 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2019;
    D.Invoke(D.Target(1),1);
    Exit;
  B2019:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 2028;
    D.Invoke(D.Target(1),1);
    Exit;
  B2028:
    v1 := D.Pool()+13;
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 2038;
    D.Invoke(D.Target(5),5);
    Exit;
  B2038:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2044); goto B2044 end else begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+1)] := 12;
    begin D.Step(2044); goto B2044 end;
  B2044:
    v1 := D.Pool()+14;
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 2052;
    D.Invoke(D.Target(5),5);
    Exit;
  B2052:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2058); goto B2058 end else begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.Pool()+15;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2075;
    D.Invoke(D.Target(4),5);
    Exit;
  B2075:
    D.Release(2);
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(256) * (v4));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 2089;
    D.Invoke(D.Target(1),1);
    Exit;
  B2089:
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(13)] := 255;
    begin D.Step(2094); goto B2094 end;
  B2094:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(11)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v2)+(v3))] := v5;
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Global(11)] := v7;
    v8 := D.Words[D.Global(13)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2094); goto B2094 end else begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(12)] := v2;
    D.Words[D.Global(10)] := 1;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(256) * (v4));
    D.Words[D.Global(13)] := v5;
    v6 := Ord(v5 >= 1);
    if v6=0 then begin D.Step(2163); goto B2163 end else begin D.Step(2129); goto B2129 end;
  B2129:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Global(12);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(10)] := v4;
    v5 := D.Words[D.Global(13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2129); goto B2129 end else begin D.Step(2144); goto B2144 end;
  B2144:
    begin D.Step(2163); goto B2163 end;
  B2146:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.ExternalWord(D.Target(5),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2162;
    D.Enter(7,D.Frame^);
    Exit;
  B2162:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    begin D.Step(2163); goto B2163 end;
  B2163:
    PC := 2164;
    D.Enter(6,D.Frame^);
    Exit;
  B2164:
    PC := 2167;
    D.Invoke(D.Target(2),10);
    Exit;
  B2167:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    32..404: Routine2;
    412..874: Routine1;
    881..1058: Routine3;
    1059..1238: Routine4;
    1239..1411: Routine5;
    1412..1824: Routine6;
    1825..1976: Routine7;
    1978..2167: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
