unit ExAot121_SIOcm;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/SIOcm.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init121(var Image: TCodeModule);
procedure Run121(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init121(var Image: TCodeModule);
  const DataBytes: array[0..139] of Byte = (
    83,73,79,99,109,0,0,0,168,1,0,0,175,1,0,0,171,1,0,0,141,1,0,0,108,2,0,0,117,1,0,0,
    31,2,0,0,242,1,0,0,180,1,0,0,194,1,0,0,212,1,0,0,191,1,0,0,171,0,0,0,124,0,0,0,
    60,0,0,0,71,0,0,0,211,0,0,0,55,1,0,0,57,1,0,0,31,0,0,0,0,1,0,0,29,0,0,0,
    2,0,0,0,28,0,0,0,4,0,0,0,25,0,0,0,64,0,0,0,21,0,0,0,4,0,0,0,18,0,0,0,
    0,1,0,0,15,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'SIOcm'; Path := Name+'.pas';
    Pool := 6; Procs := 15; Code := Procs;
    Multi := 7; Extra := 618;
    Globals := 37; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 56;
    Imports[2].Target := 55;
    Imports[3].Target := 58;
  end end;

procedure Run121(var PC: Integer; const D: TDirectContext);
  procedure Routine10;
  label B60;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      60: goto B60;
    else D.Trap('invalid continuation') end;
  B60:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (192);
    v4 := D.Words[D.Global(23)];
    v5 := v3 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B71, B73, B80, B100, B109, B111, B117, B122;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      71: goto B71;
      73: goto B73;
      80: goto B80;
      100: goto B100;
      109: goto B109;
      111: goto B111;
      117: goto B117;
      122: goto B122;
    else D.Trap('invalid continuation') end;
  B71:
    D.Reserve(2);
    begin D.Step(73); goto B73 end;
  B73:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(22)];
    v4 := v2 and (v3);
    if v4=0 then begin D.Step(117); goto B117 end else begin D.Step(80); goto B80 end;
  B80:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (255);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(17)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := v5 and (31);
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Global(16)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(117); goto B117 end else begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(17)] := v4;
    v5 := D.Words[D.Global(12)];
    D.ResultWord(v5);
    begin D.Step(109); goto B109 end;
  B109:
    v1 := D.Argument();
    if v1=0 then begin D.Step(117); goto B117 end else begin D.Step(111); goto B111 end;
  B111:
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Global(11)];
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Global(13)];
    D.Words[D.Global(11)] := v2;
    begin D.Step(117); goto B117 end;
  B117:
    v1 := D.Global(10);
    v2 := D.Global(11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 122;
    D.TransferProcess();
    Exit;
  B122:
    begin D.Step(73); goto B73 end;
  end;
  procedure Routine9;
  label B124, B147, B156, B163, B168;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      124: goto B124;
      147: goto B147;
      156: goto B156;
      163: goto B163;
      168: goto B168;
    else D.Trap('invalid continuation') end;
  B124:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v4 := D.Words[D.Global(20)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := v5 and (255);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Global(19)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(156); goto B156 end else begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(20)] := v4;
    begin D.Step(156); goto B156 end;
  B156:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(168); goto B168 end else begin D.Step(163); goto B163 end;
  B163:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 168;
    D.Invoke(D.Target(4),12);
    Exit;
  B168:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B171, B186, B193;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      171: goto B171;
      186: goto B186;
      193: goto B193;
    else D.Trap('invalid continuation') end;
  B171:
    D.Reserve(2);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(17)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(193); goto B193 end else begin D.Step(186); goto B186 end;
  B186:
    D.Words[D.Global(12)] := 1;
    v1 := D.Global(13);
    v2 := D.Global(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 193;
    D.TransferProcess();
    Exit;
  B193:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := v5 and (31);
    D.Words[D.Global(16)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B211, B236, B241, B254, B261, B265, B272, B310;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      211: goto B211;
      236: goto B236;
      241: goto B241;
      254: goto B254;
      261: goto B261;
      265: goto B265;
      272: goto B272;
      310: goto B310;
    else D.Trap('invalid continuation') end;
  B211:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+6)] := 0;
    begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(310); goto B310 end else begin D.Step(241); goto B241 end;
  B241:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Global(19)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(272); goto B272 end else begin D.Step(254); goto B254 end;
  B254:
    v1 := -(1);
    v2 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 261;
    D.Invoke(D.Target(4),16);
    Exit;
  B261:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(272); goto B272 end else begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  B272:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Global(19)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := v5 and (255);
    D.Words[D.Global(19)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := v11 and (255);
    D.Bytes[D.ByteIndex(v8,v10)] := Byte(v12);
    v13 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) + (5));
    Inc(D.Words[D.Check(v15)],1);
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v16) + (6));
    Inc(D.Words[D.Check(v17)],1);
    begin D.Step(236); goto B236 end;
  B310:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B311;
  var v1: LongInt;
  begin
    case PC of
      311: goto B311;
    else D.Trap('invalid continuation') end;
  B311:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B313, B329, B332, B346, B354, B359, B364, B372;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      313: goto B313;
      329: goto B329;
      332: goto B332;
      346: goto B346;
      354: goto B354;
      359: goto B359;
      364: goto B364;
      372: goto B372;
    else D.Trap('invalid continuation') end;
  B313:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Global(20)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(332); goto B332 end else begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(Int64(v2)+19);
    v4 := KronosDivide(v3,20,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(21)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 346;
    D.Invoke(D.Target(4),16);
    Exit;
  B346:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(359); goto B359 end else begin D.Step(354); goto B354 end;
  B354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(372); goto B372 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483135;
    D.ReturnFrame();
    Exit;
  B372:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B373, B394, B397, B404, B412, B424, B426, B427, B429, B430, B431;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      373: goto B373;
      394: goto B394;
      397: goto B397;
      404: goto B404;
      412: goto B412;
      424: goto B424;
      426: goto B426;
      427: goto B427;
      429: goto B429;
      430: goto B430;
      431: goto B431;
    else D.Trap('invalid continuation') end;
  B373:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := Ord((v6>=0) and (v6<=3));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(430); goto B430 end else begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B397:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(412); goto B412 end else begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(19)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    D.ReturnFrame();
    Exit;
  B412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Global(20)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(256) - (v4));
    D.Words[D.Check(Int64(v1)+6)] := v5;
    D.ReturnFrame();
    Exit;
  B424:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 426;
    D.Enter(12,D.Frame^);
    Exit;
  B426:
    D.ReturnFrame();
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 429;
    D.Enter(14,D.Frame^);
    Exit;
  B429:
    D.ReturnFrame();
    Exit;
  B430:
    v1 := D.Argument();
    begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B436, B440, B443;
  var v1, v2: LongInt;
  begin
    case PC of
      436: goto B436;
      440: goto B440;
      443: goto B443;
    else D.Trap('invalid continuation') end;
  B436:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(443); goto B443 end else begin D.Step(440); goto B440 end;
  B440:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B443:
    D.Words[D.Global(3)] := 30;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B447, B448, B449;
  begin
    case PC of
      447: goto B447;
      448: goto B448;
      449: goto B449;
    else D.Trap('invalid continuation') end;
  B447:
    PC := 448;
    D.Enter(8,D.Frame^);
    Exit;
  B448:
    PC := 449;
    D.Enter(9,D.Frame^);
    Exit;
  B449:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B450, B458, B459, B462, B465;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      450: goto B450;
      458: goto B458;
      459: goto B459;
      462: goto B462;
      465: goto B465;
    else D.Trap('invalid continuation') end;
  B450:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 <> v4);
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(459); goto B459 end else begin D.Step(458); goto B458 end;
  B458:
    D.ReturnFrame();
    Exit;
  B459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(465); goto B465 end else begin D.Step(462); goto B462 end;
  B462:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  B465:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B468, B484, B489, B493, B496;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      468: goto B468;
      484: goto B484;
      489: goto B489;
      493: goto B493;
      496: goto B496;
    else D.Trap('invalid continuation') end;
  B468:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.ProcessBase^;
    D.Words[D.Global(13)] := v4;
    D.Words[D.Global(12)] := 1;
    PC := 484;
    D.Invoke(D.Target(4),1);
    Exit;
  B484:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 489;
    D.Invoke(D.Target(4),9);
    Exit;
  B489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and not (2);
    D.Mask^ := v2;
    begin D.Step(493); goto B493 end;
  B493:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    PC := 496;
    D.IndirectCall();
    Exit;
  B496:
    begin D.Step(493); goto B493 end;
  end;
  procedure Routine3;
  label B498, B506, B507;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      498: goto B498;
      506: goto B506;
      507: goto B507;
    else D.Trap('invalid continuation') end;
  B498:
    D.Reserve(1);
    v1 := D.Words[D.Global(30)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(507); goto B507 end else begin D.Step(506); goto B506 end;
  B506:
    D.ReturnFrame();
    Exit;
  B507:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(30)];
    v4 := D.Words[D.Global(29)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Global(30)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Global(30)] := v7;
    v8 := D.Words[D.Global(29)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    D.Words[D.Global(30)] := 2147483520;
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := v11 and (192);
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B543, B588, B617;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      543: goto B543;
      588: goto B588;
      617: goto B617;
    else D.Trap('invalid continuation') end;
  B543:
    D.Reserve(3);
    D.Words[D.Global(23)] := 32;
    D.Words[D.Global(22)] := 8192;
    D.Words[D.Global(9)] := 1564674;
    D.Words[D.Global(8)] := 1564675;
    D.Words[D.Check(D.Frame^+6)] := 30;
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Token(0,11);
    v4 := D.Words[D.Global(31)];
    v5 := D.Global(10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(256);
    D.ResultWord(v5);
    PC := 588;
    D.Invoke(D.Target(4),24);
    Exit;
  B588:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(29)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(30)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Global(29)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Global(11);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    PC := 617;
    D.Enter(10,D.Frame^);
    Exit;
  B617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B620, B663;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      620: goto B620;
      663: goto B663;
    else D.Trap('invalid continuation') end;
  B620:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(30)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(12)] := 0;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Global(7)] := v3;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(19)] := 0;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(20)] := 0;
    v4 := D.Words[D.Global(21)];
    D.ResultWord(v4);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 663;
    D.Invoke(D.Target(4),11);
    Exit;
  B663:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    60..60: Routine10;
    71..122: Routine11;
    124..168: Routine9;
    171..193: Routine8;
    211..310: Routine12;
    311..311: Routine13;
    313..372: Routine14;
    373..431: Routine1;
    436..443: Routine4;
    447..449: Routine7;
    450..465: Routine5;
    468..496: Routine6;
    498..507: Routine3;
    543..617: Routine2;
    620..663: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
