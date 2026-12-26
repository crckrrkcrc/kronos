unit ExAot78_PCX;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from api/PCX.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init78(var Image: TCodeModule);
procedure Run78(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init78(var Image: TCodeModule);
  const DataBytes: array[0..379] of Byte = (
    80,67,88,0,0,128,64,192,32,160,96,224,16,144,80,208,48,176,112,240,8,136,72,200,40,168,104,232,24,152,88,216,
    56,184,120,248,4,132,68,196,36,164,100,228,20,148,84,212,52,180,116,244,12,140,76,204,44,172,108,236,28,156,92,220,
    60,188,124,252,2,130,66,194,34,162,98,226,18,146,82,210,50,178,114,242,10,138,74,202,42,170,106,234,26,154,90,218,
    58,186,122,250,6,134,70,198,38,166,102,230,22,150,86,214,54,182,118,246,14,142,78,206,46,174,110,238,30,158,94,222,
    62,190,126,254,1,129,65,193,33,161,97,225,17,145,81,209,49,177,113,241,9,137,73,201,41,169,105,233,25,153,89,217,
    57,185,121,249,5,133,69,197,37,165,101,229,21,149,85,213,53,181,117,245,13,141,77,205,45,173,109,237,29,157,93,221,
    61,189,125,253,3,131,67,195,35,163,99,227,19,147,83,211,51,179,115,243,11,139,75,203,43,171,107,235,27,155,91,219,
    59,187,123,251,7,135,71,199,39,167,103,231,23,151,87,215,55,183,119,247,15,143,79,207,47,175,111,239,31,159,95,223,
    63,191,127,255,42,42,42,42,42,42,42,32,69,82,82,79,82,32,0,0,37,100,32,0,42,42,42,42,42,42,42,92,
    110,0,0,0,249,10,0,0,66,2,0,0,139,3,0,0,6,5,0,0,219,5,0,0,91,9,0,0,166,10,0,0,
    80,0,0,0,157,0,0,0,93,0,0,0,49,2,0,0,72,3,0,0,221,4,0,0,234,4,0,0,179,5,0,0,
    13,7,0,0,206,6,0,0,69,8,0,0,33,8,0,0,64,10,0,0,4,0,0,0,20,0,0,0);

  begin with Image do begin
    Name := 'PCX'; Path := Name+'.pas';
    Pool := 73; Procs := 20; Code := Procs;
    Multi := 1; Extra := 20;
    Globals := 12; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 37;
    Imports[2].Target := 56;
    Imports[3].Target := 68;
    Imports[4].Target := 66;
    Imports[5].Target := 36;
  end end;

procedure Run78(var PC: Integer; const D: TDirectContext);
  procedure Routine7;
  label B80, B89, B91;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      80: goto B80;
      89: goto B89;
      91: goto B91;
    else D.Trap('invalid continuation') end;
  B80:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(91); goto B91 end else begin D.Step(89); goto B89 end;
  B89:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B91:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B93, B107, B116, B132, B143, B153;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      93: goto B93;
      107: goto B107;
      116: goto B116;
      132: goto B132;
      143: goto B143;
      153: goto B153;
    else D.Trap('invalid continuation') end;
  B93:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+65;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 107;
    D.Invoke(D.Target(6),5);
    Exit;
  B107:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(143); goto B143 end else begin D.Step(116); goto B116 end;
  B116:
    v1 := D.Pool()+69;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 132;
    D.Invoke(D.Target(6),5);
    Exit;
  B132:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(116); goto B116 end else begin D.Step(143); goto B143 end;
  B143:
    v1 := D.Pool()+70;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 153;
    D.Invoke(D.Target(6),5);
    Exit;
  B153:
    D.Words[D.Global(3)] := 139;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B157, B170, B176, B182, B189, B192, B196, B202, B209, B212, B218, B224, B230, B236, B247, B250, B256, B262, B264, B271, B274, B280, B286, B288, B295, B298, B304, B310, B312, B319, B322, B328, B334, B336, B343, B346, B353, B360, B363, B370, B377, B380, B386, B392, B394, B401, B404, B410, B416, B418, B425, B428, B435, B440, B442, B449, B452, B459, B466, B468, B475, B478, B485, B492, B494, B501, B504, B511, B518, B520, B527, B530, B537, B544, B546, B553, B556;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      157: goto B157;
      170: goto B170;
      176: goto B176;
      182: goto B182;
      189: goto B189;
      192: goto B192;
      196: goto B196;
      202: goto B202;
      209: goto B209;
      212: goto B212;
      218: goto B218;
      224: goto B224;
      230: goto B230;
      236: goto B236;
      247: goto B247;
      250: goto B250;
      256: goto B256;
      262: goto B262;
      264: goto B264;
      271: goto B271;
      274: goto B274;
      280: goto B280;
      286: goto B286;
      288: goto B288;
      295: goto B295;
      298: goto B298;
      304: goto B304;
      310: goto B310;
      312: goto B312;
      319: goto B319;
      322: goto B322;
      328: goto B328;
      334: goto B334;
      336: goto B336;
      343: goto B343;
      346: goto B346;
      353: goto B353;
      360: goto B360;
      363: goto B363;
      370: goto B370;
      377: goto B377;
      380: goto B380;
      386: goto B386;
      392: goto B392;
      394: goto B394;
      401: goto B401;
      404: goto B404;
      410: goto B410;
      416: goto B416;
      418: goto B418;
      425: goto B425;
      428: goto B428;
      435: goto B435;
      440: goto B440;
      442: goto B442;
      449: goto B449;
      452: goto B452;
      459: goto B459;
      466: goto B466;
      468: goto B468;
      475: goto B475;
      478: goto B478;
      485: goto B485;
      492: goto B492;
      494: goto B494;
      501: goto B501;
      504: goto B504;
      511: goto B511;
      518: goto B518;
      520: goto B520;
      527: goto B527;
      530: goto B530;
      537: goto B537;
      544: goto B544;
      546: goto B546;
      553: goto B553;
      556: goto B556;
    else D.Trap('invalid continuation') end;
  B157:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2);
    if v4=0 then begin D.Step(192); goto B192 end else begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(192); goto B192 end else begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(192); goto B192 end else begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 189;
    D.Enter(9,D.Frame^);
    Exit;
  B189:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(212); goto B212 end else begin D.Step(196); goto B196 end;
  B196:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(212); goto B212 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 209;
    D.Enter(9,D.Frame^);
    Exit;
  B209:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(250); goto B250 end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(250); goto B250 end else begin D.Step(224); goto B224 end;
  B224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(250); goto B250 end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(250); goto B250 end else begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 247;
    D.Enter(9,D.Frame^);
    Exit;
  B247:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(262); goto B262 end end else begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(262); goto B262 end;
  B262:
    v1 := D.Argument();
    if v1=0 then begin D.Step(274); goto B274 end else begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 271;
    D.Enter(9,D.Frame^);
    Exit;
  B271:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(286); goto B286 end end else begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(286); goto B286 end;
  B286:
    v1 := D.Argument();
    if v1=0 then begin D.Step(298); goto B298 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 295;
    D.Enter(9,D.Frame^);
    Exit;
  B295:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(310); goto B310 end end else begin D.Step(304); goto B304 end;
  B304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Argument();
    if v1=0 then begin D.Step(322); goto B322 end else begin D.Step(312); goto B312 end;
  B312:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 5;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 319;
    D.Enter(9,D.Frame^);
    Exit;
  B319:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(334); goto B334 end end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Argument();
    if v1=0 then begin D.Step(346); goto B346 end else begin D.Step(336); goto B336 end;
  B336:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 343;
    D.Enter(9,D.Frame^);
    Exit;
  B343:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(363); goto B363 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 360;
    D.Enter(9,D.Frame^);
    Exit;
  B360:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B363:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(380); goto B380 end else begin D.Step(370); goto B370 end;
  B370:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 377;
    D.Enter(9,D.Frame^);
    Exit;
  B377:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(392); goto B392 end end else begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(392); goto B392 end;
  B392:
    v1 := D.Argument();
    if v1=0 then begin D.Step(404); goto B404 end else begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 9;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 401;
    D.Enter(9,D.Frame^);
    Exit;
  B401:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(416); goto B416 end end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Argument();
    if v1=0 then begin D.Step(428); goto B428 end else begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 10;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 425;
    D.Enter(9,D.Frame^);
    Exit;
  B425:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B428:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2 > 8);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(440); goto B440 end end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2 < 1);
    D.ResultWord(v3);
    begin D.Step(440); goto B440 end;
  B440:
    v1 := D.Argument();
    if v1=0 then begin D.Step(452); goto B452 end else begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 11;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 449;
    D.Enter(9,D.Frame^);
    Exit;
  B449:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B452:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := Ord(v2 < 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(466); goto B466 end end else begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Argument();
    if v1=0 then begin D.Step(478); goto B478 end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 12;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 475;
    D.Enter(9,D.Frame^);
    Exit;
  B475:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(492); goto B492 end end else begin D.Step(485); goto B485 end;
  B485:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Argument();
    if v1=0 then begin D.Step(504); goto B504 end else begin D.Step(494); goto B494 end;
  B494:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 13;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 501;
    D.Enter(9,D.Frame^);
    Exit;
  B501:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B504:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+25)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(518); goto B518 end end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+25)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(518); goto B518 end;
  B518:
    v1 := D.Argument();
    if v1=0 then begin D.Step(530); goto B530 end else begin D.Step(520); goto B520 end;
  B520:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 14;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 527;
    D.Enter(9,D.Frame^);
    Exit;
  B527:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+26)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(544); goto B544 end end else begin D.Step(537); goto B537 end;
  B537:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+26)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Argument();
    if v1=0 then begin D.Step(556); goto B556 end else begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 15;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 553;
    D.Enter(9,D.Frame^);
    Exit;
  B553:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B556:
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B561;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      561: goto B561;
    else D.Trap('invalid continuation') end;
  B561:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Bytes[D.ByteIndex(v7,v9)];
    v11 := LongInt(Cardinal(v10) shl (8 and 31));
    v12 := LongInt(Int64(v6) + (v11));
    D.ResultWord(v12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B578, B597, B603, B612, B636, B645, B654, B663, B672, B681, B688, B714, B736, B747, B758, B769, B777, B803, B810, B818, B820;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      578: goto B578;
      597: goto B597;
      603: goto B603;
      612: goto B612;
      636: goto B636;
      645: goto B645;
      654: goto B654;
      663: goto B663;
      672: goto B672;
      681: goto B681;
      688: goto B688;
      714: goto B714;
      736: goto B736;
      747: goto B747;
      758: goto B758;
      769: goto B769;
      777: goto B777;
      803: goto B803;
      810: goto B810;
      818: goto B818;
      820: goto B820;
    else D.Trap('invalid continuation') end;
  B578:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(128);
    PC := 597;
    D.Invoke(D.Target(1),34);
    Exit;
  B597:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(612); goto B612 end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v2,1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Bytes[D.ByteIndex(v5,2)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Bytes[D.ByteIndex(v8,3)];
    D.Words[D.Check(Int64(v7)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v11);
    D.ResultWord(127);
    D.ResultWord(4);
    PC := 636;
    D.Enter(10,D.Frame^);
    Exit;
  B636:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(127);
    D.ResultWord(6);
    PC := 645;
    D.Enter(10,D.Frame^);
    Exit;
  B645:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(127);
    D.ResultWord(8);
    PC := 654;
    D.Enter(10,D.Frame^);
    Exit;
  B654:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(127);
    D.ResultWord(10);
    PC := 663;
    D.Enter(10,D.Frame^);
    Exit;
  B663:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(127);
    D.ResultWord(12);
    PC := 672;
    D.Enter(10,D.Frame^);
    Exit;
  B672:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(127);
    D.ResultWord(14);
    PC := 681;
    D.Enter(10,D.Frame^);
    Exit;
  B681:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 47;
    begin D.Step(688); goto B688 end;
  B688:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>47) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(16) + (v5));
    if (v6<0) or (v6>127) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(688); goto B688 end else begin D.Step(714); goto B714 end;
  B714:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v2,64)];
    D.Words[D.Check(Int64(v1)+21)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Bytes[D.ByteIndex(v5,65)];
    D.Words[D.Check(Int64(v4)+22)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(127);
    D.ResultWord(66);
    PC := 736;
    D.Enter(10,D.Frame^);
    Exit;
  B736:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+23)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(127);
    D.ResultWord(68);
    PC := 747;
    D.Enter(10,D.Frame^);
    Exit;
  B747:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+24)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(127);
    D.ResultWord(70);
    PC := 758;
    D.Enter(10,D.Frame^);
    Exit;
  B758:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+25)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(127);
    D.ResultWord(72);
    PC := 769;
    D.Enter(10,D.Frame^);
    Exit;
  B769:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+26)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 53;
    begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+27);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>53) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(74) + (v5));
    if (v6<0) or (v6>127) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(777); goto B777 end else begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 10);
    if v3=0 then begin D.Step(818); goto B818 end else begin D.Step(810); goto B810 end;
  B810:
    D.Words[D.Global(3)] := 139;
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 820;
    D.Enter(8,D.Frame^);
    Exit;
  B820:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    v11 := LongInt(Int64(v4) * (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+22)];
    v14 := LongInt(Int64(v11) * (v13));
    D.ResultWord(v14);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B840, B848, B865, B872, B875, B879, B886, B891;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      840: goto B840;
      848: goto B848;
      865: goto B865;
      872: goto B872;
      875: goto B875;
      879: goto B879;
      886: goto B886;
      891: goto B891;
    else D.Trap('invalid continuation') end;
  B840:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 > 8191);
    if v3=0 then begin D.Step(891); goto B891 end else begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(2047);
    D.SaveValues();
    D.ResultWord(8192);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.ResultWord(v6);
    PC := 865;
    D.Invoke(D.Target(1),18);
    Exit;
  B865:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 872;
    D.Invoke(D.Target(1),17);
    Exit;
  B872:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    PC := 875;
    D.Enter(7,D.Frame^);
    Exit;
  B875:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 879;
    D.Invoke(D.Target(1),34);
    Exit;
  B879:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 886;
    D.Invoke(D.Target(1),17);
    Exit;
  B886:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+9)] := 0;
    begin D.Step(891); goto B891 end;
  B891:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>8191) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v4,v7)];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B907, B929, B934, B936, B940, B950, B957, B964, B1002, B1017, B1026, B1050, B1073, B1076, B1081, B1082, B1093, B1101, B1105, B1108, B1114, B1121, B1132, B1136, B1146, B1171, B1191, B1195, B1204, B1220, B1232, B1240;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      907: goto B907;
      929: goto B929;
      934: goto B934;
      936: goto B936;
      940: goto B940;
      950: goto B950;
      957: goto B957;
      964: goto B964;
      1002: goto B1002;
      1017: goto B1017;
      1026: goto B1026;
      1050: goto B1050;
      1073: goto B1073;
      1076: goto B1076;
      1081: goto B1081;
      1082: goto B1082;
      1093: goto B1093;
      1101: goto B1101;
      1105: goto B1105;
      1108: goto B1108;
      1114: goto B1114;
      1121: goto B1121;
      1132: goto B1132;
      1136: goto B1136;
      1146: goto B1146;
      1171: goto B1171;
      1191: goto B1191;
      1195: goto B1195;
      1204: goto B1204;
      1220: goto B1220;
      1232: goto B1232;
      1240: goto B1240;
    else D.Trap('invalid continuation') end;
  B907:
    D.Reserve(23);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2048);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v5;
    D.Words[D.Global(2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 >= 2147483520);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(934); goto B934 end end else begin D.Step(929); goto B929 end;
  B929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 4096);
    D.ResultWord(v2);
    begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Argument();
    if v1=0 then begin D.Step(940); goto B940 end else begin D.Step(936); goto B936 end;
  B936:
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B940:
    D.Words[D.Check(D.Frame^+9)] := 8192;
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 950;
    D.Invoke(D.Target(1),17);
    Exit;
  B950:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(1),8);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(964); goto B964 end else begin D.Step(957); goto B957 end;
  B957:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+23)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+23)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+23)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+13)] := v12;
    v13 := D.Words[D.Check(D.Frame^+23)];
    v14 := D.Words[D.Check(Int64(v13)+23)];
    v15 := LongInt(Int64(v14) + (3));
    v16 := SarLongInt(v15,2 and 31);
    D.Words[D.Check(D.Frame^+14)] := v16;
    v17 := D.Words[D.Check(D.Frame^+23)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := Ord(v18 <> 1);
    if v19=0 then begin D.Step(1026); goto B1026 end else begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := D.Words[D.Check(D.Frame^+23)];
    v8 := D.Words[D.Check(Int64(v7)+22)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v9);
    PC := 1017;
    D.Invoke(D.Target(1),30);
    Exit;
  B1017:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  B1026:
    D.Words[D.Check(D.Frame^+18)] := 0;
    D.Words[D.Check(D.Frame^+22)] := 0;
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+17)] := 0;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+24)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1232); goto B1232 end else begin D.Step(1050); goto B1050 end;
  B1050:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+10)] := v5;
    D.Words[D.Check(D.Frame^+19)] := 0;
    v6 := D.Words[D.Check(D.Frame^+23)];
    v7 := D.Words[D.Check(Int64(v6)+22)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+25)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(1220); goto B1220 end else begin D.Step(1073); goto B1073 end;
  B1073:
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(1076); goto B1076 end;
  B1076:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1132); goto B1132 end else begin D.Step(1081); goto B1081 end;
  B1081:
    PC := 1082;
    D.Enter(11,D.Frame^);
    Exit;
  B1082:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := v1 and (192);
    v3 := Ord(v2 = 192);
    if v3=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := v1 and (63);
    D.Words[D.Check(D.Frame^+18)] := v2;
    PC := 1101;
    D.Enter(11,D.Frame^);
    Exit;
  B1101:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+22)] := v1;
    begin D.Step(1108); goto B1108 end;
  B1105:
    D.Words[D.Check(D.Frame^+18)] := 1;
    begin D.Step(1108); goto B1108 end;
  B1108:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1114); goto B1114 end;
  B1114:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1121:
    v1 := D.Pool()+1;
    v2 := D.Words[D.Check(D.Frame^+22)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+22)] := v3;
    begin D.Step(1132); goto B1132 end;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(1195); goto B1195 end else begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+23)];
    v5 := D.Words[D.Check(Int64(v4)+23)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1146;
    D.Enter(7,D.Frame^);
    Exit;
  B1146:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Check(D.Frame^+18);
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v3) - (v4));
    Dec(D.Words[D.Check(v2)],v5);
    v6 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+21)] := v6;
    v7 := D.Words[D.Check(D.Frame^+20)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+26)] := v8;
    v9 := Ord(v6 <= v8);
    if v9=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+22)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+21)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+21)] := v6;
    v7 := D.Words[D.Check(D.Frame^+26)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1171); goto B1171 end else begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+23)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1076); goto B1076 end else begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+19)] := v5;
    v6 := D.Words[D.Check(D.Frame^+25)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1220); goto B1220 end;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1050); goto B1050 end else begin D.Step(1232); goto B1232 end;
  B1232:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 1240;
    D.Invoke(D.Target(1),16);
    Exit;
  B1240:
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1245;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1245: goto B1245;
    else D.Trap('invalid continuation') end;
  B1245:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>127) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1258;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1258: goto B1258;
    else D.Trap('invalid continuation') end;
  B1258:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>127) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 and (255);
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (1));
    if (v11<0) or (v11>127) then D.Trap('range');
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := SarLongInt(v12,8 and 31);
    D.Bytes[D.ByteIndex(v9,v11)] := Byte(v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1286, B1296, B1300, B1304, B1309, B1313, B1317, B1321, B1325, B1329, B1333, B1337, B1341, B1345, B1350, B1375, B1381, B1387, B1393, B1399, B1405, B1411, B1416, B1441, B1450;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1286: goto B1286;
      1296: goto B1296;
      1300: goto B1300;
      1304: goto B1304;
      1309: goto B1309;
      1313: goto B1313;
      1317: goto B1317;
      1321: goto B1321;
      1325: goto B1325;
      1329: goto B1329;
      1333: goto B1333;
      1337: goto B1337;
      1341: goto B1341;
      1345: goto B1345;
      1350: goto B1350;
      1375: goto B1375;
      1381: goto B1381;
      1387: goto B1387;
      1393: goto B1393;
      1399: goto B1399;
      1405: goto B1405;
      1411: goto B1411;
      1416: goto B1416;
      1441: goto B1441;
      1450: goto B1450;
    else D.Trap('invalid continuation') end;
  B1286:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 1296;
    D.Enter(8,D.Frame^);
    Exit;
  B1296:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1304); goto B1304 end else begin D.Step(1300); goto B1300 end;
  B1300:
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B1304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(10);
    D.ResultWord(0);
    PC := 1309;
    D.Enter(12,D.Frame^);
    Exit;
  B1309:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1313;
    D.Enter(12,D.Frame^);
    Exit;
  B1313:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1317;
    D.Enter(12,D.Frame^);
    Exit;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1321;
    D.Enter(12,D.Frame^);
    Exit;
  B1321:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1325;
    D.Enter(13,D.Frame^);
    Exit;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 1329;
    D.Enter(13,D.Frame^);
    Exit;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 1333;
    D.Enter(13,D.Frame^);
    Exit;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 1337;
    D.Enter(13,D.Frame^);
    Exit;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 1341;
    D.Enter(13,D.Frame^);
    Exit;
  B1341:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 1345;
    D.Enter(13,D.Frame^);
    Exit;
  B1345:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 47;
    begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(Int64(v2)+16);
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (9));
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>47) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 1381;
    D.Enter(12,D.Frame^);
    Exit;
  B1381:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    D.ResultWord(v2);
    D.ResultWord(65);
    PC := 1387;
    D.Enter(12,D.Frame^);
    Exit;
  B1387:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    D.ResultWord(v2);
    D.ResultWord(66);
    PC := 1393;
    D.Enter(13,D.Frame^);
    Exit;
  B1393:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    D.ResultWord(v2);
    D.ResultWord(68);
    PC := 1399;
    D.Enter(13,D.Frame^);
    Exit;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+25)];
    D.ResultWord(v2);
    D.ResultWord(70);
    PC := 1405;
    D.Enter(13,D.Frame^);
    Exit;
  B1405:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+26)];
    D.ResultWord(v2);
    D.ResultWord(72);
    PC := 1411;
    D.Enter(13,D.Frame^);
    Exit;
  B1411:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 53;
    begin D.Step(1416); goto B1416 end;
  B1416:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(Int64(v2)+74);
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(Int64(v4)+27);
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>53) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(1416); goto B1416 end else begin D.Step(1441); goto B1441 end;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(128);
    PC := 1450;
    D.Invoke(D.Target(1),35);
    Exit;
  B1450:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1459, B1468, B1481, B1484;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1459: goto B1459;
      1468: goto B1468;
      1481: goto B1481;
      1484: goto B1484;
    else D.Trap('invalid continuation') end;
  B1459:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 > 8191);
    if v4=0 then begin D.Step(1484); goto B1484 end else begin D.Step(1468); goto B1468 end;
  B1468:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(2047);
    D.ResultWord(8192);
    PC := 1481;
    D.Invoke(D.Target(1),35);
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(1484); goto B1484 end;
  B1484:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if (v4<0) or (v4>8191) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (8));
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1499, B1516, B1520, B1521, B1566, B1588, B1590, B1609, B1618, B1621, B1624, B1628, B1631, B1636, B1646, B1649, B1651, B1656, B1659, B1665, B1671, B1678, B1686, B1703, B1713, B1716, B1721, B1724, B1733;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1499: goto B1499;
      1516: goto B1516;
      1520: goto B1520;
      1521: goto B1521;
      1566: goto B1566;
      1588: goto B1588;
      1590: goto B1590;
      1609: goto B1609;
      1618: goto B1618;
      1621: goto B1621;
      1624: goto B1624;
      1628: goto B1628;
      1631: goto B1631;
      1636: goto B1636;
      1646: goto B1646;
      1649: goto B1649;
      1651: goto B1651;
      1656: goto B1656;
      1659: goto B1659;
      1665: goto B1665;
      1671: goto B1671;
      1678: goto B1678;
      1686: goto B1686;
      1703: goto B1703;
      1713: goto B1713;
      1716: goto B1716;
      1721: goto B1721;
      1724: goto B1724;
      1733: goto B1733;
    else D.Trap('invalid continuation') end;
  B1499:
    D.Reserve(21);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2048);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 1516;
    D.Enter(8,D.Frame^);
    Exit;
  B1516:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1521); goto B1521 end else begin D.Step(1520); goto B1520 end;
  B1520:
    D.ReturnFrame();
    Exit;
  B1521:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(Int64(v7)+23)];
    v9 := LongInt(Int64(v8) + (3));
    v10 := SarLongInt(v9,2 and 31);
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := LongInt(Int64(v10) * (v11));
    D.Words[D.Check(D.Frame^+21)] := v12;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+19)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Check(D.Frame^+23)] := v14;
    v15 := Ord(v14 >= 0);
    if v15=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1566); goto B1566 end;
  B1566:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+16)] := 0;
    v6 := D.Words[D.Check(D.Frame^+22)];
    v7 := D.Words[D.Check(Int64(v6)+22)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+24)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(1703); goto B1703 end else begin D.Step(1588); goto B1588 end;
  B1588:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(1590); goto B1590 end;
  B1590:
    v1 := D.Pool()+1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Bytes[D.ByteIndex(v1,v4)];
    D.Words[D.Check(D.Frame^+20)] := v5;
    v6 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+20)];
    v8 := D.Words[D.Check(D.Frame^+19)];
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1609); goto B1609 end;
  B1609:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v2 = 63);
    if v3=0 then begin D.Step(1665); goto B1665 end else begin D.Step(1618); goto B1618 end;
  B1618:
    D.ResultWord(255);
    PC := 1621;
    D.Enter(14,D.Frame^);
    Exit;
  B1621:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1624;
    D.Enter(14,D.Frame^);
    Exit;
  B1624:
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(1665); goto B1665 end;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(1659); goto B1659 end else begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1651); goto B1651 end else begin D.Step(1636); goto B1636 end;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := v1 and (192);
    v3 := Ord(v2 <> 192);
    if v3=0 then begin D.Step(1651); goto B1651 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1649;
    D.Enter(14,D.Frame^);
    Exit;
  B1649:
    begin D.Step(1659); goto B1659 end;
  B1651:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 1656;
    D.Enter(14,D.Frame^);
    Exit;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1659;
    D.Enter(14,D.Frame^);
    Exit;
  B1659:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    D.Words[D.Check(D.Frame^+15)] := 1;
    begin D.Step(1665); goto B1665 end;
  B1665:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1678); goto B1678 end else begin D.Step(1671); goto B1671 end;
  B1671:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(1590); goto B1590 end else begin D.Step(1686); goto B1686 end;
  B1686:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+16)] := v5;
    v6 := D.Words[D.Check(D.Frame^+24)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1588); goto B1588 end else begin D.Step(1703); goto B1703 end;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1566); goto B1566 end else begin D.Step(1713); goto B1713 end;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(1724); goto B1724 end else begin D.Step(1716); goto B1716 end;
  B1716:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 1721;
    D.Enter(14,D.Frame^);
    Exit;
  B1721:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1724;
    D.Enter(14,D.Frame^);
    Exit;
  B1724:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2047);
    D.ResultWord(v3);
    PC := 1733;
    D.Invoke(D.Target(1),35);
    Exit;
  B1733:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1742, B1750, B1757, B1776, B1783, B1786, B1790, B1793;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1742: goto B1742;
      1750: goto B1750;
      1757: goto B1757;
      1776: goto B1776;
      1783: goto B1783;
      1786: goto B1786;
      1790: goto B1790;
      1793: goto B1793;
    else D.Trap('invalid continuation') end;
  B1742:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 > 8191);
    if v3=0 then begin D.Step(1793); goto B1793 end else begin D.Step(1750); goto B1750 end;
  B1750:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 1757;
    D.Invoke(D.Target(1),17);
    Exit;
  B1757:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(2047);
    D.SaveValues();
    D.ResultWord(8192);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.ResultWord(v9);
    PC := 1776;
    D.Invoke(D.Target(1),18);
    Exit;
  B1776:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 1783;
    D.Invoke(D.Target(1),17);
    Exit;
  B1783:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    PC := 1786;
    D.Enter(7,D.Frame^);
    Exit;
  B1786:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1790;
    D.Invoke(D.Target(1),34);
    Exit;
  B1790:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    begin D.Step(1793); goto B1793 end;
  B1793:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Bytes[D.ByteIndex(v4,v7)];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1805, B1837, B1843, B1853, B1870, B1876, B1884, B1896, B1897, B1923, B1934, B1944, B1955, B1960, B1962, B1973, B1982, B1986, B1989, B1995, B2002, B2010, B2014, B2030, B2036, B2038, B2046, B2058, B2068, B2076;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1805: goto B1805;
      1837: goto B1837;
      1843: goto B1843;
      1853: goto B1853;
      1870: goto B1870;
      1876: goto B1876;
      1884: goto B1884;
      1896: goto B1896;
      1897: goto B1897;
      1923: goto B1923;
      1934: goto B1934;
      1944: goto B1944;
      1955: goto B1955;
      1960: goto B1960;
      1962: goto B1962;
      1973: goto B1973;
      1982: goto B1982;
      1986: goto B1986;
      1989: goto B1989;
      1995: goto B1995;
      2002: goto B2002;
      2010: goto B2010;
      2014: goto B2014;
      2030: goto B2030;
      2036: goto B2036;
      2038: goto B2038;
      2046: goto B2046;
      2058: goto B2058;
      2068: goto B2068;
      2076: goto B2076;
    else D.Trap('invalid continuation') end;
  B1805:
    D.Reserve(20);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2048);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v5;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 8192;
    D.Words[D.Global(2)] := 1;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+21)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v7 <> 1);
    if v8=0 then begin D.Step(1897); goto B1897 end else begin D.Step(1837); goto B1837 end;
  B1837:
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+22)] := 7;
    begin D.Step(1843); goto B1843 end;
  B1843:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1884); goto B1884 end else begin D.Step(1853); goto B1853 end;
  B1853:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) * (v9));
    v11 := LongInt(Cardinal(v10) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v11);
    PC := 1870;
    D.Invoke(D.Target(1),30);
    Exit;
  B1870:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1884); goto B1884 end else begin D.Step(1876); goto B1876 end;
  B1876:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v2;
    begin D.Step(1884); goto B1884 end;
  B1884:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1843); goto B1843 end else begin D.Step(1896); goto B1896 end;
  B1896:
    D.ReturnFrame();
    Exit;
  B1897:
    D.Words[D.Check(D.Frame^+16)] := 0;
    D.Words[D.Check(D.Frame^+20)] := 0;
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+15)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+22)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(2068); goto B2068 end else begin D.Step(1923); goto B1923 end;
  B1923:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v1) * (v3));
    D.Words[D.Check(D.Frame^+12)] := v4;
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+23)] := 7;
    begin D.Step(1934); goto B1934 end;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2046); goto B2046 end else begin D.Step(1944); goto B1944 end;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(1955); goto B1955 end;
  B1955:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2010); goto B2010 end else begin D.Step(1960); goto B1960 end;
  B1960:
    PC := 1962;
    D.Enter(16,D.Frame^);
    Exit;
  B1962:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := v1 and (192);
    v3 := Ord(v2 = 192);
    if v3=0 then begin D.Step(1986); goto B1986 end else begin D.Step(1973); goto B1973 end;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and (63);
    D.Words[D.Check(D.Frame^+16)] := v2;
    PC := 1982;
    D.Enter(16,D.Frame^);
    Exit;
  B1982:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    begin D.Step(1989); goto B1989 end;
  B1986:
    D.Words[D.Check(D.Frame^+16)] := 1;
    begin D.Step(1989); goto B1989 end;
  B1989:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2002); goto B2002 end else begin D.Step(1995); goto B1995 end;
  B1995:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B2002:
    v1 := D.Pool()+1;
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+20)] := v3;
    begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(2038); goto B2038 end else begin D.Step(2014); goto B2014 end;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Check(D.Frame^+16);
    Dec(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(2036); goto B2036 end end else begin D.Step(2030); goto B2030 end;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    v4 := Ord(v1 = v3);
    D.ResultWord(v4);
    begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2014); goto B2014 end else begin D.Step(2038); goto B2038 end;
  B2038:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1955); goto B1955 end else begin D.Step(2046); goto B2046 end;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1934); goto B1934 end else begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1923); goto B1923 end else begin D.Step(2068); goto B2068 end;
  B2068:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 2076;
    D.Invoke(D.Target(1),16);
    Exit;
  B2076:
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2081, B2090, B2103, B2106;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2081: goto B2081;
      2090: goto B2090;
      2103: goto B2103;
      2106: goto B2106;
    else D.Trap('invalid continuation') end;
  B2081:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 > 8191);
    if v4=0 then begin D.Step(2106); goto B2106 end else begin D.Step(2090); goto B2090 end;
  B2090:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(2047);
    D.ResultWord(8192);
    PC := 2103;
    D.Invoke(D.Target(1),35);
    Exit;
  B2103:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(2106); goto B2106 end;
  B2106:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (8));
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2117, B2134, B2138, B2139, B2176, B2186, B2195, B2206, B2225, B2234, B2238, B2242, B2246, B2249, B2254, B2264, B2268, B2270, B2276, B2280, B2286, B2292, B2299, B2305, B2308, B2313, B2323, B2327, B2329, B2335, B2339, B2344, B2354, B2364, B2367, B2373, B2377, B2386;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2117: goto B2117;
      2134: goto B2134;
      2138: goto B2138;
      2139: goto B2139;
      2176: goto B2176;
      2186: goto B2186;
      2195: goto B2195;
      2206: goto B2206;
      2225: goto B2225;
      2234: goto B2234;
      2238: goto B2238;
      2242: goto B2242;
      2246: goto B2246;
      2249: goto B2249;
      2254: goto B2254;
      2264: goto B2264;
      2268: goto B2268;
      2270: goto B2270;
      2276: goto B2276;
      2280: goto B2280;
      2286: goto B2286;
      2292: goto B2292;
      2299: goto B2299;
      2305: goto B2305;
      2308: goto B2308;
      2313: goto B2313;
      2323: goto B2323;
      2327: goto B2327;
      2329: goto B2329;
      2335: goto B2335;
      2339: goto B2339;
      2344: goto B2344;
      2354: goto B2354;
      2364: goto B2364;
      2367: goto B2367;
      2373: goto B2373;
      2377: goto B2377;
      2386: goto B2386;
    else D.Trap('invalid continuation') end;
  B2117:
    D.Reserve(22);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2048);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 2134;
    D.Enter(8,D.Frame^);
    Exit;
  B2134:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2139); goto B2139 end else begin D.Step(2138); goto B2138 end;
  B2138:
    D.ReturnFrame();
    Exit;
  B2139:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+23)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,3 and 31);
    D.Words[D.Check(D.Frame^+21)] := v3;
    v4 := D.Words[D.Check(D.Frame^+23)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := SarLongInt(v5,3 and 31);
    D.Words[D.Check(D.Frame^+22)] := v6;
    v7 := D.Words[D.Check(D.Frame^+23)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+23)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(D.Frame^+24)] := v10;
    v11 := Ord(v8 <= v10);
    if v11=0 then begin D.Step(2364); goto B2364 end else begin D.Step(2176); goto B2176 end;
  B2176:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v1) * (v3));
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+25)] := 7;
    begin D.Step(2186); goto B2186 end;
  B2186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2344); goto B2344 end else begin D.Step(2195); goto B2195 end;
  B2195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(D.Frame^+12)] := v7;
    begin D.Step(2206); goto B2206 end;
  B2206:
    v1 := D.Pool()+1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Bytes[D.ByteIndex(v1,v4)];
    D.Words[D.Check(D.Frame^+19)] := v5;
    v6 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(2246); goto B2246 end else begin D.Step(2225); goto B2225 end;
  B2225:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v2 = 63);
    if v3=0 then begin D.Step(2286); goto B2286 end else begin D.Step(2234); goto B2234 end;
  B2234:
    D.ResultWord(255);
    PC := 2238;
    D.Enter(18,D.Frame^);
    Exit;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2242;
    D.Enter(18,D.Frame^);
    Exit;
  B2242:
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(2286); goto B2286 end;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(2280); goto B2280 end else begin D.Step(2249); goto B2249 end;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2270); goto B2270 end else begin D.Step(2254); goto B2254 end;
  B2254:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := v1 and (192);
    v3 := Ord(v2 <> 192);
    if v3=0 then begin D.Step(2270); goto B2270 end else begin D.Step(2264); goto B2264 end;
  B2264:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2268;
    D.Enter(18,D.Frame^);
    Exit;
  B2268:
    begin D.Step(2280); goto B2280 end;
  B2270:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 2276;
    D.Enter(18,D.Frame^);
    Exit;
  B2276:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2280;
    D.Enter(18,D.Frame^);
    Exit;
  B2280:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    D.Words[D.Check(D.Frame^+14)] := 1;
    begin D.Step(2286); goto B2286 end;
  B2286:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2299); goto B2299 end else begin D.Step(2292); goto B2292 end;
  B2292:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B2299:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2206); goto B2206 end else begin D.Step(2305); goto B2305 end;
  B2305:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(2339); goto B2339 end else begin D.Step(2308); goto B2308 end;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2313); goto B2313 end;
  B2313:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := v1 and (192);
    v3 := Ord(v2 <> 192);
    if v3=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2323); goto B2323 end;
  B2323:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2327;
    D.Enter(18,D.Frame^);
    Exit;
  B2327:
    begin D.Step(2339); goto B2339 end;
  B2329:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 2335;
    D.Enter(18,D.Frame^);
    Exit;
  B2335:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2339;
    D.Enter(18,D.Frame^);
    Exit;
  B2339:
    D.Words[D.Check(D.Frame^+18)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(2344); goto B2344 end;
  B2344:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2186); goto B2186 end else begin D.Step(2354); goto B2354 end;
  B2354:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2176); goto B2176 end else begin D.Step(2364); goto B2364 end;
  B2364:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(2377); goto B2377 end else begin D.Step(2367); goto B2367 end;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(192) + (v1));
    D.ResultWord(v2);
    PC := 2373;
    D.Enter(18,D.Frame^);
    Exit;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2377;
    D.Enter(18,D.Frame^);
    Exit;
  B2377:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2047);
    D.ResultWord(v3);
    PC := 2386;
    D.Invoke(D.Target(1),35);
    Exit;
  B2386:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2395, B2460, B2469, B2473, B2482, B2507, B2514, B2521, B2524, B2528, B2534, B2536, B2541, B2545, B2551, B2552, B2568, B2574, B2580, B2586, B2590, B2596, B2598, B2605, B2611, B2623;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      2395: goto B2395;
      2460: goto B2460;
      2469: goto B2469;
      2473: goto B2473;
      2482: goto B2482;
      2507: goto B2507;
      2514: goto B2514;
      2521: goto B2521;
      2524: goto B2524;
      2528: goto B2528;
      2534: goto B2534;
      2536: goto B2536;
      2541: goto B2541;
      2545: goto B2545;
      2551: goto B2551;
      2552: goto B2552;
      2568: goto B2568;
      2574: goto B2574;
      2580: goto B2580;
      2586: goto B2586;
      2590: goto B2590;
      2596: goto B2596;
      2598: goto B2598;
      2605: goto B2605;
      2611: goto B2611;
      2623: goto B2623;
    else D.Trap('invalid continuation') end;
  B2395:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := 40+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+4)] := v6;
    D.CopyWords(v6,v4,v5);
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    D.Words[D.Check(Int64(v7)+0)] := 5;
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v8)+1)] := 1;
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v9)+2)] := 1;
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v10)+3)] := 0;
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v11)+4)] := 0;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v14) - (1));
    D.Words[D.Check(Int64(v12)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v18) - (1));
    D.Words[D.Check(Int64(v16)+6)] := v19;
    v20 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v20)+7)] := 480;
    v21 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v21)+8)] := 360;
    v22 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v22)+21)] := 0;
    v23 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v23)+22)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 7;
    begin D.Step(2460); goto B2460 end;
  B2460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2473); goto B2473 end else begin D.Step(2469); goto B2469 end;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+22);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(2473); goto B2473 end;
  B2473:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2460); goto B2460 end else begin D.Step(2482); goto B2482 end;
  B2482:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := SarLongInt(v4,3 and 31);
    D.Words[D.Check(Int64(v1)+23)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+24)] := 0;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+25)] := 0;
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v8)+26)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    PC := 2507;
    D.Invoke(D.Target(1),17);
    Exit;
  B2507:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(1),8);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2521); goto B2521 end else begin D.Step(2514); goto B2514 end;
  B2514:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B2521:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2524;
    D.Enter(3,D.Frame^);
    Exit;
  B2524:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2536); goto B2536 end else begin D.Step(2528); goto B2528 end;
  B2528:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2534;
    D.Invoke(D.Target(1),16);
    Exit;
  B2534:
    begin D.Step(2552); goto B2552 end;
  B2536:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2541;
    D.Enter(17,D.Frame^);
    Exit;
  B2541:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2552); goto B2552 end else begin D.Step(2545); goto B2545 end;
  B2545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2551;
    D.Invoke(D.Target(1),16);
    Exit;
  B2551:
    D.ReturnFrame();
    Exit;
  B2552:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+22)];
    v9 := LongInt(Int64(v6) * (v8));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v10);
    PC := 2568;
    D.Invoke(D.Target(1),17);
    Exit;
  B2568:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2623); goto B2623 end else begin D.Step(2574); goto B2574 end;
  B2574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2580;
    D.Invoke(D.Target(1),16);
    Exit;
  B2580:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2586;
    D.Enter(3,D.Frame^);
    Exit;
  B2586:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2598); goto B2598 end else begin D.Step(2590); goto B2590 end;
  B2590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2596;
    D.Invoke(D.Target(1),16);
    Exit;
  B2596:
    begin D.Step(2605); goto B2605 end;
  B2598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2605;
    D.Invoke(D.Target(1),31);
    Exit;
  B2605:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2623); goto B2623 end else begin D.Step(2611); goto B2611 end;
  B2611:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 2623;
    D.Invoke(D.Target(1),16);
    Exit;
  B2623:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2624, B2637, B2663, B2678, B2689, B2702, B2718;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2624: goto B2624;
      2637: goto B2637;
      2663: goto B2663;
      2678: goto B2678;
      2689: goto B2689;
      2702: goto B2702;
      2718: goto B2718;
    else D.Trap('invalid continuation') end;
  B2624:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(14);
    PC := 2637;
    D.Invoke(D.Target(5),1);
    Exit;
  B2637:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Check(Int64(v6)+31);
    v8 := SarLongInt(v7,5 and 31);
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v11)+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 7;
    begin D.Step(2663); goto B2663 end;
  B2663:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2663); goto B2663 end else begin D.Step(2678); goto B2678 end;
  B2678:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2718); goto B2718 end else begin D.Step(2689); goto B2689 end;
  B2689:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 2702;
    D.Invoke(D.Target(5),1);
    Exit;
  B2702:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v2 or (v4);
    D.Words[D.Check(Int64(v1)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2689); goto B2689 end else begin D.Step(2718); goto B2718 end;
  B2718:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2726, B2735, B2742, B2749, B2752, B2757, B2763, B2764, B2790, B2797, B2801, B2807, B2808;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2726: goto B2726;
      2735: goto B2735;
      2742: goto B2742;
      2749: goto B2749;
      2752: goto B2752;
      2757: goto B2757;
      2763: goto B2763;
      2764: goto B2764;
      2790: goto B2790;
      2797: goto B2797;
      2801: goto B2801;
      2807: goto B2807;
      2808: goto B2808;
    else D.Trap('invalid continuation') end;
  B2726:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2735;
    D.Invoke(D.Target(1),17);
    Exit;
  B2735:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(1),8);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2749); goto B2749 end else begin D.Step(2742); goto B2742 end;
  B2742:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B2749:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2752;
    D.Enter(1,D.Frame^);
    Exit;
  B2752:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2764); goto B2764 end else begin D.Step(2757); goto B2757 end;
  B2757:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2763;
    D.Invoke(D.Target(1),16);
    Exit;
  B2763:
    D.ReturnFrame();
    Exit;
  B2764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v8) * (v10));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+4)];
    v16 := LongInt(Int64(v13) - (v15));
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(Int64(v18)+22)];
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v19);
    PC := 2790;
    D.Enter(19,D.Frame^);
    Exit;
  B2790:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2797;
    D.Enter(15,D.Frame^);
    Exit;
  B2797:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2808); goto B2808 end else begin D.Step(2801); goto B2801 end;
  B2801:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2807;
    D.Invoke(D.Target(1),16);
    Exit;
  B2807:
    D.ReturnFrame();
    Exit;
  B2808:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2809;
  begin
    case PC of
      2809: goto B2809;
    else D.Trap('invalid continuation') end;
  B2809:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    80..91: Routine7;
    93..153: Routine9;
    157..556: Routine8;
    561..561: Routine10;
    578..820: Routine1;
    840..891: Routine11;
    907..1240: Routine2;
    1245..1245: Routine12;
    1258..1258: Routine13;
    1286..1450: Routine3;
    1459..1484: Routine14;
    1499..1733: Routine4;
    1742..1793: Routine16;
    1805..2076: Routine15;
    2081..2106: Routine18;
    2117..2386: Routine17;
    2395..2623: Routine5;
    2624..2718: Routine19;
    2726..2808: Routine6;
    2809..2809: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
