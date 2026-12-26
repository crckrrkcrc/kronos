unit ExAot415_pedMacro;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/pedMacro.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init415(var Image: TCodeModule);
procedure Run415(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init415(var Image: TCodeModule);
  const DataBytes: array[0..115] of Byte = (
    112,101,100,77,97,99,114,111,0,0,0,0,109,97,99,114,111,0,0,0,196,8,0,0,197,8,0,0,243,8,0,0,
    33,9,0,0,79,9,0,0,9,10,0,0,196,4,0,0,153,7,0,0,172,7,0,0,147,5,0,0,175,9,0,0,
    226,9,0,0,68,0,0,0,191,0,0,0,109,4,0,0,124,4,0,0,87,6,0,0,120,6,0,0,142,6,0,0,
    5,7,0,0,163,6,0,0,165,8,0,0,13,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pedMacro'; Path := Name+'.pas';
    Pool := 10; Procs := 17; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 30; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 408;
    Imports[1].Target := 55;
    Imports[2].Target := 403;
    Imports[3].Target := 402;
    Imports[4].Target := 419;
    Imports[5].Target := 0;
    Imports[6].Target := 407;
    Imports[7].Target := 414;
    Imports[8].Target := 399;
  end end;

procedure Run415(var PC: Integer; const D: TDirectContext);
  procedure Routine7;
  label B68, B111;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55: LongInt;
  begin
    case PC of
      68: goto B68;
      111: goto B111;
    else D.Trap('invalid continuation') end;
  B68:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Global(11)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.ExternalWord(D.Target(6),3);
    v7 := D.ExternalWord(D.Target(6),2);
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v5) * (v8));
    v10 := RealBits(v9);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.ExternalWord(D.Target(6),4);
    v12 := D.ExternalWord(D.Target(6),5);
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Global(10)];
    v15 := D.Words[D.Global(8)];
    v16 := LongInt(Int64(v14) - (v15));
    v17 := LongInt(Int64(v13) * (v16));
    v18 := RealBits(v17);
    D.Words[D.Check(D.Frame^+7)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Global(9)];
    v21 := D.ExternalWord(D.Target(6),4);
    v22 := LongInt(Int64(v20) - (v21));
    v23 := RealBits(v22);
    v24 := D.Words[D.Global(10)];
    v25 := D.Words[D.Global(8)];
    v26 := LongInt(Int64(v24) - (v25));
    D.ResultWord(v19);
    D.ResultWord(v23);
    D.ResultWord(v26);
    begin D.Step(111); goto B111 end;
  B111:
    v1 := D.Argument();
    v2 := RealBits(v1);
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    v5 := D.ExternalWord(D.Target(6),3);
    v6 := D.ExternalWord(D.Target(6),2);
    v7 := LongInt(Int64(v5) - (v6));
    v8 := RealBits(v7);
    v9 := RealBits(RealValue(v4) * RealValue(v8));
    v10 := D.ExternalWord(D.Target(6),2);
    v11 := RealBits(v10);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := RealBits(RealValue(v11) * RealValue(v12));
    v14 := RealBits(RealValue(v9) - RealValue(v13));
    v15 := D.Words[D.Global(8)];
    v16 := RealBits(v15);
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := RealBits(RealValue(v16) * RealValue(v17));
    v19 := RealBits(RealValue(v14) + RealValue(v18));
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := RealBits(RealValue(v20) - RealValue(v21));
    if RealValue(v22)=0 then D.Trap('real division by zero');
    v23 := RealBits(RealValue(v19) / RealValue(v22));
    v24 := Trunc(RealValue(v23));
    v25 := D.Argument();
    D.Words[D.Check(Int64(v25)+0)] := v24;
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Global(8)];
    v28 := D.ExternalWord(D.Target(6),2);
    v29 := LongInt(Int64(v27) - (v28));
    v30 := RealBits(v29);
    v31 := D.Words[D.Global(11)];
    v32 := D.Words[D.Global(9)];
    v33 := LongInt(Int64(v31) - (v32));
    v34 := RealBits(v33);
    v35 := RealBits(RealValue(v30) * RealValue(v34));
    v36 := D.ExternalWord(D.Target(6),5);
    v37 := D.ExternalWord(D.Target(6),4);
    v38 := LongInt(Int64(v36) - (v37));
    v39 := RealBits(v38);
    v40 := RealBits(RealValue(v35) * RealValue(v39));
    v41 := D.ExternalWord(D.Target(6),4);
    v42 := RealBits(v41);
    v43 := D.Words[D.Check(D.Frame^+6)];
    v44 := RealBits(RealValue(v42) * RealValue(v43));
    v45 := RealBits(RealValue(v40) - RealValue(v44));
    v46 := D.Words[D.Global(9)];
    v47 := RealBits(v46);
    v48 := D.Words[D.Check(D.Frame^+7)];
    v49 := RealBits(RealValue(v47) * RealValue(v48));
    v50 := RealBits(RealValue(v45) + RealValue(v49));
    v51 := D.Words[D.Check(D.Frame^+7)];
    v52 := D.Words[D.Check(D.Frame^+6)];
    v53 := RealBits(RealValue(v51) - RealValue(v52));
    if RealValue(v53)=0 then D.Trap('real division by zero');
    v54 := RealBits(RealValue(v50) / RealValue(v53));
    v55 := Trunc(RealValue(v54));
    D.Words[D.Check(Int64(v26)+0)] := v55;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B191, B198, B213, B216, B220, B226, B233, B241, B248, B251, B254, B298, B307, B321, B330, B337, B339, B341, B350, B357, B359, B361, B380, B390, B395, B404, B412, B420, B429, B438, B452, B461, B468, B470, B472, B481, B488, B490, B492, B511, B521, B526, B535, B543, B551, B560, B567, B569, B578, B585, B587, B589, B598, B605, B607, B616, B623, B625, B627, B668, B678, B683, B697, B702, B716, B722, B730, B739, B760, B770, B775, B789, B794, B808, B814, B822, B831, B852, B862, B867, B881, B886, B900, B906, B914, B923, B944, B954, B959, B973, B978, B992, B998, B1006, B1015, B1023;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      191: goto B191;
      198: goto B198;
      213: goto B213;
      216: goto B216;
      220: goto B220;
      226: goto B226;
      233: goto B233;
      241: goto B241;
      248: goto B248;
      251: goto B251;
      254: goto B254;
      298: goto B298;
      307: goto B307;
      321: goto B321;
      330: goto B330;
      337: goto B337;
      339: goto B339;
      341: goto B341;
      350: goto B350;
      357: goto B357;
      359: goto B359;
      361: goto B361;
      380: goto B380;
      390: goto B390;
      395: goto B395;
      404: goto B404;
      412: goto B412;
      420: goto B420;
      429: goto B429;
      438: goto B438;
      452: goto B452;
      461: goto B461;
      468: goto B468;
      470: goto B470;
      472: goto B472;
      481: goto B481;
      488: goto B488;
      490: goto B490;
      492: goto B492;
      511: goto B511;
      521: goto B521;
      526: goto B526;
      535: goto B535;
      543: goto B543;
      551: goto B551;
      560: goto B560;
      567: goto B567;
      569: goto B569;
      578: goto B578;
      585: goto B585;
      587: goto B587;
      589: goto B589;
      598: goto B598;
      605: goto B605;
      607: goto B607;
      616: goto B616;
      623: goto B623;
      625: goto B625;
      627: goto B627;
      668: goto B668;
      678: goto B678;
      683: goto B683;
      697: goto B697;
      702: goto B702;
      716: goto B716;
      722: goto B722;
      730: goto B730;
      739: goto B739;
      760: goto B760;
      770: goto B770;
      775: goto B775;
      789: goto B789;
      794: goto B794;
      808: goto B808;
      814: goto B814;
      822: goto B822;
      831: goto B831;
      852: goto B852;
      862: goto B862;
      867: goto B867;
      881: goto B881;
      886: goto B886;
      900: goto B900;
      906: goto B906;
      914: goto B914;
      923: goto B923;
      944: goto B944;
      954: goto B954;
      959: goto B959;
      973: goto B973;
      978: goto B978;
      992: goto B992;
      998: goto B998;
      1006: goto B1006;
      1015: goto B1015;
      1023: goto B1023;
    else D.Trap('invalid continuation') end;
  B191:
    D.Reserve(3);
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(226); goto B226 end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) * (10));
    v5 := D.Words[D.Global(7)];
    v6 := D.Check(Int64(v5)+16);
    v7 := LongInt(Int64(v6) * (10));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 213;
    D.Invoke(D.Target(9),6);
    Exit;
  B213:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(220); goto B220 end else begin D.Step(216); goto B216 end;
  B216:
    D.ResultWord(3);
    PC := 220;
    D.Invoke(D.Target(7),4);
    Exit;
  B220:
    v1 := D.Words[D.Global(7)];
    v2 := D.Check(Int64(v1)+16);
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(5)] := v3;
    begin D.Step(226); goto B226 end;
  B226:
    v1 := D.ExternalWord(D.Target(6),12);
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(248); goto B248 end end else begin D.Step(233); goto B233 end;
  B233:
    v1 := D.ExternalWord(D.Target(6),12);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(248); goto B248 end end else begin D.Step(241); goto B241 end;
  B241:
    v1 := D.ExternalWord(D.Target(6),12);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(248); goto B248 end;
  B248:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(254); goto B254 end else begin D.Step(251); goto B251 end;
  B251:
    D.Trap('TRAP 72');
    Exit;
  B254:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*10);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Check(Int64(v4)+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.ExternalWord(D.Target(6),6);
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.ExternalWord(D.Target(6),7);
    D.Words[D.Check(Int64(v8)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Check(Int64(v10)+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.ExternalWord(D.Target(6),12);
    D.Words[D.Check(Int64(v12)+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v14)+8)] := v15;
    v16 := D.ExternalWord(D.Target(6),2);
    v17 := D.ExternalWord(D.Target(6),3);
    v18 := Ord(v16 = v17);
    if v18=0 then begin D.Step(420); goto B420 end else begin D.Step(298); goto B298 end;
  B298:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(321); goto B321 end else begin D.Step(307); goto B307 end;
  B307:
    v1 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(6),5);
    D.Words[D.ExternalAddress(D.Target(6),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(6),5)] := v3;
    begin D.Step(321); goto B321 end;
  B321:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(337); goto B337 end end else begin D.Step(330); goto B330 end;
  B330:
    v1 := D.ExternalWord(D.Target(5),4);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Argument();
    if v1=0 then begin D.Step(341); goto B341 end else begin D.Step(339); goto B339 end;
  B339:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B341:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(357); goto B357 end end else begin D.Step(350); goto B350 end;
  B350:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Argument();
    if v1=0 then begin D.Step(361); goto B361 end else begin D.Step(359); goto B359 end;
  B359:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B361:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.ExternalWord(D.Target(6),4);
    v6 := D.ExternalWord(D.Target(5),3);
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(390); goto B390 end else begin D.Step(380); goto B380 end;
  B380:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := 0;
    begin D.Step(395); goto B395 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(395); goto B395 end;
  B395:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(412); goto B412 end else begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin PC := 1081; Exit end;
  B412:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),5);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin PC := 1081; Exit end;
  B420:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(551); goto B551 end else begin D.Step(429); goto B429 end;
  B429:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(452); goto B452 end else begin D.Step(438); goto B438 end;
  B438:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(6),3);
    D.Words[D.ExternalAddress(D.Target(6),2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(6),3)] := v3;
    begin D.Step(452); goto B452 end;
  B452:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(468); goto B468 end end else begin D.Step(461); goto B461 end;
  B461:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Argument();
    if v1=0 then begin D.Step(472); goto B472 end else begin D.Step(470); goto B470 end;
  B470:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B472:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(488); goto B488 end end else begin D.Step(481); goto B481 end;
  B481:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Argument();
    if v1=0 then begin D.Step(492); goto B492 end else begin D.Step(490); goto B490 end;
  B490:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B492:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(6),5);
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.ExternalWord(D.Target(5),2);
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(521); goto B521 end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := 0;
    begin D.Step(526); goto B526 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(526); goto B526 end;
  B526:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(543); goto B543 end else begin D.Step(535); goto B535 end;
  B535:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin PC := 1081; Exit end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin PC := 1081; Exit end;
  B551:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(567); goto B567 end end else begin D.Step(560); goto B560 end;
  B560:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(567); goto B567 end;
  B567:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(585); goto B585 end end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(589); goto B589 end else begin D.Step(578); goto B578 end;
  B578:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(585); goto B585 end;
  B585:
    v1 := D.Argument();
    if v1=0 then begin D.Step(589); goto B589 end else begin D.Step(587); goto B587 end;
  B587:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B589:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(605); goto B605 end end else begin D.Step(598); goto B598 end;
  B598:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(605); goto B605 end;
  B605:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(623); goto B623 end end else begin D.Step(607); goto B607 end;
  B607:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(627); goto B627 end else begin D.Step(616); goto B616 end;
  B616:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Argument();
    if v1=0 then begin D.Step(627); goto B627 end else begin D.Step(625); goto B625 end;
  B625:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B627:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(6),5);
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Global(8)] := v9;
    v10 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(9)] := v10;
    v11 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Global(10)] := v11;
    v12 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(11)] := v12;
    v13 := D.Check(D.Frame^+4);
    v14 := D.Check(D.Frame^+5);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 668;
    D.Enter(7,D.Frame^);
    Exit;
  B668:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 678;
    D.Invoke(D.Target(5),3);
    Exit;
  B678:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(739); goto B739 end else begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 697;
    D.Invoke(D.Target(5),4);
    Exit;
  B697:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(739); goto B739 end else begin D.Step(702); goto B702 end;
  B702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 716;
    D.Invoke(D.Target(5),4);
    Exit;
  B716:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(730); goto B730 end else begin D.Step(722); goto B722 end;
  B722:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(739); goto B739 end;
  B730:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(739); goto B739 end;
  B739:
    v1 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Global(8)] := v1;
    v2 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(9)] := v2;
    v3 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Global(10)] := v3;
    v4 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Global(11)] := v4;
    v5 := D.Check(D.Frame^+4);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 760;
    D.Enter(7,D.Frame^);
    Exit;
  B760:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 770;
    D.Invoke(D.Target(5),4);
    Exit;
  B770:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(831); goto B831 end else begin D.Step(775); goto B775 end;
  B775:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 789;
    D.Invoke(D.Target(5),4);
    Exit;
  B789:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(831); goto B831 end else begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 808;
    D.Invoke(D.Target(5),4);
    Exit;
  B808:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(822); goto B822 end else begin D.Step(814); goto B814 end;
  B814:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(831); goto B831 end;
  B822:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(831); goto B831 end;
  B831:
    v1 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Global(8)] := v1;
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Global(9)] := v2;
    v3 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Global(10)] := v3;
    v4 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Global(11)] := v4;
    v5 := D.Check(D.Frame^+4);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 852;
    D.Enter(7,D.Frame^);
    Exit;
  B852:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 862;
    D.Invoke(D.Target(5),3);
    Exit;
  B862:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(923); goto B923 end else begin D.Step(867); goto B867 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 881;
    D.Invoke(D.Target(5),4);
    Exit;
  B881:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(923); goto B923 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 900;
    D.Invoke(D.Target(5),4);
    Exit;
  B900:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(914); goto B914 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(923); goto B923 end;
  B914:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(923); goto B923 end;
  B923:
    v1 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Global(8)] := v1;
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Global(9)] := v2;
    v3 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Global(10)] := v3;
    v4 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(11)] := v4;
    v5 := D.Check(D.Frame^+4);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 944;
    D.Enter(7,D.Frame^);
    Exit;
  B944:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 954;
    D.Invoke(D.Target(5),4);
    Exit;
  B954:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1015); goto B1015 end else begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 973;
    D.Invoke(D.Target(5),4);
    Exit;
  B973:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1015); goto B1015 end else begin D.Step(978); goto B978 end;
  B978:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 992;
    D.Invoke(D.Target(5),4);
    Exit;
  B992:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1006); goto B1006 end else begin D.Step(998); goto B998 end;
  B998:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(1015); goto B1015 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(1015); goto B1015 end;
  B1015:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(5),2);
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin PC := 1077; Exit end end else begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(5),2);
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin PC := 1077; Exit end end else begin PC := 1031; Exit end;
  end;
  procedure Routine8_1;
  label B1031, B1039, B1047, B1055, B1063, B1071, B1077, B1079, B1081, B1114, B1121, B1126, B1128;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1031: goto B1031;
      1039: goto B1039;
      1047: goto B1047;
      1055: goto B1055;
      1063: goto B1063;
      1071: goto B1071;
      1077: goto B1077;
      1079: goto B1079;
      1081: goto B1081;
      1114: goto B1114;
      1121: goto B1121;
      1126: goto B1126;
      1128: goto B1128;
    else D.Trap('invalid continuation') end;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1077); goto B1077 end end else begin D.Step(1039); goto B1039 end;
  B1039:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1077); goto B1077 end end else begin D.Step(1047); goto B1047 end;
  B1047:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1077); goto B1077 end end else begin D.Step(1055); goto B1055 end;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1077); goto B1077 end end else begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1077); goto B1077 end end else begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(1077); goto B1077 end;
  B1077:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1081); goto B1081 end else begin D.Step(1079); goto B1079 end;
  B1079:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),2);
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.ExternalWord(D.Target(5),2);
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.ExternalWord(D.Target(5),3);
    Dec(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (3));
    v11 := D.ExternalWord(D.Target(5),3);
    Dec(D.Words[D.Check(v10)],v11);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := Ord(v13 = v15);
    if v16=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1121); goto B1121 end;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1126); goto B1126 end;
  B1126:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1128:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1133, B1145, B1147;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1133: goto B1133;
      1145: goto B1145;
      1147: goto B1147;
    else D.Trap('invalid continuation') end;
  B1133:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := D.Words[D.Global(13)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(1147); goto B1147 end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(14)] := v1;
    begin D.Step(1147); goto B1147 end;
  B1147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1148, B1178, B1183, B1185, B1189, B1209, B1218;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1148: goto B1148;
      1178: goto B1178;
      1183: goto B1183;
      1185: goto B1185;
      1189: goto B1189;
      1209: goto B1209;
      1218: goto B1218;
    else D.Trap('invalid continuation') end;
  B1148:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    v7 := D.Words[D.Global(13)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := LongInt(Int64(v9) + (4));
    v11 := SarLongInt(v10,2 and 31);
    D.ForwardWords(v7,v8,v11);
    D.Words[D.Global(14)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) + (9));
    v14 := D.Token(0,9);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(0);
    PC := 1178;
    D.Invoke(D.Target(1),5);
    Exit;
  B1178:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1185:
    D.ResultWord(0);
    PC := 1189;
    D.Invoke(D.Target(1),10);
    Exit;
  B1189:
    v1 := D.Argument();
    D.Words[D.Global(14)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v3,v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (9));
    v9 := D.Words[D.Global(14)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1209;
    D.Invoke(D.Target(1),3);
    Exit;
  B1209:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Global(14)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1218;
    D.Invoke(D.Target(1),3);
    Exit;
  B1218:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1220, B1235, B1236, B1241, B1244, B1246, B1247, B1270, B1274, B1299, B1318, B1323, B1334, B1348, B1360, B1412, B1421, B1426;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1220: goto B1220;
      1235: goto B1235;
      1236: goto B1236;
      1241: goto B1241;
      1244: goto B1244;
      1246: goto B1246;
      1247: goto B1247;
      1270: goto B1270;
      1274: goto B1274;
      1299: goto B1299;
      1318: goto B1318;
      1323: goto B1323;
      1334: goto B1334;
      1348: goto B1348;
      1360: goto B1360;
      1412: goto B1412;
      1421: goto B1421;
      1426: goto B1426;
    else D.Trap('invalid continuation') end;
  B1220:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1235); goto B1235 end;
  B1235:
    D.ReturnFrame();
    Exit;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1244); goto B1244 end end else begin D.Step(1241); goto B1241 end;
  B1241:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1247); goto B1247 end else begin D.Step(1246); goto B1246 end;
  B1246:
    D.ReturnFrame();
    Exit;
  B1247:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(5),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(5),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(5),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(5),5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Token(0,8);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1270;
    D.Invoke(D.Target(5),11);
    Exit;
  B1270:
    D.ResultWord(4);
    PC := 1274;
    D.Invoke(D.Target(1),10);
    Exit;
  B1274:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+3;
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(Int64(v4)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v9) - (v10));
    D.Words[D.Check(Int64(v8)+6)] := v11;
    v12 := D.Check(D.Frame^+11);
    D.ResultWord(v12);
    D.ResultWord(5);
    PC := 1299;
    D.Invoke(D.Target(9),4);
    Exit;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+3)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v5)+2)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+4)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v7);
    PC := 1318;
    D.Invoke(D.Target(2),1);
    Exit;
  B1318:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 1323;
    D.Invoke(D.Target(1),1);
    Exit;
  B1323:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*10);
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v5) + (11));
    D.ResultWord(v6);
    D.ResultWord(15);
    PC := 1348;
    D.Enter(10,D.Frame^);
    Exit;
  B1348:
    v1 := D.Argument();
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v1)+6)] := v4;
    v5 := D.Words[D.Global(14)];
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1360;
    D.Invoke(D.Target(6),1);
    Exit;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(6),2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.ExternalAddress(D.Target(6),3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.ExternalAddress(D.Target(6),4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.ExternalAddress(D.Target(6),5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    D.Words[D.ExternalAddress(D.Target(6),8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+16)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Words[D.ExternalAddress(D.Target(6),6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+16)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Words[D.ExternalAddress(D.Target(6),7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+16)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    D.Words[D.ExternalAddress(D.Target(6),9)] := v16;
    v17 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v17);
    PC := 1412;
    D.Invoke(D.Target(5),1);
    Exit;
  B1412:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1334); goto B1334 end else begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 1426;
    D.Invoke(D.Target(1),2);
    Exit;
  B1426:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1427, B1432, B1440, B1441, B1446, B1449, B1451, B1452, B1475, B1486, B1499, B1533, B1540, B1545, B1547, B1579, B1585, B1592, B1601, B1610, B1617, B1620, B1622;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1427: goto B1427;
      1432: goto B1432;
      1440: goto B1440;
      1441: goto B1441;
      1446: goto B1446;
      1449: goto B1449;
      1451: goto B1451;
      1452: goto B1452;
      1475: goto B1475;
      1486: goto B1486;
      1499: goto B1499;
      1533: goto B1533;
      1540: goto B1540;
      1545: goto B1545;
      1547: goto B1547;
      1579: goto B1579;
      1585: goto B1585;
      1592: goto B1592;
      1601: goto B1601;
      1610: goto B1610;
      1617: goto B1617;
      1620: goto B1620;
      1622: goto B1622;
    else D.Trap('invalid continuation') end;
  B1427:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(1432); goto B1432 end;
  B1432:
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1440); goto B1440 end;
  B1440:
    D.ReturnFrame();
    Exit;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1449); goto B1449 end end else begin D.Step(1446); goto B1446 end;
  B1446:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(1449); goto B1449 end;
  B1449:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1451); goto B1451 end;
  B1451:
    D.ReturnFrame();
    Exit;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(5),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(5),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(5),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(5),5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Token(0,8);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1475;
    D.Invoke(D.Target(5),11);
    Exit;
  B1475:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1610); goto B1610 end else begin D.Step(1486); goto B1486 end;
  B1486:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*10);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1499); goto B1499 end;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.ExternalAddress(D.Target(5),2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.ExternalAddress(D.Target(5),4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.ExternalAddress(D.Target(5),3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v14) + (v15));
    D.Words[D.ExternalAddress(D.Target(5),5)] := v16;
    v17 := D.Words[D.Check(D.Frame^+13)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 1533;
    D.Invoke(D.Target(5),9);
    Exit;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1545); goto B1545 end end else begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1547); goto B1547 end;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.ExternalAddress(D.Target(5),2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.ExternalAddress(D.Target(5),4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.ExternalAddress(D.Target(5),3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v14) + (v15));
    D.Words[D.ExternalAddress(D.Target(5),5)] := v16;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 7;
    begin D.Step(1579); goto B1579 end;
  B1579:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(1592); goto B1592 end else begin D.Step(1585); goto B1585 end;
  B1585:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1592;
    D.Invoke(D.Target(5),7);
    Exit;
  B1592:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1579); goto B1579 end else begin D.Step(1601); goto B1601 end;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1610); goto B1610 end;
  B1610:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1620); goto B1620 end end else begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 10);
    D.ResultWord(v2);
    begin D.Step(1620); goto B1620 end;
  B1620:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1622); goto B1622 end;
  B1622:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1623, B1627, B1628, B1638, B1642, B1655;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1623: goto B1623;
      1627: goto B1627;
      1628: goto B1628;
      1638: goto B1638;
      1642: goto B1642;
      1655: goto B1655;
    else D.Trap('invalid continuation') end;
  B1623:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1627); goto B1627 end;
  B1627:
    D.ReturnFrame();
    Exit;
  B1628:
    v1 := D.Global(16);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1642); goto B1642 end else begin D.Step(1638); goto B1638 end;
  B1638:
    D.Words[D.Global(17)] := 1;
    D.ReturnFrame();
    Exit;
  B1642:
    D.Words[D.Global(17)] := 0;
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(16)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.ResultWord(v4);
    PC := 1655;
    D.Invoke(D.Target(6),9);
    Exit;
  B1655:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1656, B1662, B1666, B1677;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1656: goto B1656;
      1662: goto B1662;
      1666: goto B1666;
      1677: goto B1677;
    else D.Trap('invalid continuation') end;
  B1656:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1666); goto B1666 end else begin D.Step(1662); goto B1662 end;
  B1662:
    D.Words[D.Global(17)] := 1;
    D.ReturnFrame();
    Exit;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(15)] := v2;
    v3 := -(1);
    D.Words[D.Global(16)] := v3;
    D.Words[D.Global(17)] := 0;
    PC := 1677;
    D.Enter(11,D.Frame^);
    Exit;
  B1677:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1678, B1687, B1688, B1696, B1698;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1678: goto B1678;
      1687: goto B1687;
      1688: goto B1688;
      1696: goto B1696;
      1698: goto B1698;
    else D.Trap('invalid continuation') end;
  B1678:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(1688); goto B1688 end else begin D.Step(1687); goto B1687 end;
  B1687:
    D.ReturnFrame();
    Exit;
  B1688:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(13)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1698); goto B1698 end else begin D.Step(1696); goto B1696 end;
  B1696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(14)] := v1;
    begin D.Step(1698); goto B1698 end;
  B1698:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1699, B1732, B1737, B1739, B1743, B1749, B1754, B1759, B1764, B1769, B1774, B1795;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1699: goto B1699;
      1732: goto B1732;
      1737: goto B1737;
      1739: goto B1739;
      1743: goto B1743;
      1749: goto B1749;
      1754: goto B1754;
      1759: goto B1759;
      1764: goto B1764;
      1769: goto B1769;
      1774: goto B1774;
      1795: goto B1795;
    else D.Trap('invalid continuation') end;
  B1699:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Words[D.Global(13)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := LongInt(Int64(v10) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ForwardWords(v8,v9,v12);
    D.Words[D.Global(14)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) + (1));
    v17 := D.Token(0,13);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(0);
    PC := 1732;
    D.Invoke(D.Target(1),5);
    Exit;
  B1732:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1739); goto B1739 end else begin D.Step(1737); goto B1737 end;
  B1737:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1739:
    D.ResultWord(0);
    PC := 1743;
    D.Invoke(D.Target(1),10);
    Exit;
  B1743:
    v1 := D.Argument();
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(1754); goto B1754 end else begin D.Step(1749); goto B1749 end;
  B1749:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(1764); goto B1764 end else begin D.Step(1759); goto B1759 end;
  B1759:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 1);
    begin D.Step(1764); goto B1764 end;
  B1764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(1774); goto B1774 end else begin D.Step(1769); goto B1769 end;
  B1769:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    begin D.Step(1774); goto B1774 end;
  B1774:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v3,v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Global(14)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1795;
    D.Invoke(D.Target(1),3);
    Exit;
  B1795:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1797, B1808, B1809, B1816, B1822, B1824, B1829, B1874, B1883, B1902, B1906, B1908, B1915, B1919, B1921, B1938, B1941, B1942, B1944;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1797: goto B1797;
      1808: goto B1808;
      1809: goto B1809;
      1816: goto B1816;
      1822: goto B1822;
      1824: goto B1824;
      1829: goto B1829;
      1874: goto B1874;
      1883: goto B1883;
      1902: goto B1902;
      1906: goto B1906;
      1908: goto B1908;
      1915: goto B1915;
      1919: goto B1919;
      1921: goto B1921;
      1938: goto B1938;
      1941: goto B1941;
      1942: goto B1942;
      1944: goto B1944;
    else D.Trap('invalid continuation') end;
  B1797:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(1809); goto B1809 end else begin D.Step(1808); goto B1808 end;
  B1808:
    D.ReturnFrame();
    Exit;
  B1809:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v4);
    PC := 1816;
    D.Enter(15,D.Frame^);
    Exit;
  B1816:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1822;
    D.Invoke(D.Target(6),1);
    Exit;
  B1822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1824;
    D.Enter(12,D.Frame^);
    Exit;
  B1824:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1944); goto B1944 end else begin D.Step(1829); goto B1829 end;
  B1829:
    v1 := D.Words[D.Global(18)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.ExternalAddress(D.Target(5),2)] := v3;
    v4 := D.Words[D.Global(18)];
    v5 := D.ExternalWord(D.Target(6),3);
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.ExternalAddress(D.Target(5),4)] := v6;
    v7 := D.Words[D.Global(19)];
    v8 := D.ExternalWord(D.Target(6),4);
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.ExternalAddress(D.Target(5),3)] := v9;
    v10 := D.Words[D.Global(19)];
    v11 := D.ExternalWord(D.Target(6),5);
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.ExternalAddress(D.Target(5),5)] := v12;
    v13 := D.ExternalWord(D.Target(6),2);
    v14 := D.ExternalWord(D.Target(6),3);
    v15 := Ord(v13 = v14);
    if v15=0 then begin D.Step(1908); goto B1908 end else begin D.Step(1874); goto B1874 end;
  B1874:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1908); goto B1908 end else begin D.Step(1883); goto B1883 end;
  B1883:
    v1 := D.ExternalWord(D.Target(6),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),7);
    v3 := D.ExternalWord(D.Target(6),9);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(Int64(v7)+21)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 1902;
    D.Invoke(D.Target(5),8);
    Exit;
  B1902:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1941); goto B1941 end else begin D.Step(1906); goto B1906 end;
  B1906:
    begin D.Step(1941); goto B1941 end;
  B1908:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(1919); goto B1919 end else begin D.Step(1915); goto B1915 end;
  B1915:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1921); goto B1921 end;
  B1919:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(1921); goto B1921 end;
  B1921:
    v1 := D.ExternalWord(D.Target(6),6);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(6),9);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(Int64(v7)+21)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 1938;
    D.Invoke(D.Target(5),6);
    Exit;
  B1938:
    D.Release(1);
    v1 := D.Argument();
    begin D.Step(1941); goto B1941 end;
  B1941:
    PC := 1942;
    D.Enter(11,D.Frame^);
    Exit;
  B1942:
    begin D.Step(1824); goto B1824 end;
  B1944:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1945, B1963;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1945: goto B1945;
      1963: goto B1963;
    else D.Trap('invalid continuation') end;
  B1945:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Token(0,14);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1963;
    D.Invoke(D.Target(1),5);
    Exit;
  B1963:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1964, B1996, B2007, B2024, B2026, B2031, B2044, B2055, B2061, B2067, B2103, B2105, B2145, B2152, B2165, B2170, B2182, B2185, B2188, B2197, B2206, B2211, B2212;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1964: goto B1964;
      1996: goto B1996;
      2007: goto B2007;
      2024: goto B2024;
      2026: goto B2026;
      2031: goto B2031;
      2044: goto B2044;
      2055: goto B2055;
      2061: goto B2061;
      2067: goto B2067;
      2103: goto B2103;
      2105: goto B2105;
      2145: goto B2145;
      2152: goto B2152;
      2165: goto B2165;
      2170: goto B2170;
      2182: goto B2182;
      2185: goto B2185;
      2188: goto B2188;
      2197: goto B2197;
      2206: goto B2206;
      2211: goto B2211;
      2212: goto B2212;
    else D.Trap('invalid continuation') end;
  B1964:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Global(7)] := 0;
    D.Words[D.ExternalAddress(D.Target(5),2)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.ExternalAddress(D.Target(5),4)] := v3;
    D.Words[D.ExternalAddress(D.Target(5),3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.ExternalAddress(D.Target(5),5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Token(0,8);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1996;
    D.Invoke(D.Target(5),11);
    Exit;
  B1996:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2024); goto B2024 end else begin D.Step(2007); goto B2007 end;
  B2007:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*10);
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v4)+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2007); goto B2007 end else begin D.Step(2024); goto B2024 end;
  B2024:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2026); goto B2026 end;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2212); goto B2212 end else begin D.Step(2031); goto B2031 end;
  B2031:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2206); goto B2206 end else begin D.Step(2044); goto B2044 end;
  B2044:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*10);
    D.Words[D.Check(D.Frame^+14)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 1;
    begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(2188); goto B2188 end else begin D.Step(2061); goto B2061 end;
  B2061:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2188); goto B2188 end else begin D.Step(2067); goto B2067 end;
  B2067:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.ExternalAddress(D.Target(5),2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.ExternalAddress(D.Target(5),4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.ExternalAddress(D.Target(5),3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+14)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := LongInt(Int64(v13) + (v15));
    D.Words[D.ExternalAddress(D.Target(5),5)] := v16;
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Global(12)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 2103;
    D.Invoke(D.Target(5),14);
    Exit;
  B2103:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2188); goto B2188 end else begin D.Step(2105); goto B2105 end;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.ExternalWord(D.Target(5),6);
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.ExternalAddress(D.Target(5),2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.ExternalAddress(D.Target(5),4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v11) + (v13));
    D.Words[D.ExternalAddress(D.Target(5),3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.ExternalAddress(D.Target(5),5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+14)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := Ord(v20 = v22);
    if v23=0 then begin D.Step(2170); goto B2170 end else begin D.Step(2145); goto B2145 end;
  B2145:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(2170); goto B2170 end else begin D.Step(2152); goto B2152 end;
  B2152:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 2165;
    D.Invoke(D.Target(5),8);
    Exit;
  B2165:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(2185); goto B2185 end;
  B2170:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 2182;
    D.Invoke(D.Target(5),6);
    Exit;
  B2182:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(2185); goto B2185 end;
  B2185:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2188); goto B2188 end;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2055); goto B2055 end else begin D.Step(2197); goto B2197 end;
  B2197:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2044); goto B2044 end else begin D.Step(2206); goto B2206 end;
  B2206:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2026); goto B2026 end else begin D.Step(2211); goto B2211 end;
  B2211:
    D.ReturnFrame();
    Exit;
  B2212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2213, B2231, B2232, B2241, B2244, B2245, B2291, B2337, B2383, B2429, B2433, B2439, B2440, B2448, B2459, B2462, B2466, B2472;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      2213: goto B2213;
      2231: goto B2231;
      2232: goto B2232;
      2241: goto B2241;
      2244: goto B2244;
      2245: goto B2245;
      2291: goto B2291;
      2337: goto B2337;
      2383: goto B2383;
      2429: goto B2429;
      2433: goto B2433;
      2439: goto B2439;
      2440: goto B2440;
      2448: goto B2448;
      2459: goto B2459;
      2462: goto B2462;
      2466: goto B2466;
      2472: goto B2472;
    else D.Trap('invalid continuation') end;
  B2213:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    v7 := Ord(v6 <> 3);
    if v7=0 then begin D.Step(2232); goto B2232 end else begin D.Step(2231); goto B2231 end;
  B2231:
    D.ReturnFrame();
    Exit;
  B2232:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord((v3>=0) and (v3<=4));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2429); goto B2429 end else begin D.Step(2241); goto B2241 end;
  B2241:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2244:
    D.ReturnFrame();
    Exit;
  B2245:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (32768));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v6) + (32768));
    v8 := LongInt(RolDWord(Cardinal(v7),16 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := LongInt(Int64(v12) + (v15));
    v17 := LongInt(Int64(v16) + (32768));
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(Int64(v21)+6)];
    v23 := LongInt(Int64(v19) + (v22));
    v24 := LongInt(Int64(v23) + (32768));
    v25 := LongInt(RolDWord(Cardinal(v24),16 and 31));
    v26 := LongInt(Int64(v17) + (v25));
    D.Words[D.Check(Int64(v10)+1)] := v26;
    begin D.Step(2433); goto B2433 end;
  B2291:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (32768));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v6) - (v9));
    v11 := LongInt(Int64(v10) + (32768));
    v12 := LongInt(RolDWord(Cardinal(v11),16 and 31));
    v13 := LongInt(Int64(v4) + (v12));
    D.Words[D.Check(Int64(v1)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+4)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(Int64(v18)+6)];
    v20 := LongInt(Int64(v16) + (v19));
    v21 := LongInt(Int64(v20) + (32768));
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+5)];
    v24 := LongInt(Int64(v23) + (32768));
    v25 := LongInt(RolDWord(Cardinal(v24),16 and 31));
    v26 := LongInt(Int64(v21) + (v25));
    D.Words[D.Check(Int64(v14)+1)] := v26;
    begin D.Step(2433); goto B2433 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) - (v6));
    v8 := LongInt(Int64(v7) + (32768));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := LongInt(Int64(v10) - (v13));
    v15 := LongInt(Int64(v14) + (32768));
    v16 := LongInt(RolDWord(Cardinal(v15),16 and 31));
    v17 := LongInt(Int64(v8) + (v16));
    D.Words[D.Check(Int64(v1)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    v21 := LongInt(Int64(v20) + (32768));
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+5)];
    v24 := LongInt(Int64(v23) + (32768));
    v25 := LongInt(RolDWord(Cardinal(v24),16 and 31));
    v26 := LongInt(Int64(v21) + (v25));
    D.Words[D.Check(Int64(v18)+1)] := v26;
    begin D.Step(2433); goto B2433 end;
  B2383:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v3) - (v6));
    v8 := LongInt(Int64(v7) + (32768));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v10) + (32768));
    v12 := LongInt(RolDWord(Cardinal(v11),16 and 31));
    v13 := LongInt(Int64(v8) + (v12));
    D.Words[D.Check(Int64(v1)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+4)];
    v17 := LongInt(Int64(v16) + (32768));
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(Int64(v21)+5)];
    v23 := LongInt(Int64(v19) + (v22));
    v24 := LongInt(Int64(v23) + (32768));
    v25 := LongInt(RolDWord(Cardinal(v24),16 and 31));
    v26 := LongInt(Int64(v17) + (v25));
    D.Words[D.Check(Int64(v14)+1)] := v26;
    begin D.Step(2433); goto B2433 end;
  B2429:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2433:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.BoxesIntersect();
    v3 := D.Argument();
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2440); goto B2440 end else begin D.Step(2439); goto B2439 end;
  B2439:
    D.ReturnFrame();
    Exit;
  B2440:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2472); goto B2472 end else begin D.Step(2448); goto B2448 end;
  B2448:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(6)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2459;
    D.Invoke(D.Target(9),6);
    Exit;
  B2459:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2466); goto B2466 end else begin D.Step(2462); goto B2462 end;
  B2462:
    D.ResultWord(3);
    PC := 2466;
    D.Invoke(D.Target(7),4);
    Exit;
  B2466:
    v1 := D.Words[D.Global(6)];
    v2 := D.Check(Int64(v1)+16);
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(3)] := v3;
    begin D.Step(2472); goto B2472 end;
  B2472:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2479, B2529;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      2479: goto B2479;
      2529: goto B2529;
    else D.Trap('invalid continuation') end;
  B2479:
    D.SaveValues();
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := -(1);
    D.Words[D.Global(6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (32768));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (32768));
    v8 := LongInt(RolDWord(Cardinal(v7),16 and 31));
    v9 := LongInt(Int64(v5) + (v8));
    D.Words[D.Check(Int64(v3)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) + (32768));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (32768));
    v15 := LongInt(RolDWord(Cardinal(v14),16 and 31));
    v16 := LongInt(Int64(v12) + (v15));
    D.Words[D.Check(Int64(v10)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := LongInt(Int64(v18) + (1));
    v20 := D.Token(0,16);
    v21 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 2529;
    D.Invoke(D.Target(1),5);
    Exit;
  B2529:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2530, B2538, B2539, B2548, B2559, B2568;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2530: goto B2530;
      2538: goto B2538;
      2539: goto B2539;
      2548: goto B2548;
      2559: goto B2559;
      2568: goto B2568;
    else D.Trap('invalid continuation') end;
  B2530:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2539); goto B2539 end else begin D.Step(2538); goto B2538 end;
  B2538:
    D.ReturnFrame();
    Exit;
  B2539:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2568); goto B2568 end else begin D.Step(2548); goto B2548 end;
  B2548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(3)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v4))];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2559;
    D.IndirectCall();
    Exit;
  B2559:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2548); goto B2548 end else begin D.Step(2568); goto B2568 end;
  B2568:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2569, B2591;
  var v1, v2: LongInt;
  begin
    case PC of
      2569: goto B2569;
      2591: goto B2591;
    else D.Trap('invalid continuation') end;
  B2569:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(4)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(5)] := v2;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(7)] := 0;
    D.ResultWord(0);
    PC := 2591;
    D.Invoke(D.Target(1),10);
    Exit;
  B2591:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    68..111: Routine7;
    191..1023: Routine8;
    1031..1128: Routine8_1;
    1133..1147: Routine9;
    1148..1218: Routine10;
    1220..1426: Routine1;
    1427..1622: Routine4;
    1623..1655: Routine11;
    1656..1677: Routine12;
    1678..1698: Routine13;
    1699..1795: Routine15;
    1797..1944: Routine14;
    1945..1963: Routine2;
    1964..2212: Routine3;
    2213..2472: Routine16;
    2479..2529: Routine5;
    2530..2568: Routine6;
    2569..2591: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
