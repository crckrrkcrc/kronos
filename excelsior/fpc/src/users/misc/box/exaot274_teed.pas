unit ExAot274_teED;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from box/teED.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init274(var Image: TCodeModule);
procedure Run274(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init274(var Image: TCodeModule);
  const DataBytes: array[0..935] of Byte = (
    116,101,69,68,0,0,0,0,37,115,0,0,37,99,0,0,37,99,0,0,37,99,0,0,37,99,0,0,37,99,0,0,
    37,99,0,0,37,99,0,0,37,99,0,0,70,73,76,69,0,0,0,0,69,68,73,84,0,0,0,0,110,111,110,97,
    109,101,0,0,46,0,0,0,42,0,0,0,110,97,109,101,58,32,0,0,110,111,110,97,109,101,0,0,70,73,76,69,
    0,0,0,0,110,101,119,32,32,32,32,32,0,0,0,0,110,97,109,101,32,32,32,32,0,0,0,0,99,111,110,110,
    101,99,116,32,0,0,0,0,114,101,97,100,32,32,32,32,0,0,0,0,119,114,105,116,101,32,32,32,0,0,0,0,
    119,114,105,116,101,32,97,115,0,0,0,0,99,108,101,97,114,32,32,32,0,0,0,0,250,7,0,0,1,8,0,0,
    6,8,0,0,12,8,0,0,19,8,0,0,24,8,0,0,29,8,0,0,168,10,0,0,195,10,0,0,176,10,0,0,
    160,10,0,0,84,79,79,76,0,0,0,0,112,111,108,121,32,32,0,0,100,105,102,102,32,32,0,0,65,114,101,32,
    121,111,117,32,115,117,114,101,63,0,0,0,146,14,0,0,149,14,0,0,152,14,0,0,158,14,0,0,169,14,0,0,
    163,14,0,0,174,14,0,0,178,14,0,0,182,14,0,0,186,14,0,0,37,115,95,0,119,111,114,107,46,116,111,112,
    0,0,0,0,119,111,114,107,46,116,111,112,0,0,0,0,119,111,114,107,46,116,111,112,0,0,0,0,119,111,114,107,
    46,116,111,112,0,0,0,0,5,17,0,0,63,18,0,0,8,17,0,0,63,18,0,0,63,18,0,0,63,18,0,0,
    254,16,0,0,254,16,0,0,254,16,0,0,254,16,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,
    63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,
    63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,
    63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,
    63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,
    63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,
    63,18,0,0,33,17,0,0,33,17,0,0,33,17,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,
    63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,
    63,18,0,0,11,18,0,0,63,18,0,0,33,17,0,0,63,18,0,0,33,17,0,0,238,17,0,0,33,17,0,0,
    63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,63,18,0,0,11,17,0,0,
    16,17,0,0,22,17,0,0,27,17,0,0,233,18,0,0,220,14,0,0,67,15,0,0,242,13,0,0,48,14,0,0,
    255,13,0,0,192,14,0,0,88,4,0,0,192,16,0,0,212,0,0,0,225,0,0,0,238,0,0,0,3,1,0,0,
    12,1,0,0,20,1,0,0,86,1,0,0,39,1,0,0,217,1,0,0,62,2,0,0,211,7,0,0,119,4,0,0,
    188,4,0,0,204,4,0,0,21,5,0,0,111,5,0,0,179,5,0,0,226,5,0,0,20,6,0,0,151,6,0,0,
    248,6,0,0,44,8,0,0,128,9,0,0,187,8,0,0,129,14,0,0,101,10,0,0,61,11,0,0,131,10,0,0,
    196,10,0,0,20,11,0,0,98,11,0,0,40,12,0,0,134,11,0,0,179,11,0,0,80,12,0,0,149,12,0,0,
    64,13,0,0,236,12,0,0,189,12,0,0,161,13,0,0,101,13,0,0,215,13,0,0,2,16,0,0,64,18,0,0,
    2,0,0,0,50,0,0,0);

  begin with Image do begin
    Name := 'teED'; Path := Name+'.pas';
    Pool := 179; Procs := 53; Code := Procs;
    Multi := 1; Extra := 50;
    Globals := 19; SetLength(Imports,14);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 72;
    Imports[1].Target := 37;
    Imports[2].Target := 276;
    Imports[3].Target := 66;
    Imports[4].Target := 128;
    Imports[5].Target := 277;
    Imports[6].Target := 131;
    Imports[7].Target := 132;
    Imports[8].Target := 133;
    Imports[9].Target := 36;
    Imports[10].Target := 67;
    Imports[11].Target := 68;
    Imports[12].Target := 134;
    Imports[13].Target := 6;
  end end;

procedure Run274(var PC: Integer; const D: TDirectContext);
  procedure Routine9;
  label B212, B221, B223;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      212: goto B212;
      221: goto B221;
      223: goto B223;
    else D.Trap('invalid continuation') end;
  B212:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(223); goto B223 end else begin D.Step(221); goto B221 end;
  B221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B225, B234, B236;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      225: goto B225;
      234: goto B234;
      236: goto B236;
    else D.Trap('invalid continuation') end;
  B225:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(236); goto B236 end else begin D.Step(234); goto B234 end;
  B234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B238, B244, B249, B254, B257;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      238: goto B238;
      244: goto B244;
      249: goto B249;
      254: goto B254;
      257: goto B257;
    else D.Trap('invalid continuation') end;
  B238:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(257); goto B257 end end else begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(257); goto B257 end end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(257); goto B257 end end else begin D.Step(254); goto B254 end;
  B254:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B259, B267;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      259: goto B259;
      267: goto B267;
    else D.Trap('invalid continuation') end;
  B259:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 267;
    D.Invoke(D.Target(9),10);
    Exit;
  B267:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B268, B275;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      268: goto B268;
      275: goto B275;
    else D.Trap('invalid continuation') end;
  B268:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 275;
    D.Invoke(D.Target(9),10);
    Exit;
  B275:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B276, B294;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      276: goto B276;
      294: goto B294;
    else D.Trap('invalid continuation') end;
  B276:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(32) * (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(32) * (v8));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 294;
    D.Invoke(D.Target(9),11);
    Exit;
  B294:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B295;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      295: goto B295;
    else D.Trap('invalid continuation') end;
  B295:
    D.SaveValues();
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^-1)];
    if (v6<0) or (v6>9) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*5);
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Global(2)];
    v10 := D.Words[D.Check(D.Frame^-1)];
    if (v10<0) or (v10>9) then D.Trap('range');
    v11 := D.Check(Int64(v9)+Int64(v10)*5);
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+3)] := v12;
    v13 := D.Words[D.Global(2)];
    v14 := D.Words[D.Check(D.Frame^-1)];
    if (v14<0) or (v14>9) then D.Trap('range');
    v15 := D.Check(Int64(v13)+Int64(v14)*5);
    v16 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+2)] := v16;
    v17 := D.Words[D.Global(2)];
    v18 := D.Words[D.Check(D.Frame^-1)];
    if (v18<0) or (v18>9) then D.Trap('range');
    v19 := D.Check(Int64(v17)+Int64(v18)*5);
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v19)+4)] := v20;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B342, B353, B366, B379, B392, B404, B415, B428, B442, B456, B470;
  var v1, v2: LongInt;
  begin
    case PC of
      342: goto B342;
      353: goto B353;
      366: goto B366;
      379: goto B379;
      392: goto B392;
      404: goto B404;
      415: goto B415;
      428: goto B428;
      442: goto B442;
      456: goto B456;
      470: goto B470;
    else D.Trap('invalid continuation') end;
  B342:
    D.Store(0);
    v1 := -(29);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 353;
    D.Enter(16,D.Frame^);
    Exit;
  B353:
    D.Release(1);
    D.Store(1);
    v1 := -(44);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 366;
    D.Enter(16,D.Frame^);
    Exit;
  B366:
    D.Release(1);
    D.Store(8);
    v1 := -(59);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 379;
    D.Enter(16,D.Frame^);
    Exit;
  B379:
    D.Release(1);
    D.Store(9);
    v1 := -(74);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 392;
    D.Enter(16,D.Frame^);
    Exit;
  B392:
    D.Release(1);
    D.Store(4);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(16);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 404;
    D.Enter(16,D.Frame^);
    Exit;
  B404:
    D.Release(1);
    D.Store(5);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 415;
    D.Enter(16,D.Frame^);
    Exit;
  B415:
    D.Release(1);
    D.Store(3);
    v1 := -(14);
    v2 := -(14);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 428;
    D.Enter(16,D.Frame^);
    Exit;
  B428:
    D.Release(1);
    D.Store(2);
    v1 := -(29);
    v2 := -(14);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 442;
    D.Enter(16,D.Frame^);
    Exit;
  B442:
    D.Release(1);
    D.Store(6);
    v1 := -(14);
    D.ResultWord(0);
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(13);
    PC := 456;
    D.Enter(16,D.Frame^);
    Exit;
  B456:
    D.Release(1);
    D.Store(7);
    v1 := -(14);
    D.ResultWord(0);
    D.ResultWord(46);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(13);
    PC := 470;
    D.Enter(16,D.Frame^);
    Exit;
  B470:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B473, B492, B501, B522, B530, B534, B563, B573;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      473: goto B473;
      492: goto B492;
      501: goto B501;
      522: goto B522;
      530: goto B530;
      534: goto B534;
      563: goto B563;
      573: goto B573;
    else D.Trap('invalid continuation') end;
  B473:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(63);
    PC := 492;
    D.Invoke(D.Target(9),17);
    Exit;
  B492:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 501;
    D.Invoke(D.Target(5),55);
    Exit;
  B501:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 20;
    v4 := -(96);
    v5 := -(13);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(64);
    D.ResultWord(11);
    PC := 522;
    D.Invoke(D.Target(6),6);
    Exit;
  B522:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(534); goto B534 end else begin D.Step(530); goto B530 end;
  B530:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B534:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.Words[D.Check(Int64(v2)+1)] := 20;
    v5 := D.ExternalWord(D.Target(7),18);
    v6 := D.Pool()+2;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 563;
    D.Invoke(D.Target(6),10);
    Exit;
  B563:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(1);
    PC := 573;
    D.Invoke(D.Target(6),8);
    Exit;
  B573:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B574, B583, B588, B594, B600, B604, B610, B616, B620, B626, B632, B636, B647, B656, B660, B667, B671, B716, B724, B728, B737, B764, B793, B823, B852, B881, B910, B939, B968, B990, B1012, B1019, B1025, B1029, B1055, B1063, B1069, B1075, B1084, B1094, B1103, B1107, B1111;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      574: goto B574;
      583: goto B583;
      588: goto B588;
      594: goto B594;
      600: goto B600;
      604: goto B604;
      610: goto B610;
      616: goto B616;
      620: goto B620;
      626: goto B626;
      632: goto B632;
      636: goto B636;
      647: goto B647;
      656: goto B656;
      660: goto B660;
      667: goto B667;
      671: goto B671;
      716: goto B716;
      724: goto B724;
      728: goto B728;
      737: goto B737;
      764: goto B764;
      793: goto B793;
      823: goto B823;
      852: goto B852;
      881: goto B881;
      910: goto B910;
      939: goto B939;
      968: goto B968;
      990: goto B990;
      1012: goto B1012;
      1019: goto B1019;
      1025: goto B1025;
      1029: goto B1029;
      1055: goto B1055;
      1063: goto B1063;
      1069: goto B1069;
      1075: goto B1075;
      1084: goto B1084;
      1094: goto B1094;
      1103: goto B1103;
      1107: goto B1107;
      1111: goto B1111;
    else D.Trap('invalid continuation') end;
  B574:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(180);
    PC := 583;
    D.Enter(10,D.Frame^);
    Exit;
  B583:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(150);
    PC := 588;
    D.Enter(10,D.Frame^);
    Exit;
  B588:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    PC := 594;
    D.Invoke(D.Target(6),1);
    Exit;
  B594:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(604); goto B604 end else begin D.Step(600); goto B600 end;
  B600:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B604:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 610;
    D.Invoke(D.Target(2),5);
    Exit;
  B610:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(620); goto B620 end else begin D.Step(616); goto B616 end;
  B616:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B620:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 626;
    D.Invoke(D.Target(2),6);
    Exit;
  B626:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(636); goto B636 end else begin D.Step(632); goto B632 end;
  B632:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B636:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(4);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (15));
    v4 := LongInt(Int64(v3) - (4));
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 647;
    D.Enter(10,D.Frame^);
    Exit;
  B647:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (15));
    v4 := LongInt(Int64(v3) - (4));
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 656;
    D.Enter(10,D.Frame^);
    Exit;
  B656:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 660;
    D.Invoke(D.Target(2),8);
    Exit;
  B660:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Token(12,2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 667;
    D.Invoke(D.Target(2),23);
    Exit;
  B667:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 9;
    begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    if (v5<0) or (v5>9) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*5);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    if (v9<0) or (v9>9) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*5);
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    if (v13<0) or (v13>9) then D.Trap('range');
    v14 := D.Check(Int64(v12)+Int64(v13)*5);
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := D.Words[D.Global(2)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    if (v17<0) or (v17>9) then D.Trap('range');
    v18 := D.Check(Int64(v16)+Int64(v17)*5);
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := D.Words[D.Global(2)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    if (v21<0) or (v21>9) then D.Trap('range');
    v22 := D.Check(Int64(v20)+Int64(v21)*5);
    v23 := D.Words[D.Check(Int64(v22)+4)];
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v15);
    D.ResultWord(v19);
    D.ResultWord(v23);
    PC := 716;
    D.Invoke(D.Target(6),6);
    Exit;
  B716:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(728); goto B728 end else begin D.Step(724); goto B724 end;
  B724:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B728:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(671); goto B671 end else begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := D.Pool()+3;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+0)] := 6;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 764;
    D.Invoke(D.Target(6),10);
    Exit;
  B764:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := D.Pool()+4;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+0)] := 7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 793;
    D.Invoke(D.Target(6),10);
    Exit;
  B793:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 8;
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := D.Pool()+5;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+0)] := 19;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 823;
    D.Invoke(D.Target(6),10);
    Exit;
  B823:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 9;
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := D.Pool()+6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+0)] := 12;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 852;
    D.Invoke(D.Target(6),10);
    Exit;
  B852:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 4;
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := D.Pool()+7;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+0)] := 10;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 881;
    D.Invoke(D.Target(6),10);
    Exit;
  B881:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 5;
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := D.Pool()+8;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+0)] := 11;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 910;
    D.Invoke(D.Target(6),10);
    Exit;
  B910:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 3;
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := D.Pool()+9;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+0)] := 9;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 939;
    D.Invoke(D.Target(6),10);
    Exit;
  B939:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 2;
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := D.Pool()+10;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+0)] := 8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 968;
    D.Invoke(D.Target(6),10);
    Exit;
  B968:
    D.Release(3);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 6;
    v3 := D.ExternalWord(D.Target(7),18);
    v4 := D.Pool()+11;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 990;
    D.Invoke(D.Target(6),10);
    Exit;
  B990:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 7;
    v3 := D.ExternalWord(D.Target(7),18);
    v4 := D.Pool()+13;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1012;
    D.Invoke(D.Target(6),10);
    Exit;
  B1012:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1019;
    D.Invoke(D.Target(13),4);
    Exit;
  B1019:
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1029); goto B1029 end else begin D.Step(1025); goto B1025 end;
  B1025:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1029:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v7)+2)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v9)+3)] := 1;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v11)+6)] := 3;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 1055;
    D.Invoke(D.Target(2),25);
    Exit;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    PC := 1063;
    D.Invoke(D.Target(9),4);
    Exit;
  B1063:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1075); goto B1075 end else begin D.Step(1069); goto B1069 end;
  B1069:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1084;
    D.Invoke(D.Target(9),8);
    Exit;
  B1084:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Pool()+15;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(6);
    PC := 1094;
    D.Invoke(D.Target(9),16);
    Exit;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1103;
    D.Invoke(D.Target(9),9);
    Exit;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1107;
    D.Enter(17,D.Frame^);
    Exit;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1111;
    D.Invoke(D.Target(6),4);
    Exit;
  B1111:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1112, B1125, B1133, B1138, B1142;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1112: goto B1112;
      1125: goto B1125;
      1133: goto B1133;
      1138: goto B1138;
      1142: goto B1142;
    else D.Trap('invalid continuation') end;
  B1112:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1125;
    D.Enter(18,D.Frame^);
    Exit;
  B1125:
    v1 := D.ExternalWord(D.Target(8),4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ResultWord(0);
    PC := 1133;
    D.Invoke(D.Target(8),5);
    Exit;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1138;
    D.Invoke(D.Target(2),3);
    Exit;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1142;
    D.Invoke(D.Target(8),5);
    Exit;
  B1142:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1143, B1178, B1184, B1188, B1190, B1198, B1203, B1205, B1210;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1143: goto B1143;
      1178: goto B1178;
      1184: goto B1184;
      1188: goto B1188;
      1190: goto B1190;
      1198: goto B1198;
      1203: goto B1203;
      1205: goto B1205;
      1210: goto B1210;
    else D.Trap('invalid continuation') end;
  B1143:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Reserve(6);
    v2 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v6;
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v7 := D.Pool()+17;
    v8 := D.Pool()+18;
    D.ResultWord(v7);
    D.ResultWord(1);
    D.ResultWord(v8);
    D.ResultWord(1);
    D.ResultWord(3);
    PC := 1178;
    D.Invoke(D.Target(7),52);
    Exit;
  B1178:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1184;
    D.Invoke(D.Target(7),57);
    Exit;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1188;
    D.Invoke(D.Target(7),58);
    Exit;
  B1188:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1205); goto B1205 end else begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1198;
    D.Invoke(D.Target(7),60);
    Exit;
  B1198:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1203;
    D.Invoke(D.Target(7),53);
    Exit;
  B1203:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1205:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1210;
    D.Invoke(D.Target(7),53);
    Exit;
  B1210:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1212, B1224, B1227;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1212: goto B1212;
      1224: goto B1224;
      1227: goto B1227;
    else D.Trap('invalid continuation') end;
  B1212:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1224;
    D.Invoke(D.Target(9),16);
    Exit;
  B1224:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1227;
    D.Enter(17,D.Frame^);
    Exit;
  B1227:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1228, B1243, B1286, B1293, B1300;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1228: goto B1228;
      1243: goto B1243;
      1286: goto B1286;
      1293: goto B1293;
      1300: goto B1300;
    else D.Trap('invalid continuation') end;
  B1228:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(63);
    PC := 1243;
    D.Invoke(D.Target(9),17);
    Exit;
  B1243:
    v1 := D.Reserve(5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (15));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v8) + (v11));
    v13 := LongInt(Int64(v12) - (15));
    v14 := LongInt(Int64(v13) - (25));
    D.Words[D.Check(Int64(v1)+1)] := v14;
    D.Words[D.Check(Int64(v1)+2)] := 100;
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v15;
    D.Words[D.Check(Int64(v1)+3)] := 63;
    v16 := D.Pool()+19;
    v17 := -(1);
    D.ResultWord(v16);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v17);
    PC := 1286;
    D.Invoke(D.Target(7),22);
    Exit;
  B1286:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(1300); goto B1300 end else begin D.Step(1293); goto B1293 end;
  B1293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 1300;
    D.Enter(21,v3);
    Exit;
  B1300:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1301, B1343, B1348, B1349, B1354, B1360, B1369, B1375, B1376, B1383, B1390;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1301: goto B1301;
      1343: goto B1343;
      1348: goto B1348;
      1349: goto B1349;
      1354: goto B1354;
      1360: goto B1360;
      1369: goto B1369;
      1375: goto B1375;
      1376: goto B1376;
      1383: goto B1383;
      1390: goto B1390;
    else D.Trap('invalid continuation') end;
  B1301:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 63;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (15));
    v10 := D.Check(Int64(v9)+64);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v13) + (v16));
    v18 := LongInt(Int64(v17) - (15));
    v19 := LongInt(Int64(v18) - (100));
    v20 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v10);
    D.ResultWord(v19);
    D.ResultWord(70);
    D.ResultWord(100);
    PC := 1343;
    D.Enter(20,v20);
    Exit;
  B1343:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1348); goto B1348 end;
  B1348:
    D.ReturnFrame();
    Exit;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1354;
    D.Invoke(D.Target(7),46);
    Exit;
  B1354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1360;
    D.Invoke(D.Target(9),5);
    Exit;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 1369;
    D.Invoke(D.Target(9),19);
    Exit;
  B1369:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1376); goto B1376 end else begin D.Step(1375); goto B1375 end;
  B1375:
    D.ReturnFrame();
    Exit;
  B1376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 1383;
    D.Enter(21,v3);
    Exit;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1390;
    D.Invoke(D.Target(9),8);
    Exit;
  B1390:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1391, B1432, B1437, B1438, B1446, B1452, B1458;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1391: goto B1391;
      1432: goto B1432;
      1437: goto B1437;
      1438: goto B1438;
      1446: goto B1446;
      1452: goto B1452;
      1458: goto B1458;
    else D.Trap('invalid continuation') end;
  B1391:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 63;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (15));
    v9 := D.Check(Int64(v8)+64);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := LongInt(Int64(v12) + (v15));
    v17 := LongInt(Int64(v16) - (15));
    v18 := LongInt(Int64(v17) - (100));
    v19 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v9);
    D.ResultWord(v18);
    D.ResultWord(70);
    D.ResultWord(100);
    PC := 1432;
    D.Enter(20,v19);
    Exit;
  B1432:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1437); goto B1437 end;
  B1437:
    D.ReturnFrame();
    Exit;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 1446;
    D.Invoke(D.Target(9),18);
    Exit;
  B1446:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1458); goto B1458 end else begin D.Step(1452); goto B1452 end;
  B1452:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1458:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1459, B1473, B1479, B1485, B1493, B1499, B1505;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1459: goto B1459;
      1473: goto B1473;
      1479: goto B1479;
      1485: goto B1485;
      1493: goto B1493;
      1499: goto B1499;
      1505: goto B1505;
    else D.Trap('invalid continuation') end;
  B1459:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 1473;
    D.Invoke(D.Target(9),17);
    Exit;
  B1473:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1479); goto B1479 end;
  B1479:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 1493;
    D.Invoke(D.Target(9),18);
    Exit;
  B1493:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1505); goto B1505 end else begin D.Step(1499); goto B1499 end;
  B1499:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1505:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1506, B1515, B1521, B1528, B1534, B1540, B1547, B1555;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1506: goto B1506;
      1515: goto B1515;
      1521: goto B1521;
      1528: goto B1528;
      1534: goto B1534;
      1540: goto B1540;
      1547: goto B1547;
      1555: goto B1555;
    else D.Trap('invalid continuation') end;
  B1506:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 1515;
    D.Invoke(D.Target(7),46);
    Exit;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1521;
    D.Invoke(D.Target(9),5);
    Exit;
  B1521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    D.ResultWord(2147483520);
    PC := 1528;
    D.Invoke(D.Target(9),4);
    Exit;
  B1528:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1540); goto B1540 end else begin D.Step(1534); goto B1534 end;
  B1534:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1547;
    D.Invoke(D.Target(9),8);
    Exit;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+21;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 1555;
    D.Enter(21,v3);
    Exit;
  B1555:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1556, B1569, B1573, B1581, B1598, B1599, B1604, B1613, B1619, B1625, B1633, B1639, B1643, B1648, B1652, B1658, B1666, B1672, B1676, B1683, B1686;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1556: goto B1556;
      1569: goto B1569;
      1573: goto B1573;
      1581: goto B1581;
      1598: goto B1598;
      1599: goto B1599;
      1604: goto B1604;
      1613: goto B1613;
      1619: goto B1619;
      1625: goto B1625;
      1633: goto B1633;
      1639: goto B1639;
      1643: goto B1643;
      1648: goto B1648;
      1652: goto B1652;
      1658: goto B1658;
      1666: goto B1666;
      1672: goto B1672;
      1676: goto B1676;
      1683: goto B1683;
      1686: goto B1686;
    else D.Trap('invalid continuation') end;
  B1556:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := -(4);
    D.ResultWord(v3);
    PC := 1569;
    D.Invoke(D.Target(8),3);
    Exit;
  B1569:
    D.ResultWord(1);
    PC := 1573;
    D.Invoke(D.Target(8),5);
    Exit;
  B1573:
    v1 := D.ExternalWord(D.Target(14),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    PC := 1581;
    D.Invoke(D.Target(8),2);
    Exit;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(14),4);
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v1 xor (v3);
    v5 := D.ExternalWord(D.Target(14),4);
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v4 and (v6);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := Ord((Cardinal(2)<32) and Odd(Cardinal(v8) shr (2 and 31)));
    if v9=0 then begin D.Step(1599); goto B1599 end else begin D.Step(1598); goto B1598 end;
  B1598:
    D.ReturnFrame();
    Exit;
  B1599:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.ExternalWord(D.Target(8),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1613;
    D.Invoke(D.Target(2),19);
    Exit;
  B1613:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1619); goto B1619 end;
  B1619:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1625); goto B1625 end;
  B1625:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1639); goto B1639 end;
  B1639:
    D.ResultWord(0);
    PC := 1643;
    D.Invoke(D.Target(8),5);
    Exit;
  B1643:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1648;
    D.Invoke(D.Target(8),3);
    Exit;
  B1648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1652;
    D.Invoke(D.Target(7),46);
    Exit;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1658;
    D.Invoke(D.Target(9),5);
    Exit;
  B1658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1666;
    D.Invoke(D.Target(9),4);
    Exit;
  B1666:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1676); goto B1676 end else begin D.Step(1672); goto B1672 end;
  B1672:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1676:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1683;
    D.Invoke(D.Target(9),8);
    Exit;
  B1683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1686;
    D.Enter(17,D.Frame^);
    Exit;
  B1686:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1687, B1715, B1719, B1725, B1732, B1738, B1744, B1751, B1761, B1776, B1783;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1687: goto B1687;
      1715: goto B1715;
      1719: goto B1719;
      1725: goto B1725;
      1732: goto B1732;
      1738: goto B1738;
      1744: goto B1744;
      1751: goto B1751;
      1761: goto B1761;
      1776: goto B1776;
      1783: goto B1783;
    else D.Trap('invalid continuation') end;
  B1687:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(63);
    PC := 1715;
    D.Invoke(D.Target(9),17);
    Exit;
  B1715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1719;
    D.Invoke(D.Target(7),46);
    Exit;
  B1719:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1725;
    D.Invoke(D.Target(9),5);
    Exit;
  B1725:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    D.ResultWord(2147483520);
    PC := 1732;
    D.Invoke(D.Target(9),4);
    Exit;
  B1732:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1751;
    D.Invoke(D.Target(9),8);
    Exit;
  B1751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v3) - (v6));
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 1761;
    D.Invoke(D.Target(9),10);
    Exit;
  B1761:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v3) - (v6));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v8) - (v11));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v12);
    PC := 1776;
    D.Invoke(D.Target(9),11);
    Exit;
  B1776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 1783;
    D.Enter(21,v3);
    Exit;
  B1783:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1784, B1829, B1845, B1856, B1870, B1886, B1897, B1911, B1922, B1936, B1947, B1961, B1972, B1986, B1997, B2002;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1784: goto B1784;
      1829: goto B1829;
      1845: goto B1845;
      1856: goto B1856;
      1870: goto B1870;
      1886: goto B1886;
      1897: goto B1897;
      1911: goto B1911;
      1922: goto B1922;
      1936: goto B1936;
      1947: goto B1947;
      1961: goto B1961;
      1972: goto B1972;
      1986: goto B1986;
      1997: goto B1997;
      2002: goto B2002;
    else D.Trap('invalid continuation') end;
  B1784:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (15));
    D.Words[D.Check(Int64(v3)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) - (15));
    v14 := LongInt(Int64(v13) - (98));
    D.Words[D.Check(Int64(v3)+2)] := v14;
    D.Words[D.Check(Int64(v3)+3)] := 64;
    D.Words[D.Check(Int64(v3)+4)] := 100;
    v15 := D.Pool()+23;
    v16 := -(1);
    D.ResultWord(0);
    D.ResultWord(v15);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v16);
    PC := 1829;
    D.Invoke(D.Target(7),40);
    Exit;
  B1829:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Pool()+25;
    v4 := -(1);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1845;
    D.Invoke(D.Target(7),42);
    Exit;
  B1845:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(110);
    D.ResultWord(1);
    PC := 1856;
    D.Invoke(D.Target(7),44);
    Exit;
  B1856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Pool()+28;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1870;
    D.Invoke(D.Target(7),42);
    Exit;
  B1870:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Pool()+31;
    v4 := -(1);
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1886;
    D.Invoke(D.Target(7),42);
    Exit;
  B1886:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(99);
    D.ResultWord(1);
    PC := 1897;
    D.Invoke(D.Target(7),44);
    Exit;
  B1897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Pool()+34;
    v4 := -(1);
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1911;
    D.Invoke(D.Target(7),42);
    Exit;
  B1911:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(114);
    D.ResultWord(1);
    PC := 1922;
    D.Invoke(D.Target(7),44);
    Exit;
  B1922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Pool()+37;
    v4 := -(1);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1936;
    D.Invoke(D.Target(7),42);
    Exit;
  B1936:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(119);
    D.ResultWord(1);
    PC := 1947;
    D.Invoke(D.Target(7),44);
    Exit;
  B1947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Pool()+40;
    v4 := -(1);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1961;
    D.Invoke(D.Target(7),42);
    Exit;
  B1961:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(115);
    D.ResultWord(1);
    PC := 1972;
    D.Invoke(D.Target(7),44);
    Exit;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Pool()+43;
    v4 := -(1);
    D.ResultWord(6);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1986;
    D.Invoke(D.Target(7),42);
    Exit;
  B1986:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 1997;
    D.Invoke(D.Target(7),44);
    Exit;
  B1997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2002;
    D.Invoke(D.Target(7),45);
    Exit;
  B2002:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2003, B2018, B2022, B2026, B2030, B2034, B2039, B2042, B2047, B2049, B2052, B2054, B2058, B2060, B2065, B2067, B2070, B2072, B2075, B2077, B2081, B2083, B2086, B2091;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2003: goto B2003;
      2018: goto B2018;
      2022: goto B2022;
      2026: goto B2026;
      2030: goto B2030;
      2034: goto B2034;
      2039: goto B2039;
      2042: goto B2042;
      2047: goto B2047;
      2049: goto B2049;
      2052: goto B2052;
      2054: goto B2054;
      2058: goto B2058;
      2060: goto B2060;
      2065: goto B2065;
      2067: goto B2067;
      2070: goto B2070;
      2072: goto B2072;
      2075: goto B2075;
      2077: goto B2077;
      2081: goto B2081;
      2083: goto B2083;
      2086: goto B2086;
      2091: goto B2091;
    else D.Trap('invalid continuation') end;
  B2003:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+46;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2018;
    D.Enter(29,D.Frame^);
    Exit;
  B2018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2022;
    D.Invoke(D.Target(7),47);
    Exit;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2026;
    D.Invoke(D.Target(7),48);
    Exit;
  B2026:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2086); goto B2086 end else begin D.Step(2030); goto B2030 end;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2034;
    D.Invoke(D.Target(7),50);
    Exit;
  B2034:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2083); goto B2083 end else begin D.Step(2039); goto B2039 end;
  B2039:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2047;
    D.Enter(26,D.Frame^);
    Exit;
  B2047:
    begin D.Step(2018); goto B2018 end;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2052;
    D.Enter(22,D.Frame^);
    Exit;
  B2052:
    begin D.Step(2018); goto B2018 end;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2058;
    D.Enter(27,D.Frame^);
    Exit;
  B2058:
    begin D.Step(2018); goto B2018 end;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2065;
    D.Enter(23,D.Frame^);
    Exit;
  B2065:
    begin D.Step(2018); goto B2018 end;
  B2067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2070;
    D.Enter(25,D.Frame^);
    Exit;
  B2070:
    begin D.Step(2018); goto B2018 end;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2075;
    D.Enter(24,D.Frame^);
    Exit;
  B2075:
    begin D.Step(2018); goto B2018 end;
  B2077:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2081;
    D.Enter(28,D.Frame^);
    Exit;
  B2081:
    begin D.Step(2018); goto B2018 end;
  B2083:
    v1 := D.Argument();
    begin D.Step(2018); goto B2018 end;
  B2086:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2091;
    D.Invoke(D.Target(7),41);
    Exit;
  B2091:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2092, B2104, B2151, B2168, B2176, B2219, B2232, B2234;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      2092: goto B2092;
      2104: goto B2104;
      2151: goto B2151;
      2168: goto B2168;
      2176: goto B2176;
      2219: goto B2219;
      2232: goto B2232;
      2234: goto B2234;
    else D.Trap('invalid continuation') end;
  B2092:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2104;
    D.Invoke(D.Target(2),27);
    Exit;
  B2104:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(Int64(v3)+25);
    D.ForwardWords(v1,v4,10);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 2;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+2)] := 1;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+1)] := 1;
    v8 := D.ExternalWord(D.Target(8),6);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v8) - (v11));
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.ExternalWord(D.Target(8),7);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v13) - (v16));
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    D.Store(v19);
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := D.Words[D.Check(Int64(v23)+2)];
    v25 := LongInt(Int64(v24) - (1));
    v26 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v20);
    D.ResultWord(0);
    D.ResultWord(v21);
    D.ResultWord(v25);
    D.ResultWord(v26);
    PC := 2151;
    D.Invoke(D.Target(2),34);
    Exit;
  B2151:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) - (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 2168;
    D.Invoke(D.Target(2),34);
    Exit;
  B2168:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(2234); goto B2234 end else begin D.Step(2176); goto B2176 end;
  B2176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v2) * (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v6) - (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(Int64(v12)+23)];
    v14 := LongInt(Int64(v10) + (v13));
    D.Words[D.Check(D.Frame^+8)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    v20 := LongInt(Int64(v16) * (v19));
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(Int64(v20) - (v23));
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(Int64(v25)+1)];
    v27 := D.Words[D.Check(Int64(v26)+24)];
    v28 := LongInt(Int64(v24) + (v27));
    D.Words[D.Check(D.Frame^+9)] := v28;
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := D.Words[D.Check(Int64(v29)+1)];
    D.Store(v30);
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := D.Words[D.Check(D.Frame^+8)];
    v33 := D.Words[D.Check(D.Frame^+9)];
    v34 := D.Words[D.Check(D.Frame^+8)];
    v35 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v31);
    D.ResultWord(v32);
    D.ResultWord(v33);
    D.ResultWord(v34);
    D.ResultWord(v35);
    PC := 2219;
    D.Invoke(D.Target(2),34);
    Exit;
  B2219:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2232;
    D.Invoke(D.Target(2),34);
    Exit;
  B2232:
    D.Release(1);
    begin D.Step(2234); goto B2234 end;
  B2234:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2235, B2253, B2278, B2285, B2299, B2326, B2337, B2348, B2373, B2379, B2393, B2420, B2431;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2235: goto B2235;
      2253: goto B2253;
      2278: goto B2278;
      2285: goto B2285;
      2299: goto B2299;
      2326: goto B2326;
      2337: goto B2337;
      2348: goto B2348;
      2373: goto B2373;
      2379: goto B2379;
      2393: goto B2393;
      2420: goto B2420;
      2431: goto B2431;
    else D.Trap('invalid continuation') end;
  B2235:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) - (20));
    v11 := Ord(v6 < v10);
    if v11=0 then begin D.Step(2285); goto B2285 end else begin D.Step(2253); goto B2253 end;
  B2253:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v4) - (v7));
    v9 := Abs(v8);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := SarLongInt(v12,2 and 31);
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v9,v13,kdQuot);
    v15 := LongInt(Int64(v14) + (1));
    v16 := LongInt(Cardinal(v15) shl (5 and 31));
    v17 := -(v16);
    D.ResultWord(v2);
    D.ResultWord(v17);
    D.ResultWord(0);
    PC := 2278;
    D.Invoke(D.Target(9),11);
    Exit;
  B2278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(2337); goto B2337 end;
  B2285:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Check(Int64(v9)+20);
    v11 := Ord(v2 > v10);
    if v11=0 then begin D.Step(2337); goto B2337 end else begin D.Step(2299); goto B2299 end;
  B2299:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v4) - (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v8) - (v11));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := SarLongInt(v15,2 and 31);
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v12,v16,kdQuot);
    v18 := LongInt(Int64(v17) + (1));
    v19 := LongInt(Cardinal(v18) shl (5 and 31));
    D.ResultWord(v2);
    D.ResultWord(v19);
    D.ResultWord(0);
    PC := 2326;
    D.Invoke(D.Target(9),11);
    Exit;
  B2326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v4) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v9;
    begin D.Step(2337); goto B2337 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (20));
    v7 := Ord(v2 < v6);
    if v7=0 then begin D.Step(2379); goto B2379 end else begin D.Step(2348); goto B2348 end;
  B2348:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v4) - (v7));
    v9 := Abs(v8);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := SarLongInt(v12,2 and 31);
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v9,v13,kdQuot);
    v15 := LongInt(Int64(v14) + (1));
    v16 := LongInt(Cardinal(v15) shl (5 and 31));
    v17 := -(v16);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v17);
    PC := 2373;
    D.Invoke(D.Target(9),11);
    Exit;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B2379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Check(Int64(v9)+20);
    v11 := Ord(v2 > v10);
    if v11=0 then begin D.Step(2431); goto B2431 end else begin D.Step(2393); goto B2393 end;
  B2393:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v4) - (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v8) - (v11));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := SarLongInt(v15,2 and 31);
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v12,v16,kdQuot);
    v18 := LongInt(Int64(v17) + (1));
    v19 := LongInt(Cardinal(v18) shl (5 and 31));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v19);
    PC := 2420;
    D.Invoke(D.Target(9),11);
    Exit;
  B2420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v4) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v9;
    begin D.Step(2431); goto B2431 end;
  B2431:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2432, B2450, B2463, B2466, B2470, B2484, B2511, B2521, B2536, B2552, B2558, B2569, B2579, B2594, B2610, B2616, B2623, B2627, B2632, B2634, B2637, B2646, B2647, B2653, B2659;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2432: goto B2432;
      2450: goto B2450;
      2463: goto B2463;
      2466: goto B2466;
      2470: goto B2470;
      2484: goto B2484;
      2511: goto B2511;
      2521: goto B2521;
      2536: goto B2536;
      2552: goto B2552;
      2558: goto B2558;
      2569: goto B2569;
      2579: goto B2579;
      2594: goto B2594;
      2610: goto B2610;
      2616: goto B2616;
      2623: goto B2623;
      2627: goto B2627;
      2632: goto B2632;
      2634: goto B2634;
      2637: goto B2637;
      2646: goto B2646;
      2647: goto B2647;
      2653: goto B2653;
      2659: goto B2659;
    else D.Trap('invalid continuation') end;
  B2432:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.ExternalWord(D.Target(8),6);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.ExternalWord(D.Target(8),7);
    D.Words[D.Check(D.Frame^+11)] := v5;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(2450); goto B2450 end;
  B2450:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.ExternalWord(D.Target(8),7);
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 2463;
    D.Invoke(D.Target(8),4);
    Exit;
  B2463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2466;
    D.Enter(30,D.Frame^);
    Exit;
  B2466:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(2470); goto B2470 end;
  B2470:
    v1 := D.ExternalWord(D.Target(14),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+9);
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2484;
    D.Invoke(D.Target(14),1);
    Exit;
  B2484:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+11)] := v12;
    v13 := D.ExternalWord(D.Target(8),6);
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := Ord(v15 < v18);
    if v19=0 then begin D.Step(2521); goto B2521 end else begin D.Step(2511); goto B2511 end;
  B2511:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(8),6);
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+12)] := v5;
    begin D.Step(2558); goto B2558 end;
  B2521:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v6) + (v9));
    v11 := Ord(v3 >= v10);
    if v11=0 then begin D.Step(2552); goto B2552 end else begin D.Step(2536); goto B2536 end;
  B2536:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.ExternalWord(D.Target(8),6);
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+12)] := v10;
    begin D.Step(2558); goto B2558 end;
  B2552:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(2558); goto B2558 end;
  B2558:
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(2579); goto B2579 end else begin D.Step(2569); goto B2569 end;
  B2569:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.ExternalWord(D.Target(8),7);
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+13)] := v5;
    begin D.Step(2616); goto B2616 end;
  B2579:
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v6) + (v9));
    v11 := Ord(v3 >= v10);
    if v11=0 then begin D.Step(2610); goto B2610 end else begin D.Step(2594); goto B2594 end;
  B2594:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.ExternalWord(D.Target(8),7);
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+13)] := v10;
    begin D.Step(2616); goto B2616 end;
  B2610:
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(2616); goto B2616 end;
  B2616:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 xor (v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    PC := 2623;
    D.Invoke(D.Target(14),2);
    Exit;
  B2623:
    v1 := D.Argument();
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2632); goto B2632 end end else begin D.Step(2627); goto B2627 end;
  B2627:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and (v2);
    v4 := v3 and (5);
    D.ResultWord(v4);
    begin D.Step(2632); goto B2632 end;
  B2632:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2470); goto B2470 end else begin D.Step(2634); goto B2634 end;
  B2634:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2637;
    D.Enter(30,D.Frame^);
    Exit;
  B2637:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v2 and (v3);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(2647); goto B2647 end else begin D.Step(2646); goto B2646 end;
  B2646:
    D.ReturnFrame();
    Exit;
  B2647:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(2450); goto B2450 end else begin D.Step(2653); goto B2653 end;
  B2653:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2659;
    D.Enter(32,D.Frame^);
    Exit;
  B2659:
    begin D.Step(2450); goto B2450 end;
  end;
  procedure Routine34;
  label B2661;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2661: goto B2661;
    else D.Trap('invalid continuation') end;
  B2661:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.ExternalWord(D.Target(8),6);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+23)];
    v11 := LongInt(Int64(v8) - (v10));
    D.Words[D.Check(Int64(v4)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.ExternalWord(D.Target(8),7);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v13) - (v15));
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+24)];
    v19 := LongInt(Int64(v16) - (v18));
    D.Words[D.Check(Int64(v12)+0)] := v19;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2691, B2716, B2719, B2720, B2728, B2736, B2751, B2755;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2691: goto B2691;
      2716: goto B2716;
      2719: goto B2719;
      2720: goto B2720;
      2728: goto B2728;
      2736: goto B2736;
      2751: goto B2751;
      2755: goto B2755;
    else D.Trap('invalid continuation') end;
  B2691:
    D.SaveValues();
    v1 := D.Pool()+53;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v2)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    D.Words[D.Check(Int64(v8)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := Ord((v14>=0) and (v14<=3));
    D.ResultWord(v14);
    if v15=0 then begin D.Step(2751); goto B2751 end else begin D.Step(2716); goto B2716 end;
  B2716:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2719:
    D.ReturnFrame();
    Exit;
  B2720:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B2728:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B2736:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B2751:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2755:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2756, B2763, B2769, B2790, B2805, B2807, B2814, B2818, B2825, B2826, B2835;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2756: goto B2756;
      2763: goto B2763;
      2769: goto B2769;
      2790: goto B2790;
      2805: goto B2805;
      2807: goto B2807;
      2814: goto B2814;
      2818: goto B2818;
      2825: goto B2825;
      2826: goto B2826;
      2835: goto B2835;
    else D.Trap('invalid continuation') end;
  B2756:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 9;
    begin D.Step(2763); goto B2763 end;
  B2763:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(2826); goto B2826 end else begin D.Step(2769); goto B2769 end;
  B2769:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Check(D.Frame^+6);
    v7 := D.Check(D.Frame^+7);
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 2790;
    D.Enter(36,v12);
    Exit;
  B2790:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.ExternalWord(D.Target(8),7);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 2805;
    D.Enter(11,D.Frame^);
    Exit;
  B2805:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2826); goto B2826 end else begin D.Step(2807); goto B2807 end;
  B2807:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2814;
    D.Invoke(D.Target(6),8);
    Exit;
  B2814:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2818;
    D.Enter(33,D.Frame^);
    Exit;
  B2818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2825;
    D.Invoke(D.Target(6),8);
    Exit;
  B2825:
    D.ReturnFrame();
    Exit;
  B2826:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2763); goto B2763 end else begin D.Step(2835); goto B2835 end;
  B2835:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2836, B2876;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      2836: goto B2836;
      2876: goto B2876;
    else D.Trap('invalid continuation') end;
  B2836:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(8),6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(Int64(v8)+23)];
    v10 := LongInt(Int64(v6) - (v9));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.ExternalWord(D.Target(8),7);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v11) - (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(Int64(v17)+24)];
    v19 := LongInt(Int64(v15) - (v18));
    D.Words[D.Check(D.Frame^+6)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := D.Words[D.Check(Int64(v23)+21)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(Int64(v25)+1)];
    v27 := D.Words[D.Check(Int64(v26)+22)];
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v24);
    D.ResultWord(v27);
    PC := 2876;
    D.Enter(11,D.Frame^);
    Exit;
  B2876:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2877, B2882, B2887, B2893, B2895, B2896, B2902, B2903, B2909, B2912;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2877: goto B2877;
      2882: goto B2882;
      2887: goto B2887;
      2893: goto B2893;
      2895: goto B2895;
      2896: goto B2896;
      2902: goto B2902;
      2903: goto B2903;
      2909: goto B2909;
      2912: goto B2912;
    else D.Trap('invalid continuation') end;
  B2877:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(2882); goto B2882 end;
  B2882:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2887;
    D.Enter(31,D.Frame^);
    Exit;
  B2887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 2893;
    D.Enter(38,D.Frame^);
    Exit;
  B2893:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2896); goto B2896 end else begin D.Step(2895); goto B2895 end;
  B2895:
    D.ReturnFrame();
    Exit;
  B2896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(2903); goto B2903 end else begin D.Step(2902); goto B2902 end;
  B2902:
    D.ReturnFrame();
    Exit;
  B2903:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(2882); goto B2882 end else begin D.Step(2909); goto B2909 end;
  B2909:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2912;
    D.Enter(37,D.Frame^);
    Exit;
  B2912:
    begin D.Step(2882); goto B2882 end;
  end;
  procedure Routine39;
  label B2914;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      2914: goto B2914;
    else D.Trap('invalid continuation') end;
  B2914:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := SarLongInt(v8,1 and 31);
    v10 := LongInt(Int64(v5) + (v9));
    v11 := LongInt(Int64(v4) + (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v11,v14,kdDiv);
    D.Words[D.Check(Int64(v1)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := SarLongInt(v23,1 and 31);
    v25 := LongInt(Int64(v20) + (v24));
    v26 := LongInt(Int64(v19) + (v25));
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := D.Words[D.Check(Int64(v27)+2)];
    v29 := D.Words[D.Check(Int64(v28)+2)];
    if v29=0 then D.Trap('division by zero');
    v30 := KronosDivide(v26,v29,kdDiv);
    D.Words[D.Check(Int64(v16)+0)] := v30;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2950, B2957, B2965, B2981, B2994;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2950: goto B2950;
      2957: goto B2957;
      2965: goto B2965;
      2981: goto B2981;
      2994: goto B2994;
    else D.Trap('invalid continuation') end;
  B2950:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2965); goto B2965 end else begin D.Step(2957); goto B2957 end;
  B2957:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := v3 and not (4);
    D.Words[D.Check(Int64(v2)+6)] := v4;
    D.ReturnFrame();
    Exit;
  B2965:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := v3 or (4);
    D.Words[D.Check(Int64(v2)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Check(D.Frame^+4);
    v9 := D.Check(D.Frame^+5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2981;
    D.Enter(34,D.Frame^);
    Exit;
  B2981:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2994;
    D.Enter(39,D.Frame^);
    Exit;
  B2994:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2995, B3006, B3013, B3023, B3031, B3048, B3052, B3060, B3077, B3081, B3090, B3103;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2995: goto B2995;
      3006: goto B3006;
      3013: goto B3013;
      3023: goto B3023;
      3031: goto B3031;
      3048: goto B3048;
      3052: goto B3052;
      3060: goto B3060;
      3077: goto B3077;
      3081: goto B3081;
      3090: goto B3090;
      3103: goto B3103;
    else D.Trap('invalid continuation') end;
  B2995:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(D.Frame^+4);
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3006;
    D.Enter(34,D.Frame^);
    Exit;
  B3006:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := v3 and (4);
    if v4=0 then begin D.Step(3090); goto B3090 end else begin D.Step(3013); goto B3013 end;
  B3013:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Check(D.Frame^+4);
    v4 := D.Check(D.Frame^+5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3023;
    D.Enter(39,D.Frame^);
    Exit;
  B3023:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 3031;
    D.Enter(9,D.Frame^);
    Exit;
  B3031:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v6) - (v9));
    v11 := Abs(v10);
    D.Words[D.Check(Int64(v5)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := Ord(v14=0);
    if v15=0 then begin D.Step(3052); goto B3052 end else begin D.Step(3048); goto B3048 end;
  B3048:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    begin D.Step(3052); goto B3052 end;
  B3052:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 3060;
    D.Enter(9,D.Frame^);
    Exit;
  B3060:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v6) - (v9));
    v11 := Abs(v10);
    D.Words[D.Check(Int64(v5)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := Ord(v14=0);
    if v15=0 then begin D.Step(3081); goto B3081 end else begin D.Step(3077); goto B3077 end;
  B3077:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(Int64(v2)+3)] := 1;
    begin D.Step(3081); goto B3081 end;
  B3081:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := v3 xor (4);
    D.Words[D.Check(Int64(v2)+6)] := v4;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3090:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3103;
    D.Enter(39,D.Frame^);
    Exit;
  B3103:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := v3 xor (4);
    D.Words[D.Check(Int64(v2)+6)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3112, B3115, B3121, B3126, B3133, B3135, B3141, B3146, B3148, B3150;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3112: goto B3112;
      3115: goto B3115;
      3121: goto B3121;
      3126: goto B3126;
      3133: goto B3133;
      3135: goto B3135;
      3141: goto B3141;
      3146: goto B3146;
      3148: goto B3148;
      3150: goto B3150;
    else D.Trap('invalid continuation') end;
  B3112:
    D.SaveValues();
    PC := 3115;
    D.Enter(41,D.Frame^);
    Exit;
  B3115:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3121;
    D.Enter(35,D.Frame^);
    Exit;
  B3121:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(3141); goto B3141 end else begin D.Step(3126); goto B3126 end;
  B3126:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := v2 and (4);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3135); goto B3135 end else begin D.Step(3133); goto B3133 end;
  B3133:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3135:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := v2 and not (4);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    begin D.Step(3141); goto B3141 end;
  B3141:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(3115); goto B3115 end else begin D.Step(3146); goto B3146 end;
  B3146:
    PC := 3148;
    D.Enter(42,D.Frame^);
    Exit;
  B3148:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3115); goto B3115 end else begin D.Step(3150); goto B3150 end;
  B3150:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B3152, B3159, B3162, B3170, B3188, B3193, B3204, B3212, B3216;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3152: goto B3152;
      3159: goto B3159;
      3162: goto B3162;
      3170: goto B3170;
      3188: goto B3188;
      3193: goto B3193;
      3204: goto B3204;
      3212: goto B3212;
      3216: goto B3216;
    else D.Trap('invalid continuation') end;
  B3152:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(1);
    PC := 3159;
    D.Invoke(D.Target(8),5);
    Exit;
  B3159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(3162); goto B3162 end;
  B3162:
    v1 := D.ExternalWord(D.Target(14),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 3170;
    D.Invoke(D.Target(8),2);
    Exit;
  B3170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(14),4);
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v1 xor (v3);
    v5 := D.ExternalWord(D.Target(14),4);
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v4 and (v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord((Cardinal(2)<32) and Odd(Cardinal(v8) shr (2 and 31)));
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(3212); goto B3212 end else begin D.Step(3188); goto B3188 end;
  B3188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(3162); goto B3162 end else begin D.Step(3193); goto B3193 end;
  B3193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(8),6);
    v3 := D.ExternalWord(D.Target(8),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3204;
    D.Invoke(D.Target(2),19);
    Exit;
  B3204:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(3162); goto B3162 end else begin D.Step(3212); goto B3212 end;
  B3212:
    D.ResultWord(0);
    PC := 3216;
    D.Invoke(D.Target(8),5);
    Exit;
  B3216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B3221, B3227, B3235, B3238, B3239, B3247, B3253, B3259;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3221: goto B3221;
      3227: goto B3227;
      3235: goto B3235;
      3238: goto B3238;
      3239: goto B3239;
      3247: goto B3247;
      3253: goto B3253;
      3259: goto B3259;
    else D.Trap('invalid continuation') end;
  B3221:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3227); goto B3227 end;
  B3227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(895);
    PC := 3235;
    D.Enter(40,D.Frame^);
    Exit;
  B3235:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3239); goto B3239 end else begin D.Step(3238); goto B3238 end;
  B3238:
    D.ReturnFrame();
    Exit;
  B3239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3247;
    D.Invoke(D.Target(9),29);
    Exit;
  B3247:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3227); goto B3227 end else begin D.Step(3253); goto B3253 end;
  B3253:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3259:
    begin D.Step(3227); goto B3227 end;
  end;
  procedure Routine47;
  label B3261, B3276, B3283, B3296, B3307;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3261: goto B3261;
      3276: goto B3276;
      3283: goto B3283;
      3296: goto B3296;
      3307: goto B3307;
    else D.Trap('invalid continuation') end;
  B3261:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := Ord(v6 = v10);
    if v11=0 then begin D.Step(3283); goto B3283 end else begin D.Step(3276); goto B3276 end;
  B3276:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (6<0) or (6>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,6)] := Byte(42);
    begin D.Step(3283); goto B3283 end;
  B3283:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 3296;
    D.Invoke(D.Target(7),42);
    Exit;
  B3296:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 3307;
    D.Invoke(D.Target(7),44);
    Exit;
  B3307:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B3308, B3354, B3362, B3368, B3377, B3386, B3391;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3308: goto B3308;
      3354: goto B3354;
      3362: goto B3362;
      3368: goto B3368;
      3377: goto B3377;
      3386: goto B3386;
      3391: goto B3391;
    else D.Trap('invalid continuation') end;
  B3308:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v3)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) - (59));
    v14 := LongInt(Int64(v13) - (50));
    D.Words[D.Check(Int64(v3)+2)] := v14;
    D.Words[D.Check(Int64(v3)+3)] := 64;
    D.Words[D.Check(Int64(v3)+4)] := 50;
    v15 := D.Pool()+57;
    v16 := -(1);
    D.ResultWord(0);
    D.ResultWord(v15);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v16);
    PC := 3354;
    D.Invoke(D.Target(7),40);
    Exit;
  B3354:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3368); goto B3368 end else begin D.Step(3362); goto B3362 end;
  B3362:
    v1 := D.ExternalWord(D.Target(7),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3368:
    v1 := D.Pool()+59;
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(112);
    PC := 3377;
    D.Enter(47,D.Frame^);
    Exit;
  B3377:
    v1 := D.Pool()+61;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(100);
    PC := 3386;
    D.Enter(47,D.Frame^);
    Exit;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3391;
    D.Invoke(D.Target(7),45);
    Exit;
  B3391:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B3392, B3403, B3407, B3411, B3413, B3419, B3423, B3428;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3392: goto B3392;
      3403: goto B3403;
      3407: goto B3407;
      3411: goto B3411;
      3413: goto B3413;
      3419: goto B3419;
      3423: goto B3423;
      3428: goto B3428;
    else D.Trap('invalid continuation') end;
  B3392:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3403;
    D.Enter(46,D.Frame^);
    Exit;
  B3403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3407;
    D.Invoke(D.Target(7),47);
    Exit;
  B3407:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3411;
    D.Invoke(D.Target(7),48);
    Exit;
  B3411:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3423); goto B3423 end else begin D.Step(3413); goto B3413 end;
  B3413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 3419;
    D.Invoke(D.Target(7),50);
    Exit;
  B3419:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+3)] := v3;
    begin D.Step(3423); goto B3423 end;
  B3423:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3428;
    D.Invoke(D.Target(7),41);
    Exit;
  B3428:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B3429, B3440, B3444, B3447, B3452, B3462, B3469, B3477, B3479, B3484;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3429: goto B3429;
      3440: goto B3440;
      3444: goto B3444;
      3447: goto B3447;
      3452: goto B3452;
      3462: goto B3462;
      3469: goto B3469;
      3477: goto B3477;
      3479: goto B3479;
      3484: goto B3484;
    else D.Trap('invalid continuation') end;
  B3429:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(4);
    D.ResultWord(v3);
    PC := 3440;
    D.Invoke(D.Target(8),3);
    Exit;
  B3440:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 3444;
    D.Enter(43,D.Frame^);
    Exit;
  B3444:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3452); goto B3452 end else begin D.Step(3447); goto B3447 end;
  B3447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(3479); goto B3479 end;
  B3452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(3440); goto B3440 end else begin D.Step(3462); goto B3462 end;
  B3462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(3440); goto B3440 end else begin D.Step(3469); goto B3469 end;
  B3469:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 3477;
    D.Invoke(D.Target(9),6);
    Exit;
  B3477:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3440); goto B3440 end else begin D.Step(3479); goto B3479 end;
  B3479:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 3484;
    D.Invoke(D.Target(8),3);
    Exit;
  B3484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B3489, B3505, B3510, B3513, B3518, B3519, B3527, B3531, B3537, B3542;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3489: goto B3489;
      3505: goto B3505;
      3510: goto B3510;
      3513: goto B3513;
      3518: goto B3518;
      3519: goto B3519;
      3527: goto B3527;
      3531: goto B3531;
      3537: goto B3537;
      3542: goto B3542;
    else D.Trap('invalid continuation') end;
  B3489:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.ExternalWord(D.Target(8),6);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.ExternalWord(D.Target(8),7);
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(3505); goto B3505 end;
  B3505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3510;
    D.Enter(49,D.Frame^);
    Exit;
  B3510:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3519); goto B3519 end else begin D.Step(3513); goto B3513 end;
  B3513:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3518;
    D.Invoke(D.Target(8),4);
    Exit;
  B3518:
    D.ReturnFrame();
    Exit;
  B3519:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(319);
    PC := 3527;
    D.Enter(40,D.Frame^);
    Exit;
  B3527:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3505); goto B3505 end else begin D.Step(3531); goto B3531 end;
  B3531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3537;
    D.Invoke(D.Target(9),12);
    Exit;
  B3537:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3542;
    D.Invoke(D.Target(8),4);
    Exit;
  B3542:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B3543, B3552, B3555, B3566, B3569;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3543: goto B3543;
      3552: goto B3552;
      3555: goto B3555;
      3566: goto B3566;
      3569: goto B3569;
    else D.Trap('invalid continuation') end;
  B3543:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3555); goto B3555 end else begin D.Step(3552); goto B3552 end;
  B3552:
    D.Trap('TRAP 72');
    Exit;
  B3555:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 <> 1);
    if v7=0 then begin D.Step(3569); goto B3569 end else begin D.Step(3566); goto B3566 end;
  B3566:
    D.Trap('TRAP 72');
    Exit;
  B3569:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B3570, B3582;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3570: goto B3570;
      3582: goto B3582;
    else D.Trap('invalid continuation') end;
  B3570:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),9);
    v3 := D.ExternalWord(D.Target(6),10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3582;
    D.Invoke(D.Target(2),5);
    Exit;
  B3582:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B3583, B3594, B3609, B3613, B3619, B3625, B3631;
  var v1, v2: LongInt;
  begin
    case PC of
      3583: goto B3583;
      3594: goto B3594;
      3609: goto B3609;
      3613: goto B3613;
      3619: goto B3619;
      3625: goto B3625;
      3631: goto B3631;
    else D.Trap('invalid continuation') end;
  B3583:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    v2 := D.ExternalWord(D.Target(6),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3594;
    D.Enter(50,D.Frame^);
    Exit;
  B3594:
    D.Store(100);
    v1 := D.Pool()+63;
    v2 := -(1);
    D.ResultWord(100);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3609;
    D.Invoke(D.Target(12),1);
    Exit;
  B3609:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3631); goto B3631 end else begin D.Step(3613); goto B3613 end;
  B3613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 3619;
    D.Invoke(D.Target(9),5);
    Exit;
  B3619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 3625;
    D.Invoke(D.Target(2),2);
    Exit;
  B3625:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 3631;
    D.Invoke(D.Target(13),5);
    Exit;
  B3631:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B3632, B3643, B3654, B3666, B3674, B3689, B3698, B3703, B3712;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3632: goto B3632;
      3643: goto B3643;
      3654: goto B3654;
      3666: goto B3666;
      3674: goto B3674;
      3689: goto B3689;
      3698: goto B3698;
      3703: goto B3703;
      3712: goto B3712;
    else D.Trap('invalid continuation') end;
  B3632:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Check(D.Frame^+8);
    v2 := D.ExternalWord(D.Target(6),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3643;
    D.Enter(50,D.Frame^);
    Exit;
  B3643:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.ExternalWord(D.Target(6),12);
    D.ResultWord(v4);
    D.ResultWord(180);
    PC := 3654;
    D.Enter(10,D.Frame^);
    Exit;
  B3654:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.ExternalWord(D.Target(6),13);
    D.ResultWord(v5);
    D.ResultWord(150);
    PC := 3666;
    D.Enter(10,D.Frame^);
    Exit;
  B3666:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3674;
    D.Invoke(D.Target(2),6);
    Exit;
  B3674:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+22)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(3698); goto B3698 end else begin D.Step(3689); goto B3689 end;
  B3689:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3698;
    D.Invoke(D.Target(9),15);
    Exit;
  B3698:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3712); goto B3712 end else begin D.Step(3703); goto B3703 end;
  B3703:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3712;
    D.Invoke(D.Target(9),15);
    Exit;
  B3712:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3713, B3727, B3730, B3732, B3733, B3735, B3736, B3741, B3742, B3746, B3747, B3752, B3753, B3757, B3758, B3761, B3762, B3765, B3766, B3769, B3770, B3773, B3774;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3713: goto B3713;
      3727: goto B3727;
      3730: goto B3730;
      3732: goto B3732;
      3733: goto B3733;
      3735: goto B3735;
      3736: goto B3736;
      3741: goto B3741;
      3742: goto B3742;
      3746: goto B3746;
      3747: goto B3747;
      3752: goto B3752;
      3753: goto B3753;
      3757: goto B3757;
      3758: goto B3758;
      3761: goto B3761;
      3762: goto B3762;
      3765: goto B3765;
      3766: goto B3766;
      3769: goto B3769;
      3770: goto B3770;
      3773: goto B3773;
      3774: goto B3774;
    else D.Trap('invalid continuation') end;
  B3713:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+67;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((v4>=0) and (v4<=9));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(3774); goto B3774 end else begin D.Step(3727); goto B3727 end;
  B3727:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3730:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3732;
    D.Enter(12,D.Frame^);
    Exit;
  B3732:
    D.ReturnFrame();
    Exit;
  B3733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3735;
    D.Enter(13,D.Frame^);
    Exit;
  B3735:
    D.ReturnFrame();
    Exit;
  B3736:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3741;
    D.Enter(14,D.Frame^);
    Exit;
  B3741:
    D.ReturnFrame();
    Exit;
  B3742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3746;
    D.Enter(14,D.Frame^);
    Exit;
  B3746:
    D.ReturnFrame();
    Exit;
  B3747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 3752;
    D.Enter(14,D.Frame^);
    Exit;
  B3752:
    D.ReturnFrame();
    Exit;
  B3753:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3757;
    D.Enter(14,D.Frame^);
    Exit;
  B3757:
    D.ReturnFrame();
    Exit;
  B3758:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3761;
    D.Enter(19,D.Frame^);
    Exit;
  B3761:
    D.ReturnFrame();
    Exit;
  B3762:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3765;
    D.Enter(44,D.Frame^);
    Exit;
  B3765:
    D.ReturnFrame();
    Exit;
  B3766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3769;
    D.Enter(45,D.Frame^);
    Exit;
  B3769:
    D.ReturnFrame();
    Exit;
  B3770:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3773;
    D.Enter(48,D.Frame^);
    Exit;
  B3773:
    D.ReturnFrame();
    Exit;
  B3774:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B3776, B3787, B3793, B3803;
  var v1, v2: LongInt;
  begin
    case PC of
      3776: goto B3776;
      3787: goto B3787;
      3793: goto B3793;
      3803: goto B3803;
    else D.Trap('invalid continuation') end;
  B3776:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    v2 := D.ExternalWord(D.Target(6),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3787;
    D.Enter(50,D.Frame^);
    Exit;
  B3787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3793;
    D.Enter(33,D.Frame^);
    Exit;
  B3793:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3803;
    D.Invoke(D.Target(6),8);
    Exit;
  B3803:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B3804, B3818, B3821, B3861, B3865, B3871, B3879, B3885, B3892, B3894, B3899, B3903, B3906;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      3804: goto B3804;
      3818: goto B3818;
      3821: goto B3821;
      3861: goto B3861;
      3865: goto B3865;
      3871: goto B3871;
      3879: goto B3879;
      3885: goto B3885;
      3892: goto B3892;
      3894: goto B3894;
      3899: goto B3899;
      3903: goto B3903;
      3906: goto B3906;
    else D.Trap('invalid continuation') end;
  B3804:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(3821); goto B3821 end else begin D.Step(3818); goto B3818 end;
  B3818:
    D.Trap('TRAP 72');
    Exit;
  B3821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(Int64(v5)+16);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v6)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Check(Int64(v10)+16);
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.Words[D.Check(Int64(v11)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Check(Int64(v15)+16);
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    D.Words[D.Check(Int64(v16)+3)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Check(Int64(v20)+16);
    D.Words[D.Check(Int64(v21)+4)] := 0;
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(63);
    PC := 3861;
    D.Invoke(D.Target(9),17);
    Exit;
  B3861:
    v1 := D.ExternalWord(D.Target(2),7);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3865); goto B3865 end;
  B3865:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3906); goto B3906 end else begin D.Step(3871); goto B3871 end;
  B3871:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3899); goto B3899 end else begin D.Step(3879); goto B3879 end;
  B3879:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3899); goto B3899 end else begin D.Step(3885); goto B3885 end;
  B3885:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3892;
    D.Invoke(D.Target(9),6);
    Exit;
  B3892:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3899); goto B3899 end else begin D.Step(3894); goto B3894 end;
  B3894:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(Int64(v2)+4)] := 1;
    begin D.Step(3899); goto B3899 end;
  B3899:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3903;
    D.Invoke(D.Target(2),21);
    Exit;
  B3903:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3865); goto B3865 end;
  B3906:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B3907, B3930, B3935, B3951, B3955, B3962, B3970, B3976, B3984, B3990, B3995, B3999, B4002, B4007, B4014, B4020, B4026, B4028, B4036, B4042, B4047, B4048, B4054, B4065, B4072, B4089, B4092, B4097;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3907: goto B3907;
      3930: goto B3930;
      3935: goto B3935;
      3951: goto B3951;
      3955: goto B3955;
      3962: goto B3962;
      3970: goto B3970;
      3976: goto B3976;
      3984: goto B3984;
      3990: goto B3990;
      3995: goto B3995;
      3999: goto B3999;
      4002: goto B4002;
      4007: goto B4007;
      4014: goto B4014;
      4020: goto B4020;
      4026: goto B4026;
      4028: goto B4028;
      4036: goto B4036;
      4042: goto B4042;
      4047: goto B4047;
      4048: goto B4048;
      4054: goto B4054;
      4065: goto B4065;
      4072: goto B4072;
      4089: goto B4089;
      4092: goto B4092;
      4097: goto B4097;
    else D.Trap('invalid continuation') end;
  B3907:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3930;
    D.Enter(18,D.Frame^);
    Exit;
  B3930:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3935;
    D.Invoke(D.Target(2),11);
    Exit;
  B3935:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(Int64(v5)+16);
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(4002); goto B4002 end else begin D.Step(3951); goto B3951 end;
  B3951:
    v1 := D.ExternalWord(D.Target(2),7);
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(3955); goto B3955 end;
  B3955:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 = v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(4002); goto B4002 end else begin D.Step(3962); goto B3962 end;
  B3962:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3995); goto B3995 end else begin D.Step(3970); goto B3970 end;
  B3970:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3995); goto B3995 end else begin D.Step(3976); goto B3976 end;
  B3976:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 3984;
    D.Invoke(D.Target(9),17);
    Exit;
  B3984:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3995); goto B3995 end else begin D.Step(3990); goto B3990 end;
  B3990:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(4002); goto B4002 end;
  B3995:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 3999;
    D.Invoke(D.Target(2),21);
    Exit;
  B3999:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(3955); goto B3955 end;
  B4002:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4028); goto B4028 end else begin D.Step(4007); goto B4007 end;
  B4007:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4014;
    D.Invoke(D.Target(9),4);
    Exit;
  B4014:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4065); goto B4065 end else begin D.Step(4020); goto B4020 end;
  B4020:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4026:
    begin D.Step(4065); goto B4065 end;
  B4028:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 4036;
    D.Invoke(D.Target(9),19);
    Exit;
  B4036:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4048); goto B4048 end else begin D.Step(4042); goto B4042 end;
  B4042:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 4047;
    D.Invoke(D.Target(2),3);
    Exit;
  B4047:
    D.ReturnFrame();
    Exit;
  B4048:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 4054;
    D.Invoke(D.Target(9),5);
    Exit;
  B4054:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(63);
    PC := 4065;
    D.Invoke(D.Target(9),16);
    Exit;
  B4065:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4072;
    D.Invoke(D.Target(9),8);
    Exit;
  B4072:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v3)+16);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Check(Int64(v6)+16);
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Check(Int64(v9)+16);
    v11 := D.Words[D.Check(Int64(v10)+3)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 4089;
    D.Invoke(D.Target(9),9);
    Exit;
  B4089:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4092;
    D.Enter(17,D.Frame^);
    Exit;
  B4092:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 4097;
    D.Invoke(D.Target(2),3);
    Exit;
  B4097:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B4098, B4111, B4127, B4129, B4158, B4165, B4171, B4174, B4175, B4180, B4185, B4189, B4192, B4197, B4203, B4207, B4209, B4214, B4226, B4232, B4238, B4244, B4256, B4259, B4264, B4285, B4287;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4098: goto B4098;
      4111: goto B4111;
      4127: goto B4127;
      4129: goto B4129;
      4158: goto B4158;
      4165: goto B4165;
      4171: goto B4171;
      4174: goto B4174;
      4175: goto B4175;
      4180: goto B4180;
      4185: goto B4185;
      4189: goto B4189;
      4192: goto B4192;
      4197: goto B4197;
      4203: goto B4203;
      4207: goto B4207;
      4209: goto B4209;
      4214: goto B4214;
      4226: goto B4226;
      4232: goto B4232;
      4238: goto B4238;
      4244: goto B4244;
      4256: goto B4256;
      4259: goto B4259;
      4264: goto B4264;
      4285: goto B4285;
      4287: goto B4287;
    else D.Trap('invalid continuation') end;
  B4098:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 31;
    begin D.Step(4111); goto B4111 end;
  B4111:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4111); goto B4111 end else begin D.Step(4127); goto B4127 end;
  B4127:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(4129); goto B4129 end;
  B4129:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.Words[D.Check(Int64(v2)+1)] := 20;
    v5 := D.ExternalWord(D.Target(7),18);
    v6 := D.Pool()+77;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(3);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 4158;
    D.Invoke(D.Target(6),10);
    Exit;
  B4158:
    D.Release(3);
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 4165;
    D.Invoke(D.Target(1),1);
    Exit;
  B4165:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(4175); goto B4175 end else begin D.Step(4171); goto B4171 end;
  B4171:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4174;
    D.Enter(17,D.Frame^);
    Exit;
  B4174:
    D.ReturnFrame();
    Exit;
  B4175:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4189); goto B4189 end end else begin D.Step(4180); goto B4180 end;
  B4180:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 10);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4189); goto B4189 end end else begin D.Step(4185); goto B4185 end;
  B4185:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 30);
    D.ResultWord(v2);
    begin D.Step(4189); goto B4189 end;
  B4189:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4256); goto B4256 end else begin D.Step(4192); goto B4192 end;
  B4192:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 8);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4207); goto B4207 end end else begin D.Step(4197); goto B4197 end;
  B4197:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4207); goto B4207 end end else begin D.Step(4203); goto B4203 end;
  B4203:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 136);
    D.ResultWord(v2);
    begin D.Step(4207); goto B4207 end;
  B4207:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4226); goto B4226 end else begin D.Step(4209); goto B4209 end;
  B4209:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4226); goto B4226 end else begin D.Step(4214); goto B4214 end;
  B4214:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin D.Step(4129); goto B4129 end;
  B4226:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 32);
    if v2=0 then begin D.Step(4129); goto B4129 end else begin D.Step(4232); goto B4232 end;
  B4232:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 127);
    if v2=0 then begin D.Step(4129); goto B4129 end else begin D.Step(4238); goto B4238 end;
  B4238:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 31);
    if v2=0 then begin D.Step(4129); goto B4129 end else begin D.Step(4244); goto B4244 end;
  B4244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(4129); goto B4129 end;
  B4256:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4259;
    D.Enter(17,D.Frame^);
    Exit;
  B4259:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4287); goto B4287 end else begin D.Step(4264); goto B4264 end;
  B4264:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(31);
    PC := 4285;
    D.Invoke(D.Target(9),31);
    Exit;
  B4285:
    D.Release(3);
    begin D.Step(4287); goto B4287 end;
  B4287:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B4288, B4308, B4313, B4314, B4322, B4329, B4333, B4336, B4347, B4350, B4357, B4359, B4360, B4362, B4363, B4367, B4368, B4373, B4374, B4378, B4379, B4384, B4385, B4392, B4397, B4404, B4409, B4414, B4416, B4428, B4437, B4449, B4455, B4463, B4469, B4471, B4472, B4478, B4486, B4488, B4494, B4501, B4502, B4508, B4517, B4519, B4525, B4534, B4536, B4542, B4547, B4552, B4560, B4562, B4567, B4574, B4576, B4577, B4583, B4589, B4590, B4599, B4605, B4606, B4615, B4618, B4619, B4630, B4636, B4637, B4643, B4654, B4659, B4666, B4669, B4670, B4671;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4288: goto B4288;
      4308: goto B4308;
      4313: goto B4313;
      4314: goto B4314;
      4322: goto B4322;
      4329: goto B4329;
      4333: goto B4333;
      4336: goto B4336;
      4347: goto B4347;
      4350: goto B4350;
      4357: goto B4357;
      4359: goto B4359;
      4360: goto B4360;
      4362: goto B4362;
      4363: goto B4363;
      4367: goto B4367;
      4368: goto B4368;
      4373: goto B4373;
      4374: goto B4374;
      4378: goto B4378;
      4379: goto B4379;
      4384: goto B4384;
      4385: goto B4385;
      4392: goto B4392;
      4397: goto B4397;
      4404: goto B4404;
      4409: goto B4409;
      4414: goto B4414;
      4416: goto B4416;
      4428: goto B4428;
      4437: goto B4437;
      4449: goto B4449;
      4455: goto B4455;
      4463: goto B4463;
      4469: goto B4469;
      4471: goto B4471;
      4472: goto B4472;
      4478: goto B4478;
      4486: goto B4486;
      4488: goto B4488;
      4494: goto B4494;
      4501: goto B4501;
      4502: goto B4502;
      4508: goto B4508;
      4517: goto B4517;
      4519: goto B4519;
      4525: goto B4525;
      4534: goto B4534;
      4536: goto B4536;
      4542: goto B4542;
      4547: goto B4547;
      4552: goto B4552;
      4560: goto B4560;
      4562: goto B4562;
      4567: goto B4567;
      4574: goto B4574;
      4576: goto B4576;
      4577: goto B4577;
      4583: goto B4583;
      4589: goto B4589;
      4590: goto B4590;
      4599: goto B4599;
      4605: goto B4605;
      4606: goto B4606;
      4615: goto B4615;
      4618: goto B4618;
      4619: goto B4619;
      4630: goto B4630;
      4636: goto B4636;
      4637: goto B4637;
      4643: goto B4643;
      4654: goto B4654;
      4659: goto B4659;
      4666: goto B4666;
      4669: goto B4669;
      4670: goto B4670;
      4671: goto B4671;
    else D.Trap('invalid continuation') end;
  B4288:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+90;
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.ExternalWord(D.Target(2),7);
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(4308); goto B4308 end;
  B4308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4314); goto B4314 end else begin D.Step(4313); goto B4313 end;
  B4313:
    D.ReturnFrame();
    Exit;
  B4314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4329); goto B4329 end else begin D.Step(4322); goto B4322 end;
  B4322:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4336); goto B4336 end else begin D.Step(4329); goto B4329 end;
  B4329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4333;
    D.Invoke(D.Target(2),21);
    Exit;
  B4333:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(4308); goto B4308 end;
  B4336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (43));
    v3 := Ord((v2>=0) and (v2<=88));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4670); goto B4670 end else begin D.Step(4347); goto B4347 end;
  B4347:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4350:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (48));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.ReturnFrame();
    Exit;
  B4357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4359;
    D.Enter(12,D.Frame^);
    Exit;
  B4359:
    D.ReturnFrame();
    Exit;
  B4360:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4362;
    D.Enter(13,D.Frame^);
    Exit;
  B4362:
    D.ReturnFrame();
    Exit;
  B4363:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4367;
    D.Enter(14,D.Frame^);
    Exit;
  B4367:
    D.ReturnFrame();
    Exit;
  B4368:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 4373;
    D.Enter(14,D.Frame^);
    Exit;
  B4373:
    D.ReturnFrame();
    Exit;
  B4374:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 4378;
    D.Enter(14,D.Frame^);
    Exit;
  B4378:
    D.ReturnFrame();
    Exit;
  B4379:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4384;
    D.Enter(14,D.Frame^);
    Exit;
  B4384:
    D.ReturnFrame();
    Exit;
  B4385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4392;
    D.Enter(34,D.Frame^);
    Exit;
  B4392:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4414); goto B4414 end end else begin D.Step(4397); goto B4397 end;
  B4397:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := Ord(v1 >= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4414); goto B4414 end end else begin D.Step(4404); goto B4404 end;
  B4404:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4414); goto B4414 end end else begin D.Step(4409); goto B4409 end;
  B4409:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(4414); goto B4414 end;
  B4414:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4428); goto B4428 end else begin D.Step(4416); goto B4416 end;
  B4416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+22)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(D.Frame^+9)] := v6;
    begin D.Step(4428); goto B4428 end;
  B4428:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4437;
    D.Enter(39,D.Frame^);
    Exit;
  B4437:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := 8;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+3)] := 4;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4469); goto B4469 end end else begin D.Step(4449); goto B4449 end;
  B4449:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4469); goto B4469 end end else begin D.Step(4455); goto B4455 end;
  B4455:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 65528);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4469); goto B4469 end end else begin D.Step(4463); goto B4463 end;
  B4463:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 65532);
    D.ResultWord(v3);
    begin D.Step(4469); goto B4469 end;
  B4469:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4472); goto B4472 end else begin D.Step(4471); goto B4471 end;
  B4471:
    D.ReturnFrame();
    Exit;
  B4472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 98);
    if v2=0 then begin D.Step(4488); goto B4488 end else begin D.Step(4478); goto B4478 end;
  B4478:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4486;
    D.Invoke(D.Target(9),29);
    Exit;
  B4486:
    begin D.Step(4577); goto B4577 end;
  B4488:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 116);
    if v2=0 then begin D.Step(4502); goto B4502 end else begin D.Step(4494); goto B4494 end;
  B4494:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4501;
    D.Enter(51,D.Frame^);
    Exit;
  B4501:
    D.ReturnFrame();
    Exit;
  B4502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 120);
    if v2=0 then begin D.Step(4519); goto B4519 end else begin D.Step(4508); goto B4508 end;
  B4508:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4517;
    D.Invoke(D.Target(9),32);
    Exit;
  B4517:
    begin D.Step(4577); goto B4577 end;
  B4519:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 100);
    if v2=0 then begin D.Step(4536); goto B4536 end else begin D.Step(4525); goto B4525 end;
  B4525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4534;
    D.Invoke(D.Target(9),26);
    Exit;
  B4534:
    begin D.Step(4577); goto B4577 end;
  B4536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 99);
    if v2=0 then begin D.Step(4562); goto B4562 end else begin D.Step(4542); goto B4542 end;
  B4542:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4552); goto B4552 end else begin D.Step(4547); goto B4547 end;
  B4547:
    v1 := D.Global(3);
    D.ResultWord(v1);
    PC := 4552;
    D.Invoke(D.Target(9),5);
    Exit;
  B4552:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4560;
    D.Invoke(D.Target(9),23);
    Exit;
  B4560:
    begin D.Step(4577); goto B4577 end;
  B4562:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4576); goto B4576 end else begin D.Step(4567); goto B4567 end;
  B4567:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4574;
    D.Invoke(D.Target(9),24);
    Exit;
  B4574:
    begin D.Step(4577); goto B4577 end;
  B4576:
    D.ReturnFrame();
    Exit;
  B4577:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4671); goto B4671 end else begin D.Step(4583); goto B4583 end;
  B4583:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4589:
    D.ReturnFrame();
    Exit;
  B4590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Pool()+78;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 4599;
    D.Invoke(D.Target(9),18);
    Exit;
  B4599:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4606); goto B4606 end else begin D.Step(4605); goto B4605 end;
  B4605:
    D.ReturnFrame();
    Exit;
  B4606:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Pool()+81;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 4615;
    D.Invoke(D.Target(9),16);
    Exit;
  B4615:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4618;
    D.Enter(17,D.Frame^);
    Exit;
  B4618:
    D.ReturnFrame();
    Exit;
  B4619:
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Check(D.Frame^+10);
    v2 := D.Pool()+84;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 4630;
    D.Invoke(D.Target(9),19);
    Exit;
  B4630:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4637); goto B4637 end else begin D.Step(4636); goto B4636 end;
  B4636:
    D.ReturnFrame();
    Exit;
  B4637:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 4643;
    D.Invoke(D.Target(9),5);
    Exit;
  B4643:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Pool()+87;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 4654;
    D.Invoke(D.Target(9),16);
    Exit;
  B4654:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4659;
    D.Invoke(D.Target(9),8);
    Exit;
  B4659:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4666;
    D.Invoke(D.Target(9),9);
    Exit;
  B4666:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4669;
    D.Enter(17,D.Frame^);
    Exit;
  B4669:
    D.ReturnFrame();
    Exit;
  B4670:
    v1 := D.Argument();
    begin D.Step(4671); goto B4671 end;
  B4671:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B4672, B4678, B4683, B4688, B4697, B4702, B4756, B4762, B4768, B4774, B4780, B4786, B4792, B4798, B4804, B4810, B4816, B4822, B4828, B4834, B4840;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4672: goto B4672;
      4678: goto B4678;
      4683: goto B4683;
      4688: goto B4688;
      4697: goto B4697;
      4702: goto B4702;
      4756: goto B4756;
      4762: goto B4762;
      4768: goto B4768;
      4774: goto B4774;
      4780: goto B4780;
      4786: goto B4786;
      4792: goto B4792;
      4798: goto B4798;
      4804: goto B4804;
      4810: goto B4810;
      4816: goto B4816;
      4822: goto B4822;
      4828: goto B4828;
      4834: goto B4834;
      4840: goto B4840;
    else D.Trap('invalid continuation') end;
  B4672:
    D.Reserve(2);
    D.ResultWord(2);
    PC := 4678;
    D.Invoke(D.Target(9),2);
    Exit;
  B4678:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(4683); goto B4683 end;
  B4683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 4688;
    D.Invoke(D.Target(9),3);
    Exit;
  B4688:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4683); goto B4683 end else begin D.Step(4697); goto B4697 end;
  B4697:
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 4702;
    D.Invoke(D.Target(9),3);
    Exit;
  B4702:
    v1 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Check(Int64(v2)+1)] := 257;
    v3 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Check(Int64(v3)+2)] := 514;
    v4 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Check(Int64(v4)+3)] := 3;
    v5 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Check(Int64(v5)+4)] := 1;
    v6 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Check(Int64(v6)+5)] := 2;
    v7 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Check(Int64(v7)+6)] := 262;
    v8 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Check(Int64(v8)+7)] := 513;
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4756;
    D.Invoke(D.Target(9),1);
    Exit;
  B4756:
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 4762;
    D.Invoke(D.Target(9),1);
    Exit;
  B4762:
    D.ResultWord(0);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 4768;
    D.Invoke(D.Target(9),1);
    Exit;
  B4768:
    D.ResultWord(0);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 4774;
    D.Invoke(D.Target(9),1);
    Exit;
  B4774:
    D.ResultWord(0);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 4780;
    D.Invoke(D.Target(9),1);
    Exit;
  B4780:
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 4786;
    D.Invoke(D.Target(9),1);
    Exit;
  B4786:
    D.ResultWord(1);
    D.ResultWord(2);
    D.ResultWord(3);
    PC := 4792;
    D.Invoke(D.Target(9),1);
    Exit;
  B4792:
    D.ResultWord(1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 4798;
    D.Invoke(D.Target(9),1);
    Exit;
  B4798:
    D.ResultWord(1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 4804;
    D.Invoke(D.Target(9),1);
    Exit;
  B4804:
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 4810;
    D.Invoke(D.Target(9),1);
    Exit;
  B4810:
    D.ResultWord(2);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 4816;
    D.Invoke(D.Target(9),1);
    Exit;
  B4816:
    D.ResultWord(2);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 4822;
    D.Invoke(D.Target(9),1);
    Exit;
  B4822:
    D.ResultWord(3);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 4828;
    D.Invoke(D.Target(9),1);
    Exit;
  B4828:
    D.ResultWord(3);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 4834;
    D.Invoke(D.Target(9),1);
    Exit;
  B4834:
    D.ResultWord(4);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 4840;
    D.Invoke(D.Target(9),1);
    Exit;
  B4840:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4841, B4847, B4848;
  begin
    case PC of
      4841: goto B4841;
      4847: goto B4847;
      4848: goto B4848;
    else D.Trap('invalid continuation') end;
  B4841:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    PC := 4847;
    D.Enter(52,D.Frame^);
    Exit;
  B4847:
    PC := 4848;
    D.Enter(15,D.Frame^);
    Exit;
  B4848:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    212..223: Routine9;
    225..236: Routine10;
    238..257: Routine11;
    259..267: Routine12;
    268..275: Routine13;
    276..294: Routine14;
    295..295: Routine16;
    342..470: Routine15;
    473..573: Routine17;
    574..1111: Routine18;
    1112..1142: Routine7;
    1143..1210: Routine20;
    1212..1227: Routine21;
    1228..1300: Routine22;
    1301..1390: Routine23;
    1391..1458: Routine24;
    1459..1505: Routine25;
    1506..1555: Routine26;
    1556..1686: Routine27;
    1687..1783: Routine28;
    1784..2002: Routine29;
    2003..2091: Routine19;
    2092..2234: Routine30;
    2235..2431: Routine32;
    2432..2659: Routine31;
    2661..2661: Routine34;
    2691..2755: Routine36;
    2756..2835: Routine37;
    2836..2876: Routine38;
    2877..2912: Routine35;
    2914..2914: Routine39;
    2950..2994: Routine41;
    2995..3103: Routine42;
    3112..3150: Routine40;
    3152..3216: Routine43;
    3221..3259: Routine44;
    3261..3307: Routine47;
    3308..3391: Routine46;
    3392..3428: Routine45;
    3429..3484: Routine49;
    3489..3542: Routine48;
    3543..3569: Routine50;
    3570..3582: Routine3;
    3583..3631: Routine5;
    3632..3712: Routine4;
    3713..3774: Routine33;
    3776..3803: Routine6;
    3804..3906: Routine1;
    3907..4097: Routine2;
    4098..4287: Routine51;
    4288..4671: Routine8;
    4672..4840: Routine52;
    4841..4848: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
