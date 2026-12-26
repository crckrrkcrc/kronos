unit ExAot581_inCmds;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86/inCmds.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init581(var Image: TCodeModule);
procedure Run581(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init581(var Image: TCodeModule);
  const DataBytes: array[0..883] of Byte = (
    105,110,67,109,100,115,0,0,136,0,0,0,0,0,0,0,40,0,0,0,8,0,0,0,48,0,0,0,32,0,0,0,
    56,0,0,0,136,0,0,0,16,0,0,0,24,0,0,0,8,0,0,0,48,0,0,0,32,0,0,0,56,0,0,0,
    115,116,97,99,107,58,92,110,0,0,0,0,37,100,32,0,100,120,32,97,120,92,110,0,98,120,32,99,120,92,110,0,
    115,97,118,101,92,110,0,0,46,46,46,46,46,46,46,92,110,0,0,0,75,3,0,0,85,3,0,0,118,3,0,0,
    95,3,0,0,10,3,0,0,20,3,0,0,53,3,0,0,30,3,0,0,243,7,0,0,61,8,0,0,131,9,0,0,
    139,8,0,0,197,7,0,0,207,7,0,0,123,7,0,0,133,7,0,0,24,7,0,0,71,7,0,0,35,7,0,0,
    162,6,0,0,177,6,0,0,239,6,0,0,192,6,0,0,146,10,0,0,213,10,0,0,103,12,0,0,66,11,0,0,
    68,10,0,0,81,10,0,0,123,10,0,0,94,10,0,0,103,101,110,32,97,99,99,101,115,115,44,32,97,109,32,61,
    32,37,100,92,110,0,0,0,197,18,0,0,59,16,0,0,67,16,0,0,123,16,0,0,123,16,0,0,174,16,0,0,
    59,16,0,0,59,16,0,0,104,17,0,0,208,18,0,0,174,16,0,0,174,16,0,0,174,16,0,0,208,18,0,0,
    37,20,0,0,48,20,0,0,81,20,0,0,59,20,0,0,227,19,0,0,238,19,0,0,15,20,0,0,249,19,0,0,
    217,20,0,0,233,20,0,0,31,21,0,0,251,20,0,0,127,20,0,0,143,20,0,0,197,20,0,0,161,20,0,0,
    86,24,0,0,98,24,0,0,122,24,0,0,110,24,0,0,27,24,0,0,39,24,0,0,63,24,0,0,51,24,0,0,
    108,111,97,100,32,97,100,114,44,32,109,111,100,101,32,37,100,92,110,0,190,26,0,0,226,26,0,0,226,26,0,0,
    180,27,0,0,226,26,0,0,180,27,0,0,201,28,0,0,155,29,0,0,180,27,0,0,180,27,0,0,180,27,0,0,
    155,29,0,0,141,30,0,0,156,30,0,0,219,30,0,0,171,30,0,0,16,31,0,0,51,31,0,0,183,31,0,0,
    86,31,0,0,236,31,0,0,15,32,0,0,136,32,0,0,50,32,0,0,105,100,105,118,49,0,0,0,105,100,105,118,
    50,0,0,0,105,100,105,118,52,0,0,0,24,33,0,0,33,33,0,0,52,33,0,0,42,33,0,0,105,109,117,108,
    52,0,0,0,56,34,0,0,52,34,0,0,52,34,0,0,46,34,0,0,52,34,0,0,52,34,0,0,52,34,0,0,
    52,34,0,0,46,34,0,0,46,34,0,0,1,36,0,0,253,35,0,0,253,35,0,0,247,35,0,0,253,35,0,0,
    253,35,0,0,253,35,0,0,253,35,0,0,247,35,0,0,247,35,0,0,154,43,0,0,66,2,0,0,60,1,0,0,
    39,16,0,0,113,4,0,0,145,19,0,0,112,21,0,0,137,22,0,0,241,22,0,0,158,15,0,0,162,23,0,0,
    175,37,0,0,176,19,0,0,189,37,0,0,86,39,0,0,241,23,0,0,82,39,0,0,122,3,0,0,80,23,0,0,
    103,23,0,0,111,23,0,0,117,26,0,0,27,34,0,0,228,35,0,0,173,38,0,0,68,33,0,0,172,32,0,0,
    143,39,0,0,59,41,0,0,222,42,0,0,200,0,0,0,218,2,0,0,225,2,0,0,111,5,0,0,4,5,0,0,
    139,9,0,0,243,9,0,0,107,12,0,0,194,12,0,0,209,12,0,0,109,13,0,0,134,14,0,0,85,20,0,0,
    35,21,0,0,137,24,0,0,121,25,0,0,93,30,0,0,223,30,0,0,187,31,0,0,140,32,0,0,6,0,0,0,
    100,0,0,0,5,0,0,0,100,0,0,0,2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inCmds'; Path := Name+'.pas';
    Pool := 165; Procs := 50; Code := Procs;
    Multi := 3; Extra := 204;
    Globals := 17; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 587;
    Imports[2].Target := 583;
    Imports[3].Target := 586;
    Imports[4].Target := 584;
    Imports[5].Target := 591;
    Imports[6].Target := 232;
    Imports[7].Target := 227;
    Imports[8].Target := 862;
  end end;

procedure Run581(var PC: Integer; const D: TDirectContext);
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
  label B3281, B3291, B3294, B3311, B3318, B3324, B3336, B3341, B3345, B3349, B3350, B3355, B3360, B3364, B3367, B3368, B3373, B3378, B3382, B3387, B3393, B3405, B3410, B3414, B3418, B3419, B3424, B3429, B3433, B3436;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3281: goto B3281;
      3291: goto B3291;
      3294: goto B3294;
      3311: goto B3311;
      3318: goto B3318;
      3324: goto B3324;
      3336: goto B3336;
      3341: goto B3341;
      3345: goto B3345;
      3349: goto B3349;
      3350: goto B3350;
      3355: goto B3355;
      3360: goto B3360;
      3364: goto B3364;
      3367: goto B3367;
      3368: goto B3368;
      3373: goto B3373;
      3378: goto B3378;
      3382: goto B3382;
      3387: goto B3387;
      3393: goto B3393;
      3405: goto B3405;
      3410: goto B3410;
      3414: goto B3414;
      3418: goto B3418;
      3419: goto B3419;
      3424: goto B3424;
      3429: goto B3429;
      3433: goto B3433;
      3436: goto B3436;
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
    v1 := D.ExternalWord(D.Target(4),13);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(4),14);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(3368); goto B3368 end else begin D.Step(3311); goto B3311 end;
  B3311:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 65534);
    if v2=0 then begin D.Step(3368); goto B3368 end else begin D.Step(3318); goto B3318 end;
  B3318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3350); goto B3350 end else begin D.Step(3324); goto B3324 end;
  B3324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(65536) - (v3));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(3350); goto B3350 end else begin D.Step(3336); goto B3336 end;
  B3336:
    D.ResultWord(142);
    PC := 3341;
    D.Invoke(D.Target(3),1);
    Exit;
  B3341:
    D.ResultWord(6);
    PC := 3345;
    D.Invoke(D.Target(3),1);
    Exit;
  B3345:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3349;
    D.Invoke(D.Target(3),2);
    Exit;
  B3349:
    D.ReturnFrame();
    Exit;
  B3350:
    D.ResultWord(139);
    PC := 3355;
    D.Invoke(D.Target(3),1);
    Exit;
  B3355:
    D.ResultWord(54);
    PC := 3360;
    D.Invoke(D.Target(3),1);
    Exit;
  B3360:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3364;
    D.Invoke(D.Target(3),2);
    Exit;
  B3364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3367;
    D.Enter(37,D.Frame^);
    Exit;
  B3367:
    D.ReturnFrame();
    Exit;
  B3368:
    D.ResultWord(140);
    PC := 3373;
    D.Invoke(D.Target(3),1);
    Exit;
  B3373:
    D.ResultWord(222);
    PC := 3378;
    D.Invoke(D.Target(3),1);
    Exit;
  B3378:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3382;
    D.Enter(37,D.Frame^);
    Exit;
  B3382:
    D.ResultWord(38);
    PC := 3387;
    D.Invoke(D.Target(3),1);
    Exit;
  B3387:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3419); goto B3419 end else begin D.Step(3393); goto B3393 end;
  B3393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(65536) - (v3));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(3419); goto B3419 end else begin D.Step(3405); goto B3405 end;
  B3405:
    D.ResultWord(142);
    PC := 3410;
    D.Invoke(D.Target(3),1);
    Exit;
  B3410:
    D.ResultWord(6);
    PC := 3414;
    D.Invoke(D.Target(3),1);
    Exit;
  B3414:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3418;
    D.Invoke(D.Target(3),2);
    Exit;
  B3418:
    D.ReturnFrame();
    Exit;
  B3419:
    D.ResultWord(139);
    PC := 3424;
    D.Invoke(D.Target(3),1);
    Exit;
  B3424:
    D.ResultWord(54);
    PC := 3429;
    D.Invoke(D.Target(3),1);
    Exit;
  B3429:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3433;
    D.Invoke(D.Target(3),2);
    Exit;
  B3433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3436;
    D.Enter(37,D.Frame^);
    Exit;
  B3436:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3437, B3449, B3457, B3459, B3469, B3475, B3485, B3491, B3496, B3503, B3505, B3511, B3520, B3527, B3542, B3546, B3548, B3553, B3560, B3564, B3566, B3569, B3574, B3581, B3585, B3595, B3600, B3603, B3608, B3615, B3620, B3627, B3629, B3639, B3645, B3655, B3661, B3666, B3672, B3675, B3680, B3685, B3692, B3697, B3702, B3711;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3437: goto B3437;
      3449: goto B3449;
      3457: goto B3457;
      3459: goto B3459;
      3469: goto B3469;
      3475: goto B3475;
      3485: goto B3485;
      3491: goto B3491;
      3496: goto B3496;
      3503: goto B3503;
      3505: goto B3505;
      3511: goto B3511;
      3520: goto B3520;
      3527: goto B3527;
      3542: goto B3542;
      3546: goto B3546;
      3548: goto B3548;
      3553: goto B3553;
      3560: goto B3560;
      3564: goto B3564;
      3566: goto B3566;
      3569: goto B3569;
      3574: goto B3574;
      3581: goto B3581;
      3585: goto B3585;
      3595: goto B3595;
      3600: goto B3600;
      3603: goto B3603;
      3608: goto B3608;
      3615: goto B3615;
      3620: goto B3620;
      3627: goto B3627;
      3629: goto B3629;
      3639: goto B3639;
      3645: goto B3645;
      3655: goto B3655;
      3661: goto B3661;
      3666: goto B3666;
      3672: goto B3672;
      3675: goto B3675;
      3680: goto B3680;
      3685: goto B3685;
      3692: goto B3692;
      3697: goto B3697;
      3702: goto B3702;
      3711: goto B3711;
    else D.Trap('invalid continuation') end;
  B3437:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3457); goto B3457 end end else begin D.Step(3449); goto B3449 end;
  B3449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(32769) - (v3));
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(3457); goto B3457 end;
  B3457:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3629); goto B3629 end else begin D.Step(3459); goto B3459 end;
  B3459:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(3475); goto B3475 end else begin D.Step(3469); goto B3469 end;
  B3469:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(3505); goto B3505 end;
  B3475:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(3491); goto B3491 end else begin D.Step(3485); goto B3485 end;
  B3485:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(3505); goto B3505 end;
  B3491:
    D.ResultWord(94);
    PC := 3496;
    D.Invoke(D.Target(3),1);
    Exit;
  B3496:
    D.Words[D.Check(D.Frame^+8)] := 6;
    D.ResultWord(95);
    PC := 3503;
    D.Invoke(D.Target(3),1);
    Exit;
  B3503:
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(3505); goto B3505 end;
  B3505:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3520); goto B3520 end else begin D.Step(3511); goto B3511 end;
  B3511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(3527); goto B3527 end;
  B3520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(3527); goto B3527 end;
  B3527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (32767);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := -(128);
    v6 := Ord(v4 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(3546); goto B3546 end end else begin D.Step(3542); goto B3542 end;
  B3542:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 127);
    D.ResultWord(v2);
    begin D.Step(3546); goto B3546 end;
  B3546:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3566); goto B3566 end else begin D.Step(3548); goto B3548 end;
  B3548:
    D.ResultWord(129);
    PC := 3553;
    D.Invoke(D.Target(3),1);
    Exit;
  B3553:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 3560;
    D.Invoke(D.Target(3),1);
    Exit;
  B3560:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 3564;
    D.Invoke(D.Target(3),2);
    Exit;
  B3564:
    begin D.Step(3585); goto B3585 end;
  B3566:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(3585); goto B3585 end else begin D.Step(3569); goto B3569 end;
  B3569:
    D.ResultWord(131);
    PC := 3574;
    D.Invoke(D.Target(3),1);
    Exit;
  B3574:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 3581;
    D.Invoke(D.Target(3),1);
    Exit;
  B3581:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 3585;
    D.Invoke(D.Target(3),1);
    Exit;
  B3585:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(32769) - (v3));
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(3675); goto B3675 end else begin D.Step(3595); goto B3595 end;
  B3595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(3603); goto B3603 end else begin D.Step(3600); goto B3600 end;
  B3600:
    D.Trap('TRAP 72');
    Exit;
  B3603:
    D.ResultWord(129);
    PC := 3608;
    D.Invoke(D.Target(3),1);
    Exit;
  B3608:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 3615;
    D.Invoke(D.Target(3),1);
    Exit;
  B3615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3620;
    D.Invoke(D.Target(3),2);
    Exit;
  B3620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3627;
    D.Enter(35,D.Frame^);
    Exit;
  B3627:
    begin D.Step(3675); goto B3675 end;
  B3629:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(3645); goto B3645 end else begin D.Step(3639); goto B3639 end;
  B3639:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(3675); goto B3675 end;
  B3645:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(3661); goto B3661 end else begin D.Step(3655); goto B3655 end;
  B3655:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(3675); goto B3675 end;
  B3661:
    D.ResultWord(94);
    PC := 3666;
    D.Invoke(D.Target(3),1);
    Exit;
  B3666:
    D.Words[D.Check(D.Frame^+8)] := 6;
    D.ResultWord(7);
    PC := 3672;
    D.Invoke(D.Target(3),1);
    Exit;
  B3672:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(3675); goto B3675 end;
  B3675:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3692); goto B3692 end else begin D.Step(3680); goto B3680 end;
  B3680:
    D.ResultWord(142);
    PC := 3685;
    D.Invoke(D.Target(3),1);
    Exit;
  B3685:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 3692;
    D.Invoke(D.Target(3),1);
    Exit;
  B3692:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 6);
    if v2=0 then begin D.Step(3711); goto B3711 end else begin D.Step(3697); goto B3697 end;
  B3697:
    D.ResultWord(139);
    PC := 3702;
    D.Invoke(D.Target(3),1);
    Exit;
  B3702:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 3711;
    D.Invoke(D.Target(3),1);
    Exit;
  B3711:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3718, B3731, B3738, B3740, B3742, B3748, B3758, B3763, B3769, B3774, B3776, B3785, B3789, B3791, B3800, B3804, B3806, B3812, B3821, B3828, B3841, B3850, B3856, B3863, B3867, B3869, B3874, B3879, B3883, B3885, B3888, B3893, B3898, B3902, B3906, B3911, B3916, B3925, B3929, B3939, B3944, B3949, B3951, B3956, B3959, B3964, B3969, B3974, B3981, B3986, B3991;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3718: goto B3718;
      3731: goto B3731;
      3738: goto B3738;
      3740: goto B3740;
      3742: goto B3742;
      3748: goto B3748;
      3758: goto B3758;
      3763: goto B3763;
      3769: goto B3769;
      3774: goto B3774;
      3776: goto B3776;
      3785: goto B3785;
      3789: goto B3789;
      3791: goto B3791;
      3800: goto B3800;
      3804: goto B3804;
      3806: goto B3806;
      3812: goto B3812;
      3821: goto B3821;
      3828: goto B3828;
      3841: goto B3841;
      3850: goto B3850;
      3856: goto B3856;
      3863: goto B3863;
      3867: goto B3867;
      3869: goto B3869;
      3874: goto B3874;
      3879: goto B3879;
      3883: goto B3883;
      3885: goto B3885;
      3888: goto B3888;
      3893: goto B3893;
      3898: goto B3898;
      3902: goto B3902;
      3906: goto B3906;
      3911: goto B3911;
      3916: goto B3916;
      3925: goto B3925;
      3929: goto B3929;
      3939: goto B3939;
      3944: goto B3944;
      3949: goto B3949;
      3951: goto B3951;
      3956: goto B3956;
      3959: goto B3959;
      3964: goto B3964;
      3969: goto B3969;
      3974: goto B3974;
      3981: goto B3981;
      3986: goto B3986;
      3991: goto B3991;
    else D.Trap('invalid continuation') end;
  B3718:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=0 then begin D.Step(3740); goto B3740 end else begin D.Step(3731); goto B3731 end;
  B3731:
    D.Words[D.Check(D.Frame^+10)] := 4;
    D.ResultWord(54);
    PC := 3738;
    D.Invoke(D.Target(3),1);
    Exit;
  B3738:
    begin D.Step(3742); goto B3742 end;
  B3740:
    D.Words[D.Check(D.Frame^+10)] := 6;
    begin D.Step(3742); goto B3742 end;
  B3742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3806); goto B3806 end else begin D.Step(3748); goto B3748 end;
  B3748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(32769) - (v3));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(3806); goto B3806 end else begin D.Step(3758); goto B3758 end;
  B3758:
    D.ResultWord(196);
    PC := 3763;
    D.Invoke(D.Target(3),1);
    Exit;
  B3763:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 128);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3774); goto B3774 end end else begin D.Step(3769); goto B3769 end;
  B3769:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3774); goto B3774 end;
  B3774:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3791); goto B3791 end else begin D.Step(3776); goto B3776 end;
  B3776:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(64) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 3785;
    D.Invoke(D.Target(3),1);
    Exit;
  B3785:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3789;
    D.Invoke(D.Target(3),1);
    Exit;
  B3789:
    begin D.Step(3991); goto B3991 end;
  B3791:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(128) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 3800;
    D.Invoke(D.Target(3),1);
    Exit;
  B3800:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3804;
    D.Invoke(D.Target(3),2);
    Exit;
  B3804:
    begin D.Step(3991); goto B3991 end;
  B3806:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3821); goto B3821 end else begin D.Step(3812); goto B3812 end;
  B3812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(3828); goto B3828 end;
  B3821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(3828); goto B3828 end;
  B3828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (32767);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(139);
    PC := 3841;
    D.Invoke(D.Target(3),1);
    Exit;
  B3841:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(128) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 3850;
    D.Invoke(D.Target(3),1);
    Exit;
  B3850:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 3856;
    D.Invoke(D.Target(3),2);
    Exit;
  B3856:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(128);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3867); goto B3867 end end else begin D.Step(3863); goto B3863 end;
  B3863:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 127);
    D.ResultWord(v2);
    begin D.Step(3867); goto B3867 end;
  B3867:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3885); goto B3885 end else begin D.Step(3869); goto B3869 end;
  B3869:
    D.ResultWord(129);
    PC := 3874;
    D.Invoke(D.Target(3),1);
    Exit;
  B3874:
    D.ResultWord(199);
    PC := 3879;
    D.Invoke(D.Target(3),1);
    Exit;
  B3879:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3883;
    D.Invoke(D.Target(3),2);
    Exit;
  B3883:
    begin D.Step(3902); goto B3902 end;
  B3885:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(3902); goto B3902 end else begin D.Step(3888); goto B3888 end;
  B3888:
    D.ResultWord(131);
    PC := 3893;
    D.Invoke(D.Target(3),1);
    Exit;
  B3893:
    D.ResultWord(199);
    PC := 3898;
    D.Invoke(D.Target(3),1);
    Exit;
  B3898:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3902;
    D.Invoke(D.Target(3),1);
    Exit;
  B3902:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=0 then begin D.Step(3911); goto B3911 end else begin D.Step(3906); goto B3906 end;
  B3906:
    D.ResultWord(54);
    PC := 3911;
    D.Invoke(D.Target(3),1);
    Exit;
  B3911:
    D.ResultWord(139);
    PC := 3916;
    D.Invoke(D.Target(3),1);
    Exit;
  B3916:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(128) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 3925;
    D.Invoke(D.Target(3),1);
    Exit;
  B3925:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3929;
    D.Invoke(D.Target(3),2);
    Exit;
  B3929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(32769) - (v3));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(3951); goto B3951 end else begin D.Step(3939); goto B3939 end;
  B3939:
    D.ResultWord(142);
    PC := 3944;
    D.Invoke(D.Target(3),1);
    Exit;
  B3944:
    D.ResultWord(199);
    PC := 3949;
    D.Invoke(D.Target(3),1);
    Exit;
  B3949:
    begin D.Step(3991); goto B3991 end;
  B3951:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(3959); goto B3959 end else begin D.Step(3956); goto B3956 end;
  B3956:
    D.Trap('TRAP 72');
    Exit;
  B3959:
    D.ResultWord(129);
    PC := 3964;
    D.Invoke(D.Target(3),1);
    Exit;
  B3964:
    D.ResultWord(198);
    PC := 3969;
    D.Invoke(D.Target(3),1);
    Exit;
  B3969:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3974;
    D.Invoke(D.Target(3),2);
    Exit;
  B3974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(6);
    D.ResultWord(7);
    PC := 3981;
    D.Enter(35,D.Frame^);
    Exit;
  B3981:
    D.ResultWord(142);
    PC := 3986;
    D.Invoke(D.Target(3),1);
    Exit;
  B3986:
    D.ResultWord(199);
    PC := 3991;
    D.Invoke(D.Target(3),1);
    Exit;
  B3991:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B3998, B4006, B4012, B4015, B4030, B4033, B4051, B4067, B4070, B4085, B4088, B4093, B4108, B4112, B4127, B4131;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3998: goto B3998;
      4006: goto B4006;
      4012: goto B4012;
      4015: goto B4015;
      4030: goto B4030;
      4033: goto B4033;
      4051: goto B4051;
      4067: goto B4067;
      4070: goto B4070;
      4085: goto B4085;
      4088: goto B4088;
      4093: goto B4093;
      4108: goto B4108;
      4112: goto B4112;
      4127: goto B4127;
      4131: goto B4131;
    else D.Trap('invalid continuation') end;
  B3998:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(4006); goto B4006 end;
  B4006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(4015); goto B4015 end else begin D.Step(4012); goto B4012 end;
  B4012:
    D.Trap('TRAP 72');
    Exit;
  B4015:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then begin D.Step(4033); goto B4033 end else begin D.Step(4030); goto B4030 end;
  B4030:
    D.Trap('TRAP 72');
    Exit;
  B4033:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v7 = v8);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(4093); goto B4093 end else begin D.Step(4051); goto B4051 end;
  B4051:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(4070); goto B4070 end else begin D.Step(4067); goto B4067 end;
  B4067:
    D.Trap('TRAP 72');
    Exit;
  B4070:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=0 then begin D.Step(4088); goto B4088 end else begin D.Step(4085); goto B4085 end;
  B4085:
    D.Trap('TRAP 72');
    Exit;
  B4088:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(4006); goto B4006 end;
  B4093:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=0 then begin D.Step(4112); goto B4112 end else begin D.Step(4108); goto B4108 end;
  B4108:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],8);
    D.ReturnFrame();
    Exit;
  B4112:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if v7=0 then begin D.Step(4131); goto B4131 end else begin D.Step(4127); goto B4127 end;
  B4127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],6);
    D.ReturnFrame();
    Exit;
  B4131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B4135, B4152, B4155, B4163, B4169, B4178, B4185, B4190, B4194, B4199, B4204, B4219, B4231, B4237, B4249, B4253, B4256, B4260, B4266, B4270, B4276, B4279, B4289, B4293, B4299, B4303, B4309, B4313, B4339, B4346, B4362, B4365, B4380, B4383, B4388, B4393, B4397, B4421, B4426, B4431, B4436, B4440, B4449, B4456, B4469, B4479, B4483, B4490, B4495, B4497, B4502, B4507, B4509, B4513, B4518, B4523, B4528, B4532, B4539, B4543, B4550, B4555, B4560, B4565, B4569, B4574, B4579, B4584, B4590, B4592, B4597, B4602, B4604, B4608, B4613, B4618, B4623, B4627, B4632, B4637, B4642, B4648, B4650, B4655, B4660, B4664, B4669, B4674, B4680, B4686, B4695, B4702, B4717, B4721, B4723, B4728;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4135: goto B4135;
      4152: goto B4152;
      4155: goto B4155;
      4163: goto B4163;
      4169: goto B4169;
      4178: goto B4178;
      4185: goto B4185;
      4190: goto B4190;
      4194: goto B4194;
      4199: goto B4199;
      4204: goto B4204;
      4219: goto B4219;
      4231: goto B4231;
      4237: goto B4237;
      4249: goto B4249;
      4253: goto B4253;
      4256: goto B4256;
      4260: goto B4260;
      4266: goto B4266;
      4270: goto B4270;
      4276: goto B4276;
      4279: goto B4279;
      4289: goto B4289;
      4293: goto B4293;
      4299: goto B4299;
      4303: goto B4303;
      4309: goto B4309;
      4313: goto B4313;
      4339: goto B4339;
      4346: goto B4346;
      4362: goto B4362;
      4365: goto B4365;
      4380: goto B4380;
      4383: goto B4383;
      4388: goto B4388;
      4393: goto B4393;
      4397: goto B4397;
      4421: goto B4421;
      4426: goto B4426;
      4431: goto B4431;
      4436: goto B4436;
      4440: goto B4440;
      4449: goto B4449;
      4456: goto B4456;
      4469: goto B4469;
      4479: goto B4479;
      4483: goto B4483;
      4490: goto B4490;
      4495: goto B4495;
      4497: goto B4497;
      4502: goto B4502;
      4507: goto B4507;
      4509: goto B4509;
      4513: goto B4513;
      4518: goto B4518;
      4523: goto B4523;
      4528: goto B4528;
      4532: goto B4532;
      4539: goto B4539;
      4543: goto B4543;
      4550: goto B4550;
      4555: goto B4555;
      4560: goto B4560;
      4565: goto B4565;
      4569: goto B4569;
      4574: goto B4574;
      4579: goto B4579;
      4584: goto B4584;
      4590: goto B4590;
      4592: goto B4592;
      4597: goto B4597;
      4602: goto B4602;
      4604: goto B4604;
      4608: goto B4608;
      4613: goto B4613;
      4618: goto B4618;
      4623: goto B4623;
      4627: goto B4627;
      4632: goto B4632;
      4637: goto B4637;
      4642: goto B4642;
      4648: goto B4648;
      4650: goto B4650;
      4655: goto B4655;
      4660: goto B4660;
      4664: goto B4664;
      4669: goto B4669;
      4674: goto B4674;
      4680: goto B4680;
      4686: goto B4686;
      4695: goto B4695;
      4702: goto B4702;
      4717: goto B4717;
      4721: goto B4721;
      4723: goto B4723;
      4728: goto B4728;
    else D.Trap('invalid continuation') end;
  B4135:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Pool()+66;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := Ord((v4>=0) and (v4<=13));
    D.ResultWord(v4);
    if v5=0 then begin PC := 4988; Exit end else begin D.Step(4152); goto B4152 end;
  B4152:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4155:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B4163:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4178); goto B4178 end else begin D.Step(4169); goto B4169 end;
  B4169:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(4185); goto B4185 end;
  B4178:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(4185); goto B4185 end;
  B4185:
    D.ResultWord(190);
    PC := 4190;
    D.Invoke(D.Target(3),1);
    Exit;
  B4190:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4194;
    D.Invoke(D.Target(3),2);
    Exit;
  B4194:
    D.ResultWord(142);
    PC := 4199;
    D.Invoke(D.Target(3),1);
    Exit;
  B4199:
    D.ResultWord(198);
    PC := 4204;
    D.Invoke(D.Target(3),1);
    Exit;
  B4204:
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
  B4219:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4260); goto B4260 end else begin D.Step(4231); goto B4231 end;
  B4231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4253); goto B4253 end else begin D.Step(4237); goto B4237 end;
  B4237:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(65536) - (v3));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(4253); goto B4253 end else begin D.Step(4249); goto B4249 end;
  B4249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B4253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4256;
    D.Enter(38,D.Frame^);
    Exit;
  B4256:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4260:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4266;
    D.Enter(39,D.Frame^);
    Exit;
  B4266:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4270:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(4279); goto B4279 end else begin D.Step(4276); goto B4276 end;
  B4276:
    D.Trap('TRAP 72');
    Exit;
  B4279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 12);
    if v6=0 then begin D.Step(4293); goto B4293 end else begin D.Step(4289); goto B4289 end;
  B4289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4293;
    D.Enter(9,D.Frame^);
    Exit;
  B4293:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(4303); goto B4303 end else begin D.Step(4299); goto B4299 end;
  B4299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4303;
    D.Enter(9,D.Frame^);
    Exit;
  B4303:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 14);
    if v3=0 then begin D.Step(4313); goto B4313 end else begin D.Step(4309); goto B4309 end;
  B4309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4313;
    D.Enter(9,D.Frame^);
    Exit;
  B4313:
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
    v10 := LongInt(Cardinal(v8) shl (3 and 31));
    v11 := LongInt(Int64(v6) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := Ord(v5 = v12);
    if v13=0 then begin D.Step(4346); goto B4346 end else begin D.Step(4339); goto B4339 end;
  B4339:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B4346:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(4365); goto B4365 end else begin D.Step(4362); goto B4362 end;
  B4362:
    D.Trap('TRAP 72');
    Exit;
  B4365:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=0 then begin D.Step(4383); goto B4383 end else begin D.Step(4380); goto B4380 end;
  B4380:
    D.Trap('TRAP 72');
    Exit;
  B4383:
    D.ResultWord(139);
    PC := 4388;
    D.Invoke(D.Target(3),1);
    Exit;
  B4388:
    D.ResultWord(118);
    PC := 4393;
    D.Invoke(D.Target(3),1);
    Exit;
  B4393:
    D.ResultWord(4);
    PC := 4397;
    D.Invoke(D.Target(3),1);
    Exit;
  B4397:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.ExternalWord(D.Target(4),11);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(4),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (3 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := Ord(v3 <= v10);
    if v11=0 then begin D.Step(4449); goto B4449 end else begin D.Step(4421); goto B4421 end;
  B4421:
    D.ResultWord(54);
    PC := 4426;
    D.Invoke(D.Target(3),1);
    Exit;
  B4426:
    D.ResultWord(139);
    PC := 4431;
    D.Invoke(D.Target(3),1);
    Exit;
  B4431:
    D.ResultWord(116);
    PC := 4436;
    D.Invoke(D.Target(3),1);
    Exit;
  B4436:
    D.ResultWord(4);
    PC := 4440;
    D.Invoke(D.Target(3),1);
    Exit;
  B4440:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4421); goto B4421 end else begin D.Step(4449); goto B4449 end;
  B4449:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B4456:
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
    if v8=0 then begin D.Step(4539); goto B4539 end else begin D.Step(4469); goto B4469 end;
  B4469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(32769) - (v3));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(4539); goto B4539 end else begin D.Step(4479); goto B4479 end;
  B4479:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(4497); goto B4497 end else begin D.Step(4483); goto B4483 end;
  B4483:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 4490;
    D.Enter(39,D.Frame^);
    Exit;
  B4490:
    D.ResultWord(38);
    PC := 4495;
    D.Invoke(D.Target(3),1);
    Exit;
  B4495:
    begin D.Step(4518); goto B4518 end;
  B4497:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4507); goto B4507 end end else begin D.Step(4502); goto B4502 end;
  B4502:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 65532);
    D.ResultWord(v2);
    begin D.Step(4507); goto B4507 end;
  B4507:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4518); goto B4518 end else begin D.Step(4509); goto B4509 end;
  B4509:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4513;
    D.Enter(38,D.Frame^);
    Exit;
  B4513:
    D.ResultWord(38);
    PC := 4518;
    D.Invoke(D.Target(3),1);
    Exit;
  B4518:
    D.ResultWord(196);
    PC := 4523;
    D.Invoke(D.Target(3),1);
    Exit;
  B4523:
    D.ResultWord(54);
    PC := 4528;
    D.Invoke(D.Target(3),1);
    Exit;
  B4528:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4532;
    D.Invoke(D.Target(3),2);
    Exit;
  B4532:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4539:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(4592); goto B4592 end else begin D.Step(4543); goto B4543 end;
  B4543:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 4550;
    D.Enter(39,D.Frame^);
    Exit;
  B4550:
    D.ResultWord(38);
    PC := 4555;
    D.Invoke(D.Target(3),1);
    Exit;
  B4555:
    D.ResultWord(139);
    PC := 4560;
    D.Invoke(D.Target(3),1);
    Exit;
  B4560:
    D.ResultWord(54);
    PC := 4565;
    D.Invoke(D.Target(3),1);
    Exit;
  B4565:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4569;
    D.Invoke(D.Target(3),2);
    Exit;
  B4569:
    D.ResultWord(38);
    PC := 4574;
    D.Invoke(D.Target(3),1);
    Exit;
  B4574:
    D.ResultWord(139);
    PC := 4579;
    D.Invoke(D.Target(3),1);
    Exit;
  B4579:
    D.ResultWord(62);
    PC := 4584;
    D.Invoke(D.Target(3),1);
    Exit;
  B4584:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 4590;
    D.Invoke(D.Target(3),2);
    Exit;
  B4590:
    begin D.Step(4680); goto B4680 end;
  B4592:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4602); goto B4602 end end else begin D.Step(4597); goto B4597 end;
  B4597:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 65532);
    D.ResultWord(v2);
    begin D.Step(4602); goto B4602 end;
  B4602:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4650); goto B4650 end else begin D.Step(4604); goto B4604 end;
  B4604:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4608;
    D.Enter(38,D.Frame^);
    Exit;
  B4608:
    D.ResultWord(38);
    PC := 4613;
    D.Invoke(D.Target(3),1);
    Exit;
  B4613:
    D.ResultWord(139);
    PC := 4618;
    D.Invoke(D.Target(3),1);
    Exit;
  B4618:
    D.ResultWord(54);
    PC := 4623;
    D.Invoke(D.Target(3),1);
    Exit;
  B4623:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4627;
    D.Invoke(D.Target(3),2);
    Exit;
  B4627:
    D.ResultWord(38);
    PC := 4632;
    D.Invoke(D.Target(3),1);
    Exit;
  B4632:
    D.ResultWord(139);
    PC := 4637;
    D.Invoke(D.Target(3),1);
    Exit;
  B4637:
    D.ResultWord(62);
    PC := 4642;
    D.Invoke(D.Target(3),1);
    Exit;
  B4642:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 4648;
    D.Invoke(D.Target(3),2);
    Exit;
  B4648:
    begin D.Step(4680); goto B4680 end;
  B4650:
    D.ResultWord(139);
    PC := 4655;
    D.Invoke(D.Target(3),1);
    Exit;
  B4655:
    D.ResultWord(54);
    PC := 4660;
    D.Invoke(D.Target(3),1);
    Exit;
  B4660:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4664;
    D.Invoke(D.Target(3),2);
    Exit;
  B4664:
    D.ResultWord(139);
    PC := 4669;
    D.Invoke(D.Target(3),1);
    Exit;
  B4669:
    D.ResultWord(62);
    PC := 4674;
    D.Invoke(D.Target(3),1);
    Exit;
  B4674:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 4680;
    D.Invoke(D.Target(3),2);
    Exit;
  B4680:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4695); goto B4695 end else begin D.Step(4686); goto B4686 end;
  B4686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(4702); goto B4702 end;
  B4695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(4702); goto B4702 end;
  B4702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (32767);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := -(128);
    v6 := Ord(v4 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(4721); goto B4721 end end else begin D.Step(4717); goto B4717 end;
  B4717:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 127);
    D.ResultWord(v2);
    begin D.Step(4721); goto B4721 end;
  B4721:
    v1 := D.Argument();
    if v1=0 then begin PC := 4739; Exit end else begin D.Step(4723); goto B4723 end;
  B4723:
    D.ResultWord(129);
    PC := 4728;
    D.Invoke(D.Target(3),1);
    Exit;
  B4728:
    D.ResultWord(199);
    PC := 4733;
    D.Invoke(D.Target(3),1);
    Exit;
  end;
  procedure Routine3_1;
  label B4733, B4737, B4739, B4742, B4747, B4752, B4756, B4766, B4771, B4776, B4781, B4788, B4793, B4798, B4805, B4815, B4816, B4822, B4825, B4838, B4843, B4861, B4870, B4873, B4889, B4892, B4907, B4910, B4915, B4920, B4924, B4948, B4953, B4958, B4963, B4967, B4976, B4985, B4988, B5003, B5008;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4733: goto B4733;
      4737: goto B4737;
      4739: goto B4739;
      4742: goto B4742;
      4747: goto B4747;
      4752: goto B4752;
      4756: goto B4756;
      4766: goto B4766;
      4771: goto B4771;
      4776: goto B4776;
      4781: goto B4781;
      4788: goto B4788;
      4793: goto B4793;
      4798: goto B4798;
      4805: goto B4805;
      4815: goto B4815;
      4816: goto B4816;
      4822: goto B4822;
      4825: goto B4825;
      4838: goto B4838;
      4843: goto B4843;
      4861: goto B4861;
      4870: goto B4870;
      4873: goto B4873;
      4889: goto B4889;
      4892: goto B4892;
      4907: goto B4907;
      4910: goto B4910;
      4915: goto B4915;
      4920: goto B4920;
      4924: goto B4924;
      4948: goto B4948;
      4953: goto B4953;
      4958: goto B4958;
      4963: goto B4963;
      4967: goto B4967;
      4976: goto B4976;
      4985: goto B4985;
      4988: goto B4988;
      5003: goto B5003;
      5008: goto B5008;
    else D.Trap('invalid continuation') end;
  B4733:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4737;
    D.Invoke(D.Target(3),2);
    Exit;
  B4737:
    begin D.Step(4756); goto B4756 end;
  B4739:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(4756); goto B4756 end else begin D.Step(4742); goto B4742 end;
  B4742:
    D.ResultWord(131);
    PC := 4747;
    D.Invoke(D.Target(3),1);
    Exit;
  B4747:
    D.ResultWord(199);
    PC := 4752;
    D.Invoke(D.Target(3),1);
    Exit;
  B4752:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4756;
    D.Invoke(D.Target(3),1);
    Exit;
  B4756:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(32769) - (v3));
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(4788); goto B4788 end else begin D.Step(4766); goto B4766 end;
  B4766:
    D.ResultWord(129);
    PC := 4771;
    D.Invoke(D.Target(3),1);
    Exit;
  B4771:
    D.ResultWord(198);
    PC := 4776;
    D.Invoke(D.Target(3),1);
    Exit;
  B4776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4781;
    D.Invoke(D.Target(3),2);
    Exit;
  B4781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(6);
    D.ResultWord(7);
    PC := 4788;
    D.Enter(35,D.Frame^);
    Exit;
  B4788:
    D.ResultWord(142);
    PC := 4793;
    D.Invoke(D.Target(3),1);
    Exit;
  B4793:
    D.ResultWord(199);
    PC := 4798;
    D.Invoke(D.Target(3),1);
    Exit;
  B4798:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4805:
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
    PC := 4815;
    D.Enter(40,D.Frame^);
    Exit;
  B4815:
    D.ReturnFrame();
    Exit;
  B4816:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(4825); goto B4825 end else begin D.Step(4822); goto B4822 end;
  B4822:
    D.Trap('TRAP 72');
    Exit;
  B4825:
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
    if v8=0 then begin D.Step(4843); goto B4843 end else begin D.Step(4838); goto B4838 end;
  B4838:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4843;
    D.Enter(9,D.Frame^);
    Exit;
  B4843:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(4),11);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(4),12);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v5) shl (3 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v2 = v9);
    if v10=0 then begin D.Step(4873); goto B4873 end else begin D.Step(4861); goto B4861 end;
  B4861:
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
    PC := 4870;
    D.Enter(41,D.Frame^);
    Exit;
  B4870:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4873:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(4892); goto B4892 end else begin D.Step(4889); goto B4889 end;
  B4889:
    D.Trap('TRAP 72');
    Exit;
  B4892:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=0 then begin D.Step(4910); goto B4910 end else begin D.Step(4907); goto B4907 end;
  B4907:
    D.Trap('TRAP 72');
    Exit;
  B4910:
    D.ResultWord(139);
    PC := 4915;
    D.Invoke(D.Target(3),1);
    Exit;
  B4915:
    D.ResultWord(118);
    PC := 4920;
    D.Invoke(D.Target(3),1);
    Exit;
  B4920:
    D.ResultWord(4);
    PC := 4924;
    D.Invoke(D.Target(3),1);
    Exit;
  B4924:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.ExternalWord(D.Target(4),11);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(4),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (3 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := Ord(v3 <= v10);
    if v11=0 then begin D.Step(4976); goto B4976 end else begin D.Step(4948); goto B4948 end;
  B4948:
    D.ResultWord(54);
    PC := 4953;
    D.Invoke(D.Target(3),1);
    Exit;
  B4953:
    D.ResultWord(139);
    PC := 4958;
    D.Invoke(D.Target(3),1);
    Exit;
  B4958:
    D.ResultWord(116);
    PC := 4963;
    D.Invoke(D.Target(3),1);
    Exit;
  B4963:
    D.ResultWord(4);
    PC := 4967;
    D.Invoke(D.Target(3),1);
    Exit;
  B4967:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4948); goto B4948 end else begin D.Step(4976); goto B4976 end;
  B4976:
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
    PC := 4985;
    D.Enter(41,D.Frame^);
    Exit;
  B4985:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4988:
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
    PC := 5003;
    D.Invoke(D.Target(9),5);
    Exit;
  B5003:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B5008:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B5009, B5023, B5028, B5032, B5033, B5039;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5009: goto B5009;
      5023: goto B5023;
      5028: goto B5028;
      5032: goto B5032;
      5033: goto B5033;
      5039: goto B5039;
    else D.Trap('invalid continuation') end;
  B5009:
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
    PC := 5023;
    D.Enter(3,D.Frame^);
    Exit;
  B5023:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(5033); goto B5033 end else begin D.Step(5028); goto B5028 end;
  B5028:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5032;
    D.Enter(36,D.Frame^);
    Exit;
  B5032:
    D.ReturnFrame();
    Exit;
  B5033:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5039;
    D.Enter(33,D.Frame^);
    Exit;
  B5039:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B5040, B5059, B5061, B5073, B5088, B5091, B5096, B5101, B5102, B5107, B5112, B5113, B5118, B5123, B5128, B5133, B5134, B5135, B5138, B5139, B5154, B5157, B5162, B5167, B5168, B5173, B5178, B5179, B5184, B5189, B5194, B5199, B5200, B5201, B5204;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5040: goto B5040;
      5059: goto B5059;
      5061: goto B5061;
      5073: goto B5073;
      5088: goto B5088;
      5091: goto B5091;
      5096: goto B5096;
      5101: goto B5101;
      5102: goto B5102;
      5107: goto B5107;
      5112: goto B5112;
      5113: goto B5113;
      5118: goto B5118;
      5123: goto B5123;
      5128: goto B5128;
      5133: goto B5133;
      5134: goto B5134;
      5135: goto B5135;
      5138: goto B5138;
      5139: goto B5139;
      5154: goto B5154;
      5157: goto B5157;
      5162: goto B5162;
      5167: goto B5167;
      5168: goto B5168;
      5173: goto B5173;
      5178: goto B5178;
      5179: goto B5179;
      5184: goto B5184;
      5189: goto B5189;
      5194: goto B5194;
      5199: goto B5199;
      5200: goto B5200;
      5201: goto B5201;
      5204: goto B5204;
    else D.Trap('invalid continuation') end;
  B5040:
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
    PC := 5059;
    D.Enter(2,D.Frame^);
    Exit;
  B5059:
    D.ResultWord(2);
    PC := 5061;
    D.Enter(1,D.Frame^);
    Exit;
  B5061:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5139); goto B5139 end else begin D.Step(5073); goto B5073 end;
  B5073:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(5134); goto B5134 end else begin D.Step(5088); goto B5088 end;
  B5088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5091:
    D.ResultWord(138);
    PC := 5096;
    D.Invoke(D.Target(3),1);
    Exit;
  B5096:
    D.ResultWord(193);
    PC := 5101;
    D.Invoke(D.Target(3),1);
    Exit;
  B5101:
    D.ReturnFrame();
    Exit;
  B5102:
    D.ResultWord(139);
    PC := 5107;
    D.Invoke(D.Target(3),1);
    Exit;
  B5107:
    D.ResultWord(193);
    PC := 5112;
    D.Invoke(D.Target(3),1);
    Exit;
  B5112:
    D.ReturnFrame();
    Exit;
  B5113:
    D.ResultWord(139);
    PC := 5118;
    D.Invoke(D.Target(3),1);
    Exit;
  B5118:
    D.ResultWord(193);
    PC := 5123;
    D.Invoke(D.Target(3),1);
    Exit;
  B5123:
    D.ResultWord(139);
    PC := 5128;
    D.Invoke(D.Target(3),1);
    Exit;
  B5128:
    D.ResultWord(211);
    PC := 5133;
    D.Invoke(D.Target(3),1);
    Exit;
  B5133:
    D.ReturnFrame();
    Exit;
  B5134:
    v1 := D.Argument();
    begin D.Step(5135); goto B5135 end;
  B5135:
    D.Trap('TRAP 69');
    Exit;
  B5138:
    D.ReturnFrame();
    Exit;
  B5139:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(5200); goto B5200 end else begin D.Step(5154); goto B5154 end;
  B5154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5157:
    D.ResultWord(138);
    PC := 5162;
    D.Invoke(D.Target(3),1);
    Exit;
  B5162:
    D.ResultWord(200);
    PC := 5167;
    D.Invoke(D.Target(3),1);
    Exit;
  B5167:
    D.ReturnFrame();
    Exit;
  B5168:
    D.ResultWord(139);
    PC := 5173;
    D.Invoke(D.Target(3),1);
    Exit;
  B5173:
    D.ResultWord(200);
    PC := 5178;
    D.Invoke(D.Target(3),1);
    Exit;
  B5178:
    D.ReturnFrame();
    Exit;
  B5179:
    D.ResultWord(139);
    PC := 5184;
    D.Invoke(D.Target(3),1);
    Exit;
  B5184:
    D.ResultWord(200);
    PC := 5189;
    D.Invoke(D.Target(3),1);
    Exit;
  B5189:
    D.ResultWord(139);
    PC := 5194;
    D.Invoke(D.Target(3),1);
    Exit;
  B5194:
    D.ResultWord(218);
    PC := 5199;
    D.Invoke(D.Target(3),1);
    Exit;
  B5199:
    D.ReturnFrame();
    Exit;
  B5200:
    v1 := D.Argument();
    begin D.Step(5201); goto B5201 end;
  B5201:
    D.Trap('TRAP 69');
    Exit;
  B5204:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B5205, B5218, B5231, B5244, B5247, B5257, B5262, B5263, B5275, B5280, B5281, B5293, B5298, B5310, B5315, B5316, B5317, B5320, B5321, B5334, B5337, B5347, B5352, B5353, B5365, B5370, B5371, B5383, B5388, B5400, B5405, B5406, B5407, B5410;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5205: goto B5205;
      5218: goto B5218;
      5231: goto B5231;
      5244: goto B5244;
      5247: goto B5247;
      5257: goto B5257;
      5262: goto B5262;
      5263: goto B5263;
      5275: goto B5275;
      5280: goto B5280;
      5281: goto B5281;
      5293: goto B5293;
      5298: goto B5298;
      5310: goto B5310;
      5315: goto B5315;
      5316: goto B5316;
      5317: goto B5317;
      5320: goto B5320;
      5321: goto B5321;
      5334: goto B5334;
      5337: goto B5337;
      5347: goto B5347;
      5352: goto B5352;
      5353: goto B5353;
      5365: goto B5365;
      5370: goto B5370;
      5371: goto B5371;
      5383: goto B5383;
      5388: goto B5388;
      5400: goto B5400;
      5405: goto B5405;
      5406: goto B5406;
      5407: goto B5407;
      5410: goto B5410;
    else D.Trap('invalid continuation') end;
  B5205:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+88;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+92;
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.ResultWord(2);
    PC := 5218;
    D.Enter(1,D.Frame^);
    Exit;
  B5218:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5321); goto B5321 end else begin D.Step(5231); goto B5231 end;
  B5231:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=3));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(5316); goto B5316 end else begin D.Step(5244); goto B5244 end;
  B5244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5247:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 5257;
    D.Invoke(D.Target(3),1);
    Exit;
  B5257:
    D.ResultWord(193);
    PC := 5262;
    D.Invoke(D.Target(3),1);
    Exit;
  B5262:
    D.ReturnFrame();
    Exit;
  B5263:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5275;
    D.Invoke(D.Target(3),1);
    Exit;
  B5275:
    D.ResultWord(193);
    PC := 5280;
    D.Invoke(D.Target(3),1);
    Exit;
  B5280:
    D.ReturnFrame();
    Exit;
  B5281:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5293;
    D.Invoke(D.Target(3),1);
    Exit;
  B5293:
    D.ResultWord(193);
    PC := 5298;
    D.Invoke(D.Target(3),1);
    Exit;
  B5298:
    v1 := D.Pool()+9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5310;
    D.Invoke(D.Target(3),1);
    Exit;
  B5310:
    D.ResultWord(211);
    PC := 5315;
    D.Invoke(D.Target(3),1);
    Exit;
  B5315:
    D.ReturnFrame();
    Exit;
  B5316:
    v1 := D.Argument();
    begin D.Step(5317); goto B5317 end;
  B5317:
    D.Trap('TRAP 69');
    Exit;
  B5320:
    D.ReturnFrame();
    Exit;
  B5321:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=3));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(5406); goto B5406 end else begin D.Step(5334); goto B5334 end;
  B5334:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5337:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 5347;
    D.Invoke(D.Target(3),1);
    Exit;
  B5347:
    D.ResultWord(200);
    PC := 5352;
    D.Invoke(D.Target(3),1);
    Exit;
  B5352:
    D.ReturnFrame();
    Exit;
  B5353:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5365;
    D.Invoke(D.Target(3),1);
    Exit;
  B5365:
    D.ResultWord(200);
    PC := 5370;
    D.Invoke(D.Target(3),1);
    Exit;
  B5370:
    D.ReturnFrame();
    Exit;
  B5371:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5383;
    D.Invoke(D.Target(3),1);
    Exit;
  B5383:
    D.ResultWord(200);
    PC := 5388;
    D.Invoke(D.Target(3),1);
    Exit;
  B5388:
    v1 := D.Pool()+9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 5400;
    D.Invoke(D.Target(3),1);
    Exit;
  B5400:
    D.ResultWord(218);
    PC := 5405;
    D.Invoke(D.Target(3),1);
    Exit;
  B5405:
    D.ReturnFrame();
    Exit;
  B5406:
    v1 := D.Argument();
    begin D.Step(5407); goto B5407 end;
  B5407:
    D.Trap('TRAP 69');
    Exit;
  B5410:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B5411;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      5411: goto B5411;
    else D.Trap('invalid continuation') end;
  B5411:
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
  label B5488, B5504, B5507, B5508, B5514, B5519, B5524, B5548, B5570, B5578, B5590, B5598, B5610, B5630, B5642, B5647, B5649, B5669, B5681, B5686, B5688, B5700, B5708, B5720, B5728, B5748, B5760, B5765, B5768;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5488: goto B5488;
      5504: goto B5504;
      5507: goto B5507;
      5508: goto B5508;
      5514: goto B5514;
      5519: goto B5519;
      5524: goto B5524;
      5548: goto B5548;
      5570: goto B5570;
      5578: goto B5578;
      5590: goto B5590;
      5598: goto B5598;
      5610: goto B5610;
      5630: goto B5630;
      5642: goto B5642;
      5647: goto B5647;
      5649: goto B5649;
      5669: goto B5669;
      5681: goto B5681;
      5686: goto B5686;
      5688: goto B5688;
      5700: goto B5700;
      5708: goto B5708;
      5720: goto B5720;
      5728: goto B5728;
      5748: goto B5748;
      5760: goto B5760;
      5765: goto B5765;
      5768: goto B5768;
    else D.Trap('invalid continuation') end;
  B5488:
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
    if v9=0 then begin D.Step(5508); goto B5508 end else begin D.Step(5504); goto B5504 end;
  B5504:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5507;
    D.Enter(42,D.Frame^);
    Exit;
  B5507:
    D.ReturnFrame();
    Exit;
  B5508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5524); goto B5524 end else begin D.Step(5514); goto B5514 end;
  B5514:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5519;
    D.Invoke(D.Target(7),2);
    Exit;
  B5519:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5524;
    D.Invoke(D.Target(6),4);
    Exit;
  B5524:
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
    if v11=0 then begin D.Step(5688); goto B5688 end else begin D.Step(5548); goto B5548 end;
  B5548:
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
    if v10=0 then begin D.Step(5578); goto B5578 end else begin D.Step(5570); goto B5570 end;
  B5570:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    begin D.Step(5765); goto B5765 end;
  B5578:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(5598); goto B5598 end else begin D.Step(5590); goto B5590 end;
  B5590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    begin D.Step(5765); goto B5765 end;
  B5598:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5649); goto B5649 end else begin D.Step(5610); goto B5610 end;
  B5610:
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
    PC := 5630;
    D.Invoke(D.Target(3),1);
    Exit;
  B5630:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(5765); goto B5765 end else begin D.Step(5642); goto B5642 end;
  B5642:
    D.ResultWord(91);
    PC := 5647;
    D.Invoke(D.Target(3),1);
    Exit;
  B5647:
    begin D.Step(5765); goto B5765 end;
  B5649:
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
    PC := 5669;
    D.Invoke(D.Target(3),1);
    Exit;
  B5669:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(5765); goto B5765 end else begin D.Step(5681); goto B5681 end;
  B5681:
    D.ResultWord(90);
    PC := 5686;
    D.Invoke(D.Target(3),1);
    Exit;
  B5686:
    begin D.Step(5765); goto B5765 end;
  B5688:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5708); goto B5708 end else begin D.Step(5700); goto B5700 end;
  B5700:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    begin D.Step(5765); goto B5765 end;
  B5708:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(5728); goto B5728 end else begin D.Step(5720); goto B5720 end;
  B5720:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    begin D.Step(5765); goto B5765 end;
  B5728:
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
    PC := 5748;
    D.Invoke(D.Target(3),1);
    Exit;
  B5748:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(5765); goto B5765 end else begin D.Step(5760); goto B5760 end;
  B5760:
    D.ResultWord(90);
    PC := 5765;
    D.Invoke(D.Target(3),1);
    Exit;
  B5765:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5768;
    D.Enter(5,D.Frame^);
    Exit;
  B5768:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B5769, B5785, B5786, B5789, B5790, B5796, B5801, B5806, B5812, B5815, B5817, B5847, B5855, B5861, B5867, B5869, B5872;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5769: goto B5769;
      5785: goto B5785;
      5786: goto B5786;
      5789: goto B5789;
      5790: goto B5790;
      5796: goto B5796;
      5801: goto B5801;
      5806: goto B5806;
      5812: goto B5812;
      5815: goto B5815;
      5817: goto B5817;
      5847: goto B5847;
      5855: goto B5855;
      5861: goto B5861;
      5867: goto B5867;
      5869: goto B5869;
      5872: goto B5872;
    else D.Trap('invalid continuation') end;
  B5769:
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
    if v9=0 then begin D.Step(5790); goto B5790 end else begin D.Step(5785); goto B5785 end;
  B5785:
    PC := 5786;
    D.Enter(10,D.Frame^);
    Exit;
  B5786:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5789;
    D.Enter(42,D.Frame^);
    Exit;
  B5789:
    D.ReturnFrame();
    Exit;
  B5790:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5806); goto B5806 end else begin D.Step(5796); goto B5796 end;
  B5796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5801;
    D.Invoke(D.Target(7),2);
    Exit;
  B5801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5806;
    D.Invoke(D.Target(6),4);
    Exit;
  B5806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(5815); goto B5815 end else begin D.Step(5812); goto B5812 end;
  B5812:
    D.Trap('TRAP 72');
    Exit;
  B5815:
    D.ResultWord(1);
    PC := 5817;
    D.Enter(1,D.Frame^);
    Exit;
  B5817:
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
    if v13=0 then begin D.Step(5855); goto B5855 end else begin D.Step(5847); goto B5847 end;
  B5847:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    begin D.Step(5861); goto B5861 end;
  B5855:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    begin D.Step(5861); goto B5861 end;
  B5861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5869); goto B5869 end else begin D.Step(5867); goto B5867 end;
  B5867:
    PC := 5869;
    D.Enter(43,D.Frame^);
    Exit;
  B5869:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5872;
    D.Enter(5,D.Frame^);
    Exit;
  B5872:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B5873, B5882, B5894, B5897, B5899, B5925, B5933, B5941, B5947, B5950, B5964, B5967;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5873: goto B5873;
      5882: goto B5882;
      5894: goto B5894;
      5897: goto B5897;
      5899: goto B5899;
      5925: goto B5925;
      5933: goto B5933;
      5941: goto B5941;
      5947: goto B5947;
      5950: goto B5950;
      5964: goto B5964;
      5967: goto B5967;
    else D.Trap('invalid continuation') end;
  B5873:
    D.SaveValues();
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5941); goto B5941 end else begin D.Step(5882); goto B5882 end;
  B5882:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(5897); goto B5897 end else begin D.Step(5894); goto B5894 end;
  B5894:
    D.Trap('TRAP 72');
    Exit;
  B5897:
    D.ResultWord(1);
    PC := 5899;
    D.Enter(1,D.Frame^);
    Exit;
  B5899:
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
    if v12=0 then begin D.Step(5933); goto B5933 end else begin D.Step(5925); goto B5925 end;
  B5925:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+3)] := 2;
    begin D.Step(5964); goto B5964 end;
  B5933:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+3)] := 3;
    begin D.Step(5964); goto B5964 end;
  B5941:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(5950); goto B5950 end else begin D.Step(5947); goto B5947 end;
  B5947:
    D.Trap('TRAP 72');
    Exit;
  B5950:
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
    begin D.Step(5964); goto B5964 end;
  B5964:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5967;
    D.Enter(5,D.Frame^);
    Exit;
  B5967:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B5968, B5977, B5978, B5980, B5986, B5987, B5990;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5968: goto B5968;
      5977: goto B5977;
      5978: goto B5978;
      5980: goto B5980;
      5986: goto B5986;
      5987: goto B5987;
      5990: goto B5990;
    else D.Trap('invalid continuation') end;
  B5968:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5978); goto B5978 end else begin D.Step(5977); goto B5977 end;
  B5977:
    D.ReturnFrame();
    Exit;
  B5978:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5980;
    D.Enter(2,D.Frame^);
    Exit;
  B5980:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5987); goto B5987 end else begin D.Step(5986); goto B5986 end;
  B5986:
    PC := 5987;
    D.Enter(10,D.Frame^);
    Exit;
  B5987:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 5990;
    D.Enter(6,D.Frame^);
    Exit;
  B5990:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B5991, B5995;
  var v1, v2: LongInt;
  begin
    case PC of
      5991: goto B5991;
      5995: goto B5995;
    else D.Trap('invalid continuation') end;
  B5991:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 5995;
    D.Enter(7,D.Frame^);
    Exit;
  B5995:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B5999, B6013, B6019, B6023, B6025, B6041, B6042, B6046, B6049;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5999: goto B5999;
      6013: goto B6013;
      6019: goto B6019;
      6023: goto B6023;
      6025: goto B6025;
      6041: goto B6041;
      6042: goto B6042;
      6046: goto B6046;
      6049: goto B6049;
    else D.Trap('invalid continuation') end;
  B5999:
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
    if v7<>0 then begin D.ResultWord(1); begin D.Step(6023); goto B6023 end end else begin D.Step(6013); goto B6013 end;
  B6013:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 8);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6023); goto B6023 end end else begin D.Step(6019); goto B6019 end;
  B6019:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    D.ResultWord(v3);
    begin D.Step(6023); goto B6023 end;
  B6023:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6042); goto B6042 end else begin D.Step(6025); goto B6025 end;
  B6025:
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
    PC := 6041;
    D.Enter(5,D.Frame^);
    Exit;
  B6041:
    D.ReturnFrame();
    Exit;
  B6042:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6046;
    D.Enter(18,D.Frame^);
    Exit;
  B6046:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6049;
    D.Enter(19,D.Frame^);
    Exit;
  B6049:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B6050, B6054;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      6050: goto B6050;
      6054: goto B6054;
    else D.Trap('invalid continuation') end;
  B6050:
    D.Reserve(2);
    D.ResultWord(2);
    PC := 6054;
    D.Enter(1,D.Frame^);
    Exit;
  B6054:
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
  label B6129, B6141, B6153, B6168, B6171, B6176, B6181, B6183, B6188, B6193, B6195, B6199, B6204, B6206, B6207, B6210, B6212, B6227, B6230, B6235, B6240, B6242, B6247, B6252, B6254, B6258, B6263, B6265, B6266, B6269, B6277, B6280;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6129: goto B6129;
      6141: goto B6141;
      6153: goto B6153;
      6168: goto B6168;
      6171: goto B6171;
      6176: goto B6176;
      6181: goto B6181;
      6183: goto B6183;
      6188: goto B6188;
      6193: goto B6193;
      6195: goto B6195;
      6199: goto B6199;
      6204: goto B6204;
      6206: goto B6206;
      6207: goto B6207;
      6210: goto B6210;
      6212: goto B6212;
      6227: goto B6227;
      6230: goto B6230;
      6235: goto B6235;
      6240: goto B6240;
      6242: goto B6242;
      6247: goto B6247;
      6252: goto B6252;
      6254: goto B6254;
      6258: goto B6258;
      6263: goto B6263;
      6265: goto B6265;
      6266: goto B6266;
      6269: goto B6269;
      6277: goto B6277;
      6280: goto B6280;
    else D.Trap('invalid continuation') end;
  B6129:
    D.Reserve(2);
    v1 := D.Pool()+96;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+100;
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(1);
    PC := 6141;
    D.Enter(1,D.Frame^);
    Exit;
  B6141:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6212); goto B6212 end else begin D.Step(6153); goto B6153 end;
  B6153:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(6206); goto B6206 end else begin D.Step(6168); goto B6168 end;
  B6168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6171:
    D.ResultWord(34);
    PC := 6176;
    D.Invoke(D.Target(3),1);
    Exit;
  B6176:
    D.ResultWord(192);
    PC := 6181;
    D.Invoke(D.Target(3),1);
    Exit;
  B6181:
    begin D.Step(6269); goto B6269 end;
  B6183:
    D.ResultWord(35);
    PC := 6188;
    D.Invoke(D.Target(3),1);
    Exit;
  B6188:
    D.ResultWord(192);
    PC := 6193;
    D.Invoke(D.Target(3),1);
    Exit;
  B6193:
    begin D.Step(6269); goto B6269 end;
  B6195:
    D.ResultWord(11);
    PC := 6199;
    D.Invoke(D.Target(3),1);
    Exit;
  B6199:
    D.ResultWord(194);
    PC := 6204;
    D.Invoke(D.Target(3),1);
    Exit;
  B6204:
    begin D.Step(6269); goto B6269 end;
  B6206:
    v1 := D.Argument();
    begin D.Step(6207); goto B6207 end;
  B6207:
    D.Trap('TRAP 69');
    Exit;
  B6210:
    begin D.Step(6269); goto B6269 end;
  B6212:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(6265); goto B6265 end else begin D.Step(6227); goto B6227 end;
  B6227:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6230:
    D.ResultWord(34);
    PC := 6235;
    D.Invoke(D.Target(3),1);
    Exit;
  B6235:
    D.ResultWord(201);
    PC := 6240;
    D.Invoke(D.Target(3),1);
    Exit;
  B6240:
    begin D.Step(6269); goto B6269 end;
  B6242:
    D.ResultWord(35);
    PC := 6247;
    D.Invoke(D.Target(3),1);
    Exit;
  B6247:
    D.ResultWord(201);
    PC := 6252;
    D.Invoke(D.Target(3),1);
    Exit;
  B6252:
    begin D.Step(6269); goto B6269 end;
  B6254:
    D.ResultWord(11);
    PC := 6258;
    D.Invoke(D.Target(3),1);
    Exit;
  B6258:
    D.ResultWord(203);
    PC := 6263;
    D.Invoke(D.Target(3),1);
    Exit;
  B6263:
    begin D.Step(6269); goto B6269 end;
  B6265:
    v1 := D.Argument();
    begin D.Step(6266); goto B6266 end;
  B6266:
    D.Trap('TRAP 69');
    Exit;
  B6269:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(6280); goto B6280 end else begin D.Step(6277); goto B6277 end;
  B6277:
    D.Trap('TRAP 72');
    Exit;
  B6280:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B6281, B6288, B6289, B6291, B6297, B6305, B6311, B6329, B6335, B6339, B6342, B6348, B6353, B6355, B6360, B6367, B6371, B6373, B6378, B6385, B6389, B6395, B6400, B6404, B6409, B6416, B6422, B6424, B6429, B6433, B6438, B6445, B6449, B6454, B6463, B6469, B6473, B6474, B6481, B6487, B6492, B6499, B6503, B6504, B6509, B6516, B6520;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6281: goto B6281;
      6288: goto B6288;
      6289: goto B6289;
      6291: goto B6291;
      6297: goto B6297;
      6305: goto B6305;
      6311: goto B6311;
      6329: goto B6329;
      6335: goto B6335;
      6339: goto B6339;
      6342: goto B6342;
      6348: goto B6348;
      6353: goto B6353;
      6355: goto B6355;
      6360: goto B6360;
      6367: goto B6367;
      6371: goto B6371;
      6373: goto B6373;
      6378: goto B6378;
      6385: goto B6385;
      6389: goto B6389;
      6395: goto B6395;
      6400: goto B6400;
      6404: goto B6404;
      6409: goto B6409;
      6416: goto B6416;
      6422: goto B6422;
      6424: goto B6424;
      6429: goto B6429;
      6433: goto B6433;
      6438: goto B6438;
      6445: goto B6445;
      6449: goto B6449;
      6454: goto B6454;
      6463: goto B6463;
      6469: goto B6469;
      6473: goto B6473;
      6474: goto B6474;
      6481: goto B6481;
      6487: goto B6487;
      6492: goto B6492;
      6499: goto B6499;
      6503: goto B6503;
      6504: goto B6504;
      6509: goto B6509;
      6516: goto B6516;
      6520: goto B6520;
    else D.Trap('invalid continuation') end;
  B6281:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6289); goto B6289 end else begin D.Step(6288); goto B6288 end;
  B6288:
    D.ReturnFrame();
    Exit;
  B6289:
    D.ResultWord(1);
    PC := 6291;
    D.Enter(1,D.Frame^);
    Exit;
  B6291:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6305); goto B6305 end else begin D.Step(6297); goto B6297 end;
  B6297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,15 and 31);
    v3 := LongInt(Cardinal(v2) shl (11 and 31));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6311); goto B6311 end;
  B6305:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,15 and 31);
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6311); goto B6311 end;
  B6311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (32767);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.Step(6335); goto B6335 end else begin D.Step(6329); goto B6329 end;
  B6329:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(6339); goto B6339 end;
  B6335:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(6339); goto B6339 end;
  B6339:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6469); goto B6469 end else begin D.Step(6342); goto B6342 end;
  B6342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6353); goto B6353 end end else begin D.Step(6348); goto B6348 end;
  B6348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(6353); goto B6353 end;
  B6353:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6373); goto B6373 end else begin D.Step(6355); goto B6355 end;
  B6355:
    D.ResultWord(131);
    PC := 6360;
    D.Invoke(D.Target(3),1);
    Exit;
  B6360:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 6367;
    D.Invoke(D.Target(3),1);
    Exit;
  B6367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6371;
    D.Invoke(D.Target(3),1);
    Exit;
  B6371:
    begin D.Step(6389); goto B6389 end;
  B6373:
    D.ResultWord(129);
    PC := 6378;
    D.Invoke(D.Target(3),1);
    Exit;
  B6378:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 6385;
    D.Invoke(D.Target(3),1);
    Exit;
  B6385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6389;
    D.Invoke(D.Target(3),2);
    Exit;
  B6389:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6424); goto B6424 end else begin D.Step(6395); goto B6395 end;
  B6395:
    D.ResultWord(121);
    PC := 6400;
    D.Invoke(D.Target(3),1);
    Exit;
  B6400:
    D.ResultWord(8);
    PC := 6404;
    D.Invoke(D.Target(3),1);
    Exit;
  B6404:
    D.ResultWord(129);
    PC := 6409;
    D.Invoke(D.Target(3),1);
    Exit;
  B6409:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 6416;
    D.Invoke(D.Target(3),1);
    Exit;
  B6416:
    D.ResultWord(2048);
    PC := 6422;
    D.Invoke(D.Target(3),2);
    Exit;
  B6422:
    begin D.Step(6449); goto B6449 end;
  B6424:
    D.ResultWord(121);
    PC := 6429;
    D.Invoke(D.Target(3),1);
    Exit;
  B6429:
    D.ResultWord(7);
    PC := 6433;
    D.Invoke(D.Target(3),1);
    Exit;
  B6433:
    D.ResultWord(131);
    PC := 6438;
    D.Invoke(D.Target(3),1);
    Exit;
  B6438:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 6445;
    D.Invoke(D.Target(3),1);
    Exit;
  B6445:
    D.ResultWord(8);
    PC := 6449;
    D.Invoke(D.Target(3),1);
    Exit;
  B6449:
    D.ResultWord(129);
    PC := 6454;
    D.Invoke(D.Target(3),1);
    Exit;
  B6454:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 6463;
    D.Invoke(D.Target(3),1);
    Exit;
  B6463:
    D.ResultWord(32767);
    PC := 6469;
    D.Invoke(D.Target(3),2);
    Exit;
  B6469:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6474); goto B6474 end else begin D.Step(6473); goto B6473 end;
  B6473:
    D.ReturnFrame();
    Exit;
  B6474:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(6504); goto B6504 end else begin D.Step(6481); goto B6481 end;
  B6481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(6504); goto B6504 end else begin D.Step(6487); goto B6487 end;
  B6487:
    D.ResultWord(131);
    PC := 6492;
    D.Invoke(D.Target(3),1);
    Exit;
  B6492:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 6499;
    D.Invoke(D.Target(3),1);
    Exit;
  B6499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6503;
    D.Invoke(D.Target(3),1);
    Exit;
  B6503:
    D.ReturnFrame();
    Exit;
  B6504:
    D.ResultWord(129);
    PC := 6509;
    D.Invoke(D.Target(3),1);
    Exit;
  B6509:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 6516;
    D.Invoke(D.Target(3),1);
    Exit;
  B6516:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6520;
    D.Invoke(D.Target(3),2);
    Exit;
  B6520:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B6521, B6528, B6529, B6531, B6537, B6545, B6551, B6569, B6575, B6579, B6582, B6588, B6593, B6595, B6600, B6609, B6613, B6615, B6620, B6629, B6633, B6639, B6644, B6648, B6653, B6662, B6668, B6670, B6675, B6679, B6684, B6693, B6697, B6702, B6711, B6717, B6721, B6722, B6729, B6735, B6740, B6749, B6753, B6754, B6759, B6768, B6772;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6521: goto B6521;
      6528: goto B6528;
      6529: goto B6529;
      6531: goto B6531;
      6537: goto B6537;
      6545: goto B6545;
      6551: goto B6551;
      6569: goto B6569;
      6575: goto B6575;
      6579: goto B6579;
      6582: goto B6582;
      6588: goto B6588;
      6593: goto B6593;
      6595: goto B6595;
      6600: goto B6600;
      6609: goto B6609;
      6613: goto B6613;
      6615: goto B6615;
      6620: goto B6620;
      6629: goto B6629;
      6633: goto B6633;
      6639: goto B6639;
      6644: goto B6644;
      6648: goto B6648;
      6653: goto B6653;
      6662: goto B6662;
      6668: goto B6668;
      6670: goto B6670;
      6675: goto B6675;
      6679: goto B6679;
      6684: goto B6684;
      6693: goto B6693;
      6697: goto B6697;
      6702: goto B6702;
      6711: goto B6711;
      6717: goto B6717;
      6721: goto B6721;
      6722: goto B6722;
      6729: goto B6729;
      6735: goto B6735;
      6740: goto B6740;
      6749: goto B6749;
      6753: goto B6753;
      6754: goto B6754;
      6759: goto B6759;
      6768: goto B6768;
      6772: goto B6772;
    else D.Trap('invalid continuation') end;
  B6521:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6529); goto B6529 end else begin D.Step(6528); goto B6528 end;
  B6528:
    D.ReturnFrame();
    Exit;
  B6529:
    D.ResultWord(1);
    PC := 6531;
    D.Enter(1,D.Frame^);
    Exit;
  B6531:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6545); goto B6545 end else begin D.Step(6537); goto B6537 end;
  B6537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,15 and 31);
    v3 := LongInt(Cardinal(v2) shl (11 and 31));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6551); goto B6551 end;
  B6545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,15 and 31);
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6551); goto B6551 end;
  B6551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (32767);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.Step(6575); goto B6575 end else begin D.Step(6569); goto B6569 end;
  B6569:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(6579); goto B6579 end;
  B6575:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(6579); goto B6579 end;
  B6579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6717); goto B6717 end else begin D.Step(6582); goto B6582 end;
  B6582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6593); goto B6593 end end else begin D.Step(6588); goto B6588 end;
  B6588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(6593); goto B6593 end;
  B6593:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6615); goto B6615 end else begin D.Step(6595); goto B6595 end;
  B6595:
    D.ResultWord(131);
    PC := 6600;
    D.Invoke(D.Target(3),1);
    Exit;
  B6600:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 6609;
    D.Invoke(D.Target(3),1);
    Exit;
  B6609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6613;
    D.Invoke(D.Target(3),1);
    Exit;
  B6613:
    begin D.Step(6633); goto B6633 end;
  B6615:
    D.ResultWord(129);
    PC := 6620;
    D.Invoke(D.Target(3),1);
    Exit;
  B6620:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 6629;
    D.Invoke(D.Target(3),1);
    Exit;
  B6629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6633;
    D.Invoke(D.Target(3),2);
    Exit;
  B6633:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6670); goto B6670 end else begin D.Step(6639); goto B6639 end;
  B6639:
    D.ResultWord(121);
    PC := 6644;
    D.Invoke(D.Target(3),1);
    Exit;
  B6644:
    D.ResultWord(8);
    PC := 6648;
    D.Invoke(D.Target(3),1);
    Exit;
  B6648:
    D.ResultWord(129);
    PC := 6653;
    D.Invoke(D.Target(3),1);
    Exit;
  B6653:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 6662;
    D.Invoke(D.Target(3),1);
    Exit;
  B6662:
    D.ResultWord(2048);
    PC := 6668;
    D.Invoke(D.Target(3),2);
    Exit;
  B6668:
    begin D.Step(6697); goto B6697 end;
  B6670:
    D.ResultWord(121);
    PC := 6675;
    D.Invoke(D.Target(3),1);
    Exit;
  B6675:
    D.ResultWord(7);
    PC := 6679;
    D.Invoke(D.Target(3),1);
    Exit;
  B6679:
    D.ResultWord(131);
    PC := 6684;
    D.Invoke(D.Target(3),1);
    Exit;
  B6684:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 6693;
    D.Invoke(D.Target(3),1);
    Exit;
  B6693:
    D.ResultWord(8);
    PC := 6697;
    D.Invoke(D.Target(3),1);
    Exit;
  B6697:
    D.ResultWord(129);
    PC := 6702;
    D.Invoke(D.Target(3),1);
    Exit;
  B6702:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 6711;
    D.Invoke(D.Target(3),1);
    Exit;
  B6711:
    D.ResultWord(32767);
    PC := 6717;
    D.Invoke(D.Target(3),2);
    Exit;
  B6717:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6722); goto B6722 end else begin D.Step(6721); goto B6721 end;
  B6721:
    D.ReturnFrame();
    Exit;
  B6722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(6754); goto B6754 end else begin D.Step(6729); goto B6729 end;
  B6729:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(6754); goto B6754 end else begin D.Step(6735); goto B6735 end;
  B6735:
    D.ResultWord(131);
    PC := 6740;
    D.Invoke(D.Target(3),1);
    Exit;
  B6740:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 6749;
    D.Invoke(D.Target(3),1);
    Exit;
  B6749:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6753;
    D.Invoke(D.Target(3),1);
    Exit;
  B6753:
    D.ReturnFrame();
    Exit;
  B6754:
    D.ResultWord(129);
    PC := 6759;
    D.Invoke(D.Target(3),1);
    Exit;
  B6759:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+40);
    D.ResultWord(v3);
    PC := 6768;
    D.Invoke(D.Target(3),1);
    Exit;
  B6768:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6772;
    D.Invoke(D.Target(3),2);
    Exit;
  B6772:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B6773, B6789, B6793, B6794, B6796, B6808, B6814, B6818, B6843, B6846, B6852, B6861, B6868, B6881, B6882, B6888, B6897, B6904, B6916, B6921, B6930, B6932, B6937, B6946, B6951, B6956, B6965, B6967, B6985, B6992, B6997, B7005, B7009, B7011, B7015, B7020, B7025, B7033, B7041, B7048, B7052, B7054, B7059, B7066, B7070, B7071, B7075, B7080, B7087, B7091, B7092, B7101, B7106, B7112, B7117, B7123, B7128, B7146, B7151, B7160, B7165, B7172, B7178, B7187, B7191, B7192, B7201, B7205, B7206, B7222, B7225, B7240, B7243, B7248, B7253, B7257, B7281, B7286, B7291, B7296, B7300, B7309, B7314, B7323, B7328, B7335, B7341, B7350, B7354, B7355, B7364, B7368, B7369, B7374, B7380, B7388;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6773: goto B6773;
      6789: goto B6789;
      6793: goto B6793;
      6794: goto B6794;
      6796: goto B6796;
      6808: goto B6808;
      6814: goto B6814;
      6818: goto B6818;
      6843: goto B6843;
      6846: goto B6846;
      6852: goto B6852;
      6861: goto B6861;
      6868: goto B6868;
      6881: goto B6881;
      6882: goto B6882;
      6888: goto B6888;
      6897: goto B6897;
      6904: goto B6904;
      6916: goto B6916;
      6921: goto B6921;
      6930: goto B6930;
      6932: goto B6932;
      6937: goto B6937;
      6946: goto B6946;
      6951: goto B6951;
      6956: goto B6956;
      6965: goto B6965;
      6967: goto B6967;
      6985: goto B6985;
      6992: goto B6992;
      6997: goto B6997;
      7005: goto B7005;
      7009: goto B7009;
      7011: goto B7011;
      7015: goto B7015;
      7020: goto B7020;
      7025: goto B7025;
      7033: goto B7033;
      7041: goto B7041;
      7048: goto B7048;
      7052: goto B7052;
      7054: goto B7054;
      7059: goto B7059;
      7066: goto B7066;
      7070: goto B7070;
      7071: goto B7071;
      7075: goto B7075;
      7080: goto B7080;
      7087: goto B7087;
      7091: goto B7091;
      7092: goto B7092;
      7101: goto B7101;
      7106: goto B7106;
      7112: goto B7112;
      7117: goto B7117;
      7123: goto B7123;
      7128: goto B7128;
      7146: goto B7146;
      7151: goto B7151;
      7160: goto B7160;
      7165: goto B7165;
      7172: goto B7172;
      7178: goto B7178;
      7187: goto B7187;
      7191: goto B7191;
      7192: goto B7192;
      7201: goto B7201;
      7205: goto B7205;
      7206: goto B7206;
      7222: goto B7222;
      7225: goto B7225;
      7240: goto B7240;
      7243: goto B7243;
      7248: goto B7248;
      7253: goto B7253;
      7257: goto B7257;
      7281: goto B7281;
      7286: goto B7286;
      7291: goto B7291;
      7296: goto B7296;
      7300: goto B7300;
      7309: goto B7309;
      7314: goto B7314;
      7323: goto B7323;
      7328: goto B7328;
      7335: goto B7335;
      7341: goto B7341;
      7350: goto B7350;
      7354: goto B7354;
      7355: goto B7355;
      7364: goto B7364;
      7368: goto B7368;
      7369: goto B7369;
      7374: goto B7374;
      7380: goto B7380;
      7388: goto B7388;
    else D.Trap('invalid continuation') end;
  B6773:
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
    if v6=0 then begin D.Step(6794); goto B6794 end else begin D.Step(6789); goto B6789 end;
  B6789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 6793;
    D.Enter(44,D.Frame^);
    Exit;
  B6793:
    D.ReturnFrame();
    Exit;
  B6794:
    D.ResultWord(4);
    PC := 6796;
    D.Enter(2,D.Frame^);
    Exit;
  B6796:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6814); goto B6814 end else begin D.Step(6808); goto B6808 end;
  B6808:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(6818); goto B6818 end;
  B6814:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(6818); goto B6818 end;
  B6818:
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
    if v11=0 then begin PC := 7750; Exit end else begin D.Step(6843); goto B6843 end;
  B6843:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6846:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6861); goto B6861 end else begin D.Step(6852); goto B6852 end;
  B6852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(6868); goto B6868 end;
  B6861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(6868); goto B6868 end;
  B6868:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (16 and 31));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := v4 and (32767);
    v6 := LongInt(Int64(v2) + (v5));
    D.ResultWord(v6);
    PC := 6881;
    D.Enter(32,D.Frame^);
    Exit;
  B6881:
    D.ReturnFrame();
    Exit;
  B6882:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6897); goto B6897 end else begin D.Step(6888); goto B6888 end;
  B6888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (11 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(6904); goto B6904 end;
  B6897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,15 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(6904); goto B6904 end;
  B6904:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6932); goto B6932 end else begin D.Step(6916); goto B6916 end;
  B6916:
    D.ResultWord(184);
    PC := 6921;
    D.Invoke(D.Target(3),1);
    Exit;
  B6921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (32767);
    D.ResultWord(v3);
    PC := 6930;
    D.Invoke(D.Target(3),2);
    Exit;
  B6930:
    begin D.Step(6946); goto B6946 end;
  B6932:
    D.ResultWord(185);
    PC := 6937;
    D.Invoke(D.Target(3),1);
    Exit;
  B6937:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (32767);
    D.ResultWord(v3);
    PC := 6946;
    D.Invoke(D.Target(3),2);
    Exit;
  B6946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6967); goto B6967 end else begin D.Step(6951); goto B6951 end;
  B6951:
    D.ResultWord(140);
    PC := 6956;
    D.Invoke(D.Target(3),1);
    Exit;
  B6956:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 6965;
    D.Invoke(D.Target(3),1);
    Exit;
  B6965:
    begin D.Step(7041); goto B7041 end;
  B6967:
    v1 := D.ExternalWord(D.Target(4),13);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.ExternalWord(D.Target(4),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*3);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(7011); goto B7011 end else begin D.Step(6985); goto B6985 end;
  B6985:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 65534);
    if v2=0 then begin D.Step(7011); goto B7011 end else begin D.Step(6992); goto B6992 end;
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
    D.ResultWord(v1);
    PC := 7009;
    D.Invoke(D.Target(3),2);
    Exit;
  B7009:
    begin D.Step(7041); goto B7041 end;
  B7011:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 7015;
    D.Enter(38,D.Frame^);
    Exit;
  B7015:
    D.ResultWord(38);
    PC := 7020;
    D.Invoke(D.Target(3),1);
    Exit;
  B7020:
    D.ResultWord(139);
    PC := 7025;
    D.Invoke(D.Target(3),1);
    Exit;
  B7025:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 7033;
    D.Invoke(D.Target(3),1);
    Exit;
  B7033:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (32767);
    D.ResultWord(v2);
    PC := 7041;
    D.Invoke(D.Target(3),2);
    Exit;
  B7041:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7052); goto B7052 end end else begin D.Step(7048); goto B7048 end;
  B7048:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 127);
    D.ResultWord(v2);
    begin D.Step(7052); goto B7052 end;
  B7052:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7071); goto B7071 end else begin D.Step(7054); goto B7054 end;
  B7054:
    D.ResultWord(129);
    PC := 7059;
    D.Invoke(D.Target(3),1);
    Exit;
  B7059:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 7066;
    D.Invoke(D.Target(3),1);
    Exit;
  B7066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7070;
    D.Invoke(D.Target(3),2);
    Exit;
  B7070:
    D.ReturnFrame();
    Exit;
  B7071:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin PC := 7772; Exit end else begin D.Step(7075); goto B7075 end;
  B7075:
    D.ResultWord(131);
    PC := 7080;
    D.Invoke(D.Target(3),1);
    Exit;
  B7080:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 7087;
    D.Invoke(D.Target(3),1);
    Exit;
  B7087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7091;
    D.Invoke(D.Target(3),1);
    Exit;
  B7091:
    D.ReturnFrame();
    Exit;
  B7092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 12);
    if v5=0 then begin D.Step(7106); goto B7106 end else begin D.Step(7101); goto B7101 end;
  B7101:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7106;
    D.Enter(9,D.Frame^);
    Exit;
  B7106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(7117); goto B7117 end else begin D.Step(7112); goto B7112 end;
  B7112:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7117;
    D.Enter(9,D.Frame^);
    Exit;
  B7117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 14);
    if v3=0 then begin D.Step(7128); goto B7128 end else begin D.Step(7123); goto B7123 end;
  B7123:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7128;
    D.Enter(9,D.Frame^);
    Exit;
  B7128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(4),11);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(4),12);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v5) shl (3 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v2 = v9);
    if v10=0 then begin D.Step(7206); goto B7206 end else begin D.Step(7146); goto B7146 end;
  B7146:
    D.ResultWord(140);
    PC := 7151;
    D.Invoke(D.Target(3),1);
    Exit;
  B7151:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 7160;
    D.Invoke(D.Target(3),1);
    Exit;
  B7160:
    D.ResultWord(141);
    PC := 7165;
    D.Invoke(D.Target(3),1);
    Exit;
  B7165:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(7192); goto B7192 end else begin D.Step(7172); goto B7172 end;
  B7172:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(7192); goto B7192 end else begin D.Step(7178); goto B7178 end;
  B7178:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(70) + (v2));
    D.ResultWord(v3);
    PC := 7187;
    D.Invoke(D.Target(3),1);
    Exit;
  B7187:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7191;
    D.Invoke(D.Target(3),1);
    Exit;
  B7191:
    D.ReturnFrame();
    Exit;
  B7192:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(134) + (v2));
    D.ResultWord(v3);
    PC := 7201;
    D.Invoke(D.Target(3),1);
    Exit;
  B7201:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7205;
    D.Invoke(D.Target(3),2);
    Exit;
  B7205:
    D.ReturnFrame();
    Exit;
  B7206:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(7225); goto B7225 end else begin D.Step(7222); goto B7222 end;
  B7222:
    D.Trap('TRAP 72');
    Exit;
  B7225:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=0 then begin D.Step(7243); goto B7243 end else begin D.Step(7240); goto B7240 end;
  B7240:
    D.Trap('TRAP 72');
    Exit;
  B7243:
    D.ResultWord(139);
    PC := 7248;
    D.Invoke(D.Target(3),1);
    Exit;
  B7248:
    D.ResultWord(118);
    PC := 7253;
    D.Invoke(D.Target(3),1);
    Exit;
  B7253:
    D.ResultWord(4);
    PC := 7257;
    D.Invoke(D.Target(3),1);
    Exit;
  B7257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.ExternalWord(D.Target(4),11);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(4),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (3 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := Ord(v3 <= v10);
    if v11=0 then begin D.Step(7309); goto B7309 end else begin D.Step(7281); goto B7281 end;
  B7281:
    D.ResultWord(54);
    PC := 7286;
    D.Invoke(D.Target(3),1);
    Exit;
  B7286:
    D.ResultWord(139);
    PC := 7291;
    D.Invoke(D.Target(3),1);
    Exit;
  B7291:
    D.ResultWord(116);
    PC := 7296;
    D.Invoke(D.Target(3),1);
    Exit;
  B7296:
    D.ResultWord(4);
    PC := 7300;
    D.Invoke(D.Target(3),1);
    Exit;
  B7300:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7281); goto B7281 end else begin D.Step(7309); goto B7309 end;
  B7309:
    D.ResultWord(140);
    PC := 7314;
    D.Invoke(D.Target(3),1);
    Exit;
  B7314:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 7323;
    D.Invoke(D.Target(3),1);
    Exit;
  B7323:
    D.ResultWord(141);
    PC := 7328;
    D.Invoke(D.Target(3),1);
    Exit;
  B7328:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(7355); goto B7355 end else begin D.Step(7335); goto B7335 end;
  B7335:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(7355); goto B7355 end else begin D.Step(7341); goto B7341 end;
  B7341:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(68) + (v2));
    D.ResultWord(v3);
    PC := 7350;
    D.Invoke(D.Target(3),1);
    Exit;
  B7350:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7354;
    D.Invoke(D.Target(3),1);
    Exit;
  B7354:
    D.ReturnFrame();
    Exit;
  B7355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(132) + (v2));
    D.ResultWord(v3);
    PC := 7364;
    D.Invoke(D.Target(3),1);
    Exit;
  B7364:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7368;
    D.Invoke(D.Target(3),2);
    Exit;
  B7368:
    D.ReturnFrame();
    Exit;
  B7369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3=0 then begin PC := 7412; Exit end else begin D.Step(7374); goto B7374 end;
  B7374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin PC := 7397; Exit end else begin D.Step(7380); goto B7380 end;
  B7380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 65532);
    if v3=0 then begin PC := 7397; Exit end else begin D.Step(7388); goto B7388 end;
  B7388:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 7395;
    D.Enter(33,D.Frame^);
    Exit;
  end;
  procedure Routine21_1;
  label B7395, B7397, B7404, B7410, B7412, B7430, B7437, B7443, B7451, B7456, B7460, B7464, B7471, B7473, B7478, B7483, B7487, B7494, B7500, B7502, B7506, B7511, B7517, B7525, B7530, B7534, B7538, B7545, B7547, B7552, B7557, B7561, B7568, B7574, B7578, B7579, B7585, B7588, B7597, B7602, B7620, B7630, B7632, B7648, B7651, B7666, B7669, B7674, B7679, B7683, B7707, B7712, B7717, B7722, B7726, B7735, B7745, B7749, B7750, B7765, B7772;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7395: goto B7395;
      7397: goto B7397;
      7404: goto B7404;
      7410: goto B7410;
      7412: goto B7412;
      7430: goto B7430;
      7437: goto B7437;
      7443: goto B7443;
      7451: goto B7451;
      7456: goto B7456;
      7460: goto B7460;
      7464: goto B7464;
      7471: goto B7471;
      7473: goto B7473;
      7478: goto B7478;
      7483: goto B7483;
      7487: goto B7487;
      7494: goto B7494;
      7500: goto B7500;
      7502: goto B7502;
      7506: goto B7506;
      7511: goto B7511;
      7517: goto B7517;
      7525: goto B7525;
      7530: goto B7530;
      7534: goto B7534;
      7538: goto B7538;
      7545: goto B7545;
      7547: goto B7547;
      7552: goto B7552;
      7557: goto B7557;
      7561: goto B7561;
      7568: goto B7568;
      7574: goto B7574;
      7578: goto B7578;
      7579: goto B7579;
      7585: goto B7585;
      7588: goto B7588;
      7597: goto B7597;
      7602: goto B7602;
      7620: goto B7620;
      7630: goto B7630;
      7632: goto B7632;
      7648: goto B7648;
      7651: goto B7651;
      7666: goto B7666;
      7669: goto B7669;
      7674: goto B7674;
      7679: goto B7679;
      7683: goto B7683;
      7707: goto B7707;
      7712: goto B7712;
      7717: goto B7717;
      7722: goto B7722;
      7726: goto B7726;
      7735: goto B7735;
      7745: goto B7745;
      7749: goto B7749;
      7750: goto B7750;
      7765: goto B7765;
      7772: goto B7772;
    else D.Trap('invalid continuation') end;
  B7395:
    begin D.Step(7574); goto B7574 end;
  B7397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    PC := 7404;
    D.Enter(38,D.Frame^);
    Exit;
  B7404:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 7410;
    D.Enter(33,D.Frame^);
    Exit;
  B7410:
    begin D.Step(7574); goto B7574 end;
  B7412:
    v1 := D.ExternalWord(D.Target(4),13);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.ExternalWord(D.Target(4),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*3);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(7502); goto B7502 end else begin D.Step(7430); goto B7430 end;
  B7430:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 65534);
    if v2=0 then begin D.Step(7502); goto B7502 end else begin D.Step(7437); goto B7437 end;
  B7437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7473); goto B7473 end else begin D.Step(7443); goto B7443 end;
  B7443:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 65532);
    if v3=0 then begin D.Step(7473); goto B7473 end else begin D.Step(7451); goto B7451 end;
  B7451:
    D.ResultWord(142);
    PC := 7456;
    D.Invoke(D.Target(3),1);
    Exit;
  B7456:
    D.ResultWord(6);
    PC := 7460;
    D.Invoke(D.Target(3),1);
    Exit;
  B7460:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7464;
    D.Invoke(D.Target(3),2);
    Exit;
  B7464:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 7471;
    D.Enter(33,D.Frame^);
    Exit;
  B7471:
    begin D.Step(7574); goto B7574 end;
  B7473:
    D.ResultWord(139);
    PC := 7478;
    D.Invoke(D.Target(3),1);
    Exit;
  B7478:
    D.ResultWord(54);
    PC := 7483;
    D.Invoke(D.Target(3),1);
    Exit;
  B7483:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7487;
    D.Invoke(D.Target(3),2);
    Exit;
  B7487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    PC := 7494;
    D.Enter(37,D.Frame^);
    Exit;
  B7494:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 7500;
    D.Enter(33,D.Frame^);
    Exit;
  B7500:
    begin D.Step(7574); goto B7574 end;
  B7502:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 7506;
    D.Enter(38,D.Frame^);
    Exit;
  B7506:
    D.ResultWord(38);
    PC := 7511;
    D.Invoke(D.Target(3),1);
    Exit;
  B7511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7547); goto B7547 end else begin D.Step(7517); goto B7517 end;
  B7517:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 65532);
    if v3=0 then begin D.Step(7547); goto B7547 end else begin D.Step(7525); goto B7525 end;
  B7525:
    D.ResultWord(142);
    PC := 7530;
    D.Invoke(D.Target(3),1);
    Exit;
  B7530:
    D.ResultWord(6);
    PC := 7534;
    D.Invoke(D.Target(3),1);
    Exit;
  B7534:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7538;
    D.Invoke(D.Target(3),2);
    Exit;
  B7538:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 7545;
    D.Enter(33,D.Frame^);
    Exit;
  B7545:
    begin D.Step(7574); goto B7574 end;
  B7547:
    D.ResultWord(139);
    PC := 7552;
    D.Invoke(D.Target(3),1);
    Exit;
  B7552:
    D.ResultWord(54);
    PC := 7557;
    D.Invoke(D.Target(3),1);
    Exit;
  B7557:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7561;
    D.Invoke(D.Target(3),2);
    Exit;
  B7561:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    PC := 7568;
    D.Enter(37,D.Frame^);
    Exit;
  B7568:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 7574;
    D.Enter(33,D.Frame^);
    Exit;
  B7574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 7578;
    D.Enter(44,D.Frame^);
    Exit;
  B7578:
    D.ReturnFrame();
    Exit;
  B7579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(7588); goto B7588 end else begin D.Step(7585); goto B7585 end;
  B7585:
    D.Trap('TRAP 72');
    Exit;
  B7588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 15);
    if v5=0 then begin D.Step(7602); goto B7602 end else begin D.Step(7597); goto B7597 end;
  B7597:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7602;
    D.Enter(9,D.Frame^);
    Exit;
  B7602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(4),11);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(4),12);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v5) shl (3 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v2 = v9);
    if v10=0 then begin D.Step(7632); goto B7632 end else begin D.Step(7620); goto B7620 end;
  B7620:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and (65535);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 7630;
    D.Enter(33,D.Frame^);
    Exit;
  B7630:
    begin D.Step(7745); goto B7745 end;
  B7632:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(7651); goto B7651 end else begin D.Step(7648); goto B7648 end;
  B7648:
    D.Trap('TRAP 72');
    Exit;
  B7651:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=0 then begin D.Step(7669); goto B7669 end else begin D.Step(7666); goto B7666 end;
  B7666:
    D.Trap('TRAP 72');
    Exit;
  B7669:
    D.ResultWord(139);
    PC := 7674;
    D.Invoke(D.Target(3),1);
    Exit;
  B7674:
    D.ResultWord(118);
    PC := 7679;
    D.Invoke(D.Target(3),1);
    Exit;
  B7679:
    D.ResultWord(4);
    PC := 7683;
    D.Invoke(D.Target(3),1);
    Exit;
  B7683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.ExternalWord(D.Target(4),11);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(4),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (3 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := Ord(v3 <= v10);
    if v11=0 then begin D.Step(7735); goto B7735 end else begin D.Step(7707); goto B7707 end;
  B7707:
    D.ResultWord(54);
    PC := 7712;
    D.Invoke(D.Target(3),1);
    Exit;
  B7712:
    D.ResultWord(139);
    PC := 7717;
    D.Invoke(D.Target(3),1);
    Exit;
  B7717:
    D.ResultWord(116);
    PC := 7722;
    D.Invoke(D.Target(3),1);
    Exit;
  B7722:
    D.ResultWord(4);
    PC := 7726;
    D.Invoke(D.Target(3),1);
    Exit;
  B7726:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7707); goto B7707 end else begin D.Step(7735); goto B7735 end;
  B7735:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and (65535);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 7745;
    D.Enter(33,D.Frame^);
    Exit;
  B7745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 7749;
    D.Enter(44,D.Frame^);
    Exit;
  B7749:
    D.ReturnFrame();
    Exit;
  B7750:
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
    PC := 7765;
    D.Invoke(D.Target(9),5);
    Exit;
  B7765:
    D.Release(1);
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B7772:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B7773, B7781, B7793, B7799, B7803, B7818, B7821, B7826, B7835, B7836, B7841, B7850, B7851, B7856, B7865, B7870, B7879, B7884, B7893, B7897, B7898, B7899, B7902;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7773: goto B7773;
      7781: goto B7781;
      7793: goto B7793;
      7799: goto B7799;
      7803: goto B7803;
      7818: goto B7818;
      7821: goto B7821;
      7826: goto B7826;
      7835: goto B7835;
      7836: goto B7836;
      7841: goto B7841;
      7850: goto B7850;
      7851: goto B7851;
      7856: goto B7856;
      7865: goto B7865;
      7870: goto B7870;
      7879: goto B7879;
      7884: goto B7884;
      7893: goto B7893;
      7897: goto B7897;
      7898: goto B7898;
      7899: goto B7899;
      7902: goto B7902;
    else D.Trap('invalid continuation') end;
  B7773:
    D.Reserve(3);
    v1 := D.Pool()+121;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(1);
    PC := 7781;
    D.Enter(1,D.Frame^);
    Exit;
  B7781:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(7799); goto B7799 end else begin D.Step(7793); goto B7793 end;
  B7793:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 2;
    begin D.Step(7803); goto B7803 end;
  B7799:
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(7803); goto B7803 end;
  B7803:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(7898); goto B7898 end else begin D.Step(7818); goto B7818 end;
  B7818:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7821:
    D.ResultWord(246);
    PC := 7826;
    D.Invoke(D.Target(3),1);
    Exit;
  B7826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7835;
    D.Invoke(D.Target(3),1);
    Exit;
  B7835:
    D.ReturnFrame();
    Exit;
  B7836:
    D.ResultWord(247);
    PC := 7841;
    D.Invoke(D.Target(3),1);
    Exit;
  B7841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7850;
    D.Invoke(D.Target(3),1);
    Exit;
  B7850:
    D.ReturnFrame();
    Exit;
  B7851:
    D.ResultWord(247);
    PC := 7856;
    D.Invoke(D.Target(3),1);
    Exit;
  B7856:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7865;
    D.Invoke(D.Target(3),1);
    Exit;
  B7865:
    D.ResultWord(247);
    PC := 7870;
    D.Invoke(D.Target(3),1);
    Exit;
  B7870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7879;
    D.Invoke(D.Target(3),1);
    Exit;
  B7879:
    D.ResultWord(131);
    PC := 7884;
    D.Invoke(D.Target(3),1);
    Exit;
  B7884:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 7893;
    D.Invoke(D.Target(3),1);
    Exit;
  B7893:
    D.ResultWord(0);
    PC := 7897;
    D.Invoke(D.Target(3),1);
    Exit;
  B7897:
    D.ReturnFrame();
    Exit;
  B7898:
    v1 := D.Argument();
    begin D.Step(7899); goto B7899 end;
  B7899:
    D.Trap('TRAP 69');
    Exit;
  B7902:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B7903, B7912, B7924, B7930, B7934, B7949, B7952, B7963, B7968, B7977, B7986, B7987, B7998, B8003, B8012, B8021, B8022, B8028, B8033, B8044, B8048, B8053, B8055, B8060, B8064, B8069, B8080, B8085, B8094, B8099, B8108, B8117, B8118, B8119, B8122;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7903: goto B7903;
      7912: goto B7912;
      7924: goto B7924;
      7930: goto B7930;
      7934: goto B7934;
      7949: goto B7949;
      7952: goto B7952;
      7963: goto B7963;
      7968: goto B7968;
      7977: goto B7977;
      7986: goto B7986;
      7987: goto B7987;
      7998: goto B7998;
      8003: goto B8003;
      8012: goto B8012;
      8021: goto B8021;
      8022: goto B8022;
      8028: goto B8028;
      8033: goto B8033;
      8044: goto B8044;
      8048: goto B8048;
      8053: goto B8053;
      8055: goto B8055;
      8060: goto B8060;
      8064: goto B8064;
      8069: goto B8069;
      8080: goto B8080;
      8085: goto B8085;
      8094: goto B8094;
      8099: goto B8099;
      8108: goto B8108;
      8117: goto B8117;
      8118: goto B8118;
      8119: goto B8119;
      8122: goto B8122;
    else D.Trap('invalid continuation') end;
  B7903:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+125;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.ResultWord(1);
    PC := 7912;
    D.Enter(1,D.Frame^);
    Exit;
  B7912:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(7930); goto B7930 end else begin D.Step(7924); goto B7924 end;
  B7924:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(7934); goto B7934 end;
  B7930:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(7934); goto B7934 end;
  B7934:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(8118); goto B8118 end else begin D.Step(7949); goto B7949 end;
  B7949:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7952:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8122); goto B8122 end else begin D.Step(7963); goto B7963 end;
  B7963:
    D.ResultWord(208);
    PC := 7968;
    D.Invoke(D.Target(3),1);
    Exit;
  B7968:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 7977;
    D.Invoke(D.Target(3),1);
    Exit;
  B7977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7963); goto B7963 end else begin D.Step(7986); goto B7986 end;
  B7986:
    D.ReturnFrame();
    Exit;
  B7987:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8122); goto B8122 end else begin D.Step(7998); goto B7998 end;
  B7998:
    D.ResultWord(209);
    PC := 8003;
    D.Invoke(D.Target(3),1);
    Exit;
  B8003:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 8012;
    D.Invoke(D.Target(3),1);
    Exit;
  B8012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7998); goto B7998 end else begin D.Step(8021); goto B8021 end;
  B8021:
    D.ReturnFrame();
    Exit;
  B8022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 16);
    if v2=0 then begin D.Step(8069); goto B8069 end else begin D.Step(8028); goto B8028 end;
  B8028:
    D.ResultWord(139);
    PC := 8033;
    D.Invoke(D.Target(3),1);
    Exit;
  B8033:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 8044;
    D.Invoke(D.Target(3),1);
    Exit;
  B8044:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8055); goto B8055 end else begin D.Step(8048); goto B8048 end;
  B8048:
    D.ResultWord(184);
    PC := 8053;
    D.Invoke(D.Target(3),1);
    Exit;
  B8053:
    begin D.Step(8060); goto B8060 end;
  B8055:
    D.ResultWord(185);
    PC := 8060;
    D.Invoke(D.Target(3),1);
    Exit;
  B8060:
    D.ResultWord(0);
    PC := 8064;
    D.Invoke(D.Target(3),2);
    Exit;
  B8064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (16));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(8069); goto B8069 end;
  B8069:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8122); goto B8122 end else begin D.Step(8080); goto B8080 end;
  B8080:
    D.ResultWord(209);
    PC := 8085;
    D.Invoke(D.Target(3),1);
    Exit;
  B8085:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 8094;
    D.Invoke(D.Target(3),1);
    Exit;
  B8094:
    D.ResultWord(209);
    PC := 8099;
    D.Invoke(D.Target(3),1);
    Exit;
  B8099:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 8108;
    D.Invoke(D.Target(3),1);
    Exit;
  B8108:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8080); goto B8080 end else begin D.Step(8117); goto B8117 end;
  B8117:
    D.ReturnFrame();
    Exit;
  B8118:
    v1 := D.Argument();
    begin D.Step(8119); goto B8119 end;
  B8119:
    D.Trap('TRAP 69');
    Exit;
  B8122:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B8123, B8132, B8144, B8150, B8154, B8169, B8172, B8183, B8188, B8197, B8206, B8207, B8218, B8223, B8232, B8241, B8242, B8248, B8252, B8257, B8268, B8273, B8278, B8289, B8294, B8303, B8308, B8317, B8326, B8327, B8328, B8331;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8123: goto B8123;
      8132: goto B8132;
      8144: goto B8144;
      8150: goto B8150;
      8154: goto B8154;
      8169: goto B8169;
      8172: goto B8172;
      8183: goto B8183;
      8188: goto B8188;
      8197: goto B8197;
      8206: goto B8206;
      8207: goto B8207;
      8218: goto B8218;
      8223: goto B8223;
      8232: goto B8232;
      8241: goto B8241;
      8242: goto B8242;
      8248: goto B8248;
      8252: goto B8252;
      8257: goto B8257;
      8268: goto B8268;
      8273: goto B8273;
      8278: goto B8278;
      8289: goto B8289;
      8294: goto B8294;
      8303: goto B8303;
      8308: goto B8308;
      8317: goto B8317;
      8326: goto B8326;
      8327: goto B8327;
      8328: goto B8328;
      8331: goto B8331;
    else D.Trap('invalid continuation') end;
  B8123:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+129;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.ResultWord(1);
    PC := 8132;
    D.Enter(1,D.Frame^);
    Exit;
  B8132:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(8150); goto B8150 end else begin D.Step(8144); goto B8144 end;
  B8144:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(8154); goto B8154 end;
  B8150:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(8154); goto B8154 end;
  B8154:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(8327); goto B8327 end else begin D.Step(8169); goto B8169 end;
  B8169:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8172:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8331); goto B8331 end else begin D.Step(8183); goto B8183 end;
  B8183:
    D.ResultWord(208);
    PC := 8188;
    D.Invoke(D.Target(3),1);
    Exit;
  B8188:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 8197;
    D.Invoke(D.Target(3),1);
    Exit;
  B8197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8183); goto B8183 end else begin D.Step(8206); goto B8206 end;
  B8206:
    D.ReturnFrame();
    Exit;
  B8207:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8331); goto B8331 end else begin D.Step(8218); goto B8218 end;
  B8218:
    D.ResultWord(209);
    PC := 8223;
    D.Invoke(D.Target(3),1);
    Exit;
  B8223:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 8232;
    D.Invoke(D.Target(3),1);
    Exit;
  B8232:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8218); goto B8218 end else begin D.Step(8241); goto B8241 end;
  B8241:
    D.ReturnFrame();
    Exit;
  B8242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 16);
    if v2=0 then begin D.Step(8278); goto B8278 end else begin D.Step(8248); goto B8248 end;
  B8248:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8278); goto B8278 end else begin D.Step(8252); goto B8252 end;
  B8252:
    D.ResultWord(139);
    PC := 8257;
    D.Invoke(D.Target(3),1);
    Exit;
  B8257:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 8268;
    D.Invoke(D.Target(3),1);
    Exit;
  B8268:
    D.ResultWord(153);
    PC := 8273;
    D.Invoke(D.Target(3),1);
    Exit;
  B8273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (16));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(8278); goto B8278 end;
  B8278:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8331); goto B8331 end else begin D.Step(8289); goto B8289 end;
  B8289:
    D.ResultWord(209);
    PC := 8294;
    D.Invoke(D.Target(3),1);
    Exit;
  B8294:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 8303;
    D.Invoke(D.Target(3),1);
    Exit;
  B8303:
    D.ResultWord(209);
    PC := 8308;
    D.Invoke(D.Target(3),1);
    Exit;
  B8308:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 8317;
    D.Invoke(D.Target(3),1);
    Exit;
  B8317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8289); goto B8289 end else begin D.Step(8326); goto B8326 end;
  B8326:
    D.ReturnFrame();
    Exit;
  B8327:
    v1 := D.Argument();
    begin D.Step(8328); goto B8328 end;
  B8328:
    D.Trap('TRAP 69');
    Exit;
  B8331:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B8332, B8341, B8343, B8347, B8356, B8360;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8332: goto B8332;
      8341: goto B8341;
      8343: goto B8343;
      8347: goto B8347;
      8356: goto B8356;
      8360: goto B8360;
    else D.Trap('invalid continuation') end;
  B8332:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(8343); goto B8343 end else begin D.Step(8341); goto B8341 end;
  B8341:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8343:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 30;
    begin D.Step(8347); goto B8347 end;
  B8347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(8360); goto B8360 end else begin D.Step(8356); goto B8356 end;
  B8356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B8360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(8347); goto B8347 end;
  end;
  procedure Routine26;
  label B8364, B8377, B8388, B8390, B8398, B8404, B8406, B8409, B8410, B8417, B8419, B8422, B8424, B8425, B8436, B8438, B8442, B8453, B8454, B8469, B8472, B8479, B8481, B8488, B8490, B8497, B8499, B8500, B8503;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8364: goto B8364;
      8377: goto B8377;
      8388: goto B8388;
      8390: goto B8390;
      8398: goto B8398;
      8404: goto B8404;
      8406: goto B8406;
      8409: goto B8409;
      8410: goto B8410;
      8417: goto B8417;
      8419: goto B8419;
      8422: goto B8422;
      8424: goto B8424;
      8425: goto B8425;
      8436: goto B8436;
      8438: goto B8438;
      8442: goto B8442;
      8453: goto B8453;
      8454: goto B8454;
      8469: goto B8469;
      8472: goto B8472;
      8479: goto B8479;
      8481: goto B8481;
      8488: goto B8488;
      8490: goto B8490;
      8497: goto B8497;
      8499: goto B8499;
      8500: goto B8500;
      8503: goto B8503;
    else D.Trap('invalid continuation') end;
  B8364:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+139;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(8390); goto B8390 end else begin D.Step(8377); goto B8377 end;
  B8377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (2));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 8388;
    D.Enter(18,D.Frame^);
    Exit;
  B8388:
    begin D.Step(8453); goto B8453 end;
  B8390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(8438); goto B8438 end else begin D.Step(8398); goto B8398 end;
  B8398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8404;
    D.Enter(49,D.Frame^);
    Exit;
  B8404:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8410); goto B8410 end else begin D.Step(8406); goto B8406 end;
  B8406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8409;
    D.Enter(48,D.Frame^);
    Exit;
  B8409:
    D.ReturnFrame();
    Exit;
  B8410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := -(v2);
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8417;
    D.Enter(49,D.Frame^);
    Exit;
  B8417:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8425); goto B8425 end else begin D.Step(8419); goto B8419 end;
  B8419:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8422;
    D.Enter(48,D.Frame^);
    Exit;
  B8422:
    PC := 8424;
    D.Enter(46,D.Frame^);
    Exit;
  B8424:
    D.ReturnFrame();
    Exit;
  B8425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 8436;
    D.Enter(18,D.Frame^);
    Exit;
  B8436:
    begin D.Step(8453); goto B8453 end;
  B8438:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(8453); goto B8453 end else begin D.Step(8442); goto B8442 end;
  B8442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 8453;
    D.Enter(18,D.Frame^);
    Exit;
  B8453:
    PC := 8454;
    D.Enter(13,D.Frame^);
    Exit;
  B8454:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(8499); goto B8499 end else begin D.Step(8469); goto B8469 end;
  B8469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8472:
    v1 := D.Pool()+133;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 8479;
    D.Invoke(D.Target(5),1);
    Exit;
  B8479:
    begin D.Step(8503); goto B8503 end;
  B8481:
    v1 := D.Pool()+135;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 8488;
    D.Invoke(D.Target(5),1);
    Exit;
  B8488:
    begin D.Step(8503); goto B8503 end;
  B8490:
    v1 := D.Pool()+137;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 8497;
    D.Invoke(D.Target(5),1);
    Exit;
  B8497:
    begin D.Step(8503); goto B8503 end;
  B8499:
    v1 := D.Argument();
    begin D.Step(8500); goto B8500 end;
  B8500:
    D.Trap('TRAP 69');
    Exit;
  B8503:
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
  label B8516, B8525, B8536, B8538, B8546, B8551, B8563, B8564, B8570, B8572, B8575, B8576, B8583, B8585, B8588, B8590, B8591, B8602, B8604, B8608, B8619, B8631, B8632, B8639, B8662, B8664, B8676, B8681, B8686, B8700, B8705, B8710, B8722, B8727, B8730;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8516: goto B8516;
      8525: goto B8525;
      8536: goto B8536;
      8538: goto B8538;
      8546: goto B8546;
      8551: goto B8551;
      8563: goto B8563;
      8564: goto B8564;
      8570: goto B8570;
      8572: goto B8572;
      8575: goto B8575;
      8576: goto B8576;
      8583: goto B8583;
      8585: goto B8585;
      8588: goto B8588;
      8590: goto B8590;
      8591: goto B8591;
      8602: goto B8602;
      8604: goto B8604;
      8608: goto B8608;
      8619: goto B8619;
      8631: goto B8631;
      8632: goto B8632;
      8639: goto B8639;
      8662: goto B8662;
      8664: goto B8664;
      8676: goto B8676;
      8681: goto B8681;
      8686: goto B8686;
      8700: goto B8700;
      8705: goto B8705;
      8710: goto B8710;
      8722: goto B8722;
      8727: goto B8727;
      8730: goto B8730;
    else D.Trap('invalid continuation') end;
  B8516:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(8538); goto B8538 end else begin D.Step(8525); goto B8525 end;
  B8525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (2));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 8536;
    D.Enter(18,D.Frame^);
    Exit;
  B8536:
    begin D.Step(8619); goto B8619 end;
  B8538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(8604); goto B8604 end else begin D.Step(8546); goto B8546 end;
  B8546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8564); goto B8564 end else begin D.Step(8551); goto B8551 end;
  B8551:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 8563;
    D.Enter(18,D.Frame^);
    Exit;
  B8563:
    D.ReturnFrame();
    Exit;
  B8564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8570;
    D.Enter(49,D.Frame^);
    Exit;
  B8570:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8576); goto B8576 end else begin D.Step(8572); goto B8572 end;
  B8572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8575;
    D.Enter(47,D.Frame^);
    Exit;
  B8575:
    D.ReturnFrame();
    Exit;
  B8576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := -(v2);
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8583;
    D.Enter(49,D.Frame^);
    Exit;
  B8583:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8591); goto B8591 end else begin D.Step(8585); goto B8585 end;
  B8585:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8588;
    D.Enter(47,D.Frame^);
    Exit;
  B8588:
    PC := 8590;
    D.Enter(46,D.Frame^);
    Exit;
  B8590:
    D.ReturnFrame();
    Exit;
  B8591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 8602;
    D.Enter(18,D.Frame^);
    Exit;
  B8602:
    begin D.Step(8619); goto B8619 end;
  B8604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(8619); goto B8619 end else begin D.Step(8608); goto B8608 end;
  B8608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 8619;
    D.Enter(18,D.Frame^);
    Exit;
  B8619:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(8662); goto B8662 end else begin D.Step(8631); goto B8631 end;
  B8631:
    PC := 8632;
    D.Enter(13,D.Frame^);
    Exit;
  B8632:
    v1 := D.Pool()+143;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 8639;
    D.Invoke(D.Target(5),1);
    Exit;
  B8639:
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
    begin D.Step(8722); goto B8722 end;
  B8662:
    D.ResultWord(2);
    PC := 8664;
    D.Enter(1,D.Frame^);
    Exit;
  B8664:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(8700); goto B8700 end else begin D.Step(8676); goto B8676 end;
  B8676:
    D.ResultWord(247);
    PC := 8681;
    D.Invoke(D.Target(3),1);
    Exit;
  B8681:
    D.ResultWord(233);
    PC := 8686;
    D.Invoke(D.Target(3),1);
    Exit;
  B8686:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(8722); goto B8722 end;
  B8700:
    D.ResultWord(246);
    PC := 8705;
    D.Invoke(D.Target(3),1);
    Exit;
  B8705:
    D.ResultWord(233);
    PC := 8710;
    D.Invoke(D.Target(3),1);
    Exit;
  B8710:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(8722); goto B8722 end;
  B8722:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8730); goto B8730 end else begin D.Step(8727); goto B8727 end;
  B8727:
    D.Trap('TRAP 72');
    Exit;
  B8730:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B8731, B8745, B8748, B8750, B8754, B8755, B8756, B8760, B8762, B8783, B8786, B8805, B8808, B8820, B8833, B8838, B8842, B8844, B8857, B8862, B8866, B8871, B8876, B8887, B8892, B8898, B8902, B8907, B8914, B8920, B8922, B8926, B8931, B8938, B8942, B8947, B8954, B8960, B8964, B8975, B8980, B8986, B8990, B8995, B9002, B9008, B9010, B9014, B9019, B9026, B9030, B9035, B9042, B9048, B9053, B9060, B9065, B9074, B9080, B9084, B9086, B9090, B9092, B9104, B9109, B9114, B9120, B9124, B9126, B9130, B9135, B9144, B9156, B9161, B9165, B9176, B9184, B9187;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8731: goto B8731;
      8745: goto B8745;
      8748: goto B8748;
      8750: goto B8750;
      8754: goto B8754;
      8755: goto B8755;
      8756: goto B8756;
      8760: goto B8760;
      8762: goto B8762;
      8783: goto B8783;
      8786: goto B8786;
      8805: goto B8805;
      8808: goto B8808;
      8820: goto B8820;
      8833: goto B8833;
      8838: goto B8838;
      8842: goto B8842;
      8844: goto B8844;
      8857: goto B8857;
      8862: goto B8862;
      8866: goto B8866;
      8871: goto B8871;
      8876: goto B8876;
      8887: goto B8887;
      8892: goto B8892;
      8898: goto B8898;
      8902: goto B8902;
      8907: goto B8907;
      8914: goto B8914;
      8920: goto B8920;
      8922: goto B8922;
      8926: goto B8926;
      8931: goto B8931;
      8938: goto B8938;
      8942: goto B8942;
      8947: goto B8947;
      8954: goto B8954;
      8960: goto B8960;
      8964: goto B8964;
      8975: goto B8975;
      8980: goto B8980;
      8986: goto B8986;
      8990: goto B8990;
      8995: goto B8995;
      9002: goto B9002;
      9008: goto B9008;
      9010: goto B9010;
      9014: goto B9014;
      9019: goto B9019;
      9026: goto B9026;
      9030: goto B9030;
      9035: goto B9035;
      9042: goto B9042;
      9048: goto B9048;
      9053: goto B9053;
      9060: goto B9060;
      9065: goto B9065;
      9074: goto B9074;
      9080: goto B9080;
      9084: goto B9084;
      9086: goto B9086;
      9090: goto B9090;
      9092: goto B9092;
      9104: goto B9104;
      9109: goto B9109;
      9114: goto B9114;
      9120: goto B9120;
      9124: goto B9124;
      9126: goto B9126;
      9130: goto B9130;
      9135: goto B9135;
      9144: goto B9144;
      9156: goto B9156;
      9161: goto B9161;
      9165: goto B9165;
      9176: goto B9176;
      9184: goto B9184;
      9187: goto B9187;
    else D.Trap('invalid continuation') end;
  B8731:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+145;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((v4>=0) and (v4<=9));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(8755); goto B8755 end else begin D.Step(8745); goto B8745 end;
  B8745:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8748:
    begin D.Step(8760); goto B8760 end;
  B8750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 8754;
    D.Enter(44,D.Frame^);
    Exit;
  B8754:
    D.ReturnFrame();
    Exit;
  B8755:
    v1 := D.Argument();
    begin D.Step(8756); goto B8756 end;
  B8756:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 8760;
    D.Enter(18,D.Frame^);
    Exit;
  B8760:
    D.ResultWord(2);
    PC := 8762;
    D.Enter(1,D.Frame^);
    Exit;
  B8762:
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
    if v9=0 then begin D.Step(8786); goto B8786 end else begin D.Step(8783); goto B8783 end;
  B8783:
    D.Trap('TRAP 72');
    Exit;
  B8786:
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
    if v9=0 then begin D.Step(8808); goto B8808 end else begin D.Step(8805); goto B8805 end;
  B8805:
    D.Trap('TRAP 72');
    Exit;
  B8808:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(8844); goto B8844 end else begin D.Step(8820); goto B8820 end;
  B8820:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8866); goto B8866 end else begin D.Step(8833); goto B8833 end;
  B8833:
    D.ResultWord(181);
    PC := 8838;
    D.Invoke(D.Target(3),1);
    Exit;
  B8838:
    D.ResultWord(0);
    PC := 8842;
    D.Invoke(D.Target(3),1);
    Exit;
  B8842:
    begin D.Step(8866); goto B8866 end;
  B8844:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8866); goto B8866 end else begin D.Step(8857); goto B8857 end;
  B8857:
    D.ResultWord(180);
    PC := 8862;
    D.Invoke(D.Target(3),1);
    Exit;
  B8862:
    D.ResultWord(0);
    PC := 8866;
    D.Invoke(D.Target(3),1);
    Exit;
  B8866:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(8960); goto B8960 end else begin D.Step(8871); goto B8871 end;
  B8871:
    D.ResultWord(35);
    PC := 8876;
    D.Invoke(D.Target(3),1);
    Exit;
  B8876:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 8887;
    D.Invoke(D.Target(3),1);
    Exit;
  B8887:
    D.ResultWord(121);
    PC := 8892;
    D.Invoke(D.Target(3),1);
    Exit;
  B8892:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8922); goto B8922 end else begin D.Step(8898); goto B8898 end;
  B8898:
    D.ResultWord(8);
    PC := 8902;
    D.Invoke(D.Target(3),1);
    Exit;
  B8902:
    D.ResultWord(129);
    PC := 8907;
    D.Invoke(D.Target(3),1);
    Exit;
  B8907:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 8914;
    D.Invoke(D.Target(3),1);
    Exit;
  B8914:
    D.ResultWord(2048);
    PC := 8920;
    D.Invoke(D.Target(3),2);
    Exit;
  B8920:
    begin D.Step(8942); goto B8942 end;
  B8922:
    D.ResultWord(7);
    PC := 8926;
    D.Invoke(D.Target(3),1);
    Exit;
  B8926:
    D.ResultWord(131);
    PC := 8931;
    D.Invoke(D.Target(3),1);
    Exit;
  B8931:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 8938;
    D.Invoke(D.Target(3),1);
    Exit;
  B8938:
    D.ResultWord(8);
    PC := 8942;
    D.Invoke(D.Target(3),1);
    Exit;
  B8942:
    D.ResultWord(129);
    PC := 8947;
    D.Invoke(D.Target(3),1);
    Exit;
  B8947:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(224) + (v1));
    D.ResultWord(v2);
    PC := 8954;
    D.Invoke(D.Target(3),1);
    Exit;
  B8954:
    D.ResultWord(32767);
    PC := 8960;
    D.Invoke(D.Target(3),2);
    Exit;
  B8960:
    D.ResultWord(3);
    PC := 8964;
    D.Invoke(D.Target(3),1);
    Exit;
  B8964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 8975;
    D.Invoke(D.Target(3),1);
    Exit;
  B8975:
    D.ResultWord(121);
    PC := 8980;
    D.Invoke(D.Target(3),1);
    Exit;
  B8980:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9010); goto B9010 end else begin D.Step(8986); goto B8986 end;
  B8986:
    D.ResultWord(8);
    PC := 8990;
    D.Invoke(D.Target(3),1);
    Exit;
  B8990:
    D.ResultWord(129);
    PC := 8995;
    D.Invoke(D.Target(3),1);
    Exit;
  B8995:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 9002;
    D.Invoke(D.Target(3),1);
    Exit;
  B9002:
    D.ResultWord(2048);
    PC := 9008;
    D.Invoke(D.Target(3),2);
    Exit;
  B9008:
    begin D.Step(9030); goto B9030 end;
  B9010:
    D.ResultWord(7);
    PC := 9014;
    D.Invoke(D.Target(3),1);
    Exit;
  B9014:
    D.ResultWord(131);
    PC := 9019;
    D.Invoke(D.Target(3),1);
    Exit;
  B9019:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 9026;
    D.Invoke(D.Target(3),1);
    Exit;
  B9026:
    D.ResultWord(8);
    PC := 9030;
    D.Invoke(D.Target(3),1);
    Exit;
  B9030:
    D.ResultWord(129);
    PC := 9035;
    D.Invoke(D.Target(3),1);
    Exit;
  B9035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(224) + (v1));
    D.ResultWord(v2);
    PC := 9042;
    D.Invoke(D.Target(3),1);
    Exit;
  B9042:
    D.ResultWord(32767);
    PC := 9048;
    D.Invoke(D.Target(3),2);
    Exit;
  B9048:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(9176); goto B9176 end else begin D.Step(9053); goto B9053 end;
  B9053:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(9092); goto B9092 end else begin D.Step(9060); goto B9060 end;
  B9060:
    D.ResultWord(193);
    PC := 9065;
    D.Invoke(D.Target(3),1);
    Exit;
  B9065:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 9074;
    D.Invoke(D.Target(3),1);
    Exit;
  B9074:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9086); goto B9086 end else begin D.Step(9080); goto B9080 end;
  B9080:
    D.ResultWord(12);
    PC := 9084;
    D.Invoke(D.Target(3),1);
    Exit;
  B9084:
    begin D.Step(9161); goto B9161 end;
  B9086:
    D.ResultWord(4);
    PC := 9090;
    D.Invoke(D.Target(3),1);
    Exit;
  B9090:
    begin D.Step(9161); goto B9161 end;
  B9092:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(9109); goto B9109 end else begin D.Step(9104); goto B9104 end;
  B9104:
    D.ResultWord(81);
    PC := 9109;
    D.Invoke(D.Target(3),1);
    Exit;
  B9109:
    D.ResultWord(177);
    PC := 9114;
    D.Invoke(D.Target(3),1);
    Exit;
  B9114:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9126); goto B9126 end else begin D.Step(9120); goto B9120 end;
  B9120:
    D.ResultWord(12);
    PC := 9124;
    D.Invoke(D.Target(3),1);
    Exit;
  B9124:
    begin D.Step(9130); goto B9130 end;
  B9126:
    D.ResultWord(4);
    PC := 9130;
    D.Invoke(D.Target(3),1);
    Exit;
  B9130:
    D.ResultWord(211);
    PC := 9135;
    D.Invoke(D.Target(3),1);
    Exit;
  B9135:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 9144;
    D.Invoke(D.Target(3),1);
    Exit;
  B9144:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(9161); goto B9161 end else begin D.Step(9156); goto B9156 end;
  B9156:
    D.ResultWord(89);
    PC := 9161;
    D.Invoke(D.Target(3),1);
    Exit;
  B9161:
    D.ResultWord(3);
    PC := 9165;
    D.Invoke(D.Target(3),1);
    Exit;
  B9165:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 9176;
    D.Invoke(D.Target(3),1);
    Exit;
  B9176:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9187); goto B9187 end else begin D.Step(9184); goto B9184 end;
  B9184:
    D.Trap('TRAP 72');
    Exit;
  B9187:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B9188, B9202, B9205, B9207, B9211, B9212, B9213, B9217, B9219, B9240, B9243, B9262, B9265, B9277, B9290, B9295, B9299, B9301, B9314, B9319, B9323, B9328, B9333, B9344, B9349, B9355, B9359, B9364, B9371, B9377, B9379, B9383, B9388, B9395, B9399, B9404, B9411, B9417, B9422, B9433, B9438, B9444, B9448, B9453, B9460, B9466, B9468, B9472, B9477, B9484, B9488, B9493, B9500, B9506, B9511, B9518, B9523, B9532, B9538, B9542, B9544, B9548, B9550, B9562, B9567, B9572, B9578, B9582, B9584, B9588, B9593, B9602, B9614, B9619, B9624, B9635, B9643, B9646;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9188: goto B9188;
      9202: goto B9202;
      9205: goto B9205;
      9207: goto B9207;
      9211: goto B9211;
      9212: goto B9212;
      9213: goto B9213;
      9217: goto B9217;
      9219: goto B9219;
      9240: goto B9240;
      9243: goto B9243;
      9262: goto B9262;
      9265: goto B9265;
      9277: goto B9277;
      9290: goto B9290;
      9295: goto B9295;
      9299: goto B9299;
      9301: goto B9301;
      9314: goto B9314;
      9319: goto B9319;
      9323: goto B9323;
      9328: goto B9328;
      9333: goto B9333;
      9344: goto B9344;
      9349: goto B9349;
      9355: goto B9355;
      9359: goto B9359;
      9364: goto B9364;
      9371: goto B9371;
      9377: goto B9377;
      9379: goto B9379;
      9383: goto B9383;
      9388: goto B9388;
      9395: goto B9395;
      9399: goto B9399;
      9404: goto B9404;
      9411: goto B9411;
      9417: goto B9417;
      9422: goto B9422;
      9433: goto B9433;
      9438: goto B9438;
      9444: goto B9444;
      9448: goto B9448;
      9453: goto B9453;
      9460: goto B9460;
      9466: goto B9466;
      9468: goto B9468;
      9472: goto B9472;
      9477: goto B9477;
      9484: goto B9484;
      9488: goto B9488;
      9493: goto B9493;
      9500: goto B9500;
      9506: goto B9506;
      9511: goto B9511;
      9518: goto B9518;
      9523: goto B9523;
      9532: goto B9532;
      9538: goto B9538;
      9542: goto B9542;
      9544: goto B9544;
      9548: goto B9548;
      9550: goto B9550;
      9562: goto B9562;
      9567: goto B9567;
      9572: goto B9572;
      9578: goto B9578;
      9582: goto B9582;
      9584: goto B9584;
      9588: goto B9588;
      9593: goto B9593;
      9602: goto B9602;
      9614: goto B9614;
      9619: goto B9619;
      9624: goto B9624;
      9635: goto B9635;
      9643: goto B9643;
      9646: goto B9646;
    else D.Trap('invalid continuation') end;
  B9188:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+155;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((v4>=0) and (v4<=9));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(9212); goto B9212 end else begin D.Step(9202); goto B9202 end;
  B9202:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9205:
    begin D.Step(9217); goto B9217 end;
  B9207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 9211;
    D.Enter(45,D.Frame^);
    Exit;
  B9211:
    D.ReturnFrame();
    Exit;
  B9212:
    v1 := D.Argument();
    begin D.Step(9213); goto B9213 end;
  B9213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 9217;
    D.Enter(18,D.Frame^);
    Exit;
  B9217:
    D.ResultWord(2);
    PC := 9219;
    D.Enter(1,D.Frame^);
    Exit;
  B9219:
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
    if v9=0 then begin D.Step(9243); goto B9243 end else begin D.Step(9240); goto B9240 end;
  B9240:
    D.Trap('TRAP 72');
    Exit;
  B9243:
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
    if v9=0 then begin D.Step(9265); goto B9265 end else begin D.Step(9262); goto B9262 end;
  B9262:
    D.Trap('TRAP 72');
    Exit;
  B9265:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(9301); goto B9301 end else begin D.Step(9277); goto B9277 end;
  B9277:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(9323); goto B9323 end else begin D.Step(9290); goto B9290 end;
  B9290:
    D.ResultWord(181);
    PC := 9295;
    D.Invoke(D.Target(3),1);
    Exit;
  B9295:
    D.ResultWord(0);
    PC := 9299;
    D.Invoke(D.Target(3),1);
    Exit;
  B9299:
    begin D.Step(9323); goto B9323 end;
  B9301:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(9323); goto B9323 end else begin D.Step(9314); goto B9314 end;
  B9314:
    D.ResultWord(180);
    PC := 9319;
    D.Invoke(D.Target(3),1);
    Exit;
  B9319:
    D.ResultWord(0);
    PC := 9323;
    D.Invoke(D.Target(3),1);
    Exit;
  B9323:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(9417); goto B9417 end else begin D.Step(9328); goto B9328 end;
  B9328:
    D.ResultWord(35);
    PC := 9333;
    D.Invoke(D.Target(3),1);
    Exit;
  B9333:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 9344;
    D.Invoke(D.Target(3),1);
    Exit;
  B9344:
    D.ResultWord(121);
    PC := 9349;
    D.Invoke(D.Target(3),1);
    Exit;
  B9349:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9379); goto B9379 end else begin D.Step(9355); goto B9355 end;
  B9355:
    D.ResultWord(8);
    PC := 9359;
    D.Invoke(D.Target(3),1);
    Exit;
  B9359:
    D.ResultWord(129);
    PC := 9364;
    D.Invoke(D.Target(3),1);
    Exit;
  B9364:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(232) + (v1));
    D.ResultWord(v2);
    PC := 9371;
    D.Invoke(D.Target(3),1);
    Exit;
  B9371:
    D.ResultWord(2048);
    PC := 9377;
    D.Invoke(D.Target(3),2);
    Exit;
  B9377:
    begin D.Step(9399); goto B9399 end;
  B9379:
    D.ResultWord(7);
    PC := 9383;
    D.Invoke(D.Target(3),1);
    Exit;
  B9383:
    D.ResultWord(131);
    PC := 9388;
    D.Invoke(D.Target(3),1);
    Exit;
  B9388:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(232) + (v1));
    D.ResultWord(v2);
    PC := 9395;
    D.Invoke(D.Target(3),1);
    Exit;
  B9395:
    D.ResultWord(8);
    PC := 9399;
    D.Invoke(D.Target(3),1);
    Exit;
  B9399:
    D.ResultWord(129);
    PC := 9404;
    D.Invoke(D.Target(3),1);
    Exit;
  B9404:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(224) + (v1));
    D.ResultWord(v2);
    PC := 9411;
    D.Invoke(D.Target(3),1);
    Exit;
  B9411:
    D.ResultWord(32767);
    PC := 9417;
    D.Invoke(D.Target(3),2);
    Exit;
  B9417:
    D.ResultWord(43);
    PC := 9422;
    D.Invoke(D.Target(3),1);
    Exit;
  B9422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 9433;
    D.Invoke(D.Target(3),1);
    Exit;
  B9433:
    D.ResultWord(121);
    PC := 9438;
    D.Invoke(D.Target(3),1);
    Exit;
  B9438:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9468); goto B9468 end else begin D.Step(9444); goto B9444 end;
  B9444:
    D.ResultWord(8);
    PC := 9448;
    D.Invoke(D.Target(3),1);
    Exit;
  B9448:
    D.ResultWord(129);
    PC := 9453;
    D.Invoke(D.Target(3),1);
    Exit;
  B9453:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(232) + (v1));
    D.ResultWord(v2);
    PC := 9460;
    D.Invoke(D.Target(3),1);
    Exit;
  B9460:
    D.ResultWord(2048);
    PC := 9466;
    D.Invoke(D.Target(3),2);
    Exit;
  B9466:
    begin D.Step(9488); goto B9488 end;
  B9468:
    D.ResultWord(7);
    PC := 9472;
    D.Invoke(D.Target(3),1);
    Exit;
  B9472:
    D.ResultWord(131);
    PC := 9477;
    D.Invoke(D.Target(3),1);
    Exit;
  B9477:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(232) + (v1));
    D.ResultWord(v2);
    PC := 9484;
    D.Invoke(D.Target(3),1);
    Exit;
  B9484:
    D.ResultWord(8);
    PC := 9488;
    D.Invoke(D.Target(3),1);
    Exit;
  B9488:
    D.ResultWord(129);
    PC := 9493;
    D.Invoke(D.Target(3),1);
    Exit;
  B9493:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(224) + (v1));
    D.ResultWord(v2);
    PC := 9500;
    D.Invoke(D.Target(3),1);
    Exit;
  B9500:
    D.ResultWord(32767);
    PC := 9506;
    D.Invoke(D.Target(3),2);
    Exit;
  B9506:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(9635); goto B9635 end else begin D.Step(9511); goto B9511 end;
  B9511:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(9550); goto B9550 end else begin D.Step(9518); goto B9518 end;
  B9518:
    D.ResultWord(193);
    PC := 9523;
    D.Invoke(D.Target(3),1);
    Exit;
  B9523:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 9532;
    D.Invoke(D.Target(3),1);
    Exit;
  B9532:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9544); goto B9544 end else begin D.Step(9538); goto B9538 end;
  B9538:
    D.ResultWord(12);
    PC := 9542;
    D.Invoke(D.Target(3),1);
    Exit;
  B9542:
    begin D.Step(9619); goto B9619 end;
  B9544:
    D.ResultWord(4);
    PC := 9548;
    D.Invoke(D.Target(3),1);
    Exit;
  B9548:
    begin D.Step(9619); goto B9619 end;
  B9550:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(9567); goto B9567 end else begin D.Step(9562); goto B9562 end;
  B9562:
    D.ResultWord(81);
    PC := 9567;
    D.Invoke(D.Target(3),1);
    Exit;
  B9567:
    D.ResultWord(177);
    PC := 9572;
    D.Invoke(D.Target(3),1);
    Exit;
  B9572:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9584); goto B9584 end else begin D.Step(9578); goto B9578 end;
  B9578:
    D.ResultWord(12);
    PC := 9582;
    D.Invoke(D.Target(3),1);
    Exit;
  B9582:
    begin D.Step(9588); goto B9588 end;
  B9584:
    D.ResultWord(4);
    PC := 9588;
    D.Invoke(D.Target(3),1);
    Exit;
  B9588:
    D.ResultWord(211);
    PC := 9593;
    D.Invoke(D.Target(3),1);
    Exit;
  B9593:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 9602;
    D.Invoke(D.Target(3),1);
    Exit;
  B9602:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(9619); goto B9619 end else begin D.Step(9614); goto B9614 end;
  B9614:
    D.ResultWord(89);
    PC := 9619;
    D.Invoke(D.Target(3),1);
    Exit;
  B9619:
    D.ResultWord(43);
    PC := 9624;
    D.Invoke(D.Target(3),1);
    Exit;
  B9624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 9635;
    D.Invoke(D.Target(3),1);
    Exit;
  B9635:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9646); goto B9646 end else begin D.Step(9643); goto B9643 end;
  B9643:
    D.Trap('TRAP 72');
    Exit;
  B9646:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B9647, B9649, B9657, B9660;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      9647: goto B9647;
      9649: goto B9649;
      9657: goto B9657;
      9660: goto B9660;
    else D.Trap('invalid continuation') end;
  B9647:
    D.ResultWord(1);
    PC := 9649;
    D.Enter(1,D.Frame^);
    Exit;
  B9649:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9660); goto B9660 end else begin D.Step(9657); goto B9657 end;
  B9657:
    D.Trap('TRAP 72');
    Exit;
  B9660:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B9661, B9666, B9678, B9697, B9700, B9712, B9717, B9722, B9733, B9738, B9750, B9769, B9772, B9784, B9789, B9794, B9803, B9808, B9820, B9832, B9837, B9842, B9852, B9857, B9869, B9881, B9886, B9891, B9900;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9661: goto B9661;
      9666: goto B9666;
      9678: goto B9678;
      9697: goto B9697;
      9700: goto B9700;
      9712: goto B9712;
      9717: goto B9717;
      9722: goto B9722;
      9733: goto B9733;
      9738: goto B9738;
      9750: goto B9750;
      9769: goto B9769;
      9772: goto B9772;
      9784: goto B9784;
      9789: goto B9789;
      9794: goto B9794;
      9803: goto B9803;
      9808: goto B9808;
      9820: goto B9820;
      9832: goto B9832;
      9837: goto B9837;
      9842: goto B9842;
      9852: goto B9852;
      9857: goto B9857;
      9869: goto B9869;
      9881: goto B9881;
      9886: goto B9886;
      9891: goto B9891;
      9900: goto B9900;
    else D.Trap('invalid continuation') end;
  B9661:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(9733); goto B9733 end else begin D.Step(9666); goto B9666 end;
  B9666:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(9733); goto B9733 end else begin D.Step(9678); goto B9678 end;
  B9678:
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
    if v9=0 then begin D.Step(9700); goto B9700 end else begin D.Step(9697); goto B9697 end;
  B9697:
    D.Trap('TRAP 72');
    Exit;
  B9700:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(9717); goto B9717 end else begin D.Step(9712); goto B9712 end;
  B9712:
    D.ResultWord(82);
    PC := 9717;
    D.Invoke(D.Target(3),1);
    Exit;
  B9717:
    D.ResultWord(80);
    PC := 9722;
    D.Invoke(D.Target(3),1);
    Exit;
  B9722:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    begin D.Step(9803); goto B9803 end;
  B9733:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(9803); goto B9803 end else begin D.Step(9738); goto B9738 end;
  B9738:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(9803); goto B9803 end else begin D.Step(9750); goto B9750 end;
  B9750:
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
    if v9=0 then begin D.Step(9772); goto B9772 end else begin D.Step(9769); goto B9769 end;
  B9769:
    D.Trap('TRAP 72');
    Exit;
  B9772:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(9789); goto B9789 end else begin D.Step(9784); goto B9784 end;
  B9784:
    D.ResultWord(83);
    PC := 9789;
    D.Invoke(D.Target(3),1);
    Exit;
  B9789:
    D.ResultWord(81);
    PC := 9794;
    D.Invoke(D.Target(3),1);
    Exit;
  B9794:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    begin D.Step(9803); goto B9803 end;
  B9803:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9852); goto B9852 end else begin D.Step(9808); goto B9808 end;
  B9808:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(9852); goto B9852 end else begin D.Step(9820); goto B9820 end;
  B9820:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(9837); goto B9837 end else begin D.Step(9832); goto B9832 end;
  B9832:
    D.ResultWord(82);
    PC := 9837;
    D.Invoke(D.Target(3),1);
    Exit;
  B9837:
    D.ResultWord(80);
    PC := 9842;
    D.Invoke(D.Target(3),1);
    Exit;
  B9842:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    D.ReturnFrame();
    Exit;
  B9852:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9900); goto B9900 end else begin D.Step(9857); goto B9857 end;
  B9857:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(9900); goto B9900 end else begin D.Step(9869); goto B9869 end;
  B9869:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(9886); goto B9886 end else begin D.Step(9881); goto B9881 end;
  B9881:
    D.ResultWord(83);
    PC := 9886;
    D.Invoke(D.Target(3),1);
    Exit;
  B9886:
    D.ResultWord(81);
    PC := 9891;
    D.Invoke(D.Target(3),1);
    Exit;
  B9891:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    begin D.Step(9900); goto B9900 end;
  B9900:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B9901, B9917, B9921, B9924, B9931, B9937, B9943, B9947, B9949, B9953, B9956, B9960, B9972, B9973, B9978, B9987, B9990, B9993, B10001, B10004, B10014, B10024, B10029, B10034, B10035, B10045, B10055, B10060, B10065;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9901: goto B9901;
      9917: goto B9917;
      9921: goto B9921;
      9924: goto B9924;
      9931: goto B9931;
      9937: goto B9937;
      9943: goto B9943;
      9947: goto B9947;
      9949: goto B9949;
      9953: goto B9953;
      9956: goto B9956;
      9960: goto B9960;
      9972: goto B9972;
      9973: goto B9973;
      9978: goto B9978;
      9987: goto B9987;
      9990: goto B9990;
      9993: goto B9993;
      10001: goto B10001;
      10004: goto B10004;
      10014: goto B10014;
      10024: goto B10024;
      10029: goto B10029;
      10034: goto B10034;
      10035: goto B10035;
      10045: goto B10045;
      10055: goto B10055;
      10060: goto B10060;
      10065: goto B10065;
    else D.Trap('invalid continuation') end;
  B9901:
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
    if v8=0 then begin D.Step(9924); goto B9924 end else begin D.Step(9917); goto B9917 end;
  B9917:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9921;
    D.Enter(18,D.Frame^);
    Exit;
  B9921:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(9924); goto B9924 end;
  B9924:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(9956); goto B9956 end else begin D.Step(9931); goto B9931 end;
  B9931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9947); goto B9947 end end else begin D.Step(9937); goto B9937 end;
  B9937:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 8);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9947); goto B9947 end end else begin D.Step(9943); goto B9943 end;
  B9943:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    D.ResultWord(v3);
    begin D.Step(9947); goto B9947 end;
  B9947:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9956); goto B9956 end else begin D.Step(9949); goto B9949 end;
  B9949:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9953;
    D.Enter(18,D.Frame^);
    Exit;
  B9953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(9956); goto B9956 end;
  B9956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(9973); goto B9973 end else begin D.Step(9960); goto B9960 end;
  B9960:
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
    PC := 9972;
    D.Enter(5,D.Frame^);
    Exit;
  B9972:
    D.ReturnFrame();
    Exit;
  B9973:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9987); goto B9987 end end else begin D.Step(9978); goto B9978 end;
  B9978:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(9987); goto B9987 end;
  B9987:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9993); goto B9993 end else begin D.Step(9990); goto B9990 end;
  B9990:
    D.Trap('TRAP 72');
    Exit;
  B9993:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(10004); goto B10004 end else begin D.Step(10001); goto B10001 end;
  B10001:
    D.Trap('TRAP 72');
    Exit;
  B10004:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(10035); goto B10035 end else begin D.Step(10014); goto B10014 end;
  B10014:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(10029); goto B10029 end else begin D.Step(10024); goto B10024 end;
  B10024:
    D.ResultWord(82);
    PC := 10029;
    D.Invoke(D.Target(3),1);
    Exit;
  B10029:
    D.ResultWord(80);
    PC := 10034;
    D.Invoke(D.Target(3),1);
    Exit;
  B10034:
    D.ReturnFrame();
    Exit;
  B10035:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(10065); goto B10065 end else begin D.Step(10045); goto B10045 end;
  B10045:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(10060); goto B10060 end else begin D.Step(10055); goto B10055 end;
  B10055:
    D.ResultWord(83);
    PC := 10060;
    D.Invoke(D.Target(3),1);
    Exit;
  B10060:
    D.ResultWord(81);
    PC := 10065;
    D.Invoke(D.Target(3),1);
    Exit;
  B10065:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B10066, B10069;
  var v1, v2: LongInt;
  begin
    case PC of
      10066: goto B10066;
      10069: goto B10069;
    else D.Trap('invalid continuation') end;
  B10066:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 10069;
    D.Enter(2,D.Frame^);
    Exit;
  B10069:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B10070, B10075, B10078, B10080, B10088, B10091, B10101, B10111, B10116, B10121, B10126;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10070: goto B10070;
      10075: goto B10075;
      10078: goto B10078;
      10080: goto B10080;
      10088: goto B10088;
      10091: goto B10091;
      10101: goto B10101;
      10111: goto B10111;
      10116: goto B10116;
      10121: goto B10121;
      10126: goto B10126;
    else D.Trap('invalid continuation') end;
  B10070:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(10078); goto B10078 end else begin D.Step(10075); goto B10075 end;
  B10075:
    D.Trap('TRAP 72');
    Exit;
  B10078:
    D.ResultWord(1);
    PC := 10080;
    D.Enter(1,D.Frame^);
    Exit;
  B10080:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(10091); goto B10091 end else begin D.Step(10088); goto B10088 end;
  B10088:
    D.Trap('TRAP 72');
    Exit;
  B10091:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(10126); goto B10126 end else begin D.Step(10101); goto B10101 end;
  B10101:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(10121); goto B10121 end else begin D.Step(10111); goto B10111 end;
  B10111:
    D.ResultWord(135);
    PC := 10116;
    D.Invoke(D.Target(3),1);
    Exit;
  B10116:
    D.ResultWord(218);
    PC := 10121;
    D.Invoke(D.Target(3),1);
    Exit;
  B10121:
    D.ResultWord(145);
    PC := 10126;
    D.Invoke(D.Target(3),1);
    Exit;
  B10126:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B10127, B10132, B10137, B10140, B10145, B10150, B10155, B10167, B10177, B10185, B10190, B10199, B10204, B10213, B10218, B10227, B10232, B10239, B10244, B10251, B10256, B10262, B10267, B10272, B10277, B10283, B10288, B10293, B10299, B10304, B10311, B10317, B10322, B10329, B10335, B10337, B10342, B10349, B10353, B10358, B10365, B10369, B10374, B10383, B10388, B10395, B10400, B10405, B10411, B10416, B10421, B10427, B10432, B10438, B10443, B10449, B10451, B10456, B10462, B10470, B10475, B10480, B10485, B10490, B10495, B10500, B10504, B10509, B10514, B10516, B10521, B10527, B10532, B10537, B10542, B10551, B10554;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10127: goto B10127;
      10132: goto B10132;
      10137: goto B10137;
      10140: goto B10140;
      10145: goto B10145;
      10150: goto B10150;
      10155: goto B10155;
      10167: goto B10167;
      10177: goto B10177;
      10185: goto B10185;
      10190: goto B10190;
      10199: goto B10199;
      10204: goto B10204;
      10213: goto B10213;
      10218: goto B10218;
      10227: goto B10227;
      10232: goto B10232;
      10239: goto B10239;
      10244: goto B10244;
      10251: goto B10251;
      10256: goto B10256;
      10262: goto B10262;
      10267: goto B10267;
      10272: goto B10272;
      10277: goto B10277;
      10283: goto B10283;
      10288: goto B10288;
      10293: goto B10293;
      10299: goto B10299;
      10304: goto B10304;
      10311: goto B10311;
      10317: goto B10317;
      10322: goto B10322;
      10329: goto B10329;
      10335: goto B10335;
      10337: goto B10337;
      10342: goto B10342;
      10349: goto B10349;
      10353: goto B10353;
      10358: goto B10358;
      10365: goto B10365;
      10369: goto B10369;
      10374: goto B10374;
      10383: goto B10383;
      10388: goto B10388;
      10395: goto B10395;
      10400: goto B10400;
      10405: goto B10405;
      10411: goto B10411;
      10416: goto B10416;
      10421: goto B10421;
      10427: goto B10427;
      10432: goto B10432;
      10438: goto B10438;
      10443: goto B10443;
      10449: goto B10449;
      10451: goto B10451;
      10456: goto B10456;
      10462: goto B10462;
      10470: goto B10470;
      10475: goto B10475;
      10480: goto B10480;
      10485: goto B10485;
      10490: goto B10490;
      10495: goto B10495;
      10500: goto B10500;
      10504: goto B10504;
      10509: goto B10509;
      10514: goto B10514;
      10516: goto B10516;
      10521: goto B10521;
      10527: goto B10527;
      10532: goto B10532;
      10537: goto B10537;
      10542: goto B10542;
      10551: goto B10551;
      10554: goto B10554;
    else D.Trap('invalid continuation') end;
  B10127:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(2);
    PC := 10132;
    D.Enter(1,D.Frame^);
    Exit;
  B10132:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(10140); goto B10140 end else begin D.Step(10137); goto B10137 end;
  B10137:
    D.Trap('TRAP 72');
    Exit;
  B10140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(10150); goto B10150 end else begin D.Step(10145); goto B10145 end;
  B10145:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],2);
    D.ReturnFrame();
    Exit;
  B10150:
    D.ResultWord(30);
    PC := 10155;
    D.Invoke(D.Target(3),1);
    Exit;
  B10155:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(10177); goto B10177 end else begin D.Step(10167); goto B10167 end;
  B10167:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 3;
    begin D.Step(10185); goto B10185 end;
  B10177:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(10185); goto B10185 end;
  B10185:
    D.ResultWord(139);
    PC := 10190;
    D.Invoke(D.Target(3),1);
    Exit;
  B10190:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 10199;
    D.Invoke(D.Target(3),1);
    Exit;
  B10199:
    D.ResultWord(142);
    PC := 10204;
    D.Invoke(D.Target(3),1);
    Exit;
  B10204:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 10213;
    D.Invoke(D.Target(3),1);
    Exit;
  B10213:
    D.ResultWord(139);
    PC := 10218;
    D.Invoke(D.Target(3),1);
    Exit;
  B10218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 10227;
    D.Invoke(D.Target(3),1);
    Exit;
  B10227:
    D.ResultWord(142);
    PC := 10232;
    D.Invoke(D.Target(3),1);
    Exit;
  B10232:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10239;
    D.Invoke(D.Target(3),1);
    Exit;
  B10239:
    D.ResultWord(252);
    PC := 10244;
    D.Invoke(D.Target(3),1);
    Exit;
  B10244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 32768);
    if v2=0 then begin D.Step(10470); goto B10470 end else begin D.Step(10251); goto B10251 end;
  B10251:
    D.ResultWord(184);
    PC := 10256;
    D.Invoke(D.Target(3),1);
    Exit;
  B10256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,15 and 31);
    D.ResultWord(v2);
    PC := 10262;
    D.Invoke(D.Target(3),2);
    Exit;
  B10262:
    D.ResultWord(35);
    PC := 10267;
    D.Invoke(D.Target(3),1);
    Exit;
  B10267:
    D.ResultWord(192);
    PC := 10272;
    D.Invoke(D.Target(3),1);
    Exit;
  B10272:
    D.ResultWord(185);
    PC := 10277;
    D.Invoke(D.Target(3),1);
    Exit;
  B10277:
    D.ResultWord(16384);
    PC := 10283;
    D.Invoke(D.Target(3),2);
    Exit;
  B10283:
    D.ResultWord(243);
    PC := 10288;
    D.Invoke(D.Target(3),1);
    Exit;
  B10288:
    D.ResultWord(165);
    PC := 10293;
    D.Invoke(D.Target(3),1);
    Exit;
  B10293:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10337); goto B10337 end else begin D.Step(10299); goto B10299 end;
  B10299:
    D.ResultWord(129);
    PC := 10304;
    D.Invoke(D.Target(3),1);
    Exit;
  B10304:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10311;
    D.Invoke(D.Target(3),1);
    Exit;
  B10311:
    D.ResultWord(2048);
    PC := 10317;
    D.Invoke(D.Target(3),2);
    Exit;
  B10317:
    D.ResultWord(129);
    PC := 10322;
    D.Invoke(D.Target(3),1);
    Exit;
  B10322:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10329;
    D.Invoke(D.Target(3),1);
    Exit;
  B10329:
    D.ResultWord(2048);
    PC := 10335;
    D.Invoke(D.Target(3),2);
    Exit;
  B10335:
    begin D.Step(10369); goto B10369 end;
  B10337:
    D.ResultWord(131);
    PC := 10342;
    D.Invoke(D.Target(3),1);
    Exit;
  B10342:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10349;
    D.Invoke(D.Target(3),1);
    Exit;
  B10349:
    D.ResultWord(8);
    PC := 10353;
    D.Invoke(D.Target(3),1);
    Exit;
  B10353:
    D.ResultWord(131);
    PC := 10358;
    D.Invoke(D.Target(3),1);
    Exit;
  B10358:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10365;
    D.Invoke(D.Target(3),1);
    Exit;
  B10365:
    D.ResultWord(8);
    PC := 10369;
    D.Invoke(D.Target(3),1);
    Exit;
  B10369:
    D.ResultWord(142);
    PC := 10374;
    D.Invoke(D.Target(3),1);
    Exit;
  B10374:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 10383;
    D.Invoke(D.Target(3),1);
    Exit;
  B10383:
    D.ResultWord(142);
    PC := 10388;
    D.Invoke(D.Target(3),1);
    Exit;
  B10388:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10395;
    D.Invoke(D.Target(3),1);
    Exit;
  B10395:
    D.ResultWord(129);
    PC := 10400;
    D.Invoke(D.Target(3),1);
    Exit;
  B10400:
    D.ResultWord(230);
    PC := 10405;
    D.Invoke(D.Target(3),1);
    Exit;
  B10405:
    D.ResultWord(32767);
    PC := 10411;
    D.Invoke(D.Target(3),2);
    Exit;
  B10411:
    D.ResultWord(129);
    PC := 10416;
    D.Invoke(D.Target(3),1);
    Exit;
  B10416:
    D.ResultWord(231);
    PC := 10421;
    D.Invoke(D.Target(3),1);
    Exit;
  B10421:
    D.ResultWord(32767);
    PC := 10427;
    D.Invoke(D.Target(3),2);
    Exit;
  B10427:
    D.ResultWord(72);
    PC := 10432;
    D.Invoke(D.Target(3),1);
    Exit;
  B10432:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10451); goto B10451 end else begin D.Step(10438); goto B10438 end;
  B10438:
    D.ResultWord(117);
    PC := 10443;
    D.Invoke(D.Target(3),1);
    Exit;
  B10443:
    v1 := -(28);
    D.ResultWord(v1);
    PC := 10449;
    D.Invoke(D.Target(3),1);
    Exit;
  B10449:
    begin D.Step(10462); goto B10462 end;
  B10451:
    D.ResultWord(117);
    PC := 10456;
    D.Invoke(D.Target(3),1);
    Exit;
  B10456:
    v1 := -(26);
    D.ResultWord(v1);
    PC := 10462;
    D.Invoke(D.Target(3),1);
    Exit;
  B10462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (32767);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(10485); goto B10485 end;
  B10470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(10485); goto B10485 end else begin D.Step(10475); goto B10475 end;
  B10475:
    D.ResultWord(51);
    PC := 10480;
    D.Invoke(D.Target(3),1);
    Exit;
  B10480:
    D.ResultWord(192);
    PC := 10485;
    D.Invoke(D.Target(3),1);
    Exit;
  B10485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(10537); goto B10537 end else begin D.Step(10490); goto B10490 end;
  B10490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(10516); goto B10516 end else begin D.Step(10495); goto B10495 end;
  B10495:
    D.ResultWord(185);
    PC := 10500;
    D.Invoke(D.Target(3),1);
    Exit;
  B10500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10504;
    D.Invoke(D.Target(3),2);
    Exit;
  B10504:
    D.ResultWord(242);
    PC := 10509;
    D.Invoke(D.Target(3),1);
    Exit;
  B10509:
    D.ResultWord(164);
    PC := 10514;
    D.Invoke(D.Target(3),1);
    Exit;
  B10514:
    begin D.Step(10537); goto B10537 end;
  B10516:
    D.ResultWord(185);
    PC := 10521;
    D.Invoke(D.Target(3),1);
    Exit;
  B10521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,1 and 31);
    D.ResultWord(v2);
    PC := 10527;
    D.Invoke(D.Target(3),2);
    Exit;
  B10527:
    D.ResultWord(242);
    PC := 10532;
    D.Invoke(D.Target(3),1);
    Exit;
  B10532:
    D.ResultWord(165);
    PC := 10537;
    D.Invoke(D.Target(3),1);
    Exit;
  B10537:
    D.ResultWord(31);
    PC := 10542;
    D.Invoke(D.Target(3),1);
    Exit;
  B10542:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(10554); goto B10554 end else begin D.Step(10551); goto B10551 end;
  B10551:
    D.Trap('TRAP 72');
    Exit;
  B10554:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B10555, B10559, B10564, B10567, B10579, B10589, B10597, B10602, B10611, B10616, B10625, B10630, B10635, B10640, B10645, B10654, B10659, B10666, B10671, B10676, B10681, B10686, B10691, B10696, B10700, B10705, B10710, B10716, B10721, B10726, B10731, B10736, B10742, B10747, B10749, B10754, B10759, B10764, B10770, B10775, B10780, B10786, B10791, B10798, B10804, B10809, B10816, B10822, B10824, B10829, B10836, B10840, B10845, B10852, B10856, B10861, B10870, B10875, B10882, B10887, B10892, B10898, B10903, B10908, B10914, B10919, B10925, B10930, B10936, B10938, B10943, B10949, B10954, B10959, B10964, B10969;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10555: goto B10555;
      10559: goto B10559;
      10564: goto B10564;
      10567: goto B10567;
      10579: goto B10579;
      10589: goto B10589;
      10597: goto B10597;
      10602: goto B10602;
      10611: goto B10611;
      10616: goto B10616;
      10625: goto B10625;
      10630: goto B10630;
      10635: goto B10635;
      10640: goto B10640;
      10645: goto B10645;
      10654: goto B10654;
      10659: goto B10659;
      10666: goto B10666;
      10671: goto B10671;
      10676: goto B10676;
      10681: goto B10681;
      10686: goto B10686;
      10691: goto B10691;
      10696: goto B10696;
      10700: goto B10700;
      10705: goto B10705;
      10710: goto B10710;
      10716: goto B10716;
      10721: goto B10721;
      10726: goto B10726;
      10731: goto B10731;
      10736: goto B10736;
      10742: goto B10742;
      10747: goto B10747;
      10749: goto B10749;
      10754: goto B10754;
      10759: goto B10759;
      10764: goto B10764;
      10770: goto B10770;
      10775: goto B10775;
      10780: goto B10780;
      10786: goto B10786;
      10791: goto B10791;
      10798: goto B10798;
      10804: goto B10804;
      10809: goto B10809;
      10816: goto B10816;
      10822: goto B10822;
      10824: goto B10824;
      10829: goto B10829;
      10836: goto B10836;
      10840: goto B10840;
      10845: goto B10845;
      10852: goto B10852;
      10856: goto B10856;
      10861: goto B10861;
      10870: goto B10870;
      10875: goto B10875;
      10882: goto B10882;
      10887: goto B10887;
      10892: goto B10892;
      10898: goto B10898;
      10903: goto B10903;
      10908: goto B10908;
      10914: goto B10914;
      10919: goto B10919;
      10925: goto B10925;
      10930: goto B10930;
      10936: goto B10936;
      10938: goto B10938;
      10943: goto B10943;
      10949: goto B10949;
      10954: goto B10954;
      10959: goto B10959;
      10964: goto B10964;
      10969: goto B10969;
    else D.Trap('invalid continuation') end;
  B10555:
    D.Reserve(4);
    D.ResultWord(2);
    PC := 10559;
    D.Enter(1,D.Frame^);
    Exit;
  B10559:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(10567); goto B10567 end else begin D.Step(10564); goto B10564 end;
  B10564:
    D.Trap('TRAP 72');
    Exit;
  B10567:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(10589); goto B10589 end else begin D.Step(10579); goto B10579 end;
  B10579:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(10597); goto B10597 end;
  B10589:
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(10597); goto B10597 end;
  B10597:
    D.ResultWord(139);
    PC := 10602;
    D.Invoke(D.Target(3),1);
    Exit;
  B10602:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+48);
    D.ResultWord(v3);
    PC := 10611;
    D.Invoke(D.Target(3),1);
    Exit;
  B10611:
    D.ResultWord(139);
    PC := 10616;
    D.Invoke(D.Target(3),1);
    Exit;
  B10616:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+56);
    D.ResultWord(v3);
    PC := 10625;
    D.Invoke(D.Target(3),1);
    Exit;
  B10625:
    D.ResultWord(89);
    PC := 10630;
    D.Invoke(D.Target(3),1);
    Exit;
  B10630:
    D.ResultWord(88);
    PC := 10635;
    D.Invoke(D.Target(3),1);
    Exit;
  B10635:
    D.ResultWord(30);
    PC := 10640;
    D.Invoke(D.Target(3),1);
    Exit;
  B10640:
    D.ResultWord(142);
    PC := 10645;
    D.Invoke(D.Target(3),1);
    Exit;
  B10645:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 10654;
    D.Invoke(D.Target(3),1);
    Exit;
  B10654:
    D.ResultWord(142);
    PC := 10659;
    D.Invoke(D.Target(3),1);
    Exit;
  B10659:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10666;
    D.Invoke(D.Target(3),1);
    Exit;
  B10666:
    D.ResultWord(252);
    PC := 10671;
    D.Invoke(D.Target(3),1);
    Exit;
  B10671:
    D.ResultWord(209);
    PC := 10676;
    D.Invoke(D.Target(3),1);
    Exit;
  B10676:
    D.ResultWord(224);
    PC := 10681;
    D.Invoke(D.Target(3),1);
    Exit;
  B10681:
    D.ResultWord(35);
    PC := 10686;
    D.Invoke(D.Target(3),1);
    Exit;
  B10686:
    D.ResultWord(201);
    PC := 10691;
    D.Invoke(D.Target(3),1);
    Exit;
  B10691:
    D.ResultWord(121);
    PC := 10696;
    D.Invoke(D.Target(3),1);
    Exit;
  B10696:
    D.ResultWord(5);
    PC := 10700;
    D.Invoke(D.Target(3),1);
    Exit;
  B10700:
    D.ResultWord(129);
    PC := 10705;
    D.Invoke(D.Target(3),1);
    Exit;
  B10705:
    D.ResultWord(225);
    PC := 10710;
    D.Invoke(D.Target(3),1);
    Exit;
  B10710:
    D.ResultWord(32767);
    PC := 10716;
    D.Invoke(D.Target(3),2);
    Exit;
  B10716:
    D.ResultWord(64);
    PC := 10721;
    D.Invoke(D.Target(3),1);
    Exit;
  B10721:
    D.ResultWord(35);
    PC := 10726;
    D.Invoke(D.Target(3),1);
    Exit;
  B10726:
    D.ResultWord(192);
    PC := 10731;
    D.Invoke(D.Target(3),1);
    Exit;
  B10731:
    D.ResultWord(116);
    PC := 10736;
    D.Invoke(D.Target(3),1);
    Exit;
  B10736:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10749); goto B10749 end else begin D.Step(10742); goto B10742 end;
  B10742:
    D.ResultWord(30);
    PC := 10747;
    D.Invoke(D.Target(3),1);
    Exit;
  B10747:
    begin D.Step(10754); goto B10754 end;
  B10749:
    D.ResultWord(28);
    PC := 10754;
    D.Invoke(D.Target(3),1);
    Exit;
  B10754:
    D.ResultWord(81);
    PC := 10759;
    D.Invoke(D.Target(3),1);
    Exit;
  B10759:
    D.ResultWord(185);
    PC := 10764;
    D.Invoke(D.Target(3),1);
    Exit;
  B10764:
    D.ResultWord(16384);
    PC := 10770;
    D.Invoke(D.Target(3),2);
    Exit;
  B10770:
    D.ResultWord(243);
    PC := 10775;
    D.Invoke(D.Target(3),1);
    Exit;
  B10775:
    D.ResultWord(165);
    PC := 10780;
    D.Invoke(D.Target(3),1);
    Exit;
  B10780:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10824); goto B10824 end else begin D.Step(10786); goto B10786 end;
  B10786:
    D.ResultWord(129);
    PC := 10791;
    D.Invoke(D.Target(3),1);
    Exit;
  B10791:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10798;
    D.Invoke(D.Target(3),1);
    Exit;
  B10798:
    D.ResultWord(2048);
    PC := 10804;
    D.Invoke(D.Target(3),2);
    Exit;
  B10804:
    D.ResultWord(129);
    PC := 10809;
    D.Invoke(D.Target(3),1);
    Exit;
  B10809:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10816;
    D.Invoke(D.Target(3),1);
    Exit;
  B10816:
    D.ResultWord(2048);
    PC := 10822;
    D.Invoke(D.Target(3),2);
    Exit;
  B10822:
    begin D.Step(10856); goto B10856 end;
  B10824:
    D.ResultWord(131);
    PC := 10829;
    D.Invoke(D.Target(3),1);
    Exit;
  B10829:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10836;
    D.Invoke(D.Target(3),1);
    Exit;
  B10836:
    D.ResultWord(8);
    PC := 10840;
    D.Invoke(D.Target(3),1);
    Exit;
  B10840:
    D.ResultWord(131);
    PC := 10845;
    D.Invoke(D.Target(3),1);
    Exit;
  B10845:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10852;
    D.Invoke(D.Target(3),1);
    Exit;
  B10852:
    D.ResultWord(8);
    PC := 10856;
    D.Invoke(D.Target(3),1);
    Exit;
  B10856:
    D.ResultWord(142);
    PC := 10861;
    D.Invoke(D.Target(3),1);
    Exit;
  B10861:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 10870;
    D.Invoke(D.Target(3),1);
    Exit;
  B10870:
    D.ResultWord(142);
    PC := 10875;
    D.Invoke(D.Target(3),1);
    Exit;
  B10875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 10882;
    D.Invoke(D.Target(3),1);
    Exit;
  B10882:
    D.ResultWord(129);
    PC := 10887;
    D.Invoke(D.Target(3),1);
    Exit;
  B10887:
    D.ResultWord(230);
    PC := 10892;
    D.Invoke(D.Target(3),1);
    Exit;
  B10892:
    D.ResultWord(32767);
    PC := 10898;
    D.Invoke(D.Target(3),2);
    Exit;
  B10898:
    D.ResultWord(129);
    PC := 10903;
    D.Invoke(D.Target(3),1);
    Exit;
  B10903:
    D.ResultWord(231);
    PC := 10908;
    D.Invoke(D.Target(3),1);
    Exit;
  B10908:
    D.ResultWord(32767);
    PC := 10914;
    D.Invoke(D.Target(3),2);
    Exit;
  B10914:
    D.ResultWord(72);
    PC := 10919;
    D.Invoke(D.Target(3),1);
    Exit;
  B10919:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10938); goto B10938 end else begin D.Step(10925); goto B10925 end;
  B10925:
    D.ResultWord(117);
    PC := 10930;
    D.Invoke(D.Target(3),1);
    Exit;
  B10930:
    v1 := -(28);
    D.ResultWord(v1);
    PC := 10936;
    D.Invoke(D.Target(3),1);
    Exit;
  B10936:
    begin D.Step(10949); goto B10949 end;
  B10938:
    D.ResultWord(117);
    PC := 10943;
    D.Invoke(D.Target(3),1);
    Exit;
  B10943:
    v1 := -(26);
    D.ResultWord(v1);
    PC := 10949;
    D.Invoke(D.Target(3),1);
    Exit;
  B10949:
    D.ResultWord(89);
    PC := 10954;
    D.Invoke(D.Target(3),1);
    Exit;
  B10954:
    D.ResultWord(242);
    PC := 10959;
    D.Invoke(D.Target(3),1);
    Exit;
  B10959:
    D.ResultWord(164);
    PC := 10964;
    D.Invoke(D.Target(3),1);
    Exit;
  B10964:
    D.ResultWord(31);
    PC := 10969;
    D.Invoke(D.Target(3),1);
    Exit;
  B10969:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B10974, B10976, B10981, B10984, B10989, B11001, B11006, B11011, B11016, B11021, B11026, B11031, B11036, B11041, B11043, B11048, B11053, B11058, B11063, B11068, B11073, B11078, B11083, B11088, B11092, B11097, B11102, B11106, B11111, B11115, B11120, B11125, B11130, B11135, B11139, B11144, B11149, B11158, B11161;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10974: goto B10974;
      10976: goto B10976;
      10981: goto B10981;
      10984: goto B10984;
      10989: goto B10989;
      11001: goto B11001;
      11006: goto B11006;
      11011: goto B11011;
      11016: goto B11016;
      11021: goto B11021;
      11026: goto B11026;
      11031: goto B11031;
      11036: goto B11036;
      11041: goto B11041;
      11043: goto B11043;
      11048: goto B11048;
      11053: goto B11053;
      11058: goto B11058;
      11063: goto B11063;
      11068: goto B11068;
      11073: goto B11073;
      11078: goto B11078;
      11083: goto B11083;
      11088: goto B11088;
      11092: goto B11092;
      11097: goto B11097;
      11102: goto B11102;
      11106: goto B11106;
      11111: goto B11111;
      11115: goto B11115;
      11120: goto B11120;
      11125: goto B11125;
      11130: goto B11130;
      11135: goto B11135;
      11139: goto B11139;
      11144: goto B11144;
      11149: goto B11149;
      11158: goto B11158;
      11161: goto B11161;
    else D.Trap('invalid continuation') end;
  B10974:
    D.ResultWord(2);
    PC := 10976;
    D.Enter(1,D.Frame^);
    Exit;
  B10976:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(10984); goto B10984 end else begin D.Step(10981); goto B10981 end;
  B10981:
    D.Trap('TRAP 72');
    Exit;
  B10984:
    D.ResultWord(30);
    PC := 10989;
    D.Invoke(D.Target(3),1);
    Exit;
  B10989:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(11043); goto B11043 end else begin D.Step(11001); goto B11001 end;
  B11001:
    D.ResultWord(139);
    PC := 11006;
    D.Invoke(D.Target(3),1);
    Exit;
  B11006:
    D.ResultWord(240);
    PC := 11011;
    D.Invoke(D.Target(3),1);
    Exit;
  B11011:
    D.ResultWord(142);
    PC := 11016;
    D.Invoke(D.Target(3),1);
    Exit;
  B11016:
    D.ResultWord(218);
    PC := 11021;
    D.Invoke(D.Target(3),1);
    Exit;
  B11021:
    D.ResultWord(139);
    PC := 11026;
    D.Invoke(D.Target(3),1);
    Exit;
  B11026:
    D.ResultWord(249);
    PC := 11031;
    D.Invoke(D.Target(3),1);
    Exit;
  B11031:
    D.ResultWord(142);
    PC := 11036;
    D.Invoke(D.Target(3),1);
    Exit;
  B11036:
    D.ResultWord(195);
    PC := 11041;
    D.Invoke(D.Target(3),1);
    Exit;
  B11041:
    begin D.Step(11083); goto B11083 end;
  B11043:
    D.ResultWord(139);
    PC := 11048;
    D.Invoke(D.Target(3),1);
    Exit;
  B11048:
    D.ResultWord(241);
    PC := 11053;
    D.Invoke(D.Target(3),1);
    Exit;
  B11053:
    D.ResultWord(142);
    PC := 11058;
    D.Invoke(D.Target(3),1);
    Exit;
  B11058:
    D.ResultWord(219);
    PC := 11063;
    D.Invoke(D.Target(3),1);
    Exit;
  B11063:
    D.ResultWord(139);
    PC := 11068;
    D.Invoke(D.Target(3),1);
    Exit;
  B11068:
    D.ResultWord(248);
    PC := 11073;
    D.Invoke(D.Target(3),1);
    Exit;
  B11073:
    D.ResultWord(142);
    PC := 11078;
    D.Invoke(D.Target(3),1);
    Exit;
  B11078:
    D.ResultWord(194);
    PC := 11083;
    D.Invoke(D.Target(3),1);
    Exit;
  B11083:
    D.ResultWord(181);
    PC := 11088;
    D.Invoke(D.Target(3),1);
    Exit;
  B11088:
    D.ResultWord(0);
    PC := 11092;
    D.Invoke(D.Target(3),1);
    Exit;
  B11092:
    D.ResultWord(252);
    PC := 11097;
    D.Invoke(D.Target(3),1);
    Exit;
  B11097:
    D.ResultWord(138);
    PC := 11102;
    D.Invoke(D.Target(3),1);
    Exit;
  B11102:
    D.ResultWord(12);
    PC := 11106;
    D.Invoke(D.Target(3),1);
    Exit;
  B11106:
    D.ResultWord(227);
    PC := 11111;
    D.Invoke(D.Target(3),1);
    Exit;
  B11111:
    D.ResultWord(5);
    PC := 11115;
    D.Invoke(D.Target(3),1);
    Exit;
  B11115:
    D.ResultWord(166);
    PC := 11120;
    D.Invoke(D.Target(3),1);
    Exit;
  B11120:
    D.ResultWord(116);
    PC := 11125;
    D.Invoke(D.Target(3),1);
    Exit;
  B11125:
    v1 := -(7);
    D.ResultWord(v1);
    PC := 11130;
    D.Invoke(D.Target(3),1);
    Exit;
  B11130:
    D.ResultWord(235);
    PC := 11135;
    D.Invoke(D.Target(3),1);
    Exit;
  B11135:
    D.ResultWord(1);
    PC := 11139;
    D.Invoke(D.Target(3),1);
    Exit;
  B11139:
    D.ResultWord(166);
    PC := 11144;
    D.Invoke(D.Target(3),1);
    Exit;
  B11144:
    D.ResultWord(31);
    PC := 11149;
    D.Invoke(D.Target(3),1);
    Exit;
  B11149:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(11161); goto B11161 end else begin D.Step(11158); goto B11158 end;
  B11158:
    D.Trap('TRAP 72');
    Exit;
  B11161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B11162;
  var v1: LongInt;
  begin
    case PC of
      11162: goto B11162;
    else D.Trap('invalid continuation') end;
  B11162:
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
    3281..3436: Routine39;
    3437..3711: Routine40;
    3718..3991: Routine41;
    3998..4131: Routine9;
    4135..4728: Routine3;
    4733..5008: Routine3_1;
    5009..5039: Routine5;
    5040..5204: Routine12;
    5205..5410: Routine42;
    5411..5411: Routine43;
    5488..5768: Routine6;
    5769..5872: Routine7;
    5873..5967: Routine8;
    5968..5990: Routine18;
    5991..5995: Routine19;
    5999..6049: Routine20;
    6050..6054: Routine10;
    6129..6280: Routine15;
    6281..6520: Routine44;
    6521..6772: Routine45;
    6773..7388: Routine21;
    7395..7772: Routine21_1;
    7773..7902: Routine46;
    7903..8122: Routine47;
    8123..8331: Routine48;
    8332..8360: Routine49;
    8364..8503: Routine26;
    8516..8730: Routine25;
    8731..9187: Routine22;
    9188..9646: Routine23;
    9647..9660: Routine11;
    9661..9900: Routine13;
    9901..10065: Routine24;
    10066..10069: Routine16;
    10070..10126: Routine14;
    10127..10554: Routine27;
    10555..10969: Routine28;
    10974..11161: Routine29;
    11162..11162: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
