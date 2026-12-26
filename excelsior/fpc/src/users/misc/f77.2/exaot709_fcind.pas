unit ExAot709_fcInd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/fcInd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init709(var Image: TCodeModule);
procedure Run709(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init709(var Image: TCodeModule);
  const DataBytes: array[0..179] of Byte = (
    102,99,73,110,100,0,0,0,53,3,0,0,67,3,0,0,85,3,0,0,99,3,0,0,117,3,0,0,131,3,0,0,
    155,3,0,0,169,3,0,0,223,1,0,0,238,1,0,0,29,2,0,0,45,2,0,0,104,2,0,0,113,2,0,0,
    148,2,0,0,168,2,0,0,252,10,0,0,252,10,0,0,3,11,0,0,10,11,0,0,252,10,0,0,22,11,0,0,
    66,11,0,0,201,12,0,0,80,0,0,0,227,3,0,0,4,6,0,0,75,6,0,0,222,6,0,0,169,7,0,0,
    171,8,0,0,110,9,0,0,15,10,0,0,89,10,0,0,183,10,0,0,194,10,0,0,208,10,0,0,81,11,0,0,
    88,11,0,0,125,11,0,0,13,12,0,0,102,12,0,0,176,12,0,0);

  begin with Image do begin
    Name := 'fcInd'; Path := Name+'.pas';
    Pool := 25; Procs := 20; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 707;
    Imports[1].Target := 849;
    Imports[2].Target := 496;
    Imports[3].Target := 719;
    Imports[4].Target := 492;
    Imports[5].Target := 718;
    Imports[6].Target := 720;
    Imports[7].Target := 498;
    Imports[8].Target := 495;
    Imports[9].Target := 708;
  end end;

procedure Run709(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B80, B100, B108, B111, B113, B117, B119, B123, B128, B131, B134, B137, B142, B150, B157, B163, B171, B177, B183, B188, B194, B199, B202, B208, B210, B216, B222, B227, B230, B236, B240, B244, B249, B253, B258, B262, B269, B279, B284, B290, B296, B301, B306, B309, B311, B317, B322, B325, B331, B336, B342, B346, B350, B353, B361, B369, B373, B379, B391, B396, B400, B406, B410, B416, B421, B424, B431, B439, B443, B448, B453, B457, B459, B465, B469, B476, B479, B484, B489, B492, B494, B500, B508, B513, B516, B518, B523, B526, B531, B536, B539, B541, B547, B552, B555, B557;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      80: goto B80;
      100: goto B100;
      108: goto B108;
      111: goto B111;
      113: goto B113;
      117: goto B117;
      119: goto B119;
      123: goto B123;
      128: goto B128;
      131: goto B131;
      134: goto B134;
      137: goto B137;
      142: goto B142;
      150: goto B150;
      157: goto B157;
      163: goto B163;
      171: goto B171;
      177: goto B177;
      183: goto B183;
      188: goto B188;
      194: goto B194;
      199: goto B199;
      202: goto B202;
      208: goto B208;
      210: goto B210;
      216: goto B216;
      222: goto B222;
      227: goto B227;
      230: goto B230;
      236: goto B236;
      240: goto B240;
      244: goto B244;
      249: goto B249;
      253: goto B253;
      258: goto B258;
      262: goto B262;
      269: goto B269;
      279: goto B279;
      284: goto B284;
      290: goto B290;
      296: goto B296;
      301: goto B301;
      306: goto B306;
      309: goto B309;
      311: goto B311;
      317: goto B317;
      322: goto B322;
      325: goto B325;
      331: goto B331;
      336: goto B336;
      342: goto B342;
      346: goto B346;
      350: goto B350;
      353: goto B353;
      361: goto B361;
      369: goto B369;
      373: goto B373;
      379: goto B379;
      391: goto B391;
      396: goto B396;
      400: goto B400;
      406: goto B406;
      410: goto B410;
      416: goto B416;
      421: goto B421;
      424: goto B424;
      431: goto B431;
      439: goto B439;
      443: goto B443;
      448: goto B448;
      453: goto B453;
      457: goto B457;
      459: goto B459;
      465: goto B465;
      469: goto B469;
      476: goto B476;
      479: goto B479;
      484: goto B484;
      489: goto B489;
      492: goto B492;
      494: goto B494;
      500: goto B500;
      508: goto B508;
      513: goto B513;
      516: goto B516;
      518: goto B518;
      523: goto B523;
      526: goto B526;
      531: goto B531;
      536: goto B536;
      539: goto B539;
      541: goto B541;
      547: goto B547;
      552: goto B552;
      555: goto B555;
      557: goto B557;
    else D.Trap('invalid continuation') end;
  B80:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Pool()+10;
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Check(D.Frame^+8);
    D.ResultWord(v6);
    PC := 100;
    D.Invoke(D.Target(7),4);
    Exit;
  B100:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(111); goto B111 end end else begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(111); goto B111 end;
  B111:
    v1 := D.Argument();
    if v1=0 then begin D.Step(244); goto B244 end else begin D.Step(113); goto B113 end;
  B113:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 117;
    D.Invoke(D.Target(4),34);
    Exit;
  B117:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 119;
    D.Enter(8,D.Frame^);
    Exit;
  B119:
    D.ResultWord(3);
    PC := 123;
    D.Invoke(D.Target(4),40);
    Exit;
  B123:
    D.ResultWord(192);
    PC := 128;
    D.Invoke(D.Target(4),9);
    Exit;
  B128:
    PC := 131;
    D.Invoke(D.Target(4),6);
    Exit;
  B131:
    PC := 134;
    D.Invoke(D.Target(4),6);
    Exit;
  B134:
    PC := 137;
    D.Invoke(D.Target(4),6);
    Exit;
  B137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(150); goto B150 end else begin D.Step(142); goto B142 end;
  B142:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 1);
    begin D.Step(163); goto B163 end;
  B150:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 157;
    D.Invoke(D.Target(4),40);
    Exit;
  B157:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 163;
    D.Invoke(D.Target(4),32);
    Exit;
  B163:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(350); goto B350 end else begin D.Step(171); goto B171 end;
  B171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(236); goto B236 end else begin D.Step(177); goto B177 end;
  B177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(210); goto B210 end else begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 188;
    D.Invoke(D.Target(4),40);
    Exit;
  B188:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 194;
    D.Invoke(D.Target(4),33);
    Exit;
  B194:
    D.ResultWord(136);
    PC := 199;
    D.Invoke(D.Target(4),9);
    Exit;
  B199:
    PC := 202;
    D.Invoke(D.Target(4),6);
    Exit;
  B202:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 208;
    D.Invoke(D.Target(4),32);
    Exit;
  B208:
    begin D.Step(236); goto B236 end;
  B210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(236); goto B236 end else begin D.Step(216); goto B216 end;
  B216:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 222;
    D.Invoke(D.Target(4),33);
    Exit;
  B222:
    D.ResultWord(136);
    PC := 227;
    D.Invoke(D.Target(4),9);
    Exit;
  B227:
    PC := 230;
    D.Invoke(D.Target(4),6);
    Exit;
  B230:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 236;
    D.Invoke(D.Target(4),32);
    Exit;
  B236:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 240;
    D.Invoke(D.Target(4),34);
    Exit;
  B240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  B244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 249;
    D.Invoke(D.Target(4),33);
    Exit;
  B249:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 253;
    D.Invoke(D.Target(4),32);
    Exit;
  B253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(269); goto B269 end else begin D.Step(258); goto B258 end;
  B258:
    D.ResultWord(5);
    PC := 262;
    D.Invoke(D.Target(5),9);
    Exit;
  B262:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 269;
    D.Invoke(D.Target(2),8);
    Exit;
  B269:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(350); goto B350 end else begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 284;
    D.Invoke(D.Target(4),40);
    Exit;
  B284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(325); goto B325 end else begin D.Step(290); goto B290 end;
  B290:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(311); goto B311 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 301;
    D.Invoke(D.Target(4),40);
    Exit;
  B301:
    D.ResultWord(136);
    PC := 306;
    D.Invoke(D.Target(4),9);
    Exit;
  B306:
    PC := 309;
    D.Invoke(D.Target(4),6);
    Exit;
  B309:
    begin D.Step(325); goto B325 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(325); goto B325 end else begin D.Step(317); goto B317 end;
  B317:
    D.ResultWord(136);
    PC := 322;
    D.Invoke(D.Target(4),9);
    Exit;
  B322:
    PC := 325;
    D.Invoke(D.Target(4),6);
    Exit;
  B325:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 331;
    D.Invoke(D.Target(4),32);
    Exit;
  B331:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 336;
    D.Invoke(D.Target(4),40);
    Exit;
  B336:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 342;
    D.Invoke(D.Target(4),32);
    Exit;
  B342:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 346;
    D.Invoke(D.Target(4),34);
    Exit;
  B346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  B350:
    PC := 353;
    D.Invoke(D.Target(5),1);
    Exit;
  B353:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 47);
    if v2=0 then begin D.Step(369); goto B369 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+3)] := 1;
    begin D.Step(373); goto B373 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 373;
    D.Invoke(D.Target(1),8);
    Exit;
  B373:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(431); goto B431 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+12);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 2);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 < 1);
    if v6=0 then begin D.Step(400); goto B400 end else begin D.Step(391); goto B391 end;
  B391:
    D.ResultWord(23);
    PC := 396;
    D.Invoke(D.Target(5),9);
    Exit;
  B396:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(424); goto B424 end;
  B400:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(424); goto B424 end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(424); goto B424 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(424); goto B424 end else begin D.Step(416); goto B416 end;
  B416:
    D.ResultWord(23);
    PC := 421;
    D.Invoke(D.Target(5),9);
    Exit;
  B421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(459); goto B459 end;
  B431:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 439;
    D.Invoke(D.Target(7),2);
    Exit;
  B439:
    D.ResultWord(1);
    PC := 443;
    D.Invoke(D.Target(4),40);
    Exit;
  B443:
    D.ResultWord(137);
    PC := 448;
    D.Invoke(D.Target(4),9);
    Exit;
  B448:
    D.ResultWord(181);
    PC := 453;
    D.Invoke(D.Target(4),9);
    Exit;
  B453:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 457;
    D.Invoke(D.Target(4),32);
    Exit;
  B457:
    v1 := D.Words[D.Check(D.Frame^+11)];
    begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(469); goto B469 end else begin D.Step(465); goto B465 end;
  B465:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin PC := 737; Exit end else begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B479:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 484;
    D.Invoke(D.Target(4),40);
    Exit;
  B484:
    D.ResultWord(136);
    PC := 489;
    D.Invoke(D.Target(4),9);
    Exit;
  B489:
    PC := 492;
    D.Invoke(D.Target(4),6);
    Exit;
  B492:
    begin PC := 738; Exit end;
  B494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(518); goto B518 end else begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 508;
    D.Invoke(D.Target(4),40);
    Exit;
  B508:
    D.ResultWord(136);
    PC := 513;
    D.Invoke(D.Target(4),9);
    Exit;
  B513:
    PC := 516;
    D.Invoke(D.Target(4),6);
    Exit;
  B516:
    begin PC := 738; Exit end;
  B518:
    D.ResultWord(136);
    PC := 523;
    D.Invoke(D.Target(4),9);
    Exit;
  B523:
    PC := 526;
    D.Invoke(D.Target(4),6);
    Exit;
  B526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 531;
    D.Invoke(D.Target(4),40);
    Exit;
  B531:
    D.ResultWord(136);
    PC := 536;
    D.Invoke(D.Target(4),9);
    Exit;
  B536:
    PC := 539;
    D.Invoke(D.Target(4),6);
    Exit;
  B539:
    begin PC := 738; Exit end;
  B541:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 547;
    D.Invoke(D.Target(4),33);
    Exit;
  B547:
    D.ResultWord(136);
    PC := 552;
    D.Invoke(D.Target(4),9);
    Exit;
  B552:
    PC := 555;
    D.Invoke(D.Target(4),6);
    Exit;
  B555:
    begin PC := 738; Exit end;
  B557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin PC := 592; Exit end else begin PC := 563; Exit end;
  end;
  procedure Routine1_1;
  label B563, B569, B574, B577, B582, B587, B590, B592, B597, B600, B606, B611, B614, B616, B623, B625, B631, B641, B643, B650, B655, B658, B660, B664, B670, B675, B678, B680, B686, B693, B699, B704, B707, B709, B713, B718, B721, B727, B732, B735, B737, B738, B744, B752, B757, B760, B772, B775, B781, B786, B795, B799, B805, B812, B818, B821, B825, B830, B833, B835, B839, B843, B848, B851, B853, B857, B862, B865, B867, B871, B875, B880, B883, B885, B889, B894, B897, B899, B904, B908, B910, B915, B921, B923, B927, B932, B935, B937, B942, B947, B953, B955, B956, B962, B966, B973;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      563: goto B563;
      569: goto B569;
      574: goto B574;
      577: goto B577;
      582: goto B582;
      587: goto B587;
      590: goto B590;
      592: goto B592;
      597: goto B597;
      600: goto B600;
      606: goto B606;
      611: goto B611;
      614: goto B614;
      616: goto B616;
      623: goto B623;
      625: goto B625;
      631: goto B631;
      641: goto B641;
      643: goto B643;
      650: goto B650;
      655: goto B655;
      658: goto B658;
      660: goto B660;
      664: goto B664;
      670: goto B670;
      675: goto B675;
      678: goto B678;
      680: goto B680;
      686: goto B686;
      693: goto B693;
      699: goto B699;
      704: goto B704;
      707: goto B707;
      709: goto B709;
      713: goto B713;
      718: goto B718;
      721: goto B721;
      727: goto B727;
      732: goto B732;
      735: goto B735;
      737: goto B737;
      738: goto B738;
      744: goto B744;
      752: goto B752;
      757: goto B757;
      760: goto B760;
      772: goto B772;
      775: goto B775;
      781: goto B781;
      786: goto B786;
      795: goto B795;
      799: goto B799;
      805: goto B805;
      812: goto B812;
      818: goto B818;
      821: goto B821;
      825: goto B825;
      830: goto B830;
      833: goto B833;
      835: goto B835;
      839: goto B839;
      843: goto B843;
      848: goto B848;
      851: goto B851;
      853: goto B853;
      857: goto B857;
      862: goto B862;
      865: goto B865;
      867: goto B867;
      871: goto B871;
      875: goto B875;
      880: goto B880;
      883: goto B883;
      885: goto B885;
      889: goto B889;
      894: goto B894;
      897: goto B897;
      899: goto B899;
      904: goto B904;
      908: goto B908;
      910: goto B910;
      915: goto B915;
      921: goto B921;
      923: goto B923;
      927: goto B927;
      932: goto B932;
      935: goto B935;
      937: goto B937;
      942: goto B942;
      947: goto B947;
      953: goto B953;
      955: goto B955;
      956: goto B956;
      962: goto B962;
      966: goto B966;
      973: goto B973;
    else D.Trap('invalid continuation') end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 569;
    D.Invoke(D.Target(4),33);
    Exit;
  B569:
    D.ResultWord(136);
    PC := 574;
    D.Invoke(D.Target(4),9);
    Exit;
  B574:
    PC := 577;
    D.Invoke(D.Target(4),6);
    Exit;
  B577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 582;
    D.Invoke(D.Target(4),40);
    Exit;
  B582:
    D.ResultWord(136);
    PC := 587;
    D.Invoke(D.Target(4),9);
    Exit;
  B587:
    PC := 590;
    D.Invoke(D.Target(4),6);
    Exit;
  B590:
    begin D.Step(738); goto B738 end;
  B592:
    D.ResultWord(136);
    PC := 597;
    D.Invoke(D.Target(4),9);
    Exit;
  B597:
    PC := 600;
    D.Invoke(D.Target(4),6);
    Exit;
  B600:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 606;
    D.Invoke(D.Target(4),33);
    Exit;
  B606:
    D.ResultWord(136);
    PC := 611;
    D.Invoke(D.Target(4),9);
    Exit;
  B611:
    PC := 614;
    D.Invoke(D.Target(4),6);
    Exit;
  B614:
    begin D.Step(738); goto B738 end;
  B616:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 623;
    D.Invoke(D.Target(4),40);
    Exit;
  B623:
    begin D.Step(738); goto B738 end;
  B625:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(643); goto B643 end else begin D.Step(631); goto B631 end;
  B631:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v7);
    PC := 641;
    D.Invoke(D.Target(4),40);
    Exit;
  B641:
    begin D.Step(738); goto B738 end;
  B643:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 650;
    D.Invoke(D.Target(4),40);
    Exit;
  B650:
    D.ResultWord(136);
    PC := 655;
    D.Invoke(D.Target(4),9);
    Exit;
  B655:
    PC := 658;
    D.Invoke(D.Target(4),6);
    Exit;
  B658:
    begin D.Step(738); goto B738 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 664;
    D.Invoke(D.Target(4),40);
    Exit;
  B664:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 670;
    D.Invoke(D.Target(4),33);
    Exit;
  B670:
    D.ResultWord(136);
    PC := 675;
    D.Invoke(D.Target(4),9);
    Exit;
  B675:
    PC := 678;
    D.Invoke(D.Target(4),6);
    Exit;
  B678:
    begin D.Step(738); goto B738 end;
  B680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(709); goto B709 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 693;
    D.Invoke(D.Target(4),40);
    Exit;
  B693:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 699;
    D.Invoke(D.Target(4),33);
    Exit;
  B699:
    D.ResultWord(136);
    PC := 704;
    D.Invoke(D.Target(4),9);
    Exit;
  B704:
    PC := 707;
    D.Invoke(D.Target(4),6);
    Exit;
  B707:
    begin D.Step(738); goto B738 end;
  B709:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 713;
    D.Invoke(D.Target(4),40);
    Exit;
  B713:
    D.ResultWord(136);
    PC := 718;
    D.Invoke(D.Target(4),9);
    Exit;
  B718:
    PC := 721;
    D.Invoke(D.Target(4),6);
    Exit;
  B721:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 727;
    D.Invoke(D.Target(4),33);
    Exit;
  B727:
    D.ResultWord(136);
    PC := 732;
    D.Invoke(D.Target(4),9);
    Exit;
  B732:
    PC := 735;
    D.Invoke(D.Target(4),6);
    Exit;
  B735:
    begin D.Step(738); goto B738 end;
  B737:
    v1 := D.Argument();
    begin D.Step(738); goto B738 end;
  B738:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 744;
    D.Invoke(D.Target(4),32);
    Exit;
  B744:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 47);
    if v2=0 then begin D.Step(757); goto B757 end else begin D.Step(752); goto B752 end;
  B752:
    D.ResultWord(47);
    PC := 757;
    D.Invoke(D.Target(5),10);
    Exit;
  B757:
    PC := 760;
    D.Invoke(D.Target(5),1);
    Exit;
  B760:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] and not (1 shl 0);
    v3 := D.ExternalWord(D.Target(5),8);
    v4 := Ord(v3 = 51);
    if v4=0 then begin D.Step(795); goto B795 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(786); goto B786 end else begin D.Step(775); goto B775 end;
  B775:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 781;
    D.Invoke(D.Target(4),33);
    Exit;
  B781:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(799); goto B799 end;
  B786:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    begin D.Step(799); goto B799 end;
  B795:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 799;
    D.Invoke(D.Target(1),8);
    Exit;
  B799:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(812); goto B812 end else begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+12);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 0);
    begin D.Step(812); goto B812 end;
  B812:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(955); goto B955 end else begin D.Step(818); goto B818 end;
  B818:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B821:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 825;
    D.Invoke(D.Target(4),33);
    Exit;
  B825:
    D.ResultWord(137);
    PC := 830;
    D.Invoke(D.Target(4),9);
    Exit;
  B830:
    PC := 833;
    D.Invoke(D.Target(4),6);
    Exit;
  B833:
    begin D.Step(956); goto B956 end;
  B835:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 839;
    D.Invoke(D.Target(4),40);
    Exit;
  B839:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 843;
    D.Invoke(D.Target(4),33);
    Exit;
  B843:
    D.ResultWord(137);
    PC := 848;
    D.Invoke(D.Target(4),9);
    Exit;
  B848:
    PC := 851;
    D.Invoke(D.Target(4),6);
    Exit;
  B851:
    begin D.Step(956); goto B956 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 857;
    D.Invoke(D.Target(4),33);
    Exit;
  B857:
    D.ResultWord(137);
    PC := 862;
    D.Invoke(D.Target(4),9);
    Exit;
  B862:
    PC := 865;
    D.Invoke(D.Target(4),6);
    Exit;
  B865:
    begin D.Step(956); goto B956 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 871;
    D.Invoke(D.Target(4),40);
    Exit;
  B871:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 875;
    D.Invoke(D.Target(4),33);
    Exit;
  B875:
    D.ResultWord(137);
    PC := 880;
    D.Invoke(D.Target(4),9);
    Exit;
  B880:
    PC := 883;
    D.Invoke(D.Target(4),6);
    Exit;
  B883:
    begin D.Step(956); goto B956 end;
  B885:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 889;
    D.Invoke(D.Target(4),40);
    Exit;
  B889:
    D.ResultWord(137);
    PC := 894;
    D.Invoke(D.Target(4),9);
    Exit;
  B894:
    PC := 897;
    D.Invoke(D.Target(4),6);
    Exit;
  B897:
    begin D.Step(956); goto B956 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Argument();
    if v1=0 then begin D.Step(915); goto B915 end else begin D.Step(910); goto B910 end;
  B910:
    D.ResultWord(23);
    PC := 915;
    D.Invoke(D.Target(5),9);
    Exit;
  B915:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 921;
    D.Invoke(D.Target(4),40);
    Exit;
  B921:
    begin D.Step(956); goto B956 end;
  B923:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 927;
    D.Invoke(D.Target(4),40);
    Exit;
  B927:
    D.ResultWord(137);
    PC := 932;
    D.Invoke(D.Target(4),9);
    Exit;
  B932:
    PC := 935;
    D.Invoke(D.Target(4),6);
    Exit;
  B935:
    begin D.Step(956); goto B956 end;
  B937:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(947); goto B947 end else begin D.Step(942); goto B942 end;
  B942:
    D.ResultWord(23);
    PC := 947;
    D.Invoke(D.Target(5),9);
    Exit;
  B947:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 953;
    D.Invoke(D.Target(4),40);
    Exit;
  B953:
    begin D.Step(956); goto B956 end;
  B955:
    v1 := D.Argument();
    begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 962;
    D.Invoke(D.Target(4),32);
    Exit;
  B962:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 966;
    D.Invoke(D.Target(4),34);
    Exit;
  B966:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3=0);
    if v4=0 then begin PC := 978; Exit end else begin D.Step(973); goto B973 end;
  B973:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 978;
    D.Invoke(D.Target(7),3);
    Exit;
  end;
  procedure Routine1_2;
  label B978, B986, B991, B994;
  var v1, v2: LongInt;
  begin
    case PC of
      978: goto B978;
      986: goto B986;
      991: goto B991;
      994: goto B994;
    else D.Trap('invalid continuation') end;
  B978:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(991); goto B991 end else begin D.Step(986); goto B986 end;
  B986:
    D.ResultWord(51);
    PC := 991;
    D.Invoke(D.Target(5),10);
    Exit;
  B991:
    PC := 994;
    D.Invoke(D.Target(5),1);
    Exit;
  B994:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B995, B1040, B1048, B1053, B1059, B1075, B1078, B1082, B1088, B1092, B1097, B1100, B1104, B1109, B1114, B1117, B1120, B1122, B1128, B1132, B1134, B1139, B1142, B1151, B1155, B1158, B1162, B1167, B1172, B1175, B1178, B1180, B1183, B1190, B1194, B1199, B1202, B1206, B1211, B1214, B1216, B1219, B1223, B1232, B1244, B1250, B1254, B1256, B1260, B1265, B1268, B1270, B1276, B1284, B1289, B1297, B1302, B1308, B1313, B1317, B1323, B1329, B1333, B1335, B1339, B1344, B1347, B1352, B1355, B1360, B1366, B1371, B1375, B1380, B1383, B1385, B1392, B1397, B1402, B1405, B1408, B1412, B1420, B1425, B1428, B1433, B1439, B1444, B1448, B1453, B1456, B1458, B1465, B1470, B1475, B1478;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      995: goto B995;
      1040: goto B1040;
      1048: goto B1048;
      1053: goto B1053;
      1059: goto B1059;
      1075: goto B1075;
      1078: goto B1078;
      1082: goto B1082;
      1088: goto B1088;
      1092: goto B1092;
      1097: goto B1097;
      1100: goto B1100;
      1104: goto B1104;
      1109: goto B1109;
      1114: goto B1114;
      1117: goto B1117;
      1120: goto B1120;
      1122: goto B1122;
      1128: goto B1128;
      1132: goto B1132;
      1134: goto B1134;
      1139: goto B1139;
      1142: goto B1142;
      1151: goto B1151;
      1155: goto B1155;
      1158: goto B1158;
      1162: goto B1162;
      1167: goto B1167;
      1172: goto B1172;
      1175: goto B1175;
      1178: goto B1178;
      1180: goto B1180;
      1183: goto B1183;
      1190: goto B1190;
      1194: goto B1194;
      1199: goto B1199;
      1202: goto B1202;
      1206: goto B1206;
      1211: goto B1211;
      1214: goto B1214;
      1216: goto B1216;
      1219: goto B1219;
      1223: goto B1223;
      1232: goto B1232;
      1244: goto B1244;
      1250: goto B1250;
      1254: goto B1254;
      1256: goto B1256;
      1260: goto B1260;
      1265: goto B1265;
      1268: goto B1268;
      1270: goto B1270;
      1276: goto B1276;
      1284: goto B1284;
      1289: goto B1289;
      1297: goto B1297;
      1302: goto B1302;
      1308: goto B1308;
      1313: goto B1313;
      1317: goto B1317;
      1323: goto B1323;
      1329: goto B1329;
      1333: goto B1333;
      1335: goto B1335;
      1339: goto B1339;
      1344: goto B1344;
      1347: goto B1347;
      1352: goto B1352;
      1355: goto B1355;
      1360: goto B1360;
      1366: goto B1366;
      1371: goto B1371;
      1375: goto B1375;
      1380: goto B1380;
      1383: goto B1383;
      1385: goto B1385;
      1392: goto B1392;
      1397: goto B1397;
      1402: goto B1402;
      1405: goto B1405;
      1408: goto B1408;
      1412: goto B1412;
      1420: goto B1420;
      1425: goto B1425;
      1428: goto B1428;
      1433: goto B1433;
      1439: goto B1439;
      1444: goto B1444;
      1448: goto B1448;
      1453: goto B1453;
      1456: goto B1456;
      1458: goto B1458;
      1465: goto B1465;
      1470: goto B1470;
      1475: goto B1475;
      1478: goto B1478;
    else D.Trap('invalid continuation') end;
  B995:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v10) * (3));
    D.Words[D.Check(D.Frame^+13)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+13)];
    D.ForwardWords(v12,v13,v14);
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 1;
    D.Words[D.Check(D.Frame^+15)] := 1;
    D.Words[D.Check(D.Frame^+16)] := 0;
    D.Words[D.ExternalAddress(D.Target(5),8)] := 46;
    begin D.Step(1040); goto B1040 end;
  B1040:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(1289); goto B1289 end else begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1075); goto B1075 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1075); goto B1075 end else begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*3);
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    begin D.Step(1075); goto B1075 end;
  B1075:
    PC := 1078;
    D.Invoke(D.Target(5),1);
    Exit;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 1082;
    D.Invoke(D.Target(1),8);
    Exit;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1151); goto B1151 end else begin D.Step(1088); goto B1088 end;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(1122); goto B1122 end else begin D.Step(1092); goto B1092 end;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1097;
    D.Invoke(D.Target(4),40);
    Exit;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1100); goto B1100 end;
  B1100:
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(1219); goto B1219 end;
  B1104:
    D.ResultWord(138);
    PC := 1109;
    D.Invoke(D.Target(4),9);
    Exit;
  B1109:
    D.ResultWord(136);
    PC := 1114;
    D.Invoke(D.Target(4),9);
    Exit;
  B1114:
    PC := 1117;
    D.Invoke(D.Target(4),6);
    Exit;
  B1117:
    PC := 1120;
    D.Invoke(D.Target(4),6);
    Exit;
  B1120:
    begin D.Step(1219); goto B1219 end;
  B1122:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1132); goto B1132 end end else begin D.Step(1128); goto B1128 end;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(1132); goto B1132 end;
  B1132:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1142); goto B1142 end else begin D.Step(1134); goto B1134 end;
  B1134:
    D.ResultWord(33);
    PC := 1139;
    D.Invoke(D.Target(5),9);
    Exit;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(1142); goto B1142 end;
  B1142:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+12)] := v6;
    begin D.Step(1219); goto B1219 end;
  B1151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(1180); goto B1180 end else begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(1162); goto B1162 end else begin D.Step(1158); goto B1158 end;
  B1158:
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(1219); goto B1219 end;
  B1162:
    D.ResultWord(138);
    PC := 1167;
    D.Invoke(D.Target(4),9);
    Exit;
  B1167:
    D.ResultWord(136);
    PC := 1172;
    D.Invoke(D.Target(4),9);
    Exit;
  B1172:
    PC := 1175;
    D.Invoke(D.Target(4),6);
    Exit;
  B1175:
    PC := 1178;
    D.Invoke(D.Target(4),6);
    Exit;
  B1178:
    begin D.Step(1219); goto B1219 end;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(1190); goto B1190 end else begin D.Step(1183); goto B1183 end;
  B1183:
    D.Words[D.Check(D.Frame^+16)] := 1;
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(1219); goto B1219 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1194;
    D.Invoke(D.Target(4),40);
    Exit;
  B1194:
    D.ResultWord(138);
    PC := 1199;
    D.Invoke(D.Target(4),9);
    Exit;
  B1199:
    PC := 1202;
    D.Invoke(D.Target(4),6);
    Exit;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1206); goto B1206 end;
  B1206:
    D.ResultWord(136);
    PC := 1211;
    D.Invoke(D.Target(4),9);
    Exit;
  B1211:
    PC := 1214;
    D.Invoke(D.Target(4),6);
    Exit;
  B1214:
    begin D.Step(1219); goto B1219 end;
  B1216:
    D.Words[D.Check(D.Frame^+16)] := 1;
    begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1223); goto B1223 end;
  B1223:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1232); goto B1232 end;
  B1232:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) * (3));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.ExternalWord(D.Target(6),12);
    D.ResultWord(v5);
    PC := 1244;
    D.Invoke(D.Target(4),33);
    Exit;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 1254;
    D.Invoke(D.Target(4),36);
    Exit;
  B1254:
    begin D.Step(1040); goto B1040 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 1260;
    D.Invoke(D.Target(4),40);
    Exit;
  B1260:
    D.ResultWord(65);
    PC := 1265;
    D.Invoke(D.Target(4),9);
    Exit;
  B1265:
    PC := 1268;
    D.Invoke(D.Target(4),6);
    Exit;
  B1268:
    begin D.Step(1040); goto B1040 end;
  B1270:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1276); goto B1276 end;
  B1276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(1284); goto B1284 end;
  B1284:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1040); goto B1040 end;
  B1289:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(1302); goto B1302 end else begin D.Step(1297); goto B1297 end;
  B1297:
    D.ResultWord(51);
    PC := 1302;
    D.Invoke(D.Target(5),10);
    Exit;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1313); goto B1313 end else begin D.Step(1308); goto B1308 end;
  B1308:
    D.ResultWord(32);
    PC := 1313;
    D.Invoke(D.Target(5),9);
    Exit;
  B1313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(1408); goto B1408 end else begin D.Step(1317); goto B1317 end;
  B1317:
    v1 := D.ExternalWord(D.Target(6),12);
    D.ResultWord(v1);
    PC := 1323;
    D.Invoke(D.Target(4),33);
    Exit;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1335); goto B1335 end else begin D.Step(1329); goto B1329 end;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1333;
    D.Invoke(D.Target(4),36);
    Exit;
  B1333:
    begin D.Step(1347); goto B1347 end;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1339;
    D.Invoke(D.Target(4),40);
    Exit;
  B1339:
    D.ResultWord(65);
    PC := 1344;
    D.Invoke(D.Target(4),9);
    Exit;
  B1344:
    PC := 1347;
    D.Invoke(D.Target(4),6);
    Exit;
  B1347:
    D.ResultWord(137);
    PC := 1352;
    D.Invoke(D.Target(4),9);
    Exit;
  B1352:
    PC := 1355;
    D.Invoke(D.Target(4),6);
    Exit;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1385); goto B1385 end else begin D.Step(1360); goto B1360 end;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1405); goto B1405 end else begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1371;
    D.Invoke(D.Target(4),33);
    Exit;
  B1371:
    D.ResultWord(2);
    PC := 1375;
    D.Invoke(D.Target(4),36);
    Exit;
  B1375:
    D.ResultWord(138);
    PC := 1380;
    D.Invoke(D.Target(4),9);
    Exit;
  B1380:
    PC := 1383;
    D.Invoke(D.Target(4),6);
    Exit;
  B1383:
    begin D.Step(1405); goto B1405 end;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1405); goto B1405 end else begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1397;
    D.Invoke(D.Target(4),40);
    Exit;
  B1397:
    D.ResultWord(138);
    PC := 1402;
    D.Invoke(D.Target(4),9);
    Exit;
  B1402:
    PC := 1405;
    D.Invoke(D.Target(4),6);
    Exit;
  B1405:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1408:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin PC := 1481; Exit end else begin D.Step(1412); goto B1412 end;
  B1412:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.ResultWord(v3);
    PC := 1420;
    D.Invoke(D.Target(4),40);
    Exit;
  B1420:
    D.ResultWord(137);
    PC := 1425;
    D.Invoke(D.Target(4),9);
    Exit;
  B1425:
    PC := 1428;
    D.Invoke(D.Target(4),6);
    Exit;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1458); goto B1458 end else begin D.Step(1433); goto B1433 end;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1478); goto B1478 end else begin D.Step(1439); goto B1439 end;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1444;
    D.Invoke(D.Target(4),33);
    Exit;
  B1444:
    D.ResultWord(2);
    PC := 1448;
    D.Invoke(D.Target(4),36);
    Exit;
  B1448:
    D.ResultWord(138);
    PC := 1453;
    D.Invoke(D.Target(4),9);
    Exit;
  B1453:
    PC := 1456;
    D.Invoke(D.Target(4),6);
    Exit;
  B1456:
    begin D.Step(1478); goto B1478 end;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1478); goto B1478 end else begin D.Step(1465); goto B1465 end;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1470;
    D.Invoke(D.Target(4),40);
    Exit;
  B1470:
    D.ResultWord(138);
    PC := 1475;
    D.Invoke(D.Target(4),9);
    Exit;
  B1475:
    PC := 1478;
    D.Invoke(D.Target(4),6);
    Exit;
  B1478:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2_1;
  label B1481, B1490, B1493, B1495, B1500, B1505, B1509, B1515, B1520, B1524, B1529, B1532, B1535;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1481: goto B1481;
      1490: goto B1490;
      1493: goto B1493;
      1495: goto B1495;
      1500: goto B1500;
      1505: goto B1505;
      1509: goto B1509;
      1515: goto B1515;
      1520: goto B1520;
      1524: goto B1524;
      1529: goto B1529;
      1532: goto B1532;
      1535: goto B1535;
    else D.Trap('invalid continuation') end;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1493); goto B1493 end end else begin D.Step(1490); goto B1490 end;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1493); goto B1493 end;
  B1493:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1500); goto B1500 end else begin D.Step(1495); goto B1495 end;
  B1495:
    D.ResultWord(33);
    PC := 1500;
    D.Invoke(D.Target(5),9);
    Exit;
  B1500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1535); goto B1535 end else begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 1509;
    D.Invoke(D.Target(4),40);
    Exit;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1532); goto B1532 end else begin D.Step(1515); goto B1515 end;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1520;
    D.Invoke(D.Target(4),33);
    Exit;
  B1520:
    D.ResultWord(2);
    PC := 1524;
    D.Invoke(D.Target(4),36);
    Exit;
  B1524:
    D.ResultWord(138);
    PC := 1529;
    D.Invoke(D.Target(4),9);
    Exit;
  B1529:
    PC := 1532;
    D.Invoke(D.Target(4),6);
    Exit;
  B1532:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1535:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v1) * (v3));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1540, B1549, B1555, B1563, B1565, B1566, B1573, B1578, B1583, B1586, B1587, B1594, B1599, B1602, B1603, B1610;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1540: goto B1540;
      1549: goto B1549;
      1555: goto B1555;
      1563: goto B1563;
      1565: goto B1565;
      1566: goto B1566;
      1573: goto B1573;
      1578: goto B1578;
      1583: goto B1583;
      1586: goto B1586;
      1587: goto B1587;
      1594: goto B1594;
      1599: goto B1599;
      1602: goto B1602;
      1603: goto B1603;
      1610: goto B1610;
    else D.Trap('invalid continuation') end;
  B1540:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 1549;
    D.Invoke(D.Target(4),3);
    Exit;
  B1549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1566); goto B1566 end else begin D.Step(1555); goto B1555 end;
  B1555:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 1563;
    D.Invoke(D.Target(2),5);
    Exit;
  B1563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1565;
    D.Enter(8,D.Frame^);
    Exit;
  B1565:
    D.ReturnFrame();
    Exit;
  B1566:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(1587); goto B1587 end else begin D.Step(1573); goto B1573 end;
  B1573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1578;
    D.Invoke(D.Target(4),40);
    Exit;
  B1578:
    D.ResultWord(136);
    PC := 1583;
    D.Invoke(D.Target(4),9);
    Exit;
  B1583:
    PC := 1586;
    D.Invoke(D.Target(4),6);
    Exit;
  B1586:
    D.ReturnFrame();
    Exit;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1594); goto B1594 end;
  B1594:
    D.ResultWord(136);
    PC := 1599;
    D.Invoke(D.Target(4),9);
    Exit;
  B1599:
    PC := 1602;
    D.Invoke(D.Target(4),6);
    Exit;
  B1602:
    D.ReturnFrame();
    Exit;
  B1603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(22);
    D.ResultWord(v2);
    PC := 1610;
    D.Invoke(D.Target(4),10);
    Exit;
  B1610:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1611, B1618, B1625, B1630, B1635, B1638, B1644, B1648, B1649, B1654, B1657, B1661, B1666, B1670, B1671, B1678, B1684, B1689, B1692, B1693, B1698, B1703, B1707, B1712, B1716, B1717, B1723, B1728, B1729, B1736, B1741, B1744, B1748, B1753, B1757;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1611: goto B1611;
      1618: goto B1618;
      1625: goto B1625;
      1630: goto B1630;
      1635: goto B1635;
      1638: goto B1638;
      1644: goto B1644;
      1648: goto B1648;
      1649: goto B1649;
      1654: goto B1654;
      1657: goto B1657;
      1661: goto B1661;
      1666: goto B1666;
      1670: goto B1670;
      1671: goto B1671;
      1678: goto B1678;
      1684: goto B1684;
      1689: goto B1689;
      1692: goto B1692;
      1693: goto B1693;
      1698: goto B1698;
      1703: goto B1703;
      1707: goto B1707;
      1712: goto B1712;
      1716: goto B1716;
      1717: goto B1717;
      1723: goto B1723;
      1728: goto B1728;
      1729: goto B1729;
      1736: goto B1736;
      1741: goto B1741;
      1744: goto B1744;
      1748: goto B1748;
      1753: goto B1753;
      1757: goto B1757;
    else D.Trap('invalid continuation') end;
  B1611:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 1618;
    D.Invoke(D.Target(4),1);
    Exit;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(1671); goto B1671 end else begin D.Step(1625); goto B1625 end;
  B1625:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1630;
    D.Invoke(D.Target(4),40);
    Exit;
  B1630:
    D.ResultWord(136);
    PC := 1635;
    D.Invoke(D.Target(4),9);
    Exit;
  B1635:
    PC := 1638;
    D.Invoke(D.Target(4),6);
    Exit;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1649); goto B1649 end else begin D.Step(1644); goto B1644 end;
  B1644:
    D.ResultWord(0);
    PC := 1648;
    D.Invoke(D.Target(4),36);
    Exit;
  B1648:
    D.ReturnFrame();
    Exit;
  B1649:
    D.ResultWord(181);
    PC := 1654;
    D.Invoke(D.Target(4),9);
    Exit;
  B1654:
    PC := 1657;
    D.Invoke(D.Target(4),5);
    Exit;
  B1657:
    D.ResultWord(0);
    PC := 1661;
    D.Invoke(D.Target(4),36);
    Exit;
  B1661:
    D.ResultWord(240);
    PC := 1666;
    D.Invoke(D.Target(4),9);
    Exit;
  B1666:
    D.ResultWord(1);
    PC := 1670;
    D.Invoke(D.Target(4),36);
    Exit;
  B1670:
    D.ReturnFrame();
    Exit;
  B1671:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1717); goto B1717 end else begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1693); goto B1693 end else begin D.Step(1684); goto B1684 end;
  B1684:
    D.ResultWord(65);
    PC := 1689;
    D.Invoke(D.Target(4),9);
    Exit;
  B1689:
    PC := 1692;
    D.Invoke(D.Target(4),6);
    Exit;
  B1692:
    D.ReturnFrame();
    Exit;
  B1693:
    D.ResultWord(136);
    PC := 1698;
    D.Invoke(D.Target(4),9);
    Exit;
  B1698:
    D.ResultWord(181);
    PC := 1703;
    D.Invoke(D.Target(4),9);
    Exit;
  B1703:
    D.ResultWord(0);
    PC := 1707;
    D.Invoke(D.Target(4),36);
    Exit;
  B1707:
    D.ResultWord(240);
    PC := 1712;
    D.Invoke(D.Target(4),9);
    Exit;
  B1712:
    D.ResultWord(1);
    PC := 1716;
    D.Invoke(D.Target(4),36);
    Exit;
  B1716:
    D.ReturnFrame();
    Exit;
  B1717:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1723); goto B1723 end;
  B1723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1728;
    D.Invoke(D.Target(4),36);
    Exit;
  B1728:
    D.ReturnFrame();
    Exit;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(22);
    D.ResultWord(v2);
    PC := 1736;
    D.Invoke(D.Target(4),10);
    Exit;
  B1736:
    D.ResultWord(181);
    PC := 1741;
    D.Invoke(D.Target(4),9);
    Exit;
  B1741:
    PC := 1744;
    D.Invoke(D.Target(4),5);
    Exit;
  B1744:
    D.ResultWord(0);
    PC := 1748;
    D.Invoke(D.Target(4),36);
    Exit;
  B1748:
    D.ResultWord(240);
    PC := 1753;
    D.Invoke(D.Target(4),9);
    Exit;
  B1753:
    D.ResultWord(1);
    PC := 1757;
    D.Invoke(D.Target(4),36);
    Exit;
  B1757:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1758, B1768, B1774, B1779, B1784, B1790, B1791, B1797, B1802, B1807, B1813, B1818, B1825, B1830, B1836, B1841, B1846, B1853, B1854, B1860, B1865, B1870, B1875, B1881, B1888, B1893, B1899, B1904, B1909, B1916, B1917, B1924, B1930, B1931, B1936, B1943, B1944, B1950, B1951, B1956, B1960;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1758: goto B1758;
      1768: goto B1768;
      1774: goto B1774;
      1779: goto B1779;
      1784: goto B1784;
      1790: goto B1790;
      1791: goto B1791;
      1797: goto B1797;
      1802: goto B1802;
      1807: goto B1807;
      1813: goto B1813;
      1818: goto B1818;
      1825: goto B1825;
      1830: goto B1830;
      1836: goto B1836;
      1841: goto B1841;
      1846: goto B1846;
      1853: goto B1853;
      1854: goto B1854;
      1860: goto B1860;
      1865: goto B1865;
      1870: goto B1870;
      1875: goto B1875;
      1881: goto B1881;
      1888: goto B1888;
      1893: goto B1893;
      1899: goto B1899;
      1904: goto B1904;
      1909: goto B1909;
      1916: goto B1916;
      1917: goto B1917;
      1924: goto B1924;
      1930: goto B1930;
      1931: goto B1931;
      1936: goto B1936;
      1943: goto B1943;
      1944: goto B1944;
      1950: goto B1950;
      1951: goto B1951;
      1956: goto B1956;
      1960: goto B1960;
    else D.Trap('invalid continuation') end;
  B1758:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(1875); goto B1875 end else begin D.Step(1768); goto B1768 end;
  B1768:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1784); goto B1784 end else begin D.Step(1774); goto B1774 end;
  B1774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1779;
    D.Invoke(D.Target(4),33);
    Exit;
  B1779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  B1784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1790); goto B1790 end;
  B1790:
    D.ReturnFrame();
    Exit;
  B1791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1807); goto B1807 end else begin D.Step(1797); goto B1797 end;
  B1797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1802;
    D.Invoke(D.Target(4),34);
    Exit;
  B1802:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  B1807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 3);
    if v3=0 then begin D.Step(1960); goto B1960 end else begin D.Step(1813); goto B1813 end;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1818;
    D.Invoke(D.Target(4),33);
    Exit;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(1854); goto B1854 end else begin D.Step(1825); goto B1825 end;
  B1825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1830;
    D.Invoke(D.Target(4),40);
    Exit;
  B1830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1841); goto B1841 end else begin D.Step(1836); goto B1836 end;
  B1836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  B1841:
    D.ResultWord(136);
    PC := 1846;
    D.Invoke(D.Target(4),9);
    Exit;
  B1846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 1853;
    D.Invoke(D.Target(4),6);
    Exit;
  B1853:
    D.ReturnFrame();
    Exit;
  B1854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1865); goto B1865 end else begin D.Step(1860); goto B1860 end;
  B1860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    D.ReturnFrame();
    Exit;
  B1865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1870;
    D.Invoke(D.Target(4),37);
    Exit;
  B1870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  B1875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1960); goto B1960 end else begin D.Step(1881); goto B1881 end;
  B1881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(1917); goto B1917 end else begin D.Step(1888); goto B1888 end;
  B1888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1893;
    D.Invoke(D.Target(4),40);
    Exit;
  B1893:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1904); goto B1904 end else begin D.Step(1899); goto B1899 end;
  B1899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  B1904:
    D.ResultWord(136);
    PC := 1909;
    D.Invoke(D.Target(4),9);
    Exit;
  B1909:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 1916;
    D.Invoke(D.Target(4),6);
    Exit;
  B1916:
    D.ReturnFrame();
    Exit;
  B1917:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1944); goto B1944 end else begin D.Step(1924); goto B1924 end;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1931); goto B1931 end else begin D.Step(1930); goto B1930 end;
  B1930:
    D.ReturnFrame();
    Exit;
  B1931:
    D.ResultWord(136);
    PC := 1936;
    D.Invoke(D.Target(4),9);
    Exit;
  B1936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 1943;
    D.Invoke(D.Target(4),6);
    Exit;
  B1943:
    D.ReturnFrame();
    Exit;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1951); goto B1951 end else begin D.Step(1950); goto B1950 end;
  B1950:
    D.ReturnFrame();
    Exit;
  B1951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1956;
    D.Invoke(D.Target(4),37);
    Exit;
  B1956:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(1960); goto B1960 end;
  B1960:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1961, B1971, B1976, B1979, B1982, B1983, B1989, B1995, B2001, B2007, B2011, B2015, B2023, B2029, B2033, B2037, B2042, B2045, B2048, B2051, B2056, B2057, B2061, B2066, B2069, B2072, B2075, B2076, B2080, B2086, B2091, B2092, B2099, B2104, B2107, B2110, B2113, B2114, B2118, B2119, B2125, B2130, B2131, B2138, B2143, B2146, B2149, B2152, B2153, B2159, B2163, B2164, B2170, B2176, B2182, B2186, B2190, B2194, B2199, B2202, B2205, B2208, B2213, B2214, B2218;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1961: goto B1961;
      1971: goto B1971;
      1976: goto B1976;
      1979: goto B1979;
      1982: goto B1982;
      1983: goto B1983;
      1989: goto B1989;
      1995: goto B1995;
      2001: goto B2001;
      2007: goto B2007;
      2011: goto B2011;
      2015: goto B2015;
      2023: goto B2023;
      2029: goto B2029;
      2033: goto B2033;
      2037: goto B2037;
      2042: goto B2042;
      2045: goto B2045;
      2048: goto B2048;
      2051: goto B2051;
      2056: goto B2056;
      2057: goto B2057;
      2061: goto B2061;
      2066: goto B2066;
      2069: goto B2069;
      2072: goto B2072;
      2075: goto B2075;
      2076: goto B2076;
      2080: goto B2080;
      2086: goto B2086;
      2091: goto B2091;
      2092: goto B2092;
      2099: goto B2099;
      2104: goto B2104;
      2107: goto B2107;
      2110: goto B2110;
      2113: goto B2113;
      2114: goto B2114;
      2118: goto B2118;
      2119: goto B2119;
      2125: goto B2125;
      2130: goto B2130;
      2131: goto B2131;
      2138: goto B2138;
      2143: goto B2143;
      2146: goto B2146;
      2149: goto B2149;
      2152: goto B2152;
      2153: goto B2153;
      2159: goto B2159;
      2163: goto B2163;
      2164: goto B2164;
      2170: goto B2170;
      2176: goto B2176;
      2182: goto B2182;
      2186: goto B2186;
      2190: goto B2190;
      2194: goto B2194;
      2199: goto B2199;
      2202: goto B2202;
      2205: goto B2205;
      2208: goto B2208;
      2213: goto B2213;
      2214: goto B2214;
      2218: goto B2218;
    else D.Trap('invalid continuation') end;
  B1961:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 5);
    if v5=0 then begin D.Step(1983); goto B1983 end else begin D.Step(1971); goto B1971 end;
  B1971:
    D.ResultWord(2);
    D.ResultWord(10);
    PC := 1976;
    D.Invoke(D.Target(4),41);
    Exit;
  B1976:
    PC := 1979;
    D.Invoke(D.Target(4),6);
    Exit;
  B1979:
    PC := 1982;
    D.Invoke(D.Target(4),6);
    Exit;
  B1982:
    D.ReturnFrame();
    Exit;
  B1983:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(2119); goto B2119 end else begin D.Step(1989); goto B1989 end;
  B1989:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2076); goto B2076 end else begin D.Step(1995); goto B1995 end;
  B1995:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 4);
    if v3=0 then begin D.Step(2057); goto B2057 end else begin D.Step(2001); goto B2001 end;
  B2001:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2007;
    D.Invoke(D.Target(7),2);
    Exit;
  B2007:
    D.ResultWord(0);
    PC := 2011;
    D.Invoke(D.Target(4),36);
    Exit;
  B2011:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2015;
    D.Invoke(D.Target(4),32);
    Exit;
  B2015:
    D.ResultWord(538976288);
    PC := 2023;
    D.Invoke(D.Target(4),40);
    Exit;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2029;
    D.Invoke(D.Target(4),32);
    Exit;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2033;
    D.Invoke(D.Target(4),34);
    Exit;
  B2033:
    D.ResultWord(2);
    PC := 2037;
    D.Invoke(D.Target(4),40);
    Exit;
  B2037:
    D.ResultWord(192);
    PC := 2042;
    D.Invoke(D.Target(4),9);
    Exit;
  B2042:
    PC := 2045;
    D.Invoke(D.Target(4),6);
    Exit;
  B2045:
    PC := 2048;
    D.Invoke(D.Target(4),6);
    Exit;
  B2048:
    PC := 2051;
    D.Invoke(D.Target(4),6);
    Exit;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2056;
    D.Invoke(D.Target(7),3);
    Exit;
  B2056:
    D.ReturnFrame();
    Exit;
  B2057:
    D.ResultWord(2);
    PC := 2061;
    D.Invoke(D.Target(4),40);
    Exit;
  B2061:
    D.ResultWord(192);
    PC := 2066;
    D.Invoke(D.Target(4),9);
    Exit;
  B2066:
    PC := 2069;
    D.Invoke(D.Target(4),6);
    Exit;
  B2069:
    PC := 2072;
    D.Invoke(D.Target(4),6);
    Exit;
  B2072:
    PC := 2075;
    D.Invoke(D.Target(4),6);
    Exit;
  B2075:
    D.ReturnFrame();
    Exit;
  B2076:
    D.ResultWord(0);
    PC := 2080;
    D.Invoke(D.Target(4),36);
    Exit;
  B2080:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2092); goto B2092 end else begin D.Step(2086); goto B2086 end;
  B2086:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2091;
    D.Invoke(D.Target(4),35);
    Exit;
  B2091:
    D.ReturnFrame();
    Exit;
  B2092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2114); goto B2114 end else begin D.Step(2099); goto B2099 end;
  B2099:
    D.ResultWord(81);
    PC := 2104;
    D.Invoke(D.Target(4),9);
    Exit;
  B2104:
    PC := 2107;
    D.Invoke(D.Target(4),6);
    Exit;
  B2107:
    PC := 2110;
    D.Invoke(D.Target(4),6);
    Exit;
  B2110:
    PC := 2113;
    D.Invoke(D.Target(4),6);
    Exit;
  B2113:
    D.ReturnFrame();
    Exit;
  B2114:
    D.ResultWord(0);
    PC := 2118;
    D.Invoke(D.Target(4),35);
    Exit;
  B2118:
    D.ReturnFrame();
    Exit;
  B2119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2131); goto B2131 end else begin D.Step(2125); goto B2125 end;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2130;
    D.Invoke(D.Target(4),35);
    Exit;
  B2130:
    D.ReturnFrame();
    Exit;
  B2131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2153); goto B2153 end else begin D.Step(2138); goto B2138 end;
  B2138:
    D.ResultWord(81);
    PC := 2143;
    D.Invoke(D.Target(4),9);
    Exit;
  B2143:
    PC := 2146;
    D.Invoke(D.Target(4),6);
    Exit;
  B2146:
    PC := 2149;
    D.Invoke(D.Target(4),6);
    Exit;
  B2149:
    PC := 2152;
    D.Invoke(D.Target(4),6);
    Exit;
  B2152:
    D.ReturnFrame();
    Exit;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2164); goto B2164 end else begin D.Step(2159); goto B2159 end;
  B2159:
    D.ResultWord(0);
    PC := 2163;
    D.Invoke(D.Target(4),35);
    Exit;
  B2163:
    D.ReturnFrame();
    Exit;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2170); goto B2170 end;
  B2170:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2176;
    D.Invoke(D.Target(7),2);
    Exit;
  B2176:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2182;
    D.Invoke(D.Target(4),32);
    Exit;
  B2182:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2186;
    D.Invoke(D.Target(4),32);
    Exit;
  B2186:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2190;
    D.Invoke(D.Target(4),34);
    Exit;
  B2190:
    D.ResultWord(2);
    PC := 2194;
    D.Invoke(D.Target(4),40);
    Exit;
  B2194:
    D.ResultWord(192);
    PC := 2199;
    D.Invoke(D.Target(4),9);
    Exit;
  B2199:
    PC := 2202;
    D.Invoke(D.Target(4),6);
    Exit;
  B2202:
    PC := 2205;
    D.Invoke(D.Target(4),6);
    Exit;
  B2205:
    PC := 2208;
    D.Invoke(D.Target(4),6);
    Exit;
  B2208:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2213;
    D.Invoke(D.Target(7),3);
    Exit;
  B2213:
    D.ReturnFrame();
    Exit;
  B2214:
    D.ResultWord(0);
    PC := 2218;
    D.Invoke(D.Target(4),35);
    Exit;
  B2218:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2219, B2223, B2229, B2234, B2240, B2244, B2245, B2250, B2253, B2257, B2262, B2266, B2267, B2273, B2274, B2280, B2286, B2291, B2292, B2297, B2304, B2305, B2311, B2316, B2323, B2328, B2334, B2339, B2342, B2343, B2348, B2353, B2357, B2362, B2366, B2367, B2373, B2378, B2379, B2385, B2392, B2397, B2400, B2404, B2409, B2413;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2219: goto B2219;
      2223: goto B2223;
      2229: goto B2229;
      2234: goto B2234;
      2240: goto B2240;
      2244: goto B2244;
      2245: goto B2245;
      2250: goto B2250;
      2253: goto B2253;
      2257: goto B2257;
      2262: goto B2262;
      2266: goto B2266;
      2267: goto B2267;
      2273: goto B2273;
      2274: goto B2274;
      2280: goto B2280;
      2286: goto B2286;
      2291: goto B2291;
      2292: goto B2292;
      2297: goto B2297;
      2304: goto B2304;
      2305: goto B2305;
      2311: goto B2311;
      2316: goto B2316;
      2323: goto B2323;
      2328: goto B2328;
      2334: goto B2334;
      2339: goto B2339;
      2342: goto B2342;
      2343: goto B2343;
      2348: goto B2348;
      2353: goto B2353;
      2357: goto B2357;
      2362: goto B2362;
      2366: goto B2366;
      2367: goto B2367;
      2373: goto B2373;
      2378: goto B2378;
      2379: goto B2379;
      2385: goto B2385;
      2392: goto B2392;
      2397: goto B2397;
      2400: goto B2400;
      2404: goto B2404;
      2409: goto B2409;
      2413: goto B2413;
    else D.Trap('invalid continuation') end;
  B2219:
    v1 := D.Argument();
    D.Store(v1);
    PC := 2223;
    D.Invoke(D.Target(4),1);
    Exit;
  B2223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2267); goto B2267 end else begin D.Step(2229); goto B2229 end;
  B2229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2234;
    D.Invoke(D.Target(4),33);
    Exit;
  B2234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2245); goto B2245 end else begin D.Step(2240); goto B2240 end;
  B2240:
    D.ResultWord(0);
    PC := 2244;
    D.Invoke(D.Target(4),36);
    Exit;
  B2244:
    D.ReturnFrame();
    Exit;
  B2245:
    D.ResultWord(181);
    PC := 2250;
    D.Invoke(D.Target(4),9);
    Exit;
  B2250:
    PC := 2253;
    D.Invoke(D.Target(4),5);
    Exit;
  B2253:
    D.ResultWord(0);
    PC := 2257;
    D.Invoke(D.Target(4),36);
    Exit;
  B2257:
    D.ResultWord(240);
    PC := 2262;
    D.Invoke(D.Target(4),9);
    Exit;
  B2262:
    D.ResultWord(1);
    PC := 2266;
    D.Invoke(D.Target(4),36);
    Exit;
  B2266:
    D.ReturnFrame();
    Exit;
  B2267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2274); goto B2274 end else begin D.Step(2273); goto B2273 end;
  B2273:
    D.ReturnFrame();
    Exit;
  B2274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2305); goto B2305 end else begin D.Step(2280); goto B2280 end;
  B2280:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2292); goto B2292 end else begin D.Step(2286); goto B2286 end;
  B2286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2291;
    D.Invoke(D.Target(4),33);
    Exit;
  B2291:
    D.ReturnFrame();
    Exit;
  B2292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2297;
    D.Invoke(D.Target(4),33);
    Exit;
  B2297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 2304;
    D.Invoke(D.Target(4),33);
    Exit;
  B2304:
    D.ReturnFrame();
    Exit;
  B2305:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 3);
    if v3=0 then begin D.Step(2413); goto B2413 end else begin D.Step(2311); goto B2311 end;
  B2311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2316;
    D.Invoke(D.Target(4),33);
    Exit;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(2367); goto B2367 end else begin D.Step(2323); goto B2323 end;
  B2323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2328;
    D.Invoke(D.Target(4),40);
    Exit;
  B2328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2343); goto B2343 end else begin D.Step(2334); goto B2334 end;
  B2334:
    D.ResultWord(65);
    PC := 2339;
    D.Invoke(D.Target(4),9);
    Exit;
  B2339:
    PC := 2342;
    D.Invoke(D.Target(4),6);
    Exit;
  B2342:
    D.ReturnFrame();
    Exit;
  B2343:
    D.ResultWord(136);
    PC := 2348;
    D.Invoke(D.Target(4),9);
    Exit;
  B2348:
    D.ResultWord(181);
    PC := 2353;
    D.Invoke(D.Target(4),9);
    Exit;
  B2353:
    D.ResultWord(0);
    PC := 2357;
    D.Invoke(D.Target(4),36);
    Exit;
  B2357:
    D.ResultWord(240);
    PC := 2362;
    D.Invoke(D.Target(4),9);
    Exit;
  B2362:
    D.ResultWord(1);
    PC := 2366;
    D.Invoke(D.Target(4),36);
    Exit;
  B2366:
    D.ReturnFrame();
    Exit;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2379); goto B2379 end else begin D.Step(2373); goto B2373 end;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2378;
    D.Invoke(D.Target(4),36);
    Exit;
  B2378:
    D.ReturnFrame();
    Exit;
  B2379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2392); goto B2392 end else begin D.Step(2385); goto B2385 end;
  B2385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(22);
    D.ResultWord(v2);
    PC := 2392;
    D.Invoke(D.Target(4),10);
    Exit;
  B2392:
    D.ResultWord(181);
    PC := 2397;
    D.Invoke(D.Target(4),9);
    Exit;
  B2397:
    PC := 2400;
    D.Invoke(D.Target(4),5);
    Exit;
  B2400:
    D.ResultWord(0);
    PC := 2404;
    D.Invoke(D.Target(4),36);
    Exit;
  B2404:
    D.ResultWord(240);
    PC := 2409;
    D.Invoke(D.Target(4),9);
    Exit;
  B2409:
    D.ResultWord(1);
    PC := 2413;
    D.Invoke(D.Target(4),36);
    Exit;
  B2413:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B2414, B2422, B2430, B2436, B2441, B2442, B2448, B2449, B2455, B2460, B2461, B2467, B2472, B2479, B2484, B2489, B2492, B2493, B2499, B2504, B2505, B2510, B2516, B2521, B2522, B2528, B2529, B2535, B2540, B2541, B2547, B2552, B2553, B2557, B2563, B2568, B2569, B2574;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2414: goto B2414;
      2422: goto B2422;
      2430: goto B2430;
      2436: goto B2436;
      2441: goto B2441;
      2442: goto B2442;
      2448: goto B2448;
      2449: goto B2449;
      2455: goto B2455;
      2460: goto B2460;
      2461: goto B2461;
      2467: goto B2467;
      2472: goto B2472;
      2479: goto B2479;
      2484: goto B2484;
      2489: goto B2489;
      2492: goto B2492;
      2493: goto B2493;
      2499: goto B2499;
      2504: goto B2504;
      2505: goto B2505;
      2510: goto B2510;
      2516: goto B2516;
      2521: goto B2521;
      2522: goto B2522;
      2528: goto B2528;
      2529: goto B2529;
      2535: goto B2535;
      2540: goto B2540;
      2541: goto B2541;
      2547: goto B2547;
      2552: goto B2552;
      2553: goto B2553;
      2557: goto B2557;
      2563: goto B2563;
      2568: goto B2568;
      2569: goto B2569;
      2574: goto B2574;
    else D.Trap('invalid continuation') end;
  B2414:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 2422;
    D.Invoke(D.Target(2),3);
    Exit;
  B2422:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2505); goto B2505 end else begin D.Step(2430); goto B2430 end;
  B2430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2442); goto B2442 end else begin D.Step(2436); goto B2436 end;
  B2436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2441;
    D.Invoke(D.Target(4),33);
    Exit;
  B2441:
    D.ReturnFrame();
    Exit;
  B2442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2449); goto B2449 end else begin D.Step(2448); goto B2448 end;
  B2448:
    D.ReturnFrame();
    Exit;
  B2449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2461); goto B2461 end else begin D.Step(2455); goto B2455 end;
  B2455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2460;
    D.Invoke(D.Target(4),34);
    Exit;
  B2460:
    D.ReturnFrame();
    Exit;
  B2461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 3);
    if v3=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2467); goto B2467 end;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2472;
    D.Invoke(D.Target(4),33);
    Exit;
  B2472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(2493); goto B2493 end else begin D.Step(2479); goto B2479 end;
  B2479:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2484;
    D.Invoke(D.Target(4),40);
    Exit;
  B2484:
    D.ResultWord(136);
    PC := 2489;
    D.Invoke(D.Target(4),9);
    Exit;
  B2489:
    PC := 2492;
    D.Invoke(D.Target(4),6);
    Exit;
  B2492:
    D.ReturnFrame();
    Exit;
  B2493:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2499); goto B2499 end;
  B2499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2504;
    D.Invoke(D.Target(4),37);
    Exit;
  B2504:
    D.ReturnFrame();
    Exit;
  B2505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2553); goto B2553 end else begin D.Step(2510); goto B2510 end;
  B2510:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2522); goto B2522 end else begin D.Step(2516); goto B2516 end;
  B2516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2521;
    D.Invoke(D.Target(4),33);
    Exit;
  B2521:
    D.ReturnFrame();
    Exit;
  B2522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2529); goto B2529 end else begin D.Step(2528); goto B2528 end;
  B2528:
    D.ReturnFrame();
    Exit;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2541); goto B2541 end else begin D.Step(2535); goto B2535 end;
  B2535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2540;
    D.Invoke(D.Target(4),34);
    Exit;
  B2540:
    D.ReturnFrame();
    Exit;
  B2541:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 3);
    if v3=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2547); goto B2547 end;
  B2547:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2552;
    D.Invoke(D.Target(4),33);
    Exit;
  B2552:
    D.ReturnFrame();
    Exit;
  B2553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2557); goto B2557 end;
  B2557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2569); goto B2569 end else begin D.Step(2563); goto B2563 end;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2568;
    D.Invoke(D.Target(4),33);
    Exit;
  B2568:
    D.ReturnFrame();
    Exit;
  B2569:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    begin D.Step(2574); goto B2574 end;
  B2574:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B2575, B2583, B2592, B2596, B2597, B2603, B2604, B2610, B2614, B2615, B2621, B2628, B2633, B2636, B2639, B2642, B2643, B2648;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2575: goto B2575;
      2583: goto B2583;
      2592: goto B2592;
      2596: goto B2596;
      2597: goto B2597;
      2603: goto B2603;
      2604: goto B2604;
      2610: goto B2610;
      2614: goto B2614;
      2615: goto B2615;
      2621: goto B2621;
      2628: goto B2628;
      2633: goto B2633;
      2636: goto B2636;
      2639: goto B2639;
      2642: goto B2642;
      2643: goto B2643;
      2648: goto B2648;
    else D.Trap('invalid continuation') end;
  B2575:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 2583;
    D.Invoke(D.Target(2),3);
    Exit;
  B2583:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2592); goto B2592 end;
  B2592:
    D.ResultWord(0);
    PC := 2596;
    D.Invoke(D.Target(4),35);
    Exit;
  B2596:
    D.ReturnFrame();
    Exit;
  B2597:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2604); goto B2604 end else begin D.Step(2603); goto B2603 end;
  B2603:
    D.ReturnFrame();
    Exit;
  B2604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2615); goto B2615 end else begin D.Step(2610); goto B2610 end;
  B2610:
    D.ResultWord(0);
    PC := 2614;
    D.Invoke(D.Target(4),35);
    Exit;
  B2614:
    D.ReturnFrame();
    Exit;
  B2615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 3);
    if v3=0 then begin D.Step(2648); goto B2648 end else begin D.Step(2621); goto B2621 end;
  B2621:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(2643); goto B2643 end else begin D.Step(2628); goto B2628 end;
  B2628:
    D.ResultWord(81);
    PC := 2633;
    D.Invoke(D.Target(4),9);
    Exit;
  B2633:
    PC := 2636;
    D.Invoke(D.Target(4),6);
    Exit;
  B2636:
    PC := 2639;
    D.Invoke(D.Target(4),6);
    Exit;
  B2639:
    PC := 2642;
    D.Invoke(D.Target(4),6);
    Exit;
  B2642:
    D.ReturnFrame();
    Exit;
  B2643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2648;
    D.Invoke(D.Target(4),35);
    Exit;
  B2648:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2649, B2656, B2661, B2662, B2668, B2669, B2675, B2680, B2681, B2687, B2692, B2699, B2704, B2709, B2712, B2714, B2719, B2726, B2731, B2734, B2739, B2742;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2649: goto B2649;
      2656: goto B2656;
      2661: goto B2661;
      2662: goto B2662;
      2668: goto B2668;
      2669: goto B2669;
      2675: goto B2675;
      2680: goto B2680;
      2681: goto B2681;
      2687: goto B2687;
      2692: goto B2692;
      2699: goto B2699;
      2704: goto B2704;
      2709: goto B2709;
      2712: goto B2712;
      2714: goto B2714;
      2719: goto B2719;
      2726: goto B2726;
      2731: goto B2731;
      2734: goto B2734;
      2739: goto B2739;
      2742: goto B2742;
    else D.Trap('invalid continuation') end;
  B2649:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(2662); goto B2662 end else begin D.Step(2656); goto B2656 end;
  B2656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2661;
    D.Invoke(D.Target(4),33);
    Exit;
  B2661:
    D.ReturnFrame();
    Exit;
  B2662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2669); goto B2669 end else begin D.Step(2668); goto B2668 end;
  B2668:
    D.ReturnFrame();
    Exit;
  B2669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2681); goto B2681 end else begin D.Step(2675); goto B2675 end;
  B2675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2680;
    D.Invoke(D.Target(4),33);
    Exit;
  B2680:
    D.ReturnFrame();
    Exit;
  B2681:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 3);
    if v3=0 then begin D.Step(2742); goto B2742 end else begin D.Step(2687); goto B2687 end;
  B2687:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2692;
    D.Invoke(D.Target(4),33);
    Exit;
  B2692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(2714); goto B2714 end else begin D.Step(2699); goto B2699 end;
  B2699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2704;
    D.Invoke(D.Target(4),40);
    Exit;
  B2704:
    D.ResultWord(136);
    PC := 2709;
    D.Invoke(D.Target(4),9);
    Exit;
  B2709:
    PC := 2712;
    D.Invoke(D.Target(4),6);
    Exit;
  B2712:
    begin D.Step(2719); goto B2719 end;
  B2714:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2719;
    D.Invoke(D.Target(4),37);
    Exit;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2726;
    D.Invoke(D.Target(7),2);
    Exit;
  B2726:
    D.ResultWord(181);
    PC := 2731;
    D.Invoke(D.Target(4),9);
    Exit;
  B2731:
    PC := 2734;
    D.Invoke(D.Target(4),5);
    Exit;
  B2734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2739;
    D.Invoke(D.Target(4),32);
    Exit;
  B2739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 3;
    begin D.Step(2742); goto B2742 end;
  B2742:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2743, B2749, B2753;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2743: goto B2743;
      2749: goto B2749;
      2753: goto B2753;
    else D.Trap('invalid continuation') end;
  B2743:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    PC := 2749;
    D.Invoke(D.Target(4),33);
    Exit;
  B2749:
    D.ResultWord(0);
    PC := 2753;
    D.Invoke(D.Target(4),36);
    Exit;
  B2753:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2754, B2761, B2767;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2754: goto B2754;
      2761: goto B2761;
      2767: goto B2767;
    else D.Trap('invalid continuation') end;
  B2754:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(2767); goto B2767 end else begin D.Step(2761); goto B2761 end;
  B2761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2767;
    D.Invoke(D.Target(7),3);
    Exit;
  B2767:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2768, B2783, B2787, B2789, B2798, B2802, B2809, B2812, B2817, B2819, B2824, B2826, B2831, B2836, B2838, B2843, B2848, B2854, B2858, B2864, B2869, B2873, B2877, B2882, B2887, B2889, B2890, B2893, B2896;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2768: goto B2768;
      2783: goto B2783;
      2787: goto B2787;
      2789: goto B2789;
      2798: goto B2798;
      2802: goto B2802;
      2809: goto B2809;
      2812: goto B2812;
      2817: goto B2817;
      2819: goto B2819;
      2824: goto B2824;
      2826: goto B2826;
      2831: goto B2831;
      2836: goto B2836;
      2838: goto B2838;
      2843: goto B2843;
      2848: goto B2848;
      2854: goto B2854;
      2858: goto B2858;
      2864: goto B2864;
      2869: goto B2869;
      2873: goto B2873;
      2877: goto B2877;
      2882: goto B2882;
      2887: goto B2887;
      2889: goto B2889;
      2890: goto B2890;
      2893: goto B2893;
      2896: goto B2896;
    else D.Trap('invalid continuation') end;
  B2768:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+18;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2787); goto B2787 end else begin D.Step(2783); goto B2783 end;
  B2783:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2789); goto B2789 end;
  B2787:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(2789); goto B2789 end;
  B2789:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=0 then begin D.Step(2802); goto B2802 end else begin D.Step(2798); goto B2798 end;
  B2798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2802;
    D.Invoke(D.Target(4),45);
    Exit;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2889); goto B2889 end else begin D.Step(2809); goto B2809 end;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2812:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 2817;
    D.Invoke(D.Target(4),40);
    Exit;
  B2817:
    begin D.Step(2890); goto B2890 end;
  B2819:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 2824;
    D.Invoke(D.Target(4),40);
    Exit;
  B2824:
    begin D.Step(2890); goto B2890 end;
  B2826:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 2831;
    D.Invoke(D.Target(4),40);
    Exit;
  B2831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2836;
    D.Invoke(D.Target(4),40);
    Exit;
  B2836:
    begin D.Step(2890); goto B2890 end;
  B2838:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 2843;
    D.Invoke(D.Target(7),4);
    Exit;
  B2843:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 2848;
    D.Invoke(D.Target(4),40);
    Exit;
  B2848:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2854;
    D.Invoke(D.Target(4),32);
    Exit;
  B2854:
    D.ResultWord(0);
    PC := 2858;
    D.Invoke(D.Target(4),40);
    Exit;
  B2858:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2864;
    D.Invoke(D.Target(4),32);
    Exit;
  B2864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2869;
    D.Invoke(D.Target(4),54);
    Exit;
  B2869:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2873;
    D.Invoke(D.Target(4),32);
    Exit;
  B2873:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2877;
    D.Invoke(D.Target(4),34);
    Exit;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(2890); goto B2890 end;
  B2882:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2887;
    D.Invoke(D.Target(4),54);
    Exit;
  B2887:
    begin D.Step(2890); goto B2890 end;
  B2889:
    v1 := D.Argument();
    begin D.Step(2890); goto B2890 end;
  B2890:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2896); goto B2896 end else begin D.Step(2893); goto B2893 end;
  B2893:
    PC := 2896;
    D.Invoke(D.Target(4),46);
    Exit;
  B2896:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2897, B2903;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2897: goto B2897;
      2903: goto B2903;
    else D.Trap('invalid continuation') end;
  B2897:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(4),2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2903;
    D.Enter(13,D.Frame^);
    Exit;
  B2903:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2904, B2929, B2932, B2937, B2939;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2904: goto B2904;
      2929: goto B2929;
      2932: goto B2932;
      2937: goto B2937;
      2939: goto B2939;
    else D.Trap('invalid continuation') end;
  B2904:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.ExternalWord(D.Target(4),5);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.ExternalWord(D.Target(4),5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(2932); goto B2932 end else begin D.Step(2929); goto B2929 end;
  B2929:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2932:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2939); goto B2939 end else begin D.Step(2937); goto B2937 end;
  B2937:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2939:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2941, B2969, B2974, B2978, B2983, B2989, B3014, B3017, B3024, B3049, B3067, B3082;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2941: goto B2941;
      2969: goto B2969;
      2974: goto B2974;
      2978: goto B2978;
      2983: goto B2983;
      2989: goto B2989;
      3014: goto B3014;
      3017: goto B3017;
      3024: goto B3024;
      3049: goto B3049;
      3067: goto B3067;
      3082: goto B3082;
    else D.Trap('invalid continuation') end;
  B2941:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 4+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.CopyWords(v8,v6,v7);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.ExternalAddress(D.Target(5),5)] := v14;
    v15 := Ord(v14 >= 255);
    if v15=0 then begin D.Step(2978); goto B2978 end else begin D.Step(2969); goto B2969 end;
  B2969:
    D.ResultWord(77);
    PC := 2974;
    D.Invoke(D.Target(5),9);
    Exit;
  B2974:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B2978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2983); goto B2983 end;
  B2983:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(3014); goto B3014 end else begin D.Step(2989); goto B2989 end;
  B2989:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(4),5);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>2047) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(2983); goto B2983 end;
  B3014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3017); goto B3017 end;
  B3017:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3049); goto B3049 end else begin D.Step(3024); goto B3024 end;
  B3024:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(4),5);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>2047) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(3017); goto B3017 end;
  B3049:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := v4 and (3);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(3049); goto B3049 end else begin D.Step(3067); goto B3067 end;
  B3067:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.ExternalWord(D.Target(5),6);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 3082;
    D.Invoke(D.Target(4),17);
    Exit;
  B3082:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B3085, B3094, B3099, B3103, B3108, B3113, B3116, B3121, B3125, B3130, B3135, B3138, B3143, B3146, B3150, B3153, B3158, B3160, B3165, B3168, B3173;
  var v1, v2: LongInt;
  begin
    case PC of
      3085: goto B3085;
      3094: goto B3094;
      3099: goto B3099;
      3103: goto B3103;
      3108: goto B3108;
      3113: goto B3113;
      3116: goto B3116;
      3121: goto B3121;
      3125: goto B3125;
      3130: goto B3130;
      3135: goto B3135;
      3138: goto B3138;
      3143: goto B3143;
      3146: goto B3146;
      3150: goto B3150;
      3153: goto B3153;
      3158: goto B3158;
      3160: goto B3160;
      3165: goto B3165;
      3168: goto B3168;
      3173: goto B3173;
    else D.Trap('invalid continuation') end;
  B3085:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3094;
    D.Invoke(D.Target(7),2);
    Exit;
  B3094:
    D.ResultWord(240);
    PC := 3099;
    D.Invoke(D.Target(4),9);
    Exit;
  B3099:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3103;
    D.Invoke(D.Target(4),32);
    Exit;
  B3103:
    D.ResultWord(156);
    PC := 3108;
    D.Invoke(D.Target(4),9);
    Exit;
  B3108:
    D.ResultWord(164);
    PC := 3113;
    D.Invoke(D.Target(4),9);
    Exit;
  B3113:
    PC := 3116;
    D.Invoke(D.Target(4),6);
    Exit;
  B3116:
    D.ResultWord(240);
    PC := 3121;
    D.Invoke(D.Target(4),9);
    Exit;
  B3121:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3125;
    D.Invoke(D.Target(4),33);
    Exit;
  B3125:
    D.ResultWord(156);
    PC := 3130;
    D.Invoke(D.Target(4),9);
    Exit;
  B3130:
    D.ResultWord(164);
    PC := 3135;
    D.Invoke(D.Target(4),9);
    Exit;
  B3135:
    PC := 3138;
    D.Invoke(D.Target(4),6);
    Exit;
  B3138:
    D.ResultWord(136);
    PC := 3143;
    D.Invoke(D.Target(4),9);
    Exit;
  B3143:
    PC := 3146;
    D.Invoke(D.Target(4),6);
    Exit;
  B3146:
    D.ResultWord(2);
    PC := 3150;
    D.Invoke(D.Target(4),40);
    Exit;
  B3150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3160); goto B3160 end else begin D.Step(3153); goto B3153 end;
  B3153:
    D.ResultWord(164);
    PC := 3158;
    D.Invoke(D.Target(4),9);
    Exit;
  B3158:
    begin D.Step(3165); goto B3165 end;
  B3160:
    D.ResultWord(165);
    PC := 3165;
    D.Invoke(D.Target(4),9);
    Exit;
  B3165:
    PC := 3168;
    D.Invoke(D.Target(4),6);
    Exit;
  B3168:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3173;
    D.Invoke(D.Target(7),3);
    Exit;
  B3173:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B3174, B3183, B3188, B3192, B3195, B3200, B3202, B3207, B3210, B3215, B3219, B3222, B3227, B3229, B3234, B3237, B3242, B3247;
  var v1, v2: LongInt;
  begin
    case PC of
      3174: goto B3174;
      3183: goto B3183;
      3188: goto B3188;
      3192: goto B3192;
      3195: goto B3195;
      3200: goto B3200;
      3202: goto B3202;
      3207: goto B3207;
      3210: goto B3210;
      3215: goto B3215;
      3219: goto B3219;
      3222: goto B3222;
      3227: goto B3227;
      3229: goto B3229;
      3234: goto B3234;
      3237: goto B3237;
      3242: goto B3242;
      3247: goto B3247;
    else D.Trap('invalid continuation') end;
  B3174:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3183;
    D.Invoke(D.Target(7),2);
    Exit;
  B3183:
    D.ResultWord(240);
    PC := 3188;
    D.Invoke(D.Target(4),9);
    Exit;
  B3188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3192;
    D.Invoke(D.Target(4),32);
    Exit;
  B3192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3202); goto B3202 end else begin D.Step(3195); goto B3195 end;
  B3195:
    D.ResultWord(152);
    PC := 3200;
    D.Invoke(D.Target(4),9);
    Exit;
  B3200:
    begin D.Step(3207); goto B3207 end;
  B3202:
    D.ResultWord(153);
    PC := 3207;
    D.Invoke(D.Target(4),9);
    Exit;
  B3207:
    PC := 3210;
    D.Invoke(D.Target(4),6);
    Exit;
  B3210:
    D.ResultWord(240);
    PC := 3215;
    D.Invoke(D.Target(4),9);
    Exit;
  B3215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3219;
    D.Invoke(D.Target(4),33);
    Exit;
  B3219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3229); goto B3229 end else begin D.Step(3222); goto B3222 end;
  B3222:
    D.ResultWord(152);
    PC := 3227;
    D.Invoke(D.Target(4),9);
    Exit;
  B3227:
    begin D.Step(3234); goto B3234 end;
  B3229:
    D.ResultWord(153);
    PC := 3234;
    D.Invoke(D.Target(4),9);
    Exit;
  B3234:
    PC := 3237;
    D.Invoke(D.Target(4),6);
    Exit;
  B3237:
    D.ResultWord(240);
    PC := 3242;
    D.Invoke(D.Target(4),9);
    Exit;
  B3242:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3247;
    D.Invoke(D.Target(7),3);
    Exit;
  B3247:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B3248, B3252, B3258, B3260, B3266, B3269, B3272;
  var v1, v2: LongInt;
  begin
    case PC of
      3248: goto B3248;
      3252: goto B3252;
      3258: goto B3258;
      3260: goto B3260;
      3266: goto B3266;
      3269: goto B3269;
      3272: goto B3272;
    else D.Trap('invalid continuation') end;
  B3248:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(3260); goto B3260 end else begin D.Step(3252); goto B3252 end;
  B3252:
    D.ResultWord(2);
    D.ResultWord(32);
    PC := 3258;
    D.Invoke(D.Target(4),41);
    Exit;
  B3258:
    begin D.Step(3266); goto B3266 end;
  B3260:
    D.ResultWord(2);
    D.ResultWord(33);
    PC := 3266;
    D.Invoke(D.Target(4),41);
    Exit;
  B3266:
    PC := 3269;
    D.Invoke(D.Target(4),6);
    Exit;
  B3269:
    PC := 3272;
    D.Invoke(D.Target(4),6);
    Exit;
  B3272:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3273;
  begin
    case PC of
      3273: goto B3273;
    else D.Trap('invalid continuation') end;
  B3273:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    80..557: Routine1;
    563..973: Routine1_1;
    978..994: Routine1_2;
    995..1478: Routine2;
    1481..1535: Routine2_1;
    1540..1610: Routine3;
    1611..1757: Routine4;
    1758..1960: Routine5;
    1961..2218: Routine6;
    2219..2413: Routine7;
    2414..2574: Routine8;
    2575..2648: Routine9;
    2649..2742: Routine10;
    2743..2753: Routine11;
    2754..2767: Routine12;
    2768..2896: Routine13;
    2897..2903: Routine14;
    2904..2939: Routine15;
    2941..3082: Routine16;
    3085..3173: Routine17;
    3174..3247: Routine18;
    3248..3272: Routine19;
    3273..3273: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
