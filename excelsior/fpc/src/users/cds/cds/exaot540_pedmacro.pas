unit ExAot540_pedMacro;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/pedMacro.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init540(var Image: TCodeModule);
procedure Run540(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init540(var Image: TCodeModule);
  const DataBytes: array[0..35] of Byte = (
    112,101,100,77,97,99,114,111,0,0,0,0,53,5,0,0,77,2,0,0,36,3,0,0,150,0,0,0,24,0,0,0,
    246,2,0,0);

  begin with Image do begin
    Name := 'pedMacro'; Path := Name+'.pas';
    Pool := 3; Procs := 6; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 7; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 537;
    Imports[2].Target := 544;
    Imports[3].Target := 541;
  end end;

procedure Run540(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B24;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100: LongInt;
  begin
    case PC of
      24: goto B24;
    else D.Trap('invalid continuation') end;
  B24:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v6) - (v9));
    v11 := LongInt(Int64(v3) * (v10));
    v12 := RealBits(v11);
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v15) - (v18));
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^-1)];
    v22 := LongInt(Int64(v20) - (v21));
    v23 := LongInt(Int64(v19) * (v22));
    v24 := RealBits(v23);
    D.Words[D.Check(D.Frame^+10)] := v24;
    v25 := D.Words[D.Check(D.Frame^+5)];
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(D.Frame^)];
    v28 := D.Words[D.Check(Int64(v27)+8)];
    v29 := D.Words[D.Check(Int64(v28)+1)];
    v30 := LongInt(Int64(v26) - (v29));
    v31 := RealBits(v30);
    v32 := D.Words[D.Check(D.Frame^+7)];
    v33 := D.Words[D.Check(D.Frame^-1)];
    v34 := LongInt(Int64(v32) - (v33));
    v35 := RealBits(v34);
    v36 := RealBits(RealValue(v31) * RealValue(v35));
    v37 := D.Words[D.Check(D.Frame^)];
    v38 := D.Words[D.Check(Int64(v37)+8)];
    v39 := D.Words[D.Check(Int64(v38)+2)];
    v40 := D.Words[D.Check(D.Frame^)];
    v41 := D.Words[D.Check(Int64(v40)+8)];
    v42 := D.Words[D.Check(Int64(v41)+0)];
    v43 := LongInt(Int64(v39) - (v42));
    v44 := RealBits(v43);
    v45 := RealBits(RealValue(v36) * RealValue(v44));
    v46 := D.Words[D.Check(D.Frame^)];
    v47 := D.Words[D.Check(Int64(v46)+8)];
    v48 := D.Words[D.Check(Int64(v47)+0)];
    v49 := RealBits(v48);
    v50 := D.Words[D.Check(D.Frame^+10)];
    v51 := RealBits(RealValue(v49) * RealValue(v50));
    v52 := RealBits(RealValue(v45) - RealValue(v51));
    v53 := D.Words[D.Check(D.Frame^-1)];
    v54 := RealBits(v53);
    v55 := D.Words[D.Check(D.Frame^+9)];
    v56 := RealBits(RealValue(v54) * RealValue(v55));
    v57 := RealBits(RealValue(v52) + RealValue(v56));
    v58 := D.Words[D.Check(D.Frame^+9)];
    v59 := D.Words[D.Check(D.Frame^+10)];
    v60 := RealBits(RealValue(v58) - RealValue(v59));
    if RealValue(v60)=0 then D.Trap('real division by zero');
    v61 := RealBits(RealValue(v57) / RealValue(v60));
    v62 := Trunc(RealValue(v61));
    D.Words[D.Check(Int64(v25)+0)] := v62;
    v63 := D.Words[D.Check(D.Frame^+4)];
    v64 := D.Words[D.Check(D.Frame^-1)];
    v65 := D.Words[D.Check(D.Frame^)];
    v66 := D.Words[D.Check(Int64(v65)+8)];
    v67 := D.Words[D.Check(Int64(v66)+0)];
    v68 := LongInt(Int64(v64) - (v67));
    v69 := RealBits(v68);
    v70 := D.Words[D.Check(D.Frame^+6)];
    v71 := D.Words[D.Check(D.Frame^+8)];
    v72 := LongInt(Int64(v70) - (v71));
    v73 := RealBits(v72);
    v74 := RealBits(RealValue(v69) * RealValue(v73));
    v75 := D.Words[D.Check(D.Frame^)];
    v76 := D.Words[D.Check(Int64(v75)+8)];
    v77 := D.Words[D.Check(Int64(v76)+3)];
    v78 := D.Words[D.Check(D.Frame^)];
    v79 := D.Words[D.Check(Int64(v78)+8)];
    v80 := D.Words[D.Check(Int64(v79)+1)];
    v81 := LongInt(Int64(v77) - (v80));
    v82 := RealBits(v81);
    v83 := RealBits(RealValue(v74) * RealValue(v82));
    v84 := D.Words[D.Check(D.Frame^)];
    v85 := D.Words[D.Check(Int64(v84)+8)];
    v86 := D.Words[D.Check(Int64(v85)+1)];
    v87 := RealBits(v86);
    v88 := D.Words[D.Check(D.Frame^+9)];
    v89 := RealBits(RealValue(v87) * RealValue(v88));
    v90 := RealBits(RealValue(v83) - RealValue(v89));
    v91 := D.Words[D.Check(D.Frame^+8)];
    v92 := RealBits(v91);
    v93 := D.Words[D.Check(D.Frame^+10)];
    v94 := RealBits(RealValue(v92) * RealValue(v93));
    v95 := RealBits(RealValue(v90) + RealValue(v94));
    v96 := D.Words[D.Check(D.Frame^+10)];
    v97 := D.Words[D.Check(D.Frame^+9)];
    v98 := RealBits(RealValue(v96) - RealValue(v97));
    if RealValue(v98)=0 then D.Trap('real division by zero');
    v99 := RealBits(RealValue(v95) / RealValue(v98));
    v100 := Trunc(RealValue(v99));
    D.Words[D.Check(Int64(v63)+0)] := v100;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B150, B162, B168, B172, B174, B176, B183, B193, B199, B203, B205, B207, B213, B216, B223, B229, B236, B242, B246, B248, B250, B257, B267, B273, B277, B279, B281, B287, B290, B297, B303, B313, B329, B339, B342, B347, B349, B353, B360, B368, B374, B384, B400, B410, B413, B418, B420, B424, B431, B439, B445, B455, B471, B481, B484, B489, B491, B495, B502, B510, B516, B526, B542, B552, B555, B560, B562, B566, B573, B581, B587;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      150: goto B150;
      162: goto B162;
      168: goto B168;
      172: goto B172;
      174: goto B174;
      176: goto B176;
      183: goto B183;
      193: goto B193;
      199: goto B199;
      203: goto B203;
      205: goto B205;
      207: goto B207;
      213: goto B213;
      216: goto B216;
      223: goto B223;
      229: goto B229;
      236: goto B236;
      242: goto B242;
      246: goto B246;
      248: goto B248;
      250: goto B250;
      257: goto B257;
      267: goto B267;
      273: goto B273;
      277: goto B277;
      279: goto B279;
      281: goto B281;
      287: goto B287;
      290: goto B290;
      297: goto B297;
      303: goto B303;
      313: goto B313;
      329: goto B329;
      339: goto B339;
      342: goto B342;
      347: goto B347;
      349: goto B349;
      353: goto B353;
      360: goto B360;
      368: goto B368;
      374: goto B374;
      384: goto B384;
      400: goto B400;
      410: goto B410;
      413: goto B413;
      418: goto B418;
      420: goto B420;
      424: goto B424;
      431: goto B431;
      439: goto B439;
      445: goto B445;
      455: goto B455;
      471: goto B471;
      481: goto B481;
      484: goto B484;
      489: goto B489;
      491: goto B491;
      495: goto B495;
      502: goto B502;
      510: goto B510;
      516: goto B516;
      526: goto B526;
      542: goto B542;
      552: goto B552;
      555: goto B555;
      560: goto B560;
      562: goto B562;
      566: goto B566;
      573: goto B573;
      581: goto B581;
      587: goto B587;
    else D.Trap('invalid continuation') end;
  B150:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(229); goto B229 end else begin D.Step(162); goto B162 end;
  B162:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(172); goto B172 end end else begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(172); goto B172 end;
  B172:
    v1 := D.Argument();
    if v1=0 then begin D.Step(176); goto B176 end else begin D.Step(174); goto B174 end;
  B174:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B176:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(193); goto B193 end else begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(203); goto B203 end end else begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(203); goto B203 end;
  B203:
    v1 := D.Argument();
    if v1=0 then begin D.Step(207); goto B207 end else begin D.Step(205); goto B205 end;
  B205:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B207:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(216); goto B216 end else begin D.Step(213); goto B213 end;
  B213:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(216); goto B216 end;
  B216:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(587); goto B587 end else begin D.Step(223); goto B223 end;
  B223:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(587); goto B587 end;
  B229:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(303); goto B303 end else begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(246); goto B246 end end else begin D.Step(242); goto B242 end;
  B242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(246); goto B246 end;
  B246:
    v1 := D.Argument();
    if v1=0 then begin D.Step(250); goto B250 end else begin D.Step(248); goto B248 end;
  B248:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B250:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(267); goto B267 end else begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(277); goto B277 end end else begin D.Step(273); goto B273 end;
  B273:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(277); goto B277 end;
  B277:
    v1 := D.Argument();
    if v1=0 then begin D.Step(281); goto B281 end else begin D.Step(279); goto B279 end;
  B279:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B281:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(290); goto B290 end else begin D.Step(287); goto B287 end;
  B287:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(290); goto B290 end;
  B290:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(587); goto B587 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(587); goto B587 end;
  B303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+9);
    v6 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 313;
    D.Enter(4,D.Frame^);
    Exit;
  B313:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 329;
    D.Invoke(D.Target(3),10);
    Exit;
  B329:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(342); goto B342 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(342); goto B342 end;
  B342:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(349); goto B349 end else begin D.Step(347); goto B347 end;
  B347:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B349:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(374); goto B374 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(368); goto B368 end else begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(374); goto B374 end;
  B368:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+9);
    v6 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 384;
    D.Enter(4,D.Frame^);
    Exit;
  B384:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 400;
    D.Invoke(D.Target(3),10);
    Exit;
  B400:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(413); goto B413 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(420); goto B420 end else begin D.Step(418); goto B418 end;
  B418:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B420:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(445); goto B445 end else begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(439); goto B439 end else begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(445); goto B445 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+9);
    v6 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 455;
    D.Enter(4,D.Frame^);
    Exit;
  B455:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 471;
    D.Invoke(D.Target(3),10);
    Exit;
  B471:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(484); goto B484 end else begin D.Step(481); goto B481 end;
  B481:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(491); goto B491 end else begin D.Step(489); goto B489 end;
  B489:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B491:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(516); goto B516 end else begin D.Step(495); goto B495 end;
  B495:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(510); goto B510 end else begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(516); goto B516 end;
  B510:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+9);
    v6 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 526;
    D.Enter(4,D.Frame^);
    Exit;
  B526:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 542;
    D.Invoke(D.Target(3),10);
    Exit;
  B542:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(555); goto B555 end else begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(562); goto B562 end else begin D.Step(560); goto B560 end;
  B560:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B562:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(587); goto B587 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(581); goto B581 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(587); goto B587 end;
  B581:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(587); goto B587 end;
  B587:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B589, B606, B633, B636, B638, B639, B662, B672, B679, B686, B692, B701, B703, B708, B715, B723, B746, B748, B757;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      589: goto B589;
      606: goto B606;
      633: goto B633;
      636: goto B636;
      638: goto B638;
      639: goto B639;
      662: goto B662;
      672: goto B672;
      679: goto B679;
      686: goto B686;
      692: goto B692;
      701: goto B701;
      703: goto B703;
      708: goto B708;
      715: goto B715;
      723: goto B723;
      746: goto B746;
      748: goto B748;
      757: goto B757;
    else D.Trap('invalid continuation') end;
  B589:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 606;
    D.Invoke(D.Target(1),1);
    Exit;
  B606:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v2)+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(Int64(v8)+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^-1)];
    v16 := D.Words[D.Check(Int64(v15)+12)];
    D.Words[D.Check(Int64(v14)+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := Ord(v17 >= v18);
    if v19<>0 then begin D.ResultWord(1); begin D.Step(636); goto B636 end end else begin D.Step(633); goto B633 end;
  B633:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Argument();
    if v1=0 then begin D.Step(639); goto B639 end else begin D.Step(638); goto B638 end;
  B638:
    D.ReturnFrame();
    Exit;
  B639:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(D.Frame^+15)] := v10;
    v11 := Ord(v10 >= 0);
    if v11=0 then begin D.Step(757); goto B757 end else begin D.Step(662); goto B662 end;
  B662:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    D.Words[D.Check(D.Frame^+11)] := v5;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 679;
    D.Invoke(D.Target(3),16);
    Exit;
  B679:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 > v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(748); goto B748 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 692;
    D.Invoke(D.Target(3),1);
    Exit;
  B692:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 701;
    D.Enter(3,D.Frame^);
    Exit;
  B701:
    v1 := D.Argument();
    if v1=0 then begin D.Step(672); goto B672 end else begin D.Step(703); goto B703 end;
  B703:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(723); goto B723 end else begin D.Step(708); goto B708 end;
  B708:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 715;
    D.Invoke(D.Target(1),3);
    Exit;
  B715:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (7));
    D.ForwardWords(v2,v4,4);
    begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := LongInt(Int64(v9) + (3));
    v11 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v10)],v11);
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 746;
    D.Invoke(D.Target(3),5);
    Exit;
  B746:
    begin D.Step(672); goto B672 end;
  B748:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(662); goto B662 end else begin D.Step(757); goto B757 end;
  B757:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B758, B772, B774, B778, B780, B785, B791, B796, B802;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      758: goto B758;
      772: goto B772;
      774: goto B774;
      778: goto B778;
      780: goto B780;
      785: goto B785;
      791: goto B791;
      796: goto B796;
      802: goto B802;
    else D.Trap('invalid continuation') end;
  B758:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Abs(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Abs(v5);
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(774); goto B774 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(780); goto B780 end else begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B780:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(791); goto B791 end else begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(780); goto B780 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(802); goto B802 end else begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(780); goto B780 end;
  B802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B804, B826, B831, B833, B834, B846, B853, B860, B868, B874, B880, B883, B894, B902, B910, B918, B926, B934, B942, B950, B955, B958, B966, B972, B974, B982, B988, B990, B998, B1004, B1006, B1014, B1020, B1024, B1029, B1044, B1066, B1069, B1080, B1083, B1096, B1103, B1110, B1115, B1117, B1132, B1139, B1146, B1151, B1153, B1159, B1163, B1165, B1184, B1190, B1194, B1196, B1209, B1216, B1223, B1228, B1230, B1245, B1252, B1259, B1264, B1266, B1272, B1276, B1278, B1297, B1303, B1314;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      804: goto B804;
      826: goto B826;
      831: goto B831;
      833: goto B833;
      834: goto B834;
      846: goto B846;
      853: goto B853;
      860: goto B860;
      868: goto B868;
      874: goto B874;
      880: goto B880;
      883: goto B883;
      894: goto B894;
      902: goto B902;
      910: goto B910;
      918: goto B918;
      926: goto B926;
      934: goto B934;
      942: goto B942;
      950: goto B950;
      955: goto B955;
      958: goto B958;
      966: goto B966;
      972: goto B972;
      974: goto B974;
      982: goto B982;
      988: goto B988;
      990: goto B990;
      998: goto B998;
      1004: goto B1004;
      1006: goto B1006;
      1014: goto B1014;
      1020: goto B1020;
      1024: goto B1024;
      1029: goto B1029;
      1044: goto B1044;
      1066: goto B1066;
      1069: goto B1069;
      1080: goto B1080;
      1083: goto B1083;
      1096: goto B1096;
      1103: goto B1103;
      1110: goto B1110;
      1115: goto B1115;
      1117: goto B1117;
      1132: goto B1132;
      1139: goto B1139;
      1146: goto B1146;
      1151: goto B1151;
      1153: goto B1153;
      1159: goto B1159;
      1163: goto B1163;
      1165: goto B1165;
      1184: goto B1184;
      1190: goto B1190;
      1194: goto B1194;
      1196: goto B1196;
      1209: goto B1209;
      1216: goto B1216;
      1223: goto B1223;
      1228: goto B1228;
      1230: goto B1230;
      1245: goto B1245;
      1252: goto B1252;
      1259: goto B1259;
      1264: goto B1264;
      1266: goto B1266;
      1272: goto B1272;
      1276: goto B1276;
      1278: goto B1278;
      1297: goto B1297;
      1303: goto B1303;
      1314: goto B1314;
    else D.Trap('invalid continuation') end;
  B804:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+16)] := v4;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v6 >= v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(831); goto B831 end end else begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(831); goto B831 end;
  B831:
    v1 := D.Argument();
    if v1=0 then begin D.Step(834); goto B834 end else begin D.Step(833); goto B833 end;
  B833:
    D.ReturnFrame();
    Exit;
  B834:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1314); goto B1314 end else begin D.Step(846); goto B846 end;
  B846:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    D.Words[D.Check(D.Frame^+14)] := v5;
    begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 860;
    D.Invoke(D.Target(3),16);
    Exit;
  B860:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 > v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1303); goto B1303 end else begin D.Step(868); goto B868 end;
  B868:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 874;
    D.Invoke(D.Target(3),1);
    Exit;
  B874:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(883); goto B883 end else begin D.Step(880); goto B880 end;
  B880:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(883); goto B883 end;
  B883:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6=0 then begin D.Step(958); goto B958 end else begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(958); goto B958 end else begin D.Step(902); goto B902 end;
  B902:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(958); goto B958 end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(958); goto B958 end else begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(958); goto B958 end else begin D.Step(926); goto B926 end;
  B926:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(958); goto B958 end else begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(958); goto B958 end else begin D.Step(942); goto B942 end;
  B942:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(958); goto B958 end else begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 955;
    D.Invoke(D.Target(3),7);
    Exit;
  B955:
    begin D.Step(1297); goto B1297 end;
  B958:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(972); goto B972 end end else begin D.Step(966); goto B966 end;
  B966:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <= v4);
    D.ResultWord(v5);
    begin D.Step(972); goto B972 end;
  B972:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1020); goto B1020 end end else begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(988); goto B988 end end else begin D.Step(982); goto B982 end;
  B982:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1020); goto B1020 end end else begin D.Step(990); goto B990 end;
  B990:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1004); goto B1004 end end else begin D.Step(998); goto B998 end;
  B998:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <= v4);
    D.ResultWord(v5);
    begin D.Step(1004); goto B1004 end;
  B1004:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1020); goto B1020 end end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1014); goto B1014 end;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(1020); goto B1020 end;
  B1020:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1029;
    D.Invoke(D.Target(3),7);
    Exit;
  B1029:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1044;
    D.Enter(5,D.Frame^);
    Exit;
  B1044:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdQuot);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdQuot);
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := LongInt(Int64(v10) * (v11));
    v13 := LongInt(Int64(v9) + (v12));
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := Ord(v13 <> v15);
    if v16=0 then begin D.Step(1069); goto B1069 end else begin D.Step(1066); goto B1066 end;
  B1066:
    D.Trap('TRAP 72');
    Exit;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := Ord(v6 <> v8);
    if v9=0 then begin D.Step(1083); goto B1083 end else begin D.Step(1080); goto B1080 end;
  B1080:
    D.Trap('TRAP 72');
    Exit;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 < v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(1115); goto B1115 end end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1115); goto B1115 end end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1115); goto B1115 end end else begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1184); goto B1184 end else begin D.Step(1117); goto B1117 end;
  B1117:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 >= v7);
    if v8=0 then begin D.ResultWord(0); begin D.Step(1151); goto B1151 end end else begin D.Step(1132); goto B1132 end;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1151); goto B1151 end end else begin D.Step(1139); goto B1139 end;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1151); goto B1151 end end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    D.ResultWord(v4);
    begin D.Step(1151); goto B1151 end;
  B1151:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1163); goto B1163 end end else begin D.Step(1153); goto B1153 end;
  B1153:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1117); goto B1117 end else begin D.Step(1159); goto B1159 end;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 = v3);
    D.ResultWord(v4);
    begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1117); goto B1117 end else begin D.Step(1165); goto B1165 end;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1184;
    D.Invoke(D.Target(3),5);
    Exit;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1194); goto B1194 end end else begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1196); goto B1196 end;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 < v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(1228); goto B1228 end end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1228); goto B1228 end end else begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1228); goto B1228 end end else begin D.Step(1223); goto B1223 end;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(1228); goto B1228 end;
  B1228:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1230); goto B1230 end;
  B1230:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 >= v7);
    if v8=0 then begin D.ResultWord(0); begin D.Step(1264); goto B1264 end end else begin D.Step(1245); goto B1245 end;
  B1245:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1264); goto B1264 end end else begin D.Step(1252); goto B1252 end;
  B1252:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1264); goto B1264 end end else begin D.Step(1259); goto B1259 end;
  B1259:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    D.ResultWord(v4);
    begin D.Step(1264); goto B1264 end;
  B1264:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1276); goto B1276 end end else begin D.Step(1266); goto B1266 end;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1272); goto B1272 end;
  B1272:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 = v3);
    D.ResultWord(v4);
    begin D.Step(1276); goto B1276 end;
  B1276:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1278); goto B1278 end;
  B1278:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1297;
    D.Invoke(D.Target(3),5);
    Exit;
  B1297:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(853); goto B853 end;
  B1303:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(846); goto B846 end else begin D.Step(1314); goto B1314 end;
  B1314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (3));
    v11 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v10)],v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1333;
  begin
    case PC of
      1333: goto B1333;
    else D.Trap('invalid continuation') end;
  B1333:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..24: Routine4;
    150..587: Routine3;
    589..757: Routine1;
    758..802: Routine5;
    804..1314: Routine2;
    1333..1333: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
