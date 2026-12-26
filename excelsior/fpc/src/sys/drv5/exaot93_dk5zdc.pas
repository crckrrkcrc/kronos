unit ExAot93_DK5ZDC;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv5/DK5ZDC.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init93(var Image: TCodeModule);
procedure Run93(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init93(var Image: TCodeModule);
  const DataBytes: array[0..411] of Byte = (
    68,75,53,90,68,67,0,0,1,0,0,128,1,0,0,128,1,0,0,128,1,0,0,128,1,8,0,128,1,0,2,128,
    1,1,0,128,1,0,0,128,1,0,1,128,1,0,4,128,134,0,0,0,1,0,0,128,1,128,0,128,1,64,0,128,
    1,32,0,128,1,0,8,128,1,0,0,128,1,8,0,128,1,16,0,128,1,32,0,128,1,128,0,128,1,1,0,128,
    1,4,0,128,1,0,0,128,177,8,0,0,203,8,0,0,182,8,0,0,135,8,0,0,146,8,0,0,146,8,0,0,
    140,8,0,0,76,8,0,0,81,8,0,0,86,8,0,0,156,15,0,0,161,15,0,0,186,15,0,0,186,15,0,0,
    186,15,0,0,175,15,0,0,170,15,0,0,191,15,0,0,166,15,0,0,180,15,0,0,151,15,0,0,191,15,0,0,
    24,16,0,0,28,16,0,0,55,16,0,0,55,16,0,0,55,16,0,0,44,16,0,0,39,16,0,0,32,16,0,0,
    36,16,0,0,49,16,0,0,19,16,0,0,60,16,0,0,0,0,0,0,102,100,48,0,0,0,0,0,119,100,48,0,
    0,0,0,0,103,17,0,0,144,0,0,0,161,0,0,0,180,0,0,0,199,0,0,0,37,1,0,0,147,1,0,0,
    163,1,0,0,242,1,0,0,178,2,0,0,186,3,0,0,124,4,0,0,147,4,0,0,76,5,0,0,99,5,0,0,
    228,5,0,0,149,6,0,0,94,7,0,0,233,9,0,0,30,8,0,0,204,8,0,0,229,8,0,0,116,9,0,0,
    136,10,0,0,107,11,0,0,174,11,0,0,69,12,0,0,241,11,0,0,221,13,0,0,31,14,0,0,112,14,0,0,
    108,15,0,0,232,15,0,0,100,16,0,0,84,16,0,0,215,16,0,0,2,0,0,0,77,0,0,0);

  begin with Image do begin
    Name := 'DK5ZDC'; Path := Name+'.pas';
    Pool := 65; Procs := 36; Code := Procs;
    Multi := 1; Extra := 77;
    Globals := 19; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 43;
    Imports[1].Target := 46;
    Imports[2].Target := 50;
    Imports[3].Target := 58;
    Imports[4].Target := 0;
    Imports[5].Target := 56;
    Imports[6].Target := 55;
  end end;

procedure Run93(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B144, B154, B158, B160;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      144: goto B144;
      154: goto B154;
      158: goto B158;
      160: goto B160;
    else D.Trap('invalid continuation') end;
  B144:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (255);
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := v3 or (v5);
    if v6=0 then begin D.Step(160); goto B160 end else begin D.Step(154); goto B154 end;
  B154:
    D.ResultWord(0);
    PC := 158;
    D.Invoke(D.Target(3),8);
    Exit;
  B158:
    begin D.Step(144); goto B144 end;
  B160:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B161, B170, B179;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      161: goto B161;
      170: goto B170;
      179: goto B179;
    else D.Trap('invalid continuation') end;
  B161:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := 767;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+0)] := 5;
    PC := 170;
    D.Enter(1,D.Frame^);
    Exit;
  B170:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65280);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(161); goto B161 end else begin D.Step(179); goto B179 end;
  B179:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B180, B189, B197, B198;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      180: goto B180;
      189: goto B189;
      197: goto B197;
      198: goto B198;
    else D.Trap('invalid continuation') end;
  B180:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := 1279;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+0)] := 5;
    PC := 189;
    D.Enter(1,D.Frame^);
    Exit;
  B189:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65280);
    if v3=0 then begin D.Step(198); goto B198 end else begin D.Step(197); goto B197 end;
  B197:
    PC := 198;
    D.Enter(2,D.Frame^);
    Exit;
  B198:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B199, B224, B238, B243, B255, B265, B270, B278, B291;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      199: goto B199;
      224: goto B224;
      238: goto B238;
      243: goto B243;
      255: goto B255;
      265: goto B265;
      270: goto B270;
      278: goto B278;
      291: goto B291;
    else D.Trap('invalid continuation') end;
  B199:
    D.Reserve(4);
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RorDWord(Cardinal(v6),8 and 31));
    v8 := v7 and (65280);
    v9 := v4 or (v8);
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := v9 and (64);
    if v10=0 then begin D.Step(255); goto B255 end else begin D.Step(224); goto B224 end;
  B224:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(255); goto B255 end else begin D.Step(238); goto B238 end;
  B238:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 6);
    if v2=0 then begin D.Step(255); goto B255 end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(Int64(v4)+Int64(v5)*11);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and not (1);
    D.Words[D.Check(Int64(v3)+0)] := v8;
    begin D.Step(255); goto B255 end;
  B255:
    D.Words[D.Check(D.Frame^+5)] := -2147483647;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(278); goto B278 end else begin D.Step(270); goto B270 end;
  B270:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := v1 or (v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(265); goto B265 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B293, B309, B323, B328, B334, B346, B352, B365, B375, B380, B388, B401;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      293: goto B293;
      309: goto B309;
      323: goto B323;
      328: goto B328;
      334: goto B334;
      346: goto B346;
      352: goto B352;
      365: goto B365;
      375: goto B375;
      380: goto B380;
      388: goto B388;
      401: goto B401;
    else D.Trap('invalid continuation') end;
  B293:
    D.Reserve(4);
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := v4 and (96);
    if v5=0 then begin D.Step(365); goto B365 end else begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(365); goto B365 end else begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 6);
    if v2=0 then begin D.Step(365); goto B365 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(346); goto B346 end else begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(Int64(v4)+Int64(v5)*11);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and not (1);
    D.Words[D.Check(Int64(v3)+0)] := v8;
    begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (64);
    if v2=0 then begin D.Step(365); goto B365 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(Int64(v4)+Int64(v5)*11);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and not (64);
    D.Words[D.Check(Int64(v3)+0)] := v8;
    begin D.Step(365); goto B365 end;
  B365:
    D.Words[D.Check(D.Frame^+5)] := -2147483647;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 6;
    begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(388); goto B388 end else begin D.Step(380); goto B380 end;
  B380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+18;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := v1 or (v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(375); goto B375 end else begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B403, B415, B416, B417, B418;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      403: goto B403;
      415: goto B415;
      416: goto B416;
      417: goto B417;
      418: goto B418;
    else D.Trap('invalid continuation') end;
  B403:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    v4 := v3 and (255);
    v5 := Ord(v4 < 4);
    if v5=0 then begin D.Step(417); goto B417 end else begin D.Step(415); goto B415 end;
  B415:
    PC := 416;
    D.Enter(5,D.Frame^);
    Exit;
  B416:
    D.ReturnFrame();
    Exit;
  B417:
    PC := 418;
    D.Enter(4,D.Frame^);
    Exit;
  B418:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B419, B424, B438, B448, B457, B458, B463, B468, B473, B478, B481, B482, B487, B496, B497;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      419: goto B419;
      424: goto B424;
      438: goto B438;
      448: goto B448;
      457: goto B457;
      458: goto B458;
      463: goto B463;
      468: goto B468;
      473: goto B473;
      478: goto B478;
      481: goto B481;
      482: goto B482;
      487: goto B487;
      496: goto B496;
      497: goto B497;
    else D.Trap('invalid continuation') end;
  B419:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 424;
    D.Enter(1,D.Frame^);
    Exit;
  B424:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    v4 := v3 and (255);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(448); goto B448 end else begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 or (-2147352575);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(448); goto B448 end;
  B448:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(458); goto B458 end else begin D.Step(457); goto B457 end;
  B457:
    D.ReturnFrame();
    Exit;
  B458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(473); goto B473 end else begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 468;
    D.Enter(5,D.Frame^);
    Exit;
  B468:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    begin D.Step(481); goto B481 end;
  B473:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 478;
    D.Enter(4,D.Frame^);
    Exit;
  B478:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    begin D.Step(481); goto B481 end;
  B481:
    PC := 482;
    D.Enter(2,D.Frame^);
    Exit;
  B482:
    D.ResultWord(50);
    PC := 487;
    D.Invoke(D.Target(3),8);
    Exit;
  B487:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65280);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(481); goto B481 end else begin D.Step(496); goto B496 end;
  B496:
    PC := 497;
    D.Enter(3,D.Frame^);
    Exit;
  B497:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B498, B540, B544, B545, B558, B566, B578, B588, B593, B598, B604, B610, B614, B619, B628, B635;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      498: goto B498;
      540: goto B540;
      544: goto B544;
      545: goto B545;
      558: goto B558;
      566: goto B566;
      578: goto B578;
      588: goto B588;
      593: goto B593;
      598: goto B598;
      604: goto B604;
      610: goto B610;
      614: goto B614;
      619: goto B619;
      628: goto B628;
      635: goto B635;
    else D.Trap('invalid continuation') end;
  B498:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(Int64(v4)+Int64(v5)*11);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Global(8)];
    v9 := LongInt(Int64(v8) - (524288));
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v11)+0)] := 0;
    v12 := D.Words[D.Global(3)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := 2815 or (v14);
    D.Words[D.Check(Int64(v12)+0)] := v15;
    v16 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v16)+0)] := 5;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 540;
    D.Enter(7,D.Frame^);
    Exit;
  B540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(545); goto B545 end else begin D.Step(544); goto B544 end;
  B544:
    D.ReturnFrame();
    Exit;
  B545:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 >= 4);
    if v6=0 then begin D.Step(566); goto B566 end else begin D.Step(558); goto B558 end;
  B558:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 or (4);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(614); goto B614 end;
  B566:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 or (2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := v4 and (128);
    if v5=0 then begin D.Step(598); goto B598 end else begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := 77;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 and (64);
    if v3=0 then begin D.Step(593); goto B593 end else begin D.Step(588); goto B588 end;
  B588:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+5)] := 1;
    begin D.Step(614); goto B614 end;
  B593:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+5)] := 2;
    begin D.Step(614); goto B614 end;
  B598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(610); goto B610 end else begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := 40;
    begin D.Step(614); goto B614 end;
  B610:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := 80;
    begin D.Step(614); goto B614 end;
  B614:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(628); goto B628 end else begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 or (64);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(635); goto B635 end;
  B628:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (64);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(635); goto B635 end;
  B635:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (255);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(RorDWord(Cardinal(v7),8 and 31));
    v9 := v8 and (255);
    D.Words[D.Check(Int64(v5)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(RolDWord(Cardinal(v12),8 and 31));
    v14 := v13 and (255);
    v15 := LongInt(Int64(v14) + (7));
    D.Words[D.Check(Int64(v10)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := LongInt(RolDWord(Cardinal(1),v18 and 31));
    D.Words[D.Check(Int64(v16)+3)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(Int64(v20)+7)];
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+6)];
    v24 := LongInt(Int64(v21) - (v23));
    v25 := LongInt(Int64(v24) + (1));
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Words[D.Check(Int64(v26)+5)];
    v28 := LongInt(Int64(v25) * (v27));
    v29 := D.Words[D.Check(D.Frame^+7)];
    v30 := D.Words[D.Check(Int64(v29)+4)];
    v31 := LongInt(Int64(v28) * (v30));
    v32 := D.Words[D.Check(D.Frame^+7)];
    v33 := D.Words[D.Check(Int64(v32)+8)];
    v34 := LongInt(Int64(v31) - (v33));
    D.Words[D.Check(Int64(v20)+1)] := v34;
    v35 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v35)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B690, B732, B736, B737, B750, B776, B781, B789, B795, B801, B814, B821, B826, B844, B849, B851, B858, B863, B865, B867, B889, B894, B900, B953;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      690: goto B690;
      732: goto B732;
      736: goto B736;
      737: goto B737;
      750: goto B750;
      776: goto B776;
      781: goto B781;
      789: goto B789;
      795: goto B795;
      801: goto B801;
      814: goto B814;
      821: goto B821;
      826: goto B826;
      844: goto B844;
      849: goto B849;
      851: goto B851;
      858: goto B858;
      863: goto B863;
      865: goto B865;
      867: goto B867;
      889: goto B889;
      894: goto B894;
      900: goto B900;
      953: goto B953;
    else D.Trap('invalid continuation') end;
  B690:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(Int64(v4)+Int64(v5)*11);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Global(8)];
    v9 := LongInt(Int64(v8) - (524288));
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v11)+0)] := 0;
    v12 := D.Words[D.Global(3)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := 2815 or (v14);
    D.Words[D.Check(Int64(v12)+0)] := v15;
    v16 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v16)+0)] := 5;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 732;
    D.Enter(7,D.Frame^);
    Exit;
  B732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(737); goto B737 end else begin D.Step(736); goto B736 end;
  B736:
    D.ReturnFrame();
    Exit;
  B737:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 >= 4);
    if v6=0 then begin D.Step(801); goto B801 end else begin D.Step(750); goto B750 end;
  B750:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+7)] := 15;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+2)] := 9;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+3)] := 512;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v6 = 697);
    if v7=0 then begin D.Step(781); goto B781 end else begin D.Step(776); goto B776 end;
  B776:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    begin D.Step(867); goto B867 end;
  B781:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 612);
    if v3=0 then begin D.Step(795); goto B795 end else begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+9)] := 32;
    begin D.Step(867); goto B867 end;
  B795:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+9)] := 255;
    begin D.Step(867); goto B867 end;
  B801:
    D.Words[D.Check(D.Frame^+7)] := 255;
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 40);
    if v4=0 then begin D.Step(821); goto B821 end else begin D.Step(814); goto B814 end;
  B814:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 or (32);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(826); goto B826 end;
  B821:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(RolDWord(Cardinal(v6),v8 and 31));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := Ord(v11 = 77);
    if v12=0 then begin D.ResultWord(0); begin D.Step(849); goto B849 end end else begin D.Step(844); goto B844 end;
  B844:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 4096);
    D.ResultWord(v2);
    begin D.Step(849); goto B849 end;
  B849:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(863); goto B863 end end else begin D.Step(851); goto B851 end;
  B851:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 77);
    if v3=0 then begin D.Step(867); goto B867 end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 3000);
    D.ResultWord(v2);
    begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Argument();
    if v1=0 then begin D.Step(867); goto B867 end else begin D.Step(865); goto B865 end;
  B865:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(867); goto B867 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v6) * (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v9) * (v11));
    D.Words[D.Check(Int64(v1)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := Ord(v14 >= v16);
    if v17=0 then begin D.Step(894); goto B894 end else begin D.Step(889); goto B889 end;
  B889:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(900); goto B900 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    Dec(D.Words[D.Check(v2)],v4);
    begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(RolDWord(Cardinal(v5),8 and 31));
    v7 := v3 or (v6);
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := LongInt(RolDWord(Cardinal(v9),16 and 31));
    v11 := v7 or (v10);
    D.Words[D.Check(Int64(v1)+0)] := v11;
    v12 := D.Words[D.Global(4)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(RolDWord(Cardinal(v14),8 and 31));
    v16 := v13 or (v15);
    v17 := v16 or (0);
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    v20 := LongInt(Int64(v19) - (7));
    v21 := LongInt(RorDWord(Cardinal(v20),8 and 31));
    v22 := v17 or (v21);
    D.Words[D.Check(Int64(v12)+0)] := v22;
    v23 := D.Words[D.Global(3)];
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := LongInt(RolDWord(Cardinal(v24),16 and 31));
    v26 := 3071 or (v25);
    v27 := v26 or (-16777216);
    D.Words[D.Check(Int64(v23)+0)] := v27;
    v28 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v28)+0)] := 5;
    v29 := D.Words[D.Check(D.Frame^+5)];
    v30 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v29);
    D.ResultWord(v30);
    PC := 953;
    D.Enter(7,D.Frame^);
    Exit;
  B953:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B954, B971, B972, B999, B1008, B1012, B1014, B1024, B1029, B1089, B1093, B1094, B1103, B1107, B1115, B1116, B1130, B1141;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      954: goto B954;
      971: goto B971;
      972: goto B972;
      999: goto B999;
      1008: goto B1008;
      1012: goto B1012;
      1014: goto B1014;
      1024: goto B1024;
      1029: goto B1029;
      1089: goto B1089;
      1093: goto B1093;
      1094: goto B1094;
      1103: goto B1103;
      1107: goto B1107;
      1115: goto B1115;
      1116: goto B1116;
      1130: goto B1130;
      1141: goto B1141;
    else D.Trap('invalid continuation') end;
  B954:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7 <= 0);
    if v8=0 then begin D.Step(972); goto B972 end else begin D.Step(971); goto B971 end;
  B971:
    D.ReturnFrame();
    Exit;
  B972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := SarLongInt(v7,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v8,v10,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := v12 and (15);
    D.Words[D.Check(D.Frame^+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v14,v16,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v17;
    begin D.Step(999); goto B999 end;
  B999:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 524288);
    if v2=0 then begin D.Step(1012); goto B1012 end else begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1014); goto B1014 end;
  B1012:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1014); goto B1014 end;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 > 16);
    if v5=0 then begin D.Step(1029); goto B1029 end else begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(16) - (v1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(1029); goto B1029 end;
  B1029:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Cardinal(v1) shl (7 and 31));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (524288));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Cardinal(v10) shl (4 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(RolDWord(Cardinal(v13),8 and 31));
    v15 := v12 or (v14);
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := LongInt(RolDWord(Cardinal(v16),18 and 31));
    v18 := v15 or (v17);
    D.Words[D.Check(Int64(v7)+0)] := v18;
    v19 := D.Words[D.Global(3)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(RolDWord(Cardinal(v21),16 and 31));
    v23 := 1535 or (v22);
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := v24 and (255);
    v26 := LongInt(RorDWord(Cardinal(v25),8 and 31));
    v27 := v23 or (v26);
    D.Words[D.Check(Int64(v19)+0)] := v27;
    v28 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v28)+0)] := 5;
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := D.Words[D.Check(Int64(v29)+1)];
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := LongInt(Int64(v31) + (2));
    D.ResultWord(v30);
    D.ResultWord(v32);
    PC := 1089;
    D.Enter(7,D.Frame^);
    Exit;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1093); goto B1093 end;
  B1093:
    D.ReturnFrame();
    Exit;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 524288);
    if v2=0 then begin D.Step(1107); goto B1107 end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(1107); goto B1107 end;
  B1107:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1116); goto B1116 end else begin D.Step(1115); goto B1115 end;
  B1115:
    D.ReturnFrame();
    Exit;
  B1116:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 16);
    if v6=0 then begin D.Step(999); goto B999 end else begin D.Step(1130); goto B1130 end;
  B1130:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(999); goto B999 end else begin D.Step(1141); goto B1141 end;
  B1141:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(999); goto B999 end;
  end;
  procedure Routine11;
  label B1148, B1153, B1158, B1166, B1168, B1170;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1148: goto B1148;
      1153: goto B1153;
      1158: goto B1158;
      1166: goto B1166;
      1168: goto B1168;
      1170: goto B1170;
    else D.Trap('invalid continuation') end;
  B1148:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 4;
    begin D.Step(1153); goto B1153 end;
  B1153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1158;
    D.Enter(10,D.Frame^);
    Exit;
  B1158:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1168); goto B1168 end end else begin D.Step(1166); goto B1166 end;
  B1166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1168); goto B1168 end;
  B1168:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1153); goto B1153 end else begin D.Step(1170); goto B1170 end;
  B1170:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1171, B1188, B1189, B1216, B1226, B1231, B1244, B1248, B1254, B1310, B1314, B1315, B1323, B1324, B1338, B1349;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      1171: goto B1171;
      1188: goto B1188;
      1189: goto B1189;
      1216: goto B1216;
      1226: goto B1226;
      1231: goto B1231;
      1244: goto B1244;
      1248: goto B1248;
      1254: goto B1254;
      1310: goto B1310;
      1314: goto B1314;
      1315: goto B1315;
      1323: goto B1323;
      1324: goto B1324;
      1338: goto B1338;
      1349: goto B1349;
    else D.Trap('invalid continuation') end;
  B1171:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7 <= 0);
    if v8=0 then begin D.Step(1189); goto B1189 end else begin D.Step(1188); goto B1188 end;
  B1188:
    D.ReturnFrame();
    Exit;
  B1189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := SarLongInt(v7,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v8,v10,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := v12 and (15);
    D.Words[D.Check(D.Frame^+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v14,v16,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v17;
    begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 > 16);
    if v5=0 then begin D.Step(1231); goto B1231 end else begin D.Step(1226); goto B1226 end;
  B1226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(16) - (v1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Cardinal(v1) shl (7 and 31));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3 >= 524288);
    if v4=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1254); goto B1254 end;
  B1248:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (524288));
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := SarLongInt(v6,8 and 31);
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Cardinal(v8) shl (4 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(RolDWord(Cardinal(v11),8 and 31));
    v13 := v10 or (v12);
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := LongInt(RolDWord(Cardinal(v14),18 and 31));
    v16 := v13 or (v15);
    D.Words[D.Check(Int64(v5)+0)] := v16;
    v17 := D.Words[D.Global(3)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := LongInt(RolDWord(Cardinal(v19),16 and 31));
    v21 := 1791 or (v20);
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := v22 and (255);
    v24 := LongInt(RorDWord(Cardinal(v23),8 and 31));
    v25 := v21 or (v24);
    D.Words[D.Check(Int64(v17)+0)] := v25;
    v26 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v26)+0)] := 5;
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(Int64(v27)+1)];
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := LongInt(Int64(v29) + (2));
    D.ResultWord(v28);
    D.ResultWord(v30);
    PC := 1310;
    D.Enter(7,D.Frame^);
    Exit;
  B1310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1315); goto B1315 end else begin D.Step(1314); goto B1314 end;
  B1314:
    D.ReturnFrame();
    Exit;
  B1315:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1323); goto B1323 end;
  B1323:
    D.ReturnFrame();
    Exit;
  B1324:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 16);
    if v6=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1338); goto B1338 end;
  B1338:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1349); goto B1349 end;
  B1349:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1216); goto B1216 end;
  end;
  procedure Routine13;
  label B1356, B1361, B1366, B1374, B1376, B1378;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1356: goto B1356;
      1361: goto B1361;
      1366: goto B1366;
      1374: goto B1374;
      1376: goto B1376;
      1378: goto B1378;
    else D.Trap('invalid continuation') end;
  B1356:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 4;
    begin D.Step(1361); goto B1361 end;
  B1361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1366;
    D.Enter(12,D.Frame^);
    Exit;
  B1366:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1376); goto B1376 end end else begin D.Step(1374); goto B1374 end;
  B1374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1376); goto B1376 end;
  B1376:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1361); goto B1361 end else begin D.Step(1378); goto B1378 end;
  B1378:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1379, B1390, B1404, B1410, B1418, B1423, B1429, B1433, B1446, B1451, B1460, B1466, B1491, B1497, B1507;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1379: goto B1379;
      1390: goto B1390;
      1404: goto B1404;
      1410: goto B1410;
      1418: goto B1418;
      1423: goto B1423;
      1429: goto B1429;
      1433: goto B1433;
      1446: goto B1446;
      1451: goto B1451;
      1460: goto B1460;
      1466: goto B1466;
      1491: goto B1491;
      1497: goto B1497;
      1507: goto B1507;
    else D.Trap('invalid continuation') end;
  B1379:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1390); goto B1390 end else begin D.Step(1404); goto B1404 end;
  B1404:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := -(1);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1433); goto B1433 end else begin D.Step(1418); goto B1418 end;
  B1418:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 15);
    if v2=0 then begin D.Step(1429); goto B1429 end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1410); goto B1410 end;
  B1429:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1410); goto B1410 end;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (3));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 > 15);
    if v6=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1446); goto B1446 end;
  B1446:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (16));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1410); goto B1410 end else begin D.Step(1460); goto B1460 end;
  B1460:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(1466); goto B1466 end;
  B1466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v8);
    v9 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(1466); goto B1466 end else begin D.Step(1491); goto B1491 end;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 63);
    if v2=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1497); goto B1497 end;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(255);
    v3 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(1491); goto B1491 end;
  B1507:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1508, B1517, B1524, B1533, B1539, B1544, B1546, B1551, B1562, B1564, B1578, B1579, B1590, B1595, B1684;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48: LongInt;
  begin
    case PC of
      1508: goto B1508;
      1517: goto B1517;
      1524: goto B1524;
      1533: goto B1533;
      1539: goto B1539;
      1544: goto B1544;
      1546: goto B1546;
      1551: goto B1551;
      1562: goto B1562;
      1564: goto B1564;
      1578: goto B1578;
      1579: goto B1579;
      1590: goto B1590;
      1595: goto B1595;
      1684: goto B1684;
    else D.Trap('invalid continuation') end;
  B1508:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1517); goto B1517 end;
  B1517:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 68);
    if v3=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1524); goto B1524 end;
  B1524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 68;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 129;
    D.ReturnFrame();
    Exit;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1544); goto B1544 end end else begin D.Step(1539); goto B1539 end;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 68);
    D.ResultWord(v3);
    begin D.Step(1544); goto B1544 end;
  B1544:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1551); goto B1551 end else begin D.Step(1546); goto B1546 end;
  B1546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(1579); goto B1579 end else begin D.Step(1562); goto B1562 end;
  B1562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1564;
    D.Enter(14,D.Frame^);
    Exit;
  B1564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 1296450647;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1578;
    D.Enter(9,D.Frame^);
    Exit;
  B1578:
    D.ReturnFrame();
    Exit;
  B1579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 1296450647);
    if v4=0 then begin D.Step(1595); goto B1595 end else begin D.Step(1590); goto B1590 end;
  B1590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B1595:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(Int64(v1)+Int64(v3)*11);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(v11) + (1));
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v6,v12,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v17,v19,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v20;
    v21 := D.Words[D.Global(8)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v21,v22,16);
    v23 := D.Words[D.Global(7)];
    v24 := D.Words[D.Global(8)];
    v25 := LongInt(Int64(v24) - (524288));
    v26 := LongInt(Cardinal(v25) shl (2 and 31));
    D.Words[D.Check(Int64(v23)+0)] := v26;
    v27 := D.Words[D.Global(4)];
    v28 := D.Words[D.Check(D.Frame^+6)];
    v29 := SarLongInt(v28,8 and 31);
    v30 := D.Words[D.Check(D.Frame^+7)];
    v31 := LongInt(Cardinal(v30) shl (4 and 31));
    v32 := LongInt(Int64(v29) + (v31));
    v33 := v32 or (256);
    v34 := v33 or (4194304);
    D.Words[D.Check(Int64(v27)+0)] := v34;
    v35 := D.Words[D.Global(3)];
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Check(Int64(v36)+1)];
    v38 := LongInt(RolDWord(Cardinal(v37),16 and 31));
    v39 := 2559 or (v38);
    v40 := D.Words[D.Check(D.Frame^+6)];
    v41 := v40 and (255);
    v42 := LongInt(RorDWord(Cardinal(v41),8 and 31));
    v43 := v39 or (v42);
    D.Words[D.Check(Int64(v35)+0)] := v43;
    v44 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v44)+0)] := 5;
    v45 := D.Words[D.Check(D.Frame^+4)];
    v46 := D.Words[D.Check(Int64(v45)+1)];
    v47 := D.Words[D.Check(D.Frame^+4)];
    v48 := LongInt(Int64(v47) + (2));
    D.ResultWord(v46);
    D.ResultWord(v48);
    PC := 1684;
    D.Enter(7,D.Frame^);
    Exit;
  B1684:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1685, B1702, B1703, B1738, B1747, B1751, B1753, B1762, B1766, B1828, B1832, B1833, B1842, B1846, B1854, B1855, B1868, B1879;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      1685: goto B1685;
      1702: goto B1702;
      1703: goto B1703;
      1738: goto B1738;
      1747: goto B1747;
      1751: goto B1751;
      1753: goto B1753;
      1762: goto B1762;
      1766: goto B1766;
      1828: goto B1828;
      1832: goto B1832;
      1833: goto B1833;
      1842: goto B1842;
      1846: goto B1846;
      1854: goto B1854;
      1855: goto B1855;
      1868: goto B1868;
      1879: goto B1879;
    else D.Trap('invalid continuation') end;
  B1685:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := Ord(v7 <= 0);
    if v8=0 then begin D.Step(1703); goto B1703 end else begin D.Step(1702); goto B1702 end;
  B1702:
    D.ReturnFrame();
    Exit;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+13)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v14,v15,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v16,v18,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+13)];
    if v21=0 then D.Trap('division by zero');
    v22 := KronosDivide(v20,v21,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(D.Frame^+14)];
    v25 := D.Words[D.Check(Int64(v24)+5)];
    if v25=0 then D.Trap('division by zero');
    v26 := KronosDivide(v23,v25,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v26;
    begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 524288);
    if v2=0 then begin D.Step(1751); goto B1751 end else begin D.Step(1747); goto B1747 end;
  B1747:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1753); goto B1753 end;
  B1751:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1753); goto B1753 end;
  B1753:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1766); goto B1766 end else begin D.Step(1762); goto B1762 end;
  B1762:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1766); goto B1766 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := LongInt(RolDWord(Cardinal(v1),v4 and 31));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) - (524288));
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    D.Words[D.Check(Int64(v6)+0)] := v9;
    v10 := D.Words[D.Global(4)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := LongInt(Cardinal(v11) shl (4 and 31));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+14)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(RolDWord(Cardinal(v16),8 and 31));
    v18 := v12 or (v17);
    v19 := D.Words[D.Check(D.Frame^+12)];
    v20 := LongInt(RolDWord(Cardinal(v19),18 and 31));
    v21 := v18 or (v20);
    D.Words[D.Check(Int64(v10)+0)] := v21;
    v22 := D.Words[D.Global(3)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := LongInt(RolDWord(Cardinal(v24),16 and 31));
    v26 := 1535 or (v25);
    v27 := D.Words[D.Check(D.Frame^+6)];
    v28 := v27 and (255);
    v29 := LongInt(RorDWord(Cardinal(v28),8 and 31));
    v30 := v26 or (v29);
    D.Words[D.Check(Int64(v22)+0)] := v30;
    v31 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v31)+0)] := 5;
    v32 := D.Words[D.Check(D.Frame^+4)];
    v33 := D.Words[D.Check(Int64(v32)+1)];
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := LongInt(Int64(v34) + (2));
    D.ResultWord(v33);
    D.ResultWord(v35);
    PC := 1828;
    D.Enter(7,D.Frame^);
    Exit;
  B1828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1833); goto B1833 end else begin D.Step(1832); goto B1832 end;
  B1832:
    D.ReturnFrame();
    Exit;
  B1833:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 524288);
    if v2=0 then begin D.Step(1846); goto B1846 end else begin D.Step(1842); goto B1842 end;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(1846); goto B1846 end;
  B1846:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1855); goto B1855 end else begin D.Step(1854); goto B1854 end;
  B1854:
    D.ReturnFrame();
    Exit;
  B1855:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1738); goto B1738 end else begin D.Step(1868); goto B1868 end;
  B1868:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1738); goto B1738 end else begin D.Step(1879); goto B1879 end;
  B1879:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1738); goto B1738 end;
  end;
  procedure Routine17;
  label B1886, B1903, B1904, B1939, B1948, B1952, B1968, B1972, B1978, B2033, B2037, B2038, B2046, B2047, B2060, B2071;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      1886: goto B1886;
      1903: goto B1903;
      1904: goto B1904;
      1939: goto B1939;
      1948: goto B1948;
      1952: goto B1952;
      1968: goto B1968;
      1972: goto B1972;
      1978: goto B1978;
      2033: goto B2033;
      2037: goto B2037;
      2038: goto B2038;
      2046: goto B2046;
      2047: goto B2047;
      2060: goto B2060;
      2071: goto B2071;
    else D.Trap('invalid continuation') end;
  B1886:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := Ord(v7 <= 0);
    if v8=0 then begin D.Step(1904); goto B1904 end else begin D.Step(1903); goto B1903 end;
  B1903:
    D.ReturnFrame();
    Exit;
  B1904:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+13)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v14,v15,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v16,v18,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+13)];
    if v21=0 then D.Trap('division by zero');
    v22 := KronosDivide(v20,v21,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(D.Frame^+14)];
    v25 := D.Words[D.Check(Int64(v24)+5)];
    if v25=0 then D.Trap('division by zero');
    v26 := KronosDivide(v23,v25,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v26;
    begin D.Step(1939); goto B1939 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1952); goto B1952 end else begin D.Step(1948); goto B1948 end;
  B1948:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1952); goto B1952 end;
  B1952:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := LongInt(RolDWord(Cardinal(v1),v4 and 31));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v6 >= 524288);
    if v7=0 then begin D.Step(1972); goto B1972 end else begin D.Step(1968); goto B1968 end;
  B1968:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1978); goto B1978 end;
  B1972:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(1978); goto B1978 end;
  B1978:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (524288));
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Cardinal(v6) shl (4 and 31));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(RolDWord(Cardinal(v11),8 and 31));
    v13 := v7 or (v12);
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(RolDWord(Cardinal(v14),18 and 31));
    v16 := v13 or (v15);
    D.Words[D.Check(Int64(v5)+0)] := v16;
    v17 := D.Words[D.Global(3)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := LongInt(RolDWord(Cardinal(v19),16 and 31));
    v21 := 1791 or (v20);
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := v22 and (255);
    v24 := LongInt(RorDWord(Cardinal(v23),8 and 31));
    v25 := v21 or (v24);
    D.Words[D.Check(Int64(v17)+0)] := v25;
    v26 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v26)+0)] := 5;
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(Int64(v27)+1)];
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := LongInt(Int64(v29) + (2));
    D.ResultWord(v28);
    D.ResultWord(v30);
    PC := 2033;
    D.Enter(7,D.Frame^);
    Exit;
  B2033:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(2038); goto B2038 end else begin D.Step(2037); goto B2037 end;
  B2037:
    D.ReturnFrame();
    Exit;
  B2038:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2046); goto B2046 end;
  B2046:
    D.ReturnFrame();
    Exit;
  B2047:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1939); goto B1939 end else begin D.Step(2060); goto B2060 end;
  B2060:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1939); goto B1939 end else begin D.Step(2071); goto B2071 end;
  B2071:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1939); goto B1939 end;
  end;
  procedure Routine19;
  label B2078, B2105, B2112, B2121, B2124, B2129, B2134, B2139, B2145, B2154, B2159, B2164, B2171, B2180, B2183, B2188, B2193, B2194, B2199, B2213, B2222, B2225, B2230, B2235, B2237, B2243, B2251;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2078: goto B2078;
      2105: goto B2105;
      2112: goto B2112;
      2121: goto B2121;
      2124: goto B2124;
      2129: goto B2129;
      2134: goto B2134;
      2139: goto B2139;
      2145: goto B2145;
      2154: goto B2154;
      2159: goto B2159;
      2164: goto B2164;
      2171: goto B2171;
      2180: goto B2180;
      2183: goto B2183;
      2188: goto B2188;
      2193: goto B2193;
      2194: goto B2194;
      2199: goto B2199;
      2213: goto B2213;
      2222: goto B2222;
      2225: goto B2225;
      2230: goto B2230;
      2235: goto B2235;
      2237: goto B2237;
      2243: goto B2243;
      2251: goto B2251;
    else D.Trap('invalid continuation') end;
  B2078:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+26;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Pool()+29;
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Pool()+33;
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Check(Int64(v7)+Int64(v10)*11);
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    if v12=0 then begin D.Step(2164); goto B2164 end else begin D.Step(2105); goto B2105 end;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(2145); goto B2145 end else begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (7));
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2139); goto B2139 end else begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 27;
    D.ReturnFrame();
    Exit;
  B2129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 42;
    D.ReturnFrame();
    Exit;
  B2134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 50;
    D.ReturnFrame();
    Exit;
  B2139:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 80;
    D.ReturnFrame();
    Exit;
  B2145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <= 8);
    if v4=0 then begin D.Step(2159); goto B2159 end else begin D.Step(2154); goto B2154 end;
  B2154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 40;
    D.ReturnFrame();
    Exit;
  B2159:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 20;
    D.ReturnFrame();
    Exit;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(2199); goto B2199 end else begin D.Step(2171); goto B2171 end;
  B2171:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (7));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2193); goto B2193 end else begin D.Step(2180); goto B2180 end;
  B2180:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 34;
    D.ReturnFrame();
    Exit;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 116;
    D.ReturnFrame();
    Exit;
  B2193:
    v1 := D.Argument();
    begin D.Step(2194); goto B2194 end;
  B2194:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 54;
    D.ReturnFrame();
    Exit;
  B2199:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 32;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 32;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 9);
    if v5=0 then begin D.Step(2237); goto B2237 end else begin D.Step(2213); goto B2213 end;
  B2213:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) - (8));
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2235); goto B2235 end else begin D.Step(2222); goto B2222 end;
  B2222:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 60;
    D.ReturnFrame();
    Exit;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 30;
    D.ReturnFrame();
    Exit;
  B2235:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B2237:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(2251); goto B2251 end else begin D.Step(2243); goto B2243 end;
  B2243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 48;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 40;
    begin D.Step(2251); goto B2251 end;
  B2251:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2252, B2256, B2261, B2276;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2252: goto B2252;
      2256: goto B2256;
      2261: goto B2261;
      2276: goto B2276;
    else D.Trap('invalid continuation') end;
  B2252:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2256); goto B2256 end;
  B2256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2276); goto B2276 end else begin D.Step(2261); goto B2261 end;
  B2261:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (7));
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v8)],1);
    begin D.Step(2256); goto B2256 end;
  B2276:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2277, B2289, B2295, B2300, B2302, B2307, B2313, B2319, B2330, B2335, B2340, B2347, B2353, B2360, B2365, B2371, B2377, B2385, B2391, B2397, B2406, B2419;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2277: goto B2277;
      2289: goto B2289;
      2295: goto B2295;
      2300: goto B2300;
      2302: goto B2302;
      2307: goto B2307;
      2313: goto B2313;
      2319: goto B2319;
      2330: goto B2330;
      2335: goto B2335;
      2340: goto B2340;
      2347: goto B2347;
      2353: goto B2353;
      2360: goto B2360;
      2365: goto B2365;
      2371: goto B2371;
      2377: goto B2377;
      2385: goto B2385;
      2391: goto B2391;
      2397: goto B2397;
      2406: goto B2406;
      2419: goto B2419;
    else D.Trap('invalid continuation') end;
  B2277:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2406); goto B2406 end else begin D.Step(2289); goto B2289 end;
  B2289:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 77);
    if v2=0 then begin D.Step(2302); goto B2302 end else begin D.Step(2295); goto B2295 end;
  B2295:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(10);
    PC := 2300;
    D.Enter(20,v1);
    Exit;
  B2300:
    begin D.Step(2307); goto B2307 end;
  B2302:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 2307;
    D.Enter(20,v1);
    Exit;
  B2307:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(245);
    D.ResultWord(3);
    PC := 2313;
    D.Enter(20,v1);
    Exit;
  B2313:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(254);
    D.ResultWord(1);
    PC := 2319;
    D.Enter(20,v1);
    Exit;
  B2319:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v2)+(v3))] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2330;
    D.Enter(20,v6);
    Exit;
  B2330:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2335;
    D.Enter(20,v1);
    Exit;
  B2335:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2340;
    D.Enter(20,v2);
    Exit;
  B2340:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (7));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2347;
    D.Enter(20,v3);
    Exit;
  B2347:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(247);
    D.ResultWord(1);
    PC := 2353;
    D.Enter(20,v1);
    Exit;
  B2353:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(78);
    D.ResultWord(22);
    PC := 2360;
    D.Enter(20,v1);
    Exit;
  B2360:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 2365;
    D.Enter(20,v1);
    Exit;
  B2365:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(245);
    D.ResultWord(3);
    PC := 2371;
    D.Enter(20,v1);
    Exit;
  B2371:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(251);
    D.ResultWord(1);
    PC := 2377;
    D.Enter(20,v1);
    Exit;
  B2377:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(1),v1 and 31));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(229);
    D.ResultWord(v2);
    PC := 2385;
    D.Enter(20,v3);
    Exit;
  B2385:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(247);
    D.ResultWord(1);
    PC := 2391;
    D.Enter(20,v1);
    Exit;
  B2391:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(78);
    D.ResultWord(v1);
    PC := 2397;
    D.Enter(20,v2);
    Exit;
  B2397:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2289); goto B2289 end else begin D.Step(2406); goto B2406 end;
  B2406:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(12288) - (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(78);
    D.ResultWord(v4);
    PC := 2419;
    D.Enter(20,v5);
    Exit;
  B2419:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2420, B2432, B2437, B2443, B2454, B2459, B2464, B2471, B2477, B2483, B2488, B2494, B2502, B2508, B2514, B2523, B2536;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2420: goto B2420;
      2432: goto B2432;
      2437: goto B2437;
      2443: goto B2443;
      2454: goto B2454;
      2459: goto B2459;
      2464: goto B2464;
      2471: goto B2471;
      2477: goto B2477;
      2483: goto B2483;
      2488: goto B2488;
      2494: goto B2494;
      2502: goto B2502;
      2508: goto B2508;
      2514: goto B2514;
      2523: goto B2523;
      2536: goto B2536;
    else D.Trap('invalid continuation') end;
  B2420:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2523); goto B2523 end else begin D.Step(2432); goto B2432 end;
  B2432:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(6);
    PC := 2437;
    D.Enter(20,v1);
    Exit;
  B2437:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(254);
    D.ResultWord(1);
    PC := 2443;
    D.Enter(20,v1);
    Exit;
  B2443:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v2)+(v3))] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2454;
    D.Enter(20,v6);
    Exit;
  B2454:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2459;
    D.Enter(20,v1);
    Exit;
  B2459:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2464;
    D.Enter(20,v2);
    Exit;
  B2464:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (7));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2471;
    D.Enter(20,v3);
    Exit;
  B2471:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(247);
    D.ResultWord(1);
    PC := 2477;
    D.Enter(20,v1);
    Exit;
  B2477:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(255);
    D.ResultWord(11);
    PC := 2483;
    D.Enter(20,v1);
    Exit;
  B2483:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(6);
    PC := 2488;
    D.Enter(20,v1);
    Exit;
  B2488:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(251);
    D.ResultWord(1);
    PC := 2494;
    D.Enter(20,v1);
    Exit;
  B2494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(1),v1 and 31));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(229);
    D.ResultWord(v2);
    PC := 2502;
    D.Enter(20,v3);
    Exit;
  B2502:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(247);
    D.ResultWord(1);
    PC := 2508;
    D.Enter(20,v1);
    Exit;
  B2508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(255);
    D.ResultWord(v1);
    PC := 2514;
    D.Enter(20,v2);
    Exit;
  B2514:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2432); goto B2432 end else begin D.Step(2523); goto B2523 end;
  B2523:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(12288) - (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(255);
    D.ResultWord(v4);
    PC := 2536;
    D.Enter(20,v5);
    Exit;
  B2536:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2537, B2566, B2571, B2573, B2580, B2585, B2594, B2599, B2606, B2611, B2613, B2619, B2623, B2628, B2634, B2643, B2644, B2651, B2656, B2658, B2664, B2668, B2673, B2678, B2684, B2695;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2537: goto B2537;
      2566: goto B2566;
      2571: goto B2571;
      2573: goto B2573;
      2580: goto B2580;
      2585: goto B2585;
      2594: goto B2594;
      2599: goto B2599;
      2606: goto B2606;
      2611: goto B2611;
      2613: goto B2613;
      2619: goto B2619;
      2623: goto B2623;
      2628: goto B2628;
      2634: goto B2634;
      2643: goto B2643;
      2644: goto B2644;
      2651: goto B2651;
      2656: goto B2656;
      2658: goto B2658;
      2664: goto B2664;
      2668: goto B2668;
      2673: goto B2673;
      2678: goto B2678;
      2684: goto B2684;
      2695: goto B2695;
    else D.Trap('invalid continuation') end;
  B2537:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Check(Int64(v4)+Int64(v6)*11);
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := LongInt(Int64(v12) * (v14));
    D.Words[D.Check(D.Frame^+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    v18 := Ord(v17 = 77);
    if v18=0 then begin D.ResultWord(0); begin D.Step(2571); goto B2571 end end else begin D.Step(2566); goto B2566 end;
  B2566:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 4096);
    D.ResultWord(v2);
    begin D.Step(2571); goto B2571 end;
  B2571:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2585); goto B2585 end end else begin D.Step(2573); goto B2573 end;
  B2573:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 77);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2585); goto B2585 end end else begin D.Step(2580); goto B2580 end;
  B2580:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 3000);
    D.ResultWord(v2);
    begin D.Step(2585); goto B2585 end;
  B2585:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2594;
    D.Enter(19,D.Frame^);
    Exit;
  B2594:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2644); goto B2644 end else begin D.Step(2599); goto B2599 end;
  B2599:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 77);
    if v3=0 then begin D.Step(2613); goto B2613 end else begin D.Step(2606); goto B2606 end;
  B2606:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(255);
    D.ResultWord(v1);
    PC := 2611;
    D.Enter(20,D.Frame^);
    Exit;
  B2611:
    begin D.Step(2634); goto B2634 end;
  B2613:
    D.ResultWord(255);
    D.ResultWord(40);
    PC := 2619;
    D.Enter(20,D.Frame^);
    Exit;
  B2619:
    D.ResultWord(0);
    D.ResultWord(6);
    PC := 2623;
    D.Enter(20,D.Frame^);
    Exit;
  B2623:
    D.ResultWord(252);
    D.ResultWord(1);
    PC := 2628;
    D.Enter(20,D.Frame^);
    Exit;
  B2628:
    D.ResultWord(255);
    D.ResultWord(26);
    PC := 2634;
    D.Enter(20,D.Frame^);
    Exit;
  B2634:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2643;
    D.Enter(22,D.Frame^);
    Exit;
  B2643:
    D.ReturnFrame();
    Exit;
  B2644:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 77);
    if v3=0 then begin D.Step(2658); goto B2658 end else begin D.Step(2651); goto B2651 end;
  B2651:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(78);
    D.ResultWord(v1);
    PC := 2656;
    D.Enter(20,D.Frame^);
    Exit;
  B2656:
    begin D.Step(2684); goto B2684 end;
  B2658:
    D.ResultWord(78);
    D.ResultWord(80);
    PC := 2664;
    D.Enter(20,D.Frame^);
    Exit;
  B2664:
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 2668;
    D.Enter(20,D.Frame^);
    Exit;
  B2668:
    D.ResultWord(246);
    D.ResultWord(3);
    PC := 2673;
    D.Enter(20,D.Frame^);
    Exit;
  B2673:
    D.ResultWord(252);
    D.ResultWord(1);
    PC := 2678;
    D.Enter(20,D.Frame^);
    Exit;
  B2678:
    D.ResultWord(78);
    D.ResultWord(50);
    PC := 2684;
    D.Enter(20,D.Frame^);
    Exit;
  B2684:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2695;
    D.Enter(21,D.Frame^);
    Exit;
  B2695:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2696, B2705, B2713, B2723, B2729, B2735, B2737, B2742, B2760, B2765, B2779, B2780, B2791, B2796, B2834, B2863, B2922;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      2696: goto B2696;
      2705: goto B2705;
      2713: goto B2713;
      2723: goto B2723;
      2729: goto B2729;
      2735: goto B2735;
      2737: goto B2737;
      2742: goto B2742;
      2760: goto B2760;
      2765: goto B2765;
      2779: goto B2779;
      2780: goto B2780;
      2791: goto B2791;
      2796: goto B2796;
      2834: goto B2834;
      2863: goto B2863;
      2922: goto B2922;
    else D.Trap('invalid continuation') end;
  B2696:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2723); goto B2723 end else begin D.Step(2705); goto B2705 end;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 12420);
    if v3=0 then begin D.Step(2723); goto B2723 end else begin D.Step(2713); goto B2713 end;
  B2713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 12420;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 129;
    D.ReturnFrame();
    Exit;
  B2723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2735); goto B2735 end end else begin D.Step(2729); goto B2729 end;
  B2729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 12420);
    D.ResultWord(v3);
    begin D.Step(2735); goto B2735 end;
  B2735:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2742); goto B2742 end else begin D.Step(2737); goto B2737 end;
  B2737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Check(Int64(v6)+32);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := Ord(v9 < 0);
    if v10=0 then begin D.Step(2780); goto B2780 end else begin D.Step(2760); goto B2760 end;
  B2760:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2765;
    D.Enter(18,D.Frame^);
    Exit;
  B2765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 1296450630;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 2779;
    D.Enter(9,D.Frame^);
    Exit;
  B2779:
    D.ReturnFrame();
    Exit;
  B2780:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 1296450630);
    if v4=0 then begin D.Step(2796); goto B2796 end else begin D.Step(2791); goto B2791 end;
  B2791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2796:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(Int64(v1)+Int64(v3)*11);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(v11) + (1));
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v6,v12,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdMod);
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v17,v19,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v20;
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := D.Words[D.Check(Int64(v21)+6)];
    D.Words[D.Check(D.Frame^+7)] := v22;
    v23 := D.Words[D.Check(D.Frame^+11)];
    v24 := D.Words[D.Check(Int64(v23)+7)];
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := Ord(v22 <= v24);
    if v25=0 then begin D.Step(2863); goto B2863 end else begin D.Step(2834); goto B2834 end;
  B2834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v7,v9)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v12) + (2));
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v11,v13)] := Byte(v14);
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(2834); goto B2834 end else begin D.Step(2863); goto B2863 end;
  B2863:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,3072);
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(8)];
    v5 := LongInt(Int64(v4) - (524288));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Cardinal(v8) shl (4 and 31));
    v10 := v9 or (256);
    v11 := v10 or (805306368);
    D.Words[D.Check(Int64(v7)+0)] := v11;
    v12 := D.Words[D.Global(3)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(RolDWord(Cardinal(v14),16 and 31));
    v16 := 2559 or (v15);
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := v17 and (255);
    v19 := LongInt(RorDWord(Cardinal(v18),8 and 31));
    v20 := v16 or (v19);
    D.Words[D.Check(Int64(v12)+0)] := v20;
    v21 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v21)+0)] := 5;
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := LongInt(Int64(v24) + (2));
    D.ResultWord(v23);
    D.ResultWord(v25);
    PC := 2922;
    D.Enter(7,D.Frame^);
    Exit;
  B2922:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2923, B2989;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      2923: goto B2923;
      2989: goto B2989;
    else D.Trap('invalid continuation') end;
  B2923:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := LongInt(Int64(v13) * (v15));
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v7,v16,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v17;
    v18 := D.Words[D.Global(7)];
    v19 := D.Words[D.Global(8)];
    v20 := LongInt(Int64(v19) - (524288));
    v21 := LongInt(Cardinal(v20) shl (2 and 31));
    D.Words[D.Check(Int64(v18)+0)] := v21;
    v22 := D.Words[D.Global(4)];
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := SarLongInt(v23,8 and 31);
    D.Words[D.Check(Int64(v22)+0)] := v24;
    v25 := D.Words[D.Global(3)];
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(Int64(v26)+1)];
    v28 := LongInt(RolDWord(Cardinal(v27),16 and 31));
    v29 := 3583 or (v28);
    v30 := D.Words[D.Check(D.Frame^+5)];
    v31 := v30 and (255);
    v32 := LongInt(RorDWord(Cardinal(v31),8 and 31));
    v33 := v29 or (v32);
    D.Words[D.Check(Int64(v25)+0)] := v33;
    v34 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v34)+0)] := 5;
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := D.Words[D.Check(Int64(v35)+1)];
    v37 := D.Words[D.Check(D.Frame^+4)];
    v38 := LongInt(Int64(v37) + (2));
    D.ResultWord(v36);
    D.ResultWord(v38);
    PC := 2989;
    D.Enter(7,D.Frame^);
    Exit;
  B2989:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2990, B3009, B3013, B3056;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      2990: goto B2990;
      3009: goto B3009;
      3013: goto B3013;
      3056: goto B3056;
    else D.Trap('invalid continuation') end;
  B2990:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Check(Int64(v6)+19);
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := Ord(v7 > 1023);
    if v8=0 then begin D.Step(3013); goto B3013 end else begin D.Step(3009); goto B3009 end;
  B3009:
    D.Words[D.Check(D.Frame^+5)] := 1023;
    begin D.Step(3013); goto B3013 end;
  B3013:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) - (524288));
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := SarLongInt(v6,8 and 31);
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(RolDWord(Cardinal(v10),16 and 31));
    v12 := 3583 or (v11);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := v13 and (255);
    v15 := LongInt(RorDWord(Cardinal(v14),8 and 31));
    v16 := v12 or (v15);
    D.Words[D.Check(Int64(v8)+0)] := v16;
    v17 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v17)+0)] := 5;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := LongInt(Int64(v20) + (2));
    D.ResultWord(v19);
    D.ResultWord(v21);
    PC := 3056;
    D.Enter(7,D.Frame^);
    Exit;
  B3056:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3057, B3075, B3085, B3091, B3102, B3108, B3114, B3127, B3130, B3139;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3057: goto B3057;
      3075: goto B3075;
      3085: goto B3085;
      3091: goto B3091;
      3102: goto B3102;
      3108: goto B3108;
      3114: goto B3114;
      3127: goto B3127;
      3130: goto B3130;
      3139: goto B3139;
    else D.Trap('invalid continuation') end;
  B3057:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(3139); goto B3139 end else begin D.Step(3075); goto B3075 end;
  B3075:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(48 <= v4);
    if v5=0 then begin D.Step(3102); goto B3102 end else begin D.Step(3085); goto B3085 end;
  B3085:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(3102); goto B3102 end else begin D.Step(3091); goto B3091 end;
  B3091:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(3130); goto B3130 end;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(65 <= v1);
    if v2=0 then begin D.Step(3127); goto B3127 end else begin D.Step(3108); goto B3108 end;
  B3108:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 70);
    if v2=0 then begin D.Step(3127); goto B3127 end else begin D.Step(3114); goto B3114 end;
  B3114:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (65));
    v5 := LongInt(Int64(v4) + (10));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(3130); goto B3130 end;
  B3127:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(3130); goto B3130 end;
  B3130:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3075); goto B3075 end else begin D.Step(3139); goto B3139 end;
  B3139:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3141, B3198, B3202, B3247, B3251, B3255, B3265, B3273, B3281, B3322, B3332, B3340, B3348, B3356, B3364, B3405, B3414, B3423, B3443, B3453, B3464, B3476, B3488, B3493, B3506, B3507, B3514, B3524, B3532, B3533, B3545;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      3141: goto B3141;
      3198: goto B3198;
      3202: goto B3202;
      3247: goto B3247;
      3251: goto B3251;
      3255: goto B3255;
      3265: goto B3265;
      3273: goto B3273;
      3281: goto B3281;
      3322: goto B3322;
      3332: goto B3332;
      3340: goto B3340;
      3348: goto B3348;
      3356: goto B3356;
      3364: goto B3364;
      3405: goto B3405;
      3414: goto B3414;
      3423: goto B3423;
      3443: goto B3443;
      3453: goto B3453;
      3464: goto B3464;
      3476: goto B3476;
      3488: goto B3488;
      3493: goto B3493;
      3506: goto B3506;
      3507: goto B3507;
      3514: goto B3514;
      3524: goto B3524;
      3532: goto B3532;
      3533: goto B3533;
      3545: goto B3545;
    else D.Trap('invalid continuation') end;
  B3141:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Check(Int64(v3)+Int64(v5)*11);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Global(8)];
    v9 := LongInt(Int64(v8) - (524288));
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := Ord(v13 < 4);
    v15 := LongInt(RolDWord(Cardinal(v14),8 and 31));
    v16 := v15 or (4194304);
    D.Words[D.Check(Int64(v11)+0)] := v16;
    v17 := D.Words[D.Global(3)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := LongInt(RolDWord(Cardinal(v19),16 and 31));
    v21 := 1535 or (v20);
    D.Words[D.Check(Int64(v17)+0)] := v21;
    v22 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v22)+0)] := 5;
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := LongInt(Int64(v25) + (2));
    D.ResultWord(v24);
    D.ResultWord(v26);
    PC := 3198;
    D.Enter(7,D.Frame^);
    Exit;
  B3198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(3247); goto B3247 end else begin D.Step(3202); goto B3202 end;
  B3202:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) - (524288));
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v7 < 4);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    v10 := v9 or (4194304);
    D.Words[D.Check(Int64(v5)+0)] := v10;
    v11 := D.Words[D.Global(3)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := 1535 or (v14);
    D.Words[D.Check(Int64(v11)+0)] := v15;
    v16 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v16)+0)] := 5;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v19) + (2));
    D.ResultWord(v18);
    D.ResultWord(v20);
    PC := 3247;
    D.Enter(7,D.Frame^);
    Exit;
  B3247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(3255); goto B3255 end else begin D.Step(3251); goto B3251 end;
  B3251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3255:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Bytes[D.ByteIndex(v1,8)];
    v3 := Ord(v2 = 120);
    if v3=0 then begin D.Step(3340); goto B3340 end else begin D.Step(3265); goto B3265 end;
  B3265:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,9)];
    v3 := Ord(v2 = 50);
    if v3=0 then begin D.Step(3340); goto B3340 end else begin D.Step(3273); goto B3273 end;
  B3273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,10)];
    v3 := Ord(v2 = 100);
    if v3=0 then begin D.Step(3340); goto B3340 end else begin D.Step(3281); goto B3281 end;
  B3281:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,11)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Bytes[D.ByteIndex(v4,12)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Bytes[D.ByteIndex(v6,13)];
    v8 := LongInt(Cardinal(v7) shl (8 and 31));
    v9 := LongInt(Int64(v5) + (v8));
    D.Words[D.Check(Int64(v3)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Bytes[D.ByteIndex(v11,14)];
    v13 := v12 and (15);
    D.Words[D.Check(Int64(v10)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Bytes[D.ByteIndex(v15,14)];
    v17 := SarLongInt(v16,4 and 31);
    D.Words[D.Check(Int64(v14)+2)] := v17;
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Bytes[D.ByteIndex(v19,15)];
    D.Words[D.Check(Int64(v18)+8)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(Int64(v21)+4)];
    v23 := Ord(v22 > 80);
    if v23=0 then begin D.Step(3332); goto B3332 end else begin D.Step(3322); goto B3322 end;
  B3322:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v2)+7)] := v4;
    begin D.Step(3533); goto B3533 end;
  B3332:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    begin D.Step(3533); goto B3533 end;
  B3340:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,8)];
    v3 := Ord(v2 = 88);
    if v3=0 then begin D.Step(3405); goto B3405 end else begin D.Step(3348); goto B3348 end;
  B3348:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,9)];
    v3 := Ord(v2 = 68);
    if v3=0 then begin D.Step(3405); goto B3405 end else begin D.Step(3356); goto B3356 end;
  B3356:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,10)];
    v3 := Ord(v2 = 48);
    if v3=0 then begin D.Step(3405); goto B3405 end else begin D.Step(3364); goto B3364 end;
  B3364:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v2,12)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Bytes[D.ByteIndex(v4,13)];
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(Int64(v1)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Bytes[D.ByteIndex(v9,14)];
    D.Words[D.Check(Int64(v8)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Bytes[D.ByteIndex(v12,16)];
    D.Words[D.Check(Int64(v11)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Bytes[D.ByteIndex(v15,15)];
    D.Words[D.Check(Int64(v14)+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Bytes[D.ByteIndex(v18,17)];
    D.Words[D.Check(Int64(v17)+2)] := v19;
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Bytes[D.ByteIndex(v21,18)];
    D.Words[D.Check(Int64(v20)+8)] := v22;
    begin D.Step(3533); goto B3533 end;
  B3405:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,53)];
    v3 := Ord(v2 = 120);
    if v3=0 then begin D.Step(3532); goto B3532 end else begin D.Step(3414); goto B3414 end;
  B3414:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,54)];
    v3 := Ord(v2 = 100);
    if v3=0 then begin D.Step(3532); goto B3532 end else begin D.Step(3423); goto B3423 end;
  B3423:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.ForwardWords(v1,v5,11);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(63);
    D.ResultWord(55);
    D.ResultWord(3);
    PC := 3443;
    D.Enter(27,D.Frame^);
    Exit;
  B3443:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(63);
    D.ResultWord(58);
    D.ResultWord(2);
    PC := 3453;
    D.Enter(27,D.Frame^);
    Exit;
  B3453:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(60);
    D.ResultWord(1);
    PC := 3464;
    D.Enter(27,D.Frame^);
    Exit;
  B3464:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(63);
    D.ResultWord(61);
    D.ResultWord(1);
    PC := 3476;
    D.Enter(27,D.Frame^);
    Exit;
  B3476:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(63);
    D.ResultWord(62);
    D.ResultWord(2);
    PC := 3488;
    D.Enter(27,D.Frame^);
    Exit;
  B3488:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=0 then begin D.Step(3507); goto B3507 end else begin D.Step(3493); goto B3493 end;
  B3493:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(Int64(v1)+Int64(v3)*11);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v4,v5,11);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Check(D.Frame^+5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3506;
    D.Enter(9,D.Frame^);
    Exit;
  B3506:
    D.ReturnFrame();
    Exit;
  B3507:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 80);
    if v3=0 then begin D.Step(3524); goto B3524 end else begin D.Step(3514); goto B3514 end;
  B3514:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v2)+7)] := v4;
    begin D.Step(3533); goto B3533 end;
  B3524:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    begin D.Step(3533); goto B3533 end;
  B3532:
    D.ReturnFrame();
    Exit;
  B3533:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(RolDWord(Cardinal(1),v3 and 31));
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (2));
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3545;
    D.Enter(9,D.Frame^);
    Exit;
  B3545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3549, B3608, B3614;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41: LongInt;
  begin
    case PC of
      3549: goto B3549;
      3608: goto B3608;
      3614: goto B3614;
    else D.Trap('invalid continuation') end;
  B3549:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v9)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    D.Words[D.Check(Int64(v12)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    D.Words[D.Check(Int64(v15)+6)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    D.Words[D.Check(Int64(v18)+7)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+5)];
    D.Words[D.Check(Int64(v21)+8)] := v23;
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(D.Frame^+5)];
    v26 := D.Words[D.Check(Int64(v25)+6)];
    D.Words[D.Check(Int64(v24)+9)] := v26;
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := D.Words[D.Check(Int64(v28)+7)];
    D.Words[D.Check(Int64(v27)+10)] := v29;
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := D.Words[D.Check(Int64(v31)+8)];
    D.Words[D.Check(Int64(v30)+11)] := v32;
    v33 := D.Words[D.Check(D.Frame^+4)];
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Words[D.Check(Int64(v34)+10)];
    D.Words[D.Check(Int64(v33)+13)] := v35;
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Check(D.Frame^+5)];
    v38 := D.Words[D.Check(Int64(v37)+9)];
    D.Words[D.Check(Int64(v36)+12)] := v38;
    v39 := D.Words[D.Check(D.Frame^+4)];
    v40 := D.Words[D.Check(Int64(v39)+1)];
    v41 := Ord(v40 >= 4);
    if v41=0 then begin D.Step(3614); goto B3614 end else begin D.Step(3608); goto B3608 end;
  B3608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(Int64(v1)+12)] := v4;
    begin D.Step(3614); goto B3614 end;
  B3614:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3615, B3624, B3683, B3689, B3695;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      3615: goto B3615;
      3624: goto B3624;
      3683: goto B3683;
      3689: goto B3689;
      3695: goto B3695;
    else D.Trap('invalid continuation') end;
  B3615:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3624;
    D.Enter(8,D.Frame^);
    Exit;
  B3624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Check(Int64(v11)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    D.Words[D.Check(Int64(v14)+3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+7)];
    D.Words[D.Check(Int64(v17)+4)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+8)];
    D.Words[D.Check(Int64(v20)+5)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+9)];
    D.Words[D.Check(Int64(v23)+6)] := v25;
    v26 := D.Words[D.Check(D.Frame^+5)];
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(Int64(v27)+10)];
    D.Words[D.Check(Int64(v26)+7)] := v28;
    v29 := D.Words[D.Check(D.Frame^+5)];
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := D.Words[D.Check(Int64(v30)+11)];
    D.Words[D.Check(Int64(v29)+8)] := v31;
    v32 := D.Words[D.Check(D.Frame^+5)];
    v33 := D.Words[D.Check(D.Frame^+4)];
    v34 := D.Words[D.Check(Int64(v33)+13)];
    D.Words[D.Check(Int64(v32)+10)] := v34;
    v35 := D.Words[D.Check(D.Frame^+5)];
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Check(Int64(v36)+12)];
    D.Words[D.Check(Int64(v35)+9)] := v37;
    v38 := D.Words[D.Check(D.Frame^+4)];
    v39 := D.Words[D.Check(Int64(v38)+1)];
    v40 := Ord(v39 >= 4);
    if v40=0 then begin D.Step(3689); goto B3689 end else begin D.Step(3683); goto B3683 end;
  B3683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(Int64(v1)+9)] := v3;
    begin D.Step(3689); goto B3689 end;
  B3689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3695;
    D.Enter(9,D.Frame^);
    Exit;
  B3695:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3696, B3747, B3752, B3753, B3754, B3758, B3827, B3847, B3856, B3860, B3879, B3904, B3909, B3916, B3938, B3947;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37: LongInt;
  begin
    case PC of
      3696: goto B3696;
      3747: goto B3747;
      3752: goto B3752;
      3753: goto B3753;
      3754: goto B3754;
      3758: goto B3758;
      3827: goto B3827;
      3847: goto B3847;
      3856: goto B3856;
      3860: goto B3860;
      3879: goto B3879;
      3904: goto B3904;
      3909: goto B3909;
      3916: goto B3916;
      3938: goto B3938;
      3947: goto B3947;
    else D.Trap('invalid continuation') end;
  B3696:
    D.Reserve(5);
    D.Words[D.Global(10)] := 1;
    D.Words[D.Global(9)] := 770048;
    D.Words[D.Global(8)] := 741376;
    D.Words[D.Global(6)] := 737280;
    D.Words[D.Check(D.Frame^+6)] := 778245;
    v1 := D.Words[D.Check(Int64(778245)+0)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Global(3)] := v6;
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Global(4)] := v7;
    v8 := D.Words[D.Global(3)];
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Global(5)] := v9;
    D.Words[D.Global(7)] := v9;
    begin D.Step(3747); goto B3747 end;
  B3747:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3747); goto B3747 end else begin D.Step(3752); goto B3752 end;
  B3752:
    PC := 3753;
    D.Enter(2,D.Frame^);
    Exit;
  B3753:
    PC := 3754;
    D.Enter(3,D.Frame^);
    Exit;
  B3754:
    D.Words[D.Check(D.Frame^+4)] := 4;
    D.Words[D.Check(D.Frame^+7)] := 5;
    begin D.Step(3758); goto B3758 end;
  B3758:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 21;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+7)] := 15;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+5)] := 4;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(Int64(v7)+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v13)+4)] := 612;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(RolDWord(Cardinal(1),v16 and 31));
    D.Words[D.Check(Int64(v14)+3)] := v17;
    v18 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v18)+2)] := 9;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+6)];
    v23 := LongInt(Int64(v20) - (v22));
    v24 := LongInt(Int64(v23) + (1));
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(Int64(v25)+5)];
    v27 := LongInt(Int64(v24) * (v26));
    v28 := D.Words[D.Check(D.Frame^+8)];
    v29 := D.Words[D.Check(Int64(v28)+4)];
    v30 := LongInt(Int64(v27) * (v29));
    v31 := D.Words[D.Check(D.Frame^+8)];
    v32 := D.Words[D.Check(Int64(v31)+8)];
    v33 := LongInt(Int64(v30) - (v32));
    D.Words[D.Check(Int64(v19)+1)] := v33;
    v34 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v34)+10)] := 0;
    v35 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v35)+9)] := 0;
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Check(D.Frame^+5);
    D.ResultWord(v36);
    D.ResultWord(v37);
    PC := 3827;
    D.Enter(9,D.Frame^);
    Exit;
  B3827:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RolDWord(Cardinal(v3),16 and 31));
    v5 := 3583 or (v4);
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v6)+0)] := 5;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Check(D.Frame^+5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3847;
    D.Enter(7,D.Frame^);
    Exit;
  B3847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3758); goto B3758 end else begin D.Step(3856); goto B3856 end;
  B3856:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(3860); goto B3860 end;
  B3860:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 19;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+5)] := 2;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+8)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Check(D.Frame^+5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3879;
    D.Enter(8,D.Frame^);
    Exit;
  B3879:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+2)] := 10;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(RolDWord(Cardinal(1),v5 and 31));
    D.Words[D.Check(Int64(v3)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+10)] := 0;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+9)] := 0;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := Ord(v10 = 77);
    if v11=0 then begin D.Step(3909); goto B3909 end else begin D.Step(3904); goto B3904 end;
  B3904:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+7)] := 8;
    begin D.Step(3916); goto B3916 end;
  B3909:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := 80;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+7)] := 5;
    begin D.Step(3916); goto B3916 end;
  B3916:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v6) * (v8));
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v9) * (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    v15 := LongInt(Int64(v12) - (v14));
    D.Words[D.Check(Int64(v1)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Check(D.Frame^+5);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 3938;
    D.Enter(9,D.Frame^);
    Exit;
  B3938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3860); goto B3860 end else begin D.Step(3947); goto B3947 end;
  B3947:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3948, B3959, B3961, B3969, B3988, B3991, B3994, B3996, B3999, B4001, B4004, B4006, B4009, B4010, B4013, B4015, B4018, B4020, B4023, B4025, B4026, B4031, B4036, B4037, B4044, B4045, B4061, B4062, B4063, B4071;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3948: goto B3948;
      3959: goto B3959;
      3961: goto B3961;
      3969: goto B3969;
      3988: goto B3988;
      3991: goto B3991;
      3994: goto B3994;
      3996: goto B3996;
      3999: goto B3999;
      4001: goto B4001;
      4004: goto B4004;
      4006: goto B4006;
      4009: goto B4009;
      4010: goto B4010;
      4013: goto B4013;
      4015: goto B4015;
      4018: goto B4018;
      4020: goto B4020;
      4023: goto B4023;
      4025: goto B4025;
      4026: goto B4026;
      4031: goto B4031;
      4036: goto B4036;
      4037: goto B4037;
      4044: goto B4044;
      4045: goto B4045;
      4061: goto B4061;
      4062: goto B4062;
      4063: goto B4063;
      4071: goto B4071;
    else D.Trap('invalid continuation') end;
  B3948:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+36;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3961); goto B3961 end else begin D.Step(3959); goto B3959 end;
  B3959:
    PC := 3961;
    D.Enter(30,D.Frame^);
    Exit;
  B3961:
    D.Words[D.Check(D.Frame^+5)] := 2;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(Int64(v1)+Int64(v3)*11);
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(3969); goto B3969 end;
  B3969:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 or (19);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := Ord((v7>=0) and (v7<=11));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(4025); goto B4025 end else begin D.Step(3988); goto B3988 end;
  B3988:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3994;
    D.Enter(26,D.Frame^);
    Exit;
  B3994:
    begin D.Step(4031); goto B4031 end;
  B3996:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3999;
    D.Enter(16,D.Frame^);
    Exit;
  B3999:
    begin D.Step(4031); goto B4031 end;
  B4001:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4004;
    D.Enter(17,D.Frame^);
    Exit;
  B4004:
    begin D.Step(4031); goto B4031 end;
  B4006:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4009;
    D.Enter(23,D.Frame^);
    Exit;
  B4009:
    D.ReturnFrame();
    Exit;
  B4010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4013;
    D.Enter(29,D.Frame^);
    Exit;
  B4013:
    begin D.Step(4031); goto B4031 end;
  B4015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4018;
    D.Enter(28,D.Frame^);
    Exit;
  B4018:
    begin D.Step(4031); goto B4031 end;
  B4020:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4023;
    D.Enter(24,D.Frame^);
    Exit;
  B4023:
    begin D.Step(4031); goto B4031 end;
  B4025:
    v1 := D.Argument();
    begin D.Step(4026); goto B4026 end;
  B4026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  B4031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4037); goto B4037 end else begin D.Step(4036); goto B4036 end;
  B4036:
    D.ReturnFrame();
    Exit;
  B4037:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4045); goto B4045 end else begin D.Step(4044); goto B4044 end;
  B4044:
    D.ReturnFrame();
    Exit;
  B4045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (-2147352575);
    v4 := Ord(v3 <> -2147352575);
    if v4=0 then begin D.Step(4062); goto B4062 end else begin D.Step(4061); goto B4061 end;
  B4061:
    D.ReturnFrame();
    Exit;
  B4062:
    PC := 4063;
    D.Enter(2,D.Frame^);
    Exit;
  B4063:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3969); goto B3969 end else begin D.Step(4071); goto B4071 end;
  B4071:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4072, B4083, B4085, B4093, B4112, B4115, B4118, B4120, B4122, B4124, B4126, B4128, B4131, B4132, B4134, B4135, B4138, B4140, B4143, B4145, B4148, B4150, B4151, B4156, B4161, B4162, B4169, B4170, B4171, B4179;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4072: goto B4072;
      4083: goto B4083;
      4085: goto B4085;
      4093: goto B4093;
      4112: goto B4112;
      4115: goto B4115;
      4118: goto B4118;
      4120: goto B4120;
      4122: goto B4122;
      4124: goto B4124;
      4126: goto B4126;
      4128: goto B4128;
      4131: goto B4131;
      4132: goto B4132;
      4134: goto B4134;
      4135: goto B4135;
      4138: goto B4138;
      4140: goto B4140;
      4143: goto B4143;
      4145: goto B4145;
      4148: goto B4148;
      4150: goto B4150;
      4151: goto B4151;
      4156: goto B4156;
      4161: goto B4161;
      4162: goto B4162;
      4169: goto B4169;
      4170: goto B4170;
      4171: goto B4171;
      4179: goto B4179;
    else D.Trap('invalid continuation') end;
  B4072:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+48;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4085); goto B4085 end else begin D.Step(4083); goto B4083 end;
  B4083:
    PC := 4085;
    D.Enter(30,D.Frame^);
    Exit;
  B4085:
    D.Words[D.Check(D.Frame^+5)] := 3;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(Int64(v1)+Int64(v3)*11);
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(4093); goto B4093 end;
  B4093:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 or (21);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := Ord((v7>=0) and (v7<=11));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(4150); goto B4150 end else begin D.Step(4112); goto B4112 end;
  B4112:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4118;
    D.Enter(26,D.Frame^);
    Exit;
  B4118:
    begin D.Step(4156); goto B4156 end;
  B4120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4122;
    D.Enter(11,D.Frame^);
    Exit;
  B4122:
    begin D.Step(4156); goto B4156 end;
  B4124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4126;
    D.Enter(13,D.Frame^);
    Exit;
  B4126:
    begin D.Step(4156); goto B4156 end;
  B4128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4131;
    D.Enter(25,D.Frame^);
    Exit;
  B4131:
    D.ReturnFrame();
    Exit;
  B4132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4134;
    D.Enter(15,D.Frame^);
    Exit;
  B4134:
    D.ReturnFrame();
    Exit;
  B4135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4138;
    D.Enter(29,D.Frame^);
    Exit;
  B4138:
    begin D.Step(4156); goto B4156 end;
  B4140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4143;
    D.Enter(28,D.Frame^);
    Exit;
  B4143:
    begin D.Step(4156); goto B4156 end;
  B4145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4148;
    D.Enter(24,D.Frame^);
    Exit;
  B4148:
    begin D.Step(4156); goto B4156 end;
  B4150:
    v1 := D.Argument();
    begin D.Step(4151); goto B4151 end;
  B4151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  B4156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4162); goto B4162 end else begin D.Step(4161); goto B4161 end;
  B4161:
    D.ReturnFrame();
    Exit;
  B4162:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4170); goto B4170 end else begin D.Step(4169); goto B4169 end;
  B4169:
    D.ReturnFrame();
    Exit;
  B4170:
    PC := 4171;
    D.Enter(2,D.Frame^);
    Exit;
  B4171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4093); goto B4093 end else begin D.Step(4179); goto B4179 end;
  B4179:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4180;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4180: goto B4180;
    else D.Trap('invalid continuation') end;
  B4180:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,4 and 31);
    v6 := LongInt(Int64(v5) * (10));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := v7 and (15);
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(Int64(v3)+0)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4196, B4227, B4238, B4245, B4252, B4259, B4266, B4273, B4287, B4296, B4302, B4306, B4310;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4196: goto B4196;
      4227: goto B4227;
      4238: goto B4238;
      4245: goto B4245;
      4252: goto B4252;
      4259: goto B4259;
      4266: goto B4266;
      4273: goto B4273;
      4287: goto B4287;
      4296: goto B4296;
      4302: goto B4302;
      4306: goto B4306;
      4310: goto B4310;
    else D.Trap('invalid continuation') end;
  B4196:
    D.Reserve(10);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 778248;
    v2 := D.Words[D.Check(Int64(778248)+0)];
    v3 := v2 and (65535);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(770048) + (v5));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(4227); goto B4227 end;
  B4227:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,3);
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Bytes[D.ByteIndex(v4,3)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4238;
    D.Enter(34,D.Frame^);
    Exit;
  B4238:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Bytes[D.ByteIndex(v2,7)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4245;
    D.Enter(34,D.Frame^);
    Exit;
  B4245:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Bytes[D.ByteIndex(v2,4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4252;
    D.Enter(34,D.Frame^);
    Exit;
  B4252:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Bytes[D.ByteIndex(v2,8)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4259;
    D.Enter(34,D.Frame^);
    Exit;
  B4259:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Bytes[D.ByteIndex(v2,5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4266;
    D.Enter(34,D.Frame^);
    Exit;
  B4266:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Bytes[D.ByteIndex(v2,9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4273;
    D.Enter(34,D.Frame^);
    Exit;
  B4273:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1978));
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4287;
    D.Invoke(D.Target(7),8);
    Exit;
  B4287:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := -(1);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(4302); goto B4302 end else begin D.Step(4296); goto B4296 end;
  B4296:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4306); goto B4306 end else begin D.Step(4302); goto B4302 end;
  B4302:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(4227); goto B4227 end;
  B4306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4310;
    D.Invoke(D.Target(7),2);
    Exit;
  B4310:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B4311, B4331, B4336, B4357, B4361, B4379, B4384, B4390, B4413, B4417, B4435, B4438, B4441, B4445, B4454;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      4311: goto B4311;
      4331: goto B4331;
      4336: goto B4336;
      4357: goto B4357;
      4361: goto B4361;
      4379: goto B4379;
      4384: goto B4384;
      4390: goto B4390;
      4413: goto B4413;
      4417: goto B4417;
      4435: goto B4435;
      4438: goto B4438;
      4441: goto B4441;
      4445: goto B4445;
      4454: goto B4454;
    else D.Trap('invalid continuation') end;
  B4311:
    D.Reserve(5);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+60;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 6;
    begin D.Step(4331); goto B4331 end;
  B4331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(3) shr (v1 and 31)));
    if v2=0 then begin D.Step(4384); goto B4384 end else begin D.Step(4336); goto B4336 end;
  B4336:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+61;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(48) + (v5));
    D.Bytes[D.ByteIndex(v4,2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Pool()+62;
    D.CompareText(v7,v8,v9,v10);
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(4361); goto B4361 end else begin D.Step(4357); goto B4357 end;
  B4357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(4361); goto B4361 end;
  B4361:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Token(0,31);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(64);
    D.ResultWord(v5);
    PC := 4379;
    D.Invoke(D.Target(5),33);
    Exit;
  B4379:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(4438); goto B4438 end;
  B4384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(48) shr (v1 and 31)));
    if v2=0 then begin D.Step(4438); goto B4438 end else begin D.Step(4390); goto B4390 end;
  B4390:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+63;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(48) + (v5));
    v7 := LongInt(Int64(v6) - (4));
    D.Bytes[D.ByteIndex(v4,2)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Pool()+64;
    D.CompareText(v8,v9,v10,v11);
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(4417); goto B4417 end else begin D.Step(4413); goto B4413 end;
  B4413:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(4417); goto B4417 end;
  B4417:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Token(0,32);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(64);
    D.ResultWord(v5);
    PC := 4435;
    D.Invoke(D.Target(5),33);
    Exit;
  B4435:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(4438); goto B4438 end;
  B4438:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4445); goto B4445 end else begin D.Step(4441); goto B4441 end;
  B4441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4331); goto B4331 end else begin D.Step(4454); goto B4454 end;
  B4454:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4455, B4459, B4461, B4464, B4467, B4472;
  var v1: LongInt;
  begin
    case PC of
      4455: goto B4455;
      4459: goto B4459;
      4461: goto B4461;
      4464: goto B4464;
      4467: goto B4467;
      4472: goto B4472;
    else D.Trap('invalid continuation') end;
  B4455:
    D.Words[D.Global(10)] := 0;
    PC := 4459;
    D.Enter(33,D.Frame^);
    Exit;
  B4459:
    PC := 4461;
    D.Enter(35,D.Frame^);
    Exit;
  B4461:
    PC := 4464;
    D.Invoke(D.Target(6),8);
    Exit;
  B4464:
    PC := 4467;
    D.Invoke(D.Target(3),1);
    Exit;
  B4467:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 4472;
    D.Invoke(D.Target(3),9);
    Exit;
  B4472:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    144..160: Routine1;
    161..179: Routine2;
    180..198: Routine3;
    199..291: Routine4;
    293..401: Routine5;
    403..418: Routine6;
    419..497: Routine7;
    498..635: Routine8;
    690..953: Routine9;
    954..1141: Routine10;
    1148..1170: Routine11;
    1171..1349: Routine12;
    1356..1378: Routine13;
    1379..1507: Routine14;
    1508..1684: Routine15;
    1685..1879: Routine16;
    1886..2071: Routine17;
    2078..2251: Routine19;
    2252..2276: Routine20;
    2277..2419: Routine21;
    2420..2536: Routine22;
    2537..2695: Routine18;
    2696..2922: Routine23;
    2923..2989: Routine24;
    2990..3056: Routine25;
    3057..3139: Routine27;
    3141..3545: Routine26;
    3549..3614: Routine28;
    3615..3695: Routine29;
    3696..3947: Routine30;
    3948..4071: Routine31;
    4072..4179: Routine32;
    4180..4180: Routine34;
    4196..4310: Routine33;
    4311..4454: Routine35;
    4455..4472: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
