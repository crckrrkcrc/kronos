unit ExAot30_mxPars;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from mx/mxPars.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init30(var Image: TCodeModule);
procedure Run30(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init30(var Image: TCodeModule);
  const DataBytes: array[0..1503] of Byte = (
    109,120,80,97,114,115,0,0,89,3,0,0,60,3,0,0,51,3,0,0,5,3,0,0,234,2,0,0,24,3,0,0,
    5,3,0,0,234,2,0,0,109,3,0,0,5,3,0,0,234,2,0,0,52,7,0,0,251,6,0,0,23,7,0,0,
    9,7,0,0,37,7,0,0,66,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,
    43,7,0,0,97,7,0,0,55,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,
    97,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,
    97,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,97,7,0,0,78,7,0,0,248,10,0,0,
    21,11,0,0,51,11,0,0,152,10,0,0,236,10,0,0,244,10,0,0,232,10,0,0,188,10,0,0,162,10,0,0,
    208,10,0,0,224,10,0,0,240,10,0,0,82,11,0,0,51,11,0,0,51,11,0,0,51,11,0,0,51,11,0,0,
    51,11,0,0,148,10,0,0,187,15,0,0,225,15,0,0,190,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,
    225,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,
    225,15,0,0,225,15,0,0,193,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,
    225,15,0,0,225,15,0,0,208,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,
    225,15,0,0,205,15,0,0,225,15,0,0,221,15,0,0,202,15,0,0,225,15,0,0,225,15,0,0,225,15,0,0,
    211,15,0,0,78,69,87,0,68,73,83,80,79,83,69,0,82,69,83,73,90,69,0,0,78,69,87,0,65,76,76,79,
    67,65,84,69,0,0,0,0,68,73,83,80,79,83,69,0,68,69,65,76,76,79,67,65,84,69,0,0,82,69,83,73,
    90,69,0,0,82,69,65,76,76,79,67,65,84,69,0,0,83,84,79,82,65,71,69,0,0,0,0,0,89,27,0,0,
    119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,114,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,
    119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,
    119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,
    119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,
    119,27,0,0,50,27,0,0,45,27,0,0,119,27,0,0,119,27,0,0,119,27,0,0,63,27,0,0,119,27,0,0,
    119,27,0,0,114,27,0,0,41,27,0,0,119,27,0,0,119,27,0,0,67,27,0,0,119,27,0,0,119,27,0,0,
    119,27,0,0,78,27,0,0,0,0,0,0,0,0,0,0,83,89,83,84,69,77,0,0,87,79,82,68,0,0,0,0,
    65,68,68,82,69,83,83,0,65,68,82,0,79,82,73,71,73,78,0,0,73,78,84,69,71,69,82,0,76,79,78,71,
    73,78,84,0,83,72,79,82,84,73,78,84,0,0,0,0,67,72,65,82,0,0,0,0,80,82,79,67,0,0,0,0,
    82,69,65,76,0,0,0,0,76,79,78,71,82,69,65,76,0,0,0,0,66,73,84,83,69,84,0,0,66,79,79,76,
    69,65,78,0,70,65,76,83,69,0,0,0,84,82,85,69,0,0,0,0,83,84,82,73,78,71,0,0,78,73,76,0,
    65,66,83,0,79,68,68,0,79,82,68,0,83,73,90,69,0,0,0,0,66,89,84,69,83,0,0,0,66,73,84,83,
    0,0,0,0,70,76,79,65,84,0,0,0,84,82,85,78,67,0,0,0,67,65,80,0,67,72,82,0,77,73,78,0,
    77,65,88,0,72,73,71,72,0,0,0,0,82,69,70,0,76,69,78,0,65,83,72,0,83,72,79,82,84,0,0,0,
    76,79,78,71,0,0,0,0,73,78,67,0,68,69,67,0,73,78,67,76,0,0,0,0,69,88,67,76,0,0,0,0,
    72,65,76,84,0,0,0,0,65,83,83,69,82,84,0,0,68,67,79,80,89,0,0,0,0,0,0,0,0,0,0,0,
    42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,92,110,0,
    116,101,120,116,112,111,115,61,37,100,46,37,100,32,32,32,32,0,0,0,115,121,61,34,37,115,34,0,115,121,61,37,
    115,32,91,37,100,93,0,0,92,110,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,
    42,42,42,42,42,42,42,92,110,0,0,0,77,111,100,117,108,97,32,88,32,32,118,48,46,57,57,51,32,47,48,51,
    45,78,111,118,45,57,49,47,0,0,0,0,78,33,0,0,86,31,0,0,158,31,0,0,210,32,0,0,68,1,0,0,
    84,1,0,0,58,8,0,0,131,1,0,0,215,1,0,0,3,2,0,0,171,2,0,0,121,3,0,0,90,4,0,0,
    10,4,0,0,63,4,0,0,205,4,0,0,250,4,0,0,75,5,0,0,227,6,0,0,165,5,0,0,14,6,0,0,
    123,6,0,0,163,6,0,0,124,7,0,0,170,7,0,0,222,7,0,0,95,8,0,0,114,10,0,0,111,8,0,0,
    148,8,0,0,203,8,0,0,5,9,0,0,52,9,0,0,39,10,0,0,208,9,0,0,99,11,0,0,163,11,0,0,
    250,11,0,0,33,12,0,0,141,15,0,0,74,12,0,0,110,12,0,0,207,12,0,0,8,13,0,0,209,14,0,0,
    127,14,0,0,90,13,0,0,244,13,0,0,148,13,0,0,226,14,0,0,234,15,0,0,184,16,0,0,68,17,0,0,
    33,17,0,0,188,17,0,0,83,18,0,0,30,18,0,0,127,18,0,0,15,27,0,0,61,19,0,0,252,19,0,0,
    169,19,0,0,16,20,0,0,220,20,0,0,153,21,0,0,184,23,0,0,10,25,0,0,74,25,0,0,153,25,0,0,
    31,26,0,0,78,26,0,0,226,26,0,0,190,27,0,0,228,27,0,0,251,29,0,0,18,29,0,0,67,29,0,0,
    81,29,0,0,121,29,0,0,154,29,0,0,220,32,0,0,6,0,0,0,16,0,0,0,3,0,0,0,16,0,0,0);

  begin with Image do begin
    Name := 'mxPars'; Path := Name+'.pas';
    Pool := 291; Procs := 81; Code := Procs;
    Multi := 2; Extra := 32;
    Globals := 22; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 29;
    Imports[1].Target := 26;
    Imports[2].Target := 25;
    Imports[3].Target := 27;
    Imports[4].Target := 23;
    Imports[5].Target := 52;
  end end;

procedure Run30(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B324, B332, B336, B339;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      324: goto B324;
      332: goto B332;
      336: goto B336;
      339: goto B339;
    else D.Trap('invalid continuation') end;
  B324:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(336); goto B336 end else begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 336;
    D.Invoke(D.Target(3),5);
    Exit;
  B336:
    PC := 339;
    D.Invoke(D.Target(3),3);
    Exit;
  B339:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B340, B344, B352, B353, B355, B360, B371, B376, B381, B382, B385;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      340: goto B340;
      344: goto B344;
      352: goto B352;
      353: goto B353;
      355: goto B355;
      360: goto B360;
      371: goto B371;
      376: goto B376;
      381: goto B381;
      382: goto B382;
      385: goto B385;
    else D.Trap('invalid continuation') end;
  B340:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(344); goto B344 end;
  B344:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 29);
    if v2=0 then begin D.Step(353); goto B353 end else begin D.Step(352); goto B352 end;
  B352:
    D.ReturnFrame();
    Exit;
  B353:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(376); goto B376 end else begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(376); goto B376 end else begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(355); goto B355 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(382); goto B382 end else begin D.Step(381); goto B381 end;
  B381:
    D.ReturnFrame();
    Exit;
  B382:
    PC := 385;
    D.Invoke(D.Target(3),3);
    Exit;
  B385:
    begin D.Step(344); goto B344 end;
  end;
  procedure Routine7;
  label B387, B396, B401, B407, B415, B420, B428, B435, B438, B446, B451, B452, B463, B468, B470;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      387: goto B387;
      396: goto B396;
      401: goto B401;
      407: goto B407;
      415: goto B415;
      420: goto B420;
      428: goto B428;
      435: goto B435;
      438: goto B438;
      446: goto B446;
      451: goto B451;
      452: goto B452;
      463: goto B463;
      468: goto B468;
      470: goto B470;
    else D.Trap('invalid continuation') end;
  B387:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 <> 31);
    if v3=0 then begin D.Step(407); goto B407 end else begin D.Step(396); goto B396 end;
  B396:
    D.ResultWord(31);
    PC := 401;
    D.Invoke(D.Target(3),5);
    Exit;
  B401:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v2);
    PC := 415;
    D.Invoke(D.Target(4),12);
    Exit;
  B415:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    PC := 420;
    D.Invoke(D.Target(3),3);
    Exit;
  B420:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 38);
    if v2=0 then begin D.Step(470); goto B470 end else begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 = 7);
    if v4=0 then begin D.Step(470); goto B470 end else begin D.Step(435); goto B435 end;
  B435:
    PC := 438;
    D.Invoke(D.Target(3),3);
    Exit;
  B438:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(452); goto B452 end else begin D.Step(446); goto B446 end;
  B446:
    D.ResultWord(31);
    PC := 451;
    D.Invoke(D.Target(3),5);
    Exit;
  B451:
    D.ReturnFrame();
    Exit;
  B452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 463;
    D.Invoke(D.Target(4),14);
    Exit;
  B463:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    PC := 468;
    D.Invoke(D.Target(3),3);
    Exit;
  B468:
    begin D.Step(420); goto B420 end;
  B470:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B471, B478, B483, B491, B501, B503, B508, B513;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      471: goto B471;
      478: goto B478;
      483: goto B483;
      491: goto B491;
      501: goto B501;
      503: goto B503;
      508: goto B508;
      513: goto B513;
    else D.Trap('invalid continuation') end;
  B471:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(513); goto B513 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 17);
    if v4=0 then begin D.Step(508); goto B508 end else begin D.Step(491); goto B491 end;
  B491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.ExternalWord(D.Target(3),5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 501;
    D.Invoke(D.Target(4),13);
    Exit;
  B501:
    v1 := D.Argument();
    if v1=0 then begin D.Step(508); goto B508 end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B508:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(478); goto B478 end;
  B513:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B515, B530, B535, B537, B544, B545, B550, B553, B555, B560, B568, B571, B573, B576, B581, B589, B594, B597, B599, B607, B610, B618, B623, B624, B632, B635, B637, B645, B648, B653, B656, B662, B670, B677, B680, B682;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      515: goto B515;
      530: goto B530;
      535: goto B535;
      537: goto B537;
      544: goto B544;
      545: goto B545;
      550: goto B550;
      553: goto B553;
      555: goto B555;
      560: goto B560;
      568: goto B568;
      571: goto B571;
      573: goto B573;
      576: goto B576;
      581: goto B581;
      589: goto B589;
      594: goto B594;
      597: goto B597;
      599: goto B599;
      607: goto B607;
      610: goto B610;
      618: goto B618;
      623: goto B623;
      624: goto B624;
      632: goto B632;
      635: goto B635;
      637: goto B637;
      645: goto B645;
      648: goto B648;
      653: goto B653;
      656: goto B656;
      662: goto B662;
      670: goto B670;
      677: goto B677;
      680: goto B680;
      682: goto B682;
    else D.Trap('invalid continuation') end;
  B515:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 <> 31);
    if v3=0 then begin D.Step(545); goto B545 end else begin D.Step(530); goto B530 end;
  B530:
    D.ResultWord(27);
    PC := 535;
    D.Invoke(D.Target(3),4);
    Exit;
  B535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 537;
    D.Enter(6,D.Frame^);
    Exit;
  B537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 544;
    D.Invoke(D.Target(6),1);
    Exit;
  B544:
    D.ReturnFrame();
    Exit;
  B545:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(573); goto B573 end else begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 553;
    D.Enter(8,D.Frame^);
    Exit;
  B553:
    v1 := D.Argument();
    if v1=0 then begin D.Step(573); goto B573 end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 560;
    D.Invoke(D.Target(6),1);
    Exit;
  B560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 568;
    D.Invoke(D.Target(6),23);
    Exit;
  B568:
    PC := 571;
    D.Invoke(D.Target(3),3);
    Exit;
  B571:
    begin D.Step(581); goto B581 end;
  B573:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 576;
    D.Enter(7,D.Frame^);
    Exit;
  B576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 581;
    D.Invoke(D.Target(6),1);
    Exit;
  B581:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 37);
    if v2=0 then begin D.Step(599); goto B599 end else begin D.Step(589); goto B589 end;
  B589:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 594;
    D.Invoke(D.Target(6),20);
    Exit;
  B594:
    PC := 597;
    D.Invoke(D.Target(3),3);
    Exit;
  B597:
    begin D.Step(581); goto B581 end;
  B599:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 38);
    if v2=0 then begin D.Step(637); goto B637 end else begin D.Step(607); goto B607 end;
  B607:
    PC := 610;
    D.Invoke(D.Target(3),3);
    Exit;
  B610:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(624); goto B624 end else begin D.Step(618); goto B618 end;
  B618:
    D.ResultWord(31);
    PC := 623;
    D.Invoke(D.Target(3),5);
    Exit;
  B623:
    D.ReturnFrame();
    Exit;
  B624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 632;
    D.Invoke(D.Target(6),23);
    Exit;
  B632:
    PC := 635;
    D.Invoke(D.Target(3),3);
    Exit;
  B635:
    begin D.Step(581); goto B581 end;
  B637:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 40);
    if v2=0 then begin D.Step(682); goto B682 end else begin D.Step(645); goto B645 end;
  B645:
    PC := 648;
    D.Invoke(D.Target(3),3);
    Exit;
  B648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 653;
    D.Invoke(D.Target(6),21);
    Exit;
  B653:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 656;
    D.Enter(6,D.Frame^);
    Exit;
  B656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 662;
    D.Invoke(D.Target(6),22);
    Exit;
  B662:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(677); goto B677 end else begin D.Step(670); goto B670 end;
  B670:
    D.Words[D.ExternalAddress(D.Target(3),2)] := 40;
    begin D.Step(581); goto B581 end;
  B677:
    D.ResultWord(41);
    PC := 680;
    D.Enter(4,D.Frame^);
    Exit;
  B680:
    begin D.Step(581); goto B581 end;
  B682:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B683, B695, B701, B709, B712, B720, B723, B727, B730, B732, B735, B743, B746, B749, B753, B761, B764, B767, B771, B773, B776, B780, B783, B786, B790, B792, B795, B799, B807, B810, B813, B817, B819, B822, B826, B828, B831, B835, B838, B841, B845, B848, B851, B855, B857, B860, B864, B867, B870, B874, B876, B877, B880, B883, B888;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      683: goto B683;
      695: goto B695;
      701: goto B701;
      709: goto B709;
      712: goto B712;
      720: goto B720;
      723: goto B723;
      727: goto B727;
      730: goto B730;
      732: goto B732;
      735: goto B735;
      743: goto B743;
      746: goto B746;
      749: goto B749;
      753: goto B753;
      761: goto B761;
      764: goto B764;
      767: goto B767;
      771: goto B771;
      773: goto B773;
      776: goto B776;
      780: goto B780;
      783: goto B783;
      786: goto B786;
      790: goto B790;
      792: goto B792;
      795: goto B795;
      799: goto B799;
      807: goto B807;
      810: goto B810;
      813: goto B813;
      817: goto B817;
      819: goto B819;
      822: goto B822;
      826: goto B826;
      828: goto B828;
      831: goto B831;
      835: goto B835;
      838: goto B838;
      841: goto B841;
      845: goto B845;
      848: goto B848;
      851: goto B851;
      855: goto B855;
      857: goto B857;
      860: goto B860;
      864: goto B864;
      867: goto B867;
      870: goto B870;
      874: goto B874;
      876: goto B876;
      877: goto B877;
      880: goto B880;
      883: goto B883;
      888: goto B888;
    else D.Trap('invalid continuation') end;
  B683:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 695;
    D.Invoke(D.Target(6),31);
    Exit;
  B695:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(732); goto B732 end else begin D.Step(701); goto B701 end;
  B701:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(883); goto B883 end else begin D.Step(709); goto B709 end;
  B709:
    PC := 712;
    D.Invoke(D.Target(3),3);
    Exit;
  B712:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 43);
    if v2=0 then begin D.Step(727); goto B727 end else begin D.Step(720); goto B720 end;
  B720:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 723;
    D.Enter(6,D.Frame^);
    Exit;
  B723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 727;
    D.Invoke(D.Target(6),33);
    Exit;
  B727:
    D.ResultWord(43);
    PC := 730;
    D.Enter(4,D.Frame^);
    Exit;
  B730:
    begin D.Step(883); goto B883 end;
  B732:
    D.ResultWord(42);
    PC := 735;
    D.Enter(4,D.Frame^);
    Exit;
  B735:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := Ord((v2>=0) and (v2<=10));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(876); goto B876 end else begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B746:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 749;
    D.Enter(9,D.Frame^);
    Exit;
  B749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 753;
    D.Invoke(D.Target(6),33);
    Exit;
  B753:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(880); goto B880 end else begin D.Step(761); goto B761 end;
  B761:
    PC := 764;
    D.Invoke(D.Target(3),3);
    Exit;
  B764:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 767;
    D.Enter(6,D.Frame^);
    Exit;
  B767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 771;
    D.Invoke(D.Target(6),33);
    Exit;
  B771:
    begin D.Step(880); goto B880 end;
  B773:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 776;
    D.Enter(9,D.Frame^);
    Exit;
  B776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 780;
    D.Invoke(D.Target(6),33);
    Exit;
  B780:
    D.ResultWord(46);
    PC := 783;
    D.Enter(4,D.Frame^);
    Exit;
  B783:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 786;
    D.Enter(6,D.Frame^);
    Exit;
  B786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 790;
    D.Invoke(D.Target(6),33);
    Exit;
  B790:
    begin D.Step(880); goto B880 end;
  B792:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 795;
    D.Enter(6,D.Frame^);
    Exit;
  B795:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 799;
    D.Invoke(D.Target(6),33);
    Exit;
  B799:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(880); goto B880 end else begin D.Step(807); goto B807 end;
  B807:
    PC := 810;
    D.Invoke(D.Target(3),3);
    Exit;
  B810:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 813;
    D.Enter(6,D.Frame^);
    Exit;
  B813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 817;
    D.Invoke(D.Target(6),33);
    Exit;
  B817:
    begin D.Step(880); goto B880 end;
  B819:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 822;
    D.Enter(9,D.Frame^);
    Exit;
  B822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 826;
    D.Invoke(D.Target(6),33);
    Exit;
  B826:
    begin D.Step(880); goto B880 end;
  B828:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 831;
    D.Enter(9,D.Frame^);
    Exit;
  B831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 835;
    D.Invoke(D.Target(6),33);
    Exit;
  B835:
    D.ResultWord(46);
    PC := 838;
    D.Enter(4,D.Frame^);
    Exit;
  B838:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 841;
    D.Enter(6,D.Frame^);
    Exit;
  B841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 845;
    D.Invoke(D.Target(6),33);
    Exit;
  B845:
    D.ResultWord(46);
    PC := 848;
    D.Enter(4,D.Frame^);
    Exit;
  B848:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 851;
    D.Enter(6,D.Frame^);
    Exit;
  B851:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 855;
    D.Invoke(D.Target(6),33);
    Exit;
  B855:
    begin D.Step(880); goto B880 end;
  B857:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 860;
    D.Enter(6,D.Frame^);
    Exit;
  B860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 864;
    D.Invoke(D.Target(6),33);
    Exit;
  B864:
    D.ResultWord(46);
    PC := 867;
    D.Enter(4,D.Frame^);
    Exit;
  B867:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 870;
    D.Enter(9,D.Frame^);
    Exit;
  B870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 874;
    D.Invoke(D.Target(6),33);
    Exit;
  B874:
    begin D.Step(880); goto B880 end;
  B876:
    v1 := D.Argument();
    begin D.Step(877); goto B877 end;
  B877:
    D.Trap('TRAP 72');
    Exit;
  B880:
    D.ResultWord(43);
    PC := 883;
    D.Enter(4,D.Frame^);
    Exit;
  B883:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 888;
    D.Invoke(D.Target(6),32);
    Exit;
  B888:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B889, B900, B906, B908, B910, B915, B922, B925, B929, B931, B938, B941, B945, B947, B953, B956, B962, B966, B968, B973, B976, B980, B983, B986, B992, B996, B998, B1004, B1007, B1011, B1014, B1017, B1021, B1023, B1026, B1030, B1033;
  var v1, v2: LongInt;
  begin
    case PC of
      889: goto B889;
      900: goto B900;
      906: goto B906;
      908: goto B908;
      910: goto B910;
      915: goto B915;
      922: goto B922;
      925: goto B925;
      929: goto B929;
      931: goto B931;
      938: goto B938;
      941: goto B941;
      945: goto B945;
      947: goto B947;
      953: goto B953;
      956: goto B956;
      962: goto B962;
      966: goto B966;
      968: goto B968;
      973: goto B973;
      976: goto B976;
      980: goto B980;
      983: goto B983;
      986: goto B986;
      992: goto B992;
      996: goto B996;
      998: goto B998;
      1004: goto B1004;
      1007: goto B1007;
      1011: goto B1011;
      1014: goto B1014;
      1017: goto B1017;
      1021: goto B1021;
      1023: goto B1023;
      1026: goto B1026;
      1030: goto B1030;
      1033: goto B1033;
    else D.Trap('invalid continuation') end;
  B889:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.ResultWord(42);
    PC := 900;
    D.Enter(4,D.Frame^);
    Exit;
  B900:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 17);
    if v2=0 then begin D.Step(910); goto B910 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 908;
    D.Enter(6,D.Frame^);
    Exit;
  B908:
    begin D.Step(1030); goto B1030 end;
  B910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 915;
    D.Invoke(D.Target(6),31);
    Exit;
  B915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(8630) shr (v1 and 31)));
    if v2=0 then begin D.Step(931); goto B931 end else begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 925;
    D.Enter(6,D.Frame^);
    Exit;
  B925:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 929;
    D.Invoke(D.Target(6),33);
    Exit;
  B929:
    begin D.Step(1026); goto B1026 end;
  B931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(40449) shr (v1 and 31)));
    if v2=0 then begin D.Step(947); goto B947 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 941;
    D.Enter(9,D.Frame^);
    Exit;
  B941:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 945;
    D.Invoke(D.Target(6),33);
    Exit;
  B945:
    begin D.Step(1026); goto B1026 end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(72) shr (v1 and 31)));
    if v2=0 then begin D.Step(968); goto B968 end else begin D.Step(953); goto B953 end;
  B953:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 956;
    D.Enter(7,D.Frame^);
    Exit;
  B956:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 962;
    D.Invoke(D.Target(6),1);
    Exit;
  B962:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 966;
    D.Invoke(D.Target(6),33);
    Exit;
  B966:
    begin D.Step(1026); goto B1026 end;
  B968:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 14);
    if v2=0 then begin D.Step(998); goto B998 end else begin D.Step(973); goto B973 end;
  B973:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 976;
    D.Enter(9,D.Frame^);
    Exit;
  B976:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 980;
    D.Invoke(D.Target(6),33);
    Exit;
  B980:
    D.ResultWord(46);
    PC := 983;
    D.Enter(4,D.Frame^);
    Exit;
  B983:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 986;
    D.Enter(7,D.Frame^);
    Exit;
  B986:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 992;
    D.Invoke(D.Target(6),1);
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 996;
    D.Invoke(D.Target(6),33);
    Exit;
  B996:
    begin D.Step(1026); goto B1026 end;
  B998:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 16);
    if v2=0 then begin D.Step(1023); goto B1023 end else begin D.Step(1004); goto B1004 end;
  B1004:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1007;
    D.Enter(6,D.Frame^);
    Exit;
  B1007:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1011;
    D.Invoke(D.Target(6),33);
    Exit;
  B1011:
    D.ResultWord(46);
    PC := 1014;
    D.Enter(4,D.Frame^);
    Exit;
  B1014:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1017;
    D.Enter(6,D.Frame^);
    Exit;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1021;
    D.Invoke(D.Target(6),33);
    Exit;
  B1021:
    begin D.Step(1026); goto B1026 end;
  B1023:
    D.Trap('TRAP 72');
    Exit;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1030;
    D.Invoke(D.Target(6),32);
    Exit;
  B1030:
    D.ResultWord(43);
    PC := 1033;
    D.Enter(4,D.Frame^);
    Exit;
  B1033:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1034, B1042, B1051, B1057, B1060, B1062, B1065, B1070, B1078, B1081, B1083, B1086;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1034: goto B1034;
      1042: goto B1042;
      1051: goto B1051;
      1057: goto B1057;
      1060: goto B1060;
      1062: goto B1062;
      1065: goto B1065;
      1070: goto B1070;
      1078: goto B1078;
      1081: goto B1081;
      1083: goto B1083;
      1086: goto B1086;
    else D.Trap('invalid continuation') end;
  B1034:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 1042;
    D.Invoke(D.Target(6),28);
    Exit;
  B1042:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 43);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1083); goto B1083 end else begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(1062); goto B1062 end else begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1060;
    D.Enter(9,D.Frame^);
    Exit;
  B1060:
    begin D.Step(1065); goto B1065 end;
  B1062:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1065;
    D.Enter(6,D.Frame^);
    Exit;
  B1065:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1070;
    D.Invoke(D.Target(6),29);
    Exit;
  B1070:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(1083); goto B1083 end else begin D.Step(1078); goto B1078 end;
  B1078:
    PC := 1081;
    D.Invoke(D.Target(3),3);
    Exit;
  B1081:
    begin D.Step(1042); goto B1042 end;
  B1083:
    PC := 1086;
    D.Invoke(D.Target(6),30);
    Exit;
  B1086:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1087, B1093, B1094, B1101, B1104, B1107, B1108, B1113;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1087: goto B1087;
      1093: goto B1093;
      1094: goto B1094;
      1101: goto B1101;
      1104: goto B1104;
      1107: goto B1107;
      1108: goto B1108;
      1113: goto B1113;
    else D.Trap('invalid continuation') end;
  B1087:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1093); goto B1093 end;
  B1093:
    D.ReturnFrame();
    Exit;
  B1094:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord((Cardinal(1)<32) and Odd(Cardinal(v3) shr (1 and 31)));
    if v4=0 then begin D.Step(1108); goto B1108 end else begin D.Step(1101); goto B1101 end;
  B1101:
    PC := 1104;
    D.Invoke(D.Target(6),28);
    Exit;
  B1104:
    PC := 1107;
    D.Invoke(D.Target(6),30);
    Exit;
  B1107:
    D.ReturnFrame();
    Exit;
  B1108:
    D.ResultWord(49);
    PC := 1113;
    D.Invoke(D.Target(3),4);
    Exit;
  B1113:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1114, B1127, B1128, B1129, B1132, B1140, B1141, B1144, B1145, B1147, B1150, B1155, B1160, B1162, B1166, B1169, B1171, B1177, B1179, B1182, B1183, B1189, B1192, B1194, B1197, B1202, B1205, B1208, B1216, B1219, B1221, B1224, B1225, B1228;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1114: goto B1114;
      1127: goto B1127;
      1128: goto B1128;
      1129: goto B1129;
      1132: goto B1132;
      1140: goto B1140;
      1141: goto B1141;
      1144: goto B1144;
      1145: goto B1145;
      1147: goto B1147;
      1150: goto B1150;
      1155: goto B1155;
      1160: goto B1160;
      1162: goto B1162;
      1166: goto B1166;
      1169: goto B1169;
      1171: goto B1171;
      1177: goto B1177;
      1179: goto B1179;
      1182: goto B1182;
      1183: goto B1183;
      1189: goto B1189;
      1192: goto B1192;
      1194: goto B1194;
      1197: goto B1197;
      1202: goto B1202;
      1205: goto B1205;
      1208: goto B1208;
      1216: goto B1216;
      1219: goto B1219;
      1221: goto B1221;
      1224: goto B1224;
      1225: goto B1225;
      1228: goto B1228;
    else D.Trap('invalid continuation') end;
  B1114:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 <> 42);
    if v3=0 then begin D.Step(1129); goto B1129 end else begin D.Step(1127); goto B1127 end;
  B1127:
    PC := 1128;
    D.Enter(14,D.Frame^);
    Exit;
  B1128:
    D.ReturnFrame();
    Exit;
  B1129:
    PC := 1132;
    D.Invoke(D.Target(3),3);
    Exit;
  B1132:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(1145); goto B1145 end else begin D.Step(1140); goto B1140 end;
  B1140:
    PC := 1141;
    D.Enter(14,D.Frame^);
    Exit;
  B1141:
    PC := 1144;
    D.Invoke(D.Target(3),3);
    Exit;
  B1144:
    D.ReturnFrame();
    Exit;
  B1145:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(1147); goto B1147 end;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1162); goto B1162 end else begin D.Step(1150); goto B1150 end;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1162); goto B1162 end else begin D.Step(1155); goto B1155 end;
  B1155:
    D.ResultWord(49);
    PC := 1160;
    D.Invoke(D.Target(3),4);
    Exit;
  B1160:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1162); goto B1162 end;
  B1162:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1171); goto B1171 end else begin D.Step(1166); goto B1166 end;
  B1166:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1169;
    D.Enter(6,D.Frame^);
    Exit;
  B1169:
    begin D.Step(1202); goto B1202 end;
  B1171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(1183); goto B1183 end else begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1179;
    D.Enter(13,D.Frame^);
    Exit;
  B1179:
    D.ResultWord(43);
    PC := 1182;
    D.Enter(4,D.Frame^);
    Exit;
  B1182:
    D.ReturnFrame();
    Exit;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1189); goto B1189 end;
  B1189:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1192;
    D.Enter(9,D.Frame^);
    Exit;
  B1192:
    begin D.Step(1197); goto B1197 end;
  B1194:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1197;
    D.Enter(6,D.Frame^);
    Exit;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1202;
    D.Invoke(D.Target(6),27);
    Exit;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1208); goto B1208 end else begin D.Step(1205); goto B1205 end;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1208); goto B1208 end;
  B1208:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(1221); goto B1221 end else begin D.Step(1216); goto B1216 end;
  B1216:
    PC := 1219;
    D.Invoke(D.Target(3),3);
    Exit;
  B1219:
    begin D.Step(1147); goto B1147 end;
  B1221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1224); goto B1224 end;
  B1224:
    PC := 1225;
    D.Enter(14,D.Frame^);
    Exit;
  B1225:
    D.ResultWord(43);
    PC := 1228;
    D.Enter(4,D.Frame^);
    Exit;
  B1228:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1229, B1241, B1242, B1245, B1254, B1257, B1265, B1268, B1270, B1273;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1229: goto B1229;
      1241: goto B1241;
      1242: goto B1242;
      1245: goto B1245;
      1254: goto B1254;
      1257: goto B1257;
      1265: goto B1265;
      1268: goto B1268;
      1270: goto B1270;
      1273: goto B1273;
    else D.Trap('invalid continuation') end;
  B1229:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 42);
    if v2=0 then begin D.Step(1242); goto B1242 end else begin D.Step(1241); goto B1241 end;
  B1241:
    D.ReturnFrame();
    Exit;
  B1242:
    PC := 1245;
    D.Invoke(D.Target(3),3);
    Exit;
  B1245:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 43);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1257;
    D.Enter(6,D.Frame^);
    Exit;
  B1257:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1265); goto B1265 end;
  B1265:
    PC := 1268;
    D.Invoke(D.Target(3),3);
    Exit;
  B1268:
    begin D.Step(1245); goto B1245 end;
  B1270:
    PC := 1273;
    D.Invoke(D.Target(3),3);
    Exit;
  B1273:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1274, B1285, B1287, B1292, B1295, B1296, B1301, B1305, B1306, B1312, B1318, B1324, B1329, B1331, B1335, B1340, B1341, B1342, B1346, B1349, B1354;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1274: goto B1274;
      1285: goto B1285;
      1287: goto B1287;
      1292: goto B1292;
      1295: goto B1295;
      1296: goto B1296;
      1301: goto B1301;
      1305: goto B1305;
      1306: goto B1306;
      1312: goto B1312;
      1318: goto B1318;
      1324: goto B1324;
      1329: goto B1329;
      1331: goto B1331;
      1335: goto B1335;
      1340: goto B1340;
      1341: goto B1341;
      1342: goto B1342;
      1346: goto B1346;
      1349: goto B1349;
      1354: goto B1354;
    else D.Trap('invalid continuation') end;
  B1274:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1285;
    D.Invoke(D.Target(6),9);
    Exit;
  B1285:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1287); goto B1287 end;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1295;
    D.Enter(10,D.Frame^);
    Exit;
  B1295:
    D.ReturnFrame();
    Exit;
  B1296:
    D.ResultWord(46);
    PC := 1301;
    D.Invoke(D.Target(3),4);
    Exit;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1305;
    D.Enter(11,D.Frame^);
    Exit;
  B1305:
    D.ReturnFrame();
    Exit;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1312;
    D.Invoke(D.Target(6),7);
    Exit;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 12);
    if v3=0 then begin D.Step(1342); goto B1342 end else begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(1331); goto B1331 end else begin D.Step(1324); goto B1324 end;
  B1324:
    D.ResultWord(46);
    PC := 1329;
    D.Invoke(D.Target(3),4);
    Exit;
  B1329:
    begin D.Step(1340); goto B1340 end;
  B1331:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1335); goto B1335 end;
  B1335:
    D.ResultWord(35);
    PC := 1340;
    D.Invoke(D.Target(3),4);
    Exit;
  B1340:
    PC := 1341;
    D.Enter(15,D.Frame^);
    Exit;
  B1341:
    D.ReturnFrame();
    Exit;
  B1342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1346;
    D.Invoke(D.Target(6),25);
    Exit;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1349;
    D.Enter(12,D.Frame^);
    Exit;
  B1349:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1354;
    D.Invoke(D.Target(6),26);
    Exit;
  B1354:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1355, B1367, B1369, B1374, B1377, B1378, B1383, B1387, B1394, B1395, B1402, B1408, B1414, B1419, B1421, B1425, B1430, B1431, B1432, B1437, B1440, B1444;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1355: goto B1355;
      1367: goto B1367;
      1369: goto B1369;
      1374: goto B1374;
      1377: goto B1377;
      1378: goto B1378;
      1383: goto B1383;
      1387: goto B1387;
      1394: goto B1394;
      1395: goto B1395;
      1402: goto B1402;
      1408: goto B1408;
      1414: goto B1414;
      1419: goto B1419;
      1421: goto B1421;
      1425: goto B1425;
      1430: goto B1430;
      1431: goto B1431;
      1432: goto B1432;
      1437: goto B1437;
      1440: goto B1440;
      1444: goto B1444;
    else D.Trap('invalid continuation') end;
  B1355:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1367;
    D.Invoke(D.Target(6),9);
    Exit;
  B1367:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1395); goto B1395 end else begin D.Step(1369); goto B1369 end;
  B1369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1378); goto B1378 end else begin D.Step(1374); goto B1374 end;
  B1374:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1377;
    D.Enter(11,D.Frame^);
    Exit;
  B1377:
    D.ReturnFrame();
    Exit;
  B1378:
    D.ResultWord(39);
    PC := 1383;
    D.Invoke(D.Target(3),4);
    Exit;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1387;
    D.Enter(10,D.Frame^);
    Exit;
  B1387:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1394;
    D.Invoke(D.Target(6),1);
    Exit;
  B1394:
    D.ReturnFrame();
    Exit;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1402;
    D.Invoke(D.Target(6),7);
    Exit;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 13);
    if v3=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1408); goto B1408 end;
  B1408:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1414); goto B1414 end;
  B1414:
    D.ResultWord(39);
    PC := 1419;
    D.Invoke(D.Target(3),4);
    Exit;
  B1419:
    begin D.Step(1430); goto B1430 end;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1425); goto B1425 end;
  B1425:
    D.ResultWord(50);
    PC := 1430;
    D.Invoke(D.Target(3),4);
    Exit;
  B1430:
    PC := 1431;
    D.Enter(15,D.Frame^);
    Exit;
  B1431:
    D.ReturnFrame();
    Exit;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1437;
    D.Invoke(D.Target(6),25);
    Exit;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1440;
    D.Enter(12,D.Frame^);
    Exit;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1444;
    D.Invoke(D.Target(6),26);
    Exit;
  B1444:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1445, B1457, B1460, B1468, B1471, B1477, B1478, B1481, B1489, B1492, B1495, B1503, B1505, B1512, B1520, B1523, B1525, B1533, B1536, B1538, B1543, B1549;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1445: goto B1445;
      1457: goto B1457;
      1460: goto B1460;
      1468: goto B1468;
      1471: goto B1471;
      1477: goto B1477;
      1478: goto B1478;
      1481: goto B1481;
      1489: goto B1489;
      1492: goto B1492;
      1495: goto B1495;
      1503: goto B1503;
      1505: goto B1505;
      1512: goto B1512;
      1520: goto B1520;
      1523: goto B1523;
      1525: goto B1525;
      1533: goto B1533;
      1536: goto B1536;
      1538: goto B1538;
      1543: goto B1543;
      1549: goto B1549;
    else D.Trap('invalid continuation') end;
  B1445:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1457;
    D.Invoke(D.Target(6),16);
    Exit;
  B1457:
    PC := 1460;
    D.Invoke(D.Target(3),3);
    Exit;
  B1460:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1478); goto B1478 end else begin D.Step(1468); goto B1468 end;
  B1468:
    PC := 1471;
    D.Invoke(D.Target(3),3);
    Exit;
  B1471:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1477;
    D.Invoke(D.Target(6),19);
    Exit;
  B1477:
    D.ReturnFrame();
    Exit;
  B1478:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1481;
    D.Enter(6,D.Frame^);
    Exit;
  B1481:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 47);
    if v2=0 then begin D.Step(1505); goto B1505 end else begin D.Step(1489); goto B1489 end;
  B1489:
    PC := 1492;
    D.Invoke(D.Target(3),3);
    Exit;
  B1492:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1495;
    D.Enter(6,D.Frame^);
    Exit;
  B1495:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1503;
    D.Invoke(D.Target(6),18);
    Exit;
  B1503:
    begin D.Step(1512); goto B1512 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1512;
    D.Invoke(D.Target(6),17);
    Exit;
  B1512:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1520); goto B1520 end;
  B1520:
    PC := 1523;
    D.Invoke(D.Target(3),3);
    Exit;
  B1523:
    begin D.Step(1543); goto B1543 end;
  B1525:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1533); goto B1533 end;
  B1533:
    PC := 1536;
    D.Invoke(D.Target(3),3);
    Exit;
  B1536:
    begin D.Step(1478); goto B1478 end;
  B1538:
    D.ResultWord(45);
    PC := 1543;
    D.Invoke(D.Target(3),5);
    Exit;
  B1543:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1549;
    D.Invoke(D.Target(6),19);
    Exit;
  B1549:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1550, B1565, B1570, B1578, B1579, B1582, B1588, B1590, B1593, B1603, B1611, B1614, B1616, B1624, B1627, B1629, B1634, B1644, B1650, B1658;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1550: goto B1550;
      1565: goto B1565;
      1570: goto B1570;
      1578: goto B1578;
      1579: goto B1579;
      1582: goto B1582;
      1588: goto B1588;
      1590: goto B1590;
      1593: goto B1593;
      1603: goto B1603;
      1611: goto B1611;
      1614: goto B1614;
      1616: goto B1616;
      1624: goto B1624;
      1627: goto B1627;
      1629: goto B1629;
      1634: goto B1634;
      1644: goto B1644;
      1650: goto B1650;
      1658: goto B1658;
    else D.Trap('invalid continuation') end;
  B1550:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 <> 44);
    if v3=0 then begin D.Step(1579); goto B1579 end else begin D.Step(1565); goto B1565 end;
  B1565:
    D.ResultWord(44);
    PC := 1570;
    D.Invoke(D.Target(3),5);
    Exit;
  B1570:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1578;
    D.Invoke(D.Target(6),1);
    Exit;
  B1578:
    D.ReturnFrame();
    Exit;
  B1579:
    PC := 1582;
    D.Invoke(D.Target(3),3);
    Exit;
  B1582:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1588;
    D.Invoke(D.Target(6),4);
    Exit;
  B1588:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1590); goto B1590 end;
  B1590:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1593;
    D.Enter(6,D.Frame^);
    Exit;
  B1593:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1603;
    D.Invoke(D.Target(6),6);
    Exit;
  B1603:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1616); goto B1616 end else begin D.Step(1611); goto B1611 end;
  B1611:
    PC := 1614;
    D.Invoke(D.Target(3),3);
    Exit;
  B1614:
    begin D.Step(1634); goto B1634 end;
  B1616:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(1629); goto B1629 end else begin D.Step(1624); goto B1624 end;
  B1624:
    PC := 1627;
    D.Invoke(D.Target(3),3);
    Exit;
  B1627:
    begin D.Step(1590); goto B1590 end;
  B1629:
    D.ResultWord(45);
    PC := 1634;
    D.Invoke(D.Target(3),5);
    Exit;
  B1634:
    v1 := D.ExternalWord(D.Target(4),7);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1644;
    D.Invoke(D.Target(4),36);
    Exit;
  B1644:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1650;
    D.Invoke(D.Target(4),30);
    Exit;
  B1650:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1658;
    D.Invoke(D.Target(6),5);
    Exit;
  B1658:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1659, B1675, B1683, B1698;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1659: goto B1659;
      1675: goto B1675;
      1683: goto B1683;
      1698: goto B1698;
    else D.Trap('invalid continuation') end;
  B1659:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(4),7);
    v2 := D.ExternalWord(D.Target(3),8);
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1675;
    D.Invoke(D.Target(4),36);
    Exit;
  B1675:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(4),8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1683;
    D.Invoke(D.Target(4),30);
    Exit;
  B1683:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(3),7);
    v6 := D.ExternalWord(D.Target(3),8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(255);
    D.ResultWord(v6);
    PC := 1698;
    D.Invoke(D.Target(6),3);
    Exit;
  B1698:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1699, B1706, B1714, B1720, B1722, B1725, B1728, B1731, B1738, B1739, B1743, B1744, B1752, B1755, B1756, B1762;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1699: goto B1699;
      1706: goto B1706;
      1714: goto B1714;
      1720: goto B1720;
      1722: goto B1722;
      1725: goto B1725;
      1728: goto B1728;
      1731: goto B1731;
      1738: goto B1738;
      1739: goto B1739;
      1743: goto B1743;
      1744: goto B1744;
      1752: goto B1752;
      1755: goto B1755;
      1756: goto B1756;
      1762: goto B1762;
    else D.Trap('invalid continuation') end;
  B1699:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1706;
    D.Enter(9,D.Frame^);
    Exit;
  B1706:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1714); goto B1714 end;
  B1714:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1720;
    D.Invoke(D.Target(6),8);
    Exit;
  B1720:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1739); goto B1739 end else begin D.Step(1722); goto B1722 end;
  B1722:
    PC := 1725;
    D.Invoke(D.Target(3),3);
    Exit;
  B1725:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1728;
    D.Enter(6,D.Frame^);
    Exit;
  B1728:
    D.ResultWord(43);
    PC := 1731;
    D.Enter(4,D.Frame^);
    Exit;
  B1731:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1738;
    D.Invoke(D.Target(6),13);
    Exit;
  B1738:
    D.ReturnFrame();
    Exit;
  B1739:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1743;
    D.Enter(17,D.Frame^);
    Exit;
  B1743:
    D.ReturnFrame();
    Exit;
  B1744:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 44);
    if v2=0 then begin D.Step(1756); goto B1756 end else begin D.Step(1752); goto B1752 end;
  B1752:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1755;
    D.Enter(19,v1);
    Exit;
  B1755:
    D.ReturnFrame();
    Exit;
  B1756:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1762;
    D.Invoke(D.Target(6),24);
    Exit;
  B1762:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1763, B1784, B1787, B1797, B1800, B1801, B1811, B1814, B1815, B1825, B1828, B1829, B1831, B1834, B1835, B1838, B1840, B1843, B1844, B1846, B1847, B1855, B1857, B1858, B1861, B1864, B1869, B1870, B1873, B1876, B1879, B1883, B1887, B1888, B1889, B1894, B1906, B1915;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1763: goto B1763;
      1784: goto B1784;
      1787: goto B1787;
      1797: goto B1797;
      1800: goto B1800;
      1801: goto B1801;
      1811: goto B1811;
      1814: goto B1814;
      1815: goto B1815;
      1825: goto B1825;
      1828: goto B1828;
      1829: goto B1829;
      1831: goto B1831;
      1834: goto B1834;
      1835: goto B1835;
      1838: goto B1838;
      1840: goto B1840;
      1843: goto B1843;
      1844: goto B1844;
      1846: goto B1846;
      1847: goto B1847;
      1855: goto B1855;
      1857: goto B1857;
      1858: goto B1858;
      1861: goto B1861;
      1864: goto B1864;
      1869: goto B1869;
      1870: goto B1870;
      1873: goto B1873;
      1876: goto B1876;
      1879: goto B1879;
      1883: goto B1883;
      1887: goto B1887;
      1888: goto B1888;
      1889: goto B1889;
      1894: goto B1894;
      1906: goto B1906;
      1915: goto B1915;
    else D.Trap('invalid continuation') end;
  B1763:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+13;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := LongInt(Int64(v3) - (31));
    v5 := Ord((v4>=0) and (v4<=33));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1888); goto B1888 end else begin D.Step(1784); goto B1784 end;
  B1784:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),7);
    v3 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1797;
    D.Invoke(D.Target(6),2);
    Exit;
  B1797:
    PC := 1800;
    D.Invoke(D.Target(3),3);
    Exit;
  B1800:
    D.ReturnFrame();
    Exit;
  B1801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),8);
    v3 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1811;
    D.Invoke(D.Target(6),2);
    Exit;
  B1811:
    PC := 1814;
    D.Invoke(D.Target(3),3);
    Exit;
  B1814:
    D.ReturnFrame();
    Exit;
  B1815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),11);
    v3 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1825;
    D.Invoke(D.Target(6),2);
    Exit;
  B1825:
    PC := 1828;
    D.Invoke(D.Target(3),3);
    Exit;
  B1828:
    D.ReturnFrame();
    Exit;
  B1829:
    PC := 1831;
    D.Enter(21,D.Frame^);
    Exit;
  B1831:
    PC := 1834;
    D.Invoke(D.Target(3),3);
    Exit;
  B1834:
    D.ReturnFrame();
    Exit;
  B1835:
    PC := 1838;
    D.Invoke(D.Target(3),3);
    Exit;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1840;
    D.Enter(6,D.Frame^);
    Exit;
  B1840:
    D.ResultWord(43);
    PC := 1843;
    D.Enter(4,D.Frame^);
    Exit;
  B1843:
    D.ReturnFrame();
    Exit;
  B1844:
    PC := 1846;
    D.Enter(22,D.Frame^);
    Exit;
  B1846:
    D.ReturnFrame();
    Exit;
  B1847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),12);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1855;
    D.Invoke(D.Target(6),1);
    Exit;
  B1855:
    PC := 1857;
    D.Enter(19,D.Frame^);
    Exit;
  B1857:
    D.ReturnFrame();
    Exit;
  B1858:
    PC := 1861;
    D.Invoke(D.Target(3),3);
    Exit;
  B1861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1864;
    D.Enter(18,D.Frame^);
    Exit;
  B1864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1869;
    D.Invoke(D.Target(6),11);
    Exit;
  B1869:
    D.ReturnFrame();
    Exit;
  B1870:
    PC := 1873;
    D.Invoke(D.Target(3),3);
    Exit;
  B1873:
    D.ResultWord(52);
    PC := 1876;
    D.Enter(4,D.Frame^);
    Exit;
  B1876:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1879;
    D.Enter(7,D.Frame^);
    Exit;
  B1879:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1883;
    D.Invoke(D.Target(4),21);
    Exit;
  B1883:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1887;
    D.Enter(20,D.Frame^);
    Exit;
  B1887:
    D.ReturnFrame();
    Exit;
  B1888:
    v1 := D.Argument();
    begin D.Step(1889); goto B1889 end;
  B1889:
    D.ResultWord(26);
    PC := 1894;
    D.Invoke(D.Target(3),4);
    Exit;
  B1894:
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 43;
    D.Words[D.Check(Int64(v1)+1)] := 25;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1906;
    D.Enter(5,D.Frame^);
    Exit;
  B1906:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1915;
    D.Invoke(D.Target(6),1);
    Exit;
  B1915:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1916, B1932, B1935, B1940, B1947, B1953, B1959;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1916: goto B1916;
      1932: goto B1932;
      1935: goto B1935;
      1940: goto B1940;
      1947: goto B1947;
      1953: goto B1953;
      1959: goto B1959;
    else D.Trap('invalid continuation') end;
  B1916:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v6 = 55);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1932;
    D.Invoke(D.Target(6),61);
    Exit;
  B1932:
    PC := 1935;
    D.Invoke(D.Target(3),3);
    Exit;
  B1935:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    PC := 1940;
    D.IndirectCall();
    Exit;
  B1940:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1953); goto B1953 end else begin D.Step(1947); goto B1947 end;
  B1947:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1953;
    D.Enter(23,D.Frame^);
    Exit;
  B1953:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 1959;
    D.Invoke(D.Target(6),62);
    Exit;
  B1959:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1962, B1970, B1981, B1984, B1988, B1995, B1997, B2003, B2011, B2013;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1962: goto B1962;
      1970: goto B1970;
      1981: goto B1981;
      1984: goto B1984;
      1988: goto B1988;
      1995: goto B1995;
      1997: goto B1997;
      2003: goto B2003;
      2011: goto B2011;
      2013: goto B2013;
    else D.Trap('invalid continuation') end;
  B1962:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1970;
    D.Enter(18,D.Frame^);
    Exit;
  B1970:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(59264) shr (v1 and 31)));
    if v2=0 then begin D.Step(1997); goto B1997 end else begin D.Step(1981); goto B1981 end;
  B1981:
    PC := 1984;
    D.Invoke(D.Target(3),3);
    Exit;
  B1984:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1988;
    D.Enter(18,D.Frame^);
    Exit;
  B1988:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1995;
    D.Invoke(D.Target(6),10);
    Exit;
  B1995:
    begin D.Step(1970); goto B1970 end;
  B1997:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 55);
    if v2=0 then begin D.Step(2013); goto B2013 end else begin D.Step(2003); goto B2003 end;
  B2003:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,18);
    D.ResultWord(v1);
    D.ResultWord(55);
    D.ResultWord(v2);
    PC := 2011;
    D.Enter(23,D.Frame^);
    Exit;
  B2011:
    begin D.Step(1970); goto B1970 end;
  B2013:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2014, B2026, B2029, B2032, B2034, B2041, B2044, B2047, B2052, B2054, B2057, B2065, B2073, B2075, B2084, B2087, B2089, B2092, B2096, B2103, B2105;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2014: goto B2014;
      2026: goto B2026;
      2029: goto B2029;
      2032: goto B2032;
      2034: goto B2034;
      2041: goto B2041;
      2044: goto B2044;
      2047: goto B2047;
      2052: goto B2052;
      2054: goto B2054;
      2057: goto B2057;
      2065: goto B2065;
      2073: goto B2073;
      2075: goto B2075;
      2084: goto B2084;
      2087: goto B2087;
      2089: goto B2089;
      2092: goto B2092;
      2096: goto B2096;
      2103: goto B2103;
      2105: goto B2105;
    else D.Trap('invalid continuation') end;
  B2014:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(2034); goto B2034 end else begin D.Step(2026); goto B2026 end;
  B2026:
    PC := 2029;
    D.Invoke(D.Target(3),3);
    Exit;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2032;
    D.Enter(24,D.Frame^);
    Exit;
  B2032:
    begin D.Step(2057); goto B2057 end;
  B2034:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 11);
    if v2=0 then begin D.Step(2054); goto B2054 end else begin D.Step(2041); goto B2041 end;
  B2041:
    PC := 2044;
    D.Invoke(D.Target(3),3);
    Exit;
  B2044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2047;
    D.Enter(24,D.Frame^);
    Exit;
  B2047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2052;
    D.Invoke(D.Target(6),12);
    Exit;
  B2052:
    begin D.Step(2057); goto B2057 end;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2057;
    D.Enter(24,D.Frame^);
    Exit;
  B2057:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(2075); goto B2075 end else begin D.Step(2065); goto B2065 end;
  B2065:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,24);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(v2);
    PC := 2073;
    D.Enter(23,D.Frame^);
    Exit;
  B2073:
    begin D.Step(2057); goto B2057 end;
  B2075:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 12);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2087); goto B2087 end end else begin D.Step(2084); goto B2084 end;
  B2084:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 11);
    D.ResultWord(v2);
    begin D.Step(2087); goto B2087 end;
  B2087:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2105); goto B2105 end else begin D.Step(2089); goto B2089 end;
  B2089:
    PC := 2092;
    D.Invoke(D.Target(3),3);
    Exit;
  B2092:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2096;
    D.Enter(24,D.Frame^);
    Exit;
  B2096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2103;
    D.Invoke(D.Target(6),10);
    Exit;
  B2103:
    begin D.Step(2057); goto B2057 end;
  B2105:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2106, B2114, B2122, B2129, B2133, B2140, B2142;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2106: goto B2106;
      2114: goto B2114;
      2122: goto B2122;
      2129: goto B2129;
      2133: goto B2133;
      2140: goto B2140;
      2142: goto B2142;
    else D.Trap('invalid continuation') end;
  B2106:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2114;
    D.Enter(25,D.Frame^);
    Exit;
  B2114:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(127) shr (v1 and 31)));
    if v2=0 then begin D.Step(2142); goto B2142 end else begin D.Step(2122); goto B2122 end;
  B2122:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 2129;
    D.Invoke(D.Target(3),3);
    Exit;
  B2129:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2133;
    D.Enter(25,D.Frame^);
    Exit;
  B2133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2140;
    D.Invoke(D.Target(6),10);
    Exit;
  B2140:
    begin D.Step(2114); goto B2114 end;
  B2142:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2143, B2152, B2158;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2143: goto B2143;
      2152: goto B2152;
      2158: goto B2158;
    else D.Trap('invalid continuation') end;
  B2143:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 2152;
    D.Enter(6,D.Frame^);
    Exit;
  B2152:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2158;
    D.Invoke(D.Target(6),14);
    Exit;
  B2158:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2159, B2168, B2176, B2179, B2183, B2186, B2191, B2192, B2195;
  var v1, v2: LongInt;
  begin
    case PC of
      2159: goto B2159;
      2168: goto B2168;
      2176: goto B2176;
      2179: goto B2179;
      2183: goto B2183;
      2186: goto B2186;
      2191: goto B2191;
      2192: goto B2192;
      2195: goto B2195;
    else D.Trap('invalid continuation') end;
  B2159:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2168;
    D.Enter(9,D.Frame^);
    Exit;
  B2168:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 48);
    if v2=0 then begin D.Step(2192); goto B2192 end else begin D.Step(2176); goto B2176 end;
  B2176:
    PC := 2179;
    D.Invoke(D.Target(3),3);
    Exit;
  B2179:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2183;
    D.Invoke(D.Target(6),34);
    Exit;
  B2183:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2186;
    D.Enter(6,D.Frame^);
    Exit;
  B2186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2191;
    D.Invoke(D.Target(6),35);
    Exit;
  B2191:
    D.ReturnFrame();
    Exit;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2195;
    D.Enter(16,D.Frame^);
    Exit;
  B2195:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2196, B2203, B2207, B2210, B2212, B2220, B2223, B2226, B2228, B2230, B2238, B2241, B2244, B2247, B2250;
  var v1, v2: LongInt;
  begin
    case PC of
      2196: goto B2196;
      2203: goto B2203;
      2207: goto B2207;
      2210: goto B2210;
      2212: goto B2212;
      2220: goto B2220;
      2223: goto B2223;
      2226: goto B2226;
      2228: goto B2228;
      2230: goto B2230;
      2238: goto B2238;
      2241: goto B2241;
      2244: goto B2244;
      2247: goto B2247;
      2250: goto B2250;
    else D.Trap('invalid continuation') end;
  B2196:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2203;
    D.Enter(6,D.Frame^);
    Exit;
  B2203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2207;
    D.Invoke(D.Target(6),50);
    Exit;
  B2207:
    D.ResultWord(62);
    PC := 2210;
    D.Enter(4,D.Frame^);
    Exit;
  B2210:
    PC := 2212;
    D.Enter(27,D.Frame^);
    Exit;
  B2212:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 26);
    if v2=0 then begin D.Step(2230); goto B2230 end else begin D.Step(2220); goto B2220 end;
  B2220:
    PC := 2223;
    D.Invoke(D.Target(6),51);
    Exit;
  B2223:
    PC := 2226;
    D.Invoke(D.Target(3),3);
    Exit;
  B2226:
    PC := 2228;
    D.Enter(27,D.Frame^);
    Exit;
  B2228:
    begin D.Step(2247); goto B2247 end;
  B2230:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(2247); goto B2247 end else begin D.Step(2238); goto B2238 end;
  B2238:
    PC := 2241;
    D.Invoke(D.Target(6),51);
    Exit;
  B2241:
    PC := 2244;
    D.Invoke(D.Target(3),3);
    Exit;
  B2244:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2247;
    D.Enter(29,v1);
    Exit;
  B2247:
    PC := 2250;
    D.Invoke(D.Target(6),52);
    Exit;
  B2250:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2251, B2260, B2263, B2269, B2279, B2282, B2284, B2287, B2291, B2296, B2299, B2308;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2251: goto B2251;
      2260: goto B2260;
      2263: goto B2263;
      2269: goto B2269;
      2279: goto B2279;
      2282: goto B2282;
      2284: goto B2284;
      2287: goto B2287;
      2291: goto B2291;
      2296: goto B2296;
      2299: goto B2299;
      2308: goto B2308;
    else D.Trap('invalid continuation') end;
  B2251:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 2260;
    D.Invoke(D.Target(3),3);
    Exit;
  B2260:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2263;
    D.Enter(9,D.Frame^);
    Exit;
  B2263:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2269;
    D.Invoke(D.Target(4),1);
    Exit;
  B2269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2279;
    D.Invoke(D.Target(6),65);
    Exit;
  B2279:
    D.ResultWord(51);
    PC := 2282;
    D.Enter(4,D.Frame^);
    Exit;
  B2282:
    PC := 2284;
    D.Enter(27,D.Frame^);
    Exit;
  B2284:
    D.ResultWord(29);
    PC := 2287;
    D.Enter(4,D.Frame^);
    Exit;
  B2287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2291;
    D.Invoke(D.Target(6),66);
    Exit;
  B2291:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2299); goto B2299 end else begin D.Step(2296); goto B2296 end;
  B2296:
    D.Trap('TRAP 72');
    Exit;
  B2299:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(10);
    PC := 2308;
    D.Invoke(D.Target(2),8);
    Exit;
  B2308:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2309, B2316, B2324, B2329, B2330, B2339, B2342, B2343, B2346, B2355;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2309: goto B2309;
      2316: goto B2316;
      2324: goto B2324;
      2329: goto B2329;
      2330: goto B2330;
      2339: goto B2339;
      2342: goto B2342;
      2343: goto B2343;
      2346: goto B2346;
      2355: goto B2355;
    else D.Trap('invalid continuation') end;
  B2309:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 2316;
    D.Invoke(D.Target(3),3);
    Exit;
  B2316:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(2330); goto B2330 end else begin D.Step(2324); goto B2324 end;
  B2324:
    D.ResultWord(53);
    PC := 2329;
    D.Invoke(D.Target(3),4);
    Exit;
  B2329:
    D.ReturnFrame();
    Exit;
  B2330:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 13);
    if v4=0 then begin D.Step(2343); goto B2343 end else begin D.Step(2339); goto B2339 end;
  B2339:
    PC := 2342;
    D.Invoke(D.Target(6),59);
    Exit;
  B2342:
    D.ReturnFrame();
    Exit;
  B2343:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2346;
    D.Enter(6,D.Frame^);
    Exit;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2355;
    D.Invoke(D.Target(6),60);
    Exit;
  B2355:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2356, B2367, B2379, B2384, B2388, B2391, B2393, B2398, B2402, B2409, B2413, B2418, B2420, B2426, B2431, B2437, B2442, B2451, B2454, B2457, B2460, B2464, B2467, B2470, B2474, B2482, B2485, B2488, B2492, B2495, B2498, B2500, B2503, B2506;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2356: goto B2356;
      2367: goto B2367;
      2379: goto B2379;
      2384: goto B2384;
      2388: goto B2388;
      2391: goto B2391;
      2393: goto B2393;
      2398: goto B2398;
      2402: goto B2402;
      2409: goto B2409;
      2413: goto B2413;
      2418: goto B2418;
      2420: goto B2420;
      2426: goto B2426;
      2431: goto B2431;
      2437: goto B2437;
      2442: goto B2442;
      2451: goto B2451;
      2454: goto B2454;
      2457: goto B2457;
      2460: goto B2460;
      2464: goto B2464;
      2467: goto B2467;
      2470: goto B2470;
      2474: goto B2474;
      2482: goto B2482;
      2485: goto B2485;
      2488: goto B2488;
      2492: goto B2492;
      2495: goto B2495;
      2498: goto B2498;
      2500: goto B2500;
      2503: goto B2503;
      2506: goto B2506;
    else D.Trap('invalid continuation') end;
  B2356:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    PC := 2367;
    D.Invoke(D.Target(3),3);
    Exit;
  B2367:
    v1 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 <> 31);
    if v3=0 then begin D.Step(2388); goto B2388 end else begin D.Step(2379); goto B2379 end;
  B2379:
    D.ResultWord(31);
    PC := 2384;
    D.Invoke(D.Target(3),5);
    Exit;
  B2384:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2398); goto B2398 end;
  B2388:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2391;
    D.Enter(8,D.Frame^);
    Exit;
  B2391:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2398); goto B2398 end else begin D.Step(2393); goto B2393 end;
  B2393:
    D.ResultWord(27);
    PC := 2398;
    D.Invoke(D.Target(3),4);
    Exit;
  B2398:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2402;
    D.Invoke(D.Target(4),12);
    Exit;
  B2402:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2420); goto B2420 end else begin D.Step(2409); goto B2409 end;
  B2409:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(2442); goto B2442 end else begin D.Step(2413); goto B2413 end;
  B2413:
    D.ResultWord(27);
    PC := 2418;
    D.Invoke(D.Target(3),4);
    Exit;
  B2418:
    begin D.Step(2442); goto B2442 end;
  B2420:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(2431); goto B2431 end else begin D.Step(2426); goto B2426 end;
  B2426:
    D.ResultWord(76);
    PC := 2431;
    D.Invoke(D.Target(3),4);
    Exit;
  B2431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(2442); goto B2442 end else begin D.Step(2437); goto B2437 end;
  B2437:
    D.ResultWord(75);
    PC := 2442;
    D.Invoke(D.Target(3),4);
    Exit;
  B2442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 2451;
    D.Invoke(D.Target(6),44);
    Exit;
  B2451:
    PC := 2454;
    D.Invoke(D.Target(3),3);
    Exit;
  B2454:
    D.ResultWord(48);
    PC := 2457;
    D.Enter(4,D.Frame^);
    Exit;
  B2457:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2460;
    D.Enter(6,D.Frame^);
    Exit;
  B2460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2464;
    D.Invoke(D.Target(6),45);
    Exit;
  B2464:
    D.ResultWord(54);
    PC := 2467;
    D.Enter(4,D.Frame^);
    Exit;
  B2467:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2470;
    D.Enter(6,D.Frame^);
    Exit;
  B2470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2474;
    D.Invoke(D.Target(6),46);
    Exit;
  B2474:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(2492); goto B2492 end else begin D.Step(2482); goto B2482 end;
  B2482:
    PC := 2485;
    D.Invoke(D.Target(3),3);
    Exit;
  B2485:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2488;
    D.Enter(6,D.Frame^);
    Exit;
  B2488:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2492;
    D.Invoke(D.Target(6),47);
    Exit;
  B2492:
    PC := 2495;
    D.Invoke(D.Target(6),48);
    Exit;
  B2495:
    D.ResultWord(51);
    PC := 2498;
    D.Enter(4,D.Frame^);
    Exit;
  B2498:
    PC := 2500;
    D.Enter(27,D.Frame^);
    Exit;
  B2500:
    PC := 2503;
    D.Invoke(D.Target(6),49);
    Exit;
  B2503:
    D.ResultWord(29);
    PC := 2506;
    D.Enter(4,D.Frame^);
    Exit;
  B2506:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2512, B2516, B2524, B2527, B2531, B2538, B2540, B2545, B2553, B2556, B2558, B2566, B2571, B2574, B2576, B2584, B2592, B2595, B2598;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2512: goto B2512;
      2516: goto B2516;
      2524: goto B2524;
      2527: goto B2527;
      2531: goto B2531;
      2538: goto B2538;
      2540: goto B2540;
      2545: goto B2545;
      2553: goto B2553;
      2556: goto B2556;
      2558: goto B2558;
      2566: goto B2566;
      2571: goto B2571;
      2574: goto B2574;
      2576: goto B2576;
      2584: goto B2584;
      2592: goto B2592;
      2595: goto B2595;
      2598: goto B2598;
    else D.Trap('invalid continuation') end;
  B2512:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 2516;
    D.Enter(6,D.Frame^);
    Exit;
  B2516:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 47);
    if v2=0 then begin D.Step(2540); goto B2540 end else begin D.Step(2524); goto B2524 end;
  B2524:
    PC := 2527;
    D.Invoke(D.Target(3),3);
    Exit;
  B2527:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 2531;
    D.Enter(6,D.Frame^);
    Exit;
  B2531:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2538;
    D.Invoke(D.Target(6),55);
    Exit;
  B2538:
    begin D.Step(2545); goto B2545 end;
  B2540:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2545;
    D.Invoke(D.Target(6),54);
    Exit;
  B2545:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(2558); goto B2558 end else begin D.Step(2553); goto B2553 end;
  B2553:
    PC := 2556;
    D.Invoke(D.Target(3),3);
    Exit;
  B2556:
    begin D.Step(2512); goto B2512 end;
  B2558:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 39);
    if v2=0 then begin D.Step(2571); goto B2571 end else begin D.Step(2566); goto B2566 end;
  B2566:
    D.ResultWord(39);
    PC := 2571;
    D.Invoke(D.Target(3),5);
    Exit;
  B2571:
    PC := 2574;
    D.Invoke(D.Target(3),3);
    Exit;
  B2574:
    PC := 2576;
    D.Enter(27,D.Frame^);
    Exit;
  B2576:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 26);
    if v2=0 then begin D.Step(2595); goto B2595 end else begin D.Step(2584); goto B2584 end;
  B2584:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 29);
    if v2=0 then begin D.Step(2595); goto B2595 end else begin D.Step(2592); goto B2592 end;
  B2592:
    D.ResultWord(30);
    PC := 2595;
    D.Enter(4,D.Frame^);
    Exit;
  B2595:
    PC := 2598;
    D.Invoke(D.Target(6),56);
    Exit;
  B2598:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2599, B2608, B2611, B2614, B2618, B2626, B2634, B2642, B2645, B2647, B2649, B2651, B2659, B2662, B2665, B2667, B2670, B2673;
  var v1, v2: LongInt;
  begin
    case PC of
      2599: goto B2599;
      2608: goto B2608;
      2611: goto B2611;
      2614: goto B2614;
      2618: goto B2618;
      2626: goto B2626;
      2634: goto B2634;
      2642: goto B2642;
      2645: goto B2645;
      2647: goto B2647;
      2649: goto B2649;
      2651: goto B2651;
      2659: goto B2659;
      2662: goto B2662;
      2665: goto B2665;
      2667: goto B2667;
      2670: goto B2670;
      2673: goto B2673;
    else D.Trap('invalid continuation') end;
  B2599:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 2608;
    D.Invoke(D.Target(3),3);
    Exit;
  B2608:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2611;
    D.Enter(6,D.Frame^);
    Exit;
  B2611:
    D.ResultWord(52);
    PC := 2614;
    D.Enter(4,D.Frame^);
    Exit;
  B2614:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2618;
    D.Invoke(D.Target(6),53);
    Exit;
  B2618:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 29);
    if v2=0 then begin D.Step(2651); goto B2651 end else begin D.Step(2626); goto B2626 end;
  B2626:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 26);
    if v2=0 then begin D.Step(2651); goto B2651 end else begin D.Step(2634); goto B2634 end;
  B2634:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(2647); goto B2647 end else begin D.Step(2642); goto B2642 end;
  B2642:
    PC := 2645;
    D.Invoke(D.Target(3),3);
    Exit;
  B2645:
    begin D.Step(2618); goto B2618 end;
  B2647:
    PC := 2649;
    D.Enter(34,D.Frame^);
    Exit;
  B2649:
    begin D.Step(2618); goto B2618 end;
  B2651:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 26);
    if v2=0 then begin D.Step(2667); goto B2667 end else begin D.Step(2659); goto B2659 end;
  B2659:
    PC := 2662;
    D.Invoke(D.Target(3),3);
    Exit;
  B2662:
    PC := 2665;
    D.Invoke(D.Target(6),57);
    Exit;
  B2665:
    PC := 2667;
    D.Enter(27,D.Frame^);
    Exit;
  B2667:
    D.ResultWord(29);
    PC := 2670;
    D.Enter(4,D.Frame^);
    Exit;
  B2670:
    PC := 2673;
    D.Invoke(D.Target(6),58);
    Exit;
  B2673:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2674, B2682, B2693, B2694, B2705, B2708, B2710, B2712, B2715, B2717, B2720, B2722, B2725, B2728, B2731, B2735, B2738, B2740, B2743, B2746, B2748, B2751, B2754, B2756, B2759, B2762, B2766, B2768, B2771, B2774, B2776, B2779, B2782, B2784, B2787, B2790, B2792, B2794, B2796, B2798, B2800, B2802, B2804, B2806, B2808, B2811, B2819, B2825, B2828, B2830, B2835, B2837, B2840, B2848, B2854, B2857, B2859, B2864, B2866, B2867, B2872, B2896, B2898, B2909, B2910, B2913;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2674: goto B2674;
      2682: goto B2682;
      2693: goto B2693;
      2694: goto B2694;
      2705: goto B2705;
      2708: goto B2708;
      2710: goto B2710;
      2712: goto B2712;
      2715: goto B2715;
      2717: goto B2717;
      2720: goto B2720;
      2722: goto B2722;
      2725: goto B2725;
      2728: goto B2728;
      2731: goto B2731;
      2735: goto B2735;
      2738: goto B2738;
      2740: goto B2740;
      2743: goto B2743;
      2746: goto B2746;
      2748: goto B2748;
      2751: goto B2751;
      2754: goto B2754;
      2756: goto B2756;
      2759: goto B2759;
      2762: goto B2762;
      2766: goto B2766;
      2768: goto B2768;
      2771: goto B2771;
      2774: goto B2774;
      2776: goto B2776;
      2779: goto B2779;
      2782: goto B2782;
      2784: goto B2784;
      2787: goto B2787;
      2790: goto B2790;
      2792: goto B2792;
      2794: goto B2794;
      2796: goto B2796;
      2798: goto B2798;
      2800: goto B2800;
      2802: goto B2802;
      2804: goto B2804;
      2806: goto B2806;
      2808: goto B2808;
      2811: goto B2811;
      2819: goto B2819;
      2825: goto B2825;
      2828: goto B2828;
      2830: goto B2830;
      2835: goto B2835;
      2837: goto B2837;
      2840: goto B2840;
      2848: goto B2848;
      2854: goto B2854;
      2857: goto B2857;
      2859: goto B2859;
      2864: goto B2864;
      2866: goto B2866;
      2867: goto B2867;
      2872: goto B2872;
      2896: goto B2896;
      2898: goto B2898;
      2909: goto B2909;
      2910: goto B2910;
      2913: goto B2913;
    else D.Trap('invalid continuation') end;
  B2674:
    D.Reserve(2);
    v1 := D.Pool()+47;
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(2682); goto B2682 end;
  B2682:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(2080374784) shr (v1 and 31)));
    if v2=0 then begin D.Step(2694); goto B2694 end else begin D.Step(2693); goto B2693 end;
  B2693:
    D.ReturnFrame();
    Exit;
  B2694:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := LongInt(Int64(v1) - (13));
    v3 := Ord((v2>=0) and (v2<=18));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2866); goto B2866 end else begin D.Step(2705); goto B2705 end;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2708:
    PC := 2710;
    D.Enter(28,D.Frame^);
    Exit;
  B2710:
    begin D.Step(2898); goto B2898 end;
  B2712:
    PC := 2715;
    D.Invoke(D.Target(3),3);
    Exit;
  B2715:
    PC := 2717;
    D.Enter(29,D.Frame^);
    Exit;
  B2717:
    D.ResultWord(29);
    PC := 2720;
    D.Enter(4,D.Frame^);
    Exit;
  B2720:
    begin D.Step(2898); goto B2898 end;
  B2722:
    PC := 2725;
    D.Invoke(D.Target(6),39);
    Exit;
  B2725:
    PC := 2728;
    D.Invoke(D.Target(3),3);
    Exit;
  B2728:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2731;
    D.Enter(6,D.Frame^);
    Exit;
  B2731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2735;
    D.Invoke(D.Target(6),40);
    Exit;
  B2735:
    D.ResultWord(51);
    PC := 2738;
    D.Enter(4,D.Frame^);
    Exit;
  B2738:
    PC := 2740;
    D.Enter(27,D.Frame^);
    Exit;
  B2740:
    PC := 2743;
    D.Invoke(D.Target(6),41);
    Exit;
  B2743:
    D.ResultWord(29);
    PC := 2746;
    D.Enter(4,D.Frame^);
    Exit;
  B2746:
    begin D.Step(2898); goto B2898 end;
  B2748:
    PC := 2751;
    D.Invoke(D.Target(6),42);
    Exit;
  B2751:
    PC := 2754;
    D.Invoke(D.Target(3),3);
    Exit;
  B2754:
    PC := 2756;
    D.Enter(27,D.Frame^);
    Exit;
  B2756:
    D.ResultWord(28);
    PC := 2759;
    D.Enter(4,D.Frame^);
    Exit;
  B2759:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2762;
    D.Enter(6,D.Frame^);
    Exit;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2766;
    D.Invoke(D.Target(6),43);
    Exit;
  B2766:
    begin D.Step(2898); goto B2898 end;
  B2768:
    PC := 2771;
    D.Invoke(D.Target(6),36);
    Exit;
  B2771:
    PC := 2774;
    D.Invoke(D.Target(3),3);
    Exit;
  B2774:
    PC := 2776;
    D.Enter(27,D.Frame^);
    Exit;
  B2776:
    PC := 2779;
    D.Invoke(D.Target(6),38);
    Exit;
  B2779:
    D.ResultWord(29);
    PC := 2782;
    D.Enter(4,D.Frame^);
    Exit;
  B2782:
    begin D.Step(2898); goto B2898 end;
  B2784:
    PC := 2787;
    D.Invoke(D.Target(3),3);
    Exit;
  B2787:
    PC := 2790;
    D.Invoke(D.Target(6),37);
    Exit;
  B2790:
    begin D.Step(2898); goto B2898 end;
  B2792:
    PC := 2794;
    D.Enter(31,D.Frame^);
    Exit;
  B2794:
    begin D.Step(2898); goto B2898 end;
  B2796:
    PC := 2798;
    D.Enter(32,D.Frame^);
    Exit;
  B2798:
    begin D.Step(2898); goto B2898 end;
  B2800:
    PC := 2802;
    D.Enter(30,D.Frame^);
    Exit;
  B2802:
    begin D.Step(2898); goto B2898 end;
  B2804:
    PC := 2806;
    D.Enter(33,D.Frame^);
    Exit;
  B2806:
    begin D.Step(2898); goto B2898 end;
  B2808:
    PC := 2811;
    D.Invoke(D.Target(3),3);
    Exit;
  B2811:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(2830); goto B2830 end else begin D.Step(2819); goto B2819 end;
  B2819:
    v1 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v1);
    PC := 2825;
    D.Invoke(D.Target(6),63);
    Exit;
  B2825:
    PC := 2828;
    D.Invoke(D.Target(3),3);
    Exit;
  B2828:
    begin D.Step(2898); goto B2898 end;
  B2830:
    D.ResultWord(31);
    PC := 2835;
    D.Invoke(D.Target(3),5);
    Exit;
  B2835:
    begin D.Step(2898); goto B2898 end;
  B2837:
    PC := 2840;
    D.Invoke(D.Target(3),3);
    Exit;
  B2840:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(2859); goto B2859 end else begin D.Step(2848); goto B2848 end;
  B2848:
    v1 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v1);
    PC := 2854;
    D.Invoke(D.Target(6),64);
    Exit;
  B2854:
    PC := 2857;
    D.Invoke(D.Target(3),3);
    Exit;
  B2857:
    begin D.Step(2898); goto B2898 end;
  B2859:
    D.ResultWord(31);
    PC := 2864;
    D.Invoke(D.Target(3),5);
    Exit;
  B2864:
    begin D.Step(2898); goto B2898 end;
  B2866:
    v1 := D.Argument();
    begin D.Step(2867); goto B2867 end;
  B2867:
    D.ResultWord(35);
    PC := 2872;
    D.Invoke(D.Target(3),4);
    Exit;
  B2872:
    v1 := D.Reserve(5);
    D.Words[D.Check(Int64(v1)+0)] := 25;
    D.Words[D.Check(Int64(v1)+1)] := 26;
    D.Words[D.Check(Int64(v1)+2)] := 27;
    D.Words[D.Check(Int64(v1)+3)] := 28;
    D.Words[D.Check(Int64(v1)+4)] := 30;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2896;
    D.Enter(5,D.Frame^);
    Exit;
  B2896:
    D.Release(5);
    begin D.Step(2898); goto B2898 end;
  B2898:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(2080374784) shr (v1 and 31)));
    if v2=0 then begin D.Step(2910); goto B2910 end else begin D.Step(2909); goto B2909 end;
  B2909:
    D.ReturnFrame();
    Exit;
  B2910:
    D.ResultWord(25);
    PC := 2913;
    D.Enter(4,D.Frame^);
    Exit;
  B2913:
    begin D.Step(2682); goto B2682 end;
  end;
  procedure Routine35;
  label B2915, B2921, B2927, B2929, B2935, B2941, B2944, B2949, B2954, B2964, B2968, B2971, B2973, B2978;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2915: goto B2915;
      2921: goto B2921;
      2927: goto B2927;
      2929: goto B2929;
      2935: goto B2935;
      2941: goto B2941;
      2944: goto B2944;
      2949: goto B2949;
      2954: goto B2954;
      2964: goto B2964;
      2968: goto B2968;
      2971: goto B2971;
      2973: goto B2973;
      2978: goto B2978;
    else D.Trap('invalid continuation') end;
  B2915:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(2921); goto B2921 end;
  B2921:
    v1 := D.Words[D.Global(13)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2927;
    D.Invoke(D.Target(2),14);
    Exit;
  B2927:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2973); goto B2973 end else begin D.Step(2929); goto B2929 end;
  B2929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(2964); goto B2964 end else begin D.Step(2935); goto B2935 end;
  B2935:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2944); goto B2944 end else begin D.Step(2941); goto B2941 end;
  B2941:
    D.Trap('TRAP 72');
    Exit;
  B2944:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2949;
    D.Invoke(D.Target(4),12);
    Exit;
  B2949:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    PC := 2954;
    D.Invoke(D.Target(4),21);
    Exit;
  B2954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+6)] := v5;
    begin D.Step(2921); goto B2921 end;
  B2964:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(2921); goto B2921 end else begin D.Step(2968); goto B2968 end;
  B2968:
    D.Trap('TRAP 72');
    Exit;
  B2971:
    begin D.Step(2921); goto B2921 end;
  B2973:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 2978;
    D.Invoke(D.Target(2),12);
    Exit;
  B2978:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2979, B2990, B2995, B2998, B2999, B3007, B3015, B3018, B3026, B3029, B3031, B3039, B3047, B3052, B3054, B3061, B3065;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2979: goto B2979;
      2990: goto B2990;
      2995: goto B2995;
      2998: goto B2998;
      2999: goto B2999;
      3007: goto B3007;
      3015: goto B3015;
      3018: goto B3018;
      3026: goto B3026;
      3029: goto B3029;
      3031: goto B3031;
      3039: goto B3039;
      3047: goto B3047;
      3052: goto B3052;
      3054: goto B3054;
      3061: goto B3061;
      3065: goto B3065;
    else D.Trap('invalid continuation') end;
  B2979:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2999); goto B2999 end else begin D.Step(2990); goto B2990 end;
  B2990:
    D.ResultWord(31);
    PC := 2995;
    D.Invoke(D.Target(3),5);
    Exit;
  B2995:
    PC := 2998;
    D.Invoke(D.Target(3),3);
    Exit;
  B2998:
    D.ReturnFrame();
    Exit;
  B2999:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(3015); goto B3015 end else begin D.Step(3007); goto B3007 end;
  B3007:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3015;
    D.Invoke(D.Target(2),13);
    Exit;
  B3015:
    D.ResultWord(31);
    PC := 3018;
    D.Enter(4,D.Frame^);
    Exit;
  B3018:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(3031); goto B3031 end else begin D.Step(3026); goto B3026 end;
  B3026:
    PC := 3029;
    D.Invoke(D.Target(3),3);
    Exit;
  B3029:
    begin D.Step(2999); goto B2999 end;
  B3031:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3054); goto B3054 end else begin D.Step(3039); goto B3039 end;
  B3039:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(3054); goto B3054 end else begin D.Step(3047); goto B3047 end;
  B3047:
    D.ResultWord(46);
    PC := 3052;
    D.Invoke(D.Target(3),5);
    Exit;
  B3052:
    begin D.Step(2999); goto B2999 end;
  B3054:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3065); goto B3065 end else begin D.Step(3061); goto B3061 end;
  B3061:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3065;
    D.Invoke(D.Target(3),5);
    Exit;
  B3065:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3066, B3080, B3083, B3086, B3089, B3093, B3096, B3101, B3102;
  var v1, v2: LongInt;
  begin
    case PC of
      3066: goto B3066;
      3080: goto B3080;
      3083: goto B3083;
      3086: goto B3086;
      3089: goto B3089;
      3093: goto B3093;
      3096: goto B3096;
      3101: goto B3101;
      3102: goto B3102;
    else D.Trap('invalid continuation') end;
  B3066:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    if v2=0 then begin D.Step(3086); goto B3086 end else begin D.Step(3080); goto B3080 end;
  B3080:
    PC := 3083;
    D.Invoke(D.Target(3),3);
    Exit;
  B3083:
    D.ResultWord(52);
    PC := 3086;
    D.Enter(4,D.Frame^);
    Exit;
  B3086:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 3089;
    D.Enter(7,D.Frame^);
    Exit;
  B3089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3093;
    D.Invoke(D.Target(4),21);
    Exit;
  B3093:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3102); goto B3102 end else begin D.Step(3096); goto B3096 end;
  B3096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 3101;
    D.Invoke(D.Target(4),33);
    Exit;
  B3101:
    D.ReturnFrame();
    Exit;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3105, B3118, B3121, B3124, B3128, B3134, B3140, B3141, B3145;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3105: goto B3105;
      3118: goto B3118;
      3121: goto B3121;
      3124: goto B3124;
      3128: goto B3128;
      3134: goto B3134;
      3140: goto B3140;
      3141: goto B3141;
      3145: goto B3145;
    else D.Trap('invalid continuation') end;
  B3105:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 = 39);
    if v3=0 then begin D.Step(3141); goto B3141 end else begin D.Step(3118); goto B3118 end;
  B3118:
    PC := 3121;
    D.Invoke(D.Target(3),3);
    Exit;
  B3121:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3124;
    D.Enter(7,D.Frame^);
    Exit;
  B3124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3128;
    D.Invoke(D.Target(4),21);
    Exit;
  B3128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 3134;
    D.Invoke(D.Target(4),25);
    Exit;
  B3134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3140;
    D.Invoke(D.Target(4),45);
    Exit;
  B3140:
    D.ReturnFrame();
    Exit;
  B3141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3145;
    D.Invoke(D.Target(4),44);
    Exit;
  B3145:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3146, B3158, B3161, B3167, B3172, B3175, B3181;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3146: goto B3146;
      3158: goto B3158;
      3161: goto B3161;
      3167: goto B3167;
      3172: goto B3172;
      3175: goto B3175;
      3181: goto B3181;
    else D.Trap('invalid continuation') end;
  B3146:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3158;
    D.Enter(26,D.Frame^);
    Exit;
  B3158:
    D.ResultWord(47);
    PC := 3161;
    D.Enter(4,D.Frame^);
    Exit;
  B3161:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3167;
    D.Enter(26,D.Frame^);
    Exit;
  B3167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3172;
    D.Invoke(D.Target(4),46);
    Exit;
  B3172:
    D.ResultWord(41);
    PC := 3175;
    D.Enter(4,D.Frame^);
    Exit;
  B3175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3181;
    D.Invoke(D.Target(4),36);
    Exit;
  B3181:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3182, B3189, B3200, B3205, B3208, B3210, B3218, B3227, B3231, B3234, B3237, B3245, B3248, B3250, B3259, B3267, B3272, B3274, B3277;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3182: goto B3182;
      3189: goto B3189;
      3200: goto B3200;
      3205: goto B3205;
      3208: goto B3208;
      3210: goto B3210;
      3218: goto B3218;
      3227: goto B3227;
      3231: goto B3231;
      3234: goto B3234;
      3237: goto B3237;
      3245: goto B3245;
      3248: goto B3248;
      3250: goto B3250;
      3259: goto B3259;
      3267: goto B3267;
      3272: goto B3272;
      3274: goto B3274;
      3277: goto B3277;
    else D.Trap('invalid continuation') end;
  B3182:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 3189;
    D.Invoke(D.Target(4),38);
    Exit;
  B3189:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 = 43);
    if v3=0 then begin D.Step(3210); goto B3210 end else begin D.Step(3200); goto B3200 end;
  B3200:
    D.ResultWord(31);
    PC := 3205;
    D.Invoke(D.Target(3),5);
    Exit;
  B3205:
    PC := 3208;
    D.Invoke(D.Target(3),3);
    Exit;
  B3208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3210:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(3234); goto B3234 end else begin D.Step(3218); goto B3218 end;
  B3218:
    v1 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3227;
    D.Invoke(D.Target(4),39);
    Exit;
  B3227:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 3231;
    D.Invoke(D.Target(4),8);
    Exit;
  B3231:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3234); goto B3234 end;
  B3234:
    D.ResultWord(31);
    PC := 3237;
    D.Enter(4,D.Frame^);
    Exit;
  B3237:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(3250); goto B3250 end else begin D.Step(3245); goto B3245 end;
  B3245:
    PC := 3248;
    D.Invoke(D.Target(3),3);
    Exit;
  B3248:
    begin D.Step(3210); goto B3210 end;
  B3250:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 43);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3274); goto B3274 end else begin D.Step(3259); goto B3259 end;
  B3259:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(3274); goto B3274 end else begin D.Step(3267); goto B3267 end;
  B3267:
    D.ResultWord(46);
    PC := 3272;
    D.Invoke(D.Target(3),5);
    Exit;
  B3272:
    begin D.Step(3210); goto B3210 end;
  B3274:
    D.ResultWord(43);
    PC := 3277;
    D.Enter(4,D.Frame^);
    Exit;
  B3277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B3279, B3291, B3296, B3299, B3301, B3306, B3308, B3317, B3324, B3327, B3331, B3335;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3279: goto B3279;
      3291: goto B3291;
      3296: goto B3296;
      3299: goto B3299;
      3301: goto B3301;
      3306: goto B3306;
      3308: goto B3308;
      3317: goto B3317;
      3324: goto B3324;
      3327: goto B3327;
      3331: goto B3331;
      3335: goto B3335;
    else D.Trap('invalid continuation') end;
  B3279:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 52);
    if v2=0 then begin D.Step(3306); goto B3306 end else begin D.Step(3291); goto B3291 end;
  B3291:
    D.ResultWord(38);
    PC := 3296;
    D.Invoke(D.Target(3),4);
    Exit;
  B3296:
    PC := 3299;
    D.Invoke(D.Target(3),3);
    Exit;
  B3299:
    PC := 3301;
    D.Enter(39,D.Frame^);
    Exit;
  B3301:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B3306:
    PC := 3308;
    D.Enter(39,D.Frame^);
    Exit;
  B3308:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 = 46);
    if v3=0 then begin D.Step(3324); goto B3324 end else begin D.Step(3317); goto B3317 end;
  B3317:
    D.Words[D.ExternalAddress(D.Target(3),2)] := 64;
    begin D.Step(3327); goto B3327 end;
  B3324:
    D.ResultWord(52);
    PC := 3327;
    D.Enter(4,D.Frame^);
    Exit;
  B3327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 3331;
    D.Enter(39,D.Frame^);
    Exit;
  B3331:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 3335;
    D.Invoke(D.Target(4),30);
    Exit;
  B3335:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B3336, B3345, B3353, B3355, B3358, B3359, B3367, B3369, B3372, B3376, B3387, B3392, B3396, B3400, B3401, B3407, B3411, B3416;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3336: goto B3336;
      3345: goto B3345;
      3353: goto B3353;
      3355: goto B3355;
      3358: goto B3358;
      3359: goto B3359;
      3367: goto B3367;
      3369: goto B3369;
      3372: goto B3372;
      3376: goto B3376;
      3387: goto B3387;
      3392: goto B3392;
      3396: goto B3396;
      3400: goto B3400;
      3401: goto B3401;
      3407: goto B3407;
      3411: goto B3411;
      3416: goto B3416;
    else D.Trap('invalid continuation') end;
  B3336:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.ResultWord(54);
    PC := 3345;
    D.Enter(4,D.Frame^);
    Exit;
  B3345:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(3359); goto B3359 end else begin D.Step(3353); goto B3353 end;
  B3353:
    PC := 3355;
    D.Enter(39,D.Frame^);
    Exit;
  B3355:
    PC := 3358;
    D.Invoke(D.Target(4),34);
    Exit;
  B3358:
    D.ReturnFrame();
    Exit;
  B3359:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3367;
    D.Invoke(D.Target(4),11);
    Exit;
  B3367:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3401); goto B3401 end else begin D.Step(3369); goto B3369 end;
  B3369:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3372;
    D.Enter(7,D.Frame^);
    Exit;
  B3372:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3376;
    D.Invoke(D.Target(4),21);
    Exit;
  B3376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 16);
    if v6=0 then begin D.Step(3396); goto B3396 end else begin D.Step(3387); goto B3387 end;
  B3387:
    D.ResultWord(38);
    PC := 3392;
    D.Invoke(D.Target(3),4);
    Exit;
  B3392:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3396); goto B3396 end;
  B3396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3400;
    D.Invoke(D.Target(4),34);
    Exit;
  B3400:
    D.ReturnFrame();
    Exit;
  B3401:
    v1 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v1);
    PC := 3407;
    D.Invoke(D.Target(4),35);
    Exit;
  B3407:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 3411;
    D.Invoke(D.Target(3),3);
    Exit;
  B3411:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3416;
    D.Invoke(D.Target(2),13);
    Exit;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B3418, B3429, B3435, B3438, B3440, B3445, B3446, B3452, B3454, B3463, B3470, B3475;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3418: goto B3418;
      3429: goto B3429;
      3435: goto B3435;
      3438: goto B3438;
      3440: goto B3440;
      3445: goto B3445;
      3446: goto B3446;
      3452: goto B3452;
      3454: goto B3454;
      3463: goto B3463;
      3470: goto B3470;
      3475: goto B3475;
    else D.Trap('invalid continuation') end;
  B3418:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3429;
    D.Invoke(D.Target(2),11);
    Exit;
  B3429:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 3435;
    D.Enter(36,D.Frame^);
    Exit;
  B3435:
    PC := 3438;
    D.Invoke(D.Target(3),3);
    Exit;
  B3438:
    PC := 3440;
    D.Enter(39,D.Frame^);
    Exit;
  B3440:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 3445;
    D.Invoke(D.Target(4),28);
    Exit;
  B3445:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3446); goto B3446 end;
  B3446:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3452;
    D.Invoke(D.Target(2),14);
    Exit;
  B3452:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3470); goto B3470 end else begin D.Step(3454); goto B3454 end;
  B3454:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 3463;
    D.Invoke(D.Target(4),41);
    Exit;
  B3463:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v2)],v3);
    begin D.Step(3446); goto B3446 end;
  B3470:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3475;
    D.Invoke(D.Target(2),12);
    Exit;
  B3475:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B3476, B3488, B3491, B3493, B3501, B3507, B3513, B3521, B3524, B3530, B3536, B3544, B3547, B3549, B3552, B3556, B3568, B3571;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3476: goto B3476;
      3488: goto B3488;
      3491: goto B3491;
      3493: goto B3493;
      3501: goto B3501;
      3507: goto B3507;
      3513: goto B3513;
      3521: goto B3521;
      3524: goto B3524;
      3530: goto B3530;
      3536: goto B3536;
      3544: goto B3544;
      3547: goto B3547;
      3549: goto B3549;
      3552: goto B3552;
      3556: goto B3556;
      3568: goto B3568;
      3571: goto B3571;
    else D.Trap('invalid continuation') end;
  B3476:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 26);
    if v2=0 then begin D.Step(3493); goto B3493 end else begin D.Step(3488); goto B3488 end;
  B3488:
    PC := 3491;
    D.Invoke(D.Target(3),3);
    Exit;
  B3491:
    begin D.Step(3552); goto B3552 end;
  B3493:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 39);
    if v2=0 then begin D.Step(3549); goto B3549 end else begin D.Step(3501); goto B3501 end;
  B3501:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3507;
    D.Enter(26,D.Frame^);
    Exit;
  B3507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3513;
    D.Invoke(D.Target(4),46);
    Exit;
  B3513:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 47);
    if v2=0 then begin D.Step(3536); goto B3536 end else begin D.Step(3521); goto B3521 end;
  B3521:
    PC := 3524;
    D.Invoke(D.Target(3),3);
    Exit;
  B3524:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3530;
    D.Enter(26,D.Frame^);
    Exit;
  B3530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3536;
    D.Invoke(D.Target(4),46);
    Exit;
  B3536:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 39);
    if v2=0 then begin D.Step(3493); goto B3493 end else begin D.Step(3544); goto B3544 end;
  B3544:
    D.ResultWord(46);
    PC := 3547;
    D.Enter(4,D.Frame^);
    Exit;
  B3547:
    begin D.Step(3493); goto B3493 end;
  B3549:
    PC := 3552;
    D.Invoke(D.Target(3),3);
    Exit;
  B3552:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    PC := 3556;
    D.Enter(45,v2);
    Exit;
  B3556:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(603979776) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3571); goto B3571 end else begin D.Step(3568); goto B3568 end;
  B3568:
    D.ResultWord(30);
    PC := 3571;
    D.Enter(4,D.Frame^);
    Exit;
  B3571:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B3572, B3581, B3589, B3593, B3601, B3606, B3614, B3617, B3624, B3627, B3630, B3634, B3642, B3645, B3654, B3658, B3667, B3675, B3683, B3686, B3688, B3690, B3696, B3699, B3704, B3710;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3572: goto B3572;
      3581: goto B3581;
      3589: goto B3589;
      3593: goto B3593;
      3601: goto B3601;
      3606: goto B3606;
      3614: goto B3614;
      3617: goto B3617;
      3624: goto B3624;
      3627: goto B3627;
      3630: goto B3630;
      3634: goto B3634;
      3642: goto B3642;
      3645: goto B3645;
      3654: goto B3654;
      3658: goto B3658;
      3667: goto B3667;
      3675: goto B3675;
      3683: goto B3683;
      3686: goto B3686;
      3688: goto B3688;
      3690: goto B3690;
      3696: goto B3696;
      3699: goto B3699;
      3704: goto B3704;
      3710: goto B3710;
    else D.Trap('invalid continuation') end;
  B3572:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.ResultWord(18);
    PC := 3581;
    D.Enter(4,D.Frame^);
    Exit;
  B3581:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 39);
    if v2=0 then begin D.Step(3593); goto B3593 end else begin D.Step(3589); goto B3589 end;
  B3589:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(3624); goto B3624 end;
  B3593:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(3617); goto B3617 end else begin D.Step(3601); goto B3601 end;
  B3601:
    D.ResultWord(31);
    PC := 3606;
    D.Invoke(D.Target(3),5);
    Exit;
  B3606:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 29;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3614;
    D.Enter(5,D.Frame^);
    Exit;
  B3614:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3617:
    v1 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 3624;
    D.Invoke(D.Target(3),3);
    Exit;
  B3624:
    D.ResultWord(39);
    PC := 3627;
    D.Enter(4,D.Frame^);
    Exit;
  B3627:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3630;
    D.Enter(7,D.Frame^);
    Exit;
  B3630:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3634;
    D.Invoke(D.Target(4),21);
    Exit;
  B3634:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    PC := 3642;
    D.Invoke(D.Target(4),24);
    Exit;
  B3642:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(3658); goto B3658 end else begin D.Step(3645); goto B3645 end;
  B3645:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 3654;
    D.Invoke(D.Target(4),41);
    Exit;
  B3654:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(3658); goto B3658 end;
  B3658:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.ResultWord(52);
    PC := 3667;
    D.Enter(4,D.Frame^);
    Exit;
  B3667:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 29);
    if v2=0 then begin D.Step(3704); goto B3704 end else begin D.Step(3675); goto B3675 end;
  B3675:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(3688); goto B3688 end else begin D.Step(3683); goto B3683 end;
  B3683:
    PC := 3686;
    D.Invoke(D.Target(3),3);
    Exit;
  B3686:
    begin D.Step(3667); goto B3667 end;
  B3688:
    PC := 3690;
    D.Enter(48,D.Frame^);
    Exit;
  B3690:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3699); goto B3699 end else begin D.Step(3696); goto B3696 end;
  B3696:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3699); goto B3699 end;
  B3699:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(3667); goto B3667 end;
  B3704:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    PC := 3710;
    D.Invoke(D.Target(3),3);
    Exit;
  B3710:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B3711, B3719, B3722, B3724, B3732, B3735, B3737, B3748, B3749, B3757, B3762, B3770, B3775, B3776, B3788, B3791;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3711: goto B3711;
      3719: goto B3719;
      3722: goto B3722;
      3724: goto B3724;
      3732: goto B3732;
      3735: goto B3735;
      3737: goto B3737;
      3748: goto B3748;
      3749: goto B3749;
      3757: goto B3757;
      3762: goto B3762;
      3770: goto B3770;
      3775: goto B3775;
      3776: goto B3776;
      3788: goto B3788;
      3791: goto B3791;
    else D.Trap('invalid continuation') end;
  B3711:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(3724); goto B3724 end else begin D.Step(3719); goto B3719 end;
  B3719:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3722;
    D.Enter(46,v1);
    Exit;
  B3722:
    begin D.Step(3776); goto B3776 end;
  B3724:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(3737); goto B3737 end else begin D.Step(3732); goto B3732 end;
  B3732:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3735;
    D.Enter(47,v1);
    Exit;
  B3735:
    begin D.Step(3776); goto B3776 end;
  B3737:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(1677721600) shr (v1 and 31)));
    if v2=0 then begin D.Step(3749); goto B3749 end else begin D.Step(3748); goto B3748 end;
  B3748:
    D.ReturnFrame();
    Exit;
  B3749:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 25);
    if v2=0 then begin D.Step(3776); goto B3776 end else begin D.Step(3757); goto B3757 end;
  B3757:
    D.ResultWord(29);
    PC := 3762;
    D.Invoke(D.Target(3),5);
    Exit;
  B3762:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 29;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3770;
    D.Enter(5,D.Frame^);
    Exit;
  B3770:
    D.Release(1);
    PC := 3775;
    D.Invoke(D.Target(3),3);
    Exit;
  B3775:
    D.ReturnFrame();
    Exit;
  B3776:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(1677721600) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3711); goto B3711 end else begin D.Step(3788); goto B3788 end;
  B3788:
    D.ResultWord(25);
    PC := 3791;
    D.Enter(4,D.Frame^);
    Exit;
  B3791:
    begin D.Step(3711); goto B3711 end;
  end;
  procedure Routine44;
  label B3793, B3800, B3805, B3808;
  var v1: LongInt;
  begin
    case PC of
      3793: goto B3793;
      3800: goto B3800;
      3805: goto B3805;
      3808: goto B3808;
    else D.Trap('invalid continuation') end;
  B3793:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 3800;
    D.Invoke(D.Target(4),40);
    Exit;
  B3800:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 3805;
    D.Enter(45,D.Frame^);
    Exit;
  B3805:
    D.ResultWord(29);
    PC := 3808;
    D.Enter(4,D.Frame^);
    Exit;
  B3808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B3810, B3823, B3832, B3836, B3838, B3841, B3851, B3854, B3860, B3868, B3871, B3876, B3878, B3886, B3895, B3897, B3905, B3914, B3917, B3919, B3927, B3930, B3940, B3943, B3947, B3950, B3954, B3962, B3967, B3968, B3971, B3974, B3979;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3810: goto B3810;
      3823: goto B3823;
      3832: goto B3832;
      3836: goto B3836;
      3838: goto B3838;
      3841: goto B3841;
      3851: goto B3851;
      3854: goto B3854;
      3860: goto B3860;
      3868: goto B3868;
      3871: goto B3871;
      3876: goto B3876;
      3878: goto B3878;
      3886: goto B3886;
      3895: goto B3895;
      3897: goto B3897;
      3905: goto B3905;
      3914: goto B3914;
      3917: goto B3917;
      3919: goto B3919;
      3927: goto B3927;
      3930: goto B3930;
      3940: goto B3940;
      3943: goto B3943;
      3947: goto B3947;
      3950: goto B3950;
      3954: goto B3954;
      3962: goto B3962;
      3967: goto B3967;
      3968: goto B3968;
      3971: goto B3971;
      3974: goto B3974;
      3979: goto B3979;
    else D.Trap('invalid continuation') end;
  B3810:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 3823;
    D.Invoke(D.Target(4),42);
    Exit;
  B3823:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 <> 42);
    if v3=0 then begin D.Step(3838); goto B3838 end else begin D.Step(3832); goto B3832 end;
  B3832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3836;
    D.Invoke(D.Target(4),44);
    Exit;
  B3836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3838:
    PC := 3841;
    D.Invoke(D.Target(3),3);
    Exit;
  B3841:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(3860); goto B3860 end else begin D.Step(3851); goto B3851 end;
  B3851:
    PC := 3854;
    D.Invoke(D.Target(3),3);
    Exit;
  B3854:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(3895); goto B3895 end;
  B3860:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(3878); goto B3878 end else begin D.Step(3868); goto B3868 end;
  B3868:
    PC := 3871;
    D.Invoke(D.Target(3),3);
    Exit;
  B3871:
    D.ResultWord(70);
    PC := 3876;
    D.Invoke(D.Target(3),4);
    Exit;
  B3876:
    begin D.Step(3895); goto B3895 end;
  B3878:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(3895); goto B3895 end else begin D.Step(3886); goto B3886 end;
  B3886:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 64);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3919); goto B3919 end else begin D.Step(3895); goto B3895 end;
  B3895:
    PC := 3897;
    D.Enter(37,D.Frame^);
    Exit;
  B3897:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3905;
    D.Invoke(D.Target(4),43);
    Exit;
  B3905:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 <> 43);
    if v3=0 then begin D.Step(3841); goto B3841 end else begin D.Step(3914); goto B3914 end;
  B3914:
    D.ResultWord(46);
    PC := 3917;
    D.Enter(4,D.Frame^);
    Exit;
  B3917:
    begin D.Step(3841); goto B3841 end;
  B3919:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 57);
    if v2=0 then begin D.Step(3968); goto B3968 end else begin D.Step(3927); goto B3927 end;
  B3927:
    PC := 3930;
    D.Invoke(D.Target(3),3);
    Exit;
  B3930:
    D.Words[D.Check(D.Frame^+6)] := 6;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(3947); goto B3947 end else begin D.Step(3940); goto B3940 end;
  B3940:
    PC := 3943;
    D.Invoke(D.Target(3),3);
    Exit;
  B3943:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 xor (5);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3947); goto B3947 end;
  B3947:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3950;
    D.Enter(7,D.Frame^);
    Exit;
  B3950:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3954;
    D.Invoke(D.Target(4),21);
    Exit;
  B3954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    PC := 3962;
    D.Invoke(D.Target(4),33);
    Exit;
  B3962:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 3967;
    D.Invoke(D.Target(4),43);
    Exit;
  B3967:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3968); goto B3968 end;
  B3968:
    D.ResultWord(43);
    PC := 3971;
    D.Enter(4,D.Frame^);
    Exit;
  B3971:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3974;
    D.Enter(38,D.Frame^);
    Exit;
  B3974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 3979;
    D.Invoke(D.Target(6),76);
    Exit;
  B3979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3981, B3997, B4000, B4004, B4007, B4014, B4024, B4027, B4029, B4030, B4032, B4033, B4036, B4038, B4041, B4042, B4044, B4045, B4047, B4048, B4050, B4051, B4054, B4056, B4060, B4061, B4063, B4064, B4065, B4070;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3981: goto B3981;
      3997: goto B3997;
      4000: goto B4000;
      4004: goto B4004;
      4007: goto B4007;
      4014: goto B4014;
      4024: goto B4024;
      4027: goto B4027;
      4029: goto B4029;
      4030: goto B4030;
      4032: goto B4032;
      4033: goto B4033;
      4036: goto B4036;
      4038: goto B4038;
      4041: goto B4041;
      4042: goto B4042;
      4044: goto B4044;
      4045: goto B4045;
      4047: goto B4047;
      4048: goto B4048;
      4050: goto B4050;
      4051: goto B4051;
      4054: goto B4054;
      4056: goto B4056;
      4060: goto B4060;
      4061: goto B4061;
      4063: goto B4063;
      4064: goto B4064;
      4065: goto B4065;
      4070: goto B4070;
    else D.Trap('invalid continuation') end;
  B3981:
    D.Reserve(3);
    v1 := D.Pool()+66;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 = 31);
    if v3=0 then begin D.Step(4007); goto B4007 end else begin D.Step(3997); goto B3997 end;
  B3997:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4000;
    D.Enter(7,D.Frame^);
    Exit;
  B4000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4004;
    D.Invoke(D.Target(4),21);
    Exit;
  B4004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B4007:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 4014;
    D.Invoke(D.Target(3),3);
    Exit;
  B4014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (40));
    v3 := Ord((v2>=0) and (v2<=38));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4064); goto B4064 end else begin D.Step(4024); goto B4024 end;
  B4024:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4027:
    PC := 4029;
    D.Enter(40,D.Frame^);
    Exit;
  B4029:
    D.ReturnFrame();
    Exit;
  B4030:
    PC := 4032;
    D.Enter(41,D.Frame^);
    Exit;
  B4032:
    D.ReturnFrame();
    Exit;
  B4033:
    D.ResultWord(52);
    PC := 4036;
    D.Enter(4,D.Frame^);
    Exit;
  B4036:
    PC := 4038;
    D.Enter(39,D.Frame^);
    Exit;
  B4038:
    PC := 4041;
    D.Invoke(D.Target(4),32);
    Exit;
  B4041:
    D.ReturnFrame();
    Exit;
  B4042:
    PC := 4044;
    D.Enter(49,D.Frame^);
    Exit;
  B4044:
    D.ReturnFrame();
    Exit;
  B4045:
    PC := 4047;
    D.Enter(44,D.Frame^);
    Exit;
  B4047:
    D.ReturnFrame();
    Exit;
  B4048:
    PC := 4050;
    D.Enter(42,D.Frame^);
    Exit;
  B4050:
    D.ReturnFrame();
    Exit;
  B4051:
    D.ResultWord(52);
    PC := 4054;
    D.Enter(4,D.Frame^);
    Exit;
  B4054:
    PC := 4056;
    D.Enter(39,D.Frame^);
    Exit;
  B4056:
    D.ResultWord(1);
    PC := 4060;
    D.Invoke(D.Target(4),31);
    Exit;
  B4060:
    D.ReturnFrame();
    Exit;
  B4061:
    PC := 4063;
    D.Enter(43,D.Frame^);
    Exit;
  B4063:
    D.ReturnFrame();
    Exit;
  B4064:
    v1 := D.Argument();
    begin D.Step(4065); goto B4065 end;
  B4065:
    D.ResultWord(19);
    PC := 4070;
    D.Invoke(D.Target(3),4);
    Exit;
  B4070:
    v1 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B4074, B4079, B4087, B4093, B4095, B4105, B4108, B4116, B4121, B4127, B4133, B4137, B4143, B4150, B4154, B4157, B4165, B4172, B4175, B4180, B4182, B4190, B4196, B4198, B4201, B4209, B4215, B4219, B4222, B4224, B4228, B4232, B4234, B4237, B4245, B4248, B4250, B4259, B4267, B4272, B4274, B4277, B4279;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4074: goto B4074;
      4079: goto B4079;
      4087: goto B4087;
      4093: goto B4093;
      4095: goto B4095;
      4105: goto B4105;
      4108: goto B4108;
      4116: goto B4116;
      4121: goto B4121;
      4127: goto B4127;
      4133: goto B4133;
      4137: goto B4137;
      4143: goto B4143;
      4150: goto B4150;
      4154: goto B4154;
      4157: goto B4157;
      4165: goto B4165;
      4172: goto B4172;
      4175: goto B4175;
      4180: goto B4180;
      4182: goto B4182;
      4190: goto B4190;
      4196: goto B4196;
      4198: goto B4198;
      4201: goto B4201;
      4209: goto B4209;
      4215: goto B4215;
      4219: goto B4219;
      4222: goto B4222;
      4224: goto B4224;
      4228: goto B4228;
      4232: goto B4232;
      4234: goto B4234;
      4237: goto B4237;
      4245: goto B4245;
      4248: goto B4248;
      4250: goto B4250;
      4259: goto B4259;
      4267: goto B4267;
      4272: goto B4272;
      4274: goto B4274;
      4277: goto B4277;
      4279: goto B4279;
    else D.Trap('invalid continuation') end;
  B4074:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(4079); goto B4079 end;
  B4079:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 68);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4093); goto B4093 end end else begin D.Step(4087); goto B4087 end;
  B4087:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 61);
    D.ResultWord(v2);
    begin D.Step(4093); goto B4093 end;
  B4093:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4279); goto B4279 end else begin D.Step(4095); goto B4095 end;
  B4095:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 61);
    D.Words[D.Check(D.Frame^+7)] := v2;
    if v2=0 then begin D.Step(4154); goto B4154 end else begin D.Step(4105); goto B4105 end;
  B4105:
    PC := 4108;
    D.Invoke(D.Target(3),3);
    Exit;
  B4108:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(4127); goto B4127 end else begin D.Step(4116); goto B4116 end;
  B4116:
    D.ResultWord(31);
    PC := 4121;
    D.Invoke(D.Target(3),5);
    Exit;
  B4121:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(4154); goto B4154 end;
  B4127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v2);
    PC := 4133;
    D.IndirectCall();
    Exit;
  B4133:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 4137;
    D.Invoke(D.Target(3),3);
    Exit;
  B4137:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(4154); goto B4154 end else begin D.Step(4143); goto B4143 end;
  B4143:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(42);
    D.ResultWord(v2);
    PC := 4150;
    D.Invoke(D.Target(3),6);
    Exit;
  B4150:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(4154); goto B4154 end;
  B4154:
    D.ResultWord(68);
    PC := 4157;
    D.Enter(4,D.Frame^);
    Exit;
  B4157:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(4234); goto B4234 end else begin D.Step(4165); goto B4165 end;
  B4165:
    v1 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 4172;
    D.Invoke(D.Target(3),3);
    Exit;
  B4172:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(4182); goto B4182 end else begin D.Step(4175); goto B4175 end;
  B4175:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4180;
    D.Invoke(D.Target(4),17);
    Exit;
  B4180:
    begin D.Step(4237); goto B4237 end;
  B4182:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 39);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4196); goto B4196 end end else begin D.Step(4190); goto B4190 end;
  B4190:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 48);
    D.ResultWord(v2);
    begin D.Step(4196); goto B4196 end;
  B4196:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4224); goto B4224 end else begin D.Step(4198); goto B4198 end;
  B4198:
    PC := 4201;
    D.Invoke(D.Target(3),3);
    Exit;
  B4201:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(4219); goto B4219 end else begin D.Step(4209); goto B4209 end;
  B4209:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v2);
    PC := 4215;
    D.IndirectCall();
    Exit;
  B4215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4219;
    D.Invoke(D.Target(4),16);
    Exit;
  B4219:
    D.ResultWord(31);
    PC := 4222;
    D.Enter(4,D.Frame^);
    Exit;
  B4222:
    begin D.Step(4237); goto B4237 end;
  B4224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 4228;
    D.IndirectCall();
    Exit;
  B4228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4232;
    D.Invoke(D.Target(4),16);
    Exit;
  B4232:
    begin D.Step(4237); goto B4237 end;
  B4234:
    D.ResultWord(31);
    PC := 4237;
    D.Enter(4,D.Frame^);
    Exit;
  B4237:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(4250); goto B4250 end else begin D.Step(4245); goto B4245 end;
  B4245:
    PC := 4248;
    D.Invoke(D.Target(3),3);
    Exit;
  B4248:
    begin D.Step(4157); goto B4157 end;
  B4250:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 25);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4274); goto B4274 end else begin D.Step(4259); goto B4259 end;
  B4259:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(4274); goto B4274 end else begin D.Step(4267); goto B4267 end;
  B4267:
    D.ResultWord(46);
    PC := 4272;
    D.Invoke(D.Target(3),5);
    Exit;
  B4272:
    begin D.Step(4157); goto B4157 end;
  B4274:
    D.ResultWord(25);
    PC := 4277;
    D.Enter(4,D.Frame^);
    Exit;
  B4277:
    begin D.Step(4079); goto B4079 end;
  B4279:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B4280, B4290, B4296, B4302, B4309, B4316, B4320, B4326, B4336, B4337, B4343, B4349, B4356, B4363, B4368, B4369, B4376, B4377, B4384;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4280: goto B4280;
      4290: goto B4290;
      4296: goto B4296;
      4302: goto B4302;
      4309: goto B4309;
      4316: goto B4316;
      4320: goto B4320;
      4326: goto B4326;
      4336: goto B4336;
      4337: goto B4337;
      4343: goto B4343;
      4349: goto B4349;
      4356: goto B4356;
      4363: goto B4363;
      4368: goto B4368;
      4369: goto B4369;
      4376: goto B4376;
      4377: goto B4377;
      4384: goto B4384;
    else D.Trap('invalid continuation') end;
  B4280:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4 = 5);
    if v5=0 then begin D.Step(4337); goto B4337 end else begin D.Step(4290); goto B4290 end;
  B4290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(4337); goto B4337 end else begin D.Step(4296); goto B4296 end;
  B4296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(4337); goto B4337 end else begin D.Step(4302); goto B4302 end;
  B4302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(8)<32) and Odd(Cardinal(v2) shr (8 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4337); goto B4337 end else begin D.Step(4309); goto B4309 end;
  B4309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4316;
    D.Invoke(D.Target(4),49);
    Exit;
  B4316:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(4326); goto B4326 end else begin D.Step(4320); goto B4320 end;
  B4320:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4326;
    D.Invoke(D.Target(3),6);
    Exit;
  B4326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4336;
    D.Invoke(D.Target(6),72);
    Exit;
  B4336:
    D.ReturnFrame();
    Exit;
  B4337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(4377); goto B4377 end else begin D.Step(4343); goto B4343 end;
  B4343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(4377); goto B4377 end else begin D.Step(4349); goto B4349 end;
  B4349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 11);
    if v4=0 then begin D.Step(4377); goto B4377 end else begin D.Step(4356); goto B4356 end;
  B4356:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(4369); goto B4369 end else begin D.Step(4363); goto B4363 end;
  B4363:
    D.ResultWord(68);
    PC := 4368;
    D.Invoke(D.Target(3),4);
    Exit;
  B4368:
    D.ReturnFrame();
    Exit;
  B4369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4376;
    D.Invoke(D.Target(4),29);
    Exit;
  B4376:
    D.ReturnFrame();
    Exit;
  B4377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(47);
    D.ResultWord(v2);
    PC := 4384;
    D.Invoke(D.Target(3),6);
    Exit;
  B4384:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B4385, B4394, B4414, B4419;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4385: goto B4385;
      4394: goto B4394;
      4414: goto B4414;
      4419: goto B4419;
    else D.Trap('invalid continuation') end;
  B4385:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 4394;
    D.Invoke(D.Target(4),1);
    Exit;
  B4394:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+4)] := 72;
    v6 := D.ExternalWord(D.Target(4),3);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4414;
    D.Invoke(D.Target(3),1);
    Exit;
  B4414:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 4419;
    D.Invoke(D.Target(4),9);
    Exit;
  B4419:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B4420, B4429, B4439, B4449, B4454, B4459, B4468, B4477, B4480, B4490, B4500, B4510, B4520, B4525, B4530, B4539;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4420: goto B4420;
      4429: goto B4429;
      4439: goto B4439;
      4449: goto B4449;
      4454: goto B4454;
      4459: goto B4459;
      4468: goto B4468;
      4477: goto B4477;
      4480: goto B4480;
      4490: goto B4490;
      4500: goto B4500;
      4510: goto B4510;
      4520: goto B4520;
      4525: goto B4525;
      4530: goto B4530;
      4539: goto B4539;
    else D.Trap('invalid continuation') end;
  B4420:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 4429;
    D.Invoke(D.Target(4),42);
    Exit;
  B4429:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(4),14);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4439;
    D.Invoke(D.Target(4),43);
    Exit;
  B4439:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(4),7);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4449;
    D.Invoke(D.Target(4),43);
    Exit;
  B4449:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 4454;
    D.Invoke(D.Target(4),44);
    Exit;
  B4454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 4459;
    D.Invoke(D.Target(6),76);
    Exit;
  B4459:
    v1 := -(7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+105;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 4468;
    D.Enter(53,D.Frame^);
    Exit;
  B4468:
    v1 := -(9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+106;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 4477;
    D.Enter(53,D.Frame^);
    Exit;
  B4477:
    PC := 4480;
    D.Invoke(D.Target(4),42);
    Exit;
  B4480:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(4),14);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4490;
    D.Invoke(D.Target(4),43);
    Exit;
  B4490:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(4),7);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4500;
    D.Invoke(D.Target(4),43);
    Exit;
  B4500:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(4),7);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4510;
    D.Invoke(D.Target(4),43);
    Exit;
  B4510:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(4),7);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4520;
    D.Invoke(D.Target(4),43);
    Exit;
  B4520:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 4525;
    D.Invoke(D.Target(4),44);
    Exit;
  B4525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 4530;
    D.Invoke(D.Target(6),76);
    Exit;
  B4530:
    v1 := -(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+108;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 4539;
    D.Enter(53,D.Frame^);
    Exit;
  B4539:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B4540, B4549, B4552, B4554, B4555, B4561, B4567, B4572, B4574, B4581, B4582, B4589, B4593, B4599, B4600, B4607, B4613, B4624, B4629;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4540: goto B4540;
      4549: goto B4549;
      4552: goto B4552;
      4554: goto B4554;
      4555: goto B4555;
      4561: goto B4561;
      4567: goto B4567;
      4572: goto B4572;
      4574: goto B4574;
      4581: goto B4581;
      4582: goto B4582;
      4589: goto B4589;
      4593: goto B4593;
      4599: goto B4599;
      4600: goto B4600;
      4607: goto B4607;
      4613: goto B4613;
      4624: goto B4624;
      4629: goto B4629;
    else D.Trap('invalid continuation') end;
  B4540:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4552); goto B4552 end end else begin D.Step(4549); goto B4549 end;
  B4549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(4552); goto B4552 end;
  B4552:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4555); goto B4555 end else begin D.Step(4554); goto B4554 end;
  B4554:
    D.ReturnFrame();
    Exit;
  B4555:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(4582); goto B4582 end else begin D.Step(4561); goto B4561 end;
  B4561:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 3);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4572); goto B4572 end end else begin D.Step(4567); goto B4567 end;
  B4567:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 12);
    D.ResultWord(v4);
    begin D.Step(4572); goto B4572 end;
  B4572:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4582); goto B4582 end else begin D.Step(4574); goto B4574 end;
  B4574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(50);
    D.ResultWord(v2);
    PC := 4581;
    D.Invoke(D.Target(3),6);
    Exit;
  B4581:
    D.ReturnFrame();
    Exit;
  B4582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4589;
    D.Invoke(D.Target(4),49);
    Exit;
  B4589:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(4600); goto B4600 end else begin D.Step(4593); goto B4593 end;
  B4593:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4599;
    D.Invoke(D.Target(3),6);
    Exit;
  B4599:
    D.ReturnFrame();
    Exit;
  B4600:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4613); goto B4613 end else begin D.Step(4607); goto B4607 end;
  B4607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 4613;
    D.Invoke(D.Target(3),6);
    Exit;
  B4613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v5 = 3);
    if v6=0 then begin D.Step(4629); goto B4629 end else begin D.Step(4624); goto B4624 end;
  B4624:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    begin D.Step(4629); goto B4629 end;
  B4629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v4)+7)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B4638, B4655, B4661, B4664, B4667, B4676, B4682, B4685, B4686, B4690;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4638: goto B4638;
      4655: goto B4655;
      4661: goto B4661;
      4664: goto B4664;
      4667: goto B4667;
      4676: goto B4676;
      4682: goto B4682;
      4685: goto B4685;
      4686: goto B4686;
      4690: goto B4690;
    else D.Trap('invalid continuation') end;
  B4638:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4655;
    D.Invoke(D.Target(3),1);
    Exit;
  B4655:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    PC := 4661;
    D.Invoke(D.Target(4),13);
    Exit;
  B4661:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4667); goto B4667 end else begin D.Step(4664); goto B4664 end;
  B4664:
    D.Trap('TRAP 72');
    Exit;
  B4667:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4676;
    D.Invoke(D.Target(3),1);
    Exit;
  B4676:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    PC := 4682;
    D.Invoke(D.Target(4),13);
    Exit;
  B4682:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4686); goto B4686 end else begin D.Step(4685); goto B4685 end;
  B4685:
    D.ReturnFrame();
    Exit;
  B4686:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4690;
    D.Enter(54,D.Frame^);
    Exit;
  B4690:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B4691, B4698, B4703, B4704, B4714, B4724, B4734;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4691: goto B4691;
      4698: goto B4698;
      4703: goto B4703;
      4704: goto B4704;
      4714: goto B4714;
      4724: goto B4724;
      4734: goto B4734;
    else D.Trap('invalid continuation') end;
  B4691:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <> 7);
    if v4=0 then begin D.Step(4704); goto B4704 end else begin D.Step(4698); goto B4698 end;
  B4698:
    D.ResultWord(42);
    PC := 4703;
    D.Invoke(D.Target(3),4);
    Exit;
  B4703:
    D.ReturnFrame();
    Exit;
  B4704:
    v1 := D.Pool()+110;
    v2 := D.Pool()+111;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 4714;
    D.Enter(56,D.Frame^);
    Exit;
  B4714:
    v1 := D.Pool()+114;
    v2 := D.Pool()+116;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 4724;
    D.Enter(56,D.Frame^);
    Exit;
  B4724:
    v1 := D.Pool()+119;
    v2 := D.Pool()+121;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 4734;
    D.Enter(56,D.Frame^);
    Exit;
  B4734:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B4735, B4749, B4752, B4755, B4763, B4768, B4769, B4776, B4782, B4789, B4792, B4800, B4803, B4811, B4816, B4818, B4828, B4832, B4840, B4845, B4847, B4850, B4853, B4857, B4865, B4868, B4870, B4873, B4875, B4883, B4886, B4894, B4899, B4901, B4907, B4911, B4914, B4916, B4921, B4924;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4735: goto B4735;
      4749: goto B4749;
      4752: goto B4752;
      4755: goto B4755;
      4763: goto B4763;
      4768: goto B4768;
      4769: goto B4769;
      4776: goto B4776;
      4782: goto B4782;
      4789: goto B4789;
      4792: goto B4792;
      4800: goto B4800;
      4803: goto B4803;
      4811: goto B4811;
      4816: goto B4816;
      4818: goto B4818;
      4828: goto B4828;
      4832: goto B4832;
      4840: goto B4840;
      4845: goto B4845;
      4847: goto B4847;
      4850: goto B4850;
      4853: goto B4853;
      4857: goto B4857;
      4865: goto B4865;
      4868: goto B4868;
      4870: goto B4870;
      4873: goto B4873;
      4875: goto B4875;
      4883: goto B4883;
      4886: goto B4886;
      4894: goto B4894;
      4899: goto B4899;
      4901: goto B4901;
      4907: goto B4907;
      4911: goto B4911;
      4914: goto B4914;
      4916: goto B4916;
      4921: goto B4921;
      4924: goto B4924;
    else D.Trap('invalid continuation') end;
  B4735:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 24);
    if v2=0 then begin D.Step(4752); goto B4752 end else begin D.Step(4749); goto B4749 end;
  B4749:
    D.Trap('TRAP 72');
    Exit;
  B4752:
    PC := 4755;
    D.Invoke(D.Target(3),3);
    Exit;
  B4755:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(4769); goto B4769 end else begin D.Step(4763); goto B4763 end;
  B4763:
    D.ResultWord(31);
    PC := 4768;
    D.Invoke(D.Target(3),5);
    Exit;
  B4768:
    D.ReturnFrame();
    Exit;
  B4769:
    v1 := D.Pool()+124;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 4776;
    D.Invoke(D.Target(3),1);
    Exit;
  B4776:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(4789); goto B4789 end else begin D.Step(4782); goto B4782 end;
  B4782:
    v1 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(14);
    D.ResultWord(v1);
    PC := 4789;
    D.Invoke(D.Target(3),6);
    Exit;
  B4789:
    PC := 4792;
    D.Invoke(D.Target(3),3);
    Exit;
  B4792:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(4875); goto B4875 end else begin D.Step(4800); goto B4800 end;
  B4800:
    PC := 4803;
    D.Invoke(D.Target(3),3);
    Exit;
  B4803:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(4818); goto B4818 end else begin D.Step(4811); goto B4811 end;
  B4811:
    D.ResultWord(31);
    PC := 4816;
    D.Invoke(D.Target(3),5);
    Exit;
  B4816:
    begin D.Step(4870); goto B4870 end;
  B4818:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4828;
    D.Invoke(D.Target(4),14);
    Exit;
  B4828:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 4832;
    D.Invoke(D.Target(3),3);
    Exit;
  B4832:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 39);
    if v2=0 then begin D.Step(4847); goto B4847 end else begin D.Step(4840); goto B4840 end;
  B4840:
    D.ResultWord(39);
    PC := 4845;
    D.Invoke(D.Target(3),5);
    Exit;
  B4845:
    begin D.Step(4870); goto B4870 end;
  B4847:
    PC := 4850;
    D.Invoke(D.Target(3),3);
    Exit;
  B4850:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4853;
    D.Enter(7,D.Frame^);
    Exit;
  B4853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4857;
    D.Enter(54,D.Frame^);
    Exit;
  B4857:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 25);
    if v2=0 then begin D.Step(4870); goto B4870 end else begin D.Step(4865); goto B4865 end;
  B4865:
    PC := 4868;
    D.Invoke(D.Target(3),3);
    Exit;
  B4868:
    begin D.Step(4803); goto B4803 end;
  B4870:
    D.ResultWord(43);
    PC := 4873;
    D.Enter(4,D.Frame^);
    Exit;
  B4873:
    begin D.Step(4921); goto B4921 end;
  B4875:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 39);
    if v2=0 then begin D.Step(4916); goto B4916 end else begin D.Step(4883); goto B4883 end;
  B4883:
    PC := 4886;
    D.Invoke(D.Target(3),3);
    Exit;
  B4886:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(4901); goto B4901 end else begin D.Step(4894); goto B4894 end;
  B4894:
    D.ResultWord(31);
    PC := 4899;
    D.Invoke(D.Target(3),5);
    Exit;
  B4899:
    begin D.Step(4921); goto B4921 end;
  B4901:
    v1 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v1);
    PC := 4907;
    D.Invoke(D.Target(4),12);
    Exit;
  B4907:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 4911;
    D.Invoke(D.Target(3),3);
    Exit;
  B4911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4914;
    D.Enter(55,D.Frame^);
    Exit;
  B4914:
    begin D.Step(4921); goto B4921 end;
  B4916:
    D.ResultWord(36);
    PC := 4921;
    D.Invoke(D.Target(3),4);
    Exit;
  B4921:
    D.ResultWord(25);
    PC := 4924;
    D.Enter(4,D.Frame^);
    Exit;
  B4924:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B4925, B4939, B4942, B4945, B4953, B4959, B4966, B4969, B4974, B4978, B4979, B4982, B4990, B4995, B5008, B5011, B5013, B5021, B5026, B5028, B5031, B5032;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4925: goto B4925;
      4939: goto B4939;
      4942: goto B4942;
      4945: goto B4945;
      4953: goto B4953;
      4959: goto B4959;
      4966: goto B4966;
      4969: goto B4969;
      4974: goto B4974;
      4978: goto B4978;
      4979: goto B4979;
      4982: goto B4982;
      4990: goto B4990;
      4995: goto B4995;
      5008: goto B5008;
      5011: goto B5011;
      5013: goto B5013;
      5021: goto B5021;
      5026: goto B5026;
      5028: goto B5028;
      5031: goto B5031;
      5032: goto B5032;
    else D.Trap('invalid continuation') end;
  B4925:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 67);
    if v2=0 then begin D.Step(4942); goto B4942 end else begin D.Step(4939); goto B4939 end;
  B4939:
    D.Trap('TRAP 72');
    Exit;
  B4942:
    PC := 4945;
    D.Invoke(D.Target(3),3);
    Exit;
  B4945:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(5032); goto B5032 end else begin D.Step(4953); goto B4953 end;
  B4953:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4959;
    D.Invoke(D.Target(4),1);
    Exit;
  B4959:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4966;
    D.Invoke(D.Target(4),8);
    Exit;
  B4966:
    PC := 4969;
    D.Invoke(D.Target(3),3);
    Exit;
  B4969:
    v1 := D.ExternalWord(D.Target(3),2);
    if v1=0 then begin D.Step(4979); goto B4979 end else begin D.Step(4974); goto B4974 end;
  B4974:
    D.ResultWord(0);
    PC := 4978;
    D.Invoke(D.Target(3),5);
    Exit;
  B4978:
    D.ReturnFrame();
    Exit;
  B4979:
    PC := 4982;
    D.Invoke(D.Target(3),3);
    Exit;
  B4982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 10);
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    PC := 4990;
    D.Enter(6,D.Frame^);
    Exit;
  B4990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4995;
    D.Invoke(D.Target(6),15);
    Exit;
  B4995:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 10);
    v4 := D.ExternalWord(D.Target(3),2);
    v5 := Ord(v4 = 25);
    if v5=0 then begin D.Step(5013); goto B5013 end else begin D.Step(5008); goto B5008 end;
  B5008:
    PC := 5011;
    D.Invoke(D.Target(3),3);
    Exit;
  B5011:
    begin D.Step(4945); goto B4945 end;
  B5013:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(5028); goto B5028 end else begin D.Step(5021); goto B5021 end;
  B5021:
    D.ResultWord(25);
    PC := 5026;
    D.Invoke(D.Target(3),5);
    Exit;
  B5026:
    begin D.Step(4945); goto B4945 end;
  B5028:
    D.ResultWord(25);
    PC := 5031;
    D.Enter(4,D.Frame^);
    Exit;
  B5031:
    D.ReturnFrame();
    Exit;
  B5032:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B5033, B5049, B5052, B5057, B5063, B5066, B5070, B5074, B5076, B5078, B5079, B5085, B5087, B5093, B5104, B5108, B5110, B5115;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5033: goto B5033;
      5049: goto B5049;
      5052: goto B5052;
      5057: goto B5057;
      5063: goto B5063;
      5066: goto B5066;
      5070: goto B5070;
      5074: goto B5074;
      5076: goto B5076;
      5078: goto B5078;
      5079: goto B5079;
      5085: goto B5085;
      5087: goto B5087;
      5093: goto B5093;
      5104: goto B5104;
      5108: goto B5108;
      5110: goto B5110;
      5115: goto B5115;
    else D.Trap('invalid continuation') end;
  B5033:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(5052); goto B5052 end else begin D.Step(5049); goto B5049 end;
  B5049:
    D.Trap('TRAP 72');
    Exit;
  B5052:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 5057;
    D.Invoke(D.Target(2),11);
    Exit;
  B5057:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 5063;
    D.Enter(36,D.Frame^);
    Exit;
  B5063:
    PC := 5066;
    D.Invoke(D.Target(3),3);
    Exit;
  B5066:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(5074); goto B5074 end else begin D.Step(5070); goto B5070 end;
  B5070:
    D.Words[D.Check(D.Frame^+7)] := 4;
    begin D.Step(5076); goto B5076 end;
  B5074:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(5076); goto B5076 end;
  B5076:
    PC := 5078;
    D.Enter(39,D.Frame^);
    Exit;
  B5078:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(5079); goto B5079 end;
  B5079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5085;
    D.Invoke(D.Target(2),14);
    Exit;
  B5085:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5110); goto B5110 end else begin D.Step(5087); goto B5087 end;
  B5087:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 5093;
    D.Invoke(D.Target(4),1);
    Exit;
  B5093:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5104;
    D.Invoke(D.Target(4),8);
    Exit;
  B5104:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5108;
    D.Invoke(D.Target(6),68);
    Exit;
  B5108:
    begin D.Step(5079); goto B5079 end;
  B5110:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 5115;
    D.Invoke(D.Target(2),12);
    Exit;
  B5115:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B5116, B5120, B5128, B5130, B5133, B5135;
  var v1, v2: LongInt;
  begin
    case PC of
      5116: goto B5116;
      5120: goto B5120;
      5128: goto B5128;
      5130: goto B5130;
      5133: goto B5133;
      5135: goto B5135;
    else D.Trap('invalid continuation') end;
  B5116:
    v1 := D.Argument();
    D.Store(v1);
    PC := 5120;
    D.Invoke(D.Target(3),3);
    Exit;
  B5120:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(5135); goto B5135 end else begin D.Step(5128); goto B5128 end;
  B5128:
    PC := 5130;
    D.Enter(61,D.Frame^);
    Exit;
  B5130:
    D.ResultWord(25);
    PC := 5133;
    D.Enter(4,D.Frame^);
    Exit;
  B5133:
    begin D.Step(5120); goto B5120 end;
  B5135:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B5136, B5152, B5155, B5158, B5166, B5173, B5179, B5182, B5192, B5194, B5200, B5207, B5214, B5219, B5224, B5228, B5230, B5235, B5237, B5240, B5246, B5251, B5263, B5277, B5283, B5291, B5295, B5301, B5307, B5317, B5324, B5330, B5334, B5337, B5339;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5136: goto B5136;
      5152: goto B5152;
      5155: goto B5155;
      5158: goto B5158;
      5166: goto B5166;
      5173: goto B5173;
      5179: goto B5179;
      5182: goto B5182;
      5192: goto B5192;
      5194: goto B5194;
      5200: goto B5200;
      5207: goto B5207;
      5214: goto B5214;
      5219: goto B5219;
      5224: goto B5224;
      5228: goto B5228;
      5230: goto B5230;
      5235: goto B5235;
      5237: goto B5237;
      5240: goto B5240;
      5246: goto B5246;
      5251: goto B5251;
      5263: goto B5263;
      5277: goto B5277;
      5283: goto B5283;
      5291: goto B5291;
      5295: goto B5295;
      5301: goto B5301;
      5307: goto B5307;
      5317: goto B5317;
      5324: goto B5324;
      5330: goto B5330;
      5334: goto B5334;
      5337: goto B5337;
      5339: goto B5339;
    else D.Trap('invalid continuation') end;
  B5136:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 63);
    if v2=0 then begin D.Step(5155); goto B5155 end else begin D.Step(5152); goto B5152 end;
  B5152:
    D.Trap('TRAP 72');
    Exit;
  B5155:
    PC := 5158;
    D.Invoke(D.Target(3),3);
    Exit;
  B5158:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(5339); goto B5339 end else begin D.Step(5166); goto B5166 end;
  B5166:
    v1 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 5173;
    D.Invoke(D.Target(3),3);
    Exit;
  B5173:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5283); goto B5283 end else begin D.Step(5179); goto B5179 end;
  B5179:
    PC := 5182;
    D.Invoke(D.Target(3),3);
    Exit;
  B5182:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5192;
    D.Invoke(D.Target(4),13);
    Exit;
  B5192:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5240); goto B5240 end else begin D.Step(5194); goto B5194 end;
  B5194:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(5230); goto B5230 end else begin D.Step(5200); goto B5200 end;
  B5200:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 11);
    if v4=0 then begin D.Step(5230); goto B5230 end else begin D.Step(5207); goto B5207 end;
  B5207:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(5219); goto B5219 end else begin D.Step(5214); goto B5214 end;
  B5214:
    D.ResultWord(68);
    PC := 5219;
    D.Invoke(D.Target(3),4);
    Exit;
  B5219:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 5224;
    D.Enter(39,D.Frame^);
    Exit;
  B5224:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 5228;
    D.Invoke(D.Target(4),29);
    Exit;
  B5228:
    begin D.Step(5334); goto B5334 end;
  B5230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(15);
    D.ResultWord(v1);
    PC := 5235;
    D.Invoke(D.Target(3),6);
    Exit;
  B5235:
    PC := 5237;
    D.Enter(39,D.Frame^);
    Exit;
  B5237:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(5334); goto B5334 end;
  B5240:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5246;
    D.Invoke(D.Target(4),1);
    Exit;
  B5246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5251;
    D.Invoke(D.Target(4),8);
    Exit;
  B5251:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 10);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.SaveValues();
    PC := 5263;
    D.Enter(39,D.Frame^);
    Exit;
  B5263:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Check(v5);
    D.Words[v6] := D.Words[v6] and not (1 shl 10);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(5334); goto B5334 end else begin D.Step(5277); goto B5277 end;
  B5277:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(5334); goto B5334 end;
  B5283:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 25);
    if v2=0 then begin D.Step(5330); goto B5330 end else begin D.Step(5291); goto B5291 end;
  B5291:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5330); goto B5330 end else begin D.Step(5295); goto B5295 end;
  B5295:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5301;
    D.Invoke(D.Target(4),1);
    Exit;
  B5301:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(1);
    PC := 5307;
    D.Invoke(D.Target(4),37);
    Exit;
  B5307:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5317;
    D.Invoke(D.Target(4),8);
    Exit;
  B5317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(5334); goto B5334 end else begin D.Step(5324); goto B5324 end;
  B5324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(5334); goto B5334 end;
  B5330:
    D.ResultWord(0);
    PC := 5334;
    D.Invoke(D.Target(3),5);
    Exit;
  B5334:
    D.ResultWord(25);
    PC := 5337;
    D.Enter(4,D.Frame^);
    Exit;
  B5337:
    begin D.Step(5158); goto B5158 end;
  B5339:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B5340, B5354, B5357, B5360, B5368, B5379, B5386, B5389, B5395, B5406, B5410, B5415, B5420, B5428, B5431, B5439, B5447, B5453, B5456, B5458, B5467, B5473, B5475, B5479, B5481, B5486, B5492, B5504, B5511, B5515, B5518, B5520, B5525, B5528;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5340: goto B5340;
      5354: goto B5354;
      5357: goto B5357;
      5360: goto B5360;
      5368: goto B5368;
      5379: goto B5379;
      5386: goto B5386;
      5389: goto B5389;
      5395: goto B5395;
      5406: goto B5406;
      5410: goto B5410;
      5415: goto B5415;
      5420: goto B5420;
      5428: goto B5428;
      5431: goto B5431;
      5439: goto B5439;
      5447: goto B5447;
      5453: goto B5453;
      5456: goto B5456;
      5458: goto B5458;
      5467: goto B5467;
      5473: goto B5473;
      5475: goto B5475;
      5479: goto B5479;
      5481: goto B5481;
      5486: goto B5486;
      5492: goto B5492;
      5504: goto B5504;
      5511: goto B5511;
      5515: goto B5515;
      5518: goto B5518;
      5520: goto B5520;
      5525: goto B5525;
      5528: goto B5528;
    else D.Trap('invalid continuation') end;
  B5340:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 70);
    if v2=0 then begin D.Step(5357); goto B5357 end else begin D.Step(5354); goto B5354 end;
  B5354:
    D.Trap('TRAP 72');
    Exit;
  B5357:
    PC := 5360;
    D.Invoke(D.Target(3),3);
    Exit;
  B5360:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(5379); goto B5379 end else begin D.Step(5368); goto B5368 end;
  B5368:
    v1 := D.Pool()+126;
    v2 := -(1);
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5379;
    D.Invoke(D.Target(3),7);
    Exit;
  B5379:
    v1 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 5386;
    D.Invoke(D.Target(3),3);
    Exit;
  B5386:
    D.ResultWord(25);
    PC := 5389;
    D.Enter(4,D.Frame^);
    Exit;
  B5389:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 5395;
    D.Invoke(D.Target(4),1);
    Exit;
  B5395:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Global(10);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5406;
    D.Invoke(D.Target(4),8);
    Exit;
  B5406:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5410;
    D.Invoke(D.Target(4),4);
    Exit;
  B5410:
    v1 := D.Token(4,15);
    D.ResultWord(v1);
    PC := 5415;
    D.Enter(50,D.Frame^);
    Exit;
  B5415:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5420;
    D.Invoke(D.Target(2),11);
    Exit;
  B5420:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 65);
    if v2=0 then begin D.Step(5456); goto B5456 end else begin D.Step(5428); goto B5428 end;
  B5428:
    PC := 5431;
    D.Invoke(D.Target(3),3);
    Exit;
  B5431:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 75);
    if v2=0 then begin D.Step(5447); goto B5447 end else begin D.Step(5439); goto B5439 end;
  B5439:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 4);
    PC := 5447;
    D.Invoke(D.Target(3),3);
    Exit;
  B5447:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 5453;
    D.Enter(36,D.Frame^);
    Exit;
  B5453:
    PC := 5456;
    D.Invoke(D.Target(3),3);
    Exit;
  B5456:
    PC := 5458;
    D.Enter(58,D.Frame^);
    Exit;
  B5458:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalAddress(D.Target(3),3);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    begin D.Step(5467); goto B5467 end;
  B5467:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5473;
    D.Invoke(D.Target(2),14);
    Exit;
  B5473:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5481); goto B5481 end else begin D.Step(5475); goto B5475 end;
  B5475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5479;
    D.Invoke(D.Target(4),18);
    Exit;
  B5479:
    begin D.Step(5467); goto B5467 end;
  B5481:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5486;
    D.Invoke(D.Target(2),12);
    Exit;
  B5486:
    v1 := D.Token(0,51);
    D.ResultWord(v1);
    PC := 5492;
    D.Invoke(D.Target(4),6);
    Exit;
  B5492:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 = 31);
    if v3=0 then begin D.Step(5520); goto B5520 end else begin D.Step(5504); goto B5504 end;
  B5504:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(5515); goto B5515 end else begin D.Step(5511); goto B5511 end;
  B5511:
    D.ResultWord(8);
    PC := 5515;
    D.Invoke(D.Target(3),4);
    Exit;
  B5515:
    PC := 5518;
    D.Invoke(D.Target(3),3);
    Exit;
  B5518:
    begin D.Step(5525); goto B5525 end;
  B5520:
    D.ResultWord(31);
    PC := 5525;
    D.Invoke(D.Target(3),5);
    Exit;
  B5525:
    D.ResultWord(25);
    PC := 5528;
    D.Enter(4,D.Frame^);
    Exit;
  B5528:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B5529, B5546, B5552, B5557, B5558, B5564, B5569, B5581, B5584, B5590, B5598, B5601, B5605, B5615, B5623, B5630, B5637, B5642, B5647, B5649, B5655, B5658, B5663, B5665, B5668, B5676, B5679, B5681, B5690, B5698, B5703, B5705, B5708, B5718, B5721, B5724, B5727, B5731, B5736, B5742, B5744, B5751, B5759, B5761, B5764, B5772, B5778, B5780, B5788, B5795, B5802, B5806, B5814, B5820, B5826, B5829, B5831, B5836, B5841, B5846, B5852, B5854, B5860, B5869, B5872, B5875, B5880, B5888, B5891, B5901, B5904, B5908, B5916, B5923, B5928, B5931, B5934, B5937, B5941, B5946, B5951, B5953, B5961, B5968, B5970, B5978, B5983, B5989, B5996, B5999, B6002, B6007, B6012, B6020, B6023, B6026;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5529: goto B5529;
      5546: goto B5546;
      5552: goto B5552;
      5557: goto B5557;
      5558: goto B5558;
      5564: goto B5564;
      5569: goto B5569;
      5581: goto B5581;
      5584: goto B5584;
      5590: goto B5590;
      5598: goto B5598;
      5601: goto B5601;
      5605: goto B5605;
      5615: goto B5615;
      5623: goto B5623;
      5630: goto B5630;
      5637: goto B5637;
      5642: goto B5642;
      5647: goto B5647;
      5649: goto B5649;
      5655: goto B5655;
      5658: goto B5658;
      5663: goto B5663;
      5665: goto B5665;
      5668: goto B5668;
      5676: goto B5676;
      5679: goto B5679;
      5681: goto B5681;
      5690: goto B5690;
      5698: goto B5698;
      5703: goto B5703;
      5705: goto B5705;
      5708: goto B5708;
      5718: goto B5718;
      5721: goto B5721;
      5724: goto B5724;
      5727: goto B5727;
      5731: goto B5731;
      5736: goto B5736;
      5742: goto B5742;
      5744: goto B5744;
      5751: goto B5751;
      5759: goto B5759;
      5761: goto B5761;
      5764: goto B5764;
      5772: goto B5772;
      5778: goto B5778;
      5780: goto B5780;
      5788: goto B5788;
      5795: goto B5795;
      5802: goto B5802;
      5806: goto B5806;
      5814: goto B5814;
      5820: goto B5820;
      5826: goto B5826;
      5829: goto B5829;
      5831: goto B5831;
      5836: goto B5836;
      5841: goto B5841;
      5846: goto B5846;
      5852: goto B5852;
      5854: goto B5854;
      5860: goto B5860;
      5869: goto B5869;
      5872: goto B5872;
      5875: goto B5875;
      5880: goto B5880;
      5888: goto B5888;
      5891: goto B5891;
      5901: goto B5901;
      5904: goto B5904;
      5908: goto B5908;
      5916: goto B5916;
      5923: goto B5923;
      5928: goto B5928;
      5931: goto B5931;
      5934: goto B5934;
      5937: goto B5937;
      5941: goto B5941;
      5946: goto B5946;
      5951: goto B5951;
      5953: goto B5953;
      5961: goto B5961;
      5968: goto B5968;
      5970: goto B5970;
      5978: goto B5978;
      5983: goto B5983;
      5989: goto B5989;
      5996: goto B5996;
      5999: goto B5999;
      6002: goto B6002;
      6007: goto B6007;
      6012: goto B6012;
      6020: goto B6020;
      6023: goto B6023;
      6026: goto B6026;
    else D.Trap('invalid continuation') end;
  B5529:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 <> 42);
    if v3=0 then begin D.Step(5558); goto B5558 end else begin D.Step(5546); goto B5546 end;
  B5546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5557); goto B5557 end else begin D.Step(5552); goto B5552 end;
  B5552:
    D.ResultWord(49);
    PC := 5557;
    D.Invoke(D.Target(3),4);
    Exit;
  B5557:
    D.ReturnFrame();
    Exit;
  B5558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    PC := 5564;
    D.Invoke(D.Target(3),3);
    Exit;
  B5564:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 5569;
    D.Invoke(D.Target(2),11);
    Exit;
  B5569:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(5590); goto B5590 end else begin D.Step(5581); goto B5581 end;
  B5581:
    PC := 5584;
    D.Invoke(D.Target(3),3);
    Exit;
  B5584:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(5615); goto B5615 end;
  B5590:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(5605); goto B5605 end else begin D.Step(5598); goto B5598 end;
  B5598:
    PC := 5601;
    D.Invoke(D.Target(3),3);
    Exit;
  B5601:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(5615); goto B5615 end;
  B5605:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5875); goto B5875 end else begin D.Step(5615); goto B5615 end;
  B5615:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(5665); goto B5665 end else begin D.Step(5623); goto B5623 end;
  B5623:
    v1 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 5630;
    D.Invoke(D.Target(3),3);
    Exit;
  B5630:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 11);
    if v2=0 then begin D.Step(5658); goto B5658 end else begin D.Step(5637); goto B5637 end;
  B5637:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(5649); goto B5649 end else begin D.Step(5642); goto B5642 end;
  B5642:
    D.ResultWord(36);
    PC := 5647;
    D.Invoke(D.Target(3),4);
    Exit;
  B5647:
    begin D.Step(5655); goto B5655 end;
  B5649:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],2048);
    begin D.Step(5655); goto B5655 end;
  B5655:
    PC := 5658;
    D.Invoke(D.Target(3),3);
    Exit;
  B5658:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5663;
    D.Invoke(D.Target(2),13);
    Exit;
  B5663:
    begin D.Step(5668); goto B5668 end;
  B5665:
    D.ResultWord(31);
    PC := 5668;
    D.Enter(4,D.Frame^);
    Exit;
  B5668:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(5681); goto B5681 end else begin D.Step(5676); goto B5676 end;
  B5676:
    PC := 5679;
    D.Invoke(D.Target(3),3);
    Exit;
  B5679:
    begin D.Step(5615); goto B5615 end;
  B5681:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 39);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5705); goto B5705 end else begin D.Step(5690); goto B5690 end;
  B5690:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(5705); goto B5705 end else begin D.Step(5698); goto B5698 end;
  B5698:
    D.ResultWord(46);
    PC := 5703;
    D.Invoke(D.Target(3),5);
    Exit;
  B5703:
    begin D.Step(5615); goto B5615 end;
  B5705:
    D.ResultWord(39);
    PC := 5708;
    D.Enter(4,D.Frame^);
    Exit;
  B5708:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 64);
    D.Words[D.Check(D.Frame^+6)] := v2;
    if v2=0 then begin D.Step(5724); goto B5724 end else begin D.Step(5718); goto B5718 end;
  B5718:
    PC := 5721;
    D.Invoke(D.Target(3),3);
    Exit;
  B5721:
    D.ResultWord(52);
    PC := 5724;
    D.Enter(4,D.Frame^);
    Exit;
  B5724:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5727;
    D.Enter(7,D.Frame^);
    Exit;
  B5727:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5731;
    D.Invoke(D.Target(4),21);
    Exit;
  B5731:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5841); goto B5841 end else begin D.Step(5736); goto B5736 end;
  B5736:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5742;
    D.Invoke(D.Target(2),14);
    Exit;
  B5742:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5841); goto B5841 end else begin D.Step(5744); goto B5744 end;
  B5744:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 2048);
    if v2=0 then begin D.Step(5759); goto B5759 end else begin D.Step(5751); goto B5751 end;
  B5751:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (2048));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(5761); goto B5761 end;
  B5759:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(5761); goto B5761 end;
  B5761:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(5795); goto B5795 end else begin D.Step(5764); goto B5764 end;
  B5764:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 16);
    if v4=0 then begin D.Step(5780); goto B5780 end else begin D.Step(5772); goto B5772 end;
  B5772:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(21);
    D.ResultWord(v1);
    PC := 5778;
    D.Invoke(D.Target(3),6);
    Exit;
  B5778:
    begin D.Step(5806); goto B5806 end;
  B5780:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5788;
    D.Invoke(D.Target(4),46);
    Exit;
  B5788:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    begin D.Step(5806); goto B5806 end;
  B5795:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5802;
    D.Invoke(D.Target(4),46);
    Exit;
  B5802:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(5806); goto B5806 end;
  B5806:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v3 and (1);
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(5820); goto B5820 end else begin D.Step(5814); goto B5814 end;
  B5814:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(21);
    D.ResultWord(v1);
    PC := 5820;
    D.Invoke(D.Target(3),6);
    Exit;
  B5820:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5829); goto B5829 end end else begin D.Step(5826); goto B5826 end;
  B5826:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(5829); goto B5829 end;
  B5829:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5836); goto B5836 end else begin D.Step(5831); goto B5831 end;
  B5831:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    begin D.Step(5836); goto B5836 end;
  B5836:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5731); goto B5731 end;
  B5841:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5860); goto B5860 end else begin D.Step(5846); goto B5846 end;
  B5846:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5852;
    D.Invoke(D.Target(2),14);
    Exit;
  B5852:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5860); goto B5860 end else begin D.Step(5854); goto B5854 end;
  B5854:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(49);
    D.ResultWord(v1);
    PC := 5860;
    D.Invoke(D.Target(3),6);
    Exit;
  B5860:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 43);
    if v2=0 then begin D.Step(5569); goto B5569 end else begin D.Step(5869); goto B5869 end;
  B5869:
    D.ResultWord(25);
    PC := 5872;
    D.Enter(4,D.Frame^);
    Exit;
  B5872:
    begin D.Step(5569); goto B5569 end;
  B5875:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 5880;
    D.Invoke(D.Target(2),12);
    Exit;
  B5880:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 57);
    if v2=0 then begin D.Step(5999); goto B5999 end else begin D.Step(5888); goto B5888 end;
  B5888:
    PC := 5891;
    D.Invoke(D.Target(3),3);
    Exit;
  B5891:
    D.Words[D.Check(D.Frame^+8)] := 6;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(5908); goto B5908 end else begin D.Step(5901); goto B5901 end;
  B5901:
    PC := 5904;
    D.Invoke(D.Target(3),3);
    Exit;
  B5904:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 xor (5);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(5908); goto B5908 end;
  B5908:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(5923); goto B5923 end else begin D.Step(5916); goto B5916 end;
  B5916:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(5928); goto B5928 end;
  B5923:
    D.ResultWord(31);
    PC := 5928;
    D.Invoke(D.Target(3),5);
    Exit;
  B5928:
    PC := 5931;
    D.Invoke(D.Target(3),3);
    Exit;
  B5931:
    D.ResultWord(39);
    PC := 5934;
    D.Enter(4,D.Frame^);
    Exit;
  B5934:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5937;
    D.Enter(7,D.Frame^);
    Exit;
  B5937:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5941;
    D.Invoke(D.Target(4),21);
    Exit;
  B5941:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5953); goto B5953 end else begin D.Step(5946); goto B5946 end;
  B5946:
    D.ResultWord(49);
    PC := 5951;
    D.Invoke(D.Target(3),4);
    Exit;
  B5951:
    begin D.Step(5999); goto B5999 end;
  B5953:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 16);
    if v4=0 then begin D.Step(5970); goto B5970 end else begin D.Step(5961); goto B5961 end;
  B5961:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(21);
    D.ResultWord(v2);
    PC := 5968;
    D.Invoke(D.Target(3),6);
    Exit;
  B5968:
    begin D.Step(5983); goto B5983 end;
  B5970:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5978;
    D.Invoke(D.Target(4),46);
    Exit;
  B5978:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    begin D.Step(5983); goto B5983 end;
  B5983:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(5996); goto B5996 end else begin D.Step(5989); goto B5989 end;
  B5989:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(21);
    D.ResultWord(v2);
    PC := 5996;
    D.Invoke(D.Target(3),6);
    Exit;
  B5996:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5999); goto B5999 end;
  B5999:
    D.ResultWord(43);
    PC := 6002;
    D.Enter(4,D.Frame^);
    Exit;
  B6002:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6012); goto B6012 end else begin D.Step(6007); goto B6007 end;
  B6007:
    D.ResultWord(49);
    PC := 6012;
    D.Invoke(D.Target(3),4);
    Exit;
  B6012:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 39);
    if v2=0 then begin PC := 6060; Exit end else begin D.Step(6020); goto B6020 end;
  B6020:
    PC := 6023;
    D.Invoke(D.Target(3),3);
    Exit;
  B6023:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6026;
    D.Enter(7,D.Frame^);
    Exit;
  B6026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6030;
    D.Invoke(D.Target(4),21);
    Exit;
  end;
  procedure Routine64_1;
  label B6030, B6036, B6042, B6049, B6054, B6059, B6060, B6066, B6071;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6030: goto B6030;
      6036: goto B6036;
      6042: goto B6042;
      6049: goto B6049;
      6054: goto B6054;
      6059: goto B6059;
      6060: goto B6060;
      6066: goto B6066;
      6071: goto B6071;
    else D.Trap('invalid continuation') end;
  B6030:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 6036;
    D.Invoke(D.Target(4),25);
    Exit;
  B6036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(6054); goto B6054 end else begin D.Step(6042); goto B6042 end;
  B6042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6049;
    D.Invoke(D.Target(4),46);
    Exit;
  B6049:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.ReturnFrame();
    Exit;
  B6054:
    D.ResultWord(21);
    PC := 6059;
    D.Invoke(D.Target(3),4);
    Exit;
  B6059:
    D.ReturnFrame();
    Exit;
  B6060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 12);
    if v3=0 then begin D.Step(6071); goto B6071 end else begin D.Step(6066); goto B6066 end;
  B6066:
    D.ResultWord(21);
    PC := 6071;
    D.Invoke(D.Target(3),4);
    Exit;
  B6071:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B6072, B6087, B6096, B6100, B6102, B6105, B6110, B6120, B6123, B6129, B6137, B6140, B6144, B6149, B6151, B6157, B6166, B6174, B6181, B6188, B6193, B6198, B6200, B6206, B6209, B6214, B6216, B6219, B6227, B6230, B6232, B6241, B6249, B6254, B6256, B6259, B6261, B6262, B6268, B6270, B6277, B6290, B6293, B6300, B6303, B6311, B6314, B6316, B6321, B6329, B6332, B6342, B6345, B6349, B6357, B6362, B6366, B6370, B6373, B6376, B6379, B6383, B6391, B6396, B6397, B6400, B6403, B6408;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6072: goto B6072;
      6087: goto B6087;
      6096: goto B6096;
      6100: goto B6100;
      6102: goto B6102;
      6105: goto B6105;
      6110: goto B6110;
      6120: goto B6120;
      6123: goto B6123;
      6129: goto B6129;
      6137: goto B6137;
      6140: goto B6140;
      6144: goto B6144;
      6149: goto B6149;
      6151: goto B6151;
      6157: goto B6157;
      6166: goto B6166;
      6174: goto B6174;
      6181: goto B6181;
      6188: goto B6188;
      6193: goto B6193;
      6198: goto B6198;
      6200: goto B6200;
      6206: goto B6206;
      6209: goto B6209;
      6214: goto B6214;
      6216: goto B6216;
      6219: goto B6219;
      6227: goto B6227;
      6230: goto B6230;
      6232: goto B6232;
      6241: goto B6241;
      6249: goto B6249;
      6254: goto B6254;
      6256: goto B6256;
      6259: goto B6259;
      6261: goto B6261;
      6262: goto B6262;
      6268: goto B6268;
      6270: goto B6270;
      6277: goto B6277;
      6290: goto B6290;
      6293: goto B6293;
      6300: goto B6300;
      6303: goto B6303;
      6311: goto B6311;
      6314: goto B6314;
      6316: goto B6316;
      6321: goto B6321;
      6329: goto B6329;
      6332: goto B6332;
      6342: goto B6342;
      6345: goto B6345;
      6349: goto B6349;
      6357: goto B6357;
      6362: goto B6362;
      6366: goto B6366;
      6370: goto B6370;
      6373: goto B6373;
      6376: goto B6376;
      6379: goto B6379;
      6383: goto B6383;
      6391: goto B6391;
      6396: goto B6396;
      6397: goto B6397;
      6400: goto B6400;
      6403: goto B6403;
      6408: goto B6408;
    else D.Trap('invalid continuation') end;
  B6072:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    PC := 6087;
    D.Invoke(D.Target(4),42);
    Exit;
  B6087:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 <> 42);
    if v3=0 then begin D.Step(6102); goto B6102 end else begin D.Step(6096); goto B6096 end;
  B6096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6100;
    D.Invoke(D.Target(4),44);
    Exit;
  B6100:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B6102:
    PC := 6105;
    D.Invoke(D.Target(3),3);
    Exit;
  B6105:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 6110;
    D.Invoke(D.Target(2),11);
    Exit;
  B6110:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(6129); goto B6129 end else begin D.Step(6120); goto B6120 end;
  B6120:
    PC := 6123;
    D.Invoke(D.Target(3),3);
    Exit;
  B6123:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(6166); goto B6166 end;
  B6129:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(6157); goto B6157 end else begin D.Step(6137); goto B6137 end;
  B6137:
    PC := 6140;
    D.Invoke(D.Target(3),3);
    Exit;
  B6140:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6151); goto B6151 end else begin D.Step(6144); goto B6144 end;
  B6144:
    D.ResultWord(37);
    PC := 6149;
    D.Invoke(D.Target(3),4);
    Exit;
  B6149:
    begin D.Step(6166); goto B6166 end;
  B6151:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(6166); goto B6166 end;
  B6157:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6316); goto B6316 end else begin D.Step(6166); goto B6166 end;
  B6166:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(6216); goto B6216 end else begin D.Step(6174); goto B6174 end;
  B6174:
    v1 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 6181;
    D.Invoke(D.Target(3),3);
    Exit;
  B6181:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 11);
    if v2=0 then begin D.Step(6209); goto B6209 end else begin D.Step(6188); goto B6188 end;
  B6188:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(6200); goto B6200 end else begin D.Step(6193); goto B6193 end;
  B6193:
    D.ResultWord(36);
    PC := 6198;
    D.Invoke(D.Target(3),4);
    Exit;
  B6198:
    begin D.Step(6206); goto B6206 end;
  B6200:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],2048);
    begin D.Step(6206); goto B6206 end;
  B6206:
    PC := 6209;
    D.Invoke(D.Target(3),3);
    Exit;
  B6209:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6214;
    D.Invoke(D.Target(2),13);
    Exit;
  B6214:
    begin D.Step(6219); goto B6219 end;
  B6216:
    D.ResultWord(31);
    PC := 6219;
    D.Enter(4,D.Frame^);
    Exit;
  B6219:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(6232); goto B6232 end else begin D.Step(6227); goto B6227 end;
  B6227:
    PC := 6230;
    D.Invoke(D.Target(3),3);
    Exit;
  B6230:
    begin D.Step(6166); goto B6166 end;
  B6232:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 39);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6256); goto B6256 end else begin D.Step(6241); goto B6241 end;
  B6241:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(6256); goto B6256 end else begin D.Step(6249); goto B6249 end;
  B6249:
    D.ResultWord(46);
    PC := 6254;
    D.Invoke(D.Target(3),5);
    Exit;
  B6254:
    begin D.Step(6166); goto B6166 end;
  B6256:
    D.ResultWord(39);
    PC := 6259;
    D.Enter(4,D.Frame^);
    Exit;
  B6259:
    PC := 6261;
    D.Enter(37,D.Frame^);
    Exit;
  B6261:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(6262); goto B6262 end;
  B6262:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6268;
    D.Invoke(D.Target(2),14);
    Exit;
  B6268:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6303); goto B6303 end else begin D.Step(6270); goto B6270 end;
  B6270:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 2048);
    if v2=0 then begin D.Step(6293); goto B6293 end else begin D.Step(6277); goto B6277 end;
  B6277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (2048));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := v5 or (4);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 6290;
    D.Invoke(D.Target(4),43);
    Exit;
  B6290:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(6262); goto B6262 end;
  B6293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6300;
    D.Invoke(D.Target(4),43);
    Exit;
  B6300:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(6262); goto B6262 end;
  B6303:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 43);
    if v2=0 then begin D.Step(6110); goto B6110 end else begin D.Step(6311); goto B6311 end;
  B6311:
    D.ResultWord(25);
    PC := 6314;
    D.Enter(4,D.Frame^);
    Exit;
  B6314:
    begin D.Step(6110); goto B6110 end;
  B6316:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 6321;
    D.Invoke(D.Target(2),12);
    Exit;
  B6321:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 57);
    if v2=0 then begin D.Step(6397); goto B6397 end else begin D.Step(6329); goto B6329 end;
  B6329:
    PC := 6332;
    D.Invoke(D.Target(3),3);
    Exit;
  B6332:
    D.Words[D.Check(D.Frame^+6)] := 6;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(6349); goto B6349 end else begin D.Step(6342); goto B6342 end;
  B6342:
    PC := 6345;
    D.Invoke(D.Target(3),3);
    Exit;
  B6345:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 xor (5);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6349); goto B6349 end;
  B6349:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(6366); goto B6366 end else begin D.Step(6357); goto B6357 end;
  B6357:
    D.ResultWord(31);
    PC := 6362;
    D.Invoke(D.Target(3),5);
    Exit;
  B6362:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(6370); goto B6370 end;
  B6366:
    v1 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(6370); goto B6370 end;
  B6370:
    PC := 6373;
    D.Invoke(D.Target(3),3);
    Exit;
  B6373:
    D.ResultWord(39);
    PC := 6376;
    D.Enter(4,D.Frame^);
    Exit;
  B6376:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 6379;
    D.Enter(7,D.Frame^);
    Exit;
  B6379:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 6383;
    D.Invoke(D.Target(4),21);
    Exit;
  B6383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v4);
    PC := 6391;
    D.Invoke(D.Target(4),33);
    Exit;
  B6391:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 6396;
    D.Invoke(D.Target(4),43);
    Exit;
  B6396:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(6397); goto B6397 end;
  B6397:
    D.ResultWord(43);
    PC := 6400;
    D.Enter(4,D.Frame^);
    Exit;
  B6400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6403;
    D.Enter(38,D.Frame^);
    Exit;
  B6403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 6408;
    D.Invoke(D.Target(6),76);
    Exit;
  B6408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B6410, B6424, B6432, B6435, B6443, B6449, B6451, B6456, B6459, B6464, B6466, B6469, B6473;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6410: goto B6410;
      6424: goto B6424;
      6432: goto B6432;
      6435: goto B6435;
      6443: goto B6443;
      6449: goto B6449;
      6451: goto B6451;
      6456: goto B6456;
      6459: goto B6459;
      6464: goto B6464;
      6466: goto B6466;
      6469: goto B6469;
      6473: goto B6473;
    else D.Trap('invalid continuation') end;
  B6410:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 6424;
    D.Invoke(D.Target(6),73);
    Exit;
  B6424:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 29);
    if v2=0 then begin D.Step(6466); goto B6466 end else begin D.Step(6432); goto B6432 end;
  B6432:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6435;
    D.Enter(6,D.Frame^);
    Exit;
  B6435:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 25);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6449); goto B6449 end end else begin D.Step(6443); goto B6443 end;
  B6443:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 43);
    D.ResultWord(v2);
    begin D.Step(6449); goto B6449 end;
  B6449:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6459); goto B6459 end else begin D.Step(6451); goto B6451 end;
  B6451:
    D.ResultWord(26);
    PC := 6456;
    D.Invoke(D.Target(3),4);
    Exit;
  B6456:
    PC := 6459;
    D.Invoke(D.Target(3),3);
    Exit;
  B6459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6464;
    D.Invoke(D.Target(6),75);
    Exit;
  B6464:
    begin D.Step(6424); goto B6424 end;
  B6466:
    PC := 6469;
    D.Invoke(D.Target(3),3);
    Exit;
  B6469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6473;
    D.Invoke(D.Target(6),74);
    Exit;
  B6473:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B6474, B6483, B6488, B6494, B6498, B6507, B6515, B6518, B6523, B6532, B6540, B6543, B6545, B6549, B6552;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6474: goto B6474;
      6483: goto B6483;
      6488: goto B6488;
      6494: goto B6494;
      6498: goto B6498;
      6507: goto B6507;
      6515: goto B6515;
      6518: goto B6518;
      6523: goto B6523;
      6532: goto B6532;
      6540: goto B6540;
      6543: goto B6543;
      6545: goto B6545;
      6549: goto B6549;
      6552: goto B6552;
    else D.Trap('invalid continuation') end;
  B6474:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6488); goto B6488 end else begin D.Step(6483); goto B6483 end;
  B6483:
    D.ResultWord(37);
    PC := 6488;
    D.Invoke(D.Target(3),4);
    Exit;
  B6488:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(6498); goto B6498 end else begin D.Step(6494); goto B6494 end;
  B6494:
    D.ResultWord(15);
    PC := 6498;
    D.Invoke(D.Target(3),4);
    Exit;
  B6498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6507;
    D.Invoke(D.Target(6),73);
    Exit;
  B6507:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 25);
    if v2=0 then begin D.Step(6545); goto B6545 end else begin D.Step(6515); goto B6515 end;
  B6515:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6518;
    D.Enter(6,D.Frame^);
    Exit;
  B6518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6523;
    D.Invoke(D.Target(6),75);
    Exit;
  B6523:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 25);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6545); goto B6545 end else begin D.Step(6532); goto B6532 end;
  B6532:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(6515); goto B6515 end else begin D.Step(6540); goto B6540 end;
  B6540:
    PC := 6543;
    D.Invoke(D.Target(3),3);
    Exit;
  B6543:
    begin D.Step(6515); goto B6515 end;
  B6545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6549;
    D.Invoke(D.Target(6),74);
    Exit;
  B6549:
    PC := 6552;
    D.Invoke(D.Target(3),3);
    Exit;
  B6552:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B6553, B6565, B6568, B6571, B6582, B6585, B6593, B6598, B6602, B6606, B6609, B6618, B6620, B6625, B6629, B6635, B6637, B6642, B6648, B6656, B6660, B6665, B6666, B6669, B6673, B6681, B6686;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6553: goto B6553;
      6565: goto B6565;
      6568: goto B6568;
      6571: goto B6571;
      6582: goto B6582;
      6585: goto B6585;
      6593: goto B6593;
      6598: goto B6598;
      6602: goto B6602;
      6606: goto B6606;
      6609: goto B6609;
      6618: goto B6618;
      6620: goto B6620;
      6625: goto B6625;
      6629: goto B6629;
      6635: goto B6635;
      6637: goto B6637;
      6642: goto B6642;
      6648: goto B6648;
      6656: goto B6656;
      6660: goto B6660;
      6665: goto B6665;
      6666: goto B6666;
      6669: goto B6669;
      6673: goto B6673;
      6681: goto B6681;
      6686: goto B6686;
    else D.Trap('invalid continuation') end;
  B6553:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := Ord(v3 <> 74);
    if v4=0 then begin D.Step(6568); goto B6568 end else begin D.Step(6565); goto B6565 end;
  B6565:
    D.Trap('TRAP 72');
    Exit;
  B6568:
    PC := 6571;
    D.Invoke(D.Target(3),3);
    Exit;
  B6571:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v2 = 11);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(6585); goto B6585 end else begin D.Step(6582); goto B6582 end;
  B6582:
    PC := 6585;
    D.Invoke(D.Target(3),3);
    Exit;
  B6585:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(6602); goto B6602 end else begin D.Step(6593); goto B6593 end;
  B6593:
    D.ResultWord(31);
    PC := 6598;
    D.Invoke(D.Target(3),5);
    Exit;
  B6598:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(6606); goto B6606 end;
  B6602:
    v1 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(6606); goto B6606 end;
  B6606:
    PC := 6609;
    D.Invoke(D.Target(3),3);
    Exit;
  B6609:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6618;
    D.Invoke(D.Target(4),13);
    Exit;
  B6618:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(6625); goto B6625 end end else begin D.Step(6620); goto B6620 end;
  B6620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord((Cardinal(3)<32) and Odd(Cardinal(v3) shr (3 and 31)));
    D.ResultWord(v4);
    begin D.Step(6625); goto B6625 end;
  B6625:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(6637); goto B6637 end else begin D.Step(6629); goto B6629 end;
  B6629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 6635;
    D.Enter(64,v4);
    Exit;
  B6635:
    begin D.Step(6656); goto B6656 end;
  B6637:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 6642;
    D.Invoke(D.Target(4),1);
    Exit;
  B6642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^)];
    PC := 6648;
    D.Enter(65,v3);
    Exit;
  B6648:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 6656;
    D.Invoke(D.Target(4),8);
    Exit;
  B6656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(6666); goto B6666 end else begin D.Step(6660); goto B6660 end;
  B6660:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 6665;
    D.Enter(67,v3);
    Exit;
  B6665:
    D.ReturnFrame();
    Exit;
  B6666:
    D.ResultWord(25);
    PC := 6669;
    D.Enter(4,D.Frame^);
    Exit;
  B6669:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6686); goto B6686 end else begin D.Step(6673); goto B6673 end;
  B6673:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 60);
    if v2=0 then begin D.Step(6686); goto B6686 end else begin D.Step(6681); goto B6681 end;
  B6681:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6686;
    D.Invoke(D.Target(6),67);
    Exit;
  B6686:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B6687, B6692, B6697, B6703, B6709, B6722, B6728, B6733;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6687: goto B6687;
      6692: goto B6692;
      6697: goto B6697;
      6703: goto B6703;
      6709: goto B6709;
      6722: goto B6722;
      6728: goto B6728;
      6733: goto B6733;
    else D.Trap('invalid continuation') end;
  B6687:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(6692); goto B6692 end;
  B6692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6733); goto B6733 end else begin D.Step(6697); goto B6697 end;
  B6697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6733); goto B6733 end else begin D.Step(6703); goto B6703 end;
  B6703:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 6709;
    D.Invoke(D.Target(4),1);
    Exit;
  B6709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6722;
    D.Invoke(D.Target(6),69);
    Exit;
  B6722:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6728;
    D.Invoke(D.Target(4),8);
    Exit;
  B6728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(6692); goto B6692 end;
  B6733:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B6734, B6745, B6749, B6750, B6752, B6753, B6761, B6764, B6767, B6773, B6778, B6784, B6792, B6798, B6802, B6805, B6809, B6811, B6820, B6824, B6830, B6832, B6839, B6842, B6850, B6854, B6862, B6868, B6871, B6873, B6878, B6881;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6734: goto B6734;
      6745: goto B6745;
      6749: goto B6749;
      6750: goto B6750;
      6752: goto B6752;
      6753: goto B6753;
      6761: goto B6761;
      6764: goto B6764;
      6767: goto B6767;
      6773: goto B6773;
      6778: goto B6778;
      6784: goto B6784;
      6792: goto B6792;
      6798: goto B6798;
      6802: goto B6802;
      6805: goto B6805;
      6809: goto B6809;
      6811: goto B6811;
      6820: goto B6820;
      6824: goto B6824;
      6830: goto B6830;
      6832: goto B6832;
      6839: goto B6839;
      6842: goto B6842;
      6850: goto B6850;
      6854: goto B6854;
      6862: goto B6862;
      6868: goto B6868;
      6871: goto B6871;
      6873: goto B6873;
      6878: goto B6878;
      6881: goto B6881;
    else D.Trap('invalid continuation') end;
  B6734:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6745;
    D.Enter(68,v3);
    Exit;
  B6745:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6750); goto B6750 end end else begin D.Step(6749); goto B6749 end;
  B6749:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    begin D.Step(6750); goto B6750 end;
  B6750:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6753); goto B6753 end else begin D.Step(6752); goto B6752 end;
  B6752:
    D.ReturnFrame();
    Exit;
  B6753:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 72);
    if v2=0 then begin D.Step(6784); goto B6784 end else begin D.Step(6761); goto B6761 end;
  B6761:
    PC := 6764;
    D.Invoke(D.Target(3),3);
    Exit;
  B6764:
    D.ResultWord(25);
    PC := 6767;
    D.Enter(4,D.Frame^);
    Exit;
  B6767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(6778); goto B6778 end else begin D.Step(6773); goto B6773 end;
  B6773:
    D.ResultWord(63);
    PC := 6778;
    D.Invoke(D.Target(3),4);
    Exit;
  B6778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 3);
    D.ReturnFrame();
    Exit;
  B6784:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(6811); goto B6811 end else begin D.Step(6792); goto B6792 end;
  B6792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(6802); goto B6802 end else begin D.Step(6798); goto B6798 end;
  B6798:
    D.ResultWord(15);
    PC := 6802;
    D.Invoke(D.Target(3),4);
    Exit;
  B6802:
    PC := 6805;
    D.Invoke(D.Target(3),3);
    Exit;
  B6805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 6809;
    D.Enter(66,v2);
    Exit;
  B6809:
    begin D.Step(6842); goto B6842 end;
  B6811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6820;
    D.Invoke(D.Target(4),4);
    Exit;
  B6820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6824;
    D.Invoke(D.Target(6),70);
    Exit;
  B6824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 6830;
    D.Enter(69,v4);
    Exit;
  B6830:
    PC := 6832;
    D.Enter(58,D.Frame^);
    Exit;
  B6832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(5,4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6839;
    D.Invoke(D.Target(6),71);
    Exit;
  B6839:
    PC := 6842;
    D.Invoke(D.Target(4),5);
    Exit;
  B6842:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(6873); goto B6873 end else begin D.Step(6850); goto B6850 end;
  B6850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(6868); goto B6868 end else begin D.Step(6854); goto B6854 end;
  B6854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(3),5);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6868); goto B6868 end else begin D.Step(6862); goto B6862 end;
  B6862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(8);
    D.ResultWord(v2);
    PC := 6868;
    D.Invoke(D.Target(3),6);
    Exit;
  B6868:
    PC := 6871;
    D.Invoke(D.Target(3),3);
    Exit;
  B6871:
    begin D.Step(6878); goto B6878 end;
  B6873:
    D.ResultWord(31);
    PC := 6878;
    D.Invoke(D.Target(3),5);
    Exit;
  B6878:
    D.ResultWord(25);
    PC := 6881;
    D.Enter(4,D.Frame^);
    Exit;
  B6881:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B6882, B6889, B6890, B6895, B6901, B6907, B6914, B6921, B6926;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6882: goto B6882;
      6889: goto B6889;
      6890: goto B6890;
      6895: goto B6895;
      6901: goto B6901;
      6907: goto B6907;
      6914: goto B6914;
      6921: goto B6921;
      6926: goto B6926;
    else D.Trap('invalid continuation') end;
  B6882:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 6889;
    D.Invoke(D.Target(4),7);
    Exit;
  B6889:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(6890); goto B6890 end;
  B6890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6926); goto B6926 end else begin D.Step(6895); goto B6895 end;
  B6895:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(6921); goto B6921 end else begin D.Step(6901); goto B6901 end;
  B6901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(6921); goto B6921 end else begin D.Step(6907); goto B6907 end;
  B6907:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(8)<32) and Odd(Cardinal(v2) shr (8 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6921); goto B6921 end else begin D.Step(6914); goto B6914 end;
  B6914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(58);
    D.ResultWord(v2);
    PC := 6921;
    D.Invoke(D.Target(3),6);
    Exit;
  B6921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(6890); goto B6890 end;
  B6926:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B6927, B6938, B6950, B6953, B6955, B6957, B6960, B6962, B6965, B6970, B6973, B6975, B6977, B6979, B6981, B6983, B6988, B6990, B6992, B6994, B6999, B7001, B7005, B7010, B7017, B7022, B7024, B7026, B7028, B7030, B7031, B7036, B7039, B7041, B7049, B7052, B7056, B7061, B7069, B7071, B7074, B7077, B7088, B7092, B7098, B7101;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6927: goto B6927;
      6938: goto B6938;
      6950: goto B6950;
      6953: goto B6953;
      6955: goto B6955;
      6957: goto B6957;
      6960: goto B6960;
      6962: goto B6962;
      6965: goto B6965;
      6970: goto B6970;
      6973: goto B6973;
      6975: goto B6975;
      6977: goto B6977;
      6979: goto B6979;
      6981: goto B6981;
      6983: goto B6983;
      6988: goto B6988;
      6990: goto B6990;
      6992: goto B6992;
      6994: goto B6994;
      6999: goto B6999;
      7001: goto B7001;
      7005: goto B7005;
      7010: goto B7010;
      7017: goto B7017;
      7022: goto B7022;
      7024: goto B7024;
      7026: goto B7026;
      7028: goto B7028;
      7030: goto B7030;
      7031: goto B7031;
      7036: goto B7036;
      7039: goto B7039;
      7041: goto B7041;
      7049: goto B7049;
      7052: goto B7052;
      7056: goto B7056;
      7061: goto B7061;
      7069: goto B7069;
      7071: goto B7071;
      7074: goto B7074;
      7077: goto B7077;
      7088: goto B7088;
      7092: goto B7092;
      7098: goto B7098;
      7101: goto B7101;
    else D.Trap('invalid continuation') end;
  B6927:
    D.Reserve(2);
    v1 := D.Pool()+127;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Global(13);
    D.ResultWord(v2);
    PC := 6938;
    D.Invoke(D.Target(2),11);
    Exit;
  B6938:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := LongInt(Int64(v1) - (24));
    v3 := Ord((v2>=0) and (v2<=50));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(7030); goto B7030 end else begin D.Step(6950); goto B6950 end;
  B6950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6953:
    PC := 6955;
    D.Enter(59,D.Frame^);
    Exit;
  B6955:
    begin D.Step(6938); goto B6938 end;
  B6957:
    D.ResultWord(0);
    PC := 6960;
    D.Enter(60,D.Frame^);
    Exit;
  B6960:
    begin D.Step(6938); goto B6938 end;
  B6962:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(6970); goto B6970 end else begin D.Step(6965); goto B6965 end;
  B6965:
    D.ResultWord(77);
    PC := 6970;
    D.Invoke(D.Target(3),4);
    Exit;
  B6970:
    D.ResultWord(1);
    PC := 6973;
    D.Enter(60,D.Frame^);
    Exit;
  B6973:
    begin D.Step(6938); goto B6938 end;
  B6975:
    PC := 6977;
    D.Enter(62,D.Frame^);
    Exit;
  B6977:
    begin D.Step(6938); goto B6938 end;
  B6979:
    PC := 6981;
    D.Enter(35,D.Frame^);
    Exit;
  B6981:
    PC := 6983;
    D.Enter(63,D.Frame^);
    Exit;
  B6983:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 6988;
    D.Invoke(D.Target(2),11);
    Exit;
  B6988:
    begin D.Step(6938); goto B6938 end;
  B6990:
    PC := 6992;
    D.Enter(35,D.Frame^);
    Exit;
  B6992:
    PC := 6994;
    D.Enter(70,D.Frame^);
    Exit;
  B6994:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 6999;
    D.Invoke(D.Target(2),11);
    Exit;
  B6999:
    begin D.Step(6938); goto B6938 end;
  B7001:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7010); goto B7010 end else begin D.Step(7005); goto B7005 end;
  B7005:
    D.ResultWord(37);
    PC := 7010;
    D.Invoke(D.Target(3),4);
    Exit;
  B7010:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(7022); goto B7022 end else begin D.Step(7017); goto B7017 end;
  B7017:
    D.ResultWord(68);
    PC := 7022;
    D.Invoke(D.Target(3),4);
    Exit;
  B7022:
    PC := 7024;
    D.Enter(57,D.Frame^);
    Exit;
  B7024:
    begin D.Step(6938); goto B6938 end;
  B7026:
    PC := 7028;
    D.Enter(35,D.Frame^);
    Exit;
  B7028:
    begin D.Step(7041); goto B7041 end;
  B7030:
    v1 := D.Argument();
    begin D.Step(7031); goto B7031 end;
  B7031:
    D.ResultWord(36);
    PC := 7036;
    D.Invoke(D.Target(3),4);
    Exit;
  B7036:
    PC := 7039;
    D.Invoke(D.Target(3),3);
    Exit;
  B7039:
    begin D.Step(6938); goto B6938 end;
  B7041:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 66);
    if v2=0 then begin D.Step(7071); goto B7071 end else begin D.Step(7049); goto B7049 end;
  B7049:
    PC := 7052;
    D.Invoke(D.Target(3),3);
    Exit;
  B7052:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7061); goto B7061 end else begin D.Step(7056); goto B7056 end;
  B7056:
    D.ResultWord(37);
    PC := 7061;
    D.Invoke(D.Target(3),4);
    Exit;
  B7061:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 29);
    if v2=0 then begin D.Step(7071); goto B7071 end else begin D.Step(7069); goto B7069 end;
  B7069:
    PC := 7071;
    D.Enter(27,D.Frame^);
    Exit;
  B7071:
    D.ResultWord(29);
    PC := 7074;
    D.Enter(4,D.Frame^);
    Exit;
  B7074:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(7092); goto B7092 end else begin D.Step(7077); goto B7077 end;
  B7077:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalAddress(D.Target(3),3);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    PC := 7088;
    D.Enter(71,D.Frame^);
    Exit;
  B7088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v1;
    begin D.Step(7092); goto B7092 end;
  B7092:
    v1 := D.ExternalWord(D.Target(3),11);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7101); goto B7101 end else begin D.Step(7098); goto B7098 end;
  B7098:
    PC := 7101;
    D.Invoke(D.Target(5),3);
    Exit;
  B7101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B7102, B7117, B7119, B7125, B7127, B7131, B7139;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7102: goto B7102;
      7117: goto B7117;
      7119: goto B7119;
      7125: goto B7125;
      7127: goto B7127;
      7131: goto B7131;
      7139: goto B7139;
    else D.Trap('invalid continuation') end;
  B7102:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7117;
    D.Invoke(D.Target(4),13);
    Exit;
  B7117:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7127); goto B7127 end else begin D.Step(7119); goto B7119 end;
  B7119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(9)<32) and Odd(Cardinal(v2) shr (9 and 31)));
    if v3=0 then begin D.Step(7127); goto B7127 end else begin D.Step(7125); goto B7125 end;
  B7125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7131;
    D.Invoke(D.Target(5),1);
    Exit;
  B7131:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7139;
    D.Invoke(D.Target(4),14);
    Exit;
  B7139:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B7140, B7150, B7153, B7157, B7165, B7168, B7172, B7174, B7182, B7193, B7194, B7197, B7205, B7216, B7217, B7223, B7235, B7244, B7247, B7254, B7257, B7267, B7270, B7278, B7285, B7288, B7291, B7295, B7298, B7307, B7317, B7325, B7330, B7336, B7341, B7350, B7352, B7358, B7366, B7372, B7374, B7378, B7380, B7383, B7391, B7396, B7402, B7408, B7411, B7430, B7432, B7435, B7438, B7441;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7140: goto B7140;
      7150: goto B7150;
      7153: goto B7153;
      7157: goto B7157;
      7165: goto B7165;
      7168: goto B7168;
      7172: goto B7172;
      7174: goto B7174;
      7182: goto B7182;
      7193: goto B7193;
      7194: goto B7194;
      7197: goto B7197;
      7205: goto B7205;
      7216: goto B7216;
      7217: goto B7217;
      7223: goto B7223;
      7235: goto B7235;
      7244: goto B7244;
      7247: goto B7247;
      7254: goto B7254;
      7257: goto B7257;
      7267: goto B7267;
      7270: goto B7270;
      7278: goto B7278;
      7285: goto B7285;
      7288: goto B7288;
      7291: goto B7291;
      7295: goto B7295;
      7298: goto B7298;
      7307: goto B7307;
      7317: goto B7317;
      7325: goto B7325;
      7330: goto B7330;
      7336: goto B7336;
      7341: goto B7341;
      7350: goto B7350;
      7352: goto B7352;
      7358: goto B7358;
      7366: goto B7366;
      7372: goto B7372;
      7374: goto B7374;
      7378: goto B7378;
      7380: goto B7380;
      7383: goto B7383;
      7391: goto B7391;
      7396: goto B7396;
      7402: goto B7402;
      7408: goto B7408;
      7411: goto B7411;
      7430: goto B7430;
      7432: goto B7432;
      7435: goto B7435;
      7438: goto B7438;
      7441: goto B7441;
    else D.Trap('invalid continuation') end;
  B7140:
    D.Reserve(3);
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 76);
    if v2=0 then begin D.Step(7157); goto B7157 end else begin D.Step(7150); goto B7150 end;
  B7150:
    PC := 7153;
    D.Invoke(D.Target(3),3);
    Exit;
  B7153:
    D.Words[D.Global(7)] := 0;
    begin D.Step(7174); goto B7174 end;
  B7157:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 77);
    if v2=0 then begin D.Step(7172); goto B7172 end else begin D.Step(7165); goto B7165 end;
  B7165:
    PC := 7168;
    D.Invoke(D.Target(3),3);
    Exit;
  B7168:
    D.Words[D.Global(7)] := 1;
    begin D.Step(7174); goto B7174 end;
  B7172:
    D.Words[D.Global(7)] := 2;
    begin D.Step(7174); goto B7174 end;
  B7174:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 70);
    if v2=0 then begin D.Step(7194); goto B7194 end else begin D.Step(7182); goto B7182 end;
  B7182:
    v1 := D.Pool()+178;
    v2 := -(1);
    D.ResultWord(6);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7193;
    D.Invoke(D.Target(3),7);
    Exit;
  B7193:
    D.ReturnFrame();
    Exit;
  B7194:
    PC := 7197;
    D.Invoke(D.Target(3),3);
    Exit;
  B7197:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(7217); goto B7217 end else begin D.Step(7205); goto B7205 end;
  B7205:
    v1 := D.Pool()+179;
    v2 := -(1);
    D.ResultWord(6);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7216;
    D.Invoke(D.Target(3),7);
    Exit;
  B7216:
    D.ReturnFrame();
    Exit;
  B7217:
    v1 := D.Global(9);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 7223;
    D.Invoke(D.Target(4),1);
    Exit;
  B7223:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    D.Words[D.Global(10)] := 1;
    v2 := D.ExternalWord(D.Target(3),5);
    v3 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7235;
    D.Invoke(D.Target(4),8);
    Exit;
  B7235:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 7244;
    D.Invoke(D.Target(3),2);
    Exit;
  B7244:
    PC := 7247;
    D.Invoke(D.Target(5),6);
    Exit;
  B7247:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    PC := 7254;
    D.Invoke(D.Target(6),83);
    Exit;
  B7254:
    PC := 7257;
    D.Invoke(D.Target(3),3);
    Exit;
  B7257:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 40);
    if v2=0 then begin D.Step(7288); goto B7288 end else begin D.Step(7267); goto B7267 end;
  B7267:
    PC := 7270;
    D.Invoke(D.Target(3),3);
    Exit;
  B7270:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(7285); goto B7285 end else begin D.Step(7278); goto B7278 end;
  B7278:
    v1 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 7285;
    D.Invoke(D.Target(3),3);
    Exit;
  B7285:
    D.ResultWord(41);
    PC := 7288;
    D.Enter(4,D.Frame^);
    Exit;
  B7288:
    D.ResultWord(25);
    PC := 7291;
    D.Enter(4,D.Frame^);
    Exit;
  B7291:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 7295;
    D.Invoke(D.Target(4),4);
    Exit;
  B7295:
    PC := 7298;
    D.Invoke(D.Target(2),5);
    Exit;
  B7298:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(7325); goto B7325 end else begin D.Step(7307); goto B7307 end;
  B7307:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 7317;
    D.Invoke(D.Target(5),1);
    Exit;
  B7317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(7336); goto B7336 end;
  B7325:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(7336); goto B7336 end else begin D.Step(7330); goto B7330 end;
  B7330:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(7336); goto B7336 end;
  B7336:
    v1 := D.Token(0,72);
    D.ResultWord(v1);
    PC := 7341;
    D.Enter(50,D.Frame^);
    Exit;
  B7341:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7350;
    D.Invoke(D.Target(5),2);
    Exit;
  B7350:
    PC := 7352;
    D.Enter(58,D.Frame^);
    Exit;
  B7352:
    v1 := D.Token(0,51);
    D.ResultWord(v1);
    PC := 7358;
    D.Invoke(D.Target(4),6);
    Exit;
  B7358:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7372); goto B7372 end end else begin D.Step(7366); goto B7366 end;
  B7366:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(7372); goto B7372 end;
  B7372:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7380); goto B7380 end else begin D.Step(7374); goto B7374 end;
  B7374:
    D.ResultWord(8);
    PC := 7378;
    D.Invoke(D.Target(3),4);
    Exit;
  B7378:
    begin D.Step(7396); goto B7396 end;
  B7380:
    PC := 7383;
    D.Invoke(D.Target(3),3);
    Exit;
  B7383:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 38);
    if v2=0 then begin D.Step(7396); goto B7396 end else begin D.Step(7391); goto B7391 end;
  B7391:
    D.ResultWord(38);
    PC := 7396;
    D.Invoke(D.Target(3),5);
    Exit;
  B7396:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7432); goto B7432 end else begin D.Step(7402); goto B7402 end;
  B7402:
    v1 := D.ExternalWord(D.Target(3),11);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7432); goto B7432 end else begin D.Step(7408); goto B7408 end;
  B7408:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(7432); goto B7432 end else begin D.Step(7411); goto B7411 end;
  B7411:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Token(5,4);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Global(8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 7430;
    D.Invoke(D.Target(6),82);
    Exit;
  B7430:
    D.Release(2);
    begin D.Step(7432); goto B7432 end;
  B7432:
    PC := 7435;
    D.Invoke(D.Target(5),5);
    Exit;
  B7435:
    PC := 7438;
    D.Invoke(D.Target(6),84);
    Exit;
  B7438:
    PC := 7441;
    D.Invoke(D.Target(5),7);
    Exit;
  B7441:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B7442, B7455, B7466, B7470, B7477, B7481, B7485, B7490;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7442: goto B7442;
      7455: goto B7455;
      7466: goto B7466;
      7470: goto B7470;
      7477: goto B7477;
      7481: goto B7481;
      7485: goto B7485;
      7490: goto B7490;
    else D.Trap('invalid continuation') end;
  B7442:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 7455;
    D.Invoke(D.Target(4),1);
    Exit;
  B7455:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7466;
    D.Invoke(D.Target(3),1);
    Exit;
  B7466:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7470;
    D.Invoke(D.Target(4),8);
    Exit;
  B7470:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7481); goto B7481 end else begin D.Step(7477); goto B7477 end;
  B7477:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(7481); goto B7481 end;
  B7481:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(7490); goto B7490 end else begin D.Step(7485); goto B7485 end;
  B7485:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 6);
    begin D.Step(7490); goto B7490 end;
  B7490:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B7491, B7497, B7504;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7491: goto B7491;
      7497: goto B7497;
      7504: goto B7504;
    else D.Trap('invalid continuation') end;
  B7491:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7497;
    D.Invoke(D.Target(4),2);
    Exit;
  B7497:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7504;
    D.Enter(75,v5);
    Exit;
  B7504:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B7505, B7518, B7530, B7535, B7540, B7544;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7505: goto B7505;
      7518: goto B7518;
      7530: goto B7530;
      7535: goto B7535;
      7540: goto B7540;
      7544: goto B7544;
    else D.Trap('invalid continuation') end;
  B7505:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(6);
    PC := 7518;
    D.Invoke(D.Target(4),1);
    Exit;
  B7518:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if v6=0 then begin D.Step(7535); goto B7535 end else begin D.Step(7530); goto B7530 end;
  B7530:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 6);
    begin D.Step(7535); goto B7535 end;
  B7535:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7540;
    D.Invoke(D.Target(3),1);
    Exit;
  B7540:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7544;
    D.Invoke(D.Target(4),8);
    Exit;
  B7544:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B7545, B7558, B7573, B7577;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7545: goto B7545;
      7558: goto B7558;
      7573: goto B7573;
      7577: goto B7577;
    else D.Trap('invalid continuation') end;
  B7545:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 7558;
    D.Invoke(D.Target(4),1);
    Exit;
  B7558:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+4)] := 64;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 7573;
    D.Invoke(D.Target(3),1);
    Exit;
  B7573:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7577;
    D.Invoke(D.Target(4),8);
    Exit;
  B7577:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B7578, B7590, B7602, B7606, B7610, B7621, B7632, B7640, B7649, B7653, B7658, B7663, B7668, B7674;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7578: goto B7578;
      7590: goto B7590;
      7602: goto B7602;
      7606: goto B7606;
      7610: goto B7610;
      7621: goto B7621;
      7632: goto B7632;
      7640: goto B7640;
      7649: goto B7649;
      7653: goto B7653;
      7658: goto B7658;
      7663: goto B7663;
      7668: goto B7668;
      7674: goto B7674;
    else D.Trap('invalid continuation') end;
  B7578:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 7590;
    D.Invoke(D.Target(4),1);
    Exit;
  B7590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 528;
    v2 := D.Pool()+180;
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 7602;
    D.Invoke(D.Target(3),1);
    Exit;
  B7602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7606;
    D.Invoke(D.Target(4),8);
    Exit;
  B7606:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7610;
    D.Invoke(D.Target(4),4);
    Exit;
  B7610:
    v1 := D.ExternalAddress(D.Target(4),15);
    v2 := D.Pool()+182;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 7621;
    D.Enter(76,v3);
    Exit;
  B7621:
    v1 := D.ExternalAddress(D.Target(4),14);
    v2 := D.Pool()+184;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 7632;
    D.Enter(76,v3);
    Exit;
  B7632:
    v1 := D.Pool()+186;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 7640;
    D.Enter(77,v2);
    Exit;
  B7640:
    v1 := D.Pool()+187;
    v2 := -(10);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 7649;
    D.Enter(77,v3);
    Exit;
  B7649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(7653); goto B7653 end;
  B7653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7668); goto B7668 end else begin D.Step(7658); goto B7658 end;
  B7658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 7663;
    D.Invoke(D.Target(4),18);
    Exit;
  B7663:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(7653); goto B7653 end;
  B7668:
    v1 := D.Token(0,51);
    D.ResultWord(v1);
    PC := 7674;
    D.Invoke(D.Target(4),6);
    Exit;
  B7674:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B7675, B7689, B7698, B7707, B7717, B7727, B7747, B7756, B7766, B7783, B7793, B7803, B7807, B7816, B7826, B7836, B7843, B7850, B7857, B7864, B7871, B7878, B7885, B7892, B7899, B7906, B7913, B7920, B7927, B7934, B7941, B7949, B7957, B7965, B7973, B7981, B7989, B7997, B8005, B8013, B8021;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7675: goto B7675;
      7689: goto B7689;
      7698: goto B7698;
      7707: goto B7707;
      7717: goto B7717;
      7727: goto B7727;
      7747: goto B7747;
      7756: goto B7756;
      7766: goto B7766;
      7783: goto B7783;
      7793: goto B7793;
      7803: goto B7803;
      7807: goto B7807;
      7816: goto B7816;
      7826: goto B7826;
      7836: goto B7836;
      7843: goto B7843;
      7850: goto B7850;
      7857: goto B7857;
      7864: goto B7864;
      7871: goto B7871;
      7878: goto B7878;
      7885: goto B7885;
      7892: goto B7892;
      7899: goto B7899;
      7906: goto B7906;
      7913: goto B7913;
      7920: goto B7920;
      7927: goto B7927;
      7934: goto B7934;
      7941: goto B7941;
      7949: goto B7949;
      7957: goto B7957;
      7965: goto B7965;
      7973: goto B7973;
      7981: goto B7981;
      7989: goto B7989;
      7997: goto B7997;
      8005: goto B8005;
      8013: goto B8013;
      8021: goto B8021;
    else D.Trap('invalid continuation') end;
  B7675:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.ExternalAddress(D.Target(4),7);
    v2 := D.Pool()+189;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 7689;
    D.Enter(76,D.Frame^);
    Exit;
  B7689:
    v1 := D.ExternalWord(D.Target(4),7);
    v2 := D.Pool()+191;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 7698;
    D.Enter(75,D.Frame^);
    Exit;
  B7698:
    v1 := D.ExternalWord(D.Target(4),7);
    v2 := D.Pool()+193;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 7707;
    D.Enter(75,D.Frame^);
    Exit;
  B7707:
    v1 := D.ExternalAddress(D.Target(4),8);
    v2 := D.Pool()+196;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 7717;
    D.Enter(76,D.Frame^);
    Exit;
  B7717:
    v1 := D.ExternalAddress(D.Target(4),10);
    v2 := D.Pool()+198;
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 7727;
    D.Enter(76,D.Frame^);
    Exit;
  B7727:
    v1 := D.ExternalWord(D.Target(4),10);
    D.Words[D.Check(Int64(v1)+3)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),10);
    D.Words[D.Check(Int64(v2)+6)] := 2147483520;
    v3 := D.ExternalAddress(D.Target(4),11);
    v4 := D.Pool()+200;
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 7747;
    D.Enter(76,D.Frame^);
    Exit;
  B7747:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Pool()+202;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 7756;
    D.Enter(75,D.Frame^);
    Exit;
  B7756:
    v1 := D.ExternalAddress(D.Target(4),12);
    v2 := D.Pool()+205;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 7766;
    D.Enter(76,D.Frame^);
    Exit;
  B7766:
    v1 := D.ExternalWord(D.Target(4),12);
    v2 := D.ExternalWord(D.Target(4),7);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.ExternalAddress(D.Target(4),9);
    v4 := D.Pool()+207;
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 7783;
    D.Enter(76,D.Frame^);
    Exit;
  B7783:
    v1 := D.Pool()+209;
    v2 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 7793;
    D.Enter(78,D.Frame^);
    Exit;
  B7793:
    v1 := D.Pool()+211;
    v2 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 7803;
    D.Enter(78,D.Frame^);
    Exit;
  B7803:
    D.Words[D.Check(D.Frame^+4)] := 0;
    PC := 7807;
    D.Enter(79,D.Frame^);
    Exit;
  B7807:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.ExternalWord(D.Target(4),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7816;
    D.Invoke(D.Target(4),31);
    Exit;
  B7816:
    v1 := D.Argument();
    D.Words[D.ExternalAddress(D.Target(4),13)] := v1;
    v2 := D.Pool()+213;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 7826;
    D.Enter(75,D.Frame^);
    Exit;
  B7826:
    v1 := D.Pool()+215;
    v2 := D.ExternalWord(D.Target(4),14);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7836;
    D.Enter(78,D.Frame^);
    Exit;
  B7836:
    v1 := D.Pool()+216;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(13);
    PC := 7843;
    D.Enter(77,D.Frame^);
    Exit;
  B7843:
    v1 := D.Pool()+217;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(1);
    PC := 7850;
    D.Enter(77,D.Frame^);
    Exit;
  B7850:
    v1 := D.Pool()+218;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2);
    PC := 7857;
    D.Enter(77,D.Frame^);
    Exit;
  B7857:
    v1 := D.Pool()+219;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(9);
    PC := 7864;
    D.Enter(77,D.Frame^);
    Exit;
  B7864:
    v1 := D.Pool()+221;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(11);
    PC := 7871;
    D.Enter(77,D.Frame^);
    Exit;
  B7871:
    v1 := D.Pool()+223;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(10);
    PC := 7878;
    D.Enter(77,D.Frame^);
    Exit;
  B7878:
    v1 := D.Pool()+225;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(7);
    PC := 7885;
    D.Enter(77,D.Frame^);
    Exit;
  B7885:
    v1 := D.Pool()+227;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(4);
    PC := 7892;
    D.Enter(77,D.Frame^);
    Exit;
  B7892:
    v1 := D.Pool()+229;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(5);
    PC := 7899;
    D.Enter(77,D.Frame^);
    Exit;
  B7899:
    v1 := D.Pool()+230;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(8);
    PC := 7906;
    D.Enter(77,D.Frame^);
    Exit;
  B7906:
    v1 := D.Pool()+231;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 7913;
    D.Enter(77,D.Frame^);
    Exit;
  B7913:
    v1 := D.Pool()+232;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(6);
    PC := 7920;
    D.Enter(77,D.Frame^);
    Exit;
  B7920:
    v1 := D.Pool()+233;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(12);
    PC := 7927;
    D.Enter(77,D.Frame^);
    Exit;
  B7927:
    v1 := D.Pool()+235;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(14);
    PC := 7934;
    D.Enter(77,D.Frame^);
    Exit;
  B7934:
    v1 := D.Pool()+236;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(15);
    PC := 7941;
    D.Enter(77,D.Frame^);
    Exit;
  B7941:
    v1 := D.Pool()+237;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 7949;
    D.Enter(77,D.Frame^);
    Exit;
  B7949:
    v1 := D.Pool()+238;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(17);
    PC := 7957;
    D.Enter(77,D.Frame^);
    Exit;
  B7957:
    v1 := D.Pool()+240;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(17);
    PC := 7965;
    D.Enter(77,D.Frame^);
    Exit;
  B7965:
    v1 := D.Pool()+242;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 7973;
    D.Enter(77,D.Frame^);
    Exit;
  B7973:
    v1 := D.Pool()+243;
    v2 := -(4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 7981;
    D.Enter(77,D.Frame^);
    Exit;
  B7981:
    v1 := D.Pool()+244;
    v2 := -(2);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 7989;
    D.Enter(77,D.Frame^);
    Exit;
  B7989:
    v1 := D.Pool()+246;
    v2 := -(5);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 7997;
    D.Enter(77,D.Frame^);
    Exit;
  B7997:
    v1 := D.Pool()+248;
    v2 := -(3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 8005;
    D.Enter(77,D.Frame^);
    Exit;
  B8005:
    v1 := D.Pool()+250;
    v2 := -(6);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 8013;
    D.Enter(77,D.Frame^);
    Exit;
  B8013:
    v1 := D.Pool()+252;
    v2 := -(11);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 8021;
    D.Enter(77,D.Frame^);
    Exit;
  B8021:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B8022, B8055, B8059, B8061, B8066, B8069, B8071, B8073, B8085, B8090, B8093;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8022: goto B8022;
      8055: goto B8055;
      8059: goto B8059;
      8061: goto B8061;
      8066: goto B8066;
      8069: goto B8069;
      8071: goto B8071;
      8073: goto B8073;
      8085: goto B8085;
      8090: goto B8090;
      8093: goto B8093;
    else D.Trap('invalid continuation') end;
  B8022:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.ExternalAddress(D.Target(2),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(2),3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(2),4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(2),5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v5;
    v6 := D.Words[D.Global(6)];
    D.Bytes[D.ByteIndex(v6,0)] := Byte(0);
    D.Words[D.Global(8)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord((Cardinal(v7)<32) and Odd(Cardinal(7) shr (v7 and 31)));
    if v8=0 then begin D.Step(8059); goto B8059 end else begin D.Step(8055); goto B8055 end;
  B8055:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v1;
    begin D.Step(8061); goto B8061 end;
  B8059:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Global(5)] := v1;
    begin D.Step(8061); goto B8061 end;
  B8061:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    PC := 8066;
    D.Invoke(D.Target(3),10);
    Exit;
  B8066:
    PC := 8069;
    D.Invoke(D.Target(4),50);
    Exit;
  B8069:
    PC := 8071;
    D.Enter(74,D.Frame^);
    Exit;
  B8071:
    PC := 8073;
    D.Enter(52,D.Frame^);
    Exit;
  B8073:
    D.Words[D.Global(12)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := 40 and (v1);
    v3 := Ord(v2=0);
    D.Words[D.Global(14)] := v3;
    PC := 8085;
    D.Enter(73,D.Frame^);
    Exit;
  B8085:
    D.Words[D.Global(14)] := 1;
    PC := 8090;
    D.Invoke(D.Target(4),51);
    Exit;
  B8090:
    PC := 8093;
    D.Invoke(D.Target(3),11);
    Exit;
  B8093:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B8094, B8123, B8131, B8136, B8138, B8146, B8151, B8153, B8155, B8163, B8174, B8175, B8178, B8186, B8197, B8198, B8207, B8210, B8218, B8221, B8229, B8232, B8235, B8238, B8246, B8252, B8254, B8264, B8267, B8275, B8280, B8282, B8291, B8297, B8300, B8303, B8311, B8318, B8322, B8330, B8333, B8341, B8350, B8356, B8359, B8361, B8368, B8374, B8376, B8379, B8388, B8391, B8393, B8396, B8398, B8401;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8094: goto B8094;
      8123: goto B8123;
      8131: goto B8131;
      8136: goto B8136;
      8138: goto B8138;
      8146: goto B8146;
      8151: goto B8151;
      8153: goto B8153;
      8155: goto B8155;
      8163: goto B8163;
      8174: goto B8174;
      8175: goto B8175;
      8178: goto B8178;
      8186: goto B8186;
      8197: goto B8197;
      8198: goto B8198;
      8207: goto B8207;
      8210: goto B8210;
      8218: goto B8218;
      8221: goto B8221;
      8229: goto B8229;
      8232: goto B8232;
      8235: goto B8235;
      8238: goto B8238;
      8246: goto B8246;
      8252: goto B8252;
      8254: goto B8254;
      8264: goto B8264;
      8267: goto B8267;
      8275: goto B8275;
      8280: goto B8280;
      8282: goto B8282;
      8291: goto B8291;
      8297: goto B8297;
      8300: goto B8300;
      8303: goto B8303;
      8311: goto B8311;
      8318: goto B8318;
      8322: goto B8322;
      8330: goto B8330;
      8333: goto B8333;
      8341: goto B8341;
      8350: goto B8350;
      8356: goto B8356;
      8359: goto B8359;
      8361: goto B8361;
      8368: goto B8368;
      8374: goto B8374;
      8376: goto B8376;
      8379: goto B8379;
      8388: goto B8388;
      8391: goto B8391;
      8393: goto B8393;
      8396: goto B8396;
      8398: goto B8398;
      8401: goto B8401;
    else D.Trap('invalid continuation') end;
  B8094:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(2),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(2),5)] := v3;
    v4 := D.Words[D.Global(4)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v5,0)] := Byte(0);
    D.Words[D.Global(8)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    PC := 8123;
    D.Invoke(D.Target(3),10);
    Exit;
  B8123:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 76);
    if v2=0 then begin D.Step(8138); goto B8138 end else begin D.Step(8131); goto B8131 end;
  B8131:
    D.Words[D.Global(7)] := 0;
    PC := 8136;
    D.Invoke(D.Target(3),3);
    Exit;
  B8136:
    begin D.Step(8155); goto B8155 end;
  B8138:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 77);
    if v2=0 then begin D.Step(8153); goto B8153 end else begin D.Step(8146); goto B8146 end;
  B8146:
    D.Words[D.Global(7)] := 1;
    PC := 8151;
    D.Invoke(D.Target(3),3);
    Exit;
  B8151:
    begin D.Step(8155); goto B8155 end;
  B8153:
    D.Words[D.Global(7)] := 2;
    begin D.Step(8155); goto B8155 end;
  B8155:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 70);
    if v2=0 then begin D.Step(8175); goto B8175 end else begin D.Step(8163); goto B8163 end;
  B8163:
    v1 := D.Pool()+254;
    v2 := -(1);
    D.ResultWord(6);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 8174;
    D.Invoke(D.Target(3),7);
    Exit;
  B8174:
    D.ReturnFrame();
    Exit;
  B8175:
    PC := 8178;
    D.Invoke(D.Target(3),3);
    Exit;
  B8178:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(8198); goto B8198 end else begin D.Step(8186); goto B8186 end;
  B8186:
    v1 := D.Pool()+255;
    v2 := -(1);
    D.ResultWord(6);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 8197;
    D.Invoke(D.Target(3),7);
    Exit;
  B8197:
    D.ReturnFrame();
    Exit;
  B8198:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 8207;
    D.Invoke(D.Target(3),2);
    Exit;
  B8207:
    PC := 8210;
    D.Invoke(D.Target(3),3);
    Exit;
  B8210:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 40);
    if v2=0 then begin D.Step(8235); goto B8235 end else begin D.Step(8218); goto B8218 end;
  B8218:
    PC := 8221;
    D.Invoke(D.Target(3),3);
    Exit;
  B8221:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(8232); goto B8232 end else begin D.Step(8229); goto B8229 end;
  B8229:
    PC := 8232;
    D.Invoke(D.Target(3),3);
    Exit;
  B8232:
    D.ResultWord(41);
    PC := 8235;
    D.Enter(4,D.Frame^);
    Exit;
  B8235:
    D.ResultWord(25);
    PC := 8238;
    D.Enter(4,D.Frame^);
    Exit;
  B8238:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 68);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8252); goto B8252 end end else begin D.Step(8246); goto B8246 end;
  B8246:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 61);
    D.ResultWord(v2);
    begin D.Step(8252); goto B8252 end;
  B8252:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8398); goto B8398 end else begin D.Step(8254); goto B8254 end;
  B8254:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 61);
    D.Words[D.Check(D.Frame^+9)] := v2;
    if v2=0 then begin D.Step(8300); goto B8300 end else begin D.Step(8264); goto B8264 end;
  B8264:
    PC := 8267;
    D.Invoke(D.Target(3),3);
    Exit;
  B8267:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(8282); goto B8282 end else begin D.Step(8275); goto B8275 end;
  B8275:
    D.ResultWord(31);
    PC := 8280;
    D.Invoke(D.Target(3),5);
    Exit;
  B8280:
    begin D.Step(8300); goto B8300 end;
  B8282:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 8291;
    D.Invoke(D.Target(3),2);
    Exit;
  B8291:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 8297;
    D.IndirectCall();
    Exit;
  B8297:
    PC := 8300;
    D.Invoke(D.Target(3),3);
    Exit;
  B8300:
    D.ResultWord(68);
    PC := 8303;
    D.Enter(4,D.Frame^);
    Exit;
  B8303:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(8376); goto B8376 end else begin D.Step(8311); goto B8311 end;
  B8311:
    v1 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 8318;
    D.Invoke(D.Target(3),3);
    Exit;
  B8318:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8379); goto B8379 end else begin D.Step(8322); goto B8322 end;
  B8322:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 39);
    if v2=0 then begin D.Step(8361); goto B8361 end else begin D.Step(8330); goto B8330 end;
  B8330:
    PC := 8333;
    D.Invoke(D.Target(3),3);
    Exit;
  B8333:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(8356); goto B8356 end else begin D.Step(8341); goto B8341 end;
  B8341:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 8350;
    D.Invoke(D.Target(3),2);
    Exit;
  B8350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 8356;
    D.IndirectCall();
    Exit;
  B8356:
    D.ResultWord(31);
    PC := 8359;
    D.Enter(4,D.Frame^);
    Exit;
  B8359:
    begin D.Step(8379); goto B8379 end;
  B8361:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 8368;
    D.Invoke(D.Target(3),2);
    Exit;
  B8368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 8374;
    D.IndirectCall();
    Exit;
  B8374:
    begin D.Step(8379); goto B8379 end;
  B8376:
    D.ResultWord(31);
    PC := 8379;
    D.Enter(4,D.Frame^);
    Exit;
  B8379:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 <> 46);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8393); goto B8393 end else begin D.Step(8388); goto B8388 end;
  B8388:
    PC := 8391;
    D.Invoke(D.Target(3),3);
    Exit;
  B8391:
    begin D.Step(8303); goto B8303 end;
  B8393:
    D.ResultWord(25);
    PC := 8396;
    D.Enter(4,D.Frame^);
    Exit;
  B8396:
    begin D.Step(8238); goto B8238 end;
  B8398:
    PC := 8401;
    D.Invoke(D.Target(3),11);
    Exit;
  B8401:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B8402, B8411;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8402: goto B8402;
      8411: goto B8411;
    else D.Trap('invalid continuation') end;
  B8402:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8411;
    D.Invoke(D.Target(3),7);
    Exit;
  B8411:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B8412, B8421, B8422, B8433, B8452, B8462, B8471, B8483, B8487, B8496, B8512, B8514, B8525;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8412: goto B8412;
      8421: goto B8421;
      8422: goto B8422;
      8433: goto B8433;
      8452: goto B8452;
      8462: goto B8462;
      8471: goto B8471;
      8483: goto B8483;
      8487: goto B8487;
      8496: goto B8496;
      8512: goto B8512;
      8514: goto B8514;
      8525: goto B8525;
    else D.Trap('invalid continuation') end;
  B8412:
    D.Reserve(1);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    if v2=0 then begin D.Step(8422); goto B8422 end else begin D.Step(8421); goto B8421 end;
  B8421:
    D.ReturnFrame();
    Exit;
  B8422:
    v1 := D.Pool()+256;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 8433;
    D.Invoke(D.Target(2),1);
    Exit;
  B8433:
    v1 := D.Pool()+264;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(3),9);
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(3),10);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 8452;
    D.Invoke(D.Target(2),1);
    Exit;
  B8452:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(8487); goto B8487 end else begin D.Step(8462); goto B8462 end;
  B8462:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 8471;
    D.Invoke(D.Target(3),2);
    Exit;
  B8471:
    v1 := D.Pool()+269;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 8483;
    D.Invoke(D.Target(2),1);
    Exit;
  B8483:
    D.Release(1);
    begin D.Step(8514); goto B8514 end;
  B8487:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 8496;
    D.Invoke(D.Target(3),9);
    Exit;
  B8496:
    v1 := D.Pool()+271;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(3),2);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 8512;
    D.Invoke(D.Target(2),1);
    Exit;
  B8512:
    D.Release(2);
    begin D.Step(8514); goto B8514 end;
  B8514:
    v1 := D.Pool()+274;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 8525;
    D.Invoke(D.Target(2),1);
    Exit;
  B8525:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B8526, B8547, B8567;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8526: goto B8526;
      8547: goto B8547;
      8567: goto B8567;
    else D.Trap('invalid continuation') end;
  B8526:
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+283;
    D.ForwardWords(v1,v2,8);
    D.Words[D.Global(2)] := 4858112;
    PC := 8547;
    D.Invoke(D.Target(6),85);
    Exit;
  B8547:
    v1 := D.Argument();
    D.Words[D.Global(11)] := v1;
    D.Words[D.Global(5)] := v1;
    D.Words[D.Global(4)] := 655616;
    v2 := -(1);
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(8)] := 0;
    v3 := D.Token(0,80);
    D.ResultWord(v3);
    PC := 8567;
    D.Invoke(D.Target(2),6);
    Exit;
  B8567:
    D.Words[D.Global(14)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    324..339: Routine4;
    340..385: Routine5;
    387..470: Routine7;
    471..513: Routine8;
    515..682: Routine9;
    683..888: Routine10;
    889..1033: Routine11;
    1034..1086: Routine13;
    1087..1113: Routine14;
    1114..1228: Routine12;
    1229..1273: Routine15;
    1274..1354: Routine16;
    1355..1444: Routine17;
    1445..1549: Routine19;
    1550..1658: Routine20;
    1659..1698: Routine21;
    1699..1762: Routine22;
    1763..1915: Routine18;
    1916..1959: Routine23;
    1962..2013: Routine24;
    2014..2105: Routine25;
    2106..2142: Routine6;
    2143..2158: Routine26;
    2159..2195: Routine28;
    2196..2250: Routine29;
    2251..2308: Routine30;
    2309..2355: Routine31;
    2356..2506: Routine32;
    2512..2598: Routine34;
    2599..2673: Routine33;
    2674..2913: Routine27;
    2915..2978: Routine35;
    2979..3065: Routine36;
    3066..3102: Routine37;
    3105..3145: Routine38;
    3146..3181: Routine40;
    3182..3277: Routine41;
    3279..3335: Routine42;
    3336..3416: Routine43;
    3418..3475: Routine46;
    3476..3571: Routine48;
    3572..3710: Routine47;
    3711..3791: Routine45;
    3793..3808: Routine44;
    3810..3979: Routine49;
    3981..4070: Routine39;
    4074..4279: Routine50;
    4280..4384: Routine51;
    4385..4419: Routine53;
    4420..4539: Routine52;
    4540..4629: Routine54;
    4638..4690: Routine56;
    4691..4734: Routine55;
    4735..4924: Routine57;
    4925..5032: Routine59;
    5033..5115: Routine61;
    5116..5135: Routine60;
    5136..5339: Routine62;
    5340..5528: Routine63;
    5529..6026: Routine64;
    6030..6071: Routine64_1;
    6072..6408: Routine65;
    6410..6473: Routine66;
    6474..6552: Routine67;
    6553..6686: Routine68;
    6687..6733: Routine69;
    6734..6881: Routine70;
    6882..6926: Routine71;
    6927..7101: Routine58;
    7102..7139: Routine72;
    7140..7441: Routine73;
    7442..7490: Routine75;
    7491..7504: Routine76;
    7505..7544: Routine77;
    7545..7577: Routine78;
    7578..7674: Routine79;
    7675..8021: Routine74;
    8022..8093: Routine1;
    8094..8401: Routine2;
    8402..8411: Routine3;
    8412..8525: Routine80;
    8526..8567: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
