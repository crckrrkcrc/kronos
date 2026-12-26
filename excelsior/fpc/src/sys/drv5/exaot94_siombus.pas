unit ExAot94_SIOmBUS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv5/SIOmBUS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init94(var Image: TCodeModule);
procedure Run94(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init94(var Image: TCodeModule);
  const DataBytes: array[0..187] of Byte = (
    83,73,79,109,66,85,83,0,9,0,0,0,14,0,0,0,12,0,0,0,13,0,0,0,2,0,0,0,255,255,255,255,
    255,255,255,255,255,255,255,255,11,0,0,0,10,0,0,0,105,4,0,0,101,4,0,0,101,4,0,0,85,4,0,0,
    94,4,0,0,88,4,0,0,91,4,0,0,101,4,0,0,97,4,0,0,101,4,0,0,105,4,0,0,237,4,0,0,
    64,4,0,0,223,4,0,0,106,4,0,0,134,4,0,0,176,4,0,0,64,0,0,0,189,0,0,0,16,1,0,0,
    215,1,0,0,127,2,0,0,31,3,0,0,131,3,0,0,170,3,0,0,242,3,0,0,41,4,0,0,29,0,0,0,
    4,0,0,0,28,0,0,0,4,0,0,0,27,0,0,0,4,0,0,0,23,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'SIOmBUS'; Path := Name+'.pas';
    Pool := 23; Procs := 16; Code := Procs;
    Multi := 4; Extra := 76;
    Globals := 36; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 55;
    Imports[2].Target := 56;
    Imports[3].Target := 58;
  end end;

procedure Run94(var PC: Integer; const D: TDirectContext);
  procedure Routine6;
  label B64, B78, B81;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52: LongInt;
  begin
    case PC of
      64: goto B64;
      78: goto B78;
      81: goto B81;
    else D.Trap('invalid continuation') end;
  B64:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(81); goto B81 end else begin D.Step(78); goto B78 end;
  B78:
    D.Trap('TRAP 74');
    Exit;
  B81:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    v3 := LongInt(Int64(1015824) + (v2));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(524288) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Global(13)];
    v8 := v6 and (v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Global(20)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := SarLongInt(v10,2 and 31);
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Global(18)] := v12;
    D.Words[D.Global(19)] := v12;
    v13 := D.Words[D.Global(18)];
    v14 := LongInt(Cardinal(v13) shl (2 and 31));
    D.Words[D.Global(21)] := v14;
    v15 := D.Words[D.Global(18)];
    v16 := LongInt(Cardinal(v15) shl (2 and 31));
    v17 := LongInt(Int64(v16) + (12));
    D.Words[D.Global(22)] := v17;
    v18 := D.Words[D.Global(19)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := LongInt(RorDWord(Cardinal(v19),16 and 31));
    v21 := D.Words[D.Global(13)];
    v22 := v20 and (v21);
    D.Words[D.Global(8)] := v22;
    v23 := D.Words[D.Global(19)];
    v24 := D.Words[D.Check(Int64(v23)+5)];
    v25 := D.Words[D.Global(13)];
    v26 := v24 and (v25);
    D.Words[D.Global(9)] := v26;
    v27 := D.Words[D.Global(19)];
    v28 := D.Words[D.Check(Int64(v27)+2)];
    v29 := LongInt(RorDWord(Cardinal(v28),16 and 31));
    v30 := D.Words[D.Global(13)];
    v31 := v29 and (v30);
    D.Words[D.Global(14)] := v31;
    v32 := D.Words[D.Global(19)];
    v33 := D.Words[D.Check(Int64(v32)+2)];
    v34 := D.Words[D.Global(13)];
    v35 := v33 and (v34);
    D.Words[D.Global(15)] := v35;
    v36 := D.Words[D.Global(19)];
    v37 := D.Words[D.Check(Int64(v36)+3)];
    v38 := LongInt(RorDWord(Cardinal(v37),16 and 31));
    v39 := D.Words[D.Global(13)];
    v40 := v38 and (v39);
    D.Words[D.Global(6)] := v40;
    v41 := D.Words[D.Global(19)];
    v42 := D.Words[D.Check(Int64(v41)+1)];
    v43 := D.Words[D.Global(13)];
    v44 := v42 and (v43);
    D.Words[D.Global(16)] := v44;
    v45 := D.Words[D.Global(8)];
    v46 := D.Words[D.Global(9)];
    v47 := LongInt(Int64(v45) - (v46));
    v48 := LongInt(Int64(v47) + (1));
    D.Words[D.Global(11)] := v48;
    v49 := D.Words[D.Global(14)];
    v50 := D.Words[D.Global(15)];
    v51 := LongInt(Int64(v49) - (v50));
    v52 := LongInt(Int64(v51) + (1));
    D.Words[D.Global(17)] := v52;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B189, B194, B202, B206, B234, B238;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      189: goto B189;
      194: goto B194;
      202: goto B202;
      206: goto B206;
      234: goto B234;
      238: goto B238;
    else D.Trap('invalid continuation') end;
  B189:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 194;
    D.Enter(6,D.Frame^);
    Exit;
  B194:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Global(22)];
    D.ResultWord(v3);
    begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(202); goto B202 end else begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Argument();
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Global(19)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Global(13)];
    v6 := v4 and not (v5);
    v7 := D.Words[D.Global(9)];
    v8 := v6 or (v7);
    D.Words[D.Check(Int64(v2)+4)] := v8;
    v9 := D.Words[D.Global(19)];
    v10 := D.Words[D.Global(19)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := D.Words[D.Global(13)];
    v13 := v11 and (v12);
    v14 := D.Words[D.Global(9)];
    v15 := LongInt(RolDWord(Cardinal(v14),16 and 31));
    v16 := v13 or (v15);
    v17 := v16 or (1);
    D.Words[D.Check(Int64(v9)+3)] := v17;
    v18 := D.Words[D.Global(21)];
    D.ResultWord(v18);
    begin D.Step(234); goto B234 end;
  B234:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(234); goto B234 end else begin D.Step(238); goto B238 end;
  B238:
    v1 := D.Argument();
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Global(19)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(13)];
    v6 := v4 and not (v5);
    v7 := D.Words[D.Global(15)];
    v8 := v6 or (v7);
    D.Words[D.Check(Int64(v2)+1)] := v8;
    v9 := D.Words[D.Global(19)];
    v10 := D.Words[D.Global(19)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Global(13)];
    v13 := v11 and (v12);
    v14 := D.Words[D.Global(15)];
    v15 := LongInt(RolDWord(Cardinal(v14),16 and 31));
    v16 := v13 or (v15);
    v17 := v16 or (1);
    D.Words[D.Check(Int64(v9)+0)] := v17;
    v18 := D.Words[D.Global(9)];
    D.Words[D.Global(6)] := v18;
    v19 := D.Words[D.Global(15)];
    D.Words[D.Global(16)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v20;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B272, B278, B282, B284, B285, B293, B297, B323, B333, B339, B348, B351, B356, B360, B364, B369, B372, B374, B377, B390, B395, B399, B403, B409, B420, B437, B448, B452;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      272: goto B272;
      278: goto B278;
      282: goto B282;
      284: goto B284;
      285: goto B285;
      293: goto B293;
      297: goto B297;
      323: goto B323;
      333: goto B333;
      339: goto B339;
      348: goto B348;
      351: goto B351;
      356: goto B356;
      360: goto B360;
      364: goto B364;
      369: goto B369;
      372: goto B372;
      374: goto B374;
      377: goto B377;
      390: goto B390;
      395: goto B395;
      399: goto B399;
      403: goto B403;
      409: goto B409;
      420: goto B420;
      437: goto B437;
      448: goto B448;
      452: goto B452;
    else D.Trap('invalid continuation') end;
  B272:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Global(5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(282); goto B282 end end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Argument();
    if v1=0 then begin D.Step(285); goto B285 end else begin D.Step(284); goto B284 end;
  B284:
    D.ReturnFrame();
    Exit;
  B285:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+13)] := v1;
    v3 := D.Words[D.Global(22)];
    D.ResultWord(v3);
    begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(293); goto B293 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Argument();
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(13)];
    v5 := v3 and (v4);
    D.Words[D.Global(10)] := v5;
    v6 := D.Words[D.Global(19)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(RorDWord(Cardinal(v7),16 and 31));
    v9 := D.Words[D.Global(13)];
    v10 := v8 and (v9);
    D.Words[D.Global(6)] := v10;
    v11 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v11,12)] := Byte(1);
    v12 := D.Words[D.Global(6)];
    v13 := D.Words[D.Global(10)];
    v14 := Ord(v12 >= v13);
    if v14=0 then begin D.Step(333); goto B333 end else begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(10)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v2) - (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    begin D.Step(339); goto B339 end;
  B333:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(351); goto B351 end else begin D.Step(348); goto B348 end;
  B348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(360); goto B360 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(364); goto B364 end;
  B360:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(374); goto B374 end end else begin D.Step(369); goto B369 end;
  B369:
    v1 := D.Words[D.Global(5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(374); goto B374 end end else begin D.Step(372); goto B372 end;
  B372:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(437); goto B437 end else begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v3 = 30);
    v5 := D.Words[D.Global(4)];
    v6 := Ord(v5=0);
    v7 := v4 and (v6);
    if v7=0 then begin D.Step(420); goto B420 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(399); goto B399 end else begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(403); goto B403 end;
  B399:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(437); goto B437 end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(13);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Global(6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+12)] := 10;
    begin D.Step(420); goto B420 end;
  B420:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Global(6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    begin D.Step(351); goto B351 end;
  B437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    Dec(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Global(22)];
    D.ResultWord(v8);
    begin D.Step(448); goto B448 end;
  B448:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(448); goto B448 end else begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Argument();
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Global(19)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Global(7)];
    v6 := v4 and not (v5);
    v7 := D.Words[D.Global(6)];
    v8 := LongInt(RolDWord(Cardinal(v7),16 and 31));
    v9 := v6 or (v8);
    v10 := v9 or (1);
    D.Words[D.Check(Int64(v2)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    D.Mask^ := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B471, B488, B492, B520, B523, B529, B540, B552, B557, B561, B565, B570, B573, B577, B587, B593, B598, B601, B607, B615, B619;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      471: goto B471;
      488: goto B488;
      492: goto B492;
      520: goto B520;
      523: goto B523;
      529: goto B529;
      540: goto B540;
      552: goto B552;
      557: goto B557;
      561: goto B561;
      565: goto B565;
      570: goto B570;
      573: goto B573;
      577: goto B577;
      587: goto B587;
      593: goto B593;
      598: goto B598;
      601: goto B601;
      607: goto B607;
      615: goto B615;
      619: goto B619;
    else D.Trap('invalid continuation') end;
  B471:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Mask^;
    v6 := v5 and not (3);
    D.Mask^ := v6;
    D.Words[D.Check(D.Frame^+9)] := v5;
    v7 := D.Words[D.Global(21)];
    D.ResultWord(v7);
    begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(488); goto B488 end else begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Argument();
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(RorDWord(Cardinal(v3),16 and 31));
    v5 := D.Words[D.Global(13)];
    v6 := v4 and (v5);
    D.Words[D.Global(12)] := v6;
    v7 := D.Words[D.Global(19)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Global(13)];
    v10 := v8 and (v9);
    D.Words[D.Global(16)] := v10;
    v11 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v11,0)] := Byte(1);
    v12 := D.Words[D.Global(12)];
    v13 := D.Words[D.Global(16)];
    v14 := Ord(v12 = v13);
    if v14=0 then begin D.Step(523); goto B523 end else begin D.Step(520); goto B520 end;
  B520:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B523:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(607); goto B607 end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(3)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(552); goto B552 end else begin D.Step(540); goto B540 end;
  B540:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v5)],1);
    begin D.Step(587); goto B587 end;
  B552:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(565); goto B565 end else begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(565); goto B565 end else begin D.Step(561); goto B561 end;
  B561:
    D.Words[D.Global(5)] := 1;
    begin D.Step(587); goto B587 end;
  B565:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(577); goto B577 end else begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(577); goto B577 end else begin D.Step(573); goto B573 end;
  B573:
    D.Words[D.Global(5)] := 0;
    begin D.Step(587); goto B587 end;
  B577:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v5)],1);
    begin D.Step(587); goto B587 end;
  B587:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(598); goto B598 end else begin D.Step(593); goto B593 end;
  B593:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Global(16)] := v1;
    begin D.Step(601); goto B601 end;
  B598:
    v1 := D.Global(16);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(601); goto B601 end;
  B601:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(523); goto B523 end else begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(21)];
    D.ResultWord(v5);
    begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(615); goto B615 end else begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Argument();
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Global(19)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(13)];
    v6 := v4 and not (v5);
    v7 := D.Words[D.Global(16)];
    v8 := v6 or (v7);
    D.Words[D.Check(Int64(v2)+1)] := v8;
    v9 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v9,0)] := Byte(1);
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B639, B649, B650, B652, B656, B684, B691, B699, B703, B710, B711, B716, B723, B728, B735, B736, B738, B739, B741, B745, B771, B781, B787, B793, B798;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      639: goto B639;
      649: goto B649;
      650: goto B650;
      652: goto B652;
      656: goto B656;
      684: goto B684;
      691: goto B691;
      699: goto B699;
      703: goto B703;
      710: goto B710;
      711: goto B711;
      716: goto B716;
      723: goto B723;
      728: goto B728;
      735: goto B735;
      736: goto B736;
      738: goto B738;
      739: goto B739;
      741: goto B741;
      745: goto B745;
      771: goto B771;
      781: goto B781;
      787: goto B787;
      793: goto B793;
      798: goto B798;
    else D.Trap('invalid continuation') end;
  B639:
    D.Reserve(2);
    v1 := D.Words[D.Global(26)];
    v2 := Ord(v1=0);
    D.Words[D.Global(26)] := v2;
    if v2=0 then begin D.Step(650); goto B650 end else begin D.Step(649); goto B649 end;
  B649:
    D.ReturnFrame();
    Exit;
  B650:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    begin D.Step(652); goto B652 end;
  B652:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(652); goto B652 end else begin D.Step(656); goto B656 end;
  B656:
    v1 := D.Argument();
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(RorDWord(Cardinal(v3),16 and 31));
    v5 := D.Words[D.Global(13)];
    v6 := v4 and (v5);
    D.Words[D.Global(12)] := v6;
    v7 := D.Words[D.Global(19)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Global(13)];
    v10 := v8 and (v9);
    D.Words[D.Global(16)] := v10;
    v11 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v11,0)] := Byte(1);
    v12 := D.Words[D.Global(12)];
    v13 := D.Words[D.Global(16)];
    v14 := Ord(v12 >= v13);
    if v14=0 then begin D.Step(691); goto B691 end else begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(16)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(699); goto B699 end;
  B691:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(12)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v1) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(711); goto B711 end else begin D.Step(703); goto B703 end;
  B703:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(711); goto B711 end else begin D.Step(710); goto B710 end;
  B710:
    D.ReturnFrame();
    Exit;
  B711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(728); goto B728 end else begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(728); goto B728 end else begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    PC := 728;
    D.Invoke(D.Target(4),12);
    Exit;
  B728:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(736); goto B736 end end else begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Argument();
    if v1=0 then begin D.Step(739); goto B739 end else begin D.Step(738); goto B738 end;
  B738:
    D.ReturnFrame();
    Exit;
  B739:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(741); goto B741 end else begin D.Step(745); goto B745 end;
  B745:
    v1 := D.Argument();
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(13)];
    v5 := v3 and (v4);
    D.Words[D.Global(10)] := v5;
    v6 := D.Words[D.Global(19)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(RorDWord(Cardinal(v7),16 and 31));
    v9 := D.Words[D.Global(13)];
    v10 := v8 and (v9);
    D.Words[D.Global(6)] := v10;
    v11 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v11,12)] := Byte(1);
    v12 := D.Words[D.Global(6)];
    v13 := D.Words[D.Global(10)];
    v14 := Ord(v12 >= v13);
    if v14=0 then begin D.Step(781); goto B781 end else begin D.Step(771); goto B771 end;
  B771:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(10)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v2) - (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(787); goto B787 end;
  B781:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(787); goto B787 end;
  B787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(798); goto B798 end else begin D.Step(793); goto B793 end;
  B793:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 798;
    D.Invoke(D.Target(4),12);
    Exit;
  B798:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B799, B819, B824, B831, B841, B848, B855, B880, B885, B889;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      799: goto B799;
      819: goto B819;
      824: goto B824;
      831: goto B831;
      841: goto B841;
      848: goto B848;
      855: goto B855;
      880: goto B880;
      885: goto B885;
      889: goto B889;
    else D.Trap('invalid continuation') end;
  B799:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Mask^;
    v9 := v8 and not (3);
    D.Mask^ := v9;
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(880); goto B880 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(25)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(848); goto B848 end else begin D.Step(831); goto B831 end;
  B831:
    v1 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Global(29)];
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 841;
    D.Invoke(D.Target(4),16);
    Exit;
  B841:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(880); goto B880 end else begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(25)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(819); goto B819 end else begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(24)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Global(24)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := v9 and (255);
    D.Words[D.Global(24)] := v10;
    begin D.Step(819); goto B819 end;
  B880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=0 then begin D.Step(889); goto B889 end else begin D.Step(885); goto B885 end;
  B885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    begin D.Step(889); goto B889 end;
  B889:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B899, B915, B924, B935;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      899: goto B899;
      915: goto B915;
      924: goto B924;
      935: goto B935;
    else D.Trap('invalid continuation') end;
  B899:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.Words[D.Global(24)];
    v5 := D.Words[D.Global(25)];
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(924); goto B924 end else begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Global(24)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    begin D.Step(935); goto B935 end;
  B924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(24)];
    v3 := D.Words[D.Global(25)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(256) - (v4));
    D.Words[D.Check(Int64(v1)+6)] := v5;
    begin D.Step(935); goto B935 end;
  B935:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B938, B962, B965, B977, B987, B992, B998, B1006;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      938: goto B938;
      962: goto B962;
      965: goto B965;
      977: goto B977;
      987: goto B987;
      992: goto B992;
      998: goto B998;
      1006: goto B1006;
    else D.Trap('invalid continuation') end;
  B938:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(Int64(v3)+19);
    v5 := KronosDivide(v4,20,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Mask^;
    v7 := v6 and not (3);
    D.Mask^ := v7;
    D.Words[D.Check(D.Frame^+5)] := v6;
    v8 := D.Words[D.Global(24)];
    v9 := D.Words[D.Global(25)];
    v10 := Ord(v8 <> v9);
    if v10=0 then begin D.Step(965); goto B965 end else begin D.Step(962); goto B962 end;
  B962:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B965:
    v1 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(29)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 977;
    D.Invoke(D.Target(4),16);
    Exit;
  B977:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.Step(992); goto B992 end else begin D.Step(987); goto B987 end;
  B987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1006); goto B1006 end else begin D.Step(998); goto B998 end;
  B998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483135;
    D.ReturnFrame();
    Exit;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1010, B1024, B1031, B1036, B1042, B1048, B1051, B1055;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1010: goto B1010;
      1024: goto B1024;
      1031: goto B1031;
      1036: goto B1036;
      1042: goto B1042;
      1048: goto B1048;
      1051: goto B1051;
      1055: goto B1055;
    else D.Trap('invalid continuation') end;
  B1010:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1031;
    D.Enter(8,D.Frame^);
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1048); goto B1048 end else begin D.Step(1036); goto B1036 end;
  B1036:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1042;
    D.Invoke(D.Target(4),16);
    Exit;
  B1042:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1055); goto B1055 end else begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    begin D.Step(1055); goto B1055 end;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1065;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1065: goto B1065;
    else D.Trap('invalid continuation') end;
  B1065:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := 34;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 1920;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+9)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+10)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1088, B1105, B1108, B1109, B1111, B1112, B1114, B1115, B1117, B1118, B1120, B1121, B1123, B1124, B1125, B1129;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1088: goto B1088;
      1105: goto B1105;
      1108: goto B1108;
      1109: goto B1109;
      1111: goto B1111;
      1112: goto B1112;
      1114: goto B1114;
      1115: goto B1115;
      1117: goto B1117;
      1118: goto B1118;
      1120: goto B1120;
      1121: goto B1121;
      1123: goto B1123;
      1124: goto B1124;
      1125: goto B1125;
      1129: goto B1129;
    else D.Trap('invalid continuation') end;
  B1088:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+12;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((v5>=0) and (v5<=10));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1105); goto B1105 end;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1108:
    D.ReturnFrame();
    Exit;
  B1109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1111;
    D.Enter(11,D.Frame^);
    Exit;
  B1111:
    D.ReturnFrame();
    Exit;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1114;
    D.Enter(13,D.Frame^);
    Exit;
  B1114:
    D.ReturnFrame();
    Exit;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1117;
    D.Enter(12,D.Frame^);
    Exit;
  B1117:
    D.ReturnFrame();
    Exit;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1120;
    D.Enter(14,D.Frame^);
    Exit;
  B1120:
    D.ReturnFrame();
    Exit;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1123;
    D.Enter(15,D.Frame^);
    Exit;
  B1123:
    D.ReturnFrame();
    Exit;
  B1124:
    v1 := D.Argument();
    begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(1129); goto B1129 end;
  B1129:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1130, B1138, B1142, B1149, B1155;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1130: goto B1130;
      1138: goto B1138;
      1142: goto B1142;
      1149: goto B1149;
      1155: goto B1155;
    else D.Trap('invalid continuation') end;
  B1130:
    D.Reserve(1);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1138); goto B1138 end;
  B1138:
    D.ResultWord(10);
    PC := 1142;
    D.Invoke(D.Target(4),8);
    Exit;
  B1142:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1138); goto B1138 end else begin D.Step(1149); goto B1149 end;
  B1149:
    v1 := D.Token(0,10);
    D.ResultWord(v1);
    PC := 1155;
    D.Invoke(D.Target(4),23);
    Exit;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1158, B1174, B1185, B1190, B1195, B1197;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1158: goto B1158;
      1174: goto B1174;
      1185: goto B1185;
      1190: goto B1190;
      1195: goto B1195;
      1197: goto B1197;
    else D.Trap('invalid continuation') end;
  B1158:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Mask^;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1174); goto B1174 end;
  B1174:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1185;
    D.Enter(9,D.Frame^);
    Exit;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    PC := 1195;
    D.Invoke(D.Target(4),15);
    Exit;
  B1195:
    begin D.Step(1174); goto B1174 end;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1200, B1223, B1239, B1244;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1200: goto B1200;
      1223: goto B1223;
      1239: goto B1239;
      1244: goto B1244;
    else D.Trap('invalid continuation') end;
  B1200:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v4 := D.Words[D.Global(25)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := v5 and (255);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Global(24)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(1244); goto B1244 end else begin D.Step(1223); goto B1223 end;
  B1223:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(25)] := v4;
    v5 := D.Words[D.Global(29)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(1244); goto B1244 end else begin D.Step(1239); goto B1239 end;
  B1239:
    v1 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    PC := 1244;
    D.Invoke(D.Target(4),12);
    Exit;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1247, B1252, B1258;
  var v1, v2: LongInt;
  begin
    case PC of
      1247: goto B1247;
      1252: goto B1252;
      1258: goto B1258;
    else D.Trap('invalid continuation') end;
  B1247:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1252;
    D.Enter(7,D.Frame^);
    Exit;
  B1252:
    v1 := D.Token(0,10);
    D.ResultWord(v1);
    PC := 1258;
    D.Invoke(D.Target(4),22);
    Exit;
  B1258:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1261, B1313, B1320, B1327, B1329, B1332, B1338, B1344, B1347;
  var v1, v2: LongInt;
  begin
    case PC of
      1261: goto B1261;
      1313: goto B1313;
      1320: goto B1320;
      1327: goto B1327;
      1329: goto B1329;
      1332: goto B1332;
      1338: goto B1338;
      1344: goto B1344;
      1347: goto B1347;
    else D.Trap('invalid continuation') end;
  B1261:
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(24)] := 0;
    D.Words[D.Global(25)] := 0;
    D.Words[D.Global(26)] := 1;
    D.Words[D.Global(4)] := 1;
    D.Words[D.Global(2)] := 17;
    D.Words[D.Global(3)] := 19;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(7)] := -65536;
    D.Words[D.Global(13)] := 65535;
    D.Words[D.Global(20)] := 770048;
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 1313;
    D.Invoke(D.Target(4),11);
    Exit;
  B1313:
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 1320;
    D.Invoke(D.Target(4),11);
    Exit;
  B1320:
    v1 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 1327;
    D.Invoke(D.Target(4),11);
    Exit;
  B1327:
    D.ResultWord(0);
    PC := 1329;
    D.Enter(6,D.Frame^);
    Exit;
  B1329:
    PC := 1332;
    D.Invoke(D.Target(4),33);
    Exit;
  B1332:
    v1 := D.Token(0,3);
    D.ResultWord(v1);
    PC := 1338;
    D.Invoke(D.Target(4),40);
    Exit;
  B1338:
    v1 := D.Argument();
    D.Words[D.Global(30)] := v1;
    v2 := D.Words[D.Global(30)];
    if v2=0 then begin D.Step(1347); goto B1347 end else begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Words[D.Global(30)];
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1347:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..81: Routine6;
    189..238: Routine7;
    272..452: Routine8;
    471..619: Routine9;
    639..798: Routine10;
    799..889: Routine11;
    899..935: Routine12;
    938..1006: Routine13;
    1010..1055: Routine14;
    1065..1065: Routine15;
    1088..1129: Routine1;
    1130..1155: Routine3;
    1158..1197: Routine4;
    1200..1244: Routine5;
    1247..1258: Routine2;
    1261..1347: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
