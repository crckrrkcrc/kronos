unit ExAot564_cdsImp;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/cdsImp.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init564(var Image: TCodeModule);
procedure Run564(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init564(var Image: TCodeModule);
  const DataBytes: array[0..43] of Byte = (
    99,100,115,73,109,112,0,0,121,7,0,0,76,0,0,0,28,0,0,0,151,5,0,0,179,0,0,0,238,0,0,0,
    97,1,0,0,4,0,0,0,44,1,0,0);

  begin with Image do begin
    Name := 'cdsImp'; Path := Name+'.pas';
    Pool := 2; Procs := 7; Code := Procs;
    Multi := 1; Extra := 300;
    Globals := 12; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 569;
    Imports[1].Target := 559;
    Imports[2].Target := 847;
    Imports[3].Target := 55;
    Imports[4].Target := 556;
  end end;

procedure Run564(var PC: Integer; const D: TDirectContext);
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
    v3 := D.ExternalWord(D.Target(4),8);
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
    D.Invoke(D.Target(5),3);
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
  label B353, B392, B399, B408, B416, B518, B519, B521, B525, B529, B543, B561, B571, B577, B595, B603, B607, B610, B616, B622, B640, B648, B652, B655, B661, B665, B667, B672, B680, B682, B686, B692, B696, B699, B704, B712, B715, B719, B722, B725, B726, B728, B733, B738, B756, B778, B788, B794, B808, B816, B824, B827, B833, B839, B853, B861, B869, B872, B878, B886, B888, B893, B897, B899, B907, B913, B921, B924, B929, B933, B936, B944, B947, B950, B951, B953, B957, B971, B979, B987, B990, B993, B994, B996, B1000, B1014, B1022, B1030, B1033, B1036, B1037, B1039, B1044, B1062, B1070, B1074;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61: LongInt;
  begin
    case PC of
      353: goto B353;
      392: goto B392;
      399: goto B399;
      408: goto B408;
      416: goto B416;
      518: goto B518;
      519: goto B519;
      521: goto B521;
      525: goto B525;
      529: goto B529;
      543: goto B543;
      561: goto B561;
      571: goto B571;
      577: goto B577;
      595: goto B595;
      603: goto B603;
      607: goto B607;
      610: goto B610;
      616: goto B616;
      622: goto B622;
      640: goto B640;
      648: goto B648;
      652: goto B652;
      655: goto B655;
      661: goto B661;
      665: goto B665;
      667: goto B667;
      672: goto B672;
      680: goto B680;
      682: goto B682;
      686: goto B686;
      692: goto B692;
      696: goto B696;
      699: goto B699;
      704: goto B704;
      712: goto B712;
      715: goto B715;
      719: goto B719;
      722: goto B722;
      725: goto B725;
      726: goto B726;
      728: goto B728;
      733: goto B733;
      738: goto B738;
      756: goto B756;
      778: goto B778;
      788: goto B788;
      794: goto B794;
      808: goto B808;
      816: goto B816;
      824: goto B824;
      827: goto B827;
      833: goto B833;
      839: goto B839;
      853: goto B853;
      861: goto B861;
      869: goto B869;
      872: goto B872;
      878: goto B878;
      886: goto B886;
      888: goto B888;
      893: goto B893;
      897: goto B897;
      899: goto B899;
      907: goto B907;
      913: goto B913;
      921: goto B921;
      924: goto B924;
      929: goto B929;
      933: goto B933;
      936: goto B936;
      944: goto B944;
      947: goto B947;
      950: goto B950;
      951: goto B951;
      953: goto B953;
      957: goto B957;
      971: goto B971;
      979: goto B979;
      987: goto B987;
      990: goto B990;
      993: goto B993;
      994: goto B994;
      996: goto B996;
      1000: goto B1000;
      1014: goto B1014;
      1022: goto B1022;
      1030: goto B1030;
      1033: goto B1033;
      1036: goto B1036;
      1037: goto B1037;
      1039: goto B1039;
      1044: goto B1044;
      1062: goto B1062;
      1070: goto B1070;
      1074: goto B1074;
    else D.Trap('invalid continuation') end;
  B353:
    D.Reserve(18);
    v1 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.ExternalWord(D.Target(4),6);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.ExternalWord(D.Target(4),8);
    D.Words[D.Check(D.Frame^+9)] := v6;
    D.Words[D.Global(5)] := 0;
    v7 := D.ExternalWord(D.Target(4),12);
    D.Words[D.Check(D.Frame^+21)] := v7;
    v8 := D.ExternalWord(D.Target(4),13);
    D.ResultWord(v8);
    PC := 392;
    D.Invoke(D.Target(4),2);
    Exit;
  B392:
    v1 := D.ExternalWord(D.Target(4),10);
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 1430; Exit end else begin D.Step(399); goto B399 end;
  B399:
    v1 := D.ExternalWord(D.Target(4),12);
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin PC := 1424; Exit end else begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(4),8);
    v3 := v1 and (v2);
    if v3=0 then begin PC := 1424; Exit end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) * (v3));
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.ExternalWord(D.Target(4),3);
    v6 := D.ExternalWord(D.Target(4),2);
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.ExternalWord(D.Target(4),5);
    v9 := D.ExternalWord(D.Target(4),4);
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) - (v12));
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := LongInt(Int64(v14) - (v15));
    D.Words[D.Check(D.Frame^+11)] := v16;
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.ExternalWord(D.Target(4),4);
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Int64(v18) - (v19));
    v21 := LongInt(Int64(v17) * (v20));
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := D.ExternalWord(D.Target(4),2);
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := LongInt(Int64(v23) - (v24));
    v26 := LongInt(Int64(v22) * (v25));
    v27 := LongInt(Int64(v21) - (v26));
    D.Words[D.Check(D.Frame^+14)] := v27;
    v28 := D.Words[D.Check(D.Frame^+10)];
    v29 := D.ExternalWord(D.Target(4),5);
    v30 := D.Words[D.Check(D.Frame^+5)];
    v31 := LongInt(Int64(v29) - (v30));
    v32 := LongInt(Int64(v28) * (v31));
    v33 := D.Words[D.Check(D.Frame^+11)];
    v34 := D.ExternalWord(D.Target(4),3);
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := LongInt(Int64(v34) - (v35));
    v37 := LongInt(Int64(v33) * (v36));
    v38 := LongInt(Int64(v32) - (v37));
    D.Words[D.Check(D.Frame^+15)] := v38;
    v39 := D.Words[D.Check(D.Frame^+12)];
    v40 := D.Words[D.Check(D.Frame^+5)];
    v41 := D.ExternalWord(D.Target(4),4);
    v42 := LongInt(Int64(v40) - (v41));
    v43 := LongInt(Int64(v39) * (v42));
    v44 := D.Words[D.Check(D.Frame^+13)];
    v45 := D.Words[D.Check(D.Frame^+4)];
    v46 := D.ExternalWord(D.Target(4),2);
    v47 := LongInt(Int64(v45) - (v46));
    v48 := LongInt(Int64(v44) * (v47));
    v49 := LongInt(Int64(v43) - (v48));
    D.Words[D.Check(D.Frame^+16)] := v49;
    v50 := D.Words[D.Check(D.Frame^+12)];
    v51 := D.Words[D.Check(D.Frame^+7)];
    v52 := D.ExternalWord(D.Target(4),4);
    v53 := LongInt(Int64(v51) - (v52));
    v54 := LongInt(Int64(v50) * (v53));
    v55 := D.Words[D.Check(D.Frame^+13)];
    v56 := D.Words[D.Check(D.Frame^+6)];
    v57 := D.ExternalWord(D.Target(4),2);
    v58 := LongInt(Int64(v56) - (v57));
    v59 := LongInt(Int64(v55) * (v58));
    v60 := LongInt(Int64(v54) - (v59));
    D.Words[D.Check(D.Frame^+17)] := v60;
    v61 := D.Words[D.Check(D.Frame^+10)];
    if v61<>0 then begin D.ResultWord(1); begin D.Step(519); goto B519 end end else begin D.Step(518); goto B518 end;
  B518:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    begin D.Step(519); goto B519 end;
  B519:
    v1 := D.Argument();
    if v1=0 then begin D.Step(722); goto B722 end else begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(722); goto B722 end else begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(722); goto B722 end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 543;
    D.Invoke(D.Target(5),3);
    Exit;
  B543:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.ExternalWord(D.Target(4),3);
    v7 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 561;
    D.Invoke(D.Target(5),3);
    Exit;
  B561:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(610); goto B610 end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(610); goto B610 end else begin D.Step(577); goto B577 end;
  B577:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.ExternalWord(D.Target(4),5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 595;
    D.Invoke(D.Target(5),13);
    Exit;
  B595:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1424; Exit end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 607;
    D.Enter(4,D.Frame^);
    Exit;
  B607:
    begin PC := 1424; Exit end;
  B610:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(655); goto B655 end else begin D.Step(616); goto B616 end;
  B616:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(655); goto B655 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.ExternalWord(D.Target(4),5);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 640;
    D.Invoke(D.Target(5),13);
    Exit;
  B640:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1424; Exit end else begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 652;
    D.Enter(4,D.Frame^);
    Exit;
  B652:
    begin PC := 1424; Exit end;
  B655:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(667); goto B667 end else begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 665;
    D.Enter(4,D.Frame^);
    Exit;
  B665:
    begin D.Step(686); goto B686 end;
  B667:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(682); goto B682 end else begin D.Step(672); goto B672 end;
  B672:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 680;
    D.Enter(4,D.Frame^);
    Exit;
  B680:
    begin D.Step(686); goto B686 end;
  B682:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 686;
    D.Enter(4,D.Frame^);
    Exit;
  B686:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(699); goto B699 end else begin D.Step(692); goto B692 end;
  B692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 696;
    D.Enter(4,D.Frame^);
    Exit;
  B696:
    begin PC := 1424; Exit end;
  B699:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(715); goto B715 end else begin D.Step(704); goto B704 end;
  B704:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 712;
    D.Enter(4,D.Frame^);
    Exit;
  B712:
    begin PC := 1424; Exit end;
  B715:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 719;
    D.Enter(4,D.Frame^);
    Exit;
  B719:
    begin PC := 1424; Exit end;
  B722:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(726); goto B726 end end else begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    begin D.Step(726); goto B726 end;
  B726:
    v1 := D.Argument();
    if v1=0 then begin D.Step(947); goto B947 end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(947); goto B947 end else begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(947); goto B947 end else begin D.Step(738); goto B738 end;
  B738:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.ExternalWord(D.Target(4),5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 756;
    D.Invoke(D.Target(5),3);
    Exit;
  B756:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.ExternalWord(D.Target(4),2);
    D.Store(v2);
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := D.ExternalWord(D.Target(4),3);
    v5 := D.ExternalWord(D.Target(4),5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 778;
    D.Invoke(D.Target(5),3);
    Exit;
  B778:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(827); goto B827 end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(827); goto B827 end else begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 808;
    D.Invoke(D.Target(5),13);
    Exit;
  B808:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1424; Exit end else begin D.Step(816); goto B816 end;
  B816:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 824;
    D.Enter(4,D.Frame^);
    Exit;
  B824:
    begin PC := 1424; Exit end;
  B827:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(872); goto B872 end else begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(872); goto B872 end else begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(4),3);
    v6 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 853;
    D.Invoke(D.Target(5),13);
    Exit;
  B853:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1424; Exit end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 869;
    D.Enter(4,D.Frame^);
    Exit;
  B869:
    begin PC := 1424; Exit end;
  B872:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(888); goto B888 end else begin D.Step(878); goto B878 end;
  B878:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 886;
    D.Enter(4,D.Frame^);
    Exit;
  B886:
    begin D.Step(907); goto B907 end;
  B888:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(899); goto B899 end else begin D.Step(893); goto B893 end;
  B893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 897;
    D.Enter(4,D.Frame^);
    Exit;
  B897:
    begin D.Step(907); goto B907 end;
  B899:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 907;
    D.Enter(4,D.Frame^);
    Exit;
  B907:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(924); goto B924 end else begin D.Step(913); goto B913 end;
  B913:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 921;
    D.Enter(4,D.Frame^);
    Exit;
  B921:
    begin PC := 1424; Exit end;
  B924:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(936); goto B936 end else begin D.Step(929); goto B929 end;
  B929:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 933;
    D.Enter(4,D.Frame^);
    Exit;
  B933:
    begin PC := 1424; Exit end;
  B936:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 944;
    D.Enter(4,D.Frame^);
    Exit;
  B944:
    begin PC := 1424; Exit end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(951); goto B951 end end else begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    begin D.Step(951); goto B951 end;
  B951:
    v1 := D.Argument();
    if v1=0 then begin D.Step(990); goto B990 end else begin D.Step(953); goto B953 end;
  B953:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(990); goto B990 end else begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 971;
    D.Invoke(D.Target(5),13);
    Exit;
  B971:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1424; Exit end else begin D.Step(979); goto B979 end;
  B979:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 987;
    D.Enter(4,D.Frame^);
    Exit;
  B987:
    begin PC := 1424; Exit end;
  B990:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(994); goto B994 end end else begin D.Step(993); goto B993 end;
  B993:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1033); goto B1033 end else begin D.Step(996); goto B996 end;
  B996:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1000); goto B1000 end;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(4),3);
    v6 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1014;
    D.Invoke(D.Target(5),13);
    Exit;
  B1014:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1424; Exit end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1030;
    D.Enter(4,D.Frame^);
    Exit;
  B1030:
    begin PC := 1424; Exit end;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1037); goto B1037 end end else begin D.Step(1036); goto B1036 end;
  B1036:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Argument();
    if v1=0 then begin PC := 1077; Exit end else begin D.Step(1039); goto B1039 end;
  B1039:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 1077; Exit end else begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.ExternalWord(D.Target(4),5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1062;
    D.Invoke(D.Target(5),13);
    Exit;
  B1062:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin PC := 1424; Exit end else begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1074;
    D.Enter(4,D.Frame^);
    Exit;
  B1074:
    begin PC := 1424; Exit end;
  end;
  procedure Routine6_1;
  label B1077, B1080, B1081, B1083, B1088, B1106, B1114, B1118, B1121, B1130, B1141, B1145, B1149, B1152, B1156, B1160, B1178, B1190, B1194, B1196, B1200, B1204, B1218, B1227, B1247, B1251, B1253, B1259, B1279, B1283, B1285, B1297, B1304, B1316, B1322, B1324, B1338, B1345, B1359, B1366, B1384, B1391, B1409, B1414, B1416, B1420, B1424, B1427, B1430;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1077: goto B1077;
      1080: goto B1080;
      1081: goto B1081;
      1083: goto B1083;
      1088: goto B1088;
      1106: goto B1106;
      1114: goto B1114;
      1118: goto B1118;
      1121: goto B1121;
      1130: goto B1130;
      1141: goto B1141;
      1145: goto B1145;
      1149: goto B1149;
      1152: goto B1152;
      1156: goto B1156;
      1160: goto B1160;
      1178: goto B1178;
      1190: goto B1190;
      1194: goto B1194;
      1196: goto B1196;
      1200: goto B1200;
      1204: goto B1204;
      1218: goto B1218;
      1227: goto B1227;
      1247: goto B1247;
      1251: goto B1251;
      1253: goto B1253;
      1259: goto B1259;
      1279: goto B1279;
      1283: goto B1283;
      1285: goto B1285;
      1297: goto B1297;
      1304: goto B1304;
      1316: goto B1316;
      1322: goto B1322;
      1324: goto B1324;
      1338: goto B1338;
      1345: goto B1345;
      1359: goto B1359;
      1366: goto B1366;
      1384: goto B1384;
      1391: goto B1391;
      1409: goto B1409;
      1414: goto B1414;
      1416: goto B1416;
      1420: goto B1420;
      1424: goto B1424;
      1427: goto B1427;
      1430: goto B1430;
    else D.Trap('invalid continuation') end;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1081); goto B1081 end end else begin D.Step(1080); goto B1080 end;
  B1080:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    begin D.Step(1081); goto B1081 end;
  B1081:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1083); goto B1083 end;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1088); goto B1088 end;
  B1088:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.ExternalWord(D.Target(4),5);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1106;
    D.Invoke(D.Target(5),13);
    Exit;
  B1106:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1118;
    D.Enter(4,D.Frame^);
    Exit;
  B1118:
    begin D.Step(1424); goto B1424 end;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 > 0);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v3 > 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1152); goto B1152 end else begin D.Step(1130); goto B1130 end;
  B1130:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 > 0);
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v3 > 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1152); goto B1152 end else begin D.Step(1141); goto B1141 end;
  B1141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1145;
    D.Enter(4,D.Frame^);
    Exit;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1149;
    D.Enter(4,D.Frame^);
    Exit;
  B1149:
    begin D.Step(1424); goto B1424 end;
  B1152:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1156); goto B1156 end;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1160); goto B1160 end;
  B1160:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.ExternalWord(D.Target(4),5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1178;
    D.Invoke(D.Target(5),13);
    Exit;
  B1178:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Argument();
    v6 := Ord(v5 < v4);
    if v6=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1194;
    D.Enter(4,D.Frame^);
    Exit;
  B1194:
    begin D.Step(1424); goto B1424 end;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1218;
    D.Invoke(D.Target(5),3);
    Exit;
  B1218:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1253); goto B1253 end else begin D.Step(1227); goto B1227 end;
  B1227:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.ExternalWord(D.Target(4),4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1247); goto B1247 end;
  B1247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1251;
    D.Enter(4,D.Frame^);
    Exit;
  B1251:
    begin D.Step(1424); goto B1424 end;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1285); goto B1285 end else begin D.Step(1259); goto B1259 end;
  B1259:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.ExternalWord(D.Target(4),4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1279); goto B1279 end;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1283;
    D.Enter(4,D.Frame^);
    Exit;
  B1283:
    begin D.Step(1424); goto B1424 end;
  B1285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1297;
    D.Enter(2,D.Frame^);
    Exit;
  B1297:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1304); goto B1304 end;
  B1304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1316;
    D.Enter(1,D.Frame^);
    Exit;
  B1316:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1322;
    D.Enter(4,D.Frame^);
    Exit;
  B1322:
    begin D.Step(1424); goto B1424 end;
  B1324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1338;
    D.Invoke(D.Target(5),13);
    Exit;
  B1338:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1414); goto B1414 end end else begin D.Step(1345); goto B1345 end;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(4),3);
    v6 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1359;
    D.Invoke(D.Target(5),13);
    Exit;
  B1359:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1414); goto B1414 end end else begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.ExternalWord(D.Target(4),5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1384;
    D.Invoke(D.Target(5),13);
    Exit;
  B1384:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1414); goto B1414 end end else begin D.Step(1391); goto B1391 end;
  B1391:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.ExternalWord(D.Target(4),5);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1409;
    D.Invoke(D.Target(5),13);
    Exit;
  B1409:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1416); goto B1416 end;
  B1416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1420;
    D.Enter(4,D.Frame^);
    Exit;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1424;
    D.Enter(4,D.Frame^);
    Exit;
  B1424:
    PC := 1427;
    D.Invoke(D.Target(4),3);
    Exit;
  B1427:
    begin PC := 392; Exit end;
  B1430:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1431, B1438, B1440, B1441, B1447, B1454, B1461, B1466, B1470, B1479, B1488, B1506, B1520, B1534, B1544, B1550, B1556, B1559, B1569, B1576, B1579, B1585, B1590, B1593, B1599, B1612, B1684, B1793, B1813, B1818, B1838, B1848, B1855, B1862, B1869, B1874, B1876, B1879, B1898, B1901, B1904, B1907, B1912;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57: LongInt;
  begin
    case PC of
      1431: goto B1431;
      1438: goto B1438;
      1440: goto B1440;
      1441: goto B1441;
      1447: goto B1447;
      1454: goto B1454;
      1461: goto B1461;
      1466: goto B1466;
      1470: goto B1470;
      1479: goto B1479;
      1488: goto B1488;
      1506: goto B1506;
      1520: goto B1520;
      1534: goto B1534;
      1544: goto B1544;
      1550: goto B1550;
      1556: goto B1556;
      1559: goto B1559;
      1569: goto B1569;
      1576: goto B1576;
      1579: goto B1579;
      1585: goto B1585;
      1590: goto B1590;
      1593: goto B1593;
      1599: goto B1599;
      1612: goto B1612;
      1684: goto B1684;
      1793: goto B1793;
      1813: goto B1813;
      1818: goto B1818;
      1838: goto B1838;
      1848: goto B1848;
      1855: goto B1855;
      1862: goto B1862;
      1869: goto B1869;
      1874: goto B1874;
      1876: goto B1876;
      1879: goto B1879;
      1898: goto B1898;
      1901: goto B1901;
      1904: goto B1904;
      1907: goto B1907;
      1912: goto B1912;
    else D.Trap('invalid continuation') end;
  B1431:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1438;
    D.Invoke(D.Target(1),1);
    Exit;
  B1438:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1440); goto B1440 end;
  B1440:
    D.ReturnFrame();
    Exit;
  B1441:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1447;
    D.Invoke(D.Target(4),2);
    Exit;
  B1447:
    v1 := D.ExternalWord(D.Target(4),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1901); goto B1901 end else begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.ExternalWord(D.Target(4),12);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1466;
    D.Enter(6,D.Frame^);
    Exit;
  B1466:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1470;
    D.Invoke(D.Target(4),6);
    Exit;
  B1470:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1585); goto B1585 end else begin D.Step(1479); goto B1479 end;
  B1479:
    v1 := D.ExternalWord(D.Target(4),4);
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1585); goto B1585 end else begin D.Step(1488); goto B1488 end;
  B1488:
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1544); goto B1544 end else begin D.Step(1506); goto B1506 end;
  B1506:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.ExternalWord(D.Target(4),8);
    v6 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v5) shr (v4 and 31)));
    if v6=0 then begin D.Step(1534); goto B1534 end else begin D.Step(1520); goto B1520 end;
  B1520:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(v1);
    if Cardinal(v5)>31 then D.Trap('set element');
    D.Words[v6] := D.Words[v6] or (1 shl v5);
    begin D.Step(1534); goto B1534 end;
  B1534:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1506); goto B1506 end else begin D.Step(1544); goto B1544 end;
  B1544:
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 31;
    begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1556); goto B1556 end;
  B1556:
    v1 := D.Check(D.Frame^+16);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1559); goto B1559 end;
  B1559:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1550); goto B1550 end else begin D.Step(1569); goto B1569 end;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(1901); goto B1901 end else begin D.Step(1576); goto B1576 end;
  B1576:
    PC := 1579;
    D.Invoke(D.Target(5),2);
    Exit;
  B1579:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1901); goto B1901 end;
  B1585:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(1599); goto B1599 end else begin D.Step(1590); goto B1590 end;
  B1590:
    PC := 1593;
    D.Invoke(D.Target(5),2);
    Exit;
  B1593:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1901); goto B1901 end;
  B1599:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1612;
    D.Enter(5,D.Frame^);
    Exit;
  B1612:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.ExternalWord(D.Target(4),2);
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.ExternalWord(D.Target(4),2);
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := LongInt(Int64(v11) * (v14));
    v16 := D.ExternalWord(D.Target(4),4);
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.ExternalWord(D.Target(4),4);
    v20 := D.Words[D.Check(D.Frame^+12)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v18) * (v21));
    v23 := LongInt(Int64(v15) + (v22));
    D.Words[D.Check(D.Frame^+7)] := v23;
    v24 := D.ExternalWord(D.Target(4),3);
    v25 := D.Words[D.Check(D.Frame^+13)];
    v26 := LongInt(Int64(v24) - (v25));
    v27 := D.ExternalWord(D.Target(4),3);
    v28 := D.Words[D.Check(D.Frame^+13)];
    v29 := LongInt(Int64(v27) - (v28));
    v30 := LongInt(Int64(v26) * (v29));
    v31 := D.ExternalWord(D.Target(4),5);
    v32 := D.Words[D.Check(D.Frame^+14)];
    v33 := LongInt(Int64(v31) - (v32));
    v34 := D.ExternalWord(D.Target(4),5);
    v35 := D.Words[D.Check(D.Frame^+14)];
    v36 := LongInt(Int64(v34) - (v35));
    v37 := LongInt(Int64(v33) * (v36));
    v38 := LongInt(Int64(v30) + (v37));
    D.Words[D.Check(D.Frame^+9)] := v38;
    D.Words[D.Check(D.Frame^+15)] := 1;
    v39 := D.Words[D.Global(5)];
    v40 := LongInt(Int64(v39) - (1));
    D.Words[D.Check(D.Frame^+18)] := v40;
    v41 := Ord(v40 >= 1);
    if v41=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1684); goto B1684 end;
  B1684:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v1) - (v5));
    v7 := D.ExternalWord(D.Target(4),2);
    v8 := D.Words[D.Global(4)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    if (v9<0) or (v9>99) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*3);
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v7) - (v11));
    v13 := LongInt(Int64(v6) * (v12));
    v14 := D.ExternalWord(D.Target(4),4);
    v15 := D.Words[D.Global(4)];
    v16 := D.Words[D.Check(D.Frame^+15)];
    if (v16<0) or (v16>99) then D.Trap('range');
    v17 := D.Check(Int64(v15)+Int64(v16)*3);
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v14) - (v18));
    v20 := D.ExternalWord(D.Target(4),4);
    v21 := D.Words[D.Global(4)];
    v22 := D.Words[D.Check(D.Frame^+15)];
    if (v22<0) or (v22>99) then D.Trap('range');
    v23 := D.Check(Int64(v21)+Int64(v22)*3);
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := LongInt(Int64(v20) - (v24));
    v26 := LongInt(Int64(v19) * (v25));
    v27 := LongInt(Int64(v13) + (v26));
    D.Words[D.Check(D.Frame^+8)] := v27;
    v28 := D.ExternalWord(D.Target(4),3);
    v29 := D.Words[D.Global(4)];
    v30 := D.Words[D.Check(D.Frame^+15)];
    if (v30<0) or (v30>99) then D.Trap('range');
    v31 := D.Check(Int64(v29)+Int64(v30)*3);
    v32 := D.Words[D.Check(Int64(v31)+0)];
    v33 := LongInt(Int64(v28) - (v32));
    v34 := D.ExternalWord(D.Target(4),3);
    v35 := D.Words[D.Global(4)];
    v36 := D.Words[D.Check(D.Frame^+15)];
    if (v36<0) or (v36>99) then D.Trap('range');
    v37 := D.Check(Int64(v35)+Int64(v36)*3);
    v38 := D.Words[D.Check(Int64(v37)+0)];
    v39 := LongInt(Int64(v34) - (v38));
    v40 := LongInt(Int64(v33) * (v39));
    v41 := D.ExternalWord(D.Target(4),5);
    v42 := D.Words[D.Global(4)];
    v43 := D.Words[D.Check(D.Frame^+15)];
    if (v43<0) or (v43>99) then D.Trap('range');
    v44 := D.Check(Int64(v42)+Int64(v43)*3);
    v45 := D.Words[D.Check(Int64(v44)+1)];
    v46 := LongInt(Int64(v41) - (v45));
    v47 := D.ExternalWord(D.Target(4),5);
    v48 := D.Words[D.Global(4)];
    v49 := D.Words[D.Check(D.Frame^+15)];
    if (v49<0) or (v49>99) then D.Trap('range');
    v50 := D.Check(Int64(v48)+Int64(v49)*3);
    v51 := D.Words[D.Check(Int64(v50)+1)];
    v52 := LongInt(Int64(v47) - (v51));
    v53 := LongInt(Int64(v46) * (v52));
    v54 := LongInt(Int64(v40) + (v53));
    D.Words[D.Check(D.Frame^+10)] := v54;
    v55 := D.Words[D.Check(D.Frame^+7)];
    v56 := D.Words[D.Check(D.Frame^+8)];
    v57 := Ord(v55 > v56);
    if v57=0 then begin D.Step(1813); goto B1813 end else begin D.Step(1793); goto B1793 end;
  B1793:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*3);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+12)] := v9;
    begin D.Step(1813); goto B1813 end;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1838); goto B1838 end else begin D.Step(1818); goto B1818 end;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*3);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+14)] := v9;
    begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1684); goto B1684 end else begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1874); goto B1874 end end else begin D.Step(1855); goto B1855 end;
  B1855:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1874); goto B1874 end end else begin D.Step(1862); goto B1862 end;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1874); goto B1874 end end else begin D.Step(1869); goto B1869 end;
  B1869:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1874); goto B1874 end;
  B1874:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1901); goto B1901 end else begin D.Step(1876); goto B1876 end;
  B1876:
    PC := 1879;
    D.Invoke(D.Target(5),2);
    Exit;
  B1879:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.ExternalAddress(D.Target(4),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.ExternalAddress(D.Target(4),3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.ExternalAddress(D.Target(4),4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.ExternalAddress(D.Target(4),5)] := v4;
    PC := 1898;
    D.Invoke(D.Target(5),1);
    Exit;
  B1898:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1901); goto B1901 end;
  B1901:
    PC := 1904;
    D.Invoke(D.Target(4),3);
    Exit;
  B1904:
    begin D.Step(1447); goto B1447 end;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1912); goto B1912 end;
  B1912:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1913;
  begin
    case PC of
      1913: goto B1913;
    else D.Trap('invalid continuation') end;
  B1913:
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
    353..1074: Routine6;
    1077..1430: Routine6_1;
    1431..1912: Routine3;
    1913..1913: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
