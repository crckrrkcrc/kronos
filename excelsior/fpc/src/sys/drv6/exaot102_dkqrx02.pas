unit ExAot102_DKqRX02;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv6/DKqRX02.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init102(var Image: TCodeModule);
procedure Run102(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init102(var Image: TCodeModule);
  const DataBytes: array[0..251] of Byte = (
    68,75,113,82,88,48,50,0,127,8,0,0,145,8,0,0,163,8,0,0,127,9,0,0,140,9,0,0,154,9,0,0,
    123,10,0,0,119,10,0,0,119,10,0,0,109,10,0,0,112,10,0,0,119,10,0,0,119,10,0,0,119,10,0,0,
    115,10,0,0,119,10,0,0,123,10,0,0,119,10,0,0,119,10,0,0,123,10,0,0,123,10,0,0,163,10,0,0,
    172,10,0,0,189,10,0,0,214,10,0,0,114,120,48,0,0,0,0,0,114,120,49,0,114,120,48,0,114,120,48,32,
    114,120,49,0,185,11,0,0,80,0,0,0,58,3,0,0,240,3,0,0,124,4,0,0,158,7,0,0,101,8,0,0,
    196,8,0,0,240,8,0,0,28,9,0,0,66,9,0,0,92,9,0,0,162,9,0,0,234,9,0,0,55,10,0,0,
    88,10,0,0,252,10,0,0,124,10,0,0,17,11,0,0,98,11,0,0,10,0,0,0,4,0,0,0,9,0,0,0,
    4,0,0,0,8,0,0,0,32,0,0,0,5,0,0,0,4,0,0,0,2,0,0,0,2,0,0,0);

  begin with Image do begin
    Name := 'DKqRX02'; Path := Name+'.pas';
    Pool := 33; Procs := 20; Code := Procs;
    Multi := 5; Extra := 46;
    Globals := 32; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 46;
    Imports[2].Target := 56;
    Imports[3].Target := 58;
    Imports[4].Target := 50;
    Imports[5].Target := 0;
    Imports[6].Target := 55;
  end end;

procedure Run102(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B80, B101, B107, B119, B127, B140, B148, B158, B166, B177, B191, B199, B205, B211, B219, B222, B230, B237, B245, B255, B263, B274, B282, B296, B304, B311, B319, B329, B337, B348, B356, B370, B378, B385, B393, B403, B411, B422, B430, B444, B452, B459, B467, B477, B485, B496, B504, B518, B526, B533, B541, B551, B559, B570, B578, B592, B600, B607, B615, B625, B633, B644, B652, B666, B674, B681, B689, B699, B707, B718, B726, B740, B748, B755, B763, B773, B781, B792, B800, B821;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      80: goto B80;
      101: goto B101;
      107: goto B107;
      119: goto B119;
      127: goto B127;
      140: goto B140;
      148: goto B148;
      158: goto B158;
      166: goto B166;
      177: goto B177;
      191: goto B191;
      199: goto B199;
      205: goto B205;
      211: goto B211;
      219: goto B219;
      222: goto B222;
      230: goto B230;
      237: goto B237;
      245: goto B245;
      255: goto B255;
      263: goto B263;
      274: goto B274;
      282: goto B282;
      296: goto B296;
      304: goto B304;
      311: goto B311;
      319: goto B319;
      329: goto B329;
      337: goto B337;
      348: goto B348;
      356: goto B356;
      370: goto B370;
      378: goto B378;
      385: goto B385;
      393: goto B393;
      403: goto B403;
      411: goto B411;
      422: goto B422;
      430: goto B430;
      444: goto B444;
      452: goto B452;
      459: goto B459;
      467: goto B467;
      477: goto B477;
      485: goto B485;
      496: goto B496;
      504: goto B504;
      518: goto B518;
      526: goto B526;
      533: goto B533;
      541: goto B541;
      551: goto B551;
      559: goto B559;
      570: goto B570;
      578: goto B578;
      592: goto B592;
      600: goto B600;
      607: goto B607;
      615: goto B615;
      625: goto B625;
      633: goto B633;
      644: goto B644;
      652: goto B652;
      666: goto B666;
      674: goto B674;
      681: goto B681;
      689: goto B689;
      699: goto B699;
      707: goto B707;
      718: goto B718;
      726: goto B726;
      740: goto B740;
      748: goto B748;
      755: goto B755;
      763: goto B763;
      773: goto B773;
      781: goto B781;
      792: goto B792;
      800: goto B800;
      821: goto B821;
    else D.Trap('invalid continuation') end;
  B80:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Ports[Word(32572)] := 0;
    v1 := D.Ports[Word(32572)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(107); goto B107 end else begin D.Step(101); goto B101 end;
  B101:
    D.ResultWord(-2147352575);
    D.ReturnFrame();
    Exit;
  B107:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := v1 and not (2);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := v2 and not (1);
    D.Words[D.Check(D.Frame^+13)] := v3;
    D.ResultWord(32);
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(119); goto B119 end else begin D.Step(127); goto B127 end;
  B127:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(71) + (v3));
    D.Ports[Word(32572)] := v4;
    D.ResultWord(128);
    begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(140); goto B140 end else begin D.Step(148); goto B148 end;
  B148:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Ports[Word(32573)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Mask^ := v3;
    D.ResultWord(128);
    begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(158); goto B158 end else begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Ports[Word(32573)] := v2;
    v3 := D.Global(7);
    v4 := D.Global(6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 177;
    D.TransferProcess();
    Exit;
  B177:
    v1 := D.Ports[Word(32572)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Ports[Word(32572)] := 0;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Mask^ := v2;
    D.ResultWord(32);
    begin D.Step(191); goto B191 end;
  B191:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(191); goto B191 end else begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord((Cardinal(15)<32) and Odd(Cardinal(v2) shr (15 and 31)));
    if v3=0 then begin D.Step(211); goto B211 end else begin D.Step(205); goto B205 end;
  B205:
    D.Words[D.Check(D.Frame^+10)] := -2143289343;
    begin D.Step(211); goto B211 end;
  B211:
    D.Ports[Word(32572)] := 3;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.ResultWord(v1);
    begin D.Step(219); goto B219 end;
  B219:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(128);
    begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(222); goto B222 end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(237); goto B237 end else begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(255); goto B255 end;
  B255:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(255); goto B255 end else begin D.Step(263); goto B263 end;
  B263:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(274); goto B274 end;
  B274:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(274); goto B274 end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Argument();
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    D.ResultWord(v8);
    D.ResultWord(128);
    begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(296); goto B296 end else begin D.Step(304); goto B304 end;
  B304:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(311); goto B311 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(329); goto B329 end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(348); goto B348 end;
  B348:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(348); goto B348 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Argument();
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    D.ResultWord(v8);
    D.ResultWord(128);
    begin D.Step(370); goto B370 end;
  B370:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(370); goto B370 end else begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(385); goto B385 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(403); goto B403 end else begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(422); goto B422 end else begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Argument();
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    D.ResultWord(v8);
    D.ResultWord(128);
    begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(444); goto B444 end else begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(459); goto B459 end else begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(477); goto B477 end else begin D.Step(485); goto B485 end;
  B485:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(496); goto B496 end else begin D.Step(504); goto B504 end;
  B504:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Argument();
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    D.ResultWord(v8);
    D.ResultWord(128);
    begin D.Step(518); goto B518 end;
  B518:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(518); goto B518 end else begin D.Step(526); goto B526 end;
  B526:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(533); goto B533 end else begin D.Step(541); goto B541 end;
  B541:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(551); goto B551 end;
  B551:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(551); goto B551 end else begin D.Step(559); goto B559 end;
  B559:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(570); goto B570 end else begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Argument();
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    D.ResultWord(v8);
    D.ResultWord(128);
    begin D.Step(592); goto B592 end;
  B592:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(592); goto B592 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(607); goto B607 end else begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(625); goto B625 end;
  B625:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(625); goto B625 end else begin D.Step(633); goto B633 end;
  B633:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(644); goto B644 end else begin D.Step(652); goto B652 end;
  B652:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Argument();
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    D.ResultWord(v8);
    D.ResultWord(128);
    begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(666); goto B666 end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(681); goto B681 end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(699); goto B699 end else begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(718); goto B718 end else begin D.Step(726); goto B726 end;
  B726:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Argument();
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    D.ResultWord(v8);
    D.ResultWord(128);
    begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(740); goto B740 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(755); goto B755 end;
  B755:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(755); goto B755 end else begin D.Step(763); goto B763 end;
  B763:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(773); goto B773 end else begin D.Step(781); goto B781 end;
  B781:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(792); goto B792 end else begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Argument();
    v2 := D.Ports[Word(32573)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Argument();
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := Ord(v10 = 4);
    D.ResultWord(v8);
    if v11=0 then begin D.Step(219); goto B219 end else begin D.Step(821); goto B821 end;
  B821:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B826, B845, B851, B868, B874, B879, B885, B891, B897, B904, B910, B916, B925, B933, B947, B952, B961, B965, B968, B972, B986, B994, B999, B1006;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      826: goto B826;
      845: goto B845;
      851: goto B851;
      868: goto B868;
      874: goto B874;
      879: goto B879;
      885: goto B885;
      891: goto B891;
      897: goto B897;
      904: goto B904;
      910: goto B910;
      916: goto B916;
      925: goto B925;
      933: goto B933;
      947: goto B947;
      952: goto B952;
      961: goto B961;
      965: goto B965;
      968: goto B968;
      972: goto B972;
      986: goto B986;
      994: goto B994;
      999: goto B999;
      1006: goto B1006;
    else D.Trap('invalid continuation') end;
  B826:
    D.SaveValues();
    D.Reserve(12);
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Ports[Word(32572)] := 0;
    v1 := D.Ports[Word(32572)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(851); goto B851 end else begin D.Step(845); goto B845 end;
  B845:
    D.ResultWord(-2147352575);
    D.ReturnFrame();
    Exit;
  B851:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := KronosDivide(v3,26,kdMod);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := KronosDivide(v5,26,kdDiv);
    D.Words[D.Check(D.Frame^+15)] := v6;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(868); goto B868 end;
  B868:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1006); goto B1006 end else begin D.Step(874); goto B874 end;
  B874:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(999); goto B999 end else begin D.Step(885); goto B885 end;
  B885:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(999); goto B999 end else begin D.Step(891); goto B891 end;
  B891:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 < 26);
    if v2=0 then begin D.Step(994); goto B994 end else begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(994); goto B994 end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(994); goto B994 end else begin D.Step(916); goto B916 end;
  B916:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v4) shr (v1 and 31)));
    if v5=0 then begin D.Step(986); goto B986 end else begin D.Step(925); goto B925 end;
  B925:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(972); goto B972 end else begin D.Step(933); goto B933 end;
  B933:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 947;
    D.Enter(1,D.Frame^);
    Exit;
  B947:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(961); goto B961 end else begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(968); goto B968 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(968); goto B968 end else begin D.Step(965); goto B965 end;
  B965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(968); goto B968 end;
  B968:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(972); goto B972 end;
  B972:
    v1 := D.Check(D.Frame^+20);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(897); goto B897 end;
  B986:
    v1 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(897); goto B897 end;
  B994:
    v1 := D.Check(D.Frame^+16);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(879); goto B879 end;
  B999:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(868); goto B868 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1008, B1029, B1035, B1052, B1060, B1073, B1081, B1091, B1099, B1110, B1124, B1132, B1138, B1144;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1008: goto B1008;
      1029: goto B1029;
      1035: goto B1035;
      1052: goto B1052;
      1060: goto B1060;
      1073: goto B1073;
      1081: goto B1081;
      1091: goto B1091;
      1099: goto B1099;
      1110: goto B1110;
      1124: goto B1124;
      1132: goto B1132;
      1138: goto B1138;
      1144: goto B1144;
    else D.Trap('invalid continuation') end;
  B1008:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Ports[Word(32572)] := 0;
    v4 := D.Ports[Word(32572)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1029); goto B1029 end;
  B1029:
    D.ResultWord(-2147352575);
    D.ReturnFrame();
    Exit;
  B1035:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := v1 and not (2);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := v2 and not (1);
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Ports[Word(32572)] := 0;
    D.ResultWord(32);
    begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1052); goto B1052 end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(71) + (v3));
    D.Ports[Word(32572)] := v4;
    D.ResultWord(128);
    begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1081); goto B1081 end;
  B1081:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Ports[Word(32573)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v3;
    D.ResultWord(128);
    begin D.Step(1091); goto B1091 end;
  B1091:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1099); goto B1099 end;
  B1099:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Ports[Word(32573)] := v2;
    v3 := D.Global(7);
    v4 := D.Global(6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1110;
    D.TransferProcess();
    Exit;
  B1110:
    v1 := D.Ports[Word(32572)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Ports[Word(32572)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Mask^ := v2;
    D.ResultWord(32);
    begin D.Step(1124); goto B1124 end;
  B1124:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1132); goto B1132 end;
  B1132:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord((Cardinal(15)<32) and Odd(Cardinal(v2) shr (15 and 31)));
    if v3=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1138); goto B1138 end;
  B1138:
    D.Words[D.Check(D.Frame^+12)] := -2145386495;
    begin D.Step(1144); goto B1144 end;
  B1144:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1148, B1165, B1171, B1173, B1181, B1200, B1223, B1231, B1237, B1245, B1251, B1259, B1265, B1273, B1302, B1310, B1316, B1324, B1330, B1338, B1344, B1352, B1381, B1389, B1395, B1403, B1409, B1417, B1423, B1431, B1460, B1468, B1474, B1482, B1488, B1496, B1502, B1510, B1539, B1547, B1553, B1561, B1567, B1575, B1581, B1589, B1618, B1626, B1632, B1640, B1646, B1654, B1660, B1668, B1697, B1705, B1711, B1719, B1725, B1733, B1739, B1747, B1776, B1784, B1790, B1798, B1804, B1812, B1818, B1826, B1842, B1854, B1862, B1875, B1883, B1893, B1901, B1912, B1926, B1934, B1942, B1948;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1148: goto B1148;
      1165: goto B1165;
      1171: goto B1171;
      1173: goto B1173;
      1181: goto B1181;
      1200: goto B1200;
      1223: goto B1223;
      1231: goto B1231;
      1237: goto B1237;
      1245: goto B1245;
      1251: goto B1251;
      1259: goto B1259;
      1265: goto B1265;
      1273: goto B1273;
      1302: goto B1302;
      1310: goto B1310;
      1316: goto B1316;
      1324: goto B1324;
      1330: goto B1330;
      1338: goto B1338;
      1344: goto B1344;
      1352: goto B1352;
      1381: goto B1381;
      1389: goto B1389;
      1395: goto B1395;
      1403: goto B1403;
      1409: goto B1409;
      1417: goto B1417;
      1423: goto B1423;
      1431: goto B1431;
      1460: goto B1460;
      1468: goto B1468;
      1474: goto B1474;
      1482: goto B1482;
      1488: goto B1488;
      1496: goto B1496;
      1502: goto B1502;
      1510: goto B1510;
      1539: goto B1539;
      1547: goto B1547;
      1553: goto B1553;
      1561: goto B1561;
      1567: goto B1567;
      1575: goto B1575;
      1581: goto B1581;
      1589: goto B1589;
      1618: goto B1618;
      1626: goto B1626;
      1632: goto B1632;
      1640: goto B1640;
      1646: goto B1646;
      1654: goto B1654;
      1660: goto B1660;
      1668: goto B1668;
      1697: goto B1697;
      1705: goto B1705;
      1711: goto B1711;
      1719: goto B1719;
      1725: goto B1725;
      1733: goto B1733;
      1739: goto B1739;
      1747: goto B1747;
      1776: goto B1776;
      1784: goto B1784;
      1790: goto B1790;
      1798: goto B1798;
      1804: goto B1804;
      1812: goto B1812;
      1818: goto B1818;
      1826: goto B1826;
      1842: goto B1842;
      1854: goto B1854;
      1862: goto B1862;
      1875: goto B1875;
      1883: goto B1883;
      1893: goto B1893;
      1901: goto B1901;
      1912: goto B1912;
      1926: goto B1926;
      1934: goto B1934;
      1942: goto B1942;
      1948: goto B1948;
    else D.Trap('invalid continuation') end;
  B1148:
    D.SaveValues();
    D.Reserve(4);
    D.Ports[Word(32572)] := 0;
    v1 := D.Ports[Word(32572)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(1171); goto B1171 end else begin D.Step(1165); goto B1165 end;
  B1165:
    D.ResultWord(-2147352575);
    D.ReturnFrame();
    Exit;
  B1171:
    D.ResultWord(32);
    begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1181); goto B1181 end;
  B1181:
    v1 := D.Argument();
    D.Ports[Word(32572)] := 1;
    v2 := D.Mask^;
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := v2 and not (2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := v3 and not (1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.ResultWord(v5);
    begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    D.Store(v3);
    v4 := LongInt(RolDWord(Cardinal(v3),8 and 31));
    D.Store(v4);
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    D.Store(v5);
    v6 := LongInt(RolDWord(Cardinal(v5),8 and 31));
    D.Store(v6);
    D.ResultWord(32573);
    D.ResultWord(128);
    begin D.Step(1223); goto B1223 end;
  B1223:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1223); goto B1223 end else begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1237); goto B1237 end;
  B1237:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1237); goto B1237 end else begin D.Step(1245); goto B1245 end;
  B1245:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1251); goto B1251 end;
  B1251:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1259); goto B1259 end;
  B1259:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1265); goto B1265 end else begin D.Step(1273); goto B1273 end;
  B1273:
    v1 := D.Argument();
    v2 := D.Take();
    v3 := D.Argument();
    D.Ports[Word(v3)] := v2;
    v4 := D.Take();
    v5 := LongInt(Int64(v4) + (1));
    D.Store(v5);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    D.Store(v7);
    v8 := LongInt(RolDWord(Cardinal(v7),8 and 31));
    D.Store(v8);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    D.Store(v9);
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    D.Store(v10);
    D.ResultWord(32573);
    D.ResultWord(128);
    begin D.Step(1302); goto B1302 end;
  B1302:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1302); goto B1302 end else begin D.Step(1310); goto B1310 end;
  B1310:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1316); goto B1316 end else begin D.Step(1324); goto B1324 end;
  B1324:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1330); goto B1330 end;
  B1330:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1330); goto B1330 end else begin D.Step(1338); goto B1338 end;
  B1338:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1352); goto B1352 end;
  B1352:
    v1 := D.Argument();
    v2 := D.Take();
    v3 := D.Argument();
    D.Ports[Word(v3)] := v2;
    v4 := D.Take();
    v5 := LongInt(Int64(v4) + (1));
    D.Store(v5);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    D.Store(v7);
    v8 := LongInt(RolDWord(Cardinal(v7),8 and 31));
    D.Store(v8);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    D.Store(v9);
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    D.Store(v10);
    D.ResultWord(32573);
    D.ResultWord(128);
    begin D.Step(1381); goto B1381 end;
  B1381:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1381); goto B1381 end else begin D.Step(1389); goto B1389 end;
  B1389:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1395); goto B1395 end;
  B1395:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1395); goto B1395 end else begin D.Step(1403); goto B1403 end;
  B1403:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1409); goto B1409 end;
  B1409:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1409); goto B1409 end else begin D.Step(1417); goto B1417 end;
  B1417:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.Argument();
    v2 := D.Take();
    v3 := D.Argument();
    D.Ports[Word(v3)] := v2;
    v4 := D.Take();
    v5 := LongInt(Int64(v4) + (1));
    D.Store(v5);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    D.Store(v7);
    v8 := LongInt(RolDWord(Cardinal(v7),8 and 31));
    D.Store(v8);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    D.Store(v9);
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    D.Store(v10);
    D.ResultWord(32573);
    D.ResultWord(128);
    begin D.Step(1460); goto B1460 end;
  B1460:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1460); goto B1460 end else begin D.Step(1468); goto B1468 end;
  B1468:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1474); goto B1474 end else begin D.Step(1482); goto B1482 end;
  B1482:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1488); goto B1488 end;
  B1488:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1488); goto B1488 end else begin D.Step(1496); goto B1496 end;
  B1496:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1502); goto B1502 end;
  B1502:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1502); goto B1502 end else begin D.Step(1510); goto B1510 end;
  B1510:
    v1 := D.Argument();
    v2 := D.Take();
    v3 := D.Argument();
    D.Ports[Word(v3)] := v2;
    v4 := D.Take();
    v5 := LongInt(Int64(v4) + (1));
    D.Store(v5);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    D.Store(v7);
    v8 := LongInt(RolDWord(Cardinal(v7),8 and 31));
    D.Store(v8);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    D.Store(v9);
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    D.Store(v10);
    D.ResultWord(32573);
    D.ResultWord(128);
    begin D.Step(1539); goto B1539 end;
  B1539:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1539); goto B1539 end else begin D.Step(1547); goto B1547 end;
  B1547:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1553); goto B1553 end;
  B1553:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1553); goto B1553 end else begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1567); goto B1567 end;
  B1567:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1575); goto B1575 end;
  B1575:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1581); goto B1581 end;
  B1581:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1581); goto B1581 end else begin D.Step(1589); goto B1589 end;
  B1589:
    v1 := D.Argument();
    v2 := D.Take();
    v3 := D.Argument();
    D.Ports[Word(v3)] := v2;
    v4 := D.Take();
    v5 := LongInt(Int64(v4) + (1));
    D.Store(v5);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    D.Store(v7);
    v8 := LongInt(RolDWord(Cardinal(v7),8 and 31));
    D.Store(v8);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    D.Store(v9);
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    D.Store(v10);
    D.ResultWord(32573);
    D.ResultWord(128);
    begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1618); goto B1618 end else begin D.Step(1626); goto B1626 end;
  B1626:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1632); goto B1632 end;
  B1632:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1632); goto B1632 end else begin D.Step(1640); goto B1640 end;
  B1640:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1646); goto B1646 end else begin D.Step(1654); goto B1654 end;
  B1654:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1660); goto B1660 end;
  B1660:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1660); goto B1660 end else begin D.Step(1668); goto B1668 end;
  B1668:
    v1 := D.Argument();
    v2 := D.Take();
    v3 := D.Argument();
    D.Ports[Word(v3)] := v2;
    v4 := D.Take();
    v5 := LongInt(Int64(v4) + (1));
    D.Store(v5);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    D.Store(v7);
    v8 := LongInt(RolDWord(Cardinal(v7),8 and 31));
    D.Store(v8);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    D.Store(v9);
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    D.Store(v10);
    D.ResultWord(32573);
    D.ResultWord(128);
    begin D.Step(1697); goto B1697 end;
  B1697:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1697); goto B1697 end else begin D.Step(1705); goto B1705 end;
  B1705:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1711); goto B1711 end;
  B1711:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1719); goto B1719 end;
  B1719:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1725); goto B1725 end;
  B1725:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1725); goto B1725 end else begin D.Step(1733); goto B1733 end;
  B1733:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1739); goto B1739 end;
  B1739:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1739); goto B1739 end else begin D.Step(1747); goto B1747 end;
  B1747:
    v1 := D.Argument();
    v2 := D.Take();
    v3 := D.Argument();
    D.Ports[Word(v3)] := v2;
    v4 := D.Take();
    v5 := LongInt(Int64(v4) + (1));
    D.Store(v5);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    D.Store(v7);
    v8 := LongInt(RolDWord(Cardinal(v7),8 and 31));
    D.Store(v8);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    D.Store(v9);
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    D.Store(v10);
    D.ResultWord(32573);
    D.ResultWord(128);
    begin D.Step(1776); goto B1776 end;
  B1776:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1776); goto B1776 end else begin D.Step(1784); goto B1784 end;
  B1784:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1790); goto B1790 end;
  B1790:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1790); goto B1790 end else begin D.Step(1798); goto B1798 end;
  B1798:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1804); goto B1804 end;
  B1804:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1804); goto B1804 end else begin D.Step(1812); goto B1812 end;
  B1812:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Take();
    D.Ports[Word(v2)] := v3;
    D.ResultWord(v2);
    D.ResultWord(128);
    begin D.Step(1818); goto B1818 end;
  B1818:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1818); goto B1818 end else begin D.Step(1826); goto B1826 end;
  B1826:
    v1 := D.Argument();
    v2 := D.Take();
    v3 := D.Argument();
    D.Ports[Word(v3)] := v2;
    v4 := D.Take();
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := Ord(v7 = 4);
    D.ResultWord(v5);
    if v8=0 then begin D.Step(1200); goto B1200 end else begin D.Step(1842); goto B1842 end;
  B1842:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v2;
    D.Ports[Word(32572)] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Mask^ := v3;
    D.ResultWord(32);
    begin D.Step(1854); goto B1854 end;
  B1854:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1854); goto B1854 end else begin D.Step(1862); goto B1862 end;
  B1862:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(69) + (v3));
    D.Ports[Word(32572)] := v4;
    D.ResultWord(128);
    begin D.Step(1875); goto B1875 end;
  B1875:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1875); goto B1875 end else begin D.Step(1883); goto B1883 end;
  B1883:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Ports[Word(32573)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v3;
    D.ResultWord(128);
    begin D.Step(1893); goto B1893 end;
  B1893:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1901); goto B1901 end;
  B1901:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Ports[Word(32573)] := v2;
    v3 := D.Global(7);
    v4 := D.Global(6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1912;
    D.TransferProcess();
    Exit;
  B1912:
    v1 := D.Ports[Word(32572)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Ports[Word(32572)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Mask^ := v2;
    D.ResultWord(32);
    begin D.Step(1926); goto B1926 end;
  B1926:
    v1 := D.Argument();
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    D.ResultWord(v1);
    if v3=0 then begin D.Step(1926); goto B1926 end else begin D.Step(1934); goto B1934 end;
  B1934:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord((Cardinal(15)<32) and Odd(Cardinal(v3) shr (15 and 31)));
    if v4=0 then begin D.Step(1948); goto B1948 end else begin D.Step(1942); goto B1942 end;
  B1942:
    D.ResultWord(-2143289343);
    D.ReturnFrame();
    Exit;
  B1948:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1950, B1972, B1978, B1996, B2002, B2009, B2015, B2021, B2027, B2034, B2040, B2046, B2055, B2063, B2069, B2072, B2087, B2092, B2101, B2105, B2109, B2113, B2127, B2135, B2140, B2147;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1950: goto B1950;
      1972: goto B1972;
      1978: goto B1978;
      1996: goto B1996;
      2002: goto B2002;
      2009: goto B2009;
      2015: goto B2015;
      2021: goto B2021;
      2027: goto B2027;
      2034: goto B2034;
      2040: goto B2040;
      2046: goto B2046;
      2055: goto B2055;
      2063: goto B2063;
      2069: goto B2069;
      2072: goto B2072;
      2087: goto B2087;
      2092: goto B2092;
      2101: goto B2101;
      2105: goto B2105;
      2109: goto B2109;
      2113: goto B2113;
      2127: goto B2127;
      2135: goto B2135;
      2140: goto B2140;
      2147: goto B2147;
    else D.Trap('invalid continuation') end;
  B1950:
    D.SaveValues();
    D.Reserve(14);
    D.Words[D.Check(D.Frame^+23)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Ports[Word(32572)] := 0;
    v1 := D.Ports[Word(32572)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(1978); goto B1978 end else begin D.Step(1972); goto B1972 end;
  B1972:
    D.ResultWord(-2147352575);
    D.ReturnFrame();
    Exit;
  B1978:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := KronosDivide(v3,26,kdMod);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := KronosDivide(v5,26,kdDiv);
    D.Words[D.Check(D.Frame^+16)] := v6;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(1996); goto B1996 end;
  B1996:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2147); goto B2147 end else begin D.Step(2002); goto B2002 end;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(2009); goto B2009 end;
  B2009:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2140); goto B2140 end else begin D.Step(2015); goto B2015 end;
  B2015:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2140); goto B2140 end else begin D.Step(2021); goto B2021 end;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    begin D.Step(2027); goto B2027 end;
  B2027:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 < 26);
    if v2=0 then begin D.Step(2135); goto B2135 end else begin D.Step(2034); goto B2034 end;
  B2034:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2135); goto B2135 end else begin D.Step(2040); goto B2040 end;
  B2040:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2135); goto B2135 end else begin D.Step(2046); goto B2046 end;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v4) shr (v1 and 31)));
    if v5=0 then begin D.Step(2127); goto B2127 end else begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2113); goto B2113 end else begin D.Step(2063); goto B2063 end;
  B2063:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2072); goto B2072 end else begin D.Step(2069); goto B2069 end;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    begin D.Step(2072); goto B2072 end;
  B2072:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 2087;
    D.Enter(4,D.Frame^);
    Exit;
  B2087:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2101); goto B2101 end else begin D.Step(2092); goto B2092 end;
  B2092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(2109); goto B2109 end;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2109); goto B2109 end else begin D.Step(2105); goto B2105 end;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(2109); goto B2109 end;
  B2109:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(2113); goto B2113 end;
  B2113:
    v1 := D.Check(D.Frame^+21);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+19);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(2027); goto B2027 end;
  B2127:
    v1 := D.Check(D.Frame^+19);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(2027); goto B2027 end;
  B2135:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2009); goto B2009 end;
  B2140:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Check(D.Frame^+16);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1996); goto B1996 end;
  B2147:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2149, B2155, B2172, B2175, B2187, B2193, B2205, B2211, B2216, B2220, B2224, B2237, B2242;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2149: goto B2149;
      2155: goto B2155;
      2172: goto B2172;
      2175: goto B2175;
      2187: goto B2187;
      2193: goto B2193;
      2205: goto B2205;
      2211: goto B2211;
      2216: goto B2216;
      2220: goto B2220;
      2224: goto B2224;
      2237: goto B2237;
      2242: goto B2242;
    else D.Trap('invalid continuation') end;
  B2149:
    D.Reserve(1);
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2155); goto B2155 end;
  B2155:
    D.Ports[Word(32572)] := 0;
    v1 := D.Mask^;
    v2 := v1 or (1);
    D.Mask^ := v2;
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=2));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(2220); goto B2220 end else begin D.Step(2172); goto B2172 end;
  B2172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2175:
    v1 := D.Words[D.Global(14)];
    D.Store(v1);
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Global(16)];
    v5 := D.Global(23);
    v6 := D.Global(18);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2187;
    D.Enter(2,D.Frame^);
    Exit;
  B2187:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    begin D.Step(2224); goto B2224 end;
  B2193:
    v1 := D.Words[D.Global(14)];
    D.Store(v1);
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Global(16)];
    v5 := D.Global(22);
    v6 := D.Global(18);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2205;
    D.Enter(5,D.Frame^);
    Exit;
  B2205:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    begin D.Step(2224); goto B2224 end;
  B2211:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2216;
    D.Enter(3,D.Frame^);
    Exit;
  B2216:
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    begin D.Step(2224); goto B2224 end;
  B2220:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2224:
    v1 := D.Mask^;
    v2 := v1 and not (1);
    D.Mask^ := v2;
    D.Ports[Word(32572)] := 0;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    PC := 2237;
    D.Invoke(D.Target(2),12);
    Exit;
  B2237:
    v1 := D.Global(7);
    v2 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2242;
    D.TransferProcess();
    Exit;
  B2242:
    begin D.Step(2155); goto B2155 end;
  end;
  procedure Routine7;
  label B2244, B2269, B2274, B2278, B2283;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2244: goto B2244;
      2269: goto B2269;
      2274: goto B2274;
      2278: goto B2278;
      2283: goto B2283;
    else D.Trap('invalid continuation') end;
  B2244:
    v1 := D.Argument();
    D.Store(v1);
    D.Words[D.Global(13)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Global(20)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Global(16)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Global(15)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Global(14)] := v9;
    D.Words[D.Global(19)] := 0;
    v10 := D.Global(6);
    v11 := D.Global(7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 2269;
    D.TransferProcess();
    Exit;
  B2269:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2274;
    D.Invoke(D.Target(2),16);
    Exit;
  B2274:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2278); goto B2278 end;
  B2278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B2283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B2288, B2313, B2318, B2322, B2327;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2288: goto B2288;
      2313: goto B2313;
      2318: goto B2318;
      2322: goto B2322;
      2327: goto B2327;
    else D.Trap('invalid continuation') end;
  B2288:
    v1 := D.Argument();
    D.Store(v1);
    D.Words[D.Global(13)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Global(20)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Global(16)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Global(15)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Global(14)] := v9;
    D.Words[D.Global(19)] := 0;
    v10 := D.Global(6);
    v11 := D.Global(7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 2313;
    D.TransferProcess();
    Exit;
  B2313:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2318;
    D.Invoke(D.Target(2),16);
    Exit;
  B2318:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2327); goto B2327 end else begin D.Step(2322); goto B2322 end;
  B2322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B2327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B2332, B2346, B2356, B2369;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2332: goto B2332;
      2346: goto B2346;
      2356: goto B2356;
      2369: goto B2369;
    else D.Trap('invalid continuation') end;
  B2332:
    D.Ports[Word(32572)] := 16384;
    v1 := D.Ports[Word(32572)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2332); goto B2332 end else begin D.Step(2346); goto B2346 end;
  B2346:
    v1 := D.Ports[Word(32572)];
    v2 := v1 and (32928);
    if v2=0 then begin D.Step(2346); goto B2346 end else begin D.Step(2356); goto B2356 end;
  B2356:
    v1 := D.Ports[Word(32572)];
    v2 := v1 and not (32768);
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(2332); goto B2332 end else begin D.Step(2369); goto B2369 end;
  B2369:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2370, B2391, B2395;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2370: goto B2370;
      2391: goto B2391;
      2395: goto B2395;
    else D.Trap('invalid continuation') end;
  B2370:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(13)] := 3;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(15)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(19)] := v4;
    v5 := D.Global(6);
    v6 := D.Global(7);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2391;
    D.TransferProcess();
    Exit;
  B2391:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 2395;
    D.Invoke(D.Target(2),15);
    Exit;
  B2395:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2396, B2416, B2417, B2428, B2431, B2437, B2443, B2444, B2451, B2457, B2458, B2462, B2463, B2465;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2396: goto B2396;
      2416: goto B2416;
      2417: goto B2417;
      2428: goto B2428;
      2431: goto B2431;
      2437: goto B2437;
      2443: goto B2443;
      2444: goto B2444;
      2451: goto B2451;
      2457: goto B2457;
      2458: goto B2458;
      2462: goto B2462;
      2463: goto B2463;
      2465: goto B2465;
    else D.Trap('invalid continuation') end;
  B2396:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Global(17);
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v4 = -2147352575);
    if v5=0 then begin D.Step(2417); goto B2417 end else begin D.Step(2416); goto B2416 end;
  B2416:
    PC := 2417;
    D.Enter(9,D.Frame^);
    Exit;
  B2417:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and (3);
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2463); goto B2463 end else begin D.Step(2428); goto B2428 end;
  B2428:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2431:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2465); goto B2465 end else begin D.Step(2437); goto B2437 end;
  B2437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(18)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2443;
    D.Enter(10,D.Frame^);
    Exit;
  B2443:
    D.ReturnFrame();
    Exit;
  B2444:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 < 76);
    if v2=0 then begin D.Step(2465); goto B2465 end else begin D.Step(2451); goto B2451 end;
  B2451:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(18)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2457;
    D.Enter(10,D.Frame^);
    Exit;
  B2457:
    D.ReturnFrame();
    Exit;
  B2458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2462;
    D.Enter(10,D.Frame^);
    Exit;
  B2462:
    D.ReturnFrame();
    Exit;
  B2463:
    v1 := D.Argument();
    PC := 2465;
    D.Enter(9,D.Frame^);
    Exit;
  B2465:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2466, B2474, B2482, B2488, B2495, B2497, B2505, B2519, B2521, B2526, B2530, B2532, B2533, B2536;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2466: goto B2466;
      2474: goto B2474;
      2482: goto B2482;
      2488: goto B2488;
      2495: goto B2495;
      2497: goto B2497;
      2505: goto B2505;
      2519: goto B2519;
      2521: goto B2521;
      2526: goto B2526;
      2530: goto B2530;
      2532: goto B2532;
      2533: goto B2533;
      2536: goto B2536;
    else D.Trap('invalid continuation') end;
  B2466:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(3) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2482); goto B2482 end else begin D.Step(2474); goto B2474 end;
  B2474:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2146435071;
    D.ReturnFrame();
    Exit;
  B2482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2495); goto B2495 end end else begin D.Step(2488); goto B2488 end;
  B2488:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(3)];
    v7 := Ord(v5 > v6);
    D.ResultWord(v7);
    begin D.Step(2495); goto B2495 end;
  B2495:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2505); goto B2505 end else begin D.Step(2497); goto B2497 end;
  B2497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2146435071;
    D.ReturnFrame();
    Exit;
  B2505:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.Words[D.Global(17)] := v5;
    D.Words[D.Global(23)] := 0;
    D.Words[D.Global(22)] := 0;
    begin D.Step(2519); goto B2519 end;
  B2519:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2521;
    D.Enter(7,D.Frame^);
    Exit;
  B2521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2530); goto B2530 end end else begin D.Step(2526); goto B2526 end;
  B2526:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(2530); goto B2530 end;
  B2530:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2533); goto B2533 end else begin D.Step(2532); goto B2532 end;
  B2532:
    D.ReturnFrame();
    Exit;
  B2533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2536;
    D.Enter(11,D.Frame^);
    Exit;
  B2536:
    begin D.Step(2519); goto B2519 end;
  end;
  procedure Routine13;
  label B2538, B2546, B2554, B2560, B2567, B2569, B2577, B2591, B2598, B2603, B2607, B2609, B2610, B2613;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2538: goto B2538;
      2546: goto B2546;
      2554: goto B2554;
      2560: goto B2560;
      2567: goto B2567;
      2569: goto B2569;
      2577: goto B2577;
      2591: goto B2591;
      2598: goto B2598;
      2603: goto B2603;
      2607: goto B2607;
      2609: goto B2609;
      2610: goto B2610;
      2613: goto B2613;
    else D.Trap('invalid continuation') end;
  B2538:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(3) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2554); goto B2554 end else begin D.Step(2546); goto B2546 end;
  B2546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2146435071;
    D.ReturnFrame();
    Exit;
  B2554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2567); goto B2567 end end else begin D.Step(2560); goto B2560 end;
  B2560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(3)];
    v7 := Ord(v5 > v6);
    D.ResultWord(v7);
    begin D.Step(2567); goto B2567 end;
  B2567:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2577); goto B2577 end else begin D.Step(2569); goto B2569 end;
  B2569:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2146435071;
    D.ReturnFrame();
    Exit;
  B2577:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.Words[D.Global(17)] := v5;
    D.Words[D.Global(23)] := 0;
    D.Words[D.Global(22)] := 0;
    begin D.Step(2591); goto B2591 end;
  B2591:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <= 0);
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2598;
    D.Enter(8,D.Frame^);
    Exit;
  B2598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2607); goto B2607 end end else begin D.Step(2603); goto B2603 end;
  B2603:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(2607); goto B2607 end;
  B2607:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2610); goto B2610 end else begin D.Step(2609); goto B2609 end;
  B2609:
    D.ReturnFrame();
    Exit;
  B2610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2613;
    D.Enter(11,D.Frame^);
    Exit;
  B2613:
    begin D.Step(2591); goto B2591 end;
  end;
  procedure Routine14;
  label B2615;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2615: goto B2615;
    else D.Trap('invalid continuation') end;
  B2615:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+8)] := 1;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+9)] := 1;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+10)] := 26;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+7)] := 77;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+5)] := 7;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+6)] := 128;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2648, B2665, B2668, B2669, B2671, B2672, B2674, B2675, B2677, B2678, B2679, B2683;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2648: goto B2648;
      2665: goto B2665;
      2668: goto B2668;
      2669: goto B2669;
      2671: goto B2671;
      2672: goto B2672;
      2674: goto B2674;
      2675: goto B2675;
      2677: goto B2677;
      2678: goto B2678;
      2679: goto B2679;
      2683: goto B2683;
    else D.Trap('invalid continuation') end;
  B2648:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+8;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((v5>=0) and (v5<=14));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(2678); goto B2678 end else begin D.Step(2665); goto B2665 end;
  B2665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2668:
    D.ReturnFrame();
    Exit;
  B2669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2671;
    D.Enter(12,D.Frame^);
    Exit;
  B2671:
    D.ReturnFrame();
    Exit;
  B2672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2674;
    D.Enter(13,D.Frame^);
    Exit;
  B2674:
    D.ReturnFrame();
    Exit;
  B2675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2677;
    D.Enter(14,D.Frame^);
    Exit;
  B2677:
    D.ReturnFrame();
    Exit;
  B2678:
    v1 := D.Argument();
    begin D.Step(2679); goto B2679 end;
  B2679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(2683); goto B2683 end;
  B2683:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2684, B2699, B2702, B2708, B2711, B2720, B2723, B2732, B2749, B2774, B2807, B2811;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2684: goto B2684;
      2699: goto B2699;
      2702: goto B2702;
      2708: goto B2708;
      2711: goto B2711;
      2720: goto B2720;
      2723: goto B2723;
      2732: goto B2732;
      2749: goto B2749;
      2774: goto B2774;
      2807: goto B2807;
      2811: goto B2811;
    else D.Trap('invalid continuation') end;
  B2684:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+23;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 < 1);
    if v7=0 then begin D.Step(2702); goto B2702 end else begin D.Step(2699); goto B2699 end;
  B2699:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(2702); goto B2702 end;
  B2702:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 4);
    if v3=0 then begin D.Step(2711); goto B2711 end else begin D.Step(2708); goto B2708 end;
  B2708:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(2711); goto B2711 end;
  B2711:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2807); goto B2807 end else begin D.Step(2720); goto B2720 end;
  B2720:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2723:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(0))] := 67108863;
    D.ReturnFrame();
    Exit;
  B2732:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(0))] := 22369621;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+(1))] := 44739242;
    D.ReturnFrame();
    Exit;
  B2749:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(0))] := 19173961;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+(1))] := 9586980;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+(2))] := 38347922;
    D.ReturnFrame();
    Exit;
  B2774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(0))] := 17895697;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+(1))] := 4473924;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+(2))] := 35791394;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+(3))] := 8947848;
    D.ReturnFrame();
    Exit;
  B2807:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2811:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2812, B2822, B2830;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2812: goto B2812;
      2822: goto B2822;
      2830: goto B2830;
    else D.Trap('invalid continuation') end;
  B2812:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Global(9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 2822;
    D.Enter(17,D.Frame^);
    Exit;
  B2822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(11)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 2830;
    D.Enter(17,D.Frame^);
    Exit;
  B2830:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(12)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2833, B2857, B2863, B2867, B2889, B2895, B2899, B2913;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2833: goto B2833;
      2857: goto B2857;
      2863: goto B2863;
      2867: goto B2867;
      2889: goto B2889;
      2895: goto B2895;
      2899: goto B2899;
      2913: goto B2913;
    else D.Trap('invalid continuation') end;
  B2833:
    D.Reserve(1);
    v1 := D.Reserve(2);
    v2 := D.Pool()+27;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Pool()+28;
    v4 := D.Token(0,15);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 2857;
    D.Invoke(D.Target(3),33);
    Exit;
  B2857:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(2867); goto B2867 end else begin D.Step(2863); goto B2863 end;
  B2863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2867:
    v1 := D.Reserve(2);
    v2 := D.Pool()+29;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Pool()+30;
    v4 := D.Token(0,15);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(1);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 2889;
    D.Invoke(D.Target(3),33);
    Exit;
  B2889:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(2899); goto B2899 end else begin D.Step(2895); goto B2895 end;
  B2895:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2899:
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Pool()+31;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 2913;
    D.Invoke(D.Target(6),4);
    Exit;
  B2913:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2914, B2923, B2927, B2929, B2936, B2940, B2942, B2946, B2969, B2994, B2999, B3000;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2914: goto B2914;
      2923: goto B2923;
      2927: goto B2927;
      2929: goto B2929;
      2936: goto B2936;
      2940: goto B2940;
      2942: goto B2942;
      2946: goto B2946;
      2969: goto B2969;
      2994: goto B2994;
      2999: goto B2999;
      3000: goto B3000;
    else D.Trap('invalid continuation') end;
  B2914:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2929); goto B2929 end else begin D.Step(2923); goto B2923 end;
  B2923:
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 2927;
    D.Enter(16,D.Frame^);
    Exit;
  B2927:
    begin D.Step(2946); goto B2946 end;
  B2929:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.Step(2942); goto B2942 end else begin D.Step(2936); goto B2936 end;
  B2936:
    D.ResultWord(2);
    D.ResultWord(3);
    PC := 2940;
    D.Enter(16,D.Frame^);
    Exit;
  B2940:
    begin D.Step(2946); goto B2946 end;
  B2942:
    D.ResultWord(2);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2946:
    D.Words[D.Global(3)] := 2002;
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+1)] := 4;
    D.Ports[Word(32572)] := 16384;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2969;
    D.Invoke(D.Target(2),11);
    Exit;
  B2969:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.ProcessBase^;
    D.Words[D.Global(7)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 90;
    v4 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(90)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Global(6);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    PC := 2994;
    D.Invoke(D.Target(2),1);
    Exit;
  B2994:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 2999;
    D.Invoke(D.Target(2),9);
    Exit;
  B2999:
    PC := 3000;
    D.Enter(6,D.Frame^);
    Exit;
  B3000:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3001, B3003, B3006, B3008;
  begin
    case PC of
      3001: goto B3001;
      3003: goto B3003;
      3006: goto B3006;
      3008: goto B3008;
    else D.Trap('invalid continuation') end;
  B3001:
    PC := 3003;
    D.Enter(18,D.Frame^);
    Exit;
  B3003:
    PC := 3006;
    D.Invoke(D.Target(6),8);
    Exit;
  B3006:
    PC := 3008;
    D.Enter(19,D.Frame^);
    Exit;
  B3008:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    80..821: Routine1;
    826..1006: Routine2;
    1008..1144: Routine3;
    1148..1948: Routine4;
    1950..2147: Routine5;
    2149..2242: Routine6;
    2244..2283: Routine7;
    2288..2327: Routine8;
    2332..2369: Routine9;
    2370..2395: Routine10;
    2396..2465: Routine11;
    2466..2536: Routine12;
    2538..2613: Routine13;
    2615..2615: Routine14;
    2648..2683: Routine15;
    2684..2811: Routine17;
    2812..2830: Routine16;
    2833..2913: Routine18;
    2914..3000: Routine19;
    3001..3008: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
