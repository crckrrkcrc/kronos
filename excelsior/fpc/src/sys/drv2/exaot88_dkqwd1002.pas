unit ExAot88_DKqWD1002;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv2/DKqWD1002.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init88(var Image: TCodeModule);
procedure Run88(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init88(var Image: TCodeModule);
  const DataBytes: array[0..131] of Byte = (
    68,75,113,87,68,49,48,48,50,0,0,0,179,3,0,0,185,3,0,0,204,3,0,0,204,3,0,0,204,3,0,0,
    199,3,0,0,204,3,0,0,191,3,0,0,194,3,0,0,204,3,0,0,209,3,0,0,209,3,0,0,119,100,48,0,
    0,0,0,0,119,100,48,0,42,4,0,0,52,0,0,0,124,0,0,0,177,1,0,0,102,2,0,0,254,2,0,0,
    13,3,0,0,28,3,0,0,56,3,0,0,58,3,0,0,111,3,0,0,153,3,0,0,224,3,0,0,3,0,0,0,
    14,0,0,0);

  begin with Image do begin
    Name := 'DKqWD1002'; Path := Name+'.pas';
    Pool := 18; Procs := 13; Code := Procs;
    Multi := 1; Extra := 14;
    Globals := 13; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 46;
    Imports[2].Target := 50;
    Imports[3].Target := 58;
    Imports[4].Target := 0;
    Imports[5].Target := 56;
    Imports[6].Target := 55;
  end end;

procedure Run88(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B52, B61, B67, B75, B81, B90, B96, B102, B108, B116, B122;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      52: goto B52;
      61: goto B61;
      67: goto B67;
      75: goto B75;
      81: goto B81;
      90: goto B90;
      96: goto B96;
      102: goto B102;
      108: goto B108;
      116: goto B116;
      122: goto B122;
    else D.Trap('invalid continuation') end;
  B52:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(6)<32) and Odd(Cardinal(v1) shr (6 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(67); goto B67 end else begin D.Step(61); goto B61 end;
  B61:
    D.ResultWord(-2147483391);
    D.ReturnFrame();
    Exit;
  B67:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(5)<32) and Odd(Cardinal(v1) shr (5 and 31)));
    if v2=0 then begin D.Step(81); goto B81 end else begin D.Step(75); goto B75 end;
  B75:
    D.ResultWord(-1879048191);
    D.ReturnFrame();
    Exit;
  B81:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(4)<32) and Odd(Cardinal(v1) shr (4 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(96); goto B96 end else begin D.Step(90); goto B90 end;
  B90:
    D.ResultWord(-2147481599);
    D.ReturnFrame();
    Exit;
  B96:
    v1 := D.Ports[Word(32385)];
    if v1=0 then begin D.Step(108); goto B108 end else begin D.Step(102); goto B102 end;
  B102:
    D.ResultWord(-2147475455);
    D.ReturnFrame();
    Exit;
  B108:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(122); goto B122 end else begin D.Step(116); goto B116 end;
  B116:
    D.ResultWord(-2147483647);
    D.ReturnFrame();
    Exit;
  B122:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B124, B129, B139, B147, B155, B162, B168, B226, B231, B239, B240, B241, B249, B261, B376, B381, B391, B399, B407, B413, B415, B421, B429, B430, B431;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55: LongInt;
  begin
    case PC of
      124: goto B124;
      129: goto B129;
      139: goto B139;
      147: goto B147;
      155: goto B155;
      162: goto B162;
      168: goto B168;
      226: goto B226;
      231: goto B231;
      239: goto B239;
      240: goto B240;
      241: goto B241;
      249: goto B249;
      261: goto B261;
      376: goto B376;
      381: goto B381;
      391: goto B391;
      399: goto B399;
      407: goto B407;
      413: goto B413;
      415: goto B415;
      421: goto B421;
      429: goto B429;
      430: goto B430;
      431: goto B431;
    else D.Trap('invalid continuation') end;
  B124:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (128);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(129); goto B129 end else begin D.Step(139); goto B139 end;
  B139:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(168); goto B168 end else begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(162); goto B162 end else begin D.Step(155); goto B155 end;
  B155:
    D.Ports[Word(32384)] := 0;
    begin D.Step(147); goto B147 end;
  B162:
    D.ResultWord(-2139095039);
    D.ReturnFrame();
    Exit;
  B168:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,4 and 31);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := v4 and (1);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := v6 and (15);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := D.Check(Int64(v9)+32);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Ports[Word(32390)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := v13 and (255);
    D.Ports[Word(32388)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := SarLongInt(v15,8 and 31);
    D.Ports[Word(32389)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.Ports[Word(32386)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    D.Ports[Word(32387)] := v18;
    D.Ports[Word(32391)] := 36;
    begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(381); goto B381 end else begin D.Step(231); goto B231 end;
  B231:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(241); goto B241 end else begin D.Step(239); goto B239 end;
  B239:
    PC := 240;
    D.Enter(1,D.Frame^);
    Exit;
  B240:
    D.ReturnFrame();
    Exit;
  B241:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(231); goto B231 end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v2)],128);
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 127;
    begin D.Step(261); goto B261 end;
  B261:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Ports[Word(32384)];
    v4 := D.Ports[Word(32384)];
    v5 := D.Ports[Word(32384)];
    v6 := D.Ports[Word(32384)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    v8 := v5 or (v7);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    v10 := v4 or (v9);
    v11 := LongInt(RolDWord(Cardinal(v10),8 and 31));
    v12 := v3 or (v11);
    D.Words[D.Check(Int64(v1)+(v2))] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := LongInt(Int64(v14) + (1));
    v16 := D.Ports[Word(32384)];
    v17 := D.Ports[Word(32384)];
    v18 := D.Ports[Word(32384)];
    v19 := D.Ports[Word(32384)];
    v20 := LongInt(RolDWord(Cardinal(v19),8 and 31));
    v21 := v18 or (v20);
    v22 := LongInt(RolDWord(Cardinal(v21),8 and 31));
    v23 := v17 or (v22);
    v24 := LongInt(RolDWord(Cardinal(v23),8 and 31));
    v25 := v16 or (v24);
    D.Words[D.Check(Int64(v13)+(v15))] := v25;
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(D.Frame^+11)];
    v28 := LongInt(Int64(v27) + (2));
    v29 := D.Ports[Word(32384)];
    v30 := D.Ports[Word(32384)];
    v31 := D.Ports[Word(32384)];
    v32 := D.Ports[Word(32384)];
    v33 := LongInt(RolDWord(Cardinal(v32),8 and 31));
    v34 := v31 or (v33);
    v35 := LongInt(RolDWord(Cardinal(v34),8 and 31));
    v36 := v30 or (v35);
    v37 := LongInt(RolDWord(Cardinal(v36),8 and 31));
    v38 := v29 or (v37);
    D.Words[D.Check(Int64(v26)+(v28))] := v38;
    v39 := D.Words[D.Check(D.Frame^+8)];
    v40 := D.Words[D.Check(D.Frame^+11)];
    v41 := LongInt(Int64(v40) + (3));
    v42 := D.Ports[Word(32384)];
    v43 := D.Ports[Word(32384)];
    v44 := D.Ports[Word(32384)];
    v45 := D.Ports[Word(32384)];
    v46 := LongInt(RolDWord(Cardinal(v45),8 and 31));
    v47 := v44 or (v46);
    v48 := LongInt(RolDWord(Cardinal(v47),8 and 31));
    v49 := v43 or (v48);
    v50 := LongInt(RolDWord(Cardinal(v49),8 and 31));
    v51 := v42 or (v50);
    D.Words[D.Check(Int64(v39)+(v41))] := v51;
    v52 := D.Words[D.Check(D.Frame^+11)];
    v53 := LongInt(Int64(v52) + (4));
    D.Words[D.Check(D.Frame^+11)] := v53;
    v54 := D.Words[D.Check(D.Frame^+12)];
    v55 := Ord(v53 > v54);
    if v55=0 then begin D.Step(261); goto B261 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(226); goto B226 end;
  B381:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (128);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(381); goto B381 end else begin D.Step(391); goto B391 end;
  B391:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(421); goto B421 end else begin D.Step(399); goto B399 end;
  B399:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(415); goto B415 end else begin D.Step(407); goto B407 end;
  B407:
    v1 := D.Ports[Word(32391)];
    if v1=0 then begin D.Step(399); goto B399 end else begin D.Step(413); goto B413 end;
  B413:
    begin D.Step(399); goto B399 end;
  B415:
    D.ResultWord(-2139095039);
    D.ReturnFrame();
    Exit;
  B421:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(431); goto B431 end else begin D.Step(429); goto B429 end;
  B429:
    PC := 430;
    D.Enter(1,D.Frame^);
    Exit;
  B430:
    D.ReturnFrame();
    Exit;
  B431:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B433, B438, B448, B456, B464, B471, B477, B535, B540, B547, B555, B563, B564, B565, B571, B587, B592, B602, B610, B611, B612;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      433: goto B433;
      438: goto B438;
      448: goto B448;
      456: goto B456;
      464: goto B464;
      471: goto B471;
      477: goto B477;
      535: goto B535;
      540: goto B540;
      547: goto B547;
      555: goto B555;
      563: goto B563;
      564: goto B564;
      565: goto B565;
      571: goto B571;
      587: goto B587;
      592: goto B592;
      602: goto B602;
      610: goto B610;
      611: goto B611;
      612: goto B612;
    else D.Trap('invalid continuation') end;
  B433:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (128);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(438); goto B438 end else begin D.Step(448); goto B448 end;
  B448:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(477); goto B477 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(471); goto B471 end else begin D.Step(464); goto B464 end;
  B464:
    D.Ports[Word(32384)] := 0;
    begin D.Step(456); goto B456 end;
  B471:
    D.ResultWord(-2139095039);
    D.ReturnFrame();
    Exit;
  B477:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,4 and 31);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := v4 and (1);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := v6 and (15);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := D.Check(Int64(v9)+32);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Ports[Word(32390)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := v13 and (255);
    D.Ports[Word(32388)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := SarLongInt(v15,8 and 31);
    D.Ports[Word(32389)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.Ports[Word(32386)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    D.Ports[Word(32387)] := v18;
    D.Ports[Word(32391)] := 52;
    begin D.Step(535); goto B535 end;
  B535:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(592); goto B592 end else begin D.Step(540); goto B540 end;
  B540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v2)],128);
    begin D.Step(547); goto B547 end;
  B547:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (9);
    if v2=0 then begin D.Step(547); goto B547 end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(565); goto B565 end else begin D.Step(563); goto B563 end;
  B563:
    PC := 564;
    D.Enter(1,D.Frame^);
    Exit;
  B564:
    D.ReturnFrame();
    Exit;
  B565:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 511;
    begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Ports[Word(32384)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(571); goto B571 end else begin D.Step(587); goto B587 end;
  B587:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(535); goto B535 end;
  B592:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (128);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(592); goto B592 end else begin D.Step(602); goto B602 end;
  B602:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(612); goto B612 end else begin D.Step(610); goto B610 end;
  B610:
    PC := 611;
    D.Enter(1,D.Frame^);
    Exit;
  B611:
    D.ReturnFrame();
    Exit;
  B612:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B614, B619, B628, B658, B666, B672, B681, B689, B690, B691, B708, B716, B721, B729, B745, B754, B762, B763, B764;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      614: goto B614;
      619: goto B619;
      628: goto B628;
      658: goto B658;
      666: goto B666;
      672: goto B672;
      681: goto B681;
      689: goto B689;
      690: goto B690;
      691: goto B691;
      708: goto B708;
      716: goto B716;
      721: goto B721;
      729: goto B729;
      745: goto B745;
      754: goto B754;
      762: goto B762;
      763: goto B763;
      764: goto B764;
    else D.Trap('invalid continuation') end;
  B614:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(619); goto B619 end else begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := D.Check(Int64(v2)+32);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Ports[Word(32390)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 and (255);
    D.Ports[Word(32388)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := SarLongInt(v8,8 and 31);
    D.Ports[Word(32389)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(666); goto B666 end else begin D.Step(658); goto B658 end;
  B658:
    D.Ports[Word(32391)] := 16;
    begin D.Step(672); goto B672 end;
  B666:
    D.Ports[Word(32391)] := 112;
    begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(672); goto B672 end else begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(691); goto B691 end else begin D.Step(689); goto B689 end;
  B689:
    PC := 690;
    D.Enter(1,D.Frame^);
    Exit;
  B690:
    D.ReturnFrame();
    Exit;
  B691:
    D.Ports[Word(32386)] := 16;
    D.Ports[Word(32391)] := 80;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 255;
    begin D.Step(708); goto B708 end;
  B708:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(708); goto B708 end else begin D.Step(716); goto B716 end;
  B716:
    D.Ports[Word(32384)] := 0;
    begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(721); goto B721 end else begin D.Step(729); goto B729 end;
  B729:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (15);
    D.Ports[Word(32384)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(708); goto B708 end else begin D.Step(745); goto B745 end;
  B745:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(745); goto B745 end else begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(764); goto B764 end else begin D.Step(762); goto B762 end;
  B762:
    PC := 763;
    D.Enter(1,D.Frame^);
    Exit;
  B763:
    D.ReturnFrame();
    Exit;
  B764:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B766, B778;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      766: goto B766;
      778: goto B778;
    else D.Trap('invalid continuation') end;
  B766:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 778;
    D.Enter(2,D.Frame^);
    Exit;
  B778:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B781, B793;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      781: goto B781;
      793: goto B793;
    else D.Trap('invalid continuation') end;
  B781:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 793;
    D.Enter(3,D.Frame^);
    Exit;
  B793:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B796, B803, B804, B821;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      796: goto B796;
      803: goto B803;
      804: goto B804;
      821: goto B821;
    else D.Trap('invalid continuation') end;
  B796:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(804); goto B804 end else begin D.Step(803); goto B803 end;
  B803:
    D.ReturnFrame();
    Exit;
  B804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := SarLongInt(v5,4 and 31);
    v7 := SarLongInt(v6,1 and 31);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := SarLongInt(v9,4 and 31);
    v11 := v10 and (1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 821;
    D.Enter(4,D.Frame^);
    Exit;
  B821:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B824;
  var v1: LongInt;
  begin
    case PC of
      824: goto B824;
    else D.Trap('invalid continuation') end;
  B824:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B826, B827, B836, B863, B872;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      826: goto B826;
      827: goto B827;
      836: goto B836;
      863: goto B863;
      872: goto B872;
    else D.Trap('invalid continuation') end;
  B826:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(827); goto B827 end else begin D.Step(836); goto B836 end;
  B836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Check(Int64(v3)+32);
    D.Ports[Word(32390)] := v4;
    D.Ports[Word(32388)] := 99;
    D.Ports[Word(32389)] := 2;
    D.Ports[Word(32391)] := 112;
    begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(863); goto B863 end else begin D.Step(872); goto B872 end;
  B872:
    D.Ports[Word(32390)] := 40;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B879;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      879: goto B879;
    else D.Trap('invalid continuation') end;
  B879:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := 21;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 19584;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+5)] := 9;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+6)] := 512;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+7)] := 612;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+8)] := 2;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+9)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+10)] := 15;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+11)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+13)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+12)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B921, B930, B942, B945, B947, B949, B953, B955, B959, B961, B962, B964, B967, B969, B971, B972, B977, B982, B983, B991;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      921: goto B921;
      930: goto B930;
      942: goto B942;
      945: goto B945;
      947: goto B947;
      949: goto B949;
      953: goto B953;
      955: goto B955;
      959: goto B959;
      961: goto B961;
      962: goto B962;
      964: goto B964;
      967: goto B967;
      969: goto B969;
      971: goto B971;
      972: goto B972;
      977: goto B977;
      982: goto B982;
      983: goto B983;
      991: goto B991;
    else D.Trap('invalid continuation') end;
  B921:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (3));
    v5 := Ord((v4>=0) and (v4<=11));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(971); goto B971 end else begin D.Step(942); goto B942 end;
  B942:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B945:
    begin D.Step(977); goto B977 end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 949;
    D.Enter(5,D.Frame^);
    Exit;
  B949:
    D.Words[D.Global(2)] := 10;
    begin D.Step(977); goto B977 end;
  B953:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 955;
    D.Enter(6,D.Frame^);
    Exit;
  B955:
    D.Words[D.Global(2)] := 10;
    begin D.Step(977); goto B977 end;
  B959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 961;
    D.Enter(9,D.Frame^);
    Exit;
  B961:
    D.ReturnFrame();
    Exit;
  B962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 964;
    D.Enter(7,D.Frame^);
    Exit;
  B964:
    D.Words[D.Global(2)] := 10;
    D.ReturnFrame();
    Exit;
  B967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 969;
    D.Enter(10,D.Frame^);
    Exit;
  B969:
    begin D.Step(977); goto B977 end;
  B971:
    v1 := D.Argument();
    begin D.Step(972); goto B972 end;
  B972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  B977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(983); goto B983 end else begin D.Step(982); goto B982 end;
  B982:
    D.ReturnFrame();
    Exit;
  B983:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(930); goto B930 end else begin D.Step(991); goto B991 end;
  B991:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B992, B994, B1002, B1010, B1016, B1018, B1024, B1033, B1055, B1061, B1065;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      992: goto B992;
      994: goto B994;
      1002: goto B1002;
      1010: goto B1010;
      1016: goto B1016;
      1018: goto B1018;
      1024: goto B1024;
      1033: goto B1033;
      1055: goto B1055;
      1061: goto B1061;
      1065: goto B1065;
    else D.Trap('invalid continuation') end;
  B992:
    D.Reserve(1);
    begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(1018); goto B1018 end else begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    if v2=0 then begin D.Step(994); goto B994 end else begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Ports[Word(32384)];
    if v1=0 then begin D.Step(1002); goto B1002 end else begin D.Step(1016); goto B1016 end;
  B1016:
    begin D.Step(1002); goto B1002 end;
  B1018:
    D.Ports[Word(32391)] := 16;
    begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Ports[Word(32391)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Reserve(2);
    v2 := D.Pool()+15;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Pool()+16;
    v4 := D.Token(0,11);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 1055;
    D.Invoke(D.Target(5),33);
    Exit;
  B1055:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(1065); goto B1065 end else begin D.Step(1061); goto B1061 end;
  B1061:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1065:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1066, B1069, B1074, B1077, B1082, B1087, B1101, B1107, B1112, B1138, B1146, B1150, B1155;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1066: goto B1066;
      1069: goto B1069;
      1074: goto B1074;
      1077: goto B1077;
      1082: goto B1082;
      1087: goto B1087;
      1101: goto B1101;
      1107: goto B1107;
      1112: goto B1112;
      1138: goto B1138;
      1146: goto B1146;
      1150: goto B1150;
      1155: goto B1155;
    else D.Trap('invalid continuation') end;
  B1066:
    D.Words[D.Global(4)] := 2147483520;
    PC := 1069;
    D.Enter(12,D.Frame^);
    Exit;
  B1069:
    D.Words[D.Global(2)] := 10;
    PC := 1074;
    D.Invoke(D.Target(6),8);
    Exit;
  B1074:
    PC := 1077;
    D.Invoke(D.Target(3),1);
    Exit;
  B1077:
    D.ResultWord(100);
    PC := 1082;
    D.Invoke(D.Target(3),9);
    Exit;
  B1082:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1150); goto B1150 end else begin D.Step(1087); goto B1087 end;
  B1087:
    D.Words[D.Global(2)] := 0;
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Global(4);
    v3 := D.Pool()+17;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 1101;
    D.Invoke(D.Target(5),13);
    Exit;
  B1101:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1107); goto B1107 end;
  B1107:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1112:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+0)] := 10;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Global(3)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+4)] := 2147483520;
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    v8 := D.Words[D.Global(3)];
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Global(3)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1138;
    D.Invoke(D.Target(5),22);
    Exit;
  B1138:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(4)];
    D.ResultWord(v5);
    PC := 1146;
    D.Invoke(D.Target(5),14);
    Exit;
  B1146:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    begin D.Step(1074); goto B1074 end;
  B1150:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(1074); goto B1074 end else begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Global(2);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1074); goto B1074 end;
  end;
begin
  case PC of
    52..122: Routine1;
    124..431: Routine2;
    433..612: Routine3;
    614..764: Routine4;
    766..778: Routine5;
    781..793: Routine6;
    796..821: Routine7;
    824..824: Routine8;
    826..872: Routine9;
    879..879: Routine10;
    921..991: Routine11;
    992..1065: Routine12;
    1066..1155: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
