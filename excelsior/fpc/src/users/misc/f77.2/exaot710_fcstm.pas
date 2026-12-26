unit ExAot710_fcStm;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/fcStm.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init710(var Image: TCodeModule);
procedure Run710(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init710(var Image: TCodeModule);
  const DataBytes: array[0..503] of Byte = (
    102,99,83,116,109,0,0,0,238,197,32,206,193,202,196,197,206,217,32,205,197,212,203,201,58,0,0,0,32,32,32,37,
    100,0,0,0,32,32,92,110,0,0,0,0,88,4,0,0,76,4,0,0,113,4,0,0,92,4,0,0,96,4,0,0,
    206,5,0,0,241,5,0,0,8,6,0,0,32,6,0,0,32,6,0,0,32,6,0,0,46,6,0,0,124,5,0,0,
    152,5,0,0,183,5,0,0,160,5,0,0,183,5,0,0,183,5,0,0,46,6,0,0,42,5,0,0,101,5,0,0,
    70,5,0,0,78,5,0,0,101,5,0,0,101,5,0,0,46,6,0,0,179,4,0,0,208,4,0,0,237,4,0,0,
    19,5,0,0,19,5,0,0,46,6,0,0,198,7,0,0,255,7,0,0,220,7,0,0,255,7,0,0,255,7,0,0,
    240,7,0,0,196,17,0,0,196,17,0,0,216,17,0,0,225,17,0,0,236,17,0,0,0,18,0,0,247,17,0,0,
    214,21,0,0,218,21,0,0,50,22,0,0,222,21,0,0,226,21,0,0,235,21,0,0,230,21,0,0,240,21,0,0,
    245,21,0,0,249,21,0,0,253,21,0,0,2,22,0,0,7,22,0,0,12,22,0,0,17,22,0,0,38,22,0,0,
    38,22,0,0,38,22,0,0,38,22,0,0,38,22,0,0,38,22,0,0,27,22,0,0,38,22,0,0,22,22,0,0,
    122,22,0,0,122,22,0,0,143,22,0,0,152,22,0,0,156,22,0,0,175,22,0,0,160,22,0,0,195,22,0,0,
    52,22,0,0,121,4,0,0,156,0,0,0,142,7,0,0,81,1,0,0,184,22,0,0,102,2,0,0,247,2,0,0,
    169,0,0,0,208,1,0,0,156,0,0,0,169,0,0,0,81,1,0,0,141,1,0,0,208,1,0,0,102,2,0,0,
    247,2,0,0,160,3,0,0,209,3,0,0,40,4,0,0,48,6,0,0,94,7,0,0,149,7,0,0,25,8,0,0,
    141,8,0,0,159,21,0,0,210,8,0,0,9,11,0,0,88,11,0,0,80,17,0,0,107,13,0,0,6,18,0,0,
    203,18,0,0,231,19,0,0,186,20,0,0,20,21,0,0,151,21,0,0,155,21,0,0);

  begin with Image do begin
    Name := 'fcStm'; Path := Name+'.pas';
    Pool := 87; Procs := 39; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 28; SetLength(Imports,14);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 707;
    Imports[1].Target := 721;
    Imports[2].Target := 709;
    Imports[3].Target := 720;
    Imports[4].Target := 719;
    Imports[5].Target := 496;
    Imports[6].Target := 494;
    Imports[7].Target := 492;
    Imports[8].Target := 493;
    Imports[9].Target := 718;
    Imports[10].Target := 849;
    Imports[11].Target := 498;
    Imports[12].Target := 495;
    Imports[13].Target := 708;
  end end;

procedure Run710(var PC: Integer; const D: TDirectContext);
  procedure Routine11;
  label B156;
  begin
    case PC of
      156: goto B156;
    else D.Trap('invalid continuation') end;
  B156:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(7)] := 100000;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B169, B189, B190, B195, B201, B205, B207, B212, B218, B222, B223, B230, B236, B239, B253, B258, B264, B269, B274, B278, B287, B292, B298, B302, B304, B311, B315, B323, B328, B329, B336;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      169: goto B169;
      189: goto B189;
      190: goto B190;
      195: goto B195;
      201: goto B201;
      205: goto B205;
      207: goto B207;
      212: goto B212;
      218: goto B218;
      222: goto B222;
      223: goto B223;
      230: goto B230;
      236: goto B236;
      239: goto B239;
      253: goto B253;
      258: goto B258;
      264: goto B264;
      269: goto B269;
      274: goto B274;
      278: goto B278;
      287: goto B287;
      292: goto B292;
      298: goto B298;
      302: goto B302;
      304: goto B304;
      311: goto B311;
      315: goto B315;
      323: goto B323;
      328: goto B328;
      329: goto B329;
      336: goto B336;
    else D.Trap('invalid continuation') end;
  B169:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(190); goto B190 end else begin D.Step(189); goto B189 end;
  B189:
    D.ReturnFrame();
    Exit;
  B190:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(205); goto B205 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Global(9);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 201;
    D.Invoke(D.Target(6),1);
    Exit;
  B201:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(239); goto B239 end;
  B205:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(230); goto B230 end else begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(223); goto B223 end else begin D.Step(218); goto B218 end;
  B218:
    D.ResultWord(9);
    PC := 222;
    D.Invoke(D.Target(5),9);
    Exit;
  B222:
    D.ReturnFrame();
    Exit;
  B223:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(207); goto B207 end;
  B230:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 236;
    D.Invoke(D.Target(6),1);
    Exit;
  B236:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    v8 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    begin D.Step(253); goto B253 end;
  B253:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(336); goto B336 end else begin D.Step(258); goto B258 end;
  B258:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(329); goto B329 end else begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(274); goto B274 end else begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(8)] := v2;
    begin D.Step(278); goto B278 end;
  B274:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 287;
    D.Invoke(D.Target(6),2);
    Exit;
  B287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(328); goto B328 end else begin D.Step(292); goto B292 end;
  B292:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(304); goto B304 end else begin D.Step(298); goto B298 end;
  B298:
    D.ResultWord(8);
    PC := 302;
    D.Invoke(D.Target(5),9);
    Exit;
  B302:
    begin D.Step(315); goto B315 end;
  B304:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 255);
    if v3=0 then begin D.Step(315); goto B315 end else begin D.Step(311); goto B311 end;
  B311:
    D.ResultWord(4);
    PC := 315;
    D.Invoke(D.Target(5),9);
    Exit;
  B315:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 323;
    D.Invoke(D.Target(6),2);
    Exit;
  B323:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(287); goto B287 end;
  B328:
    D.ReturnFrame();
    Exit;
  B329:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(253); goto B253 end;
  B336:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B337, B346, B347, B357, B361, B366, B379, B386, B396;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      337: goto B337;
      346: goto B346;
      347: goto B347;
      357: goto B357;
      361: goto B361;
      366: goto B366;
      379: goto B379;
      386: goto B386;
      396: goto B396;
    else D.Trap('invalid continuation') end;
  B337:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(347); goto B347 end else begin D.Step(346); goto B346 end;
  B346:
    D.ReturnFrame();
    Exit;
  B347:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.ResultWord(v2);
    D.ResultWord(17);
    PC := 357;
    D.Invoke(D.Target(4),16);
    Exit;
  B357:
    v1 := D.ExternalAddress(D.Target(5),9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(386); goto B386 end else begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 379;
    D.Invoke(D.Target(4),12);
    Exit;
  B379:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(361); goto B361 end;
  B386:
    v1 := D.Pool()+9;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 396;
    D.Invoke(D.Target(4),12);
    Exit;
  B396:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B397, B407, B412, B418, B422, B427, B429, B434, B437, B442, B448, B453, B458, B463;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      397: goto B397;
      407: goto B407;
      412: goto B412;
      418: goto B418;
      422: goto B422;
      427: goto B427;
      429: goto B429;
      434: goto B434;
      437: goto B437;
      442: goto B442;
      448: goto B448;
      453: goto B453;
      458: goto B458;
      463: goto B463;
    else D.Trap('invalid continuation') end;
  B397:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(407); goto B407 end;
  B407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(427); goto B427 end else begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(422); goto B422 end else begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 255;
    begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(407); goto B407 end;
  B427:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(429); goto B429 end;
  B429:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(463); goto B463 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(437); goto B437 end;
  B437:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(458); goto B458 end else begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(453); goto B453 end else begin D.Step(448); goto B448 end;
  B448:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(453); goto B453 end;
  B453:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(437); goto B437 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(429); goto B429 end;
  B463:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B464, B479, B484, B490, B495, B501, B506, B507, B513, B519, B520, B524, B525, B527, B532, B538, B544, B553, B561, B568, B574, B579, B583, B586, B598, B613;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      464: goto B464;
      479: goto B479;
      484: goto B484;
      490: goto B490;
      495: goto B495;
      501: goto B501;
      506: goto B506;
      507: goto B507;
      513: goto B513;
      519: goto B519;
      520: goto B520;
      524: goto B524;
      525: goto B525;
      527: goto B527;
      532: goto B532;
      538: goto B538;
      544: goto B544;
      553: goto B553;
      561: goto B561;
      568: goto B568;
      574: goto B574;
      579: goto B579;
      583: goto B583;
      586: goto B586;
      598: goto B598;
      613: goto B613;
    else D.Trap('invalid continuation') end;
  B464:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(525); goto B525 end else begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(495); goto B495 end else begin D.Step(490); goto B490 end;
  B490:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(479); goto B479 end;
  B495:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(507); goto B507 end else begin D.Step(501); goto B501 end;
  B501:
    D.ResultWord(26);
    PC := 506;
    D.Invoke(D.Target(5),9);
    Exit;
  B506:
    D.ReturnFrame();
    Exit;
  B507:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(520); goto B520 end else begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 519;
    D.Invoke(D.Target(11),12);
    Exit;
  B519:
    D.ReturnFrame();
    Exit;
  B520:
    D.ResultWord(8);
    PC := 524;
    D.Invoke(D.Target(5),9);
    Exit;
  B524:
    D.ReturnFrame();
    Exit;
  B525:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(568); goto B568 end else begin D.Step(532); goto B532 end;
  B532:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(561); goto B561 end else begin D.Step(538); goto B538 end;
  B538:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 544;
    D.Invoke(D.Target(6),1);
    Exit;
  B544:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 553;
    D.Invoke(D.Target(11),12);
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    D.ReturnFrame();
    Exit;
  B561:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(527); goto B527 end;
  B568:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 574;
    D.Invoke(D.Target(6),1);
    Exit;
  B574:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(583); goto B583 end else begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(8)] := v1;
    begin D.Step(586); goto B586 end;
  B583:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 598;
    D.Invoke(D.Target(6),1);
    Exit;
  B598:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 613;
    D.Invoke(D.Target(11),12);
    Exit;
  B613:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B614, B627, B632, B638, B643, B650, B656, B660, B666, B667, B671, B672, B674, B679, B685, B691, B699, B707, B714, B720, B725, B729, B732, B744, B758;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      614: goto B614;
      627: goto B627;
      632: goto B632;
      638: goto B638;
      643: goto B643;
      650: goto B650;
      656: goto B656;
      660: goto B660;
      666: goto B666;
      667: goto B667;
      671: goto B671;
      672: goto B672;
      674: goto B674;
      679: goto B679;
      685: goto B685;
      691: goto B691;
      699: goto B699;
      707: goto B707;
      714: goto B714;
      720: goto B720;
      725: goto B725;
      729: goto B729;
      732: goto B732;
      744: goto B744;
      758: goto B758;
    else D.Trap('invalid continuation') end;
  B614:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(672); goto B672 end else begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(643); goto B643 end else begin D.Step(638); goto B638 end;
  B638:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(627); goto B627 end;
  B643:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 255);
    if v3=0 then begin D.Step(667); goto B667 end else begin D.Step(650); goto B650 end;
  B650:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(660); goto B660 end else begin D.Step(656); goto B656 end;
  B656:
    D.ResultWord(4);
    PC := 660;
    D.Invoke(D.Target(5),9);
    Exit;
  B660:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := -(v2);
    D.ResultWord(v3);
    PC := 666;
    D.Invoke(D.Target(11),53);
    Exit;
  B666:
    D.ReturnFrame();
    Exit;
  B667:
    D.ResultWord(4);
    PC := 671;
    D.Invoke(D.Target(5),9);
    Exit;
  B671:
    D.ReturnFrame();
    Exit;
  B672:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(714); goto B714 end else begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(707); goto B707 end else begin D.Step(685); goto B685 end;
  B685:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 691;
    D.Invoke(D.Target(6),1);
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 699;
    D.Invoke(D.Target(11),55);
    Exit;
  B699:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    D.ReturnFrame();
    Exit;
  B707:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(674); goto B674 end;
  B714:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 720;
    D.Invoke(D.Target(6),1);
    Exit;
  B720:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(729); goto B729 end else begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(8)] := v1;
    begin D.Step(732); goto B732 end;
  B729:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(732); goto B732 end;
  B732:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 744;
    D.Invoke(D.Target(6),1);
    Exit;
  B744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 255;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 758;
    D.Invoke(D.Target(11),55);
    Exit;
  B758:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B759, B779, B784, B785, B790, B796, B800, B802, B807, B813, B817, B818, B825, B831, B834, B853, B855, B860, B866, B871, B876, B880, B889, B894, B901, B906, B914, B919, B920, B927;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      759: goto B759;
      779: goto B779;
      784: goto B784;
      785: goto B785;
      790: goto B790;
      796: goto B796;
      800: goto B800;
      802: goto B802;
      807: goto B807;
      813: goto B813;
      817: goto B817;
      818: goto B818;
      825: goto B825;
      831: goto B831;
      834: goto B834;
      853: goto B853;
      855: goto B855;
      860: goto B860;
      866: goto B866;
      871: goto B871;
      876: goto B876;
      880: goto B880;
      889: goto B889;
      894: goto B894;
      901: goto B901;
      906: goto B906;
      914: goto B914;
      919: goto B919;
      920: goto B920;
      927: goto B927;
    else D.Trap('invalid continuation') end;
  B759:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(785); goto B785 end else begin D.Step(779); goto B779 end;
  B779:
    D.ResultWord(59);
    PC := 784;
    D.Invoke(D.Target(5),9);
    Exit;
  B784:
    D.ReturnFrame();
    Exit;
  B785:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(800); goto B800 end else begin D.Step(790); goto B790 end;
  B790:
    v1 := D.Global(9);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 796;
    D.Invoke(D.Target(6),1);
    Exit;
  B796:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(834); goto B834 end;
  B800:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(802); goto B802 end;
  B802:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(825); goto B825 end else begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(818); goto B818 end else begin D.Step(813); goto B813 end;
  B813:
    D.ResultWord(9);
    PC := 817;
    D.Invoke(D.Target(5),9);
    Exit;
  B817:
    D.ReturnFrame();
    Exit;
  B818:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(802); goto B802 end;
  B825:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 831;
    D.Invoke(D.Target(6),1);
    Exit;
  B831:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+1)] := 255;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := -(v5);
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 853;
    D.Invoke(D.Target(13),42);
    Exit;
  B853:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(927); goto B927 end else begin D.Step(860); goto B860 end;
  B860:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(920); goto B920 end else begin D.Step(866); goto B866 end;
  B866:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(876); goto B876 end else begin D.Step(871); goto B871 end;
  B871:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(8)] := v2;
    begin D.Step(880); goto B880 end;
  B876:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(880); goto B880 end;
  B880:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 889;
    D.Invoke(D.Target(6),2);
    Exit;
  B889:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(919); goto B919 end else begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 255);
    if v3=0 then begin D.Step(906); goto B906 end else begin D.Step(901); goto B901 end;
  B901:
    D.ResultWord(26);
    PC := 906;
    D.Invoke(D.Target(5),9);
    Exit;
  B906:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 914;
    D.Invoke(D.Target(6),2);
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(889); goto B889 end;
  B919:
    D.ReturnFrame();
    Exit;
  B920:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(855); goto B855 end;
  B927:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B928, B941, B951, B959, B965, B970, B971, B976;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      928: goto B928;
      941: goto B941;
      951: goto B951;
      959: goto B959;
      965: goto B965;
      970: goto B970;
      971: goto B971;
      976: goto B976;
    else D.Trap('invalid continuation') end;
  B928:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v5);
    PC := 941;
    D.Invoke(D.Target(2),10);
    Exit;
  B941:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 3;
    PC := 951;
    D.Invoke(D.Target(5),1);
    Exit;
  B951:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 959;
    D.Invoke(D.Target(2),5);
    Exit;
  B959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(971); goto B971 end else begin D.Step(965); goto B965 end;
  B965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 970;
    D.Invoke(D.Target(12),1);
    Exit;
  B970:
    D.ReturnFrame();
    Exit;
  B971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 976;
    D.Invoke(D.Target(12),5);
    Exit;
  B976:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B977, B990, B1005, B1008, B1016, B1021, B1022, B1028, B1032, B1041, B1046, B1052, B1057, B1058, B1063;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      977: goto B977;
      990: goto B990;
      1005: goto B1005;
      1008: goto B1008;
      1016: goto B1016;
      1021: goto B1021;
      1022: goto B1022;
      1028: goto B1028;
      1032: goto B1032;
      1041: goto B1041;
      1046: goto B1046;
      1052: goto B1052;
      1057: goto B1057;
      1058: goto B1058;
      1063: goto B1063;
    else D.Trap('invalid continuation') end;
  B977:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v5);
    PC := 990;
    D.Invoke(D.Target(2),10);
    Exit;
  B990:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 7;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    PC := 1005;
    D.Invoke(D.Target(2),5);
    Exit;
  B1005:
    PC := 1008;
    D.Invoke(D.Target(5),1);
    Exit;
  B1008:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(1022); goto B1022 end else begin D.Step(1016); goto B1016 end;
  B1016:
    D.ResultWord(50);
    PC := 1021;
    D.Invoke(D.Target(5),10);
    Exit;
  B1021:
    D.ReturnFrame();
    Exit;
  B1022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(1032); goto B1032 end else begin D.Step(1028); goto B1028 end;
  B1028:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1032;
    D.Invoke(D.Target(12),8);
    Exit;
  B1032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1041;
    D.Invoke(D.Target(12),2);
    Exit;
  B1041:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    PC := 1046;
    D.Invoke(D.Target(5),1);
    Exit;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(1058); goto B1058 end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1057;
    D.Invoke(D.Target(12),1);
    Exit;
  B1057:
    D.ReturnFrame();
    Exit;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1063;
    D.Invoke(D.Target(12),5);
    Exit;
  B1063:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1064, B1090, B1097, B1100, B1104, B1108, B1111, B1112, B1115, B1116, B1119, B1120, B1124, B1128, B1132, B1135, B1136, B1137, B1141;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1064: goto B1064;
      1090: goto B1090;
      1097: goto B1097;
      1100: goto B1100;
      1104: goto B1104;
      1108: goto B1108;
      1111: goto B1111;
      1112: goto B1112;
      1115: goto B1115;
      1116: goto B1116;
      1119: goto B1119;
      1120: goto B1120;
      1124: goto B1124;
      1128: goto B1128;
      1132: goto B1132;
      1135: goto B1135;
      1136: goto B1136;
      1137: goto B1137;
      1141: goto B1141;
    else D.Trap('invalid continuation') end;
  B1064:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+11;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(v8);
    PC := 1090;
    D.Invoke(D.Target(2),3);
    Exit;
  B1090:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=4));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1104;
    D.Invoke(D.Target(2),5);
    Exit;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1108;
    D.Invoke(D.Target(7),2);
    Exit;
  B1108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1111;
    D.Enter(18,D.Frame^);
    Exit;
  B1111:
    D.ReturnFrame();
    Exit;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1115;
    D.Enter(18,D.Frame^);
    Exit;
  B1115:
    D.ReturnFrame();
    Exit;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1119;
    D.Enter(19,D.Frame^);
    Exit;
  B1119:
    D.ReturnFrame();
    Exit;
  B1120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1124;
    D.Invoke(D.Target(2),7);
    Exit;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1128;
    D.Invoke(D.Target(2),4);
    Exit;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1132;
    D.Invoke(D.Target(7),2);
    Exit;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1135;
    D.Enter(18,D.Frame^);
    Exit;
  B1135:
    D.ReturnFrame();
    Exit;
  B1136:
    v1 := D.Argument();
    begin D.Step(1137); goto B1137 end;
  B1137:
    D.ResultWord(0);
    PC := 1141;
    D.Invoke(D.Target(5),11);
    Exit;
  B1141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1145, B1170, B1173, B1175, B1177, B1184, B1186, B1191, B1200, B1203, B1209, B1217, B1223, B1232, B1238, B1246, B1252, B1261, B1267, B1275, B1280, B1283, B1289, B1298, B1299, B1304, B1306, B1312, B1319, B1322, B1328, B1336, B1342, B1350, B1358, B1364, B1369, B1372, B1380, B1381, B1386, B1388, B1394, B1401, B1404, B1410, B1418, B1424, B1432, B1440, B1446, B1451, B1454, B1462, B1463, B1468, B1470, B1476, B1483, B1486, B1492, B1503, B1509, B1513, B1521, B1527, B1532, B1536, B1544, B1550, B1555, B1559, B1567, B1568, B1573, B1575, B1580, B1582;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1145: goto B1145;
      1170: goto B1170;
      1173: goto B1173;
      1175: goto B1175;
      1177: goto B1177;
      1184: goto B1184;
      1186: goto B1186;
      1191: goto B1191;
      1200: goto B1200;
      1203: goto B1203;
      1209: goto B1209;
      1217: goto B1217;
      1223: goto B1223;
      1232: goto B1232;
      1238: goto B1238;
      1246: goto B1246;
      1252: goto B1252;
      1261: goto B1261;
      1267: goto B1267;
      1275: goto B1275;
      1280: goto B1280;
      1283: goto B1283;
      1289: goto B1289;
      1298: goto B1298;
      1299: goto B1299;
      1304: goto B1304;
      1306: goto B1306;
      1312: goto B1312;
      1319: goto B1319;
      1322: goto B1322;
      1328: goto B1328;
      1336: goto B1336;
      1342: goto B1342;
      1350: goto B1350;
      1358: goto B1358;
      1364: goto B1364;
      1369: goto B1369;
      1372: goto B1372;
      1380: goto B1380;
      1381: goto B1381;
      1386: goto B1386;
      1388: goto B1388;
      1394: goto B1394;
      1401: goto B1401;
      1404: goto B1404;
      1410: goto B1410;
      1418: goto B1418;
      1424: goto B1424;
      1432: goto B1432;
      1440: goto B1440;
      1446: goto B1446;
      1451: goto B1451;
      1454: goto B1454;
      1462: goto B1462;
      1463: goto B1463;
      1468: goto B1468;
      1470: goto B1470;
      1476: goto B1476;
      1483: goto B1483;
      1486: goto B1486;
      1492: goto B1492;
      1503: goto B1503;
      1509: goto B1509;
      1513: goto B1513;
      1521: goto B1521;
      1527: goto B1527;
      1532: goto B1532;
      1536: goto B1536;
      1544: goto B1544;
      1550: goto B1550;
      1555: goto B1555;
      1559: goto B1559;
      1567: goto B1567;
      1568: goto B1568;
      1573: goto B1573;
      1575: goto B1575;
      1580: goto B1580;
      1582: goto B1582;
    else D.Trap('invalid continuation') end;
  B1145:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+16;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+23;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Pool()+37;
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v8=0);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(1173); goto B1173 end end else begin D.Step(1170); goto B1170 end;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1175); goto B1175 end;
  B1175:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1186); goto B1186 end else begin D.Step(1184); goto B1184 end;
  B1184:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1217); goto B1217 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(1223); goto B1223 end;
  B1217:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 1223;
    D.Invoke(D.Target(11),10);
    Exit;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1582); goto B1582 end;
  B1232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1246); goto B1246 end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(1252); goto B1252 end;
  B1246:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 1252;
    D.Invoke(D.Target(11),10);
    Exit;
  B1252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1582); goto B1582 end;
  B1261:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1275); goto B1275 end else begin D.Step(1267); goto B1267 end;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(1289); goto B1289 end;
  B1275:
    D.ResultWord(177);
    PC := 1280;
    D.Invoke(D.Target(11),9);
    Exit;
  B1280:
    PC := 1283;
    D.Invoke(D.Target(11),6);
    Exit;
  B1283:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 1289;
    D.Invoke(D.Target(11),10);
    Exit;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1582); goto B1582 end;
  B1298:
    v1 := D.Argument();
    begin D.Step(1299); goto B1299 end;
  B1299:
    D.ResultWord(17);
    PC := 1304;
    D.Invoke(D.Target(5),9);
    Exit;
  B1304:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1380); goto B1380 end else begin D.Step(1319); goto B1319 end;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1328); goto B1328 end;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := RealBits(v2);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(1342); goto B1342 end;
  B1336:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1342;
    D.Invoke(D.Target(11),10);
    Exit;
  B1342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1582); goto B1582 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1582); goto B1582 end;
  B1358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(1372); goto B1372 end else begin D.Step(1364); goto B1364 end;
  B1364:
    D.ResultWord(177);
    PC := 1369;
    D.Invoke(D.Target(11),9);
    Exit;
  B1369:
    PC := 1372;
    D.Invoke(D.Target(11),6);
    Exit;
  B1372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1582); goto B1582 end;
  B1380:
    v1 := D.Argument();
    begin D.Step(1381); goto B1381 end;
  B1381:
    D.ResultWord(17);
    PC := 1386;
    D.Invoke(D.Target(5),9);
    Exit;
  B1386:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1388:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1470); goto B1470 end else begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1462); goto B1462 end else begin D.Step(1401); goto B1401 end;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1418); goto B1418 end else begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := RealBits(v2);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(1424); goto B1424 end;
  B1418:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1424;
    D.Invoke(D.Target(11),10);
    Exit;
  B1424:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1582); goto B1582 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1582); goto B1582 end;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(1454); goto B1454 end else begin D.Step(1446); goto B1446 end;
  B1446:
    D.ResultWord(177);
    PC := 1451;
    D.Invoke(D.Target(11),9);
    Exit;
  B1451:
    PC := 1454;
    D.Invoke(D.Target(11),6);
    Exit;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1582); goto B1582 end;
  B1462:
    v1 := D.Argument();
    begin D.Step(1463); goto B1463 end;
  B1463:
    D.ResultWord(17);
    PC := 1468;
    D.Invoke(D.Target(5),9);
    Exit;
  B1468:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1476); goto B1476 end;
  B1476:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1483); goto B1483 end;
  B1483:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1503); goto B1503 end else begin D.Step(1492); goto B1492 end;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := RealBits(v2);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    begin D.Step(1513); goto B1513 end;
  B1503:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1509;
    D.Invoke(D.Target(11),10);
    Exit;
  B1509:
    D.ResultWord(0);
    PC := 1513;
    D.Invoke(D.Target(11),40);
    Exit;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1582); goto B1582 end;
  B1521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1532); goto B1532 end else begin D.Step(1527); goto B1527 end;
  B1527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(1536); goto B1536 end;
  B1532:
    D.ResultWord(0);
    PC := 1536;
    D.Invoke(D.Target(11),40);
    Exit;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1582); goto B1582 end;
  B1544:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1555); goto B1555 end else begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(1559); goto B1559 end;
  B1555:
    D.ResultWord(0);
    PC := 1559;
    D.Invoke(D.Target(11),40);
    Exit;
  B1559:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1582); goto B1582 end;
  B1567:
    v1 := D.Argument();
    begin D.Step(1568); goto B1568 end;
  B1568:
    D.ResultWord(17);
    PC := 1573;
    D.Invoke(D.Target(5),9);
    Exit;
  B1573:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1575:
    D.ResultWord(17);
    PC := 1580;
    D.Invoke(D.Target(5),9);
    Exit;
  B1580:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1582:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1584, B1600, B1603, B1605, B1608, B1611, B1619, B1624, B1626, B1632, B1642, B1645, B1653, B1663, B1673, B1687, B1692, B1694, B1699, B1703, B1706, B1708, B1716, B1721, B1731, B1741, B1749, B1754, B1758, B1761, B1763, B1768, B1771, B1775, B1777, B1780, B1782, B1785, B1797, B1805, B1810, B1815, B1818, B1822, B1830, B1835, B1838, B1840, B1842, B1848, B1852, B1857, B1863, B1869, B1876, B1881, B1884;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1584: goto B1584;
      1600: goto B1600;
      1603: goto B1603;
      1605: goto B1605;
      1608: goto B1608;
      1611: goto B1611;
      1619: goto B1619;
      1624: goto B1624;
      1626: goto B1626;
      1632: goto B1632;
      1642: goto B1642;
      1645: goto B1645;
      1653: goto B1653;
      1663: goto B1663;
      1673: goto B1673;
      1687: goto B1687;
      1692: goto B1692;
      1694: goto B1694;
      1699: goto B1699;
      1703: goto B1703;
      1706: goto B1706;
      1708: goto B1708;
      1716: goto B1716;
      1721: goto B1721;
      1731: goto B1731;
      1741: goto B1741;
      1749: goto B1749;
      1754: goto B1754;
      1758: goto B1758;
      1761: goto B1761;
      1763: goto B1763;
      1768: goto B1768;
      1771: goto B1771;
      1775: goto B1775;
      1777: goto B1777;
      1780: goto B1780;
      1782: goto B1782;
      1785: goto B1785;
      1797: goto B1797;
      1805: goto B1805;
      1810: goto B1810;
      1815: goto B1815;
      1818: goto B1818;
      1822: goto B1822;
      1830: goto B1830;
      1835: goto B1835;
      1838: goto B1838;
      1840: goto B1840;
      1842: goto B1842;
      1848: goto B1848;
      1852: goto B1852;
      1857: goto B1857;
      1863: goto B1863;
      1869: goto B1869;
      1876: goto B1876;
      1881: goto B1881;
      1884: goto B1884;
    else D.Trap('invalid continuation') end;
  B1584:
    D.Reserve(5);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.ResultWord(61);
    PC := 1600;
    D.Invoke(D.Target(5),16);
    Exit;
  B1600:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1605); goto B1605 end else begin D.Step(1603); goto B1603 end;
  B1603:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1605:
    PC := 1608;
    D.Invoke(D.Target(5),3);
    Exit;
  B1608:
    PC := 1611;
    D.Invoke(D.Target(5),1);
    Exit;
  B1611:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1619); goto B1619 end;
  B1619:
    D.ResultWord(25);
    PC := 1624;
    D.Invoke(D.Target(5),9);
    Exit;
  B1624:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1626:
    v1 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(v1);
    PC := 1632;
    D.Invoke(D.Target(2),3);
    Exit;
  B1632:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(D.Frame^+6)] := v2;
    PC := 1642;
    D.Invoke(D.Target(5),4);
    Exit;
  B1642:
    PC := 1645;
    D.Invoke(D.Target(5),1);
    Exit;
  B1645:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 48);
    if v2=0 then begin D.Step(1708); goto B1708 end else begin D.Step(1653); goto B1653 end;
  B1653:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 68);
    if v3=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1663); goto B1663 end;
  B1663:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 = 79);
    if v3=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1673); goto B1673 end;
  B1673:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := LongInt(Int64(v2) - (48));
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1023) shr (v3 and 31)));
    if v4=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1687); goto B1687 end;
  B1687:
    D.ResultWord(44);
    PC := 1692;
    D.Invoke(D.Target(5),16);
    Exit;
  B1692:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1694); goto B1694 end;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(1703); goto B1703 end else begin D.Step(1699); goto B1699 end;
  B1699:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1703;
    D.Invoke(D.Target(2),18);
    Exit;
  B1703:
    PC := 1706;
    D.Invoke(D.Target(5),5);
    Exit;
  B1706:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1708:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1716); goto B1716 end;
  B1716:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1721); goto B1721 end;
  B1721:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 73);
    if v3=0 then begin D.Step(1763); goto B1763 end else begin D.Step(1731); goto B1731 end;
  B1731:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 = 70);
    if v3=0 then begin D.Step(1763); goto B1763 end else begin D.Step(1741); goto B1741 end;
  B1741:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1763); goto B1763 end else begin D.Step(1749); goto B1749 end;
  B1749:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(1758); goto B1758 end else begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1758;
    D.Invoke(D.Target(2),18);
    Exit;
  B1758:
    PC := 1761;
    D.Invoke(D.Target(5),5);
    Exit;
  B1761:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1763:
    D.ResultWord(58);
    PC := 1768;
    D.Invoke(D.Target(5),16);
    Exit;
  B1768:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1771); goto B1771 end;
  B1771:
    D.ResultWord(0);
    PC := 1775;
    D.Invoke(D.Target(5),11);
    Exit;
  B1775:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1777:
    PC := 1780;
    D.Invoke(D.Target(5),5);
    Exit;
  B1780:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1782:
    PC := 1785;
    D.Invoke(D.Target(5),6);
    Exit;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(2),3)] := v1;
    D.Words[D.ExternalAddress(D.Target(5),8)] := 53;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1797;
    D.Enter(20,D.Frame^);
    Exit;
  B1797:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 48);
    if v2=0 then begin D.Step(1815); goto B1815 end else begin D.Step(1805); goto B1805 end;
  B1805:
    D.ResultWord(48);
    PC := 1810;
    D.Invoke(D.Target(5),10);
    Exit;
  B1810:
    D.ResultWord(48);
    PC := 1815;
    D.Invoke(D.Target(5),17);
    Exit;
  B1815:
    PC := 1818;
    D.Invoke(D.Target(5),1);
    Exit;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1822;
    D.Invoke(D.Target(1),2);
    Exit;
  B1822:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(1835); goto B1835 end else begin D.Step(1830); goto B1830 end;
  B1830:
    D.ResultWord(16);
    PC := 1835;
    D.Invoke(D.Target(5),9);
    Exit;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1838;
    D.Enter(2,D.Frame^);
    Exit;
  B1838:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1842); goto B1842 end else begin D.Step(1840); goto B1840 end;
  B1840:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1852;
    D.Invoke(D.Target(12),14);
    Exit;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1857;
    D.Invoke(D.Target(12),6);
    Exit;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(1884); goto B1884 end else begin D.Step(1863); goto B1863 end;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1881); goto B1881 end else begin D.Step(1869); goto B1869 end;
  B1869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1876;
    D.Invoke(D.Target(11),33);
    Exit;
  B1876:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 1881;
    D.Invoke(D.Target(11),39);
    Exit;
  B1881:
    PC := 1884;
    D.Invoke(D.Target(10),6);
    Exit;
  B1884:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1886, B1889, B1897, B1901, B1903, B1908, B1915, B1924, B1926, B1930, B1932;
  var v1, v2: LongInt;
  begin
    case PC of
      1886: goto B1886;
      1889: goto B1889;
      1897: goto B1897;
      1901: goto B1901;
      1903: goto B1903;
      1908: goto B1908;
      1915: goto B1915;
      1924: goto B1924;
      1926: goto B1926;
      1930: goto B1930;
      1932: goto B1932;
    else D.Trap('invalid continuation') end;
  B1886:
    PC := 1889;
    D.Invoke(D.Target(5),1);
    Exit;
  B1889:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 54);
    if v2=0 then begin D.Step(1903); goto B1903 end else begin D.Step(1897); goto B1897 end;
  B1897:
    D.ResultWord(4);
    PC := 1901;
    D.Invoke(D.Target(5),9);
    Exit;
  B1901:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1903:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1924); goto B1924 end end else begin D.Step(1908); goto B1908 end;
  B1908:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord(v1 < 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1924); goto B1924 end end else begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord(v1 > 99999);
    D.ResultWord(v2);
    begin D.Step(1924); goto B1924 end;
  B1924:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1932); goto B1932 end else begin D.Step(1926); goto B1926 end;
  B1926:
    D.ResultWord(4);
    PC := 1930;
    D.Invoke(D.Target(5),9);
    Exit;
  B1930:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1932:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1934;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1934: goto B1934;
    else D.Trap('invalid continuation') end;
  B1934:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1941, B1954, B1957, B1965, B1970, B1971, B1982, B1987, B1990, B1994, B2000, B2006, B2010, B2012, B2016, B2022, B2026, B2030, B2032, B2036, B2040, B2044, B2046, B2047, B2051, B2055, B2058, B2066, B2071, B2072;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1941: goto B1941;
      1954: goto B1954;
      1957: goto B1957;
      1965: goto B1965;
      1970: goto B1970;
      1971: goto B1971;
      1982: goto B1982;
      1987: goto B1987;
      1990: goto B1990;
      1994: goto B1994;
      2000: goto B2000;
      2006: goto B2006;
      2010: goto B2010;
      2012: goto B2012;
      2016: goto B2016;
      2022: goto B2022;
      2026: goto B2026;
      2030: goto B2030;
      2032: goto B2032;
      2036: goto B2036;
      2040: goto B2040;
      2044: goto B2044;
      2046: goto B2046;
      2047: goto B2047;
      2051: goto B2051;
      2055: goto B2055;
      2058: goto B2058;
      2066: goto B2066;
      2071: goto B2071;
      2072: goto B2072;
    else D.Trap('invalid continuation') end;
  B1941:
    D.Reserve(2);
    v1 := D.Pool()+43;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(1);
    PC := 1954;
    D.Invoke(D.Target(5),7);
    Exit;
  B1954:
    PC := 1957;
    D.Invoke(D.Target(5),1);
    Exit;
  B1957:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(1971); goto B1971 end else begin D.Step(1965); goto B1965 end;
  B1965:
    D.ResultWord(25);
    PC := 1970;
    D.Invoke(D.Target(5),9);
    Exit;
  B1970:
    D.ReturnFrame();
    Exit;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(v3);
    PC := 1982;
    D.Invoke(D.Target(2),3);
    Exit;
  B1982:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=5));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2046); goto B2046 end else begin D.Step(1987); goto B1987 end;
  B1987:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1994;
    D.Invoke(D.Target(2),5);
    Exit;
  B1994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2051); goto B2051 end else begin D.Step(2000); goto B2000 end;
  B2000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(2051); goto B2051 end else begin D.Step(2006); goto B2006 end;
  B2006:
    D.ResultWord(4);
    PC := 2010;
    D.Invoke(D.Target(5),11);
    Exit;
  B2010:
    begin D.Step(2051); goto B2051 end;
  B2012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2016;
    D.Invoke(D.Target(2),5);
    Exit;
  B2016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(2026); goto B2026 end else begin D.Step(2022); goto B2022 end;
  B2022:
    D.ResultWord(2);
    PC := 2026;
    D.Invoke(D.Target(5),12);
    Exit;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2030;
    D.Invoke(D.Target(7),3);
    Exit;
  B2030:
    begin D.Step(2051); goto B2051 end;
  B2032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2036;
    D.Invoke(D.Target(2),7);
    Exit;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2040;
    D.Invoke(D.Target(2),4);
    Exit;
  B2040:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2044;
    D.Invoke(D.Target(7),3);
    Exit;
  B2044:
    begin D.Step(2051); goto B2051 end;
  B2046:
    v1 := D.Argument();
    begin D.Step(2047); goto B2047 end;
  B2047:
    D.ResultWord(4);
    PC := 2051;
    D.Invoke(D.Target(5),11);
    Exit;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2055;
    D.Invoke(D.Target(9),1);
    Exit;
  B2055:
    PC := 2058;
    D.Invoke(D.Target(5),1);
    Exit;
  B2058:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(2072); goto B2072 end else begin D.Step(2066); goto B2066 end;
  B2066:
    D.ResultWord(16);
    PC := 2071;
    D.Invoke(D.Target(5),9);
    Exit;
  B2071:
    D.ReturnFrame();
    Exit;
  B2072:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2073, B2087, B2092, B2093, B2096, B2104, B2111, B2120, B2126, B2130, B2134, B2136, B2140, B2142, B2149, B2153, B2155, B2162, B2167, B2168, B2172, B2178, B2183, B2188;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2073: goto B2073;
      2087: goto B2087;
      2092: goto B2092;
      2093: goto B2093;
      2096: goto B2096;
      2104: goto B2104;
      2111: goto B2111;
      2120: goto B2120;
      2126: goto B2126;
      2130: goto B2130;
      2134: goto B2134;
      2136: goto B2136;
      2140: goto B2140;
      2142: goto B2142;
      2149: goto B2149;
      2153: goto B2153;
      2155: goto B2155;
      2162: goto B2162;
      2167: goto B2167;
      2168: goto B2168;
      2172: goto B2172;
      2178: goto B2178;
      2183: goto B2183;
      2188: goto B2188;
    else D.Trap('invalid continuation') end;
  B2073:
    D.Reserve(2);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(7),6);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2093); goto B2093 end else begin D.Step(2087); goto B2087 end;
  B2087:
    D.ResultWord(44);
    PC := 2092;
    D.Invoke(D.Target(5),9);
    Exit;
  B2092:
    D.ReturnFrame();
    Exit;
  B2093:
    PC := 2096;
    D.Invoke(D.Target(5),1);
    Exit;
  B2096:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 52);
    if v2=0 then begin D.Step(2155); goto B2155 end else begin D.Step(2104); goto B2104 end;
  B2104:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2142); goto B2142 end else begin D.Step(2111); goto B2111 end;
  B2111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(7),8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 2120;
    D.Invoke(D.Target(2),5);
    Exit;
  B2120:
    v1 := D.ExternalWord(D.Target(7),8);
    D.ResultWord(v1);
    PC := 2126;
    D.Invoke(D.Target(2),10);
    Exit;
  B2126:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(2136); goto B2136 end else begin D.Step(2130); goto B2130 end;
  B2130:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2134;
    D.Invoke(D.Target(12),7);
    Exit;
  B2134:
    begin D.Step(2183); goto B2183 end;
  B2136:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2140;
    D.Invoke(D.Target(12),8);
    Exit;
  B2140:
    begin D.Step(2183); goto B2183 end;
  B2142:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2183); goto B2183 end else begin D.Step(2149); goto B2149 end;
  B2149:
    D.ResultWord(0);
    PC := 2153;
    D.Invoke(D.Target(11),40);
    Exit;
  B2153:
    begin D.Step(2183); goto B2183 end;
  B2155:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(2168); goto B2168 end else begin D.Step(2162); goto B2162 end;
  B2162:
    D.ResultWord(56);
    PC := 2167;
    D.Invoke(D.Target(5),9);
    Exit;
  B2167:
    D.ReturnFrame();
    Exit;
  B2168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2172;
    D.Invoke(D.Target(1),8);
    Exit;
  B2172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2183); goto B2183 end else begin D.Step(2178); goto B2178 end;
  B2178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 2183;
    D.Invoke(D.Target(11),40);
    Exit;
  B2183:
    D.ResultWord(202);
    PC := 2188;
    D.Invoke(D.Target(11),9);
    Exit;
  B2188:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2189, B2197, B2205, B2210, B2217, B2226, B2232, B2236, B2240, B2241, B2245, B2246, B2253, B2257;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2189: goto B2189;
      2197: goto B2197;
      2205: goto B2205;
      2210: goto B2210;
      2217: goto B2217;
      2226: goto B2226;
      2232: goto B2232;
      2236: goto B2236;
      2240: goto B2240;
      2241: goto B2241;
      2245: goto B2245;
      2246: goto B2246;
      2253: goto B2253;
      2257: goto B2257;
    else D.Trap('invalid continuation') end;
  B2189:
    D.Reserve(1);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2197;
    D.Invoke(D.Target(5),1);
    Exit;
  B2197:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(2210); goto B2210 end else begin D.Step(2205); goto B2205 end;
  B2205:
    D.ResultWord(16);
    PC := 2210;
    D.Invoke(D.Target(5),9);
    Exit;
  B2210:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2246); goto B2246 end else begin D.Step(2217); goto B2217 end;
  B2217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(7),8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2226;
    D.Invoke(D.Target(2),5);
    Exit;
  B2226:
    v1 := D.ExternalWord(D.Target(7),8);
    D.ResultWord(v1);
    PC := 2232;
    D.Invoke(D.Target(2),10);
    Exit;
  B2232:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(2241); goto B2241 end else begin D.Step(2236); goto B2236 end;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2240;
    D.Invoke(D.Target(12),7);
    Exit;
  B2240:
    D.ReturnFrame();
    Exit;
  B2241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2245;
    D.Invoke(D.Target(12),8);
    Exit;
  B2245:
    D.ReturnFrame();
    Exit;
  B2246:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2257); goto B2257 end else begin D.Step(2253); goto B2253 end;
  B2253:
    D.ResultWord(0);
    PC := 2257;
    D.Invoke(D.Target(11),40);
    Exit;
  B2257:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2258, B2263, B2265, B2272, B2280, B2285, B2286, B2287, B2289, B2291, B2298, B2306, B2311, B2312, B2313, B2315, B2317, B2324, B2332, B2337, B2338, B2339, B2347, B2351, B2354, B2356, B2360, B2362, B2366, B2371, B2376, B2380, B2383, B2385, B2390, B2393, B2397, B2398, B2403, B2406, B2410, B2411, B2416, B2420, B2424, B2429, B2432, B2435, B2439, B2443, B2444, B2449, B2453, B2458, B2463, B2466, B2469, B2473, B2477, B2478, B2482, B2487, B2492, B2495, B2498, B2502, B2506, B2507, B2512, B2516, B2519, B2521, B2524, B2528, B2532, B2533, B2536, B2540, B2544, B2545, B2550, B2554, B2558, B2563, B2566, B2569, B2573, B2577, B2578, B2583, B2587, B2592, B2597, B2600, B2603, B2607;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2258: goto B2258;
      2263: goto B2263;
      2265: goto B2265;
      2272: goto B2272;
      2280: goto B2280;
      2285: goto B2285;
      2286: goto B2286;
      2287: goto B2287;
      2289: goto B2289;
      2291: goto B2291;
      2298: goto B2298;
      2306: goto B2306;
      2311: goto B2311;
      2312: goto B2312;
      2313: goto B2313;
      2315: goto B2315;
      2317: goto B2317;
      2324: goto B2324;
      2332: goto B2332;
      2337: goto B2337;
      2338: goto B2338;
      2339: goto B2339;
      2347: goto B2347;
      2351: goto B2351;
      2354: goto B2354;
      2356: goto B2356;
      2360: goto B2360;
      2362: goto B2362;
      2366: goto B2366;
      2371: goto B2371;
      2376: goto B2376;
      2380: goto B2380;
      2383: goto B2383;
      2385: goto B2385;
      2390: goto B2390;
      2393: goto B2393;
      2397: goto B2397;
      2398: goto B2398;
      2403: goto B2403;
      2406: goto B2406;
      2410: goto B2410;
      2411: goto B2411;
      2416: goto B2416;
      2420: goto B2420;
      2424: goto B2424;
      2429: goto B2429;
      2432: goto B2432;
      2435: goto B2435;
      2439: goto B2439;
      2443: goto B2443;
      2444: goto B2444;
      2449: goto B2449;
      2453: goto B2453;
      2458: goto B2458;
      2463: goto B2463;
      2466: goto B2466;
      2469: goto B2469;
      2473: goto B2473;
      2477: goto B2477;
      2478: goto B2478;
      2482: goto B2482;
      2487: goto B2487;
      2492: goto B2492;
      2495: goto B2495;
      2498: goto B2498;
      2502: goto B2502;
      2506: goto B2506;
      2507: goto B2507;
      2512: goto B2512;
      2516: goto B2516;
      2519: goto B2519;
      2521: goto B2521;
      2524: goto B2524;
      2528: goto B2528;
      2532: goto B2532;
      2533: goto B2533;
      2536: goto B2536;
      2540: goto B2540;
      2544: goto B2544;
      2545: goto B2545;
      2550: goto B2550;
      2554: goto B2554;
      2558: goto B2558;
      2563: goto B2563;
      2566: goto B2566;
      2569: goto B2569;
      2573: goto B2573;
      2577: goto B2577;
      2578: goto B2578;
      2583: goto B2583;
      2587: goto B2587;
      2592: goto B2592;
      2597: goto B2597;
      2600: goto B2600;
      2603: goto B2603;
      2607: goto B2607;
    else D.Trap('invalid continuation') end;
  B2258:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2263;
    D.Enter(22,D.Frame^);
    Exit;
  B2263:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2286); goto B2286 end else begin D.Step(2265); goto B2265 end;
  B2265:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 2272;
    D.Invoke(D.Target(5),1);
    Exit;
  B2272:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(2287); goto B2287 end else begin D.Step(2280); goto B2280 end;
  B2280:
    D.ResultWord(46);
    PC := 2285;
    D.Invoke(D.Target(5),10);
    Exit;
  B2285:
    D.ReturnFrame();
    Exit;
  B2286:
    D.ReturnFrame();
    Exit;
  B2287:
    PC := 2289;
    D.Enter(22,D.Frame^);
    Exit;
  B2289:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2312); goto B2312 end else begin D.Step(2291); goto B2291 end;
  B2291:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 2298;
    D.Invoke(D.Target(5),1);
    Exit;
  B2298:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(2313); goto B2313 end else begin D.Step(2306); goto B2306 end;
  B2306:
    D.ResultWord(46);
    PC := 2311;
    D.Invoke(D.Target(5),10);
    Exit;
  B2311:
    D.ReturnFrame();
    Exit;
  B2312:
    D.ReturnFrame();
    Exit;
  B2313:
    PC := 2315;
    D.Enter(22,D.Frame^);
    Exit;
  B2315:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2317); goto B2317 end;
  B2317:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 2324;
    D.Invoke(D.Target(5),1);
    Exit;
  B2324:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(2339); goto B2339 end else begin D.Step(2332); goto B2332 end;
  B2332:
    D.ResultWord(16);
    PC := 2337;
    D.Invoke(D.Target(5),9);
    Exit;
  B2337:
    D.ReturnFrame();
    Exit;
  B2338:
    D.ReturnFrame();
    Exit;
  B2339:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(12)];
    if v3=0 then begin D.Step(2366); goto B2366 end else begin D.Step(2347); goto B2347 end;
  B2347:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2354); goto B2354 end end else begin D.Step(2351); goto B2351 end;
  B2351:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 1);
    D.ResultWord(v2);
    begin D.Step(2354); goto B2354 end;
  B2354:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2362); goto B2362 end else begin D.Step(2356); goto B2356 end;
  B2356:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2360;
    D.Invoke(D.Target(11),40);
    Exit;
  B2360:
    begin D.Step(2366); goto B2366 end;
  B2362:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2366;
    D.Invoke(D.Target(11),40);
    Exit;
  B2366:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2411); goto B2411 end else begin D.Step(2371); goto B2371 end;
  B2371:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2411); goto B2411 end else begin D.Step(2376); goto B2376 end;
  B2376:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2383); goto B2383 end end else begin D.Step(2380); goto B2380 end;
  B2380:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 1);
    D.ResultWord(v2);
    begin D.Step(2383); goto B2383 end;
  B2383:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2398); goto B2398 end else begin D.Step(2385); goto B2385 end;
  B2385:
    D.ResultWord(177);
    PC := 2390;
    D.Invoke(D.Target(11),9);
    Exit;
  B2390:
    PC := 2393;
    D.Invoke(D.Target(11),6);
    Exit;
  B2393:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2397;
    D.Enter(10,D.Frame^);
    Exit;
  B2397:
    D.ReturnFrame();
    Exit;
  B2398:
    D.ResultWord(177);
    PC := 2403;
    D.Invoke(D.Target(11),9);
    Exit;
  B2403:
    PC := 2406;
    D.Invoke(D.Target(11),6);
    Exit;
  B2406:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2410;
    D.Enter(10,D.Frame^);
    Exit;
  B2410:
    D.ReturnFrame();
    Exit;
  B2411:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2507); goto B2507 end else begin D.Step(2416); goto B2416 end;
  B2416:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2444); goto B2444 end else begin D.Step(2420); goto B2420 end;
  B2420:
    D.ResultWord(0);
    PC := 2424;
    D.Invoke(D.Target(11),40);
    Exit;
  B2424:
    D.ResultWord(161);
    PC := 2429;
    D.Invoke(D.Target(11),9);
    Exit;
  B2429:
    PC := 2432;
    D.Invoke(D.Target(11),6);
    Exit;
  B2432:
    PC := 2435;
    D.Invoke(D.Target(11),6);
    Exit;
  B2435:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2439;
    D.Enter(10,D.Frame^);
    Exit;
  B2439:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2443;
    D.Enter(10,D.Frame^);
    Exit;
  B2443:
    D.ReturnFrame();
    Exit;
  B2444:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2478); goto B2478 end else begin D.Step(2449); goto B2449 end;
  B2449:
    D.ResultWord(0);
    PC := 2453;
    D.Invoke(D.Target(11),40);
    Exit;
  B2453:
    D.ResultWord(156);
    PC := 2458;
    D.Invoke(D.Target(11),9);
    Exit;
  B2458:
    D.ResultWord(161);
    PC := 2463;
    D.Invoke(D.Target(11),9);
    Exit;
  B2463:
    PC := 2466;
    D.Invoke(D.Target(11),6);
    Exit;
  B2466:
    PC := 2469;
    D.Invoke(D.Target(11),6);
    Exit;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2473;
    D.Enter(10,D.Frame^);
    Exit;
  B2473:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2477;
    D.Enter(10,D.Frame^);
    Exit;
  B2477:
    D.ReturnFrame();
    Exit;
  B2478:
    D.ResultWord(0);
    PC := 2482;
    D.Invoke(D.Target(11),40);
    Exit;
  B2482:
    D.ResultWord(156);
    PC := 2487;
    D.Invoke(D.Target(11),9);
    Exit;
  B2487:
    D.ResultWord(161);
    PC := 2492;
    D.Invoke(D.Target(11),9);
    Exit;
  B2492:
    PC := 2495;
    D.Invoke(D.Target(11),6);
    Exit;
  B2495:
    PC := 2498;
    D.Invoke(D.Target(11),6);
    Exit;
  B2498:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2502;
    D.Enter(10,D.Frame^);
    Exit;
  B2502:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2506;
    D.Enter(10,D.Frame^);
    Exit;
  B2506:
    D.ReturnFrame();
    Exit;
  B2507:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2545); goto B2545 end else begin D.Step(2512); goto B2512 end;
  B2512:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2519); goto B2519 end end else begin D.Step(2516); goto B2516 end;
  B2516:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 1);
    D.ResultWord(v2);
    begin D.Step(2519); goto B2519 end;
  B2519:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2533); goto B2533 end else begin D.Step(2521); goto B2521 end;
  B2521:
    PC := 2524;
    D.Invoke(D.Target(11),6);
    Exit;
  B2524:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2528;
    D.Enter(10,D.Frame^);
    Exit;
  B2528:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2532;
    D.Enter(10,D.Frame^);
    Exit;
  B2532:
    D.ReturnFrame();
    Exit;
  B2533:
    PC := 2536;
    D.Invoke(D.Target(11),6);
    Exit;
  B2536:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2540;
    D.Enter(10,D.Frame^);
    Exit;
  B2540:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2544;
    D.Enter(10,D.Frame^);
    Exit;
  B2544:
    D.ReturnFrame();
    Exit;
  B2545:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin PC := 2641; Exit end else begin D.Step(2550); goto B2550 end;
  B2550:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2554); goto B2554 end;
  B2554:
    D.ResultWord(0);
    PC := 2558;
    D.Invoke(D.Target(11),40);
    Exit;
  B2558:
    D.ResultWord(163);
    PC := 2563;
    D.Invoke(D.Target(11),9);
    Exit;
  B2563:
    PC := 2566;
    D.Invoke(D.Target(11),6);
    Exit;
  B2566:
    PC := 2569;
    D.Invoke(D.Target(11),6);
    Exit;
  B2569:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2573;
    D.Enter(10,D.Frame^);
    Exit;
  B2573:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2577;
    D.Enter(10,D.Frame^);
    Exit;
  B2577:
    D.ReturnFrame();
    Exit;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin PC := 2612; Exit end else begin D.Step(2583); goto B2583 end;
  B2583:
    D.ResultWord(0);
    PC := 2587;
    D.Invoke(D.Target(11),40);
    Exit;
  B2587:
    D.ResultWord(156);
    PC := 2592;
    D.Invoke(D.Target(11),9);
    Exit;
  B2592:
    D.ResultWord(163);
    PC := 2597;
    D.Invoke(D.Target(11),9);
    Exit;
  B2597:
    PC := 2600;
    D.Invoke(D.Target(11),6);
    Exit;
  B2600:
    PC := 2603;
    D.Invoke(D.Target(11),6);
    Exit;
  B2603:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2607;
    D.Enter(10,D.Frame^);
    Exit;
  B2607:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2611;
    D.Enter(10,D.Frame^);
    Exit;
  end;
  procedure Routine27_1;
  label B2611, B2612, B2616, B2621, B2626, B2629, B2632, B2636, B2640, B2641, B2645, B2651, B2656, B2659, B2663, B2667, B2671, B2675, B2680, B2683, B2686, B2690, B2694, B2699, B2700, B2705, B2711, B2716, B2719, B2723, B2727, B2731, B2735, B2740, B2745, B2748, B2751, B2755, B2759, B2764, B2765, B2771, B2776, B2779, B2783, B2787, B2791, B2795, B2800, B2805, B2808, B2811, B2815, B2819, B2824;
  var v1, v2: LongInt;
  begin
    case PC of
      2611: goto B2611;
      2612: goto B2612;
      2616: goto B2616;
      2621: goto B2621;
      2626: goto B2626;
      2629: goto B2629;
      2632: goto B2632;
      2636: goto B2636;
      2640: goto B2640;
      2641: goto B2641;
      2645: goto B2645;
      2651: goto B2651;
      2656: goto B2656;
      2659: goto B2659;
      2663: goto B2663;
      2667: goto B2667;
      2671: goto B2671;
      2675: goto B2675;
      2680: goto B2680;
      2683: goto B2683;
      2686: goto B2686;
      2690: goto B2690;
      2694: goto B2694;
      2699: goto B2699;
      2700: goto B2700;
      2705: goto B2705;
      2711: goto B2711;
      2716: goto B2716;
      2719: goto B2719;
      2723: goto B2723;
      2727: goto B2727;
      2731: goto B2731;
      2735: goto B2735;
      2740: goto B2740;
      2745: goto B2745;
      2748: goto B2748;
      2751: goto B2751;
      2755: goto B2755;
      2759: goto B2759;
      2764: goto B2764;
      2765: goto B2765;
      2771: goto B2771;
      2776: goto B2776;
      2779: goto B2779;
      2783: goto B2783;
      2787: goto B2787;
      2791: goto B2791;
      2795: goto B2795;
      2800: goto B2800;
      2805: goto B2805;
      2808: goto B2808;
      2811: goto B2811;
      2815: goto B2815;
      2819: goto B2819;
      2824: goto B2824;
    else D.Trap('invalid continuation') end;
  B2611:
    D.ReturnFrame();
    Exit;
  B2612:
    D.ResultWord(0);
    PC := 2616;
    D.Invoke(D.Target(11),40);
    Exit;
  B2616:
    D.ResultWord(156);
    PC := 2621;
    D.Invoke(D.Target(11),9);
    Exit;
  B2621:
    D.ResultWord(163);
    PC := 2626;
    D.Invoke(D.Target(11),9);
    Exit;
  B2626:
    PC := 2629;
    D.Invoke(D.Target(11),6);
    Exit;
  B2629:
    PC := 2632;
    D.Invoke(D.Target(11),6);
    Exit;
  B2632:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2636;
    D.Enter(10,D.Frame^);
    Exit;
  B2636:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2640;
    D.Enter(10,D.Frame^);
    Exit;
  B2640:
    D.ReturnFrame();
    Exit;
  B2641:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2700); goto B2700 end else begin D.Step(2645); goto B2645 end;
  B2645:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2651;
    D.Invoke(D.Target(10),2);
    Exit;
  B2651:
    D.ResultWord(181);
    PC := 2656;
    D.Invoke(D.Target(11),9);
    Exit;
  B2656:
    PC := 2659;
    D.Invoke(D.Target(11),5);
    Exit;
  B2659:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2663;
    D.Invoke(D.Target(11),32);
    Exit;
  B2663:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2667;
    D.Enter(10,D.Frame^);
    Exit;
  B2667:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2671;
    D.Invoke(D.Target(11),33);
    Exit;
  B2671:
    D.ResultWord(0);
    PC := 2675;
    D.Invoke(D.Target(11),40);
    Exit;
  B2675:
    D.ResultWord(160);
    PC := 2680;
    D.Invoke(D.Target(11),9);
    Exit;
  B2680:
    PC := 2683;
    D.Invoke(D.Target(11),6);
    Exit;
  B2683:
    PC := 2686;
    D.Invoke(D.Target(11),6);
    Exit;
  B2686:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2690;
    D.Enter(10,D.Frame^);
    Exit;
  B2690:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2694;
    D.Enter(10,D.Frame^);
    Exit;
  B2694:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2699;
    D.Invoke(D.Target(10),3);
    Exit;
  B2699:
    D.ReturnFrame();
    Exit;
  B2700:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2765); goto B2765 end else begin D.Step(2705); goto B2705 end;
  B2705:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2711;
    D.Invoke(D.Target(10),2);
    Exit;
  B2711:
    D.ResultWord(181);
    PC := 2716;
    D.Invoke(D.Target(11),9);
    Exit;
  B2716:
    PC := 2719;
    D.Invoke(D.Target(11),5);
    Exit;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2723;
    D.Invoke(D.Target(11),32);
    Exit;
  B2723:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2727;
    D.Enter(10,D.Frame^);
    Exit;
  B2727:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2731;
    D.Invoke(D.Target(11),33);
    Exit;
  B2731:
    D.ResultWord(0);
    PC := 2735;
    D.Invoke(D.Target(11),40);
    Exit;
  B2735:
    D.ResultWord(156);
    PC := 2740;
    D.Invoke(D.Target(11),9);
    Exit;
  B2740:
    D.ResultWord(160);
    PC := 2745;
    D.Invoke(D.Target(11),9);
    Exit;
  B2745:
    PC := 2748;
    D.Invoke(D.Target(11),6);
    Exit;
  B2748:
    PC := 2751;
    D.Invoke(D.Target(11),6);
    Exit;
  B2751:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2755;
    D.Enter(10,D.Frame^);
    Exit;
  B2755:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2759;
    D.Enter(10,D.Frame^);
    Exit;
  B2759:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2764;
    D.Invoke(D.Target(10),3);
    Exit;
  B2764:
    D.ReturnFrame();
    Exit;
  B2765:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2771;
    D.Invoke(D.Target(10),2);
    Exit;
  B2771:
    D.ResultWord(181);
    PC := 2776;
    D.Invoke(D.Target(11),9);
    Exit;
  B2776:
    PC := 2779;
    D.Invoke(D.Target(11),5);
    Exit;
  B2779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2783;
    D.Invoke(D.Target(11),32);
    Exit;
  B2783:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2787;
    D.Enter(10,D.Frame^);
    Exit;
  B2787:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2791;
    D.Invoke(D.Target(11),33);
    Exit;
  B2791:
    D.ResultWord(0);
    PC := 2795;
    D.Invoke(D.Target(11),40);
    Exit;
  B2795:
    D.ResultWord(156);
    PC := 2800;
    D.Invoke(D.Target(11),9);
    Exit;
  B2800:
    D.ResultWord(160);
    PC := 2805;
    D.Invoke(D.Target(11),9);
    Exit;
  B2805:
    PC := 2808;
    D.Invoke(D.Target(11),6);
    Exit;
  B2808:
    PC := 2811;
    D.Invoke(D.Target(11),6);
    Exit;
  B2811:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2815;
    D.Enter(10,D.Frame^);
    Exit;
  B2815:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2819;
    D.Enter(10,D.Frame^);
    Exit;
  B2819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2824;
    D.Invoke(D.Target(10),3);
    Exit;
  B2824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2825, B2830, B2834, B2835, B2842, B2845, B2847, B2849, B2852, B2856, B2862, B2867, B2869, B2875, B2880, B2881, B2886, B2887, B2890, B2898, B2903;
  var v1, v2: LongInt;
  begin
    case PC of
      2825: goto B2825;
      2830: goto B2830;
      2834: goto B2834;
      2835: goto B2835;
      2842: goto B2842;
      2845: goto B2845;
      2847: goto B2847;
      2849: goto B2849;
      2852: goto B2852;
      2856: goto B2856;
      2862: goto B2862;
      2867: goto B2867;
      2869: goto B2869;
      2875: goto B2875;
      2880: goto B2880;
      2881: goto B2881;
      2886: goto B2886;
      2887: goto B2887;
      2890: goto B2890;
      2898: goto B2898;
      2903: goto B2903;
    else D.Trap('invalid continuation') end;
  B2825:
    D.Reserve(1);
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(2834); goto B2834 end else begin D.Step(2830); goto B2830 end;
  B2830:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2834;
    D.Invoke(D.Target(11),40);
    Exit;
  B2834:
    PC := 2835;
    D.Enter(4,D.Frame^);
    Exit;
  B2835:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 2842;
    D.Invoke(D.Target(11),12);
    Exit;
  B2842:
    PC := 2845;
    D.Invoke(D.Target(11),6);
    Exit;
  B2845:
    PC := 2847;
    D.Enter(26,D.Frame^);
    Exit;
  B2847:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2869); goto B2869 end else begin D.Step(2849); goto B2849 end;
  B2849:
    PC := 2852;
    D.Invoke(D.Target(11),43);
    Exit;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2856;
    D.Invoke(D.Target(13),34);
    Exit;
  B2856:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(2887); goto B2887 end else begin D.Step(2862); goto B2862 end;
  B2862:
    D.ResultWord(18);
    PC := 2867;
    D.Invoke(D.Target(5),9);
    Exit;
  B2867:
    begin D.Step(2887); goto B2887 end;
  B2869:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 72);
    if v2=0 then begin D.Step(2881); goto B2881 end else begin D.Step(2875); goto B2875 end;
  B2875:
    D.ResultWord(41);
    PC := 2880;
    D.Invoke(D.Target(5),9);
    Exit;
  B2880:
    D.ReturnFrame();
    Exit;
  B2881:
    D.ResultWord(18);
    PC := 2886;
    D.Invoke(D.Target(5),9);
    Exit;
  B2886:
    D.ReturnFrame();
    Exit;
  B2887:
    PC := 2890;
    D.Invoke(D.Target(5),1);
    Exit;
  B2890:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(2903); goto B2903 end else begin D.Step(2898); goto B2898 end;
  B2898:
    D.ResultWord(16);
    PC := 2903;
    D.Invoke(D.Target(5),9);
    Exit;
  B2903:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2904, B2913, B2916, B2924, B2929, B2930, B2933, B2937, B2958, B2963, B2964, B2969, B2972, B2973, B2978, B2982, B2985, B2989, B2992, B2996, B3004, B3007, B3009, B3010, B3013, B3017, B3024, B3026, B3033, B3036, B3039, B3042, B3043, B3051, B3059, B3067, B3068, B3070, B3078, B3079, B3088, B3091, B3095, B3098, B3106, B3111, B3115, B3119, B3122, B3126, B3132, B3136, B3142, B3147, B3150, B3158, B3163, B3167, B3171, B3174, B3178, B3186, B3191, B3195, B3198, B3206, B3211, B3212, B3219, B3222, B3225, B3228, B3229, B3237, B3245, B3253, B3254, B3256, B3258, B3266, B3272, B3275, B3279, B3280, B3283, B3291, B3296, B3299, B3300, B3308, B3316, B3324, B3325, B3327, B3329, B3337;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2904: goto B2904;
      2913: goto B2913;
      2916: goto B2916;
      2924: goto B2924;
      2929: goto B2929;
      2930: goto B2930;
      2933: goto B2933;
      2937: goto B2937;
      2958: goto B2958;
      2963: goto B2963;
      2964: goto B2964;
      2969: goto B2969;
      2972: goto B2972;
      2973: goto B2973;
      2978: goto B2978;
      2982: goto B2982;
      2985: goto B2985;
      2989: goto B2989;
      2992: goto B2992;
      2996: goto B2996;
      3004: goto B3004;
      3007: goto B3007;
      3009: goto B3009;
      3010: goto B3010;
      3013: goto B3013;
      3017: goto B3017;
      3024: goto B3024;
      3026: goto B3026;
      3033: goto B3033;
      3036: goto B3036;
      3039: goto B3039;
      3042: goto B3042;
      3043: goto B3043;
      3051: goto B3051;
      3059: goto B3059;
      3067: goto B3067;
      3068: goto B3068;
      3070: goto B3070;
      3078: goto B3078;
      3079: goto B3079;
      3088: goto B3088;
      3091: goto B3091;
      3095: goto B3095;
      3098: goto B3098;
      3106: goto B3106;
      3111: goto B3111;
      3115: goto B3115;
      3119: goto B3119;
      3122: goto B3122;
      3126: goto B3126;
      3132: goto B3132;
      3136: goto B3136;
      3142: goto B3142;
      3147: goto B3147;
      3150: goto B3150;
      3158: goto B3158;
      3163: goto B3163;
      3167: goto B3167;
      3171: goto B3171;
      3174: goto B3174;
      3178: goto B3178;
      3186: goto B3186;
      3191: goto B3191;
      3195: goto B3195;
      3198: goto B3198;
      3206: goto B3206;
      3211: goto B3211;
      3212: goto B3212;
      3219: goto B3219;
      3222: goto B3222;
      3225: goto B3225;
      3228: goto B3228;
      3229: goto B3229;
      3237: goto B3237;
      3245: goto B3245;
      3253: goto B3253;
      3254: goto B3254;
      3256: goto B3256;
      3258: goto B3258;
      3266: goto B3266;
      3272: goto B3272;
      3275: goto B3275;
      3279: goto B3279;
      3280: goto B3280;
      3283: goto B3283;
      3291: goto B3291;
      3296: goto B3296;
      3299: goto B3299;
      3300: goto B3300;
      3308: goto B3308;
      3316: goto B3316;
      3324: goto B3324;
      3325: goto B3325;
      3327: goto B3327;
      3329: goto B3329;
      3337: goto B3337;
    else D.Trap('invalid continuation') end;
  B2904:
    D.Reserve(5);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(1);
    PC := 2913;
    D.Invoke(D.Target(5),7);
    Exit;
  B2913:
    PC := 2916;
    D.Invoke(D.Target(5),1);
    Exit;
  B2916:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(2930); goto B2930 end else begin D.Step(2924); goto B2924 end;
  B2924:
    D.ResultWord(50);
    PC := 2929;
    D.Invoke(D.Target(5),10);
    Exit;
  B2929:
    D.ReturnFrame();
    Exit;
  B2930:
    PC := 2933;
    D.Invoke(D.Target(5),1);
    Exit;
  B2933:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2937;
    D.Invoke(D.Target(1),2);
    Exit;
  B2937:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    D.Words[D.Global(12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Global(11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v7<0) or (v7>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.ExternalWord(D.Target(5),8);
    v9 := Ord(v8 <> 51);
    if v9=0 then begin D.Step(2964); goto B2964 end else begin D.Step(2958); goto B2958 end;
  B2958:
    D.ResultWord(51);
    PC := 2963;
    D.Invoke(D.Target(5),10);
    Exit;
  B2963:
    D.ReturnFrame();
    Exit;
  B2964:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(2973); goto B2973 end else begin D.Step(2969); goto B2969 end;
  B2969:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2972;
    D.Enter(27,D.Frame^);
    Exit;
  B2972:
    D.ReturnFrame();
    Exit;
  B2973:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(2982); goto B2982 end else begin D.Step(2978); goto B2978 end;
  B2978:
    D.ResultWord(7);
    PC := 2982;
    D.Invoke(D.Target(5),9);
    Exit;
  B2982:
    PC := 2985;
    D.Invoke(D.Target(5),3);
    Exit;
  B2985:
    D.ResultWord(0);
    PC := 2989;
    D.Invoke(D.Target(5),7);
    Exit;
  B2989:
    PC := 2992;
    D.Invoke(D.Target(5),1);
    Exit;
  B2992:
    D.ResultWord(1);
    PC := 2996;
    D.Invoke(D.Target(5),7);
    Exit;
  B2996:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(3010); goto B3010 end else begin D.Step(3004); goto B3004 end;
  B3004:
    PC := 3007;
    D.Invoke(D.Target(5),5);
    Exit;
  B3007:
    PC := 3009;
    D.Enter(28,D.Frame^);
    Exit;
  B3009:
    D.ReturnFrame();
    Exit;
  B3010:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(3017); goto B3017 end else begin D.Step(3013); goto B3013 end;
  B3013:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 3017;
    D.Invoke(D.Target(11),40);
    Exit;
  B3017:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(4);
    Inc(D.Words[D.Check(v2)],1);
    PC := 3024;
    D.Enter(4,D.Frame^);
    Exit;
  B3024:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 3026;
    D.Enter(4,D.Frame^);
    Exit;
  B3026:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3033;
    D.Invoke(D.Target(11),12);
    Exit;
  B3033:
    PC := 3036;
    D.Invoke(D.Target(11),43);
    Exit;
  B3036:
    PC := 3039;
    D.Invoke(D.Target(11),6);
    Exit;
  B3039:
    PC := 3042;
    D.Invoke(D.Target(5),2);
    Exit;
  B3042:
    PC := 3043;
    D.Enter(1,D.Frame^);
    Exit;
  B3043:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 37);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3068); goto B3068 end end else begin D.Step(3051); goto B3051 end;
  B3051:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 38);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3068); goto B3068 end end else begin D.Step(3059); goto B3059 end;
  B3059:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 39);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3068); goto B3068 end end else begin D.Step(3067); goto B3067 end;
  B3067:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    begin D.Step(3068); goto B3068 end;
  B3068:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3039); goto B3039 end else begin D.Step(3070); goto B3070 end;
  B3070:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 38);
    if v2=0 then begin D.Step(3258); goto B3258 end else begin D.Step(3078); goto B3078 end;
  B3078:
    PC := 3079;
    D.Enter(14,D.Frame^);
    Exit;
  B3079:
    v1 := D.Global(3);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3088;
    D.Invoke(D.Target(11),12);
    Exit;
  B3088:
    PC := 3091;
    D.Invoke(D.Target(11),43);
    Exit;
  B3091:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3095;
    D.Invoke(D.Target(13),34);
    Exit;
  B3095:
    PC := 3098;
    D.Invoke(D.Target(5),1);
    Exit;
  B3098:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(3115); goto B3115 end else begin D.Step(3106); goto B3106 end;
  B3106:
    D.ResultWord(50);
    PC := 3111;
    D.Invoke(D.Target(5),10);
    Exit;
  B3111:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B3115:
    D.ResultWord(1);
    PC := 3119;
    D.Invoke(D.Target(5),7);
    Exit;
  B3119:
    PC := 3122;
    D.Invoke(D.Target(5),1);
    Exit;
  B3122:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3126;
    D.Invoke(D.Target(1),1);
    Exit;
  B3126:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(3136); goto B3136 end else begin D.Step(3132); goto B3132 end;
  B3132:
    D.ResultWord(7);
    PC := 3136;
    D.Invoke(D.Target(5),9);
    Exit;
  B3136:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3147); goto B3147 end else begin D.Step(3142); goto B3142 end;
  B3142:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 3147;
    D.Invoke(D.Target(11),40);
    Exit;
  B3147:
    PC := 3150;
    D.Invoke(D.Target(11),6);
    Exit;
  B3150:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(3167); goto B3167 end else begin D.Step(3158); goto B3158 end;
  B3158:
    D.ResultWord(51);
    PC := 3163;
    D.Invoke(D.Target(5),10);
    Exit;
  B3163:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B3167:
    D.ResultWord(0);
    PC := 3171;
    D.Invoke(D.Target(5),7);
    Exit;
  B3171:
    PC := 3174;
    D.Invoke(D.Target(5),1);
    Exit;
  B3174:
    D.ResultWord(1);
    PC := 3178;
    D.Invoke(D.Target(5),7);
    Exit;
  B3178:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(3195); goto B3195 end else begin D.Step(3186); goto B3186 end;
  B3186:
    D.ResultWord(36);
    PC := 3191;
    D.Invoke(D.Target(5),10);
    Exit;
  B3191:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B3195:
    PC := 3198;
    D.Invoke(D.Target(5),1);
    Exit;
  B3198:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(3211); goto B3211 end else begin D.Step(3206); goto B3206 end;
  B3206:
    D.ResultWord(16);
    PC := 3211;
    D.Invoke(D.Target(5),9);
    Exit;
  B3211:
    PC := 3212;
    D.Enter(4,D.Frame^);
    Exit;
  B3212:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3219;
    D.Invoke(D.Target(11),12);
    Exit;
  B3219:
    PC := 3222;
    D.Invoke(D.Target(11),43);
    Exit;
  B3222:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3225); goto B3225 end;
  B3225:
    PC := 3228;
    D.Invoke(D.Target(5),2);
    Exit;
  B3228:
    PC := 3229;
    D.Enter(1,D.Frame^);
    Exit;
  B3229:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 37);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3254); goto B3254 end end else begin D.Step(3237); goto B3237 end;
  B3237:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 38);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3254); goto B3254 end end else begin D.Step(3245); goto B3245 end;
  B3245:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 39);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3254); goto B3254 end end else begin D.Step(3253); goto B3253 end;
  B3253:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    begin D.Step(3254); goto B3254 end;
  B3254:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3225); goto B3225 end else begin D.Step(3256); goto B3256 end;
  B3256:
    begin D.Step(3070); goto B3070 end;
  B3258:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 37);
    if v2=0 then begin D.Step(3329); goto B3329 end else begin D.Step(3266); goto B3266 end;
  B3266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3272;
    D.Invoke(D.Target(11),12);
    Exit;
  B3272:
    PC := 3275;
    D.Invoke(D.Target(11),43);
    Exit;
  B3275:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3279;
    D.Invoke(D.Target(13),34);
    Exit;
  B3279:
    PC := 3280;
    D.Enter(14,D.Frame^);
    Exit;
  B3280:
    PC := 3283;
    D.Invoke(D.Target(5),1);
    Exit;
  B3283:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(3296); goto B3296 end else begin D.Step(3291); goto B3291 end;
  B3291:
    D.ResultWord(16);
    PC := 3296;
    D.Invoke(D.Target(5),9);
    Exit;
  B3296:
    PC := 3299;
    D.Invoke(D.Target(5),2);
    Exit;
  B3299:
    PC := 3300;
    D.Enter(1,D.Frame^);
    Exit;
  B3300:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 39);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3325); goto B3325 end end else begin D.Step(3308); goto B3308 end;
  B3308:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 37);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3325); goto B3325 end end else begin D.Step(3316); goto B3316 end;
  B3316:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 38);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3325); goto B3325 end end else begin D.Step(3324); goto B3324 end;
  B3324:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    begin D.Step(3325); goto B3325 end;
  B3325:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3296); goto B3296 end else begin D.Step(3327); goto B3327 end;
  B3327:
    begin PC := 3384; Exit end;
  B3329:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 39);
    if v2=0 then begin PC := 3349; Exit end else begin D.Step(3337); goto B3337 end;
  B3337:
    D.ResultWord(39);
    PC := 3342;
    D.Invoke(D.Target(5),10);
    Exit;
  end;
  procedure Routine29_1;
  label B3342, B3349, B3350, B3356, B3364, B3369, B3375, B3379, B3383, B3384, B3392, B3397, B3404, B3405, B3411, B3419, B3424, B3430, B3434;
  var v1, v2: LongInt;
  begin
    case PC of
      3342: goto B3342;
      3349: goto B3349;
      3350: goto B3350;
      3356: goto B3356;
      3364: goto B3364;
      3369: goto B3369;
      3375: goto B3375;
      3379: goto B3379;
      3383: goto B3383;
      3384: goto B3384;
      3392: goto B3392;
      3397: goto B3397;
      3404: goto B3404;
      3405: goto B3405;
      3411: goto B3411;
      3419: goto B3419;
      3424: goto B3424;
      3430: goto B3430;
      3434: goto B3434;
    else D.Trap('invalid continuation') end;
  B3342:
    v1 := D.Global(3);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(4);
    Dec(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B3349:
    PC := 3350;
    D.Enter(14,D.Frame^);
    Exit;
  B3350:
    v1 := D.Global(3);
    Dec(D.Words[D.Check(v1)],1);
    PC := 3356;
    D.Invoke(D.Target(5),1);
    Exit;
  B3356:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(3369); goto B3369 end else begin D.Step(3364); goto B3364 end;
  B3364:
    D.ResultWord(16);
    PC := 3369;
    D.Invoke(D.Target(5),9);
    Exit;
  B3369:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    PC := 3375;
    D.Invoke(D.Target(11),43);
    Exit;
  B3375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3379;
    D.Invoke(D.Target(13),34);
    Exit;
  B3379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3383;
    D.Invoke(D.Target(13),34);
    Exit;
  B3383:
    D.ReturnFrame();
    Exit;
  B3384:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 39);
    if v2=0 then begin D.Step(3404); goto B3404 end else begin D.Step(3392); goto B3392 end;
  B3392:
    D.ResultWord(39);
    PC := 3397;
    D.Invoke(D.Target(5),10);
    Exit;
  B3397:
    v1 := D.Global(3);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(4);
    Dec(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B3404:
    PC := 3405;
    D.Enter(14,D.Frame^);
    Exit;
  B3405:
    v1 := D.Global(3);
    Dec(D.Words[D.Check(v1)],1);
    PC := 3411;
    D.Invoke(D.Target(5),1);
    Exit;
  B3411:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(3424); goto B3424 end else begin D.Step(3419); goto B3419 end;
  B3419:
    D.ResultWord(16);
    PC := 3424;
    D.Invoke(D.Target(5),9);
    Exit;
  B3424:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    PC := 3430;
    D.Invoke(D.Target(11),43);
    Exit;
  B3430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3434;
    D.Invoke(D.Target(13),34);
    Exit;
  B3434:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3435, B3451, B3453, B3459, B3460, B3463, B3471, B3476, B3477, B3492, B3496, B3501, B3506, B3511, B3513, B3518, B3522, B3527, B3532, B3534, B3539, B3543, B3548, B3550, B3554, B3559, B3577, B3582, B3583, B3586, B3594, B3599, B3600, B3605, B3608, B3613, B3624, B3626, B3627, B3633, B3639, B3647, B3651, B3656, B3659, B3664, B3666, B3671, B3679, B3684, B3685, B3688, B3693, B3704, B3706, B3707, B3710, B3718, B3721, B3727, B3731, B3736, B3741, B3744, B3746, B3751, B3754, B3760, B3764, B3769, B3774, B3777, B3779, B3784, B3788, B3790, B3795, B3799, B3804, B3806, B3811, B3814, B3822, B3825, B3830, B3841, B3843, B3844, B3847, B3853, B3859, B3864, B3867, B3872, B3874, B3883;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3435: goto B3435;
      3451: goto B3451;
      3453: goto B3453;
      3459: goto B3459;
      3460: goto B3460;
      3463: goto B3463;
      3471: goto B3471;
      3476: goto B3476;
      3477: goto B3477;
      3492: goto B3492;
      3496: goto B3496;
      3501: goto B3501;
      3506: goto B3506;
      3511: goto B3511;
      3513: goto B3513;
      3518: goto B3518;
      3522: goto B3522;
      3527: goto B3527;
      3532: goto B3532;
      3534: goto B3534;
      3539: goto B3539;
      3543: goto B3543;
      3548: goto B3548;
      3550: goto B3550;
      3554: goto B3554;
      3559: goto B3559;
      3577: goto B3577;
      3582: goto B3582;
      3583: goto B3583;
      3586: goto B3586;
      3594: goto B3594;
      3599: goto B3599;
      3600: goto B3600;
      3605: goto B3605;
      3608: goto B3608;
      3613: goto B3613;
      3624: goto B3624;
      3626: goto B3626;
      3627: goto B3627;
      3633: goto B3633;
      3639: goto B3639;
      3647: goto B3647;
      3651: goto B3651;
      3656: goto B3656;
      3659: goto B3659;
      3664: goto B3664;
      3666: goto B3666;
      3671: goto B3671;
      3679: goto B3679;
      3684: goto B3684;
      3685: goto B3685;
      3688: goto B3688;
      3693: goto B3693;
      3704: goto B3704;
      3706: goto B3706;
      3707: goto B3707;
      3710: goto B3710;
      3718: goto B3718;
      3721: goto B3721;
      3727: goto B3727;
      3731: goto B3731;
      3736: goto B3736;
      3741: goto B3741;
      3744: goto B3744;
      3746: goto B3746;
      3751: goto B3751;
      3754: goto B3754;
      3760: goto B3760;
      3764: goto B3764;
      3769: goto B3769;
      3774: goto B3774;
      3777: goto B3777;
      3779: goto B3779;
      3784: goto B3784;
      3788: goto B3788;
      3790: goto B3790;
      3795: goto B3795;
      3799: goto B3799;
      3804: goto B3804;
      3806: goto B3806;
      3811: goto B3811;
      3814: goto B3814;
      3822: goto B3822;
      3825: goto B3825;
      3830: goto B3830;
      3841: goto B3841;
      3843: goto B3843;
      3844: goto B3844;
      3847: goto B3847;
      3853: goto B3853;
      3859: goto B3859;
      3864: goto B3864;
      3867: goto B3867;
      3872: goto B3872;
      3874: goto B3874;
      3883: goto B3883;
    else D.Trap('invalid continuation') end;
  B3435:
    D.Reserve(18);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+21)] := v3;
    PC := 3451;
    D.Enter(22,D.Frame^);
    Exit;
  B3451:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3459); goto B3459 end else begin D.Step(3453); goto B3453 end;
  B3453:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3460); goto B3460 end;
  B3459:
    D.ReturnFrame();
    Exit;
  B3460:
    PC := 3463;
    D.Invoke(D.Target(5),1);
    Exit;
  B3463:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(3477); goto B3477 end else begin D.Step(3471); goto B3471 end;
  B3471:
    D.ResultWord(25);
    PC := 3476;
    D.Invoke(D.Target(5),9);
    Exit;
  B3476:
    D.ReturnFrame();
    Exit;
  B3477:
    v1 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v4);
    PC := 3492;
    D.Invoke(D.Target(2),3);
    Exit;
  B3492:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(3513); goto B3513 end else begin D.Step(3496); goto B3496 end;
  B3496:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 3501;
    D.Invoke(D.Target(2),7);
    Exit;
  B3501:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 3506;
    D.Invoke(D.Target(2),4);
    Exit;
  B3506:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 3511;
    D.Invoke(D.Target(7),2);
    Exit;
  B3511:
    begin D.Step(3554); goto B3554 end;
  B3513:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3518;
    D.Invoke(D.Target(2),3);
    Exit;
  B3518:
    v1 := D.Argument();
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(3534); goto B3534 end else begin D.Step(3522); goto B3522 end;
  B3522:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 3527;
    D.Invoke(D.Target(2),5);
    Exit;
  B3527:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 3532;
    D.Invoke(D.Target(7),2);
    Exit;
  B3532:
    begin D.Step(3554); goto B3554 end;
  B3534:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3539;
    D.Invoke(D.Target(2),3);
    Exit;
  B3539:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3550); goto B3550 end else begin D.Step(3543); goto B3543 end;
  B3543:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 3548;
    D.Invoke(D.Target(2),5);
    Exit;
  B3548:
    begin D.Step(3554); goto B3554 end;
  B3550:
    D.ResultWord(14);
    PC := 3554;
    D.Invoke(D.Target(5),9);
    Exit;
  B3554:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3559;
    D.Invoke(D.Target(2),10);
    Exit;
  B3559:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(Int64(v2)+1)] := 3;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>7) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 >= 2);
    if v6=0 then begin D.Step(3583); goto B3583 end else begin D.Step(3577); goto B3577 end;
  B3577:
    D.ResultWord(49);
    PC := 3582;
    D.Invoke(D.Target(5),9);
    Exit;
  B3582:
    D.ReturnFrame();
    Exit;
  B3583:
    PC := 3586;
    D.Invoke(D.Target(5),1);
    Exit;
  B3586:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 48);
    if v2=0 then begin D.Step(3600); goto B3600 end else begin D.Step(3594); goto B3594 end;
  B3594:
    D.ResultWord(48);
    PC := 3599;
    D.Invoke(D.Target(5),10);
    Exit;
  B3599:
    D.ReturnFrame();
    Exit;
  B3600:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 3605;
    D.Invoke(D.Target(12),10);
    Exit;
  B3605:
    PC := 3608;
    D.Invoke(D.Target(5),1);
    Exit;
  B3608:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    PC := 3613;
    D.Invoke(D.Target(1),5);
    Exit;
  B3613:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3624;
    D.Enter(2,D.Frame^);
    Exit;
  B3624:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3627); goto B3627 end else begin D.Step(3626); goto B3626 end;
  B3626:
    D.ReturnFrame();
    Exit;
  B3627:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3633;
    D.Invoke(D.Target(10),2);
    Exit;
  B3633:
    D.Words[D.Check(D.Frame^+18)] := 0;
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(3651); goto B3651 end else begin D.Step(3639); goto B3639 end;
  B3639:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.ResultWord(v2);
    PC := 3647;
    D.Invoke(D.Target(11),40);
    Exit;
  B3647:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(3666); goto B3666 end;
  B3651:
    D.ResultWord(181);
    PC := 3656;
    D.Invoke(D.Target(11),9);
    Exit;
  B3656:
    PC := 3659;
    D.Invoke(D.Target(11),5);
    Exit;
  B3659:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3664;
    D.Invoke(D.Target(11),32);
    Exit;
  B3664:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(3666); goto B3666 end;
  B3666:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 3671;
    D.Invoke(D.Target(12),9);
    Exit;
  B3671:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(3685); goto B3685 end else begin D.Step(3679); goto B3679 end;
  B3679:
    D.ResultWord(46);
    PC := 3684;
    D.Invoke(D.Target(5),10);
    Exit;
  B3684:
    D.ReturnFrame();
    Exit;
  B3685:
    PC := 3688;
    D.Invoke(D.Target(5),1);
    Exit;
  B3688:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    PC := 3693;
    D.Invoke(D.Target(1),5);
    Exit;
  B3693:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3704;
    D.Enter(2,D.Frame^);
    Exit;
  B3704:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3707); goto B3707 end else begin D.Step(3706); goto B3706 end;
  B3706:
    D.ReturnFrame();
    Exit;
  B3707:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(3779); goto B3779 end else begin D.Step(3710); goto B3710 end;
  B3710:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3746); goto B3746 end else begin D.Step(3718); goto B3718 end;
  B3718:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(3727); goto B3727 end else begin D.Step(3721); goto B3721 end;
  B3721:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(3814); goto B3814 end;
  B3727:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 3731;
    D.Invoke(D.Target(11),40);
    Exit;
  B3731:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3736;
    D.Invoke(D.Target(11),33);
    Exit;
  B3736:
    D.ResultWord(137);
    PC := 3741;
    D.Invoke(D.Target(11),9);
    Exit;
  B3741:
    PC := 3744;
    D.Invoke(D.Target(11),6);
    Exit;
  B3744:
    begin D.Step(3814); goto B3814 end;
  B3746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3814); goto B3814 end else begin D.Step(3751); goto B3751 end;
  B3751:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(3760); goto B3760 end else begin D.Step(3754); goto B3754 end;
  B3754:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(3814); goto B3814 end;
  B3760:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 3764;
    D.Invoke(D.Target(11),40);
    Exit;
  B3764:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3769;
    D.Invoke(D.Target(11),33);
    Exit;
  B3769:
    D.ResultWord(153);
    PC := 3774;
    D.Invoke(D.Target(11),9);
    Exit;
  B3774:
    PC := 3777;
    D.Invoke(D.Target(11),6);
    Exit;
  B3777:
    begin D.Step(3814); goto B3814 end;
  B3779:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(3790); goto B3790 end else begin D.Step(3784); goto B3784 end;
  B3784:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3788;
    D.Invoke(D.Target(11),40);
    Exit;
  B3788:
    begin D.Step(3795); goto B3795 end;
  B3790:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3795;
    D.Invoke(D.Target(11),33);
    Exit;
  B3795:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3806); goto B3806 end else begin D.Step(3799); goto B3799 end;
  B3799:
    D.ResultWord(137);
    PC := 3804;
    D.Invoke(D.Target(11),9);
    Exit;
  B3804:
    begin D.Step(3811); goto B3811 end;
  B3806:
    D.ResultWord(153);
    PC := 3811;
    D.Invoke(D.Target(11),9);
    Exit;
  B3811:
    PC := 3814;
    D.Invoke(D.Target(11),6);
    Exit;
  B3814:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(3874); goto B3874 end else begin D.Step(3822); goto B3822 end;
  B3822:
    PC := 3825;
    D.Invoke(D.Target(5),1);
    Exit;
  B3825:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    PC := 3830;
    D.Invoke(D.Target(1),5);
    Exit;
  B3830:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3841;
    D.Enter(2,D.Frame^);
    Exit;
  B3841:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3844); goto B3844 end else begin D.Step(3843); goto B3843 end;
  B3843:
    D.ReturnFrame();
    Exit;
  B3844:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(3853); goto B3853 end else begin D.Step(3847); goto B3847 end;
  B3847:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin PC := 3889; Exit end;
  B3853:
    v1 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3859;
    D.Invoke(D.Target(10),2);
    Exit;
  B3859:
    D.ResultWord(181);
    PC := 3864;
    D.Invoke(D.Target(11),9);
    Exit;
  B3864:
    PC := 3867;
    D.Invoke(D.Target(11),5);
    Exit;
  B3867:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 3872;
    D.Invoke(D.Target(11),32);
    Exit;
  B3872:
    begin PC := 3889; Exit end;
  B3874:
    D.Words[D.Check(D.Frame^+11)] := 1;
    D.Words[D.Check(D.Frame^+15)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin PC := 3889; Exit end else begin D.Step(3883); goto B3883 end;
  B3883:
    D.Words[D.Check(D.Frame^+11)] := 1065353216;
    begin PC := 3889; Exit end;
  end;
  procedure Routine31_1;
  label B3889, B3897, B3902, B3903, B3905, B3909, B3912, B3916, B3929, B3933, B3950, B3952, B3956, B3961, B3964, B3968, B3972, B3977, B3980, B3985, B3990, B3993, B3995, B4000, B4003, B4008, B4013, B4019, B4022, B4027, B4030, B4035, B4039, B4044, B4047, B4050, B4054, B4056, B4059, B4063, B4068, B4074, B4076, B4080, B4085, B4088, B4092, B4097, B4100, B4102, B4106, B4111, B4114, B4118, B4123, B4129, B4132, B4134, B4138, B4143, B4146, B4151, B4156, B4159, B4161, B4166, B4169, B4174, B4179, B4185, B4188, B4193, B4196, B4201, B4205, B4210, B4213, B4216, B4222, B4225, B4229, B4234, B4240, B4243, B4246, B4252, B4255, B4262, B4267, B4271, B4274, B4279, B4284, B4286, B4292, B4297;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3889: goto B3889;
      3897: goto B3897;
      3902: goto B3902;
      3903: goto B3903;
      3905: goto B3905;
      3909: goto B3909;
      3912: goto B3912;
      3916: goto B3916;
      3929: goto B3929;
      3933: goto B3933;
      3950: goto B3950;
      3952: goto B3952;
      3956: goto B3956;
      3961: goto B3961;
      3964: goto B3964;
      3968: goto B3968;
      3972: goto B3972;
      3977: goto B3977;
      3980: goto B3980;
      3985: goto B3985;
      3990: goto B3990;
      3993: goto B3993;
      3995: goto B3995;
      4000: goto B4000;
      4003: goto B4003;
      4008: goto B4008;
      4013: goto B4013;
      4019: goto B4019;
      4022: goto B4022;
      4027: goto B4027;
      4030: goto B4030;
      4035: goto B4035;
      4039: goto B4039;
      4044: goto B4044;
      4047: goto B4047;
      4050: goto B4050;
      4054: goto B4054;
      4056: goto B4056;
      4059: goto B4059;
      4063: goto B4063;
      4068: goto B4068;
      4074: goto B4074;
      4076: goto B4076;
      4080: goto B4080;
      4085: goto B4085;
      4088: goto B4088;
      4092: goto B4092;
      4097: goto B4097;
      4100: goto B4100;
      4102: goto B4102;
      4106: goto B4106;
      4111: goto B4111;
      4114: goto B4114;
      4118: goto B4118;
      4123: goto B4123;
      4129: goto B4129;
      4132: goto B4132;
      4134: goto B4134;
      4138: goto B4138;
      4143: goto B4143;
      4146: goto B4146;
      4151: goto B4151;
      4156: goto B4156;
      4159: goto B4159;
      4161: goto B4161;
      4166: goto B4166;
      4169: goto B4169;
      4174: goto B4174;
      4179: goto B4179;
      4185: goto B4185;
      4188: goto B4188;
      4193: goto B4193;
      4196: goto B4196;
      4201: goto B4201;
      4205: goto B4205;
      4210: goto B4210;
      4213: goto B4213;
      4216: goto B4216;
      4222: goto B4222;
      4225: goto B4225;
      4229: goto B4229;
      4234: goto B4234;
      4240: goto B4240;
      4243: goto B4243;
      4246: goto B4246;
      4252: goto B4252;
      4255: goto B4255;
      4262: goto B4262;
      4267: goto B4267;
      4271: goto B4271;
      4274: goto B4274;
      4279: goto B4279;
      4284: goto B4284;
      4286: goto B4286;
      4292: goto B4292;
      4297: goto B4297;
    else D.Trap('invalid continuation') end;
  B3889:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(3902); goto B3902 end else begin D.Step(3897); goto B3897 end;
  B3897:
    D.ResultWord(16);
    PC := 3902;
    D.Invoke(D.Target(5),9);
    Exit;
  B3902:
    PC := 3903;
    D.Enter(4,D.Frame^);
    Exit;
  B3903:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 3905;
    D.Enter(4,D.Frame^);
    Exit;
  B3905:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=0 then begin D.Step(4056); goto B4056 end else begin D.Step(3909); goto B3909 end;
  B3909:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(3964); goto B3964 end else begin D.Step(3912); goto B3912 end;
  B3912:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3933); goto B3933 end else begin D.Step(3916); goto B3916 end;
  B3916:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(3952); goto B3952 end else begin D.Step(3929); goto B3929 end;
  B3929:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3952); goto B3952 end;
  B3933:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := RealBits(RealValue(v3) + RealValue(v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    if RealValue(v6)=0 then D.Trap('real division by zero');
    v7 := RealBits(RealValue(v5) / RealValue(v6));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Trunc(RealValue(v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(3952); goto B3952 end else begin D.Step(3950); goto B3950 end;
  B3950:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3952); goto B3952 end;
  B3952:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3956;
    D.Invoke(D.Target(11),40);
    Exit;
  B3956:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3961;
    D.Invoke(D.Target(11),32);
    Exit;
  B3961:
    begin D.Step(4222); goto B4222 end;
  B3964:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3968;
    D.Invoke(D.Target(11),40);
    Exit;
  B3968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3995); goto B3995 end else begin D.Step(3972); goto B3972 end;
  B3972:
    D.ResultWord(136);
    PC := 3977;
    D.Invoke(D.Target(11),9);
    Exit;
  B3977:
    PC := 3980;
    D.Invoke(D.Target(11),6);
    Exit;
  B3980:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 3985;
    D.Invoke(D.Target(11),33);
    Exit;
  B3985:
    D.ResultWord(139);
    PC := 3990;
    D.Invoke(D.Target(11),9);
    Exit;
  B3990:
    PC := 3993;
    D.Invoke(D.Target(11),6);
    Exit;
  B3993:
    begin D.Step(4022); goto B4022 end;
  B3995:
    D.ResultWord(152);
    PC := 4000;
    D.Invoke(D.Target(11),9);
    Exit;
  B4000:
    PC := 4003;
    D.Invoke(D.Target(11),6);
    Exit;
  B4003:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 4008;
    D.Invoke(D.Target(11),33);
    Exit;
  B4008:
    D.ResultWord(155);
    PC := 4013;
    D.Invoke(D.Target(11),9);
    Exit;
  B4013:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 4019;
    D.Invoke(D.Target(11),10);
    Exit;
  B4019:
    PC := 4022;
    D.Invoke(D.Target(11),6);
    Exit;
  B4022:
    D.ResultWord(181);
    PC := 4027;
    D.Invoke(D.Target(11),9);
    Exit;
  B4027:
    PC := 4030;
    D.Invoke(D.Target(11),5);
    Exit;
  B4030:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 4035;
    D.Invoke(D.Target(11),32);
    Exit;
  B4035:
    D.ResultWord(0);
    PC := 4039;
    D.Invoke(D.Target(11),40);
    Exit;
  B4039:
    D.ResultWord(162);
    PC := 4044;
    D.Invoke(D.Target(11),9);
    Exit;
  B4044:
    PC := 4047;
    D.Invoke(D.Target(11),6);
    Exit;
  B4047:
    PC := 4050;
    D.Invoke(D.Target(11),6);
    Exit;
  B4050:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 4054;
    D.Enter(10,D.Frame^);
    Exit;
  B4054:
    begin D.Step(4222); goto B4222 end;
  B4056:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(4134); goto B4134 end else begin D.Step(4059); goto B4059 end;
  B4059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4102); goto B4102 end else begin D.Step(4063); goto B4063 end;
  B4063:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4076); goto B4076 end else begin D.Step(4068); goto B4068 end;
  B4068:
    D.ResultWord(22);
    D.ResultWord(1);
    PC := 4074;
    D.Invoke(D.Target(11),10);
    Exit;
  B4074:
    begin D.Step(4188); goto B4188 end;
  B4076:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4080;
    D.Invoke(D.Target(11),40);
    Exit;
  B4080:
    D.ResultWord(136);
    PC := 4085;
    D.Invoke(D.Target(11),9);
    Exit;
  B4085:
    PC := 4088;
    D.Invoke(D.Target(11),6);
    Exit;
  B4088:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4092;
    D.Invoke(D.Target(11),40);
    Exit;
  B4092:
    D.ResultWord(139);
    PC := 4097;
    D.Invoke(D.Target(11),9);
    Exit;
  B4097:
    PC := 4100;
    D.Invoke(D.Target(11),6);
    Exit;
  B4100:
    begin D.Step(4188); goto B4188 end;
  B4102:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4106;
    D.Invoke(D.Target(11),40);
    Exit;
  B4106:
    D.ResultWord(152);
    PC := 4111;
    D.Invoke(D.Target(11),9);
    Exit;
  B4111:
    PC := 4114;
    D.Invoke(D.Target(11),6);
    Exit;
  B4114:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4118;
    D.Invoke(D.Target(11),40);
    Exit;
  B4118:
    D.ResultWord(155);
    PC := 4123;
    D.Invoke(D.Target(11),9);
    Exit;
  B4123:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 4129;
    D.Invoke(D.Target(11),10);
    Exit;
  B4129:
    PC := 4132;
    D.Invoke(D.Target(11),6);
    Exit;
  B4132:
    begin D.Step(4188); goto B4188 end;
  B4134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4161); goto B4161 end else begin D.Step(4138); goto B4138 end;
  B4138:
    D.ResultWord(136);
    PC := 4143;
    D.Invoke(D.Target(11),9);
    Exit;
  B4143:
    PC := 4146;
    D.Invoke(D.Target(11),6);
    Exit;
  B4146:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 4151;
    D.Invoke(D.Target(11),33);
    Exit;
  B4151:
    D.ResultWord(139);
    PC := 4156;
    D.Invoke(D.Target(11),9);
    Exit;
  B4156:
    PC := 4159;
    D.Invoke(D.Target(11),6);
    Exit;
  B4159:
    begin D.Step(4188); goto B4188 end;
  B4161:
    D.ResultWord(152);
    PC := 4166;
    D.Invoke(D.Target(11),9);
    Exit;
  B4166:
    PC := 4169;
    D.Invoke(D.Target(11),6);
    Exit;
  B4169:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 4174;
    D.Invoke(D.Target(11),33);
    Exit;
  B4174:
    D.ResultWord(155);
    PC := 4179;
    D.Invoke(D.Target(11),9);
    Exit;
  B4179:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 4185;
    D.Invoke(D.Target(11),10);
    Exit;
  B4185:
    PC := 4188;
    D.Invoke(D.Target(11),6);
    Exit;
  B4188:
    D.ResultWord(181);
    PC := 4193;
    D.Invoke(D.Target(11),9);
    Exit;
  B4193:
    PC := 4196;
    D.Invoke(D.Target(11),5);
    Exit;
  B4196:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 4201;
    D.Invoke(D.Target(11),32);
    Exit;
  B4201:
    D.ResultWord(0);
    PC := 4205;
    D.Invoke(D.Target(11),40);
    Exit;
  B4205:
    D.ResultWord(162);
    PC := 4210;
    D.Invoke(D.Target(11),9);
    Exit;
  B4210:
    PC := 4213;
    D.Invoke(D.Target(11),6);
    Exit;
  B4213:
    PC := 4216;
    D.Invoke(D.Target(11),6);
    Exit;
  B4216:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 4222;
    D.Invoke(D.Target(11),12);
    Exit;
  B4222:
    PC := 4225;
    D.Invoke(D.Target(11),43);
    Exit;
  B4225:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4229;
    D.Invoke(D.Target(13),34);
    Exit;
  B4229:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 4234;
    D.Invoke(D.Target(11),33);
    Exit;
  B4234:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 4240;
    D.Invoke(D.Target(11),12);
    Exit;
  B4240:
    PC := 4243;
    D.Invoke(D.Target(11),6);
    Exit;
  B4243:
    PC := 4246;
    D.Invoke(D.Target(11),43);
    Exit;
  B4246:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(5);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4252); goto B4252 end;
  B4252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4255;
    D.Enter(30,D.Frame^);
    Exit;
  B4255:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4252); goto B4252 end else begin D.Step(4262); goto B4262 end;
  B4262:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 4267;
    D.Invoke(D.Target(12),10);
    Exit;
  B4267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 4334; Exit end else begin D.Step(4271); goto B4271 end;
  B4271:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin PC := 4316; Exit end else begin D.Step(4274); goto B4274 end;
  B4274:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4286); goto B4286 end else begin D.Step(4279); goto B4279 end;
  B4279:
    D.ResultWord(228);
    PC := 4284;
    D.Invoke(D.Target(11),9);
    Exit;
  B4284:
    begin PC := 4311; Exit end;
  B4286:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin PC := 4299; Exit end else begin D.Step(4292); goto B4292 end;
  B4292:
    D.ResultWord(229);
    PC := 4297;
    D.Invoke(D.Target(11),9);
    Exit;
  B4297:
    begin PC := 4311; Exit end;
  end;
  procedure Routine31_2;
  label B4299, B4303, B4308, B4311, B4314, B4316, B4321, B4326, B4329, B4332, B4334, B4339, B4342, B4346, B4348, B4353, B4358, B4361, B4366, B4371, B4376, B4379, B4385, B4388, B4392, B4393, B4406, B4413, B4419, B4425, B4431;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4299: goto B4299;
      4303: goto B4303;
      4308: goto B4308;
      4311: goto B4311;
      4314: goto B4314;
      4316: goto B4316;
      4321: goto B4321;
      4326: goto B4326;
      4329: goto B4329;
      4332: goto B4332;
      4334: goto B4334;
      4339: goto B4339;
      4342: goto B4342;
      4346: goto B4346;
      4348: goto B4348;
      4353: goto B4353;
      4358: goto B4358;
      4361: goto B4361;
      4366: goto B4366;
      4371: goto B4371;
      4376: goto B4376;
      4379: goto B4379;
      4385: goto B4385;
      4388: goto B4388;
      4392: goto B4392;
      4393: goto B4393;
      4406: goto B4406;
      4413: goto B4413;
      4419: goto B4419;
      4425: goto B4425;
      4431: goto B4431;
    else D.Trap('invalid continuation') end;
  B4299:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4303;
    D.Invoke(D.Target(11),40);
    Exit;
  B4303:
    D.ResultWord(230);
    PC := 4308;
    D.Invoke(D.Target(11),9);
    Exit;
  B4308:
    PC := 4311;
    D.Invoke(D.Target(11),6);
    Exit;
  B4311:
    PC := 4314;
    D.Invoke(D.Target(11),6);
    Exit;
  B4314:
    begin D.Step(4366); goto B4366 end;
  B4316:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 4321;
    D.Invoke(D.Target(11),33);
    Exit;
  B4321:
    D.ResultWord(230);
    PC := 4326;
    D.Invoke(D.Target(11),9);
    Exit;
  B4326:
    PC := 4329;
    D.Invoke(D.Target(11),6);
    Exit;
  B4329:
    PC := 4332;
    D.Invoke(D.Target(11),6);
    Exit;
  B4332:
    begin D.Step(4366); goto B4366 end;
  B4334:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 4339;
    D.Invoke(D.Target(12),11);
    Exit;
  B4339:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(4348); goto B4348 end else begin D.Step(4342); goto B4342 end;
  B4342:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4346;
    D.Invoke(D.Target(11),40);
    Exit;
  B4346:
    begin D.Step(4353); goto B4353 end;
  B4348:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 4353;
    D.Invoke(D.Target(11),33);
    Exit;
  B4353:
    D.ResultWord(152);
    PC := 4358;
    D.Invoke(D.Target(11),9);
    Exit;
  B4358:
    PC := 4361;
    D.Invoke(D.Target(11),6);
    Exit;
  B4361:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 4366;
    D.Invoke(D.Target(12),9);
    Exit;
  B4366:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 4371;
    D.Invoke(D.Target(11),34);
    Exit;
  B4371:
    D.ResultWord(229);
    PC := 4376;
    D.Invoke(D.Target(11),9);
    Exit;
  B4376:
    PC := 4379;
    D.Invoke(D.Target(11),6);
    Exit;
  B4379:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4385;
    D.Invoke(D.Target(11),12);
    Exit;
  B4385:
    PC := 4388;
    D.Invoke(D.Target(11),43);
    Exit;
  B4388:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4392;
    D.Invoke(D.Target(13),34);
    Exit;
  B4392:
    PC := 4393;
    D.Enter(14,D.Frame^);
    Exit;
  B4393:
    v1 := D.Global(3);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(5);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(4413); goto B4413 end else begin D.Step(4406); goto B4406 end;
  B4406:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4413;
    D.Invoke(D.Target(10),3);
    Exit;
  B4413:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4419;
    D.Invoke(D.Target(10),3);
    Exit;
  B4419:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4431); goto B4431 end else begin D.Step(4425); goto B4425 end;
  B4425:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4431;
    D.Invoke(D.Target(10),3);
    Exit;
  B4431:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B4432, B4443, B4446, B4451, B4454, B4462, B4464, B4469, B4472, B4475, B4481, B4487, B4491, B4493, B4498, B4499, B4507, B4510, B4515, B4516, B4523, B4528, B4529, B4534, B4545, B4548, B4552, B4556, B4557, B4562, B4567, B4568, B4572, B4576, B4577, B4580, B4585, B4587, B4588, B4591, B4596, B4598, B4599, B4604, B4607, B4608, B4613;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4432: goto B4432;
      4443: goto B4443;
      4446: goto B4446;
      4451: goto B4451;
      4454: goto B4454;
      4462: goto B4462;
      4464: goto B4464;
      4469: goto B4469;
      4472: goto B4472;
      4475: goto B4475;
      4481: goto B4481;
      4487: goto B4487;
      4491: goto B4491;
      4493: goto B4493;
      4498: goto B4498;
      4499: goto B4499;
      4507: goto B4507;
      4510: goto B4510;
      4515: goto B4515;
      4516: goto B4516;
      4523: goto B4523;
      4528: goto B4528;
      4529: goto B4529;
      4534: goto B4534;
      4545: goto B4545;
      4548: goto B4548;
      4552: goto B4552;
      4556: goto B4556;
      4557: goto B4557;
      4562: goto B4562;
      4567: goto B4567;
      4568: goto B4568;
      4572: goto B4572;
      4576: goto B4576;
      4577: goto B4577;
      4580: goto B4580;
      4585: goto B4585;
      4587: goto B4587;
      4588: goto B4588;
      4591: goto B4591;
      4596: goto B4596;
      4598: goto B4598;
      4599: goto B4599;
      4604: goto B4604;
      4607: goto B4607;
      4608: goto B4608;
      4613: goto B4613;
    else D.Trap('invalid continuation') end;
  B4432:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+49;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.ResultWord(0);
    PC := 4443;
    D.Invoke(D.Target(11),14);
    Exit;
  B4443:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(4451); goto B4451 end else begin D.Step(4446); goto B4446 end;
  B4446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(5),7)] := v1;
    D.ReturnFrame();
    Exit;
  B4451:
    PC := 4454;
    D.Invoke(D.Target(5),2);
    Exit;
  B4454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),7);
    v3 := Ord(v1 = v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    PC := 4462;
    D.Enter(26,D.Frame^);
    Exit;
  B4462:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4499); goto B4499 end else begin D.Step(4464); goto B4464 end;
  B4464:
    v1 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4469;
    D.Enter(9,D.Frame^);
    Exit;
  B4469:
    PC := 4472;
    D.Invoke(D.Target(11),43);
    Exit;
  B4472:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4498); goto B4498 end else begin D.Step(4475); goto B4475 end;
  B4475:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 22);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4491); goto B4491 end end else begin D.Step(4481); goto B4481 end;
  B4481:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 24);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4491); goto B4491 end end else begin D.Step(4487); goto B4487 end;
  B4487:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 25);
    D.ResultWord(v2);
    begin D.Step(4491); goto B4491 end;
  B4491:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4498); goto B4498 end else begin D.Step(4493); goto B4493 end;
  B4493:
    D.ResultWord(34);
    PC := 4498;
    D.Invoke(D.Target(5),9);
    Exit;
  B4498:
    D.ReturnFrame();
    Exit;
  B4499:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(4516); goto B4516 end else begin D.Step(4507); goto B4507 end;
  B4507:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4515); goto B4515 end else begin D.Step(4510); goto B4510 end;
  B4510:
    D.ResultWord(34);
    PC := 4515;
    D.Invoke(D.Target(5),9);
    Exit;
  B4515:
    D.ReturnFrame();
    Exit;
  B4516:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 11);
    if v2=0 then begin D.Step(4529); goto B4529 end else begin D.Step(4523); goto B4523 end;
  B4523:
    D.ResultWord(36);
    PC := 4528;
    D.Invoke(D.Target(5),9);
    Exit;
  B4528:
    D.ReturnFrame();
    Exit;
  B4529:
    v1 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4534;
    D.Enter(9,D.Frame^);
    Exit;
  B4534:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := LongInt(Int64(v1) - (37));
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4607); goto B4607 end else begin D.Step(4545); goto B4545 end;
  B4545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4548:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4557); goto B4557 end else begin D.Step(4552); goto B4552 end;
  B4552:
    D.ResultWord(2);
    PC := 4556;
    D.Invoke(D.Target(5),9);
    Exit;
  B4556:
    D.ReturnFrame();
    Exit;
  B4557:
    v1 := D.ExternalWord(D.Target(5),7);
    if v1=0 then begin D.Step(4613); goto B4613 end else begin D.Step(4562); goto B4562 end;
  B4562:
    D.ResultWord(26);
    PC := 4567;
    D.Invoke(D.Target(5),9);
    Exit;
  B4567:
    D.ReturnFrame();
    Exit;
  B4568:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4613); goto B4613 end else begin D.Step(4572); goto B4572 end;
  B4572:
    D.ResultWord(2);
    PC := 4576;
    D.Invoke(D.Target(5),9);
    Exit;
  B4576:
    D.ReturnFrame();
    Exit;
  B4577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4585); goto B4585 end else begin D.Step(4580); goto B4580 end;
  B4580:
    D.ResultWord(34);
    PC := 4585;
    D.Invoke(D.Target(5),9);
    Exit;
  B4585:
    PC := 4587;
    D.Enter(31,D.Frame^);
    Exit;
  B4587:
    D.ReturnFrame();
    Exit;
  B4588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4596); goto B4596 end else begin D.Step(4591); goto B4591 end;
  B4591:
    D.ResultWord(34);
    PC := 4596;
    D.Invoke(D.Target(5),9);
    Exit;
  B4596:
    PC := 4598;
    D.Enter(29,D.Frame^);
    Exit;
  B4598:
    D.ReturnFrame();
    Exit;
  B4599:
    D.ResultWord(29);
    PC := 4604;
    D.Invoke(D.Target(5),9);
    Exit;
  B4604:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B4607:
    v1 := D.Argument();
    begin D.Step(4608); goto B4608 end;
  B4608:
    D.ResultWord(41);
    PC := 4613;
    D.Invoke(D.Target(5),9);
    Exit;
  B4613:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4614, B4627, B4629, B4635, B4636, B4640, B4643, B4651, B4656, B4657, B4661, B4664, B4672, B4677, B4678, B4689, B4697, B4701, B4705, B4709, B4711, B4716, B4720, B4724, B4726, B4732, B4736, B4737, B4743, B4745, B4750, B4751, B4754, B4762, B4767, B4796, B4801, B4805, B4810;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4614: goto B4614;
      4627: goto B4627;
      4629: goto B4629;
      4635: goto B4635;
      4636: goto B4636;
      4640: goto B4640;
      4643: goto B4643;
      4651: goto B4651;
      4656: goto B4656;
      4657: goto B4657;
      4661: goto B4661;
      4664: goto B4664;
      4672: goto B4672;
      4677: goto B4677;
      4678: goto B4678;
      4689: goto B4689;
      4697: goto B4697;
      4701: goto B4701;
      4705: goto B4705;
      4709: goto B4709;
      4711: goto B4711;
      4716: goto B4716;
      4720: goto B4720;
      4724: goto B4724;
      4726: goto B4726;
      4732: goto B4732;
      4736: goto B4736;
      4737: goto B4737;
      4743: goto B4743;
      4745: goto B4745;
      4750: goto B4750;
      4751: goto B4751;
      4754: goto B4754;
      4762: goto B4762;
      4767: goto B4767;
      4796: goto B4796;
      4801: goto B4801;
      4805: goto B4805;
      4810: goto B4810;
    else D.Trap('invalid continuation') end;
  B4614:
    D.Reserve(5);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+8)] := v3;
    PC := 4627;
    D.Enter(22,D.Frame^);
    Exit;
  B4627:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4635); goto B4635 end else begin D.Step(4629); goto B4629 end;
  B4629:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(4636); goto B4636 end;
  B4635:
    D.ReturnFrame();
    Exit;
  B4636:
    D.ResultWord(0);
    PC := 4640;
    D.Invoke(D.Target(5),7);
    Exit;
  B4640:
    PC := 4643;
    D.Invoke(D.Target(5),1);
    Exit;
  B4643:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 45);
    if v2=0 then begin D.Step(4657); goto B4657 end else begin D.Step(4651); goto B4651 end;
  B4651:
    D.ResultWord(45);
    PC := 4656;
    D.Invoke(D.Target(5),10);
    Exit;
  B4656:
    D.ReturnFrame();
    Exit;
  B4657:
    D.ResultWord(1);
    PC := 4661;
    D.Invoke(D.Target(5),7);
    Exit;
  B4661:
    PC := 4664;
    D.Invoke(D.Target(5),1);
    Exit;
  B4664:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(4678); goto B4678 end else begin D.Step(4672); goto B4672 end;
  B4672:
    D.ResultWord(25);
    PC := 4677;
    D.Invoke(D.Target(5),9);
    Exit;
  B4677:
    D.ReturnFrame();
    Exit;
  B4678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(v3);
    PC := 4689;
    D.Invoke(D.Target(2),3);
    Exit;
  B4689:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(4711); goto B4711 end else begin D.Step(4697); goto B4697 end;
  B4697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4701;
    D.Invoke(D.Target(2),7);
    Exit;
  B4701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4705;
    D.Invoke(D.Target(2),4);
    Exit;
  B4705:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4709;
    D.Invoke(D.Target(7),2);
    Exit;
  B4709:
    begin D.Step(4737); goto B4737 end;
  B4711:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(4726); goto B4726 end else begin D.Step(4716); goto B4716 end;
  B4716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4720;
    D.Invoke(D.Target(2),5);
    Exit;
  B4720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4724;
    D.Invoke(D.Target(7),2);
    Exit;
  B4724:
    begin D.Step(4737); goto B4737 end;
  B4726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4737); goto B4737 end else begin D.Step(4732); goto B4732 end;
  B4732:
    D.ResultWord(14);
    PC := 4736;
    D.Invoke(D.Target(5),9);
    Exit;
  B4736:
    D.ReturnFrame();
    Exit;
  B4737:
    v1 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(v1);
    PC := 4743;
    D.Invoke(D.Target(2),10);
    Exit;
  B4743:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4751); goto B4751 end else begin D.Step(4745); goto B4745 end;
  B4745:
    D.ResultWord(27);
    PC := 4750;
    D.Invoke(D.Target(5),9);
    Exit;
  B4750:
    D.ReturnFrame();
    Exit;
  B4751:
    PC := 4754;
    D.Invoke(D.Target(5),1);
    Exit;
  B4754:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(4767); goto B4767 end else begin D.Step(4762); goto B4762 end;
  B4762:
    D.ResultWord(16);
    PC := 4767;
    D.Invoke(D.Target(5),9);
    Exit;
  B4767:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+1)] := 3;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+1)] := 2;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    PC := 4796;
    D.Invoke(D.Target(2),5);
    Exit;
  B4796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4801;
    D.Invoke(D.Target(12),5);
    Exit;
  B4801:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4805;
    D.Invoke(D.Target(11),40);
    Exit;
  B4805:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4810;
    D.Invoke(D.Target(12),6);
    Exit;
  B4810:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4811, B4832, B4840, B4844, B4848, B4852, B4854, B4859, B4863, B4867, B4869, B4875, B4879, B4880, B4886, B4888, B4893, B4894, B4897, B4905, B4910, B4911, B4919, B4922, B4930, B4935, B4936, B4940, B4944, B4946, B4948, B4950, B4968, B4973, B4977, B4978, B4981, B4989, B4997, B5002, B5004, B5007, B5015, B5020, B5026, B5030, B5041, B5045, B5054, B5059, B5062, B5065, B5071, B5080, B5089, B5094;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4811: goto B4811;
      4832: goto B4832;
      4840: goto B4840;
      4844: goto B4844;
      4848: goto B4848;
      4852: goto B4852;
      4854: goto B4854;
      4859: goto B4859;
      4863: goto B4863;
      4867: goto B4867;
      4869: goto B4869;
      4875: goto B4875;
      4879: goto B4879;
      4880: goto B4880;
      4886: goto B4886;
      4888: goto B4888;
      4893: goto B4893;
      4894: goto B4894;
      4897: goto B4897;
      4905: goto B4905;
      4910: goto B4910;
      4911: goto B4911;
      4919: goto B4919;
      4922: goto B4922;
      4930: goto B4930;
      4935: goto B4935;
      4936: goto B4936;
      4940: goto B4940;
      4944: goto B4944;
      4946: goto B4946;
      4948: goto B4948;
      4950: goto B4950;
      4968: goto B4968;
      4973: goto B4973;
      4977: goto B4977;
      4978: goto B4978;
      4981: goto B4981;
      4989: goto B4989;
      4997: goto B4997;
      5002: goto B5002;
      5004: goto B5004;
      5007: goto B5007;
      5015: goto B5015;
      5020: goto B5020;
      5026: goto B5026;
      5030: goto B5030;
      5041: goto B5041;
      5045: goto B5045;
      5054: goto B5054;
      5059: goto B5059;
      5062: goto B5062;
      5065: goto B5065;
      5071: goto B5071;
      5080: goto B5080;
      5089: goto B5089;
      5094: goto B5094;
    else D.Trap('invalid continuation') end;
  B4811:
    D.Reserve(7);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(v5);
    PC := 4832;
    D.Invoke(D.Target(2),3);
    Exit;
  B4832:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(4854); goto B4854 end else begin D.Step(4840); goto B4840 end;
  B4840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4844;
    D.Invoke(D.Target(2),7);
    Exit;
  B4844:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4848;
    D.Invoke(D.Target(2),4);
    Exit;
  B4848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4852;
    D.Invoke(D.Target(7),2);
    Exit;
  B4852:
    begin D.Step(4880); goto B4880 end;
  B4854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(4869); goto B4869 end else begin D.Step(4859); goto B4859 end;
  B4859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4863;
    D.Invoke(D.Target(2),5);
    Exit;
  B4863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4867;
    D.Invoke(D.Target(7),2);
    Exit;
  B4867:
    begin D.Step(4880); goto B4880 end;
  B4869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4880); goto B4880 end else begin D.Step(4875); goto B4875 end;
  B4875:
    D.ResultWord(14);
    PC := 4879;
    D.Invoke(D.Target(5),9);
    Exit;
  B4879:
    D.ReturnFrame();
    Exit;
  B4880:
    v1 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(v1);
    PC := 4886;
    D.Invoke(D.Target(2),10);
    Exit;
  B4886:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4894); goto B4894 end else begin D.Step(4888); goto B4888 end;
  B4888:
    D.ResultWord(27);
    PC := 4893;
    D.Invoke(D.Target(5),9);
    Exit;
  B4893:
    D.ReturnFrame();
    Exit;
  B4894:
    PC := 4897;
    D.Invoke(D.Target(5),1);
    Exit;
  B4897:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 52);
    if v2=0 then begin D.Step(4911); goto B4911 end else begin D.Step(4905); goto B4905 end;
  B4905:
    D.ResultWord(66);
    PC := 4910;
    D.Invoke(D.Target(5),9);
    Exit;
  B4910:
    D.ReturnFrame();
    Exit;
  B4911:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(4922); goto B4922 end else begin D.Step(4919); goto B4919 end;
  B4919:
    PC := 4922;
    D.Invoke(D.Target(5),1);
    Exit;
  B4922:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(4936); goto B4936 end else begin D.Step(4930); goto B4930 end;
  B4930:
    D.ResultWord(50);
    PC := 4935;
    D.Invoke(D.Target(5),10);
    Exit;
  B4935:
    D.ReturnFrame();
    Exit;
  B4936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4940;
    D.Invoke(D.Target(2),5);
    Exit;
  B4940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4944;
    D.Invoke(D.Target(12),7);
    Exit;
  B4944:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(4946); goto B4946 end;
  B4946:
    PC := 4948;
    D.Enter(22,D.Frame^);
    Exit;
  B4948:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4977); goto B4977 end else begin D.Step(4950); goto B4950 end;
  B4950:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 > 255);
    if v6=0 then begin D.Step(4978); goto B4978 end else begin D.Step(4968); goto B4968 end;
  B4968:
    D.ResultWord(67);
    PC := 4973;
    D.Invoke(D.Target(5),9);
    Exit;
  B4973:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(4978); goto B4978 end;
  B4977:
    D.ReturnFrame();
    Exit;
  B4978:
    PC := 4981;
    D.Invoke(D.Target(5),1);
    Exit;
  B4981:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(4946); goto B4946 end else begin D.Step(4989); goto B4989 end;
  B4989:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(5004); goto B5004 end else begin D.Step(4997); goto B4997 end;
  B4997:
    D.ResultWord(51);
    PC := 5002;
    D.Invoke(D.Target(5),10);
    Exit;
  B5002:
    begin D.Step(5020); goto B5020 end;
  B5004:
    PC := 5007;
    D.Invoke(D.Target(5),1);
    Exit;
  B5007:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(5020); goto B5020 end else begin D.Step(5015); goto B5015 end;
  B5015:
    D.ResultWord(16);
    PC := 5020;
    D.Invoke(D.Target(5),9);
    Exit;
  B5020:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5026;
    D.Invoke(D.Target(10),2);
    Exit;
  B5026:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5030;
    D.Invoke(D.Target(11),32);
    Exit;
  B5030:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(5089); goto B5089 end else begin D.Step(5041); goto B5041 end;
  B5041:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5045;
    D.Invoke(D.Target(11),33);
    Exit;
  B5045:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 5054;
    D.Invoke(D.Target(11),40);
    Exit;
  B5054:
    D.ResultWord(164);
    PC := 5059;
    D.Invoke(D.Target(11),9);
    Exit;
  B5059:
    PC := 5062;
    D.Invoke(D.Target(11),6);
    Exit;
  B5062:
    PC := 5065;
    D.Invoke(D.Target(11),6);
    Exit;
  B5065:
    D.ResultWord(26);
    D.ResultWord(3);
    PC := 5071;
    D.Invoke(D.Target(11),10);
    Exit;
  B5071:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 5080;
    D.Enter(10,D.Frame^);
    Exit;
  B5080:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5041); goto B5041 end else begin D.Step(5089); goto B5089 end;
  B5089:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5094;
    D.Invoke(D.Target(10),3);
    Exit;
  B5094:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B5095, B5107, B5109, B5111, B5129, B5134, B5136, B5139, B5147, B5155, B5160, B5163, B5171, B5174, B5178, B5184, B5189, B5197, B5202, B5213, B5217, B5228, B5232, B5237, B5246, B5249, B5258, B5263, B5267, B5271, B5275, B5288, B5292, B5305;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5095: goto B5095;
      5107: goto B5107;
      5109: goto B5109;
      5111: goto B5111;
      5129: goto B5129;
      5134: goto B5134;
      5136: goto B5136;
      5139: goto B5139;
      5147: goto B5147;
      5155: goto B5155;
      5160: goto B5160;
      5163: goto B5163;
      5171: goto B5171;
      5174: goto B5174;
      5178: goto B5178;
      5184: goto B5184;
      5189: goto B5189;
      5197: goto B5197;
      5202: goto B5202;
      5213: goto B5213;
      5217: goto B5217;
      5228: goto B5228;
      5232: goto B5232;
      5237: goto B5237;
      5246: goto B5246;
      5249: goto B5249;
      5258: goto B5258;
      5263: goto B5263;
      5267: goto B5267;
      5271: goto B5271;
      5275: goto B5275;
      5288: goto B5288;
      5292: goto B5292;
      5305: goto B5305;
    else D.Trap('invalid continuation') end;
  B5095:
    D.Reserve(6);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(5107); goto B5107 end;
  B5107:
    PC := 5109;
    D.Enter(22,D.Frame^);
    Exit;
  B5109:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5136); goto B5136 end else begin D.Step(5111); goto B5111 end;
  B5111:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v5 > 255);
    if v6=0 then begin D.Step(5136); goto B5136 end else begin D.Step(5129); goto B5129 end;
  B5129:
    D.ResultWord(67);
    PC := 5134;
    D.Invoke(D.Target(5),9);
    Exit;
  B5134:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(5136); goto B5136 end;
  B5136:
    PC := 5139;
    D.Invoke(D.Target(5),1);
    Exit;
  B5139:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(5107); goto B5107 end else begin D.Step(5147); goto B5147 end;
  B5147:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(5160); goto B5160 end else begin D.Step(5155); goto B5155 end;
  B5155:
    D.ResultWord(51);
    PC := 5160;
    D.Invoke(D.Target(5),10);
    Exit;
  B5160:
    PC := 5163;
    D.Invoke(D.Target(5),1);
    Exit;
  B5163:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(5174); goto B5174 end else begin D.Step(5171); goto B5171 end;
  B5171:
    PC := 5174;
    D.Invoke(D.Target(5),1);
    Exit;
  B5174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5178;
    D.Invoke(D.Target(1),8);
    Exit;
  B5178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5189); goto B5189 end else begin D.Step(5184); goto B5184 end;
  B5184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 5189;
    D.Invoke(D.Target(11),40);
    Exit;
  B5189:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(5202); goto B5202 end else begin D.Step(5197); goto B5197 end;
  B5197:
    D.ResultWord(16);
    PC := 5202;
    D.Invoke(D.Target(5),9);
    Exit;
  B5202:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(5) * (v1));
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(186);
    PC := 5213;
    D.Invoke(D.Target(11),9);
    Exit;
  B5213:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5217;
    D.Invoke(D.Target(11),8);
    Exit;
  B5217:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(5258); goto B5258 end else begin D.Step(5228); goto B5228 end;
  B5228:
    D.ResultWord(1);
    PC := 5232;
    D.Invoke(D.Target(11),40);
    Exit;
  B5232:
    D.ResultWord(176);
    PC := 5237;
    D.Invoke(D.Target(11),9);
    Exit;
  B5237:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 5246;
    D.Enter(10,D.Frame^);
    Exit;
  B5246:
    PC := 5249;
    D.Invoke(D.Target(11),6);
    Exit;
  B5249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5228); goto B5228 end else begin D.Step(5258); goto B5258 end;
  B5258:
    D.ResultWord(187);
    PC := 5263;
    D.Invoke(D.Target(11),9);
    Exit;
  B5263:
    D.ResultWord(1);
    PC := 5267;
    D.Invoke(D.Target(11),8);
    Exit;
  B5267:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5271;
    D.Invoke(D.Target(11),8);
    Exit;
  B5271:
    D.ResultWord(7);
    PC := 5275;
    D.Invoke(D.Target(11),8);
    Exit;
  B5275:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],8);
    D.Words[D.Check(D.Frame^+5)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(5305); goto B5305 end else begin D.Step(5288); goto B5288 end;
  B5288:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5292;
    D.Invoke(D.Target(11),8);
    Exit;
  B5292:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(5288); goto B5288 end else begin D.Step(5305); goto B5305 end;
  B5305:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B5306, B5309, B5317, B5323, B5330, B5341, B5347, B5350, B5358, B5363, B5364, B5368, B5369, B5377, B5379, B5380, B5388, B5390, B5391, B5395;
  var v1, v2: LongInt;
  begin
    case PC of
      5306: goto B5306;
      5309: goto B5309;
      5317: goto B5317;
      5323: goto B5323;
      5330: goto B5330;
      5341: goto B5341;
      5347: goto B5347;
      5350: goto B5350;
      5358: goto B5358;
      5363: goto B5363;
      5364: goto B5364;
      5368: goto B5368;
      5369: goto B5369;
      5377: goto B5377;
      5379: goto B5379;
      5380: goto B5380;
      5388: goto B5388;
      5390: goto B5390;
      5391: goto B5391;
      5395: goto B5395;
    else D.Trap('invalid continuation') end;
  B5306:
    PC := 5309;
    D.Invoke(D.Target(5),1);
    Exit;
  B5309:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 54);
    if v2=0 then begin D.Step(5369); goto B5369 end else begin D.Step(5317); goto B5317 end;
  B5317:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5364); goto B5364 end else begin D.Step(5323); goto B5323 end;
  B5323:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5364); goto B5364 end else begin D.Step(5330); goto B5330 end;
  B5330:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord(v1 <= 99999);
    if v2=0 then begin D.Step(5364); goto B5364 end else begin D.Step(5341); goto B5341 end;
  B5341:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 5347;
    D.Enter(10,D.Frame^);
    Exit;
  B5347:
    PC := 5350;
    D.Invoke(D.Target(5),1);
    Exit;
  B5350:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(5395); goto B5395 end else begin D.Step(5358); goto B5358 end;
  B5358:
    D.ResultWord(16);
    PC := 5363;
    D.Invoke(D.Target(5),9);
    Exit;
  B5363:
    D.ReturnFrame();
    Exit;
  B5364:
    D.ResultWord(4);
    PC := 5368;
    D.Invoke(D.Target(5),9);
    Exit;
  B5368:
    D.ReturnFrame();
    Exit;
  B5369:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(5380); goto B5380 end else begin D.Step(5377); goto B5377 end;
  B5377:
    PC := 5379;
    D.Enter(33,D.Frame^);
    Exit;
  B5379:
    D.ReturnFrame();
    Exit;
  B5380:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(5391); goto B5391 end else begin D.Step(5388); goto B5388 end;
  B5388:
    PC := 5390;
    D.Enter(34,D.Frame^);
    Exit;
  B5390:
    D.ReturnFrame();
    Exit;
  B5391:
    D.ResultWord(4);
    PC := 5395;
    D.Invoke(D.Target(5),9);
    Exit;
  B5395:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B5396, B5402, B5410, B5414, B5418, B5420, B5428, B5434, B5438, B5444, B5446, B5453, B5457, B5462, B5468, B5474, B5478, B5484, B5492, B5495, B5499, B5503, B5507, B5509, B5514, B5516, B5521, B5526;
  var v1, v2: LongInt;
  begin
    case PC of
      5396: goto B5396;
      5402: goto B5402;
      5410: goto B5410;
      5414: goto B5414;
      5418: goto B5418;
      5420: goto B5420;
      5428: goto B5428;
      5434: goto B5434;
      5438: goto B5438;
      5444: goto B5444;
      5446: goto B5446;
      5453: goto B5453;
      5457: goto B5457;
      5462: goto B5462;
      5468: goto B5468;
      5474: goto B5474;
      5478: goto B5478;
      5484: goto B5484;
      5492: goto B5492;
      5495: goto B5495;
      5499: goto B5499;
      5503: goto B5503;
      5507: goto B5507;
      5509: goto B5509;
      5514: goto B5514;
      5516: goto B5516;
      5521: goto B5521;
      5526: goto B5526;
    else D.Trap('invalid continuation') end;
  B5396:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 5402;
    D.Invoke(D.Target(5),1);
    Exit;
  B5402:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 52);
    if v2=0 then begin D.Step(5420); goto B5420 end else begin D.Step(5410); goto B5410 end;
  B5410:
    D.ResultWord(0);
    PC := 5414;
    D.Invoke(D.Target(11),40);
    Exit;
  B5414:
    D.ResultWord(0);
    PC := 5418;
    D.Invoke(D.Target(11),40);
    Exit;
  B5418:
    begin D.Step(5521); goto B5521 end;
  B5420:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 54);
    if v2=0 then begin D.Step(5516); goto B5516 end else begin D.Step(5428); goto B5428 end;
  B5428:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5446); goto B5446 end else begin D.Step(5434); goto B5434 end;
  B5434:
    D.ResultWord(1);
    PC := 5438;
    D.Invoke(D.Target(11),40);
    Exit;
  B5438:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    PC := 5444;
    D.Invoke(D.Target(11),40);
    Exit;
  B5444:
    begin D.Step(5521); goto B5521 end;
  B5446:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(5509); goto B5509 end else begin D.Step(5453); goto B5453 end;
  B5453:
    D.ResultWord(2);
    PC := 5457;
    D.Invoke(D.Target(11),40);
    Exit;
  B5457:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5462;
    D.Invoke(D.Target(10),4);
    Exit;
  B5462:
    v1 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v1);
    PC := 5468;
    D.Invoke(D.Target(11),40);
    Exit;
  B5468:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 5474;
    D.Invoke(D.Target(11),32);
    Exit;
  B5474:
    D.ResultWord(0);
    PC := 5478;
    D.Invoke(D.Target(11),40);
    Exit;
  B5478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 5484;
    D.Invoke(D.Target(11),32);
    Exit;
  B5484:
    v1 := D.ExternalWord(D.Target(5),6);
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 5492;
    D.Invoke(D.Target(11),17);
    Exit;
  B5492:
    PC := 5495;
    D.Invoke(D.Target(11),54);
    Exit;
  B5495:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5499;
    D.Invoke(D.Target(11),32);
    Exit;
  B5499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5503;
    D.Invoke(D.Target(11),34);
    Exit;
  B5503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5507;
    D.Invoke(D.Target(10),5);
    Exit;
  B5507:
    begin D.Step(5521); goto B5521 end;
  B5509:
    D.ResultWord(60);
    PC := 5514;
    D.Invoke(D.Target(5),9);
    Exit;
  B5514:
    begin D.Step(5521); goto B5521 end;
  B5516:
    D.ResultWord(60);
    PC := 5521;
    D.Invoke(D.Target(5),9);
    Exit;
  B5521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 5526;
    D.Invoke(D.Target(11),41);
    Exit;
  B5526:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B5527, B5530;
  begin
    case PC of
      5527: goto B5527;
      5530: goto B5530;
    else D.Trap('invalid continuation') end;
  B5527:
    D.ResultWord(1);
    PC := 5530;
    D.Enter(36,D.Frame^);
    Exit;
  B5530:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B5531, B5534;
  begin
    case PC of
      5531: goto B5531;
      5534: goto B5534;
    else D.Trap('invalid continuation') end;
  B5531:
    D.ResultWord(2);
    PC := 5534;
    D.Enter(36,D.Frame^);
    Exit;
  B5534:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B5535, B5548, B5550, B5552, B5554, B5558, B5561, B5564, B5568, B5587, B5590, B5592, B5594, B5596, B5598, B5600, B5602, B5604, B5606, B5609, B5611, B5614, B5616, B5619, B5621, B5623, B5625, B5627, B5629, B5632, B5634, B5637, B5639, B5642, B5644, B5647, B5649, B5652, B5654, B5657, B5659, B5662, B5669, B5670, B5673, B5682;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5535: goto B5535;
      5548: goto B5548;
      5550: goto B5550;
      5552: goto B5552;
      5554: goto B5554;
      5558: goto B5558;
      5561: goto B5561;
      5564: goto B5564;
      5568: goto B5568;
      5587: goto B5587;
      5590: goto B5590;
      5592: goto B5592;
      5594: goto B5594;
      5596: goto B5596;
      5598: goto B5598;
      5600: goto B5600;
      5602: goto B5602;
      5604: goto B5604;
      5606: goto B5606;
      5609: goto B5609;
      5611: goto B5611;
      5614: goto B5614;
      5616: goto B5616;
      5619: goto B5619;
      5621: goto B5621;
      5623: goto B5623;
      5625: goto B5625;
      5627: goto B5627;
      5629: goto B5629;
      5632: goto B5632;
      5634: goto B5634;
      5637: goto B5637;
      5639: goto B5639;
      5642: goto B5642;
      5644: goto B5644;
      5647: goto B5647;
      5649: goto B5649;
      5652: goto B5652;
      5654: goto B5654;
      5657: goto B5657;
      5659: goto B5659;
      5662: goto B5662;
      5669: goto B5669;
      5670: goto B5670;
      5673: goto B5673;
      5682: goto B5682;
    else D.Trap('invalid continuation') end;
  B5535:
    D.Reserve(2);
    v1 := D.Pool()+56;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(1);
    PC := 5548;
    D.Invoke(D.Target(5),7);
    Exit;
  B5548:
    PC := 5550;
    D.Enter(21,D.Frame^);
    Exit;
  B5550:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5554); goto B5554 end else begin D.Step(5552); goto B5552 end;
  B5552:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5554:
    D.ResultWord(0);
    PC := 5558;
    D.Invoke(D.Target(5),7);
    Exit;
  B5558:
    PC := 5561;
    D.Invoke(D.Target(5),1);
    Exit;
  B5561:
    PC := 5564;
    D.Invoke(D.Target(5),3);
    Exit;
  B5564:
    D.ResultWord(1);
    PC := 5568;
    D.Invoke(D.Target(5),7);
    Exit;
  B5568:
    v1 := D.ExternalWord(D.Target(5),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Global(10)] := v1;
    v2 := D.ExternalWord(D.Target(5),8);
    v3 := LongInt(Int64(v2) - (21));
    v4 := Ord((v3>=0) and (v3<=23));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(5669); goto B5669 end else begin D.Step(5587); goto B5587 end;
  B5587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5590:
    PC := 5592;
    D.Enter(23,D.Frame^);
    Exit;
  B5592:
    begin D.Step(5682); goto B5682 end;
  B5594:
    PC := 5596;
    D.Enter(35,D.Frame^);
    Exit;
  B5596:
    begin D.Step(5682); goto B5682 end;
  B5598:
    PC := 5600;
    D.Enter(24,D.Frame^);
    Exit;
  B5600:
    begin D.Step(5682); goto B5682 end;
  B5602:
    PC := 5604;
    D.Enter(37,D.Frame^);
    Exit;
  B5604:
    begin D.Step(5682); goto B5682 end;
  B5606:
    PC := 5609;
    D.Invoke(D.Target(8),1);
    Exit;
  B5609:
    begin D.Step(5682); goto B5682 end;
  B5611:
    PC := 5614;
    D.Invoke(D.Target(8),2);
    Exit;
  B5614:
    begin D.Step(5682); goto B5682 end;
  B5616:
    PC := 5619;
    D.Invoke(D.Target(8),3);
    Exit;
  B5619:
    begin D.Step(5682); goto B5682 end;
  B5621:
    PC := 5623;
    D.Enter(32,D.Frame^);
    Exit;
  B5623:
    begin D.Step(5682); goto B5682 end;
  B5625:
    PC := 5627;
    D.Enter(38,D.Frame^);
    Exit;
  B5627:
    begin D.Step(5682); goto B5682 end;
  B5629:
    PC := 5632;
    D.Invoke(D.Target(8),8);
    Exit;
  B5632:
    begin D.Step(5682); goto B5682 end;
  B5634:
    PC := 5637;
    D.Invoke(D.Target(8),7);
    Exit;
  B5637:
    begin D.Step(5682); goto B5682 end;
  B5639:
    PC := 5642;
    D.Invoke(D.Target(8),9);
    Exit;
  B5642:
    begin D.Step(5682); goto B5682 end;
  B5644:
    PC := 5647;
    D.Invoke(D.Target(8),4);
    Exit;
  B5647:
    begin D.Step(5682); goto B5682 end;
  B5649:
    PC := 5652;
    D.Invoke(D.Target(8),5);
    Exit;
  B5652:
    begin D.Step(5682); goto B5682 end;
  B5654:
    PC := 5657;
    D.Invoke(D.Target(8),6);
    Exit;
  B5657:
    begin D.Step(5682); goto B5682 end;
  B5659:
    PC := 5662;
    D.Invoke(D.Target(8),10);
    Exit;
  B5662:
    D.Words[D.ExternalAddress(D.Target(5),8)] := 42;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5669:
    v1 := D.Argument();
    begin D.Step(5670); goto B5670 end;
  B5670:
    PC := 5673;
    D.Invoke(D.Target(5),5);
    Exit;
  B5673:
    v1 := D.Words[D.Global(10)];
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.ExternalAddress(D.Target(5),8)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5682:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B5684, B5694, B5696, B5698, B5703, B5706, B5707, B5715, B5716, B5723, B5726, B5731, B5734, B5735, B5740, B5751, B5754, B5758, B5762, B5763, B5768, B5773, B5775, B5779, B5783, B5784, B5786, B5788, B5790, B5792, B5795, B5800, B5804, B5806, B5807, B5812, B5815;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5684: goto B5684;
      5694: goto B5694;
      5696: goto B5696;
      5698: goto B5698;
      5703: goto B5703;
      5706: goto B5706;
      5707: goto B5707;
      5715: goto B5715;
      5716: goto B5716;
      5723: goto B5723;
      5726: goto B5726;
      5731: goto B5731;
      5734: goto B5734;
      5735: goto B5735;
      5740: goto B5740;
      5751: goto B5751;
      5754: goto B5754;
      5758: goto B5758;
      5762: goto B5762;
      5763: goto B5763;
      5768: goto B5768;
      5773: goto B5773;
      5775: goto B5775;
      5779: goto B5779;
      5783: goto B5783;
      5784: goto B5784;
      5786: goto B5786;
      5788: goto B5788;
      5790: goto B5790;
      5792: goto B5792;
      5795: goto B5795;
      5800: goto B5800;
      5804: goto B5804;
      5806: goto B5806;
      5807: goto B5807;
      5812: goto B5812;
      5815: goto B5815;
    else D.Trap('invalid continuation') end;
  B5684:
    D.Reserve(1);
    v1 := D.Pool()+80;
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(0);
    PC := 5694;
    D.Invoke(D.Target(11),14);
    Exit;
  B5694:
    PC := 5696;
    D.Enter(26,D.Frame^);
    Exit;
  B5696:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5707); goto B5707 end else begin D.Step(5698); goto B5698 end;
  B5698:
    v1 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5703;
    D.Enter(9,D.Frame^);
    Exit;
  B5703:
    PC := 5706;
    D.Invoke(D.Target(11),43);
    Exit;
  B5706:
    D.ReturnFrame();
    Exit;
  B5707:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(5716); goto B5716 end else begin D.Step(5715); goto B5715 end;
  B5715:
    D.ReturnFrame();
    Exit;
  B5716:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 11);
    if v2=0 then begin D.Step(5735); goto B5735 end else begin D.Step(5723); goto B5723 end;
  B5723:
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.Step(5731); goto B5731 end else begin D.Step(5726); goto B5726 end;
  B5726:
    D.ResultWord(36);
    PC := 5731;
    D.Invoke(D.Target(5),9);
    Exit;
  B5731:
    PC := 5734;
    D.Invoke(D.Target(7),6);
    Exit;
  B5734:
    D.ReturnFrame();
    Exit;
  B5735:
    v1 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5740;
    D.Enter(9,D.Frame^);
    Exit;
  B5740:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := LongInt(Int64(v1) - (37));
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5806); goto B5806 end else begin D.Step(5751); goto B5751 end;
  B5751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5754:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5763); goto B5763 end else begin D.Step(5758); goto B5758 end;
  B5758:
    D.ResultWord(2);
    PC := 5762;
    D.Invoke(D.Target(5),9);
    Exit;
  B5762:
    D.ReturnFrame();
    Exit;
  B5763:
    v1 := D.ExternalWord(D.Target(5),7);
    if v1=0 then begin D.Step(5812); goto B5812 end else begin D.Step(5768); goto B5768 end;
  B5768:
    D.ResultWord(26);
    PC := 5773;
    D.Invoke(D.Target(5),9);
    Exit;
  B5773:
    begin D.Step(5812); goto B5812 end;
  B5775:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5812); goto B5812 end else begin D.Step(5779); goto B5779 end;
  B5779:
    D.ResultWord(2);
    PC := 5783;
    D.Invoke(D.Target(5),9);
    Exit;
  B5783:
    D.ReturnFrame();
    Exit;
  B5784:
    PC := 5786;
    D.Enter(31,D.Frame^);
    Exit;
  B5786:
    begin D.Step(5812); goto B5812 end;
  B5788:
    PC := 5790;
    D.Enter(29,D.Frame^);
    Exit;
  B5790:
    begin D.Step(5812); goto B5812 end;
  B5792:
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.Step(5800); goto B5800 end else begin D.Step(5795); goto B5795 end;
  B5795:
    D.ResultWord(29);
    PC := 5800;
    D.Invoke(D.Target(5),9);
    Exit;
  B5800:
    D.Words[D.Global(2)] := 1;
    PC := 5804;
    D.Enter(25,D.Frame^);
    Exit;
  B5804:
    begin D.Step(5812); goto B5812 end;
  B5806:
    v1 := D.Argument();
    begin D.Step(5807); goto B5807 end;
  B5807:
    D.ResultWord(41);
    PC := 5812;
    D.Invoke(D.Target(5),9);
    Exit;
  B5812:
    PC := 5815;
    D.Invoke(D.Target(11),43);
    Exit;
  B5815:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B5816;
  begin
    case PC of
      5816: goto B5816;
    else D.Trap('invalid continuation') end;
  B5816:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B5827;
  begin
    case PC of
      5827: goto B5827;
    else D.Trap('invalid continuation') end;
  B5827:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    156..156: Routine11;
    169..336: Routine12;
    337..396: Routine13;
    397..463: Routine14;
    464..613: Routine15;
    614..758: Routine16;
    759..927: Routine17;
    928..976: Routine18;
    977..1063: Routine19;
    1064..1141: Routine20;
    1145..1582: Routine2;
    1584..1884: Routine21;
    1886..1932: Routine22;
    1934..1934: Routine4;
    1941..2072: Routine23;
    2073..2188: Routine24;
    2189..2257: Routine25;
    2258..2607: Routine27;
    2611..2824: Routine27_1;
    2825..2903: Routine28;
    2904..3337: Routine29;
    3342..3434: Routine29_1;
    3435..3883: Routine31;
    3889..4297: Routine31_1;
    4299..4431: Routine31_2;
    4432..4613: Routine30;
    4614..4810: Routine32;
    4811..5094: Routine33;
    5095..5305: Routine34;
    5306..5395: Routine35;
    5396..5526: Routine36;
    5527..5530: Routine37;
    5531..5534: Routine38;
    5535..5682: Routine26;
    5684..5815: Routine1;
    5816..5816: Routine6;
    5827..5827: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
