unit ExAot381_pedMacro;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/pedMacro.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init381(var Image: TCodeModule);
procedure Run381(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init381(var Image: TCodeModule);
  const DataBytes: array[0..115] of Byte = (
    112,101,100,77,97,99,114,111,0,0,0,0,109,97,99,114,111,0,0,0,180,8,0,0,181,8,0,0,227,8,0,0,
    17,9,0,0,63,9,0,0,236,9,0,0,180,4,0,0,137,7,0,0,156,7,0,0,131,5,0,0,146,9,0,0,
    197,9,0,0,68,0,0,0,191,0,0,0,93,4,0,0,108,4,0,0,71,6,0,0,104,6,0,0,126,6,0,0,
    245,6,0,0,147,6,0,0,149,8,0,0,13,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pedMacro'; Path := Name+'.pas';
    Pool := 10; Procs := 17; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 30; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 393;
    Imports[1].Target := 55;
    Imports[2].Target := 390;
    Imports[3].Target := 389;
    Imports[4].Target := 384;
    Imports[5].Target := 0;
    Imports[6].Target := 375;
    Imports[7].Target := 380;
    Imports[8].Target := 387;
  end end;

procedure Run381(var PC: Integer; const D: TDirectContext);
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
  label B191, B198, B210, B217, B225, B232, B235, B238, B282, B291, B305, B314, B321, B323, B325, B334, B341, B343, B345, B364, B374, B379, B388, B396, B404, B413, B422, B436, B445, B452, B454, B456, B465, B472, B474, B476, B495, B505, B510, B519, B527, B535, B544, B551, B553, B562, B569, B571, B573, B582, B589, B591, B600, B607, B609, B611, B652, B662, B667, B681, B686, B700, B706, B714, B723, B744, B754, B759, B773, B778, B792, B798, B806, B815, B836, B846, B851, B865, B870, B884, B890, B898, B907, B928, B938, B943, B957, B962, B976, B982, B990, B999, B1007, B1015, B1023, B1031;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      191: goto B191;
      198: goto B198;
      210: goto B210;
      217: goto B217;
      225: goto B225;
      232: goto B232;
      235: goto B235;
      238: goto B238;
      282: goto B282;
      291: goto B291;
      305: goto B305;
      314: goto B314;
      321: goto B321;
      323: goto B323;
      325: goto B325;
      334: goto B334;
      341: goto B341;
      343: goto B343;
      345: goto B345;
      364: goto B364;
      374: goto B374;
      379: goto B379;
      388: goto B388;
      396: goto B396;
      404: goto B404;
      413: goto B413;
      422: goto B422;
      436: goto B436;
      445: goto B445;
      452: goto B452;
      454: goto B454;
      456: goto B456;
      465: goto B465;
      472: goto B472;
      474: goto B474;
      476: goto B476;
      495: goto B495;
      505: goto B505;
      510: goto B510;
      519: goto B519;
      527: goto B527;
      535: goto B535;
      544: goto B544;
      551: goto B551;
      553: goto B553;
      562: goto B562;
      569: goto B569;
      571: goto B571;
      573: goto B573;
      582: goto B582;
      589: goto B589;
      591: goto B591;
      600: goto B600;
      607: goto B607;
      609: goto B609;
      611: goto B611;
      652: goto B652;
      662: goto B662;
      667: goto B667;
      681: goto B681;
      686: goto B686;
      700: goto B700;
      706: goto B706;
      714: goto B714;
      723: goto B723;
      744: goto B744;
      754: goto B754;
      759: goto B759;
      773: goto B773;
      778: goto B778;
      792: goto B792;
      798: goto B798;
      806: goto B806;
      815: goto B815;
      836: goto B836;
      846: goto B846;
      851: goto B851;
      865: goto B865;
      870: goto B870;
      884: goto B884;
      890: goto B890;
      898: goto B898;
      907: goto B907;
      928: goto B928;
      938: goto B938;
      943: goto B943;
      957: goto B957;
      962: goto B962;
      976: goto B976;
      982: goto B982;
      990: goto B990;
      999: goto B999;
      1007: goto B1007;
      1015: goto B1015;
      1023: goto B1023;
      1031: goto B1031;
    else D.Trap('invalid continuation') end;
  B191:
    D.Reserve(3);
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(210); goto B210 end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Global(4);
    v2 := D.Global(5);
    v3 := D.Words[D.Global(7)];
    v4 := D.Check(Int64(v3)+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(40);
    PC := 210;
    D.Invoke(D.Target(9),3);
    Exit;
  B210:
    v1 := D.ExternalWord(D.Target(6),12);
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(232); goto B232 end end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.ExternalWord(D.Target(6),12);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(232); goto B232 end end else begin D.Step(225); goto B225 end;
  B225:
    v1 := D.ExternalWord(D.Target(6),12);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(238); goto B238 end else begin D.Step(235); goto B235 end;
  B235:
    D.Trap('TRAP 72');
    Exit;
  B238:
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
    if v18=0 then begin D.Step(404); goto B404 end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(305); goto B305 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(6),5);
    D.Words[D.ExternalAddress(D.Target(6),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(6),5)] := v3;
    begin D.Step(305); goto B305 end;
  B305:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(321); goto B321 end end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.ExternalWord(D.Target(5),4);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Argument();
    if v1=0 then begin D.Step(325); goto B325 end else begin D.Step(323); goto B323 end;
  B323:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B325:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(341); goto B341 end end else begin D.Step(334); goto B334 end;
  B334:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Argument();
    if v1=0 then begin D.Step(345); goto B345 end else begin D.Step(343); goto B343 end;
  B343:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B345:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.ExternalWord(D.Target(6),4);
    v6 := D.ExternalWord(D.Target(5),3);
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(374); goto B374 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := 0;
    begin D.Step(379); goto B379 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(379); goto B379 end;
  B379:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(396); goto B396 end else begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin PC := 1065; Exit end;
  B396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),5);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin PC := 1065; Exit end;
  B404:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(535); goto B535 end else begin D.Step(413); goto B413 end;
  B413:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(436); goto B436 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(6),3);
    D.Words[D.ExternalAddress(D.Target(6),2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(6),3)] := v3;
    begin D.Step(436); goto B436 end;
  B436:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(452); goto B452 end end else begin D.Step(445); goto B445 end;
  B445:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Argument();
    if v1=0 then begin D.Step(456); goto B456 end else begin D.Step(454); goto B454 end;
  B454:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B456:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(472); goto B472 end end else begin D.Step(465); goto B465 end;
  B465:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Argument();
    if v1=0 then begin D.Step(476); goto B476 end else begin D.Step(474); goto B474 end;
  B474:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B476:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(6),5);
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.ExternalWord(D.Target(5),2);
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(505); goto B505 end else begin D.Step(495); goto B495 end;
  B495:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := 0;
    begin D.Step(510); goto B510 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(510); goto B510 end;
  B510:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(527); goto B527 end else begin D.Step(519); goto B519 end;
  B519:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin PC := 1065; Exit end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin PC := 1065; Exit end;
  B535:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(551); goto B551 end end else begin D.Step(544); goto B544 end;
  B544:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(551); goto B551 end;
  B551:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(569); goto B569 end end else begin D.Step(553); goto B553 end;
  B553:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(573); goto B573 end else begin D.Step(562); goto B562 end;
  B562:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Argument();
    if v1=0 then begin D.Step(573); goto B573 end else begin D.Step(571); goto B571 end;
  B571:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B573:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(589); goto B589 end end else begin D.Step(582); goto B582 end;
  B582:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(589); goto B589 end;
  B589:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(607); goto B607 end end else begin D.Step(591); goto B591 end;
  B591:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(611); goto B611 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Argument();
    if v1=0 then begin D.Step(611); goto B611 end else begin D.Step(609); goto B609 end;
  B609:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B611:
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
    PC := 652;
    D.Enter(7,D.Frame^);
    Exit;
  B652:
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
    PC := 662;
    D.Invoke(D.Target(5),3);
    Exit;
  B662:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(723); goto B723 end else begin D.Step(667); goto B667 end;
  B667:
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
    PC := 681;
    D.Invoke(D.Target(5),4);
    Exit;
  B681:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(723); goto B723 end else begin D.Step(686); goto B686 end;
  B686:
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
    PC := 700;
    D.Invoke(D.Target(5),4);
    Exit;
  B700:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(714); goto B714 end else begin D.Step(706); goto B706 end;
  B706:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(723); goto B723 end;
  B714:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(723); goto B723 end;
  B723:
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
    PC := 744;
    D.Enter(7,D.Frame^);
    Exit;
  B744:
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
    PC := 754;
    D.Invoke(D.Target(5),4);
    Exit;
  B754:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(815); goto B815 end else begin D.Step(759); goto B759 end;
  B759:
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
    PC := 773;
    D.Invoke(D.Target(5),4);
    Exit;
  B773:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(815); goto B815 end else begin D.Step(778); goto B778 end;
  B778:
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
    PC := 792;
    D.Invoke(D.Target(5),4);
    Exit;
  B792:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(806); goto B806 end else begin D.Step(798); goto B798 end;
  B798:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(815); goto B815 end;
  B806:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(815); goto B815 end;
  B815:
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
    PC := 836;
    D.Enter(7,D.Frame^);
    Exit;
  B836:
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
    PC := 846;
    D.Invoke(D.Target(5),3);
    Exit;
  B846:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(907); goto B907 end else begin D.Step(851); goto B851 end;
  B851:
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
    PC := 865;
    D.Invoke(D.Target(5),4);
    Exit;
  B865:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(907); goto B907 end else begin D.Step(870); goto B870 end;
  B870:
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
    PC := 884;
    D.Invoke(D.Target(5),4);
    Exit;
  B884:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(898); goto B898 end else begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(907); goto B907 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(907); goto B907 end;
  B907:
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
    PC := 928;
    D.Enter(7,D.Frame^);
    Exit;
  B928:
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
    PC := 938;
    D.Invoke(D.Target(5),4);
    Exit;
  B938:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(999); goto B999 end else begin D.Step(943); goto B943 end;
  B943:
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
    PC := 957;
    D.Invoke(D.Target(5),4);
    Exit;
  B957:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(999); goto B999 end else begin D.Step(962); goto B962 end;
  B962:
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
    PC := 976;
    D.Invoke(D.Target(5),4);
    Exit;
  B976:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(990); goto B990 end else begin D.Step(982); goto B982 end;
  B982:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(999); goto B999 end;
  B990:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(999); goto B999 end;
  B999:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(5),2);
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin PC := 1061; Exit end end else begin D.Step(1007); goto B1007 end;
  B1007:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(5),2);
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin PC := 1061; Exit end end else begin D.Step(1015); goto B1015 end;
  B1015:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin PC := 1061; Exit end end else begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin PC := 1061; Exit end end else begin D.Step(1031); goto B1031 end;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin PC := 1061; Exit end end else begin PC := 1039; Exit end;
  end;
  procedure Routine8_1;
  label B1039, B1047, B1055, B1061, B1063, B1065, B1098, B1105, B1110, B1112;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1039: goto B1039;
      1047: goto B1047;
      1055: goto B1055;
      1061: goto B1061;
      1063: goto B1063;
      1065: goto B1065;
      1098: goto B1098;
      1105: goto B1105;
      1110: goto B1110;
      1112: goto B1112;
    else D.Trap('invalid continuation') end;
  B1039:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1061); goto B1061 end end else begin D.Step(1047); goto B1047 end;
  B1047:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1061); goto B1061 end end else begin D.Step(1055); goto B1055 end;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(1061); goto B1061 end;
  B1061:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1065); goto B1065 end else begin D.Step(1063); goto B1063 end;
  B1063:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1065:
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
    if v16=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1098); goto B1098 end;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1105); goto B1105 end;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1110); goto B1110 end;
  B1110:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1112:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1117, B1129, B1131;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1117: goto B1117;
      1129: goto B1129;
      1131: goto B1131;
    else D.Trap('invalid continuation') end;
  B1117:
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
    if v8=0 then begin D.Step(1131); goto B1131 end else begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(14)] := v1;
    begin D.Step(1131); goto B1131 end;
  B1131:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1132, B1162, B1167, B1169, B1173, B1193, B1202;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1132: goto B1132;
      1162: goto B1162;
      1167: goto B1167;
      1169: goto B1169;
      1173: goto B1173;
      1193: goto B1193;
      1202: goto B1202;
    else D.Trap('invalid continuation') end;
  B1132:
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
    PC := 1162;
    D.Invoke(D.Target(1),5);
    Exit;
  B1162:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1169); goto B1169 end else begin D.Step(1167); goto B1167 end;
  B1167:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1169:
    D.ResultWord(0);
    PC := 1173;
    D.Invoke(D.Target(1),10);
    Exit;
  B1173:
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
    PC := 1193;
    D.Invoke(D.Target(1),3);
    Exit;
  B1193:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Global(14)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1202;
    D.Invoke(D.Target(1),3);
    Exit;
  B1202:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1204, B1219, B1220, B1225, B1228, B1230, B1231, B1254, B1258, B1283, B1302, B1307, B1318, B1332, B1344, B1396, B1405, B1410;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1204: goto B1204;
      1219: goto B1219;
      1220: goto B1220;
      1225: goto B1225;
      1228: goto B1228;
      1230: goto B1230;
      1231: goto B1231;
      1254: goto B1254;
      1258: goto B1258;
      1283: goto B1283;
      1302: goto B1302;
      1307: goto B1307;
      1318: goto B1318;
      1332: goto B1332;
      1344: goto B1344;
      1396: goto B1396;
      1405: goto B1405;
      1410: goto B1410;
    else D.Trap('invalid continuation') end;
  B1204:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1220); goto B1220 end else begin D.Step(1219); goto B1219 end;
  B1219:
    D.ReturnFrame();
    Exit;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1228); goto B1228 end end else begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(1228); goto B1228 end;
  B1228:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1231); goto B1231 end else begin D.Step(1230); goto B1230 end;
  B1230:
    D.ReturnFrame();
    Exit;
  B1231:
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
    PC := 1254;
    D.Invoke(D.Target(5),11);
    Exit;
  B1254:
    D.ResultWord(4);
    PC := 1258;
    D.Invoke(D.Target(1),10);
    Exit;
  B1258:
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
    PC := 1283;
    D.Invoke(D.Target(9),1);
    Exit;
  B1283:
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
    PC := 1302;
    D.Invoke(D.Target(2),1);
    Exit;
  B1302:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 1307;
    D.Invoke(D.Target(1),1);
    Exit;
  B1307:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1405); goto B1405 end else begin D.Step(1318); goto B1318 end;
  B1318:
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
    PC := 1332;
    D.Enter(10,D.Frame^);
    Exit;
  B1332:
    v1 := D.Argument();
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v1)+6)] := v4;
    v5 := D.Words[D.Global(14)];
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1344;
    D.Invoke(D.Target(6),1);
    Exit;
  B1344:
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
    PC := 1396;
    D.Invoke(D.Target(5),1);
    Exit;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1405); goto B1405 end;
  B1405:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 1410;
    D.Invoke(D.Target(1),2);
    Exit;
  B1410:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1411, B1416, B1424, B1425, B1430, B1433, B1435, B1436, B1459, B1470, B1483, B1517, B1524, B1529, B1531, B1563, B1569, B1576, B1585, B1594, B1601, B1604, B1606;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1411: goto B1411;
      1416: goto B1416;
      1424: goto B1424;
      1425: goto B1425;
      1430: goto B1430;
      1433: goto B1433;
      1435: goto B1435;
      1436: goto B1436;
      1459: goto B1459;
      1470: goto B1470;
      1483: goto B1483;
      1517: goto B1517;
      1524: goto B1524;
      1529: goto B1529;
      1531: goto B1531;
      1563: goto B1563;
      1569: goto B1569;
      1576: goto B1576;
      1585: goto B1585;
      1594: goto B1594;
      1601: goto B1601;
      1604: goto B1604;
      1606: goto B1606;
    else D.Trap('invalid continuation') end;
  B1411:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(1416); goto B1416 end;
  B1416:
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1424); goto B1424 end;
  B1424:
    D.ReturnFrame();
    Exit;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1433); goto B1433 end end else begin D.Step(1430); goto B1430 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(1433); goto B1433 end;
  B1433:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1436); goto B1436 end else begin D.Step(1435); goto B1435 end;
  B1435:
    D.ReturnFrame();
    Exit;
  B1436:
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
    PC := 1459;
    D.Invoke(D.Target(5),11);
    Exit;
  B1459:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1594); goto B1594 end else begin D.Step(1470); goto B1470 end;
  B1470:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*10);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(1517); goto B1517 end else begin D.Step(1483); goto B1483 end;
  B1483:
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
    PC := 1517;
    D.Invoke(D.Target(5),9);
    Exit;
  B1517:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1529); goto B1529 end end else begin D.Step(1524); goto B1524 end;
  B1524:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(1529); goto B1529 end;
  B1529:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1585); goto B1585 end else begin D.Step(1531); goto B1531 end;
  B1531:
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
    begin D.Step(1563); goto B1563 end;
  B1563:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(1576); goto B1576 end else begin D.Step(1569); goto B1569 end;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1576;
    D.Invoke(D.Target(5),7);
    Exit;
  B1576:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1563); goto B1563 end else begin D.Step(1585); goto B1585 end;
  B1585:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1470); goto B1470 end else begin D.Step(1594); goto B1594 end;
  B1594:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1604); goto B1604 end end else begin D.Step(1601); goto B1601 end;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 10);
    D.ResultWord(v2);
    begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1416); goto B1416 end else begin D.Step(1606); goto B1606 end;
  B1606:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1607, B1611, B1612, B1622, B1626, B1639;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1607: goto B1607;
      1611: goto B1611;
      1612: goto B1612;
      1622: goto B1622;
      1626: goto B1626;
      1639: goto B1639;
    else D.Trap('invalid continuation') end;
  B1607:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(1612); goto B1612 end else begin D.Step(1611); goto B1611 end;
  B1611:
    D.ReturnFrame();
    Exit;
  B1612:
    v1 := D.Global(16);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1622); goto B1622 end;
  B1622:
    D.Words[D.Global(17)] := 1;
    D.ReturnFrame();
    Exit;
  B1626:
    D.Words[D.Global(17)] := 0;
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(16)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.ResultWord(v4);
    PC := 1639;
    D.Invoke(D.Target(6),9);
    Exit;
  B1639:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1640, B1646, B1650, B1661;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1640: goto B1640;
      1646: goto B1646;
      1650: goto B1650;
      1661: goto B1661;
    else D.Trap('invalid continuation') end;
  B1640:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1650); goto B1650 end else begin D.Step(1646); goto B1646 end;
  B1646:
    D.Words[D.Global(17)] := 1;
    D.ReturnFrame();
    Exit;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(15)] := v2;
    v3 := -(1);
    D.Words[D.Global(16)] := v3;
    D.Words[D.Global(17)] := 0;
    PC := 1661;
    D.Enter(11,D.Frame^);
    Exit;
  B1661:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1662, B1671, B1672, B1680, B1682;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1662: goto B1662;
      1671: goto B1671;
      1672: goto B1672;
      1680: goto B1680;
      1682: goto B1682;
    else D.Trap('invalid continuation') end;
  B1662:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(1672); goto B1672 end else begin D.Step(1671); goto B1671 end;
  B1671:
    D.ReturnFrame();
    Exit;
  B1672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(13)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1682); goto B1682 end else begin D.Step(1680); goto B1680 end;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(14)] := v1;
    begin D.Step(1682); goto B1682 end;
  B1682:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1683, B1716, B1721, B1723, B1727, B1733, B1738, B1743, B1748, B1753, B1758, B1779;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1683: goto B1683;
      1716: goto B1716;
      1721: goto B1721;
      1723: goto B1723;
      1727: goto B1727;
      1733: goto B1733;
      1738: goto B1738;
      1743: goto B1743;
      1748: goto B1748;
      1753: goto B1753;
      1758: goto B1758;
      1779: goto B1779;
    else D.Trap('invalid continuation') end;
  B1683:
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
    PC := 1716;
    D.Invoke(D.Target(1),5);
    Exit;
  B1716:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1723); goto B1723 end else begin D.Step(1721); goto B1721 end;
  B1721:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1723:
    D.ResultWord(0);
    PC := 1727;
    D.Invoke(D.Target(1),10);
    Exit;
  B1727:
    v1 := D.Argument();
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(1738); goto B1738 end else begin D.Step(1733); goto B1733 end;
  B1733:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(1748); goto B1748 end else begin D.Step(1743); goto B1743 end;
  B1743:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 1);
    begin D.Step(1748); goto B1748 end;
  B1748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(1758); goto B1758 end else begin D.Step(1753); goto B1753 end;
  B1753:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    begin D.Step(1758); goto B1758 end;
  B1758:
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
    PC := 1779;
    D.Invoke(D.Target(1),3);
    Exit;
  B1779:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1781, B1792, B1793, B1800, B1806, B1808, B1813, B1858, B1867, B1886, B1890, B1892, B1899, B1903, B1905, B1922, B1925, B1926, B1928;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1781: goto B1781;
      1792: goto B1792;
      1793: goto B1793;
      1800: goto B1800;
      1806: goto B1806;
      1808: goto B1808;
      1813: goto B1813;
      1858: goto B1858;
      1867: goto B1867;
      1886: goto B1886;
      1890: goto B1890;
      1892: goto B1892;
      1899: goto B1899;
      1903: goto B1903;
      1905: goto B1905;
      1922: goto B1922;
      1925: goto B1925;
      1926: goto B1926;
      1928: goto B1928;
    else D.Trap('invalid continuation') end;
  B1781:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(1793); goto B1793 end else begin D.Step(1792); goto B1792 end;
  B1792:
    D.ReturnFrame();
    Exit;
  B1793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v4);
    PC := 1800;
    D.Enter(15,D.Frame^);
    Exit;
  B1800:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1806;
    D.Invoke(D.Target(6),1);
    Exit;
  B1806:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1808;
    D.Enter(12,D.Frame^);
    Exit;
  B1808:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1928); goto B1928 end else begin D.Step(1813); goto B1813 end;
  B1813:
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
    if v15=0 then begin D.Step(1892); goto B1892 end else begin D.Step(1858); goto B1858 end;
  B1858:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1892); goto B1892 end else begin D.Step(1867); goto B1867 end;
  B1867:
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
    PC := 1886;
    D.Invoke(D.Target(5),8);
    Exit;
  B1886:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1925); goto B1925 end else begin D.Step(1890); goto B1890 end;
  B1890:
    begin D.Step(1925); goto B1925 end;
  B1892:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(1903); goto B1903 end else begin D.Step(1899); goto B1899 end;
  B1899:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1905); goto B1905 end;
  B1903:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(1905); goto B1905 end;
  B1905:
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
    PC := 1922;
    D.Invoke(D.Target(5),6);
    Exit;
  B1922:
    D.Release(1);
    v1 := D.Argument();
    begin D.Step(1925); goto B1925 end;
  B1925:
    PC := 1926;
    D.Enter(11,D.Frame^);
    Exit;
  B1926:
    begin D.Step(1808); goto B1808 end;
  B1928:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1929, B1947;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1929: goto B1929;
      1947: goto B1947;
    else D.Trap('invalid continuation') end;
  B1929:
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
    PC := 1947;
    D.Invoke(D.Target(1),5);
    Exit;
  B1947:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1948, B1980, B1991, B2008, B2010, B2015, B2028, B2039, B2045, B2051, B2087, B2089, B2129, B2136, B2149, B2154, B2166, B2169, B2172, B2181, B2190, B2195, B2196;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1948: goto B1948;
      1980: goto B1980;
      1991: goto B1991;
      2008: goto B2008;
      2010: goto B2010;
      2015: goto B2015;
      2028: goto B2028;
      2039: goto B2039;
      2045: goto B2045;
      2051: goto B2051;
      2087: goto B2087;
      2089: goto B2089;
      2129: goto B2129;
      2136: goto B2136;
      2149: goto B2149;
      2154: goto B2154;
      2166: goto B2166;
      2169: goto B2169;
      2172: goto B2172;
      2181: goto B2181;
      2190: goto B2190;
      2195: goto B2195;
      2196: goto B2196;
    else D.Trap('invalid continuation') end;
  B1948:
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
    PC := 1980;
    D.Invoke(D.Target(5),11);
    Exit;
  B1980:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2008); goto B2008 end else begin D.Step(1991); goto B1991 end;
  B1991:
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
    if v9=0 then begin D.Step(1991); goto B1991 end else begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2196); goto B2196 end else begin D.Step(2015); goto B2015 end;
  B2015:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2190); goto B2190 end else begin D.Step(2028); goto B2028 end;
  B2028:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*10);
    D.Words[D.Check(D.Frame^+14)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 1;
    begin D.Step(2039); goto B2039 end;
  B2039:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(2172); goto B2172 end else begin D.Step(2045); goto B2045 end;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2172); goto B2172 end else begin D.Step(2051); goto B2051 end;
  B2051:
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
    PC := 2087;
    D.Invoke(D.Target(5),14);
    Exit;
  B2087:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2172); goto B2172 end else begin D.Step(2089); goto B2089 end;
  B2089:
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
    if v23=0 then begin D.Step(2154); goto B2154 end else begin D.Step(2129); goto B2129 end;
  B2129:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(2154); goto B2154 end else begin D.Step(2136); goto B2136 end;
  B2136:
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
    PC := 2149;
    D.Invoke(D.Target(5),8);
    Exit;
  B2149:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(2169); goto B2169 end;
  B2154:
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
    PC := 2166;
    D.Invoke(D.Target(5),6);
    Exit;
  B2166:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(2169); goto B2169 end;
  B2169:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2172); goto B2172 end;
  B2172:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2039); goto B2039 end else begin D.Step(2181); goto B2181 end;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2028); goto B2028 end else begin D.Step(2190); goto B2190 end;
  B2190:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2010); goto B2010 end else begin D.Step(2195); goto B2195 end;
  B2195:
    D.ReturnFrame();
    Exit;
  B2196:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2197, B2215, B2216, B2225, B2228, B2229, B2275, B2321, B2367, B2413, B2417, B2423, B2424, B2432, B2443;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      2197: goto B2197;
      2215: goto B2215;
      2216: goto B2216;
      2225: goto B2225;
      2228: goto B2228;
      2229: goto B2229;
      2275: goto B2275;
      2321: goto B2321;
      2367: goto B2367;
      2413: goto B2413;
      2417: goto B2417;
      2423: goto B2423;
      2424: goto B2424;
      2432: goto B2432;
      2443: goto B2443;
    else D.Trap('invalid continuation') end;
  B2197:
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
    if v7=0 then begin D.Step(2216); goto B2216 end else begin D.Step(2215); goto B2215 end;
  B2215:
    D.ReturnFrame();
    Exit;
  B2216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord((v3>=0) and (v3<=4));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2413); goto B2413 end else begin D.Step(2225); goto B2225 end;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2228:
    D.ReturnFrame();
    Exit;
  B2229:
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
    begin D.Step(2417); goto B2417 end;
  B2275:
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
    begin D.Step(2417); goto B2417 end;
  B2321:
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
    begin D.Step(2417); goto B2417 end;
  B2367:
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
    begin D.Step(2417); goto B2417 end;
  B2413:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2417:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.BoxesIntersect();
    v3 := D.Argument();
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2424); goto B2424 end else begin D.Step(2423); goto B2423 end;
  B2423:
    D.ReturnFrame();
    Exit;
  B2424:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2443); goto B2443 end else begin D.Step(2432); goto B2432 end;
  B2432:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Global(6)];
    v4 := D.Check(Int64(v3)+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 2443;
    D.Invoke(D.Target(9),3);
    Exit;
  B2443:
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
  label B2450, B2500;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      2450: goto B2450;
      2500: goto B2500;
    else D.Trap('invalid continuation') end;
  B2450:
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
    PC := 2500;
    D.Invoke(D.Target(1),5);
    Exit;
  B2500:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2501, B2509, B2510, B2519, B2530, B2539;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2501: goto B2501;
      2509: goto B2509;
      2510: goto B2510;
      2519: goto B2519;
      2530: goto B2530;
      2539: goto B2539;
    else D.Trap('invalid continuation') end;
  B2501:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2510); goto B2510 end else begin D.Step(2509); goto B2509 end;
  B2509:
    D.ReturnFrame();
    Exit;
  B2510:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2539); goto B2539 end else begin D.Step(2519); goto B2519 end;
  B2519:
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
    PC := 2530;
    D.IndirectCall();
    Exit;
  B2530:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2519); goto B2519 end else begin D.Step(2539); goto B2539 end;
  B2539:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2540, B2562;
  var v1, v2: LongInt;
  begin
    case PC of
      2540: goto B2540;
      2562: goto B2562;
    else D.Trap('invalid continuation') end;
  B2540:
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
    PC := 2562;
    D.Invoke(D.Target(1),10);
    Exit;
  B2562:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    68..111: Routine7;
    191..1031: Routine8;
    1039..1112: Routine8_1;
    1117..1131: Routine9;
    1132..1202: Routine10;
    1204..1410: Routine1;
    1411..1606: Routine4;
    1607..1639: Routine11;
    1640..1661: Routine12;
    1662..1682: Routine13;
    1683..1779: Routine15;
    1781..1928: Routine14;
    1929..1947: Routine2;
    1948..2196: Routine3;
    2197..2443: Routine16;
    2450..2500: Routine5;
    2501..2539: Routine6;
    2540..2562: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
