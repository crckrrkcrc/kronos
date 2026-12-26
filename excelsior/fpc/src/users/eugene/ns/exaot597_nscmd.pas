unit ExAot597_nsCmd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ns/nsCmd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init597(var Image: TCodeModule);
procedure Run597(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init597(var Image: TCodeModule);
  const DataBytes: array[0..887] of Byte = (
    110,115,67,109,100,0,0,0,109,1,0,0,213,1,0,0,218,1,0,0,223,1,0,0,228,1,0,0,120,1,0,0,
    125,1,0,0,130,1,0,0,135,1,0,0,142,1,0,0,147,1,0,0,152,1,0,0,157,1,0,0,162,1,0,0,
    167,1,0,0,172,1,0,0,177,1,0,0,182,1,0,0,187,1,0,0,192,1,0,0,197,1,0,0,202,1,0,0,
    3,2,0,0,7,2,0,0,16,2,0,0,11,2,0,0,108,2,0,0,111,2,0,0,136,2,0,0,118,2,0,0,
    230,2,0,0,230,2,0,0,230,2,0,0,160,2,0,0,164,2,0,0,171,2,0,0,178,2,0,0,220,2,0,0,
    185,2,0,0,189,2,0,0,230,2,0,0,196,2,0,0,200,2,0,0,204,2,0,0,208,2,0,0,212,2,0,0,
    216,2,0,0,0,3,0,0,7,3,0,0,12,3,0,0,17,3,0,0,68,3,0,0,22,3,0,0,27,3,0,0,
    32,3,0,0,37,3,0,0,42,3,0,0,47,3,0,0,52,3,0,0,62,3,0,0,57,3,0,0,223,3,0,0,
    230,3,0,0,230,3,0,0,230,3,0,0,233,3,0,0,139,3,0,0,157,3,0,0,192,3,0,0,183,3,0,0,
    200,3,0,0,174,3,0,0,148,3,0,0,165,3,0,0,47,4,0,0,86,4,0,0,86,4,0,0,86,4,0,0,
    86,4,0,0,63,4,0,0,74,4,0,0,151,4,0,0,159,4,0,0,168,4,0,0,185,4,0,0,194,4,0,0,
    202,4,0,0,210,4,0,0,219,4,0,0,228,4,0,0,237,4,0,0,246,4,0,0,255,4,0,0,65,5,0,0,
    74,5,0,0,92,5,0,0,100,5,0,0,108,5,0,0,116,5,0,0,125,5,0,0,134,5,0,0,143,5,0,0,
    152,5,0,0,161,5,0,0,170,5,0,0,179,5,0,0,83,5,0,0,14,6,0,0,82,6,0,0,91,6,0,0,
    111,6,0,0,120,6,0,0,129,6,0,0,149,6,0,0,169,6,0,0,230,6,0,0,230,6,0,0,230,6,0,0,
    230,6,0,0,230,6,0,0,230,6,0,0,230,6,0,0,230,6,0,0,237,6,0,0,237,6,0,0,237,6,0,0,
    237,6,0,0,237,6,0,0,237,6,0,0,237,6,0,0,237,6,0,0,237,6,0,0,237,6,0,0,237,6,0,0,
    237,6,0,0,244,6,0,0,244,6,0,0,244,6,0,0,244,6,0,0,244,6,0,0,244,6,0,0,244,6,0,0,
    244,6,0,0,244,6,0,0,244,6,0,0,244,6,0,0,244,6,0,0,244,6,0,0,10,7,0,0,251,6,0,0,
    251,6,0,0,251,6,0,0,251,6,0,0,251,6,0,0,251,6,0,0,251,6,0,0,2,7,0,0,89,13,0,0,
    252,0,0,0,19,1,0,0,47,1,0,0,21,2,0,0,87,1,0,0,241,1,0,0,140,2,0,0,231,2,0,0,
    215,6,0,0,22,7,0,0,34,7,0,0,72,7,0,0,115,7,0,0,127,7,0,0,134,7,0,0,53,12,0,0,
    209,9,0,0,0,10,0,0,14,7,0,0,18,7,0,0,141,7,0,0,147,7,0,0,153,7,0,0,219,7,0,0,
    25,8,0,0,34,8,0,0,59,10,0,0,45,10,0,0,101,11,0,0,133,11,0,0,169,11,0,0,203,11,0,0,
    239,11,0,0,17,12,0,0,43,8,0,0,176,8,0,0,103,10,0,0,220,10,0,0,158,10,0,0,19,11,0,0,
    53,9,0,0,59,9,0,0,65,9,0,0,100,9,0,0,163,12,0,0,200,12,0,0,237,12,0,0,35,13,0,0,
    135,9,0,0,174,9,0,0,81,11,0,0,80,12,0,0,138,12,0,0,101,12,0,0,89,2,0,0,81,3,0,0,
    115,3,0,0,124,4,0,0,5,4,0,0,42,5,0,0,247,5,0,0,59,6,0,0);

  begin with Image do begin
    Name := 'nsCmd'; Path := Name+'.pas';
    Pool := 159; Procs := 63; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 10; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 234;
    Imports[1].Target := 231;
    Imports[2].Target := 226;
    Imports[3].Target := 369;
  end end;

procedure Run597(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B252, B260, B273;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      252: goto B252;
      260: goto B260;
      273: goto B273;
    else D.Trap('invalid continuation') end;
  B252:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(3)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(273); goto B273 end else begin D.Step(260); goto B260 end;
  B260:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 273;
    D.Invoke(D.Target(2),10);
    Exit;
  B273:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B275, B281, B292;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      275: goto B275;
      281: goto B281;
      292: goto B292;
    else D.Trap('invalid continuation') end;
  B275:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(292); goto B292 end else begin D.Step(281); goto B281 end;
  B281:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 292;
    D.Invoke(D.Target(2),10);
    Exit;
  B292:
    v1 := D.Words[D.Global(2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(4);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B303, B309, B320;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      303: goto B303;
      309: goto B309;
      320: goto B320;
    else D.Trap('invalid continuation') end;
  B303:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(320); goto B320 end else begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 320;
    D.Invoke(D.Target(2),10);
    Exit;
  B320:
    v1 := D.Words[D.Global(2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(4);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(2)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Global(3)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(RorDWord(Cardinal(v9),8 and 31));
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v10);
    v11 := D.Global(4);
    Inc(D.Words[D.Check(v11)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B343, B362, B365, B373, B376, B381, B386, B391, B398, B403, B408, B413, B418, B423, B428, B433, B438, B443, B448, B453, B458, B463, B467, B469, B474, B479, B484, B489, B493;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      343: goto B343;
      362: goto B362;
      365: goto B365;
      373: goto B373;
      376: goto B376;
      381: goto B381;
      386: goto B386;
      391: goto B391;
      398: goto B398;
      403: goto B403;
      408: goto B408;
      413: goto B413;
      418: goto B418;
      423: goto B423;
      428: goto B428;
      433: goto B433;
      438: goto B438;
      443: goto B443;
      448: goto B448;
      453: goto B453;
      458: goto B458;
      463: goto B463;
      467: goto B467;
      469: goto B469;
      474: goto B474;
      479: goto B479;
      484: goto B484;
      489: goto B489;
      493: goto B493;
    else D.Trap('invalid continuation') end;
  B343:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Pool()+7;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord((v6>=0) and (v6<=4));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(489); goto B489 end else begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=16));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(463); goto B463 end else begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(493); goto B493 end;
  B381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(493); goto B493 end;
  B386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(493); goto B493 end;
  B391:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (8));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(493); goto B493 end;
  B398:
    D.Words[D.Check(D.Frame^+6)] := 16;
    begin D.Step(493); goto B493 end;
  B403:
    D.Words[D.Check(D.Frame^+6)] := 17;
    begin D.Step(493); goto B493 end;
  B408:
    D.Words[D.Check(D.Frame^+6)] := 18;
    begin D.Step(493); goto B493 end;
  B413:
    D.Words[D.Check(D.Frame^+6)] := 20;
    begin D.Step(493); goto B493 end;
  B418:
    D.Words[D.Check(D.Frame^+6)] := 21;
    begin D.Step(493); goto B493 end;
  B423:
    D.Words[D.Check(D.Frame^+6)] := 22;
    begin D.Step(493); goto B493 end;
  B428:
    D.Words[D.Check(D.Frame^+6)] := 23;
    begin D.Step(493); goto B493 end;
  B433:
    D.Words[D.Check(D.Frame^+6)] := 24;
    begin D.Step(493); goto B493 end;
  B438:
    D.Words[D.Check(D.Frame^+6)] := 24;
    begin D.Step(493); goto B493 end;
  B443:
    D.Words[D.Check(D.Frame^+6)] := 25;
    begin D.Step(493); goto B493 end;
  B448:
    D.Words[D.Check(D.Frame^+6)] := 26;
    begin D.Step(493); goto B493 end;
  B453:
    D.Words[D.Check(D.Frame^+6)] := 26;
    begin D.Step(493); goto B493 end;
  B458:
    D.Words[D.Check(D.Frame^+6)] := 27;
    begin D.Step(493); goto B493 end;
  B463:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B467:
    begin D.Step(493); goto B493 end;
  B469:
    D.Words[D.Check(D.Frame^+6)] := 28;
    begin D.Step(493); goto B493 end;
  B474:
    D.Words[D.Check(D.Frame^+6)] := 29;
    begin D.Step(493); goto B493 end;
  B479:
    D.Words[D.Check(D.Frame^+6)] := 30;
    begin D.Step(493); goto B493 end;
  B484:
    D.Words[D.Check(D.Frame^+6)] := 31;
    begin D.Step(493); goto B493 end;
  B489:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B493:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RolDWord(Cardinal(v1),v2 and 31));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B497, B512, B515, B519, B523, B527, B528, B531;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      497: goto B497;
      512: goto B512;
      515: goto B515;
      519: goto B519;
      523: goto B523;
      527: goto B527;
      528: goto B528;
      531: goto B531;
    else D.Trap('invalid continuation') end;
  B497:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+24;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=3));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(527); goto B527 end else begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B515:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(531); goto B531 end;
  B519:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(531); goto B531 end;
  B523:
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(531); goto B531 end;
  B527:
    v1 := D.Argument();
    begin D.Step(528); goto B528 end;
  B528:
    D.Trap('TRAP 69');
    Exit;
  B531:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B533, B541, B547, B552, B553, B561, B568, B578, B580, B581, B589, B594, B598, B600;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      533: goto B533;
      541: goto B541;
      547: goto B547;
      552: goto B552;
      553: goto B553;
      561: goto B561;
      568: goto B568;
      578: goto B578;
      580: goto B580;
      581: goto B581;
      589: goto B589;
      594: goto B594;
      598: goto B598;
      600: goto B600;
    else D.Trap('invalid continuation') end;
  B533:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(64);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(553); goto B553 end else begin D.Step(541); goto B541 end;
  B541:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 63);
    if v2=0 then begin D.Step(553); goto B553 end else begin D.Step(547); goto B547 end;
  B547:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (128);
    D.ResultWord(v2);
    PC := 552;
    D.Enter(2,D.Frame^);
    Exit;
  B552:
    D.ReturnFrame();
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(8192);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(581); goto B581 end else begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 8191);
    if v2=0 then begin D.Step(581); goto B581 end else begin D.Step(568); goto B568 end;
  B568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    v3 := v2 and not (64);
    v4 := v3 or (128);
    D.ResultWord(v4);
    PC := 578;
    D.Enter(2,D.Frame^);
    Exit;
  B578:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 580;
    D.Enter(2,D.Frame^);
    Exit;
  B580:
    D.ReturnFrame();
    Exit;
  B581:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),24 and 31));
    v3 := v2 or (192);
    D.ResultWord(v3);
    PC := 589;
    D.Enter(2,D.Frame^);
    Exit;
  B589:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 594;
    D.Enter(2,D.Frame^);
    Exit;
  B594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 598;
    D.Enter(2,D.Frame^);
    Exit;
  B598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 600;
    D.Enter(2,D.Frame^);
    Exit;
  B600:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B601, B617, B620, B622, B623, B627, B629, B630, B635, B640, B644, B646, B647, B648, B651;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      601: goto B601;
      617: goto B617;
      620: goto B620;
      622: goto B622;
      623: goto B623;
      627: goto B627;
      629: goto B629;
      630: goto B630;
      635: goto B635;
      640: goto B640;
      644: goto B644;
      646: goto B646;
      647: goto B647;
      648: goto B648;
      651: goto B651;
    else D.Trap('invalid continuation') end;
  B601:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+28;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(647); goto B647 end else begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 622;
    D.Enter(2,D.Frame^);
    Exit;
  B622:
    D.ReturnFrame();
    Exit;
  B623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 627;
    D.Enter(2,D.Frame^);
    Exit;
  B627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 629;
    D.Enter(2,D.Frame^);
    Exit;
  B629:
    D.ReturnFrame();
    Exit;
  B630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RorDWord(Cardinal(v1),24 and 31));
    D.ResultWord(v2);
    PC := 635;
    D.Enter(2,D.Frame^);
    Exit;
  B635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 640;
    D.Enter(2,D.Frame^);
    Exit;
  B640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 644;
    D.Enter(2,D.Frame^);
    Exit;
  B644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 646;
    D.Enter(2,D.Frame^);
    Exit;
  B646:
    D.ReturnFrame();
    Exit;
  B647:
    v1 := D.Argument();
    begin D.Step(648); goto B648 end;
  B648:
    D.Trap('TRAP 69');
    Exit;
  B651:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B652, B668, B671, B672, B675, B676, B679, B682, B683, B686, B689, B690, B693, B696, B697, B700, B701, B704, B707, B708, B711, B712, B715, B716, B719, B720, B723, B724, B727, B728, B731, B732, B737, B738, B742;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      652: goto B652;
      668: goto B668;
      671: goto B671;
      672: goto B672;
      675: goto B675;
      676: goto B676;
      679: goto B679;
      682: goto B682;
      683: goto B683;
      686: goto B686;
      689: goto B689;
      690: goto B690;
      693: goto B693;
      696: goto B696;
      697: goto B697;
      700: goto B700;
      701: goto B701;
      704: goto B704;
      707: goto B707;
      708: goto B708;
      711: goto B711;
      712: goto B712;
      715: goto B715;
      716: goto B716;
      719: goto B719;
      720: goto B720;
      723: goto B723;
      724: goto B724;
      727: goto B727;
      728: goto B728;
      731: goto B731;
      732: goto B732;
      737: goto B737;
      738: goto B738;
      742: goto B742;
    else D.Trap('invalid continuation') end;
  B652:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+32;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((v5>=0) and (v5<=16));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(738); goto B738 end else begin D.Step(668); goto B668 end;
  B668:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B671:
    D.ReturnFrame();
    Exit;
  B672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 675;
    D.Enter(4,D.Frame^);
    Exit;
  B675:
    D.ReturnFrame();
    Exit;
  B676:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 679;
    D.Enter(4,D.Frame^);
    Exit;
  B679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 682;
    D.Enter(4,D.Frame^);
    Exit;
  B682:
    D.ReturnFrame();
    Exit;
  B683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 686;
    D.Enter(4,D.Frame^);
    Exit;
  B686:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 689;
    D.Enter(4,D.Frame^);
    Exit;
  B689:
    D.ReturnFrame();
    Exit;
  B690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 693;
    D.Enter(4,D.Frame^);
    Exit;
  B693:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 696;
    D.Enter(4,D.Frame^);
    Exit;
  B696:
    D.ReturnFrame();
    Exit;
  B697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 700;
    D.Enter(4,D.Frame^);
    Exit;
  B700:
    D.ReturnFrame();
    Exit;
  B701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 704;
    D.Enter(4,D.Frame^);
    Exit;
  B704:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 707;
    D.Enter(4,D.Frame^);
    Exit;
  B707:
    D.ReturnFrame();
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 711;
    D.Enter(4,D.Frame^);
    Exit;
  B711:
    D.ReturnFrame();
    Exit;
  B712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 715;
    D.Enter(4,D.Frame^);
    Exit;
  B715:
    D.ReturnFrame();
    Exit;
  B716:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 719;
    D.Enter(4,D.Frame^);
    Exit;
  B719:
    D.ReturnFrame();
    Exit;
  B720:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 723;
    D.Enter(4,D.Frame^);
    Exit;
  B723:
    D.ReturnFrame();
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 727;
    D.Enter(4,D.Frame^);
    Exit;
  B727:
    D.ReturnFrame();
    Exit;
  B728:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 731;
    D.Enter(4,D.Frame^);
    Exit;
  B731:
    D.ReturnFrame();
    Exit;
  B732:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 737;
    D.Enter(55,D.Frame^);
    Exit;
  B737:
    D.ReturnFrame();
    Exit;
  B738:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B742:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B743, B755, B756, B765, B768, B775, B780, B785, B790, B795, B800, B805, B810, B815, B820, B825, B830, B835, B836, B839, B848;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      743: goto B743;
      755: goto B755;
      756: goto B756;
      765: goto B765;
      768: goto B768;
      775: goto B775;
      780: goto B780;
      785: goto B785;
      790: goto B790;
      795: goto B795;
      800: goto B800;
      805: goto B805;
      810: goto B810;
      815: goto B815;
      820: goto B820;
      825: goto B825;
      830: goto B830;
      835: goto B835;
      836: goto B836;
      839: goto B839;
      848: goto B848;
    else D.Trap('invalid continuation') end;
  B743:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+49;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(756); goto B756 end else begin D.Step(755); goto B755 end;
  B755:
    D.ReturnFrame();
    Exit;
  B756:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=13));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(835); goto B835 end else begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (8));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(839); goto B839 end;
  B775:
    D.Words[D.Check(D.Frame^+5)] := 16;
    begin D.Step(839); goto B839 end;
  B780:
    D.Words[D.Check(D.Frame^+5)] := 17;
    begin D.Step(839); goto B839 end;
  B785:
    D.Words[D.Check(D.Frame^+5)] := 18;
    begin D.Step(839); goto B839 end;
  B790:
    D.Words[D.Check(D.Frame^+5)] := 21;
    begin D.Step(839); goto B839 end;
  B795:
    D.Words[D.Check(D.Frame^+5)] := 22;
    begin D.Step(839); goto B839 end;
  B800:
    D.Words[D.Check(D.Frame^+5)] := 23;
    begin D.Step(839); goto B839 end;
  B805:
    D.Words[D.Check(D.Frame^+5)] := 24;
    begin D.Step(839); goto B839 end;
  B810:
    D.Words[D.Check(D.Frame^+5)] := 24;
    begin D.Step(839); goto B839 end;
  B815:
    D.Words[D.Check(D.Frame^+5)] := 25;
    begin D.Step(839); goto B839 end;
  B820:
    D.Words[D.Check(D.Frame^+5)] := 26;
    begin D.Step(839); goto B839 end;
  B825:
    D.Words[D.Check(D.Frame^+5)] := 27;
    begin D.Step(839); goto B839 end;
  B830:
    D.Words[D.Check(D.Frame^+5)] := 26;
    begin D.Step(839); goto B839 end;
  B835:
    v1 := D.Argument();
    begin D.Step(836); goto B836 end;
  B836:
    D.Trap('TRAP 69');
    Exit;
  B839:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := v4 and (7);
    v6 := v2 or (v5);
    D.ResultWord(v6);
    PC := 848;
    D.Enter(2,D.Frame^);
    Exit;
  B848:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B849, B858, B864, B866, B869, B872, B873, B879, B882;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      849: goto B849;
      858: goto B858;
      864: goto B864;
      866: goto B866;
      869: goto B869;
      872: goto B872;
      873: goto B873;
      879: goto B879;
      882: goto B882;
    else D.Trap('invalid continuation') end;
  B849:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(873); goto B873 end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(866); goto B866 end end else begin D.Step(864); goto B864 end;
  B864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(866); goto B866 end;
  B866:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(882); goto B882 end else begin D.Step(869); goto B869 end;
  B869:
    D.Trap('TRAP 72');
    Exit;
  B872:
    D.ReturnFrame();
    Exit;
  B873:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(882); goto B882 end else begin D.Step(879); goto B879 end;
  B879:
    D.Trap('TRAP 72');
    Exit;
  B882:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B883, B898, B904, B907, B914, B916, B923, B925, B931, B933, B940, B942, B949, B951, B958, B960, B966, B968, B974, B976, B980, B988, B991, B997, B998, B1001, B1004, B1009, B1015, B1018, B1020, B1022, B1025, B1028;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      883: goto B883;
      898: goto B898;
      904: goto B904;
      907: goto B907;
      914: goto B914;
      916: goto B916;
      923: goto B923;
      925: goto B925;
      931: goto B931;
      933: goto B933;
      940: goto B940;
      942: goto B942;
      949: goto B949;
      951: goto B951;
      958: goto B958;
      960: goto B960;
      966: goto B966;
      968: goto B968;
      974: goto B974;
      976: goto B976;
      980: goto B980;
      988: goto B988;
      991: goto B991;
      997: goto B997;
      998: goto B998;
      1001: goto B1001;
      1004: goto B1004;
      1009: goto B1009;
      1015: goto B1015;
      1018: goto B1018;
      1020: goto B1020;
      1022: goto B1022;
      1025: goto B1025;
      1028: goto B1028;
    else D.Trap('invalid continuation') end;
  B883:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Pool()+63;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Pool()+68;
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 898;
    D.Enter(56,D.Frame^);
    Exit;
  B898:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(976); goto B976 end else begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B907:
    D.Words[D.Check(D.Frame^+8)] := 52;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 914;
    D.Enter(56,D.Frame^);
    Exit;
  B914:
    begin D.Step(980); goto B980 end;
  B916:
    D.Words[D.Check(D.Frame^+8)] := 20;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 923;
    D.Enter(56,D.Frame^);
    Exit;
  B923:
    begin D.Step(980); goto B980 end;
  B925:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 931;
    D.Enter(56,D.Frame^);
    Exit;
  B931:
    begin D.Step(980); goto B980 end;
  B933:
    D.Words[D.Check(D.Frame^+8)] := 16;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 940;
    D.Enter(56,D.Frame^);
    Exit;
  B940:
    begin D.Step(980); goto B980 end;
  B942:
    D.Words[D.Check(D.Frame^+8)] := 48;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 949;
    D.Enter(56,D.Frame^);
    Exit;
  B949:
    begin D.Step(980); goto B980 end;
  B951:
    D.Words[D.Check(D.Frame^+8)] := 32;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 958;
    D.Enter(56,D.Frame^);
    Exit;
  B958:
    begin D.Step(980); goto B980 end;
  B960:
    D.Words[D.Check(D.Frame^+8)] := 8;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 966;
    D.Enter(56,D.Frame^);
    Exit;
  B966:
    begin D.Step(980); goto B980 end;
  B968:
    D.Words[D.Check(D.Frame^+8)] := 4;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 974;
    D.Enter(56,D.Frame^);
    Exit;
  B974:
    begin D.Step(980); goto B980 end;
  B976:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := Ord((v2>=0) and (v2<=4));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(997); goto B997 end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B991:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 or (1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1001); goto B1001 end;
  B997:
    v1 := D.Argument();
    begin D.Step(998); goto B998 end;
  B998:
    D.Trap('TRAP 69');
    Exit;
  B1001:
    D.ResultWord(190);
    PC := 1004;
    D.Enter(2,D.Frame^);
    Exit;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 1009;
    D.Enter(5,D.Frame^);
    Exit;
  B1009:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 1015;
    D.Enter(5,D.Frame^);
    Exit;
  B1015:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 1018;
    D.Enter(3,D.Frame^);
    Exit;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1020;
    D.Enter(8,D.Frame^);
    Exit;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1022;
    D.Enter(8,D.Frame^);
    Exit;
  B1022:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1025;
    D.Enter(7,D.Frame^);
    Exit;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1028;
    D.Enter(7,D.Frame^);
    Exit;
  B1028:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B1029, B1042, B1050, B1055, B1057, B1059, B1068, B1071, B1079, B1085, B1087, B1096, B1098, B1107, B1109, B1110, B1112, B1118, B1125, B1138, B1141, B1146;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1029: goto B1029;
      1042: goto B1042;
      1050: goto B1050;
      1055: goto B1055;
      1057: goto B1057;
      1059: goto B1059;
      1068: goto B1068;
      1071: goto B1071;
      1079: goto B1079;
      1085: goto B1085;
      1087: goto B1087;
      1096: goto B1096;
      1098: goto B1098;
      1107: goto B1107;
      1109: goto B1109;
      1110: goto B1110;
      1112: goto B1112;
      1118: goto B1118;
      1125: goto B1125;
      1138: goto B1138;
      1141: goto B1141;
      1146: goto B1146;
    else D.Trap('invalid continuation') end;
  B1029:
    D.Reserve(1);
    v1 := D.Pool()+76;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 7);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1055); goto B1055 end end else begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := -(8);
    v5 := Ord(v3 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1055); goto B1055 end end else begin D.Step(1050); goto B1050 end;
  B1050:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 > 7);
    D.ResultWord(v4);
    begin D.Step(1055); goto B1055 end;
  B1055:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1059); goto B1059 end else begin D.Step(1057); goto B1057 end;
  B1057:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1059:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) - (8));
    v4 := Ord((v3>=0) and (v3<=6));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1109); goto B1109 end else begin D.Step(1068); goto B1068 end;
  B1068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1071:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+8)] := 12;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1079;
    D.Enter(56,D.Frame^);
    Exit;
  B1079:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1085); goto B1085 end;
  B1085:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1087:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+8)] := 28;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1096;
    D.Enter(56,D.Frame^);
    Exit;
  B1096:
    begin D.Step(1112); goto B1112 end;
  B1098:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+8)] := 92;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1107;
    D.Enter(56,D.Frame^);
    Exit;
  B1107:
    begin D.Step(1112); goto B1112 end;
  B1109:
    v1 := D.Argument();
    begin D.Step(1110); goto B1110 end;
  B1110:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1112:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 1118;
    D.Enter(6,D.Frame^);
    Exit;
  B1118:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v6);
    D.ResultWord(11);
    PC := 1125;
    D.Enter(5,D.Frame^);
    Exit;
  B1125:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(RolDWord(Cardinal(v7),7 and 31));
    v9 := v8 and (1920);
    v10 := v4 or (v9);
    D.ResultWord(v10);
    PC := 1138;
    D.Enter(3,D.Frame^);
    Exit;
  B1138:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1141;
    D.Enter(8,D.Frame^);
    Exit;
  B1141:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1146;
    D.Enter(7,D.Frame^);
    Exit;
  B1146:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B1148, B1157, B1159, B1160, B1164, B1172, B1175, B1181, B1183, B1190, B1192, B1199, B1204, B1207, B1209, B1216, B1218, B1224, B1226, B1232, B1234, B1241, B1243, B1250, B1252, B1259, B1261, B1268, B1270, B1277, B1279, B1286, B1288, B1292, B1296, B1302, B1308, B1311, B1313, B1315, B1318, B1321;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1148: goto B1148;
      1157: goto B1157;
      1159: goto B1159;
      1160: goto B1160;
      1164: goto B1164;
      1172: goto B1172;
      1175: goto B1175;
      1181: goto B1181;
      1183: goto B1183;
      1190: goto B1190;
      1192: goto B1192;
      1199: goto B1199;
      1204: goto B1204;
      1207: goto B1207;
      1209: goto B1209;
      1216: goto B1216;
      1218: goto B1218;
      1224: goto B1224;
      1226: goto B1226;
      1232: goto B1232;
      1234: goto B1234;
      1241: goto B1241;
      1243: goto B1243;
      1250: goto B1250;
      1252: goto B1252;
      1259: goto B1259;
      1261: goto B1261;
      1268: goto B1268;
      1270: goto B1270;
      1277: goto B1277;
      1279: goto B1279;
      1286: goto B1286;
      1288: goto B1288;
      1292: goto B1292;
      1296: goto B1296;
      1302: goto B1302;
      1308: goto B1308;
      1311: goto B1311;
      1313: goto B1313;
      1315: goto B1315;
      1318: goto B1318;
      1321: goto B1321;
    else D.Trap('invalid continuation') end;
  B1148:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Pool()+83;
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 1157;
    D.Enter(59,D.Frame^);
    Exit;
  B1157:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1160); goto B1160 end else begin D.Step(1159); goto B1159 end;
  B1159:
    D.ReturnFrame();
    Exit;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1164;
    D.Enter(56,D.Frame^);
    Exit;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (8));
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1288); goto B1288 end else begin D.Step(1172); goto B1172 end;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1175:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1181;
    D.Enter(56,D.Frame^);
    Exit;
  B1181:
    begin D.Step(1292); goto B1292 end;
  B1183:
    D.Words[D.Check(D.Frame^+8)] := 16;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1190;
    D.Enter(56,D.Frame^);
    Exit;
  B1190:
    begin D.Step(1292); goto B1292 end;
  B1192:
    D.Words[D.Check(D.Frame^+8)] := 36;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1199;
    D.Enter(56,D.Frame^);
    Exit;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(1292); goto B1292 end else begin D.Step(1204); goto B1204 end;
  B1204:
    D.Trap('TRAP 72');
    Exit;
  B1207:
    begin D.Step(1292); goto B1292 end;
  B1209:
    D.Words[D.Check(D.Frame^+8)] := 40;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1216;
    D.Enter(56,D.Frame^);
    Exit;
  B1216:
    begin D.Step(1292); goto B1292 end;
  B1218:
    D.Words[D.Check(D.Frame^+8)] := 8;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1224;
    D.Enter(56,D.Frame^);
    Exit;
  B1224:
    begin D.Step(1292); goto B1292 end;
  B1226:
    D.Words[D.Check(D.Frame^+8)] := 4;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1232;
    D.Enter(56,D.Frame^);
    Exit;
  B1232:
    begin D.Step(1292); goto B1292 end;
  B1234:
    D.Words[D.Check(D.Frame^+8)] := 20;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1241;
    D.Enter(56,D.Frame^);
    Exit;
  B1241:
    begin D.Step(1292); goto B1292 end;
  B1243:
    D.Words[D.Check(D.Frame^+8)] := 24;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1250;
    D.Enter(56,D.Frame^);
    Exit;
  B1250:
    begin D.Step(1292); goto B1292 end;
  B1252:
    D.Words[D.Check(D.Frame^+8)] := 32;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1259;
    D.Enter(56,D.Frame^);
    Exit;
  B1259:
    begin D.Step(1292); goto B1292 end;
  B1261:
    D.Words[D.Check(D.Frame^+8)] := 48;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1268;
    D.Enter(56,D.Frame^);
    Exit;
  B1268:
    begin D.Step(1292); goto B1292 end;
  B1270:
    D.Words[D.Check(D.Frame^+8)] := 52;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1277;
    D.Enter(56,D.Frame^);
    Exit;
  B1277:
    begin D.Step(1292); goto B1292 end;
  B1279:
    D.Words[D.Check(D.Frame^+8)] := 56;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1286;
    D.Enter(56,D.Frame^);
    Exit;
  B1286:
    begin D.Step(1292); goto B1292 end;
  B1288:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1296;
    D.Enter(6,D.Frame^);
    Exit;
  B1296:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(6);
    PC := 1302;
    D.Enter(5,D.Frame^);
    Exit;
  B1302:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 1308;
    D.Enter(5,D.Frame^);
    Exit;
  B1308:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 1311;
    D.Enter(3,D.Frame^);
    Exit;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1313;
    D.Enter(8,D.Frame^);
    Exit;
  B1313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1315;
    D.Enter(8,D.Frame^);
    Exit;
  B1315:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1318;
    D.Enter(7,D.Frame^);
    Exit;
  B1318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1321;
    D.Enter(7,D.Frame^);
    Exit;
  B1321:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B1322, B1333, B1342, B1345, B1352, B1354, B1361, B1363, B1370, B1372, B1378, B1380, B1386, B1388, B1394, B1396, B1403, B1405, B1412, B1414, B1421, B1423, B1430, B1432, B1439, B1441, B1448, B1450, B1457, B1459, B1465, B1467, B1471, B1474, B1478, B1484, B1490, B1493, B1495, B1497, B1503, B1509, B1513, B1515, B1518, B1520, B1523, B1526;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1322: goto B1322;
      1333: goto B1333;
      1342: goto B1342;
      1345: goto B1345;
      1352: goto B1352;
      1354: goto B1354;
      1361: goto B1361;
      1363: goto B1363;
      1370: goto B1370;
      1372: goto B1372;
      1378: goto B1378;
      1380: goto B1380;
      1386: goto B1386;
      1388: goto B1388;
      1394: goto B1394;
      1396: goto B1396;
      1403: goto B1403;
      1405: goto B1405;
      1412: goto B1412;
      1414: goto B1414;
      1421: goto B1421;
      1423: goto B1423;
      1430: goto B1430;
      1432: goto B1432;
      1439: goto B1439;
      1441: goto B1441;
      1448: goto B1448;
      1450: goto B1450;
      1457: goto B1457;
      1459: goto B1459;
      1465: goto B1465;
      1467: goto B1467;
      1471: goto B1471;
      1474: goto B1474;
      1478: goto B1478;
      1484: goto B1484;
      1490: goto B1490;
      1493: goto B1493;
      1495: goto B1495;
      1497: goto B1497;
      1503: goto B1503;
      1509: goto B1509;
      1513: goto B1513;
      1515: goto B1515;
      1518: goto B1518;
      1520: goto B1520;
      1523: goto B1523;
      1526: goto B1526;
    else D.Trap('invalid continuation') end;
  B1322:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Pool()+95;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1333;
    D.Enter(56,D.Frame^);
    Exit;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (20));
    v3 := Ord((v2>=0) and (v2<=13));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1467); goto B1467 end else begin D.Step(1342); goto B1342 end;
  B1342:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1345:
    D.Words[D.Check(D.Frame^+8)] := 48;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1352;
    D.Enter(56,D.Frame^);
    Exit;
  B1352:
    begin D.Step(1471); goto B1471 end;
  B1354:
    D.Words[D.Check(D.Frame^+8)] := 60;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1361;
    D.Enter(56,D.Frame^);
    Exit;
  B1361:
    begin D.Step(1471); goto B1471 end;
  B1363:
    D.Words[D.Check(D.Frame^+8)] := 44;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1370;
    D.Enter(56,D.Frame^);
    Exit;
  B1370:
    begin D.Step(1471); goto B1471 end;
  B1372:
    D.Words[D.Check(D.Frame^+8)] := 4;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1378;
    D.Enter(56,D.Frame^);
    Exit;
  B1378:
    begin D.Step(1471); goto B1471 end;
  B1380:
    D.Words[D.Check(D.Frame^+8)] := 8;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1386;
    D.Enter(56,D.Frame^);
    Exit;
  B1386:
    begin D.Step(1471); goto B1471 end;
  B1388:
    D.Words[D.Check(D.Frame^+8)] := 12;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1394;
    D.Enter(56,D.Frame^);
    Exit;
  B1394:
    begin D.Step(1471); goto B1471 end;
  B1396:
    D.Words[D.Check(D.Frame^+8)] := 24;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1403;
    D.Enter(56,D.Frame^);
    Exit;
  B1403:
    begin D.Step(1471); goto B1471 end;
  B1405:
    D.Words[D.Check(D.Frame^+8)] := 28;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1412;
    D.Enter(56,D.Frame^);
    Exit;
  B1412:
    begin D.Step(1471); goto B1471 end;
  B1414:
    D.Words[D.Check(D.Frame^+8)] := 52;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1421;
    D.Enter(56,D.Frame^);
    Exit;
  B1421:
    begin D.Step(1471); goto B1471 end;
  B1423:
    D.Words[D.Check(D.Frame^+8)] := 56;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1430;
    D.Enter(56,D.Frame^);
    Exit;
  B1430:
    begin D.Step(1471); goto B1471 end;
  B1432:
    D.Words[D.Check(D.Frame^+8)] := 20;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1439;
    D.Enter(56,D.Frame^);
    Exit;
  B1439:
    begin D.Step(1471); goto B1471 end;
  B1441:
    D.Words[D.Check(D.Frame^+8)] := 32;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1448;
    D.Enter(56,D.Frame^);
    Exit;
  B1448:
    begin D.Step(1471); goto B1471 end;
  B1450:
    D.Words[D.Check(D.Frame^+8)] := 36;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1457;
    D.Enter(56,D.Frame^);
    Exit;
  B1457:
    begin D.Step(1471); goto B1471 end;
  B1459:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1465;
    D.Enter(56,D.Frame^);
    Exit;
  B1465:
    begin D.Step(1471); goto B1471 end;
  B1467:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1471:
    D.ResultWord(78);
    PC := 1474;
    D.Enter(2,D.Frame^);
    Exit;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1478;
    D.Enter(6,D.Frame^);
    Exit;
  B1478:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(6);
    PC := 1484;
    D.Enter(5,D.Frame^);
    Exit;
  B1484:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 1490;
    D.Enter(5,D.Frame^);
    Exit;
  B1490:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 1493;
    D.Enter(3,D.Frame^);
    Exit;
  B1493:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1495;
    D.Enter(8,D.Frame^);
    Exit;
  B1495:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1497;
    D.Enter(8,D.Frame^);
    Exit;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 22);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1513); goto B1513 end end else begin D.Step(1503); goto B1503 end;
  B1503:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 29);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1513); goto B1513 end end else begin D.Step(1509); goto B1509 end;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 32);
    D.ResultWord(v2);
    begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1520); goto B1520 end else begin D.Step(1515); goto B1515 end;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1518;
    D.Enter(7,D.Frame^);
    Exit;
  B1518:
    begin D.Step(1523); goto B1523 end;
  B1520:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1523;
    D.Enter(7,D.Frame^);
    Exit;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1526;
    D.Enter(7,D.Frame^);
    Exit;
  B1526:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B1527, B1538, B1547, B1550, B1556, B1558, B1562, B1565, B1569, B1575, B1581, B1584, B1586, B1588, B1591, B1594;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1527: goto B1527;
      1538: goto B1538;
      1547: goto B1547;
      1550: goto B1550;
      1556: goto B1556;
      1558: goto B1558;
      1562: goto B1562;
      1565: goto B1565;
      1569: goto B1569;
      1575: goto B1575;
      1581: goto B1581;
      1584: goto B1584;
      1586: goto B1586;
      1588: goto B1588;
      1591: goto B1591;
      1594: goto B1594;
    else D.Trap('invalid continuation') end;
  B1527:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Pool()+109;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1538;
    D.Enter(56,D.Frame^);
    Exit;
  B1538:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (41));
    v3 := Ord((v2>=0) and (v2<=0));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1558); goto B1558 end else begin D.Step(1547); goto B1547 end;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1550:
    D.Words[D.Check(D.Frame^+8)] := 4;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1556;
    D.Enter(56,D.Frame^);
    Exit;
  B1556:
    begin D.Step(1562); goto B1562 end;
  B1558:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1562:
    D.ResultWord(110);
    PC := 1565;
    D.Enter(2,D.Frame^);
    Exit;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1569;
    D.Enter(6,D.Frame^);
    Exit;
  B1569:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(6);
    PC := 1575;
    D.Enter(5,D.Frame^);
    Exit;
  B1575:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 1581;
    D.Enter(5,D.Frame^);
    Exit;
  B1581:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 1584;
    D.Enter(3,D.Frame^);
    Exit;
  B1584:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1586;
    D.Enter(8,D.Frame^);
    Exit;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1588;
    D.Enter(8,D.Frame^);
    Exit;
  B1588:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1591;
    D.Enter(7,D.Frame^);
    Exit;
  B1591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1594;
    D.Enter(7,D.Frame^);
    Exit;
  B1594:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B1595, B1606, B1615, B1618, B1625, B1627, B1634, B1640, B1646, B1647, B1654, B1656, B1663, B1665, B1672, B1678, B1684, B1685, B1692, B1698, B1704, B1705, B1712, B1714, B1718, B1721, B1725, B1731, B1737, B1740, B1742, B1744, B1747, B1750;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1595: goto B1595;
      1606: goto B1606;
      1615: goto B1615;
      1618: goto B1618;
      1625: goto B1625;
      1627: goto B1627;
      1634: goto B1634;
      1640: goto B1640;
      1646: goto B1646;
      1647: goto B1647;
      1654: goto B1654;
      1656: goto B1656;
      1663: goto B1663;
      1665: goto B1665;
      1672: goto B1672;
      1678: goto B1678;
      1684: goto B1684;
      1685: goto B1685;
      1692: goto B1692;
      1698: goto B1698;
      1704: goto B1704;
      1705: goto B1705;
      1712: goto B1712;
      1714: goto B1714;
      1718: goto B1718;
      1721: goto B1721;
      1725: goto B1725;
      1731: goto B1731;
      1737: goto B1737;
      1740: goto B1740;
      1742: goto B1742;
      1744: goto B1744;
      1747: goto B1747;
      1750: goto B1750;
    else D.Trap('invalid continuation') end;
  B1595:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Pool()+110;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1606;
    D.Enter(56,D.Frame^);
    Exit;
  B1606:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (34));
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1714); goto B1714 end else begin D.Step(1615); goto B1615 end;
  B1615:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1618:
    D.Words[D.Check(D.Frame^+8)] := 44;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1625;
    D.Enter(56,D.Frame^);
    Exit;
  B1625:
    begin D.Step(1718); goto B1718 end;
  B1627:
    D.Words[D.Check(D.Frame^+8)] := 60;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1634;
    D.Enter(56,D.Frame^);
    Exit;
  B1634:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1640); goto B1640 end;
  B1640:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1646); goto B1646 end;
  B1646:
    D.ReturnFrame();
    Exit;
  B1647:
    D.Words[D.Check(D.Frame^+8)] := 36;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1654;
    D.Enter(56,D.Frame^);
    Exit;
  B1654:
    begin D.Step(1718); goto B1718 end;
  B1656:
    D.Words[D.Check(D.Frame^+8)] := 56;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1663;
    D.Enter(56,D.Frame^);
    Exit;
  B1663:
    begin D.Step(1718); goto B1718 end;
  B1665:
    D.Words[D.Check(D.Frame^+8)] := 32;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1672;
    D.Enter(56,D.Frame^);
    Exit;
  B1672:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1684); goto B1684 end;
  B1684:
    D.ReturnFrame();
    Exit;
  B1685:
    D.Words[D.Check(D.Frame^+8)] := 48;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1692;
    D.Enter(56,D.Frame^);
    Exit;
  B1692:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1698); goto B1698 end;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1704); goto B1704 end;
  B1704:
    D.ReturnFrame();
    Exit;
  B1705:
    D.Words[D.Check(D.Frame^+8)] := 52;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1712;
    D.Enter(56,D.Frame^);
    Exit;
  B1712:
    begin D.Step(1718); goto B1718 end;
  B1714:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1718:
    D.ResultWord(206);
    PC := 1721;
    D.Enter(2,D.Frame^);
    Exit;
  B1721:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1725;
    D.Enter(6,D.Frame^);
    Exit;
  B1725:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(6);
    PC := 1731;
    D.Enter(5,D.Frame^);
    Exit;
  B1731:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 1737;
    D.Enter(5,D.Frame^);
    Exit;
  B1737:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 1740;
    D.Enter(3,D.Frame^);
    Exit;
  B1740:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1742;
    D.Enter(8,D.Frame^);
    Exit;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1744;
    D.Enter(8,D.Frame^);
    Exit;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1747;
    D.Enter(7,D.Frame^);
    Exit;
  B1747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1750;
    D.Enter(7,D.Frame^);
    Exit;
  B1750:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1751, B1763, B1766, B1772, B1773, B1779, B1780, B1786, B1787, B1793, B1794, B1800, B1801, B1802, B1805;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1751: goto B1751;
      1763: goto B1763;
      1766: goto B1766;
      1772: goto B1772;
      1773: goto B1773;
      1779: goto B1779;
      1780: goto B1780;
      1786: goto B1786;
      1787: goto B1787;
      1793: goto B1793;
      1794: goto B1794;
      1800: goto B1800;
      1801: goto B1801;
      1802: goto B1802;
      1805: goto B1805;
    else D.Trap('invalid continuation') end;
  B1751:
    D.SaveValues();
    v1 := D.Pool()+117;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord((v2>=0) and (v2<=41));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1801); goto B1801 end else begin D.Step(1763); goto B1763 end;
  B1763:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1772;
    D.Enter(57,D.Frame^);
    Exit;
  B1772:
    D.ReturnFrame();
    Exit;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1779;
    D.Enter(58,D.Frame^);
    Exit;
  B1779:
    D.ReturnFrame();
    Exit;
  B1780:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1786;
    D.Enter(60,D.Frame^);
    Exit;
  B1786:
    D.ReturnFrame();
    Exit;
  B1787:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1793;
    D.Enter(62,D.Frame^);
    Exit;
  B1793:
    D.ReturnFrame();
    Exit;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1800;
    D.Enter(61,D.Frame^);
    Exit;
  B1800:
    D.ReturnFrame();
    Exit;
  B1801:
    v1 := D.Argument();
    begin D.Step(1802); goto B1802 end;
  B1802:
    D.Trap('TRAP 69');
    Exit;
  B1805:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1806, B1809;
  begin
    case PC of
      1806: goto B1806;
      1809: goto B1809;
    else D.Trap('invalid continuation') end;
  B1806:
    D.ResultWord(210);
    PC := 1809;
    D.Enter(2,D.Frame^);
    Exit;
  B1809:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1810, B1813;
  begin
    case PC of
      1810: goto B1810;
      1813: goto B1813;
    else D.Trap('invalid continuation') end;
  B1810:
    D.ResultWord(226);
    PC := 1813;
    D.Enter(2,D.Frame^);
    Exit;
  B1813:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1814, B1821, B1823, B1825;
  var v1, v2: LongInt;
  begin
    case PC of
      1814: goto B1814;
      1821: goto B1821;
      1823: goto B1823;
      1825: goto B1825;
    else D.Trap('invalid continuation') end;
  B1814:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(130);
    PC := 1821;
    D.Enter(2,D.Frame^);
    Exit;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1823;
    D.Enter(2,D.Frame^);
    Exit;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1825;
    D.Enter(4,D.Frame^);
    Exit;
  B1825:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1826, B1835, B1840, B1849, B1858, B1861, B1863;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1826: goto B1826;
      1835: goto B1835;
      1840: goto B1840;
      1849: goto B1849;
      1858: goto B1858;
      1861: goto B1861;
      1863: goto B1863;
    else D.Trap('invalid continuation') end;
  B1826:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(1835); goto B1835 end;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1849); goto B1849 end else begin D.Step(1840); goto B1840 end;
  B1840:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(7) - (v2));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(1849); goto B1849 end;
  B1849:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1835); goto B1835 end else begin D.Step(1858); goto B1858 end;
  B1858:
    D.ResultWord(146);
    PC := 1861;
    D.Enter(2,D.Frame^);
    Exit;
  B1861:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1863;
    D.Enter(2,D.Frame^);
    Exit;
  B1863:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1864, B1871, B1872, B1878, B1883, B1892, B1901, B1904, B1906;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1864: goto B1864;
      1871: goto B1871;
      1872: goto B1872;
      1878: goto B1878;
      1883: goto B1883;
      1892: goto B1892;
      1901: goto B1901;
      1904: goto B1904;
      1906: goto B1906;
    else D.Trap('invalid continuation') end;
  B1864:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1872); goto B1872 end else begin D.Step(1871); goto B1871 end;
  B1871:
    D.ReturnFrame();
    Exit;
  B1872:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(1878); goto B1878 end;
  B1878:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1892); goto B1892 end else begin D.Step(1883); goto B1883 end;
  B1883:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(7) - (v2));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(1892); goto B1892 end;
  B1892:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1878); goto B1878 end else begin D.Step(1901); goto B1901 end;
  B1901:
    D.ResultWord(114);
    PC := 1904;
    D.Enter(2,D.Frame^);
    Exit;
  B1904:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1906;
    D.Enter(2,D.Frame^);
    Exit;
  B1906:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1907, B1912, B1913, B1916, B1918;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1907: goto B1907;
      1912: goto B1912;
      1913: goto B1913;
      1916: goto B1916;
      1918: goto B1918;
    else D.Trap('invalid continuation') end;
  B1907:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1913); goto B1913 end else begin D.Step(1912); goto B1912 end;
  B1912:
    D.ReturnFrame();
    Exit;
  B1913:
    D.ResultWord(98);
    PC := 1916;
    D.Enter(2,D.Frame^);
    Exit;
  B1916:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1918;
    D.Enter(2,D.Frame^);
    Exit;
  B1918:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1919, B1923, B1925;
  var v1: LongInt;
  begin
    case PC of
      1919: goto B1919;
      1923: goto B1923;
      1925: goto B1925;
    else D.Trap('invalid continuation') end;
  B1919:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(18);
    PC := 1923;
    D.Enter(2,D.Frame^);
    Exit;
  B1923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1925;
    D.Enter(4,D.Frame^);
    Exit;
  B1925:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1926, B1930, B1932;
  var v1: LongInt;
  begin
    case PC of
      1926: goto B1926;
      1930: goto B1930;
      1932: goto B1932;
    else D.Trap('invalid continuation') end;
  B1926:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(50);
    PC := 1930;
    D.Enter(2,D.Frame^);
    Exit;
  B1930:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1932;
    D.Enter(4,D.Frame^);
    Exit;
  B1932:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1933, B1938;
  begin
    case PC of
      1933: goto B1933;
      1938: goto B1938;
    else D.Trap('invalid continuation') end;
  B1933:
    D.SaveValues();
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1938:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1939, B1944;
  begin
    case PC of
      1939: goto B1939;
      1944: goto B1944;
    else D.Trap('invalid continuation') end;
  B1939:
    D.SaveValues();
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1944:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1945, B1950, B1954, B1957, B1962, B1964, B1971, B1977, B1980, B1982, B1984, B1991, B1997, B2000, B2002, B2004, B2007, B2010;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1945: goto B1945;
      1950: goto B1950;
      1954: goto B1954;
      1957: goto B1957;
      1962: goto B1962;
      1964: goto B1964;
      1971: goto B1971;
      1977: goto B1977;
      1980: goto B1980;
      1982: goto B1982;
      1984: goto B1984;
      1991: goto B1991;
      1997: goto B1997;
      2000: goto B2000;
      2002: goto B2002;
      2004: goto B2004;
      2007: goto B2007;
      2010: goto B2010;
    else D.Trap('invalid continuation') end;
  B1945:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1950;
    D.Enter(56,D.Frame^);
    Exit;
  B1950:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1954;
    D.Enter(56,D.Frame^);
    Exit;
  B1954:
    D.ResultWord(62);
    PC := 1957;
    D.Enter(2,D.Frame^);
    Exit;
  B1957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(1982); goto B1982 end else begin D.Step(1962); goto B1962 end;
  B1962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1964;
    D.Enter(6,D.Frame^);
    Exit;
  B1964:
    v1 := D.Argument();
    v2 := v1 or (40);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 1971;
    D.Enter(5,D.Frame^);
    Exit;
  B1971:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 1977;
    D.Enter(5,D.Frame^);
    Exit;
  B1977:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 1980;
    D.Enter(3,D.Frame^);
    Exit;
  B1980:
    begin D.Step(2000); goto B2000 end;
  B1982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1984;
    D.Enter(6,D.Frame^);
    Exit;
  B1984:
    v1 := D.Argument();
    v2 := v1 or (44);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 1991;
    D.Enter(5,D.Frame^);
    Exit;
  B1991:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 1997;
    D.Enter(5,D.Frame^);
    Exit;
  B1997:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2000;
    D.Enter(3,D.Frame^);
    Exit;
  B2000:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2002;
    D.Enter(8,D.Frame^);
    Exit;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2004;
    D.Enter(8,D.Frame^);
    Exit;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2007;
    D.Enter(7,D.Frame^);
    Exit;
  B2007:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2010;
    D.Enter(7,D.Frame^);
    Exit;
  B2010:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2011, B2016, B2020, B2023, B2028, B2030, B2034, B2040, B2043, B2045, B2047, B2053, B2059, B2062, B2064, B2066, B2069, B2072;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2011: goto B2011;
      2016: goto B2016;
      2020: goto B2020;
      2023: goto B2023;
      2028: goto B2028;
      2030: goto B2030;
      2034: goto B2034;
      2040: goto B2040;
      2043: goto B2043;
      2045: goto B2045;
      2047: goto B2047;
      2053: goto B2053;
      2059: goto B2059;
      2062: goto B2062;
      2064: goto B2064;
      2066: goto B2066;
      2069: goto B2069;
      2072: goto B2072;
    else D.Trap('invalid continuation') end;
  B2011:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2016;
    D.Enter(56,D.Frame^);
    Exit;
  B2016:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2020;
    D.Enter(56,D.Frame^);
    Exit;
  B2020:
    D.ResultWord(62);
    PC := 2023;
    D.Enter(2,D.Frame^);
    Exit;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2045); goto B2045 end else begin D.Step(2028); goto B2028 end;
  B2028:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2030;
    D.Enter(6,D.Frame^);
    Exit;
  B2030:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2034;
    D.Enter(5,D.Frame^);
    Exit;
  B2034:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2040;
    D.Enter(5,D.Frame^);
    Exit;
  B2040:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2043;
    D.Enter(3,D.Frame^);
    Exit;
  B2043:
    begin D.Step(2062); goto B2062 end;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2047;
    D.Enter(6,D.Frame^);
    Exit;
  B2047:
    v1 := D.Argument();
    v2 := v1 or (4);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 2053;
    D.Enter(5,D.Frame^);
    Exit;
  B2053:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2059;
    D.Enter(5,D.Frame^);
    Exit;
  B2059:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2062;
    D.Enter(3,D.Frame^);
    Exit;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2064;
    D.Enter(8,D.Frame^);
    Exit;
  B2064:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2066;
    D.Enter(8,D.Frame^);
    Exit;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2069;
    D.Enter(7,D.Frame^);
    Exit;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2072;
    D.Enter(7,D.Frame^);
    Exit;
  B2072:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2073, B2081;
  var v1, v2: LongInt;
  begin
    case PC of
      2073: goto B2073;
      2081: goto B2081;
    else D.Trap('invalid continuation') end;
  B2073:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2081:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2082, B2090;
  var v1, v2: LongInt;
  begin
    case PC of
      2082: goto B2082;
      2090: goto B2090;
    else D.Trap('invalid continuation') end;
  B2082:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2090:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2091, B2096, B2100, B2105, B2110, B2113, B2119, B2125, B2128, B2130, B2132, B2135, B2138, B2139, B2144, B2149, B2152, B2158, B2164, B2167, B2169, B2171, B2174, B2177, B2178, B2183, B2188, B2191, B2197, B2203, B2206, B2208, B2210, B2213, B2216, B2217, B2223;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2091: goto B2091;
      2096: goto B2096;
      2100: goto B2100;
      2105: goto B2105;
      2110: goto B2110;
      2113: goto B2113;
      2119: goto B2119;
      2125: goto B2125;
      2128: goto B2128;
      2130: goto B2130;
      2132: goto B2132;
      2135: goto B2135;
      2138: goto B2138;
      2139: goto B2139;
      2144: goto B2144;
      2149: goto B2149;
      2152: goto B2152;
      2158: goto B2158;
      2164: goto B2164;
      2167: goto B2167;
      2169: goto B2169;
      2171: goto B2171;
      2174: goto B2174;
      2177: goto B2177;
      2178: goto B2178;
      2183: goto B2183;
      2188: goto B2188;
      2191: goto B2191;
      2197: goto B2197;
      2203: goto B2203;
      2206: goto B2206;
      2208: goto B2208;
      2210: goto B2210;
      2213: goto B2213;
      2216: goto B2216;
      2217: goto B2217;
      2223: goto B2223;
    else D.Trap('invalid continuation') end;
  B2091:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2096;
    D.Enter(56,D.Frame^);
    Exit;
  B2096:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2100;
    D.Enter(56,D.Frame^);
    Exit;
  B2100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2139); goto B2139 end else begin D.Step(2105); goto B2105 end;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2139); goto B2139 end else begin D.Step(2110); goto B2110 end;
  B2110:
    D.ResultWord(206);
    PC := 2113;
    D.Enter(2,D.Frame^);
    Exit;
  B2113:
    D.ResultWord(28);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2119;
    D.Enter(5,D.Frame^);
    Exit;
  B2119:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2125;
    D.Enter(5,D.Frame^);
    Exit;
  B2125:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2128;
    D.Enter(3,D.Frame^);
    Exit;
  B2128:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2130;
    D.Enter(8,D.Frame^);
    Exit;
  B2130:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2132;
    D.Enter(8,D.Frame^);
    Exit;
  B2132:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2135;
    D.Enter(7,D.Frame^);
    Exit;
  B2135:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2138;
    D.Enter(7,D.Frame^);
    Exit;
  B2138:
    D.ReturnFrame();
    Exit;
  B2139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2178); goto B2178 end else begin D.Step(2144); goto B2144 end;
  B2144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2178); goto B2178 end else begin D.Step(2149); goto B2149 end;
  B2149:
    D.ResultWord(206);
    PC := 2152;
    D.Enter(2,D.Frame^);
    Exit;
  B2152:
    D.ResultWord(29);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2158;
    D.Enter(5,D.Frame^);
    Exit;
  B2158:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2164;
    D.Enter(5,D.Frame^);
    Exit;
  B2164:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2167;
    D.Enter(3,D.Frame^);
    Exit;
  B2167:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2169;
    D.Enter(8,D.Frame^);
    Exit;
  B2169:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2171;
    D.Enter(8,D.Frame^);
    Exit;
  B2171:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2174;
    D.Enter(7,D.Frame^);
    Exit;
  B2174:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2177;
    D.Enter(7,D.Frame^);
    Exit;
  B2177:
    D.ReturnFrame();
    Exit;
  B2178:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2217); goto B2217 end else begin D.Step(2183); goto B2183 end;
  B2183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2217); goto B2217 end else begin D.Step(2188); goto B2188 end;
  B2188:
    D.ResultWord(206);
    PC := 2191;
    D.Enter(2,D.Frame^);
    Exit;
  B2191:
    D.ResultWord(16);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2197;
    D.Enter(5,D.Frame^);
    Exit;
  B2197:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2203;
    D.Enter(5,D.Frame^);
    Exit;
  B2203:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2206;
    D.Enter(3,D.Frame^);
    Exit;
  B2206:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2208;
    D.Enter(8,D.Frame^);
    Exit;
  B2208:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2210;
    D.Enter(8,D.Frame^);
    Exit;
  B2210:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2213;
    D.Enter(7,D.Frame^);
    Exit;
  B2213:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2216;
    D.Enter(7,D.Frame^);
    Exit;
  B2216:
    D.ReturnFrame();
    Exit;
  B2217:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2223;
    D.Enter(58,D.Frame^);
    Exit;
  B2223:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2224, B2229, B2233, B2238, B2243, B2246, B2252, B2258, B2261, B2263, B2265, B2268, B2271, B2272, B2277, B2282, B2285, B2291, B2297, B2300, B2302, B2304, B2307, B2310, B2311, B2316, B2321, B2324, B2330, B2336, B2339, B2341, B2343, B2346, B2349, B2350, B2356;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2224: goto B2224;
      2229: goto B2229;
      2233: goto B2233;
      2238: goto B2238;
      2243: goto B2243;
      2246: goto B2246;
      2252: goto B2252;
      2258: goto B2258;
      2261: goto B2261;
      2263: goto B2263;
      2265: goto B2265;
      2268: goto B2268;
      2271: goto B2271;
      2272: goto B2272;
      2277: goto B2277;
      2282: goto B2282;
      2285: goto B2285;
      2291: goto B2291;
      2297: goto B2297;
      2300: goto B2300;
      2302: goto B2302;
      2304: goto B2304;
      2307: goto B2307;
      2310: goto B2310;
      2311: goto B2311;
      2316: goto B2316;
      2321: goto B2321;
      2324: goto B2324;
      2330: goto B2330;
      2336: goto B2336;
      2339: goto B2339;
      2341: goto B2341;
      2343: goto B2343;
      2346: goto B2346;
      2349: goto B2349;
      2350: goto B2350;
      2356: goto B2356;
    else D.Trap('invalid continuation') end;
  B2224:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2229;
    D.Enter(56,D.Frame^);
    Exit;
  B2229:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2233;
    D.Enter(56,D.Frame^);
    Exit;
  B2233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2272); goto B2272 end else begin D.Step(2238); goto B2238 end;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2272); goto B2272 end else begin D.Step(2243); goto B2243 end;
  B2243:
    D.ResultWord(206);
    PC := 2246;
    D.Enter(2,D.Frame^);
    Exit;
  B2246:
    D.ResultWord(24);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2252;
    D.Enter(5,D.Frame^);
    Exit;
  B2252:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2258;
    D.Enter(5,D.Frame^);
    Exit;
  B2258:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2261;
    D.Enter(3,D.Frame^);
    Exit;
  B2261:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2263;
    D.Enter(8,D.Frame^);
    Exit;
  B2263:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2265;
    D.Enter(8,D.Frame^);
    Exit;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2268;
    D.Enter(7,D.Frame^);
    Exit;
  B2268:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2271;
    D.Enter(7,D.Frame^);
    Exit;
  B2271:
    D.ReturnFrame();
    Exit;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2311); goto B2311 end else begin D.Step(2277); goto B2277 end;
  B2277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2311); goto B2311 end else begin D.Step(2282); goto B2282 end;
  B2282:
    D.ResultWord(206);
    PC := 2285;
    D.Enter(2,D.Frame^);
    Exit;
  B2285:
    D.ResultWord(25);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2291;
    D.Enter(5,D.Frame^);
    Exit;
  B2291:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2297;
    D.Enter(5,D.Frame^);
    Exit;
  B2297:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2300;
    D.Enter(3,D.Frame^);
    Exit;
  B2300:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2302;
    D.Enter(8,D.Frame^);
    Exit;
  B2302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2304;
    D.Enter(8,D.Frame^);
    Exit;
  B2304:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2307;
    D.Enter(7,D.Frame^);
    Exit;
  B2307:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2310;
    D.Enter(7,D.Frame^);
    Exit;
  B2310:
    D.ReturnFrame();
    Exit;
  B2311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2350); goto B2350 end else begin D.Step(2316); goto B2316 end;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2350); goto B2350 end else begin D.Step(2321); goto B2321 end;
  B2321:
    D.ResultWord(206);
    PC := 2324;
    D.Enter(2,D.Frame^);
    Exit;
  B2324:
    D.ResultWord(20);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2330;
    D.Enter(5,D.Frame^);
    Exit;
  B2330:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2336;
    D.Enter(5,D.Frame^);
    Exit;
  B2336:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2339;
    D.Enter(3,D.Frame^);
    Exit;
  B2339:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2341;
    D.Enter(8,D.Frame^);
    Exit;
  B2341:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2343;
    D.Enter(8,D.Frame^);
    Exit;
  B2343:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2346;
    D.Enter(7,D.Frame^);
    Exit;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2349;
    D.Enter(7,D.Frame^);
    Exit;
  B2349:
    D.ReturnFrame();
    Exit;
  B2350:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2356;
    D.Enter(58,D.Frame^);
    Exit;
  B2356:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2357, B2362;
  var v1: LongInt;
  begin
    case PC of
      2357: goto B2357;
      2362: goto B2362;
    else D.Trap('invalid continuation') end;
  B2357:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2362:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2363, B2368;
  var v1: LongInt;
  begin
    case PC of
      2363: goto B2363;
      2368: goto B2368;
    else D.Trap('invalid continuation') end;
  B2363:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2368:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2369, B2378, B2380, B2395, B2398, B2400, B2403;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2369: goto B2369;
      2378: goto B2378;
      2380: goto B2380;
      2395: goto B2395;
      2398: goto B2398;
      2400: goto B2400;
      2403: goto B2403;
    else D.Trap('invalid continuation') end;
  B2369:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2378;
    D.Enter(56,D.Frame^);
    Exit;
  B2378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2380;
    D.Enter(6,D.Frame^);
    Exit;
  B2380:
    v1 := D.Argument();
    v2 := v1 or (108);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(RolDWord(Cardinal(v3),7 and 31));
    v5 := v4 and (1920);
    v6 := v2 or (v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(11);
    PC := 2395;
    D.Enter(5,D.Frame^);
    Exit;
  B2395:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2398;
    D.Enter(3,D.Frame^);
    Exit;
  B2398:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2400;
    D.Enter(8,D.Frame^);
    Exit;
  B2400:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2403;
    D.Enter(7,D.Frame^);
    Exit;
  B2403:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B2404, B2413, B2415, B2430, B2433, B2435, B2438;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2404: goto B2404;
      2413: goto B2413;
      2415: goto B2415;
      2430: goto B2430;
      2433: goto B2433;
      2435: goto B2435;
      2438: goto B2438;
    else D.Trap('invalid continuation') end;
  B2404:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2413;
    D.Enter(56,D.Frame^);
    Exit;
  B2413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2415;
    D.Enter(6,D.Frame^);
    Exit;
  B2415:
    v1 := D.Argument();
    v2 := v1 or (44);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(RolDWord(Cardinal(v3),7 and 31));
    v5 := v4 and (1920);
    v6 := v2 or (v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(11);
    PC := 2430;
    D.Enter(5,D.Frame^);
    Exit;
  B2430:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2433;
    D.Enter(3,D.Frame^);
    Exit;
  B2433:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2435;
    D.Enter(8,D.Frame^);
    Exit;
  B2435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2438;
    D.Enter(7,D.Frame^);
    Exit;
  B2438:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B2439, B2447, B2453, B2458, B2459, B2461, B2469, B2472, B2474, B2477;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2439: goto B2439;
      2447: goto B2447;
      2453: goto B2453;
      2458: goto B2458;
      2459: goto B2459;
      2461: goto B2461;
      2469: goto B2469;
      2472: goto B2472;
      2474: goto B2474;
      2477: goto B2477;
    else D.Trap('invalid continuation') end;
  B2439:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2447;
    D.Enter(56,D.Frame^);
    Exit;
  B2447:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2459); goto B2459 end else begin D.Step(2453); goto B2453 end;
  B2453:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2459); goto B2459 end else begin D.Step(2458); goto B2458 end;
  B2458:
    D.ReturnFrame();
    Exit;
  B2459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2461;
    D.Enter(6,D.Frame^);
    Exit;
  B2461:
    v1 := D.Argument();
    v2 := v1 or (1404);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(11);
    PC := 2469;
    D.Enter(5,D.Frame^);
    Exit;
  B2469:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2472;
    D.Enter(3,D.Frame^);
    Exit;
  B2472:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2474;
    D.Enter(8,D.Frame^);
    Exit;
  B2474:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2477;
    D.Enter(7,D.Frame^);
    Exit;
  B2477:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B2478, B2487, B2489, B2504, B2507, B2509, B2512;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2478: goto B2478;
      2487: goto B2487;
      2489: goto B2489;
      2504: goto B2504;
      2507: goto B2507;
      2509: goto B2509;
      2512: goto B2512;
    else D.Trap('invalid continuation') end;
  B2478:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2487;
    D.Enter(56,D.Frame^);
    Exit;
  B2487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2489;
    D.Enter(6,D.Frame^);
    Exit;
  B2489:
    v1 := D.Argument();
    v2 := v1 or (60);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(RolDWord(Cardinal(v3),7 and 31));
    v5 := v4 and (1920);
    v6 := v2 or (v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(11);
    PC := 2504;
    D.Enter(5,D.Frame^);
    Exit;
  B2504:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2507;
    D.Enter(3,D.Frame^);
    Exit;
  B2507:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2509;
    D.Enter(8,D.Frame^);
    Exit;
  B2509:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2512;
    D.Enter(7,D.Frame^);
    Exit;
  B2512:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2513, B2517, B2521, B2525, B2527, B2540, B2546, B2549, B2551, B2553, B2556, B2559;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2513: goto B2513;
      2517: goto B2517;
      2521: goto B2521;
      2525: goto B2525;
      2527: goto B2527;
      2540: goto B2540;
      2546: goto B2546;
      2549: goto B2549;
      2551: goto B2551;
      2553: goto B2553;
      2556: goto B2556;
      2559: goto B2559;
    else D.Trap('invalid continuation') end;
  B2513:
    D.SaveValues();
    D.ResultWord(46);
    PC := 2517;
    D.Enter(2,D.Frame^);
    Exit;
  B2517:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2521;
    D.Enter(56,D.Frame^);
    Exit;
  B2521:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2525;
    D.Enter(56,D.Frame^);
    Exit;
  B2525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2527;
    D.Enter(6,D.Frame^);
    Exit;
  B2527:
    v1 := D.Argument();
    v2 := v1 or (4);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(RolDWord(Cardinal(v3),3 and 31));
    v5 := v4 and (56);
    v6 := v2 or (v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(6);
    PC := 2540;
    D.Enter(5,D.Frame^);
    Exit;
  B2540:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2546;
    D.Enter(5,D.Frame^);
    Exit;
  B2546:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2549;
    D.Enter(3,D.Frame^);
    Exit;
  B2549:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2551;
    D.Enter(8,D.Frame^);
    Exit;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2553;
    D.Enter(8,D.Frame^);
    Exit;
  B2553:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2556;
    D.Enter(7,D.Frame^);
    Exit;
  B2556:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2559;
    D.Enter(7,D.Frame^);
    Exit;
  B2559:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2560, B2564, B2568, B2572, B2574, B2585, B2591, B2594, B2596, B2598, B2601, B2604;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2560: goto B2560;
      2564: goto B2564;
      2568: goto B2568;
      2572: goto B2572;
      2574: goto B2574;
      2585: goto B2585;
      2591: goto B2591;
      2594: goto B2594;
      2596: goto B2596;
      2598: goto B2598;
      2601: goto B2601;
      2604: goto B2604;
    else D.Trap('invalid continuation') end;
  B2560:
    D.SaveValues();
    D.ResultWord(238);
    PC := 2564;
    D.Enter(2,D.Frame^);
    Exit;
  B2564:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2568;
    D.Enter(56,D.Frame^);
    Exit;
  B2568:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2572;
    D.Enter(56,D.Frame^);
    Exit;
  B2572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2574;
    D.Enter(6,D.Frame^);
    Exit;
  B2574:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    v3 := v2 and (56);
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(6);
    PC := 2585;
    D.Enter(5,D.Frame^);
    Exit;
  B2585:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2591;
    D.Enter(5,D.Frame^);
    Exit;
  B2591:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2594;
    D.Enter(3,D.Frame^);
    Exit;
  B2594:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2596;
    D.Enter(8,D.Frame^);
    Exit;
  B2596:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2598;
    D.Enter(8,D.Frame^);
    Exit;
  B2598:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2601;
    D.Enter(7,D.Frame^);
    Exit;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2604;
    D.Enter(7,D.Frame^);
    Exit;
  B2604:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2605, B2618;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2605: goto B2605;
      2618: goto B2618;
    else D.Trap('invalid continuation') end;
  B2605:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := 6+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 6+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2618:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2619, B2624, B2628, B2631, B2633, B2637, B2643, B2646, B2648, B2650, B2653, B2656, B2662;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2619: goto B2619;
      2624: goto B2624;
      2628: goto B2628;
      2631: goto B2631;
      2633: goto B2633;
      2637: goto B2637;
      2643: goto B2643;
      2646: goto B2646;
      2648: goto B2648;
      2650: goto B2650;
      2653: goto B2653;
      2656: goto B2656;
      2662: goto B2662;
    else D.Trap('invalid continuation') end;
  B2619:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2624;
    D.Enter(56,D.Frame^);
    Exit;
  B2624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2628;
    D.Enter(56,D.Frame^);
    Exit;
  B2628:
    D.ResultWord(206);
    PC := 2631;
    D.Enter(2,D.Frame^);
    Exit;
  B2631:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2633;
    D.Enter(6,D.Frame^);
    Exit;
  B2633:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2637;
    D.Enter(5,D.Frame^);
    Exit;
  B2637:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2643;
    D.Enter(5,D.Frame^);
    Exit;
  B2643:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2646;
    D.Enter(3,D.Frame^);
    Exit;
  B2646:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2648;
    D.Enter(8,D.Frame^);
    Exit;
  B2648:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2650;
    D.Enter(8,D.Frame^);
    Exit;
  B2650:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2653;
    D.Enter(7,D.Frame^);
    Exit;
  B2653:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2656;
    D.Enter(7,D.Frame^);
    Exit;
  B2656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) * (v3));
    D.ResultWord(v4);
    PC := 2662;
    D.Enter(4,D.Frame^);
    Exit;
  B2662:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2663, B2676, B2680, B2683, B2685, B2696, B2702, B2705, B2707, B2709, B2712, B2715, B2717;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2663: goto B2663;
      2676: goto B2676;
      2680: goto B2680;
      2683: goto B2683;
      2685: goto B2685;
      2696: goto B2696;
      2702: goto B2702;
      2705: goto B2705;
      2707: goto B2707;
      2709: goto B2709;
      2712: goto B2712;
      2715: goto B2715;
      2717: goto B2717;
    else D.Trap('invalid continuation') end;
  B2663:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 6+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := 6+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 2676;
    D.Enter(56,D.Frame^);
    Exit;
  B2676:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2680;
    D.Enter(56,D.Frame^);
    Exit;
  B2680:
    D.ResultWord(46);
    PC := 2683;
    D.Enter(2,D.Frame^);
    Exit;
  B2683:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2685;
    D.Enter(6,D.Frame^);
    Exit;
  B2685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    v3 := v2 and (56);
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(6);
    PC := 2696;
    D.Enter(5,D.Frame^);
    Exit;
  B2696:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2702;
    D.Enter(5,D.Frame^);
    Exit;
  B2702:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2705;
    D.Enter(3,D.Frame^);
    Exit;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2707;
    D.Enter(8,D.Frame^);
    Exit;
  B2707:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2709;
    D.Enter(8,D.Frame^);
    Exit;
  B2709:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2712;
    D.Enter(7,D.Frame^);
    Exit;
  B2712:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2715;
    D.Enter(7,D.Frame^);
    Exit;
  B2715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2717;
    D.Enter(4,D.Frame^);
    Exit;
  B2717:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2718, B2731, B2735, B2738, B2740, B2746, B2752, B2755, B2757, B2759, B2762, B2765, B2779;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2718: goto B2718;
      2731: goto B2731;
      2735: goto B2735;
      2738: goto B2738;
      2740: goto B2740;
      2746: goto B2746;
      2752: goto B2752;
      2755: goto B2755;
      2757: goto B2757;
      2759: goto B2759;
      2762: goto B2762;
      2765: goto B2765;
      2779: goto B2779;
    else D.Trap('invalid continuation') end;
  B2718:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 6+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := 6+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 2731;
    D.Enter(56,D.Frame^);
    Exit;
  B2731:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2735;
    D.Enter(56,D.Frame^);
    Exit;
  B2735:
    D.ResultWord(206);
    PC := 2738;
    D.Enter(2,D.Frame^);
    Exit;
  B2738:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2740;
    D.Enter(6,D.Frame^);
    Exit;
  B2740:
    v1 := D.Argument();
    v2 := v1 or (12);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 2746;
    D.Enter(5,D.Frame^);
    Exit;
  B2746:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2752;
    D.Enter(5,D.Frame^);
    Exit;
  B2752:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2755;
    D.Enter(3,D.Frame^);
    Exit;
  B2755:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2757;
    D.Enter(8,D.Frame^);
    Exit;
  B2757:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2759;
    D.Enter(8,D.Frame^);
    Exit;
  B2759:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2762;
    D.Enter(7,D.Frame^);
    Exit;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2765;
    D.Enter(7,D.Frame^);
    Exit;
  B2765:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),5 and 31));
    v3 := v2 and (224);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := v5 and (31);
    v7 := v3 or (v6);
    D.ResultWord(v7);
    PC := 2779;
    D.Enter(2,D.Frame^);
    Exit;
  B2779:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2780, B2793, B2797, B2800, B2802, B2813, B2819, B2822, B2824, B2826, B2829, B2832, B2834;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2780: goto B2780;
      2793: goto B2793;
      2797: goto B2797;
      2800: goto B2800;
      2802: goto B2802;
      2813: goto B2813;
      2819: goto B2819;
      2822: goto B2822;
      2824: goto B2824;
      2826: goto B2826;
      2829: goto B2829;
      2832: goto B2832;
      2834: goto B2834;
    else D.Trap('invalid continuation') end;
  B2780:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 6+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := 6+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 2793;
    D.Enter(56,D.Frame^);
    Exit;
  B2793:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2797;
    D.Enter(56,D.Frame^);
    Exit;
  B2797:
    D.ResultWord(174);
    PC := 2800;
    D.Enter(2,D.Frame^);
    Exit;
  B2800:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2802;
    D.Enter(6,D.Frame^);
    Exit;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    v3 := v2 and (56);
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(6);
    PC := 2813;
    D.Enter(5,D.Frame^);
    Exit;
  B2813:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2819;
    D.Enter(5,D.Frame^);
    Exit;
  B2819:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2822;
    D.Enter(3,D.Frame^);
    Exit;
  B2822:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2824;
    D.Enter(8,D.Frame^);
    Exit;
  B2824:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2826;
    D.Enter(8,D.Frame^);
    Exit;
  B2826:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2829;
    D.Enter(7,D.Frame^);
    Exit;
  B2829:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2832;
    D.Enter(7,D.Frame^);
    Exit;
  B2832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2834;
    D.Enter(4,D.Frame^);
    Exit;
  B2834:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2835, B2848, B2852, B2855, B2857, B2863, B2869, B2872, B2874, B2876, B2879, B2882, B2896;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2835: goto B2835;
      2848: goto B2848;
      2852: goto B2852;
      2855: goto B2855;
      2857: goto B2857;
      2863: goto B2863;
      2869: goto B2869;
      2872: goto B2872;
      2874: goto B2874;
      2876: goto B2876;
      2879: goto B2879;
      2882: goto B2882;
      2896: goto B2896;
    else D.Trap('invalid continuation') end;
  B2835:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 6+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := 6+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 2848;
    D.Enter(56,D.Frame^);
    Exit;
  B2848:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2852;
    D.Enter(56,D.Frame^);
    Exit;
  B2852:
    D.ResultWord(206);
    PC := 2855;
    D.Enter(2,D.Frame^);
    Exit;
  B2855:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2857;
    D.Enter(6,D.Frame^);
    Exit;
  B2857:
    v1 := D.Argument();
    v2 := v1 or (8);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 2863;
    D.Enter(5,D.Frame^);
    Exit;
  B2863:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 2869;
    D.Enter(5,D.Frame^);
    Exit;
  B2869:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2872;
    D.Enter(3,D.Frame^);
    Exit;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2874;
    D.Enter(8,D.Frame^);
    Exit;
  B2874:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2876;
    D.Enter(8,D.Frame^);
    Exit;
  B2876:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2879;
    D.Enter(7,D.Frame^);
    Exit;
  B2879:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2882;
    D.Enter(7,D.Frame^);
    Exit;
  B2882:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),5 and 31));
    v3 := v2 and (224);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := v5 and (31);
    v7 := v3 or (v6);
    D.ResultWord(v7);
    PC := 2896;
    D.Enter(2,D.Frame^);
    Exit;
  B2896:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B2897, B2902, B2908, B2911, B2913, B2916;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2897: goto B2897;
      2902: goto B2902;
      2908: goto B2908;
      2911: goto B2911;
      2913: goto B2913;
      2916: goto B2916;
    else D.Trap('invalid continuation') end;
  B2897:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2902;
    D.Enter(56,D.Frame^);
    Exit;
  B2902:
    D.ResultWord(127);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2908;
    D.Enter(5,D.Frame^);
    Exit;
  B2908:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2911;
    D.Enter(3,D.Frame^);
    Exit;
  B2911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2913;
    D.Enter(8,D.Frame^);
    Exit;
  B2913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2916;
    D.Enter(7,D.Frame^);
    Exit;
  B2916:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2917, B2920, B2922, B2923, B2926, B2930, B2932, B2935, B2939, B2942, B2946, B2948;
  var v1, v2: LongInt;
  begin
    case PC of
      2917: goto B2917;
      2920: goto B2920;
      2922: goto B2922;
      2923: goto B2923;
      2926: goto B2926;
      2930: goto B2930;
      2932: goto B2932;
      2935: goto B2935;
      2939: goto B2939;
      2942: goto B2942;
      2946: goto B2946;
      2948: goto B2948;
    else D.Trap('invalid continuation') end;
  B2917:
    D.SaveValues();
    D.ResultWord(14);
    PC := 2920;
    D.Enter(2,D.Frame^);
    Exit;
  B2920:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2922;
    D.Enter(6,D.Frame^);
    Exit;
  B2922:
    PC := 2923;
    D.Enter(2,D.Frame^);
    Exit;
  B2923:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2930); goto B2930 end else begin D.Step(2926); goto B2926 end;
  B2926:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(2932); goto B2932 end;
  B2930:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2932); goto B2932 end;
  B2932:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2939); goto B2939 end else begin D.Step(2935); goto B2935 end;
  B2935:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 or (2);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(2939); goto B2939 end;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2946); goto B2946 end else begin D.Step(2942); goto B2942 end;
  B2942:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 or (6);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(2946); goto B2946 end;
  B2946:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2948;
    D.Enter(2,D.Frame^);
    Exit;
  B2948:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2949, B2956, B2959, B2962, B2966, B2968, B2971, B2975, B2978, B2982, B2984;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2949: goto B2949;
      2956: goto B2956;
      2959: goto B2959;
      2962: goto B2962;
      2966: goto B2966;
      2968: goto B2968;
      2971: goto B2971;
      2975: goto B2975;
      2978: goto B2978;
      2982: goto B2982;
      2984: goto B2984;
    else D.Trap('invalid continuation') end;
  B2949:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(14);
    PC := 2956;
    D.Enter(2,D.Frame^);
    Exit;
  B2956:
    D.ResultWord(128);
    PC := 2959;
    D.Enter(2,D.Frame^);
    Exit;
  B2959:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2966); goto B2966 end else begin D.Step(2962); goto B2962 end;
  B2962:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(2968); goto B2968 end;
  B2966:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2968); goto B2968 end;
  B2968:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2975); goto B2975 end else begin D.Step(2971); goto B2971 end;
  B2971:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 or (2);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2975); goto B2975 end;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2982); goto B2982 end else begin D.Step(2978); goto B2978 end;
  B2978:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 or (6);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2982); goto B2982 end;
  B2982:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2984;
    D.Enter(2,D.Frame^);
    Exit;
  B2984:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2985, B2988, B2990, B2993, B2996, B3000, B3002, B3005, B3009, B3012, B3016, B3018;
  var v1, v2: LongInt;
  begin
    case PC of
      2985: goto B2985;
      2988: goto B2988;
      2990: goto B2990;
      2993: goto B2993;
      2996: goto B2996;
      3000: goto B3000;
      3002: goto B3002;
      3005: goto B3005;
      3009: goto B3009;
      3012: goto B3012;
      3016: goto B3016;
      3018: goto B3018;
    else D.Trap('invalid continuation') end;
  B2985:
    D.SaveValues();
    D.ResultWord(14);
    PC := 2988;
    D.Enter(2,D.Frame^);
    Exit;
  B2988:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2990;
    D.Enter(6,D.Frame^);
    Exit;
  B2990:
    v1 := D.Argument();
    v2 := v1 or (4);
    D.ResultWord(v2);
    PC := 2993;
    D.Enter(2,D.Frame^);
    Exit;
  B2993:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3000); goto B3000 end else begin D.Step(2996); goto B2996 end;
  B2996:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(3002); goto B3002 end;
  B3000:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3002); goto B3002 end;
  B3002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3009); goto B3009 end else begin D.Step(3005); goto B3005 end;
  B3005:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 or (2);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(3009); goto B3009 end;
  B3009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3016); goto B3016 end else begin D.Step(3012); goto B3012 end;
  B3012:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 or (6);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(3016); goto B3016 end;
  B3016:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3018;
    D.Enter(2,D.Frame^);
    Exit;
  B3018:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3019, B3026, B3029, B3032, B3036, B3038, B3041, B3045, B3048, B3052, B3054;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3019: goto B3019;
      3026: goto B3026;
      3029: goto B3029;
      3032: goto B3032;
      3036: goto B3036;
      3038: goto B3038;
      3041: goto B3041;
      3045: goto B3045;
      3048: goto B3048;
      3052: goto B3052;
      3054: goto B3054;
    else D.Trap('invalid continuation') end;
  B3019:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(14);
    PC := 3026;
    D.Enter(2,D.Frame^);
    Exit;
  B3026:
    D.ResultWord(132);
    PC := 3029;
    D.Enter(2,D.Frame^);
    Exit;
  B3029:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3036); goto B3036 end else begin D.Step(3032); goto B3032 end;
  B3032:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(3038); goto B3038 end;
  B3036:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(3038); goto B3038 end;
  B3038:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3045); goto B3045 end else begin D.Step(3041); goto B3041 end;
  B3041:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 or (2);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3045); goto B3045 end;
  B3045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3052); goto B3052 end else begin D.Step(3048); goto B3048 end;
  B3048:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 or (6);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3052); goto B3052 end;
  B3052:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3054;
    D.Enter(2,D.Frame^);
    Exit;
  B3054:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3055, B3058, B3060, B3063, B3066, B3070, B3072, B3075, B3079, B3082, B3086, B3088;
  var v1, v2: LongInt;
  begin
    case PC of
      3055: goto B3055;
      3058: goto B3058;
      3060: goto B3060;
      3063: goto B3063;
      3066: goto B3066;
      3070: goto B3070;
      3072: goto B3072;
      3075: goto B3075;
      3079: goto B3079;
      3082: goto B3082;
      3086: goto B3086;
      3088: goto B3088;
    else D.Trap('invalid continuation') end;
  B3055:
    D.SaveValues();
    D.ResultWord(14);
    PC := 3058;
    D.Enter(2,D.Frame^);
    Exit;
  B3058:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3060;
    D.Enter(6,D.Frame^);
    Exit;
  B3060:
    v1 := D.Argument();
    v2 := v1 or (12);
    D.ResultWord(v2);
    PC := 3063;
    D.Enter(2,D.Frame^);
    Exit;
  B3063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3070); goto B3070 end else begin D.Step(3066); goto B3066 end;
  B3066:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(3072); goto B3072 end;
  B3070:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3072); goto B3072 end;
  B3072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3079); goto B3079 end else begin D.Step(3075); goto B3075 end;
  B3075:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 or (2);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(3079); goto B3079 end;
  B3079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3086); goto B3086 end else begin D.Step(3082); goto B3082 end;
  B3082:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 or (6);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(3086); goto B3086 end;
  B3086:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3088;
    D.Enter(2,D.Frame^);
    Exit;
  B3088:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3089, B3096, B3099, B3102, B3106, B3108, B3111, B3115, B3118, B3122, B3124;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3089: goto B3089;
      3096: goto B3096;
      3099: goto B3099;
      3102: goto B3102;
      3106: goto B3106;
      3108: goto B3108;
      3111: goto B3111;
      3115: goto B3115;
      3118: goto B3118;
      3122: goto B3122;
      3124: goto B3124;
    else D.Trap('invalid continuation') end;
  B3089:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(14);
    PC := 3096;
    D.Enter(2,D.Frame^);
    Exit;
  B3096:
    D.ResultWord(140);
    PC := 3099;
    D.Enter(2,D.Frame^);
    Exit;
  B3099:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3106); goto B3106 end else begin D.Step(3102); goto B3102 end;
  B3102:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(3108); goto B3108 end;
  B3106:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(3108); goto B3108 end;
  B3108:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3115); goto B3115 end else begin D.Step(3111); goto B3111 end;
  B3111:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 or (2);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3115); goto B3115 end;
  B3115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3122); goto B3122 end else begin D.Step(3118); goto B3118 end;
  B3118:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 or (6);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3122); goto B3122 end;
  B3122:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3124;
    D.Enter(2,D.Frame^);
    Exit;
  B3124:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B3125, B3133, B3135, B3143, B3146, B3148, B3151;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3125: goto B3125;
      3133: goto B3133;
      3135: goto B3135;
      3143: goto B3143;
      3146: goto B3146;
      3148: goto B3148;
      3151: goto B3151;
    else D.Trap('invalid continuation') end;
  B3125:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3133;
    D.Enter(56,D.Frame^);
    Exit;
  B3133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3135;
    D.Enter(6,D.Frame^);
    Exit;
  B3135:
    v1 := D.Argument();
    v2 := v1 or (1916);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(11);
    PC := 3143;
    D.Enter(5,D.Frame^);
    Exit;
  B3143:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 3146;
    D.Enter(3,D.Frame^);
    Exit;
  B3146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3148;
    D.Enter(8,D.Frame^);
    Exit;
  B3148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3151;
    D.Enter(7,D.Frame^);
    Exit;
  B3151:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B3152, B3157, B3164, B3167, B3169, B3172;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3152: goto B3152;
      3157: goto B3157;
      3164: goto B3164;
      3167: goto B3167;
      3169: goto B3169;
      3172: goto B3172;
    else D.Trap('invalid continuation') end;
  B3152:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 3157;
    D.Enter(56,D.Frame^);
    Exit;
  B3157:
    D.ResultWord(639);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 3164;
    D.Enter(5,D.Frame^);
    Exit;
  B3164:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 3167;
    D.Enter(3,D.Frame^);
    Exit;
  B3167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3169;
    D.Enter(8,D.Frame^);
    Exit;
  B3169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3172;
    D.Enter(7,D.Frame^);
    Exit;
  B3172:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B3173, B3182, B3184, B3199, B3202, B3204, B3207, B3209;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3173: goto B3173;
      3182: goto B3182;
      3184: goto B3184;
      3199: goto B3199;
      3202: goto B3202;
      3204: goto B3204;
      3207: goto B3207;
      3209: goto B3209;
    else D.Trap('invalid continuation') end;
  B3173:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := 6+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 3182;
    D.Enter(56,D.Frame^);
    Exit;
  B3182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3184;
    D.Enter(6,D.Frame^);
    Exit;
  B3184:
    v1 := D.Argument();
    v2 := v1 or (76);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(RolDWord(Cardinal(v3),7 and 31));
    v5 := v4 and (1920);
    v6 := v2 or (v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(11);
    PC := 3199;
    D.Enter(5,D.Frame^);
    Exit;
  B3199:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 3202;
    D.Enter(3,D.Frame^);
    Exit;
  B3202:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3204;
    D.Enter(8,D.Frame^);
    Exit;
  B3204:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3207;
    D.Enter(7,D.Frame^);
    Exit;
  B3207:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3209;
    D.Enter(4,D.Frame^);
    Exit;
  B3209:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B3210, B3219, B3226, B3229, B3231, B3234;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3210: goto B3210;
      3219: goto B3219;
      3226: goto B3226;
      3229: goto B3229;
      3231: goto B3231;
      3234: goto B3234;
    else D.Trap('invalid continuation') end;
  B3210:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 6+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 3219;
    D.Enter(56,D.Frame^);
    Exit;
  B3219:
    D.ResultWord(1663);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 3226;
    D.Enter(5,D.Frame^);
    Exit;
  B3226:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 3229;
    D.Enter(3,D.Frame^);
    Exit;
  B3229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3231;
    D.Enter(8,D.Frame^);
    Exit;
  B3231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3234;
    D.Enter(7,D.Frame^);
    Exit;
  B3234:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B3235, B3247, B3250, B3263, B3266, B3268, B3271;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3235: goto B3235;
      3247: goto B3247;
      3250: goto B3250;
      3263: goto B3263;
      3266: goto B3266;
      3268: goto B3268;
      3271: goto B3271;
    else D.Trap('invalid continuation') end;
  B3235:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 6+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 3247;
    D.Enter(56,D.Frame^);
    Exit;
  B3247:
    D.ResultWord(30);
    PC := 3250;
    D.Enter(2,D.Frame^);
    Exit;
  B3250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),7 and 31));
    v3 := v2 and (1920);
    v4 := 11 or (v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 3263;
    D.Enter(5,D.Frame^);
    Exit;
  B3263:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 3266;
    D.Enter(3,D.Frame^);
    Exit;
  B3266:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3268;
    D.Enter(8,D.Frame^);
    Exit;
  B3268:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3271;
    D.Enter(7,D.Frame^);
    Exit;
  B3271:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B3272, B3284, B3287, B3300, B3303, B3305, B3308;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3272: goto B3272;
      3284: goto B3284;
      3287: goto B3287;
      3300: goto B3300;
      3303: goto B3303;
      3305: goto B3305;
      3308: goto B3308;
    else D.Trap('invalid continuation') end;
  B3272:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 6+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 3284;
    D.Enter(56,D.Frame^);
    Exit;
  B3284:
    D.ResultWord(30);
    PC := 3287;
    D.Enter(2,D.Frame^);
    Exit;
  B3287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),7 and 31));
    v3 := v2 and (1920);
    v4 := 15 or (v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(11);
    PC := 3300;
    D.Enter(5,D.Frame^);
    Exit;
  B3300:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 3303;
    D.Enter(3,D.Frame^);
    Exit;
  B3303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3305;
    D.Enter(8,D.Frame^);
    Exit;
  B3305:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3308;
    D.Enter(7,D.Frame^);
    Exit;
  B3308:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B3309, B3321, B3327, B3330, B3335, B3342, B3345, B3347, B3354, B3357, B3359, B3362;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3309: goto B3309;
      3321: goto B3321;
      3327: goto B3327;
      3330: goto B3330;
      3335: goto B3335;
      3342: goto B3342;
      3345: goto B3345;
      3347: goto B3347;
      3354: goto B3354;
      3357: goto B3357;
      3359: goto B3359;
      3362: goto B3362;
    else D.Trap('invalid continuation') end;
  B3309:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 6+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 3321;
    D.Enter(56,D.Frame^);
    Exit;
  B3321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3330); goto B3330 end else begin D.Step(3327); goto B3327 end;
  B3327:
    D.Trap('TRAP 72');
    Exit;
  B3330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3347); goto B3347 end else begin D.Step(3335); goto B3335 end;
  B3335:
    D.ResultWord(892);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 3342;
    D.Enter(5,D.Frame^);
    Exit;
  B3342:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 3345;
    D.Enter(3,D.Frame^);
    Exit;
  B3345:
    begin D.Step(3357); goto B3357 end;
  B3347:
    D.ResultWord(893);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 3354;
    D.Enter(5,D.Frame^);
    Exit;
  B3354:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 3357;
    D.Enter(3,D.Frame^);
    Exit;
  B3357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3359;
    D.Enter(8,D.Frame^);
    Exit;
  B3359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3362;
    D.Enter(7,D.Frame^);
    Exit;
  B3362:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B3363, B3375, B3381, B3384, B3389, B3396, B3399, B3401, B3408, B3411, B3413, B3416;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3363: goto B3363;
      3375: goto B3375;
      3381: goto B3381;
      3384: goto B3384;
      3389: goto B3389;
      3396: goto B3396;
      3399: goto B3399;
      3401: goto B3401;
      3408: goto B3408;
      3411: goto B3411;
      3413: goto B3413;
      3416: goto B3416;
    else D.Trap('invalid continuation') end;
  B3363:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 6+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 3375;
    D.Enter(56,D.Frame^);
    Exit;
  B3375:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3384); goto B3384 end else begin D.Step(3381); goto B3381 end;
  B3381:
    D.Trap('TRAP 72');
    Exit;
  B3384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3401); goto B3401 end else begin D.Step(3389); goto B3389 end;
  B3389:
    D.ResultWord(380);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 3396;
    D.Enter(5,D.Frame^);
    Exit;
  B3396:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 3399;
    D.Enter(3,D.Frame^);
    Exit;
  B3399:
    begin D.Step(3411); goto B3411 end;
  B3401:
    D.ResultWord(381);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 3408;
    D.Enter(5,D.Frame^);
    Exit;
  B3408:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 3411;
    D.Enter(3,D.Frame^);
    Exit;
  B3411:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3413;
    D.Enter(8,D.Frame^);
    Exit;
  B3413:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3416;
    D.Enter(7,D.Frame^);
    Exit;
  B3416:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3417;
  var v1: LongInt;
  begin
    case PC of
      3417: goto B3417;
    else D.Trap('invalid continuation') end;
  B3417:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    252..273: Routine1;
    275..292: Routine2;
    303..320: Routine3;
    343..493: Routine5;
    497..531: Routine6;
    533..600: Routine4;
    601..651: Routine55;
    652..742: Routine7;
    743..848: Routine8;
    849..882: Routine56;
    883..1028: Routine57;
    1029..1146: Routine59;
    1148..1321: Routine58;
    1322..1526: Routine60;
    1527..1594: Routine61;
    1595..1750: Routine62;
    1751..1805: Routine9;
    1806..1809: Routine19;
    1810..1813: Routine20;
    1814..1825: Routine10;
    1826..1863: Routine11;
    1864..1906: Routine12;
    1907..1918: Routine13;
    1919..1925: Routine14;
    1926..1932: Routine15;
    1933..1938: Routine21;
    1939..1944: Routine22;
    1945..2010: Routine23;
    2011..2072: Routine24;
    2073..2081: Routine25;
    2082..2090: Routine26;
    2091..2223: Routine35;
    2224..2356: Routine36;
    2357..2362: Routine41;
    2363..2368: Routine42;
    2369..2403: Routine43;
    2404..2438: Routine44;
    2439..2477: Routine49;
    2478..2512: Routine50;
    2513..2559: Routine17;
    2560..2604: Routine18;
    2605..2618: Routine28;
    2619..2662: Routine27;
    2663..2717: Routine37;
    2718..2779: Routine39;
    2780..2834: Routine38;
    2835..2896: Routine40;
    2897..2916: Routine51;
    2917..2948: Routine29;
    2949..2984: Routine30;
    2985..3018: Routine31;
    3019..3054: Routine32;
    3055..3088: Routine33;
    3089..3124: Routine34;
    3125..3151: Routine16;
    3152..3172: Routine52;
    3173..3209: Routine54;
    3210..3234: Routine53;
    3235..3271: Routine45;
    3272..3308: Routine46;
    3309..3362: Routine47;
    3363..3416: Routine48;
    3417..3417: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
