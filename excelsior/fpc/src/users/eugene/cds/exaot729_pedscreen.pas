unit ExAot729_pedScreen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/pedScreen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init729(var Image: TCodeModule);
procedure Run729(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init729(var Image: TCodeModule);
  const DataBytes: array[0..139] of Byte = (
    112,101,100,83,99,114,101,101,110,0,0,0,37,115,0,0,37,115,0,0,0,0,0,0,37,8,0,0,18,7,0,0,
    93,7,0,0,70,7,0,0,173,7,0,0,199,7,0,0,6,8,0,0,19,8,0,0,100,0,0,0,153,0,0,0,
    78,1,0,0,36,1,0,0,140,2,0,0,248,2,0,0,137,3,0,0,253,3,0,0,184,5,0,0,108,4,0,0,
    121,4,0,0,134,4,0,0,171,4,0,0,56,6,0,0,129,6,0,0,163,6,0,0,197,6,0,0,19,0,0,0,
    80,0,0,0,18,0,0,0,208,7,0,0);

  begin with Image do begin
    Name := 'pedScreen'; Path := Name+'.pas';
    Pool := 6; Procs := 25; Code := Procs;
    Multi := 2; Extra := 2080;
    Globals := 57; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 846;
    Imports[1].Target := 857;
    Imports[2].Target := 847;
    Imports[3].Target := 559;
    Imports[4].Target := 55;
    Imports[5].Target := 556;
  end end;

procedure Run729(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B100, B106, B107, B115, B119, B126, B131, B133, B144, B152;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      100: goto B100;
      106: goto B106;
      107: goto B107;
      115: goto B115;
      119: goto B119;
      126: goto B126;
      131: goto B131;
      133: goto B133;
      144: goto B144;
      152: goto B152;
    else D.Trap('invalid continuation') end;
  B100:
    v1 := D.Words[D.Global(40)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(107); goto B107 end else begin D.Step(106); goto B106 end;
  B106:
    D.ReturnFrame();
    Exit;
  B107:
    v1 := D.Global(40);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 1);
    D.ResultWord(0);
    PC := 115;
    D.Invoke(D.Target(5),3);
    Exit;
  B115:
    D.ResultWord(3);
    PC := 119;
    D.Invoke(D.Target(5),2);
    Exit;
  B119:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Global(36)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(131); goto B131 end end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Words[D.Global(37)];
    v2 := D.Words[D.Global(38)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(131); goto B131 end;
  B131:
    v1 := D.Argument();
    if v1=0 then begin D.Step(144); goto B144 end else begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Global(37)];
    v3 := D.Words[D.Global(36)];
    v4 := D.Words[D.Global(38)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 144;
    D.Invoke(D.Target(5),6);
    Exit;
  B144:
    v1 := D.Words[D.Global(36)];
    v2 := D.Words[D.Global(38)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 152;
    D.Invoke(D.Target(5),11);
    Exit;
  B152:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B153, B201, B207, B213, B217, B219, B220, B227, B228, B234, B254, B258, B265, B270, B272, B283, B291;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      153: goto B153;
      201: goto B201;
      207: goto B207;
      213: goto B213;
      217: goto B217;
      219: goto B219;
      220: goto B220;
      227: goto B227;
      228: goto B228;
      234: goto B234;
      254: goto B254;
      258: goto B258;
      265: goto B265;
      270: goto B270;
      272: goto B272;
      283: goto B283;
      291: goto B291;
    else D.Trap('invalid continuation') end;
  B153:
    D.Reserve(4);
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(33)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(31)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Global(24)];
    v7 := D.Words[D.Global(33)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Global(31)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v8,v9,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Global(25)];
    v12 := D.Words[D.Global(34)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Global(32)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v13,v14,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.Words[D.Global(26)];
    v17 := D.Words[D.Global(34)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.Words[D.Global(32)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v18,v19,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v20;
    v21 := D.Global(39);
    v22 := D.Check(v21);
    D.Words[v22] := D.Words[v22] and not (1 shl 1);
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Global(35)];
    v25 := Ord(v23 <> v24);
    if v25<>0 then begin D.ResultWord(1); begin D.Step(217); goto B217 end end else begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(36)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(217); goto B217 end end else begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(37)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(217); goto B217 end end else begin D.Step(213); goto B213 end;
  B213:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(38)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Argument();
    if v1=0 then begin D.Step(220); goto B220 end else begin D.Step(219); goto B219 end;
  B219:
    PC := 220;
    D.Enter(8,D.Frame^);
    Exit;
  B220:
    v1 := D.Words[D.Global(39)];
    v2 := 19 and (v1);
    if v2=0 then begin D.Step(228); goto B228 end else begin D.Step(227); goto B227 end;
  B227:
    D.ReturnFrame();
    Exit;
  B228:
    v1 := D.Words[D.Global(40)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(291); goto B291 end else begin D.Step(234); goto B234 end;
  B234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(35)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(36)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(37)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(38)] := v4;
    v5 := D.Global(40);
    v6 := D.Check(v5);
    D.Words[v6] := D.Words[v6] and not (1 shl 1);
    D.ResultWord(0);
    PC := 254;
    D.Invoke(D.Target(5),3);
    Exit;
  B254:
    D.ResultWord(3);
    PC := 258;
    D.Invoke(D.Target(5),2);
    Exit;
  B258:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Global(36)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(270); goto B270 end end else begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Words[D.Global(37)];
    v2 := D.Words[D.Global(38)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(270); goto B270 end;
  B270:
    v1 := D.Argument();
    if v1=0 then begin D.Step(283); goto B283 end else begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Global(37)];
    v3 := D.Words[D.Global(36)];
    v4 := D.Words[D.Global(38)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 283;
    D.Invoke(D.Target(5),6);
    Exit;
  B283:
    v1 := D.Words[D.Global(36)];
    v2 := D.Words[D.Global(38)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 291;
    D.Invoke(D.Target(5),11);
    Exit;
  B291:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B292, B300, B305, B306, B311, B313, B317, B332;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      292: goto B292;
      300: goto B300;
      305: goto B305;
      306: goto B306;
      311: goto B311;
      313: goto B313;
      317: goto B317;
      332: goto B332;
    else D.Trap('invalid continuation') end;
  B292:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(306); goto B306 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 305;
    D.Enter(11,v3);
    Exit;
  B305:
    D.ReturnFrame();
    Exit;
  B306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(313); goto B313 end else begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B313:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 >= v8);
    if v9=0 then begin D.Step(317); goto B317 end else begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B334, B342, B343, B373, B377, B379, B385, B389, B391, B392, B398, B402, B404, B410, B414, B416, B417, B422, B429, B434, B439, B450, B451, B456, B467, B468, B483, B484, B490, B493, B505, B510, B514, B519, B527, B528, B532, B533, B561, B565, B572, B573, B628, B634, B645, B651;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      334: goto B334;
      342: goto B342;
      343: goto B343;
      373: goto B373;
      377: goto B377;
      379: goto B379;
      385: goto B385;
      389: goto B389;
      391: goto B391;
      392: goto B392;
      398: goto B398;
      402: goto B402;
      404: goto B404;
      410: goto B410;
      414: goto B414;
      416: goto B416;
      417: goto B417;
      422: goto B422;
      429: goto B429;
      434: goto B434;
      439: goto B439;
      450: goto B450;
      451: goto B451;
      456: goto B456;
      467: goto B467;
      468: goto B468;
      483: goto B483;
      484: goto B484;
      490: goto B490;
      493: goto B493;
      505: goto B505;
      510: goto B510;
      514: goto B514;
      519: goto B519;
      527: goto B527;
      528: goto B528;
      532: goto B532;
      533: goto B533;
      561: goto B561;
      565: goto B565;
      572: goto B572;
      573: goto B573;
      628: goto B628;
      634: goto B634;
      645: goto B645;
      651: goto B651;
    else D.Trap('invalid continuation') end;
  B334:
    D.SaveValues();
    D.Reserve(18);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(343); goto B343 end else begin D.Step(342); goto B342 end;
  B342:
    D.ReturnFrame();
    Exit;
  B343:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.ExternalWord(D.Target(5),14);
    D.Words[D.Check(D.Frame^+27)] := v3;
    v4 := D.ExternalWord(D.Target(5),15);
    D.Words[D.Check(D.Frame^+26)] := v4;
    v5 := D.ExternalWord(D.Target(5),17);
    D.Words[D.Check(D.Frame^+24)] := v5;
    v6 := D.ExternalWord(D.Target(5),16);
    D.Words[D.Check(D.Frame^+25)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+27)];
    v9 := Ord(v7 < v8);
    if v9=0 then begin D.ResultWord(0); begin D.Step(377); goto B377 end end else begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+27)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(389); goto B389 end end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(392); goto B392 end else begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Argument();
    if v1=0 then begin D.Step(392); goto B392 end else begin D.Step(391); goto B391 end;
  B391:
    D.ReturnFrame();
    Exit;
  B392:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+26)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(402); goto B402 end end else begin D.Step(398); goto B398 end;
  B398:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+26)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(402); goto B402 end;
  B402:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(414); goto B414 end end else begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(417); goto B417 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(414); goto B414 end;
  B414:
    v1 := D.Argument();
    if v1=0 then begin D.Step(417); goto B417 end else begin D.Step(416); goto B416 end;
  B416:
    D.ReturnFrame();
    Exit;
  B417:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(484); goto B484 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 429;
    D.Invoke(D.Target(5),6);
    Exit;
  B429:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(483); goto B483 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(451); goto B451 end else begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 450;
    D.Invoke(D.Target(5),6);
    Exit;
  B450:
    D.ReturnFrame();
    Exit;
  B451:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(468); goto B468 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 467;
    D.Invoke(D.Target(5),6);
    Exit;
  B467:
    D.ReturnFrame();
    Exit;
  B468:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 483;
    D.Invoke(D.Target(5),6);
    Exit;
  B483:
    D.ReturnFrame();
    Exit;
  B484:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(493); goto B493 end else begin D.Step(490); goto B490 end;
  B490:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(493); goto B493 end;
  B493:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(510); goto B510 end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(528); goto B528 end;
  B510:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(519); goto B519 end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(528); goto B528 end;
  B519:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) * (v3));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 527;
    D.Enter(11,D.Frame^);
    Exit;
  B527:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(533); goto B533 end else begin D.Step(532); goto B532 end;
  B532:
    D.ReturnFrame();
    Exit;
  B533:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Words[D.Check(D.Frame^+11)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v9,v10,kdDiv);
    v12 := SarLongInt(v11,1 and 31);
    v13 := D.ExternalWord(D.Target(5),8);
    v14 := LongInt(Int64(v12) * (v13));
    v15 := D.ExternalWord(D.Target(5),9);
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v14,v15,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v16;
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := Ord(v17=0);
    if v18=0 then begin D.Step(573); goto B573 end else begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(573); goto B573 end else begin D.Step(565); goto B565 end;
  B565:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 572;
    D.Invoke(D.Target(5),6);
    Exit;
  B572:
    D.ReturnFrame();
    Exit;
  B573:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+17)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+20)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+21)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(D.Frame^+18)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := LongInt(Int64(v16) + (v17));
    D.Words[D.Check(D.Frame^+19)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+13)];
    v21 := LongInt(Int64(v19) + (v20));
    D.Words[D.Check(D.Frame^+22)] := v21;
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+23)] := v24;
    v25 := D.Words[D.Check(D.Frame^+14)];
    v26 := SarLongInt(v25,1 and 31);
    D.Words[D.Check(D.Frame^+15)] := v26;
    v27 := D.Words[D.Check(D.Frame^+16)];
    v28 := D.Words[D.Check(D.Frame^+20)];
    v29 := D.Words[D.Check(D.Frame^+18)];
    v30 := D.Words[D.Check(D.Frame^+22)];
    D.ResultWord(v27);
    D.ResultWord(v28);
    D.ResultWord(v29);
    D.ResultWord(v30);
    PC := 628;
    D.Invoke(D.Target(5),6);
    Exit;
  B628:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 634;
    D.Invoke(D.Target(5),8);
    Exit;
  B634:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+23)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 645;
    D.Invoke(D.Target(5),6);
    Exit;
  B645:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 651;
    D.Invoke(D.Target(5),8);
    Exit;
  B651:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B652, B659, B664, B689, B694, B699, B701, B707, B709, B713, B748, B752, B757;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      652: goto B652;
      659: goto B659;
      664: goto B664;
      689: goto B689;
      694: goto B694;
      699: goto B699;
      701: goto B701;
      707: goto B707;
      709: goto B709;
      713: goto B713;
      748: goto B748;
      752: goto B752;
      757: goto B757;
    else D.Trap('invalid continuation') end;
  B652:
    D.Reserve(3);
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(709); goto B709 end else begin D.Step(659); goto B659 end;
  B659:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(709); goto B709 end else begin D.Step(664); goto B664 end;
  B664:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(33)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(31)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Global(34)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Global(32)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v8,v9,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Global(14)];
    v12 := D.Words[D.Global(31)];
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v11,v12,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := D.Words[D.Global(15)];
    D.ResultWord(v14);
    PC := 689;
    D.Invoke(D.Target(5),2);
    Exit;
  B689:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(701); goto B701 end else begin D.Step(694); goto B694 end;
  B694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 699;
    D.Invoke(D.Target(5),7);
    Exit;
  B699:
    begin D.Step(748); goto B748 end;
  B701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 707;
    D.Invoke(D.Target(5),8);
    Exit;
  B707:
    begin D.Step(748); goto B748 end;
  B709:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 713;
    D.Invoke(D.Target(5),2);
    Exit;
  B713:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(33)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(31)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Global(34)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Global(32)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v8,v9,kdDiv);
    v11 := D.Words[D.Global(11)];
    v12 := D.Words[D.Global(33)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Global(31)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v13,v14,kdDiv);
    v16 := D.Words[D.Global(13)];
    v17 := D.Words[D.Global(34)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.Words[D.Global(32)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v18,v19,kdDiv);
    v21 := D.Words[D.Global(14)];
    v22 := LongInt(Cardinal(v21) shl (2 and 31));
    v23 := D.Words[D.Global(31)];
    if v23=0 then D.Trap('division by zero');
    v24 := KronosDivide(v22,v23,kdDiv);
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(v15);
    D.ResultWord(v20);
    D.ResultWord(v24);
    PC := 748;
    D.Enter(10,D.Frame^);
    Exit;
  B748:
    v1 := D.Words[D.Global(41)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(757); goto B757 end end else begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Words[D.Global(39)];
    v2 := 17 and (v1);
    D.ResultWord(v2);
    begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Argument();
    D.Words[D.Global(41)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B760, B780, B836, B890;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      760: goto B760;
      780: goto B780;
      836: goto B836;
      890: goto B890;
    else D.Trap('invalid continuation') end;
  B760:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(RolDWord(Cardinal(v3),12 and 31));
    v5 := v4 and (4095);
    D.Words[D.Global(14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord((Cardinal(1)<32) and Odd(Cardinal(v7) shr (1 and 31)));
    if v8=0 then begin D.Step(836); goto B836 end else begin D.Step(780); goto B780 end;
  B780:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(43)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(14)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (32768));
    D.Words[D.Global(10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(RorDWord(Cardinal(v9),16 and 31));
    v11 := D.Words[D.Global(43)];
    v12 := v10 and (v11);
    v13 := D.Words[D.Global(14)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := LongInt(Int64(v14) - (32768));
    D.Words[D.Global(12)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Global(43)];
    v19 := v17 and (v18);
    v20 := D.Words[D.Global(14)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v21) - (32768));
    D.Words[D.Global(11)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := LongInt(RorDWord(Cardinal(v24),16 and 31));
    v26 := D.Words[D.Global(43)];
    v27 := v25 and (v26);
    v28 := D.Words[D.Global(14)];
    v29 := LongInt(Int64(v27) - (v28));
    v30 := LongInt(Int64(v29) - (32768));
    D.Words[D.Global(13)] := v30;
    begin D.Step(890); goto B890 end;
  B836:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(43)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(14)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (32768));
    D.Words[D.Global(10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(RorDWord(Cardinal(v9),16 and 31));
    v11 := D.Words[D.Global(43)];
    v12 := v10 and (v11);
    v13 := D.Words[D.Global(14)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := LongInt(Int64(v14) - (32768));
    D.Words[D.Global(13)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Global(43)];
    v19 := v17 and (v18);
    v20 := D.Words[D.Global(14)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v21) - (32768));
    D.Words[D.Global(11)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := LongInt(RorDWord(Cardinal(v24),16 and 31));
    v26 := D.Words[D.Global(43)];
    v27 := v25 and (v26);
    v28 := D.Words[D.Global(14)];
    v29 := LongInt(Int64(v27) - (v28));
    v30 := LongInt(Int64(v29) - (32768));
    D.Words[D.Global(12)] := v30;
    begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(RorDWord(Cardinal(v2),12 and 31));
    v4 := v3 and (255);
    D.Words[D.Global(15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord((Cardinal(0)<32) and Odd(Cardinal(v6) shr (0 and 31)));
    D.Words[D.Global(16)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B905, B920, B922, B928, B930, B932, B933, B941, B942, B956, B960, B1003, B1005, B1006, B1010, B1011, B1020;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      905: goto B905;
      920: goto B920;
      922: goto B922;
      928: goto B928;
      930: goto B930;
      932: goto B932;
      933: goto B933;
      941: goto B941;
      942: goto B942;
      956: goto B956;
      960: goto B960;
      1003: goto B1003;
      1005: goto B1005;
      1006: goto B1006;
      1010: goto B1010;
      1011: goto B1011;
      1020: goto B1020;
    else D.Trap('invalid continuation') end;
  B905:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 920;
    D.Invoke(D.Target(1),1);
    Exit;
  B920:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(930); goto B930 end end else begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(930); goto B930 end end else begin D.Step(928); goto B928 end;
  B928:
    v1 := D.Words[D.Global(41)];
    D.ResultWord(v1);
    begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Argument();
    if v1=0 then begin D.Step(933); goto B933 end else begin D.Step(932); goto B932 end;
  B932:
    D.ReturnFrame();
    Exit;
  B933:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(942); goto B942 end else begin D.Step(941); goto B941 end;
  B941:
    D.ReturnFrame();
    Exit;
  B942:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Check(Int64(v4)+Int64(v6)*3);
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1011); goto B1011 end else begin D.Step(960); goto B960 end;
  B960:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(43)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(46)];
    v6 := Ord(v4 <= v5);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(43)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Global(47)];
    v13 := Ord(v11 <= v12);
    v14 := v6 and (v13);
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(43)];
    v18 := v16 and (v17);
    v19 := D.Words[D.Global(44)];
    v20 := Ord(v18 >= v19);
    v21 := v14 and (v20);
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(RorDWord(Cardinal(v23),16 and 31));
    v25 := D.Words[D.Global(43)];
    v26 := v24 and (v25);
    v27 := D.Words[D.Global(45)];
    v28 := Ord(v26 >= v27);
    v29 := v21 and (v28);
    if v29=0 then begin D.Step(1011); goto B1011 end else begin D.Step(1003); goto B1003 end;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1005;
    D.Enter(13,D.Frame^);
    Exit;
  B1005:
    PC := 1006;
    D.Enter(12,D.Frame^);
    Exit;
  B1006:
    v1 := D.Words[D.Global(41)];
    if v1=0 then begin D.Step(1011); goto B1011 end else begin D.Step(1010); goto B1010 end;
  B1010:
    D.ReturnFrame();
    Exit;
  B1011:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(956); goto B956 end else begin D.Step(1020); goto B1020 end;
  B1020:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1021, B1030, B1040, B1047, B1057, B1099;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1021: goto B1021;
      1030: goto B1030;
      1040: goto B1040;
      1047: goto B1047;
      1057: goto B1057;
      1099: goto B1099;
    else D.Trap('invalid continuation') end;
  B1021:
    D.Reserve(1);
    v1 := D.Words[D.Global(44)];
    v2 := D.Words[D.Global(46)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1030); goto B1030 end;
  B1030:
    v1 := D.Words[D.Global(44)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(46)];
    D.Words[D.Global(44)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(46)] := v3;
    begin D.Step(1040); goto B1040 end;
  B1040:
    v1 := D.Words[D.Global(45)];
    v2 := D.Words[D.Global(47)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1057); goto B1057 end else begin D.Step(1047); goto B1047 end;
  B1047:
    v1 := D.Words[D.Global(45)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(47)];
    D.Words[D.Global(45)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(47)] := v3;
    begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Words[D.Global(44)];
    v2 := LongInt(Int64(v1) + (32768));
    D.Words[D.Global(44)] := v2;
    v3 := D.Words[D.Global(46)];
    v4 := LongInt(Int64(v3) + (32768));
    D.Words[D.Global(46)] := v4;
    v5 := D.Words[D.Global(45)];
    v6 := LongInt(Int64(v5) + (32768));
    D.Words[D.Global(45)] := v6;
    v7 := D.Words[D.Global(47)];
    v8 := LongInt(Int64(v7) + (32768));
    D.Words[D.Global(47)] := v8;
    v9 := D.Words[D.Global(20)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Token(0,14);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1099;
    D.Invoke(D.Target(1),9);
    Exit;
  B1099:
    v1 := D.Words[D.Global(44)];
    v2 := LongInt(Int64(v1) - (32768));
    D.Words[D.Global(44)] := v2;
    v3 := D.Words[D.Global(46)];
    v4 := LongInt(Int64(v3) - (32768));
    D.Words[D.Global(46)] := v4;
    v5 := D.Words[D.Global(45)];
    v6 := LongInt(Int64(v5) - (32768));
    D.Words[D.Global(45)] := v6;
    v7 := D.Words[D.Global(47)];
    v8 := LongInt(Int64(v7) - (32768));
    D.Words[D.Global(47)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1132, B1141, B1143;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1132: goto B1132;
      1141: goto B1141;
      1143: goto B1143;
    else D.Trap('invalid continuation') end;
  B1132:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1141); goto B1141 end;
  B1141:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1145, B1154, B1156;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1145: goto B1145;
      1154: goto B1154;
      1156: goto B1156;
    else D.Trap('invalid continuation') end;
  B1145:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1158, B1162;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1158: goto B1158;
      1162: goto B1162;
    else D.Trap('invalid continuation') end;
  B1158:
    D.ResultWord(0);
    PC := 1162;
    D.Invoke(D.Target(5),5);
    Exit;
  B1162:
    v1 := D.Words[D.Global(40)];
    v2 := v1 or (35);
    D.Words[D.Global(40)] := v2;
    D.Words[D.Global(42)] := 15;
    D.Words[D.Global(27)] := 0;
    v3 := -(1);
    D.Words[D.Global(29)] := v3;
    D.Words[D.Global(28)] := 0;
    v4 := -(1);
    D.Words[D.Global(30)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Global(33)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.Words[D.Global(34)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1195, B1199, B1203, B1204, B1211, B1216, B1218, B1248, B1253, B1271, B1275, B1287, B1296, B1313, B1318, B1324, B1340, B1364, B1369, B1375, B1384, B1401, B1406, B1412, B1427, B1450, B1456, B1463;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1195: goto B1195;
      1199: goto B1199;
      1203: goto B1203;
      1204: goto B1204;
      1211: goto B1211;
      1216: goto B1216;
      1218: goto B1218;
      1248: goto B1248;
      1253: goto B1253;
      1271: goto B1271;
      1275: goto B1275;
      1287: goto B1287;
      1296: goto B1296;
      1313: goto B1313;
      1318: goto B1318;
      1324: goto B1324;
      1340: goto B1340;
      1364: goto B1364;
      1369: goto B1369;
      1375: goto B1375;
      1384: goto B1384;
      1401: goto B1401;
      1406: goto B1406;
      1412: goto B1412;
      1427: goto B1427;
      1450: goto B1450;
      1456: goto B1456;
      1463: goto B1463;
    else D.Trap('invalid continuation') end;
  B1195:
    D.ResultWord(2);
    PC := 1199;
    D.Invoke(D.Target(5),3);
    Exit;
  B1199:
    v1 := D.Words[D.Global(41)];
    if v1=0 then begin D.Step(1204); goto B1204 end else begin D.Step(1203); goto B1203 end;
  B1203:
    D.ReturnFrame();
    Exit;
  B1204:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Global(29)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1216); goto B1216 end end else begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(30)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1287); goto B1287 end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.Words[D.Global(33)];
    D.Words[D.Global(44)] := v1;
    v2 := D.Words[D.Global(33)];
    v3 := D.Words[D.Global(31)];
    v4 := LongInt(Int64(799) * (v3));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Global(46)] := v5;
    v6 := D.Words[D.Global(34)];
    D.Words[D.Global(45)] := v6;
    v7 := D.Words[D.Global(34)];
    v8 := D.Words[D.Global(32)];
    v9 := LongInt(Int64(251) * (v8));
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Global(47)] := v10;
    PC := 1248;
    D.Enter(15,D.Frame^);
    Exit;
  B1248:
    v1 := D.Words[D.Global(41)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1271); goto B1271 end else begin D.Step(1253); goto B1253 end;
  B1253:
    v1 := D.Words[D.Global(44)];
    D.Words[D.Global(27)] := v1;
    v2 := D.Words[D.Global(46)];
    D.Words[D.Global(29)] := v2;
    v3 := D.Words[D.Global(45)];
    D.Words[D.Global(28)] := v3;
    v4 := D.Words[D.Global(47)];
    D.Words[D.Global(30)] := v4;
    begin D.Step(1199); goto B1199 end;
  B1271:
    D.ResultWord(0);
    PC := 1275;
    D.Invoke(D.Target(5),5);
    Exit;
  B1275:
    v1 := D.Words[D.Global(40)];
    v2 := v1 or (35);
    D.Words[D.Global(40)] := v2;
    D.Words[D.Global(42)] := 15;
    begin D.Step(1199); goto B1199 end;
  B1287:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Global(33)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1296); goto B1296 end;
  B1296:
    v1 := D.Words[D.Global(33)];
    D.Words[D.Global(44)] := v1;
    v2 := D.Words[D.Global(27)];
    D.Words[D.Global(46)] := v2;
    v3 := D.Words[D.Global(28)];
    D.Words[D.Global(45)] := v3;
    v4 := D.Words[D.Global(30)];
    D.Words[D.Global(47)] := v4;
    PC := 1313;
    D.Enter(15,D.Frame^);
    Exit;
  B1313:
    v1 := D.Words[D.Global(41)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Global(44)];
    D.Words[D.Global(27)] := v1;
    begin D.Step(1199); goto B1199 end;
  B1324:
    v1 := D.Words[D.Global(33)];
    v2 := D.Words[D.Global(31)];
    v3 := LongInt(Int64(799) * (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(29)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(1375); goto B1375 end else begin D.Step(1340); goto B1340 end;
  B1340:
    v1 := D.Words[D.Global(29)];
    D.Words[D.Global(44)] := v1;
    v2 := D.Words[D.Global(33)];
    v3 := D.Words[D.Global(31)];
    v4 := LongInt(Int64(799) * (v3));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Global(46)] := v5;
    v6 := D.Words[D.Global(28)];
    D.Words[D.Global(45)] := v6;
    v7 := D.Words[D.Global(30)];
    D.Words[D.Global(47)] := v7;
    PC := 1364;
    D.Enter(15,D.Frame^);
    Exit;
  B1364:
    v1 := D.Words[D.Global(41)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1369); goto B1369 end;
  B1369:
    v1 := D.Words[D.Global(46)];
    D.Words[D.Global(29)] := v1;
    begin D.Step(1199); goto B1199 end;
  B1375:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(34)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(1412); goto B1412 end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Words[D.Global(27)];
    D.Words[D.Global(44)] := v1;
    v2 := D.Words[D.Global(29)];
    D.Words[D.Global(46)] := v2;
    v3 := D.Words[D.Global(34)];
    D.Words[D.Global(45)] := v3;
    v4 := D.Words[D.Global(28)];
    D.Words[D.Global(47)] := v4;
    PC := 1401;
    D.Enter(15,D.Frame^);
    Exit;
  B1401:
    v1 := D.Words[D.Global(41)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.Words[D.Global(45)];
    D.Words[D.Global(28)] := v1;
    begin D.Step(1199); goto B1199 end;
  B1412:
    v1 := D.Words[D.Global(34)];
    v2 := D.Words[D.Global(32)];
    v3 := LongInt(Int64(251) * (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(30)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(1463); goto B1463 end else begin D.Step(1427); goto B1427 end;
  B1427:
    v1 := D.Words[D.Global(27)];
    D.Words[D.Global(44)] := v1;
    v2 := D.Words[D.Global(29)];
    D.Words[D.Global(46)] := v2;
    v3 := D.Words[D.Global(30)];
    D.Words[D.Global(45)] := v3;
    v4 := D.Words[D.Global(34)];
    v5 := D.Words[D.Global(32)];
    v6 := LongInt(Int64(251) * (v5));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Global(47)] := v7;
    PC := 1450;
    D.Enter(15,D.Frame^);
    Exit;
  B1450:
    v1 := D.Words[D.Global(41)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1456); goto B1456 end;
  B1456:
    v1 := D.Words[D.Global(47)];
    D.Words[D.Global(30)] := v1;
    begin D.Step(1199); goto B1199 end;
  B1463:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1464, B1499, B1504, B1512, B1517, B1521, B1525, B1566, B1573, B1580, B1587, B1591;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      1464: goto B1464;
      1499: goto B1499;
      1504: goto B1504;
      1512: goto B1512;
      1517: goto B1517;
      1521: goto B1521;
      1525: goto B1525;
      1566: goto B1566;
      1573: goto B1573;
      1580: goto B1580;
      1587: goto B1587;
      1591: goto B1591;
    else D.Trap('invalid continuation') end;
  B1464:
    D.Reserve(9);
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(5),12);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) * (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.ExternalWord(D.Target(5),13);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) * (v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Global(39);
    v14 := D.Check(v13);
    D.Words[v14] := D.Words[v14] and not (1 shl 0);
    v15 := D.Global(40);
    v16 := D.Check(v15);
    D.Words[v16] := D.Words[v16] or (1 shl 0);
    PC := 1499;
    D.Enter(8,D.Frame^);
    Exit;
  B1499:
    D.Words[D.Global(41)] := 0;
    PC := 1504;
    D.Enter(19,D.Frame^);
    Exit;
  B1504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(31)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(32)] := v2;
    PC := 1512;
    D.Enter(20,D.Frame^);
    Exit;
  B1512:
    v1 := D.Words[D.Global(41)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1591); goto B1591 end else begin D.Step(1517); goto B1517 end;
  B1517:
    D.ResultWord(2);
    PC := 1521;
    D.Invoke(D.Target(5),3);
    Exit;
  B1521:
    D.ResultWord(3);
    PC := 1525;
    D.Invoke(D.Target(5),2);
    Exit;
  B1525:
    v1 := D.Words[D.Global(33)];
    v2 := -(v1);
    v3 := D.Words[D.Global(31)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(34)];
    v6 := -(v5);
    v7 := D.Words[D.Global(32)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Global(20)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Global(33)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.Words[D.Global(31)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v12,v13,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Global(20)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := D.Words[D.Global(34)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.Words[D.Global(32)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v18,v19,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v20;
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v24);
    PC := 1566;
    D.Invoke(D.Target(5),6);
    Exit;
  B1566:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1573;
    D.Invoke(D.Target(5),6);
    Exit;
  B1573:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1580;
    D.Invoke(D.Target(5),6);
    Exit;
  B1580:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1587;
    D.Invoke(D.Target(5),6);
    Exit;
  B1587:
    v1 := D.Global(40);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] and not (1 shl 0);
    begin D.Step(1591); goto B1591 end;
  B1591:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1592, B1618, B1623, B1649, B1651, B1660;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1592: goto B1592;
      1618: goto B1618;
      1623: goto B1623;
      1649: goto B1649;
      1651: goto B1651;
      1660: goto B1660;
    else D.Trap('invalid continuation') end;
  B1592:
    D.Reserve(5);
    v1 := D.Reserve(80);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(19)];
    D.ForwardWords(v1,v2,80);
    v3 := D.Words[D.Global(42)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(42)] := 0;
    v4 := D.Global(39);
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] and not (1 shl 5);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1651); goto B1651 end else begin D.Step(1623); goto B1623 end;
  B1623:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v2);
    v3 := D.Pool()+3;
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>3) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*20);
    D.Words[D.Check(Int64(v4)+0)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 1649;
    D.Invoke(D.Target(5),16);
    Exit;
  B1649:
    D.Release(2);
    begin D.Step(1651); goto B1651 end;
  B1651:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1618); goto B1618 end else begin D.Step(1660); goto B1660 end;
  B1660:
    v1 := D.Global(40);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] and not (1 shl 5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1665, B1673, B1698;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1665: goto B1665;
      1673: goto B1673;
      1698: goto B1698;
    else D.Trap('invalid continuation') end;
  B1665:
    v1 := D.Global(39);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] and not (1 shl 2);
    D.ResultWord(2);
    PC := 1673;
    D.Invoke(D.Target(5),3);
    Exit;
  B1673:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Global(10)] := v1;
    v2 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Global(11)] := v2;
    v3 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Global(12)] := v3;
    v4 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Global(13)] := v4;
    v5 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Global(14)] := v5;
    v6 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Global(15)] := v6;
    PC := 1698;
    D.Enter(12,D.Frame^);
    Exit;
  B1698:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1699, B1707, B1732;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1699: goto B1699;
      1707: goto B1707;
      1732: goto B1732;
    else D.Trap('invalid continuation') end;
  B1699:
    v1 := D.Global(39);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] and not (1 shl 3);
    D.ResultWord(0);
    PC := 1707;
    D.Invoke(D.Target(5),3);
    Exit;
  B1707:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Global(10)] := v1;
    v2 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Global(11)] := v2;
    v3 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Global(12)] := v3;
    v4 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Global(13)] := v4;
    v5 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Global(14)] := v5;
    v6 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Global(15)] := v6;
    PC := 1732;
    D.Enter(12,D.Frame^);
    Exit;
  B1732:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1733, B1740, B1746, B1750, B1751, B1760, B1762, B1764, B1773, B1774, B1776, B1785, B1787, B1789, B1795, B1797, B1799, B1805, B1807, B1809;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1733: goto B1733;
      1740: goto B1740;
      1746: goto B1746;
      1750: goto B1750;
      1751: goto B1751;
      1760: goto B1760;
      1762: goto B1762;
      1764: goto B1764;
      1773: goto B1773;
      1774: goto B1774;
      1776: goto B1776;
      1785: goto B1785;
      1787: goto B1787;
      1789: goto B1789;
      1795: goto B1795;
      1797: goto B1797;
      1799: goto B1799;
      1805: goto B1805;
      1807: goto B1807;
      1809: goto B1809;
    else D.Trap('invalid continuation') end;
  B1733:
    v1 := D.Words[D.Global(39)];
    v2 := D.Words[D.Global(40)];
    v3 := v1 or (v2);
    if v3=0 then begin D.Step(1809); goto B1809 end else begin D.Step(1740); goto B1740 end;
  B1740:
    v1 := D.Words[D.Global(39)];
    v2 := Ord((Cardinal(4)<32) and Odd(Cardinal(v1) shr (4 and 31)));
    if v2=0 then begin D.Step(1751); goto B1751 end else begin D.Step(1746); goto B1746 end;
  B1746:
    D.ResultWord(0);
    PC := 1750;
    D.Invoke(D.Target(5),5);
    Exit;
  B1750:
    D.ReturnFrame();
    Exit;
  B1751:
    v1 := D.Words[D.Global(39)];
    v2 := D.Words[D.Global(40)];
    v3 := v1 or (v2);
    v4 := Ord((Cardinal(0)<32) and Odd(Cardinal(v3) shr (0 and 31)));
    if v4=0 then begin D.Step(1764); goto B1764 end else begin D.Step(1760); goto B1760 end;
  B1760:
    PC := 1762;
    D.Enter(16,D.Frame^);
    Exit;
  B1762:
    begin D.Step(1733); goto B1733 end;
  B1764:
    v1 := D.Words[D.Global(39)];
    v2 := D.Words[D.Global(40)];
    v3 := v1 or (v2);
    v4 := Ord((Cardinal(1)<32) and Odd(Cardinal(v3) shr (1 and 31)));
    if v4=0 then begin D.Step(1776); goto B1776 end else begin D.Step(1773); goto B1773 end;
  B1773:
    PC := 1774;
    D.Enter(9,D.Frame^);
    Exit;
  B1774:
    begin D.Step(1733); goto B1733 end;
  B1776:
    v1 := D.Words[D.Global(39)];
    v2 := D.Words[D.Global(40)];
    v3 := v1 or (v2);
    v4 := Ord((Cardinal(5)<32) and Odd(Cardinal(v3) shr (5 and 31)));
    if v4=0 then begin D.Step(1789); goto B1789 end else begin D.Step(1785); goto B1785 end;
  B1785:
    PC := 1787;
    D.Enter(21,D.Frame^);
    Exit;
  B1787:
    begin D.Step(1733); goto B1733 end;
  B1789:
    v1 := D.Words[D.Global(39)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(1799); goto B1799 end else begin D.Step(1795); goto B1795 end;
  B1795:
    PC := 1797;
    D.Enter(22,D.Frame^);
    Exit;
  B1797:
    begin D.Step(1733); goto B1733 end;
  B1799:
    v1 := D.Words[D.Global(39)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    if v2=0 then begin D.Step(1733); goto B1733 end else begin D.Step(1805); goto B1805 end;
  B1805:
    PC := 1807;
    D.Enter(23,D.Frame^);
    Exit;
  B1807:
    begin D.Step(1733); goto B1733 end;
  B1809:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1810, B1816, B1817, B1818, B1823, B1854, B1857, B1861;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1810: goto B1810;
      1816: goto B1816;
      1817: goto B1817;
      1818: goto B1818;
      1823: goto B1823;
      1854: goto B1854;
      1857: goto B1857;
      1861: goto B1861;
    else D.Trap('invalid continuation') end;
  B1810:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1818); goto B1818 end else begin D.Step(1816); goto B1816 end;
  B1816:
    PC := 1817;
    D.Enter(3,D.Frame^);
    Exit;
  B1817:
    D.ReturnFrame();
    Exit;
  B1818:
    v1 := D.Words[D.Global(22)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1857); goto B1857 end else begin D.Step(1823); goto B1823 end;
  B1823:
    D.Words[D.Global(27)] := 0;
    v1 := -(1);
    D.Words[D.Global(29)] := v1;
    D.Words[D.Global(28)] := 0;
    v2 := -(1);
    D.Words[D.Global(30)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(20)] := v3;
    D.Words[D.Global(39)] := 0;
    D.Words[D.Global(40)] := 35;
    D.Words[D.Global(42)] := 15;
    D.ResultWord(0);
    PC := 1854;
    D.Invoke(D.Target(5),5);
    Exit;
  B1854:
    D.Words[D.Global(22)] := 1;
    begin D.Step(1857); goto B1857 end;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1861;
    D.Enter(2,D.Frame^);
    Exit;
  B1861:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1862, B1873, B1874, B1878;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1862: goto B1862;
      1873: goto B1873;
      1874: goto B1874;
      1878: goto B1878;
    else D.Trap('invalid continuation') end;
  B1862:
    D.Reserve(1);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1874); goto B1874 end else begin D.Step(1873); goto B1873 end;
  B1873:
    D.ReturnFrame();
    Exit;
  B1874:
    D.ResultWord(0);
    PC := 1878;
    D.Invoke(D.Target(5),5);
    Exit;
  B1878:
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(22)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1885, B1895, B1896, B1964;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      1885: goto B1885;
      1895: goto B1895;
      1896: goto B1896;
      1964: goto B1964;
    else D.Trap('invalid continuation') end;
  B1885:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1896); goto B1896 end else begin D.Step(1895); goto B1895 end;
  B1895:
    D.ReturnFrame();
    Exit;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(5),9);
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.ExternalWord(D.Target(5),8);
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    D.Words[D.Global(3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v7;
    v8 := D.Words[D.Global(4)];
    v9 := D.Words[D.Global(2)];
    v10 := LongInt(Int64(400) * (v9));
    v11 := LongInt(Int64(v8) - (v10));
    D.Words[D.Global(6)] := v11;
    v12 := D.Words[D.Global(4)];
    v13 := D.Words[D.Global(2)];
    v14 := LongInt(Int64(399) * (v13));
    v15 := LongInt(Int64(v12) + (v14));
    D.Words[D.Global(7)] := v15;
    v16 := D.Words[D.Global(5)];
    v17 := D.Words[D.Global(3)];
    v18 := LongInt(Int64(150) * (v17));
    v19 := LongInt(Int64(v16) - (v18));
    D.Words[D.Global(8)] := v19;
    v20 := D.Words[D.Global(5)];
    v21 := D.Words[D.Global(3)];
    v22 := LongInt(Int64(101) * (v21));
    v23 := LongInt(Int64(v20) + (v22));
    D.Words[D.Global(9)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(23)] := v24;
    v25 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(24)] := v25;
    v26 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(25)] := v26;
    v27 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(26)] := v27;
    v28 := D.Global(39);
    v29 := D.Check(v28);
    D.Words[v29] := D.Words[v29] or (1 shl 0);
    v30 := D.Global(39);
    v31 := D.Check(v30);
    D.Words[v31] := D.Words[v31] or (1 shl 1);
    PC := 1964;
    D.Enter(24,D.Frame^);
    Exit;
  B1964:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1965, B1971, B1972, B1990;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1965: goto B1965;
      1971: goto B1971;
      1972: goto B1972;
      1990: goto B1990;
    else D.Trap('invalid continuation') end;
  B1965:
    D.SaveValues();
    v1 := D.Words[D.Global(22)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1972); goto B1972 end else begin D.Step(1971); goto B1971 end;
  B1971:
    D.ReturnFrame();
    Exit;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(23)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(25)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(24)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(26)] := v4;
    v5 := D.Global(39);
    v6 := D.Check(v5);
    D.Words[v6] := D.Words[v6] or (1 shl 1);
    PC := 1990;
    D.Enter(24,D.Frame^);
    Exit;
  B1990:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1991, B2005, B2006, B2038, B2053;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1991: goto B1991;
      2005: goto B2005;
      2006: goto B2006;
      2038: goto B2038;
      2053: goto B2053;
    else D.Trap('invalid continuation') end;
  B1991:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Words[D.Global(22)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(2006); goto B2006 end else begin D.Step(2005); goto B2005 end;
  B2005:
    D.ReturnFrame();
    Exit;
  B2006:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(19)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*20);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v6 := D.Pool()+4;
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2038;
    D.Invoke(D.Target(6),1);
    Exit;
  B2038:
    D.Release(3);
    v1 := D.Global(42);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Global(39);
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] or (1 shl 5);
    PC := 2053;
    D.Enter(24,D.Frame^);
    Exit;
  B2053:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2054, B2059, B2060, B2066;
  var v1, v2: LongInt;
  begin
    case PC of
      2054: goto B2054;
      2059: goto B2059;
      2060: goto B2060;
      2066: goto B2066;
    else D.Trap('invalid continuation') end;
  B2054:
    v1 := D.Words[D.Global(22)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2060); goto B2060 end else begin D.Step(2059); goto B2059 end;
  B2059:
    D.ReturnFrame();
    Exit;
  B2060:
    v1 := D.Global(39);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    PC := 2066;
    D.Enter(24,D.Frame^);
    Exit;
  B2066:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2067, B2077, B2078, B2084;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2067: goto B2067;
      2077: goto B2077;
      2078: goto B2078;
      2084: goto B2084;
    else D.Trap('invalid continuation') end;
  B2067:
    D.Reserve(1);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2078); goto B2078 end else begin D.Step(2077); goto B2077 end;
  B2077:
    D.ReturnFrame();
    Exit;
  B2078:
    v1 := D.Global(39);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 3);
    PC := 2084;
    D.Enter(24,D.Frame^);
    Exit;
  B2084:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2085, B2100, B2126, B2140;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2085: goto B2085;
      2100: goto B2100;
      2126: goto B2126;
      2140: goto B2140;
    else D.Trap('invalid continuation') end;
  B2085:
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(22)] := 0;
    D.Words[D.Global(42)] := 0;
    D.Words[D.Global(48)] := 0;
    D.Words[D.Global(49)] := 3;
    begin D.Step(2100); goto B2100 end;
  B2100:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Global(48)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*20);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v5 := D.Pool()+5;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 2126;
    D.Invoke(D.Target(6),1);
    Exit;
  B2126:
    D.Release(2);
    v1 := D.Words[D.Global(48)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(48)] := v2;
    v3 := D.Words[D.Global(49)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2100); goto B2100 end else begin D.Step(2140); goto B2140 end;
  B2140:
    D.Words[D.Global(43)] := 65535;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    100..152: Routine8;
    153..291: Routine9;
    292..332: Routine11;
    334..651: Routine10;
    652..757: Routine12;
    760..890: Routine13;
    905..1020: Routine14;
    1021..1099: Routine15;
    1132..1143: Routine17;
    1145..1156: Routine18;
    1158..1162: Routine19;
    1195..1463: Routine20;
    1464..1591: Routine16;
    1592..1660: Routine21;
    1665..1698: Routine22;
    1699..1732: Routine23;
    1733..1809: Routine24;
    1810..1861: Routine1;
    1862..1878: Routine3;
    1885..1964: Routine2;
    1965..1990: Routine4;
    1991..2053: Routine5;
    2054..2066: Routine6;
    2067..2084: Routine7;
    2085..2140: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
