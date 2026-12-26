unit ExAot492_fcDcl;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/fcDcl.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init492(var Image: TCodeModule);
procedure Run492(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init492(var Image: TCodeModule);
  const DataBytes: array[0..559] of Byte = (
    102,99,68,99,108,0,0,0,66,76,65,78,75,33,0,0,66,76,65,78,75,33,0,0,183,16,0,0,205,16,0,0,
    227,16,0,0,249,16,0,0,26,17,0,0,44,17,0,0,44,17,0,0,3,16,0,0,24,16,0,0,45,16,0,0,
    66,16,0,0,99,16,0,0,117,16,0,0,117,16,0,0,205,22,0,0,205,22,0,0,210,22,0,0,205,22,0,0,
    205,22,0,0,224,22,0,0,32,102,117,110,99,116,105,111,110,32,37,115,32,92,110,0,32,115,117,98,114,111,117,116,
    105,110,101,32,37,115,32,92,110,0,0,0,32,115,117,98,114,111,117,116,105,110,101,65,32,37,115,32,92,110,0,0,
    254,25,0,0,21,26,0,0,44,26,0,0,33,77,97,105,110,0,0,0,32,112,114,111,103,114,97,109,32,37,115,32,
    92,110,0,0,33,66,68,97,116,97,0,0,32,98,108,111,99,107,100,97,116,97,32,37,115,32,92,110,0,0,0,0,
    203,27,0,0,203,27,0,0,203,27,0,0,203,27,0,0,203,27,0,0,213,27,0,0,95,28,0,0,95,28,0,0,
    95,28,0,0,95,28,0,0,95,28,0,0,62,28,0,0,38,28,0,0,14,28,0,0,42,28,0,0,21,28,0,0,
    34,28,0,0,17,28,0,0,46,28,0,0,59,28,0,0,10,28,0,0,95,28,0,0,95,28,0,0,95,28,0,0,
    95,28,0,0,95,28,0,0,95,28,0,0,95,28,0,0,95,28,0,0,95,28,0,0,95,28,0,0,95,28,0,0,
    95,28,0,0,95,28,0,0,95,28,0,0,95,28,0,0,95,28,0,0,95,28,0,0,95,28,0,0,95,28,0,0,
    95,28,0,0,95,28,0,0,79,28,0,0,83,27,0,0,83,27,0,0,83,27,0,0,83,27,0,0,83,27,0,0,
    116,27,0,0,172,27,0,0,212,26,0,0,222,26,0,0,232,26,0,0,24,27,0,0,207,28,0,0,112,0,0,0,
    149,0,0,0,207,0,0,0,249,0,0,0,176,26,0,0,132,22,0,0,8,1,0,0,136,1,0,0,30,2,0,0,
    161,2,0,0,53,3,0,0,197,5,0,0,194,6,0,0,232,6,0,0,69,8,0,0,249,9,0,0,68,11,0,0,
    209,12,0,0,142,17,0,0,166,18,0,0,160,19,0,0,15,20,0,0,121,24,0,0,45,25,0,0,70,26,0,0,
    113,26,0,0,159,26,0,0,5,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'fcDcl'; Path := Name+'.pas';
    Pool := 110; Procs := 28; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 32; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 41;
    Imports[2].Target := 719;
    Imports[3].Target := 721;
    Imports[4].Target := 494;
    Imports[5].Target := 720;
    Imports[6].Target := 710;
    Imports[7].Target := 496;
    Imports[8].Target := 708;
    Imports[9].Target := 493;
    Imports[10].Target := 718;
    Imports[11].Target := 498;
    Imports[12].Target := 495;
  end end;

procedure Run492(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B112, B122, B126, B144, B147;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      112: goto B112;
      122: goto B122;
      126: goto B126;
      144: goto B144;
      147: goto B147;
    else D.Trap('invalid continuation') end;
  B112:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 122;
    D.Invoke(D.Target(1),3);
    Exit;
  B122:
    v1 := D.Argument();
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(144); goto B144 end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v7) * (3));
    if (v8<0) or (v8>21) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    v10 := LongInt(Int64(v4) * (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    begin D.Step(147); goto B147 end;
  B144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B149, B156, B162, B170, B174, B184, B192, B200, B202, B206;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      149: goto B149;
      156: goto B156;
      162: goto B162;
      170: goto B170;
      174: goto B174;
      184: goto B184;
      192: goto B192;
      200: goto B200;
      202: goto B202;
      206: goto B206;
    else D.Trap('invalid continuation') end;
  B149:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 156;
    D.Invoke(D.Target(1),2);
    Exit;
  B156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(202); goto B202 end else begin D.Step(162); goto B162 end;
  B162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 170;
    D.Invoke(D.Target(1),10);
    Exit;
  B170:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(192); goto B192 end else begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Global(11);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 184;
    D.Enter(1,D.Frame^);
    Exit;
  B184:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    v5 := D.Argument();
    Inc(D.Words[D.Check(v5)],v4);
    begin D.Step(202); goto B202 end;
  B192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Global(11);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 200;
    D.Enter(1,D.Frame^);
    Exit;
  B200:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Inc(D.Words[D.Check(v3)],v2);
    begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 206;
    D.Invoke(D.Target(1),8);
    Exit;
  B206:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B207, B214, B220, B226, B231, B235, B240, B244, B248;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      207: goto B207;
      214: goto B214;
      220: goto B220;
      226: goto B226;
      231: goto B231;
      235: goto B235;
      240: goto B240;
      244: goto B244;
      248: goto B248;
    else D.Trap('invalid continuation') end;
  B207:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 214;
    D.Invoke(D.Target(1),2);
    Exit;
  B214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(226); goto B226 end else begin D.Step(220); goto B220 end;
  B220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+3)] := 3;
    begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 231;
    D.Invoke(D.Target(1),10);
    Exit;
  B231:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(244); goto B244 end else begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(244); goto B244 end else begin D.Step(240); goto B240 end;
  B240:
    D.ResultWord(5);
    PC := 244;
    D.Invoke(D.Target(3),9);
    Exit;
  B244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 248;
    D.Invoke(D.Target(1),8);
    Exit;
  B248:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B249, B256, B263;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      249: goto B249;
      256: goto B256;
      263: goto B263;
    else D.Trap('invalid continuation') end;
  B249:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 256;
    D.Invoke(D.Target(1),2);
    Exit;
  B256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 263;
    D.Invoke(D.Target(1),8);
    Exit;
  B263:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B264, B278, B286, B292, B299, B303, B311, B314, B322, B325, B327, B331, B337, B343, B345, B353, B358, B360, B362, B366, B370, B372, B378, B383, B385, B390;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      264: goto B264;
      278: goto B278;
      286: goto B286;
      292: goto B292;
      299: goto B299;
      303: goto B303;
      311: goto B311;
      314: goto B314;
      322: goto B322;
      325: goto B325;
      327: goto B327;
      331: goto B331;
      337: goto B337;
      343: goto B343;
      345: goto B345;
      353: goto B353;
      358: goto B358;
      360: goto B360;
      362: goto B362;
      366: goto B366;
      370: goto B370;
      372: goto B372;
      378: goto B378;
      383: goto B383;
      385: goto B385;
      390: goto B390;
    else D.Trap('invalid continuation') end;
  B264:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1;
    PC := 278;
    D.Invoke(D.Target(3),1);
    Exit;
  B278:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 54);
    if v2=0 then begin D.Step(303); goto B303 end else begin D.Step(286); goto B286 end;
  B286:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(299); goto B299 end else begin D.Step(292); goto B292 end;
  B292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(362); goto B362 end;
  B299:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(362); goto B362 end;
  B303:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(360); goto B360 end else begin D.Step(311); goto B311 end;
  B311:
    PC := 314;
    D.Invoke(D.Target(3),1);
    Exit;
  B314:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(327); goto B327 end else begin D.Step(322); goto B322 end;
  B322:
    PC := 325;
    D.Invoke(D.Target(3),1);
    Exit;
  B325:
    begin D.Step(345); goto B345 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 331;
    D.Invoke(D.Target(5),7);
    Exit;
  B331:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(343); goto B343 end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(345); goto B345 end;
  B343:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(345); goto B345 end;
  B345:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(362); goto B362 end else begin D.Step(353); goto B353 end;
  B353:
    D.ResultWord(51);
    PC := 358;
    D.Invoke(D.Target(3),10);
    Exit;
  B358:
    begin D.Step(362); goto B362 end;
  B360:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(372); goto B372 end else begin D.Step(366); goto B366 end;
  B366:
    D.ResultWord(5);
    PC := 370;
    D.Invoke(D.Target(3),9);
    Exit;
  B370:
    begin D.Step(390); goto B390 end;
  B372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(383); goto B383 end end else begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 255);
    D.ResultWord(v3);
    begin D.Step(383); goto B383 end;
  B383:
    v1 := D.Argument();
    if v1=0 then begin D.Step(390); goto B390 end else begin D.Step(385); goto B385 end;
  B385:
    D.ResultWord(20);
    PC := 390;
    D.Invoke(D.Target(3),9);
    Exit;
  B390:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B392, B405, B408, B416, B421, B422, B428, B441, B445, B452, B459, B461, B466, B470, B476, B483, B485, B491, B498, B505, B507, B511, B513, B517, B520, B528, B536, B541;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      392: goto B392;
      405: goto B405;
      408: goto B408;
      416: goto B416;
      421: goto B421;
      422: goto B422;
      428: goto B428;
      441: goto B441;
      445: goto B445;
      452: goto B452;
      459: goto B459;
      461: goto B461;
      466: goto B466;
      470: goto B470;
      476: goto B476;
      483: goto B483;
      485: goto B485;
      491: goto B491;
      498: goto B498;
      505: goto B505;
      507: goto B507;
      511: goto B511;
      513: goto B513;
      517: goto B517;
      520: goto B520;
      528: goto B528;
      536: goto B536;
      541: goto B541;
    else D.Trap('invalid continuation') end;
  B392:
    D.Reserve(4);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(3),7);
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 405;
    D.Invoke(D.Target(7),9);
    Exit;
  B405:
    PC := 408;
    D.Invoke(D.Target(3),1);
    Exit;
  B408:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(422); goto B422 end else begin D.Step(416); goto B416 end;
  B416:
    D.ResultWord(25);
    PC := 421;
    D.Invoke(D.Target(3),9);
    Exit;
  B421:
    D.ReturnFrame();
    Exit;
  B422:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 428;
    D.Invoke(D.Target(1),3);
    Exit;
  B428:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 5);
    if v5=0 then begin D.Step(461); goto B461 end else begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 445;
    D.Invoke(D.Target(1),7);
    Exit;
  B445:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 452;
    D.Invoke(D.Target(1),2);
    Exit;
  B452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 459;
    D.Invoke(D.Target(1),4);
    Exit;
  B459:
    begin D.Step(517); goto B517 end;
  B461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(513); goto B513 end else begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 470;
    D.Invoke(D.Target(1),5);
    Exit;
  B470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(485); goto B485 end else begin D.Step(476); goto B476 end;
  B476:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 483;
    D.Invoke(D.Target(1),2);
    Exit;
  B483:
    begin D.Step(517); goto B517 end;
  B485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(507); goto B507 end else begin D.Step(491); goto B491 end;
  B491:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 498;
    D.Invoke(D.Target(1),2);
    Exit;
  B498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 505;
    D.Invoke(D.Target(1),8);
    Exit;
  B505:
    begin D.Step(517); goto B517 end;
  B507:
    D.ResultWord(1);
    PC := 511;
    D.Invoke(D.Target(3),11);
    Exit;
  B511:
    begin D.Step(517); goto B517 end;
  B513:
    D.ResultWord(1);
    PC := 517;
    D.Invoke(D.Target(3),11);
    Exit;
  B517:
    PC := 520;
    D.Invoke(D.Target(3),1);
    Exit;
  B520:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(405); goto B405 end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(541); goto B541 end else begin D.Step(536); goto B536 end;
  B536:
    D.ResultWord(16);
    PC := 541;
    D.Invoke(D.Target(3),9);
    Exit;
  B541:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B542, B555, B558, B566, B572, B576, B580, B582, B588, B593, B597, B599, B629, B636, B640, B642, B647, B648, B651, B659, B667, B672;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      542: goto B542;
      555: goto B555;
      558: goto B558;
      566: goto B566;
      572: goto B572;
      576: goto B576;
      580: goto B580;
      582: goto B582;
      588: goto B588;
      593: goto B593;
      597: goto B597;
      599: goto B599;
      629: goto B629;
      636: goto B636;
      640: goto B640;
      642: goto B642;
      647: goto B647;
      648: goto B648;
      651: goto B651;
      659: goto B659;
      667: goto B667;
      672: goto B672;
    else D.Trap('invalid continuation') end;
  B542:
    D.Reserve(2);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(3),7);
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 555;
    D.Invoke(D.Target(7),9);
    Exit;
  B555:
    PC := 558;
    D.Invoke(D.Target(3),1);
    Exit;
  B558:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(642); goto B642 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 572;
    D.Invoke(D.Target(1),3);
    Exit;
  B572:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(582); goto B582 end else begin D.Step(576); goto B576 end;
  B576:
    D.ResultWord(1);
    PC := 580;
    D.Invoke(D.Target(3),11);
    Exit;
  B580:
    begin D.Step(648); goto B648 end;
  B582:
    v1 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v1);
    PC := 588;
    D.Invoke(D.Target(6),3);
    Exit;
  B588:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(599); goto B599 end else begin D.Step(593); goto B593 end;
  B593:
    D.ResultWord(5);
    PC := 597;
    D.Invoke(D.Target(3),11);
    Exit;
  B597:
    begin D.Step(648); goto B648 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+2)] := 1;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+3)] := 2;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+4)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+6)] := 0;
    v10 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 629;
    D.Invoke(D.Target(1),2);
    Exit;
  B629:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 636;
    D.Invoke(D.Target(1),9);
    Exit;
  B636:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 640;
    D.Invoke(D.Target(1),4);
    Exit;
  B640:
    begin D.Step(648); goto B648 end;
  B642:
    D.ResultWord(25);
    PC := 647;
    D.Invoke(D.Target(3),9);
    Exit;
  B647:
    D.ReturnFrame();
    Exit;
  B648:
    PC := 651;
    D.Invoke(D.Target(3),1);
    Exit;
  B651:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(555); goto B555 end else begin D.Step(659); goto B659 end;
  B659:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(672); goto B672 end else begin D.Step(667); goto B667 end;
  B667:
    D.ResultWord(16);
    PC := 672;
    D.Invoke(D.Target(3),9);
    Exit;
  B672:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B673, B681, B684, B687, B695, B696, B699, B702, B710, B716, B720, B724, B730, B732, B740, B743, B751, B756, B757, B763, B767, B773, B776, B784, B789, B791, B796, B799, B807, B815, B820;
  var v1, v2: LongInt;
  begin
    case PC of
      673: goto B673;
      681: goto B681;
      684: goto B684;
      687: goto B687;
      695: goto B695;
      696: goto B696;
      699: goto B699;
      702: goto B702;
      710: goto B710;
      716: goto B716;
      720: goto B720;
      724: goto B724;
      730: goto B730;
      732: goto B732;
      740: goto B740;
      743: goto B743;
      751: goto B751;
      756: goto B756;
      757: goto B757;
      763: goto B763;
      767: goto B767;
      773: goto B773;
      776: goto B776;
      784: goto B784;
      789: goto B789;
      791: goto B791;
      796: goto B796;
      799: goto B799;
      807: goto B807;
      815: goto B815;
      820: goto B820;
    else D.Trap('invalid continuation') end;
  B673:
    v1 := D.ExternalWord(D.Target(3),7);
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 681;
    D.Invoke(D.Target(7),9);
    Exit;
  B681:
    PC := 684;
    D.Invoke(D.Target(3),4);
    Exit;
  B684:
    PC := 687;
    D.Invoke(D.Target(3),1);
    Exit;
  B687:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 52);
    if v2=0 then begin D.Step(696); goto B696 end else begin D.Step(695); goto B695 end;
  B695:
    D.ReturnFrame();
    Exit;
  B696:
    PC := 699;
    D.Invoke(D.Target(3),6);
    Exit;
  B699:
    PC := 702;
    D.Invoke(D.Target(3),1);
    Exit;
  B702:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(732); goto B732 end else begin D.Step(710); goto B710 end;
  B710:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 716;
    D.Invoke(D.Target(1),3);
    Exit;
  B716:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(796); goto B796 end else begin D.Step(720); goto B720 end;
  B720:
    D.ResultWord(9);
    PC := 724;
    D.Invoke(D.Target(3),11);
    Exit;
  B724:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 730;
    D.Invoke(D.Target(1),18);
    Exit;
  B730:
    begin D.Step(796); goto B796 end;
  B732:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 57);
    if v2=0 then begin D.Step(791); goto B791 end else begin D.Step(740); goto B740 end;
  B740:
    PC := 743;
    D.Invoke(D.Target(3),1);
    Exit;
  B743:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(757); goto B757 end else begin D.Step(751); goto B751 end;
  B751:
    D.ResultWord(25);
    PC := 756;
    D.Invoke(D.Target(3),9);
    Exit;
  B756:
    D.ReturnFrame();
    Exit;
  B757:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 763;
    D.Invoke(D.Target(1),3);
    Exit;
  B763:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(773); goto B773 end else begin D.Step(767); goto B767 end;
  B767:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 773;
    D.Invoke(D.Target(1),18);
    Exit;
  B773:
    PC := 776;
    D.Invoke(D.Target(3),1);
    Exit;
  B776:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 57);
    if v2=0 then begin D.Step(796); goto B796 end else begin D.Step(784); goto B784 end;
  B784:
    D.ResultWord(57);
    PC := 789;
    D.Invoke(D.Target(3),10);
    Exit;
  B789:
    begin D.Step(796); goto B796 end;
  B791:
    D.ResultWord(25);
    PC := 796;
    D.Invoke(D.Target(3),9);
    Exit;
  B796:
    PC := 799;
    D.Invoke(D.Target(3),1);
    Exit;
  B799:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(699); goto B699 end else begin D.Step(807); goto B807 end;
  B807:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(820); goto B820 end else begin D.Step(815); goto B815 end;
  B815:
    D.ResultWord(16);
    PC := 820;
    D.Invoke(D.Target(3),9);
    Exit;
  B820:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B821, B833, B840, B845, B848, B850, B854, B859, B861, B866, B871, B883, B887, B893, B898, B903, B907, B909, B913, B921, B924, B928, B933, B941, B945, B951, B960, B964, B969, B974, B976, B982, B986, B992, B997, B1010, B1012, B1024, B1030, B1038, B1048, B1053, B1058, B1066, B1069, B1073, B1078, B1086, B1091, B1100, B1108, B1112, B1117, B1119, B1127, B1132, B1136, B1144, B1149, B1154, B1162, B1167, B1178, B1180, B1189, B1200, B1205, B1209, B1218, B1224, B1227, B1235, B1240, B1242, B1281, B1289, B1294, B1303, B1316, B1363, B1375, B1401, B1455, B1460, B1465, B1471, B1475;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      821: goto B821;
      833: goto B833;
      840: goto B840;
      845: goto B845;
      848: goto B848;
      850: goto B850;
      854: goto B854;
      859: goto B859;
      861: goto B861;
      866: goto B866;
      871: goto B871;
      883: goto B883;
      887: goto B887;
      893: goto B893;
      898: goto B898;
      903: goto B903;
      907: goto B907;
      909: goto B909;
      913: goto B913;
      921: goto B921;
      924: goto B924;
      928: goto B928;
      933: goto B933;
      941: goto B941;
      945: goto B945;
      951: goto B951;
      960: goto B960;
      964: goto B964;
      969: goto B969;
      974: goto B974;
      976: goto B976;
      982: goto B982;
      986: goto B986;
      992: goto B992;
      997: goto B997;
      1010: goto B1010;
      1012: goto B1012;
      1024: goto B1024;
      1030: goto B1030;
      1038: goto B1038;
      1048: goto B1048;
      1053: goto B1053;
      1058: goto B1058;
      1066: goto B1066;
      1069: goto B1069;
      1073: goto B1073;
      1078: goto B1078;
      1086: goto B1086;
      1091: goto B1091;
      1100: goto B1100;
      1108: goto B1108;
      1112: goto B1112;
      1117: goto B1117;
      1119: goto B1119;
      1127: goto B1127;
      1132: goto B1132;
      1136: goto B1136;
      1144: goto B1144;
      1149: goto B1149;
      1154: goto B1154;
      1162: goto B1162;
      1167: goto B1167;
      1178: goto B1178;
      1180: goto B1180;
      1189: goto B1189;
      1200: goto B1200;
      1205: goto B1205;
      1209: goto B1209;
      1218: goto B1218;
      1224: goto B1224;
      1227: goto B1227;
      1235: goto B1235;
      1240: goto B1240;
      1242: goto B1242;
      1281: goto B1281;
      1289: goto B1289;
      1294: goto B1294;
      1303: goto B1303;
      1316: goto B1316;
      1363: goto B1363;
      1375: goto B1375;
      1401: goto B1401;
      1455: goto B1455;
      1460: goto B1460;
      1465: goto B1465;
      1471: goto B1471;
      1475: goto B1475;
    else D.Trap('invalid continuation') end;
  B821:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 833;
    D.Invoke(D.Target(1),3);
    Exit;
  B833:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(848); goto B848 end end else begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 3);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(848); goto B848 end end else begin D.Step(845); goto B845 end;
  B845:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 4);
    D.ResultWord(v2);
    begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Argument();
    if v1=0 then begin D.Step(861); goto B861 end else begin D.Step(850); goto B850 end;
  B850:
    D.ResultWord(1);
    PC := 854;
    D.Invoke(D.Target(3),11);
    Exit;
  B854:
    D.ResultWord(51);
    PC := 859;
    D.Invoke(D.Target(3),17);
    Exit;
  B859:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B861:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(871); goto B871 end else begin D.Step(866); goto B866 end;
  B866:
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(913); goto B913 end;
  B871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord((Cardinal(2)<32) and Odd(Cardinal(v5) shr (2 and 31)));
    if v6=0 then begin D.Step(887); goto B887 end else begin D.Step(883); goto B883 end;
  B883:
    D.ResultWord(7);
    PC := 887;
    D.Invoke(D.Target(3),11);
    Exit;
  B887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(898); goto B898 end else begin D.Step(893); goto B893 end;
  B893:
    D.ResultWord(21);
    PC := 898;
    D.Invoke(D.Target(3),9);
    Exit;
  B898:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(907); goto B907 end end else begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Argument();
    if v1=0 then begin D.Step(913); goto B913 end else begin D.Step(909); goto B909 end;
  B909:
    D.ResultWord(10);
    PC := 913;
    D.Invoke(D.Target(3),11);
    Exit;
  B913:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    begin D.Step(921); goto B921 end;
  B921:
    PC := 924;
    D.Invoke(D.Target(3),1);
    Exit;
  B924:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(933); goto B933 end else begin D.Step(928); goto B928 end;
  B928:
    D.ResultWord(35);
    PC := 933;
    D.Invoke(D.Target(3),9);
    Exit;
  B933:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(969); goto B969 end else begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(951); goto B951 end else begin D.Step(945); goto B945 end;
  B945:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(964); goto B964 end;
  B951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(1),3)] := v2;
    D.ResultWord(8);
    PC := 960;
    D.Invoke(D.Target(3),11);
    Exit;
  B960:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(964); goto B964 end;
  B964:
    D.Words[D.Check(D.Frame^+17)] := 1;
    begin D.Step(1030); goto B1030 end;
  B969:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 974;
    D.Invoke(D.Target(5),9);
    Exit;
  B974:
    v1 := D.Argument();
    if v1=0 then begin D.Step(982); goto B982 end else begin D.Step(976); goto B976 end;
  B976:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(1030); goto B1030 end;
  B982:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(992); goto B992 end else begin D.Step(986); goto B986 end;
  B986:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(1030); goto B1030 end;
  B992:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1012); goto B1012 end else begin D.Step(997); goto B997 end;
  B997:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(1),3)] := v2;
    D.ResultWord(8);
    PC := 1010;
    D.Invoke(D.Target(3),11);
    Exit;
  B1010:
    begin D.Step(1030); goto B1030 end;
  B1012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+11);
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1024;
    D.Invoke(D.Target(4),1);
    Exit;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1030); goto B1030 end;
  B1030:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 47);
    if v2=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1038); goto B1038 end;
  B1038:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1053); goto B1053 end else begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := -(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1227); goto B1227 end;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1227); goto B1227 end;
  B1066:
    PC := 1069;
    D.Invoke(D.Target(3),1);
    Exit;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1073); goto B1073 end;
  B1073:
    D.ResultWord(35);
    PC := 1078;
    D.Invoke(D.Target(3),9);
    Exit;
  B1078:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1086); goto B1086 end;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1100); goto B1100 end else begin D.Step(1091); goto B1091 end;
  B1091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(1),3)] := v2;
    D.ResultWord(8);
    PC := 1100;
    D.Invoke(D.Target(3),11);
    Exit;
  B1100:
    D.Words[D.Check(D.Frame^+17)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1108); goto B1108 end;
  B1108:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1227); goto B1227 end;
  B1112:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 1117;
    D.Invoke(D.Target(5),9);
    Exit;
  B1117:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1132); goto B1132 end else begin D.Step(1119); goto B1119 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1127); goto B1127 end;
  B1127:
    v1 := -(4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1227); goto B1227 end;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1162); goto B1162 end else begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1149); goto B1149 end else begin D.Step(1144); goto B1144 end;
  B1144:
    v1 := -(3);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1227); goto B1227 end;
  B1149:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1227); goto B1227 end;
  B1162:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1180); goto B1180 end else begin D.Step(1167); goto B1167 end;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.ExternalAddress(D.Target(1),3)] := v3;
    D.ResultWord(8);
    PC := 1178;
    D.Invoke(D.Target(3),11);
    Exit;
  B1178:
    begin D.Step(1227); goto B1227 end;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Check(D.Frame^+11);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1189;
    D.Invoke(D.Target(4),1);
    Exit;
  B1189:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v5 = 1);
    if v6=0 then begin D.Step(1205); goto B1205 end else begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := -(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1227); goto B1227 end;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1218); goto B1218 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1227); goto B1227 end;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1224); goto B1224 end;
  B1224:
    v1 := -(4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1227); goto B1227 end;
  B1227:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 > 7);
    if v3=0 then begin D.Step(1242); goto B1242 end else begin D.Step(1235); goto B1235 end;
  B1235:
    D.ResultWord(28);
    PC := 1240;
    D.Invoke(D.Target(3),9);
    Exit;
  B1240:
    D.Words[D.Check(D.Frame^+8)] := 7;
    begin D.Step(1242); goto B1242 end;
  B1242:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) - (1));
    if (v8<0) or (v8>6) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v8)*3);
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>6) then D.Trap('range');
    v14 := D.Check(Int64(v11)+Int64(v13)*3);
    v15 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v14)+2)] := v15;
    v16 := D.ExternalWord(D.Target(3),8);
    v17 := Ord(v16 <> 46);
    if v17=0 then begin D.Step(921); goto B921 end else begin D.Step(1281); goto B1281 end;
  B1281:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(1294); goto B1294 end else begin D.Step(1289); goto B1289 end;
  B1289:
    D.ResultWord(51);
    PC := 1294;
    D.Invoke(D.Target(3),10);
    Exit;
  B1294:
    D.Words[D.Check(D.Frame^+10)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1363); goto B1363 end else begin D.Step(1303); goto B1303 end;
  B1303:
    D.Words[D.Check(D.Frame^+18)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1363); goto B1363 end else begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    if (v7<0) or (v7>6) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*3);
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := LongInt(Int64(v5) + (v11));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v13) * (v14));
    D.Words[D.Check(D.Frame^+10)] := v15;
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(D.Frame^+18)];
    if (v17<0) or (v17>6) then D.Trap('range');
    v18 := D.Check(Int64(v16)+Int64(v17)*3);
    v19 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v18)+2)] := v19;
    v20 := D.Words[D.Check(D.Frame^+18)];
    v21 := LongInt(Int64(v20) + (1));
    D.Words[D.Check(D.Frame^+18)] := v21;
    v22 := D.Words[D.Check(D.Frame^+19)];
    v23 := Ord(v21 > v22);
    if v23=0 then begin D.Step(1316); goto B1316 end else begin D.Step(1363); goto B1363 end;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) * (3));
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+11);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1375;
    D.Invoke(D.Target(4),1);
    Exit;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+11)] := v8;
    D.Words[D.Check(D.Frame^+18)] := 0;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+19)] := v10;
    v11 := Ord(v10 >= 0);
    if v11=0 then begin D.Step(1455); goto B1455 end else begin D.Step(1401); goto B1401 end;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(D.Frame^+18)];
    if (v9<0) or (v9>6) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*3);
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v7)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^+14)];
    v15 := D.Words[D.Check(D.Frame^+18)];
    if (v15<0) or (v15>6) then D.Trap('range');
    v16 := D.Check(Int64(v14)+Int64(v15)*3);
    v17 := D.Words[D.Check(Int64(v16)+2)];
    D.Words[D.Check(Int64(v13)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(D.Frame^+11)] := v19;
    v20 := D.Words[D.Check(D.Frame^+18)];
    v21 := LongInt(Int64(v20) + (1));
    D.Words[D.Check(D.Frame^+18)] := v21;
    v22 := D.Words[D.Check(D.Frame^+19)];
    v23 := Ord(v21 > v22);
    if v23=0 then begin D.Step(1401); goto B1401 end else begin D.Step(1455); goto B1455 end;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(1465); goto B1465 end else begin D.Step(1460); goto B1460 end;
  B1460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1465;
    D.Invoke(D.Target(1),6);
    Exit;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1471;
    D.Invoke(D.Target(1),2);
    Exit;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1475;
    D.Invoke(D.Target(1),4);
    Exit;
  B1475:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1477, B1491, B1494, B1511, B1516, B1517, B1521, B1529, B1534, B1557, B1561, B1567, B1571, B1580, B1586, B1591, B1593, B1598, B1604, B1609, B1611, B1616, B1621, B1624, B1632, B1634, B1638, B1640, B1645, B1650, B1654, B1661, B1669, B1672, B1675, B1676, B1679, B1681, B1685, B1690, B1694, B1699, B1701, B1708, B1716, B1724, B1729;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1477: goto B1477;
      1491: goto B1491;
      1494: goto B1494;
      1511: goto B1511;
      1516: goto B1516;
      1517: goto B1517;
      1521: goto B1521;
      1529: goto B1529;
      1534: goto B1534;
      1557: goto B1557;
      1561: goto B1561;
      1567: goto B1567;
      1571: goto B1571;
      1580: goto B1580;
      1586: goto B1586;
      1591: goto B1591;
      1593: goto B1593;
      1598: goto B1598;
      1604: goto B1604;
      1609: goto B1609;
      1611: goto B1611;
      1616: goto B1616;
      1621: goto B1621;
      1624: goto B1624;
      1632: goto B1632;
      1634: goto B1634;
      1638: goto B1638;
      1640: goto B1640;
      1645: goto B1645;
      1650: goto B1650;
      1654: goto B1654;
      1661: goto B1661;
      1669: goto B1669;
      1672: goto B1672;
      1675: goto B1675;
      1676: goto B1676;
      1679: goto B1679;
      1681: goto B1681;
      1685: goto B1685;
      1690: goto B1690;
      1694: goto B1694;
      1699: goto B1699;
      1701: goto B1701;
      1708: goto B1708;
      1716: goto B1716;
      1724: goto B1724;
      1729: goto B1729;
    else D.Trap('invalid continuation') end;
  B1477:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.ExternalWord(D.Target(3),7);
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1491;
    D.Invoke(D.Target(7),9);
    Exit;
  B1491:
    PC := 1494;
    D.Invoke(D.Target(3),1);
    Exit;
  B1494:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(3),8);
    v5 := Ord(v4 <> 53);
    if v5=0 then begin D.Step(1517); goto B1517 end else begin D.Step(1511); goto B1511 end;
  B1511:
    D.ResultWord(25);
    PC := 1516;
    D.Invoke(D.Target(3),9);
    Exit;
  B1516:
    D.ReturnFrame();
    Exit;
  B1517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1521;
    D.Invoke(D.Target(1),3);
    Exit;
  B1521:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1529;
    D.Invoke(D.Target(1),9);
    Exit;
  B1529:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(1557); goto B1557 end else begin D.Step(1534); goto B1534 end;
  B1534:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+3)] := 5;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+4)] := 2;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+7)] := 0;
    begin D.Step(1621); goto B1621 end;
  B1557:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1561;
    D.Invoke(D.Target(1),5);
    Exit;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1567); goto B1567 end;
  B1567:
    D.ResultWord(1);
    PC := 1571;
    D.Invoke(D.Target(3),11);
    Exit;
  B1571:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 1);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1593); goto B1593 end else begin D.Step(1580); goto B1580 end;
  B1580:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1621); goto B1621 end else begin D.Step(1586); goto B1586 end;
  B1586:
    D.ResultWord(52);
    PC := 1591;
    D.Invoke(D.Target(3),9);
    Exit;
  B1591:
    begin D.Step(1621); goto B1621 end;
  B1593:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1611); goto B1611 end else begin D.Step(1598); goto B1598 end;
  B1598:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1621); goto B1621 end else begin D.Step(1604); goto B1604 end;
  B1604:
    D.ResultWord(52);
    PC := 1609;
    D.Invoke(D.Target(3),9);
    Exit;
  B1609:
    begin D.Step(1621); goto B1621 end;
  B1611:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1621); goto B1621 end else begin D.Step(1616); goto B1616 end;
  B1616:
    D.ResultWord(21);
    PC := 1621;
    D.Invoke(D.Target(3),9);
    Exit;
  B1621:
    PC := 1624;
    D.Invoke(D.Target(3),1);
    Exit;
  B1624:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1632); goto B1632 end;
  B1632:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1634;
    D.Enter(11,D.Frame^);
    Exit;
  B1634:
    v1 := D.Argument();
    PC := 1638;
    D.Invoke(D.Target(3),1);
    Exit;
  B1638:
    begin D.Step(1654); goto B1654 end;
  B1640:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(1654); goto B1654 end else begin D.Step(1645); goto B1645 end;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1650;
    D.Invoke(D.Target(1),2);
    Exit;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1654;
    D.Invoke(D.Target(1),4);
    Exit;
  B1654:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(1685); goto B1685 end else begin D.Step(1661); goto B1661 end;
  B1661:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(1681); goto B1681 end else begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1672;
    D.Enter(7,D.Frame^);
    Exit;
  B1672:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1676); goto B1676 end else begin D.Step(1675); goto B1675 end;
  B1675:
    D.ReturnFrame();
    Exit;
  B1676:
    PC := 1679;
    D.Invoke(D.Target(3),1);
    Exit;
  B1679:
    begin D.Step(1701); goto B1701 end;
  B1681:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1701); goto B1701 end;
  B1685:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(1694); goto B1694 end else begin D.Step(1690); goto B1690 end;
  B1690:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(1701); goto B1701 end;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1701); goto B1701 end else begin D.Step(1699); goto B1699 end;
  B1699:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(1701); goto B1701 end;
  B1701:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 1708;
    D.Invoke(D.Target(1),8);
    Exit;
  B1708:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(1491); goto B1491 end else begin D.Step(1716); goto B1716 end;
  B1716:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1724); goto B1724 end;
  B1724:
    D.ResultWord(16);
    PC := 1729;
    D.Invoke(D.Target(3),9);
    Exit;
  B1729:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1730, B1743, B1748, B1751, B1757, B1761, B1766;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1730: goto B1730;
      1743: goto B1743;
      1748: goto B1748;
      1751: goto B1751;
      1757: goto B1757;
      1761: goto B1761;
      1766: goto B1766;
    else D.Trap('invalid continuation') end;
  B1730:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(1743); goto B1743 end;
  B1743:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1766); goto B1766 end else begin D.Step(1748); goto B1748 end;
  B1748:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1766); goto B1766 end else begin D.Step(1751); goto B1751 end;
  B1751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1761); goto B1761 end else begin D.Step(1757); goto B1757 end;
  B1757:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1743); goto B1743 end;
  B1761:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1743); goto B1743 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1768, B1789, B1792, B1800, B1803, B1811, B1823, B1827, B1833, B1836, B1838, B1844, B1852, B1857, B1859, B1862, B1864, B1870, B1872, B1878, B1884, B1907, B1915, B1920, B1921, B1929, B1942, B1946, B1951, B1958, B1960, B1964, B1967, B1969, B1973, B1974, B1978, B1984, B1988, B1989, B1996, B2001, B2008, B2011, B2019, B2021, B2023, B2024, B2028, B2031, B2038, B2043, B2051, B2058, B2066, B2077, B2080, B2088, B2091, B2099, B2100, B2110, B2115;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1768: goto B1768;
      1789: goto B1789;
      1792: goto B1792;
      1800: goto B1800;
      1803: goto B1803;
      1811: goto B1811;
      1823: goto B1823;
      1827: goto B1827;
      1833: goto B1833;
      1836: goto B1836;
      1838: goto B1838;
      1844: goto B1844;
      1852: goto B1852;
      1857: goto B1857;
      1859: goto B1859;
      1862: goto B1862;
      1864: goto B1864;
      1870: goto B1870;
      1872: goto B1872;
      1878: goto B1878;
      1884: goto B1884;
      1907: goto B1907;
      1915: goto B1915;
      1920: goto B1920;
      1921: goto B1921;
      1929: goto B1929;
      1942: goto B1942;
      1946: goto B1946;
      1951: goto B1951;
      1958: goto B1958;
      1960: goto B1960;
      1964: goto B1964;
      1967: goto B1967;
      1969: goto B1969;
      1973: goto B1973;
      1974: goto B1974;
      1978: goto B1978;
      1984: goto B1984;
      1988: goto B1988;
      1989: goto B1989;
      1996: goto B1996;
      2001: goto B2001;
      2008: goto B2008;
      2011: goto B2011;
      2019: goto B2019;
      2021: goto B2021;
      2023: goto B2023;
      2024: goto B2024;
      2028: goto B2028;
      2031: goto B2031;
      2038: goto B2038;
      2043: goto B2043;
      2051: goto B2051;
      2058: goto B2058;
      2066: goto B2066;
      2077: goto B2077;
      2080: goto B2080;
      2088: goto B2088;
      2091: goto B2091;
      2099: goto B2099;
      2100: goto B2100;
      2110: goto B2110;
      2115: goto B2115;
    else D.Trap('invalid continuation') end;
  B1768:
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.ExternalWord(D.Target(3),7);
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1789;
    D.Invoke(D.Target(7),9);
    Exit;
  B1789:
    PC := 1792;
    D.Invoke(D.Target(3),1);
    Exit;
  B1792:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 57);
    if v2=0 then begin D.Step(1864); goto B1864 end else begin D.Step(1800); goto B1800 end;
  B1800:
    PC := 1803;
    D.Invoke(D.Target(3),1);
    Exit;
  B1803:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(1838); goto B1838 end else begin D.Step(1811); goto B1811 end;
  B1811:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.ExternalWord(D.Target(1),4);
    D.ForwardWords(v1,v2,4);
    v3 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v3);
    PC := 1823;
    D.Invoke(D.Target(1),3);
    Exit;
  B1823:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(1833); goto B1833 end else begin D.Step(1827); goto B1827 end;
  B1827:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 1833;
    D.Invoke(D.Target(1),18);
    Exit;
  B1833:
    PC := 1836;
    D.Invoke(D.Target(3),1);
    Exit;
  B1836:
    begin D.Step(1844); goto B1844 end;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,2);
    begin D.Step(1844); goto B1844 end;
  B1844:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 57);
    if v2=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1852); goto B1852 end;
  B1852:
    D.ResultWord(57);
    PC := 1857;
    D.Invoke(D.Target(3),10);
    Exit;
  B1857:
    begin D.Step(1870); goto B1870 end;
  B1859:
    PC := 1862;
    D.Invoke(D.Target(3),1);
    Exit;
  B1862:
    begin D.Step(1870); goto B1870 end;
  B1864:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+4;
    D.ForwardWords(v1,v2,2);
    begin D.Step(1870); goto B1870 end;
  B1870:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 1872;
    D.Enter(13,D.Frame^);
    Exit;
  B1872:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1878); goto B1878 end;
  B1878:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 1884;
    D.Invoke(D.Target(4),1);
    Exit;
  B1884:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+7)] := 0;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v9)+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(3)] := v11;
    begin D.Step(1907); goto B1907 end;
  B1907:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(1921); goto B1921 end else begin D.Step(1915); goto B1915 end;
  B1915:
    D.ResultWord(25);
    PC := 1920;
    D.Invoke(D.Target(3),9);
    Exit;
  B1920:
    D.ReturnFrame();
    Exit;
  B1921:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 1929;
    D.Invoke(D.Target(1),3);
    Exit;
  B1929:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 5);
    if v5=0 then begin D.Step(1960); goto B1960 end else begin D.Step(1942); goto B1942 end;
  B1942:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1946;
    D.Invoke(D.Target(1),7);
    Exit;
  B1946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1951;
    D.Invoke(D.Target(1),2);
    Exit;
  B1951:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+3)] := 6;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    PC := 1958;
    D.Invoke(D.Target(1),4);
    Exit;
  B1958:
    begin D.Step(2008); goto B2008 end;
  B1960:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1967); goto B1967 end end else begin D.Step(1964); goto B1964 end;
  B1964:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(1967); goto B1967 end;
  B1967:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1974); goto B1974 end else begin D.Step(1969); goto B1969 end;
  B1969:
    D.ResultWord(1);
    PC := 1973;
    D.Invoke(D.Target(3),11);
    Exit;
  B1973:
    D.ReturnFrame();
    Exit;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1978;
    D.Invoke(D.Target(1),5);
    Exit;
  B1978:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(1989); goto B1989 end else begin D.Step(1984); goto B1984 end;
  B1984:
    D.ResultWord(1);
    PC := 1988;
    D.Invoke(D.Target(3),11);
    Exit;
  B1988:
    D.ReturnFrame();
    Exit;
  B1989:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+3)] := 6;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    PC := 1996;
    D.Invoke(D.Target(1),8);
    Exit;
  B1996:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2008); goto B2008 end else begin D.Step(2001); goto B2001 end;
  B2001:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2008;
    D.Invoke(D.Target(1),2);
    Exit;
  B2008:
    PC := 2011;
    D.Invoke(D.Target(3),1);
    Exit;
  B2011:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(2031); goto B2031 end else begin D.Step(2019); goto B2019 end;
  B2019:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 2021;
    D.Enter(11,D.Frame^);
    Exit;
  B2021:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2024); goto B2024 end else begin D.Step(2023); goto B2023 end;
  B2023:
    D.ReturnFrame();
    Exit;
  B2024:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 2028;
    D.Invoke(D.Target(1),5);
    Exit;
  B2028:
    PC := 2031;
    D.Invoke(D.Target(3),1);
    Exit;
  B2031:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2043); goto B2043 end else begin D.Step(2038); goto B2038 end;
  B2038:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(2058); goto B2058 end;
  B2043:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v4);
    PC := 2051;
    D.Invoke(D.Target(1),5);
    Exit;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    PC := 2058;
    D.Invoke(D.Target(1),8);
    Exit;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    PC := 2066;
    D.Invoke(D.Target(1),8);
    Exit;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.ExternalWord(D.Target(3),8);
    v4 := Ord(v3 = 46);
    if v4=0 then begin D.Step(2091); goto B2091 end else begin D.Step(2077); goto B2077 end;
  B2077:
    PC := 2080;
    D.Invoke(D.Target(3),1);
    Exit;
  B2080:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 57);
    if v2=0 then begin D.Step(1907); goto B1907 end else begin D.Step(2088); goto B2088 end;
  B2088:
    begin D.Step(1792); goto B1792 end;
  B2091:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 52);
    if v2=0 then begin D.Step(2100); goto B2100 end else begin D.Step(2099); goto B2099 end;
  B2099:
    D.ReturnFrame();
    Exit;
  B2100:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 57);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1792); goto B1792 end else begin D.Step(2110); goto B2110 end;
  B2110:
    D.ResultWord(46);
    PC := 2115;
    D.Invoke(D.Target(3),10);
    Exit;
  B2115:
    begin D.Step(1907); goto B1907 end;
  end;
  procedure Routine15;
  label B2117, B2131, B2136, B2138, B2157, B2168, B2171, B2179, B2185, B2193, B2199, B2203, B2209, B2213, B2217, B2225, B2230, B2233, B2236, B2240, B2246, B2250, B2254, B2262, B2265, B2273, B2278, B2282, B2288, B2292, B2296, B2304, B2309, B2312, B2314, B2331, B2339, B2342, B2346, B2352, B2357, B2373, B2384, B2389, B2392, B2400, B2403, B2411, B2417, B2425, B2430, B2434, B2440, B2444, B2448, B2456, B2461, B2464, B2466, B2470, B2476, B2480, B2484, B2492, B2495, B2503, B2508, B2512, B2518, B2522, B2526, B2534, B2539, B2542, B2544, B2549, B2551;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2117: goto B2117;
      2131: goto B2131;
      2136: goto B2136;
      2138: goto B2138;
      2157: goto B2157;
      2168: goto B2168;
      2171: goto B2171;
      2179: goto B2179;
      2185: goto B2185;
      2193: goto B2193;
      2199: goto B2199;
      2203: goto B2203;
      2209: goto B2209;
      2213: goto B2213;
      2217: goto B2217;
      2225: goto B2225;
      2230: goto B2230;
      2233: goto B2233;
      2236: goto B2236;
      2240: goto B2240;
      2246: goto B2246;
      2250: goto B2250;
      2254: goto B2254;
      2262: goto B2262;
      2265: goto B2265;
      2273: goto B2273;
      2278: goto B2278;
      2282: goto B2282;
      2288: goto B2288;
      2292: goto B2292;
      2296: goto B2296;
      2304: goto B2304;
      2309: goto B2309;
      2312: goto B2312;
      2314: goto B2314;
      2331: goto B2331;
      2339: goto B2339;
      2342: goto B2342;
      2346: goto B2346;
      2352: goto B2352;
      2357: goto B2357;
      2373: goto B2373;
      2384: goto B2384;
      2389: goto B2389;
      2392: goto B2392;
      2400: goto B2400;
      2403: goto B2403;
      2411: goto B2411;
      2417: goto B2417;
      2425: goto B2425;
      2430: goto B2430;
      2434: goto B2434;
      2440: goto B2440;
      2444: goto B2444;
      2448: goto B2448;
      2456: goto B2456;
      2461: goto B2461;
      2464: goto B2464;
      2466: goto B2466;
      2470: goto B2470;
      2476: goto B2476;
      2480: goto B2480;
      2484: goto B2484;
      2492: goto B2492;
      2495: goto B2495;
      2503: goto B2503;
      2508: goto B2508;
      2512: goto B2512;
      2518: goto B2518;
      2522: goto B2522;
      2526: goto B2526;
      2534: goto B2534;
      2539: goto B2539;
      2542: goto B2542;
      2544: goto B2544;
      2549: goto B2549;
      2551: goto B2551;
    else D.Trap('invalid continuation') end;
  B2117:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(3),8);
    v4 := Ord(v3 <> 53);
    if v4=0 then begin D.Step(2138); goto B2138 end else begin D.Step(2131); goto B2131 end;
  B2131:
    D.ResultWord(25);
    PC := 2136;
    D.Invoke(D.Target(3),9);
    Exit;
  B2136:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+9)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+10)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 2157;
    D.Invoke(D.Target(3),1);
    Exit;
  B2157:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(2551); goto B2551 end else begin D.Step(2168); goto B2168 end;
  B2168:
    PC := 2171;
    D.Invoke(D.Target(3),1);
    Exit;
  B2171:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 47);
    if v2=0 then begin D.Step(2236); goto B2236 end else begin D.Step(2179); goto B2179 end;
  B2179:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    PC := 2185;
    D.Invoke(D.Target(3),1);
    Exit;
  B2185:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 51);
    if v2=0 then begin D.Step(2199); goto B2199 end else begin D.Step(2193); goto B2193 end;
  B2193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    begin D.Step(2551); goto B2551 end;
  B2199:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2203;
    D.Invoke(D.Target(5),7);
    Exit;
  B2203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(2213); goto B2213 end else begin D.Step(2209); goto B2209 end;
  B2209:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2217); goto B2217 end;
  B2213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+10)] := v3;
    begin D.Step(2217); goto B2217 end;
  B2217:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(2230); goto B2230 end else begin D.Step(2225); goto B2225 end;
  B2225:
    D.ResultWord(51);
    PC := 2230;
    D.Invoke(D.Target(3),10);
    Exit;
  B2230:
    PC := 2233;
    D.Invoke(D.Target(3),1);
    Exit;
  B2233:
    begin D.Step(2551); goto B2551 end;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2240;
    D.Invoke(D.Target(5),7);
    Exit;
  B2240:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(2250); goto B2250 end else begin D.Step(2246); goto B2246 end;
  B2246:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2254); goto B2254 end;
  B2250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+9)] := v3;
    begin D.Step(2254); goto B2254 end;
  B2254:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 47);
    if v2=0 then begin D.Step(2314); goto B2314 end else begin D.Step(2262); goto B2262 end;
  B2262:
    PC := 2265;
    D.Invoke(D.Target(3),1);
    Exit;
  B2265:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 51);
    if v2=0 then begin D.Step(2278); goto B2278 end else begin D.Step(2273); goto B2273 end;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    begin D.Step(2296); goto B2296 end;
  B2278:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2282;
    D.Invoke(D.Target(5),7);
    Exit;
  B2282:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(2292); goto B2292 end else begin D.Step(2288); goto B2288 end;
  B2288:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2296); goto B2296 end;
  B2292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+10)] := v3;
    begin D.Step(2296); goto B2296 end;
  B2296:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(2309); goto B2309 end else begin D.Step(2304); goto B2304 end;
  B2304:
    D.ResultWord(51);
    PC := 2309;
    D.Invoke(D.Target(3),10);
    Exit;
  B2309:
    PC := 2312;
    D.Invoke(D.Target(3),1);
    Exit;
  B2312:
    begin D.Step(2551); goto B2551 end;
  B2314:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>6) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v3)+(v5))] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+9)] := 0;
    begin D.Step(2331); goto B2331 end;
  B2331:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(2373); goto B2373 end else begin D.Step(2339); goto B2339 end;
  B2339:
    PC := 2342;
    D.Invoke(D.Target(3),1);
    Exit;
  B2342:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2346;
    D.Invoke(D.Target(5),7);
    Exit;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(2357); goto B2357 end else begin D.Step(2352); goto B2352 end;
  B2352:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 1;
    begin D.Step(2357); goto B2357 end;
  B2357:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>6) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(Int64(v3)+(v5))] := v7;
    begin D.Step(2331); goto B2331 end;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.ExternalWord(D.Target(3),8);
    v4 := Ord(v3 <> 51);
    if v4=0 then begin D.Step(2389); goto B2389 end else begin D.Step(2384); goto B2384 end;
  B2384:
    D.ResultWord(51);
    PC := 2389;
    D.Invoke(D.Target(3),10);
    Exit;
  B2389:
    PC := 2392;
    D.Invoke(D.Target(3),1);
    Exit;
  B2392:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(2551); goto B2551 end else begin D.Step(2400); goto B2400 end;
  B2400:
    PC := 2403;
    D.Invoke(D.Target(3),1);
    Exit;
  B2403:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 47);
    if v2=0 then begin D.Step(2466); goto B2466 end else begin D.Step(2411); goto B2411 end;
  B2411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    PC := 2417;
    D.Invoke(D.Target(3),1);
    Exit;
  B2417:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 51);
    if v2=0 then begin D.Step(2430); goto B2430 end else begin D.Step(2425); goto B2425 end;
  B2425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    begin D.Step(2551); goto B2551 end;
  B2430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2434;
    D.Invoke(D.Target(5),7);
    Exit;
  B2434:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(2444); goto B2444 end else begin D.Step(2440); goto B2440 end;
  B2440:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2448); goto B2448 end;
  B2444:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+10)] := v3;
    begin D.Step(2448); goto B2448 end;
  B2448:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(2461); goto B2461 end else begin D.Step(2456); goto B2456 end;
  B2456:
    D.ResultWord(51);
    PC := 2461;
    D.Invoke(D.Target(3),10);
    Exit;
  B2461:
    PC := 2464;
    D.Invoke(D.Target(3),1);
    Exit;
  B2464:
    begin D.Step(2551); goto B2551 end;
  B2466:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2470;
    D.Invoke(D.Target(5),7);
    Exit;
  B2470:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(2480); goto B2480 end else begin D.Step(2476); goto B2476 end;
  B2476:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2484); goto B2484 end;
  B2480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+9)] := v3;
    begin D.Step(2484); goto B2484 end;
  B2484:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 47);
    if v2=0 then begin D.Step(2544); goto B2544 end else begin D.Step(2492); goto B2492 end;
  B2492:
    PC := 2495;
    D.Invoke(D.Target(3),1);
    Exit;
  B2495:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 51);
    if v2=0 then begin D.Step(2508); goto B2508 end else begin D.Step(2503); goto B2503 end;
  B2503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    begin D.Step(2526); goto B2526 end;
  B2508:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2512;
    D.Invoke(D.Target(5),7);
    Exit;
  B2512:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(2522); goto B2522 end else begin D.Step(2518); goto B2518 end;
  B2518:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2526); goto B2526 end;
  B2522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+10)] := v3;
    begin D.Step(2526); goto B2526 end;
  B2526:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(2539); goto B2539 end else begin D.Step(2534); goto B2534 end;
  B2534:
    D.ResultWord(51);
    PC := 2539;
    D.Invoke(D.Target(3),10);
    Exit;
  B2539:
    PC := 2542;
    D.Invoke(D.Target(3),1);
    Exit;
  B2542:
    begin D.Step(2551); goto B2551 end;
  B2544:
    D.ResultWord(47);
    PC := 2549;
    D.Invoke(D.Target(3),10);
    Exit;
  B2549:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2551); goto B2551 end;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2553, B2577, B2582, B2590, B2595, B2602, B2610, B2616, B2618, B2620, B2629, B2641, B2644, B2646, B2650, B2651, B2656, B2664, B2668, B2676, B2680, B2682, B2686, B2692, B2698, B2702, B2703, B2708, B2716, B2721, B2727, B2734, B2739, B2745, B2768, B2775, B2785, B2810, B2815, B2820, B2821, B2826, B2831, B2839, B2844, B2850, B2861, B2870, B2878, B2883;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2553: goto B2553;
      2577: goto B2577;
      2582: goto B2582;
      2590: goto B2590;
      2595: goto B2595;
      2602: goto B2602;
      2610: goto B2610;
      2616: goto B2616;
      2618: goto B2618;
      2620: goto B2620;
      2629: goto B2629;
      2641: goto B2641;
      2644: goto B2644;
      2646: goto B2646;
      2650: goto B2650;
      2651: goto B2651;
      2656: goto B2656;
      2664: goto B2664;
      2668: goto B2668;
      2676: goto B2676;
      2680: goto B2680;
      2682: goto B2682;
      2686: goto B2686;
      2692: goto B2692;
      2698: goto B2698;
      2702: goto B2702;
      2703: goto B2703;
      2708: goto B2708;
      2716: goto B2716;
      2721: goto B2721;
      2727: goto B2727;
      2734: goto B2734;
      2739: goto B2739;
      2745: goto B2745;
      2768: goto B2768;
      2775: goto B2775;
      2785: goto B2785;
      2810: goto B2810;
      2815: goto B2815;
      2820: goto B2820;
      2821: goto B2821;
      2826: goto B2826;
      2831: goto B2831;
      2839: goto B2839;
      2844: goto B2844;
      2850: goto B2850;
      2861: goto B2861;
      2870: goto B2870;
      2878: goto B2878;
      2883: goto B2883;
    else D.Trap('invalid continuation') end;
  B2553:
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.ExternalWord(D.Target(3),7);
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2577;
    D.Invoke(D.Target(7),9);
    Exit;
  B2577:
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 2582;
    D.Invoke(D.Target(3),1);
    Exit;
  B2582:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(2595); goto B2595 end else begin D.Step(2590); goto B2590 end;
  B2590:
    D.ResultWord(50);
    PC := 2595;
    D.Invoke(D.Target(3),10);
    Exit;
  B2595:
    D.Words[D.ExternalAddress(D.Target(3),8)] := 46;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2602); goto B2602 end;
  B2602:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(2821); goto B2821 end else begin D.Step(2610); goto B2610 end;
  B2610:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    PC := 2616;
    D.Invoke(D.Target(3),1);
    Exit;
  B2616:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2618;
    D.Enter(15,D.Frame^);
    Exit;
  B2618:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2820); goto B2820 end else begin D.Step(2620); goto B2620 end;
  B2620:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 2629;
    D.Invoke(D.Target(1),3);
    Exit;
  B2629:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.ExternalAddress(D.Target(1),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2644); goto B2644 end end else begin D.Step(2641); goto B2641 end;
  B2641:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(2644); goto B2644 end;
  B2644:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2651); goto B2651 end else begin D.Step(2646); goto B2646 end;
  B2646:
    D.ResultWord(3);
    PC := 2650;
    D.Invoke(D.Target(3),11);
    Exit;
  B2650:
    D.ReturnFrame();
    Exit;
  B2651:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(2682); goto B2682 end else begin D.Step(2656); goto B2656 end;
  B2656:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2664;
    D.Invoke(D.Target(1),17);
    Exit;
  B2664:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2668;
    D.Invoke(D.Target(1),7);
    Exit;
  B2668:
    D.Words[D.Check(D.Frame^+12)] := 1;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2676;
    D.Invoke(D.Target(1),2);
    Exit;
  B2676:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2680;
    D.Invoke(D.Target(1),4);
    Exit;
  B2680:
    begin D.Step(2686); goto B2686 end;
  B2682:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2686;
    D.Invoke(D.Target(1),5);
    Exit;
  B2686:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(2703); goto B2703 end else begin D.Step(2692); goto B2692 end;
  B2692:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(2703); goto B2703 end else begin D.Step(2698); goto B2698 end;
  B2698:
    D.ResultWord(3);
    PC := 2702;
    D.Invoke(D.Target(3),11);
    Exit;
  B2702:
    D.ReturnFrame();
    Exit;
  B2703:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2716); goto B2716 end else begin D.Step(2708); goto B2708 end;
  B2708:
    D.Words[D.Check(D.Frame^+12)] := 1;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2716;
    D.Invoke(D.Target(1),2);
    Exit;
  B2716:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2739); goto B2739 end else begin D.Step(2721); goto B2721 end;
  B2721:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2739); goto B2739 end else begin D.Step(2727); goto B2727 end;
  B2727:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2739); goto B2739 end else begin D.Step(2734); goto B2734 end;
  B2734:
    D.ResultWord(32);
    PC := 2739;
    D.Invoke(D.Target(3),9);
    Exit;
  B2739:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2745;
    D.Invoke(D.Target(4),1);
    Exit;
  B2745:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := Ord(v14 > 0);
    if v15=0 then begin D.Step(2815); goto B2815 end else begin D.Step(2768); goto B2768 end;
  B2768:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2775;
    D.Invoke(D.Target(4),1);
    Exit;
  B2775:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(2810); goto B2810 end else begin D.Step(2785); goto B2785 end;
  B2785:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>6) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.Words[D.Check(Int64(v1)+(v3))] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(2785); goto B2785 end else begin D.Step(2810); goto B2810 end;
  B2810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2602); goto B2602 end;
  B2815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    begin D.Step(2602); goto B2602 end;
  B2820:
    D.ReturnFrame();
    Exit;
  B2821:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(2831); goto B2831 end else begin D.Step(2826); goto B2826 end;
  B2826:
    D.ResultWord(50);
    PC := 2831;
    D.Invoke(D.Target(3),9);
    Exit;
  B2831:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(2844); goto B2844 end else begin D.Step(2839); goto B2839 end;
  B2839:
    D.ResultWord(51);
    PC := 2844;
    D.Invoke(D.Target(3),10);
    Exit;
  B2844:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2850;
    D.Invoke(D.Target(4),1);
    Exit;
  B2850:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(2)] := v5;
    PC := 2861;
    D.Invoke(D.Target(3),1);
    Exit;
  B2861:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(2577); goto B2577 end else begin D.Step(2870); goto B2870 end;
  B2870:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(2883); goto B2883 end else begin D.Step(2878); goto B2878 end;
  B2878:
    D.ResultWord(16);
    PC := 2883;
    D.Invoke(D.Target(3),9);
    Exit;
  B2883:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2884, B2898, B2901, B2909, B2911, B2914, B2916, B2924, B2929, B2931, B2942, B2950, B2953, B2961, B2966, B2968, B2974, B2977, B2985, B3002, B3010, B3013, B3021, B3025, B3027, B3032, B3037, B3039, B3057, B3065, B3070, B3075, B3077, B3094, B3098, B3100, B3103, B3111, B3113, B3121, B3129, B3134, B3136, B3142, B3147, B3149, B3152, B3160, B3165, B3167, B3170, B3179, B3184, B3186, B3191, B3195, B3203, B3205, B3213, B3218, B3220, B3223, B3227, B3235, B3237, B3245, B3248, B3252, B3260, B3262, B3264, B3272, B3277, B3279;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2884: goto B2884;
      2898: goto B2898;
      2901: goto B2901;
      2909: goto B2909;
      2911: goto B2911;
      2914: goto B2914;
      2916: goto B2916;
      2924: goto B2924;
      2929: goto B2929;
      2931: goto B2931;
      2942: goto B2942;
      2950: goto B2950;
      2953: goto B2953;
      2961: goto B2961;
      2966: goto B2966;
      2968: goto B2968;
      2974: goto B2974;
      2977: goto B2977;
      2985: goto B2985;
      3002: goto B3002;
      3010: goto B3010;
      3013: goto B3013;
      3021: goto B3021;
      3025: goto B3025;
      3027: goto B3027;
      3032: goto B3032;
      3037: goto B3037;
      3039: goto B3039;
      3057: goto B3057;
      3065: goto B3065;
      3070: goto B3070;
      3075: goto B3075;
      3077: goto B3077;
      3094: goto B3094;
      3098: goto B3098;
      3100: goto B3100;
      3103: goto B3103;
      3111: goto B3111;
      3113: goto B3113;
      3121: goto B3121;
      3129: goto B3129;
      3134: goto B3134;
      3136: goto B3136;
      3142: goto B3142;
      3147: goto B3147;
      3149: goto B3149;
      3152: goto B3152;
      3160: goto B3160;
      3165: goto B3165;
      3167: goto B3167;
      3170: goto B3170;
      3179: goto B3179;
      3184: goto B3184;
      3186: goto B3186;
      3191: goto B3191;
      3195: goto B3195;
      3203: goto B3203;
      3205: goto B3205;
      3213: goto B3213;
      3218: goto B3218;
      3220: goto B3220;
      3223: goto B3223;
      3227: goto B3227;
      3235: goto B3235;
      3237: goto B3237;
      3245: goto B3245;
      3248: goto B3248;
      3252: goto B3252;
      3260: goto B3260;
      3262: goto B3262;
      3264: goto B3264;
      3272: goto B3272;
      3277: goto B3277;
      3279: goto B3279;
    else D.Trap('invalid continuation') end;
  B2884:
    D.Reserve(11);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+14)] := v4;
    begin D.Step(2898); goto B2898 end;
  B2898:
    PC := 2901;
    D.Invoke(D.Target(3),1);
    Exit;
  B2901:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(2916); goto B2916 end else begin D.Step(2909); goto B2909 end;
  B2909:
    PC := 2911;
    D.Enter(17,D.Frame^);
    Exit;
  B2911:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3167); goto B3167 end else begin D.Step(2914); goto B2914 end;
  B2914:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2916:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(2931); goto B2931 end else begin D.Step(2924); goto B2924 end;
  B2924:
    D.ResultWord(25);
    PC := 2929;
    D.Invoke(D.Target(3),9);
    Exit;
  B2929:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v3);
    PC := 2942;
    D.Invoke(D.Target(1),3);
    Exit;
  B2942:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(3149); goto B3149 end else begin D.Step(2950); goto B2950 end;
  B2950:
    PC := 2953;
    D.Invoke(D.Target(3),1);
    Exit;
  B2953:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(2968); goto B2968 end else begin D.Step(2961); goto B2961 end;
  B2961:
    D.ResultWord(50);
    PC := 2966;
    D.Invoke(D.Target(3),10);
    Exit;
  B2966:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2968:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2974;
    D.Invoke(D.Target(1),5);
    Exit;
  B2974:
    PC := 2977;
    D.Invoke(D.Target(3),1);
    Exit;
  B2977:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(3002); goto B3002 end else begin D.Step(2985); goto B2985 end;
  B2985:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>7) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 53;
    begin D.Step(3100); goto B3100 end;
  B3002:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(3057); goto B3057 end else begin D.Step(3010); goto B3010 end;
  B3010:
    PC := 3013;
    D.Invoke(D.Target(3),1);
    Exit;
  B3013:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 54);
    if v2=0 then begin D.Step(3027); goto B3027 end else begin D.Step(3021); goto B3021 end;
  B3021:
    D.ResultWord(14);
    PC := 3025;
    D.Invoke(D.Target(3),9);
    Exit;
  B3025:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3027:
    v1 := D.ExternalWord(D.Target(3),2);
    if v1=0 then begin D.Step(3039); goto B3039 end else begin D.Step(3032); goto B3032 end;
  B3032:
    D.ResultWord(27);
    PC := 3037;
    D.Invoke(D.Target(3),9);
    Exit;
  B3037:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3039:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := -(v3);
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>7) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v6))] := 54;
    begin D.Step(3100); goto B3100 end;
  B3057:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 54);
    if v2=0 then begin D.Step(3094); goto B3094 end else begin D.Step(3065); goto B3065 end;
  B3065:
    v1 := D.ExternalWord(D.Target(3),2);
    if v1=0 then begin D.Step(3077); goto B3077 end else begin D.Step(3070); goto B3070 end;
  B3070:
    D.ResultWord(27);
    PC := 3075;
    D.Invoke(D.Target(3),9);
    Exit;
  B3075:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3077:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>7) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 54;
    begin D.Step(3100); goto B3100 end;
  B3094:
    D.ResultWord(14);
    PC := 3098;
    D.Invoke(D.Target(3),9);
    Exit;
  B3098:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3100:
    PC := 3103;
    D.Invoke(D.Target(3),1);
    Exit;
  B3103:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 > 6);
    if v3=0 then begin D.Step(3113); goto B3113 end else begin D.Step(3111); goto B3111 end;
  B3111:
    D.Words[D.Check(D.Frame^+5)] := 7;
    begin D.Step(3113); goto B3113 end;
  B3113:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(2974); goto B2974 end else begin D.Step(3121); goto B3121 end;
  B3121:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(3136); goto B3136 end else begin D.Step(3129); goto B3129 end;
  B3129:
    D.ResultWord(51);
    PC := 3134;
    D.Invoke(D.Target(3),10);
    Exit;
  B3134:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3136:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3167); goto B3167 end else begin D.Step(3142); goto B3142 end;
  B3142:
    D.ResultWord(32);
    PC := 3147;
    D.Invoke(D.Target(3),9);
    Exit;
  B3147:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3149:
    PC := 3152;
    D.Invoke(D.Target(3),1);
    Exit;
  B3152:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 48);
    if v2=0 then begin D.Step(3186); goto B3186 end else begin D.Step(3160); goto B3160 end;
  B3160:
    D.ResultWord(48);
    PC := 3165;
    D.Invoke(D.Target(3),10);
    Exit;
  B3165:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3167:
    PC := 3170;
    D.Invoke(D.Target(3),1);
    Exit;
  B3170:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(2898); goto B2898 end else begin D.Step(3179); goto B3179 end;
  B3179:
    D.ResultWord(46);
    PC := 3184;
    D.Invoke(D.Target(3),10);
    Exit;
  B3184:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3186:
    D.Words[D.Check(D.Frame^+7)] := 1;
    PC := 3191;
    D.Invoke(D.Target(3),1);
    Exit;
  B3191:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3195;
    D.Invoke(D.Target(5),7);
    Exit;
  B3195:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3205); goto B3205 end else begin D.Step(3203); goto B3203 end;
  B3203:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3205:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(3220); goto B3220 end else begin D.Step(3213); goto B3213 end;
  B3213:
    D.ResultWord(46);
    PC := 3218;
    D.Invoke(D.Target(3),10);
    Exit;
  B3218:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3220:
    PC := 3223;
    D.Invoke(D.Target(3),1);
    Exit;
  B3223:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3227;
    D.Invoke(D.Target(5),7);
    Exit;
  B3227:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3237); goto B3237 end else begin D.Step(3235); goto B3235 end;
  B3235:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3237:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(3262); goto B3262 end else begin D.Step(3245); goto B3245 end;
  B3245:
    PC := 3248;
    D.Invoke(D.Target(3),1);
    Exit;
  B3248:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3252;
    D.Invoke(D.Target(5),7);
    Exit;
  B3252:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3264); goto B3264 end else begin D.Step(3260); goto B3260 end;
  B3260:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3262:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(3264); goto B3264 end;
  B3264:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(3279); goto B3279 end else begin D.Step(3272); goto B3272 end;
  B3272:
    D.ResultWord(51);
    PC := 3277;
    D.Invoke(D.Target(3),10);
    Exit;
  B3277:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3279:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B3281, B3318, B3326, B3345, B3348, B3357, B3359, B3362, B3373, B3387, B3391, B3393, B3397, B3398, B3404, B3413, B3418, B3426, B3431, B3438, B3445, B3449, B3455, B3465, B3476, B3480, B3486, B3490, B3494, B3499, B3507, B3513, B3515, B3520, B3526, B3530, B3534, B3541, B3553, B3557, B3562, B3577, B3585, B3590, B3592, B3613, B3652, B3657, B3659, B3664, B3698, B3700, B3706, B3727, B3732, B3733, B3741, B3743, B3746, B3747, B3750, B3752, B3757, B3758, B3771, B3779, B3784, B3786, B3789, B3806, B3814, B3822, B3825, B3827, B3836, B3844, B3849, B3850, B3853, B3861, B3867, B3876, B3881, B3883, B3889, B3895, B3899, B3903, B3905, B3911, B3913, B3918, B3923, B3932, B3937, B3941;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      3281: goto B3281;
      3318: goto B3318;
      3326: goto B3326;
      3345: goto B3345;
      3348: goto B3348;
      3357: goto B3357;
      3359: goto B3359;
      3362: goto B3362;
      3373: goto B3373;
      3387: goto B3387;
      3391: goto B3391;
      3393: goto B3393;
      3397: goto B3397;
      3398: goto B3398;
      3404: goto B3404;
      3413: goto B3413;
      3418: goto B3418;
      3426: goto B3426;
      3431: goto B3431;
      3438: goto B3438;
      3445: goto B3445;
      3449: goto B3449;
      3455: goto B3455;
      3465: goto B3465;
      3476: goto B3476;
      3480: goto B3480;
      3486: goto B3486;
      3490: goto B3490;
      3494: goto B3494;
      3499: goto B3499;
      3507: goto B3507;
      3513: goto B3513;
      3515: goto B3515;
      3520: goto B3520;
      3526: goto B3526;
      3530: goto B3530;
      3534: goto B3534;
      3541: goto B3541;
      3553: goto B3553;
      3557: goto B3557;
      3562: goto B3562;
      3577: goto B3577;
      3585: goto B3585;
      3590: goto B3590;
      3592: goto B3592;
      3613: goto B3613;
      3652: goto B3652;
      3657: goto B3657;
      3659: goto B3659;
      3664: goto B3664;
      3698: goto B3698;
      3700: goto B3700;
      3706: goto B3706;
      3727: goto B3727;
      3732: goto B3732;
      3733: goto B3733;
      3741: goto B3741;
      3743: goto B3743;
      3746: goto B3746;
      3747: goto B3747;
      3750: goto B3750;
      3752: goto B3752;
      3757: goto B3757;
      3758: goto B3758;
      3771: goto B3771;
      3779: goto B3779;
      3784: goto B3784;
      3786: goto B3786;
      3789: goto B3789;
      3806: goto B3806;
      3814: goto B3814;
      3822: goto B3822;
      3825: goto B3825;
      3827: goto B3827;
      3836: goto B3836;
      3844: goto B3844;
      3849: goto B3849;
      3850: goto B3850;
      3853: goto B3853;
      3861: goto B3861;
      3867: goto B3867;
      3876: goto B3876;
      3881: goto B3881;
      3883: goto B3883;
      3889: goto B3889;
      3895: goto B3895;
      3899: goto B3899;
      3903: goto B3903;
      3905: goto B3905;
      3911: goto B3911;
      3913: goto B3913;
      3918: goto B3918;
      3923: goto B3923;
      3932: goto B3932;
      3937: goto B3937;
      3941: goto B3941;
    else D.Trap('invalid continuation') end;
  B3281:
    D.Reserve(24);
    v1 := D.Pool()+6;
    D.Words[D.Check(D.Frame^+27)] := v1;
    v2 := D.Pool()+13;
    D.Words[D.Check(D.Frame^+26)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v4 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.ExternalWord(D.Target(3),7);
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3318;
    D.Invoke(D.Target(7),9);
    Exit;
  B3318:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3326;
    D.Invoke(D.Target(4),1);
    Exit;
  B3326:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+2)] := 2147483520;
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Global(4)];
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Check(D.Frame^+15)] := v9;
    begin D.Step(3345); goto B3345 end;
  B3345:
    PC := 3348;
    D.Invoke(D.Target(3),1);
    Exit;
  B3348:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(3733); goto B3733 end else begin D.Step(3357); goto B3357 end;
  B3357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3359;
    D.Enter(15,D.Frame^);
    Exit;
  B3359:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3727); goto B3727 end else begin D.Step(3362); goto B3362 end;
  B3362:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 3373;
    D.Invoke(D.Target(1),3);
    Exit;
  B3373:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.ExternalAddress(D.Target(1),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3391); goto B3391 end end else begin D.Step(3387); goto B3387 end;
  B3387:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(3391); goto B3391 end;
  B3391:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3398); goto B3398 end else begin D.Step(3393); goto B3393 end;
  B3393:
    D.ResultWord(3);
    PC := 3397;
    D.Invoke(D.Target(3),11);
    Exit;
  B3397:
    D.ReturnFrame();
    Exit;
  B3398:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(3426); goto B3426 end else begin D.Step(3404); goto B3404 end;
  B3404:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3413;
    D.Invoke(D.Target(1),17);
    Exit;
  B3413:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3418;
    D.Invoke(D.Target(1),7);
    Exit;
  B3418:
    D.Words[D.Check(D.Frame^+17)] := 2;
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3426;
    D.Invoke(D.Target(1),4);
    Exit;
  B3426:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3431;
    D.Invoke(D.Target(1),5);
    Exit;
  B3431:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(3449); goto B3449 end else begin D.Step(3438); goto B3438 end;
  B3438:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(3449); goto B3449 end else begin D.Step(3445); goto B3445 end;
  B3445:
    D.ResultWord(3);
    PC := 3449;
    D.Invoke(D.Target(3),11);
    Exit;
  B3449:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(3465); goto B3465 end else begin D.Step(3455); goto B3455 end;
  B3455:
    D.Words[D.Check(D.Frame^+17)] := 1;
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3465;
    D.Invoke(D.Target(1),2);
    Exit;
  B3465:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v4);
    PC := 3476;
    D.Invoke(D.Target(1),8);
    Exit;
  B3476:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(3520); goto B3520 end else begin D.Step(3480); goto B3480 end;
  B3480:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3486;
    D.Invoke(D.Target(1),10);
    Exit;
  B3486:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(3499); goto B3499 end else begin D.Step(3490); goto B3490 end;
  B3490:
    D.ResultWord(6);
    PC := 3494;
    D.Invoke(D.Target(3),11);
    Exit;
  B3494:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    begin D.Step(3520); goto B3520 end;
  B3499:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 > v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3513); goto B3513 end end else begin D.Step(3507); goto B3507 end;
  B3507:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(3513); goto B3513 end;
  B3513:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3520); goto B3520 end else begin D.Step(3515); goto B3515 end;
  B3515:
    D.ResultWord(23);
    PC := 3520;
    D.Invoke(D.Target(3),9);
    Exit;
  B3520:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3541); goto B3541 end else begin D.Step(3526); goto B3526 end;
  B3526:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(3534); goto B3534 end else begin D.Step(3530); goto B3530 end;
  B3530:
    D.ResultWord(11);
    PC := 3534;
    D.Invoke(D.Target(3),11);
    Exit;
  B3534:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(3700); goto B3700 end;
  B3541:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3577); goto B3577 end else begin D.Step(3553); goto B3553 end;
  B3553:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(3562); goto B3562 end else begin D.Step(3557); goto B3557 end;
  B3557:
    D.ResultWord(32);
    PC := 3562;
    D.Invoke(D.Target(3),9);
    Exit;
  B3562:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) * (3));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+19)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    begin D.Step(3700); goto B3700 end;
  B3577:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(3592); goto B3592 end else begin D.Step(3585); goto B3585 end;
  B3585:
    D.ResultWord(32);
    PC := 3590;
    D.Invoke(D.Target(3),9);
    Exit;
  B3590:
    begin D.Step(3700); goto B3700 end;
  B3592:
    D.Words[D.Check(D.Frame^+22)] := 1;
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    D.Words[D.Check(D.Frame^+23)] := 1;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+25)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(3698); goto B3698 end else begin D.Step(3613); goto B3613 end;
  B3613:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+19)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+21)] := v5;
    v6 := D.Words[D.Check(D.Frame^+19)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+19)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+23)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>6) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    D.Words[D.Check(D.Frame^+24)] := v12;
    v13 := D.Words[D.Check(D.Frame^+20)];
    v14 := Ord(v12 < v13);
    if v14<>0 then begin D.ResultWord(1); begin D.Step(3657); goto B3657 end end else begin D.Step(3652); goto B3652 end;
  B3652:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(3657); goto B3657 end;
  B3657:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3664); goto B3664 end else begin D.Step(3659); goto B3659 end;
  B3659:
    D.ResultWord(23);
    PC := 3664;
    D.Invoke(D.Target(3),9);
    Exit;
  B3664:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+19)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(D.Frame^+22)] := v9;
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+19)] := v11;
    v12 := D.Words[D.Check(D.Frame^+23)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+23)] := v13;
    v14 := D.Words[D.Check(D.Frame^+25)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(3613); goto B3613 end else begin D.Step(3698); goto B3698 end;
  B3698:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(3700); goto B3700 end;
  B3700:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3706;
    D.Invoke(D.Target(4),1);
    Exit;
  B3706:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    begin D.Step(3758); goto B3758 end;
  B3727:
    D.ResultWord(52);
    PC := 3732;
    D.Invoke(D.Target(3),17);
    Exit;
  B3732:
    D.ReturnFrame();
    Exit;
  B3733:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(3752); goto B3752 end else begin D.Step(3741); goto B3741 end;
  B3741:
    PC := 3743;
    D.Enter(17,D.Frame^);
    Exit;
  B3743:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3747); goto B3747 end else begin D.Step(3746); goto B3746 end;
  B3746:
    D.ReturnFrame();
    Exit;
  B3747:
    PC := 3750;
    D.Invoke(D.Target(3),1);
    Exit;
  B3750:
    begin D.Step(3758); goto B3758 end;
  B3752:
    D.ResultWord(25);
    PC := 3757;
    D.Invoke(D.Target(3),9);
    Exit;
  B3757:
    D.ReturnFrame();
    Exit;
  B3758:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.ExternalWord(D.Target(3),8);
    v4 := Ord(v3 <> 46);
    if v4=0 then begin D.Step(3345); goto B3345 end else begin D.Step(3771); goto B3771 end;
  B3771:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 57);
    if v2=0 then begin D.Step(3784); goto B3784 end else begin D.Step(3779); goto B3779 end;
  B3779:
    D.ResultWord(57);
    PC := 3784;
    D.Invoke(D.Target(3),10);
    Exit;
  B3784:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3786); goto B3786 end;
  B3786:
    PC := 3789;
    D.Invoke(D.Target(3),1);
    Exit;
  B3789:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := D.ExternalWord(D.Target(3),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(3),8);
    v3 := Ord(v2 = 53);
    if v3=0 then begin D.Step(3814); goto B3814 end else begin D.Step(3806); goto B3806 end;
  B3806:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(3850); goto B3850 end;
  B3814:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(3836); goto B3836 end else begin D.Step(3822); goto B3822 end;
  B3822:
    PC := 3825;
    D.Invoke(D.Target(3),21);
    Exit;
  B3825:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3850); goto B3850 end else begin D.Step(3827); goto B3827 end;
  B3827:
    v1 := D.ExternalWord(D.Target(3),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3850); goto B3850 end;
  B3836:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 52);
    if v2=0 then begin D.Step(3850); goto B3850 end else begin D.Step(3844); goto B3844 end;
  B3844:
    D.ResultWord(39);
    PC := 3849;
    D.Invoke(D.Target(3),9);
    Exit;
  B3849:
    D.ReturnFrame();
    Exit;
  B3850:
    PC := 3853;
    D.Invoke(D.Target(3),1);
    Exit;
  B3853:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 58);
    if v2=0 then begin PC := 3994; Exit end else begin D.Step(3861); goto B3861 end;
  B3861:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 54);
    if v2=0 then begin D.Step(3883); goto B3883 end else begin D.Step(3867); goto B3867 end;
  B3867:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    if v2=0 then begin PC := 3945; Exit end else begin D.Step(3876); goto B3876 end;
  B3876:
    D.ResultWord(27);
    PC := 3881;
    D.Invoke(D.Target(3),9);
    Exit;
  B3881:
    begin PC := 3945; Exit end;
  B3883:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(3941); goto B3941 end else begin D.Step(3889); goto B3889 end;
  B3889:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3895;
    D.Invoke(D.Target(1),3);
    Exit;
  B3895:
    v1 := D.Argument();
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(3905); goto B3905 end else begin D.Step(3899); goto B3899 end;
  B3899:
    D.ResultWord(12);
    PC := 3903;
    D.Invoke(D.Target(3),11);
    Exit;
  B3903:
    begin D.Step(3918); goto B3918 end;
  B3905:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3911;
    D.Invoke(D.Target(1),10);
    Exit;
  B3911:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3918); goto B3918 end else begin D.Step(3913); goto B3913 end;
  B3913:
    D.ResultWord(27);
    PC := 3918;
    D.Invoke(D.Target(3),9);
    Exit;
  B3918:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3923;
    D.Invoke(D.Target(1),5);
    Exit;
  B3923:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 <= 0);
    if v3=0 then begin PC := 3945; Exit end else begin D.Step(3932); goto B3932 end;
  B3932:
    D.ResultWord(38);
    PC := 3937;
    D.Invoke(D.Target(3),9);
    Exit;
  B3937:
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin PC := 3945; Exit end;
  B3941:
    D.ResultWord(14);
    PC := 3945;
    D.Invoke(D.Target(3),9);
    Exit;
  end;
  procedure Routine18_1;
  label B3945, B3948, B3963, B3971, B3979, B3982, B3984, B3991, B3994, B4000, B4004, B4006, B4027, B4035, B4043, B4046, B4048, B4055, B4058, B4060, B4064, B4070, B4087, B4095, B4099, B4106, B4113, B4120, B4127, B4134, B4141, B4148, B4155, B4162, B4169, B4183, B4195, B4202, B4206, B4213, B4220, B4224, B4239, B4243, B4244, B4253, B4259, B4264, B4270, B4275, B4279, B4286, B4294, B4301, B4308, B4316, B4323, B4330, B4338, B4345, B4352, B4366, B4378, B4385, B4389, B4396, B4403, B4407, B4419, B4420, B4428, B4434, B4438, B4451, B4459, B4464, B4467, B4470, B4478, B4479, B4488, B4491;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3945: goto B3945;
      3948: goto B3948;
      3963: goto B3963;
      3971: goto B3971;
      3979: goto B3979;
      3982: goto B3982;
      3984: goto B3984;
      3991: goto B3991;
      3994: goto B3994;
      4000: goto B4000;
      4004: goto B4004;
      4006: goto B4006;
      4027: goto B4027;
      4035: goto B4035;
      4043: goto B4043;
      4046: goto B4046;
      4048: goto B4048;
      4055: goto B4055;
      4058: goto B4058;
      4060: goto B4060;
      4064: goto B4064;
      4070: goto B4070;
      4087: goto B4087;
      4095: goto B4095;
      4099: goto B4099;
      4106: goto B4106;
      4113: goto B4113;
      4120: goto B4120;
      4127: goto B4127;
      4134: goto B4134;
      4141: goto B4141;
      4148: goto B4148;
      4155: goto B4155;
      4162: goto B4162;
      4169: goto B4169;
      4183: goto B4183;
      4195: goto B4195;
      4202: goto B4202;
      4206: goto B4206;
      4213: goto B4213;
      4220: goto B4220;
      4224: goto B4224;
      4239: goto B4239;
      4243: goto B4243;
      4244: goto B4244;
      4253: goto B4253;
      4259: goto B4259;
      4264: goto B4264;
      4270: goto B4270;
      4275: goto B4275;
      4279: goto B4279;
      4286: goto B4286;
      4294: goto B4294;
      4301: goto B4301;
      4308: goto B4308;
      4316: goto B4316;
      4323: goto B4323;
      4330: goto B4330;
      4338: goto B4338;
      4345: goto B4345;
      4352: goto B4352;
      4366: goto B4366;
      4378: goto B4378;
      4385: goto B4385;
      4389: goto B4389;
      4396: goto B4396;
      4403: goto B4403;
      4407: goto B4407;
      4419: goto B4419;
      4420: goto B4420;
      4428: goto B4428;
      4434: goto B4434;
      4438: goto B4438;
      4451: goto B4451;
      4459: goto B4459;
      4464: goto B4464;
      4467: goto B4467;
      4470: goto B4470;
      4478: goto B4478;
      4479: goto B4479;
      4488: goto B4488;
      4491: goto B4491;
    else D.Trap('invalid continuation') end;
  B3945:
    PC := 3948;
    D.Invoke(D.Target(3),1);
    Exit;
  B3948:
    v1 := D.ExternalWord(D.Target(3),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(3),8);
    v3 := Ord(v2 = 53);
    if v3=0 then begin D.Step(3971); goto B3971 end else begin D.Step(3963); goto B3963 end;
  B3963:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(3991); goto B3991 end;
  B3971:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(3991); goto B3991 end else begin D.Step(3979); goto B3979 end;
  B3979:
    PC := 3982;
    D.Invoke(D.Target(3),21);
    Exit;
  B3982:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3991); goto B3991 end else begin D.Step(3984); goto B3984 end;
  B3984:
    v1 := D.ExternalWord(D.Target(3),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3991); goto B3991 end;
  B3991:
    PC := 3994;
    D.Invoke(D.Target(3),1);
    Exit;
  B3994:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 59);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4004); goto B4004 end end else begin D.Step(4000); goto B4000 end;
  B4000:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 60);
    D.ResultWord(v2);
    begin D.Step(4004); goto B4004 end;
  B4004:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4060); goto B4060 end else begin D.Step(4006); goto B4006 end;
  B4006:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.ExternalWord(D.Target(3),8);
    if (v2<0) or (v2>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.ExternalWord(D.Target(3),8);
    v4 := Ord(v3 = 53);
    if v4=0 then begin D.Step(4035); goto B4035 end else begin D.Step(4027); goto B4027 end;
  B4027:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(4055); goto B4055 end;
  B4035:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(4055); goto B4055 end else begin D.Step(4043); goto B4043 end;
  B4043:
    PC := 4046;
    D.Invoke(D.Target(3),21);
    Exit;
  B4046:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4055); goto B4055 end else begin D.Step(4048); goto B4048 end;
  B4048:
    v1 := D.ExternalWord(D.Target(3),8);
    if (v1<0) or (v1>72) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(4055); goto B4055 end;
  B4055:
    PC := 4058;
    D.Invoke(D.Target(3),1);
    Exit;
  B4058:
    begin D.Step(4064); goto B4064 end;
  B4060:
    D.Words[D.Check(D.Frame^+18)] := 57;
    begin D.Step(4064); goto B4064 end;
  B4064:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4070;
    D.Invoke(D.Target(4),1);
    Exit;
  B4070:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+15)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v6 = 54);
    if v7=0 then begin D.Step(4253); goto B4253 end else begin D.Step(4087); goto B4087 end;
  B4087:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4243); goto B4243 end else begin D.Step(4095); goto B4095 end;
  B4095:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4099:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(4113); goto B4113 end else begin D.Step(4106); goto B4106 end;
  B4106:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := -(v1);
    D.Words[D.ExternalAddress(D.Target(3),3)] := v2;
    begin D.Step(4113); goto B4113 end;
  B4113:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(4244); goto B4244 end;
  B4120:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(4134); goto B4134 end else begin D.Step(4127); goto B4127 end;
  B4127:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := RealBits(-RealValue(v1));
    D.Words[D.ExternalAddress(D.Target(3),4)] := v2;
    begin D.Step(4134); goto B4134 end;
  B4134:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(4244); goto B4244 end;
  B4141:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(4155); goto B4155 end else begin D.Step(4148); goto B4148 end;
  B4148:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := RealBits(-RealValue(v1));
    D.Words[D.ExternalAddress(D.Target(3),4)] := v2;
    begin D.Step(4155); goto B4155 end;
  B4155:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(4244); goto B4244 end;
  B4162:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(4183); goto B4183 end else begin D.Step(4169); goto B4169 end;
  B4169:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := RealBits(-RealValue(v1));
    D.Words[D.ExternalAddress(D.Target(3),4)] := v2;
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := RealBits(-RealValue(v3));
    D.Words[D.ExternalAddress(D.Target(3),3)] := v4;
    begin D.Step(4183); goto B4183 end;
  B4183:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(Int64(v3)+4)] := v4;
    begin D.Step(4244); goto B4244 end;
  B4195:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 <> 57);
    if v2=0 then begin D.Step(4206); goto B4206 end else begin D.Step(4202); goto B4202 end;
  B4202:
    D.ResultWord(13);
    PC := 4206;
    D.Invoke(D.Target(3),9);
    Exit;
  B4206:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(4244); goto B4244 end;
  B4213:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 <> 57);
    if v2=0 then begin D.Step(4224); goto B4224 end else begin D.Step(4220); goto B4220 end;
  B4220:
    D.ResultWord(13);
    PC := 4224;
    D.Invoke(D.Target(3),9);
    Exit;
  B4224:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 4239;
    D.Invoke(D.Target(8),17);
    Exit;
  B4239:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(4244); goto B4244 end;
  B4243:
    v1 := D.Argument();
    begin D.Step(4244); goto B4244 end;
  B4244:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.ExternalWord(D.Target(3),2);
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(4438); goto B4438 end;
  B4253:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(4434); goto B4434 end else begin D.Step(4259); goto B4259 end;
  B4259:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 4264;
    D.Invoke(D.Target(1),5);
    Exit;
  B4264:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4270;
    D.Invoke(D.Target(1),10);
    Exit;
  B4270:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4419); goto B4419 end else begin D.Step(4275); goto B4275 end;
  B4275:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4279:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(4294); goto B4294 end else begin D.Step(4286); goto B4286 end;
  B4286:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := -(v3);
    D.Words[D.Check(Int64(v1)+3)] := v4;
    begin D.Step(4420); goto B4420 end;
  B4294:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(4420); goto B4420 end;
  B4301:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(4316); goto B4316 end else begin D.Step(4308); goto B4308 end;
  B4308:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := RealBits(-RealValue(v3));
    D.Words[D.Check(Int64(v1)+3)] := v4;
    begin D.Step(4420); goto B4420 end;
  B4316:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(4420); goto B4420 end;
  B4323:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(4338); goto B4338 end else begin D.Step(4330); goto B4330 end;
  B4330:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := RealBits(-RealValue(v3));
    D.Words[D.Check(Int64(v1)+3)] := v4;
    begin D.Step(4420); goto B4420 end;
  B4338:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(4420); goto B4420 end;
  B4345:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(4366); goto B4366 end else begin D.Step(4352); goto B4352 end;
  B4352:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := RealBits(-RealValue(v3));
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := RealBits(-RealValue(v7));
    D.Words[D.Check(Int64(v5)+4)] := v8;
    begin D.Step(4420); goto B4420 end;
  B4366:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    begin D.Step(4420); goto B4420 end;
  B4378:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 <> 57);
    if v2=0 then begin D.Step(4389); goto B4389 end else begin D.Step(4385); goto B4385 end;
  B4385:
    D.ResultWord(13);
    PC := 4389;
    D.Invoke(D.Target(3),9);
    Exit;
  B4389:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(4420); goto B4420 end;
  B4396:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 <> 57);
    if v2=0 then begin D.Step(4407); goto B4407 end else begin D.Step(4403); goto B4403 end;
  B4403:
    D.ResultWord(13);
    PC := 4407;
    D.Invoke(D.Target(3),9);
    Exit;
  B4407:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    begin D.Step(4420); goto B4420 end;
  B4419:
    v1 := D.Argument();
    begin D.Step(4420); goto B4420 end;
  B4420:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 4428;
    D.Invoke(D.Target(1),10);
    Exit;
  B4428:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    begin D.Step(4438); goto B4438 end;
  B4434:
    D.ResultWord(14);
    PC := 4438;
    D.Invoke(D.Target(3),9);
    Exit;
  B4438:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.ExternalWord(D.Target(3),8);
    v4 := Ord(v3 <> 46);
    if v4=0 then begin PC := 3786; Exit end else begin D.Step(4451); goto B4451 end;
  B4451:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 57);
    if v2=0 then begin D.Step(4464); goto B4464 end else begin D.Step(4459); goto B4459 end;
  B4459:
    D.ResultWord(57);
    PC := 4464;
    D.Invoke(D.Target(3),10);
    Exit;
  B4464:
    PC := 4467;
    D.Invoke(D.Target(3),4);
    Exit;
  B4467:
    PC := 4470;
    D.Invoke(D.Target(3),1);
    Exit;
  B4470:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 52);
    if v2=0 then begin D.Step(4479); goto B4479 end else begin D.Step(4478); goto B4478 end;
  B4478:
    D.ReturnFrame();
    Exit;
  B4479:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin PC := 3318; Exit end else begin D.Step(4488); goto B4488 end;
  B4488:
    PC := 4491;
    D.Invoke(D.Target(3),6);
    Exit;
  B4491:
    begin PC := 3318; Exit end;
  end;
  procedure Routine19;
  label B4494, B4506, B4510, B4513, B4520, B4525, B4530, B4538, B4539, B4549, B4552, B4557, B4567, B4570, B4572, B4575, B4577, B4578, B4586, B4591, B4596, B4598, B4601, B4609, B4615, B4617, B4621, B4629, B4634, B4637, B4638, B4643, B4648, B4651, B4653, B4658, B4659, B4668, B4680, B4685, B4686, B4707, B4712, B4718, B4736, B4737, B4745, B4753, B4758, B4761, B4770, B4773;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4494: goto B4494;
      4506: goto B4506;
      4510: goto B4510;
      4513: goto B4513;
      4520: goto B4520;
      4525: goto B4525;
      4530: goto B4530;
      4538: goto B4538;
      4539: goto B4539;
      4549: goto B4549;
      4552: goto B4552;
      4557: goto B4557;
      4567: goto B4567;
      4570: goto B4570;
      4572: goto B4572;
      4575: goto B4575;
      4577: goto B4577;
      4578: goto B4578;
      4586: goto B4586;
      4591: goto B4591;
      4596: goto B4596;
      4598: goto B4598;
      4601: goto B4601;
      4609: goto B4609;
      4615: goto B4615;
      4617: goto B4617;
      4621: goto B4621;
      4629: goto B4629;
      4634: goto B4634;
      4637: goto B4637;
      4638: goto B4638;
      4643: goto B4643;
      4648: goto B4648;
      4651: goto B4651;
      4653: goto B4653;
      4658: goto B4658;
      4659: goto B4659;
      4668: goto B4668;
      4680: goto B4680;
      4685: goto B4685;
      4686: goto B4686;
      4707: goto B4707;
      4712: goto B4712;
      4718: goto B4718;
      4736: goto B4736;
      4737: goto B4737;
      4745: goto B4745;
      4753: goto B4753;
      4758: goto B4758;
      4761: goto B4761;
      4770: goto B4770;
      4773: goto B4773;
    else D.Trap('invalid continuation') end;
  B4494:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),7);
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4506;
    D.Invoke(D.Target(7),9);
    Exit;
  B4506:
    D.ResultWord(2);
    PC := 4510;
    D.Invoke(D.Target(3),7);
    Exit;
  B4510:
    PC := 4513;
    D.Invoke(D.Target(3),1);
    Exit;
  B4513:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 > 5);
    if v2=0 then begin D.Step(4539); goto B4539 end else begin D.Step(4520); goto B4520 end;
  B4520:
    D.ResultWord(22);
    PC := 4525;
    D.Invoke(D.Target(3),9);
    Exit;
  B4525:
    D.ResultWord(46);
    PC := 4530;
    D.Invoke(D.Target(3),17);
    Exit;
  B4530:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 52);
    if v2=0 then begin D.Step(4506); goto B4506 end else begin D.Step(4538); goto B4538 end;
  B4538:
    D.ReturnFrame();
    Exit;
  B4539:
    v1 := D.ExternalWord(D.Target(3),8);
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.ResultWord(1);
    PC := 4549;
    D.Invoke(D.Target(3),7);
    Exit;
  B4549:
    PC := 4552;
    D.Invoke(D.Target(3),1);
    Exit;
  B4552:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(4578); goto B4578 end else begin D.Step(4557); goto B4557 end;
  B4557:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(4578); goto B4578 end else begin D.Step(4567); goto B4567 end;
  B4567:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4570;
    D.Enter(7,D.Frame^);
    Exit;
  B4570:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4577); goto B4577 end else begin D.Step(4572); goto B4572 end;
  B4572:
    PC := 4575;
    D.Invoke(D.Target(3),1);
    Exit;
  B4575:
    begin D.Step(4578); goto B4578 end;
  B4577:
    D.ReturnFrame();
    Exit;
  B4578:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(4591); goto B4591 end else begin D.Step(4586); goto B4586 end;
  B4586:
    D.ResultWord(50);
    PC := 4591;
    D.Invoke(D.Target(3),10);
    Exit;
  B4591:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 4596;
    D.Invoke(D.Target(3),22);
    Exit;
  B4596:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4736); goto B4736 end else begin D.Step(4598); goto B4598 end;
  B4598:
    PC := 4601;
    D.Invoke(D.Target(3),1);
    Exit;
  B4601:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 46);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4615); goto B4615 end end else begin D.Step(4609); goto B4609 end;
  B4609:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 51);
    D.ResultWord(v2);
    begin D.Step(4615); goto B4615 end;
  B4615:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4621); goto B4621 end else begin D.Step(4617); goto B4617 end;
  B4617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(4659); goto B4659 end;
  B4621:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(4653); goto B4653 end else begin D.Step(4629); goto B4629 end;
  B4629:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4634;
    D.Invoke(D.Target(3),22);
    Exit;
  B4634:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4638); goto B4638 end else begin D.Step(4637); goto B4637 end;
  B4637:
    D.ReturnFrame();
    Exit;
  B4638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(4648); goto B4648 end else begin D.Step(4643); goto B4643 end;
  B4643:
    D.ResultWord(23);
    PC := 4648;
    D.Invoke(D.Target(3),9);
    Exit;
  B4648:
    PC := 4651;
    D.Invoke(D.Target(3),1);
    Exit;
  B4651:
    begin D.Step(4659); goto B4659 end;
  B4653:
    D.ResultWord(23);
    PC := 4658;
    D.Invoke(D.Target(3),9);
    Exit;
  B4658:
    D.ReturnFrame();
    Exit;
  B4659:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4707); goto B4707 end else begin D.Step(4668); goto B4668 end;
  B4668:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord((Cardinal(7)<32) and Odd(Cardinal(v3) shr (7 and 31)));
    if v4=0 then begin D.Step(4686); goto B4686 end else begin D.Step(4680); goto B4680 end;
  B4680:
    D.ResultWord(23);
    PC := 4685;
    D.Invoke(D.Target(3),9);
    Exit;
  B4685:
    D.ReturnFrame();
    Exit;
  B4686:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := v3 or (128);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(4668); goto B4668 end else begin D.Step(4707); goto B4707 end;
  B4707:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(4737); goto B4737 end else begin D.Step(4712); goto B4712 end;
  B4712:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4718;
    D.Invoke(D.Target(4),1);
    Exit;
  B4718:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    begin D.Step(4737); goto B4737 end;
  B4736:
    D.ReturnFrame();
    Exit;
  B4737:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(4591); goto B4591 end else begin D.Step(4745); goto B4745 end;
  B4745:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(4758); goto B4758 end else begin D.Step(4753); goto B4753 end;
  B4753:
    D.ResultWord(51);
    PC := 4758;
    D.Invoke(D.Target(3),10);
    Exit;
  B4758:
    PC := 4761;
    D.Invoke(D.Target(3),1);
    Exit;
  B4761:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(4506); goto B4506 end else begin D.Step(4770); goto B4770 end;
  B4770:
    PC := 4773;
    D.Invoke(D.Target(1),14);
    Exit;
  B4773:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B4774, B4793, B4796, B4804, B4809, B4810, B4813, B4821, B4826, B4827, B4838, B4842, B4846, B4853, B4857, B4859, B4865, B4869, B4873, B4879, B4883, B4884, B4891, B4893, B4897, B4898, B4901, B4909, B4914, B4915, B4918, B4922, B4929, B4941, B4943, B4944, B4950, B4955, B4961, B4967, B4973, B4981, B4985, B4993, B4996, B5004, B5009, B5010, B5018, B5023;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4774: goto B4774;
      4793: goto B4793;
      4796: goto B4796;
      4804: goto B4804;
      4809: goto B4809;
      4810: goto B4810;
      4813: goto B4813;
      4821: goto B4821;
      4826: goto B4826;
      4827: goto B4827;
      4838: goto B4838;
      4842: goto B4842;
      4846: goto B4846;
      4853: goto B4853;
      4857: goto B4857;
      4859: goto B4859;
      4865: goto B4865;
      4869: goto B4869;
      4873: goto B4873;
      4879: goto B4879;
      4883: goto B4883;
      4884: goto B4884;
      4891: goto B4891;
      4893: goto B4893;
      4897: goto B4897;
      4898: goto B4898;
      4901: goto B4901;
      4909: goto B4909;
      4914: goto B4914;
      4915: goto B4915;
      4918: goto B4918;
      4922: goto B4922;
      4929: goto B4929;
      4941: goto B4941;
      4943: goto B4943;
      4944: goto B4944;
      4950: goto B4950;
      4955: goto B4955;
      4961: goto B4961;
      4967: goto B4967;
      4973: goto B4973;
      4981: goto B4981;
      4985: goto B4985;
      4993: goto B4993;
      4996: goto B4996;
      5004: goto B5004;
      5009: goto B5009;
      5010: goto B5010;
      5018: goto B5018;
      5023: goto B5023;
    else D.Trap('invalid continuation') end;
  B4774:
    D.Reserve(4);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.ExternalWord(D.Target(3),7);
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4793;
    D.Invoke(D.Target(7),9);
    Exit;
  B4793:
    PC := 4796;
    D.Invoke(D.Target(3),1);
    Exit;
  B4796:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(4810); goto B4810 end else begin D.Step(4804); goto B4804 end;
  B4804:
    D.ResultWord(50);
    PC := 4809;
    D.Invoke(D.Target(3),10);
    Exit;
  B4809:
    D.ReturnFrame();
    Exit;
  B4810:
    PC := 4813;
    D.Invoke(D.Target(3),1);
    Exit;
  B4813:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(4827); goto B4827 end else begin D.Step(4821); goto B4821 end;
  B4821:
    D.ResultWord(25);
    PC := 4826;
    D.Invoke(D.Target(3),9);
    Exit;
  B4826:
    D.ReturnFrame();
    Exit;
  B4827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v3);
    PC := 4838;
    D.Invoke(D.Target(1),3);
    Exit;
  B4838:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(4859); goto B4859 end else begin D.Step(4842); goto B4842 end;
  B4842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4846;
    D.Invoke(D.Target(1),7);
    Exit;
  B4846:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 4853;
    D.Invoke(D.Target(1),2);
    Exit;
  B4853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4857;
    D.Invoke(D.Target(1),4);
    Exit;
  B4857:
    begin D.Step(4898); goto B4898 end;
  B4859:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 4865;
    D.Invoke(D.Target(1),3);
    Exit;
  B4865:
    v1 := D.Argument();
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(4893); goto B4893 end else begin D.Step(4869); goto B4869 end;
  B4869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4873;
    D.Invoke(D.Target(1),5);
    Exit;
  B4873:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(4884); goto B4884 end else begin D.Step(4879); goto B4879 end;
  B4879:
    D.ResultWord(1);
    PC := 4883;
    D.Invoke(D.Target(3),11);
    Exit;
  B4883:
    D.ReturnFrame();
    Exit;
  B4884:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 4891;
    D.Invoke(D.Target(1),2);
    Exit;
  B4891:
    begin D.Step(4898); goto B4898 end;
  B4893:
    D.ResultWord(1);
    PC := 4897;
    D.Invoke(D.Target(3),11);
    Exit;
  B4897:
    D.ReturnFrame();
    Exit;
  B4898:
    PC := 4901;
    D.Invoke(D.Target(3),1);
    Exit;
  B4901:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 48);
    if v2=0 then begin D.Step(4915); goto B4915 end else begin D.Step(4909); goto B4909 end;
  B4909:
    D.ResultWord(48);
    PC := 4914;
    D.Invoke(D.Target(3),10);
    Exit;
  B4914:
    D.ReturnFrame();
    Exit;
  B4915:
    PC := 4918;
    D.Invoke(D.Target(3),1);
    Exit;
  B4918:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4922;
    D.Invoke(D.Target(5),6);
    Exit;
  B4922:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 4929;
    D.Invoke(D.Target(1),10);
    Exit;
  B4929:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := 3;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4941;
    D.Invoke(D.Target(7),2);
    Exit;
  B4941:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4944); goto B4944 end else begin D.Step(4943); goto B4943 end;
  B4943:
    D.ReturnFrame();
    Exit;
  B4944:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(4973); goto B4973 end else begin D.Step(4950); goto B4950 end;
  B4950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4961); goto B4961 end else begin D.Step(4955); goto B4955 end;
  B4955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(4967); goto B4967 end;
  B4961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    begin D.Step(4967); goto B4967 end;
  B4967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(4981); goto B4981 end;
  B4973:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+6)] := v6;
    begin D.Step(4981); goto B4981 end;
  B4981:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4985;
    D.Invoke(D.Target(1),8);
    Exit;
  B4985:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 51);
    if v2=0 then begin D.Step(5010); goto B5010 end else begin D.Step(4993); goto B4993 end;
  B4993:
    PC := 4996;
    D.Invoke(D.Target(3),1);
    Exit;
  B4996:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(5009); goto B5009 end else begin D.Step(5004); goto B5004 end;
  B5004:
    D.ResultWord(16);
    PC := 5009;
    D.Invoke(D.Target(3),9);
    Exit;
  B5009:
    D.ReturnFrame();
    Exit;
  B5010:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(4810); goto B4810 end else begin D.Step(5018); goto B5018 end;
  B5018:
    D.ResultWord(46);
    PC := 5023;
    D.Invoke(D.Target(3),10);
    Exit;
  B5023:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B5024, B5037, B5040, B5048, B5053, B5054, B5065, B5073, B5077, B5084, B5086, B5090, B5093, B5101, B5106, B5107, B5109, B5113, B5121, B5129, B5134;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5024: goto B5024;
      5037: goto B5037;
      5040: goto B5040;
      5048: goto B5048;
      5053: goto B5053;
      5054: goto B5054;
      5065: goto B5065;
      5073: goto B5073;
      5077: goto B5077;
      5084: goto B5084;
      5086: goto B5086;
      5090: goto B5090;
      5093: goto B5093;
      5101: goto B5101;
      5106: goto B5106;
      5107: goto B5107;
      5109: goto B5109;
      5113: goto B5113;
      5121: goto B5121;
      5129: goto B5129;
      5134: goto B5134;
    else D.Trap('invalid continuation') end;
  B5024:
    D.Reserve(4);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(3),7);
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5037;
    D.Invoke(D.Target(7),9);
    Exit;
  B5037:
    PC := 5040;
    D.Invoke(D.Target(3),1);
    Exit;
  B5040:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(5054); goto B5054 end else begin D.Step(5048); goto B5048 end;
  B5048:
    D.ResultWord(25);
    PC := 5053;
    D.Invoke(D.Target(3),9);
    Exit;
  B5053:
    D.ReturnFrame();
    Exit;
  B5054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v3);
    PC := 5065;
    D.Invoke(D.Target(1),3);
    Exit;
  B5065:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(5086); goto B5086 end else begin D.Step(5073); goto B5073 end;
  B5073:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5077;
    D.Invoke(D.Target(1),7);
    Exit;
  B5077:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 5084;
    D.Invoke(D.Target(1),2);
    Exit;
  B5084:
    begin D.Step(5090); goto B5090 end;
  B5086:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5090;
    D.Invoke(D.Target(1),5);
    Exit;
  B5090:
    PC := 5093;
    D.Invoke(D.Target(3),1);
    Exit;
  B5093:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(5107); goto B5107 end else begin D.Step(5101); goto B5101 end;
  B5101:
    D.ResultWord(50);
    PC := 5106;
    D.Invoke(D.Target(3),10);
    Exit;
  B5106:
    D.ReturnFrame();
    Exit;
  B5107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5109;
    D.Enter(11,D.Frame^);
    Exit;
  B5109:
    v1 := D.Argument();
    PC := 5113;
    D.Invoke(D.Target(3),1);
    Exit;
  B5113:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(5037); goto B5037 end else begin D.Step(5121); goto B5121 end;
  B5121:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(5134); goto B5134 end else begin D.Step(5129); goto B5129 end;
  B5129:
    D.ResultWord(16);
    PC := 5134;
    D.Invoke(D.Target(3),9);
    Exit;
  B5134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B5135, B5159, B5162, B5164, B5167, B5175, B5177, B5187, B5195, B5197, B5201, B5205, B5209, B5215, B5217, B5221, B5225, B5227, B5233, B5241, B5244, B5249, B5251, B5259, B5268, B5274, B5278, B5284, B5286, B5292, B5302, B5317, B5325, B5333, B5342, B5346, B5349, B5357, B5359, B5362, B5364, B5369, B5374, B5379, B5384, B5387, B5389, B5401, B5415, B5420, B5434, B5446, B5451, B5461, B5471, B5479, B5493, B5506, B5510, B5514, B5519, B5524, B5532, B5545, B5551, B5566, B5577, B5602, B5609, B5613, B5621, B5634, B5640, B5642, B5646, B5650, B5661, B5678, B5682, B5685, B5689, B5697, B5709, B5718, B5726, B5731, B5736, B5741, B5746, B5754, B5757, B5762;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5135: goto B5135;
      5159: goto B5159;
      5162: goto B5162;
      5164: goto B5164;
      5167: goto B5167;
      5175: goto B5175;
      5177: goto B5177;
      5187: goto B5187;
      5195: goto B5195;
      5197: goto B5197;
      5201: goto B5201;
      5205: goto B5205;
      5209: goto B5209;
      5215: goto B5215;
      5217: goto B5217;
      5221: goto B5221;
      5225: goto B5225;
      5227: goto B5227;
      5233: goto B5233;
      5241: goto B5241;
      5244: goto B5244;
      5249: goto B5249;
      5251: goto B5251;
      5259: goto B5259;
      5268: goto B5268;
      5274: goto B5274;
      5278: goto B5278;
      5284: goto B5284;
      5286: goto B5286;
      5292: goto B5292;
      5302: goto B5302;
      5317: goto B5317;
      5325: goto B5325;
      5333: goto B5333;
      5342: goto B5342;
      5346: goto B5346;
      5349: goto B5349;
      5357: goto B5357;
      5359: goto B5359;
      5362: goto B5362;
      5364: goto B5364;
      5369: goto B5369;
      5374: goto B5374;
      5379: goto B5379;
      5384: goto B5384;
      5387: goto B5387;
      5389: goto B5389;
      5401: goto B5401;
      5415: goto B5415;
      5420: goto B5420;
      5434: goto B5434;
      5446: goto B5446;
      5451: goto B5451;
      5461: goto B5461;
      5471: goto B5471;
      5479: goto B5479;
      5493: goto B5493;
      5506: goto B5506;
      5510: goto B5510;
      5514: goto B5514;
      5519: goto B5519;
      5524: goto B5524;
      5532: goto B5532;
      5545: goto B5545;
      5551: goto B5551;
      5566: goto B5566;
      5577: goto B5577;
      5602: goto B5602;
      5609: goto B5609;
      5613: goto B5613;
      5621: goto B5621;
      5634: goto B5634;
      5640: goto B5640;
      5642: goto B5642;
      5646: goto B5646;
      5650: goto B5650;
      5661: goto B5661;
      5678: goto B5678;
      5682: goto B5682;
      5685: goto B5685;
      5689: goto B5689;
      5697: goto B5697;
      5709: goto B5709;
      5718: goto B5718;
      5726: goto B5726;
      5731: goto B5731;
      5736: goto B5736;
      5741: goto B5741;
      5746: goto B5746;
      5754: goto B5754;
      5757: goto B5757;
      5762: goto B5762;
    else D.Trap('invalid continuation') end;
  B5135:
    D.Reserve(15);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+16)] := v4;
    D.ResultWord(61);
    PC := 5159;
    D.Invoke(D.Target(3),16);
    Exit;
  B5159:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5164); goto B5164 end else begin D.Step(5162); goto B5162 end;
  B5162:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5164:
    PC := 5167;
    D.Invoke(D.Target(3),1);
    Exit;
  B5167:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(5177); goto B5177 end else begin D.Step(5175); goto B5175 end;
  B5175:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5177:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    PC := 5187;
    D.Invoke(D.Target(3),1);
    Exit;
  B5187:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(5197); goto B5197 end else begin D.Step(5195); goto B5195 end;
  B5195:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5201;
    D.Invoke(D.Target(1),3);
    Exit;
  B5201:
    v1 := D.Argument();
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(5217); goto B5217 end else begin D.Step(5205); goto B5205 end;
  B5205:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 5209;
    D.Invoke(D.Target(1),5);
    Exit;
  B5209:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(5227); goto B5227 end else begin D.Step(5215); goto B5215 end;
  B5215:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5221;
    D.Invoke(D.Target(1),3);
    Exit;
  B5221:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(5227); goto B5227 end else begin D.Step(5225); goto B5225 end;
  B5225:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5227:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(5233); goto B5233 end;
  B5233:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(5342); goto B5342 end else begin D.Step(5241); goto B5241 end;
  B5241:
    PC := 5244;
    D.Invoke(D.Target(3),1);
    Exit;
  B5244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 7);
    if v2=0 then begin D.Step(5251); goto B5251 end else begin D.Step(5249); goto B5249 end;
  B5249:
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(5251); goto B5251 end;
  B5251:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(5268); goto B5268 end else begin D.Step(5259); goto B5259 end;
  B5259:
    D.Words[D.Check(D.Frame^+14)] := 1;
    D.Words[D.ExternalAddress(D.Target(3),8)] := 51;
    begin D.Step(5233); goto B5233 end;
  B5268:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 5274;
    D.Invoke(D.Target(1),3);
    Exit;
  B5274:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(5286); goto B5286 end else begin D.Step(5278); goto B5278 end;
  B5278:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 5284;
    D.Invoke(D.Target(1),11);
    Exit;
  B5284:
    begin D.Step(5302); goto B5302 end;
  B5286:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 5292;
    D.Invoke(D.Target(4),1);
    Exit;
  B5292:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(5302); goto B5302 end;
  B5302:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v4)],1);
    PC := 5317;
    D.Invoke(D.Target(3),1);
    Exit;
  B5317:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(5233); goto B5233 end else begin D.Step(5325); goto B5325 end;
  B5325:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(5233); goto B5233 end else begin D.Step(5333); goto B5333 end;
  B5333:
    D.Words[D.ExternalAddress(D.Target(3),8)] := 51;
    D.Words[D.Check(D.Frame^+14)] := 1;
    begin D.Step(5233); goto B5233 end;
  B5342:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5359); goto B5359 end else begin D.Step(5346); goto B5346 end;
  B5346:
    PC := 5349;
    D.Invoke(D.Target(3),1);
    Exit;
  B5349:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 48);
    if v2=0 then begin D.Step(5359); goto B5359 end else begin D.Step(5357); goto B5357 end;
  B5357:
    D.Words[D.Check(D.Frame^+14)] := 1;
    begin D.Step(5359); goto B5359 end;
  B5359:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(5389); goto B5389 end else begin D.Step(5362); goto B5362 end;
  B5362:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(5364); goto B5364 end;
  B5364:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5384); goto B5384 end else begin D.Step(5369); goto B5369 end;
  B5369:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5374;
    D.Invoke(D.Target(1),18);
    Exit;
  B5374:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5379;
    D.Invoke(D.Target(1),6);
    Exit;
  B5379:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(5364); goto B5364 end;
  B5384:
    PC := 5387;
    D.Invoke(D.Target(1),12);
    Exit;
  B5387:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5389:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(5471); goto B5471 end else begin D.Step(5401); goto B5401 end;
  B5401:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.ExternalAddress(D.Target(1),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5420); goto B5420 end else begin D.Step(5415); goto B5415 end;
  B5415:
    D.ResultWord(38);
    PC := 5420;
    D.Invoke(D.Target(3),9);
    Exit;
  B5420:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(5461); goto B5461 end else begin D.Step(5434); goto B5434 end;
  B5434:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v1 = v4);
    if v5=0 then begin D.Step(5451); goto B5451 end else begin D.Step(5446); goto B5446 end;
  B5446:
    D.ResultWord(38);
    PC := 5451;
    D.Invoke(D.Target(3),9);
    Exit;
  B5451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5434); goto B5434 end else begin D.Step(5461); goto B5461 end;
  B5461:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5401); goto B5401 end else begin D.Step(5471); goto B5471 end;
  B5471:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5479;
    D.Invoke(D.Target(4),1);
    Exit;
  B5479:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5602); goto B5602 end else begin D.Step(5493); goto B5493 end;
  B5493:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 5506;
    D.Invoke(D.Target(1),3);
    Exit;
  B5506:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(5524); goto B5524 end else begin D.Step(5510); goto B5510 end;
  B5510:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 5514;
    D.Invoke(D.Target(1),5);
    Exit;
  B5514:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5519;
    D.Invoke(D.Target(1),10);
    Exit;
  B5519:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+15)] := v1;
    begin D.Step(5551); goto B5551 end;
  B5524:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5532;
    D.Invoke(D.Target(1),17);
    Exit;
  B5532:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := D.Check(D.Frame^+15);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5545;
    D.Invoke(D.Target(1),13);
    Exit;
  B5545:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5551;
    D.Invoke(D.Target(1),9);
    Exit;
  B5551:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+3)] := 5;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    D.ResultWord(6);
    PC := 5566;
    D.Invoke(D.Target(1),2);
    Exit;
  B5566:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (3));
    D.Words[D.Check(Int64(v1)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v6);
    PC := 5577;
    D.Invoke(D.Target(1),4);
    Exit;
  B5577:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(5493); goto B5493 end else begin D.Step(5602); goto B5602 end;
  B5602:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 5609;
    D.Invoke(D.Target(1),3);
    Exit;
  B5609:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(5642); goto B5642 end else begin D.Step(5613); goto B5613 end;
  B5613:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5621;
    D.Invoke(D.Target(1),17);
    Exit;
  B5621:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := D.Check(D.Frame^+15);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5634;
    D.Invoke(D.Target(1),13);
    Exit;
  B5634:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5640;
    D.Invoke(D.Target(1),9);
    Exit;
  B5640:
    begin D.Step(5650); goto B5650 end;
  B5642:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 5646;
    D.Invoke(D.Target(1),5);
    Exit;
  B5646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5650;
    D.Invoke(D.Target(1),6);
    Exit;
  B5650:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+3)] := 5;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 5661;
    D.Invoke(D.Target(1),2);
    Exit;
  B5661:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Global(17);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v8);
    PC := 5678;
    D.Invoke(D.Target(1),4);
    Exit;
  B5678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5682;
    D.Invoke(D.Target(5),10);
    Exit;
  B5682:
    PC := 5685;
    D.Invoke(D.Target(3),1);
    Exit;
  B5685:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 5689;
    D.Invoke(D.Target(5),2);
    Exit;
  B5689:
    D.ResultWord(100000);
    PC := 5697;
    D.Invoke(D.Target(5),10);
    Exit;
  B5697:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+1)] := 3;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 5709;
    D.Invoke(D.Target(1),10);
    Exit;
  B5709:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5718;
    D.Invoke(D.Target(7),2);
    Exit;
  B5718:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(5726); goto B5726 end;
  B5726:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5746); goto B5746 end else begin D.Step(5731); goto B5731 end;
  B5731:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5736;
    D.Invoke(D.Target(1),6);
    Exit;
  B5736:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5741;
    D.Invoke(D.Target(1),18);
    Exit;
  B5741:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(5726); goto B5726 end;
  B5746:
    v1 := D.ExternalWord(D.Target(3),7);
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5754;
    D.Invoke(D.Target(7),9);
    Exit;
  B5754:
    PC := 5757;
    D.Invoke(D.Target(1),12);
    Exit;
  B5757:
    D.ResultWord(64);
    PC := 5762;
    D.Invoke(D.Target(3),9);
    Exit;
  B5762:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B5764, B5791, B5794, B5802, B5807, B5808, B5819, B5834, B5837, B5841, B5842, B5846, B5851, B5855, B5856, B5860, B5864, B5866, B5871, B5877, B5881, B5882, B5887, B5893, B5898, B5902, B5907, B5908, B5913, B5923, B5930, B5938, B5941, B5949, B5952, B5957, B5958, B5966, B5971, B5974, B5982, B5987, B5992, B5997, B6005, B6019, B6027, B6040, B6059, B6066, B6070, B6072, B6076, B6081, B6087, B6097, B6099, B6105, B6109, B6111, B6115, B6121, B6127, B6131, B6133, B6139, B6149, B6151, B6155, B6157, B6162, B6168, B6174, B6178, B6180, B6186, B6196, B6198, B6202, B6204, B6208, B6210, B6215, B6216, B6219, B6228, B6237, B6242, B6243, B6246, B6254, B6259, B6264;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5764: goto B5764;
      5791: goto B5791;
      5794: goto B5794;
      5802: goto B5802;
      5807: goto B5807;
      5808: goto B5808;
      5819: goto B5819;
      5834: goto B5834;
      5837: goto B5837;
      5841: goto B5841;
      5842: goto B5842;
      5846: goto B5846;
      5851: goto B5851;
      5855: goto B5855;
      5856: goto B5856;
      5860: goto B5860;
      5864: goto B5864;
      5866: goto B5866;
      5871: goto B5871;
      5877: goto B5877;
      5881: goto B5881;
      5882: goto B5882;
      5887: goto B5887;
      5893: goto B5893;
      5898: goto B5898;
      5902: goto B5902;
      5907: goto B5907;
      5908: goto B5908;
      5913: goto B5913;
      5923: goto B5923;
      5930: goto B5930;
      5938: goto B5938;
      5941: goto B5941;
      5949: goto B5949;
      5952: goto B5952;
      5957: goto B5957;
      5958: goto B5958;
      5966: goto B5966;
      5971: goto B5971;
      5974: goto B5974;
      5982: goto B5982;
      5987: goto B5987;
      5992: goto B5992;
      5997: goto B5997;
      6005: goto B6005;
      6019: goto B6019;
      6027: goto B6027;
      6040: goto B6040;
      6059: goto B6059;
      6066: goto B6066;
      6070: goto B6070;
      6072: goto B6072;
      6076: goto B6076;
      6081: goto B6081;
      6087: goto B6087;
      6097: goto B6097;
      6099: goto B6099;
      6105: goto B6105;
      6109: goto B6109;
      6111: goto B6111;
      6115: goto B6115;
      6121: goto B6121;
      6127: goto B6127;
      6131: goto B6131;
      6133: goto B6133;
      6139: goto B6139;
      6149: goto B6149;
      6151: goto B6151;
      6155: goto B6155;
      6157: goto B6157;
      6162: goto B6162;
      6168: goto B6168;
      6174: goto B6174;
      6178: goto B6178;
      6180: goto B6180;
      6186: goto B6186;
      6196: goto B6196;
      6198: goto B6198;
      6202: goto B6202;
      6204: goto B6204;
      6208: goto B6208;
      6210: goto B6210;
      6215: goto B6215;
      6216: goto B6216;
      6219: goto B6219;
      6228: goto B6228;
      6237: goto B6237;
      6242: goto B6242;
      6243: goto B6243;
      6246: goto B6246;
      6254: goto B6254;
      6259: goto B6259;
      6264: goto B6264;
    else D.Trap('invalid continuation') end;
  B5764:
    D.Reserve(8);
    v1 := D.Pool()+20;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v4 := D.Global(10);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.ExternalWord(D.Target(3),7);
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5791;
    D.Invoke(D.Target(7),9);
    Exit;
  B5791:
    PC := 5794;
    D.Invoke(D.Target(3),1);
    Exit;
  B5794:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(5808); goto B5808 end else begin D.Step(5802); goto B5802 end;
  B5802:
    D.ResultWord(25);
    PC := 5807;
    D.Invoke(D.Target(3),9);
    Exit;
  B5807:
    D.ReturnFrame();
    Exit;
  B5808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v3);
    PC := 5819;
    D.Invoke(D.Target(1),3);
    Exit;
  B5819:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.ExternalWord(D.Target(1),4);
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord((v4>=0) and (v4<=5));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(5866); goto B5866 end else begin D.Step(5834); goto B5834 end;
  B5834:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5837:
    D.ResultWord(1);
    PC := 5841;
    D.Invoke(D.Target(3),11);
    Exit;
  B5841:
    D.ReturnFrame();
    Exit;
  B5842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5846;
    D.Invoke(D.Target(1),5);
    Exit;
  B5846:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(5871); goto B5871 end else begin D.Step(5851); goto B5851 end;
  B5851:
    D.ResultWord(1);
    PC := 5855;
    D.Invoke(D.Target(3),11);
    Exit;
  B5855:
    D.ReturnFrame();
    Exit;
  B5856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5860;
    D.Invoke(D.Target(1),7);
    Exit;
  B5860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5864;
    D.Invoke(D.Target(1),4);
    Exit;
  B5864:
    begin D.Step(5871); goto B5871 end;
  B5866:
    v1 := D.Argument();
    D.ResultWord(1);
    PC := 5871;
    D.Invoke(D.Target(3),11);
    Exit;
  B5871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(5882); goto B5882 end else begin D.Step(5877); goto B5877 end;
  B5877:
    D.ResultWord(1);
    PC := 5881;
    D.Invoke(D.Target(3),11);
    Exit;
  B5881:
    D.ReturnFrame();
    Exit;
  B5882:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(5913); goto B5913 end else begin D.Step(5887); goto B5887 end;
  B5887:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 5893;
    D.Invoke(D.Target(1),10);
    Exit;
  B5893:
    D.SaveValues();
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 5898;
    D.Invoke(D.Target(1),10);
    Exit;
  B5898:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(5908); goto B5908 end else begin D.Step(5902); goto B5902 end;
  B5902:
    D.ResultWord(37);
    PC := 5907;
    D.Invoke(D.Target(3),9);
    Exit;
  B5907:
    D.ReturnFrame();
    Exit;
  B5908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(5923); goto B5923 end;
  B5913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 1;
    v2 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 5923;
    D.Invoke(D.Target(1),9);
    Exit;
  B5923:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5930;
    D.Invoke(D.Target(1),2);
    Exit;
  B5930:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 5938;
    D.Invoke(D.Target(1),8);
    Exit;
  B5938:
    PC := 5941;
    D.Invoke(D.Target(3),1);
    Exit;
  B5941:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 52);
    if v2=0 then begin D.Step(5958); goto B5958 end else begin D.Step(5949); goto B5949 end;
  B5949:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(5957); goto B5957 end else begin D.Step(5952); goto B5952 end;
  B5952:
    D.ResultWord(54);
    PC := 5957;
    D.Invoke(D.Target(3),9);
    Exit;
  B5957:
    D.ReturnFrame();
    Exit;
  B5958:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(5971); goto B5971 end else begin D.Step(5966); goto B5966 end;
  B5966:
    D.ResultWord(50);
    PC := 5971;
    D.Invoke(D.Target(3),10);
    Exit;
  B5971:
    PC := 5974;
    D.Invoke(D.Target(3),1);
    Exit;
  B5974:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(5997); goto B5997 end else begin D.Step(5982); goto B5982 end;
  B5982:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(5992); goto B5992 end else begin D.Step(5987); goto B5987 end;
  B5987:
    D.ResultWord(56);
    PC := 5992;
    D.Invoke(D.Target(3),9);
    Exit;
  B5992:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6216); goto B6216 end;
  B5997:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(6210); goto B6210 end else begin D.Step(6005); goto B6005 end;
  B6005:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v4);
    PC := 6019;
    D.Invoke(D.Target(1),3);
    Exit;
  B6019:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(6072); goto B6072 end else begin D.Step(6027); goto B6027 end;
  B6027:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6040;
    D.Invoke(D.Target(1),13);
    Exit;
  B6040:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := 4;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.ExternalWord(D.Target(1),3);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6059;
    D.Invoke(D.Target(1),9);
    Exit;
  B6059:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 6066;
    D.Invoke(D.Target(1),2);
    Exit;
  B6066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6070;
    D.Invoke(D.Target(1),4);
    Exit;
  B6070:
    begin D.Step(6216); goto B6216 end;
  B6072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6076;
    D.Invoke(D.Target(1),5);
    Exit;
  B6076:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(6111); goto B6111 end else begin D.Step(6081); goto B6081 end;
  B6081:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(6099); goto B6099 end else begin D.Step(6087); goto B6087 end;
  B6087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6097;
    D.Invoke(D.Target(1),8);
    Exit;
  B6097:
    begin D.Step(6216); goto B6216 end;
  B6099:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6216); goto B6216 end else begin D.Step(6105); goto B6105 end;
  B6105:
    D.ResultWord(15);
    PC := 6109;
    D.Invoke(D.Target(3),11);
    Exit;
  B6109:
    begin D.Step(6216); goto B6216 end;
  B6111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6157); goto B6157 end else begin D.Step(6115); goto B6115 end;
  B6115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(6133); goto B6133 end else begin D.Step(6121); goto B6121 end;
  B6121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6216); goto B6216 end else begin D.Step(6127); goto B6127 end;
  B6127:
    D.ResultWord(15);
    PC := 6131;
    D.Invoke(D.Target(3),11);
    Exit;
  B6131:
    begin D.Step(6216); goto B6216 end;
  B6133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(6151); goto B6151 end else begin D.Step(6139); goto B6139 end;
  B6139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6149;
    D.Invoke(D.Target(1),8);
    Exit;
  B6149:
    begin D.Step(6216); goto B6216 end;
  B6151:
    D.ResultWord(1);
    PC := 6155;
    D.Invoke(D.Target(3),11);
    Exit;
  B6155:
    begin D.Step(6216); goto B6216 end;
  B6157:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(6204); goto B6204 end else begin D.Step(6162); goto B6162 end;
  B6162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(6180); goto B6180 end else begin D.Step(6168); goto B6168 end;
  B6168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6216); goto B6216 end else begin D.Step(6174); goto B6174 end;
  B6174:
    D.ResultWord(15);
    PC := 6178;
    D.Invoke(D.Target(3),11);
    Exit;
  B6178:
    begin D.Step(6216); goto B6216 end;
  B6180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(6198); goto B6198 end else begin D.Step(6186); goto B6186 end;
  B6186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6196;
    D.Invoke(D.Target(1),8);
    Exit;
  B6196:
    begin D.Step(6216); goto B6216 end;
  B6198:
    D.ResultWord(1);
    PC := 6202;
    D.Invoke(D.Target(3),11);
    Exit;
  B6202:
    begin D.Step(6216); goto B6216 end;
  B6204:
    D.ResultWord(1);
    PC := 6208;
    D.Invoke(D.Target(3),11);
    Exit;
  B6208:
    begin D.Step(6216); goto B6216 end;
  B6210:
    D.ResultWord(25);
    PC := 6215;
    D.Invoke(D.Target(3),9);
    Exit;
  B6215:
    D.ReturnFrame();
    Exit;
  B6216:
    PC := 6219;
    D.Invoke(D.Target(3),1);
    Exit;
  B6219:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 51);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6243); goto B6243 end else begin D.Step(6228); goto B6228 end;
  B6228:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(5971); goto B5971 end else begin D.Step(6237); goto B6237 end;
  B6237:
    D.ResultWord(46);
    PC := 6242;
    D.Invoke(D.Target(3),10);
    Exit;
  B6242:
    D.ReturnFrame();
    Exit;
  B6243:
    PC := 6246;
    D.Invoke(D.Target(3),1);
    Exit;
  B6246:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(6259); goto B6259 end else begin D.Step(6254); goto B6254 end;
  B6254:
    D.ResultWord(16);
    PC := 6259;
    D.Invoke(D.Target(3),9);
    Exit;
  B6259:
    D.ResultWord(64);
    PC := 6264;
    D.Invoke(D.Target(3),9);
    Exit;
  B6264:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B6265, B6274, B6277, B6285, B6290, B6295, B6297, B6303, B6311, B6325, B6329, B6333, B6346, B6365, B6372, B6376, B6378, B6386, B6391, B6396, B6401, B6402, B6405, B6414, B6422, B6427, B6428, B6431, B6439, B6444;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6265: goto B6265;
      6274: goto B6274;
      6277: goto B6277;
      6285: goto B6285;
      6290: goto B6290;
      6295: goto B6295;
      6297: goto B6297;
      6303: goto B6303;
      6311: goto B6311;
      6325: goto B6325;
      6329: goto B6329;
      6333: goto B6333;
      6346: goto B6346;
      6365: goto B6365;
      6372: goto B6372;
      6376: goto B6376;
      6378: goto B6378;
      6386: goto B6386;
      6391: goto B6391;
      6396: goto B6396;
      6401: goto B6401;
      6402: goto B6402;
      6405: goto B6405;
      6414: goto B6414;
      6422: goto B6422;
      6427: goto B6427;
      6428: goto B6428;
      6431: goto B6431;
      6439: goto B6439;
      6444: goto B6444;
    else D.Trap('invalid continuation') end;
  B6265:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    begin D.Step(6274); goto B6274 end;
  B6274:
    PC := 6277;
    D.Invoke(D.Target(3),1);
    Exit;
  B6277:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(6303); goto B6303 end else begin D.Step(6285); goto B6285 end;
  B6285:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(6297); goto B6297 end else begin D.Step(6290); goto B6290 end;
  B6290:
    D.ResultWord(57);
    PC := 6295;
    D.Invoke(D.Target(3),9);
    Exit;
  B6295:
    begin D.Step(6402); goto B6402 end;
  B6297:
    D.Words[D.Global(6)] := 4;
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6402); goto B6402 end;
  B6303:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(6378); goto B6378 end else begin D.Step(6311); goto B6311 end;
  B6311:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v4);
    PC := 6325;
    D.Invoke(D.Target(1),3);
    Exit;
  B6325:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(6333); goto B6333 end else begin D.Step(6329); goto B6329 end;
  B6329:
    D.ResultWord(1);
    PC := 6333;
    D.Invoke(D.Target(3),11);
    Exit;
  B6333:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6346;
    D.Invoke(D.Target(1),13);
    Exit;
  B6346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+3)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.ExternalWord(D.Target(1),3);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6365;
    D.Invoke(D.Target(1),9);
    Exit;
  B6365:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 6372;
    D.Invoke(D.Target(1),2);
    Exit;
  B6372:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6376;
    D.Invoke(D.Target(1),4);
    Exit;
  B6376:
    begin D.Step(6402); goto B6402 end;
  B6378:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 51);
    if v2=0 then begin D.Step(6396); goto B6396 end else begin D.Step(6386); goto B6386 end;
  B6386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6396); goto B6396 end else begin D.Step(6391); goto B6391 end;
  B6391:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6428); goto B6428 end else begin D.Step(6396); goto B6396 end;
  B6396:
    D.ResultWord(25);
    PC := 6401;
    D.Invoke(D.Target(3),9);
    Exit;
  B6401:
    D.ReturnFrame();
    Exit;
  B6402:
    PC := 6405;
    D.Invoke(D.Target(3),1);
    Exit;
  B6405:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 51);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6428); goto B6428 end else begin D.Step(6414); goto B6414 end;
  B6414:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(6274); goto B6274 end else begin D.Step(6422); goto B6422 end;
  B6422:
    D.ResultWord(46);
    PC := 6427;
    D.Invoke(D.Target(3),10);
    Exit;
  B6427:
    D.ReturnFrame();
    Exit;
  B6428:
    PC := 6431;
    D.Invoke(D.Target(3),1);
    Exit;
  B6431:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(6444); goto B6444 end else begin D.Step(6439); goto B6439 end;
  B6439:
    D.ResultWord(16);
    PC := 6444;
    D.Invoke(D.Target(3),9);
    Exit;
  B6444:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B6445, B6463, B6467, B6470, B6478, B6483, B6484, B6516, B6529, B6534, B6549, B6554, B6559, B6564, B6569, B6572, B6577, B6587, B6589, B6599, B6606, B6610, B6613, B6621, B6625, B6633, B6638, B6639, B6643, B6651, B6654, B6662, B6674, B6677, B6684, B6697, B6700, B6708, B6721, B6724;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6445: goto B6445;
      6463: goto B6463;
      6467: goto B6467;
      6470: goto B6470;
      6478: goto B6478;
      6483: goto B6483;
      6484: goto B6484;
      6516: goto B6516;
      6529: goto B6529;
      6534: goto B6534;
      6549: goto B6549;
      6554: goto B6554;
      6559: goto B6559;
      6564: goto B6564;
      6569: goto B6569;
      6572: goto B6572;
      6577: goto B6577;
      6587: goto B6587;
      6589: goto B6589;
      6599: goto B6599;
      6606: goto B6606;
      6610: goto B6610;
      6613: goto B6613;
      6621: goto B6621;
      6625: goto B6625;
      6633: goto B6633;
      6638: goto B6638;
      6639: goto B6639;
      6643: goto B6643;
      6651: goto B6651;
      6654: goto B6654;
      6662: goto B6662;
      6674: goto B6674;
      6677: goto B6677;
      6684: goto B6684;
      6697: goto B6697;
      6700: goto B6700;
      6708: goto B6708;
      6721: goto B6721;
      6724: goto B6724;
    else D.Trap('invalid continuation') end;
  B6445:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+40;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.ExternalWord(D.Target(3),7);
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6463;
    D.Invoke(D.Target(7),9);
    Exit;
  B6463:
    D.ResultWord(1);
    PC := 6467;
    D.Invoke(D.Target(3),7);
    Exit;
  B6467:
    PC := 6470;
    D.Invoke(D.Target(3),1);
    Exit;
  B6470:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 53);
    if v2=0 then begin D.Step(6484); goto B6484 end else begin D.Step(6478); goto B6478 end;
  B6478:
    D.ResultWord(25);
    PC := 6483;
    D.Invoke(D.Target(3),9);
    Exit;
  B6483:
    D.ReturnFrame();
    Exit;
  B6484:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.ExternalWord(D.Target(1),4);
    D.ForwardWords(v4,v5,4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+5)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+6)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+7)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := Ord(v10 = 7);
    if v11=0 then begin D.Step(6534); goto B6534 end else begin D.Step(6516); goto B6516 end;
  B6516:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6529;
    D.Invoke(D.Target(1),13);
    Exit;
  B6529:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(6572); goto B6572 end;
  B6534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+4)] := 2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(6554); goto B6554 end else begin D.Step(6549); goto B6549 end;
  B6549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(6572); goto B6572 end;
  B6554:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(6564); goto B6564 end else begin D.Step(6559); goto B6559 end;
  B6559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 2;
    begin D.Step(6572); goto B6572 end;
  B6564:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(6572); goto B6572 end else begin D.Step(6569); goto B6569 end;
  B6569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(6572); goto B6572 end;
  B6572:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(6589); goto B6589 end else begin D.Step(6577); goto B6577 end;
  B6577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.ExternalWord(D.Target(1),3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6587;
    D.Invoke(D.Target(1),9);
    Exit;
  B6587:
    begin D.Step(6599); goto B6599 end;
  B6589:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 1;
    v2 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 6599;
    D.Invoke(D.Target(1),9);
    Exit;
  B6599:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6606;
    D.Invoke(D.Target(1),2);
    Exit;
  B6606:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6610;
    D.Invoke(D.Target(1),4);
    Exit;
  B6610:
    PC := 6613;
    D.Invoke(D.Target(3),1);
    Exit;
  B6613:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 52);
    if v2=0 then begin D.Step(6625); goto B6625 end else begin D.Step(6621); goto B6621 end;
  B6621:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(6643); goto B6643 end;
  B6625:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(6639); goto B6639 end else begin D.Step(6633); goto B6633 end;
  B6633:
    D.ResultWord(50);
    PC := 6638;
    D.Invoke(D.Target(3),10);
    Exit;
  B6638:
    D.ReturnFrame();
    Exit;
  B6639:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 6643;
    D.Enter(23,D.Frame^);
    Exit;
  B6643:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := Ord((v2>=0) and (v2<=2));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(6724); goto B6724 end else begin D.Step(6651); goto B6651 end;
  B6651:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6654:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6662;
    D.Invoke(D.Target(10),10);
    Exit;
  B6662:
    v1 := D.Pool()+26;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6674;
    D.Invoke(D.Target(12),12);
    Exit;
  B6674:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B6677:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6684;
    D.Invoke(D.Target(10),12);
    Exit;
  B6684:
    v1 := D.Pool()+30;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6697;
    D.Invoke(D.Target(12),12);
    Exit;
  B6697:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B6700:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6708;
    D.Invoke(D.Target(10),11);
    Exit;
  B6708:
    v1 := D.Pool()+35;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6721;
    D.Invoke(D.Target(12),12);
    Exit;
  B6721:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B6724:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B6726, B6730, B6738, B6752, B6762;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6726: goto B6726;
      6730: goto B6730;
      6738: goto B6738;
      6752: goto B6752;
      6762: goto B6762;
    else D.Trap('invalid continuation') end;
  B6726:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(6738); goto B6738 end else begin D.Step(6730); goto B6730 end;
  B6730:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Pool()+43;
    D.ForwardWords(v1,v2,2);
    begin D.Step(6738); goto B6738 end;
  B6738:
    v1 := D.Pool()+45;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(1),4);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6752;
    D.Invoke(D.Target(12),12);
    Exit;
  B6752:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 6762;
    D.Invoke(D.Target(10),13);
    Exit;
  B6762:
    v1 := D.Words[D.Global(5)];
    v2 := D.ExternalWord(D.Target(1),4);
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B6769, B6773, B6781, B6796, B6806;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6769: goto B6769;
      6773: goto B6773;
      6781: goto B6781;
      6796: goto B6796;
      6806: goto B6806;
    else D.Trap('invalid continuation') end;
  B6769:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(6781); goto B6781 end else begin D.Step(6773); goto B6773 end;
  B6773:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Pool()+49;
    D.ForwardWords(v1,v2,2);
    begin D.Step(6781); goto B6781 end;
  B6781:
    v1 := D.Pool()+51;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(1),4);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6796;
    D.Invoke(D.Target(12),12);
    Exit;
  B6796:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 6806;
    D.Invoke(D.Target(10),14);
    Exit;
  B6806:
    D.Words[D.Global(7)] := 6;
    v1 := D.Words[D.Global(5)];
    v2 := D.ExternalWord(D.Target(1),4);
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B6815;
  var v1, v2: LongInt;
  begin
    case PC of
      6815: goto B6815;
    else D.Trap('invalid continuation') end;
  B6815:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    D.Words[D.Global(10)] := v2;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(17)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B6832, B6847, B6850, B6854, B6857, B6865, B6868, B6873, B6876, B6878, B6883, B6886, B6888, B6894, B6897, B6905, B6908, B6911, B6919, B6924, B6926, B6931, B6934, B6936, B6942, B6945, B6953, B6956, B6959, B6967, B6972, B6974, B6977, B6985, B6990, B6993, B6995, B7004, B7011, B7016, B7019, B7021, B7024, B7028, B7033, B7041, B7044, B7047, B7049, B7052, B7054, B7056, B7063, B7068, B7071, B7073, B7076, B7081, B7083, B7084, B7087, B7092, B7096, B7099, B7103, B7112, B7115, B7123, B7125, B7128, B7131, B7141, B7144, B7146, B7149, B7152, B7160, B7163, B7165, B7169, B7174, B7176, B7178, B7180, B7182, B7183, B7185, B7187, B7189, B7190, B7195, B7200, B7202, B7204, B7206, B7208;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6832: goto B6832;
      6847: goto B6847;
      6850: goto B6850;
      6854: goto B6854;
      6857: goto B6857;
      6865: goto B6865;
      6868: goto B6868;
      6873: goto B6873;
      6876: goto B6876;
      6878: goto B6878;
      6883: goto B6883;
      6886: goto B6886;
      6888: goto B6888;
      6894: goto B6894;
      6897: goto B6897;
      6905: goto B6905;
      6908: goto B6908;
      6911: goto B6911;
      6919: goto B6919;
      6924: goto B6924;
      6926: goto B6926;
      6931: goto B6931;
      6934: goto B6934;
      6936: goto B6936;
      6942: goto B6942;
      6945: goto B6945;
      6953: goto B6953;
      6956: goto B6956;
      6959: goto B6959;
      6967: goto B6967;
      6972: goto B6972;
      6974: goto B6974;
      6977: goto B6977;
      6985: goto B6985;
      6990: goto B6990;
      6993: goto B6993;
      6995: goto B6995;
      7004: goto B7004;
      7011: goto B7011;
      7016: goto B7016;
      7019: goto B7019;
      7021: goto B7021;
      7024: goto B7024;
      7028: goto B7028;
      7033: goto B7033;
      7041: goto B7041;
      7044: goto B7044;
      7047: goto B7047;
      7049: goto B7049;
      7052: goto B7052;
      7054: goto B7054;
      7056: goto B7056;
      7063: goto B7063;
      7068: goto B7068;
      7071: goto B7071;
      7073: goto B7073;
      7076: goto B7076;
      7081: goto B7081;
      7083: goto B7083;
      7084: goto B7084;
      7087: goto B7087;
      7092: goto B7092;
      7096: goto B7096;
      7099: goto B7099;
      7103: goto B7103;
      7112: goto B7112;
      7115: goto B7115;
      7123: goto B7123;
      7125: goto B7125;
      7128: goto B7128;
      7131: goto B7131;
      7141: goto B7141;
      7144: goto B7144;
      7146: goto B7146;
      7149: goto B7149;
      7152: goto B7152;
      7160: goto B7160;
      7163: goto B7163;
      7165: goto B7165;
      7169: goto B7169;
      7174: goto B7174;
      7176: goto B7176;
      7178: goto B7178;
      7180: goto B7180;
      7182: goto B7182;
      7183: goto B7183;
      7185: goto B7185;
      7187: goto B7187;
      7189: goto B7189;
      7190: goto B7190;
      7195: goto B7195;
      7200: goto B7200;
      7202: goto B7202;
      7204: goto B7204;
      7206: goto B7206;
      7208: goto B7208;
    else D.Trap('invalid continuation') end;
  B6832:
    D.Reserve(4);
    v1 := D.Pool()+56;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Pool()+99;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v3;
    PC := 6847;
    D.Enter(27,D.Frame^);
    Exit;
  B6847:
    PC := 6850;
    D.Invoke(D.Target(3),2);
    Exit;
  B6850:
    D.ResultWord(2);
    PC := 6854;
    D.Invoke(D.Target(3),7);
    Exit;
  B6854:
    PC := 6857;
    D.Invoke(D.Target(3),1);
    Exit;
  B6857:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord((v1>=0) and (v1<=10));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(7083); goto B7083 end else begin D.Step(6865); goto B6865 end;
  B6865:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6868:
    D.Words[D.Global(6)] := 3;
    D.ResultWord(7);
    PC := 6873;
    D.Enter(24,D.Frame^);
    Exit;
  B6873:
    PC := 6876;
    D.Invoke(D.Target(3),2);
    Exit;
  B6876:
    begin D.Step(7092); goto B7092 end;
  B6878:
    D.Words[D.Global(6)] := 2;
    D.ResultWord(7);
    PC := 6883;
    D.Enter(24,D.Frame^);
    Exit;
  B6883:
    PC := 6886;
    D.Invoke(D.Target(3),2);
    Exit;
  B6886:
    begin D.Step(7092); goto B7092 end;
  B6888:
    D.Words[D.Global(6)] := 0;
    D.ResultWord(1);
    PC := 6894;
    D.Invoke(D.Target(3),7);
    Exit;
  B6894:
    PC := 6897;
    D.Invoke(D.Target(3),1);
    Exit;
  B6897:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(6926); goto B6926 end else begin D.Step(6905); goto B6905 end;
  B6905:
    D.ResultWord(0);
    PC := 6908;
    D.Enter(25,D.Frame^);
    Exit;
  B6908:
    PC := 6911;
    D.Invoke(D.Target(3),1);
    Exit;
  B6911:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(6931); goto B6931 end else begin D.Step(6919); goto B6919 end;
  B6919:
    D.ResultWord(16);
    PC := 6924;
    D.Invoke(D.Target(3),9);
    Exit;
  B6924:
    begin D.Step(6931); goto B6931 end;
  B6926:
    D.ResultWord(25);
    PC := 6931;
    D.Invoke(D.Target(3),9);
    Exit;
  B6931:
    PC := 6934;
    D.Invoke(D.Target(3),2);
    Exit;
  B6934:
    begin D.Step(7092); goto B7092 end;
  B6936:
    D.Words[D.Global(6)] := 1;
    D.ResultWord(1);
    PC := 6942;
    D.Invoke(D.Target(3),7);
    Exit;
  B6942:
    PC := 6945;
    D.Invoke(D.Target(3),1);
    Exit;
  B6945:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 53);
    if v2=0 then begin D.Step(6974); goto B6974 end else begin D.Step(6953); goto B6953 end;
  B6953:
    D.ResultWord(0);
    PC := 6956;
    D.Enter(26,D.Frame^);
    Exit;
  B6956:
    PC := 6959;
    D.Invoke(D.Target(3),1);
    Exit;
  B6959:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(6990); goto B6990 end else begin D.Step(6967); goto B6967 end;
  B6967:
    D.ResultWord(16);
    PC := 6972;
    D.Invoke(D.Target(3),9);
    Exit;
  B6972:
    begin D.Step(6990); goto B6990 end;
  B6974:
    D.ResultWord(1);
    PC := 6977;
    D.Enter(26,D.Frame^);
    Exit;
  B6977:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(6990); goto B6990 end else begin D.Step(6985); goto B6985 end;
  B6985:
    D.ResultWord(16);
    PC := 6990;
    D.Invoke(D.Target(3),9);
    Exit;
  B6990:
    PC := 6993;
    D.Invoke(D.Target(3),2);
    Exit;
  B6993:
    begin D.Step(7092); goto B7092 end;
  B6995:
    v1 := D.ExternalWord(D.Target(3),8);
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 7004;
    D.Invoke(D.Target(3),1);
    Exit;
  B7004:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(7021); goto B7021 end else begin D.Step(7011); goto B7011 end;
  B7011:
    D.Words[D.Global(6)] := 2;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7016;
    D.Enter(24,D.Frame^);
    Exit;
  B7016:
    PC := 7019;
    D.Invoke(D.Target(3),2);
    Exit;
  B7019:
    begin D.Step(7092); goto B7092 end;
  B7021:
    PC := 7024;
    D.Invoke(D.Target(3),5);
    Exit;
  B7024:
    D.Words[D.Global(6)] := 0;
    begin D.Step(7092); goto B7092 end;
  B7028:
    D.Words[D.Check(D.Frame^+4)] := 5;
    PC := 7033;
    D.Invoke(D.Target(3),1);
    Exit;
  B7033:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(7054); goto B7054 end else begin D.Step(7041); goto B7041 end;
  B7041:
    v1 := D.Global(15);
    D.ResultWord(v1);
    PC := 7044;
    D.Enter(7,D.Frame^);
    Exit;
  B7044:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7049); goto B7049 end else begin D.Step(7047); goto B7047 end;
  B7047:
    D.Words[D.Global(15)] := 0;
    begin D.Step(7049); goto B7049 end;
  B7049:
    PC := 7052;
    D.Invoke(D.Target(3),1);
    Exit;
  B7052:
    begin D.Step(7056); goto B7056 end;
  B7054:
    D.Words[D.Global(15)] := 1;
    begin D.Step(7056); goto B7056 end;
  B7056:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(7073); goto B7073 end else begin D.Step(7063); goto B7063 end;
  B7063:
    D.Words[D.Global(6)] := 2;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7068;
    D.Enter(24,D.Frame^);
    Exit;
  B7068:
    PC := 7071;
    D.Invoke(D.Target(3),2);
    Exit;
  B7071:
    begin D.Step(7092); goto B7092 end;
  B7073:
    PC := 7076;
    D.Invoke(D.Target(3),5);
    Exit;
  B7076:
    D.Words[D.Global(6)] := 0;
    D.ResultWord(1);
    PC := 7081;
    D.Enter(25,D.Frame^);
    Exit;
  B7081:
    begin D.Step(7092); goto B7092 end;
  B7083:
    v1 := D.Argument();
    begin D.Step(7084); goto B7084 end;
  B7084:
    PC := 7087;
    D.Invoke(D.Target(3),5);
    Exit;
  B7087:
    D.Words[D.Global(6)] := 0;
    D.ResultWord(1);
    PC := 7092;
    D.Enter(25,D.Frame^);
    Exit;
  B7092:
    D.ResultWord(2);
    PC := 7096;
    D.Invoke(D.Target(3),7);
    Exit;
  B7096:
    PC := 7099;
    D.Invoke(D.Target(3),1);
    Exit;
  B7099:
    D.ResultWord(1);
    PC := 7103;
    D.Invoke(D.Target(3),7);
    Exit;
  B7103:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord((v1>=0) and (v1<=42));
    D.ResultWord(v1);
    if v2=0 then begin PC := 7262; Exit end else begin D.Step(7112); goto B7112 end;
  B7112:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7115:
    v1 := D.ExternalWord(D.Target(3),8);
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 7123;
    D.Enter(12,D.Frame^);
    Exit;
  B7123:
    begin PC := 7311; Exit end;
  B7125:
    PC := 7128;
    D.Invoke(D.Target(3),4);
    Exit;
  B7128:
    PC := 7131;
    D.Invoke(D.Target(3),1);
    Exit;
  B7131:
    D.Words[D.Check(D.Frame^+4)] := 5;
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(7169); goto B7169 end else begin D.Step(7141); goto B7141 end;
  B7141:
    v1 := D.Global(15);
    D.ResultWord(v1);
    PC := 7144;
    D.Enter(7,D.Frame^);
    Exit;
  B7144:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7165); goto B7165 end else begin D.Step(7146); goto B7146 end;
  B7146:
    PC := 7149;
    D.Invoke(D.Target(3),4);
    Exit;
  B7149:
    PC := 7152;
    D.Invoke(D.Target(3),1);
    Exit;
  B7152:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(7174); goto B7174 end else begin D.Step(7160); goto B7160 end;
  B7160:
    PC := 7163;
    D.Invoke(D.Target(3),6);
    Exit;
  B7163:
    begin D.Step(7174); goto B7174 end;
  B7165:
    D.Words[D.Global(15)] := 0;
    begin D.Step(7174); goto B7174 end;
  B7169:
    D.Words[D.Global(15)] := 1;
    PC := 7174;
    D.Invoke(D.Target(3),6);
    Exit;
  B7174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7176;
    D.Enter(12,D.Frame^);
    Exit;
  B7176:
    begin PC := 7311; Exit end;
  B7178:
    PC := 7180;
    D.Enter(21,D.Frame^);
    Exit;
  B7180:
    begin PC := 7311; Exit end;
  B7182:
    PC := 7183;
    D.Enter(14,D.Frame^);
    Exit;
  B7183:
    begin PC := 7311; Exit end;
  B7185:
    PC := 7187;
    D.Enter(20,D.Frame^);
    Exit;
  B7187:
    begin PC := 7311; Exit end;
  B7189:
    PC := 7190;
    D.Enter(8,D.Frame^);
    Exit;
  B7190:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin PC := 7311; Exit end else begin D.Step(7195); goto B7195 end;
  B7195:
    D.ResultWord(44);
    PC := 7200;
    D.Invoke(D.Target(3),9);
    Exit;
  B7200:
    begin PC := 7311; Exit end;
  B7202:
    PC := 7204;
    D.Enter(16,D.Frame^);
    Exit;
  B7204:
    begin PC := 7311; Exit end;
  B7206:
    PC := 7208;
    D.Enter(19,D.Frame^);
    Exit;
  B7208:
    begin PC := 7311; Exit end;
  end;
  procedure Routine5_1;
  label B7210, B7212, B7214, B7215, B7220, B7225, B7227, B7228, B7230, B7231, B7236, B7238, B7240, B7245, B7247, B7250, B7255, B7260, B7262, B7263, B7266, B7271, B7274, B7278, B7281, B7289, B7297, B7300, B7304, B7306, B7311, B7314, B7316, B7318, B7320, B7325, B7330, B7333, B7335, B7340, B7344, B7348, B7355, B7368, B7371, B7374;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7210: goto B7210;
      7212: goto B7212;
      7214: goto B7214;
      7215: goto B7215;
      7220: goto B7220;
      7225: goto B7225;
      7227: goto B7227;
      7228: goto B7228;
      7230: goto B7230;
      7231: goto B7231;
      7236: goto B7236;
      7238: goto B7238;
      7240: goto B7240;
      7245: goto B7245;
      7247: goto B7247;
      7250: goto B7250;
      7255: goto B7255;
      7260: goto B7260;
      7262: goto B7262;
      7263: goto B7263;
      7266: goto B7266;
      7271: goto B7271;
      7274: goto B7274;
      7278: goto B7278;
      7281: goto B7281;
      7289: goto B7289;
      7297: goto B7297;
      7300: goto B7300;
      7304: goto B7304;
      7306: goto B7306;
      7311: goto B7311;
      7314: goto B7314;
      7316: goto B7316;
      7318: goto B7318;
      7320: goto B7320;
      7325: goto B7325;
      7330: goto B7330;
      7333: goto B7333;
      7335: goto B7335;
      7340: goto B7340;
      7344: goto B7344;
      7348: goto B7348;
      7355: goto B7355;
      7368: goto B7368;
      7371: goto B7371;
      7374: goto B7374;
    else D.Trap('invalid continuation') end;
  B7210:
    PC := 7212;
    D.Enter(18,D.Frame^);
    Exit;
  B7212:
    begin D.Step(7311); goto B7311 end;
  B7214:
    PC := 7215;
    D.Enter(9,D.Frame^);
    Exit;
  B7215:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7311); goto B7311 end else begin D.Step(7220); goto B7220 end;
  B7220:
    D.ResultWord(44);
    PC := 7225;
    D.Invoke(D.Target(3),9);
    Exit;
  B7225:
    begin D.Step(7311); goto B7311 end;
  B7227:
    PC := 7228;
    D.Enter(10,D.Frame^);
    Exit;
  B7228:
    begin D.Step(7311); goto B7311 end;
  B7230:
    PC := 7231;
    D.Enter(6,D.Frame^);
    Exit;
  B7231:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7238); goto B7238 end end else begin D.Step(7236); goto B7236 end;
  B7236:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(7238); goto B7238 end;
  B7238:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7311); goto B7311 end else begin D.Step(7240); goto B7240 end;
  B7240:
    D.ResultWord(44);
    PC := 7245;
    D.Invoke(D.Target(3),9);
    Exit;
  B7245:
    begin D.Step(7311); goto B7311 end;
  B7247:
    PC := 7250;
    D.Invoke(D.Target(9),10);
    Exit;
  B7250:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7311); goto B7311 end else begin D.Step(7255); goto B7255 end;
  B7255:
    D.ResultWord(44);
    PC := 7260;
    D.Invoke(D.Target(3),9);
    Exit;
  B7260:
    begin D.Step(7311); goto B7311 end;
  B7262:
    v1 := D.Argument();
    begin D.Step(7263); goto B7263 end;
  B7263:
    PC := 7266;
    D.Invoke(D.Target(3),5);
    Exit;
  B7266:
    D.ResultWord(61);
    PC := 7271;
    D.Invoke(D.Target(3),16);
    Exit;
  B7271:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7316); goto B7316 end else begin D.Step(7274); goto B7274 end;
  B7274:
    D.ResultWord(0);
    PC := 7278;
    D.Invoke(D.Target(3),7);
    Exit;
  B7278:
    PC := 7281;
    D.Invoke(D.Target(3),1);
    Exit;
  B7281:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 >= 21);
    if v2=0 then begin D.Step(7306); goto B7306 end else begin D.Step(7289); goto B7289 end;
  B7289:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 <= 44);
    if v2=0 then begin D.Step(7306); goto B7306 end else begin D.Step(7297); goto B7297 end;
  B7297:
    PC := 7300;
    D.Invoke(D.Target(3),5);
    Exit;
  B7300:
    D.ResultWord(1);
    PC := 7304;
    D.Invoke(D.Target(3),7);
    Exit;
  B7304:
    begin D.Step(7316); goto B7316 end;
  B7306:
    D.ResultWord(41);
    PC := 7311;
    D.Invoke(D.Target(3),9);
    Exit;
  B7311:
    PC := 7314;
    D.Invoke(D.Target(3),2);
    Exit;
  B7314:
    begin PC := 7092; Exit end;
  B7316:
    PC := 7318;
    D.Enter(22,D.Frame^);
    Exit;
  B7318:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7335); goto B7335 end else begin D.Step(7320); goto B7320 end;
  B7320:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7330); goto B7330 end else begin D.Step(7325); goto B7325 end;
  B7325:
    D.ResultWord(44);
    PC := 7330;
    D.Invoke(D.Target(3),9);
    Exit;
  B7330:
    PC := 7333;
    D.Invoke(D.Target(3),2);
    Exit;
  B7333:
    begin D.Step(7316); goto B7316 end;
  B7335:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(7368); goto B7368 end else begin D.Step(7340); goto B7340 end;
  B7340:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 7344;
    D.Invoke(D.Target(1),10);
    Exit;
  B7344:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(7368); goto B7368 end else begin D.Step(7348); goto B7348 end;
  B7348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 7355;
    D.Invoke(D.Target(1),5);
    Exit;
  B7355:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+3)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 7368;
    D.Invoke(D.Target(1),8);
    Exit;
  B7368:
    PC := 7371;
    D.Invoke(D.Target(11),1);
    Exit;
  B7371:
    PC := 7374;
    D.Invoke(D.Target(3),5);
    Exit;
  B7374:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B7375;
  begin
    case PC of
      7375: goto B7375;
    else D.Trap('invalid continuation') end;
  B7375:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    112..147: Routine1;
    149..206: Routine2;
    207..248: Routine3;
    249..263: Routine4;
    264..390: Routine7;
    392..541: Routine8;
    542..672: Routine9;
    673..820: Routine10;
    821..1475: Routine11;
    1477..1729: Routine12;
    1730..1766: Routine13;
    1768..2115: Routine14;
    2117..2551: Routine15;
    2553..2883: Routine16;
    2884..3279: Routine17;
    3281..3941: Routine18;
    3945..4491: Routine18_1;
    4494..4773: Routine19;
    4774..5023: Routine20;
    5024..5134: Routine21;
    5135..5762: Routine22;
    5764..6264: Routine6;
    6265..6444: Routine23;
    6445..6724: Routine24;
    6726..6762: Routine25;
    6769..6806: Routine26;
    6815..6815: Routine27;
    6832..7208: Routine5;
    7210..7374: Routine5_1;
    7375..7375: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
