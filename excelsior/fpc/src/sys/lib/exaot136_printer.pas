unit ExAot136_Printer;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/Printer.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init136(var Image: TCodeModule);
procedure Run136(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init136(var Image: TCodeModule);
  const DataBytes: array[0..183] of Byte = (
    80,114,105,110,116,101,114,0,119,0,0,0,28,4,0,0,187,1,0,0,233,1,0,0,52,2,0,0,80,2,0,0,
    60,2,0,0,123,2,0,0,137,2,0,0,151,2,0,0,165,2,0,0,179,2,0,0,193,2,0,0,207,2,0,0,
    221,2,0,0,235,2,0,0,249,2,0,0,7,3,0,0,21,3,0,0,35,3,0,0,49,3,0,0,63,3,0,0,
    77,3,0,0,85,3,0,0,99,3,0,0,154,3,0,0,126,3,0,0,140,3,0,0,182,3,0,0,202,3,0,0,
    166,1,0,0,228,3,0,0,242,3,0,0,239,0,0,0,118,1,0,0,156,0,0,0,200,0,0,0,70,1,0,0,
    180,1,0,0,1,4,0,0,8,0,0,0,21,0,0,0,7,0,0,0,21,0,0,0);

  begin with Image do begin
    Name := 'Printer'; Path := Name+'.pas';
    Pool := 3; Procs := 39; Code := Procs;
    Multi := 2; Extra := 42;
    Globals := 17; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 36;
    Imports[2].Target := 58;
    Imports[3].Target := 56;
    Imports[4].Target := 70;
    Imports[5].Target := 46;
  end end;

procedure Run136(var PC: Integer; const D: TDirectContext);
  procedure Routine34;
  label B156, B187, B195, B199;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      156: goto B156;
      187: goto B187;
      195: goto B195;
      199: goto B199;
    else D.Trap('invalid continuation') end;
  B156:
    D.SaveValues();
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := LongInt(Int64(7) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(Int64(v7)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+3)] := 0;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v11)+5)] := 0;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(13);
    PC := 187;
    D.Invoke(D.Target(5),69);
    Exit;
  B187:
    v1 := D.ExternalWord(D.Target(5),8);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(199); goto B199 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(199); goto B199 end;
  B199:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B200, B220, B226, B234, B238;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      200: goto B200;
      220: goto B220;
      226: goto B226;
      234: goto B234;
      238: goto B238;
    else D.Trap('invalid continuation') end;
  B200:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Token(5,69);
    D.Words[D.Global(9)] := v5;
    v6 := -(1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 220;
    D.Enter(33,D.Frame^);
    Exit;
  B220:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 226;
    D.IndirectCall();
    Exit;
  B226:
    v1 := D.ExternalWord(D.Target(5),8);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(238); goto B238 end else begin D.Step(234); goto B234 end;
  B234:
    v1 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(238); goto B238 end;
  B238:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B239, B258, B266, B271, B282, B292, B297, B298, B305, B310;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      239: goto B239;
      258: goto B258;
      266: goto B266;
      271: goto B271;
      282: goto B282;
      292: goto B292;
      297: goto B297;
      298: goto B298;
      305: goto B305;
      310: goto B310;
    else D.Trap('invalid continuation') end;
  B239:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Pool()+2;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 258;
    D.Invoke(D.Target(5),1);
    Exit;
  B258:
    v1 := D.ExternalWord(D.Target(5),8);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(271); goto B271 end else begin D.Step(266); goto B266 end;
  B266:
    v1 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B271:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Reserve(0);
    v3 := D.Check(D.Frame^+7);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 282;
    D.Enter(34,D.Frame^);
    Exit;
  B282:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(298); goto B298 end else begin D.Step(292); goto B292 end;
  B292:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 297;
    D.Invoke(D.Target(5),3);
    Exit;
  B297:
    D.ReturnFrame();
    Exit;
  B298:
    v1 := D.Words[D.Global(5)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(310); goto B310 end else begin D.Step(305); goto B305 end;
  B305:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 310;
    D.Invoke(D.Target(5),3);
    Exit;
  B310:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(5)] := v1;
    v2 := D.Token(0,35);
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(4)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(4)];
    D.ForwardWords(v4,v5,21);
    D.Words[D.Global(6)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B326, B347, B352, B356, B358, B365, B368, B373;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      326: goto B326;
      347: goto B347;
      352: goto B352;
      356: goto B356;
      358: goto B358;
      365: goto B365;
      368: goto B368;
      373: goto B373;
    else D.Trap('invalid continuation') end;
  B326:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.ExternalWord(D.Target(1),1);
    v6 := D.Check(Int64(v5)+16);
    v7 := D.Check(D.Frame^+7);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.ResultWord(v7);
    PC := 347;
    D.Invoke(D.Target(1),1);
    Exit;
  B347:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=0 then begin D.Step(358); goto B358 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 356;
    D.Enter(32,D.Frame^);
    Exit;
  B356:
    begin D.Step(365); goto B365 end;
  B358:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B365:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(373); goto B373 end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 373;
    D.Enter(35,D.Frame^);
    Exit;
  B373:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B374, B409, B417, B421;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      374: goto B374;
      409: goto B409;
      417: goto B417;
      421: goto B421;
    else D.Trap('invalid continuation') end;
  B374:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(7) + (v6));
    D.Words[D.Check(Int64(v4)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(Int64(v10)+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v13)+3)] := 0;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v14)+5)] := 0;
    v15 := D.Words[D.Global(9)];
    D.Store(v15);
    v16 := D.Words[D.Global(5)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(13);
    PC := 409;
    D.IndirectCall();
    Exit;
  B409:
    v1 := D.ExternalWord(D.Target(5),8);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(421); goto B421 end else begin D.Step(417); goto B417 end;
  B417:
    v1 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(421); goto B421 end;
  B421:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B422, B433;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      422: goto B422;
      433: goto B433;
    else D.Trap('invalid continuation') end;
  B422:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 433;
    D.Enter(33,D.Frame^);
    Exit;
  B433:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B436, B439, B442;
  var v1: LongInt;
  begin
    case PC of
      436: goto B436;
      439: goto B439;
      442: goto B442;
    else D.Trap('invalid continuation') end;
  B436:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(442); goto B442 end else begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 442;
    D.Enter(29,D.Frame^);
    Exit;
  B442:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B443, B473, B476, B482, B488;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      443: goto B443;
      473: goto B473;
      476: goto B476;
      482: goto B482;
      488: goto B488;
    else D.Trap('invalid continuation') end;
  B443:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+4);
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+6)] := 1;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    D.Words[D.Global(2)] := 1;
    v8 := D.Words[D.Global(9)];
    D.Store(v8);
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(13);
    PC := 473;
    D.IndirectCall();
    Exit;
  B473:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(488); goto B488 end else begin D.Step(476); goto B476 end;
  B476:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(488); goto B488 end else begin D.Step(482); goto B482 end;
  B482:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(488); goto B488 end;
  B488:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B489, B501, B505, B507, B508, B510, B519, B523, B525, B548, B551, B557, B563;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      489: goto B489;
      501: goto B501;
      505: goto B505;
      507: goto B507;
      508: goto B508;
      510: goto B510;
      519: goto B519;
      523: goto B523;
      525: goto B525;
      548: goto B548;
      551: goto B551;
      557: goto B557;
      563: goto B563;
    else D.Trap('invalid continuation') end;
  B489:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(505); goto B505 end end else begin D.Step(501); goto B501 end;
  B501:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Argument();
    if v1=0 then begin D.Step(508); goto B508 end else begin D.Step(507); goto B507 end;
  B507:
    D.ReturnFrame();
    Exit;
  B508:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(523); goto B523 end end else begin D.Step(519); goto B519 end;
  B519:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Argument();
    if v1=0 then begin D.Step(510); goto B510 end else begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    D.Words[D.Global(2)] := 1;
    v8 := D.Words[D.Global(9)];
    D.Store(v8);
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(13);
    PC := 548;
    D.IndirectCall();
    Exit;
  B548:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(563); goto B563 end else begin D.Step(551); goto B551 end;
  B551:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(563); goto B563 end else begin D.Step(557); goto B557 end;
  B557:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(563); goto B563 end;
  B563:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B564, B571;
  var v1: LongInt;
  begin
    case PC of
      564: goto B564;
      571: goto B571;
    else D.Trap('invalid continuation') end;
  B564:
    v1 := -(1);
    D.ResultWord(88);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 571;
    D.Enter(33,D.Frame^);
    Exit;
  B571:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B572, B589;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      572: goto B572;
      589: goto B589;
    else D.Trap('invalid continuation') end;
  B572:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.ResultWord(90);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 589;
    D.Enter(33,D.Frame^);
    Exit;
  B589:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B592, B619, B622, B628, B634;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      592: goto B592;
      619: goto B619;
      622: goto B622;
      628: goto B628;
      634: goto B634;
    else D.Trap('invalid continuation') end;
  B592:
    D.SaveValues();
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+3)] := 0;
    D.Words[D.Global(2)] := 1;
    v9 := D.Words[D.Global(9)];
    D.Store(v9);
    v10 := D.Words[D.Global(5)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(13);
    PC := 619;
    D.IndirectCall();
    Exit;
  B619:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(634); goto B634 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(634); goto B634 end else begin D.Step(628); goto B628 end;
  B628:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(634); goto B634 end;
  B634:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B635, B646;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      635: goto B635;
      646: goto B646;
    else D.Trap('invalid continuation') end;
  B635:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(57);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 646;
    D.Enter(33,D.Frame^);
    Exit;
  B646:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B649, B660;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      649: goto B649;
      660: goto B660;
    else D.Trap('invalid continuation') end;
  B649:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 660;
    D.Enter(33,D.Frame^);
    Exit;
  B660:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B663, B674;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      663: goto B663;
      674: goto B674;
    else D.Trap('invalid continuation') end;
  B663:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(54);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 674;
    D.Enter(33,D.Frame^);
    Exit;
  B674:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B677, B688;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      677: goto B677;
      688: goto B688;
    else D.Trap('invalid continuation') end;
  B677:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(33);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 688;
    D.Enter(33,D.Frame^);
    Exit;
  B688:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B691, B702;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      691: goto B691;
      702: goto B702;
    else D.Trap('invalid continuation') end;
  B691:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 702;
    D.Enter(33,D.Frame^);
    Exit;
  B702:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B705, B716;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      705: goto B705;
      716: goto B716;
    else D.Trap('invalid continuation') end;
  B705:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 716;
    D.Enter(33,D.Frame^);
    Exit;
  B716:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B719, B730;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      719: goto B719;
      730: goto B730;
    else D.Trap('invalid continuation') end;
  B719:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(55);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 730;
    D.Enter(33,D.Frame^);
    Exit;
  B730:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B733, B744;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      733: goto B733;
      744: goto B744;
    else D.Trap('invalid continuation') end;
  B733:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(87);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 744;
    D.Enter(33,D.Frame^);
    Exit;
  B744:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B747, B758;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      747: goto B747;
      758: goto B758;
    else D.Trap('invalid continuation') end;
  B747:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(86);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 758;
    D.Enter(33,D.Frame^);
    Exit;
  B758:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B761, B772;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      761: goto B761;
      772: goto B772;
    else D.Trap('invalid continuation') end;
  B761:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(84);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 772;
    D.Enter(33,D.Frame^);
    Exit;
  B772:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B775, B786;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      775: goto B775;
      786: goto B786;
    else D.Trap('invalid continuation') end;
  B775:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(85);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 786;
    D.Enter(33,D.Frame^);
    Exit;
  B786:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B789, B800;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      789: goto B789;
      800: goto B800;
    else D.Trap('invalid continuation') end;
  B789:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(81);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 800;
    D.Enter(33,D.Frame^);
    Exit;
  B800:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B803, B814;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      803: goto B803;
      814: goto B814;
    else D.Trap('invalid continuation') end;
  B803:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 814;
    D.Enter(33,D.Frame^);
    Exit;
  B814:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B817, B828;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      817: goto B817;
      828: goto B828;
    else D.Trap('invalid continuation') end;
  B817:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(83);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 828;
    D.Enter(33,D.Frame^);
    Exit;
  B828:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B831, B842;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      831: goto B831;
      842: goto B842;
    else D.Trap('invalid continuation') end;
  B831:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(82);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 842;
    D.Enter(33,D.Frame^);
    Exit;
  B842:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B845, B852;
  var v1: LongInt;
  begin
    case PC of
      845: goto B845;
      852: goto B852;
    else D.Trap('invalid continuation') end;
  B845:
    v1 := -(1);
    D.ResultWord(89);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 852;
    D.Enter(33,D.Frame^);
    Exit;
  B852:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B853, B864;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      853: goto B853;
      864: goto B864;
    else D.Trap('invalid continuation') end;
  B853:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(56);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 864;
    D.Enter(33,D.Frame^);
    Exit;
  B864:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B867, B891;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      867: goto B867;
      891: goto B891;
    else D.Trap('invalid continuation') end;
  B867:
    D.SaveValues();
    v1 := D.Reserve(5);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v6;
    D.ResultWord(91);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 891;
    D.Enter(33,D.Frame^);
    Exit;
  B891:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B894, B905;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      894: goto B894;
      905: goto B905;
    else D.Trap('invalid continuation') end;
  B894:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 905;
    D.Enter(33,D.Frame^);
    Exit;
  B905:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B908, B919;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      908: goto B908;
      919: goto B919;
    else D.Trap('invalid continuation') end;
  B908:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 919;
    D.Enter(33,D.Frame^);
    Exit;
  B919:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B922, B947;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      922: goto B922;
      947: goto B947;
    else D.Trap('invalid continuation') end;
  B922:
    D.SaveValues();
    v1 := D.Reserve(5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v1)+4)] := v7;
    D.ResultWord(92);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 947;
    D.Enter(33,D.Frame^);
    Exit;
  B947:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B950, B967;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      950: goto B950;
      967: goto B967;
    else D.Trap('invalid continuation') end;
  B950:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.ResultWord(93);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 967;
    D.Enter(33,D.Frame^);
    Exit;
  B967:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B970, B987, B992, B994;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      970: goto B970;
      987: goto B987;
      992: goto B992;
      994: goto B994;
    else D.Trap('invalid continuation') end;
  B970:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.ResultWord(94);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 987;
    D.Enter(33,D.Frame^);
    Exit;
  B987:
    D.Release(2);
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(994); goto B994 end else begin D.Step(992); goto B992 end;
  B992:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B994:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B996, B1009;
  var v1, v2: LongInt;
  begin
    case PC of
      996: goto B996;
      1009: goto B1009;
    else D.Trap('invalid continuation') end;
  B996:
    D.Reserve(1);
    v1 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := -(1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1009;
    D.Enter(33,D.Frame^);
    Exit;
  B1009:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1010, B1024;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1010: goto B1010;
      1024: goto B1024;
    else D.Trap('invalid continuation') end;
  B1010:
    D.Reserve(1);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(9)];
    D.Store(v2);
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 1024;
    D.IndirectCall();
    Exit;
  B1024:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B1025, B1031, B1051;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1025: goto B1025;
      1031: goto B1031;
      1051: goto B1051;
    else D.Trap('invalid continuation') end;
  B1025:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1031;
    D.Invoke(D.Target(6),5);
    Exit;
  B1031:
    v1 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Global(5)] := v1;
    D.Words[D.Global(6)] := 0;
    v2 := D.Token(0,36);
    D.Words[D.Global(9)] := v2;
    D.Words[D.Global(3)] := 0;
    v3 := D.Words[D.Global(8)];
    D.Words[D.Global(4)] := v3;
    v4 := D.Token(0,37);
    D.ResultWord(v4);
    PC := 1051;
    D.Invoke(D.Target(1),6);
    Exit;
  B1051:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1052, B1058;
  begin
    case PC of
      1052: goto B1052;
      1058: goto B1058;
    else D.Trap('invalid continuation') end;
  B1052:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    PC := 1058;
    D.Enter(38,D.Frame^);
    Exit;
  B1058:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    156..199: Routine34;
    200..238: Routine35;
    239..310: Routine32;
    326..373: Routine36;
    374..421: Routine33;
    422..433: Routine29;
    436..442: Routine37;
    443..488: Routine1;
    489..563: Routine2;
    564..571: Routine3;
    572..589: Routine5;
    592..634: Routine4;
    635..646: Routine6;
    649..660: Routine7;
    663..674: Routine8;
    677..688: Routine9;
    691..702: Routine10;
    705..716: Routine11;
    719..730: Routine12;
    733..744: Routine13;
    747..758: Routine14;
    761..772: Routine15;
    775..786: Routine16;
    789..800: Routine17;
    803..814: Routine18;
    817..828: Routine19;
    831..842: Routine20;
    845..852: Routine21;
    853..864: Routine22;
    867..891: Routine23;
    894..905: Routine25;
    908..919: Routine26;
    922..947: Routine24;
    950..967: Routine27;
    970..994: Routine28;
    996..1009: Routine30;
    1010..1024: Routine31;
    1025..1051: Routine38;
    1052..1058: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
