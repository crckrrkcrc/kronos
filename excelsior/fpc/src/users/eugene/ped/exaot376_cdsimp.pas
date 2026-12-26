unit ExAot376_cdsImp;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/cdsImp.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init376(var Image: TCodeModule);
procedure Run376(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init376(var Image: TCodeModule);
  const DataBytes: array[0..99] of Byte = (
    99,100,115,73,109,112,0,0,115,105,103,110,97,108,32,37,115,92,110,0,69,112,105,110,32,37,100,92,110,0,0,0,
    98,114,105,108,32,37,100,32,37,100,32,45,45,45,32,37,100,32,37,100,32,105,100,101,110,116,32,37,100,92,110,0,
    229,7,0,0,76,0,0,0,28,0,0,0,157,5,0,0,179,0,0,0,238,0,0,0,97,1,0,0,4,0,0,0,
    44,1,0,0);

  begin with Image do begin
    Name := 'cdsImp'; Path := Name+'.pas';
    Pool := 16; Procs := 7; Code := Procs;
    Multi := 1; Extra := 300;
    Globals := 15; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 384;
    Imports[1].Target := 55;
    Imports[2].Target := 389;
    Imports[3].Target := 7;
    Imports[4].Target := 0;
    Imports[5].Target := 375;
    Imports[6].Target := 387;
    Imports[7].Target := 380;
  end end;

procedure Run376(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B28;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      28: goto B28;
    else D.Trap('invalid continuation') end;
  B28:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := -(v9);
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v11) * (v12));
    v14 := LongInt(Int64(v10) - (v13));
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(Int64(v15) * (v16));
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v18) * (v19));
    v21 := LongInt(Int64(v17) + (v20));
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := LongInt(Int64(v21) + (v22));
    v24 := RealBits(v23);
    v25 := RealBits(RealValue(v24) * RealValue(v24));
    v26 := D.Words[D.Check(D.Frame^+9)];
    v27 := LongInt(Int64(v26) * (v26));
    v28 := D.Words[D.Check(D.Frame^+10)];
    v29 := LongInt(Int64(v28) * (v28));
    v30 := LongInt(Int64(v27) + (v29));
    v31 := RealBits(v30);
    if RealValue(v31)=0 then D.Trap('real division by zero');
    v32 := RealBits(RealValue(v25) / RealValue(v31));
    v33 := Trunc(RealValue(v32));
    D.ResultWord(v33);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B76;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70: LongInt;
  begin
    case PC of
      76: goto B76;
    else D.Trap('invalid continuation') end;
  B76:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := -(v9);
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v11) * (v12));
    v14 := LongInt(Int64(v10) - (v13));
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v15) * (v15));
    v17 := RealBits(v16);
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := RealBits(v18);
    v20 := RealBits(RealValue(v17) * RealValue(v19));
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := LongInt(Int64(v21) * (v22));
    v24 := RealBits(v23);
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := RealBits(v25);
    v27 := RealBits(RealValue(v24) * RealValue(v26));
    v28 := RealBits(RealValue(v20) - RealValue(v27));
    v29 := D.Words[D.Check(D.Frame^+11)];
    v30 := RealBits(v29);
    v31 := D.Words[D.Check(D.Frame^+9)];
    v32 := RealBits(v31);
    v33 := RealBits(RealValue(v30) * RealValue(v32));
    v34 := RealBits(RealValue(v28) - RealValue(v33));
    v35 := D.Words[D.Check(D.Frame^+9)];
    v36 := LongInt(Int64(v35) * (v35));
    v37 := D.Words[D.Check(D.Frame^+10)];
    v38 := LongInt(Int64(v37) * (v37));
    v39 := LongInt(Int64(v36) + (v38));
    v40 := RealBits(v39);
    if RealValue(v40)=0 then D.Trap('real division by zero');
    v41 := RealBits(RealValue(v34) / RealValue(v40));
    v42 := Trunc(RealValue(v41));
    D.Words[D.Global(2)] := v42;
    v43 := D.Words[D.Check(D.Frame^+9)];
    v44 := LongInt(Int64(v43) * (v43));
    v45 := RealBits(v44);
    v46 := D.Words[D.Check(D.Frame^+4)];
    v47 := RealBits(v46);
    v48 := RealBits(RealValue(v45) * RealValue(v47));
    v49 := D.Words[D.Check(D.Frame^+9)];
    v50 := D.Words[D.Check(D.Frame^+10)];
    v51 := LongInt(Int64(v49) * (v50));
    v52 := RealBits(v51);
    v53 := D.Words[D.Check(D.Frame^+5)];
    v54 := RealBits(v53);
    v55 := RealBits(RealValue(v52) * RealValue(v54));
    v56 := RealBits(RealValue(v48) - RealValue(v55));
    v57 := D.Words[D.Check(D.Frame^+11)];
    v58 := RealBits(v57);
    v59 := D.Words[D.Check(D.Frame^+10)];
    v60 := RealBits(v59);
    v61 := RealBits(RealValue(v58) * RealValue(v60));
    v62 := RealBits(RealValue(v56) - RealValue(v61));
    v63 := D.Words[D.Check(D.Frame^+9)];
    v64 := LongInt(Int64(v63) * (v63));
    v65 := D.Words[D.Check(D.Frame^+10)];
    v66 := LongInt(Int64(v65) * (v65));
    v67 := LongInt(Int64(v64) + (v66));
    v68 := RealBits(v67);
    if RealValue(v68)=0 then D.Trap('real division by zero');
    v69 := RealBits(RealValue(v62) / RealValue(v68));
    v70 := Trunc(RealValue(v69));
    D.Words[D.Global(3)] := v70;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B179, B189, B198, B228, B237;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      179: goto B179;
      189: goto B189;
      198: goto B198;
      228: goto B228;
      237: goto B237;
    else D.Trap('invalid continuation') end;
  B179:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 31;
    begin D.Step(189); goto B189 end;
  B189:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(6),8);
    v4 := v2 and (v3);
    v5 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v4) shr (v1 and 31)));
    if v5=0 then begin D.Step(228); goto B228 end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Global(5)];
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*3);
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Global(5)];
    if (v10<0) or (v10>99) then D.Trap('range');
    v11 := D.Check(Int64(v9)+Int64(v10)*3);
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+2)] := v12;
    v13 := D.Global(5);
    Inc(D.Words[D.Check(v13)],1);
    begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(189); goto B189 end else begin D.Step(237); goto B237 end;
  B237:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B238, B246, B249, B252, B255, B266, B284, B288, B298, B306, B318, B326, B332, B337, B343, B352;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      238: goto B238;
      246: goto B246;
      249: goto B249;
      252: goto B252;
      255: goto B255;
      266: goto B266;
      284: goto B284;
      288: goto B288;
      298: goto B298;
      306: goto B306;
      318: goto B318;
      326: goto B326;
      332: goto B332;
      337: goto B337;
      343: goto B343;
      352: goto B352;
    else D.Trap('invalid continuation') end;
  B238:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(249); goto B249 end end else begin D.Step(246); goto B246 end;
  B246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(255); goto B255 end else begin D.Step(252); goto B252 end;
  B252:
    D.Trap('TRAP 72');
    Exit;
  B255:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(352); goto B352 end else begin D.Step(266); goto B266 end;
  B266:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 284;
    D.Enter(2,D.Frame^);
    Exit;
  B284:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(306); goto B306 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 298;
    D.Enter(1,D.Frame^);
    Exit;
  B298:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 318;
    D.Invoke(D.Target(8),3);
    Exit;
  B318:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(332); goto B332 end else begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(343); goto B343 end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(266); goto B266 end else begin D.Step(352); goto B352 end;
  B352:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B353, B394, B401, B410, B418, B521, B522, B524, B528, B533, B547, B565, B575, B581, B599, B607, B611, B614, B620, B626, B644, B652, B656, B659, B665, B669, B671, B676, B684, B686, B690, B696, B700, B703, B708, B716, B719, B723, B726, B729, B730, B732, B737, B742, B760, B782, B792, B798, B812, B820, B828, B831, B837, B843, B857, B865, B873, B876, B882, B890, B892, B897, B901, B903, B911, B917, B925, B928, B933, B937, B940, B948, B951, B954, B955, B957, B961, B975, B983, B991, B994, B997, B998, B1000, B1005, B1019, B1027, B1035, B1038, B1041, B1042, B1044, B1049, B1067, B1075, B1079;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61: LongInt;
  begin
    case PC of
      353: goto B353;
      394: goto B394;
      401: goto B401;
      410: goto B410;
      418: goto B418;
      521: goto B521;
      522: goto B522;
      524: goto B524;
      528: goto B528;
      533: goto B533;
      547: goto B547;
      565: goto B565;
      575: goto B575;
      581: goto B581;
      599: goto B599;
      607: goto B607;
      611: goto B611;
      614: goto B614;
      620: goto B620;
      626: goto B626;
      644: goto B644;
      652: goto B652;
      656: goto B656;
      659: goto B659;
      665: goto B665;
      669: goto B669;
      671: goto B671;
      676: goto B676;
      684: goto B684;
      686: goto B686;
      690: goto B690;
      696: goto B696;
      700: goto B700;
      703: goto B703;
      708: goto B708;
      716: goto B716;
      719: goto B719;
      723: goto B723;
      726: goto B726;
      729: goto B729;
      730: goto B730;
      732: goto B732;
      737: goto B737;
      742: goto B742;
      760: goto B760;
      782: goto B782;
      792: goto B792;
      798: goto B798;
      812: goto B812;
      820: goto B820;
      828: goto B828;
      831: goto B831;
      837: goto B837;
      843: goto B843;
      857: goto B857;
      865: goto B865;
      873: goto B873;
      876: goto B876;
      882: goto B882;
      890: goto B890;
      892: goto B892;
      897: goto B897;
      901: goto B901;
      903: goto B903;
      911: goto B911;
      917: goto B917;
      925: goto B925;
      928: goto B928;
      933: goto B933;
      937: goto B937;
      940: goto B940;
      948: goto B948;
      951: goto B951;
      954: goto B954;
      955: goto B955;
      957: goto B957;
      961: goto B961;
      975: goto B975;
      983: goto B983;
      991: goto B991;
      994: goto B994;
      997: goto B997;
      998: goto B998;
      1000: goto B1000;
      1005: goto B1005;
      1019: goto B1019;
      1027: goto B1027;
      1035: goto B1035;
      1038: goto B1038;
      1041: goto B1041;
      1042: goto B1042;
      1044: goto B1044;
      1049: goto B1049;
      1067: goto B1067;
      1075: goto B1075;
      1079: goto B1079;
    else D.Trap('invalid continuation') end;
  B353:
    D.Reserve(19);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.ExternalWord(D.Target(6),5);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.ExternalWord(D.Target(6),6);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Check(D.Frame^+10)] := v7;
    D.Words[D.Global(5)] := 0;
    v8 := D.ExternalWord(D.Target(6),11);
    D.Words[D.Check(D.Frame^+22)] := v8;
    v9 := D.ExternalWord(D.Target(6),12);
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 394;
    D.Invoke(D.Target(6),1);
    Exit;
  B394:
    v1 := D.ExternalWord(D.Target(6),10);
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 1436; Exit end else begin D.Step(401); goto B401 end;
  B401:
    v1 := D.ExternalWord(D.Target(6),11);
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin PC := 1430; Exit end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(6),8);
    v3 := v1 and (v2);
    if v3=0 then begin PC := 1430; Exit end else begin D.Step(418); goto B418 end;
  B418:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) * (v3));
    D.Words[D.Check(D.Frame^+19)] := v4;
    v5 := D.ExternalWord(D.Target(6),3);
    v6 := D.ExternalWord(D.Target(6),2);
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.ExternalWord(D.Target(6),5);
    v9 := D.ExternalWord(D.Target(6),4);
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+14)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v11) - (v12));
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v14) - (v15));
    D.Words[D.Check(D.Frame^+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.ExternalWord(D.Target(6),4);
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := LongInt(Int64(v18) - (v19));
    v21 := LongInt(Int64(v17) * (v20));
    v22 := D.Words[D.Check(D.Frame^+12)];
    v23 := D.ExternalWord(D.Target(6),2);
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := LongInt(Int64(v23) - (v24));
    v26 := LongInt(Int64(v22) * (v25));
    v27 := LongInt(Int64(v21) - (v26));
    D.Words[D.Check(D.Frame^+15)] := v27;
    v28 := D.Words[D.Check(D.Frame^+11)];
    v29 := D.ExternalWord(D.Target(6),5);
    v30 := D.Words[D.Check(D.Frame^+6)];
    v31 := LongInt(Int64(v29) - (v30));
    v32 := LongInt(Int64(v28) * (v31));
    v33 := D.Words[D.Check(D.Frame^+12)];
    v34 := D.ExternalWord(D.Target(6),3);
    v35 := D.Words[D.Check(D.Frame^+5)];
    v36 := LongInt(Int64(v34) - (v35));
    v37 := LongInt(Int64(v33) * (v36));
    v38 := LongInt(Int64(v32) - (v37));
    D.Words[D.Check(D.Frame^+16)] := v38;
    v39 := D.Words[D.Check(D.Frame^+13)];
    v40 := D.Words[D.Check(D.Frame^+6)];
    v41 := D.ExternalWord(D.Target(6),4);
    v42 := LongInt(Int64(v40) - (v41));
    v43 := LongInt(Int64(v39) * (v42));
    v44 := D.Words[D.Check(D.Frame^+14)];
    v45 := D.Words[D.Check(D.Frame^+5)];
    v46 := D.ExternalWord(D.Target(6),2);
    v47 := LongInt(Int64(v45) - (v46));
    v48 := LongInt(Int64(v44) * (v47));
    v49 := LongInt(Int64(v43) - (v48));
    D.Words[D.Check(D.Frame^+17)] := v49;
    v50 := D.Words[D.Check(D.Frame^+13)];
    v51 := D.Words[D.Check(D.Frame^+8)];
    v52 := D.ExternalWord(D.Target(6),4);
    v53 := LongInt(Int64(v51) - (v52));
    v54 := LongInt(Int64(v50) * (v53));
    v55 := D.Words[D.Check(D.Frame^+14)];
    v56 := D.Words[D.Check(D.Frame^+7)];
    v57 := D.ExternalWord(D.Target(6),2);
    v58 := LongInt(Int64(v56) - (v57));
    v59 := LongInt(Int64(v55) * (v58));
    v60 := LongInt(Int64(v54) - (v59));
    D.Words[D.Check(D.Frame^+18)] := v60;
    v61 := D.Words[D.Check(D.Frame^+11)];
    if v61<>0 then begin D.ResultWord(1); begin D.Step(522); goto B522 end end else begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    begin D.Step(522); goto B522 end;
  B522:
    v1 := D.Argument();
    if v1=0 then begin D.Step(726); goto B726 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(726); goto B726 end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(726); goto B726 end else begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.ExternalWord(D.Target(6),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 547;
    D.Invoke(D.Target(8),3);
    Exit;
  B547:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.ExternalWord(D.Target(6),3);
    v7 := D.ExternalWord(D.Target(6),5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 565;
    D.Invoke(D.Target(8),3);
    Exit;
  B565:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(614); goto B614 end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(614); goto B614 end else begin D.Step(581); goto B581 end;
  B581:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.ExternalWord(D.Target(6),3);
    v4 := D.ExternalWord(D.Target(6),5);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 599;
    D.Invoke(D.Target(8),13);
    Exit;
  B599:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1430; Exit end else begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 611;
    D.Enter(4,D.Frame^);
    Exit;
  B611:
    begin PC := 1430; Exit end;
  B614:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(659); goto B659 end else begin D.Step(620); goto B620 end;
  B620:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(659); goto B659 end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.ExternalWord(D.Target(6),3);
    v4 := D.ExternalWord(D.Target(6),5);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 644;
    D.Invoke(D.Target(8),13);
    Exit;
  B644:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1430; Exit end else begin D.Step(652); goto B652 end;
  B652:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 656;
    D.Enter(4,D.Frame^);
    Exit;
  B656:
    begin PC := 1430; Exit end;
  B659:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(671); goto B671 end else begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 669;
    D.Enter(4,D.Frame^);
    Exit;
  B669:
    begin D.Step(690); goto B690 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(686); goto B686 end else begin D.Step(676); goto B676 end;
  B676:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 684;
    D.Enter(4,D.Frame^);
    Exit;
  B684:
    begin D.Step(690); goto B690 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 690;
    D.Enter(4,D.Frame^);
    Exit;
  B690:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(703); goto B703 end else begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 700;
    D.Enter(4,D.Frame^);
    Exit;
  B700:
    begin PC := 1430; Exit end;
  B703:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(719); goto B719 end else begin D.Step(708); goto B708 end;
  B708:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 716;
    D.Enter(4,D.Frame^);
    Exit;
  B716:
    begin PC := 1430; Exit end;
  B719:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 723;
    D.Enter(4,D.Frame^);
    Exit;
  B723:
    begin PC := 1430; Exit end;
  B726:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(730); goto B730 end end else begin D.Step(729); goto B729 end;
  B729:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    begin D.Step(730); goto B730 end;
  B730:
    v1 := D.Argument();
    if v1=0 then begin D.Step(951); goto B951 end else begin D.Step(732); goto B732 end;
  B732:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(951); goto B951 end else begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(951); goto B951 end else begin D.Step(742); goto B742 end;
  B742:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.ExternalWord(D.Target(6),3);
    v4 := D.ExternalWord(D.Target(6),5);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 760;
    D.Invoke(D.Target(8),3);
    Exit;
  B760:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.ExternalWord(D.Target(6),2);
    D.Store(v2);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := D.ExternalWord(D.Target(6),3);
    v5 := D.ExternalWord(D.Target(6),5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 782;
    D.Invoke(D.Target(8),3);
    Exit;
  B782:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(831); goto B831 end else begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(831); goto B831 end else begin D.Step(798); goto B798 end;
  B798:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.ExternalWord(D.Target(6),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 812;
    D.Invoke(D.Target(8),13);
    Exit;
  B812:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1430; Exit end else begin D.Step(820); goto B820 end;
  B820:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 828;
    D.Enter(4,D.Frame^);
    Exit;
  B828:
    begin PC := 1430; Exit end;
  B831:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(876); goto B876 end else begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(876); goto B876 end else begin D.Step(843); goto B843 end;
  B843:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(6),3);
    v6 := D.ExternalWord(D.Target(6),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 857;
    D.Invoke(D.Target(8),13);
    Exit;
  B857:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1430; Exit end else begin D.Step(865); goto B865 end;
  B865:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 873;
    D.Enter(4,D.Frame^);
    Exit;
  B873:
    begin PC := 1430; Exit end;
  B876:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(892); goto B892 end else begin D.Step(882); goto B882 end;
  B882:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 890;
    D.Enter(4,D.Frame^);
    Exit;
  B890:
    begin D.Step(911); goto B911 end;
  B892:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(903); goto B903 end else begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 901;
    D.Enter(4,D.Frame^);
    Exit;
  B901:
    begin D.Step(911); goto B911 end;
  B903:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 911;
    D.Enter(4,D.Frame^);
    Exit;
  B911:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(928); goto B928 end else begin D.Step(917); goto B917 end;
  B917:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 925;
    D.Enter(4,D.Frame^);
    Exit;
  B925:
    begin PC := 1430; Exit end;
  B928:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(940); goto B940 end else begin D.Step(933); goto B933 end;
  B933:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 937;
    D.Enter(4,D.Frame^);
    Exit;
  B937:
    begin PC := 1430; Exit end;
  B940:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 948;
    D.Enter(4,D.Frame^);
    Exit;
  B948:
    begin PC := 1430; Exit end;
  B951:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(955); goto B955 end end else begin D.Step(954); goto B954 end;
  B954:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Argument();
    if v1=0 then begin D.Step(994); goto B994 end else begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(994); goto B994 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.ExternalWord(D.Target(6),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 975;
    D.Invoke(D.Target(8),13);
    Exit;
  B975:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1430; Exit end else begin D.Step(983); goto B983 end;
  B983:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 991;
    D.Enter(4,D.Frame^);
    Exit;
  B991:
    begin PC := 1430; Exit end;
  B994:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(998); goto B998 end end else begin D.Step(997); goto B997 end;
  B997:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    begin D.Step(998); goto B998 end;
  B998:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1038); goto B1038 end else begin D.Step(1000); goto B1000 end;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1038); goto B1038 end else begin D.Step(1005); goto B1005 end;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(6),3);
    v6 := D.ExternalWord(D.Target(6),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1019;
    D.Invoke(D.Target(8),13);
    Exit;
  B1019:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1430; Exit end else begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1035;
    D.Enter(4,D.Frame^);
    Exit;
  B1035:
    begin PC := 1430; Exit end;
  B1038:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1042); goto B1042 end end else begin D.Step(1041); goto B1041 end;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Argument();
    if v1=0 then begin PC := 1082; Exit end else begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 1082; Exit end else begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.ExternalWord(D.Target(6),3);
    v4 := D.ExternalWord(D.Target(6),5);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1067;
    D.Invoke(D.Target(8),13);
    Exit;
  B1067:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1430; Exit end else begin D.Step(1075); goto B1075 end;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1079;
    D.Enter(4,D.Frame^);
    Exit;
  B1079:
    begin PC := 1430; Exit end;
  end;
  procedure Routine6_1;
  label B1082, B1085, B1086, B1088, B1093, B1111, B1119, B1123, B1126, B1136, B1147, B1151, B1155, B1158, B1162, B1166, B1184, B1196, B1200, B1202, B1206, B1210, B1224, B1233, B1253, B1257, B1259, B1265, B1285, B1289, B1291, B1303, B1310, B1322, B1328, B1330, B1344, B1351, B1365, B1372, B1390, B1397, B1415, B1420, B1422, B1426, B1430, B1433, B1436;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1082: goto B1082;
      1085: goto B1085;
      1086: goto B1086;
      1088: goto B1088;
      1093: goto B1093;
      1111: goto B1111;
      1119: goto B1119;
      1123: goto B1123;
      1126: goto B1126;
      1136: goto B1136;
      1147: goto B1147;
      1151: goto B1151;
      1155: goto B1155;
      1158: goto B1158;
      1162: goto B1162;
      1166: goto B1166;
      1184: goto B1184;
      1196: goto B1196;
      1200: goto B1200;
      1202: goto B1202;
      1206: goto B1206;
      1210: goto B1210;
      1224: goto B1224;
      1233: goto B1233;
      1253: goto B1253;
      1257: goto B1257;
      1259: goto B1259;
      1265: goto B1265;
      1285: goto B1285;
      1289: goto B1289;
      1291: goto B1291;
      1303: goto B1303;
      1310: goto B1310;
      1322: goto B1322;
      1328: goto B1328;
      1330: goto B1330;
      1344: goto B1344;
      1351: goto B1351;
      1365: goto B1365;
      1372: goto B1372;
      1390: goto B1390;
      1397: goto B1397;
      1415: goto B1415;
      1420: goto B1420;
      1422: goto B1422;
      1426: goto B1426;
      1430: goto B1430;
      1433: goto B1433;
      1436: goto B1436;
    else D.Trap('invalid continuation') end;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1086); goto B1086 end end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    begin D.Step(1086); goto B1086 end;
  B1086:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1126); goto B1126 end else begin D.Step(1088); goto B1088 end;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1126); goto B1126 end else begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.ExternalWord(D.Target(6),3);
    v4 := D.ExternalWord(D.Target(6),5);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1111;
    D.Invoke(D.Target(8),13);
    Exit;
  B1111:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1119); goto B1119 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1123;
    D.Enter(4,D.Frame^);
    Exit;
  B1123:
    begin D.Step(1430); goto B1430 end;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 > 0);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v3 > 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 > 0);
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v3 > 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1147); goto B1147 end;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1151;
    D.Enter(4,D.Frame^);
    Exit;
  B1151:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1155;
    D.Enter(4,D.Frame^);
    Exit;
  B1155:
    begin D.Step(1430); goto B1430 end;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1162); goto B1162 end;
  B1162:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1166); goto B1166 end;
  B1166:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.ExternalWord(D.Target(6),3);
    v4 := D.ExternalWord(D.Target(6),5);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1184;
    D.Invoke(D.Target(8),13);
    Exit;
  B1184:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Argument();
    v6 := Ord(v5 < v4);
    if v6=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1196); goto B1196 end;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1200;
    D.Enter(4,D.Frame^);
    Exit;
  B1200:
    begin D.Step(1430); goto B1430 end;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1330); goto B1330 end else begin D.Step(1206); goto B1206 end;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1330); goto B1330 end else begin D.Step(1210); goto B1210 end;
  B1210:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.ExternalWord(D.Target(6),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1224;
    D.Invoke(D.Target(8),3);
    Exit;
  B1224:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1259); goto B1259 end else begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.ExternalWord(D.Target(6),4);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1253); goto B1253 end;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1257;
    D.Enter(4,D.Frame^);
    Exit;
  B1257:
    begin D.Step(1430); goto B1430 end;
  B1259:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1291); goto B1291 end else begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.ExternalWord(D.Target(6),4);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1285); goto B1285 end;
  B1285:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1289;
    D.Enter(4,D.Frame^);
    Exit;
  B1289:
    begin D.Step(1430); goto B1430 end;
  B1291:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.ExternalWord(D.Target(6),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1303;
    D.Enter(2,D.Frame^);
    Exit;
  B1303:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1310); goto B1310 end;
  B1310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.ExternalWord(D.Target(6),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1322;
    D.Enter(1,D.Frame^);
    Exit;
  B1322:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1328;
    D.Enter(4,D.Frame^);
    Exit;
  B1328:
    begin D.Step(1430); goto B1430 end;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.ExternalWord(D.Target(6),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1344;
    D.Invoke(D.Target(8),13);
    Exit;
  B1344:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1420); goto B1420 end end else begin D.Step(1351); goto B1351 end;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(6),3);
    v6 := D.ExternalWord(D.Target(6),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1365;
    D.Invoke(D.Target(8),13);
    Exit;
  B1365:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1420); goto B1420 end end else begin D.Step(1372); goto B1372 end;
  B1372:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.ExternalWord(D.Target(6),3);
    v4 := D.ExternalWord(D.Target(6),5);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1390;
    D.Invoke(D.Target(8),13);
    Exit;
  B1390:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1420); goto B1420 end end else begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.ExternalWord(D.Target(6),3);
    v4 := D.ExternalWord(D.Target(6),5);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1415;
    D.Invoke(D.Target(8),13);
    Exit;
  B1415:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(1420); goto B1420 end;
  B1420:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1426;
    D.Enter(4,D.Frame^);
    Exit;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1430;
    D.Enter(4,D.Frame^);
    Exit;
  B1430:
    PC := 1433;
    D.Invoke(D.Target(6),2);
    Exit;
  B1433:
    begin PC := 394; Exit end;
  B1436:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1437, B1446, B1447, B1461, B1478, B1480, B1490, B1497, B1504, B1539, B1546, B1550, B1559, B1568, B1587, B1602, B1617, B1629, B1636, B1643, B1646, B1658, B1665, B1669, B1675, B1680, B1684, B1690, B1703, B1776, B1893, B1915, B1920, B1942, B1954, B1961, B1968, B1975, B1980, B1982, B1986, B2006, B2009, B2012, B2015, B2020;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57: LongInt;
  begin
    case PC of
      1437: goto B1437;
      1446: goto B1446;
      1447: goto B1447;
      1461: goto B1461;
      1478: goto B1478;
      1480: goto B1480;
      1490: goto B1490;
      1497: goto B1497;
      1504: goto B1504;
      1539: goto B1539;
      1546: goto B1546;
      1550: goto B1550;
      1559: goto B1559;
      1568: goto B1568;
      1587: goto B1587;
      1602: goto B1602;
      1617: goto B1617;
      1629: goto B1629;
      1636: goto B1636;
      1643: goto B1643;
      1646: goto B1646;
      1658: goto B1658;
      1665: goto B1665;
      1669: goto B1669;
      1675: goto B1675;
      1680: goto B1680;
      1684: goto B1684;
      1690: goto B1690;
      1703: goto B1703;
      1776: goto B1776;
      1893: goto B1893;
      1915: goto B1915;
      1920: goto B1920;
      1942: goto B1942;
      1954: goto B1954;
      1961: goto B1961;
      1968: goto B1968;
      1975: goto B1975;
      1980: goto B1980;
      1982: goto B1982;
      1986: goto B1986;
      2006: goto B2006;
      2009: goto B2009;
      2012: goto B2012;
      2015: goto B2015;
      2020: goto B2020;
    else D.Trap('invalid continuation') end;
  B1437:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(1447); goto B1447 end else begin D.Step(1446); goto B1446 end;
  B1446:
    D.ReturnFrame();
    Exit;
  B1447:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1461;
    D.Invoke(D.Target(5),5);
    Exit;
  B1461:
    D.Release(1);
    v1 := D.Pool()+5;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1478;
    D.Invoke(D.Target(5),5);
    Exit;
  B1478:
    D.Release(1);
    begin D.Step(1480); goto B1480 end;
  B1480:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1490;
    D.Invoke(D.Target(6),1);
    Exit;
  B1490:
    v1 := D.ExternalWord(D.Target(6),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2015); goto B2015 end else begin D.Step(1497); goto B1497 end;
  B1497:
    v1 := D.ExternalWord(D.Target(6),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2009); goto B2009 end else begin D.Step(1504); goto B1504 end;
  B1504:
    v1 := D.ExternalWord(D.Target(6),11);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+8;
    v3 := D.Reserve(0);
    v4 := D.ExternalWord(D.Target(6),2);
    D.Store(v4);
    v5 := D.ExternalWord(D.Target(6),4);
    D.Store(v5);
    v6 := D.ExternalWord(D.Target(6),3);
    D.Store(v6);
    v7 := D.ExternalWord(D.Target(6),5);
    D.Store(v7);
    v8 := D.ExternalWord(D.Target(6),11);
    D.Store(v8);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1539;
    D.Invoke(D.Target(5),5);
    Exit;
  B1539:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    D.ResultWord(v3);
    PC := 1546;
    D.Enter(6,D.Frame^);
    Exit;
  B1546:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1550;
    D.Invoke(D.Target(6),5);
    Exit;
  B1550:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1675); goto B1675 end else begin D.Step(1559); goto B1559 end;
  B1559:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1675); goto B1675 end else begin D.Step(1568); goto B1568 end;
  B1568:
    D.Words[D.Check(D.Frame^+18)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1629); goto B1629 end else begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.ExternalWord(D.Target(6),8);
    v6 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v5) shr (v4 and 31)));
    if v6=0 then begin D.Step(1617); goto B1617 end else begin D.Step(1602); goto B1602 end;
  B1602:
    v1 := D.Check(D.Frame^+18);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(v1);
    if Cardinal(v5)>31 then D.Trap('set element');
    D.Words[v6] := D.Words[v6] or (1 shl v5);
    begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1587); goto B1587 end else begin D.Step(1629); goto B1629 end;
  B1629:
    D.Words[D.Check(D.Frame^+16)] := 0;
    D.Words[D.Check(D.Frame^+19)] := 31;
    begin D.Step(1636); goto B1636 end;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1646); goto B1646 end else begin D.Step(1643); goto B1643 end;
  B1643:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1636); goto B1636 end else begin D.Step(1658); goto B1658 end;
  B1658:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(2009); goto B2009 end else begin D.Step(1665); goto B1665 end;
  B1665:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1669;
    D.Invoke(D.Target(8),2);
    Exit;
  B1669:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2009); goto B2009 end;
  B1675:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(1690); goto B1690 end else begin D.Step(1680); goto B1680 end;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1684;
    D.Invoke(D.Target(8),2);
    Exit;
  B1684:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2009); goto B2009 end;
  B1690:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.ExternalWord(D.Target(6),3);
    v4 := D.ExternalWord(D.Target(6),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1703;
    D.Enter(5,D.Frame^);
    Exit;
  B1703:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := D.ExternalWord(D.Target(6),2);
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.ExternalWord(D.Target(6),2);
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := LongInt(Int64(v11) * (v14));
    v16 := D.ExternalWord(D.Target(6),4);
    v17 := D.Words[D.Check(D.Frame^+13)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.ExternalWord(D.Target(6),4);
    v20 := D.Words[D.Check(D.Frame^+13)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v18) * (v21));
    v23 := LongInt(Int64(v15) + (v22));
    D.Words[D.Check(D.Frame^+8)] := v23;
    v24 := D.ExternalWord(D.Target(6),3);
    v25 := D.Words[D.Check(D.Frame^+14)];
    v26 := LongInt(Int64(v24) - (v25));
    v27 := D.ExternalWord(D.Target(6),3);
    v28 := D.Words[D.Check(D.Frame^+14)];
    v29 := LongInt(Int64(v27) - (v28));
    v30 := LongInt(Int64(v26) * (v29));
    v31 := D.ExternalWord(D.Target(6),5);
    v32 := D.Words[D.Check(D.Frame^+15)];
    v33 := LongInt(Int64(v31) - (v32));
    v34 := D.ExternalWord(D.Target(6),5);
    v35 := D.Words[D.Check(D.Frame^+15)];
    v36 := LongInt(Int64(v34) - (v35));
    v37 := LongInt(Int64(v33) * (v36));
    v38 := LongInt(Int64(v30) + (v37));
    D.Words[D.Check(D.Frame^+10)] := v38;
    D.Words[D.Check(D.Frame^+16)] := 1;
    v39 := D.Words[D.Global(5)];
    v40 := LongInt(Int64(v39) - (1));
    D.Words[D.Check(D.Frame^+19)] := v40;
    v41 := Ord(v40 >= 1);
    if v41=0 then begin D.Step(1954); goto B1954 end else begin D.Step(1776); goto B1776 end;
  B1776:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v1) - (v5));
    v7 := D.ExternalWord(D.Target(6),2);
    v8 := D.Words[D.Global(4)];
    v9 := D.Words[D.Check(D.Frame^+16)];
    if (v9<0) or (v9>99) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*3);
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v7) - (v11));
    v13 := LongInt(Int64(v6) * (v12));
    v14 := D.ExternalWord(D.Target(6),4);
    v15 := D.Words[D.Global(4)];
    v16 := D.Words[D.Check(D.Frame^+16)];
    if (v16<0) or (v16>99) then D.Trap('range');
    v17 := D.Check(Int64(v15)+Int64(v16)*3);
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v14) - (v18));
    v20 := D.ExternalWord(D.Target(6),4);
    v21 := D.Words[D.Global(4)];
    v22 := D.Words[D.Check(D.Frame^+16)];
    if (v22<0) or (v22>99) then D.Trap('range');
    v23 := D.Check(Int64(v21)+Int64(v22)*3);
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := LongInt(Int64(v20) - (v24));
    v26 := LongInt(Int64(v19) * (v25));
    v27 := LongInt(Int64(v13) + (v26));
    D.Words[D.Check(D.Frame^+9)] := v27;
    v28 := D.ExternalWord(D.Target(6),3);
    v29 := D.Words[D.Global(4)];
    v30 := D.Words[D.Check(D.Frame^+16)];
    if (v30<0) or (v30>99) then D.Trap('range');
    v31 := D.Check(Int64(v29)+Int64(v30)*3);
    v32 := D.Words[D.Check(Int64(v31)+0)];
    v33 := LongInt(Int64(v28) - (v32));
    v34 := D.ExternalWord(D.Target(6),3);
    v35 := D.Words[D.Global(4)];
    v36 := D.Words[D.Check(D.Frame^+16)];
    if (v36<0) or (v36>99) then D.Trap('range');
    v37 := D.Check(Int64(v35)+Int64(v36)*3);
    v38 := D.Words[D.Check(Int64(v37)+0)];
    v39 := LongInt(Int64(v34) - (v38));
    v40 := LongInt(Int64(v33) * (v39));
    v41 := D.ExternalWord(D.Target(6),5);
    v42 := D.Words[D.Global(4)];
    v43 := D.Words[D.Check(D.Frame^+16)];
    if (v43<0) or (v43>99) then D.Trap('range');
    v44 := D.Check(Int64(v42)+Int64(v43)*3);
    v45 := D.Words[D.Check(Int64(v44)+1)];
    v46 := LongInt(Int64(v41) - (v45));
    v47 := D.ExternalWord(D.Target(6),5);
    v48 := D.Words[D.Global(4)];
    v49 := D.Words[D.Check(D.Frame^+16)];
    if (v49<0) or (v49>99) then D.Trap('range');
    v50 := D.Check(Int64(v48)+Int64(v49)*3);
    v51 := D.Words[D.Check(Int64(v50)+1)];
    v52 := LongInt(Int64(v47) - (v51));
    v53 := LongInt(Int64(v46) * (v52));
    v54 := LongInt(Int64(v40) + (v53));
    D.Words[D.Check(D.Frame^+11)] := v54;
    v55 := D.Words[D.Check(D.Frame^+8)];
    v56 := D.Words[D.Check(D.Frame^+9)];
    v57 := Ord(v55 > v56);
    if v57=0 then begin D.Step(1915); goto B1915 end else begin D.Step(1893); goto B1893 end;
  B1893:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*3);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+13)] := v9;
    begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1942); goto B1942 end else begin D.Step(1920); goto B1920 end;
  B1920:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*3);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+15)] := v9;
    begin D.Step(1942); goto B1942 end;
  B1942:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1776); goto B1776 end else begin D.Step(1954); goto B1954 end;
  B1954:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1980); goto B1980 end end else begin D.Step(1961); goto B1961 end;
  B1961:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1980); goto B1980 end end else begin D.Step(1968); goto B1968 end;
  B1968:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.ExternalWord(D.Target(6),3);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1980); goto B1980 end end else begin D.Step(1975); goto B1975 end;
  B1975:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1980); goto B1980 end;
  B1980:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2009); goto B2009 end else begin D.Step(1982); goto B1982 end;
  B1982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1986;
    D.Invoke(D.Target(8),2);
    Exit;
  B1986:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.ExternalAddress(D.Target(6),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.ExternalAddress(D.Target(6),3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.ExternalAddress(D.Target(6),4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.ExternalAddress(D.Target(6),5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 2006;
    D.Invoke(D.Target(8),1);
    Exit;
  B2006:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2009); goto B2009 end;
  B2009:
    PC := 2012;
    D.Invoke(D.Target(6),2);
    Exit;
  B2012:
    begin D.Step(1490); goto B1490 end;
  B2015:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1480); goto B1480 end else begin D.Step(2020); goto B2020 end;
  B2020:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2021;
  begin
    case PC of
      2021: goto B2021;
    else D.Trap('invalid continuation') end;
  B2021:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..28: Routine2;
    76..76: Routine1;
    179..237: Routine4;
    238..352: Routine5;
    353..1079: Routine6;
    1082..1436: Routine6_1;
    1437..2020: Routine3;
    2021..2021: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
