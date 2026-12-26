unit ExAot92_boot2WD1002;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv2/boot2WD1002.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init92(var Image: TCodeModule);
procedure Run92(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init92(var Image: TCodeModule);
  const DataBytes: array[0..123] of Byte = (
    98,111,111,116,50,87,68,49,48,48,50,0,69,109,112,116,121,32,115,121,115,116,101,109,32,102,105,108,101,46,13,10,
    0,0,0,0,99,112,117,58,32,75,114,111,110,111,115,45,50,44,32,100,114,105,118,101,58,32,87,68,49,48,48,50,
    44,32,0,0,109,101,109,111,114,121,58,32,0,0,0,0,75,46,13,10,0,0,0,0,122,2,0,0,36,0,0,0,
    52,0,0,0,73,0,0,0,102,0,0,0,64,1,0,0,79,1,0,0,132,1,0,0,15,2,0,0);

  begin with Image do begin
    Name := 'boot2WD1002'; Path := Name+'.pas';
    Pool := 22; Procs := 9; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 6; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run92(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B36, B37, B46;
  var v1, v2: LongInt;
  begin
    case PC of
      36: goto B36;
      37: goto B37;
      46: goto B46;
    else D.Trap('invalid continuation') end;
  B36:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(37); goto B37 end;
  B37:
    v1 := D.Ports[Word(32698)];
    v2 := v1 and (128);
    if v2=0 then begin D.Step(37); goto B37 end else begin D.Step(46); goto B46 end;
  B46:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Ports[Word(32699)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B52, B58, B63, B67, B72;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      52: goto B52;
      58: goto B58;
      63: goto B63;
      67: goto B67;
      72: goto B72;
    else D.Trap('invalid continuation') end;
  B52:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(58); goto B58 end;
  B58:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(72); goto B72 end else begin D.Step(63); goto B63 end;
  B63:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 67;
    D.Enter(1,D.Frame^);
    Exit;
  B67:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(58); goto B58 end;
  B72:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B73, B79, B82, B85, B90, B94, B101;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      73: goto B73;
      79: goto B79;
      82: goto B82;
      85: goto B85;
      90: goto B90;
      94: goto B94;
      101: goto B101;
    else D.Trap('invalid continuation') end;
  B73:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(85); goto B85 end else begin D.Step(79); goto B79 end;
  B79:
    D.ResultWord(45);
    PC := 82;
    D.Enter(1,D.Frame^);
    Exit;
  B82:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(85); goto B85 end;
  B85:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 9);
    if v2=0 then begin D.Step(94); goto B94 end else begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdDiv);
    D.ResultWord(v2);
    PC := 94;
    D.Enter(3,D.Frame^);
    Exit;
  B94:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdMod);
    v3 := LongInt(Int64(48) + (v2));
    D.ResultWord(v3);
    PC := 101;
    D.Enter(1,D.Frame^);
    Exit;
  B101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B102, B105, B115, B123, B131, B138, B140, B198, B203, B211, B213, B221, B233, B267, B272, B282, B290, B298, B304, B306, B308, B316, B318;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      102: goto B102;
      105: goto B105;
      115: goto B115;
      123: goto B123;
      131: goto B131;
      138: goto B138;
      140: goto B140;
      198: goto B198;
      203: goto B203;
      211: goto B211;
      213: goto B213;
      221: goto B221;
      233: goto B233;
      267: goto B267;
      272: goto B272;
      282: goto B282;
      290: goto B290;
      298: goto B298;
      304: goto B304;
      306: goto B306;
      308: goto B308;
      316: goto B316;
      318: goto B318;
    else D.Trap('invalid continuation') end;
  B102:
    D.SaveValues();
    D.Reserve(4);
    begin D.Step(105); goto B105 end;
  B105:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (128);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(105); goto B105 end else begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(140); goto B140 end else begin D.Step(123); goto B123 end;
  B123:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(138); goto B138 end else begin D.Step(131); goto B131 end;
  B131:
    D.Ports[Word(32384)] := 0;
    begin D.Step(123); goto B123 end;
  B138:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B140:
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
    begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(272); goto B272 end else begin D.Step(203); goto B203 end;
  B203:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(213); goto B213 end else begin D.Step(211); goto B211 end;
  B211:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B213:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(203); goto B203 end else begin D.Step(221); goto B221 end;
  B221:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v2)],128);
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 127;
    begin D.Step(233); goto B233 end;
  B233:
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
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(233); goto B233 end else begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(198); goto B198 end;
  B272:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (128);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(272); goto B272 end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(308); goto B308 end else begin D.Step(290); goto B290 end;
  B290:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(306); goto B306 end else begin D.Step(298); goto B298 end;
  B298:
    v1 := D.Ports[Word(32391)];
    if v1=0 then begin D.Step(290); goto B290 end else begin D.Step(304); goto B304 end;
  B304:
    begin D.Step(290); goto B290 end;
  B306:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B308:
    v1 := D.Ports[Word(32391)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(318); goto B318 end else begin D.Step(316); goto B316 end;
  B316:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B318:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B320, B324, B331, B334;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      320: goto B320;
      324: goto B324;
      331: goto B331;
      334: goto B334;
    else D.Trap('invalid continuation') end;
  B320:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(v3);
    PC := 331;
    D.Enter(4,D.Frame^);
    Exit;
  B331:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(324); goto B324 end else begin D.Step(334); goto B334 end;
  B334:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B335, B346, B349, B354, B361, B367, B373, B382, B384;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      335: goto B335;
      346: goto B346;
      349: goto B349;
      354: goto B354;
      361: goto B361;
      367: goto B367;
      373: goto B373;
      382: goto B382;
      384: goto B384;
    else D.Trap('invalid continuation') end;
  B335:
    D.Reserve(5);
    v1 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2048;
    begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 2147483520);
    if v2=0 then begin D.Step(373); goto B373 end else begin D.Step(354); goto B354 end;
  B354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(373); goto B373 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(373); goto B373 end else begin D.Step(367); goto B367 end;
  B367:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(349); goto B349 end;
  B373:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(384); goto B384 end else begin D.Step(382); goto B382 end;
  B382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B384:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(346); goto B346 end;
  end;
  procedure Routine7;
  label B388, B401, B417, B423, B424, B446, B447, B454, B460, B464, B479, B484, B493, B494, B499, B500, B503, B526;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      388: goto B388;
      401: goto B401;
      417: goto B417;
      423: goto B423;
      424: goto B424;
      446: goto B446;
      447: goto B447;
      454: goto B454;
      460: goto B460;
      464: goto B464;
      479: goto B479;
      484: goto B484;
      493: goto B493;
      494: goto B494;
      499: goto B499;
      500: goto B500;
      503: goto B503;
      526: goto B526;
    else D.Trap('invalid continuation') end;
  B388:
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+8)] := 14336;
    D.Words[D.Check(D.Frame^+9)] := 15360;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 401;
    D.Enter(5,D.Frame^);
    Exit;
  B401:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(424); goto B424 end else begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 423;
    D.Enter(2,D.Frame^);
    Exit;
  B423:
    D.Finished^ := True;
    Exit;
  B424:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (4095));
    v3 := SarLongInt(v2,12 and 31);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (9));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (8));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 <= 0);
    if v10=0 then begin D.Step(447); goto B447 end else begin D.Step(446); goto B446 end;
  B446:
    D.Finished^ := True;
    Exit;
  B447:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := 4 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(460); goto B460 end else begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(464); goto B464 end;
  B460:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 464;
    D.Enter(5,D.Frame^);
    Exit;
  B464:
    D.Words[D.Check(D.Frame^+5)] := 16384;
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) - (256));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Global(3)] := 0;
    begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(526); goto B526 end else begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1024));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(494); goto B494 end else begin D.Step(493); goto B493 end;
  B493:
    D.Finished^ := True;
    Exit;
  B494:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(500); goto B500 end else begin D.Step(499); goto B499 end;
  B499:
    D.Finished^ := True;
    Exit;
  B500:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 503;
    D.Enter(5,D.Frame^);
    Exit;
  B503:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1024);
    v2 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Global(3);
    Inc(D.Words[D.Check(v5)],1024);
    v6 := D.Check(D.Frame^+12);
    Dec(D.Words[D.Check(v6)],1);
    begin D.Step(479); goto B479 end;
  B526:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B527, B633;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      527: goto B527;
      633: goto B633;
    else D.Trap('invalid continuation') end;
  B527:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 16520;
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(16520)+0)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v2) - (256));
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (8));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (10));
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+3)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+2)] := 0;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Check(Int64(v14)+20);
    D.Words[D.Check(Int64(v13)+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v16)+6)] := 0;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v19) + (9));
    D.Words[D.Check(Int64(v18)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+4)];
    D.Words[D.Check(D.Frame^+4)] := v22;
    v23 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v23)],1);
    v24 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v24)+0)] := 5;
    v25 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v25)],1);
    v26 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v26)+0)] := 0;
    v27 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v27)],1);
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v28)+0)] := 1;
    v29 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v29)],1);
    v30 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v30)+0)] := 0;
    v31 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v31)],1);
    v32 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v32)+0)] := 16384;
    v33 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v33)],1);
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v34)+0)] := v35;
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := D.Words[D.Check(Int64(v36)+0)];
    v38 := D.Words[D.Check(Int64(v37)+0)];
    D.Words[D.Check(D.Frame^+4)] := v38;
    D.Words[D.Check(Int64(v38)+0)] := 8488384;
    v39 := D.Check(D.Frame^+5);
    D.ResultWord(v39);
    D.ResultWord(v39);
    PC := 633;
    D.TransferProcess();
    Exit;
  B633:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B634, B640, B641, B647, B653, B658, B659, B660;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      634: goto B634;
      640: goto B640;
      641: goto B641;
      647: goto B647;
      653: goto B653;
      658: goto B658;
      659: goto B659;
      660: goto B660;
    else D.Trap('invalid continuation') end;
  B634:
    v1 := D.Pool()+9;
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 640;
    D.Enter(2,D.Frame^);
    Exit;
  B640:
    PC := 641;
    D.Enter(6,D.Frame^);
    Exit;
  B641:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    v2 := D.Pool()+17;
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 647;
    D.Enter(2,D.Frame^);
    Exit;
  B647:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := SarLongInt(v2,8 and 31);
    D.ResultWord(v3);
    PC := 653;
    D.Enter(3,D.Frame^);
    Exit;
  B653:
    v1 := D.Pool()+20;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 658;
    D.Enter(2,D.Frame^);
    Exit;
  B658:
    PC := 659;
    D.Enter(7,D.Frame^);
    Exit;
  B659:
    PC := 660;
    D.Enter(8,D.Frame^);
    Exit;
  B660:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    36..46: Routine1;
    52..72: Routine2;
    73..101: Routine3;
    102..318: Routine4;
    320..334: Routine5;
    335..384: Routine6;
    388..526: Routine7;
    527..633: Routine8;
    634..660: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
