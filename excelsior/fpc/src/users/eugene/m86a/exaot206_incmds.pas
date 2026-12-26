unit ExAot206_inCmds;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inCmds.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init206(var Image: TCodeModule);
procedure Run206(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init206(var Image: TCodeModule);
  const DataBytes: array[0..883] of Byte = (
    105,110,67,109,100,115,0,0,136,0,0,0,0,0,0,0,40,0,0,0,8,0,0,0,48,0,0,0,32,0,0,0,
    56,0,0,0,136,0,0,0,16,0,0,0,24,0,0,0,8,0,0,0,48,0,0,0,32,0,0,0,56,0,0,0,
    115,116,97,99,107,58,92,110,0,0,0,0,37,100,32,0,100,120,32,97,120,92,110,0,98,120,32,99,120,92,110,0,
    115,97,118,101,92,110,0,0,46,46,46,46,46,46,46,92,110,0,0,0,75,3,0,0,85,3,0,0,118,3,0,0,
    95,3,0,0,10,3,0,0,20,3,0,0,53,3,0,0,30,3,0,0,243,7,0,0,61,8,0,0,131,9,0,0,
    139,8,0,0,197,7,0,0,207,7,0,0,123,7,0,0,133,7,0,0,24,7,0,0,71,7,0,0,35,7,0,0,
    162,6,0,0,177,6,0,0,239,6,0,0,192,6,0,0,146,10,0,0,213,10,0,0,103,12,0,0,66,11,0,0,
    68,10,0,0,81,10,0,0,123,10,0,0,94,10,0,0,103,101,110,32,97,99,99,101,115,115,44,32,97,109,32,61,
    32,37,100,92,110,0,0,0,180,18,0,0,46,16,0,0,54,16,0,0,110,16,0,0,110,16,0,0,161,16,0,0,
    46,16,0,0,46,16,0,0,87,17,0,0,191,18,0,0,161,16,0,0,161,16,0,0,161,16,0,0,191,18,0,0,
    16,20,0,0,27,20,0,0,60,20,0,0,38,20,0,0,206,19,0,0,217,19,0,0,250,19,0,0,228,19,0,0,
    196,20,0,0,212,20,0,0,10,21,0,0,230,20,0,0,106,20,0,0,122,20,0,0,176,20,0,0,140,20,0,0,
    65,24,0,0,77,24,0,0,101,24,0,0,89,24,0,0,6,24,0,0,18,24,0,0,42,24,0,0,30,24,0,0,
    108,111,97,100,32,97,100,114,44,32,109,111,100,101,32,37,100,92,110,0,169,26,0,0,205,26,0,0,205,26,0,0,
    152,27,0,0,205,26,0,0,152,27,0,0,169,28,0,0,116,29,0,0,152,27,0,0,152,27,0,0,152,27,0,0,
    116,29,0,0,98,30,0,0,113,30,0,0,176,30,0,0,128,30,0,0,229,30,0,0,8,31,0,0,140,31,0,0,
    43,31,0,0,193,31,0,0,228,31,0,0,93,32,0,0,7,32,0,0,105,100,105,118,49,0,0,0,105,100,105,118,
    50,0,0,0,105,100,105,118,52,0,0,0,238,32,0,0,248,32,0,0,13,33,0,0,2,33,0,0,105,109,117,108,
    52,0,0,0,19,34,0,0,15,34,0,0,15,34,0,0,9,34,0,0,15,34,0,0,15,34,0,0,15,34,0,0,
    15,34,0,0,9,34,0,0,9,34,0,0,220,35,0,0,216,35,0,0,216,35,0,0,210,35,0,0,216,35,0,0,
    216,35,0,0,216,35,0,0,216,35,0,0,210,35,0,0,210,35,0,0,117,43,0,0,66,2,0,0,60,1,0,0,
    26,16,0,0,113,4,0,0,124,19,0,0,91,21,0,0,116,22,0,0,220,22,0,0,151,15,0,0,141,23,0,0,
    138,37,0,0,155,19,0,0,152,37,0,0,49,39,0,0,220,23,0,0,45,39,0,0,122,3,0,0,59,23,0,0,
    82,23,0,0,90,23,0,0,96,26,0,0,246,33,0,0,191,35,0,0,136,38,0,0,29,33,0,0,129,32,0,0,
    106,39,0,0,22,41,0,0,185,42,0,0,200,0,0,0,218,2,0,0,225,2,0,0,111,5,0,0,4,5,0,0,
    139,9,0,0,243,9,0,0,107,12,0,0,194,12,0,0,209,12,0,0,102,13,0,0,127,14,0,0,64,20,0,0,
    14,21,0,0,116,24,0,0,100,25,0,0,50,30,0,0,180,30,0,0,144,31,0,0,97,32,0,0,6,0,0,0,
    100,0,0,0,5,0,0,0,100,0,0,0,2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inCmds'; Path := Name+'.pas';
    Pool := 165; Procs := 50; Code := Procs;
    Multi := 3; Extra := 204;
    Globals := 17; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 212;
    Imports[2].Target := 208;
    Imports[3].Target := 211;
    Imports[4].Target := 209;
    Imports[5].Target := 216;
    Imports[6].Target := 232;
    Imports[7].Target := 227;
    Imports[8].Target := 233;
  end end;

procedure Run206(var PC: Integer; const D: TDirectContext);
  procedure Routine30;
  label B200, B212, B223, B240, B252, B262, B264, B274, B284, B286, B296, B305, B315;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      200: goto B200;
      212: goto B212;
      223: goto B223;
      240: goto B240;
      252: goto B252;
      262: goto B262;
      264: goto B264;
      274: goto B274;
      284: goto B284;
      286: goto B286;
      296: goto B296;
      305: goto B305;
      315: goto B315;
    else D.Trap('invalid continuation') end;
  B200:
    D.Reserve(2);
    v1 := D.Pool()+16;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 212;
    D.Invoke(D.Target(9),5);
    Exit;
  B212:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(305); goto B305 end else begin D.Step(223); goto B223 end;
  B223:
    v1 := D.Pool()+19;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 240;
    D.Invoke(D.Target(9),5);
    Exit;
  B240:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(264); goto B264 end else begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Pool()+20;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 262;
    D.Invoke(D.Target(9),5);
    Exit;
  B262:
    begin D.Step(296); goto B296 end;
  B264:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(286); goto B286 end else begin D.Step(274); goto B274 end;
  B274:
    v1 := D.Pool()+22;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 284;
    D.Invoke(D.Target(9),5);
    Exit;
  B284:
    begin D.Step(296); goto B296 end;
  B286:
    v1 := D.Pool()+24;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 296;
    D.Invoke(D.Target(9),5);
    Exit;
  B296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(223); goto B223 end else begin D.Step(305); goto B305 end;
  B305:
    v1 := D.Pool()+26;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 315;
    D.Invoke(D.Target(9),5);
    Exit;
  B315:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B316, B324, B327, B331, B336, B343, B345, B363, B373, B381, B388, B390, B408, B418, B428, B433, B438, B463, B466, B468, B478, B486, B493, B495, B513, B523, B533, B538, B543, B568, B571, B573;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      316: goto B316;
      324: goto B324;
      327: goto B327;
      331: goto B331;
      336: goto B336;
      343: goto B343;
      345: goto B345;
      363: goto B363;
      373: goto B373;
      381: goto B381;
      388: goto B388;
      390: goto B390;
      408: goto B408;
      418: goto B418;
      428: goto B428;
      433: goto B433;
      438: goto B438;
      463: goto B463;
      466: goto B466;
      468: goto B468;
      478: goto B478;
      486: goto B486;
      493: goto B493;
      495: goto B495;
      513: goto B513;
      523: goto B523;
      533: goto B533;
      538: goto B538;
      543: goto B543;
      568: goto B568;
      571: goto B571;
      573: goto B573;
    else D.Trap('invalid continuation') end;
  B316:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(327); goto B327 end else begin D.Step(324); goto B324 end;
  B324:
    D.Trap('TRAP 72');
    Exit;
  B327:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(343); goto B343 end end else begin D.Step(336); goto B336 end;
  B336:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Argument();
    if v1=0 then begin D.Step(363); goto B363 end else begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    if (v5<0) or (v5>99) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 1;
    v6 := D.Global(4);
    Inc(D.Words[D.Check(v6)],1);
    D.ReturnFrame();
    Exit;
  B363:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(468); goto B468 end else begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(388); goto B388 end end else begin D.Step(381); goto B381 end;
  B381:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Argument();
    if v1=0 then begin D.Step(408); goto B408 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    if (v5<0) or (v5>99) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 2;
    v6 := D.Global(4);
    Inc(D.Words[D.Check(v6)],1);
    D.ReturnFrame();
    Exit;
  B408:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(463); goto B463 end else begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(433); goto B433 end else begin D.Step(428); goto B428 end;
  B428:
    D.ResultWord(83);
    PC := 433;
    D.Invoke(D.Target(3),1);
    Exit;
  B433:
    D.ResultWord(81);
    PC := 438;
    D.Invoke(D.Target(3),1);
    Exit;
  B438:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Global(4)];
    if (v7<0) or (v7>99) then D.Trap('range');
    D.Words[D.Check(Int64(v6)+(v7))] := 2;
    v8 := D.Global(4);
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  B463:
    D.Trap('TRAP 72');
    Exit;
  B466:
    begin D.Step(373); goto B373 end;
  B468:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(573); goto B573 end else begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(493); goto B493 end end else begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(493); goto B493 end;
  B493:
    v1 := D.Argument();
    if v1=0 then begin D.Step(513); goto B513 end else begin D.Step(495); goto B495 end;
  B495:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    if (v5<0) or (v5>99) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 1;
    v6 := D.Global(4);
    Inc(D.Words[D.Check(v6)],1);
    D.ReturnFrame();
    Exit;
  B513:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(568); goto B568 end else begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(538); goto B538 end else begin D.Step(533); goto B533 end;
  B533:
    D.ResultWord(82);
    PC := 538;
    D.Invoke(D.Target(3),1);
    Exit;
  B538:
    D.ResultWord(80);
    PC := 543;
    D.Invoke(D.Target(3),1);
    Exit;
  B543:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Global(4)];
    if (v7<0) or (v7>99) then D.Trap('range');
    D.Words[D.Check(Int64(v6)+(v7))] := 1;
    v8 := D.Global(4);
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  B568:
    D.Trap('TRAP 72');
    Exit;
  B571:
    begin D.Step(478); goto B478 end;
  B573:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(331); goto B331 end;
  end;
  procedure Routine1;
  label B578, B585, B588, B593, B596, B607, B612, B624, B629, B638, B643, B654, B666, B671, B683, B688, B698, B703, B715, B720, B729;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      578: goto B578;
      585: goto B585;
      588: goto B588;
      593: goto B593;
      596: goto B596;
      607: goto B607;
      612: goto B612;
      624: goto B624;
      629: goto B629;
      638: goto B638;
      643: goto B643;
      654: goto B654;
      666: goto B666;
      671: goto B671;
      683: goto B683;
      688: goto B688;
      698: goto B698;
      703: goto B703;
      715: goto B715;
      720: goto B720;
      729: goto B729;
    else D.Trap('invalid continuation') end;
  B578:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(6) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(588); goto B588 end else begin D.Step(585); goto B585 end;
  B585:
    D.Trap('TRAP 72');
    Exit;
  B588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(596); goto B596 end else begin D.Step(593); goto B593 end;
  B593:
    D.Trap('TRAP 72');
    Exit;
  B596:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(638); goto B638 end else begin D.Step(607); goto B607 end;
  B607:
    D.ResultWord(88);
    PC := 612;
    D.Invoke(D.Target(3),1);
    Exit;
  B612:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(629); goto B629 end else begin D.Step(624); goto B624 end;
  B624:
    D.ResultWord(90);
    PC := 629;
    D.Invoke(D.Target(3),1);
    Exit;
  B629:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 1;
    begin D.Step(638); goto B638 end;
  B638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(729); goto B729 end else begin D.Step(643); goto B643 end;
  B643:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(729); goto B729 end else begin D.Step(654); goto B654 end;
  B654:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(698); goto B698 end else begin D.Step(666); goto B666 end;
  B666:
    D.ResultWord(88);
    PC := 671;
    D.Invoke(D.Target(3),1);
    Exit;
  B671:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(688); goto B688 end else begin D.Step(683); goto B683 end;
  B683:
    D.ResultWord(90);
    PC := 688;
    D.Invoke(D.Target(3),1);
    Exit;
  B688:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 1;
    D.ReturnFrame();
    Exit;
  B698:
    D.ResultWord(89);
    PC := 703;
    D.Invoke(D.Target(3),1);
    Exit;
  B703:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(720); goto B720 end else begin D.Step(715); goto B715 end;
  B715:
    D.ResultWord(91);
    PC := 720;
    D.Invoke(D.Target(3),1);
    Exit;
  B720:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 2;
    begin D.Step(729); goto B729 end;
  B729:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B730, B733, B735, B736;
  var v1: LongInt;
  begin
    case PC of
      730: goto B730;
      733: goto B733;
      735: goto B735;
      736: goto B736;
    else D.Trap('invalid continuation') end;
  B730:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(1);
    PC := 733;
    D.Enter(1,D.Frame^);
    Exit;
  B733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 735;
    D.Enter(2,D.Frame^);
    Exit;
  B735:
    PC := 736;
    D.Enter(10,D.Frame^);
    Exit;
  B736:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B737, B760, B775, B778, B783, B787, B788, B793, B797, B798, B803, B807, B812, B819, B820, B821, B824, B825, B840, B843, B848, B852, B853, B858, B862, B863, B868, B872, B877, B884, B885, B886, B889;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      737: goto B737;
      760: goto B760;
      775: goto B775;
      778: goto B778;
      783: goto B783;
      787: goto B787;
      788: goto B788;
      793: goto B793;
      797: goto B797;
      798: goto B798;
      803: goto B803;
      807: goto B807;
      812: goto B812;
      819: goto B819;
      820: goto B820;
      821: goto B821;
      824: goto B824;
      825: goto B825;
      840: goto B840;
      843: goto B843;
      848: goto B848;
      852: goto B852;
      853: goto B853;
      858: goto B858;
      862: goto B862;
      863: goto B863;
      868: goto B868;
      872: goto B872;
      877: goto B877;
      884: goto B884;
      885: goto B885;
      886: goto B886;
      889: goto B889;
    else D.Trap('invalid continuation') end;
  B737:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+29;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+33;
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(825); goto B825 end else begin D.Step(760); goto B760 end;
  B760:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(820); goto B820 end else begin D.Step(775); goto B775 end;
  B775:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B778:
    D.ResultWord(176);
    PC := 783;
    D.Invoke(D.Target(3),1);
    Exit;
  B783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 787;
    D.Invoke(D.Target(3),1);
    Exit;
  B787:
    D.ReturnFrame();
    Exit;
  B788:
    D.ResultWord(184);
    PC := 793;
    D.Invoke(D.Target(3),1);
    Exit;
  B793:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 797;
    D.Invoke(D.Target(3),2);
    Exit;
  B797:
    D.ReturnFrame();
    Exit;
  B798:
    D.ResultWord(184);
    PC := 803;
    D.Invoke(D.Target(3),1);
    Exit;
  B803:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 807;
    D.Invoke(D.Target(3),2);
    Exit;
  B807:
    D.ResultWord(186);
    PC := 812;
    D.Invoke(D.Target(3),1);
    Exit;
  B812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 819;
    D.Invoke(D.Target(3),2);
    Exit;
  B819:
    D.ReturnFrame();
    Exit;
  B820:
    v1 := D.Argument();
    begin D.Step(821); goto B821 end;
  B821:
    D.Trap('TRAP 69');
    Exit;
  B824:
    D.ReturnFrame();
    Exit;
  B825:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(885); goto B885 end else begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B843:
    D.ResultWord(177);
    PC := 848;
    D.Invoke(D.Target(3),1);
    Exit;
  B848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 852;
    D.Invoke(D.Target(3),1);
    Exit;
  B852:
    D.ReturnFrame();
    Exit;
  B853:
    D.ResultWord(185);
    PC := 858;
    D.Invoke(D.Target(3),1);
    Exit;
  B858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 862;
    D.Invoke(D.Target(3),2);
    Exit;
  B862:
    D.ReturnFrame();
    Exit;
  B863:
    D.ResultWord(185);
    PC := 868;
    D.Invoke(D.Target(3),1);
    Exit;
  B868:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 872;
    D.Invoke(D.Target(3),2);
    Exit;
  B872:
    D.ResultWord(187);
    PC := 877;
    D.Invoke(D.Target(3),1);
    Exit;
  B877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 884;
    D.Invoke(D.Target(3),2);
    Exit;
  B884:
    D.ReturnFrame();
    Exit;
  B885:
    v1 := D.Argument();
    begin D.Step(886); goto B886 end;
  B886:
    D.Trap('TRAP 69');
    Exit;
  B889:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B890, B917, B918, B920, B923, B935, B947, B952, B964, B974, B976, B981, B986, B991, B1005, B1017, B1026, B1031, B1036, B1038, B1043, B1048, B1053, B1056, B1061, B1073, B1078, B1082, B1084, B1089, B1093, B1095, B1100, B1105, B1117, B1122, B1126, B1127, B1132, B1136;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      890: goto B890;
      917: goto B917;
      918: goto B918;
      920: goto B920;
      923: goto B923;
      935: goto B935;
      947: goto B947;
      952: goto B952;
      964: goto B964;
      974: goto B974;
      976: goto B976;
      981: goto B981;
      986: goto B986;
      991: goto B991;
      1005: goto B1005;
      1017: goto B1017;
      1026: goto B1026;
      1031: goto B1031;
      1036: goto B1036;
      1038: goto B1038;
      1043: goto B1043;
      1048: goto B1048;
      1053: goto B1053;
      1056: goto B1056;
      1061: goto B1061;
      1073: goto B1073;
      1078: goto B1078;
      1082: goto B1082;
      1084: goto B1084;
      1089: goto B1089;
      1093: goto B1093;
      1095: goto B1095;
      1100: goto B1100;
      1105: goto B1105;
      1117: goto B1117;
      1122: goto B1122;
      1126: goto B1126;
      1127: goto B1127;
      1132: goto B1132;
      1136: goto B1136;
    else D.Trap('invalid continuation') end;
  B890:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Global(4)];
    v9 := LongInt(Int64(v8) - (1));
    if (v9<0) or (v9>99) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+(v9))] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := Ord(v11 >= v12);
    if v13=0 then begin D.Step(918); goto B918 end else begin D.Step(917); goto B917 end;
  B917:
    D.ReturnFrame();
    Exit;
  B918:
    D.ResultWord(1);
    PC := 920;
    D.Enter(1,D.Frame^);
    Exit;
  B920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1056); goto B1056 end else begin D.Step(923); goto B923 end;
  B923:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(1026); goto B1026 end else begin D.Step(935); goto B935 end;
  B935:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(974); goto B974 end end else begin D.Step(947); goto B947 end;
  B947:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(986); goto B986 end else begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(986); goto B986 end else begin D.Step(964); goto B964 end;
  B964:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    D.ResultWord(v5);
    begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Argument();
    if v1=0 then begin D.Step(986); goto B986 end else begin D.Step(976); goto B976 end;
  B976:
    D.ResultWord(135);
    PC := 981;
    D.Invoke(D.Target(3),1);
    Exit;
  B981:
    D.ResultWord(211);
    PC := 986;
    D.Invoke(D.Target(3),1);
    Exit;
  B986:
    D.ResultWord(145);
    PC := 991;
    D.Invoke(D.Target(3),1);
    Exit;
  B991:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 1;
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v4 > 1);
    if v5=0 then begin D.Step(1026); goto B1026 end else begin D.Step(1005); goto B1005 end;
  B1005:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(1026); goto B1026 end else begin D.Step(1017); goto B1017 end;
  B1017:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 2;
    begin D.Step(1026); goto B1026 end;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1038); goto B1038 end else begin D.Step(1031); goto B1031 end;
  B1031:
    D.ResultWord(152);
    PC := 1036;
    D.Invoke(D.Target(3),1);
    Exit;
  B1036:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(1038); goto B1038 end;
  B1038:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1043); goto B1043 end;
  B1043:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1048); goto B1048 end;
  B1048:
    D.ResultWord(153);
    PC := 1053;
    D.Invoke(D.Target(3),1);
    Exit;
  B1053:
    D.Words[D.Check(D.Frame^+6)] := 4;
    D.ReturnFrame();
    Exit;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1095); goto B1095 end else begin D.Step(1061); goto B1061 end;
  B1061:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1073); goto B1073 end;
  B1073:
    D.ResultWord(180);
    PC := 1078;
    D.Invoke(D.Target(3),1);
    Exit;
  B1078:
    D.ResultWord(0);
    PC := 1082;
    D.Invoke(D.Target(3),1);
    Exit;
  B1082:
    begin D.Step(1093); goto B1093 end;
  B1084:
    D.ResultWord(181);
    PC := 1089;
    D.Invoke(D.Target(3),1);
    Exit;
  B1089:
    D.ResultWord(0);
    PC := 1093;
    D.Invoke(D.Target(3),1);
    Exit;
  B1093:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1100); goto B1100 end;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1105); goto B1105 end;
  B1105:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(1127); goto B1127 end else begin D.Step(1117); goto B1117 end;
  B1117:
    D.ResultWord(186);
    PC := 1122;
    D.Invoke(D.Target(3),1);
    Exit;
  B1122:
    D.ResultWord(0);
    PC := 1126;
    D.Invoke(D.Target(3),2);
    Exit;
  B1126:
    D.ReturnFrame();
    Exit;
  B1127:
    D.ResultWord(187);
    PC := 1132;
    D.Invoke(D.Target(3),1);
    Exit;
  B1132:
    D.ResultWord(0);
    PC := 1136;
    D.Invoke(D.Target(3),2);
    Exit;
  B1136:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1137, B1147, B1150, B1152, B1160, B1163, B1167, B1176, B1185, B1193, B1202, B1214, B1220, B1224, B1225, B1231, B1235, B1242, B1243, B1249, B1254, B1256, B1265, B1269, B1270, B1279, B1283;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1137: goto B1137;
      1147: goto B1147;
      1150: goto B1150;
      1152: goto B1152;
      1160: goto B1160;
      1163: goto B1163;
      1167: goto B1167;
      1176: goto B1176;
      1185: goto B1185;
      1193: goto B1193;
      1202: goto B1202;
      1214: goto B1214;
      1220: goto B1220;
      1224: goto B1224;
      1225: goto B1225;
      1231: goto B1231;
      1235: goto B1235;
      1242: goto B1242;
      1243: goto B1243;
      1249: goto B1249;
      1254: goto B1254;
      1256: goto B1256;
      1265: goto B1265;
      1269: goto B1269;
      1270: goto B1270;
      1279: goto B1279;
      1283: goto B1283;
    else D.Trap('invalid continuation') end;
  B1137:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(76) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(1150); goto B1150 end end else begin D.Step(1147); goto B1147 end;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2);
    D.ResultWord(v2);
    begin D.Step(1150); goto B1150 end;
  B1150:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1163); goto B1163 end end else begin D.Step(1152); goto B1152 end;
  B1152:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(435) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(1163); goto B1163 end end else begin D.Step(1160); goto B1160 end;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 3);
    D.ResultWord(v2);
    begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(1176); goto B1176 end else begin D.Step(1167); goto B1167 end;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1176;
    D.Invoke(D.Target(3),1);
    Exit;
  B1176:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v4);
    PC := 1193;
    D.Invoke(D.Target(3),1);
    Exit;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1202); goto B1202 end;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1214); goto B1214 end;
  B1214:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(6) + (v1));
    D.ResultWord(v2);
    PC := 1220;
    D.Invoke(D.Target(3),1);
    Exit;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1224;
    D.Invoke(D.Target(3),2);
    Exit;
  B1224:
    D.ReturnFrame();
    Exit;
  B1225:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 <> 6);
    if v2=0 then begin D.Step(1243); goto B1243 end else begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1243); goto B1243 end else begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1242;
    D.Invoke(D.Target(3),1);
    Exit;
  B1242:
    D.ReturnFrame();
    Exit;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 128);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1254); goto B1254 end end else begin D.Step(1249); goto B1249 end;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Check(Int64(v3)+64);
    D.ResultWord(v4);
    PC := 1265;
    D.Invoke(D.Target(3),1);
    Exit;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1269;
    D.Invoke(D.Target(3),1);
    Exit;
  B1269:
    D.ReturnFrame();
    Exit;
  B1270:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Check(Int64(v3)+128);
    D.ResultWord(v4);
    PC := 1279;
    D.Invoke(D.Target(3),1);
    Exit;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1283;
    D.Invoke(D.Target(3),2);
    Exit;
  B1283:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B1284, B1300, B1306, B1310, B1311, B1318, B1327, B1331, B1332, B1338, B1342, B1349, B1350, B1356, B1361, B1363, B1372, B1376, B1377, B1386, B1390;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1284: goto B1284;
      1300: goto B1300;
      1306: goto B1306;
      1310: goto B1310;
      1311: goto B1311;
      1318: goto B1318;
      1327: goto B1327;
      1331: goto B1331;
      1332: goto B1332;
      1338: goto B1338;
      1342: goto B1342;
      1349: goto B1349;
      1350: goto B1350;
      1356: goto B1356;
      1361: goto B1361;
      1363: goto B1363;
      1372: goto B1372;
      1376: goto B1376;
      1377: goto B1377;
      1386: goto B1386;
      1390: goto B1390;
    else D.Trap('invalid continuation') end;
  B1284:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (65535);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 = 8);
    if v7=0 then begin D.Step(1311); goto B1311 end else begin D.Step(1300); goto B1300 end;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(6) + (v1));
    D.ResultWord(v2);
    PC := 1306;
    D.Invoke(D.Target(3),1);
    Exit;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1310;
    D.Invoke(D.Target(3),2);
    Exit;
  B1310:
    D.ReturnFrame();
    Exit;
  B1311:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 6);
    if v4=0 then begin D.Step(1332); goto B1332 end else begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Check(Int64(v4)+128);
    D.ResultWord(v5);
    PC := 1327;
    D.Invoke(D.Target(3),1);
    Exit;
  B1327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1331;
    D.Invoke(D.Target(3),2);
    Exit;
  B1331:
    D.ReturnFrame();
    Exit;
  B1332:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1338); goto B1338 end;
  B1338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1342); goto B1342 end;
  B1342:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    PC := 1349;
    D.Invoke(D.Target(3),1);
    Exit;
  B1349:
    D.ReturnFrame();
    Exit;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 128);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1361); goto B1361 end end else begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(1361); goto B1361 end;
  B1361:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1377); goto B1377 end else begin D.Step(1363); goto B1363 end;
  B1363:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Check(Int64(v4)+64);
    D.ResultWord(v5);
    PC := 1372;
    D.Invoke(D.Target(3),1);
    Exit;
  B1372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1376;
    D.Invoke(D.Target(3),1);
    Exit;
  B1376:
    D.ReturnFrame();
    Exit;
  B1377:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Check(Int64(v4)+128);
    D.ResultWord(v5);
    PC := 1386;
    D.Invoke(D.Target(3),1);
    Exit;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1390;
    D.Invoke(D.Target(3),2);
    Exit;
  B1390:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1391, B1421, B1431, B1434, B1437, B1443, B1446, B1448, B1455, B1458, B1482, B1486, B1488, B1493, B1498, B1501, B1519, B1525, B1528, B1537, B1543, B1552, B1557, B1560, B1564, B1566, B1570, B1573, B1582, B1585, B1602, B1606, B1608, B1614, B1621, B1628, B1635, B1638, B1647, B1653, B1662, B1663, B1669, B1674, B1677, B1686, B1695, B1698, B1703, B1707, B1712, B1713, B1718, B1722, B1727, B1728, B1733, B1737, B1742, B1745, B1754, B1759, B1765, B1773, B1774, B1775, B1778, B1779, B1785, B1789, B1792, B1795, B1804, B1813, B1816, B1821, B1826, B1827, B1832, B1839, B1842, B1851, B1856, B1861, B1862, B1863, B1866, B1867, B1873, B1879, B1885, B1891, B1894, B1903, B1912, B1915;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1391: goto B1391;
      1421: goto B1421;
      1431: goto B1431;
      1434: goto B1434;
      1437: goto B1437;
      1443: goto B1443;
      1446: goto B1446;
      1448: goto B1448;
      1455: goto B1455;
      1458: goto B1458;
      1482: goto B1482;
      1486: goto B1486;
      1488: goto B1488;
      1493: goto B1493;
      1498: goto B1498;
      1501: goto B1501;
      1519: goto B1519;
      1525: goto B1525;
      1528: goto B1528;
      1537: goto B1537;
      1543: goto B1543;
      1552: goto B1552;
      1557: goto B1557;
      1560: goto B1560;
      1564: goto B1564;
      1566: goto B1566;
      1570: goto B1570;
      1573: goto B1573;
      1582: goto B1582;
      1585: goto B1585;
      1602: goto B1602;
      1606: goto B1606;
      1608: goto B1608;
      1614: goto B1614;
      1621: goto B1621;
      1628: goto B1628;
      1635: goto B1635;
      1638: goto B1638;
      1647: goto B1647;
      1653: goto B1653;
      1662: goto B1662;
      1663: goto B1663;
      1669: goto B1669;
      1674: goto B1674;
      1677: goto B1677;
      1686: goto B1686;
      1695: goto B1695;
      1698: goto B1698;
      1703: goto B1703;
      1707: goto B1707;
      1712: goto B1712;
      1713: goto B1713;
      1718: goto B1718;
      1722: goto B1722;
      1727: goto B1727;
      1728: goto B1728;
      1733: goto B1733;
      1737: goto B1737;
      1742: goto B1742;
      1745: goto B1745;
      1754: goto B1754;
      1759: goto B1759;
      1765: goto B1765;
      1773: goto B1773;
      1774: goto B1774;
      1775: goto B1775;
      1778: goto B1778;
      1779: goto B1779;
      1785: goto B1785;
      1789: goto B1789;
      1792: goto B1792;
      1795: goto B1795;
      1804: goto B1804;
      1813: goto B1813;
      1816: goto B1816;
      1821: goto B1821;
      1826: goto B1826;
      1827: goto B1827;
      1832: goto B1832;
      1839: goto B1839;
      1842: goto B1842;
      1851: goto B1851;
      1856: goto B1856;
      1861: goto B1861;
      1862: goto B1862;
      1863: goto B1863;
      1866: goto B1866;
      1867: goto B1867;
      1873: goto B1873;
      1879: goto B1879;
      1885: goto B1885;
      1891: goto B1891;
      1894: goto B1894;
      1903: goto B1903;
      1912: goto B1912;
      1915: goto B1915;
    else D.Trap('invalid continuation') end;
  B1391:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Pool()+37;
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Pool()+41;
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Pool()+43;
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Pool()+45;
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Pool()+48;
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.ResultWord(0); begin D.Step(1431); goto B1431 end end else begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(65536) - (v3));
    v5 := Ord(v1 <= v4);
    D.ResultWord(v5);
    begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1437); goto B1437 end else begin D.Step(1434); goto B1434 end;
  B1434:
    D.Trap('TRAP 72');
    Exit;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(76) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(1446); goto B1446 end end else begin D.Step(1443); goto B1443 end;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2);
    D.ResultWord(v2);
    begin D.Step(1446); goto B1446 end;
  B1446:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1458); goto B1458 end end else begin D.Step(1448); goto B1448 end;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(435) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(1458); goto B1458 end end else begin D.Step(1455); goto B1455 end;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 3);
    D.ResultWord(v2);
    begin D.Step(1458); goto B1458 end;
  B1458:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Pool()+9;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v8<0) or (v8>6) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := Ord(v11=0);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(1486); goto B1486 end end else begin D.Step(1482); goto B1482 end;
  B1482:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(1486); goto B1486 end;
  B1486:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1663); goto B1663 end else begin D.Step(1488); goto B1488 end;
  B1488:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1501); goto B1501 end end else begin D.Step(1493); goto B1493 end;
  B1493:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1501); goto B1501 end end else begin D.Step(1498); goto B1498 end;
  B1498:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 8);
    D.ResultWord(v2);
    begin D.Step(1501); goto B1501 end;
  B1501:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 > 1);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6=0);
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := Ord(v11 > 2);
    if v12=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1519); goto B1519 end;
  B1519:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1528); goto B1528 end;
  B1528:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1537;
    D.Invoke(D.Target(3),1);
    Exit;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1543;
    D.Invoke(D.Target(3),1);
    Exit;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1552;
    D.Enter(34,D.Frame^);
    Exit;
  B1552:
    D.ResultWord(117);
    PC := 1557;
    D.Invoke(D.Target(3),1);
    Exit;
  B1557:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1566); goto B1566 end else begin D.Step(1560); goto B1560 end;
  B1560:
    D.ResultWord(5);
    PC := 1564;
    D.Invoke(D.Target(3),1);
    Exit;
  B1564:
    begin D.Step(1570); goto B1570 end;
  B1566:
    D.ResultWord(4);
    PC := 1570;
    D.Invoke(D.Target(3),1);
    Exit;
  B1570:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1573); goto B1573 end;
  B1573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1582;
    D.Invoke(D.Target(3),1);
    Exit;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(1608); goto B1608 end else begin D.Step(1585); goto B1585 end;
  B1585:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 1);
    v4 := LongInt(Int64(160) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 = 1);
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    PC := 1602;
    D.Invoke(D.Target(3),1);
    Exit;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1606;
    D.Invoke(D.Target(3),2);
    Exit;
  B1606:
    begin D.Step(1621); goto B1621 end;
  B1608:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1614;
    D.Invoke(D.Target(3),1);
    Exit;
  B1614:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1621;
    D.Enter(34,D.Frame^);
    Exit;
  B1621:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 2);
    if v3=0 then begin PC := 2442; Exit end else begin D.Step(1628); goto B1628 end;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin PC := 2442; Exit end else begin D.Step(1635); goto B1635 end;
  B1635:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1647); goto B1647 end else begin D.Step(1638); goto B1638 end;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1647;
    D.Invoke(D.Target(3),1);
    Exit;
  B1647:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1653;
    D.Invoke(D.Target(3),1);
    Exit;
  B1653:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1662;
    D.Enter(34,D.Frame^);
    Exit;
  B1662:
    D.ReturnFrame();
    Exit;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1779); goto B1779 end else begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1779); goto B1779 end else begin D.Step(1674); goto B1674 end;
  B1674:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1686); goto B1686 end else begin D.Step(1677); goto B1677 end;
  B1677:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1686;
    D.Invoke(D.Target(3),1);
    Exit;
  B1686:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1774); goto B1774 end else begin D.Step(1695); goto B1695 end;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1698:
    D.ResultWord(198);
    PC := 1703;
    D.Invoke(D.Target(3),1);
    Exit;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1707;
    D.Enter(34,D.Frame^);
    Exit;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1712;
    D.Invoke(D.Target(3),1);
    Exit;
  B1712:
    D.ReturnFrame();
    Exit;
  B1713:
    D.ResultWord(199);
    PC := 1718;
    D.Invoke(D.Target(3),1);
    Exit;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1722;
    D.Enter(34,D.Frame^);
    Exit;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1727;
    D.Invoke(D.Target(3),2);
    Exit;
  B1727:
    D.ReturnFrame();
    Exit;
  B1728:
    D.ResultWord(199);
    PC := 1733;
    D.Invoke(D.Target(3),1);
    Exit;
  B1733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1737;
    D.Enter(34,D.Frame^);
    Exit;
  B1737:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1742;
    D.Invoke(D.Target(3),2);
    Exit;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1754); goto B1754 end else begin D.Step(1745); goto B1745 end;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1754;
    D.Invoke(D.Target(3),1);
    Exit;
  B1754:
    D.ResultWord(199);
    PC := 1759;
    D.Invoke(D.Target(3),1);
    Exit;
  B1759:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1765;
    D.Enter(34,D.Frame^);
    Exit;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    D.ResultWord(v3);
    PC := 1773;
    D.Invoke(D.Target(3),2);
    Exit;
  B1773:
    D.ReturnFrame();
    Exit;
  B1774:
    v1 := D.Argument();
    begin D.Step(1775); goto B1775 end;
  B1775:
    D.Trap('TRAP 69');
    Exit;
  B1778:
    D.ReturnFrame();
    Exit;
  B1779:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1867); goto B1867 end else begin D.Step(1785); goto B1785 end;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1792); goto B1792 end else begin D.Step(1789); goto B1789 end;
  B1789:
    D.Trap('TRAP 72');
    Exit;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1804); goto B1804 end else begin D.Step(1795); goto B1795 end;
  B1795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1804;
    D.Invoke(D.Target(3),1);
    Exit;
  B1804:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1862); goto B1862 end else begin D.Step(1813); goto B1813 end;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1816:
    D.ResultWord(255);
    PC := 1821;
    D.Invoke(D.Target(3),1);
    Exit;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(48);
    D.ResultWord(v1);
    PC := 1826;
    D.Enter(34,D.Frame^);
    Exit;
  B1826:
    D.ReturnFrame();
    Exit;
  B1827:
    D.ResultWord(255);
    PC := 1832;
    D.Invoke(D.Target(3),1);
    Exit;
  B1832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(48);
    D.ResultWord(v2);
    PC := 1839;
    D.Enter(34,D.Frame^);
    Exit;
  B1839:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1851); goto B1851 end else begin D.Step(1842); goto B1842 end;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1851;
    D.Invoke(D.Target(3),1);
    Exit;
  B1851:
    D.ResultWord(255);
    PC := 1856;
    D.Invoke(D.Target(3),1);
    Exit;
  B1856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(48);
    D.ResultWord(v1);
    PC := 1861;
    D.Enter(34,D.Frame^);
    Exit;
  B1861:
    D.ReturnFrame();
    Exit;
  B1862:
    v1 := D.Argument();
    begin D.Step(1863); goto B1863 end;
  B1863:
    D.Trap('TRAP 69');
    Exit;
  B1866:
    D.ReturnFrame();
    Exit;
  B1867:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin PC := 1940; Exit end else begin D.Step(1873); goto B1873 end;
  B1873:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin PC := 1940; Exit end else begin D.Step(1879); goto B1879 end;
  B1879:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 < 4);
    if v3=0 then begin PC := 1940; Exit end else begin D.Step(1885); goto B1885 end;
  B1885:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin PC := 1940; Exit end else begin D.Step(1891); goto B1891 end;
  B1891:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1903); goto B1903 end else begin D.Step(1894); goto B1894 end;
  B1894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1903;
    D.Invoke(D.Target(3),1);
    Exit;
  B1903:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin PC := 1935; Exit end else begin D.Step(1912); goto B1912 end;
  B1912:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1915:
    D.ResultWord(254);
    PC := 1920;
    D.Invoke(D.Target(3),1);
    Exit;
  end;
  procedure Routine33_1;
  label B1920, B1924, B1925, B1930, B1934, B1935, B1939, B1940, B1946, B1952, B1958, B1964, B1967, B1976, B1985, B1989, B1994, B1998, B1999, B2004, B2008, B2009, B2013, B2014, B2021, B2031, B2035, B2041, B2049, B2050, B2056, B2064, B2065, B2071, B2081, B2082, B2085, B2094, B2099, B2103, B2108, B2109, B2115, B2124, B2125, B2131, B2140, B2141, B2147, B2159, B2160, B2163, B2172, B2177, B2181, B2186, B2187, B2193, B2196, B2205, B2210, B2216, B2224, B2229, B2232, B2236, B2245, B2247, B2251, B2256, B2260, B2265, B2266, B2272, B2282, B2288, B2298, B2304, B2317, B2320, B2329, B2334, B2338, B2343, B2349, B2360, B2361, B2367, B2378, B2379, B2385, B2401, B2402, B2405, B2414, B2419;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1920: goto B1920;
      1924: goto B1924;
      1925: goto B1925;
      1930: goto B1930;
      1934: goto B1934;
      1935: goto B1935;
      1939: goto B1939;
      1940: goto B1940;
      1946: goto B1946;
      1952: goto B1952;
      1958: goto B1958;
      1964: goto B1964;
      1967: goto B1967;
      1976: goto B1976;
      1985: goto B1985;
      1989: goto B1989;
      1994: goto B1994;
      1998: goto B1998;
      1999: goto B1999;
      2004: goto B2004;
      2008: goto B2008;
      2009: goto B2009;
      2013: goto B2013;
      2014: goto B2014;
      2021: goto B2021;
      2031: goto B2031;
      2035: goto B2035;
      2041: goto B2041;
      2049: goto B2049;
      2050: goto B2050;
      2056: goto B2056;
      2064: goto B2064;
      2065: goto B2065;
      2071: goto B2071;
      2081: goto B2081;
      2082: goto B2082;
      2085: goto B2085;
      2094: goto B2094;
      2099: goto B2099;
      2103: goto B2103;
      2108: goto B2108;
      2109: goto B2109;
      2115: goto B2115;
      2124: goto B2124;
      2125: goto B2125;
      2131: goto B2131;
      2140: goto B2140;
      2141: goto B2141;
      2147: goto B2147;
      2159: goto B2159;
      2160: goto B2160;
      2163: goto B2163;
      2172: goto B2172;
      2177: goto B2177;
      2181: goto B2181;
      2186: goto B2186;
      2187: goto B2187;
      2193: goto B2193;
      2196: goto B2196;
      2205: goto B2205;
      2210: goto B2210;
      2216: goto B2216;
      2224: goto B2224;
      2229: goto B2229;
      2232: goto B2232;
      2236: goto B2236;
      2245: goto B2245;
      2247: goto B2247;
      2251: goto B2251;
      2256: goto B2256;
      2260: goto B2260;
      2265: goto B2265;
      2266: goto B2266;
      2272: goto B2272;
      2282: goto B2282;
      2288: goto B2288;
      2298: goto B2298;
      2304: goto B2304;
      2317: goto B2317;
      2320: goto B2320;
      2329: goto B2329;
      2334: goto B2334;
      2338: goto B2338;
      2343: goto B2343;
      2349: goto B2349;
      2360: goto B2360;
      2361: goto B2361;
      2367: goto B2367;
      2378: goto B2378;
      2379: goto B2379;
      2385: goto B2385;
      2401: goto B2401;
      2402: goto B2402;
      2405: goto B2405;
      2414: goto B2414;
      2419: goto B2419;
    else D.Trap('invalid continuation') end;
  B1920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1924;
    D.Enter(34,D.Frame^);
    Exit;
  B1924:
    D.ReturnFrame();
    Exit;
  B1925:
    D.ResultWord(255);
    PC := 1930;
    D.Invoke(D.Target(3),1);
    Exit;
  B1930:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1934;
    D.Enter(34,D.Frame^);
    Exit;
  B1934:
    D.ReturnFrame();
    Exit;
  B1935:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1939:
    D.ReturnFrame();
    Exit;
  B1940:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2014); goto B2014 end else begin D.Step(1946); goto B1946 end;
  B1946:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2014); goto B2014 end else begin D.Step(1952); goto B1952 end;
  B1952:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 < 4);
    if v3=0 then begin D.Step(2014); goto B2014 end else begin D.Step(1958); goto B1958 end;
  B1958:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2014); goto B2014 end else begin D.Step(1964); goto B1964 end;
  B1964:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1967); goto B1967 end;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 1976;
    D.Invoke(D.Target(3),1);
    Exit;
  B1976:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2009); goto B2009 end else begin D.Step(1985); goto B1985 end;
  B1985:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1989:
    D.ResultWord(254);
    PC := 1994;
    D.Invoke(D.Target(3),1);
    Exit;
  B1994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 1998;
    D.Enter(34,D.Frame^);
    Exit;
  B1998:
    D.ReturnFrame();
    Exit;
  B1999:
    D.ResultWord(255);
    PC := 2004;
    D.Invoke(D.Target(3),1);
    Exit;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 2008;
    D.Enter(34,D.Frame^);
    Exit;
  B2008:
    D.ReturnFrame();
    Exit;
  B2009:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2013:
    D.ReturnFrame();
    Exit;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin PC := 2439; Exit end else begin D.Step(2021); goto B2021 end;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin PC := 2434; Exit end else begin D.Step(2031); goto B2031 end;
  B2031:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2035:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2050); goto B2050 end else begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (255);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2050); goto B2050 end else begin D.Step(2049); goto B2049 end;
  B2049:
    D.ReturnFrame();
    Exit;
  B2050:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2065); goto B2065 end else begin D.Step(2056); goto B2056 end;
  B2056:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (255);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2065); goto B2065 end else begin D.Step(2064); goto B2064 end;
  B2064:
    D.ReturnFrame();
    Exit;
  B2065:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2082); goto B2082 end else begin D.Step(2071); goto B2071 end;
  B2071:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (255);
    v4 := Ord(v3 = 255);
    if v4=0 then begin D.Step(2082); goto B2082 end else begin D.Step(2081); goto B2081 end;
  B2081:
    D.ReturnFrame();
    Exit;
  B2082:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2094); goto B2094 end else begin D.Step(2085); goto B2085 end;
  B2085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 2094;
    D.Invoke(D.Target(3),1);
    Exit;
  B2094:
    D.ResultWord(128);
    PC := 2099;
    D.Invoke(D.Target(3),1);
    Exit;
  B2099:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2103;
    D.Enter(34,D.Frame^);
    Exit;
  B2103:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2108;
    D.Invoke(D.Target(3),1);
    Exit;
  B2108:
    D.ReturnFrame();
    Exit;
  B2109:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2125); goto B2125 end else begin D.Step(2115); goto B2115 end;
  B2115:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (65535);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2125); goto B2125 end else begin D.Step(2124); goto B2124 end;
  B2124:
    D.ReturnFrame();
    Exit;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2141); goto B2141 end else begin D.Step(2131); goto B2131 end;
  B2131:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (65535);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2141); goto B2141 end else begin D.Step(2140); goto B2140 end;
  B2140:
    D.ReturnFrame();
    Exit;
  B2141:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2160); goto B2160 end else begin D.Step(2147); goto B2147 end;
  B2147:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (65535);
    v4 := Ord(v3 = 65535);
    if v4=0 then begin D.Step(2160); goto B2160 end else begin D.Step(2159); goto B2159 end;
  B2159:
    D.ReturnFrame();
    Exit;
  B2160:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2172); goto B2172 end else begin D.Step(2163); goto B2163 end;
  B2163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 2172;
    D.Invoke(D.Target(3),1);
    Exit;
  B2172:
    D.ResultWord(129);
    PC := 2177;
    D.Invoke(D.Target(3),1);
    Exit;
  B2177:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2181;
    D.Enter(34,D.Frame^);
    Exit;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2186;
    D.Invoke(D.Target(3),2);
    Exit;
  B2186:
    D.ReturnFrame();
    Exit;
  B2187:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(2266); goto B2266 end else begin D.Step(2193); goto B2193 end;
  B2193:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2205); goto B2205 end else begin D.Step(2196); goto B2196 end;
  B2196:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 2205;
    D.Invoke(D.Target(3),1);
    Exit;
  B2205:
    D.ResultWord(129);
    PC := 2210;
    D.Invoke(D.Target(3),1);
    Exit;
  B2210:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2216;
    D.Enter(34,D.Frame^);
    Exit;
  B2216:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    D.ResultWord(v3);
    PC := 2224;
    D.Invoke(D.Target(3),2);
    Exit;
  B2224:
    D.ResultWord(117);
    PC := 2229;
    D.Invoke(D.Target(3),1);
    Exit;
  B2229:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2247); goto B2247 end else begin D.Step(2232); goto B2232 end;
  B2232:
    D.ResultWord(7);
    PC := 2236;
    D.Invoke(D.Target(3),1);
    Exit;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 2245;
    D.Invoke(D.Target(3),1);
    Exit;
  B2245:
    begin D.Step(2251); goto B2251 end;
  B2247:
    D.ResultWord(6);
    PC := 2251;
    D.Invoke(D.Target(3),1);
    Exit;
  B2251:
    D.ResultWord(129);
    PC := 2256;
    D.Invoke(D.Target(3),1);
    Exit;
  B2256:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2260;
    D.Enter(34,D.Frame^);
    Exit;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2265;
    D.Invoke(D.Target(3),2);
    Exit;
  B2265:
    D.ReturnFrame();
    Exit;
  B2266:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2282); goto B2282 end else begin D.Step(2272); goto B2272 end;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (65535);
    v4 := Ord(v3=0);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2343); goto B2343 end else begin D.Step(2282); goto B2282 end;
  B2282:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2298); goto B2298 end else begin D.Step(2288); goto B2288 end;
  B2288:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (65535);
    v4 := Ord(v3=0);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2343); goto B2343 end else begin D.Step(2298); goto B2298 end;
  B2298:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2317); goto B2317 end else begin D.Step(2304); goto B2304 end;
  B2304:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (65535);
    v4 := Ord(v3 = 65535);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2343); goto B2343 end else begin D.Step(2317); goto B2317 end;
  B2317:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2320); goto B2320 end;
  B2320:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 2329;
    D.Invoke(D.Target(3),1);
    Exit;
  B2329:
    D.ResultWord(129);
    PC := 2334;
    D.Invoke(D.Target(3),1);
    Exit;
  B2334:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2338;
    D.Enter(34,D.Frame^);
    Exit;
  B2338:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2343;
    D.Invoke(D.Target(3),2);
    Exit;
  B2343:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2361); goto B2361 end else begin D.Step(2349); goto B2349 end;
  B2349:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (-65536);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2361); goto B2361 end else begin D.Step(2360); goto B2360 end;
  B2360:
    D.ReturnFrame();
    Exit;
  B2361:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2379); goto B2379 end else begin D.Step(2367); goto B2367 end;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (-65536);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2379); goto B2379 end else begin D.Step(2378); goto B2378 end;
  B2378:
    D.ReturnFrame();
    Exit;
  B2379:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2402); goto B2402 end else begin D.Step(2385); goto B2385 end;
  B2385:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (-65536);
    v4 := Ord(v3 = -65536);
    if v4=0 then begin D.Step(2402); goto B2402 end else begin D.Step(2401); goto B2401 end;
  B2401:
    D.ReturnFrame();
    Exit;
  B2402:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2414); goto B2414 end else begin D.Step(2405); goto B2405 end;
  B2405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 2414;
    D.Invoke(D.Target(3),1);
    Exit;
  B2414:
    D.ResultWord(129);
    PC := 2419;
    D.Invoke(D.Target(3),1);
    Exit;
  B2419:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2425;
    D.Enter(34,D.Frame^);
    Exit;
  end;
  procedure Routine33_2;
  label B2425, B2433, B2434, B2435, B2438, B2439, B2442;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2425: goto B2425;
      2433: goto B2433;
      2434: goto B2434;
      2435: goto B2435;
      2438: goto B2438;
      2439: goto B2439;
      2442: goto B2442;
    else D.Trap('invalid continuation') end;
  B2425:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    D.ResultWord(v3);
    PC := 2433;
    D.Invoke(D.Target(3),2);
    Exit;
  B2433:
    D.ReturnFrame();
    Exit;
  B2434:
    v1 := D.Argument();
    begin D.Step(2435); goto B2435 end;
  B2435:
    D.Trap('TRAP 69');
    Exit;
  B2438:
    D.ReturnFrame();
    Exit;
  B2439:
    D.Trap('TRAP 72');
    Exit;
  B2442:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2443, B2453, B2458, B2462, B2467, B2476, B2482, B2487, B2494, B2500, B2501, B2506, B2510, B2515, B2524, B2530, B2535, B2542, B2546;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2443: goto B2443;
      2453: goto B2453;
      2458: goto B2458;
      2462: goto B2462;
      2467: goto B2467;
      2476: goto B2476;
      2482: goto B2482;
      2487: goto B2487;
      2494: goto B2494;
      2500: goto B2500;
      2501: goto B2501;
      2506: goto B2506;
      2510: goto B2510;
      2515: goto B2515;
      2524: goto B2524;
      2530: goto B2530;
      2535: goto B2535;
      2542: goto B2542;
      2546: goto B2546;
    else D.Trap('invalid continuation') end;
  B2443:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(2),14);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2501); goto B2501 end else begin D.Step(2453); goto B2453 end;
  B2453:
    D.ResultWord(121);
    PC := 2458;
    D.Invoke(D.Target(3),1);
    Exit;
  B2458:
    D.ResultWord(8);
    PC := 2462;
    D.Invoke(D.Target(3),1);
    Exit;
  B2462:
    D.ResultWord(129);
    PC := 2467;
    D.Invoke(D.Target(3),1);
    Exit;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 2476;
    D.Invoke(D.Target(3),1);
    Exit;
  B2476:
    D.ResultWord(32767);
    PC := 2482;
    D.Invoke(D.Target(3),2);
    Exit;
  B2482:
    D.ResultWord(129);
    PC := 2487;
    D.Invoke(D.Target(3),1);
    Exit;
  B2487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 2494;
    D.Invoke(D.Target(3),1);
    Exit;
  B2494:
    D.ResultWord(2048);
    PC := 2500;
    D.Invoke(D.Target(3),2);
    Exit;
  B2500:
    D.ReturnFrame();
    Exit;
  B2501:
    D.ResultWord(121);
    PC := 2506;
    D.Invoke(D.Target(3),1);
    Exit;
  B2506:
    D.ResultWord(7);
    PC := 2510;
    D.Invoke(D.Target(3),1);
    Exit;
  B2510:
    D.ResultWord(129);
    PC := 2515;
    D.Invoke(D.Target(3),1);
    Exit;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 2524;
    D.Invoke(D.Target(3),1);
    Exit;
  B2524:
    D.ResultWord(32767);
    PC := 2530;
    D.Invoke(D.Target(3),2);
    Exit;
  B2530:
    D.ResultWord(131);
    PC := 2535;
    D.Invoke(D.Target(3),1);
    Exit;
  B2535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 2542;
    D.Invoke(D.Target(3),1);
    Exit;
  B2542:
    D.ResultWord(8);
    PC := 2546;
    D.Invoke(D.Target(3),1);
    Exit;
  B2546:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2547, B2565, B2571, B2576, B2583, B2588, B2592, B2593, B2599, B2604, B2608, B2611, B2616, B2625, B2628, B2636, B2640, B2641, B2649, B2653, B2654, B2662, B2666, B2674, B2681, B2682, B2683, B2686, B2687, B2703, B2706, B2717, B2721, B2722, B2728, B2732, B2733, B2739, B2745, B2746, B2751, B2768, B2772, B2773, B2785, B2789, B2790, B2796, B2800, B2801, B2807, B2814, B2815, B2821, B2826, B2828, B2833, B2850, B2854, B2855, B2860, B2877, B2881, B2882, B2888, B2893, B2910, B2917, B2922, B2926, B2931, B2948, B2952, B2953, B2974, B2979, B2985, B2990, B2996, B3004, B3010, B3015, B3017, B3022, B3039, B3043, B3045, B3050, B3067, B3071, B3077, B3081, B3082, B3088, B3092, B3093;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2547: goto B2547;
      2565: goto B2565;
      2571: goto B2571;
      2576: goto B2576;
      2583: goto B2583;
      2588: goto B2588;
      2592: goto B2592;
      2593: goto B2593;
      2599: goto B2599;
      2604: goto B2604;
      2608: goto B2608;
      2611: goto B2611;
      2616: goto B2616;
      2625: goto B2625;
      2628: goto B2628;
      2636: goto B2636;
      2640: goto B2640;
      2641: goto B2641;
      2649: goto B2649;
      2653: goto B2653;
      2654: goto B2654;
      2662: goto B2662;
      2666: goto B2666;
      2674: goto B2674;
      2681: goto B2681;
      2682: goto B2682;
      2683: goto B2683;
      2686: goto B2686;
      2687: goto B2687;
      2703: goto B2703;
      2706: goto B2706;
      2717: goto B2717;
      2721: goto B2721;
      2722: goto B2722;
      2728: goto B2728;
      2732: goto B2732;
      2733: goto B2733;
      2739: goto B2739;
      2745: goto B2745;
      2746: goto B2746;
      2751: goto B2751;
      2768: goto B2768;
      2772: goto B2772;
      2773: goto B2773;
      2785: goto B2785;
      2789: goto B2789;
      2790: goto B2790;
      2796: goto B2796;
      2800: goto B2800;
      2801: goto B2801;
      2807: goto B2807;
      2814: goto B2814;
      2815: goto B2815;
      2821: goto B2821;
      2826: goto B2826;
      2828: goto B2828;
      2833: goto B2833;
      2850: goto B2850;
      2854: goto B2854;
      2855: goto B2855;
      2860: goto B2860;
      2877: goto B2877;
      2881: goto B2881;
      2882: goto B2882;
      2888: goto B2888;
      2893: goto B2893;
      2910: goto B2910;
      2917: goto B2917;
      2922: goto B2922;
      2926: goto B2926;
      2931: goto B2931;
      2948: goto B2948;
      2952: goto B2952;
      2953: goto B2953;
      2974: goto B2974;
      2979: goto B2979;
      2985: goto B2985;
      2990: goto B2990;
      2996: goto B2996;
      3004: goto B3004;
      3010: goto B3010;
      3015: goto B3015;
      3017: goto B3017;
      3022: goto B3022;
      3039: goto B3039;
      3043: goto B3043;
      3045: goto B3045;
      3050: goto B3050;
      3067: goto B3067;
      3071: goto B3071;
      3077: goto B3077;
      3081: goto B3081;
      3082: goto B3082;
      3088: goto B3088;
      3092: goto B3092;
      3093: goto B3093;
    else D.Trap('invalid continuation') end;
  B2547:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+52;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+56;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 = 4);
    if v7=0 then begin D.Step(2593); goto B2593 end else begin D.Step(2565); goto B2565 end;
  B2565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2583); goto B2583 end else begin D.Step(2571); goto B2571 end;
  B2571:
    D.ResultWord(104);
    PC := 2576;
    D.Invoke(D.Target(3),1);
    Exit;
  B2576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 2583;
    D.Invoke(D.Target(3),2);
    Exit;
  B2583:
    D.ResultWord(104);
    PC := 2588;
    D.Invoke(D.Target(3),1);
    Exit;
  B2588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2592;
    D.Invoke(D.Target(3),2);
    Exit;
  B2592:
    D.ReturnFrame();
    Exit;
  B2593:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2604); goto B2604 end else begin D.Step(2599); goto B2599 end;
  B2599:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2611); goto B2611 end;
  B2604:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(2611); goto B2611 end else begin D.Step(2608); goto B2608 end;
  B2608:
    D.Trap('TRAP 72');
    Exit;
  B2611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2687); goto B2687 end else begin D.Step(2616); goto B2616 end;
  B2616:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2682); goto B2682 end else begin D.Step(2625); goto B2625 end;
  B2625:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2628:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(176) + (v2));
    D.ResultWord(v3);
    PC := 2636;
    D.Invoke(D.Target(3),1);
    Exit;
  B2636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2640;
    D.Invoke(D.Target(3),1);
    Exit;
  B2640:
    D.ReturnFrame();
    Exit;
  B2641:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(184) + (v2));
    D.ResultWord(v3);
    PC := 2649;
    D.Invoke(D.Target(3),1);
    Exit;
  B2649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2653;
    D.Invoke(D.Target(3),2);
    Exit;
  B2653:
    D.ReturnFrame();
    Exit;
  B2654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(184) + (v2));
    D.ResultWord(v3);
    PC := 2662;
    D.Invoke(D.Target(3),1);
    Exit;
  B2662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2666;
    D.Invoke(D.Target(3),2);
    Exit;
  B2666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(184) + (v2));
    D.ResultWord(v3);
    PC := 2674;
    D.Invoke(D.Target(3),1);
    Exit;
  B2674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 2681;
    D.Invoke(D.Target(3),2);
    Exit;
  B2681:
    D.ReturnFrame();
    Exit;
  B2682:
    v1 := D.Argument();
    begin D.Step(2683); goto B2683 end;
  B2683:
    D.Trap('TRAP 69');
    Exit;
  B2686:
    D.ReturnFrame();
    Exit;
  B2687:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin PC := 3174; Exit end else begin D.Step(2703); goto B2703 end;
  B2703:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(2722); goto B2722 end else begin D.Step(2717); goto B2717 end;
  B2717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2722); goto B2722 end else begin D.Step(2721); goto B2721 end;
  B2721:
    D.ReturnFrame();
    Exit;
  B2722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2733); goto B2733 end else begin D.Step(2728); goto B2728 end;
  B2728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2733); goto B2733 end else begin D.Step(2732); goto B2732 end;
  B2732:
    D.ReturnFrame();
    Exit;
  B2733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2746); goto B2746 end else begin D.Step(2739); goto B2739 end;
  B2739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 255);
    if v2=0 then begin D.Step(2746); goto B2746 end else begin D.Step(2745); goto B2745 end;
  B2745:
    D.ReturnFrame();
    Exit;
  B2746:
    D.ResultWord(128);
    PC := 2751;
    D.Invoke(D.Target(3),1);
    Exit;
  B2751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 2768;
    D.Invoke(D.Target(3),1);
    Exit;
  B2768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2772;
    D.Invoke(D.Target(3),1);
    Exit;
  B2772:
    D.ReturnFrame();
    Exit;
  B2773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(2790); goto B2790 end else begin D.Step(2785); goto B2785 end;
  B2785:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2790); goto B2790 end else begin D.Step(2789); goto B2789 end;
  B2789:
    D.ReturnFrame();
    Exit;
  B2790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2801); goto B2801 end else begin D.Step(2796); goto B2796 end;
  B2796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2801); goto B2801 end else begin D.Step(2800); goto B2800 end;
  B2800:
    D.ReturnFrame();
    Exit;
  B2801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2815); goto B2815 end else begin D.Step(2807); goto B2807 end;
  B2807:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 65535);
    if v2=0 then begin D.Step(2815); goto B2815 end else begin D.Step(2814); goto B2814 end;
  B2814:
    D.ReturnFrame();
    Exit;
  B2815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2826); goto B2826 end end else begin D.Step(2821); goto B2821 end;
  B2821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(2826); goto B2826 end;
  B2826:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2855); goto B2855 end else begin D.Step(2828); goto B2828 end;
  B2828:
    D.ResultWord(131);
    PC := 2833;
    D.Invoke(D.Target(3),1);
    Exit;
  B2833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 2850;
    D.Invoke(D.Target(3),1);
    Exit;
  B2850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2854;
    D.Invoke(D.Target(3),1);
    Exit;
  B2854:
    D.ReturnFrame();
    Exit;
  B2855:
    D.ResultWord(129);
    PC := 2860;
    D.Invoke(D.Target(3),1);
    Exit;
  B2860:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 2877;
    D.Invoke(D.Target(3),1);
    Exit;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2881;
    D.Invoke(D.Target(3),2);
    Exit;
  B2881:
    D.ReturnFrame();
    Exit;
  B2882:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(2953); goto B2953 end else begin D.Step(2888); goto B2888 end;
  B2888:
    D.ResultWord(129);
    PC := 2893;
    D.Invoke(D.Target(3),1);
    Exit;
  B2893:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+9;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 2910;
    D.Invoke(D.Target(3),1);
    Exit;
  B2910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 2917;
    D.Invoke(D.Target(3),2);
    Exit;
  B2917:
    D.ResultWord(117);
    PC := 2922;
    D.Invoke(D.Target(3),1);
    Exit;
  B2922:
    D.ResultWord(4);
    PC := 2926;
    D.Invoke(D.Target(3),1);
    Exit;
  B2926:
    D.ResultWord(129);
    PC := 2931;
    D.Invoke(D.Target(3),1);
    Exit;
  B2931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 2948;
    D.Invoke(D.Target(3),1);
    Exit;
  B2948:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2952;
    D.Invoke(D.Target(3),2);
    Exit;
  B2952:
    D.ReturnFrame();
    Exit;
  B2953:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RorDWord(Cardinal(v3),16 and 31));
    v5 := v4 and (65535);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 4);
    if v8=0 then begin D.Step(2979); goto B2979 end else begin D.Step(2974); goto B2974 end;
  B2974:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3071); goto B3071 end else begin D.Step(2979); goto B2979 end;
  B2979:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2990); goto B2990 end else begin D.Step(2985); goto B2985 end;
  B2985:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3071); goto B3071 end else begin D.Step(2990); goto B2990 end;
  B2990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(3004); goto B3004 end else begin D.Step(2996); goto B2996 end;
  B2996:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 65535);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3071); goto B3071 end else begin D.Step(3004); goto B3004 end;
  B3004:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3015); goto B3015 end end else begin D.Step(3010); goto B3010 end;
  B3010:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3015); goto B3015 end;
  B3015:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3045); goto B3045 end else begin D.Step(3017); goto B3017 end;
  B3017:
    D.ResultWord(131);
    PC := 3022;
    D.Invoke(D.Target(3),1);
    Exit;
  B3022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3039;
    D.Invoke(D.Target(3),1);
    Exit;
  B3039:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3043;
    D.Invoke(D.Target(3),1);
    Exit;
  B3043:
    begin D.Step(3071); goto B3071 end;
  B3045:
    D.ResultWord(129);
    PC := 3050;
    D.Invoke(D.Target(3),1);
    Exit;
  B3050:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3067;
    D.Invoke(D.Target(3),1);
    Exit;
  B3067:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3071;
    D.Invoke(D.Target(3),2);
    Exit;
  B3071:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(3082); goto B3082 end else begin D.Step(3077); goto B3077 end;
  B3077:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3082); goto B3082 end else begin D.Step(3081); goto B3081 end;
  B3081:
    D.ReturnFrame();
    Exit;
  B3082:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3093); goto B3093 end else begin D.Step(3088); goto B3088 end;
  B3088:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3093); goto B3093 end else begin D.Step(3092); goto B3092 end;
  B3092:
    D.ReturnFrame();
    Exit;
  B3093:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin PC := 3107; Exit end else begin PC := 3099; Exit end;
  end;
  procedure Routine36_1;
  label B3099, B3106, B3107, B3113, B3118, B3120, B3125, B3142, B3146, B3147, B3152, B3169, B3173, B3174, B3175, B3178;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3099: goto B3099;
      3106: goto B3106;
      3107: goto B3107;
      3113: goto B3113;
      3118: goto B3118;
      3120: goto B3120;
      3125: goto B3125;
      3142: goto B3142;
      3146: goto B3146;
      3147: goto B3147;
      3152: goto B3152;
      3169: goto B3169;
      3173: goto B3173;
      3174: goto B3174;
      3175: goto B3175;
      3178: goto B3178;
    else D.Trap('invalid continuation') end;
  B3099:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 65535);
    if v2=0 then begin D.Step(3107); goto B3107 end else begin D.Step(3106); goto B3106 end;
  B3106:
    D.ReturnFrame();
    Exit;
  B3107:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3118); goto B3118 end end else begin D.Step(3113); goto B3113 end;
  B3113:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3118); goto B3118 end;
  B3118:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3147); goto B3147 end else begin D.Step(3120); goto B3120 end;
  B3120:
    D.ResultWord(131);
    PC := 3125;
    D.Invoke(D.Target(3),1);
    Exit;
  B3125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+9;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3142;
    D.Invoke(D.Target(3),1);
    Exit;
  B3142:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3146;
    D.Invoke(D.Target(3),1);
    Exit;
  B3146:
    D.ReturnFrame();
    Exit;
  B3147:
    D.ResultWord(129);
    PC := 3152;
    D.Invoke(D.Target(3),1);
    Exit;
  B3152:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Pool()+9;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v8);
    PC := 3169;
    D.Invoke(D.Target(3),1);
    Exit;
  B3169:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3173;
    D.Invoke(D.Target(3),2);
    Exit;
  B3173:
    D.ReturnFrame();
    Exit;
  B3174:
    v1 := D.Argument();
    begin D.Step(3175); goto B3175 end;
  B3175:
    D.Trap('TRAP 69');
    Exit;
  B3178:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3179, B3188, B3197, B3204, B3211, B3217, B3222, B3227, B3231, B3233, B3238, B3243, B3247, B3252, B3257;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3179: goto B3179;
      3188: goto B3188;
      3197: goto B3197;
      3204: goto B3204;
      3211: goto B3211;
      3217: goto B3217;
      3222: goto B3222;
      3227: goto B3227;
      3231: goto B3231;
      3233: goto B3233;
      3238: goto B3238;
      3243: goto B3243;
      3247: goto B3247;
      3252: goto B3252;
      3257: goto B3257;
    else D.Trap('invalid continuation') end;
  B3179:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(2),14);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3197); goto B3197 end else begin D.Step(3188); goto B3188 end;
  B3188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(3204); goto B3204 end;
  B3197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(3204); goto B3204 end;
  B3204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3233); goto B3233 end else begin D.Step(3211); goto B3211 end;
  B3211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(3233); goto B3233 end else begin D.Step(3217); goto B3217 end;
  B3217:
    D.ResultWord(131);
    PC := 3222;
    D.Invoke(D.Target(3),1);
    Exit;
  B3222:
    D.ResultWord(198);
    PC := 3227;
    D.Invoke(D.Target(3),1);
    Exit;
  B3227:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3231;
    D.Invoke(D.Target(3),1);
    Exit;
  B3231:
    begin D.Step(3247); goto B3247 end;
  B3233:
    D.ResultWord(129);
    PC := 3238;
    D.Invoke(D.Target(3),1);
    Exit;
  B3238:
    D.ResultWord(198);
    PC := 3243;
    D.Invoke(D.Target(3),1);
    Exit;
  B3243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3247;
    D.Invoke(D.Target(3),2);
    Exit;
  B3247:
    D.ResultWord(142);
    PC := 3252;
    D.Invoke(D.Target(3),1);
    Exit;
  B3252:
    D.ResultWord(198);
    PC := 3257;
    D.Invoke(D.Target(3),1);
    Exit;
  B3257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (32767);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3266, B3272, B3277, B3280;
  var v1: LongInt;
  begin
    case PC of
      3266: goto B3266;
      3272: goto B3272;
      3277: goto B3277;
      3280: goto B3280;
    else D.Trap('invalid continuation') end;
  B3266:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(140);
    PC := 3272;
    D.Invoke(D.Target(3),1);
    Exit;
  B3272:
    D.ResultWord(222);
    PC := 3277;
    D.Invoke(D.Target(3),1);
    Exit;
  B3277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3280;
    D.Enter(37,D.Frame^);
    Exit;
  B3280:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3281, B3291, B3294, B3298, B3304, B3311, B3317, B3329, B3334, B3338, B3342, B3343, B3348, B3353, B3357, B3360, B3361, B3366, B3371, B3375, B3380, B3386, B3398, B3403, B3407, B3411, B3412, B3417, B3422, B3426, B3429;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3281: goto B3281;
      3291: goto B3291;
      3294: goto B3294;
      3298: goto B3298;
      3304: goto B3304;
      3311: goto B3311;
      3317: goto B3317;
      3329: goto B3329;
      3334: goto B3334;
      3338: goto B3338;
      3342: goto B3342;
      3343: goto B3343;
      3348: goto B3348;
      3353: goto B3353;
      3357: goto B3357;
      3360: goto B3360;
      3361: goto B3361;
      3366: goto B3366;
      3371: goto B3371;
      3375: goto B3375;
      3380: goto B3380;
      3386: goto B3386;
      3398: goto B3398;
      3403: goto B3403;
      3407: goto B3407;
      3411: goto B3411;
      3412: goto B3412;
      3417: goto B3417;
      3422: goto B3422;
      3426: goto B3426;
      3429: goto B3429;
    else D.Trap('invalid continuation') end;
  B3281:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(3294); goto B3294 end else begin D.Step(3291); goto B3291 end;
  B3291:
    D.Trap('TRAP 72');
    Exit;
  B3294:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3298;
    D.Invoke(D.Target(4),7);
    Exit;
  B3298:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3361); goto B3361 end else begin D.Step(3304); goto B3304 end;
  B3304:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 65534);
    if v2=0 then begin D.Step(3361); goto B3361 end else begin D.Step(3311); goto B3311 end;
  B3311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3343); goto B3343 end else begin D.Step(3317); goto B3317 end;
  B3317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(65536) - (v3));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(3343); goto B3343 end else begin D.Step(3329); goto B3329 end;
  B3329:
    D.ResultWord(142);
    PC := 3334;
    D.Invoke(D.Target(3),1);
    Exit;
  B3334:
    D.ResultWord(6);
    PC := 3338;
    D.Invoke(D.Target(3),1);
    Exit;
  B3338:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3342;
    D.Invoke(D.Target(3),2);
    Exit;
  B3342:
    D.ReturnFrame();
    Exit;
  B3343:
    D.ResultWord(139);
    PC := 3348;
    D.Invoke(D.Target(3),1);
    Exit;
  B3348:
    D.ResultWord(54);
    PC := 3353;
    D.Invoke(D.Target(3),1);
    Exit;
  B3353:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3357;
    D.Invoke(D.Target(3),2);
    Exit;
  B3357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3360;
    D.Enter(37,D.Frame^);
    Exit;
  B3360:
    D.ReturnFrame();
    Exit;
  B3361:
    D.ResultWord(140);
    PC := 3366;
    D.Invoke(D.Target(3),1);
    Exit;
  B3366:
    D.ResultWord(222);
    PC := 3371;
    D.Invoke(D.Target(3),1);
    Exit;
  B3371:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3375;
    D.Enter(37,D.Frame^);
    Exit;
  B3375:
    D.ResultWord(38);
    PC := 3380;
    D.Invoke(D.Target(3),1);
    Exit;
  B3380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3412); goto B3412 end else begin D.Step(3386); goto B3386 end;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(65536) - (v3));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(3412); goto B3412 end else begin D.Step(3398); goto B3398 end;
  B3398:
    D.ResultWord(142);
    PC := 3403;
    D.Invoke(D.Target(3),1);
    Exit;
  B3403:
    D.ResultWord(6);
    PC := 3407;
    D.Invoke(D.Target(3),1);
    Exit;
  B3407:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3411;
    D.Invoke(D.Target(3),2);
    Exit;
  B3411:
    D.ReturnFrame();
    Exit;
  B3412:
    D.ResultWord(139);
    PC := 3417;
    D.Invoke(D.Target(3),1);
    Exit;
  B3417:
    D.ResultWord(54);
    PC := 3422;
    D.Invoke(D.Target(3),1);
    Exit;
  B3422:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3426;
    D.Invoke(D.Target(3),2);
    Exit;
  B3426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3429;
    D.Enter(37,D.Frame^);
    Exit;
  B3429:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3430, B3442, B3450, B3452, B3462, B3468, B3478, B3484, B3489, B3496, B3498, B3504, B3513, B3520, B3535, B3539, B3541, B3546, B3553, B3557, B3559, B3562, B3567, B3574, B3578, B3588, B3593, B3596, B3601, B3608, B3613, B3620, B3622, B3632, B3638, B3648, B3654, B3659, B3665, B3668, B3673, B3678, B3685, B3690, B3695, B3704;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3430: goto B3430;
      3442: goto B3442;
      3450: goto B3450;
      3452: goto B3452;
      3462: goto B3462;
      3468: goto B3468;
      3478: goto B3478;
      3484: goto B3484;
      3489: goto B3489;
      3496: goto B3496;
      3498: goto B3498;
      3504: goto B3504;
      3513: goto B3513;
      3520: goto B3520;
      3535: goto B3535;
      3539: goto B3539;
      3541: goto B3541;
      3546: goto B3546;
      3553: goto B3553;
      3557: goto B3557;
      3559: goto B3559;
      3562: goto B3562;
      3567: goto B3567;
      3574: goto B3574;
      3578: goto B3578;
      3588: goto B3588;
      3593: goto B3593;
      3596: goto B3596;
      3601: goto B3601;
      3608: goto B3608;
      3613: goto B3613;
      3620: goto B3620;
      3622: goto B3622;
      3632: goto B3632;
      3638: goto B3638;
      3648: goto B3648;
      3654: goto B3654;
      3659: goto B3659;
      3665: goto B3665;
      3668: goto B3668;
      3673: goto B3673;
      3678: goto B3678;
      3685: goto B3685;
      3690: goto B3690;
      3695: goto B3695;
      3704: goto B3704;
    else D.Trap('invalid continuation') end;
  B3430:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3450); goto B3450 end end else begin D.Step(3442); goto B3442 end;
  B3442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(32769) - (v3));
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(3450); goto B3450 end;
  B3450:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3622); goto B3622 end else begin D.Step(3452); goto B3452 end;
  B3452:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(3468); goto B3468 end else begin D.Step(3462); goto B3462 end;
  B3462:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(3498); goto B3498 end;
  B3468:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(3484); goto B3484 end else begin D.Step(3478); goto B3478 end;
  B3478:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(3498); goto B3498 end;
  B3484:
    D.ResultWord(94);
    PC := 3489;
    D.Invoke(D.Target(3),1);
    Exit;
  B3489:
    D.Words[D.Check(D.Frame^+8)] := 6;
    D.ResultWord(95);
    PC := 3496;
    D.Invoke(D.Target(3),1);
    Exit;
  B3496:
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(3498); goto B3498 end;
  B3498:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3513); goto B3513 end else begin D.Step(3504); goto B3504 end;
  B3504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(3520); goto B3520 end;
  B3513:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(3520); goto B3520 end;
  B3520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (32767);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := -(128);
    v6 := Ord(v4 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(3539); goto B3539 end end else begin D.Step(3535); goto B3535 end;
  B3535:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 127);
    D.ResultWord(v2);
    begin D.Step(3539); goto B3539 end;
  B3539:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3559); goto B3559 end else begin D.Step(3541); goto B3541 end;
  B3541:
    D.ResultWord(129);
    PC := 3546;
    D.Invoke(D.Target(3),1);
    Exit;
  B3546:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 3553;
    D.Invoke(D.Target(3),1);
    Exit;
  B3553:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 3557;
    D.Invoke(D.Target(3),2);
    Exit;
  B3557:
    begin D.Step(3578); goto B3578 end;
  B3559:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(3578); goto B3578 end else begin D.Step(3562); goto B3562 end;
  B3562:
    D.ResultWord(131);
    PC := 3567;
    D.Invoke(D.Target(3),1);
    Exit;
  B3567:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 3574;
    D.Invoke(D.Target(3),1);
    Exit;
  B3574:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 3578;
    D.Invoke(D.Target(3),1);
    Exit;
  B3578:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(32769) - (v3));
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(3668); goto B3668 end else begin D.Step(3588); goto B3588 end;
  B3588:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(3596); goto B3596 end else begin D.Step(3593); goto B3593 end;
  B3593:
    D.Trap('TRAP 72');
    Exit;
  B3596:
    D.ResultWord(129);
    PC := 3601;
    D.Invoke(D.Target(3),1);
    Exit;
  B3601:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 3608;
    D.Invoke(D.Target(3),1);
    Exit;
  B3608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3613;
    D.Invoke(D.Target(3),2);
    Exit;
  B3613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3620;
    D.Enter(35,D.Frame^);
    Exit;
  B3620:
    begin D.Step(3668); goto B3668 end;
  B3622:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(3638); goto B3638 end else begin D.Step(3632); goto B3632 end;
  B3632:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(3668); goto B3668 end;
  B3638:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(3654); goto B3654 end else begin D.Step(3648); goto B3648 end;
  B3648:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(3668); goto B3668 end;
  B3654:
    D.ResultWord(94);
    PC := 3659;
    D.Invoke(D.Target(3),1);
    Exit;
  B3659:
    D.Words[D.Check(D.Frame^+8)] := 6;
    D.ResultWord(7);
    PC := 3665;
    D.Invoke(D.Target(3),1);
    Exit;
  B3665:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(3668); goto B3668 end;
  B3668:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3685); goto B3685 end else begin D.Step(3673); goto B3673 end;
  B3673:
    D.ResultWord(142);
    PC := 3678;
    D.Invoke(D.Target(3),1);
    Exit;
  B3678:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 3685;
    D.Invoke(D.Target(3),1);
    Exit;
  B3685:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 6);
    if v2=0 then begin D.Step(3704); goto B3704 end else begin D.Step(3690); goto B3690 end;
  B3690:
    D.ResultWord(139);
    PC := 3695;
    D.Invoke(D.Target(3),1);
    Exit;
  B3695:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 3704;
    D.Invoke(D.Target(3),1);
    Exit;
  B3704:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3711, B3724, B3731, B3733, B3735, B3741, B3751, B3756, B3762, B3767, B3769, B3778, B3782, B3784, B3793, B3797, B3799, B3805, B3814, B3821, B3834, B3843, B3849, B3856, B3860, B3862, B3867, B3872, B3876, B3878, B3881, B3886, B3891, B3895, B3899, B3904, B3909, B3918, B3922, B3932, B3937, B3942, B3944, B3949, B3952, B3957, B3962, B3967, B3974, B3979, B3984;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3711: goto B3711;
      3724: goto B3724;
      3731: goto B3731;
      3733: goto B3733;
      3735: goto B3735;
      3741: goto B3741;
      3751: goto B3751;
      3756: goto B3756;
      3762: goto B3762;
      3767: goto B3767;
      3769: goto B3769;
      3778: goto B3778;
      3782: goto B3782;
      3784: goto B3784;
      3793: goto B3793;
      3797: goto B3797;
      3799: goto B3799;
      3805: goto B3805;
      3814: goto B3814;
      3821: goto B3821;
      3834: goto B3834;
      3843: goto B3843;
      3849: goto B3849;
      3856: goto B3856;
      3860: goto B3860;
      3862: goto B3862;
      3867: goto B3867;
      3872: goto B3872;
      3876: goto B3876;
      3878: goto B3878;
      3881: goto B3881;
      3886: goto B3886;
      3891: goto B3891;
      3895: goto B3895;
      3899: goto B3899;
      3904: goto B3904;
      3909: goto B3909;
      3918: goto B3918;
      3922: goto B3922;
      3932: goto B3932;
      3937: goto B3937;
      3942: goto B3942;
      3944: goto B3944;
      3949: goto B3949;
      3952: goto B3952;
      3957: goto B3957;
      3962: goto B3962;
      3967: goto B3967;
      3974: goto B3974;
      3979: goto B3979;
      3984: goto B3984;
    else D.Trap('invalid continuation') end;
  B3711:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=0 then begin D.Step(3733); goto B3733 end else begin D.Step(3724); goto B3724 end;
  B3724:
    D.Words[D.Check(D.Frame^+10)] := 4;
    D.ResultWord(54);
    PC := 3731;
    D.Invoke(D.Target(3),1);
    Exit;
  B3731:
    begin D.Step(3735); goto B3735 end;
  B3733:
    D.Words[D.Check(D.Frame^+10)] := 6;
    begin D.Step(3735); goto B3735 end;
  B3735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3799); goto B3799 end else begin D.Step(3741); goto B3741 end;
  B3741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(32769) - (v3));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(3799); goto B3799 end else begin D.Step(3751); goto B3751 end;
  B3751:
    D.ResultWord(196);
    PC := 3756;
    D.Invoke(D.Target(3),1);
    Exit;
  B3756:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 128);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3767); goto B3767 end end else begin D.Step(3762); goto B3762 end;
  B3762:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3767); goto B3767 end;
  B3767:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3784); goto B3784 end else begin D.Step(3769); goto B3769 end;
  B3769:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(64) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 3778;
    D.Invoke(D.Target(3),1);
    Exit;
  B3778:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3782;
    D.Invoke(D.Target(3),1);
    Exit;
  B3782:
    begin D.Step(3984); goto B3984 end;
  B3784:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(128) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 3793;
    D.Invoke(D.Target(3),1);
    Exit;
  B3793:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3797;
    D.Invoke(D.Target(3),2);
    Exit;
  B3797:
    begin D.Step(3984); goto B3984 end;
  B3799:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3814); goto B3814 end else begin D.Step(3805); goto B3805 end;
  B3805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(3821); goto B3821 end;
  B3814:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(3821); goto B3821 end;
  B3821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (32767);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(139);
    PC := 3834;
    D.Invoke(D.Target(3),1);
    Exit;
  B3834:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(128) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 3843;
    D.Invoke(D.Target(3),1);
    Exit;
  B3843:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 3849;
    D.Invoke(D.Target(3),2);
    Exit;
  B3849:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(128);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3860); goto B3860 end end else begin D.Step(3856); goto B3856 end;
  B3856:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 127);
    D.ResultWord(v2);
    begin D.Step(3860); goto B3860 end;
  B3860:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3878); goto B3878 end else begin D.Step(3862); goto B3862 end;
  B3862:
    D.ResultWord(129);
    PC := 3867;
    D.Invoke(D.Target(3),1);
    Exit;
  B3867:
    D.ResultWord(199);
    PC := 3872;
    D.Invoke(D.Target(3),1);
    Exit;
  B3872:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3876;
    D.Invoke(D.Target(3),2);
    Exit;
  B3876:
    begin D.Step(3895); goto B3895 end;
  B3878:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(3895); goto B3895 end else begin D.Step(3881); goto B3881 end;
  B3881:
    D.ResultWord(131);
    PC := 3886;
    D.Invoke(D.Target(3),1);
    Exit;
  B3886:
    D.ResultWord(199);
    PC := 3891;
    D.Invoke(D.Target(3),1);
    Exit;
  B3891:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3895;
    D.Invoke(D.Target(3),1);
    Exit;
  B3895:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=0 then begin D.Step(3904); goto B3904 end else begin D.Step(3899); goto B3899 end;
  B3899:
    D.ResultWord(54);
    PC := 3904;
    D.Invoke(D.Target(3),1);
    Exit;
  B3904:
    D.ResultWord(139);
    PC := 3909;
    D.Invoke(D.Target(3),1);
    Exit;
  B3909:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(128) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 3918;
    D.Invoke(D.Target(3),1);
    Exit;
  B3918:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3922;
    D.Invoke(D.Target(3),2);
    Exit;
  B3922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(32769) - (v3));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(3944); goto B3944 end else begin D.Step(3932); goto B3932 end;
  B3932:
    D.ResultWord(142);
    PC := 3937;
    D.Invoke(D.Target(3),1);
    Exit;
  B3937:
    D.ResultWord(199);
    PC := 3942;
    D.Invoke(D.Target(3),1);
    Exit;
  B3942:
    begin D.Step(3984); goto B3984 end;
  B3944:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(3952); goto B3952 end else begin D.Step(3949); goto B3949 end;
  B3949:
    D.Trap('TRAP 72');
    Exit;
  B3952:
    D.ResultWord(129);
    PC := 3957;
    D.Invoke(D.Target(3),1);
    Exit;
  B3957:
    D.ResultWord(198);
    PC := 3962;
    D.Invoke(D.Target(3),1);
    Exit;
  B3962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3967;
    D.Invoke(D.Target(3),2);
    Exit;
  B3967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(6);
    D.ResultWord(7);
    PC := 3974;
    D.Enter(35,D.Frame^);
    Exit;
  B3974:
    D.ResultWord(142);
    PC := 3979;
    D.Invoke(D.Target(3),1);
    Exit;
  B3979:
    D.ResultWord(199);
    PC := 3984;
    D.Invoke(D.Target(3),1);
    Exit;
  B3984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B3991, B3999, B4005, B4008, B4022, B4025, B4042, B4057, B4060, B4074, B4077, B4082, B4096, B4100, B4114, B4118;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3991: goto B3991;
      3999: goto B3999;
      4005: goto B4005;
      4008: goto B4008;
      4022: goto B4022;
      4025: goto B4025;
      4042: goto B4042;
      4057: goto B4057;
      4060: goto B4060;
      4074: goto B4074;
      4077: goto B4077;
      4082: goto B4082;
      4096: goto B4096;
      4100: goto B4100;
      4114: goto B4114;
      4118: goto B4118;
    else D.Trap('invalid continuation') end;
  B3991:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(3999); goto B3999 end;
  B3999:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(4008); goto B4008 end else begin D.Step(4005); goto B4005 end;
  B4005:
    D.Trap('TRAP 72');
    Exit;
  B4008:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(4025); goto B4025 end else begin D.Step(4022); goto B4022 end;
  B4022:
    D.Trap('TRAP 72');
    Exit;
  B4025:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 = v7);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(4082); goto B4082 end else begin D.Step(4042); goto B4042 end;
  B4042:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4060); goto B4060 end else begin D.Step(4057); goto B4057 end;
  B4057:
    D.Trap('TRAP 72');
    Exit;
  B4060:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(4077); goto B4077 end else begin D.Step(4074); goto B4074 end;
  B4074:
    D.Trap('TRAP 72');
    Exit;
  B4077:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3999); goto B3999 end;
  B4082:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(4100); goto B4100 end else begin D.Step(4096); goto B4096 end;
  B4096:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],8);
    D.ReturnFrame();
    Exit;
  B4100:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if v6=0 then begin D.Step(4118); goto B4118 end else begin D.Step(4114); goto B4114 end;
  B4114:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],6);
    D.ReturnFrame();
    Exit;
  B4118:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B4122, B4139, B4142, B4150, B4156, B4165, B4172, B4177, B4181, B4186, B4191, B4206, B4218, B4224, B4236, B4240, B4243, B4247, B4253, B4257, B4263, B4266, B4276, B4280, B4286, B4290, B4296, B4300, B4325, B4332, B4347, B4350, B4364, B4367, B4372, B4377, B4381, B4404, B4409, B4414, B4419, B4423, B4432, B4439, B4452, B4462, B4466, B4473, B4478, B4480, B4485, B4490, B4492, B4496, B4501, B4506, B4511, B4515, B4522, B4526, B4533, B4538, B4543, B4548, B4552, B4557, B4562, B4567, B4573, B4575, B4580, B4585, B4587, B4591, B4596, B4601, B4606, B4610, B4615, B4620, B4625, B4631, B4633, B4638, B4643, B4647, B4652, B4657, B4663, B4669, B4678, B4685, B4700, B4704, B4706, B4711;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      4122: goto B4122;
      4139: goto B4139;
      4142: goto B4142;
      4150: goto B4150;
      4156: goto B4156;
      4165: goto B4165;
      4172: goto B4172;
      4177: goto B4177;
      4181: goto B4181;
      4186: goto B4186;
      4191: goto B4191;
      4206: goto B4206;
      4218: goto B4218;
      4224: goto B4224;
      4236: goto B4236;
      4240: goto B4240;
      4243: goto B4243;
      4247: goto B4247;
      4253: goto B4253;
      4257: goto B4257;
      4263: goto B4263;
      4266: goto B4266;
      4276: goto B4276;
      4280: goto B4280;
      4286: goto B4286;
      4290: goto B4290;
      4296: goto B4296;
      4300: goto B4300;
      4325: goto B4325;
      4332: goto B4332;
      4347: goto B4347;
      4350: goto B4350;
      4364: goto B4364;
      4367: goto B4367;
      4372: goto B4372;
      4377: goto B4377;
      4381: goto B4381;
      4404: goto B4404;
      4409: goto B4409;
      4414: goto B4414;
      4419: goto B4419;
      4423: goto B4423;
      4432: goto B4432;
      4439: goto B4439;
      4452: goto B4452;
      4462: goto B4462;
      4466: goto B4466;
      4473: goto B4473;
      4478: goto B4478;
      4480: goto B4480;
      4485: goto B4485;
      4490: goto B4490;
      4492: goto B4492;
      4496: goto B4496;
      4501: goto B4501;
      4506: goto B4506;
      4511: goto B4511;
      4515: goto B4515;
      4522: goto B4522;
      4526: goto B4526;
      4533: goto B4533;
      4538: goto B4538;
      4543: goto B4543;
      4548: goto B4548;
      4552: goto B4552;
      4557: goto B4557;
      4562: goto B4562;
      4567: goto B4567;
      4573: goto B4573;
      4575: goto B4575;
      4580: goto B4580;
      4585: goto B4585;
      4587: goto B4587;
      4591: goto B4591;
      4596: goto B4596;
      4601: goto B4601;
      4606: goto B4606;
      4610: goto B4610;
      4615: goto B4615;
      4620: goto B4620;
      4625: goto B4625;
      4631: goto B4631;
      4633: goto B4633;
      4638: goto B4638;
      4643: goto B4643;
      4647: goto B4647;
      4652: goto B4652;
      4657: goto B4657;
      4663: goto B4663;
      4669: goto B4669;
      4678: goto B4678;
      4685: goto B4685;
      4700: goto B4700;
      4704: goto B4704;
      4706: goto B4706;
      4711: goto B4711;
    else D.Trap('invalid continuation') end;
  B4122:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Pool()+66;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := Ord((v4>=0) and (v4<=13));
    D.ResultWord(v4);
    if v5=0 then begin PC := 4967; Exit end else begin D.Step(4139); goto B4139 end;
  B4139:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4142:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B4150:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4165); goto B4165 end else begin D.Step(4156); goto B4156 end;
  B4156:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(4172); goto B4172 end;
  B4165:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(4172); goto B4172 end;
  B4172:
    D.ResultWord(190);
    PC := 4177;
    D.Invoke(D.Target(3),1);
    Exit;
  B4177:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4181;
    D.Invoke(D.Target(3),2);
    Exit;
  B4181:
    D.ResultWord(142);
    PC := 4186;
    D.Invoke(D.Target(3),1);
    Exit;
  B4186:
    D.ResultWord(198);
    PC := 4191;
    D.Invoke(D.Target(3),1);
    Exit;
  B4191:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := v5 and (32767);
    D.Words[D.Check(Int64(v3)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B4206:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4247); goto B4247 end else begin D.Step(4218); goto B4218 end;
  B4218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4240); goto B4240 end else begin D.Step(4224); goto B4224 end;
  B4224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(65536) - (v3));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(4240); goto B4240 end else begin D.Step(4236); goto B4236 end;
  B4236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B4240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4243;
    D.Enter(38,D.Frame^);
    Exit;
  B4243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4247:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4253;
    D.Enter(39,D.Frame^);
    Exit;
  B4253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4257:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(4266); goto B4266 end else begin D.Step(4263); goto B4263 end;
  B4263:
    D.Trap('TRAP 72');
    Exit;
  B4266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 12);
    if v6=0 then begin D.Step(4280); goto B4280 end else begin D.Step(4276); goto B4276 end;
  B4276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4280;
    D.Enter(9,D.Frame^);
    Exit;
  B4280:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(4290); goto B4290 end else begin D.Step(4286); goto B4286 end;
  B4286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4290;
    D.Enter(9,D.Frame^);
    Exit;
  B4290:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 14);
    if v3=0 then begin D.Step(4300); goto B4300 end else begin D.Step(4296); goto B4296 end;
  B4296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4300;
    D.Enter(9,D.Frame^);
    Exit;
  B4300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65535);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.ExternalWord(D.Target(4),11);
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.ExternalWord(D.Target(4),12);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Check(Int64(v6)+Int64(v8)*7);
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := Ord(v5 = v11);
    if v12=0 then begin D.Step(4332); goto B4332 end else begin D.Step(4325); goto B4325 end;
  B4325:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B4332:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4350); goto B4350 end else begin D.Step(4347); goto B4347 end;
  B4347:
    D.Trap('TRAP 72');
    Exit;
  B4350:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(4367); goto B4367 end else begin D.Step(4364); goto B4364 end;
  B4364:
    D.Trap('TRAP 72');
    Exit;
  B4367:
    D.ResultWord(139);
    PC := 4372;
    D.Invoke(D.Target(3),1);
    Exit;
  B4372:
    D.ResultWord(118);
    PC := 4377;
    D.Invoke(D.Target(3),1);
    Exit;
  B4377:
    D.ResultWord(4);
    PC := 4381;
    D.Invoke(D.Target(3),1);
    Exit;
  B4381:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.ExternalWord(D.Target(4),11);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(4),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+13)] := v9;
    v10 := Ord(v3 <= v9);
    if v10=0 then begin D.Step(4432); goto B4432 end else begin D.Step(4404); goto B4404 end;
  B4404:
    D.ResultWord(54);
    PC := 4409;
    D.Invoke(D.Target(3),1);
    Exit;
  B4409:
    D.ResultWord(139);
    PC := 4414;
    D.Invoke(D.Target(3),1);
    Exit;
  B4414:
    D.ResultWord(116);
    PC := 4419;
    D.Invoke(D.Target(3),1);
    Exit;
  B4419:
    D.ResultWord(4);
    PC := 4423;
    D.Invoke(D.Target(3),1);
    Exit;
  B4423:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4404); goto B4404 end else begin D.Step(4432); goto B4432 end;
  B4432:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B4439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(4522); goto B4522 end else begin D.Step(4452); goto B4452 end;
  B4452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(32769) - (v3));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(4522); goto B4522 end else begin D.Step(4462); goto B4462 end;
  B4462:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(4480); goto B4480 end else begin D.Step(4466); goto B4466 end;
  B4466:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 4473;
    D.Enter(39,D.Frame^);
    Exit;
  B4473:
    D.ResultWord(38);
    PC := 4478;
    D.Invoke(D.Target(3),1);
    Exit;
  B4478:
    begin D.Step(4501); goto B4501 end;
  B4480:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4490); goto B4490 end end else begin D.Step(4485); goto B4485 end;
  B4485:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 65532);
    D.ResultWord(v2);
    begin D.Step(4490); goto B4490 end;
  B4490:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4501); goto B4501 end else begin D.Step(4492); goto B4492 end;
  B4492:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4496;
    D.Enter(38,D.Frame^);
    Exit;
  B4496:
    D.ResultWord(38);
    PC := 4501;
    D.Invoke(D.Target(3),1);
    Exit;
  B4501:
    D.ResultWord(196);
    PC := 4506;
    D.Invoke(D.Target(3),1);
    Exit;
  B4506:
    D.ResultWord(54);
    PC := 4511;
    D.Invoke(D.Target(3),1);
    Exit;
  B4511:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4515;
    D.Invoke(D.Target(3),2);
    Exit;
  B4515:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4522:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(4575); goto B4575 end else begin D.Step(4526); goto B4526 end;
  B4526:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 4533;
    D.Enter(39,D.Frame^);
    Exit;
  B4533:
    D.ResultWord(38);
    PC := 4538;
    D.Invoke(D.Target(3),1);
    Exit;
  B4538:
    D.ResultWord(139);
    PC := 4543;
    D.Invoke(D.Target(3),1);
    Exit;
  B4543:
    D.ResultWord(54);
    PC := 4548;
    D.Invoke(D.Target(3),1);
    Exit;
  B4548:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4552;
    D.Invoke(D.Target(3),2);
    Exit;
  B4552:
    D.ResultWord(38);
    PC := 4557;
    D.Invoke(D.Target(3),1);
    Exit;
  B4557:
    D.ResultWord(139);
    PC := 4562;
    D.Invoke(D.Target(3),1);
    Exit;
  B4562:
    D.ResultWord(62);
    PC := 4567;
    D.Invoke(D.Target(3),1);
    Exit;
  B4567:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 4573;
    D.Invoke(D.Target(3),2);
    Exit;
  B4573:
    begin D.Step(4663); goto B4663 end;
  B4575:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4585); goto B4585 end end else begin D.Step(4580); goto B4580 end;
  B4580:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 65532);
    D.ResultWord(v2);
    begin D.Step(4585); goto B4585 end;
  B4585:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4633); goto B4633 end else begin D.Step(4587); goto B4587 end;
  B4587:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4591;
    D.Enter(38,D.Frame^);
    Exit;
  B4591:
    D.ResultWord(38);
    PC := 4596;
    D.Invoke(D.Target(3),1);
    Exit;
  B4596:
    D.ResultWord(139);
    PC := 4601;
    D.Invoke(D.Target(3),1);
    Exit;
  B4601:
    D.ResultWord(54);
    PC := 4606;
    D.Invoke(D.Target(3),1);
    Exit;
  B4606:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4610;
    D.Invoke(D.Target(3),2);
    Exit;
  B4610:
    D.ResultWord(38);
    PC := 4615;
    D.Invoke(D.Target(3),1);
    Exit;
  B4615:
    D.ResultWord(139);
    PC := 4620;
    D.Invoke(D.Target(3),1);
    Exit;
  B4620:
    D.ResultWord(62);
    PC := 4625;
    D.Invoke(D.Target(3),1);
    Exit;
  B4625:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 4631;
    D.Invoke(D.Target(3),2);
    Exit;
  B4631:
    begin D.Step(4663); goto B4663 end;
  B4633:
    D.ResultWord(139);
    PC := 4638;
    D.Invoke(D.Target(3),1);
    Exit;
  B4638:
    D.ResultWord(54);
    PC := 4643;
    D.Invoke(D.Target(3),1);
    Exit;
  B4643:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4647;
    D.Invoke(D.Target(3),2);
    Exit;
  B4647:
    D.ResultWord(139);
    PC := 4652;
    D.Invoke(D.Target(3),1);
    Exit;
  B4652:
    D.ResultWord(62);
    PC := 4657;
    D.Invoke(D.Target(3),1);
    Exit;
  B4657:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 4663;
    D.Invoke(D.Target(3),2);
    Exit;
  B4663:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4678); goto B4678 end else begin D.Step(4669); goto B4669 end;
  B4669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(4685); goto B4685 end;
  B4678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(4685); goto B4685 end;
  B4685:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (32767);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := -(128);
    v6 := Ord(v4 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(4704); goto B4704 end end else begin D.Step(4700); goto B4700 end;
  B4700:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 127);
    D.ResultWord(v2);
    begin D.Step(4704); goto B4704 end;
  B4704:
    v1 := D.Argument();
    if v1=0 then begin PC := 4722; Exit end else begin D.Step(4706); goto B4706 end;
  B4706:
    D.ResultWord(129);
    PC := 4711;
    D.Invoke(D.Target(3),1);
    Exit;
  B4711:
    D.ResultWord(199);
    PC := 4716;
    D.Invoke(D.Target(3),1);
    Exit;
  end;
  procedure Routine3_1;
  label B4716, B4720, B4722, B4725, B4730, B4735, B4739, B4749, B4754, B4759, B4764, B4771, B4776, B4781, B4788, B4798, B4799, B4805, B4808, B4821, B4826, B4843, B4852, B4855, B4870, B4873, B4887, B4890, B4895, B4900, B4904, B4927, B4932, B4937, B4942, B4946, B4955, B4964, B4967, B4982, B4987;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4716: goto B4716;
      4720: goto B4720;
      4722: goto B4722;
      4725: goto B4725;
      4730: goto B4730;
      4735: goto B4735;
      4739: goto B4739;
      4749: goto B4749;
      4754: goto B4754;
      4759: goto B4759;
      4764: goto B4764;
      4771: goto B4771;
      4776: goto B4776;
      4781: goto B4781;
      4788: goto B4788;
      4798: goto B4798;
      4799: goto B4799;
      4805: goto B4805;
      4808: goto B4808;
      4821: goto B4821;
      4826: goto B4826;
      4843: goto B4843;
      4852: goto B4852;
      4855: goto B4855;
      4870: goto B4870;
      4873: goto B4873;
      4887: goto B4887;
      4890: goto B4890;
      4895: goto B4895;
      4900: goto B4900;
      4904: goto B4904;
      4927: goto B4927;
      4932: goto B4932;
      4937: goto B4937;
      4942: goto B4942;
      4946: goto B4946;
      4955: goto B4955;
      4964: goto B4964;
      4967: goto B4967;
      4982: goto B4982;
      4987: goto B4987;
    else D.Trap('invalid continuation') end;
  B4716:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4720;
    D.Invoke(D.Target(3),2);
    Exit;
  B4720:
    begin D.Step(4739); goto B4739 end;
  B4722:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(4739); goto B4739 end else begin D.Step(4725); goto B4725 end;
  B4725:
    D.ResultWord(131);
    PC := 4730;
    D.Invoke(D.Target(3),1);
    Exit;
  B4730:
    D.ResultWord(199);
    PC := 4735;
    D.Invoke(D.Target(3),1);
    Exit;
  B4735:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4739;
    D.Invoke(D.Target(3),1);
    Exit;
  B4739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(32769) - (v3));
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(4771); goto B4771 end else begin D.Step(4749); goto B4749 end;
  B4749:
    D.ResultWord(129);
    PC := 4754;
    D.Invoke(D.Target(3),1);
    Exit;
  B4754:
    D.ResultWord(198);
    PC := 4759;
    D.Invoke(D.Target(3),1);
    Exit;
  B4759:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4764;
    D.Invoke(D.Target(3),2);
    Exit;
  B4764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(6);
    D.ResultWord(7);
    PC := 4771;
    D.Enter(35,D.Frame^);
    Exit;
  B4771:
    D.ResultWord(142);
    PC := 4776;
    D.Invoke(D.Target(3),1);
    Exit;
  B4776:
    D.ResultWord(199);
    PC := 4781;
    D.Invoke(D.Target(3),1);
    Exit;
  B4781:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4798;
    D.Enter(40,D.Frame^);
    Exit;
  B4798:
    D.ReturnFrame();
    Exit;
  B4799:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(4808); goto B4808 end else begin D.Step(4805); goto B4805 end;
  B4805:
    D.Trap('TRAP 72');
    Exit;
  B4808:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 15);
    if v8=0 then begin D.Step(4826); goto B4826 end else begin D.Step(4821); goto B4821 end;
  B4821:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4826;
    D.Enter(9,D.Frame^);
    Exit;
  B4826:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(4),11);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(4),12);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v3)+Int64(v5)*7);
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v2 = v8);
    if v9=0 then begin D.Step(4855); goto B4855 end else begin D.Step(4843); goto B4843 end;
  B4843:
    D.Store(0);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4852;
    D.Enter(41,D.Frame^);
    Exit;
  B4852:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4855:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4873); goto B4873 end else begin D.Step(4870); goto B4870 end;
  B4870:
    D.Trap('TRAP 72');
    Exit;
  B4873:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(4890); goto B4890 end else begin D.Step(4887); goto B4887 end;
  B4887:
    D.Trap('TRAP 72');
    Exit;
  B4890:
    D.ResultWord(139);
    PC := 4895;
    D.Invoke(D.Target(3),1);
    Exit;
  B4895:
    D.ResultWord(118);
    PC := 4900;
    D.Invoke(D.Target(3),1);
    Exit;
  B4900:
    D.ResultWord(4);
    PC := 4904;
    D.Invoke(D.Target(3),1);
    Exit;
  B4904:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.ExternalWord(D.Target(4),11);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(4),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+13)] := v9;
    v10 := Ord(v3 <= v9);
    if v10=0 then begin D.Step(4955); goto B4955 end else begin D.Step(4927); goto B4927 end;
  B4927:
    D.ResultWord(54);
    PC := 4932;
    D.Invoke(D.Target(3),1);
    Exit;
  B4932:
    D.ResultWord(139);
    PC := 4937;
    D.Invoke(D.Target(3),1);
    Exit;
  B4937:
    D.ResultWord(116);
    PC := 4942;
    D.Invoke(D.Target(3),1);
    Exit;
  B4942:
    D.ResultWord(4);
    PC := 4946;
    D.Invoke(D.Target(3),1);
    Exit;
  B4946:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4927); goto B4927 end else begin D.Step(4955); goto B4955 end;
  B4955:
    D.Store(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4964;
    D.Enter(41,D.Frame^);
    Exit;
  B4964:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4967:
    v1 := D.Argument();
    v2 := D.Pool()+60;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4982;
    D.Invoke(D.Target(9),5);
    Exit;
  B4982:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B4987:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B4988, B5002, B5007, B5011, B5012, B5018;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4988: goto B4988;
      5002: goto B5002;
      5007: goto B5007;
      5011: goto B5011;
      5012: goto B5012;
      5018: goto B5018;
    else D.Trap('invalid continuation') end;
  B4988:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Check(D.Frame^+6);
    v7 := D.Check(D.Frame^+7);
    v8 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5002;
    D.Enter(3,D.Frame^);
    Exit;
  B5002:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(5012); goto B5012 end else begin D.Step(5007); goto B5007 end;
  B5007:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5011;
    D.Enter(36,D.Frame^);
    Exit;
  B5011:
    D.ReturnFrame();
    Exit;
  B5012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5018;
    D.Enter(33,D.Frame^);
    Exit;
  B5018:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B5019, B5038, B5040, B5052, B5067, B5070, B5075, B5080, B5081, B5086, B5091, B5092, B5097, B5102, B5107, B5112, B5113, B5114, B5117, B5118, B5133, B5136, B5141, B5146, B5147, B5152, B5157, B5158, B5163, B5168, B5173, B5178, B5179, B5180, B5183;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5019: goto B5019;
      5038: goto B5038;
      5040: goto B5040;
      5052: goto B5052;
      5067: goto B5067;
      5070: goto B5070;
      5075: goto B5075;
      5080: goto B5080;
      5081: goto B5081;
      5086: goto B5086;
      5091: goto B5091;
      5092: goto B5092;
      5097: goto B5097;
      5102: goto B5102;
      5107: goto B5107;
      5112: goto B5112;
      5113: goto B5113;
      5114: goto B5114;
      5117: goto B5117;
      5118: goto B5118;
      5133: goto B5133;
      5136: goto B5136;
      5141: goto B5141;
      5146: goto B5146;
      5147: goto B5147;
      5152: goto B5152;
      5157: goto B5157;
      5158: goto B5158;
      5163: goto B5163;
      5168: goto B5168;
      5173: goto B5173;
      5178: goto B5178;
      5179: goto B5179;
      5180: goto B5180;
      5183: goto B5183;
    else D.Trap('invalid continuation') end;
  B5019:
    D.Reserve(2);
    v1 := D.Pool()+80;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+84;
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.ResultWord(v6);
    PC := 5038;
    D.Enter(2,D.Frame^);
    Exit;
  B5038:
    D.ResultWord(2);
    PC := 5040;
    D.Enter(1,D.Frame^);
    Exit;
  B5040:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5118); goto B5118 end else begin D.Step(5052); goto B5052 end;
  B5052:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(5113); goto B5113 end else begin D.Step(5067); goto B5067 end;
  B5067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5070:
    D.ResultWord(138);
    PC := 5075;
    D.Invoke(D.Target(3),1);
    Exit;
  B5075:
    D.ResultWord(193);
    PC := 5080;
    D.Invoke(D.Target(3),1);
    Exit;
  B5080:
    D.ReturnFrame();
    Exit;
  B5081:
    D.ResultWord(139);
    PC := 5086;
    D.Invoke(D.Target(3),1);
    Exit;
  B5086:
    D.ResultWord(193);
    PC := 5091;
    D.Invoke(D.Target(3),1);
    Exit;
  B5091:
    D.ReturnFrame();
    Exit;
  B5092:
    D.ResultWord(139);
    PC := 5097;
    D.Invoke(D.Target(3),1);
    Exit;
  B5097:
    D.ResultWord(193);
    PC := 5102;
    D.Invoke(D.Target(3),1);
    Exit;
  B5102:
    D.ResultWord(139);
    PC := 5107;
    D.Invoke(D.Target(3),1);
    Exit;
  B5107:
    D.ResultWord(211);
    PC := 5112;
    D.Invoke(D.Target(3),1);
    Exit;
  B5112:
    D.ReturnFrame();
    Exit;
  B5113:
    v1 := D.Argument();
    begin D.Step(5114); goto B5114 end;
  B5114:
    D.Trap('TRAP 69');
    Exit;
  B5117:
    D.ReturnFrame();
    Exit;
  B5118:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(5179); goto B5179 end else begin D.Step(5133); goto B5133 end;
  B5133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5136:
    D.ResultWord(138);
    PC := 5141;
    D.Invoke(D.Target(3),1);
    Exit;
  B5141:
    D.ResultWord(200);
    PC := 5146;
    D.Invoke(D.Target(3),1);
    Exit;
  B5146:
    D.ReturnFrame();
    Exit;
  B5147:
    D.ResultWord(139);
    PC := 5152;
    D.Invoke(D.Target(3),1);
    Exit;
  B5152:
    D.ResultWord(200);
    PC := 5157;
    D.Invoke(D.Target(3),1);
    Exit;
  B5157:
    D.ReturnFrame();
    Exit;
  B5158:
    D.ResultWord(139);
    PC := 5163;
    D.Invoke(D.Target(3),1);
    Exit;
  B5163:
    D.ResultWord(200);
    PC := 5168;
    D.Invoke(D.Target(3),1);
    Exit;
  B5168:
    D.ResultWord(139);
    PC := 5173;
    D.Invoke(D.Target(3),1);
    Exit;
  B5173:
    D.ResultWord(218);
    PC := 5178;
    D.Invoke(D.Target(3),1);
    Exit;
  B5178:
    D.ReturnFrame();
    Exit;
  B5179:
    v1 := D.Argument();
    begin D.Step(5180); goto B5180 end;
  B5180:
    D.Trap('TRAP 69');
    Exit;
  B5183:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B5184, B5197, B5210, B5223, B5226, B5236, B5241, B5242, B5254, B5259, B5260, B5272, B5277, B5289, B5294, B5295, B5296, B5299, B5300, B5313, B5316, B5326, B5331, B5332, B5344, B5349, B5350, B5362, B5367, B5379, B5384, B5385, B5386, B5389;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5184: goto B5184;
      5197: goto B5197;
      5210: goto B5210;
      5223: goto B5223;
      5226: goto B5226;
      5236: goto B5236;
      5241: goto B5241;
      5242: goto B5242;
      5254: goto B5254;
      5259: goto B5259;
      5260: goto B5260;
      5272: goto B5272;
      5277: goto B5277;
      5289: goto B5289;
      5294: goto B5294;
      5295: goto B5295;
      5296: goto B5296;
      5299: goto B5299;
      5300: goto B5300;
      5313: goto B5313;
      5316: goto B5316;
      5326: goto B5326;
      5331: goto B5331;
      5332: goto B5332;
      5344: goto B5344;
      5349: goto B5349;
      5350: goto B5350;
      5362: goto B5362;
      5367: goto B5367;
      5379: goto B5379;
      5384: goto B5384;
      5385: goto B5385;
      5386: goto B5386;
      5389: goto B5389;
    else D.Trap('invalid continuation') end;
  B5184:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+88;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+92;
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.ResultWord(2);
    PC := 5197;
    D.Enter(1,D.Frame^);
    Exit;
  B5197:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5300); goto B5300 end else begin D.Step(5210); goto B5210 end;
  B5210:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=3));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(5295); goto B5295 end else begin D.Step(5223); goto B5223 end;
  B5223:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5226:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 5236;
    D.Invoke(D.Target(3),1);
    Exit;
  B5236:
    D.ResultWord(193);
    PC := 5241;
    D.Invoke(D.Target(3),1);
    Exit;
  B5241:
    D.ReturnFrame();
    Exit;
  B5242:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5254;
    D.Invoke(D.Target(3),1);
    Exit;
  B5254:
    D.ResultWord(193);
    PC := 5259;
    D.Invoke(D.Target(3),1);
    Exit;
  B5259:
    D.ReturnFrame();
    Exit;
  B5260:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5272;
    D.Invoke(D.Target(3),1);
    Exit;
  B5272:
    D.ResultWord(193);
    PC := 5277;
    D.Invoke(D.Target(3),1);
    Exit;
  B5277:
    v1 := D.Pool()+9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5289;
    D.Invoke(D.Target(3),1);
    Exit;
  B5289:
    D.ResultWord(211);
    PC := 5294;
    D.Invoke(D.Target(3),1);
    Exit;
  B5294:
    D.ReturnFrame();
    Exit;
  B5295:
    v1 := D.Argument();
    begin D.Step(5296); goto B5296 end;
  B5296:
    D.Trap('TRAP 69');
    Exit;
  B5299:
    D.ReturnFrame();
    Exit;
  B5300:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=3));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(5385); goto B5385 end else begin D.Step(5313); goto B5313 end;
  B5313:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5316:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 5326;
    D.Invoke(D.Target(3),1);
    Exit;
  B5326:
    D.ResultWord(200);
    PC := 5331;
    D.Invoke(D.Target(3),1);
    Exit;
  B5331:
    D.ReturnFrame();
    Exit;
  B5332:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5344;
    D.Invoke(D.Target(3),1);
    Exit;
  B5344:
    D.ResultWord(200);
    PC := 5349;
    D.Invoke(D.Target(3),1);
    Exit;
  B5349:
    D.ReturnFrame();
    Exit;
  B5350:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5362;
    D.Invoke(D.Target(3),1);
    Exit;
  B5362:
    D.ResultWord(200);
    PC := 5367;
    D.Invoke(D.Target(3),1);
    Exit;
  B5367:
    v1 := D.Pool()+9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5379;
    D.Invoke(D.Target(3),1);
    Exit;
  B5379:
    D.ResultWord(218);
    PC := 5384;
    D.Invoke(D.Target(3),1);
    Exit;
  B5384:
    D.ReturnFrame();
    Exit;
  B5385:
    v1 := D.Argument();
    begin D.Step(5386); goto B5386 end;
  B5386:
    D.Trap('TRAP 69');
    Exit;
  B5389:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B5390;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      5390: goto B5390;
    else D.Trap('invalid continuation') end;
  B5390:
    D.Reserve(2);
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if (v4<0) or (v4>2) then D.Trap('range');
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v9) - (2));
    if (v10<0) or (v10>99) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    if (v11<0) or (v11>2) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := v11;
    v12 := D.Words[D.Global(5)];
    v13 := D.Words[D.Global(4)];
    v14 := LongInt(Int64(v13) - (2));
    if (v14<0) or (v14>99) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+4)];
    if (v15<0) or (v15>2) then D.Trap('range');
    D.Words[D.Check(Int64(v12)+(v14))] := v15;
    v16 := D.Words[D.Global(6)];
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v17) - (1));
    if (v18<0) or (v18>99) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v16)+(v18))];
    D.Words[D.Check(D.Frame^+5)] := v19;
    v20 := D.Words[D.Global(6)];
    v21 := D.Words[D.Global(4)];
    v22 := LongInt(Int64(v21) - (1));
    if (v22<0) or (v22>99) then D.Trap('range');
    v23 := D.Words[D.Global(6)];
    v24 := D.Words[D.Global(4)];
    v25 := LongInt(Int64(v24) - (2));
    if (v25<0) or (v25>99) then D.Trap('range');
    v26 := D.Words[D.Check(Int64(v23)+(v25))];
    D.Words[D.Check(Int64(v20)+(v22))] := v26;
    v27 := D.Words[D.Global(6)];
    v28 := D.Words[D.Global(4)];
    v29 := LongInt(Int64(v28) - (2));
    if (v29<0) or (v29>99) then D.Trap('range');
    v30 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v27)+(v29))] := v30;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B5467, B5483, B5486, B5487, B5493, B5498, B5503, B5527, B5549, B5557, B5569, B5577, B5589, B5609, B5621, B5626, B5628, B5648, B5660, B5665, B5667, B5679, B5687, B5699, B5707, B5727, B5739, B5744, B5747;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5467: goto B5467;
      5483: goto B5483;
      5486: goto B5486;
      5487: goto B5487;
      5493: goto B5493;
      5498: goto B5498;
      5503: goto B5503;
      5527: goto B5527;
      5549: goto B5549;
      5557: goto B5557;
      5569: goto B5569;
      5577: goto B5577;
      5589: goto B5589;
      5609: goto B5609;
      5621: goto B5621;
      5626: goto B5626;
      5628: goto B5628;
      5648: goto B5648;
      5660: goto B5660;
      5665: goto B5665;
      5667: goto B5667;
      5679: goto B5679;
      5687: goto B5687;
      5699: goto B5699;
      5707: goto B5707;
      5727: goto B5727;
      5739: goto B5739;
      5744: goto B5744;
      5747: goto B5747;
    else D.Trap('invalid continuation') end;
  B5467:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(5487); goto B5487 end else begin D.Step(5483); goto B5483 end;
  B5483:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5486;
    D.Enter(42,D.Frame^);
    Exit;
  B5486:
    D.ReturnFrame();
    Exit;
  B5487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5503); goto B5503 end else begin D.Step(5493); goto B5493 end;
  B5493:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5498;
    D.Invoke(D.Target(7),2);
    Exit;
  B5498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5503;
    D.Invoke(D.Target(6),4);
    Exit;
  B5503:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>6) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(Int64(v3)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+1)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v10 = 2);
    if v11=0 then begin D.Step(5667); goto B5667 end else begin D.Step(5527); goto B5527 end;
  B5527:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (2));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v7) - (2));
    if (v8<0) or (v8>99) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := Ord(v9 = 1);
    if v10=0 then begin D.Step(5557); goto B5557 end else begin D.Step(5549); goto B5549 end;
  B5549:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    begin D.Step(5744); goto B5744 end;
  B5557:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(5577); goto B5577 end else begin D.Step(5569); goto B5569 end;
  B5569:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    begin D.Step(5744); goto B5744 end;
  B5577:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5628); goto B5628 end else begin D.Step(5589); goto B5589 end;
  B5589:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (2));
    if (v5<0) or (v5>99) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v5))] := 2;
    D.ResultWord(89);
    PC := 5609;
    D.Invoke(D.Target(3),1);
    Exit;
  B5609:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(5744); goto B5744 end else begin D.Step(5621); goto B5621 end;
  B5621:
    D.ResultWord(91);
    PC := 5626;
    D.Invoke(D.Target(3),1);
    Exit;
  B5626:
    begin D.Step(5744); goto B5744 end;
  B5628:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (2));
    if (v5<0) or (v5>99) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v5))] := 1;
    D.ResultWord(88);
    PC := 5648;
    D.Invoke(D.Target(3),1);
    Exit;
  B5648:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(5744); goto B5744 end else begin D.Step(5660); goto B5660 end;
  B5660:
    D.ResultWord(90);
    PC := 5665;
    D.Invoke(D.Target(3),1);
    Exit;
  B5665:
    begin D.Step(5744); goto B5744 end;
  B5667:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5687); goto B5687 end else begin D.Step(5679); goto B5679 end;
  B5679:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    begin D.Step(5744); goto B5744 end;
  B5687:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(5707); goto B5707 end else begin D.Step(5699); goto B5699 end;
  B5699:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    begin D.Step(5744); goto B5744 end;
  B5707:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v5))] := 1;
    D.ResultWord(88);
    PC := 5727;
    D.Invoke(D.Target(3),1);
    Exit;
  B5727:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(5744); goto B5744 end else begin D.Step(5739); goto B5739 end;
  B5739:
    D.ResultWord(90);
    PC := 5744;
    D.Invoke(D.Target(3),1);
    Exit;
  B5744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5747;
    D.Enter(5,D.Frame^);
    Exit;
  B5747:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B5748, B5764, B5765, B5768, B5769, B5775, B5780, B5785, B5791, B5794, B5796, B5826, B5834, B5840, B5846, B5848, B5851;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5748: goto B5748;
      5764: goto B5764;
      5765: goto B5765;
      5768: goto B5768;
      5769: goto B5769;
      5775: goto B5775;
      5780: goto B5780;
      5785: goto B5785;
      5791: goto B5791;
      5794: goto B5794;
      5796: goto B5796;
      5826: goto B5826;
      5834: goto B5834;
      5840: goto B5840;
      5846: goto B5846;
      5848: goto B5848;
      5851: goto B5851;
    else D.Trap('invalid continuation') end;
  B5748:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(5769); goto B5769 end else begin D.Step(5764); goto B5764 end;
  B5764:
    PC := 5765;
    D.Enter(10,D.Frame^);
    Exit;
  B5765:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5768;
    D.Enter(42,D.Frame^);
    Exit;
  B5768:
    D.ReturnFrame();
    Exit;
  B5769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5785); goto B5785 end else begin D.Step(5775); goto B5775 end;
  B5775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5780;
    D.Invoke(D.Target(7),2);
    Exit;
  B5780:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5785;
    D.Invoke(D.Target(6),4);
    Exit;
  B5785:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(5794); goto B5794 end else begin D.Step(5791); goto B5791 end;
  B5791:
    D.Trap('TRAP 72');
    Exit;
  B5794:
    D.ResultWord(1);
    PC := 5796;
    D.Enter(1,D.Frame^);
    Exit;
  B5796:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>6) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(Int64(v3)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+1)] := 1;
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Global(4)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>99) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    v13 := Ord(v12 = 1);
    if v13=0 then begin D.Step(5834); goto B5834 end else begin D.Step(5826); goto B5826 end;
  B5826:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    begin D.Step(5840); goto B5840 end;
  B5834:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    begin D.Step(5840); goto B5840 end;
  B5840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5848); goto B5848 end else begin D.Step(5846); goto B5846 end;
  B5846:
    PC := 5848;
    D.Enter(43,D.Frame^);
    Exit;
  B5848:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5851;
    D.Enter(5,D.Frame^);
    Exit;
  B5851:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B5852, B5861, B5873, B5876, B5878, B5904, B5912, B5920, B5926, B5929, B5943, B5946;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5852: goto B5852;
      5861: goto B5861;
      5873: goto B5873;
      5876: goto B5876;
      5878: goto B5878;
      5904: goto B5904;
      5912: goto B5912;
      5920: goto B5920;
      5926: goto B5926;
      5929: goto B5929;
      5943: goto B5943;
      5946: goto B5946;
    else D.Trap('invalid continuation') end;
  B5852:
    D.SaveValues();
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5920); goto B5920 end else begin D.Step(5861); goto B5861 end;
  B5861:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(5876); goto B5876 end else begin D.Step(5873); goto B5873 end;
  B5873:
    D.Trap('TRAP 72');
    Exit;
  B5876:
    D.ResultWord(1);
    PC := 5878;
    D.Enter(1,D.Frame^);
    Exit;
  B5878:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>6) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := 2;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>99) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    v12 := Ord(v11 = 1);
    if v12=0 then begin D.Step(5912); goto B5912 end else begin D.Step(5904); goto B5904 end;
  B5904:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    begin D.Step(5943); goto B5943 end;
  B5912:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    begin D.Step(5943); goto B5943 end;
  B5920:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(5929); goto B5929 end else begin D.Step(5926); goto B5926 end;
  B5926:
    D.Trap('TRAP 72');
    Exit;
  B5929:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>6) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := 3;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    begin D.Step(5943); goto B5943 end;
  B5943:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5946;
    D.Enter(5,D.Frame^);
    Exit;
  B5946:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B5947, B5956, B5957, B5959, B5965, B5966, B5969;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5947: goto B5947;
      5956: goto B5956;
      5957: goto B5957;
      5959: goto B5959;
      5965: goto B5965;
      5966: goto B5966;
      5969: goto B5969;
    else D.Trap('invalid continuation') end;
  B5947:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5957); goto B5957 end else begin D.Step(5956); goto B5956 end;
  B5956:
    D.ReturnFrame();
    Exit;
  B5957:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5959;
    D.Enter(2,D.Frame^);
    Exit;
  B5959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5966); goto B5966 end else begin D.Step(5965); goto B5965 end;
  B5965:
    PC := 5966;
    D.Enter(10,D.Frame^);
    Exit;
  B5966:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 5969;
    D.Enter(6,D.Frame^);
    Exit;
  B5969:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B5970, B5974;
  var v1, v2: LongInt;
  begin
    case PC of
      5970: goto B5970;
      5974: goto B5974;
    else D.Trap('invalid continuation') end;
  B5970:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 5974;
    D.Enter(7,D.Frame^);
    Exit;
  B5974:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B5978, B5992, B5998, B6002, B6004, B6020, B6021, B6025, B6028;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5978: goto B5978;
      5992: goto B5992;
      5998: goto B5998;
      6002: goto B6002;
      6004: goto B6004;
      6020: goto B6020;
      6021: goto B6021;
      6025: goto B6025;
      6028: goto B6028;
    else D.Trap('invalid continuation') end;
  B5978:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 = 3);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(6002); goto B6002 end end else begin D.Step(5992); goto B5992 end;
  B5992:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 8);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6002); goto B6002 end end else begin D.Step(5998); goto B5998 end;
  B5998:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    D.ResultWord(v3);
    begin D.Step(6002); goto B6002 end;
  B6002:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6021); goto B6021 end else begin D.Step(6004); goto B6004 end;
  B6004:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+1)] := 3;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 6020;
    D.Enter(5,D.Frame^);
    Exit;
  B6020:
    D.ReturnFrame();
    Exit;
  B6021:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6025;
    D.Enter(18,D.Frame^);
    Exit;
  B6025:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6028;
    D.Enter(19,D.Frame^);
    Exit;
  B6028:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B6029, B6033;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      6029: goto B6029;
      6033: goto B6033;
    else D.Trap('invalid continuation') end;
  B6029:
    D.Reserve(2);
    D.ResultWord(2);
    PC := 6033;
    D.Enter(1,D.Frame^);
    Exit;
  B6033:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if (v4<0) or (v4>2) then D.Trap('range');
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v9) - (2));
    if (v10<0) or (v10>99) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    if (v11<0) or (v11>2) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := v11;
    v12 := D.Words[D.Global(5)];
    v13 := D.Words[D.Global(4)];
    v14 := LongInt(Int64(v13) - (2));
    if (v14<0) or (v14>99) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+4)];
    if (v15<0) or (v15>2) then D.Trap('range');
    D.Words[D.Check(Int64(v12)+(v14))] := v15;
    v16 := D.Words[D.Global(6)];
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v17) - (1));
    if (v18<0) or (v18>99) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v16)+(v18))];
    D.Words[D.Check(D.Frame^+5)] := v19;
    v20 := D.Words[D.Global(6)];
    v21 := D.Words[D.Global(4)];
    v22 := LongInt(Int64(v21) - (1));
    if (v22<0) or (v22>99) then D.Trap('range');
    v23 := D.Words[D.Global(6)];
    v24 := D.Words[D.Global(4)];
    v25 := LongInt(Int64(v24) - (2));
    if (v25<0) or (v25>99) then D.Trap('range');
    v26 := D.Words[D.Check(Int64(v23)+(v25))];
    D.Words[D.Check(Int64(v20)+(v22))] := v26;
    v27 := D.Words[D.Global(6)];
    v28 := D.Words[D.Global(4)];
    v29 := LongInt(Int64(v28) - (2));
    if (v29<0) or (v29>99) then D.Trap('range');
    v30 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v27)+(v29))] := v30;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B6108, B6120, B6132, B6147, B6150, B6155, B6160, B6162, B6167, B6172, B6174, B6178, B6183, B6185, B6186, B6189, B6191, B6206, B6209, B6214, B6219, B6221, B6226, B6231, B6233, B6237, B6242, B6244, B6245, B6248, B6256, B6259;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6108: goto B6108;
      6120: goto B6120;
      6132: goto B6132;
      6147: goto B6147;
      6150: goto B6150;
      6155: goto B6155;
      6160: goto B6160;
      6162: goto B6162;
      6167: goto B6167;
      6172: goto B6172;
      6174: goto B6174;
      6178: goto B6178;
      6183: goto B6183;
      6185: goto B6185;
      6186: goto B6186;
      6189: goto B6189;
      6191: goto B6191;
      6206: goto B6206;
      6209: goto B6209;
      6214: goto B6214;
      6219: goto B6219;
      6221: goto B6221;
      6226: goto B6226;
      6231: goto B6231;
      6233: goto B6233;
      6237: goto B6237;
      6242: goto B6242;
      6244: goto B6244;
      6245: goto B6245;
      6248: goto B6248;
      6256: goto B6256;
      6259: goto B6259;
    else D.Trap('invalid continuation') end;
  B6108:
    D.Reserve(2);
    v1 := D.Pool()+96;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+100;
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(1);
    PC := 6120;
    D.Enter(1,D.Frame^);
    Exit;
  B6120:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6191); goto B6191 end else begin D.Step(6132); goto B6132 end;
  B6132:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(6185); goto B6185 end else begin D.Step(6147); goto B6147 end;
  B6147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6150:
    D.ResultWord(34);
    PC := 6155;
    D.Invoke(D.Target(3),1);
    Exit;
  B6155:
    D.ResultWord(192);
    PC := 6160;
    D.Invoke(D.Target(3),1);
    Exit;
  B6160:
    begin D.Step(6248); goto B6248 end;
  B6162:
    D.ResultWord(35);
    PC := 6167;
    D.Invoke(D.Target(3),1);
    Exit;
  B6167:
    D.ResultWord(192);
    PC := 6172;
    D.Invoke(D.Target(3),1);
    Exit;
  B6172:
    begin D.Step(6248); goto B6248 end;
  B6174:
    D.ResultWord(11);
    PC := 6178;
    D.Invoke(D.Target(3),1);
    Exit;
  B6178:
    D.ResultWord(194);
    PC := 6183;
    D.Invoke(D.Target(3),1);
    Exit;
  B6183:
    begin D.Step(6248); goto B6248 end;
  B6185:
    v1 := D.Argument();
    begin D.Step(6186); goto B6186 end;
  B6186:
    D.Trap('TRAP 69');
    Exit;
  B6189:
    begin D.Step(6248); goto B6248 end;
  B6191:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(6244); goto B6244 end else begin D.Step(6206); goto B6206 end;
  B6206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6209:
    D.ResultWord(34);
    PC := 6214;
    D.Invoke(D.Target(3),1);
    Exit;
  B6214:
    D.ResultWord(201);
    PC := 6219;
    D.Invoke(D.Target(3),1);
    Exit;
  B6219:
    begin D.Step(6248); goto B6248 end;
  B6221:
    D.ResultWord(35);
    PC := 6226;
    D.Invoke(D.Target(3),1);
    Exit;
  B6226:
    D.ResultWord(201);
    PC := 6231;
    D.Invoke(D.Target(3),1);
    Exit;
  B6231:
    begin D.Step(6248); goto B6248 end;
  B6233:
    D.ResultWord(11);
    PC := 6237;
    D.Invoke(D.Target(3),1);
    Exit;
  B6237:
    D.ResultWord(203);
    PC := 6242;
    D.Invoke(D.Target(3),1);
    Exit;
  B6242:
    begin D.Step(6248); goto B6248 end;
  B6244:
    v1 := D.Argument();
    begin D.Step(6245); goto B6245 end;
  B6245:
    D.Trap('TRAP 69');
    Exit;
  B6248:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(6259); goto B6259 end else begin D.Step(6256); goto B6256 end;
  B6256:
    D.Trap('TRAP 72');
    Exit;
  B6259:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B6260, B6267, B6268, B6270, B6276, B6284, B6290, B6308, B6314, B6318, B6321, B6327, B6332, B6334, B6339, B6346, B6350, B6352, B6357, B6364, B6368, B6374, B6379, B6383, B6388, B6395, B6401, B6403, B6408, B6412, B6417, B6424, B6428, B6433, B6442, B6448, B6452, B6453, B6460, B6466, B6471, B6478, B6482, B6483, B6488, B6495, B6499;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6260: goto B6260;
      6267: goto B6267;
      6268: goto B6268;
      6270: goto B6270;
      6276: goto B6276;
      6284: goto B6284;
      6290: goto B6290;
      6308: goto B6308;
      6314: goto B6314;
      6318: goto B6318;
      6321: goto B6321;
      6327: goto B6327;
      6332: goto B6332;
      6334: goto B6334;
      6339: goto B6339;
      6346: goto B6346;
      6350: goto B6350;
      6352: goto B6352;
      6357: goto B6357;
      6364: goto B6364;
      6368: goto B6368;
      6374: goto B6374;
      6379: goto B6379;
      6383: goto B6383;
      6388: goto B6388;
      6395: goto B6395;
      6401: goto B6401;
      6403: goto B6403;
      6408: goto B6408;
      6412: goto B6412;
      6417: goto B6417;
      6424: goto B6424;
      6428: goto B6428;
      6433: goto B6433;
      6442: goto B6442;
      6448: goto B6448;
      6452: goto B6452;
      6453: goto B6453;
      6460: goto B6460;
      6466: goto B6466;
      6471: goto B6471;
      6478: goto B6478;
      6482: goto B6482;
      6483: goto B6483;
      6488: goto B6488;
      6495: goto B6495;
      6499: goto B6499;
    else D.Trap('invalid continuation') end;
  B6260:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6268); goto B6268 end else begin D.Step(6267); goto B6267 end;
  B6267:
    D.ReturnFrame();
    Exit;
  B6268:
    D.ResultWord(1);
    PC := 6270;
    D.Enter(1,D.Frame^);
    Exit;
  B6270:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6284); goto B6284 end else begin D.Step(6276); goto B6276 end;
  B6276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,15 and 31);
    v3 := LongInt(Cardinal(v2) shl (11 and 31));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6290); goto B6290 end;
  B6284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,15 and 31);
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6290); goto B6290 end;
  B6290:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (32767);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.Step(6314); goto B6314 end else begin D.Step(6308); goto B6308 end;
  B6308:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(6318); goto B6318 end;
  B6314:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(6318); goto B6318 end;
  B6318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6448); goto B6448 end else begin D.Step(6321); goto B6321 end;
  B6321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6332); goto B6332 end end else begin D.Step(6327); goto B6327 end;
  B6327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(6332); goto B6332 end;
  B6332:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6352); goto B6352 end else begin D.Step(6334); goto B6334 end;
  B6334:
    D.ResultWord(131);
    PC := 6339;
    D.Invoke(D.Target(3),1);
    Exit;
  B6339:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 6346;
    D.Invoke(D.Target(3),1);
    Exit;
  B6346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6350;
    D.Invoke(D.Target(3),1);
    Exit;
  B6350:
    begin D.Step(6368); goto B6368 end;
  B6352:
    D.ResultWord(129);
    PC := 6357;
    D.Invoke(D.Target(3),1);
    Exit;
  B6357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 6364;
    D.Invoke(D.Target(3),1);
    Exit;
  B6364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6368;
    D.Invoke(D.Target(3),2);
    Exit;
  B6368:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6403); goto B6403 end else begin D.Step(6374); goto B6374 end;
  B6374:
    D.ResultWord(121);
    PC := 6379;
    D.Invoke(D.Target(3),1);
    Exit;
  B6379:
    D.ResultWord(8);
    PC := 6383;
    D.Invoke(D.Target(3),1);
    Exit;
  B6383:
    D.ResultWord(129);
    PC := 6388;
    D.Invoke(D.Target(3),1);
    Exit;
  B6388:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 6395;
    D.Invoke(D.Target(3),1);
    Exit;
  B6395:
    D.ResultWord(2048);
    PC := 6401;
    D.Invoke(D.Target(3),2);
    Exit;
  B6401:
    begin D.Step(6428); goto B6428 end;
  B6403:
    D.ResultWord(121);
    PC := 6408;
    D.Invoke(D.Target(3),1);
    Exit;
  B6408:
    D.ResultWord(7);
    PC := 6412;
    D.Invoke(D.Target(3),1);
    Exit;
  B6412:
    D.ResultWord(131);
    PC := 6417;
    D.Invoke(D.Target(3),1);
    Exit;
  B6417:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 6424;
    D.Invoke(D.Target(3),1);
    Exit;
  B6424:
    D.ResultWord(8);
    PC := 6428;
    D.Invoke(D.Target(3),1);
    Exit;
  B6428:
    D.ResultWord(129);
    PC := 6433;
    D.Invoke(D.Target(3),1);
    Exit;
  B6433:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 6442;
    D.Invoke(D.Target(3),1);
    Exit;
  B6442:
    D.ResultWord(32767);
    PC := 6448;
    D.Invoke(D.Target(3),2);
    Exit;
  B6448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6453); goto B6453 end else begin D.Step(6452); goto B6452 end;
  B6452:
    D.ReturnFrame();
    Exit;
  B6453:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(6483); goto B6483 end else begin D.Step(6460); goto B6460 end;
  B6460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(6483); goto B6483 end else begin D.Step(6466); goto B6466 end;
  B6466:
    D.ResultWord(131);
    PC := 6471;
    D.Invoke(D.Target(3),1);
    Exit;
  B6471:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 6478;
    D.Invoke(D.Target(3),1);
    Exit;
  B6478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6482;
    D.Invoke(D.Target(3),1);
    Exit;
  B6482:
    D.ReturnFrame();
    Exit;
  B6483:
    D.ResultWord(129);
    PC := 6488;
    D.Invoke(D.Target(3),1);
    Exit;
  B6488:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 6495;
    D.Invoke(D.Target(3),1);
    Exit;
  B6495:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6499;
    D.Invoke(D.Target(3),2);
    Exit;
  B6499:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B6500, B6507, B6508, B6510, B6516, B6524, B6530, B6548, B6554, B6558, B6561, B6567, B6572, B6574, B6579, B6588, B6592, B6594, B6599, B6608, B6612, B6618, B6623, B6627, B6632, B6641, B6647, B6649, B6654, B6658, B6663, B6672, B6676, B6681, B6690, B6696, B6700, B6701, B6708, B6714, B6719, B6728, B6732, B6733, B6738, B6747, B6751;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6500: goto B6500;
      6507: goto B6507;
      6508: goto B6508;
      6510: goto B6510;
      6516: goto B6516;
      6524: goto B6524;
      6530: goto B6530;
      6548: goto B6548;
      6554: goto B6554;
      6558: goto B6558;
      6561: goto B6561;
      6567: goto B6567;
      6572: goto B6572;
      6574: goto B6574;
      6579: goto B6579;
      6588: goto B6588;
      6592: goto B6592;
      6594: goto B6594;
      6599: goto B6599;
      6608: goto B6608;
      6612: goto B6612;
      6618: goto B6618;
      6623: goto B6623;
      6627: goto B6627;
      6632: goto B6632;
      6641: goto B6641;
      6647: goto B6647;
      6649: goto B6649;
      6654: goto B6654;
      6658: goto B6658;
      6663: goto B6663;
      6672: goto B6672;
      6676: goto B6676;
      6681: goto B6681;
      6690: goto B6690;
      6696: goto B6696;
      6700: goto B6700;
      6701: goto B6701;
      6708: goto B6708;
      6714: goto B6714;
      6719: goto B6719;
      6728: goto B6728;
      6732: goto B6732;
      6733: goto B6733;
      6738: goto B6738;
      6747: goto B6747;
      6751: goto B6751;
    else D.Trap('invalid continuation') end;
  B6500:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6508); goto B6508 end else begin D.Step(6507); goto B6507 end;
  B6507:
    D.ReturnFrame();
    Exit;
  B6508:
    D.ResultWord(1);
    PC := 6510;
    D.Enter(1,D.Frame^);
    Exit;
  B6510:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6524); goto B6524 end else begin D.Step(6516); goto B6516 end;
  B6516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,15 and 31);
    v3 := LongInt(Cardinal(v2) shl (11 and 31));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6530); goto B6530 end;
  B6524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,15 and 31);
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6530); goto B6530 end;
  B6530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (32767);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.Step(6554); goto B6554 end else begin D.Step(6548); goto B6548 end;
  B6548:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(6558); goto B6558 end;
  B6554:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(6558); goto B6558 end;
  B6558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6696); goto B6696 end else begin D.Step(6561); goto B6561 end;
  B6561:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6572); goto B6572 end end else begin D.Step(6567); goto B6567 end;
  B6567:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(6572); goto B6572 end;
  B6572:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6594); goto B6594 end else begin D.Step(6574); goto B6574 end;
  B6574:
    D.ResultWord(131);
    PC := 6579;
    D.Invoke(D.Target(3),1);
    Exit;
  B6579:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 6588;
    D.Invoke(D.Target(3),1);
    Exit;
  B6588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6592;
    D.Invoke(D.Target(3),1);
    Exit;
  B6592:
    begin D.Step(6612); goto B6612 end;
  B6594:
    D.ResultWord(129);
    PC := 6599;
    D.Invoke(D.Target(3),1);
    Exit;
  B6599:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 6608;
    D.Invoke(D.Target(3),1);
    Exit;
  B6608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6612;
    D.Invoke(D.Target(3),2);
    Exit;
  B6612:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6649); goto B6649 end else begin D.Step(6618); goto B6618 end;
  B6618:
    D.ResultWord(121);
    PC := 6623;
    D.Invoke(D.Target(3),1);
    Exit;
  B6623:
    D.ResultWord(8);
    PC := 6627;
    D.Invoke(D.Target(3),1);
    Exit;
  B6627:
    D.ResultWord(129);
    PC := 6632;
    D.Invoke(D.Target(3),1);
    Exit;
  B6632:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 6641;
    D.Invoke(D.Target(3),1);
    Exit;
  B6641:
    D.ResultWord(2048);
    PC := 6647;
    D.Invoke(D.Target(3),2);
    Exit;
  B6647:
    begin D.Step(6676); goto B6676 end;
  B6649:
    D.ResultWord(121);
    PC := 6654;
    D.Invoke(D.Target(3),1);
    Exit;
  B6654:
    D.ResultWord(7);
    PC := 6658;
    D.Invoke(D.Target(3),1);
    Exit;
  B6658:
    D.ResultWord(131);
    PC := 6663;
    D.Invoke(D.Target(3),1);
    Exit;
  B6663:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 6672;
    D.Invoke(D.Target(3),1);
    Exit;
  B6672:
    D.ResultWord(8);
    PC := 6676;
    D.Invoke(D.Target(3),1);
    Exit;
  B6676:
    D.ResultWord(129);
    PC := 6681;
    D.Invoke(D.Target(3),1);
    Exit;
  B6681:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 6690;
    D.Invoke(D.Target(3),1);
    Exit;
  B6690:
    D.ResultWord(32767);
    PC := 6696;
    D.Invoke(D.Target(3),2);
    Exit;
  B6696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6701); goto B6701 end else begin D.Step(6700); goto B6700 end;
  B6700:
    D.ReturnFrame();
    Exit;
  B6701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(6733); goto B6733 end else begin D.Step(6708); goto B6708 end;
  B6708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(6733); goto B6733 end else begin D.Step(6714); goto B6714 end;
  B6714:
    D.ResultWord(131);
    PC := 6719;
    D.Invoke(D.Target(3),1);
    Exit;
  B6719:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 6728;
    D.Invoke(D.Target(3),1);
    Exit;
  B6728:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6732;
    D.Invoke(D.Target(3),1);
    Exit;
  B6732:
    D.ReturnFrame();
    Exit;
  B6733:
    D.ResultWord(129);
    PC := 6738;
    D.Invoke(D.Target(3),1);
    Exit;
  B6738:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 6747;
    D.Invoke(D.Target(3),1);
    Exit;
  B6747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6751;
    D.Invoke(D.Target(3),2);
    Exit;
  B6751:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B6752, B6768, B6772, B6773, B6775, B6787, B6793, B6797, B6822, B6825, B6831, B6840, B6847, B6860, B6861, B6867, B6876, B6883, B6895, B6900, B6909, B6911, B6916, B6925, B6930, B6935, B6944, B6946, B6951, B6957, B6964, B6969, B6977, B6981, B6983, B6987, B6992, B6997, B7005, B7013, B7020, B7024, B7026, B7031, B7038, B7042, B7043, B7047, B7052, B7059, B7063, B7064, B7073, B7078, B7084, B7089, B7095, B7100, B7117, B7122, B7131, B7136, B7143, B7149, B7158, B7162, B7163, B7172, B7176, B7177, B7192, B7195, B7209, B7212, B7217, B7222, B7226, B7249, B7254, B7259, B7264, B7268, B7277, B7282, B7291, B7296, B7303, B7309, B7318, B7322, B7323, B7332, B7336, B7337, B7342, B7348;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6752: goto B6752;
      6768: goto B6768;
      6772: goto B6772;
      6773: goto B6773;
      6775: goto B6775;
      6787: goto B6787;
      6793: goto B6793;
      6797: goto B6797;
      6822: goto B6822;
      6825: goto B6825;
      6831: goto B6831;
      6840: goto B6840;
      6847: goto B6847;
      6860: goto B6860;
      6861: goto B6861;
      6867: goto B6867;
      6876: goto B6876;
      6883: goto B6883;
      6895: goto B6895;
      6900: goto B6900;
      6909: goto B6909;
      6911: goto B6911;
      6916: goto B6916;
      6925: goto B6925;
      6930: goto B6930;
      6935: goto B6935;
      6944: goto B6944;
      6946: goto B6946;
      6951: goto B6951;
      6957: goto B6957;
      6964: goto B6964;
      6969: goto B6969;
      6977: goto B6977;
      6981: goto B6981;
      6983: goto B6983;
      6987: goto B6987;
      6992: goto B6992;
      6997: goto B6997;
      7005: goto B7005;
      7013: goto B7013;
      7020: goto B7020;
      7024: goto B7024;
      7026: goto B7026;
      7031: goto B7031;
      7038: goto B7038;
      7042: goto B7042;
      7043: goto B7043;
      7047: goto B7047;
      7052: goto B7052;
      7059: goto B7059;
      7063: goto B7063;
      7064: goto B7064;
      7073: goto B7073;
      7078: goto B7078;
      7084: goto B7084;
      7089: goto B7089;
      7095: goto B7095;
      7100: goto B7100;
      7117: goto B7117;
      7122: goto B7122;
      7131: goto B7131;
      7136: goto B7136;
      7143: goto B7143;
      7149: goto B7149;
      7158: goto B7158;
      7162: goto B7162;
      7163: goto B7163;
      7172: goto B7172;
      7176: goto B7176;
      7177: goto B7177;
      7192: goto B7192;
      7195: goto B7195;
      7209: goto B7209;
      7212: goto B7212;
      7217: goto B7217;
      7222: goto B7222;
      7226: goto B7226;
      7249: goto B7249;
      7254: goto B7254;
      7259: goto B7259;
      7264: goto B7264;
      7268: goto B7268;
      7277: goto B7277;
      7282: goto B7282;
      7291: goto B7291;
      7296: goto B7296;
      7303: goto B7303;
      7309: goto B7309;
      7318: goto B7318;
      7322: goto B7322;
      7323: goto B7323;
      7332: goto B7332;
      7336: goto B7336;
      7337: goto B7337;
      7342: goto B7342;
      7348: goto B7348;
    else D.Trap('invalid continuation') end;
  B6752:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+109;
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(6773); goto B6773 end else begin D.Step(6768); goto B6768 end;
  B6768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 6772;
    D.Enter(44,D.Frame^);
    Exit;
  B6772:
    D.ReturnFrame();
    Exit;
  B6773:
    D.ResultWord(4);
    PC := 6775;
    D.Enter(2,D.Frame^);
    Exit;
  B6775:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6793); goto B6793 end else begin D.Step(6787); goto B6787 end;
  B6787:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(6797); goto B6797 end;
  B6793:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(6797); goto B6797 end;
  B6797:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+4)] := 4;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) - (4));
    v11 := Ord((v10>=0) and (v10<=11));
    D.ResultWord(v10);
    if v11=0 then begin PC := 7707; Exit end else begin D.Step(6822); goto B6822 end;
  B6822:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6825:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6840); goto B6840 end else begin D.Step(6831); goto B6831 end;
  B6831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(6847); goto B6847 end;
  B6840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(6847); goto B6847 end;
  B6847:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (16 and 31));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := v4 and (32767);
    v6 := LongInt(Int64(v2) + (v5));
    D.ResultWord(v6);
    PC := 6860;
    D.Enter(32,D.Frame^);
    Exit;
  B6860:
    D.ReturnFrame();
    Exit;
  B6861:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6876); goto B6876 end else begin D.Step(6867); goto B6867 end;
  B6867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(6883); goto B6883 end;
  B6876:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(6883); goto B6883 end;
  B6883:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6911); goto B6911 end else begin D.Step(6895); goto B6895 end;
  B6895:
    D.ResultWord(184);
    PC := 6900;
    D.Invoke(D.Target(3),1);
    Exit;
  B6900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (32767);
    D.ResultWord(v3);
    PC := 6909;
    D.Invoke(D.Target(3),2);
    Exit;
  B6909:
    begin D.Step(6925); goto B6925 end;
  B6911:
    D.ResultWord(185);
    PC := 6916;
    D.Invoke(D.Target(3),1);
    Exit;
  B6916:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (32767);
    D.ResultWord(v3);
    PC := 6925;
    D.Invoke(D.Target(3),2);
    Exit;
  B6925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6946); goto B6946 end else begin D.Step(6930); goto B6930 end;
  B6930:
    D.ResultWord(140);
    PC := 6935;
    D.Invoke(D.Target(3),1);
    Exit;
  B6935:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 6944;
    D.Invoke(D.Target(3),1);
    Exit;
  B6944:
    begin D.Step(7013); goto B7013 end;
  B6946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 6951;
    D.Invoke(D.Target(4),7);
    Exit;
  B6951:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6983); goto B6983 end else begin D.Step(6957); goto B6957 end;
  B6957:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 65534);
    if v2=0 then begin D.Step(6983); goto B6983 end else begin D.Step(6964); goto B6964 end;
  B6964:
    D.ResultWord(139);
    PC := 6969;
    D.Invoke(D.Target(3),1);
    Exit;
  B6969:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 6977;
    D.Invoke(D.Target(3),1);
    Exit;
  B6977:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6981;
    D.Invoke(D.Target(3),2);
    Exit;
  B6981:
    begin D.Step(7013); goto B7013 end;
  B6983:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 6987;
    D.Enter(38,D.Frame^);
    Exit;
  B6987:
    D.ResultWord(38);
    PC := 6992;
    D.Invoke(D.Target(3),1);
    Exit;
  B6992:
    D.ResultWord(139);
    PC := 6997;
    D.Invoke(D.Target(3),1);
    Exit;
  B6997:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 7005;
    D.Invoke(D.Target(3),1);
    Exit;
  B7005:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (32767);
    D.ResultWord(v2);
    PC := 7013;
    D.Invoke(D.Target(3),2);
    Exit;
  B7013:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7024); goto B7024 end end else begin D.Step(7020); goto B7020 end;
  B7020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 127);
    D.ResultWord(v2);
    begin D.Step(7024); goto B7024 end;
  B7024:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7043); goto B7043 end else begin D.Step(7026); goto B7026 end;
  B7026:
    D.ResultWord(129);
    PC := 7031;
    D.Invoke(D.Target(3),1);
    Exit;
  B7031:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 7038;
    D.Invoke(D.Target(3),1);
    Exit;
  B7038:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7042;
    D.Invoke(D.Target(3),2);
    Exit;
  B7042:
    D.ReturnFrame();
    Exit;
  B7043:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin PC := 7729; Exit end else begin D.Step(7047); goto B7047 end;
  B7047:
    D.ResultWord(131);
    PC := 7052;
    D.Invoke(D.Target(3),1);
    Exit;
  B7052:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 7059;
    D.Invoke(D.Target(3),1);
    Exit;
  B7059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7063;
    D.Invoke(D.Target(3),1);
    Exit;
  B7063:
    D.ReturnFrame();
    Exit;
  B7064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 12);
    if v5=0 then begin D.Step(7078); goto B7078 end else begin D.Step(7073); goto B7073 end;
  B7073:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7078;
    D.Enter(9,D.Frame^);
    Exit;
  B7078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(7089); goto B7089 end else begin D.Step(7084); goto B7084 end;
  B7084:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7089;
    D.Enter(9,D.Frame^);
    Exit;
  B7089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 14);
    if v3=0 then begin D.Step(7100); goto B7100 end else begin D.Step(7095); goto B7095 end;
  B7095:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7100;
    D.Enter(9,D.Frame^);
    Exit;
  B7100:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(4),11);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(4),12);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v3)+Int64(v5)*7);
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v2 = v8);
    if v9=0 then begin D.Step(7177); goto B7177 end else begin D.Step(7117); goto B7117 end;
  B7117:
    D.ResultWord(140);
    PC := 7122;
    D.Invoke(D.Target(3),1);
    Exit;
  B7122:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 7131;
    D.Invoke(D.Target(3),1);
    Exit;
  B7131:
    D.ResultWord(141);
    PC := 7136;
    D.Invoke(D.Target(3),1);
    Exit;
  B7136:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(7163); goto B7163 end else begin D.Step(7143); goto B7143 end;
  B7143:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(7163); goto B7163 end else begin D.Step(7149); goto B7149 end;
  B7149:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(70) + (v2));
    D.ResultWord(v3);
    PC := 7158;
    D.Invoke(D.Target(3),1);
    Exit;
  B7158:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7162;
    D.Invoke(D.Target(3),1);
    Exit;
  B7162:
    D.ReturnFrame();
    Exit;
  B7163:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(134) + (v2));
    D.ResultWord(v3);
    PC := 7172;
    D.Invoke(D.Target(3),1);
    Exit;
  B7172:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7176;
    D.Invoke(D.Target(3),2);
    Exit;
  B7176:
    D.ReturnFrame();
    Exit;
  B7177:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(7195); goto B7195 end else begin D.Step(7192); goto B7192 end;
  B7192:
    D.Trap('TRAP 72');
    Exit;
  B7195:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(7212); goto B7212 end else begin D.Step(7209); goto B7209 end;
  B7209:
    D.Trap('TRAP 72');
    Exit;
  B7212:
    D.ResultWord(139);
    PC := 7217;
    D.Invoke(D.Target(3),1);
    Exit;
  B7217:
    D.ResultWord(118);
    PC := 7222;
    D.Invoke(D.Target(3),1);
    Exit;
  B7222:
    D.ResultWord(4);
    PC := 7226;
    D.Invoke(D.Target(3),1);
    Exit;
  B7226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.ExternalWord(D.Target(4),11);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(4),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := Ord(v3 <= v9);
    if v10=0 then begin D.Step(7277); goto B7277 end else begin D.Step(7249); goto B7249 end;
  B7249:
    D.ResultWord(54);
    PC := 7254;
    D.Invoke(D.Target(3),1);
    Exit;
  B7254:
    D.ResultWord(139);
    PC := 7259;
    D.Invoke(D.Target(3),1);
    Exit;
  B7259:
    D.ResultWord(116);
    PC := 7264;
    D.Invoke(D.Target(3),1);
    Exit;
  B7264:
    D.ResultWord(4);
    PC := 7268;
    D.Invoke(D.Target(3),1);
    Exit;
  B7268:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7249); goto B7249 end else begin D.Step(7277); goto B7277 end;
  B7277:
    D.ResultWord(140);
    PC := 7282;
    D.Invoke(D.Target(3),1);
    Exit;
  B7282:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 7291;
    D.Invoke(D.Target(3),1);
    Exit;
  B7291:
    D.ResultWord(141);
    PC := 7296;
    D.Invoke(D.Target(3),1);
    Exit;
  B7296:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(7323); goto B7323 end else begin D.Step(7303); goto B7303 end;
  B7303:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(7323); goto B7323 end else begin D.Step(7309); goto B7309 end;
  B7309:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(68) + (v2));
    D.ResultWord(v3);
    PC := 7318;
    D.Invoke(D.Target(3),1);
    Exit;
  B7318:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7322;
    D.Invoke(D.Target(3),1);
    Exit;
  B7322:
    D.ReturnFrame();
    Exit;
  B7323:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(132) + (v2));
    D.ResultWord(v3);
    PC := 7332;
    D.Invoke(D.Target(3),1);
    Exit;
  B7332:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7336;
    D.Invoke(D.Target(3),2);
    Exit;
  B7336:
    D.ReturnFrame();
    Exit;
  B7337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3=0 then begin PC := 7380; Exit end else begin D.Step(7342); goto B7342 end;
  B7342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin PC := 7365; Exit end else begin D.Step(7348); goto B7348 end;
  B7348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 65532);
    if v3=0 then begin PC := 7365; Exit end else begin PC := 7356; Exit end;
  end;
  procedure Routine21_1;
  label B7356, B7363, B7365, B7372, B7378, B7380, B7385, B7391, B7398, B7404, B7412, B7417, B7421, B7425, B7432, B7434, B7439, B7444, B7448, B7455, B7461, B7463, B7467, B7472, B7478, B7486, B7491, B7495, B7499, B7506, B7508, B7513, B7518, B7522, B7529, B7535, B7539, B7540, B7546, B7549, B7558, B7563, B7580, B7590, B7592, B7607, B7610, B7624, B7627, B7632, B7637, B7641, B7664, B7669, B7674, B7679, B7683, B7692, B7702, B7706, B7707, B7722, B7729;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7356: goto B7356;
      7363: goto B7363;
      7365: goto B7365;
      7372: goto B7372;
      7378: goto B7378;
      7380: goto B7380;
      7385: goto B7385;
      7391: goto B7391;
      7398: goto B7398;
      7404: goto B7404;
      7412: goto B7412;
      7417: goto B7417;
      7421: goto B7421;
      7425: goto B7425;
      7432: goto B7432;
      7434: goto B7434;
      7439: goto B7439;
      7444: goto B7444;
      7448: goto B7448;
      7455: goto B7455;
      7461: goto B7461;
      7463: goto B7463;
      7467: goto B7467;
      7472: goto B7472;
      7478: goto B7478;
      7486: goto B7486;
      7491: goto B7491;
      7495: goto B7495;
      7499: goto B7499;
      7506: goto B7506;
      7508: goto B7508;
      7513: goto B7513;
      7518: goto B7518;
      7522: goto B7522;
      7529: goto B7529;
      7535: goto B7535;
      7539: goto B7539;
      7540: goto B7540;
      7546: goto B7546;
      7549: goto B7549;
      7558: goto B7558;
      7563: goto B7563;
      7580: goto B7580;
      7590: goto B7590;
      7592: goto B7592;
      7607: goto B7607;
      7610: goto B7610;
      7624: goto B7624;
      7627: goto B7627;
      7632: goto B7632;
      7637: goto B7637;
      7641: goto B7641;
      7664: goto B7664;
      7669: goto B7669;
      7674: goto B7674;
      7679: goto B7679;
      7683: goto B7683;
      7692: goto B7692;
      7702: goto B7702;
      7706: goto B7706;
      7707: goto B7707;
      7722: goto B7722;
      7729: goto B7729;
    else D.Trap('invalid continuation') end;
  B7356:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 7363;
    D.Enter(33,D.Frame^);
    Exit;
  B7363:
    begin D.Step(7535); goto B7535 end;
  B7365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    PC := 7372;
    D.Enter(38,D.Frame^);
    Exit;
  B7372:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 7378;
    D.Enter(33,D.Frame^);
    Exit;
  B7378:
    begin D.Step(7535); goto B7535 end;
  B7380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 7385;
    D.Invoke(D.Target(4),7);
    Exit;
  B7385:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(7463); goto B7463 end else begin D.Step(7391); goto B7391 end;
  B7391:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 65534);
    if v2=0 then begin D.Step(7463); goto B7463 end else begin D.Step(7398); goto B7398 end;
  B7398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7434); goto B7434 end else begin D.Step(7404); goto B7404 end;
  B7404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 65532);
    if v3=0 then begin D.Step(7434); goto B7434 end else begin D.Step(7412); goto B7412 end;
  B7412:
    D.ResultWord(142);
    PC := 7417;
    D.Invoke(D.Target(3),1);
    Exit;
  B7417:
    D.ResultWord(6);
    PC := 7421;
    D.Invoke(D.Target(3),1);
    Exit;
  B7421:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7425;
    D.Invoke(D.Target(3),2);
    Exit;
  B7425:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 7432;
    D.Enter(33,D.Frame^);
    Exit;
  B7432:
    begin D.Step(7535); goto B7535 end;
  B7434:
    D.ResultWord(139);
    PC := 7439;
    D.Invoke(D.Target(3),1);
    Exit;
  B7439:
    D.ResultWord(54);
    PC := 7444;
    D.Invoke(D.Target(3),1);
    Exit;
  B7444:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7448;
    D.Invoke(D.Target(3),2);
    Exit;
  B7448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    PC := 7455;
    D.Enter(37,D.Frame^);
    Exit;
  B7455:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 7461;
    D.Enter(33,D.Frame^);
    Exit;
  B7461:
    begin D.Step(7535); goto B7535 end;
  B7463:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 7467;
    D.Enter(38,D.Frame^);
    Exit;
  B7467:
    D.ResultWord(38);
    PC := 7472;
    D.Invoke(D.Target(3),1);
    Exit;
  B7472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7508); goto B7508 end else begin D.Step(7478); goto B7478 end;
  B7478:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 65532);
    if v3=0 then begin D.Step(7508); goto B7508 end else begin D.Step(7486); goto B7486 end;
  B7486:
    D.ResultWord(142);
    PC := 7491;
    D.Invoke(D.Target(3),1);
    Exit;
  B7491:
    D.ResultWord(6);
    PC := 7495;
    D.Invoke(D.Target(3),1);
    Exit;
  B7495:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7499;
    D.Invoke(D.Target(3),2);
    Exit;
  B7499:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 7506;
    D.Enter(33,D.Frame^);
    Exit;
  B7506:
    begin D.Step(7535); goto B7535 end;
  B7508:
    D.ResultWord(139);
    PC := 7513;
    D.Invoke(D.Target(3),1);
    Exit;
  B7513:
    D.ResultWord(54);
    PC := 7518;
    D.Invoke(D.Target(3),1);
    Exit;
  B7518:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7522;
    D.Invoke(D.Target(3),2);
    Exit;
  B7522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    PC := 7529;
    D.Enter(37,D.Frame^);
    Exit;
  B7529:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 7535;
    D.Enter(33,D.Frame^);
    Exit;
  B7535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 7539;
    D.Enter(44,D.Frame^);
    Exit;
  B7539:
    D.ReturnFrame();
    Exit;
  B7540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(7549); goto B7549 end else begin D.Step(7546); goto B7546 end;
  B7546:
    D.Trap('TRAP 72');
    Exit;
  B7549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 15);
    if v5=0 then begin D.Step(7563); goto B7563 end else begin D.Step(7558); goto B7558 end;
  B7558:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7563;
    D.Enter(9,D.Frame^);
    Exit;
  B7563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(4),11);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(4),12);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v3)+Int64(v5)*7);
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v2 = v8);
    if v9=0 then begin D.Step(7592); goto B7592 end else begin D.Step(7580); goto B7580 end;
  B7580:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and (65535);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 7590;
    D.Enter(33,D.Frame^);
    Exit;
  B7590:
    begin D.Step(7702); goto B7702 end;
  B7592:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(7610); goto B7610 end else begin D.Step(7607); goto B7607 end;
  B7607:
    D.Trap('TRAP 72');
    Exit;
  B7610:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(7627); goto B7627 end else begin D.Step(7624); goto B7624 end;
  B7624:
    D.Trap('TRAP 72');
    Exit;
  B7627:
    D.ResultWord(139);
    PC := 7632;
    D.Invoke(D.Target(3),1);
    Exit;
  B7632:
    D.ResultWord(118);
    PC := 7637;
    D.Invoke(D.Target(3),1);
    Exit;
  B7637:
    D.ResultWord(4);
    PC := 7641;
    D.Invoke(D.Target(3),1);
    Exit;
  B7641:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.ExternalWord(D.Target(4),11);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(4),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := Ord(v3 <= v9);
    if v10=0 then begin D.Step(7692); goto B7692 end else begin D.Step(7664); goto B7664 end;
  B7664:
    D.ResultWord(54);
    PC := 7669;
    D.Invoke(D.Target(3),1);
    Exit;
  B7669:
    D.ResultWord(139);
    PC := 7674;
    D.Invoke(D.Target(3),1);
    Exit;
  B7674:
    D.ResultWord(116);
    PC := 7679;
    D.Invoke(D.Target(3),1);
    Exit;
  B7679:
    D.ResultWord(4);
    PC := 7683;
    D.Invoke(D.Target(3),1);
    Exit;
  B7683:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7664); goto B7664 end else begin D.Step(7692); goto B7692 end;
  B7692:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and (65535);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 7702;
    D.Enter(33,D.Frame^);
    Exit;
  B7702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 7706;
    D.Enter(44,D.Frame^);
    Exit;
  B7706:
    D.ReturnFrame();
    Exit;
  B7707:
    v1 := D.Argument();
    v2 := D.Pool()+104;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 7722;
    D.Invoke(D.Target(9),5);
    Exit;
  B7722:
    D.Release(1);
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B7729:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B7730, B7738, B7750, B7756, B7760, B7775, B7778, B7783, B7792, B7793, B7798, B7807, B7808, B7813, B7822, B7827, B7836, B7841, B7850, B7854, B7855, B7856, B7859;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7730: goto B7730;
      7738: goto B7738;
      7750: goto B7750;
      7756: goto B7756;
      7760: goto B7760;
      7775: goto B7775;
      7778: goto B7778;
      7783: goto B7783;
      7792: goto B7792;
      7793: goto B7793;
      7798: goto B7798;
      7807: goto B7807;
      7808: goto B7808;
      7813: goto B7813;
      7822: goto B7822;
      7827: goto B7827;
      7836: goto B7836;
      7841: goto B7841;
      7850: goto B7850;
      7854: goto B7854;
      7855: goto B7855;
      7856: goto B7856;
      7859: goto B7859;
    else D.Trap('invalid continuation') end;
  B7730:
    D.Reserve(3);
    v1 := D.Pool()+121;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(1);
    PC := 7738;
    D.Enter(1,D.Frame^);
    Exit;
  B7738:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(7756); goto B7756 end else begin D.Step(7750); goto B7750 end;
  B7750:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 2;
    begin D.Step(7760); goto B7760 end;
  B7756:
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(7760); goto B7760 end;
  B7760:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(7855); goto B7855 end else begin D.Step(7775); goto B7775 end;
  B7775:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7778:
    D.ResultWord(246);
    PC := 7783;
    D.Invoke(D.Target(3),1);
    Exit;
  B7783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7792;
    D.Invoke(D.Target(3),1);
    Exit;
  B7792:
    D.ReturnFrame();
    Exit;
  B7793:
    D.ResultWord(247);
    PC := 7798;
    D.Invoke(D.Target(3),1);
    Exit;
  B7798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7807;
    D.Invoke(D.Target(3),1);
    Exit;
  B7807:
    D.ReturnFrame();
    Exit;
  B7808:
    D.ResultWord(247);
    PC := 7813;
    D.Invoke(D.Target(3),1);
    Exit;
  B7813:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7822;
    D.Invoke(D.Target(3),1);
    Exit;
  B7822:
    D.ResultWord(247);
    PC := 7827;
    D.Invoke(D.Target(3),1);
    Exit;
  B7827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7836;
    D.Invoke(D.Target(3),1);
    Exit;
  B7836:
    D.ResultWord(131);
    PC := 7841;
    D.Invoke(D.Target(3),1);
    Exit;
  B7841:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7850;
    D.Invoke(D.Target(3),1);
    Exit;
  B7850:
    D.ResultWord(0);
    PC := 7854;
    D.Invoke(D.Target(3),1);
    Exit;
  B7854:
    D.ReturnFrame();
    Exit;
  B7855:
    v1 := D.Argument();
    begin D.Step(7856); goto B7856 end;
  B7856:
    D.Trap('TRAP 69');
    Exit;
  B7859:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B7860, B7869, B7881, B7887, B7891, B7906, B7909, B7920, B7925, B7934, B7943, B7944, B7955, B7960, B7969, B7978, B7979, B7985, B7990, B8001, B8005, B8010, B8012, B8017, B8021, B8026, B8037, B8042, B8051, B8056, B8065, B8074, B8075, B8076, B8079;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7860: goto B7860;
      7869: goto B7869;
      7881: goto B7881;
      7887: goto B7887;
      7891: goto B7891;
      7906: goto B7906;
      7909: goto B7909;
      7920: goto B7920;
      7925: goto B7925;
      7934: goto B7934;
      7943: goto B7943;
      7944: goto B7944;
      7955: goto B7955;
      7960: goto B7960;
      7969: goto B7969;
      7978: goto B7978;
      7979: goto B7979;
      7985: goto B7985;
      7990: goto B7990;
      8001: goto B8001;
      8005: goto B8005;
      8010: goto B8010;
      8012: goto B8012;
      8017: goto B8017;
      8021: goto B8021;
      8026: goto B8026;
      8037: goto B8037;
      8042: goto B8042;
      8051: goto B8051;
      8056: goto B8056;
      8065: goto B8065;
      8074: goto B8074;
      8075: goto B8075;
      8076: goto B8076;
      8079: goto B8079;
    else D.Trap('invalid continuation') end;
  B7860:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+125;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.ResultWord(1);
    PC := 7869;
    D.Enter(1,D.Frame^);
    Exit;
  B7869:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(7887); goto B7887 end else begin D.Step(7881); goto B7881 end;
  B7881:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(7891); goto B7891 end;
  B7887:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(7891); goto B7891 end;
  B7891:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(8075); goto B8075 end else begin D.Step(7906); goto B7906 end;
  B7906:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7909:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8079); goto B8079 end else begin D.Step(7920); goto B7920 end;
  B7920:
    D.ResultWord(208);
    PC := 7925;
    D.Invoke(D.Target(3),1);
    Exit;
  B7925:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 7934;
    D.Invoke(D.Target(3),1);
    Exit;
  B7934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7920); goto B7920 end else begin D.Step(7943); goto B7943 end;
  B7943:
    D.ReturnFrame();
    Exit;
  B7944:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8079); goto B8079 end else begin D.Step(7955); goto B7955 end;
  B7955:
    D.ResultWord(209);
    PC := 7960;
    D.Invoke(D.Target(3),1);
    Exit;
  B7960:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 7969;
    D.Invoke(D.Target(3),1);
    Exit;
  B7969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7955); goto B7955 end else begin D.Step(7978); goto B7978 end;
  B7978:
    D.ReturnFrame();
    Exit;
  B7979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 16);
    if v2=0 then begin D.Step(8026); goto B8026 end else begin D.Step(7985); goto B7985 end;
  B7985:
    D.ResultWord(139);
    PC := 7990;
    D.Invoke(D.Target(3),1);
    Exit;
  B7990:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 8001;
    D.Invoke(D.Target(3),1);
    Exit;
  B8001:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8012); goto B8012 end else begin D.Step(8005); goto B8005 end;
  B8005:
    D.ResultWord(184);
    PC := 8010;
    D.Invoke(D.Target(3),1);
    Exit;
  B8010:
    begin D.Step(8017); goto B8017 end;
  B8012:
    D.ResultWord(185);
    PC := 8017;
    D.Invoke(D.Target(3),1);
    Exit;
  B8017:
    D.ResultWord(0);
    PC := 8021;
    D.Invoke(D.Target(3),2);
    Exit;
  B8021:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (16));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(8026); goto B8026 end;
  B8026:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8079); goto B8079 end else begin D.Step(8037); goto B8037 end;
  B8037:
    D.ResultWord(209);
    PC := 8042;
    D.Invoke(D.Target(3),1);
    Exit;
  B8042:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 8051;
    D.Invoke(D.Target(3),1);
    Exit;
  B8051:
    D.ResultWord(209);
    PC := 8056;
    D.Invoke(D.Target(3),1);
    Exit;
  B8056:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 8065;
    D.Invoke(D.Target(3),1);
    Exit;
  B8065:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8037); goto B8037 end else begin D.Step(8074); goto B8074 end;
  B8074:
    D.ReturnFrame();
    Exit;
  B8075:
    v1 := D.Argument();
    begin D.Step(8076); goto B8076 end;
  B8076:
    D.Trap('TRAP 69');
    Exit;
  B8079:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B8080, B8089, B8101, B8107, B8111, B8126, B8129, B8140, B8145, B8154, B8163, B8164, B8175, B8180, B8189, B8198, B8199, B8205, B8209, B8214, B8225, B8230, B8235, B8246, B8251, B8260, B8265, B8274, B8283, B8284, B8285, B8288;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8080: goto B8080;
      8089: goto B8089;
      8101: goto B8101;
      8107: goto B8107;
      8111: goto B8111;
      8126: goto B8126;
      8129: goto B8129;
      8140: goto B8140;
      8145: goto B8145;
      8154: goto B8154;
      8163: goto B8163;
      8164: goto B8164;
      8175: goto B8175;
      8180: goto B8180;
      8189: goto B8189;
      8198: goto B8198;
      8199: goto B8199;
      8205: goto B8205;
      8209: goto B8209;
      8214: goto B8214;
      8225: goto B8225;
      8230: goto B8230;
      8235: goto B8235;
      8246: goto B8246;
      8251: goto B8251;
      8260: goto B8260;
      8265: goto B8265;
      8274: goto B8274;
      8283: goto B8283;
      8284: goto B8284;
      8285: goto B8285;
      8288: goto B8288;
    else D.Trap('invalid continuation') end;
  B8080:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+129;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.ResultWord(1);
    PC := 8089;
    D.Enter(1,D.Frame^);
    Exit;
  B8089:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(8107); goto B8107 end else begin D.Step(8101); goto B8101 end;
  B8101:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(8111); goto B8111 end;
  B8107:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(8111); goto B8111 end;
  B8111:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(8284); goto B8284 end else begin D.Step(8126); goto B8126 end;
  B8126:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8129:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8288); goto B8288 end else begin D.Step(8140); goto B8140 end;
  B8140:
    D.ResultWord(208);
    PC := 8145;
    D.Invoke(D.Target(3),1);
    Exit;
  B8145:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 8154;
    D.Invoke(D.Target(3),1);
    Exit;
  B8154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8140); goto B8140 end else begin D.Step(8163); goto B8163 end;
  B8163:
    D.ReturnFrame();
    Exit;
  B8164:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8288); goto B8288 end else begin D.Step(8175); goto B8175 end;
  B8175:
    D.ResultWord(209);
    PC := 8180;
    D.Invoke(D.Target(3),1);
    Exit;
  B8180:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 8189;
    D.Invoke(D.Target(3),1);
    Exit;
  B8189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8175); goto B8175 end else begin D.Step(8198); goto B8198 end;
  B8198:
    D.ReturnFrame();
    Exit;
  B8199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 16);
    if v2=0 then begin D.Step(8235); goto B8235 end else begin D.Step(8205); goto B8205 end;
  B8205:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8235); goto B8235 end else begin D.Step(8209); goto B8209 end;
  B8209:
    D.ResultWord(139);
    PC := 8214;
    D.Invoke(D.Target(3),1);
    Exit;
  B8214:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 8225;
    D.Invoke(D.Target(3),1);
    Exit;
  B8225:
    D.ResultWord(153);
    PC := 8230;
    D.Invoke(D.Target(3),1);
    Exit;
  B8230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (16));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(8235); goto B8235 end;
  B8235:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8288); goto B8288 end else begin D.Step(8246); goto B8246 end;
  B8246:
    D.ResultWord(209);
    PC := 8251;
    D.Invoke(D.Target(3),1);
    Exit;
  B8251:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 8260;
    D.Invoke(D.Target(3),1);
    Exit;
  B8260:
    D.ResultWord(209);
    PC := 8265;
    D.Invoke(D.Target(3),1);
    Exit;
  B8265:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 8274;
    D.Invoke(D.Target(3),1);
    Exit;
  B8274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8246); goto B8246 end else begin D.Step(8283); goto B8283 end;
  B8283:
    D.ReturnFrame();
    Exit;
  B8284:
    v1 := D.Argument();
    begin D.Step(8285); goto B8285 end;
  B8285:
    D.Trap('TRAP 69');
    Exit;
  B8288:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B8289, B8298, B8300, B8304, B8313, B8317;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8289: goto B8289;
      8298: goto B8298;
      8300: goto B8300;
      8304: goto B8304;
      8313: goto B8313;
      8317: goto B8317;
    else D.Trap('invalid continuation') end;
  B8289:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(8300); goto B8300 end else begin D.Step(8298); goto B8298 end;
  B8298:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 30;
    begin D.Step(8304); goto B8304 end;
  B8304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(8317); goto B8317 end else begin D.Step(8313); goto B8313 end;
  B8313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B8317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(8304); goto B8304 end;
  end;
  procedure Routine26;
  label B8321, B8335, B8346, B8348, B8356, B8362, B8364, B8367, B8368, B8375, B8377, B8380, B8382, B8383, B8394, B8396, B8400, B8411, B8412, B8427, B8430, B8438, B8440, B8448, B8450, B8458, B8460, B8461, B8464;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8321: goto B8321;
      8335: goto B8335;
      8346: goto B8346;
      8348: goto B8348;
      8356: goto B8356;
      8362: goto B8362;
      8364: goto B8364;
      8367: goto B8367;
      8368: goto B8368;
      8375: goto B8375;
      8377: goto B8377;
      8380: goto B8380;
      8382: goto B8382;
      8383: goto B8383;
      8394: goto B8394;
      8396: goto B8396;
      8400: goto B8400;
      8411: goto B8411;
      8412: goto B8412;
      8427: goto B8427;
      8430: goto B8430;
      8438: goto B8438;
      8440: goto B8440;
      8448: goto B8448;
      8450: goto B8450;
      8458: goto B8458;
      8460: goto B8460;
      8461: goto B8461;
      8464: goto B8464;
    else D.Trap('invalid continuation') end;
  B8321:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+139;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(8348); goto B8348 end else begin D.Step(8335); goto B8335 end;
  B8335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (2));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 8346;
    D.Enter(18,D.Frame^);
    Exit;
  B8346:
    begin D.Step(8411); goto B8411 end;
  B8348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(8396); goto B8396 end else begin D.Step(8356); goto B8356 end;
  B8356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8362;
    D.Enter(49,D.Frame^);
    Exit;
  B8362:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8368); goto B8368 end else begin D.Step(8364); goto B8364 end;
  B8364:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8367;
    D.Enter(48,D.Frame^);
    Exit;
  B8367:
    D.ReturnFrame();
    Exit;
  B8368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := -(v2);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8375;
    D.Enter(49,D.Frame^);
    Exit;
  B8375:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8383); goto B8383 end else begin D.Step(8377); goto B8377 end;
  B8377:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8380;
    D.Enter(48,D.Frame^);
    Exit;
  B8380:
    PC := 8382;
    D.Enter(46,D.Frame^);
    Exit;
  B8382:
    D.ReturnFrame();
    Exit;
  B8383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 8394;
    D.Enter(18,D.Frame^);
    Exit;
  B8394:
    begin D.Step(8411); goto B8411 end;
  B8396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(8411); goto B8411 end else begin D.Step(8400); goto B8400 end;
  B8400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 8411;
    D.Enter(18,D.Frame^);
    Exit;
  B8411:
    PC := 8412;
    D.Enter(13,D.Frame^);
    Exit;
  B8412:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(8460); goto B8460 end else begin D.Step(8427); goto B8427 end;
  B8427:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+133;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 8438;
    D.Invoke(D.Target(5),1);
    Exit;
  B8438:
    begin D.Step(8464); goto B8464 end;
  B8440:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+135;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 8448;
    D.Invoke(D.Target(5),1);
    Exit;
  B8448:
    begin D.Step(8464); goto B8464 end;
  B8450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+137;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 8458;
    D.Invoke(D.Target(5),1);
    Exit;
  B8458:
    begin D.Step(8464); goto B8464 end;
  B8460:
    v1 := D.Argument();
    begin D.Step(8461); goto B8461 end;
  B8461:
    D.Trap('TRAP 69');
    Exit;
  B8464:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B8477, B8487, B8498, B8500, B8508, B8513, B8525, B8526, B8532, B8534, B8537, B8538, B8545, B8547, B8550, B8552, B8553, B8564, B8566, B8570, B8581, B8593, B8594, B8602, B8625, B8627, B8639, B8644, B8649, B8663, B8668, B8673, B8685, B8690, B8693;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8477: goto B8477;
      8487: goto B8487;
      8498: goto B8498;
      8500: goto B8500;
      8508: goto B8508;
      8513: goto B8513;
      8525: goto B8525;
      8526: goto B8526;
      8532: goto B8532;
      8534: goto B8534;
      8537: goto B8537;
      8538: goto B8538;
      8545: goto B8545;
      8547: goto B8547;
      8550: goto B8550;
      8552: goto B8552;
      8553: goto B8553;
      8564: goto B8564;
      8566: goto B8566;
      8570: goto B8570;
      8581: goto B8581;
      8593: goto B8593;
      8594: goto B8594;
      8602: goto B8602;
      8625: goto B8625;
      8627: goto B8627;
      8639: goto B8639;
      8644: goto B8644;
      8649: goto B8649;
      8663: goto B8663;
      8668: goto B8668;
      8673: goto B8673;
      8685: goto B8685;
      8690: goto B8690;
      8693: goto B8693;
    else D.Trap('invalid continuation') end;
  B8477:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(8500); goto B8500 end else begin D.Step(8487); goto B8487 end;
  B8487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (2));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 8498;
    D.Enter(18,D.Frame^);
    Exit;
  B8498:
    begin D.Step(8581); goto B8581 end;
  B8500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(8566); goto B8566 end else begin D.Step(8508); goto B8508 end;
  B8508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8526); goto B8526 end else begin D.Step(8513); goto B8513 end;
  B8513:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 8525;
    D.Enter(18,D.Frame^);
    Exit;
  B8525:
    D.ReturnFrame();
    Exit;
  B8526:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8532;
    D.Enter(49,D.Frame^);
    Exit;
  B8532:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8538); goto B8538 end else begin D.Step(8534); goto B8534 end;
  B8534:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8537;
    D.Enter(47,D.Frame^);
    Exit;
  B8537:
    D.ReturnFrame();
    Exit;
  B8538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := -(v2);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8545;
    D.Enter(49,D.Frame^);
    Exit;
  B8545:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8553); goto B8553 end else begin D.Step(8547); goto B8547 end;
  B8547:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8550;
    D.Enter(47,D.Frame^);
    Exit;
  B8550:
    PC := 8552;
    D.Enter(46,D.Frame^);
    Exit;
  B8552:
    D.ReturnFrame();
    Exit;
  B8553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 8564;
    D.Enter(18,D.Frame^);
    Exit;
  B8564:
    begin D.Step(8581); goto B8581 end;
  B8566:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(8581); goto B8581 end else begin D.Step(8570); goto B8570 end;
  B8570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 8581;
    D.Enter(18,D.Frame^);
    Exit;
  B8581:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(8625); goto B8625 end else begin D.Step(8593); goto B8593 end;
  B8593:
    PC := 8594;
    D.Enter(13,D.Frame^);
    Exit;
  B8594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+143;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 8602;
    D.Invoke(D.Target(5),1);
    Exit;
  B8602:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := 4;
    begin D.Step(8685); goto B8685 end;
  B8625:
    D.ResultWord(2);
    PC := 8627;
    D.Enter(1,D.Frame^);
    Exit;
  B8627:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(8663); goto B8663 end else begin D.Step(8639); goto B8639 end;
  B8639:
    D.ResultWord(247);
    PC := 8644;
    D.Invoke(D.Target(3),1);
    Exit;
  B8644:
    D.ResultWord(233);
    PC := 8649;
    D.Invoke(D.Target(3),1);
    Exit;
  B8649:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(8685); goto B8685 end;
  B8663:
    D.ResultWord(246);
    PC := 8668;
    D.Invoke(D.Target(3),1);
    Exit;
  B8668:
    D.ResultWord(233);
    PC := 8673;
    D.Invoke(D.Target(3),1);
    Exit;
  B8673:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(8685); goto B8685 end;
  B8685:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8693); goto B8693 end else begin D.Step(8690); goto B8690 end;
  B8690:
    D.Trap('TRAP 72');
    Exit;
  B8693:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B8694, B8708, B8711, B8713, B8717, B8718, B8719, B8723, B8725, B8746, B8749, B8768, B8771, B8783, B8796, B8801, B8805, B8807, B8820, B8825, B8829, B8834, B8839, B8850, B8855, B8861, B8865, B8870, B8877, B8883, B8885, B8889, B8894, B8901, B8905, B8910, B8917, B8923, B8927, B8938, B8943, B8949, B8953, B8958, B8965, B8971, B8973, B8977, B8982, B8989, B8993, B8998, B9005, B9011, B9016, B9023, B9028, B9037, B9043, B9047, B9049, B9053, B9055, B9067, B9072, B9077, B9083, B9087, B9089, B9093, B9098, B9107, B9119, B9124, B9128, B9139, B9147, B9150;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8694: goto B8694;
      8708: goto B8708;
      8711: goto B8711;
      8713: goto B8713;
      8717: goto B8717;
      8718: goto B8718;
      8719: goto B8719;
      8723: goto B8723;
      8725: goto B8725;
      8746: goto B8746;
      8749: goto B8749;
      8768: goto B8768;
      8771: goto B8771;
      8783: goto B8783;
      8796: goto B8796;
      8801: goto B8801;
      8805: goto B8805;
      8807: goto B8807;
      8820: goto B8820;
      8825: goto B8825;
      8829: goto B8829;
      8834: goto B8834;
      8839: goto B8839;
      8850: goto B8850;
      8855: goto B8855;
      8861: goto B8861;
      8865: goto B8865;
      8870: goto B8870;
      8877: goto B8877;
      8883: goto B8883;
      8885: goto B8885;
      8889: goto B8889;
      8894: goto B8894;
      8901: goto B8901;
      8905: goto B8905;
      8910: goto B8910;
      8917: goto B8917;
      8923: goto B8923;
      8927: goto B8927;
      8938: goto B8938;
      8943: goto B8943;
      8949: goto B8949;
      8953: goto B8953;
      8958: goto B8958;
      8965: goto B8965;
      8971: goto B8971;
      8973: goto B8973;
      8977: goto B8977;
      8982: goto B8982;
      8989: goto B8989;
      8993: goto B8993;
      8998: goto B8998;
      9005: goto B9005;
      9011: goto B9011;
      9016: goto B9016;
      9023: goto B9023;
      9028: goto B9028;
      9037: goto B9037;
      9043: goto B9043;
      9047: goto B9047;
      9049: goto B9049;
      9053: goto B9053;
      9055: goto B9055;
      9067: goto B9067;
      9072: goto B9072;
      9077: goto B9077;
      9083: goto B9083;
      9087: goto B9087;
      9089: goto B9089;
      9093: goto B9093;
      9098: goto B9098;
      9107: goto B9107;
      9119: goto B9119;
      9124: goto B9124;
      9128: goto B9128;
      9139: goto B9139;
      9147: goto B9147;
      9150: goto B9150;
    else D.Trap('invalid continuation') end;
  B8694:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+145;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((v4>=0) and (v4<=9));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(8718); goto B8718 end else begin D.Step(8708); goto B8708 end;
  B8708:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8711:
    begin D.Step(8723); goto B8723 end;
  B8713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 8717;
    D.Enter(44,D.Frame^);
    Exit;
  B8717:
    D.ReturnFrame();
    Exit;
  B8718:
    v1 := D.Argument();
    begin D.Step(8719); goto B8719 end;
  B8719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 8723;
    D.Enter(18,D.Frame^);
    Exit;
  B8723:
    D.ResultWord(2);
    PC := 8725;
    D.Enter(1,D.Frame^);
    Exit;
  B8725:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (2));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v8 <> 4);
    if v9=0 then begin D.Step(8749); goto B8749 end else begin D.Step(8746); goto B8746 end;
  B8746:
    D.Trap('TRAP 72');
    Exit;
  B8749:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (2));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(8771); goto B8771 end else begin D.Step(8768); goto B8768 end;
  B8768:
    D.Trap('TRAP 72');
    Exit;
  B8771:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(8807); goto B8807 end else begin D.Step(8783); goto B8783 end;
  B8783:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8829); goto B8829 end else begin D.Step(8796); goto B8796 end;
  B8796:
    D.ResultWord(181);
    PC := 8801;
    D.Invoke(D.Target(3),1);
    Exit;
  B8801:
    D.ResultWord(0);
    PC := 8805;
    D.Invoke(D.Target(3),1);
    Exit;
  B8805:
    begin D.Step(8829); goto B8829 end;
  B8807:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8829); goto B8829 end else begin D.Step(8820); goto B8820 end;
  B8820:
    D.ResultWord(180);
    PC := 8825;
    D.Invoke(D.Target(3),1);
    Exit;
  B8825:
    D.ResultWord(0);
    PC := 8829;
    D.Invoke(D.Target(3),1);
    Exit;
  B8829:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(8923); goto B8923 end else begin D.Step(8834); goto B8834 end;
  B8834:
    D.ResultWord(35);
    PC := 8839;
    D.Invoke(D.Target(3),1);
    Exit;
  B8839:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 8850;
    D.Invoke(D.Target(3),1);
    Exit;
  B8850:
    D.ResultWord(121);
    PC := 8855;
    D.Invoke(D.Target(3),1);
    Exit;
  B8855:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8885); goto B8885 end else begin D.Step(8861); goto B8861 end;
  B8861:
    D.ResultWord(8);
    PC := 8865;
    D.Invoke(D.Target(3),1);
    Exit;
  B8865:
    D.ResultWord(129);
    PC := 8870;
    D.Invoke(D.Target(3),1);
    Exit;
  B8870:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 8877;
    D.Invoke(D.Target(3),1);
    Exit;
  B8877:
    D.ResultWord(2048);
    PC := 8883;
    D.Invoke(D.Target(3),2);
    Exit;
  B8883:
    begin D.Step(8905); goto B8905 end;
  B8885:
    D.ResultWord(7);
    PC := 8889;
    D.Invoke(D.Target(3),1);
    Exit;
  B8889:
    D.ResultWord(131);
    PC := 8894;
    D.Invoke(D.Target(3),1);
    Exit;
  B8894:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 8901;
    D.Invoke(D.Target(3),1);
    Exit;
  B8901:
    D.ResultWord(8);
    PC := 8905;
    D.Invoke(D.Target(3),1);
    Exit;
  B8905:
    D.ResultWord(129);
    PC := 8910;
    D.Invoke(D.Target(3),1);
    Exit;
  B8910:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(224) + (v1));
    D.ResultWord(v2);
    PC := 8917;
    D.Invoke(D.Target(3),1);
    Exit;
  B8917:
    D.ResultWord(32767);
    PC := 8923;
    D.Invoke(D.Target(3),2);
    Exit;
  B8923:
    D.ResultWord(3);
    PC := 8927;
    D.Invoke(D.Target(3),1);
    Exit;
  B8927:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 8938;
    D.Invoke(D.Target(3),1);
    Exit;
  B8938:
    D.ResultWord(121);
    PC := 8943;
    D.Invoke(D.Target(3),1);
    Exit;
  B8943:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8973); goto B8973 end else begin D.Step(8949); goto B8949 end;
  B8949:
    D.ResultWord(8);
    PC := 8953;
    D.Invoke(D.Target(3),1);
    Exit;
  B8953:
    D.ResultWord(129);
    PC := 8958;
    D.Invoke(D.Target(3),1);
    Exit;
  B8958:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 8965;
    D.Invoke(D.Target(3),1);
    Exit;
  B8965:
    D.ResultWord(2048);
    PC := 8971;
    D.Invoke(D.Target(3),2);
    Exit;
  B8971:
    begin D.Step(8993); goto B8993 end;
  B8973:
    D.ResultWord(7);
    PC := 8977;
    D.Invoke(D.Target(3),1);
    Exit;
  B8977:
    D.ResultWord(131);
    PC := 8982;
    D.Invoke(D.Target(3),1);
    Exit;
  B8982:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 8989;
    D.Invoke(D.Target(3),1);
    Exit;
  B8989:
    D.ResultWord(8);
    PC := 8993;
    D.Invoke(D.Target(3),1);
    Exit;
  B8993:
    D.ResultWord(129);
    PC := 8998;
    D.Invoke(D.Target(3),1);
    Exit;
  B8998:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(224) + (v1));
    D.ResultWord(v2);
    PC := 9005;
    D.Invoke(D.Target(3),1);
    Exit;
  B9005:
    D.ResultWord(32767);
    PC := 9011;
    D.Invoke(D.Target(3),2);
    Exit;
  B9011:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(9139); goto B9139 end else begin D.Step(9016); goto B9016 end;
  B9016:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(9055); goto B9055 end else begin D.Step(9023); goto B9023 end;
  B9023:
    D.ResultWord(193);
    PC := 9028;
    D.Invoke(D.Target(3),1);
    Exit;
  B9028:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 9037;
    D.Invoke(D.Target(3),1);
    Exit;
  B9037:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9049); goto B9049 end else begin D.Step(9043); goto B9043 end;
  B9043:
    D.ResultWord(12);
    PC := 9047;
    D.Invoke(D.Target(3),1);
    Exit;
  B9047:
    begin D.Step(9124); goto B9124 end;
  B9049:
    D.ResultWord(4);
    PC := 9053;
    D.Invoke(D.Target(3),1);
    Exit;
  B9053:
    begin D.Step(9124); goto B9124 end;
  B9055:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(9072); goto B9072 end else begin D.Step(9067); goto B9067 end;
  B9067:
    D.ResultWord(81);
    PC := 9072;
    D.Invoke(D.Target(3),1);
    Exit;
  B9072:
    D.ResultWord(177);
    PC := 9077;
    D.Invoke(D.Target(3),1);
    Exit;
  B9077:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9089); goto B9089 end else begin D.Step(9083); goto B9083 end;
  B9083:
    D.ResultWord(12);
    PC := 9087;
    D.Invoke(D.Target(3),1);
    Exit;
  B9087:
    begin D.Step(9093); goto B9093 end;
  B9089:
    D.ResultWord(4);
    PC := 9093;
    D.Invoke(D.Target(3),1);
    Exit;
  B9093:
    D.ResultWord(211);
    PC := 9098;
    D.Invoke(D.Target(3),1);
    Exit;
  B9098:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 9107;
    D.Invoke(D.Target(3),1);
    Exit;
  B9107:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(9124); goto B9124 end else begin D.Step(9119); goto B9119 end;
  B9119:
    D.ResultWord(89);
    PC := 9124;
    D.Invoke(D.Target(3),1);
    Exit;
  B9124:
    D.ResultWord(3);
    PC := 9128;
    D.Invoke(D.Target(3),1);
    Exit;
  B9128:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 9139;
    D.Invoke(D.Target(3),1);
    Exit;
  B9139:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9150); goto B9150 end else begin D.Step(9147); goto B9147 end;
  B9147:
    D.Trap('TRAP 72');
    Exit;
  B9150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B9151, B9165, B9168, B9170, B9174, B9175, B9176, B9180, B9182, B9203, B9206, B9225, B9228, B9240, B9253, B9258, B9262, B9264, B9277, B9282, B9286, B9291, B9296, B9307, B9312, B9318, B9322, B9327, B9334, B9340, B9342, B9346, B9351, B9358, B9362, B9367, B9374, B9380, B9385, B9396, B9401, B9407, B9411, B9416, B9423, B9429, B9431, B9435, B9440, B9447, B9451, B9456, B9463, B9469, B9474, B9481, B9486, B9495, B9501, B9505, B9507, B9511, B9513, B9525, B9530, B9535, B9541, B9545, B9547, B9551, B9556, B9565, B9577, B9582, B9587, B9598, B9606, B9609;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9151: goto B9151;
      9165: goto B9165;
      9168: goto B9168;
      9170: goto B9170;
      9174: goto B9174;
      9175: goto B9175;
      9176: goto B9176;
      9180: goto B9180;
      9182: goto B9182;
      9203: goto B9203;
      9206: goto B9206;
      9225: goto B9225;
      9228: goto B9228;
      9240: goto B9240;
      9253: goto B9253;
      9258: goto B9258;
      9262: goto B9262;
      9264: goto B9264;
      9277: goto B9277;
      9282: goto B9282;
      9286: goto B9286;
      9291: goto B9291;
      9296: goto B9296;
      9307: goto B9307;
      9312: goto B9312;
      9318: goto B9318;
      9322: goto B9322;
      9327: goto B9327;
      9334: goto B9334;
      9340: goto B9340;
      9342: goto B9342;
      9346: goto B9346;
      9351: goto B9351;
      9358: goto B9358;
      9362: goto B9362;
      9367: goto B9367;
      9374: goto B9374;
      9380: goto B9380;
      9385: goto B9385;
      9396: goto B9396;
      9401: goto B9401;
      9407: goto B9407;
      9411: goto B9411;
      9416: goto B9416;
      9423: goto B9423;
      9429: goto B9429;
      9431: goto B9431;
      9435: goto B9435;
      9440: goto B9440;
      9447: goto B9447;
      9451: goto B9451;
      9456: goto B9456;
      9463: goto B9463;
      9469: goto B9469;
      9474: goto B9474;
      9481: goto B9481;
      9486: goto B9486;
      9495: goto B9495;
      9501: goto B9501;
      9505: goto B9505;
      9507: goto B9507;
      9511: goto B9511;
      9513: goto B9513;
      9525: goto B9525;
      9530: goto B9530;
      9535: goto B9535;
      9541: goto B9541;
      9545: goto B9545;
      9547: goto B9547;
      9551: goto B9551;
      9556: goto B9556;
      9565: goto B9565;
      9577: goto B9577;
      9582: goto B9582;
      9587: goto B9587;
      9598: goto B9598;
      9606: goto B9606;
      9609: goto B9609;
    else D.Trap('invalid continuation') end;
  B9151:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+155;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((v4>=0) and (v4<=9));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(9175); goto B9175 end else begin D.Step(9165); goto B9165 end;
  B9165:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9168:
    begin D.Step(9180); goto B9180 end;
  B9170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 9174;
    D.Enter(45,D.Frame^);
    Exit;
  B9174:
    D.ReturnFrame();
    Exit;
  B9175:
    v1 := D.Argument();
    begin D.Step(9176); goto B9176 end;
  B9176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 9180;
    D.Enter(18,D.Frame^);
    Exit;
  B9180:
    D.ResultWord(2);
    PC := 9182;
    D.Enter(1,D.Frame^);
    Exit;
  B9182:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (2));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v8 <> 4);
    if v9=0 then begin D.Step(9206); goto B9206 end else begin D.Step(9203); goto B9203 end;
  B9203:
    D.Trap('TRAP 72');
    Exit;
  B9206:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (2));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(9228); goto B9228 end else begin D.Step(9225); goto B9225 end;
  B9225:
    D.Trap('TRAP 72');
    Exit;
  B9228:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(9264); goto B9264 end else begin D.Step(9240); goto B9240 end;
  B9240:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(9286); goto B9286 end else begin D.Step(9253); goto B9253 end;
  B9253:
    D.ResultWord(181);
    PC := 9258;
    D.Invoke(D.Target(3),1);
    Exit;
  B9258:
    D.ResultWord(0);
    PC := 9262;
    D.Invoke(D.Target(3),1);
    Exit;
  B9262:
    begin D.Step(9286); goto B9286 end;
  B9264:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(9286); goto B9286 end else begin D.Step(9277); goto B9277 end;
  B9277:
    D.ResultWord(180);
    PC := 9282;
    D.Invoke(D.Target(3),1);
    Exit;
  B9282:
    D.ResultWord(0);
    PC := 9286;
    D.Invoke(D.Target(3),1);
    Exit;
  B9286:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(9380); goto B9380 end else begin D.Step(9291); goto B9291 end;
  B9291:
    D.ResultWord(35);
    PC := 9296;
    D.Invoke(D.Target(3),1);
    Exit;
  B9296:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 9307;
    D.Invoke(D.Target(3),1);
    Exit;
  B9307:
    D.ResultWord(121);
    PC := 9312;
    D.Invoke(D.Target(3),1);
    Exit;
  B9312:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9342); goto B9342 end else begin D.Step(9318); goto B9318 end;
  B9318:
    D.ResultWord(8);
    PC := 9322;
    D.Invoke(D.Target(3),1);
    Exit;
  B9322:
    D.ResultWord(129);
    PC := 9327;
    D.Invoke(D.Target(3),1);
    Exit;
  B9327:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(232) + (v1));
    D.ResultWord(v2);
    PC := 9334;
    D.Invoke(D.Target(3),1);
    Exit;
  B9334:
    D.ResultWord(2048);
    PC := 9340;
    D.Invoke(D.Target(3),2);
    Exit;
  B9340:
    begin D.Step(9362); goto B9362 end;
  B9342:
    D.ResultWord(7);
    PC := 9346;
    D.Invoke(D.Target(3),1);
    Exit;
  B9346:
    D.ResultWord(131);
    PC := 9351;
    D.Invoke(D.Target(3),1);
    Exit;
  B9351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(232) + (v1));
    D.ResultWord(v2);
    PC := 9358;
    D.Invoke(D.Target(3),1);
    Exit;
  B9358:
    D.ResultWord(8);
    PC := 9362;
    D.Invoke(D.Target(3),1);
    Exit;
  B9362:
    D.ResultWord(129);
    PC := 9367;
    D.Invoke(D.Target(3),1);
    Exit;
  B9367:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(224) + (v1));
    D.ResultWord(v2);
    PC := 9374;
    D.Invoke(D.Target(3),1);
    Exit;
  B9374:
    D.ResultWord(32767);
    PC := 9380;
    D.Invoke(D.Target(3),2);
    Exit;
  B9380:
    D.ResultWord(43);
    PC := 9385;
    D.Invoke(D.Target(3),1);
    Exit;
  B9385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 9396;
    D.Invoke(D.Target(3),1);
    Exit;
  B9396:
    D.ResultWord(121);
    PC := 9401;
    D.Invoke(D.Target(3),1);
    Exit;
  B9401:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9431); goto B9431 end else begin D.Step(9407); goto B9407 end;
  B9407:
    D.ResultWord(8);
    PC := 9411;
    D.Invoke(D.Target(3),1);
    Exit;
  B9411:
    D.ResultWord(129);
    PC := 9416;
    D.Invoke(D.Target(3),1);
    Exit;
  B9416:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(232) + (v1));
    D.ResultWord(v2);
    PC := 9423;
    D.Invoke(D.Target(3),1);
    Exit;
  B9423:
    D.ResultWord(2048);
    PC := 9429;
    D.Invoke(D.Target(3),2);
    Exit;
  B9429:
    begin D.Step(9451); goto B9451 end;
  B9431:
    D.ResultWord(7);
    PC := 9435;
    D.Invoke(D.Target(3),1);
    Exit;
  B9435:
    D.ResultWord(131);
    PC := 9440;
    D.Invoke(D.Target(3),1);
    Exit;
  B9440:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(232) + (v1));
    D.ResultWord(v2);
    PC := 9447;
    D.Invoke(D.Target(3),1);
    Exit;
  B9447:
    D.ResultWord(8);
    PC := 9451;
    D.Invoke(D.Target(3),1);
    Exit;
  B9451:
    D.ResultWord(129);
    PC := 9456;
    D.Invoke(D.Target(3),1);
    Exit;
  B9456:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(224) + (v1));
    D.ResultWord(v2);
    PC := 9463;
    D.Invoke(D.Target(3),1);
    Exit;
  B9463:
    D.ResultWord(32767);
    PC := 9469;
    D.Invoke(D.Target(3),2);
    Exit;
  B9469:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(9598); goto B9598 end else begin D.Step(9474); goto B9474 end;
  B9474:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(9513); goto B9513 end else begin D.Step(9481); goto B9481 end;
  B9481:
    D.ResultWord(193);
    PC := 9486;
    D.Invoke(D.Target(3),1);
    Exit;
  B9486:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 9495;
    D.Invoke(D.Target(3),1);
    Exit;
  B9495:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9507); goto B9507 end else begin D.Step(9501); goto B9501 end;
  B9501:
    D.ResultWord(12);
    PC := 9505;
    D.Invoke(D.Target(3),1);
    Exit;
  B9505:
    begin D.Step(9582); goto B9582 end;
  B9507:
    D.ResultWord(4);
    PC := 9511;
    D.Invoke(D.Target(3),1);
    Exit;
  B9511:
    begin D.Step(9582); goto B9582 end;
  B9513:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(9530); goto B9530 end else begin D.Step(9525); goto B9525 end;
  B9525:
    D.ResultWord(81);
    PC := 9530;
    D.Invoke(D.Target(3),1);
    Exit;
  B9530:
    D.ResultWord(177);
    PC := 9535;
    D.Invoke(D.Target(3),1);
    Exit;
  B9535:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9547); goto B9547 end else begin D.Step(9541); goto B9541 end;
  B9541:
    D.ResultWord(12);
    PC := 9545;
    D.Invoke(D.Target(3),1);
    Exit;
  B9545:
    begin D.Step(9551); goto B9551 end;
  B9547:
    D.ResultWord(4);
    PC := 9551;
    D.Invoke(D.Target(3),1);
    Exit;
  B9551:
    D.ResultWord(211);
    PC := 9556;
    D.Invoke(D.Target(3),1);
    Exit;
  B9556:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 9565;
    D.Invoke(D.Target(3),1);
    Exit;
  B9565:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(9582); goto B9582 end else begin D.Step(9577); goto B9577 end;
  B9577:
    D.ResultWord(89);
    PC := 9582;
    D.Invoke(D.Target(3),1);
    Exit;
  B9582:
    D.ResultWord(43);
    PC := 9587;
    D.Invoke(D.Target(3),1);
    Exit;
  B9587:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 9598;
    D.Invoke(D.Target(3),1);
    Exit;
  B9598:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9609); goto B9609 end else begin D.Step(9606); goto B9606 end;
  B9606:
    D.Trap('TRAP 72');
    Exit;
  B9609:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B9610, B9612, B9620, B9623;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      9610: goto B9610;
      9612: goto B9612;
      9620: goto B9620;
      9623: goto B9623;
    else D.Trap('invalid continuation') end;
  B9610:
    D.ResultWord(1);
    PC := 9612;
    D.Enter(1,D.Frame^);
    Exit;
  B9612:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9623); goto B9623 end else begin D.Step(9620); goto B9620 end;
  B9620:
    D.Trap('TRAP 72');
    Exit;
  B9623:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B9624, B9629, B9641, B9660, B9663, B9675, B9680, B9685, B9696, B9701, B9713, B9732, B9735, B9747, B9752, B9757, B9766, B9771, B9783, B9795, B9800, B9805, B9815, B9820, B9832, B9844, B9849, B9854, B9863;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9624: goto B9624;
      9629: goto B9629;
      9641: goto B9641;
      9660: goto B9660;
      9663: goto B9663;
      9675: goto B9675;
      9680: goto B9680;
      9685: goto B9685;
      9696: goto B9696;
      9701: goto B9701;
      9713: goto B9713;
      9732: goto B9732;
      9735: goto B9735;
      9747: goto B9747;
      9752: goto B9752;
      9757: goto B9757;
      9766: goto B9766;
      9771: goto B9771;
      9783: goto B9783;
      9795: goto B9795;
      9800: goto B9800;
      9805: goto B9805;
      9815: goto B9815;
      9820: goto B9820;
      9832: goto B9832;
      9844: goto B9844;
      9849: goto B9849;
      9854: goto B9854;
      9863: goto B9863;
    else D.Trap('invalid continuation') end;
  B9624:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(9696); goto B9696 end else begin D.Step(9629); goto B9629 end;
  B9629:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(9696); goto B9696 end else begin D.Step(9641); goto B9641 end;
  B9641:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(9663); goto B9663 end else begin D.Step(9660); goto B9660 end;
  B9660:
    D.Trap('TRAP 72');
    Exit;
  B9663:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(9680); goto B9680 end else begin D.Step(9675); goto B9675 end;
  B9675:
    D.ResultWord(82);
    PC := 9680;
    D.Invoke(D.Target(3),1);
    Exit;
  B9680:
    D.ResultWord(80);
    PC := 9685;
    D.Invoke(D.Target(3),1);
    Exit;
  B9685:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    begin D.Step(9766); goto B9766 end;
  B9696:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(9766); goto B9766 end else begin D.Step(9701); goto B9701 end;
  B9701:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(9766); goto B9766 end else begin D.Step(9713); goto B9713 end;
  B9713:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(9735); goto B9735 end else begin D.Step(9732); goto B9732 end;
  B9732:
    D.Trap('TRAP 72');
    Exit;
  B9735:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(9752); goto B9752 end else begin D.Step(9747); goto B9747 end;
  B9747:
    D.ResultWord(83);
    PC := 9752;
    D.Invoke(D.Target(3),1);
    Exit;
  B9752:
    D.ResultWord(81);
    PC := 9757;
    D.Invoke(D.Target(3),1);
    Exit;
  B9757:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    begin D.Step(9766); goto B9766 end;
  B9766:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9815); goto B9815 end else begin D.Step(9771); goto B9771 end;
  B9771:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(9815); goto B9815 end else begin D.Step(9783); goto B9783 end;
  B9783:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(9800); goto B9800 end else begin D.Step(9795); goto B9795 end;
  B9795:
    D.ResultWord(82);
    PC := 9800;
    D.Invoke(D.Target(3),1);
    Exit;
  B9800:
    D.ResultWord(80);
    PC := 9805;
    D.Invoke(D.Target(3),1);
    Exit;
  B9805:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    D.ReturnFrame();
    Exit;
  B9815:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9863); goto B9863 end else begin D.Step(9820); goto B9820 end;
  B9820:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(9863); goto B9863 end else begin D.Step(9832); goto B9832 end;
  B9832:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(9849); goto B9849 end else begin D.Step(9844); goto B9844 end;
  B9844:
    D.ResultWord(83);
    PC := 9849;
    D.Invoke(D.Target(3),1);
    Exit;
  B9849:
    D.ResultWord(81);
    PC := 9854;
    D.Invoke(D.Target(3),1);
    Exit;
  B9854:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    begin D.Step(9863); goto B9863 end;
  B9863:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B9864, B9880, B9884, B9887, B9894, B9900, B9906, B9910, B9912, B9916, B9919, B9923, B9935, B9936, B9941, B9950, B9953, B9956, B9964, B9967, B9977, B9987, B9992, B9997, B9998, B10008, B10018, B10023, B10028;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9864: goto B9864;
      9880: goto B9880;
      9884: goto B9884;
      9887: goto B9887;
      9894: goto B9894;
      9900: goto B9900;
      9906: goto B9906;
      9910: goto B9910;
      9912: goto B9912;
      9916: goto B9916;
      9919: goto B9919;
      9923: goto B9923;
      9935: goto B9935;
      9936: goto B9936;
      9941: goto B9941;
      9950: goto B9950;
      9953: goto B9953;
      9956: goto B9956;
      9964: goto B9964;
      9967: goto B9967;
      9977: goto B9977;
      9987: goto B9987;
      9992: goto B9992;
      9997: goto B9997;
      9998: goto B9998;
      10008: goto B10008;
      10018: goto B10018;
      10023: goto B10023;
      10028: goto B10028;
    else D.Trap('invalid continuation') end;
  B9864:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(9887); goto B9887 end else begin D.Step(9880); goto B9880 end;
  B9880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9884;
    D.Enter(18,D.Frame^);
    Exit;
  B9884:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(9887); goto B9887 end;
  B9887:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(9919); goto B9919 end else begin D.Step(9894); goto B9894 end;
  B9894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9910); goto B9910 end end else begin D.Step(9900); goto B9900 end;
  B9900:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 8);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9910); goto B9910 end end else begin D.Step(9906); goto B9906 end;
  B9906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    D.ResultWord(v3);
    begin D.Step(9910); goto B9910 end;
  B9910:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9919); goto B9919 end else begin D.Step(9912); goto B9912 end;
  B9912:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9916;
    D.Enter(18,D.Frame^);
    Exit;
  B9916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(9919); goto B9919 end;
  B9919:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(9936); goto B9936 end else begin D.Step(9923); goto B9923 end;
  B9923:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 4;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 9935;
    D.Enter(5,D.Frame^);
    Exit;
  B9935:
    D.ReturnFrame();
    Exit;
  B9936:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9950); goto B9950 end end else begin D.Step(9941); goto B9941 end;
  B9941:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(9950); goto B9950 end;
  B9950:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9956); goto B9956 end else begin D.Step(9953); goto B9953 end;
  B9953:
    D.Trap('TRAP 72');
    Exit;
  B9956:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9967); goto B9967 end else begin D.Step(9964); goto B9964 end;
  B9964:
    D.Trap('TRAP 72');
    Exit;
  B9967:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(9998); goto B9998 end else begin D.Step(9977); goto B9977 end;
  B9977:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(9992); goto B9992 end else begin D.Step(9987); goto B9987 end;
  B9987:
    D.ResultWord(82);
    PC := 9992;
    D.Invoke(D.Target(3),1);
    Exit;
  B9992:
    D.ResultWord(80);
    PC := 9997;
    D.Invoke(D.Target(3),1);
    Exit;
  B9997:
    D.ReturnFrame();
    Exit;
  B9998:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(10028); goto B10028 end else begin D.Step(10008); goto B10008 end;
  B10008:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(10023); goto B10023 end else begin D.Step(10018); goto B10018 end;
  B10018:
    D.ResultWord(83);
    PC := 10023;
    D.Invoke(D.Target(3),1);
    Exit;
  B10023:
    D.ResultWord(81);
    PC := 10028;
    D.Invoke(D.Target(3),1);
    Exit;
  B10028:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B10029, B10032;
  var v1, v2: LongInt;
  begin
    case PC of
      10029: goto B10029;
      10032: goto B10032;
    else D.Trap('invalid continuation') end;
  B10029:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 10032;
    D.Enter(2,D.Frame^);
    Exit;
  B10032:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B10033, B10038, B10041, B10043, B10051, B10054, B10064, B10074, B10079, B10084, B10089;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10033: goto B10033;
      10038: goto B10038;
      10041: goto B10041;
      10043: goto B10043;
      10051: goto B10051;
      10054: goto B10054;
      10064: goto B10064;
      10074: goto B10074;
      10079: goto B10079;
      10084: goto B10084;
      10089: goto B10089;
    else D.Trap('invalid continuation') end;
  B10033:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(10041); goto B10041 end else begin D.Step(10038); goto B10038 end;
  B10038:
    D.Trap('TRAP 72');
    Exit;
  B10041:
    D.ResultWord(1);
    PC := 10043;
    D.Enter(1,D.Frame^);
    Exit;
  B10043:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(10054); goto B10054 end else begin D.Step(10051); goto B10051 end;
  B10051:
    D.Trap('TRAP 72');
    Exit;
  B10054:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(10089); goto B10089 end else begin D.Step(10064); goto B10064 end;
  B10064:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(10084); goto B10084 end else begin D.Step(10074); goto B10074 end;
  B10074:
    D.ResultWord(135);
    PC := 10079;
    D.Invoke(D.Target(3),1);
    Exit;
  B10079:
    D.ResultWord(218);
    PC := 10084;
    D.Invoke(D.Target(3),1);
    Exit;
  B10084:
    D.ResultWord(145);
    PC := 10089;
    D.Invoke(D.Target(3),1);
    Exit;
  B10089:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B10090, B10095, B10100, B10103, B10108, B10113, B10118, B10130, B10140, B10148, B10153, B10162, B10167, B10176, B10181, B10190, B10195, B10202, B10207, B10214, B10219, B10225, B10230, B10235, B10240, B10246, B10251, B10256, B10262, B10267, B10274, B10280, B10285, B10292, B10298, B10300, B10305, B10312, B10316, B10321, B10328, B10332, B10337, B10346, B10351, B10358, B10363, B10368, B10374, B10379, B10384, B10390, B10395, B10401, B10406, B10412, B10414, B10419, B10425, B10433, B10438, B10443, B10448, B10453, B10458, B10463, B10467, B10472, B10477, B10479, B10484, B10490, B10495, B10500, B10505, B10514, B10517;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10090: goto B10090;
      10095: goto B10095;
      10100: goto B10100;
      10103: goto B10103;
      10108: goto B10108;
      10113: goto B10113;
      10118: goto B10118;
      10130: goto B10130;
      10140: goto B10140;
      10148: goto B10148;
      10153: goto B10153;
      10162: goto B10162;
      10167: goto B10167;
      10176: goto B10176;
      10181: goto B10181;
      10190: goto B10190;
      10195: goto B10195;
      10202: goto B10202;
      10207: goto B10207;
      10214: goto B10214;
      10219: goto B10219;
      10225: goto B10225;
      10230: goto B10230;
      10235: goto B10235;
      10240: goto B10240;
      10246: goto B10246;
      10251: goto B10251;
      10256: goto B10256;
      10262: goto B10262;
      10267: goto B10267;
      10274: goto B10274;
      10280: goto B10280;
      10285: goto B10285;
      10292: goto B10292;
      10298: goto B10298;
      10300: goto B10300;
      10305: goto B10305;
      10312: goto B10312;
      10316: goto B10316;
      10321: goto B10321;
      10328: goto B10328;
      10332: goto B10332;
      10337: goto B10337;
      10346: goto B10346;
      10351: goto B10351;
      10358: goto B10358;
      10363: goto B10363;
      10368: goto B10368;
      10374: goto B10374;
      10379: goto B10379;
      10384: goto B10384;
      10390: goto B10390;
      10395: goto B10395;
      10401: goto B10401;
      10406: goto B10406;
      10412: goto B10412;
      10414: goto B10414;
      10419: goto B10419;
      10425: goto B10425;
      10433: goto B10433;
      10438: goto B10438;
      10443: goto B10443;
      10448: goto B10448;
      10453: goto B10453;
      10458: goto B10458;
      10463: goto B10463;
      10467: goto B10467;
      10472: goto B10472;
      10477: goto B10477;
      10479: goto B10479;
      10484: goto B10484;
      10490: goto B10490;
      10495: goto B10495;
      10500: goto B10500;
      10505: goto B10505;
      10514: goto B10514;
      10517: goto B10517;
    else D.Trap('invalid continuation') end;
  B10090:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(2);
    PC := 10095;
    D.Enter(1,D.Frame^);
    Exit;
  B10095:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(10103); goto B10103 end else begin D.Step(10100); goto B10100 end;
  B10100:
    D.Trap('TRAP 72');
    Exit;
  B10103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(10113); goto B10113 end else begin D.Step(10108); goto B10108 end;
  B10108:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],2);
    D.ReturnFrame();
    Exit;
  B10113:
    D.ResultWord(30);
    PC := 10118;
    D.Invoke(D.Target(3),1);
    Exit;
  B10118:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(10140); goto B10140 end else begin D.Step(10130); goto B10130 end;
  B10130:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 3;
    begin D.Step(10148); goto B10148 end;
  B10140:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(10148); goto B10148 end;
  B10148:
    D.ResultWord(139);
    PC := 10153;
    D.Invoke(D.Target(3),1);
    Exit;
  B10153:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 10162;
    D.Invoke(D.Target(3),1);
    Exit;
  B10162:
    D.ResultWord(142);
    PC := 10167;
    D.Invoke(D.Target(3),1);
    Exit;
  B10167:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 10176;
    D.Invoke(D.Target(3),1);
    Exit;
  B10176:
    D.ResultWord(139);
    PC := 10181;
    D.Invoke(D.Target(3),1);
    Exit;
  B10181:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 10190;
    D.Invoke(D.Target(3),1);
    Exit;
  B10190:
    D.ResultWord(142);
    PC := 10195;
    D.Invoke(D.Target(3),1);
    Exit;
  B10195:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10202;
    D.Invoke(D.Target(3),1);
    Exit;
  B10202:
    D.ResultWord(252);
    PC := 10207;
    D.Invoke(D.Target(3),1);
    Exit;
  B10207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 32768);
    if v2=0 then begin D.Step(10433); goto B10433 end else begin D.Step(10214); goto B10214 end;
  B10214:
    D.ResultWord(184);
    PC := 10219;
    D.Invoke(D.Target(3),1);
    Exit;
  B10219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,15 and 31);
    D.ResultWord(v2);
    PC := 10225;
    D.Invoke(D.Target(3),2);
    Exit;
  B10225:
    D.ResultWord(35);
    PC := 10230;
    D.Invoke(D.Target(3),1);
    Exit;
  B10230:
    D.ResultWord(192);
    PC := 10235;
    D.Invoke(D.Target(3),1);
    Exit;
  B10235:
    D.ResultWord(185);
    PC := 10240;
    D.Invoke(D.Target(3),1);
    Exit;
  B10240:
    D.ResultWord(16384);
    PC := 10246;
    D.Invoke(D.Target(3),2);
    Exit;
  B10246:
    D.ResultWord(243);
    PC := 10251;
    D.Invoke(D.Target(3),1);
    Exit;
  B10251:
    D.ResultWord(165);
    PC := 10256;
    D.Invoke(D.Target(3),1);
    Exit;
  B10256:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10300); goto B10300 end else begin D.Step(10262); goto B10262 end;
  B10262:
    D.ResultWord(129);
    PC := 10267;
    D.Invoke(D.Target(3),1);
    Exit;
  B10267:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10274;
    D.Invoke(D.Target(3),1);
    Exit;
  B10274:
    D.ResultWord(2048);
    PC := 10280;
    D.Invoke(D.Target(3),2);
    Exit;
  B10280:
    D.ResultWord(129);
    PC := 10285;
    D.Invoke(D.Target(3),1);
    Exit;
  B10285:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10292;
    D.Invoke(D.Target(3),1);
    Exit;
  B10292:
    D.ResultWord(2048);
    PC := 10298;
    D.Invoke(D.Target(3),2);
    Exit;
  B10298:
    begin D.Step(10332); goto B10332 end;
  B10300:
    D.ResultWord(131);
    PC := 10305;
    D.Invoke(D.Target(3),1);
    Exit;
  B10305:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10312;
    D.Invoke(D.Target(3),1);
    Exit;
  B10312:
    D.ResultWord(8);
    PC := 10316;
    D.Invoke(D.Target(3),1);
    Exit;
  B10316:
    D.ResultWord(131);
    PC := 10321;
    D.Invoke(D.Target(3),1);
    Exit;
  B10321:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10328;
    D.Invoke(D.Target(3),1);
    Exit;
  B10328:
    D.ResultWord(8);
    PC := 10332;
    D.Invoke(D.Target(3),1);
    Exit;
  B10332:
    D.ResultWord(142);
    PC := 10337;
    D.Invoke(D.Target(3),1);
    Exit;
  B10337:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 10346;
    D.Invoke(D.Target(3),1);
    Exit;
  B10346:
    D.ResultWord(142);
    PC := 10351;
    D.Invoke(D.Target(3),1);
    Exit;
  B10351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10358;
    D.Invoke(D.Target(3),1);
    Exit;
  B10358:
    D.ResultWord(129);
    PC := 10363;
    D.Invoke(D.Target(3),1);
    Exit;
  B10363:
    D.ResultWord(230);
    PC := 10368;
    D.Invoke(D.Target(3),1);
    Exit;
  B10368:
    D.ResultWord(32767);
    PC := 10374;
    D.Invoke(D.Target(3),2);
    Exit;
  B10374:
    D.ResultWord(129);
    PC := 10379;
    D.Invoke(D.Target(3),1);
    Exit;
  B10379:
    D.ResultWord(231);
    PC := 10384;
    D.Invoke(D.Target(3),1);
    Exit;
  B10384:
    D.ResultWord(32767);
    PC := 10390;
    D.Invoke(D.Target(3),2);
    Exit;
  B10390:
    D.ResultWord(72);
    PC := 10395;
    D.Invoke(D.Target(3),1);
    Exit;
  B10395:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10414); goto B10414 end else begin D.Step(10401); goto B10401 end;
  B10401:
    D.ResultWord(117);
    PC := 10406;
    D.Invoke(D.Target(3),1);
    Exit;
  B10406:
    v1 := -(28);
    D.ResultWord(v1);
    PC := 10412;
    D.Invoke(D.Target(3),1);
    Exit;
  B10412:
    begin D.Step(10425); goto B10425 end;
  B10414:
    D.ResultWord(117);
    PC := 10419;
    D.Invoke(D.Target(3),1);
    Exit;
  B10419:
    v1 := -(26);
    D.ResultWord(v1);
    PC := 10425;
    D.Invoke(D.Target(3),1);
    Exit;
  B10425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (32767);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(10448); goto B10448 end;
  B10433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(10448); goto B10448 end else begin D.Step(10438); goto B10438 end;
  B10438:
    D.ResultWord(51);
    PC := 10443;
    D.Invoke(D.Target(3),1);
    Exit;
  B10443:
    D.ResultWord(192);
    PC := 10448;
    D.Invoke(D.Target(3),1);
    Exit;
  B10448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(10500); goto B10500 end else begin D.Step(10453); goto B10453 end;
  B10453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(10479); goto B10479 end else begin D.Step(10458); goto B10458 end;
  B10458:
    D.ResultWord(185);
    PC := 10463;
    D.Invoke(D.Target(3),1);
    Exit;
  B10463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10467;
    D.Invoke(D.Target(3),2);
    Exit;
  B10467:
    D.ResultWord(242);
    PC := 10472;
    D.Invoke(D.Target(3),1);
    Exit;
  B10472:
    D.ResultWord(164);
    PC := 10477;
    D.Invoke(D.Target(3),1);
    Exit;
  B10477:
    begin D.Step(10500); goto B10500 end;
  B10479:
    D.ResultWord(185);
    PC := 10484;
    D.Invoke(D.Target(3),1);
    Exit;
  B10484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,1 and 31);
    D.ResultWord(v2);
    PC := 10490;
    D.Invoke(D.Target(3),2);
    Exit;
  B10490:
    D.ResultWord(242);
    PC := 10495;
    D.Invoke(D.Target(3),1);
    Exit;
  B10495:
    D.ResultWord(165);
    PC := 10500;
    D.Invoke(D.Target(3),1);
    Exit;
  B10500:
    D.ResultWord(31);
    PC := 10505;
    D.Invoke(D.Target(3),1);
    Exit;
  B10505:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(10517); goto B10517 end else begin D.Step(10514); goto B10514 end;
  B10514:
    D.Trap('TRAP 72');
    Exit;
  B10517:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B10518, B10522, B10527, B10530, B10542, B10552, B10560, B10565, B10574, B10579, B10588, B10593, B10598, B10603, B10608, B10617, B10622, B10629, B10634, B10639, B10644, B10649, B10654, B10659, B10663, B10668, B10673, B10679, B10684, B10689, B10694, B10699, B10705, B10710, B10712, B10717, B10722, B10727, B10733, B10738, B10743, B10749, B10754, B10761, B10767, B10772, B10779, B10785, B10787, B10792, B10799, B10803, B10808, B10815, B10819, B10824, B10833, B10838, B10845, B10850, B10855, B10861, B10866, B10871, B10877, B10882, B10888, B10893, B10899, B10901, B10906, B10912, B10917, B10922, B10927, B10932;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10518: goto B10518;
      10522: goto B10522;
      10527: goto B10527;
      10530: goto B10530;
      10542: goto B10542;
      10552: goto B10552;
      10560: goto B10560;
      10565: goto B10565;
      10574: goto B10574;
      10579: goto B10579;
      10588: goto B10588;
      10593: goto B10593;
      10598: goto B10598;
      10603: goto B10603;
      10608: goto B10608;
      10617: goto B10617;
      10622: goto B10622;
      10629: goto B10629;
      10634: goto B10634;
      10639: goto B10639;
      10644: goto B10644;
      10649: goto B10649;
      10654: goto B10654;
      10659: goto B10659;
      10663: goto B10663;
      10668: goto B10668;
      10673: goto B10673;
      10679: goto B10679;
      10684: goto B10684;
      10689: goto B10689;
      10694: goto B10694;
      10699: goto B10699;
      10705: goto B10705;
      10710: goto B10710;
      10712: goto B10712;
      10717: goto B10717;
      10722: goto B10722;
      10727: goto B10727;
      10733: goto B10733;
      10738: goto B10738;
      10743: goto B10743;
      10749: goto B10749;
      10754: goto B10754;
      10761: goto B10761;
      10767: goto B10767;
      10772: goto B10772;
      10779: goto B10779;
      10785: goto B10785;
      10787: goto B10787;
      10792: goto B10792;
      10799: goto B10799;
      10803: goto B10803;
      10808: goto B10808;
      10815: goto B10815;
      10819: goto B10819;
      10824: goto B10824;
      10833: goto B10833;
      10838: goto B10838;
      10845: goto B10845;
      10850: goto B10850;
      10855: goto B10855;
      10861: goto B10861;
      10866: goto B10866;
      10871: goto B10871;
      10877: goto B10877;
      10882: goto B10882;
      10888: goto B10888;
      10893: goto B10893;
      10899: goto B10899;
      10901: goto B10901;
      10906: goto B10906;
      10912: goto B10912;
      10917: goto B10917;
      10922: goto B10922;
      10927: goto B10927;
      10932: goto B10932;
    else D.Trap('invalid continuation') end;
  B10518:
    D.Reserve(4);
    D.ResultWord(2);
    PC := 10522;
    D.Enter(1,D.Frame^);
    Exit;
  B10522:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(10530); goto B10530 end else begin D.Step(10527); goto B10527 end;
  B10527:
    D.Trap('TRAP 72');
    Exit;
  B10530:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(10552); goto B10552 end else begin D.Step(10542); goto B10542 end;
  B10542:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(10560); goto B10560 end;
  B10552:
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(10560); goto B10560 end;
  B10560:
    D.ResultWord(139);
    PC := 10565;
    D.Invoke(D.Target(3),1);
    Exit;
  B10565:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 10574;
    D.Invoke(D.Target(3),1);
    Exit;
  B10574:
    D.ResultWord(139);
    PC := 10579;
    D.Invoke(D.Target(3),1);
    Exit;
  B10579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 10588;
    D.Invoke(D.Target(3),1);
    Exit;
  B10588:
    D.ResultWord(89);
    PC := 10593;
    D.Invoke(D.Target(3),1);
    Exit;
  B10593:
    D.ResultWord(88);
    PC := 10598;
    D.Invoke(D.Target(3),1);
    Exit;
  B10598:
    D.ResultWord(30);
    PC := 10603;
    D.Invoke(D.Target(3),1);
    Exit;
  B10603:
    D.ResultWord(142);
    PC := 10608;
    D.Invoke(D.Target(3),1);
    Exit;
  B10608:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 10617;
    D.Invoke(D.Target(3),1);
    Exit;
  B10617:
    D.ResultWord(142);
    PC := 10622;
    D.Invoke(D.Target(3),1);
    Exit;
  B10622:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10629;
    D.Invoke(D.Target(3),1);
    Exit;
  B10629:
    D.ResultWord(252);
    PC := 10634;
    D.Invoke(D.Target(3),1);
    Exit;
  B10634:
    D.ResultWord(209);
    PC := 10639;
    D.Invoke(D.Target(3),1);
    Exit;
  B10639:
    D.ResultWord(224);
    PC := 10644;
    D.Invoke(D.Target(3),1);
    Exit;
  B10644:
    D.ResultWord(35);
    PC := 10649;
    D.Invoke(D.Target(3),1);
    Exit;
  B10649:
    D.ResultWord(201);
    PC := 10654;
    D.Invoke(D.Target(3),1);
    Exit;
  B10654:
    D.ResultWord(121);
    PC := 10659;
    D.Invoke(D.Target(3),1);
    Exit;
  B10659:
    D.ResultWord(5);
    PC := 10663;
    D.Invoke(D.Target(3),1);
    Exit;
  B10663:
    D.ResultWord(129);
    PC := 10668;
    D.Invoke(D.Target(3),1);
    Exit;
  B10668:
    D.ResultWord(225);
    PC := 10673;
    D.Invoke(D.Target(3),1);
    Exit;
  B10673:
    D.ResultWord(32767);
    PC := 10679;
    D.Invoke(D.Target(3),2);
    Exit;
  B10679:
    D.ResultWord(64);
    PC := 10684;
    D.Invoke(D.Target(3),1);
    Exit;
  B10684:
    D.ResultWord(35);
    PC := 10689;
    D.Invoke(D.Target(3),1);
    Exit;
  B10689:
    D.ResultWord(192);
    PC := 10694;
    D.Invoke(D.Target(3),1);
    Exit;
  B10694:
    D.ResultWord(116);
    PC := 10699;
    D.Invoke(D.Target(3),1);
    Exit;
  B10699:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10712); goto B10712 end else begin D.Step(10705); goto B10705 end;
  B10705:
    D.ResultWord(30);
    PC := 10710;
    D.Invoke(D.Target(3),1);
    Exit;
  B10710:
    begin D.Step(10717); goto B10717 end;
  B10712:
    D.ResultWord(28);
    PC := 10717;
    D.Invoke(D.Target(3),1);
    Exit;
  B10717:
    D.ResultWord(81);
    PC := 10722;
    D.Invoke(D.Target(3),1);
    Exit;
  B10722:
    D.ResultWord(185);
    PC := 10727;
    D.Invoke(D.Target(3),1);
    Exit;
  B10727:
    D.ResultWord(16384);
    PC := 10733;
    D.Invoke(D.Target(3),2);
    Exit;
  B10733:
    D.ResultWord(243);
    PC := 10738;
    D.Invoke(D.Target(3),1);
    Exit;
  B10738:
    D.ResultWord(165);
    PC := 10743;
    D.Invoke(D.Target(3),1);
    Exit;
  B10743:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10787); goto B10787 end else begin D.Step(10749); goto B10749 end;
  B10749:
    D.ResultWord(129);
    PC := 10754;
    D.Invoke(D.Target(3),1);
    Exit;
  B10754:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10761;
    D.Invoke(D.Target(3),1);
    Exit;
  B10761:
    D.ResultWord(2048);
    PC := 10767;
    D.Invoke(D.Target(3),2);
    Exit;
  B10767:
    D.ResultWord(129);
    PC := 10772;
    D.Invoke(D.Target(3),1);
    Exit;
  B10772:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10779;
    D.Invoke(D.Target(3),1);
    Exit;
  B10779:
    D.ResultWord(2048);
    PC := 10785;
    D.Invoke(D.Target(3),2);
    Exit;
  B10785:
    begin D.Step(10819); goto B10819 end;
  B10787:
    D.ResultWord(131);
    PC := 10792;
    D.Invoke(D.Target(3),1);
    Exit;
  B10792:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10799;
    D.Invoke(D.Target(3),1);
    Exit;
  B10799:
    D.ResultWord(8);
    PC := 10803;
    D.Invoke(D.Target(3),1);
    Exit;
  B10803:
    D.ResultWord(131);
    PC := 10808;
    D.Invoke(D.Target(3),1);
    Exit;
  B10808:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10815;
    D.Invoke(D.Target(3),1);
    Exit;
  B10815:
    D.ResultWord(8);
    PC := 10819;
    D.Invoke(D.Target(3),1);
    Exit;
  B10819:
    D.ResultWord(142);
    PC := 10824;
    D.Invoke(D.Target(3),1);
    Exit;
  B10824:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 10833;
    D.Invoke(D.Target(3),1);
    Exit;
  B10833:
    D.ResultWord(142);
    PC := 10838;
    D.Invoke(D.Target(3),1);
    Exit;
  B10838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10845;
    D.Invoke(D.Target(3),1);
    Exit;
  B10845:
    D.ResultWord(129);
    PC := 10850;
    D.Invoke(D.Target(3),1);
    Exit;
  B10850:
    D.ResultWord(230);
    PC := 10855;
    D.Invoke(D.Target(3),1);
    Exit;
  B10855:
    D.ResultWord(32767);
    PC := 10861;
    D.Invoke(D.Target(3),2);
    Exit;
  B10861:
    D.ResultWord(129);
    PC := 10866;
    D.Invoke(D.Target(3),1);
    Exit;
  B10866:
    D.ResultWord(231);
    PC := 10871;
    D.Invoke(D.Target(3),1);
    Exit;
  B10871:
    D.ResultWord(32767);
    PC := 10877;
    D.Invoke(D.Target(3),2);
    Exit;
  B10877:
    D.ResultWord(72);
    PC := 10882;
    D.Invoke(D.Target(3),1);
    Exit;
  B10882:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10901); goto B10901 end else begin D.Step(10888); goto B10888 end;
  B10888:
    D.ResultWord(117);
    PC := 10893;
    D.Invoke(D.Target(3),1);
    Exit;
  B10893:
    v1 := -(28);
    D.ResultWord(v1);
    PC := 10899;
    D.Invoke(D.Target(3),1);
    Exit;
  B10899:
    begin D.Step(10912); goto B10912 end;
  B10901:
    D.ResultWord(117);
    PC := 10906;
    D.Invoke(D.Target(3),1);
    Exit;
  B10906:
    v1 := -(26);
    D.ResultWord(v1);
    PC := 10912;
    D.Invoke(D.Target(3),1);
    Exit;
  B10912:
    D.ResultWord(89);
    PC := 10917;
    D.Invoke(D.Target(3),1);
    Exit;
  B10917:
    D.ResultWord(242);
    PC := 10922;
    D.Invoke(D.Target(3),1);
    Exit;
  B10922:
    D.ResultWord(164);
    PC := 10927;
    D.Invoke(D.Target(3),1);
    Exit;
  B10927:
    D.ResultWord(31);
    PC := 10932;
    D.Invoke(D.Target(3),1);
    Exit;
  B10932:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B10937, B10939, B10944, B10947, B10952, B10964, B10969, B10974, B10979, B10984, B10989, B10994, B10999, B11004, B11006, B11011, B11016, B11021, B11026, B11031, B11036, B11041, B11046, B11051, B11055, B11060, B11065, B11069, B11074, B11078, B11083, B11088, B11093, B11098, B11102, B11107, B11112, B11121, B11124;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10937: goto B10937;
      10939: goto B10939;
      10944: goto B10944;
      10947: goto B10947;
      10952: goto B10952;
      10964: goto B10964;
      10969: goto B10969;
      10974: goto B10974;
      10979: goto B10979;
      10984: goto B10984;
      10989: goto B10989;
      10994: goto B10994;
      10999: goto B10999;
      11004: goto B11004;
      11006: goto B11006;
      11011: goto B11011;
      11016: goto B11016;
      11021: goto B11021;
      11026: goto B11026;
      11031: goto B11031;
      11036: goto B11036;
      11041: goto B11041;
      11046: goto B11046;
      11051: goto B11051;
      11055: goto B11055;
      11060: goto B11060;
      11065: goto B11065;
      11069: goto B11069;
      11074: goto B11074;
      11078: goto B11078;
      11083: goto B11083;
      11088: goto B11088;
      11093: goto B11093;
      11098: goto B11098;
      11102: goto B11102;
      11107: goto B11107;
      11112: goto B11112;
      11121: goto B11121;
      11124: goto B11124;
    else D.Trap('invalid continuation') end;
  B10937:
    D.ResultWord(2);
    PC := 10939;
    D.Enter(1,D.Frame^);
    Exit;
  B10939:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(10947); goto B10947 end else begin D.Step(10944); goto B10944 end;
  B10944:
    D.Trap('TRAP 72');
    Exit;
  B10947:
    D.ResultWord(30);
    PC := 10952;
    D.Invoke(D.Target(3),1);
    Exit;
  B10952:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(11006); goto B11006 end else begin D.Step(10964); goto B10964 end;
  B10964:
    D.ResultWord(139);
    PC := 10969;
    D.Invoke(D.Target(3),1);
    Exit;
  B10969:
    D.ResultWord(240);
    PC := 10974;
    D.Invoke(D.Target(3),1);
    Exit;
  B10974:
    D.ResultWord(142);
    PC := 10979;
    D.Invoke(D.Target(3),1);
    Exit;
  B10979:
    D.ResultWord(218);
    PC := 10984;
    D.Invoke(D.Target(3),1);
    Exit;
  B10984:
    D.ResultWord(139);
    PC := 10989;
    D.Invoke(D.Target(3),1);
    Exit;
  B10989:
    D.ResultWord(249);
    PC := 10994;
    D.Invoke(D.Target(3),1);
    Exit;
  B10994:
    D.ResultWord(142);
    PC := 10999;
    D.Invoke(D.Target(3),1);
    Exit;
  B10999:
    D.ResultWord(195);
    PC := 11004;
    D.Invoke(D.Target(3),1);
    Exit;
  B11004:
    begin D.Step(11046); goto B11046 end;
  B11006:
    D.ResultWord(139);
    PC := 11011;
    D.Invoke(D.Target(3),1);
    Exit;
  B11011:
    D.ResultWord(241);
    PC := 11016;
    D.Invoke(D.Target(3),1);
    Exit;
  B11016:
    D.ResultWord(142);
    PC := 11021;
    D.Invoke(D.Target(3),1);
    Exit;
  B11021:
    D.ResultWord(219);
    PC := 11026;
    D.Invoke(D.Target(3),1);
    Exit;
  B11026:
    D.ResultWord(139);
    PC := 11031;
    D.Invoke(D.Target(3),1);
    Exit;
  B11031:
    D.ResultWord(248);
    PC := 11036;
    D.Invoke(D.Target(3),1);
    Exit;
  B11036:
    D.ResultWord(142);
    PC := 11041;
    D.Invoke(D.Target(3),1);
    Exit;
  B11041:
    D.ResultWord(194);
    PC := 11046;
    D.Invoke(D.Target(3),1);
    Exit;
  B11046:
    D.ResultWord(181);
    PC := 11051;
    D.Invoke(D.Target(3),1);
    Exit;
  B11051:
    D.ResultWord(0);
    PC := 11055;
    D.Invoke(D.Target(3),1);
    Exit;
  B11055:
    D.ResultWord(252);
    PC := 11060;
    D.Invoke(D.Target(3),1);
    Exit;
  B11060:
    D.ResultWord(138);
    PC := 11065;
    D.Invoke(D.Target(3),1);
    Exit;
  B11065:
    D.ResultWord(12);
    PC := 11069;
    D.Invoke(D.Target(3),1);
    Exit;
  B11069:
    D.ResultWord(227);
    PC := 11074;
    D.Invoke(D.Target(3),1);
    Exit;
  B11074:
    D.ResultWord(5);
    PC := 11078;
    D.Invoke(D.Target(3),1);
    Exit;
  B11078:
    D.ResultWord(166);
    PC := 11083;
    D.Invoke(D.Target(3),1);
    Exit;
  B11083:
    D.ResultWord(116);
    PC := 11088;
    D.Invoke(D.Target(3),1);
    Exit;
  B11088:
    v1 := -(7);
    D.ResultWord(v1);
    PC := 11093;
    D.Invoke(D.Target(3),1);
    Exit;
  B11093:
    D.ResultWord(235);
    PC := 11098;
    D.Invoke(D.Target(3),1);
    Exit;
  B11098:
    D.ResultWord(1);
    PC := 11102;
    D.Invoke(D.Target(3),1);
    Exit;
  B11102:
    D.ResultWord(166);
    PC := 11107;
    D.Invoke(D.Target(3),1);
    Exit;
  B11107:
    D.ResultWord(31);
    PC := 11112;
    D.Invoke(D.Target(3),1);
    Exit;
  B11112:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(11124); goto B11124 end else begin D.Step(11121); goto B11121 end;
  B11121:
    D.Trap('TRAP 72');
    Exit;
  B11124:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B11125;
  var v1: LongInt;
  begin
    case PC of
      11125: goto B11125;
    else D.Trap('invalid continuation') end;
  B11125:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Global(3)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    200..315: Routine30;
    316..573: Routine2;
    578..729: Routine1;
    730..736: Routine31;
    737..889: Routine32;
    890..1136: Routine17;
    1137..1283: Routine4;
    1284..1390: Routine34;
    1391..1915: Routine33;
    1920..2419: Routine33_1;
    2425..2442: Routine33_2;
    2443..2546: Routine35;
    2547..3093: Routine36;
    3099..3178: Routine36_1;
    3179..3257: Routine37;
    3266..3280: Routine38;
    3281..3429: Routine39;
    3430..3704: Routine40;
    3711..3984: Routine41;
    3991..4118: Routine9;
    4122..4711: Routine3;
    4716..4987: Routine3_1;
    4988..5018: Routine5;
    5019..5183: Routine12;
    5184..5389: Routine42;
    5390..5390: Routine43;
    5467..5747: Routine6;
    5748..5851: Routine7;
    5852..5946: Routine8;
    5947..5969: Routine18;
    5970..5974: Routine19;
    5978..6028: Routine20;
    6029..6033: Routine10;
    6108..6259: Routine15;
    6260..6499: Routine44;
    6500..6751: Routine45;
    6752..7348: Routine21;
    7356..7729: Routine21_1;
    7730..7859: Routine46;
    7860..8079: Routine47;
    8080..8288: Routine48;
    8289..8317: Routine49;
    8321..8464: Routine26;
    8477..8693: Routine25;
    8694..9150: Routine22;
    9151..9609: Routine23;
    9610..9623: Routine11;
    9624..9863: Routine13;
    9864..10028: Routine24;
    10029..10032: Routine16;
    10033..10089: Routine14;
    10090..10517: Routine27;
    10518..10932: Routine28;
    10937..11124: Routine29;
    11125..11125: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
