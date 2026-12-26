unit ExAot145_pcn;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from net/pcn.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init145(var Image: TCodeModule);
procedure Run145(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init145(var Image: TCodeModule);
  const DataBytes: array[0..167] of Byte = (
    112,99,110,0,47,100,101,118,47,100,111,115,48,0,0,0,47,68,65,84,65,46,78,69,84,0,0,0,99,0,0,0,
    114,119,0,0,114,0,0,0,114,119,0,0,97,114,99,48,0,0,0,0,222,6,0,0,68,0,0,0,84,0,0,0,
    152,0,0,0,180,0,0,0,84,1,0,0,220,2,0,0,254,0,0,0,56,1,0,0,4,1,0,0,225,2,0,0,
    79,3,0,0,39,4,0,0,77,4,0,0,159,4,0,0,77,5,0,0,58,6,0,0,18,0,0,0,0,4,0,0,
    17,0,0,0,0,64,0,0,16,0,0,0,4,0,0,0,14,0,0,0,4,0,0,0,8,0,0,0,4,0,0,0,
    7,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pcn'; Path := Name+'.pas';
    Pool := 13; Procs := 17; Code := Procs;
    Multi := 6; Extra := 17424;
    Globals := 30; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 45;
    Imports[2].Target := 35;
    Imports[3].Target := 37;
    Imports[4].Target := 36;
    Imports[5].Target := 46;
    Imports[6].Target := 56;
    Imports[7].Target := 0;
    Imports[8].Target := 141;
    Imports[9].Target := 142;
  end end;

procedure Run145(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B68, B78, B79, B83;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      68: goto B68;
      78: goto B78;
      79: goto B79;
      83: goto B83;
    else D.Trap('invalid continuation') end;
  B68:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(79); goto B79 end else begin D.Step(78); goto B78 end;
  B78:
    D.ReturnFrame();
    Exit;
  B79:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 83;
    D.Invoke(D.Target(3),12);
    Exit;
  B83:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B84, B108, B119, B122;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      84: goto B84;
      108: goto B108;
      119: goto B119;
      122: goto B122;
    else D.Trap('invalid continuation') end;
  B84:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := LongInt(Int64(v3) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (16));
    D.Words[D.Global(9)] := v7;
    v8 := D.Words[D.Global(10)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := Ord(v7 > v11);
    if v12=0 then begin D.Step(119); goto B119 end else begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Global(9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 1;
    begin D.Step(122); goto B122 end;
  B119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(122); goto B122 end;
  B122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Check(Int64(v2)+16);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Global(8)];
    v10 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v9)+2)] := v10;
    v11 := D.Words[D.Global(8)];
    v12 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v11)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Words[D.Global(11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := LongInt(Int64(v15) + (5));
    v17 := D.Words[D.Global(9)];
    Inc(D.Words[D.Check(v16)],v17);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B152, B166, B179;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      152: goto B152;
      166: goto B166;
      179: goto B179;
    else D.Trap('invalid continuation') end;
  B152:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 166;
    D.Invoke(D.Target(2),1);
    Exit;
  B166:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],16);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Global(11)];
    v6 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 179;
    D.Invoke(D.Target(2),1);
    Exit;
  B179:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B180, B194, B196, B241, B245, B247, B251;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      180: goto B180;
      194: goto B194;
      196: goto B196;
      241: goto B241;
      245: goto B245;
      247: goto B247;
      251: goto B251;
    else D.Trap('invalid continuation') end;
  B180:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(196); goto B196 end else begin D.Step(194); goto B194 end;
  B194:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(196); goto B196 end;
  B196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Global(13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+6)] := 64;
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v7)+5)] := 0;
    v8 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v8)+4)] := 16;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v11)+13)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v12)+2)] := 16;
    v13 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v13)+0)] := 0;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v14)+3)] := v15;
    v16 := D.Words[D.Global(3)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Store(v17);
    v18 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v18);
    PC := 241;
    D.IndirectCall();
    Exit;
  B241:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(247); goto B247 end else begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B247:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 251;
    D.Invoke(D.Target(3),15);
    Exit;
  B251:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B254, B258;
  var v1: LongInt;
  begin
    case PC of
      254: goto B254;
      258: goto B258;
    else D.Trap('invalid continuation') end;
  B254:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 258;
    D.Invoke(D.Target(1),2);
    Exit;
  B258:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B260, B307;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      260: goto B260;
      307: goto B307;
    else D.Trap('invalid continuation') end;
  B260:
    D.Reserve(1);
    v1 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 16;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Token(0,5);
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Token(0,6);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Token(0,3);
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Token(0,2);
    D.Words[D.Check(Int64(v9)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Token(0,1);
    D.Words[D.Check(Int64(v11)+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+8)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Global(3)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.ResultWord(v14);
    D.SaveValues();
    D.Store(v16);
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    PC := 307;
    D.IndirectCall();
    Exit;
  B307:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B312, B325, B329, B331, B332, B336, B338;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      312: goto B312;
      325: goto B325;
      329: goto B329;
      331: goto B331;
      332: goto B332;
      336: goto B336;
      338: goto B338;
    else D.Trap('invalid continuation') end;
  B312:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(3)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Global(3);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 325;
    D.Invoke(D.Target(1),3);
    Exit;
  B325:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(331); goto B331 end else begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B331:
    PC := 332;
    D.Enter(9,D.Frame^);
    Exit;
  B332:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(338); goto B338 end else begin D.Step(336); goto B336 end;
  B336:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B338:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B340, B359, B360, B369, B385, B386, B392, B393, B399, B400, B406, B407, B421, B422, B431, B436, B438, B445, B446, B451, B452, B458, B465, B466, B496, B497, B506, B507, B513, B519, B527, B535, B543, B551, B556, B558, B563, B571, B579, B581, B586, B605, B617, B622, B636, B652, B665, B666, B671, B677, B684, B685, B716, B717, B726, B727;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      340: goto B340;
      359: goto B359;
      360: goto B360;
      369: goto B369;
      385: goto B385;
      386: goto B386;
      392: goto B392;
      393: goto B393;
      399: goto B399;
      400: goto B400;
      406: goto B406;
      407: goto B407;
      421: goto B421;
      422: goto B422;
      431: goto B431;
      436: goto B436;
      438: goto B438;
      445: goto B445;
      446: goto B446;
      451: goto B451;
      452: goto B452;
      458: goto B458;
      465: goto B465;
      466: goto B466;
      496: goto B496;
      497: goto B497;
      506: goto B506;
      507: goto B507;
      513: goto B513;
      519: goto B519;
      527: goto B527;
      535: goto B535;
      543: goto B543;
      551: goto B551;
      556: goto B556;
      558: goto B558;
      563: goto B563;
      571: goto B571;
      579: goto B579;
      581: goto B581;
      586: goto B586;
      605: goto B605;
      617: goto B617;
      622: goto B622;
      636: goto B636;
      652: goto B652;
      665: goto B665;
      666: goto B666;
      671: goto B671;
      677: goto B677;
      684: goto B684;
      685: goto B685;
      716: goto B716;
      717: goto B717;
      726: goto B726;
      727: goto B727;
    else D.Trap('invalid continuation') end;
  B340:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 24);
    if v4=0 then begin D.Step(360); goto B360 end else begin D.Step(359); goto B359 end;
  B359:
    D.ReturnFrame();
    Exit;
  B360:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(24);
    PC := 369;
    D.Invoke(D.Target(2),1);
    Exit;
  B369:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],24);
    v2 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v2)],24);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(386); goto B386 end else begin D.Step(385); goto B385 end;
  B385:
    D.ReturnFrame();
    Exit;
  B386:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(393); goto B393 end else begin D.Step(392); goto B392 end;
  B392:
    D.ReturnFrame();
    Exit;
  B393:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(400); goto B400 end else begin D.Step(399); goto B399 end;
  B399:
    D.ReturnFrame();
    Exit;
  B400:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(407); goto B407 end else begin D.Step(406); goto B406 end;
  B406:
    D.ReturnFrame();
    Exit;
  B407:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(422); goto B422 end else begin D.Step(421); goto B421 end;
  B421:
    D.ReturnFrame();
    Exit;
  B422:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := Ord(v2 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(436); goto B436 end end else begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Argument();
    if v1=0 then begin D.Step(422); goto B422 end else begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(446); goto B446 end else begin D.Step(445); goto B445 end;
  B445:
    D.ReturnFrame();
    Exit;
  B446:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(452); goto B452 end else begin D.Step(451); goto B451 end;
  B451:
    D.ReturnFrame();
    Exit;
  B452:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(507); goto B507 end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(466); goto B466 end else begin D.Step(465); goto B465 end;
  B465:
    D.ReturnFrame();
    Exit;
  B466:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+5)] := 1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(Int64(v5)+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := Ord(v12 > 65536);
    if v13=0 then begin D.Step(497); goto B497 end else begin D.Step(496); goto B496 end;
  B496:
    D.ReturnFrame();
    Exit;
  B497:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 1;
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v2);
    PC := 506;
    D.Invoke(D.Target(3),12);
    Exit;
  B506:
    D.ReturnFrame();
    Exit;
  B507:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(671); goto B671 end else begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(563); goto B563 end else begin D.Step(519); goto B519 end;
  B519:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(556); goto B556 end end else begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(556); goto B556 end end else begin D.Step(535); goto B535 end;
  B535:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(556); goto B556 end end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(556); goto B556 end end else begin D.Step(551); goto B551 end;
  B551:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2);
    D.ResultWord(v3);
    begin D.Step(556); goto B556 end;
  B556:
    v1 := D.Argument();
    if v1=0 then begin D.Step(605); goto B605 end else begin D.Step(558); goto B558 end;
  B558:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 1;
    D.ReturnFrame();
    Exit;
  B563:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+5)] := 2;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3<>0 then begin D.ResultWord(1); begin D.Step(579); goto B579 end end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 65536);
    D.ResultWord(v3);
    begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Argument();
    if v1=0 then begin D.Step(586); goto B586 end else begin D.Step(581); goto B581 end;
  B581:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 1;
    D.ReturnFrame();
    Exit;
  B586:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(Int64(v5)+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+8)] := v10;
    begin D.Step(605); goto B605 end;
  B605:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+12)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(622); goto B622 end else begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 1;
    D.ReturnFrame();
    Exit;
  B622:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 636;
    D.Invoke(D.Target(2),1);
    Exit;
  B636:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^+12)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := Ord(v6 = v8);
    if v9=0 then begin D.Step(666); goto B666 end else begin D.Step(652); goto B652 end;
  B652:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+4)] := 1;
    v3 := D.Words[D.Global(16)];
    D.ResultWord(v3);
    PC := 665;
    D.Invoke(D.Target(3),12);
    Exit;
  B665:
    D.ReturnFrame();
    Exit;
  B666:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B671:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(727); goto B727 end else begin D.Step(677); goto B677 end;
  B677:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(685); goto B685 end else begin D.Step(684); goto B684 end;
  B684:
    D.ReturnFrame();
    Exit;
  B685:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(Int64(v7)+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Check(Int64(v10)+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+12)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+8)];
    v15 := Ord(v14 > 65536);
    if v15=0 then begin D.Step(717); goto B717 end else begin D.Step(716); goto B716 end;
  B716:
    D.ReturnFrame();
    Exit;
  B717:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 1;
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v2);
    PC := 726;
    D.Invoke(D.Target(3),12);
    Exit;
  B726:
    D.ReturnFrame();
    Exit;
  B727:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B732;
  var v1, v2: LongInt;
  begin
    case PC of
      732: goto B732;
    else D.Trap('invalid continuation') end;
  B732:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B737, B751, B758, B762, B771, B779, B784, B790, B804, B846;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      737: goto B737;
      751: goto B751;
      758: goto B758;
      762: goto B762;
      771: goto B771;
      779: goto B779;
      784: goto B784;
      790: goto B790;
      804: goto B804;
      846: goto B846;
    else D.Trap('invalid continuation') end;
  B737:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(771); goto B771 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(762); goto B762 end else begin D.Step(758); goto B758 end;
  B758:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B762:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(751); goto B751 end else begin D.Step(771); goto B771 end;
  B771:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(28685);
    PC := 779;
    D.Invoke(D.Target(7),4);
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(790); goto B790 end else begin D.Step(784); goto B784 end;
  B784:
    v1 := D.ExternalWord(D.Target(7),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B790:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (16394));
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(12287);
    D.ResultWord(v3);
    PC := 804;
    D.Invoke(D.Target(8),6);
    Exit;
  B804:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+4)] := 1;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (28683));
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := LongInt(Int64(v8) + (28684));
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (28682));
    D.Words[D.Check(Int64(v12)+0)] := 0;
    v13 := D.Global(15);
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 846;
    D.Invoke(D.Target(2),18);
    Exit;
  B846:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B847, B862, B864, B868, B870, B873, B886, B888, B901, B907, B913, B921, B934, B940, B946, B970, B974, B976, B980, B991, B999, B1007, B1015, B1023, B1027, B1033, B1040, B1046, B1051, B1055, B1059, B1062;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      847: goto B847;
      862: goto B862;
      864: goto B864;
      868: goto B868;
      870: goto B870;
      873: goto B873;
      886: goto B886;
      888: goto B888;
      901: goto B901;
      907: goto B907;
      913: goto B913;
      921: goto B921;
      934: goto B934;
      940: goto B940;
      946: goto B946;
      970: goto B970;
      974: goto B974;
      976: goto B976;
      980: goto B980;
      991: goto B991;
      999: goto B999;
      1007: goto B1007;
      1015: goto B1015;
      1023: goto B1023;
      1027: goto B1027;
      1033: goto B1033;
      1040: goto B1040;
      1046: goto B1046;
      1051: goto B1051;
      1055: goto B1055;
      1059: goto B1059;
      1062: goto B1062;
    else D.Trap('invalid continuation') end;
  B847:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    v1 := D.Pool()+7;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 862;
    D.Invoke(D.Target(9),5);
    Exit;
  B862:
    v1 := D.Argument();
    if v1=0 then begin D.Step(868); goto B868 end else begin D.Step(864); goto B864 end;
  B864:
    D.Words[D.Global(6)] := 1;
    begin D.Step(870); goto B870 end;
  B868:
    D.Words[D.Global(6)] := 0;
    begin D.Step(870); goto B870 end;
  B870:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(888); goto B888 end else begin D.Step(873); goto B873 end;
  B873:
    v1 := D.Global(4);
    v2 := D.Pool()+1;
    v3 := D.Pool()+8;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 886;
    D.Invoke(D.Target(6),1);
    Exit;
  B886:
    begin D.Step(901); goto B901 end;
  B888:
    v1 := D.Global(4);
    v2 := D.Pool()+1;
    v3 := D.Pool()+9;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 901;
    D.Invoke(D.Target(6),1);
    Exit;
  B901:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(913); goto B913 end else begin D.Step(907); goto B907 end;
  B907:
    v1 := D.ExternalWord(D.Target(6),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B913:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(946); goto B946 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Global(5);
    v2 := D.Pool()+4;
    v3 := D.Pool()+10;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 934;
    D.Invoke(D.Target(6),1);
    Exit;
  B934:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(946); goto B946 end else begin D.Step(940); goto B940 end;
  B940:
    v1 := D.ExternalWord(D.Target(6),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B946:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v2)+2)] := 14;
    v3 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v3)+1)] := 970;
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) * (v7));
    v9 := D.Words[D.Global(14)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v8) * (v10));
    D.Words[D.Check(Int64(v4)+3)] := v11;
    v12 := D.Words[D.Global(6)];
    if v12=0 then begin D.Step(976); goto B976 end else begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 974;
    D.Enter(10,D.Frame^);
    Exit;
  B974:
    begin D.Step(1027); goto B1027 end;
  B976:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 980;
    D.Invoke(D.Target(6),18);
    Exit;
  B980:
    v1 := D.Argument();
    v2 := KronosDivide(v1,5,kdDiv);
    v3 := SarLongInt(v2,12 and 31);
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 991;
    D.Enter(10,D.Frame^);
    Exit;
  B991:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 999;
    D.Enter(10,D.Frame^);
    Exit;
  B999:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1007;
    D.Enter(10,D.Frame^);
    Exit;
  B1007:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1015;
    D.Enter(10,D.Frame^);
    Exit;
  B1015:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1023;
    D.Enter(10,D.Frame^);
    Exit;
  B1023:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1033;
    D.Invoke(D.Target(3),11);
    Exit;
  B1033:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1040;
    D.Invoke(D.Target(3),11);
    Exit;
  B1040:
    v1 := D.Token(0,7);
    D.ResultWord(v1);
    PC := 1046;
    D.Invoke(D.Target(5),6);
    Exit;
  B1046:
    v1 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1051;
    D.Enter(8,D.Frame^);
    Exit;
  B1051:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(1059); goto B1059 end else begin D.Step(1055); goto B1055 end;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1059:
    PC := 1062;
    D.Invoke(D.Target(5),8);
    Exit;
  B1062:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1063;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1063: goto B1063;
    else D.Trap('invalid continuation') end;
  B1063:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (16394));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (v5));
    if (v6<0) or (v6>49151) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := LongInt(Int64(v8) + (16394));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v11) + (1));
    if (v12<0) or (v12>49151) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v9,v12)];
    v14 := LongInt(Cardinal(v13) shl (8 and 31));
    v15 := LongInt(Int64(v7) + (v14));
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1101, B1120, B1123;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1101: goto B1101;
      1120: goto B1120;
      1123: goto B1123;
    else D.Trap('invalid continuation') end;
  B1101:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+(28682))];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+(28684))];
    v7 := Ord(v4 >= v6);
    if v7=0 then begin D.Step(1123); goto B1123 end else begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (16394));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (v3));
    if (v4<0) or (v4>49151) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+(28682))];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (16394));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(Int64(v10) + (1));
    if (v11<0) or (v11>49151) then D.Trap('range');
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+(28682))];
    v14 := SarLongInt(v13,8 and 31);
    D.Bytes[D.ByteIndex(v8,v11)] := Byte(v14);
    v15 := D.Words[D.Check(D.Frame^+5)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := LongInt(Int64(v15) + (28682));
    Inc(D.Words[D.Check(v16)],1);
    v17 := D.Words[D.Check(D.Frame^+5)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+(28682))];
    v19 := LongInt(Int64(v18) - (1));
    D.ResultWord(v19);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1183, B1191, B1197, B1203, B1205, B1212, B1218, B1220, B1222, B1234, B1239, B1242, B1254, B1256, B1263, B1273, B1279, B1281, B1289, B1295, B1297, B1316, B1322, B1324, B1332, B1338, B1340, B1355;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1183: goto B1183;
      1191: goto B1191;
      1197: goto B1197;
      1203: goto B1203;
      1205: goto B1205;
      1212: goto B1212;
      1218: goto B1218;
      1220: goto B1220;
      1222: goto B1222;
      1234: goto B1234;
      1239: goto B1239;
      1242: goto B1242;
      1254: goto B1254;
      1256: goto B1256;
      1263: goto B1263;
      1273: goto B1273;
      1279: goto B1279;
      1281: goto B1281;
      1289: goto B1289;
      1295: goto B1295;
      1297: goto B1297;
      1316: goto B1316;
      1322: goto B1322;
      1324: goto B1324;
      1332: goto B1332;
      1338: goto B1338;
      1340: goto B1340;
      1355: goto B1355;
    else D.Trap('invalid continuation') end;
  B1183:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    if v4=0 then begin D.Step(1222); goto B1222 end else begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1197;
    D.Invoke(D.Target(6),16);
    Exit;
  B1197:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1205); goto B1205 end else begin D.Step(1203); goto B1203 end;
  B1203:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1205:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1212;
    D.Invoke(D.Target(6),30);
    Exit;
  B1212:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1220); goto B1220 end else begin D.Step(1218); goto B1218 end;
  B1218:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1220:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,12 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (4095);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1234); goto B1234 end;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1355); goto B1355 end else begin D.Step(1239); goto B1239 end;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1242;
    D.Enter(12,D.Frame^);
    Exit;
  B1242:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(4096) - (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 65535);
    if v2=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1263); goto B1263 end;
  B1263:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1273;
    D.Invoke(D.Target(6),16);
    Exit;
  B1273:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1281); goto B1281 end else begin D.Step(1279); goto B1279 end;
  B1279:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1281:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1289;
    D.Invoke(D.Target(6),32);
    Exit;
  B1289:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1295); goto B1295 end;
  B1295:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1297:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+(28683))];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Cardinal(v6) shl (12 and 31));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 1316;
    D.Invoke(D.Target(6),16);
    Exit;
  B1316:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1322); goto B1322 end;
  B1322:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1324:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1332;
    D.Invoke(D.Target(6),32);
    Exit;
  B1332:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1338); goto B1338 end;
  B1338:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1340:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v4)],v5);
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1234); goto B1234 end;
  B1355:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1357, B1365, B1371, B1377, B1379, B1388, B1394, B1396, B1398, B1410, B1415, B1418, B1430, B1432, B1439, B1442, B1448, B1450, B1466, B1474, B1480, B1482, B1491, B1497, B1499, B1507, B1513, B1515, B1524, B1530, B1532, B1541, B1551, B1557, B1559, B1569, B1575, B1577, B1592;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1357: goto B1357;
      1365: goto B1365;
      1371: goto B1371;
      1377: goto B1377;
      1379: goto B1379;
      1388: goto B1388;
      1394: goto B1394;
      1396: goto B1396;
      1398: goto B1398;
      1410: goto B1410;
      1415: goto B1415;
      1418: goto B1418;
      1430: goto B1430;
      1432: goto B1432;
      1439: goto B1439;
      1442: goto B1442;
      1448: goto B1448;
      1450: goto B1450;
      1466: goto B1466;
      1474: goto B1474;
      1480: goto B1480;
      1482: goto B1482;
      1491: goto B1491;
      1497: goto B1497;
      1499: goto B1499;
      1507: goto B1507;
      1513: goto B1513;
      1515: goto B1515;
      1524: goto B1524;
      1530: goto B1530;
      1532: goto B1532;
      1541: goto B1541;
      1551: goto B1551;
      1557: goto B1557;
      1559: goto B1559;
      1569: goto B1569;
      1575: goto B1575;
      1577: goto B1577;
      1592: goto B1592;
    else D.Trap('invalid continuation') end;
  B1357:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    if v4=0 then begin D.Step(1398); goto B1398 end else begin D.Step(1365); goto B1365 end;
  B1365:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1371;
    D.Invoke(D.Target(6),16);
    Exit;
  B1371:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1377); goto B1377 end;
  B1377:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1379:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1388;
    D.Invoke(D.Target(6),31);
    Exit;
  B1388:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1396); goto B1396 end else begin D.Step(1394); goto B1394 end;
  B1394:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1396:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,12 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (4095);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1592); goto B1592 end else begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1418;
    D.Enter(12,D.Frame^);
    Exit;
  B1418:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(4096) - (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1430); goto B1430 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 65535);
    if v2=0 then begin D.Step(1532); goto B1532 end else begin D.Step(1439); goto B1439 end;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1442;
    D.Enter(13,D.Frame^);
    Exit;
  B1442:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1450); goto B1450 end else begin D.Step(1448); goto B1448 end;
  B1448:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1450:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+(28683))];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v5 < 4096);
    if v6=0 then begin D.Step(1541); goto B1541 end else begin D.Step(1466); goto B1466 end;
  B1466:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1474;
    D.Invoke(D.Target(6),16);
    Exit;
  B1474:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1482); goto B1482 end else begin D.Step(1480); goto B1480 end;
  B1480:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1482:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 1491;
    D.Invoke(D.Target(6),30);
    Exit;
  B1491:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1497); goto B1497 end;
  B1497:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1499:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1507;
    D.Invoke(D.Target(6),16);
    Exit;
  B1507:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1515); goto B1515 end else begin D.Step(1513); goto B1513 end;
  B1513:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1515:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 1524;
    D.Invoke(D.Target(6),31);
    Exit;
  B1524:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1541); goto B1541 end else begin D.Step(1530); goto B1530 end;
  B1530:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1532:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+(28683))];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(1541); goto B1541 end;
  B1541:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1551;
    D.Invoke(D.Target(6),16);
    Exit;
  B1551:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1557); goto B1557 end;
  B1557:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1559:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1569;
    D.Invoke(D.Target(6),33);
    Exit;
  B1569:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1577); goto B1577 end else begin D.Step(1575); goto B1575 end;
  B1575:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1577:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v4)],v5);
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1410); goto B1410 end;
  B1592:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1594, B1600, B1605, B1612, B1621, B1626, B1628, B1633, B1648, B1654, B1656, B1672, B1677, B1683, B1690, B1696, B1698, B1713, B1718, B1724, B1731, B1747, B1752;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1594: goto B1594;
      1600: goto B1600;
      1605: goto B1605;
      1612: goto B1612;
      1621: goto B1621;
      1626: goto B1626;
      1628: goto B1628;
      1633: goto B1633;
      1648: goto B1648;
      1654: goto B1654;
      1656: goto B1656;
      1672: goto B1672;
      1677: goto B1677;
      1683: goto B1683;
      1690: goto B1690;
      1696: goto B1696;
      1698: goto B1698;
      1713: goto B1713;
      1718: goto B1718;
      1724: goto B1724;
      1731: goto B1731;
      1747: goto B1747;
      1752: goto B1752;
    else D.Trap('invalid continuation') end;
  B1594:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1600); goto B1600 end;
  B1600:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    PC := 1605;
    D.Invoke(D.Target(3),15);
    Exit;
  B1605:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1600); goto B1600 end else begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := Ord(v2 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1626); goto B1626 end end else begin D.Step(1621); goto B1621 end;
  B1621:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(1626); goto B1626 end;
  B1626:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1612); goto B1612 end else begin D.Step(1628); goto B1628 end;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(1600); goto B1600 end else begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.Step(1683); goto B1683 end else begin D.Step(1648); goto B1648 end;
  B1648:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1654;
    D.Enter(14,D.Frame^);
    Exit;
  B1654:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1677); goto B1677 end else begin D.Step(1656); goto B1656 end;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Global(17)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(200);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 1672;
    D.Enter(4,D.Frame^);
    Exit;
  B1672:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1600); goto B1600 end;
  B1677:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1600); goto B1600 end;
  B1683:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1724); goto B1724 end else begin D.Step(1690); goto B1690 end;
  B1690:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1696;
    D.Enter(15,D.Frame^);
    Exit;
  B1696:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1698); goto B1698 end;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.Store(2147483520);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(200);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1713;
    D.Enter(4,D.Frame^);
    Exit;
  B1713:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1600); goto B1600 end;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1600); goto B1600 end;
  B1724:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1752); goto B1752 end else begin D.Step(1731); goto B1731 end;
  B1731:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Global(14)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(200);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 1747;
    D.Enter(4,D.Frame^);
    Exit;
  B1747:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1600); goto B1600 end;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1600); goto B1600 end;
  end;
  procedure Routine0;
  label B1758, B1771, B1773;
  begin
    case PC of
      1758: goto B1758;
      1771: goto B1771;
      1773: goto B1773;
    else D.Trap('invalid continuation') end;
  B1758:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(2)] := 65535;
    PC := 1771;
    D.Enter(11,D.Frame^);
    Exit;
  B1771:
    PC := 1773;
    D.Enter(16,D.Frame^);
    Exit;
  B1773:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    68..83: Routine1;
    84..122: Routine2;
    152..179: Routine3;
    180..251: Routine4;
    254..258: Routine7;
    260..307: Routine9;
    312..338: Routine8;
    340..727: Routine5;
    732..732: Routine6;
    737..846: Routine10;
    847..1062: Routine11;
    1063..1063: Routine12;
    1101..1123: Routine13;
    1183..1355: Routine14;
    1357..1592: Routine15;
    1594..1752: Routine16;
    1758..1773: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
