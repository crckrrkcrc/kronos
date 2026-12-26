unit ExAot566_pedMacro;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/pedMacro.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init566(var Image: TCodeModule);
procedure Run566(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init566(var Image: TCodeModule);
  const DataBytes: array[0..47] of Byte = (
    112,101,100,77,97,99,114,111,0,0,0,0,170,5,0,0,137,3,0,0,94,4,0,0,208,4,0,0,181,3,0,0,
    28,0,0,0,123,0,0,0,2,0,0,0,80,70,0,0);

  begin with Image do begin
    Name := 'pedMacro'; Path := Name+'.pas';
    Pool := 3; Procs := 7; Code := Procs;
    Multi := 1; Extra := 18000;
    Globals := 14; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 559;
    Imports[1].Target := 569;
    Imports[2].Target := 55;
    Imports[3].Target := 556;
  end end;

procedure Run566(var PC: Integer; const D: TDirectContext);
  procedure Routine5;
  label B28;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64: LongInt;
  begin
    case PC of
      28: goto B28;
    else D.Trap('invalid continuation') end;
  B28:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.ExternalWord(D.Target(4),3);
    v7 := D.ExternalWord(D.Target(4),2);
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v5) * (v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.ExternalWord(D.Target(4),4);
    v11 := D.ExternalWord(D.Target(4),5);
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.Words[D.Global(6)];
    v14 := D.Words[D.Global(4)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := LongInt(Int64(v12) * (v15));
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Global(5)];
    v19 := D.ExternalWord(D.Target(4),4);
    v20 := LongInt(Int64(v18) - (v19));
    v21 := D.Words[D.Global(6)];
    v22 := D.Words[D.Global(4)];
    v23 := LongInt(Int64(v21) - (v22));
    v24 := LongInt(Int64(v20) * (v23));
    v25 := D.ExternalWord(D.Target(4),3);
    v26 := D.ExternalWord(D.Target(4),2);
    v27 := LongInt(Int64(v25) - (v26));
    v28 := LongInt(Int64(v24) * (v27));
    v29 := D.ExternalWord(D.Target(4),2);
    v30 := D.Words[D.Check(D.Frame^+7)];
    v31 := LongInt(Int64(v29) * (v30));
    v32 := LongInt(Int64(v28) - (v31));
    v33 := D.Words[D.Global(4)];
    v34 := D.Words[D.Check(D.Frame^+6)];
    v35 := LongInt(Int64(v33) * (v34));
    v36 := LongInt(Int64(v32) + (v35));
    v37 := D.Words[D.Check(D.Frame^+6)];
    v38 := D.Words[D.Check(D.Frame^+7)];
    v39 := LongInt(Int64(v37) - (v38));
    if v39=0 then D.Trap('division by zero');
    v40 := KronosDivide(v36,v39,kdDiv);
    D.Words[D.Check(Int64(v17)+0)] := v40;
    v41 := D.Words[D.Check(D.Frame^+4)];
    v42 := D.Words[D.Global(4)];
    v43 := D.ExternalWord(D.Target(4),2);
    v44 := LongInt(Int64(v42) - (v43));
    v45 := D.Words[D.Global(7)];
    v46 := D.Words[D.Global(5)];
    v47 := LongInt(Int64(v45) - (v46));
    v48 := LongInt(Int64(v44) * (v47));
    v49 := D.ExternalWord(D.Target(4),5);
    v50 := D.ExternalWord(D.Target(4),4);
    v51 := LongInt(Int64(v49) - (v50));
    v52 := LongInt(Int64(v48) * (v51));
    v53 := D.ExternalWord(D.Target(4),4);
    v54 := D.Words[D.Check(D.Frame^+6)];
    v55 := LongInt(Int64(v53) * (v54));
    v56 := LongInt(Int64(v52) - (v55));
    v57 := D.Words[D.Global(5)];
    v58 := D.Words[D.Check(D.Frame^+7)];
    v59 := LongInt(Int64(v57) * (v58));
    v60 := LongInt(Int64(v56) + (v59));
    v61 := D.Words[D.Check(D.Frame^+7)];
    v62 := D.Words[D.Check(D.Frame^+6)];
    v63 := LongInt(Int64(v61) - (v62));
    if v63=0 then D.Trap('division by zero');
    v64 := KronosDivide(v60,v63,kdDiv);
    D.Words[D.Check(Int64(v41)+0)] := v64;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B123, B132, B134, B141, B144, B150, B152, B155, B196, B205, B219, B228, B235, B237, B239, B248, B255, B257, B259, B278, B288, B293, B302, B310, B318, B327, B336, B350, B359, B366, B368, B370, B379, B386, B388, B390, B409, B419, B424, B433, B441, B449, B458, B465, B467, B476, B483, B485, B487, B496, B503, B505, B514, B521, B523, B525, B566, B580, B585, B599, B605, B613, B622, B643, B657, B662, B676, B682, B690, B699, B720, B734, B739, B753, B759, B767, B776, B797, B811, B816, B830, B836, B844, B853, B886, B893, B898, B900;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      123: goto B123;
      132: goto B132;
      134: goto B134;
      141: goto B141;
      144: goto B144;
      150: goto B150;
      152: goto B152;
      155: goto B155;
      196: goto B196;
      205: goto B205;
      219: goto B219;
      228: goto B228;
      235: goto B235;
      237: goto B237;
      239: goto B239;
      248: goto B248;
      255: goto B255;
      257: goto B257;
      259: goto B259;
      278: goto B278;
      288: goto B288;
      293: goto B293;
      302: goto B302;
      310: goto B310;
      318: goto B318;
      327: goto B327;
      336: goto B336;
      350: goto B350;
      359: goto B359;
      366: goto B366;
      368: goto B368;
      370: goto B370;
      379: goto B379;
      386: goto B386;
      388: goto B388;
      390: goto B390;
      409: goto B409;
      419: goto B419;
      424: goto B424;
      433: goto B433;
      441: goto B441;
      449: goto B449;
      458: goto B458;
      465: goto B465;
      467: goto B467;
      476: goto B476;
      483: goto B483;
      485: goto B485;
      487: goto B487;
      496: goto B496;
      503: goto B503;
      505: goto B505;
      514: goto B514;
      521: goto B521;
      523: goto B523;
      525: goto B525;
      566: goto B566;
      580: goto B580;
      585: goto B585;
      599: goto B599;
      605: goto B605;
      613: goto B613;
      622: goto B622;
      643: goto B643;
      657: goto B657;
      662: goto B662;
      676: goto B676;
      682: goto B682;
      690: goto B690;
      699: goto B699;
      720: goto B720;
      734: goto B734;
      739: goto B739;
      753: goto B753;
      759: goto B759;
      767: goto B767;
      776: goto B776;
      797: goto B797;
      811: goto B811;
      816: goto B816;
      830: goto B830;
      836: goto B836;
      844: goto B844;
      853: goto B853;
      886: goto B886;
      893: goto B893;
      898: goto B898;
      900: goto B900;
    else D.Trap('invalid continuation') end;
  B123:
    D.Reserve(3);
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 > 1999);
    if v2=0 then begin D.Step(134); goto B134 end else begin D.Step(132); goto B132 end;
  B132:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B134:
    v1 := D.ExternalWord(D.Target(4),13);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(144); goto B144 end else begin D.Step(141); goto B141 end;
  B141:
    D.Trap('TRAP 72');
    Exit;
  B144:
    v1 := D.ExternalWord(D.Target(4),13);
    D.ResultWord(v1);
    PC := 150;
    D.Invoke(D.Target(1),1);
    Exit;
  B150:
    v1 := D.Argument();
    if v1=0 then begin D.Step(155); goto B155 end else begin D.Step(152); goto B152 end;
  B152:
    D.Trap('TRAP 72');
    Exit;
  B155:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>1999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(4),8);
    D.Words[D.Check(Int64(v3)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.ExternalWord(D.Target(4),6);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(4),7);
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.ExternalWord(D.Target(4),13);
    D.Words[D.Check(Int64(v9)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v11)+7)] := v12;
    v13 := D.ExternalWord(D.Target(4),2);
    v14 := D.ExternalWord(D.Target(4),3);
    v15 := Ord(v13 = v14);
    if v15=0 then begin D.Step(318); goto B318 end else begin D.Step(196); goto B196 end;
  B196:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(219); goto B219 end else begin D.Step(205); goto B205 end;
  B205:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(4),5);
    D.Words[D.ExternalAddress(D.Target(4),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(4),5)] := v3;
    begin D.Step(219); goto B219 end;
  B219:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(235); goto B235 end end else begin D.Step(228); goto B228 end;
  B228:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Argument();
    if v1=0 then begin D.Step(239); goto B239 end else begin D.Step(237); goto B237 end;
  B237:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B239:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.ExternalWord(D.Target(3),3);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(255); goto B255 end end else begin D.Step(248); goto B248 end;
  B248:
    v1 := D.ExternalWord(D.Target(4),4);
    v2 := D.ExternalWord(D.Target(3),5);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(255); goto B255 end;
  B255:
    v1 := D.Argument();
    if v1=0 then begin D.Step(259); goto B259 end else begin D.Step(257); goto B257 end;
  B257:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B259:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.ExternalWord(D.Target(4),4);
    v6 := D.ExternalWord(D.Target(3),3);
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(288); goto B288 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := 0;
    begin D.Step(293); goto B293 end;
  B288:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(293); goto B293 end;
  B293:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.ExternalWord(D.Target(3),5);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(310); goto B310 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(853); goto B853 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(853); goto B853 end;
  B318:
    v1 := D.ExternalWord(D.Target(4),4);
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(449); goto B449 end else begin D.Step(327); goto B327 end;
  B327:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(350); goto B350 end else begin D.Step(336); goto B336 end;
  B336:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(4),3);
    D.Words[D.ExternalAddress(D.Target(4),2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(4),3)] := v3;
    begin D.Step(350); goto B350 end;
  B350:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(366); goto B366 end end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Argument();
    if v1=0 then begin D.Step(370); goto B370 end else begin D.Step(368); goto B368 end;
  B368:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B370:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(386); goto B386 end end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Argument();
    if v1=0 then begin D.Step(390); goto B390 end else begin D.Step(388); goto B388 end;
  B388:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B390:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := D.ExternalWord(D.Target(3),2);
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(419); goto B419 end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := 0;
    begin D.Step(424); goto B424 end;
  B419:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(424); goto B424 end;
  B424:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(441); goto B441 end else begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(853); goto B853 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(853); goto B853 end;
  B449:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(465); goto B465 end end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(465); goto B465 end;
  B465:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(483); goto B483 end end else begin D.Step(467); goto B467 end;
  B467:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(487); goto B487 end else begin D.Step(476); goto B476 end;
  B476:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Argument();
    if v1=0 then begin D.Step(487); goto B487 end else begin D.Step(485); goto B485 end;
  B485:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B487:
    v1 := D.ExternalWord(D.Target(4),4);
    v2 := D.ExternalWord(D.Target(3),3);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(503); goto B503 end end else begin D.Step(496); goto B496 end;
  B496:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.ExternalWord(D.Target(3),3);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(521); goto B521 end end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.ExternalWord(D.Target(4),4);
    v2 := D.ExternalWord(D.Target(3),5);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(525); goto B525 end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.ExternalWord(D.Target(3),5);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Argument();
    if v1=0 then begin D.Step(525); goto B525 end else begin D.Step(523); goto B523 end;
  B523:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Global(4)] := v9;
    v10 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Global(5)] := v10;
    v11 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Global(6)] := v11;
    v12 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Global(7)] := v12;
    v13 := D.Check(D.Frame^+4);
    v14 := D.Check(D.Frame^+5);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 566;
    D.Enter(5,D.Frame^);
    Exit;
  B566:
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
    PC := 580;
    D.Invoke(D.Target(3),4);
    Exit;
  B580:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(622); goto B622 end else begin D.Step(585); goto B585 end;
  B585:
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
    PC := 599;
    D.Invoke(D.Target(3),4);
    Exit;
  B599:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(613); goto B613 end else begin D.Step(605); goto B605 end;
  B605:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(622); goto B622 end;
  B613:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(622); goto B622 end;
  B622:
    v1 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Global(5)] := v2;
    v3 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Global(6)] := v3;
    v4 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Global(7)] := v4;
    v5 := D.Check(D.Frame^+4);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 643;
    D.Enter(5,D.Frame^);
    Exit;
  B643:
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
    PC := 657;
    D.Invoke(D.Target(3),4);
    Exit;
  B657:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(699); goto B699 end else begin D.Step(662); goto B662 end;
  B662:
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
    PC := 676;
    D.Invoke(D.Target(3),4);
    Exit;
  B676:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(690); goto B690 end else begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(699); goto B699 end;
  B690:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(699); goto B699 end;
  B699:
    v1 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Global(5)] := v2;
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Global(6)] := v3;
    v4 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Global(7)] := v4;
    v5 := D.Check(D.Frame^+4);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 720;
    D.Enter(5,D.Frame^);
    Exit;
  B720:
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
    PC := 734;
    D.Invoke(D.Target(3),4);
    Exit;
  B734:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(776); goto B776 end else begin D.Step(739); goto B739 end;
  B739:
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
    PC := 753;
    D.Invoke(D.Target(3),4);
    Exit;
  B753:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(767); goto B767 end else begin D.Step(759); goto B759 end;
  B759:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(776); goto B776 end;
  B767:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(776); goto B776 end;
  B776:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Global(5)] := v2;
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Global(6)] := v3;
    v4 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Global(7)] := v4;
    v5 := D.Check(D.Frame^+4);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 797;
    D.Enter(5,D.Frame^);
    Exit;
  B797:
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
    PC := 811;
    D.Invoke(D.Target(3),4);
    Exit;
  B811:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(853); goto B853 end else begin D.Step(816); goto B816 end;
  B816:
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
    PC := 830;
    D.Invoke(D.Target(3),4);
    Exit;
  B830:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(844); goto B844 end else begin D.Step(836); goto B836 end;
  B836:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(853); goto B853 end;
  B844:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(3),2);
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.ExternalWord(D.Target(3),2);
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.ExternalWord(D.Target(3),3);
    Dec(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (3));
    v11 := D.ExternalWord(D.Target(3),3);
    Dec(D.Words[D.Check(v10)],v11);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := Ord(v13 = v15);
    if v16=0 then begin D.Step(900); goto B900 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(900); goto B900 end else begin D.Step(893); goto B893 end;
  B893:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(900); goto B900 end else begin D.Step(898); goto B898 end;
  B898:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B900:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B905, B913, B914, B919, B922, B924, B925, B948;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      905: goto B905;
      913: goto B913;
      914: goto B914;
      919: goto B919;
      922: goto B922;
      924: goto B924;
      925: goto B925;
      948: goto B948;
    else D.Trap('invalid continuation') end;
  B905:
    D.SaveValues();
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(914); goto B914 end else begin D.Step(913); goto B913 end;
  B913:
    D.ReturnFrame();
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(922); goto B922 end end else begin D.Step(919); goto B919 end;
  B919:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Argument();
    if v1=0 then begin D.Step(925); goto B925 end else begin D.Step(924); goto B924 end;
  B924:
    D.ReturnFrame();
    Exit;
  B925:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(3),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(3),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(3),5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Token(0,6);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 948;
    D.Invoke(D.Target(3),11);
    Exit;
  B948:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B949, B952, B959, B960, B965, B968, B970, B971, B994, B1005, B1020, B1045, B1052, B1057, B1059, B1083, B1089, B1095, B1104, B1113, B1117;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      949: goto B949;
      952: goto B952;
      959: goto B959;
      960: goto B960;
      965: goto B965;
      968: goto B968;
      970: goto B970;
      971: goto B971;
      994: goto B994;
      1005: goto B1005;
      1020: goto B1020;
      1045: goto B1045;
      1052: goto B1052;
      1057: goto B1057;
      1059: goto B1059;
      1083: goto B1083;
      1089: goto B1089;
      1095: goto B1095;
      1104: goto B1104;
      1113: goto B1113;
      1117: goto B1117;
    else D.Trap('invalid continuation') end;
  B949:
    D.SaveValues();
    D.Reserve(4);
    begin D.Step(952); goto B952 end;
  B952:
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(960); goto B960 end else begin D.Step(959); goto B959 end;
  B959:
    D.ReturnFrame();
    Exit;
  B960:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(968); goto B968 end end else begin D.Step(965); goto B965 end;
  B965:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(968); goto B968 end;
  B968:
    v1 := D.Argument();
    if v1=0 then begin D.Step(971); goto B971 end else begin D.Step(970); goto B970 end;
  B970:
    D.ReturnFrame();
    Exit;
  B971:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(3),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(3),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(3),5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Token(0,6);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 994;
    D.Invoke(D.Target(3),11);
    Exit;
  B994:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1113); goto B1113 end else begin D.Step(1005); goto B1005 end;
  B1005:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>1999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(1045); goto B1045 end else begin D.Step(1020); goto B1020 end;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(3),2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.ExternalAddress(D.Target(3),4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.ExternalAddress(D.Target(3),5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.ResultWord(v10);
    PC := 1045;
    D.Invoke(D.Target(3),9);
    Exit;
  B1045:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1057); goto B1057 end end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(3),2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.ExternalAddress(D.Target(3),4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.ExternalAddress(D.Target(3),5)] := v8;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 7;
    begin D.Step(1083); goto B1083 end;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(1095); goto B1095 end else begin D.Step(1089); goto B1089 end;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1095;
    D.Invoke(D.Target(3),7);
    Exit;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1083); goto B1083 end else begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1005); goto B1005 end else begin D.Step(1113); goto B1113 end;
  B1113:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(952); goto B952 end else begin D.Step(1117); goto B1117 end;
  B1117:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1118, B1134, B1178, B1185, B1196, B1199, B1205, B1209, B1211, B1221, B1222, B1231;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      1118: goto B1118;
      1134: goto B1134;
      1178: goto B1178;
      1185: goto B1185;
      1196: goto B1196;
      1199: goto B1199;
      1205: goto B1205;
      1209: goto B1209;
      1211: goto B1211;
      1221: goto B1221;
      1222: goto B1222;
      1231: goto B1231;
    else D.Trap('invalid continuation') end;
  B1118:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1231); goto B1231 end else begin D.Step(1134); goto B1134 end;
  B1134:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.ExternalAddress(D.Target(3),2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.ExternalAddress(D.Target(3),4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v12) + (v14));
    D.Words[D.ExternalAddress(D.Target(3),3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v16) + (v18));
    D.Words[D.ExternalAddress(D.Target(3),5)] := v19;
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := Ord(v21 = v23);
    if v24=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1196;
    D.Invoke(D.Target(3),8);
    Exit;
  B1196:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1222); goto B1222 end;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(1209); goto B1209 end else begin D.Step(1205); goto B1205 end;
  B1205:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1211); goto B1211 end;
  B1209:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1221;
    D.Invoke(D.Target(3),6);
    Exit;
  B1221:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1222); goto B1222 end;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1134); goto B1134 end else begin D.Step(1231); goto B1231 end;
  B1231:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1232, B1248, B1267, B1269, B1274, B1287, B1300, B1306, B1312, B1348, B1350, B1390, B1397, B1408, B1411, B1421, B1422, B1425, B1434, B1443, B1448, B1449;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1232: goto B1232;
      1248: goto B1248;
      1267: goto B1267;
      1269: goto B1269;
      1274: goto B1274;
      1287: goto B1287;
      1300: goto B1300;
      1306: goto B1306;
      1312: goto B1312;
      1348: goto B1348;
      1350: goto B1350;
      1390: goto B1390;
      1397: goto B1397;
      1408: goto B1408;
      1411: goto B1411;
      1421: goto B1421;
      1422: goto B1422;
      1425: goto B1425;
      1434: goto B1434;
      1443: goto B1443;
      1448: goto B1448;
      1449: goto B1449;
    else D.Trap('invalid continuation') end;
  B1232:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1248); goto B1248 end;
  B1248:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1267); goto B1267 end;
  B1267:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1269); goto B1269 end;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1449); goto B1449 end else begin D.Step(1274); goto B1274 end;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1443); goto B1443 end else begin D.Step(1287); goto B1287 end;
  B1287:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    D.Words[D.Check(D.Frame^+13)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 1;
    begin D.Step(1300); goto B1300 end;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1306); goto B1306 end;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.ExternalAddress(D.Target(3),2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.ExternalAddress(D.Target(3),4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.ExternalAddress(D.Target(3),3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := LongInt(Int64(v13) + (v15));
    D.Words[D.ExternalAddress(D.Target(3),5)] := v16;
    v17 := D.Words[D.Check(D.Frame^+13)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Global(8)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 1348;
    D.Invoke(D.Target(3),14);
    Exit;
  B1348:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(3),7);
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.ExternalAddress(D.Target(3),2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.ExternalAddress(D.Target(3),4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v11) + (v13));
    D.Words[D.ExternalAddress(D.Target(3),3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.ExternalAddress(D.Target(3),5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+13)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+13)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := Ord(v20 = v22);
    if v23=0 then begin D.Step(1411); goto B1411 end else begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1411); goto B1411 end else begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1408;
    D.Invoke(D.Target(3),8);
    Exit;
  B1408:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1422); goto B1422 end;
  B1411:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1421;
    D.Invoke(D.Target(3),6);
    Exit;
  B1421:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1425); goto B1425 end;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1300); goto B1300 end else begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1287); goto B1287 end else begin D.Step(1443); goto B1443 end;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1269); goto B1269 end else begin D.Step(1448); goto B1448 end;
  B1448:
    D.ReturnFrame();
    Exit;
  B1449:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1450, B1458;
  var v1: LongInt;
  begin
    case PC of
      1450: goto B1450;
      1458: goto B1458;
    else D.Trap('invalid continuation') end;
  B1450:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(3)] := 0;
    D.ResultWord(0);
    PC := 1458;
    D.Invoke(D.Target(1),14);
    Exit;
  B1458:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..28: Routine5;
    123..900: Routine6;
    905..948: Routine1;
    949..1117: Routine4;
    1118..1231: Routine2;
    1232..1449: Routine3;
    1450..1458: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
