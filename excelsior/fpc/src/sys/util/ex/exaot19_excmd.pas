unit ExAot19_exCmd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ex/exCmd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init19(var Image: TCodeModule);
procedure Run19(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init19(var Image: TCodeModule);
  const DataBytes: array[0..679] of Byte = (
    101,120,67,109,100,0,0,0,37,115,0,0,0,0,0,0,78,79,32,79,85,84,80,85,84,32,70,73,76,69,32,78,
    65,77,69,0,32,243,32,239,32,232,32,242,32,225,32,238,32,233,32,244,32,248,32,32,32,32,230,32,225,32,234,32,
    236,32,63,32,0,0,0,0,78,79,32,66,69,71,73,78,47,69,78,68,32,77,65,82,75,83,0,0,37,115,0,0,
    83,69,65,82,67,72,0,0,69,78,68,32,37,115,0,0,80,82,79,67,69,68,85,82,69,32,37,115,0,0,0,0,
    78,79,84,32,80,65,73,82,69,68,32,68,69,76,73,77,73,84,69,82,0,0,0,0,82,69,80,76,65,67,69,0,
    83,69,65,82,67,72,0,0,85,78,75,78,79,87,78,32,67,79,77,77,65,78,68,0,37,115,0,0,37,115,0,0,
    92,114,0,0,37,115,0,0,62,62,62,32,0,0,0,0,37,115,0,0,37,115,0,0,134,6,0,0,52,7,0,0,
    134,6,0,0,220,6,0,0,225,6,0,0,134,6,0,0,134,6,0,0,134,6,0,0,134,6,0,0,134,6,0,0,
    134,6,0,0,134,6,0,0,134,6,0,0,134,6,0,0,134,6,0,0,52,7,0,0,52,7,0,0,161,6,0,0,
    52,7,0,0,168,6,0,0,52,7,0,0,54,7,0,0,52,7,0,0,52,7,0,0,197,6,0,0,178,6,0,0,
    35,7,0,0,141,6,0,0,28,7,0,0,52,7,0,0,190,6,0,0,230,6,0,0,52,7,0,0,52,7,0,0,
    203,6,0,0,175,6,0,0,184,6,0,0,43,7,0,0,52,7,0,0,151,6,0,0,17,7,0,0,52,7,0,0,
    52,7,0,0,52,7,0,0,23,7,0,0,52,7,0,0,52,7,0,0,52,7,0,0,210,6,0,0,52,7,0,0,
    215,6,0,0,0,0,0,0,37,115,32,62,62,62,32,37,115,0,0,0,92,110,0,0,0,0,0,0,92,110,0,0,
    37,115,0,0,78,79,32,77,69,77,79,82,89,32,70,79,82,32,77,65,82,75,69,82,0,0,0,0,37,45,53,57,
    46,53,57,115,32,37,100,32,60,60,60,32,37,100,0,0,84,66,73,0,0,0,0,0,0,0,0,0,0,0,0,0,
    53,10,0,0,82,7,0,0,144,0,0,0,57,1,0,0,122,1,0,0,203,1,0,0,220,1,0,0,68,5,0,0,
    106,4,0,0,149,5,0,0,216,9,0,0,117,9,0,0,7,9,0,0,210,0,0,0,229,0,0,0,244,0,0,0,
    245,0,0,0,236,1,0,0,102,2,0,0,131,2,0,0,6,3,0,0,78,3,0,0,127,3,0,0,176,3,0,0,
    133,4,0,0,145,4,0,0,2,5,0,0,54,8,0,0,59,8,0,0,63,8,0,0,78,8,0,0,143,8,0,0,
    109,8,0,0,226,8,0,0,106,9,0,0,206,9,0,0,6,0,0,0,32,0,0,0,3,0,0,0,32,0,0,0,
    2,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'exCmd'; Path := Name+'.pas';
    Pool := 128; Procs := 36; Code := Procs;
    Multi := 3; Extra := 96;
    Globals := 33; SetLength(Imports,19);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 18;
    Imports[1].Target := 16;
    Imports[2].Target := 17;
    Imports[3].Target := 32;
    Imports[4].Target := 38;
    Imports[5].Target := 46;
    Imports[6].Target := 3;
    Imports[7].Target := 43;
    Imports[8].Target := 36;
    Imports[9].Target := 61;
    Imports[10].Target := 34;
    Imports[11].Target := 44;
    Imports[12].Target := 6;
    Imports[13].Target := 7;
    Imports[14].Target := 8;
    Imports[15].Target := 45;
    Imports[16].Target := 15;
    Imports[17].Target := 20;
    Imports[18].Target := 62;
  end end;

procedure Run19(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B144, B180, B190, B196, B209;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      144: goto B144;
      180: goto B180;
      190: goto B190;
      196: goto B196;
      209: goto B209;
    else D.Trap('invalid continuation') end;
  B144:
    D.Reserve(4);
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
    v7 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Reserve(2);
    v10 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    D.Words[D.Check(Int64(v9)+0)] := 127;
    v11 := D.Pool()+2;
    D.ResultWord(v11);
    D.ResultWord(2);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 180;
    D.Invoke(D.Target(9),4);
    Exit;
  B180:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 190;
    D.Invoke(D.Target(11),55);
    Exit;
  B190:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 196;
    D.Invoke(D.Target(2),2);
    Exit;
  B196:
    v1 := D.ExternalWord(D.Target(14),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(127);
    D.ResultWord(1);
    PC := 209;
    D.Invoke(D.Target(14),4);
    Exit;
  B209:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B210, B220, B224, B228;
  var v1: LongInt;
  begin
    case PC of
      210: goto B210;
      220: goto B220;
      224: goto B224;
      228: goto B228;
    else D.Trap('invalid continuation') end;
  B210:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(0);
    PC := 220;
    D.Invoke(D.Target(1),4);
    Exit;
  B220:
    D.ResultWord(1);
    PC := 224;
    D.Invoke(D.Target(2),5);
    Exit;
  B224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 228;
    D.Invoke(D.Target(1),4);
    Exit;
  B228:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B229, B239, B243;
  var v1: LongInt;
  begin
    case PC of
      229: goto B229;
      239: goto B239;
      243: goto B243;
    else D.Trap('invalid continuation') end;
  B229:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(1);
    PC := 239;
    D.Invoke(D.Target(2),5);
    Exit;
  B239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 243;
    D.Invoke(D.Target(1),4);
    Exit;
  B243:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B244;
  begin
    case PC of
      244: goto B244;
    else D.Trap('invalid continuation') end;
  B244:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B245, B254, B257, B262, B272, B277, B282, B292, B304, B312;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      245: goto B245;
      254: goto B254;
      257: goto B257;
      262: goto B262;
      272: goto B272;
      277: goto B277;
      282: goto B282;
      292: goto B292;
      304: goto B304;
      312: goto B312;
    else D.Trap('invalid continuation') end;
  B245:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 254;
    D.Invoke(D.Target(9),1);
    Exit;
  B254:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(277); goto B277 end else begin D.Step(262); goto B262 end;
  B262:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(277); goto B277 end else begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(257); goto B257 end;
  B277:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(312); goto B312 end end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.ResultWord(0); begin D.Step(312); goto B312 end end else begin D.Step(292); goto B292 end;
  B292:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 99);
    if v6=0 then begin D.ResultWord(0); begin D.Step(312); goto B312 end end else begin D.Step(304); goto B304 end;
  B304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5=0);
    D.ResultWord(v6);
    begin D.Step(312); goto B312 end;
  B312:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B313, B319, B320, B328, B331, B338, B342, B346, B358, B360, B365, B367, B369, B373, B377;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      313: goto B313;
      319: goto B319;
      320: goto B320;
      328: goto B328;
      331: goto B331;
      338: goto B338;
      342: goto B342;
      346: goto B346;
      358: goto B358;
      360: goto B360;
      365: goto B365;
      367: goto B367;
      369: goto B369;
      373: goto B373;
      377: goto B377;
    else D.Trap('invalid continuation') end;
  B313:
    v1 := D.Words[D.Global(6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(320); goto B320 end else begin D.Step(319); goto B319 end;
  B319:
    D.ReturnFrame();
    Exit;
  B320:
    v1 := D.ExternalWord(D.Target(8),18);
    D.Store(v1);
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 328;
    D.IndirectCall();
    Exit;
  B328:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(338); goto B338 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+3;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B338:
    D.ResultWord(0);
    PC := 342;
    D.Invoke(D.Target(2),81);
    Exit;
  B342:
    D.ResultWord(1);
    PC := 346;
    D.Invoke(D.Target(7),11);
    Exit;
  B346:
    v1 := D.Words[D.Global(6)];
    v2 := D.Token(0,13);
    v3 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 358;
    D.Invoke(D.Target(18),1);
    Exit;
  B358:
    v1 := D.Argument();
    if v1=0 then begin D.Step(369); goto B369 end else begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 365;
    D.Enter(16,D.Frame^);
    Exit;
  B365:
    v1 := D.Argument();
    if v1=0 then begin D.Step(369); goto B369 end else begin D.Step(367); goto B367 end;
  B367:
    D.Words[D.Global(5)] := 10;
    begin D.Step(369); goto B369 end;
  B369:
    D.ResultWord(0);
    PC := 373;
    D.Invoke(D.Target(7),11);
    Exit;
  B373:
    D.ResultWord(1);
    PC := 377;
    D.Invoke(D.Target(2),81);
    Exit;
  B377:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B378, B384, B396, B398, B405, B407, B414, B416, B418, B425, B427, B434, B436, B439, B456;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      378: goto B378;
      384: goto B384;
      396: goto B396;
      398: goto B398;
      405: goto B405;
      407: goto B407;
      414: goto B414;
      416: goto B416;
      418: goto B418;
      425: goto B425;
      427: goto B427;
      434: goto B434;
      436: goto B436;
      439: goto B439;
      456: goto B456;
    else D.Trap('invalid continuation') end;
  B378:
    v1 := D.Words[D.Global(6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(398); goto B398 end else begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Pool()+4;
    v2 := -(1);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 396;
    D.Invoke(D.Target(3),2);
    Exit;
  B396:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B398:
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 405;
    D.Invoke(D.Target(4),3);
    Exit;
  B405:
    v1 := D.Argument();
    if v1=0 then begin D.Step(418); goto B418 end else begin D.Step(407); goto B407 end;
  B407:
    D.ResultWord(45);
    D.ResultWord(102);
    PC := 414;
    D.Invoke(D.Target(4),3);
    Exit;
  B414:
    v1 := D.Argument();
    if v1=0 then begin D.Step(418); goto B418 end else begin D.Step(416); goto B416 end;
  B416:
    D.Words[D.Global(5)] := 10;
    begin D.Step(418); goto B418 end;
  B418:
    D.ResultWord(45);
    D.ResultWord(110);
    PC := 425;
    D.Invoke(D.Target(4),3);
    Exit;
  B425:
    v1 := D.Argument();
    if v1=0 then begin D.Step(439); goto B439 end else begin D.Step(427); goto B427 end;
  B427:
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 434;
    D.Invoke(D.Target(4),3);
    Exit;
  B434:
    v1 := D.Argument();
    if v1=0 then begin D.Step(439); goto B439 end else begin D.Step(436); goto B436 end;
  B436:
    D.Words[D.Global(5)] := 30;
    begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.ExternalWord(D.Target(1),3);
    v4 := D.Words[D.Global(5)];
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 456;
    D.Invoke(D.Target(18),2);
    Exit;
  B456:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B459, B468, B471, B473, B474;
  var v1, v2: LongInt;
  begin
    case PC of
      459: goto B459;
      468: goto B468;
      471: goto B471;
      473: goto B473;
      474: goto B474;
    else D.Trap('invalid continuation') end;
  B459:
    v1 := D.ExternalWord(D.Target(8),19);
    D.Store(v1);
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(1);
    PC := 468;
    D.IndirectCall();
    Exit;
  B468:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(473); goto B473 end else begin D.Step(471); goto B471 end;
  B471:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B473:
    PC := 474;
    D.Enter(4,D.Frame^);
    Exit;
  B474:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B476, B485, B488, B489, B490;
  var v1, v2: LongInt;
  begin
    case PC of
      476: goto B476;
      485: goto B485;
      488: goto B488;
      489: goto B489;
      490: goto B490;
    else D.Trap('invalid continuation') end;
  B476:
    v1 := D.ExternalWord(D.Target(8),19);
    D.Store(v1);
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(1);
    PC := 485;
    D.IndirectCall();
    Exit;
  B485:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(489); goto B489 end else begin D.Step(488); goto B488 end;
  B488:
    D.ReturnFrame();
    Exit;
  B489:
    PC := 490;
    D.Enter(4,D.Frame^);
    Exit;
  B490:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B492, B508, B509, B516, B519, B520, B525, B533, B543, B547, B549, B555, B564, B567, B568, B569, B571, B572, B577, B581, B597, B600, B604, B607, B608, B613;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      492: goto B492;
      508: goto B508;
      509: goto B509;
      516: goto B516;
      519: goto B519;
      520: goto B520;
      525: goto B525;
      533: goto B533;
      543: goto B543;
      547: goto B547;
      549: goto B549;
      555: goto B555;
      564: goto B564;
      567: goto B567;
      568: goto B568;
      569: goto B569;
      571: goto B571;
      572: goto B572;
      577: goto B577;
      581: goto B581;
      597: goto B597;
      600: goto B600;
      604: goto B604;
      607: goto B607;
      608: goto B608;
      613: goto B613;
    else D.Trap('invalid continuation') end;
  B492:
    D.Reserve(3);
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
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v7,0)];
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(509); goto B509 end else begin D.Step(508); goto B508 end;
  B508:
    D.ReturnFrame();
    Exit;
  B509:
    v1 := D.ExternalWord(D.Target(8),18);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 516;
    D.IndirectCall();
    Exit;
  B516:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(520); goto B520 end else begin D.Step(519); goto B519 end;
  B519:
    D.ReturnFrame();
    Exit;
  B520:
    v1 := D.Words[D.Global(6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(572); goto B572 end else begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Pool()+9;
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 533;
    D.Invoke(D.Target(3),3);
    Exit;
  B533:
    v1 := D.Argument();
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(547); goto B547 end end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 78);
    D.ResultWord(v2);
    begin D.Step(547); goto B547 end;
  B547:
    v1 := D.Argument();
    if v1=0 then begin D.Step(525); goto B525 end else begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 89);
    if v2=0 then begin D.Step(572); goto B572 end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.ExternalWord(D.Target(8),19);
    D.Store(v1);
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(1);
    PC := 564;
    D.IndirectCall();
    Exit;
  B564:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(568); goto B568 end else begin D.Step(567); goto B567 end;
  B567:
    D.ReturnFrame();
    Exit;
  B568:
    PC := 569;
    D.Enter(4,D.Frame^);
    Exit;
  B569:
    v1 := D.Argument();
    if v1=0 then begin D.Step(572); goto B572 end else begin D.Step(571); goto B571 end;
  B571:
    D.ReturnFrame();
    Exit;
  B572:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 577;
    D.Invoke(D.Target(2),47);
    Exit;
  B577:
    D.ResultWord(0);
    PC := 581;
    D.Invoke(D.Target(1),4);
    Exit;
  B581:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.ExternalWord(D.Target(1),3);
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Token(0,15);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 597;
    D.Invoke(D.Target(1),10);
    Exit;
  B597:
    PC := 600;
    D.Invoke(D.Target(2),59);
    Exit;
  B600:
    D.ResultWord(1);
    PC := 604;
    D.Invoke(D.Target(2),5);
    Exit;
  B604:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 607;
    D.Enter(2,D.Frame^);
    Exit;
  B607:
    PC := 608;
    D.Enter(3,D.Frame^);
    Exit;
  B608:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 613;
    D.Invoke(D.Target(2),47);
    Exit;
  B613:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B614, B637, B642;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      614: goto B614;
      637: goto B637;
      642: goto B642;
    else D.Trap('invalid continuation') end;
  B614:
    D.Reserve(4);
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
    v7 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Token(0,14);
    v11 := D.Check(D.Frame^+7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 637;
    D.Invoke(D.Target(18),1);
    Exit;
  B637:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 642;
    D.Invoke(D.Target(1),4);
    Exit;
  B642:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B643, B662, B669, B674, B677, B679, B691, B692, B704, B711, B718, B720, B727, B729, B731, B738, B740, B747, B749, B752, B766, B773;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      643: goto B643;
      662: goto B662;
      669: goto B669;
      674: goto B674;
      677: goto B677;
      679: goto B679;
      691: goto B691;
      692: goto B692;
      704: goto B704;
      711: goto B711;
      718: goto B718;
      720: goto B720;
      727: goto B727;
      729: goto B729;
      731: goto B731;
      738: goto B738;
      740: goto B740;
      747: goto B747;
      749: goto B749;
      752: goto B752;
      766: goto B766;
      773: goto B773;
    else D.Trap('invalid continuation') end;
  B643:
    D.Reserve(8);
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
    v7 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+7);
    v9 := D.Check(D.Frame^+9);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 662;
    D.Invoke(D.Target(2),56);
    Exit;
  B662:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 669;
    D.Invoke(D.Target(2),57);
    Exit;
  B669:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(677); goto B677 end end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(677); goto B677 end;
  B677:
    v1 := D.Argument();
    if v1=0 then begin D.Step(692); goto B692 end else begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Pool()+18;
    v2 := -(1);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 691;
    D.Invoke(D.Target(3),2);
    Exit;
  B691:
    D.ReturnFrame();
    Exit;
  B692:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3 = 62);
    D.Words[D.Check(D.Frame^+11)] := v4;
    if v4=0 then begin D.Step(711); goto B711 end else begin D.Step(704); goto B704 end;
  B704:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 711;
    D.Invoke(D.Target(9),7);
    Exit;
  B711:
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 718;
    D.Invoke(D.Target(4),3);
    Exit;
  B718:
    v1 := D.Argument();
    if v1=0 then begin D.Step(731); goto B731 end else begin D.Step(720); goto B720 end;
  B720:
    D.ResultWord(45);
    D.ResultWord(102);
    PC := 727;
    D.Invoke(D.Target(4),3);
    Exit;
  B727:
    v1 := D.Argument();
    if v1=0 then begin D.Step(731); goto B731 end else begin D.Step(729); goto B729 end;
  B729:
    D.Words[D.Global(5)] := 10;
    begin D.Step(731); goto B731 end;
  B731:
    D.ResultWord(45);
    D.ResultWord(110);
    PC := 738;
    D.Invoke(D.Target(4),3);
    Exit;
  B738:
    v1 := D.Argument();
    if v1=0 then begin D.Step(752); goto B752 end else begin D.Step(740); goto B740 end;
  B740:
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 747;
    D.Invoke(D.Target(4),3);
    Exit;
  B747:
    v1 := D.Argument();
    if v1=0 then begin D.Step(752); goto B752 end else begin D.Step(749); goto B749 end;
  B749:
    D.Words[D.Global(5)] := 30;
    begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Global(5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 766;
    D.Invoke(D.Target(18),2);
    Exit;
  B766:
    D.Release(2);
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 773;
    D.Invoke(D.Target(1),4);
    Exit;
  B773:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B774, B787, B788, B791, B793, B824, B833, B842, B845;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      774: goto B774;
      787: goto B787;
      788: goto B788;
      791: goto B791;
      793: goto B793;
      824: goto B824;
      833: goto B833;
      842: goto B842;
      845: goto B845;
    else D.Trap('invalid continuation') end;
  B774:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,0)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(788); goto B788 end else begin D.Step(787); goto B787 end;
  B787:
    D.ReturnFrame();
    Exit;
  B788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(793); goto B793 end else begin D.Step(791); goto B791 end;
  B791:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(793); goto B793 end;
  B793:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v3;
    v4 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 127;
    v7 := D.Pool()+23;
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 824;
    D.Invoke(D.Target(9),4);
    Exit;
  B824:
    D.Release(3);
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 833;
    D.Invoke(D.Target(2),71);
    Exit;
  B833:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 842;
    D.Invoke(D.Target(2),49);
    Exit;
  B842:
    PC := 845;
    D.Invoke(D.Target(2),72);
    Exit;
  B845:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B846, B884, B894;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      846: goto B846;
      884: goto B884;
      894: goto B894;
    else D.Trap('invalid continuation') end;
  B846:
    D.Reserve(5);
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
    v8 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Reserve(2);
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+1)] := v11;
    D.Words[D.Check(Int64(v10)+0)] := 127;
    v12 := D.Pool()+26;
    D.ResultWord(v12);
    D.ResultWord(6);
    D.SaveValues();
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+0)] := v14;
    D.RestoreValues(v13);
    D.ResultWord(0);
    PC := 884;
    D.Invoke(D.Target(9),4);
    Exit;
  B884:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 894;
    D.Enter(20,D.Frame^);
    Exit;
  B894:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B895, B933, B943;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      895: goto B895;
      933: goto B933;
      943: goto B943;
    else D.Trap('invalid continuation') end;
  B895:
    D.Reserve(5);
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
    v8 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Reserve(2);
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+1)] := v11;
    D.Words[D.Check(Int64(v10)+0)] := 127;
    v12 := D.Pool()+28;
    D.ResultWord(v12);
    D.ResultWord(12);
    D.SaveValues();
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+0)] := v14;
    D.RestoreValues(v13);
    D.ResultWord(0);
    PC := 933;
    D.Invoke(D.Target(9),4);
    Exit;
  B933:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 943;
    D.Enter(20,D.Frame^);
    Exit;
  B943:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B944, B967, B968, B976, B981, B988, B997, B1015, B1024, B1036, B1037, B1051, B1056, B1063, B1082, B1092, B1094, B1107, B1124, B1129;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      944: goto B944;
      967: goto B967;
      968: goto B968;
      976: goto B976;
      981: goto B981;
      988: goto B988;
      997: goto B997;
      1015: goto B1015;
      1024: goto B1024;
      1036: goto B1036;
      1037: goto B1037;
      1051: goto B1051;
      1056: goto B1056;
      1063: goto B1063;
      1082: goto B1082;
      1092: goto B1092;
      1094: goto B1094;
      1107: goto B1107;
      1124: goto B1124;
      1129: goto B1129;
    else D.Trap('invalid continuation') end;
  B944:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v7,0)];
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(968); goto B968 end else begin D.Step(967); goto B967 end;
  B967:
    D.ReturnFrame();
    Exit;
  B968:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(976); goto B976 end;
  B976:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1015); goto B1015 end else begin D.Step(981); goto B981 end;
  B981:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1015); goto B1015 end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1015); goto B1015 end else begin D.Step(997); goto B997 end;
  B997:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(976); goto B976 end;
  B1015:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1037); goto B1037 end else begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Pool()+32;
    v2 := -(1);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1036;
    D.Invoke(D.Target(3),2);
    Exit;
  B1036:
    D.ReturnFrame();
    Exit;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    v4 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v4)],1);
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1082); goto B1082 end else begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1082); goto B1082 end else begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(1051); goto B1051 end;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1092); goto B1092 end;
  B1092:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(1094); goto B1094 end;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v3;
    v4 := D.Pool()+38;
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 1107;
    D.Invoke(D.Target(2),71);
    Exit;
  B1107:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(127);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1124;
    D.Invoke(D.Target(2),50);
    Exit;
  B1124:
    D.Release(2);
    PC := 1129;
    D.Invoke(D.Target(2),72);
    Exit;
  B1129:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1130, B1136, B1137, B1144, B1153, B1156;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1130: goto B1130;
      1136: goto B1136;
      1137: goto B1137;
      1144: goto B1144;
      1153: goto B1153;
      1156: goto B1156;
    else D.Trap('invalid continuation') end;
  B1130:
    v1 := D.Words[D.Global(2)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1136); goto B1136 end;
  B1136:
    D.ReturnFrame();
    Exit;
  B1137:
    v1 := D.Pool()+40;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1144;
    D.Invoke(D.Target(2),71);
    Exit;
  B1144:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1153;
    D.Invoke(D.Target(2),49);
    Exit;
  B1153:
    PC := 1156;
    D.Invoke(D.Target(2),72);
    Exit;
  B1156:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1157, B1168;
  var v1, v2: LongInt;
  begin
    case PC of
      1157: goto B1157;
      1168: goto B1168;
    else D.Trap('invalid continuation') end;
  B1157:
    v1 := D.Pool()+42;
    v2 := -(1);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1168;
    D.Invoke(D.Target(3),2);
    Exit;
  B1168:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1169, B1180, B1191, B1201, B1211, B1221, B1223, B1234, B1242, B1244, B1245, B1255, B1269, B1273, B1275, B1276, B1281;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1169: goto B1169;
      1180: goto B1180;
      1191: goto B1191;
      1201: goto B1201;
      1211: goto B1211;
      1221: goto B1221;
      1223: goto B1223;
      1234: goto B1234;
      1242: goto B1242;
      1244: goto B1244;
      1245: goto B1245;
      1255: goto B1255;
      1269: goto B1269;
      1273: goto B1273;
      1275: goto B1275;
      1276: goto B1276;
      1281: goto B1281;
    else D.Trap('invalid continuation') end;
  B1169:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1180;
    D.Invoke(D.Target(2),48);
    Exit;
  B1180:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 1191;
    D.Invoke(D.Target(9),12);
    Exit;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 43);
    if v5=0 then begin D.Step(1223); goto B1223 end else begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 45);
    if v5=0 then begin D.Step(1223); goto B1223 end else begin D.Step(1221); goto B1221 end;
  B1221:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1223); goto B1223 end;
  B1223:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1234;
    D.Invoke(D.Target(9),15);
    Exit;
  B1234:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1242); goto B1242 end;
  B1242:
    PC := 1244;
    D.Enter(24,D.Frame^);
    Exit;
  B1244:
    D.ReturnFrame();
    Exit;
  B1245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(1276); goto B1276 end else begin D.Step(1255); goto B1255 end;
  B1255:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    v6 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1269;
    D.Invoke(D.Target(9),15);
    Exit;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1276); goto B1276 end else begin D.Step(1273); goto B1273 end;
  B1273:
    PC := 1275;
    D.Enter(24,D.Frame^);
    Exit;
  B1275:
    D.ReturnFrame();
    Exit;
  B1276:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1281;
    D.Invoke(D.Target(2),47);
    Exit;
  B1281:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1282, B1310, B1319, B1345;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1282: goto B1282;
      1310: goto B1310;
      1319: goto B1319;
      1345: goto B1345;
    else D.Trap('invalid continuation') end;
  B1282:
    D.SaveValues();
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+46;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1310;
    D.Invoke(D.Target(9),4);
    Exit;
  B1310:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(3),2)] := v1;
    PC := 1319;
    D.Invoke(D.Target(3),1);
    Exit;
  B1319:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+47;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 1345;
    D.Invoke(D.Target(9),4);
    Exit;
  B1345:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1348, B1357, B1367, B1371, B1396, B1402, B1414, B1418, B1421, B1424, B1428;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1348: goto B1348;
      1357: goto B1357;
      1367: goto B1367;
      1371: goto B1371;
      1396: goto B1396;
      1402: goto B1402;
      1414: goto B1414;
      1418: goto B1418;
      1421: goto B1421;
      1424: goto B1424;
      1428: goto B1428;
    else D.Trap('invalid continuation') end;
  B1348:
    D.Reserve(2);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1357;
    D.Invoke(D.Target(17),28);
    Exit;
  B1357:
    v1 := D.Pool()+48;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1367;
    D.Invoke(D.Target(6),5);
    Exit;
  B1367:
    D.ResultWord(0);
    PC := 1371;
    D.Invoke(D.Target(6),13);
    Exit;
  B1371:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+49;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1396;
    D.Invoke(D.Target(9),4);
    Exit;
  B1396:
    D.Release(3);
    D.ResultWord(0);
    PC := 1402;
    D.Invoke(D.Target(2),80);
    Exit;
  B1402:
    v1 := D.ExternalWord(D.Target(17),7);
    v2 := D.Pool()+50;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(127);
    PC := 1414;
    D.Enter(26,D.Frame^);
    Exit;
  B1414:
    D.ResultWord(1);
    PC := 1418;
    D.Invoke(D.Target(2),80);
    Exit;
  B1418:
    PC := 1421;
    D.Invoke(D.Target(17),29);
    Exit;
  B1421:
    PC := 1424;
    D.Invoke(D.Target(2),78);
    Exit;
  B1424:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1428;
    D.Enter(9,D.Frame^);
    Exit;
  B1428:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1429, B1449, B1450, B1475, B1485, B1493, B1501, B1503, B1511, B1521, B1523, B1531, B1541, B1543, B1551, B1561, B1565, B1573, B1583, B1585, B1593, B1601, B1603, B1613, B1617, B1621, B1626, B1632, B1638, B1649, B1657, B1667, B1670, B1675, B1677, B1685, B1687, B1695, B1697, B1702, B1704, B1709, B1711, B1712, B1714, B1718, B1720, B1724, B1726, B1731, B1733, B1737, B1739, B1744, B1746, B1749, B1751, B1754, B1756, B1759, B1761, B1764, B1766, B1774, B1777, B1779, B1787, B1790, B1792, B1800, B1803, B1805, B1807, B1809, B1813, B1815, B1816, B1818, B1820, B1825, B1827, B1833, B1835, B1841, B1843, B1844, B1846, B1871;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1429: goto B1429;
      1449: goto B1449;
      1450: goto B1450;
      1475: goto B1475;
      1485: goto B1485;
      1493: goto B1493;
      1501: goto B1501;
      1503: goto B1503;
      1511: goto B1511;
      1521: goto B1521;
      1523: goto B1523;
      1531: goto B1531;
      1541: goto B1541;
      1543: goto B1543;
      1551: goto B1551;
      1561: goto B1561;
      1565: goto B1565;
      1573: goto B1573;
      1583: goto B1583;
      1585: goto B1585;
      1593: goto B1593;
      1601: goto B1601;
      1603: goto B1603;
      1613: goto B1613;
      1617: goto B1617;
      1621: goto B1621;
      1626: goto B1626;
      1632: goto B1632;
      1638: goto B1638;
      1649: goto B1649;
      1657: goto B1657;
      1667: goto B1667;
      1670: goto B1670;
      1675: goto B1675;
      1677: goto B1677;
      1685: goto B1685;
      1687: goto B1687;
      1695: goto B1695;
      1697: goto B1697;
      1702: goto B1702;
      1704: goto B1704;
      1709: goto B1709;
      1711: goto B1711;
      1712: goto B1712;
      1714: goto B1714;
      1718: goto B1718;
      1720: goto B1720;
      1724: goto B1724;
      1726: goto B1726;
      1731: goto B1731;
      1733: goto B1733;
      1737: goto B1737;
      1739: goto B1739;
      1744: goto B1744;
      1746: goto B1746;
      1749: goto B1749;
      1751: goto B1751;
      1754: goto B1754;
      1756: goto B1756;
      1759: goto B1759;
      1761: goto B1761;
      1764: goto B1764;
      1766: goto B1766;
      1774: goto B1774;
      1777: goto B1777;
      1779: goto B1779;
      1787: goto B1787;
      1790: goto B1790;
      1792: goto B1792;
      1800: goto B1800;
      1803: goto B1803;
      1805: goto B1805;
      1807: goto B1807;
      1809: goto B1809;
      1813: goto B1813;
      1815: goto B1815;
      1816: goto B1816;
      1818: goto B1818;
      1820: goto B1820;
      1825: goto B1825;
      1827: goto B1827;
      1833: goto B1833;
      1835: goto B1835;
      1841: goto B1841;
      1843: goto B1843;
      1844: goto B1844;
      1846: goto B1846;
      1871: goto B1871;
    else D.Trap('invalid continuation') end;
  B1429:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+54;
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,0)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(1450); goto B1450 end else begin D.Step(1449); goto B1449 end;
  B1449:
    D.ReturnFrame();
    Exit;
  B1450:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+52;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1475;
    D.Invoke(D.Target(9),4);
    Exit;
  B1475:
    D.Release(3);
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1485); goto B1485 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(1503); goto B1503 end else begin D.Step(1493); goto B1493 end;
  B1493:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1501;
    D.Invoke(D.Target(9),7);
    Exit;
  B1501:
    begin D.Step(1485); goto B1485 end;
  B1503:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 36);
    if v3=0 then begin D.Step(1523); goto B1523 end else begin D.Step(1511); goto B1511 end;
  B1511:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1521;
    D.Invoke(D.Target(9),7);
    Exit;
  B1521:
    begin D.Step(1485); goto B1485 end;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 35);
    if v3=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1531); goto B1531 end;
  B1531:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1541;
    D.Invoke(D.Target(9),7);
    Exit;
  B1541:
    begin D.Step(1485); goto B1485 end;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 61);
    if v3=0 then begin D.Step(1565); goto B1565 end else begin D.Step(1551); goto B1551 end;
  B1551:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1561;
    D.Invoke(D.Target(9),7);
    Exit;
  B1561:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(1485); goto B1485 end;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 33);
    if v3=0 then begin D.Step(1585); goto B1585 end else begin D.Step(1573); goto B1573 end;
  B1573:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1583;
    D.Invoke(D.Target(9),7);
    Exit;
  B1583:
    begin D.Step(1485); goto B1485 end;
  B1585:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1593); goto B1593 end;
  B1593:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1601;
    D.Invoke(D.Target(9),7);
    Exit;
  B1601:
    begin D.Step(1585); goto B1585 end;
  B1603:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(97 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1617); goto B1617 end end else begin D.Step(1613); goto B1613 end;
  B1613:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1621); goto B1621 end;
  B1621:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1626); goto B1626 end;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 45);
    if v2=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1632); goto B1632 end;
  B1632:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 43);
    if v2=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1638); goto B1638 end;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1649); goto B1649 end;
  B1649:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1657;
    D.Invoke(D.Target(9),7);
    Exit;
  B1657:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (43));
    v3 := Ord((v2>=0) and (v2<=50));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1843); goto B1843 end else begin D.Step(1667); goto B1667 end;
  B1667:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1670:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1675;
    D.Enter(25,D.Frame^);
    Exit;
  B1675:
    begin D.Step(1846); goto B1846 end;
  B1677:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1685;
    D.Enter(20,D.Frame^);
    Exit;
  B1685:
    begin D.Step(1846); goto B1846 end;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1695;
    D.Enter(23,D.Frame^);
    Exit;
  B1695:
    begin D.Step(1846); goto B1846 end;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1702;
    D.Enter(18,D.Frame^);
    Exit;
  B1702:
    begin D.Step(1846); goto B1846 end;
  B1704:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1709;
    D.Enter(19,D.Frame^);
    Exit;
  B1709:
    begin D.Step(1846); goto B1846 end;
  B1711:
    PC := 1712;
    D.Enter(8,D.Frame^);
    Exit;
  B1712:
    begin D.Step(1846); goto B1846 end;
  B1714:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1718;
    D.Invoke(D.Target(2),60);
    Exit;
  B1718:
    begin D.Step(1846); goto B1846 end;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1724;
    D.Invoke(D.Target(2),61);
    Exit;
  B1724:
    begin D.Step(1846); goto B1846 end;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1731;
    D.Invoke(D.Target(2),63);
    Exit;
  B1731:
    begin D.Step(1846); goto B1846 end;
  B1733:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1737;
    D.Invoke(D.Target(2),62);
    Exit;
  B1737:
    begin D.Step(1846); goto B1846 end;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1744;
    D.Invoke(D.Target(2),64);
    Exit;
  B1744:
    begin D.Step(1846); goto B1846 end;
  B1746:
    PC := 1749;
    D.Invoke(D.Target(2),51);
    Exit;
  B1749:
    begin D.Step(1846); goto B1846 end;
  B1751:
    PC := 1754;
    D.Invoke(D.Target(2),52);
    Exit;
  B1754:
    begin D.Step(1846); goto B1846 end;
  B1756:
    PC := 1759;
    D.Invoke(D.Target(2),53);
    Exit;
  B1759:
    begin D.Step(1846); goto B1846 end;
  B1761:
    PC := 1764;
    D.Invoke(D.Target(2),59);
    Exit;
  B1764:
    begin D.Step(1846); goto B1846 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 91);
    if v3=0 then begin D.Step(1779); goto B1779 end else begin D.Step(1774); goto B1774 end;
  B1774:
    PC := 1777;
    D.Invoke(D.Target(2),54);
    Exit;
  B1777:
    begin D.Step(1846); goto B1846 end;
  B1779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 46);
    if v3=0 then begin D.Step(1792); goto B1792 end else begin D.Step(1787); goto B1787 end;
  B1787:
    PC := 1790;
    D.Invoke(D.Target(2),54);
    Exit;
  B1790:
    begin D.Step(1846); goto B1846 end;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 93);
    if v3=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1800); goto B1800 end;
  B1800:
    PC := 1803;
    D.Invoke(D.Target(2),55);
    Exit;
  B1803:
    begin D.Step(1846); goto B1846 end;
  B1805:
    PC := 1807;
    D.Enter(24,D.Frame^);
    Exit;
  B1807:
    begin D.Step(1846); goto B1846 end;
  B1809:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1813;
    D.Enter(2,D.Frame^);
    Exit;
  B1813:
    begin D.Step(1846); goto B1846 end;
  B1815:
    PC := 1816;
    D.Enter(4,D.Frame^);
    Exit;
  B1816:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1846); goto B1846 end else begin D.Step(1818); goto B1818 end;
  B1818:
    begin D.Step(1846); goto B1846 end;
  B1820:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1825;
    D.Enter(17,D.Frame^);
    Exit;
  B1825:
    begin D.Step(1846); goto B1846 end;
  B1827:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    PC := 1833;
    D.Enter(21,D.Frame^);
    Exit;
  B1833:
    begin D.Step(1846); goto B1846 end;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    PC := 1841;
    D.Enter(22,D.Frame^);
    Exit;
  B1841:
    begin D.Step(1846); goto B1846 end;
  B1843:
    v1 := D.Argument();
    begin D.Step(1844); goto B1844 end;
  B1844:
    PC := 1846;
    D.Enter(24,D.Frame^);
    Exit;
  B1846:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+53;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1871;
    D.Invoke(D.Target(9),4);
    Exit;
  B1871:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1874, B1894, B1903, B1912, B1916, B1920, B1926, B1930, B1934, B1946, B1974, B2023, B2033, B2043, B2051, B2057, B2066, B2076, B2078, B2082, B2086, B2090, B2097, B2101;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1874: goto B1874;
      1894: goto B1894;
      1903: goto B1903;
      1912: goto B1912;
      1916: goto B1916;
      1920: goto B1920;
      1926: goto B1926;
      1930: goto B1930;
      1934: goto B1934;
      1946: goto B1946;
      1974: goto B1974;
      2023: goto B2023;
      2033: goto B2033;
      2043: goto B2043;
      2051: goto B2051;
      2057: goto B2057;
      2066: goto B2066;
      2076: goto B2076;
      2078: goto B2078;
      2082: goto B2082;
      2086: goto B2086;
      2090: goto B2090;
      2097: goto B2097;
      2101: goto B2101;
    else D.Trap('invalid continuation') end;
  B1874:
    D.Reserve(5);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.ResultWord(0);
    PC := 1894;
    D.Invoke(D.Target(17),8);
    Exit;
  B1894:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 1903;
    D.Invoke(D.Target(9),3);
    Exit;
  B1903:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1912;
    D.Invoke(D.Target(11),55);
    Exit;
  B1912:
    D.ResultWord(1);
    PC := 1916;
    D.Invoke(D.Target(13),5);
    Exit;
  B1916:
    D.ResultWord(0);
    PC := 1920;
    D.Invoke(D.Target(2),80);
    Exit;
  B1920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+105;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1926); goto B1926 end;
  B1926:
    D.ResultWord(1);
    PC := 1930;
    D.Invoke(D.Target(7),11);
    Exit;
  B1930:
    D.ResultWord(0);
    PC := 1934;
    D.Invoke(D.Target(17),8);
    Exit;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Global(10)];
    v5 := LongInt(Int64(v4) + (4));
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1946;
    D.Invoke(D.Target(13),1);
    Exit;
  B1946:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+106;
    D.ResultWord(v4);
    D.ResultWord(9);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1974;
    D.Invoke(D.Target(9),4);
    Exit;
  B1974:
    D.Release(4);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(5);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 127;
    v5 := D.ExternalWord(D.Target(6),5);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v2)+4)] := v7;
    v8 := D.ExternalWord(D.Target(6),5);
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v9) - (2));
    v11 := D.Words[D.Global(10)];
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v12,0)] := Byte(27);
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 2023;
    D.Invoke(D.Target(5),2);
    Exit;
  B2023:
    D.Release(6);
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 27);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2078); goto B2078 end else begin D.Step(2033); goto B2033 end;
  B2033:
    v1 := D.Pool()+109;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2043;
    D.Invoke(D.Target(6),5);
    Exit;
  B2043:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+110;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1926); goto B1926 end else begin D.Step(2051); goto B2051 end;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2057;
    D.Invoke(D.Target(13),2);
    Exit;
  B2057:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 2066;
    D.Invoke(D.Target(13),3);
    Exit;
  B2066:
    v1 := D.Pool()+111;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2076;
    D.Invoke(D.Target(6),5);
    Exit;
  B2076:
    begin D.Step(1926); goto B1926 end;
  B2078:
    D.ResultWord(0);
    PC := 2082;
    D.Invoke(D.Target(13),5);
    Exit;
  B2082:
    D.ResultWord(1);
    PC := 2086;
    D.Invoke(D.Target(2),80);
    Exit;
  B2086:
    D.ResultWord(0);
    PC := 2090;
    D.Invoke(D.Target(7),11);
    Exit;
  B2090:
    v1 := D.ExternalWord(D.Target(19),2);
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 2097;
    D.Invoke(D.Target(17),8);
    Exit;
  B2097:
    D.ResultWord(1);
    PC := 2101;
    D.Invoke(D.Target(2),5);
    Exit;
  B2101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2102, B2106;
  begin
    case PC of
      2102: goto B2102;
      2106: goto B2106;
    else D.Trap('invalid continuation') end;
  B2102:
    D.ResultWord(1);
    PC := 2106;
    D.Invoke(D.Target(2),5);
    Exit;
  B2106:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2107;
  var v1: LongInt;
  begin
    case PC of
      2107: goto B2107;
    else D.Trap('invalid continuation') end;
  B2107:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2111, B2125;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2111: goto B2111;
      2125: goto B2125;
    else D.Trap('invalid continuation') end;
  B2111:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(19),2);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Token(0,27);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2125;
    D.Invoke(D.Target(1),10);
    Exit;
  B2125:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2126, B2154;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2126: goto B2126;
      2154: goto B2154;
    else D.Trap('invalid continuation') end;
  B2126:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Pool()+112;
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 2154;
    D.Invoke(D.Target(9),4);
    Exit;
  B2154:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2157, B2169, B2178, B2190;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2157: goto B2157;
      2169: goto B2169;
      2178: goto B2178;
      2190: goto B2190;
    else D.Trap('invalid continuation') end;
  B2157:
    v1 := D.Pool()+113;
    v2 := -(1);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2169;
    D.Invoke(D.Target(3),2);
    Exit;
  B2169:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2178;
    D.Invoke(D.Target(2),47);
    Exit;
  B2178:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2190;
    D.Invoke(D.Target(3),2);
    Exit;
  B2190:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2191, B2201, B2206, B2208, B2209, B2236, B2243, B2253, B2270;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2191: goto B2191;
      2201: goto B2201;
      2206: goto B2206;
      2208: goto B2208;
      2209: goto B2209;
      2236: goto B2236;
      2243: goto B2243;
      2253: goto B2253;
      2270: goto B2270;
    else D.Trap('invalid continuation') end;
  B2191:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 2201;
    D.Invoke(D.Target(1),14);
    Exit;
  B2201:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2209); goto B2209 end else begin D.Step(2206); goto B2206 end;
  B2206:
    PC := 2208;
    D.Enter(32,D.Frame^);
    Exit;
  B2208:
    D.ReturnFrame();
    Exit;
  B2209:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Reserve(2);
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v8) + (5));
    D.Words[D.Check(Int64(v7)+1)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 63;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 2236;
    D.Invoke(D.Target(9),4);
    Exit;
  B2236:
    D.Release(2);
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2253); goto B2253 end else begin D.Step(2243); goto B2243 end;
  B2243:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := v3;
    begin D.Step(2270); goto B2270 end;
  B2253:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v10)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(11)] := v12;
    begin D.Step(2270); goto B2270 end;
  B2270:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2274, B2283, B2284, B2288, B2293, B2304, B2308;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2274: goto B2274;
      2283: goto B2283;
      2284: goto B2284;
      2288: goto B2288;
      2293: goto B2293;
      2304: goto B2304;
      2308: goto B2308;
    else D.Trap('invalid continuation') end;
  B2274:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2284); goto B2284 end else begin D.Step(2283); goto B2283 end;
  B2283:
    D.ReturnFrame();
    Exit;
  B2284:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    begin D.Step(2288); goto B2288 end;
  B2288:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2308); goto B2308 end else begin D.Step(2293); goto B2293 end;
  B2293:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Global(11);
    v4 := -(21);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2304;
    D.Invoke(D.Target(1),14);
    Exit;
  B2304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(11)] := v1;
    begin D.Step(2288); goto B2288 end;
  B2308:
    D.Words[D.Global(12)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2311, B2409;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2311: goto B2311;
      2409: goto B2409;
    else D.Trap('invalid continuation') end;
  B2311:
    v1 := D.Token(0,28);
    D.Words[D.ExternalAddress(D.Target(8),3)] := v1;
    v2 := D.Token(2,48);
    D.Words[D.ExternalAddress(D.Target(8),5)] := v2;
    v3 := D.Token(1,4);
    D.Words[D.ExternalAddress(D.Target(8),4)] := v3;
    v4 := D.Token(0,27);
    D.Words[D.ExternalAddress(D.Target(8),13)] := v4;
    v5 := D.Token(1,8);
    D.Words[D.ExternalAddress(D.Target(8),6)] := v5;
    v6 := D.Token(2,47);
    D.Words[D.ExternalAddress(D.Target(8),14)] := v6;
    v7 := D.Token(1,6);
    D.Words[D.ExternalAddress(D.Target(8),7)] := v7;
    v8 := D.Token(2,58);
    D.Words[D.ExternalAddress(D.Target(8),15)] := v8;
    v9 := D.Token(1,7);
    D.Words[D.ExternalAddress(D.Target(8),8)] := v9;
    v10 := D.Token(3,2);
    D.Words[D.ExternalAddress(D.Target(8),16)] := v10;
    v11 := D.Token(0,29);
    D.Words[D.ExternalAddress(D.Target(8),9)] := v11;
    v12 := D.Token(0,30);
    D.Words[D.ExternalAddress(D.Target(8),2)] := v12;
    v13 := D.Token(1,11);
    D.Words[D.ExternalAddress(D.Target(8),10)] := v13;
    v14 := D.Token(0,31);
    D.Words[D.ExternalAddress(D.Target(8),17)] := v14;
    v15 := D.Token(1,9);
    D.Words[D.ExternalAddress(D.Target(8),11)] := v15;
    v16 := D.Token(1,5);
    D.Words[D.ExternalAddress(D.Target(8),12)] := v16;
    PC := 2409;
    D.Enter(33,D.Frame^);
    Exit;
  B2409:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2410, B2415, B2418, B2420;
  var v1: LongInt;
  begin
    case PC of
      2410: goto B2410;
      2415: goto B2415;
      2418: goto B2418;
      2420: goto B2420;
    else D.Trap('invalid continuation') end;
  B2410:
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 2415;
    D.Invoke(D.Target(12),7);
    Exit;
  B2415:
    PC := 2418;
    D.Invoke(D.Target(7),5);
    Exit;
  B2418:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2410); goto B2410 end else begin D.Step(2420); goto B2420 end;
  B2420:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2421, B2428, B2429, B2432, B2437, B2440, B2446, B2452, B2459, B2471, B2498, B2504, B2506, B2509;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2421: goto B2421;
      2428: goto B2428;
      2429: goto B2429;
      2432: goto B2432;
      2437: goto B2437;
      2440: goto B2440;
      2446: goto B2446;
      2452: goto B2452;
      2459: goto B2459;
      2471: goto B2471;
      2498: goto B2498;
      2504: goto B2504;
      2506: goto B2506;
      2509: goto B2509;
    else D.Trap('invalid continuation') end;
  B2421:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2429); goto B2429 end else begin D.Step(2428); goto B2428 end;
  B2428:
    D.ReturnFrame();
    Exit;
  B2429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2437); goto B2437 end else begin D.Step(2432); goto B2432 end;
  B2432:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(11)] := v2;
    begin D.Step(2440); goto B2440 end;
  B2437:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(11)] := v2;
    begin D.Step(2440); goto B2440 end;
  B2440:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2459); goto B2459 end else begin D.Step(2446); goto B2446 end;
  B2446:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2459); goto B2459 end else begin D.Step(2452); goto B2452 end;
  B2452:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2459;
    D.Invoke(D.Target(2),47);
    Exit;
  B2459:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(6),5);
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.ResultWord(v4);
    PC := 2471;
    D.Invoke(D.Target(6),37);
    Exit;
  B2471:
    v1 := D.Pool()+119;
    v2 := D.Reserve(3);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Global(11)];
    v5 := LongInt(Int64(v4) + (5));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Global(11)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(Int64(v3)+1)] := v7;
    v8 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+2)] := v8;
    D.RestoreValues(v3);
    D.ResultWord(2);
    PC := 2498;
    D.Invoke(D.Target(3),2);
    Exit;
  B2498:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2504;
    D.Invoke(D.Target(6),37);
    Exit;
  B2504:
    PC := 2506;
    D.Enter(34,D.Frame^);
    Exit;
  B2506:
    PC := 2509;
    D.Invoke(D.Target(2),79);
    Exit;
  B2509:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2510, B2519;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2510: goto B2510;
      2519: goto B2519;
    else D.Trap('invalid continuation') end;
  B2510:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2519;
    D.Invoke(D.Target(3),2);
    Exit;
  B2519:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2520, B2538, B2542, B2543, B2550, B2553, B2557, B2571, B2580, B2584, B2592, B2596, B2601, B2603, B2604, B2606, B2609, B2612;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2520: goto B2520;
      2538: goto B2538;
      2542: goto B2542;
      2543: goto B2543;
      2550: goto B2550;
      2553: goto B2553;
      2557: goto B2557;
      2571: goto B2571;
      2580: goto B2580;
      2584: goto B2584;
      2592: goto B2592;
      2596: goto B2596;
      2601: goto B2601;
      2603: goto B2603;
      2604: goto B2604;
      2606: goto B2606;
      2609: goto B2609;
      2612: goto B2612;
    else D.Trap('invalid continuation') end;
  B2520:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2538;
    D.Invoke(D.Target(10),16);
    Exit;
  B2538:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2543); goto B2543 end else begin D.Step(2542); goto B2542 end;
  B2542:
    D.ReturnFrame();
    Exit;
  B2543:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 2550;
    D.Enter(12,D.Frame^);
    Exit;
  B2550:
    PC := 2553;
    D.Invoke(D.Target(2),79);
    Exit;
  B2553:
    D.ResultWord(1);
    PC := 2557;
    D.Invoke(D.Target(7),11);
    Exit;
  B2557:
    v1 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Token(0,35);
    D.Words[D.ExternalAddress(D.Target(13),2)] := v2;
    D.ResultWord(1);
    PC := 2571;
    D.Invoke(D.Target(13),5);
    Exit;
  B2571:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Pool()+124;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 2580;
    D.Invoke(D.Target(13),3);
    Exit;
  B2580:
    D.ResultWord(0);
    PC := 2584;
    D.Invoke(D.Target(13),5);
    Exit;
  B2584:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.ExternalAddress(D.Target(13),2)] := v1;
    D.ResultWord(0);
    PC := 2592;
    D.Invoke(D.Target(7),11);
    Exit;
  B2592:
    D.ResultWord(1);
    PC := 2596;
    D.Invoke(D.Target(2),5);
    Exit;
  B2596:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2604); goto B2604 end else begin D.Step(2601); goto B2601 end;
  B2601:
    D.ResultWord(0);
    PC := 2603;
    D.Enter(11,D.Frame^);
    Exit;
  B2603:
    D.ReturnFrame();
    Exit;
  B2604:
    PC := 2606;
    D.Enter(34,D.Frame^);
    Exit;
  B2606:
    PC := 2609;
    D.Invoke(D.Target(17),66);
    Exit;
  B2609:
    PC := 2612;
    D.Invoke(D.Target(2),79);
    Exit;
  B2612:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2613, B2635, B2655, B2675, B2688, B2698, B2700, B2707, B2709, B2711, B2718, B2720, B2727, B2729, B2732;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2613: goto B2613;
      2635: goto B2635;
      2655: goto B2655;
      2675: goto B2675;
      2688: goto B2688;
      2698: goto B2698;
      2700: goto B2700;
      2707: goto B2707;
      2709: goto B2709;
      2711: goto B2711;
      2718: goto B2718;
      2720: goto B2720;
      2727: goto B2727;
      2729: goto B2729;
      2732: goto B2732;
    else D.Trap('invalid continuation') end;
  B2613:
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.Pool()+125;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2635;
    D.Invoke(D.Target(9),4);
    Exit;
  B2635:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.Pool()+126;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2655;
    D.Invoke(D.Target(9),4);
    Exit;
  B2655:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.Pool()+127;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2675;
    D.Invoke(D.Target(9),4);
    Exit;
  B2675:
    D.Release(2);
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 0;
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 2688;
    D.Invoke(D.Target(5),3);
    Exit;
  B2688:
    D.Words[D.Global(5)] := 30;
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 2698;
    D.Invoke(D.Target(4),3);
    Exit;
  B2698:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2711); goto B2711 end else begin D.Step(2700); goto B2700 end;
  B2700:
    D.ResultWord(45);
    D.ResultWord(102);
    PC := 2707;
    D.Invoke(D.Target(4),3);
    Exit;
  B2707:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2711); goto B2711 end else begin D.Step(2709); goto B2709 end;
  B2709:
    D.Words[D.Global(5)] := 10;
    begin D.Step(2711); goto B2711 end;
  B2711:
    D.ResultWord(45);
    D.ResultWord(110);
    PC := 2718;
    D.Invoke(D.Target(4),3);
    Exit;
  B2718:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2732); goto B2732 end else begin D.Step(2720); goto B2720 end;
  B2720:
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 2727;
    D.Invoke(D.Target(4),3);
    Exit;
  B2727:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2732); goto B2732 end else begin D.Step(2729); goto B2729 end;
  B2729:
    D.Words[D.Global(5)] := 30;
    begin D.Step(2732); goto B2732 end;
  B2732:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    144..209: Routine2;
    210..228: Routine13;
    229..243: Routine14;
    244..244: Routine15;
    245..312: Routine16;
    313..377: Routine3;
    378..456: Routine4;
    459..474: Routine5;
    476..490: Routine6;
    492..613: Routine17;
    614..642: Routine18;
    643..773: Routine19;
    774..845: Routine20;
    846..894: Routine21;
    895..943: Routine22;
    944..1129: Routine23;
    1130..1156: Routine8;
    1157..1168: Routine24;
    1169..1281: Routine25;
    1282..1345: Routine26;
    1348..1428: Routine7;
    1429..1871: Routine9;
    1874..2101: Routine1;
    2102..2106: Routine27;
    2107..2107: Routine28;
    2111..2125: Routine29;
    2126..2154: Routine30;
    2157..2190: Routine32;
    2191..2270: Routine31;
    2274..2308: Routine33;
    2311..2409: Routine12;
    2410..2420: Routine34;
    2421..2509: Routine11;
    2510..2519: Routine35;
    2520..2612: Routine10;
    2613..2732: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
