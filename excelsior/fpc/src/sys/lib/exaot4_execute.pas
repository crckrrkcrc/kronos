unit ExAot4_Execute;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/Execute.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init4(var Image: TCodeModule);
procedure Run4(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init4(var Image: TCodeModule);
  const DataBytes: array[0..651] of Byte = (
    69,120,101,99,117,116,101,0,34,37,115,34,0,0,0,0,90,1,0,0,95,1,0,0,104,1,0,0,0,0,0,0,
    0,0,0,0,34,37,115,34,0,0,0,0,101,2,0,0,168,2,0,0,137,2,0,0,126,2,0,0,119,2,0,0,
    91,37,100,93,0,0,0,0,254,2,0,0,247,2,0,0,5,3,0,0,0,0,0,0,114,0,0,0,34,37,115,34,
    0,0,0,0,34,37,115,34,0,0,0,0,34,37,115,34,0,0,0,0,0,0,0,0,0,0,0,0,34,37,115,34,
    0,0,0,0,91,37,100,93,0,0,0,0,0,0,0,0,91,37,100,93,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,34,37,115,34,0,0,0,0,47,0,0,0,0,0,0,0,37,115,61,34,
    37,115,34,0,0,0,0,0,47,37,115,0,60,37,115,46,115,104,32,37,115,0,0,0,46,115,104,0,46,99,111,100,
    0,0,0,0,0,0,0,0,34,37,115,46,99,111,100,34,0,0,0,0,37,115,46,115,104,0,0,0,120,0,0,0,
    34,37,115,46,99,111,100,34,44,34,37,115,46,64,34,44,34,37,115,46,115,104,34,0,34,37,115,34,0,0,0,0,
    37,100,0,0,34,37,115,34,0,0,0,0,34,37,115,34,0,0,0,0,37,100,0,0,34,37,115,34,0,0,0,0,
    0,0,0,0,34,37,115,34,0,0,0,0,91,37,100,93,0,0,0,0,0,0,0,0,34,37,115,34,40,37,115,41,
    0,0,0,0,34,37,115,34,0,0,0,0,37,115,32,37,115,0,0,0,0,0,0,0,0,0,0,0,48,0,0,0,
    91,63,63,63,93,0,0,0,37,100,0,0,91,37,100,93,0,0,0,0,91,37,100,93,0,0,0,0,91,37,100,93,
    0,0,0,0,37,100,0,0,37,100,0,0,46,0,0,0,0,0,0,0,0,0,0,0,185,17,0,0,17,5,0,0,
    51,3,0,0,237,14,0,0,101,5,0,0,207,5,0,0,114,6,0,0,181,6,0,0,141,1,0,0,178,1,0,0,
    204,0,0,0,217,0,0,0,248,0,0,0,23,1,0,0,67,1,0,0,69,1,0,0,111,1,0,0,125,1,0,0,
    24,2,0,0,190,1,0,0,192,2,0,0,83,3,0,0,185,3,0,0,236,3,0,0,13,4,0,0,71,4,0,0,
    114,4,0,0,114,5,0,0,167,5,0,0,2,6,0,0,40,7,0,0,105,14,0,0,70,7,0,0,203,9,0,0,
    105,7,0,0,60,8,0,0,178,8,0,0,154,9,0,0,210,10,0,0,242,11,0,0,160,11,0,0,63,12,0,0,
    161,12,0,0,105,12,0,0,120,12,0,0,181,13,0,0,64,14,0,0,80,16,0,0,83,16,0,0,5,17,0,0,
    51,17,0,0,4,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'Execute'; Path := Name+'.pas';
    Pool := 110; Procs := 51; Code := Procs;
    Multi := 1; Extra := 32;
    Globals := 29; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 7;
    Imports[2].Target := 38;
    Imports[3].Target := 6;
    Imports[4].Target := 34;
    Imports[5].Target := 56;
    Imports[6].Target := 59;
    Imports[7].Target := 42;
    Imports[8].Target := 39;
    Imports[9].Target := 46;
    Imports[10].Target := 36;
  end end;

procedure Run4(var PC: Integer; const D: TDirectContext);
  procedure Routine10;
  label B204, B212, B216;
  var v1, v2: LongInt;
  begin
    case PC of
      204: goto B204;
      212: goto B212;
      216: goto B216;
    else D.Trap('invalid continuation') end;
  B204:
    v1 := D.ExternalWord(D.Target(11),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(216); goto B216 end else begin D.Step(212); goto B212 end;
  B212:
    v1 := D.ExternalWord(D.Target(11),3);
    D.Words[D.Global(3)] := v1;
    begin D.Step(216); goto B216 end;
  B216:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B217, B225, B226, B245;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      217: goto B217;
      225: goto B225;
      226: goto B226;
      245: goto B245;
    else D.Trap('invalid continuation') end;
  B217:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Global(2)] := v1;
    if v1=0 then begin D.Step(226); goto B226 end else begin D.Step(225); goto B225 end;
  B225:
    D.ReturnFrame();
    Exit;
  B226:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 245;
    D.Invoke(D.Target(7),4);
    Exit;
  B245:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B248, B256, B257, B276;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      248: goto B248;
      256: goto B256;
      257: goto B257;
      276: goto B276;
    else D.Trap('invalid continuation') end;
  B248:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Global(2)] := v1;
    if v1=0 then begin D.Step(257); goto B257 end else begin D.Step(256); goto B256 end;
  B256:
    D.ReturnFrame();
    Exit;
  B257:
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 276;
    D.Invoke(D.Target(7),4);
    Exit;
  B276:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B279, B288, B289, B320;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      279: goto B279;
      288: goto B288;
      289: goto B289;
      320: goto B320;
    else D.Trap('invalid continuation') end;
  B279:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Global(2)] := v1;
    if v1=0 then begin D.Step(289); goto B289 end else begin D.Step(288); goto B288 end;
  B288:
    D.ReturnFrame();
    Exit;
  B289:
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 127;
    v5 := D.Pool()+2;
    D.ResultWord(v5);
    D.ResultWord(4);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.ExternalWord(D.Target(1),10);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 320;
    D.Invoke(D.Target(7),4);
    Exit;
  B320:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B323;
  var v1: LongInt;
  begin
    case PC of
      323: goto B323;
    else D.Trap('invalid continuation') end;
  B323:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B325, B337, B343, B346, B350, B351, B355, B360, B364, B365, B366;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      325: goto B325;
      337: goto B337;
      343: goto B343;
      346: goto B346;
      350: goto B350;
      351: goto B351;
      355: goto B355;
      360: goto B360;
      364: goto B364;
      365: goto B365;
      366: goto B366;
    else D.Trap('invalid continuation') end;
  B325:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+4;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(11)];
    v5 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v4) shr (v3 and 31)));
    if v5=0 then begin D.Step(366); goto B366 end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(365); goto B365 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B346:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 350;
    D.Invoke(D.Target(3),6);
    Exit;
  B350:
    D.ReturnFrame();
    Exit;
  B351:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 355;
    D.Invoke(D.Target(3),6);
    Exit;
  B355:
    v1 := D.Words[D.Global(8)];
    v2 := v1 or (8);
    D.Words[D.Global(8)] := v2;
    D.ReturnFrame();
    Exit;
  B360:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 364;
    D.Invoke(D.Target(3),6);
    Exit;
  B364:
    D.ReturnFrame();
    Exit;
  B365:
    v1 := D.Argument();
    begin D.Step(366); goto B366 end;
  B366:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B367, B374, B380;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      367: goto B367;
      374: goto B374;
      380: goto B380;
    else D.Trap('invalid continuation') end;
  B367:
    v1 := D.Words[D.Global(14)];
    v2 := D.Token(0,14);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(380); goto B380 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Token(0,15);
    D.ResultWord(v1);
    PC := 380;
    D.Invoke(D.Target(8),10);
    Exit;
  B380:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B381, B388, B392, B396;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      381: goto B381;
      388: goto B388;
      392: goto B392;
      396: goto B396;
    else D.Trap('invalid continuation') end;
  B381:
    v1 := D.Words[D.Global(14)];
    v2 := D.Token(0,14);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(396); goto B396 end else begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 392;
    D.Invoke(D.Target(8),10);
    Exit;
  B392:
    v1 := D.Token(0,14);
    D.Words[D.Global(14)] := v1;
    begin D.Step(396); goto B396 end;
  B396:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B397, B409, B416, B419, B424, B430, B431, B433;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      397: goto B397;
      409: goto B409;
      416: goto B416;
      419: goto B419;
      424: goto B424;
      430: goto B430;
      431: goto B431;
      433: goto B433;
    else D.Trap('invalid continuation') end;
  B397:
    v1 := D.Argument();
    D.Store(v1);
    D.Words[D.Global(2)] := 1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Pool()+7;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=0 then begin D.Step(431); goto B431 end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Global(14)];
    v2 := D.Token(0,14);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(424); goto B424 end else begin D.Step(416); goto B416 end;
  B416:
    PC := 419;
    D.Invoke(D.Target(8),21);
    Exit;
  B419:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(14)] := v2;
    begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Token(0,15);
    D.ResultWord(v1);
    PC := 430;
    D.Invoke(D.Target(8),10);
    Exit;
  B430:
    D.ReturnFrame();
    Exit;
  B431:
    PC := 433;
    D.Enter(17,D.Frame^);
    Exit;
  B433:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B434;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      434: goto B434;
    else D.Trap('invalid continuation') end;
  B434:
    v1 := D.Argument();
    D.Store(v1);
    D.Words[D.Global(2)] := 1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Pool()+8;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(11)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B446, B458, B475, B483, B512, B514, B522, B530, B531;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      446: goto B446;
      458: goto B458;
      475: goto B475;
      483: goto B483;
      512: goto B512;
      514: goto B514;
      522: goto B522;
      530: goto B530;
      531: goto B531;
    else D.Trap('invalid continuation') end;
  B446:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Global(15)];
    v6 := D.Words[D.Global(16)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 458;
    D.Invoke(D.Target(4),16);
    Exit;
  B458:
    v1 := D.ExternalWord(D.Target(4),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+40);
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 475;
    D.Invoke(D.Target(4),20);
    Exit;
  B475:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(514); goto B514 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+9;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(2),1);
    v7 := D.Check(Int64(v6)+40);
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 512;
    D.Invoke(D.Target(7),4);
    Exit;
  B512:
    D.Release(3);
    begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 77);
    if v4=0 then begin D.Step(531); goto B531 end else begin D.Step(522); goto B522 end;
  B522:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v4);
    PC := 530;
    D.Invoke(D.Target(4),14);
    Exit;
  B530:
    D.ReturnFrame();
    Exit;
  B531:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B536, B555, B566, B574, B586, B601, B604, B610, B613, B615, B624, B629, B631, B636, B638, B643, B649, B654, B660, B664, B666, B671, B676, B679, B680, B687, B695, B703;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      536: goto B536;
      555: goto B555;
      566: goto B566;
      574: goto B574;
      586: goto B586;
      601: goto B601;
      604: goto B604;
      610: goto B610;
      613: goto B613;
      615: goto B615;
      624: goto B624;
      629: goto B629;
      631: goto B631;
      636: goto B636;
      638: goto B638;
      643: goto B643;
      649: goto B649;
      654: goto B654;
      660: goto B660;
      664: goto B664;
      666: goto B666;
      671: goto B671;
      676: goto B676;
      679: goto B679;
      680: goto B680;
      687: goto B687;
      695: goto B695;
      703: goto B703;
    else D.Trap('invalid continuation') end;
  B536:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Pool()+11;
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := D.Check(D.Frame^+12);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 555;
    D.Invoke(D.Target(4),9);
    Exit;
  B555:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 566;
    D.Invoke(D.Target(4),9);
    Exit;
  B566:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 574;
    D.Invoke(D.Target(4),9);
    Exit;
  B574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Check(D.Frame^+9);
    v6 := -(1);
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 601;
    D.Invoke(D.Target(3),10);
    Exit;
  B601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(666); goto B666 end else begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(660); goto B660 end else begin D.Step(610); goto B610 end;
  B610:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B613:
    PC := 615;
    D.Enter(19,D.Frame^);
    Exit;
  B615:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(680); goto B680 end else begin D.Step(624); goto B624 end;
  B624:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 629;
    D.Invoke(D.Target(4),8);
    Exit;
  B629:
    begin D.Step(586); goto B586 end;
  B631:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 636;
    D.Invoke(D.Target(4),8);
    Exit;
  B636:
    begin D.Step(586); goto B586 end;
  B638:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 643;
    D.Invoke(D.Target(4),8);
    Exit;
  B643:
    v1 := D.Words[D.Global(8)];
    v2 := v1 or (1);
    D.Words[D.Global(8)] := v2;
    begin D.Step(680); goto B680 end;
  B649:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 654;
    D.Invoke(D.Target(4),8);
    Exit;
  B654:
    v1 := D.Words[D.Global(8)];
    v2 := v1 or (1);
    D.Words[D.Global(8)] := v2;
    begin D.Step(680); goto B680 end;
  B660:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B664:
    begin D.Step(586); goto B586 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(586); goto B586 end else begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 4);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(679); goto B679 end end else begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Argument();
    begin D.Step(680); goto B680 end;
  B680:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 687;
    D.Invoke(D.Target(4),10);
    Exit;
  B687:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 695;
    D.Invoke(D.Target(4),10);
    Exit;
  B695:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 703;
    D.Invoke(D.Target(4),10);
    Exit;
  B703:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B704, B722, B735, B744, B749, B756, B759, B764, B766, B771, B773, B781, B783, B787, B792, B802, B808, B809, B818;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      704: goto B704;
      722: goto B722;
      735: goto B735;
      744: goto B744;
      749: goto B749;
      756: goto B756;
      759: goto B759;
      764: goto B764;
      766: goto B766;
      771: goto B771;
      773: goto B773;
      781: goto B781;
      783: goto B783;
      787: goto B787;
      792: goto B792;
      802: goto B802;
      808: goto B808;
      809: goto B809;
      818: goto B818;
    else D.Trap('invalid continuation') end;
  B704:
    D.Reserve(6);
    v1 := D.Pool()+18;
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(818); goto B818 end else begin D.Step(722); goto B722 end;
  B722:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(809); goto B809 end else begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Check(D.Frame^+4);
    v2 := D.ExternalWord(D.Target(4),7);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 744;
    D.Invoke(D.Target(4),5);
    Exit;
  B744:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(809); goto B809 end else begin D.Step(749); goto B749 end;
  B749:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((v2>=0) and (v2<=2));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(783); goto B783 end else begin D.Step(756); goto B756 end;
  B756:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B759:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 764;
    D.Invoke(D.Target(4),8);
    Exit;
  B764:
    begin D.Step(787); goto B787 end;
  B766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 771;
    D.Invoke(D.Target(4),8);
    Exit;
  B771:
    begin D.Step(787); goto B787 end;
  B773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 781;
    D.Enter(18,D.Frame^);
    Exit;
  B781:
    begin D.Step(787); goto B787 end;
  B783:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B787:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 792;
    D.Invoke(D.Target(4),6);
    Exit;
  B792:
    v1 := D.Pool()+16;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 802;
    D.Enter(11,D.Frame^);
    Exit;
  B802:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(809); goto B809 end else begin D.Step(808); goto B808 end;
  B808:
    D.ReturnFrame();
    Exit;
  B809:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(722); goto B722 end else begin D.Step(818); goto B818 end;
  B818:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B819, B837, B842, B844, B845;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      819: goto B819;
      837: goto B837;
      842: goto B842;
      844: goto B844;
      845: goto B845;
    else D.Trap('invalid continuation') end;
  B819:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(2)] := 1;
    v4 := D.Words[D.Global(4)];
    v5 := D.Pool()+21;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(845); goto B845 end else begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(7) shr (v1 and 31)));
    if v2=0 then begin D.Step(845); goto B845 end else begin D.Step(842); goto B842 end;
  B842:
    PC := 844;
    D.Enter(20,D.Frame^);
    Exit;
  B844:
    D.ReturnFrame();
    Exit;
  B845:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B851, B869, B874, B875, B878, B887, B889, B900, B901, B904, B911, B916, B919, B934, B950, B952;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      851: goto B851;
      869: goto B869;
      874: goto B874;
      875: goto B875;
      878: goto B878;
      887: goto B887;
      889: goto B889;
      900: goto B900;
      901: goto B901;
      904: goto B904;
      911: goto B911;
      916: goto B916;
      919: goto B919;
      934: goto B934;
      950: goto B950;
      952: goto B952;
    else D.Trap('invalid continuation') end;
  B851:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.ExternalWord(D.Target(4),6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(889); goto B889 end else begin D.Step(869); goto B869 end;
  B869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 874;
    D.Invoke(D.Target(1),58);
    Exit;
  B874:
    PC := 875;
    D.Enter(13,D.Frame^);
    Exit;
  B875:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(916); goto B916 end else begin D.Step(878); goto B878 end;
  B878:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 887;
    D.Invoke(D.Target(1),11);
    Exit;
  B887:
    begin D.Step(916); goto B916 end;
  B889:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 900;
    D.Invoke(D.Target(1),1);
    Exit;
  B900:
    PC := 901;
    D.Enter(13,D.Frame^);
    Exit;
  B901:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(911); goto B911 end else begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 911;
    D.Invoke(D.Target(1),11);
    Exit;
  B911:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 916;
    D.Invoke(D.Target(1),3);
    Exit;
  B916:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(952); goto B952 end else begin D.Step(919); goto B919 end;
  B919:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 934;
    D.Invoke(D.Target(4),20);
    Exit;
  B934:
    D.Release(1);
    v1 := D.Pool()+23;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(2),1);
    v4 := LongInt(Int64(v3) + (4));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 950;
    D.Enter(11,D.Frame^);
    Exit;
  B950:
    D.Release(1);
    begin D.Step(952); goto B952 end;
  B952:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B953, B960, B965, B966, B1001;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      953: goto B953;
      960: goto B960;
      965: goto B965;
      966: goto B966;
      1001: goto B1001;
    else D.Trap('invalid continuation') end;
  B953:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 960;
    D.Invoke(D.Target(4),1);
    Exit;
  B960:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(966); goto B966 end else begin D.Step(965); goto B965 end;
  B965:
    D.ReturnFrame();
    Exit;
  B966:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 127;
    v5 := D.Pool()+25;
    D.ResultWord(v5);
    D.ResultWord(4);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.ExternalWord(D.Target(2),1);
    v8 := LongInt(Int64(v7) + (10));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 1001;
    D.Invoke(D.Target(7),4);
    Exit;
  B1001:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1004, B1017, B1018, B1021, B1028, B1033, B1034, B1036;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1004: goto B1004;
      1017: goto B1017;
      1018: goto B1018;
      1021: goto B1021;
      1028: goto B1028;
      1033: goto B1033;
      1034: goto B1034;
      1036: goto B1036;
    else D.Trap('invalid continuation') end;
  B1004:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1017;
    D.Invoke(D.Target(1),60);
    Exit;
  B1017:
    PC := 1018;
    D.Enter(13,D.Frame^);
    Exit;
  B1018:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(1036); goto B1036 end else begin D.Step(1021); goto B1021 end;
  B1021:
    v1 := D.Words[D.Global(10)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1034); goto B1034 end else begin D.Step(1028); goto B1028 end;
  B1028:
    v1 := D.Global(10);
    D.ResultWord(v1);
    PC := 1033;
    D.Invoke(D.Target(1),61);
    Exit;
  B1033:
    PC := 1034;
    D.Enter(13,D.Frame^);
    Exit;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(10)] := v1;
    begin D.Step(1036); goto B1036 end;
  B1036:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1037, B1050, B1056, B1087, B1090, B1094;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1037: goto B1037;
      1050: goto B1050;
      1056: goto B1056;
      1087: goto B1087;
      1090: goto B1090;
      1094: goto B1094;
    else D.Trap('invalid continuation') end;
  B1037:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1050;
    D.Invoke(D.Target(9),1);
    Exit;
  B1050:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1090); goto B1090 end else begin D.Step(1056); goto B1056 end;
  B1056:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(9),4);
    D.Words[D.Global(3)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 127;
    v5 := D.Pool()+27;
    D.ResultWord(v5);
    D.ResultWord(4);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 1087;
    D.Invoke(D.Target(7),4);
    Exit;
  B1087:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B1090:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1094;
    D.Invoke(D.Target(9),7);
    Exit;
  B1094:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1095, B1118, B1124, B1130, B1132, B1137;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1095: goto B1095;
      1118: goto B1118;
      1124: goto B1124;
      1130: goto B1130;
      1132: goto B1132;
      1137: goto B1137;
    else D.Trap('invalid continuation') end;
  B1095:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.ExternalWord(D.Target(4),6);
    v5 := D.ExternalWord(D.Target(2),1);
    v6 := LongInt(Int64(v5) + (14));
    v7 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(3);
    D.ResultWord(v7);
    PC := 1118;
    D.Invoke(D.Target(4),21);
    Exit;
  B1118:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1130); goto B1130 end end else begin D.Step(1124); goto B1124 end;
  B1124:
    v1 := D.Pool()+29;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1130); goto B1130 end;
  B1130:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1132); goto B1132 end;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1137;
    D.Invoke(D.Target(10),47);
    Exit;
  B1137:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1138, B1149, B1155, B1156, B1164, B1174, B1178, B1186, B1197, B1201, B1208, B1218, B1224, B1225, B1233, B1243, B1247, B1248, B1258, B1262, B1263, B1273, B1277, B1278, B1283, B1294, B1296;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1138: goto B1138;
      1149: goto B1149;
      1155: goto B1155;
      1156: goto B1156;
      1164: goto B1164;
      1174: goto B1174;
      1178: goto B1178;
      1186: goto B1186;
      1197: goto B1197;
      1201: goto B1201;
      1208: goto B1208;
      1218: goto B1218;
      1224: goto B1224;
      1225: goto B1225;
      1233: goto B1233;
      1243: goto B1243;
      1247: goto B1247;
      1248: goto B1248;
      1258: goto B1258;
      1262: goto B1262;
      1263: goto B1263;
      1273: goto B1273;
      1277: goto B1277;
      1278: goto B1278;
      1283: goto B1283;
      1294: goto B1294;
      1296: goto B1296;
    else D.Trap('invalid continuation') end;
  B1138:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (4));
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1149); goto B1149 end;
  B1149:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1155;
    D.Enter(21,D.Frame^);
    Exit;
  B1155:
    D.ReturnFrame();
    Exit;
  B1156:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.ExternalWord(D.Target(4),6);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1178); goto B1178 end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (14));
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1178); goto B1178 end else begin D.Step(1174); goto B1174 end;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1178;
    D.Enter(25,D.Frame^);
    Exit;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+30;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1186); goto B1186 end;
  B1186:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1197;
    D.Invoke(D.Target(4),20);
    Exit;
  B1197:
    D.Release(1);
    begin D.Step(1208); goto B1208 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1208;
    D.Invoke(D.Target(4),24);
    Exit;
  B1208:
    v1 := D.Pool()+31;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1218;
    D.Enter(11,D.Frame^);
    Exit;
  B1218:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1224); goto B1224 end;
  B1224:
    D.ReturnFrame();
    Exit;
  B1225:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.ExternalWord(D.Target(4),6);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1278); goto B1278 end else begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (10));
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1247;
    D.Enter(22,D.Frame^);
    Exit;
  B1247:
    D.ReturnFrame();
    Exit;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (9));
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1258); goto B1258 end;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1262;
    D.Enter(23,D.Frame^);
    Exit;
  B1262:
    D.ReturnFrame();
    Exit;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+24);
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1273); goto B1273 end;
  B1273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1277;
    D.Enter(24,D.Frame^);
    Exit;
  B1277:
    D.ReturnFrame();
    Exit;
  B1278:
    v1 := D.Check(D.Frame^-2);
    D.ResultWord(v1);
    PC := 1283;
    D.Invoke(D.Target(4),6);
    Exit;
  B1283:
    v1 := D.Pool()+33;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1294;
    D.Enter(11,D.Frame^);
    Exit;
  B1294:
    D.Release(1);
    begin D.Step(1296); goto B1296 end;
  B1296:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1297, B1314, B1324, B1335, B1341, B1342, B1351, B1366, B1375, B1380;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1297: goto B1297;
      1314: goto B1314;
      1324: goto B1324;
      1335: goto B1335;
      1341: goto B1341;
      1342: goto B1342;
      1351: goto B1351;
      1366: goto B1366;
      1375: goto B1375;
      1380: goto B1380;
    else D.Trap('invalid continuation') end;
  B1297:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+35;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1342); goto B1342 end else begin D.Step(1314); goto B1314 end;
  B1314:
    v1 := D.Check(D.Frame^+9);
    v2 := D.ExternalWord(D.Target(4),7);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1324;
    D.Invoke(D.Target(4),5);
    Exit;
  B1324:
    v1 := D.Pool()+36;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1335;
    D.Enter(11,D.Frame^);
    Exit;
  B1335:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1341); goto B1341 end;
  B1341:
    D.ReturnFrame();
    Exit;
  B1342:
    v1 := D.ExternalWord(D.Target(4),6);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^-1)] := v2;
    begin D.Step(1351); goto B1351 end;
  B1351:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1366;
    D.Enter(26,D.Frame^);
    Exit;
  B1366:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(4),6);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1380); goto B1380 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 1380;
    D.Invoke(D.Target(4),6);
    Exit;
  B1380:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1381;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1381: goto B1381;
    else D.Trap('invalid continuation') end;
  B1381:
    v1 := D.Argument();
    D.Store(v1);
    D.Words[D.Global(2)] := 1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Pool()+38;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1394, B1410, B1413, B1424, B1435, B1443;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1394: goto B1394;
      1410: goto B1410;
      1413: goto B1413;
      1424: goto B1424;
      1435: goto B1435;
      1443: goto B1443;
    else D.Trap('invalid continuation') end;
  B1394:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 4542038);
    if v6=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1410); goto B1410 end;
  B1410:
    D.Trap('TRAP 132');
    Exit;
  B1413:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1424;
    D.Invoke(D.Target(11),6);
    Exit;
  B1424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1435;
    D.Invoke(D.Target(11),6);
    Exit;
  B1435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 1443;
    D.Invoke(D.Target(11),5);
    Exit;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1447, B1452, B1458, B1469, B1472, B1484, B1486;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1447: goto B1447;
      1452: goto B1452;
      1458: goto B1458;
      1469: goto B1469;
      1472: goto B1472;
      1484: goto B1484;
      1486: goto B1486;
    else D.Trap('invalid continuation') end;
  B1447:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(1452); goto B1452 end;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1458); goto B1458 end;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 4542038);
    if v4=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1469); goto B1469 end;
  B1469:
    D.Trap('TRAP 72');
    Exit;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v6);
    PC := 1484;
    D.Enter(27,D.Frame^);
    Exit;
  B1484:
    begin D.Step(1452); goto B1452 end;
  B1486:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1487, B1500, B1506, B1517, B1523, B1535, B1537;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1487: goto B1487;
      1500: goto B1500;
      1506: goto B1506;
      1517: goto B1517;
      1523: goto B1523;
      1535: goto B1535;
      1537: goto B1537;
    else D.Trap('invalid continuation') end;
  B1487:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Pool()+39;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(1500); goto B1500 end;
  B1500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1506); goto B1506 end;
  B1506:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 4542038);
    if v4=0 then begin D.Step(1523); goto B1523 end else begin D.Step(1517); goto B1517 end;
  B1517:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v6);
    PC := 1535;
    D.Enter(27,D.Frame^);
    Exit;
  B1535:
    begin D.Step(1500); goto B1500 end;
  B1537:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1538, B1548, B1549, B1553, B1557, B1584, B1585, B1589, B1597, B1601, B1618, B1619, B1623, B1637, B1642, B1646;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1538: goto B1538;
      1548: goto B1548;
      1549: goto B1549;
      1553: goto B1553;
      1557: goto B1557;
      1584: goto B1584;
      1585: goto B1585;
      1589: goto B1589;
      1597: goto B1597;
      1601: goto B1601;
      1618: goto B1618;
      1619: goto B1619;
      1623: goto B1623;
      1637: goto B1637;
      1642: goto B1642;
      1646: goto B1646;
    else D.Trap('invalid continuation') end;
  B1538:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 1548;
    D.Invoke(D.Target(11),4);
    Exit;
  B1548:
    PC := 1549;
    D.Enter(10,D.Frame^);
    Exit;
  B1549:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1557); goto B1557 end else begin D.Step(1553); goto B1553 end;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1557:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 4542038;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 1584;
    D.Invoke(D.Target(11),6);
    Exit;
  B1584:
    PC := 1585;
    D.Enter(10,D.Frame^);
    Exit;
  B1585:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1589); goto B1589 end;
  B1589:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 1597;
    D.Invoke(D.Target(11),5);
    Exit;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 1618;
    D.Invoke(D.Target(11),6);
    Exit;
  B1618:
    PC := 1619;
    D.Enter(10,D.Frame^);
    Exit;
  B1619:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1646); goto B1646 end else begin D.Step(1623); goto B1623 end;
  B1623:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1637;
    D.Invoke(D.Target(11),6);
    Exit;
  B1637:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1642;
    D.Invoke(D.Target(11),5);
    Exit;
  B1642:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+6)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1650, B1669, B1676, B1679, B1683, B1684, B1694, B1704;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1650: goto B1650;
      1669: goto B1669;
      1676: goto B1676;
      1679: goto B1679;
      1683: goto B1683;
      1684: goto B1684;
      1694: goto B1694;
      1704: goto B1704;
    else D.Trap('invalid continuation') end;
  B1650:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+40;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1669;
    D.Invoke(D.Target(7),1);
    Exit;
  B1669:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1676;
    D.Invoke(D.Target(7),1);
    Exit;
  B1676:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1679;
    D.Enter(29,D.Frame^);
    Exit;
  B1679:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1684); goto B1684 end else begin D.Step(1683); goto B1683 end;
  B1683:
    D.ReturnFrame();
    Exit;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v1)+2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1694;
    D.Invoke(D.Target(7),3);
    Exit;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v1)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1704;
    D.Invoke(D.Target(7),3);
    Exit;
  B1704:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1717, B1738, B1745, B1755, B1762, B1768, B1772, B1773, B1794, B1817;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1717: goto B1717;
      1738: goto B1738;
      1745: goto B1745;
      1755: goto B1755;
      1762: goto B1762;
      1768: goto B1768;
      1772: goto B1772;
      1773: goto B1773;
      1794: goto B1794;
      1817: goto B1817;
    else D.Trap('invalid continuation') end;
  B1717:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+41;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := Ord(v6 > v8);
    if v9=0 then begin D.Step(1745); goto B1745 end else begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1745); goto B1745 end;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1762); goto B1762 end else begin D.Step(1755); goto B1755 end;
  B1755:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1762); goto B1762 end;
  B1762:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1768;
    D.Enter(29,D.Frame^);
    Exit;
  B1768:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1772); goto B1772 end;
  B1772:
    D.ReturnFrame();
    Exit;
  B1773:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v2)+2)];
    D.Store(v4);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v5 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1794;
    D.Invoke(D.Target(7),10);
    Exit;
  B1794:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v2)+4)];
    D.Store(v4);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v5 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1817;
    D.Invoke(D.Target(7),10);
    Exit;
  B1817:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1832, B1833, B1838, B1848, B1855, B1860;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1832: goto B1832;
      1833: goto B1833;
      1838: goto B1838;
      1848: goto B1848;
      1855: goto B1855;
      1860: goto B1860;
    else D.Trap('invalid continuation') end;
  B1832:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(1833); goto B1833 end;
  B1833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1860); goto B1860 end else begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 4542038);
    if v3=0 then begin D.Step(1855); goto B1855 end else begin D.Step(1848); goto B1848 end;
  B1848:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1855:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1833); goto B1833 end;
  B1860:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1862, B1866, B1872, B1875, B1882, B1893, B1896;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1862: goto B1862;
      1866: goto B1866;
      1872: goto B1872;
      1875: goto B1875;
      1882: goto B1882;
      1893: goto B1893;
      1896: goto B1896;
    else D.Trap('invalid continuation') end;
  B1862:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(1896); goto B1896 end else begin D.Step(1866); goto B1866 end;
  B1866:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1875); goto B1875 end else begin D.Step(1872); goto B1872 end;
  B1872:
    D.Trap('TRAP 72');
    Exit;
  B1875:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1882;
    D.Invoke(D.Target(1),58);
    Exit;
  B1882:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (11));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1893;
    D.Invoke(D.Target(11),6);
    Exit;
  B1893:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    begin D.Step(1896); goto B1896 end;
  B1896:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B1897, B1900, B1905, B1912, B1922, B1927, B1932, B1940, B1942, B1949, B1966, B1973, B1974, B1978, B1979, B1994, B2008, B2013, B2020, B2035, B2052, B2053, B2057, B2058, B2064, B2077, B2079, B2092, B2097, B2098, B2102, B2103;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1897: goto B1897;
      1900: goto B1900;
      1905: goto B1905;
      1912: goto B1912;
      1922: goto B1922;
      1927: goto B1927;
      1932: goto B1932;
      1940: goto B1940;
      1942: goto B1942;
      1949: goto B1949;
      1966: goto B1966;
      1973: goto B1973;
      1974: goto B1974;
      1978: goto B1978;
      1979: goto B1979;
      1994: goto B1994;
      2008: goto B2008;
      2013: goto B2013;
      2020: goto B2020;
      2035: goto B2035;
      2052: goto B2052;
      2053: goto B2053;
      2057: goto B2057;
      2058: goto B2058;
      2064: goto B2064;
      2077: goto B2077;
      2079: goto B2079;
      2092: goto B2092;
      2097: goto B2097;
      2098: goto B2098;
      2102: goto B2102;
      2103: goto B2103;
    else D.Trap('invalid continuation') end;
  B1897:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1900); goto B1900 end;
  B1900:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1927); goto B1927 end else begin D.Step(1905); goto B1905 end;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1927); goto B1927 end else begin D.Step(1912); goto B1912 end;
  B1912:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 47);
    if v5=0 then begin D.Step(1927); goto B1927 end else begin D.Step(1922); goto B1922 end;
  B1922:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1900); goto B1900 end;
  B1927:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1940); goto B1940 end end else begin D.Step(1932); goto B1932 end;
  B1932:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 47);
    D.ResultWord(v5);
    begin D.Step(1940); goto B1940 end;
  B1940:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1966); goto B1966 end else begin D.Step(1942); goto B1942 end;
  B1942:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1949;
    D.Invoke(D.Target(7),3);
    Exit;
  B1949:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+42;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    D.Words[D.Check(Int64(v7)+9)] := 0;
    D.ReturnFrame();
    Exit;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1973;
    D.Invoke(D.Target(1),55);
    Exit;
  B1973:
    PC := 1974;
    D.Enter(13,D.Frame^);
    Exit;
  B1974:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1979); goto B1979 end else begin D.Step(1978); goto B1978 end;
  B1978:
    D.ReturnFrame();
    Exit;
  B1979:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (10));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v5);
    PC := 1994;
    D.Invoke(D.Target(4),21);
    Exit;
  B1994:
    v1 := D.Pool()+43;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(2),1);
    v4 := LongInt(Int64(v3) + (4));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2008;
    D.Enter(11,D.Frame^);
    Exit;
  B2008:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(2020); goto B2020 end else begin D.Step(2013); goto B2013 end;
  B2013:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(2035); goto B2035 end;
  B2020:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(2035); goto B2035 end;
  B2035:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := LongInt(Int64(v5) + (11));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 2052;
    D.Invoke(D.Target(11),6);
    Exit;
  B2052:
    PC := 2053;
    D.Enter(10,D.Frame^);
    Exit;
  B2053:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2058); goto B2058 end else begin D.Step(2057); goto B2057 end;
  B2057:
    D.ReturnFrame();
    Exit;
  B2058:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2079); goto B2079 end else begin D.Step(2064); goto B2064 end;
  B2064:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := D.Pool()+45;
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 2077;
    D.Invoke(D.Target(7),3);
    Exit;
  B2077:
    begin D.Step(2092); goto B2092 end;
  B2079:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+11)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 2092;
    D.Invoke(D.Target(7),3);
    Exit;
  B2092:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2097;
    D.Invoke(D.Target(1),58);
    Exit;
  B2097:
    PC := 2098;
    D.Enter(13,D.Frame^);
    Exit;
  B2098:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2103); goto B2103 end else begin D.Step(2102); goto B2102 end;
  B2102:
    D.ReturnFrame();
    Exit;
  B2103:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+9)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2108, B2127, B2132, B2139, B2149, B2151, B2157, B2167, B2168, B2175, B2179, B2181, B2186, B2206, B2211, B2217;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2108: goto B2108;
      2127: goto B2127;
      2132: goto B2132;
      2139: goto B2139;
      2149: goto B2149;
      2151: goto B2151;
      2157: goto B2157;
      2167: goto B2167;
      2168: goto B2168;
      2175: goto B2175;
      2179: goto B2179;
      2181: goto B2181;
      2186: goto B2186;
      2206: goto B2206;
      2211: goto B2211;
      2217: goto B2217;
    else D.Trap('invalid continuation') end;
  B2108:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+46;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2127); goto B2127 end;
  B2127:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2157); goto B2157 end else begin D.Step(2132); goto B2132 end;
  B2132:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2157); goto B2157 end else begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(2151); goto B2151 end else begin D.Step(2149); goto B2149 end;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2151); goto B2151 end;
  B2151:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(2127); goto B2127 end;
  B2157:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(2168); goto B2168 end else begin D.Step(2167); goto B2167 end;
  B2167:
    D.ReturnFrame();
    Exit;
  B2168:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2179); goto B2179 end else begin D.Step(2175); goto B2175 end;
  B2175:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(2179); goto B2179 end;
  B2179:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2181); goto B2181 end;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2206); goto B2206 end else begin D.Step(2186); goto B2186 end;
  B2186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+9)] := v11;
    begin D.Step(2181); goto B2181 end;
  B2206:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2217); goto B2217 end else begin D.Step(2211); goto B2211 end;
  B2211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(2217); goto B2217 end;
  B2217:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2226, B2247, B2253, B2257, B2259, B2296, B2299, B2308, B2314, B2321, B2323, B2334, B2336, B2363, B2365, B2370, B2374, B2394, B2407, B2415, B2416, B2420, B2421, B2455;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2226: goto B2226;
      2247: goto B2247;
      2253: goto B2253;
      2257: goto B2257;
      2259: goto B2259;
      2296: goto B2296;
      2299: goto B2299;
      2308: goto B2308;
      2314: goto B2314;
      2321: goto B2321;
      2323: goto B2323;
      2334: goto B2334;
      2336: goto B2336;
      2363: goto B2363;
      2365: goto B2365;
      2370: goto B2370;
      2374: goto B2374;
      2394: goto B2394;
      2407: goto B2407;
      2415: goto B2415;
      2416: goto B2416;
      2420: goto B2420;
      2421: goto B2421;
      2455: goto B2455;
    else D.Trap('invalid continuation') end;
  B2226:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(4),6);
    v3 := D.ExternalWord(D.Target(2),1);
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    PC := 2247;
    D.Invoke(D.Target(4),21);
    Exit;
  B2247:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2257); goto B2257 end end else begin D.Step(2253); goto B2253 end;
  B2253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(2257); goto B2257 end;
  B2257:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2299); goto B2299 end else begin D.Step(2259); goto B2259 end;
  B2259:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+47;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.ExternalWord(D.Target(2),1);
    v7 := D.Check(Int64(v6)+20);
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 2296;
    D.Invoke(D.Target(7),4);
    Exit;
  B2296:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B2299:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2308;
    D.Invoke(D.Target(7),3);
    Exit;
  B2308:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2321); goto B2321 end end else begin D.Step(2314); goto B2314 end;
  B2314:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Pool()+49;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    D.ResultWord(v6);
    begin D.Step(2321); goto B2321 end;
  B2321:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2336); goto B2336 end else begin D.Step(2323); goto B2323 end;
  B2323:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 2334;
    D.Invoke(D.Target(7),3);
    Exit;
  B2334:
    begin D.Step(2365); goto B2365 end;
  B2336:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Pool()+50;
    D.ResultWord(v7);
    D.ResultWord(3);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 2363;
    D.Invoke(D.Target(7),5);
    Exit;
  B2363:
    D.Release(3);
    begin D.Step(2365); goto B2365 end;
  B2365:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    if v3=0 then begin D.Step(2374); goto B2374 end else begin D.Step(2370); goto B2370 end;
  B2370:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    PC := 2374;
    D.Enter(32,v2);
    Exit;
  B2374:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := LongInt(Int64(v5) + (13));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 2394;
    D.Invoke(D.Target(7),1);
    Exit;
  B2394:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 2407;
    D.Invoke(D.Target(7),1);
    Exit;
  B2407:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 2415;
    D.Invoke(D.Target(11),6);
    Exit;
  B2415:
    PC := 2416;
    D.Enter(10,D.Frame^);
    Exit;
  B2416:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2421); goto B2421 end else begin D.Step(2420); goto B2420 end;
  B2420:
    D.ReturnFrame();
    Exit;
  B2421:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    D.Words[D.Check(Int64(v2)+0)] := v8;
    v9 := D.Pool()+51;
    D.ResultWord(v9);
    D.ResultWord(9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(v13)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    D.Words[D.Check(Int64(v10)+1)] := v15;
    D.RestoreValues(v10);
    D.ResultWord(1);
    PC := 2455;
    D.Invoke(D.Target(7),4);
    Exit;
  B2455:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2458, B2480, B2487, B2488, B2491, B2506;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2458: goto B2458;
      2480: goto B2480;
      2487: goto B2487;
      2488: goto B2488;
      2491: goto B2491;
      2506: goto B2506;
    else D.Trap('invalid continuation') end;
  B2458:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := LongInt(Int64(v5) + (13));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(v11)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 2480;
    D.Invoke(D.Target(7),1);
    Exit;
  B2480:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2487;
    D.Invoke(D.Target(11),6);
    Exit;
  B2487:
    PC := 2488;
    D.Enter(10,D.Frame^);
    Exit;
  B2488:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(2506); goto B2506 end else begin D.Step(2491); goto B2491 end;
  B2491:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 2506;
    D.Invoke(D.Target(7),3);
    Exit;
  B2506:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2507, B2546, B2550, B2551, B2559, B2567, B2569, B2570, B2578, B2586, B2588, B2589, B2597, B2606, B2611, B2619, B2621, B2622, B2630, B2640, B2643, B2667, B2682, B2689, B2694, B2696, B2697, B2729, B2737, B2767;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2507: goto B2507;
      2546: goto B2546;
      2550: goto B2550;
      2551: goto B2551;
      2559: goto B2559;
      2567: goto B2567;
      2569: goto B2569;
      2570: goto B2570;
      2578: goto B2578;
      2586: goto B2586;
      2588: goto B2588;
      2589: goto B2589;
      2597: goto B2597;
      2606: goto B2606;
      2611: goto B2611;
      2619: goto B2619;
      2621: goto B2621;
      2622: goto B2622;
      2630: goto B2630;
      2640: goto B2640;
      2643: goto B2643;
      2667: goto B2667;
      2682: goto B2682;
      2689: goto B2689;
      2694: goto B2694;
      2696: goto B2696;
      2697: goto B2697;
      2729: goto B2729;
      2737: goto B2737;
      2767: goto B2767;
    else D.Trap('invalid continuation') end;
  B2507:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+9)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (10));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (11));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(31);
    PC := 2546;
    D.Enter(34,D.Frame^);
    Exit;
  B2546:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2551); goto B2551 end else begin D.Step(2550); goto B2550 end;
  B2550:
    D.ReturnFrame();
    Exit;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 2559;
    D.Enter(35,D.Frame^);
    Exit;
  B2559:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+54;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2570); goto B2570 end else begin D.Step(2567); goto B2567 end;
  B2567:
    PC := 2569;
    D.Enter(36,D.Frame^);
    Exit;
  B2569:
    D.ReturnFrame();
    Exit;
  B2570:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+55;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2589); goto B2589 end else begin D.Step(2578); goto B2578 end;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 2586;
    D.Invoke(D.Target(7),3);
    Exit;
  B2586:
    PC := 2588;
    D.Enter(37,D.Frame^);
    Exit;
  B2588:
    D.ReturnFrame();
    Exit;
  B2589:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+57;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2737); goto B2737 end else begin D.Step(2597); goto B2597 end;
  B2597:
    v1 := D.ExternalWord(D.Target(4),7);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 2606;
    D.Invoke(D.Target(4),18);
    Exit;
  B2606:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(2622); goto B2622 end else begin D.Step(2611); goto B2611 end;
  B2611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 2619;
    D.Invoke(D.Target(7),3);
    Exit;
  B2619:
    PC := 2621;
    D.Enter(37,D.Frame^);
    Exit;
  B2621:
    D.ReturnFrame();
    Exit;
  B2622:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(2643); goto B2643 end else begin D.Step(2630); goto B2630 end;
  B2630:
    v1 := D.Pool()+58;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2640;
    D.Enter(11,D.Frame^);
    Exit;
  B2640:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2643:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+61;
    D.ResultWord(v5);
    D.ResultWord(5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 2667;
    D.Invoke(D.Target(7),4);
    Exit;
  B2667:
    D.Release(3);
    v1 := D.Words[D.Global(10)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+12);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Pool()+63;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 2682;
    D.Invoke(D.Target(1),63);
    Exit;
  B2682:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(2697); goto B2697 end else begin D.Step(2689); goto B2689 end;
  B2689:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 2694;
    D.Invoke(D.Target(1),3);
    Exit;
  B2694:
    PC := 2696;
    D.Enter(36,D.Frame^);
    Exit;
  B2696:
    D.ReturnFrame();
    Exit;
  B2697:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+64;
    D.ResultWord(v4);
    D.ResultWord(23);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 2729;
    D.Invoke(D.Target(7),4);
    Exit;
  B2729:
    D.Release(5);
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 143;
    D.ReturnFrame();
    Exit;
  B2737:
    D.Words[D.Global(3)] := 142;
    D.Words[D.Global(2)] := 0;
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+70;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2767;
    D.Invoke(D.Target(7),4);
    Exit;
  B2767:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2770, B2792, B2799, B2823, B2839, B2855, B2861, B2862, B2874, B2880, B2894, B2910, B2916, B2917, B2941, B2957, B2973;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2770: goto B2770;
      2792: goto B2792;
      2799: goto B2799;
      2823: goto B2823;
      2839: goto B2839;
      2855: goto B2855;
      2861: goto B2861;
      2862: goto B2862;
      2874: goto B2874;
      2880: goto B2880;
      2894: goto B2894;
      2910: goto B2910;
      2916: goto B2916;
      2917: goto B2917;
      2941: goto B2941;
      2957: goto B2957;
      2973: goto B2973;
    else D.Trap('invalid continuation') end;
  B2770:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.ExternalWord(D.Target(2),1);
    v7 := D.Check(Int64(v6)+36);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(5);
    PC := 2792;
    D.Invoke(D.Target(4),24);
    Exit;
  B2792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2799;
    D.Invoke(D.Target(4),14);
    Exit;
  B2799:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 7;
    v4 := D.Pool()+72;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2823;
    D.Invoke(D.Target(7),4);
    Exit;
  B2823:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 2839;
    D.Invoke(D.Target(4),20);
    Exit;
  B2839:
    D.Release(1);
    v1 := D.Pool()+73;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(2),1);
    v4 := D.Check(Int64(v3)+46);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2855;
    D.Enter(11,D.Frame^);
    Exit;
  B2855:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2862); goto B2862 end else begin D.Step(2861); goto B2861 end;
  B2861:
    D.ReturnFrame();
    Exit;
  B2862:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+44);
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 2874;
    D.Invoke(D.Target(4),21);
    Exit;
  B2874:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2917); goto B2917 end else begin D.Step(2880); goto B2880 end;
  B2880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+44);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 2894;
    D.Invoke(D.Target(4),20);
    Exit;
  B2894:
    D.Release(1);
    v1 := D.Pool()+75;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(2),1);
    v4 := D.Check(Int64(v3)+44);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2910;
    D.Enter(11,D.Frame^);
    Exit;
  B2910:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2917); goto B2917 end else begin D.Step(2916); goto B2916 end;
  B2916:
    D.ReturnFrame();
    Exit;
  B2917:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 7;
    v4 := D.Pool()+77;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2941;
    D.Invoke(D.Target(7),4);
    Exit;
  B2941:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+49);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 2957;
    D.Invoke(D.Target(4),20);
    Exit;
  B2957:
    D.Release(1);
    v1 := D.Pool()+78;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(2),1);
    v4 := D.Check(Int64(v3)+49);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2973;
    D.Enter(11,D.Frame^);
    Exit;
  B2973:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2976, B3000, B3007, B3018, B3021, B3029, B3042, B3045, B3055;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2976: goto B2976;
      3000: goto B3000;
      3007: goto B3007;
      3018: goto B3018;
      3021: goto B3021;
      3029: goto B3029;
      3042: goto B3042;
      3045: goto B3045;
      3055: goto B3055;
    else D.Trap('invalid continuation') end;
  B2976:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.ExternalWord(D.Target(4),6);
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := -(1);
    v8 := D.Check(D.Frame^+6);
    v9 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3000;
    D.Invoke(D.Target(4),22);
    Exit;
  B3000:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(3021); goto B3021 end else begin D.Step(3007); goto B3007 end;
  B3007:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Check(Int64(v2)+18);
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3018;
    D.Enter(6,D.Frame^);
    Exit;
  B3018:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3021:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord(v1 = 143);
    if v2=0 then begin D.Step(3045); goto B3045 end else begin D.Step(3029); goto B3029 end;
  B3029:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Check(Int64(v2)+18);
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Pool()+80;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3042;
    D.Enter(6,D.Frame^);
    Exit;
  B3042:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3045:
    v1 := D.Pool()+81;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3055;
    D.Enter(11,D.Frame^);
    Exit;
  B3055:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3058, B3067, B3070, B3075, B3079, B3096, B3100, B3107, B3110, B3127, B3129, B3134;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3058: goto B3058;
      3067: goto B3067;
      3070: goto B3070;
      3075: goto B3075;
      3079: goto B3079;
      3096: goto B3096;
      3100: goto B3100;
      3107: goto B3107;
      3110: goto B3110;
      3127: goto B3127;
      3129: goto B3129;
      3134: goto B3134;
    else D.Trap('invalid continuation') end;
  B3058:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(3067); goto B3067 end;
  B3067:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(3134); goto B3134 end else begin D.Step(3070); goto B3070 end;
  B3070:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3134); goto B3134 end else begin D.Step(3075); goto B3075 end;
  B3075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(3100); goto B3100 end else begin D.Step(3079); goto B3079 end;
  B3079:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+16);
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v3)+2)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(Int64(v6)+4)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 3096;
    D.Enter(6,D.Frame^);
    Exit;
  B3096:
    D.Release(1);
    begin D.Step(3129); goto B3129 end;
  B3100:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3107;
    D.Enter(40,D.Frame^);
    Exit;
  B3107:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(3129); goto B3129 end else begin D.Step(3110); goto B3110 end;
  B3110:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+17);
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v3)+2)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(Int64(v6)+4)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 3127;
    D.Enter(6,D.Frame^);
    Exit;
  B3127:
    D.Release(1);
    begin D.Step(3129); goto B3129 end;
  B3129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(3067); goto B3067 end;
  B3134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3135, B3140, B3143, B3148, B3169, B3176;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3135: goto B3135;
      3140: goto B3140;
      3143: goto B3143;
      3148: goto B3148;
      3169: goto B3169;
      3176: goto B3176;
    else D.Trap('invalid continuation') end;
  B3135:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(3140); goto B3140 end;
  B3140:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(3176); goto B3176 end else begin D.Step(3143); goto B3143 end;
  B3143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3176); goto B3176 end else begin D.Step(3148); goto B3148 end;
  B3148:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v4)+2)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v7)+4)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 3169;
    D.Enter(26,D.Frame^);
    Exit;
  B3169:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(3140); goto B3140 end;
  B3176:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B3177, B3185, B3191;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3177: goto B3177;
      3185: goto B3185;
      3191: goto B3191;
    else D.Trap('invalid continuation') end;
  B3177:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.ExternalWord(D.Target(4),5);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3191); goto B3191 end else begin D.Step(3185); goto B3185 end;
  B3185:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3191;
    D.Invoke(D.Target(4),6);
    Exit;
  B3191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B3192, B3212, B3217, B3229, B3231;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3192: goto B3192;
      3212: goto B3212;
      3217: goto B3217;
      3229: goto B3229;
      3231: goto B3231;
    else D.Trap('invalid continuation') end;
  B3192:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.ExternalWord(D.Target(4),6);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Check(D.Frame^+7);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3212;
    D.Invoke(D.Target(4),21);
    Exit;
  B3212:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(3231); goto B3231 end else begin D.Step(3217); goto B3217 end;
  B3217:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3229;
    D.Invoke(D.Target(7),15);
    Exit;
  B3229:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3231:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B3233, B3240, B3244, B3246, B3247, B3259, B3263, B3265, B3266, B3276, B3279, B3283, B3292, B3302, B3308, B3309, B3319, B3322, B3324, B3357, B3365, B3379, B3411, B3415, B3442, B3444, B3456, B3458, B3461, B3473, B3484, B3496, B3499, B3508;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3233: goto B3233;
      3240: goto B3240;
      3244: goto B3244;
      3246: goto B3246;
      3247: goto B3247;
      3259: goto B3259;
      3263: goto B3263;
      3265: goto B3265;
      3266: goto B3266;
      3276: goto B3276;
      3279: goto B3279;
      3283: goto B3283;
      3292: goto B3292;
      3302: goto B3302;
      3308: goto B3308;
      3309: goto B3309;
      3319: goto B3319;
      3322: goto B3322;
      3324: goto B3324;
      3357: goto B3357;
      3365: goto B3365;
      3379: goto B3379;
      3411: goto B3411;
      3415: goto B3415;
      3442: goto B3442;
      3444: goto B3444;
      3456: goto B3456;
      3458: goto B3458;
      3461: goto B3461;
      3473: goto B3473;
      3484: goto B3484;
      3496: goto B3496;
      3499: goto B3499;
      3508: goto B3508;
    else D.Trap('invalid continuation') end;
  B3233:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3240;
    D.Enter(39,v1);
    Exit;
  B3240:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3247); goto B3247 end else begin D.Step(3244); goto B3244 end;
  B3244:
    PC := 3246;
    D.Enter(43,D.Frame^);
    Exit;
  B3246:
    D.ReturnFrame();
    Exit;
  B3247:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3259;
    D.Enter(41,v5);
    Exit;
  B3259:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3266); goto B3266 end else begin D.Step(3263); goto B3263 end;
  B3263:
    PC := 3265;
    D.Enter(43,D.Frame^);
    Exit;
  B3265:
    D.ReturnFrame();
    Exit;
  B3266:
    v1 := D.ExternalWord(D.Target(2),1);
    v2 := D.Check(Int64(v1)+44);
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 3276;
    D.Enter(44,D.Frame^);
    Exit;
  B3276:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3283); goto B3283 end else begin D.Step(3279); goto B3279 end;
  B3279:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3283); goto B3283 end;
  B3283:
    v1 := D.Check(D.Frame^+6);
    v2 := D.ExternalWord(D.Target(4),7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3292;
    D.Invoke(D.Target(4),5);
    Exit;
  B3292:
    v1 := D.Pool()+83;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3302;
    D.Enter(11,D.Frame^);
    Exit;
  B3302:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3309); goto B3309 end else begin D.Step(3308); goto B3308 end;
  B3308:
    D.ReturnFrame();
    Exit;
  B3309:
    v1 := D.ExternalWord(D.Target(2),1);
    v2 := D.Check(Int64(v1)+25);
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 3319;
    D.Enter(44,D.Frame^);
    Exit;
  B3319:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3324); goto B3324 end else begin D.Step(3322); goto B3322 end;
  B3322:
    D.Words[D.Check(D.Frame^+4)] := 4;
    begin D.Step(3324); goto B3324 end;
  B3324:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+19)];
    D.Words[D.Check(Int64(v1)+3)] := v7;
    D.Words[D.Check(Int64(v1)+2)] := 31;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+14)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+15)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Cardinal(v12) shl (8 and 31));
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+12)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+13)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 3357;
    D.Invoke(D.Target(4),2);
    Exit;
  B3357:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3461); goto B3461 end else begin D.Step(3365); goto B3365 end;
  B3365:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.Pool()+85;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(3415); goto B3415 end else begin D.Step(3379); goto B3379 end;
  B3379:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+86;
    D.ResultWord(v4);
    D.ResultWord(8);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+19)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(Int64(v5)+1)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 3411;
    D.Invoke(D.Target(7),4);
    Exit;
  B3411:
    D.Release(4);
    begin D.Step(3444); goto B3444 end;
  B3415:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+89;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+19)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3442;
    D.Invoke(D.Target(7),4);
    Exit;
  B3442:
    D.Release(3);
    begin D.Step(3444); goto B3444 end;
  B3444:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3456;
    D.Enter(41,v5);
    Exit;
  B3456:
    PC := 3458;
    D.Enter(43,D.Frame^);
    Exit;
  B3458:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B3461:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3473;
    D.Enter(41,v5);
    Exit;
  B3473:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Global(7);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(v5);
    PC := 3484;
    D.Invoke(D.Target(4),14);
    Exit;
  B3484:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+16)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3496;
    D.Enter(41,v8);
    Exit;
  B3496:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(3508); goto B3508 end else begin D.Step(3499); goto B3499 end;
  B3499:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3508;
    D.Enter(38,v6);
    Exit;
  B3508:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B3509, B3530, B3535, B3540, B3548, B3570, B3571, B3574, B3604, B3607, B3625, B3632, B3633, B3636, B3647;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3509: goto B3509;
      3530: goto B3530;
      3535: goto B3535;
      3540: goto B3540;
      3548: goto B3548;
      3570: goto B3570;
      3571: goto B3571;
      3574: goto B3574;
      3604: goto B3604;
      3607: goto B3607;
      3625: goto B3625;
      3632: goto B3632;
      3633: goto B3633;
      3636: goto B3636;
      3647: goto B3647;
    else D.Trap('invalid continuation') end;
  B3509:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(4),6);
    v3 := D.ExternalWord(D.Target(2),1);
    v4 := D.Check(Int64(v3)+42);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    PC := 3530;
    D.Invoke(D.Target(4),21);
    Exit;
  B3530:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(3607); goto B3607 end else begin D.Step(3535); goto B3535 end;
  B3535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3540;
    D.Invoke(D.Target(7),1);
    Exit;
  B3540:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3548;
    D.Invoke(D.Target(7),1);
    Exit;
  B3548:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (14));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (15));
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (1));
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 3570;
    D.Invoke(D.Target(11),6);
    Exit;
  B3570:
    PC := 3571;
    D.Enter(10,D.Frame^);
    Exit;
  B3571:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(3647); goto B3647 end else begin D.Step(3574); goto B3574 end;
  B3574:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Pool()+91;
    D.ResultWord(v7);
    D.ResultWord(5);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    D.Words[D.Check(Int64(v8)+1)] := v11;
    D.RestoreValues(v8);
    D.ResultWord(1);
    PC := 3604;
    D.Invoke(D.Target(7),4);
    Exit;
  B3604:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B3607:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 3625;
    D.Invoke(D.Target(7),1);
    Exit;
  B3625:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3632;
    D.Invoke(D.Target(11),6);
    Exit;
  B3632:
    PC := 3633;
    D.Enter(10,D.Frame^);
    Exit;
  B3633:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(3647); goto B3647 end else begin D.Step(3636); goto B3636 end;
  B3636:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3647;
    D.Invoke(D.Target(7),3);
    Exit;
  B3647:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B3648, B3651, B3662, B3673, B3678, B3683, B3688;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3648: goto B3648;
      3651: goto B3651;
      3662: goto B3662;
      3673: goto B3673;
      3678: goto B3678;
      3683: goto B3683;
      3688: goto B3688;
    else D.Trap('invalid continuation') end;
  B3648:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3651;
    D.Enter(32,v1);
    Exit;
  B3651:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (13));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3662;
    D.Invoke(D.Target(11),6);
    Exit;
  B3662:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (15));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3673;
    D.Invoke(D.Target(11),6);
    Exit;
  B3673:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    PC := 3678;
    D.Enter(28,D.Frame^);
    Exit;
  B3678:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+17);
    D.ResultWord(v2);
    PC := 3683;
    D.Enter(28,D.Frame^);
    Exit;
  B3683:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    PC := 3688;
    D.Enter(28,D.Frame^);
    Exit;
  B3688:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3689, B3746, B3752, B3798, B3802, B3803, B3813, B3816, B3818, B3820;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      3689: goto B3689;
      3746: goto B3746;
      3752: goto B3752;
      3798: goto B3798;
      3802: goto B3802;
      3803: goto B3803;
      3813: goto B3813;
      3816: goto B3816;
      3818: goto B3818;
      3820: goto B3820;
    else D.Trap('invalid continuation') end;
  B3689:
    D.SaveValues();
    D.Reserve(10);
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Reserve(v3);
    D.Store(v3);
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Take();
    D.ForwardWords(v4,v5,v6);
    D.Words[D.Check(D.Frame^-1)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v7;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v8;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v9 := -(1);
    D.Words[D.Check(D.Frame^+15)] := v9;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    v10 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+19)] := v10;
    v11 := D.Words[D.Check(D.Frame^-1)];
    v12 := D.Pool()+93;
    D.CompareText(v11,v12,v13,v14);
    v15 := Ord(v13 = v14);
    if v15=0 then begin D.Step(3752); goto B3752 end else begin D.Step(3746); goto B3746 end;
  B3746:
    D.Words[D.Global(3)] := 142;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B3752:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Check(D.Frame^+12);
    v5 := D.Check(D.Frame^+13);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v7 := D.Check(D.Frame^+14);
    v8 := D.Check(D.Frame^+15);
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    PC := 3798;
    D.Enter(45,D.Frame^);
    Exit;
  B3798:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3803); goto B3803 end else begin D.Step(3802); goto B3802 end;
  B3802:
    D.ReturnFrame();
    Exit;
  B3803:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 3813;
    D.Enter(33,D.Frame^);
    Exit;
  B3813:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(3818); goto B3818 end else begin D.Step(3816); goto B3816 end;
  B3816:
    PC := 3818;
    D.Enter(42,D.Frame^);
    Exit;
  B3818:
    PC := 3820;
    D.Enter(46,D.Frame^);
    Exit;
  B3820:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B3821, B3863, B3869, B3870, B3884, B3889, B3895, B3903, B3915, B3921, B3922, B3948, B3966, B3978, B3984, B3985, B3991, B3995, B3996, B3999, B4009, B4015, B4016, B4019, B4021, B4025, B4035, B4041, B4042, B4048, B4057, B4058, B4067, B4071, B4075, B4077, B4089, B4094, B4099, B4110, B4111, B4115, B4116, B4123, B4131, B4136, B4142, B4150, B4156, B4164, B4170, B4175;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3821: goto B3821;
      3863: goto B3863;
      3869: goto B3869;
      3870: goto B3870;
      3884: goto B3884;
      3889: goto B3889;
      3895: goto B3895;
      3903: goto B3903;
      3915: goto B3915;
      3921: goto B3921;
      3922: goto B3922;
      3948: goto B3948;
      3966: goto B3966;
      3978: goto B3978;
      3984: goto B3984;
      3985: goto B3985;
      3991: goto B3991;
      3995: goto B3995;
      3996: goto B3996;
      3999: goto B3999;
      4009: goto B4009;
      4015: goto B4015;
      4016: goto B4016;
      4019: goto B4019;
      4021: goto B4021;
      4025: goto B4025;
      4035: goto B4035;
      4041: goto B4041;
      4042: goto B4042;
      4048: goto B4048;
      4057: goto B4057;
      4058: goto B4058;
      4067: goto B4067;
      4071: goto B4071;
      4075: goto B4075;
      4077: goto B4077;
      4089: goto B4089;
      4094: goto B4094;
      4099: goto B4099;
      4110: goto B4110;
      4111: goto B4111;
      4115: goto B4115;
      4116: goto B4116;
      4123: goto B4123;
      4131: goto B4131;
      4136: goto B4136;
      4142: goto B4142;
      4150: goto B4150;
      4156: goto B4156;
      4164: goto B4164;
      4170: goto B4170;
      4175: goto B4175;
    else D.Trap('invalid continuation') end;
  B3821:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+15)] := v2;
    D.Words[D.Global(2)] := 1;
    v3 := D.Words[D.Global(4)];
    v4 := D.Pool()+94;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Reserve(3);
    v7 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v6)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v6)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^-1)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 3863;
    D.Enter(31,D.Frame^);
    Exit;
  B3863:
    D.Release(3);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3870); goto B3870 end else begin D.Step(3869); goto B3869 end;
  B3869:
    D.ReturnFrame();
    Exit;
  B3870:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+51);
    v4 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    PC := 3884;
    D.Invoke(D.Target(4),21);
    Exit;
  B3884:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.ResultWord(0); begin D.Step(3895); goto B3895 end end else begin D.Step(3889); goto B3889 end;
  B3889:
    v1 := D.Pool()+95;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(3895); goto B3895 end;
  B3895:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Global(7);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 3903;
    D.Invoke(D.Target(4),14);
    Exit;
  B3903:
    v1 := D.Pool()+96;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(2),2);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3915;
    D.Enter(11,D.Frame^);
    Exit;
  B3915:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3922); goto B3922 end else begin D.Step(3921); goto B3921 end;
  B3921:
    D.ReturnFrame();
    Exit;
  B3922:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 7;
    v4 := D.Pool()+98;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3948;
    D.Invoke(D.Target(7),4);
    Exit;
  B3948:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(4),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+48);
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 3966;
    D.Invoke(D.Target(4),20);
    Exit;
  B3966:
    D.Release(1);
    v1 := D.Pool()+99;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3978;
    D.Enter(11,D.Frame^);
    Exit;
  B3978:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3985); goto B3985 end else begin D.Step(3984); goto B3984 end;
  B3984:
    D.ReturnFrame();
    Exit;
  B3985:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    D.ResultWord(v1);
    D.ResultWord(4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3996); goto B3996 end end else begin D.Step(3991); goto B3991 end;
  B3991:
    D.SaveValues();
    PC := 3995;
    D.Invoke(D.Target(2),7);
    Exit;
  B3995:
    v1 := D.Argument();
    D.RestoreValues(v1);
    begin D.Step(3996); goto B3996 end;
  B3996:
    PC := 3999;
    D.Invoke(D.Target(4),15);
    Exit;
  B3999:
    v1 := D.Pool()+101;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4009;
    D.Enter(11,D.Frame^);
    Exit;
  B4009:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4016); goto B4016 end else begin D.Step(4015); goto B4015 end;
  B4015:
    D.ReturnFrame();
    Exit;
  B4016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4021); goto B4021 end else begin D.Step(4019); goto B4019 end;
  B4019:
    PC := 4021;
    D.Enter(16,D.Frame^);
    Exit;
  B4021:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4025;
    D.Invoke(D.Target(4),3);
    Exit;
  B4025:
    v1 := D.Pool()+103;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4035;
    D.Enter(11,D.Frame^);
    Exit;
  B4035:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4042); goto B4042 end else begin D.Step(4041); goto B4041 end;
  B4041:
    D.ReturnFrame();
    Exit;
  B4042:
    D.Words[D.Global(8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4058); goto B4058 end else begin D.Step(4048); goto B4048 end;
  B4048:
    v1 := D.Words[D.Global(8)];
    v2 := v1 or (1);
    D.Words[D.Global(8)] := v2;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    PC := 4057;
    D.Invoke(D.Target(4),6);
    Exit;
  B4057:
    D.ReturnFrame();
    Exit;
  B4058:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 4067;
    D.Enter(18,D.Frame^);
    Exit;
  B4067:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4075); goto B4075 end end else begin D.Step(4071); goto B4071 end;
  B4071:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 71);
    D.ResultWord(v2);
    begin D.Step(4075); goto B4075 end;
  B4075:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4131); goto B4131 end else begin D.Step(4077); goto B4077 end;
  B4077:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+36);
    v4 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    PC := 4089;
    D.Invoke(D.Target(4),21);
    Exit;
  B4089:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(4170); goto B4170 end else begin D.Step(4094); goto B4094 end;
  B4094:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4116); goto B4116 end else begin D.Step(4099); goto B4099 end;
  B4099:
    v1 := D.Global(5);
    v2 := D.Global(6);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 4110;
    D.Invoke(D.Target(11),6);
    Exit;
  B4110:
    PC := 4111;
    D.Enter(10,D.Frame^);
    Exit;
  B4111:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4116); goto B4116 end else begin D.Step(4115); goto B4115 end;
  B4115:
    D.ReturnFrame();
    Exit;
  B4116:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4123;
    D.Invoke(D.Target(7),3);
    Exit;
  B4123:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 or (v2);
    D.Words[D.Global(8)] := v3;
    begin D.Step(4170); goto B4170 end;
  B4131:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4170); goto B4170 end else begin D.Step(4136); goto B4136 end;
  B4136:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 77);
    if v2=0 then begin D.Step(4150); goto B4150 end else begin D.Step(4142); goto B4142 end;
  B4142:
    v1 := D.Words[D.Global(8)];
    v2 := v1 or (2);
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Global(3)] := v3;
    begin D.Step(4170); goto B4170 end;
  B4150:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 80);
    if v2=0 then begin D.Step(4164); goto B4164 end else begin D.Step(4156); goto B4156 end;
  B4156:
    v1 := D.Words[D.Global(8)];
    v2 := v1 or (2);
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(3)] := v3;
    begin D.Step(4170); goto B4170 end;
  B4164:
    v1 := D.Words[D.Global(8)];
    v2 := v1 or (4);
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(3)] := v3;
    begin D.Step(4170); goto B4170 end;
  B4170:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 4175;
    D.Invoke(D.Target(4),6);
    Exit;
  B4175:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4176, B4178;
  begin
    case PC of
      4176: goto B4176;
      4178: goto B4178;
    else D.Trap('invalid continuation') end;
  B4176:
    PC := 4178;
    D.Enter(17,D.Frame^);
    Exit;
  B4178:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4179, B4194, B4218, B4236, B4252, B4257, B4270, B4272, B4274, B4278, B4294, B4296, B4304, B4310, B4312, B4336, B4354;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4179: goto B4179;
      4194: goto B4194;
      4218: goto B4218;
      4236: goto B4236;
      4252: goto B4252;
      4257: goto B4257;
      4270: goto B4270;
      4272: goto B4272;
      4274: goto B4274;
      4278: goto B4278;
      4294: goto B4294;
      4296: goto B4296;
      4304: goto B4304;
      4310: goto B4310;
      4312: goto B4312;
      4336: goto B4336;
      4354: goto B4354;
    else D.Trap('invalid continuation') end;
  B4179:
    D.Reserve(7);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    PC := 4194;
    D.Invoke(D.Target(4),7);
    Exit;
  B4194:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 7;
    v4 := D.Pool()+105;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4218;
    D.Invoke(D.Target(7),4);
    Exit;
  B4218:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(4),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 4236;
    D.Invoke(D.Target(4),20);
    Exit;
  B4236:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+44);
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 4252;
    D.Invoke(D.Target(4),21);
    Exit;
  B4252:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(4272); goto B4272 end else begin D.Step(4257); goto B4257 end;
  B4257:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4270;
    D.Invoke(D.Target(7),15);
    Exit;
  B4270:
    begin D.Step(4274); goto B4274 end;
  B4272:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(4274); goto B4274 end;
  B4274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4296); goto B4296 end else begin D.Step(4278); goto B4278 end;
  B4278:
    v1 := D.ExternalWord(D.Target(4),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+44);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 4294;
    D.Invoke(D.Target(4),20);
    Exit;
  B4294:
    D.Release(1);
    begin D.Step(4296); goto B4296 end;
  B4296:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4304;
    D.Invoke(D.Target(4),13);
    Exit;
  B4304:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4312); goto B4312 end else begin D.Step(4310); goto B4310 end;
  B4310:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(4312); goto B4312 end;
  B4312:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 7;
    v4 := D.Pool()+106;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4336;
    D.Invoke(D.Target(7),4);
    Exit;
  B4336:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(4),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := D.Check(Int64(v2)+49);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 4354;
    D.Invoke(D.Target(4),20);
    Exit;
  B4354:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B4357, B4363, B4381, B4382, B4385, B4389, B4391, B4397, B4402;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4357: goto B4357;
      4363: goto B4363;
      4381: goto B4381;
      4382: goto B4382;
      4385: goto B4385;
      4389: goto B4389;
      4391: goto B4391;
      4397: goto B4397;
      4402: goto B4402;
    else D.Trap('invalid continuation') end;
  B4357:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 272;
    begin D.Step(4363); goto B4363 end;
  B4363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (16));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Global(15);
    v4 := D.Global(16);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 4381;
    D.Invoke(D.Target(11),6);
    Exit;
  B4381:
    PC := 4382;
    D.Enter(10,D.Frame^);
    Exit;
  B4382:
    v1 := D.Words[D.Global(2)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4389); goto B4389 end end else begin D.Step(4385); goto B4385 end;
  B4385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 80);
    D.ResultWord(v2);
    begin D.Step(4389); goto B4389 end;
  B4389:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4363); goto B4363 end else begin D.Step(4391); goto B4391 end;
  B4391:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 80);
    if v2=0 then begin D.Step(4402); goto B4402 end else begin D.Step(4397); goto B4397 end;
  B4397:
    D.ResultWord(78);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4402:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B4403, B4407, B4409, B4417, B4421, B4426, B4434, B4438, B4443, B4454, B4460, B4469, B4475, B4481, B4491, B4521, B4522, B4526, B4530;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4403: goto B4403;
      4407: goto B4407;
      4409: goto B4409;
      4417: goto B4417;
      4421: goto B4421;
      4426: goto B4426;
      4434: goto B4434;
      4438: goto B4438;
      4443: goto B4443;
      4454: goto B4454;
      4460: goto B4460;
      4469: goto B4469;
      4475: goto B4475;
      4481: goto B4481;
      4491: goto B4491;
      4521: goto B4521;
      4522: goto B4522;
      4526: goto B4526;
      4530: goto B4530;
    else D.Trap('invalid continuation') end;
  B4403:
    D.Reserve(1);
    PC := 4407;
    D.Enter(49,D.Frame^);
    Exit;
  B4407:
    PC := 4409;
    D.Enter(48,D.Frame^);
    Exit;
  B4409:
    v1 := D.Global(12);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 4417;
    D.Invoke(D.Target(3),1);
    Exit;
  B4417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4426); goto B4426 end else begin D.Step(4421); goto B4421 end;
  B4421:
    D.ResultWord(128);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4426:
    v1 := D.Global(13);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 4434;
    D.Invoke(D.Target(3),1);
    Exit;
  B4434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4443); goto B4443 end else begin D.Step(4438); goto B4438 end;
  B4438:
    D.ResultWord(128);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4443:
    v1 := D.Global(10);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 4454;
    D.Invoke(D.Target(1),62);
    Exit;
  B4454:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4481); goto B4481 end else begin D.Step(4460); goto B4460 end;
  B4460:
    v1 := D.Global(10);
    v2 := D.Pool()+107;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4469;
    D.Invoke(D.Target(1),60);
    Exit;
  B4469:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4481); goto B4481 end else begin D.Step(4475); goto B4475 end;
  B4475:
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4481:
    v1 := D.Token(0,14);
    D.Words[D.Global(14)] := v1;
    v2 := D.Token(0,47);
    D.ResultWord(v2);
    PC := 4491;
    D.Invoke(D.Target(2),6);
    Exit;
  B4491:
    D.Words[D.Global(11)] := 5;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+108;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := -(1);
    D.Words[D.Global(7)] := v4;
    v5 := D.Global(5);
    v6 := D.Global(6);
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 4521;
    D.Invoke(D.Target(11),6);
    Exit;
  B4521:
    PC := 4522;
    D.Enter(10,D.Frame^);
    Exit;
  B4522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4530); goto B4530 end else begin D.Step(4526); goto B4526 end;
  B4526:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4530:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4537, B4566;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4537: goto B4537;
      4566: goto B4566;
    else D.Trap('invalid continuation') end;
  B4537:
    D.Words[D.Global(5)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(6)] := v1;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(16)] := v2;
    D.Words[D.Global(2)] := 1;
    v3 := D.Words[D.Global(4)];
    v4 := D.Pool()+109;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    PC := 4566;
    D.Enter(50,D.Frame^);
    Exit;
  B4566:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    204..216: Routine10;
    217..245: Routine11;
    248..276: Routine12;
    279..320: Routine13;
    323..323: Routine14;
    325..366: Routine15;
    367..380: Routine16;
    381..396: Routine17;
    397..433: Routine8;
    434..434: Routine9;
    446..531: Routine19;
    536..703: Routine18;
    704..818: Routine20;
    819..845: Routine2;
    851..952: Routine21;
    953..1001: Routine22;
    1004..1036: Routine23;
    1037..1094: Routine24;
    1095..1137: Routine25;
    1138..1296: Routine26;
    1297..1380: Routine1;
    1381..1381: Routine4;
    1394..1443: Routine27;
    1447..1486: Routine28;
    1487..1537: Routine5;
    1538..1646: Routine29;
    1650..1704: Routine6;
    1717..1817: Routine7;
    1832..1860: Routine30;
    1862..1896: Routine32;
    1897..2103: Routine34;
    2108..2217: Routine35;
    2226..2455: Routine36;
    2458..2506: Routine37;
    2507..2767: Routine33;
    2770..2973: Routine38;
    2976..3055: Routine40;
    3058..3134: Routine39;
    3135..3176: Routine41;
    3177..3191: Routine43;
    3192..3231: Routine44;
    3233..3508: Routine42;
    3509..3647: Routine45;
    3648..3688: Routine46;
    3689..3820: Routine31;
    3821..4175: Routine3;
    4176..4178: Routine47;
    4179..4354: Routine48;
    4357..4402: Routine49;
    4403..4530: Routine50;
    4537..4566: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
