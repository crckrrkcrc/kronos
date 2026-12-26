unit ExAot562_TV;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/TV.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init562(var Image: TCodeModule);
procedure Run562(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init562(var Image: TCodeModule);
  const DataBytes: array[0..855] of Byte = (
    84,86,0,0,87,40,73,48,41,0,0,0,87,40,73,49,41,0,0,0,87,40,73,50,41,0,0,0,87,40,73,51,
    41,0,0,0,250,0,0,0,2,1,0,0,10,1,0,0,18,1,0,0,87,40,80,48,41,0,0,0,87,40,80,49,
    41,0,0,0,87,40,80,50,41,0,0,0,87,40,80,51,41,0,0,0,87,40,80,52,41,0,0,0,87,40,80,53,
    41,0,0,0,87,40,80,54,41,0,0,0,87,40,80,55,41,0,0,0,47,1,0,0,55,1,0,0,63,1,0,0,
    71,1,0,0,79,1,0,0,87,1,0,0,95,1,0,0,103,1,0,0,87,40,67,41,0,0,0,0,87,40,82,41,
    0,0,0,0,87,40,86,41,0,0,0,0,148,1,0,0,156,1,0,0,164,1,0,0,80,91,44,0,80,91,0,0,
    80,91,0,0,80,40,66,41,0,0,0,0,80,40,69,41,0,0,0,0,86,91,93,0,86,91,44,0,86,91,0,0,
    86,91,0,0,67,91,0,0,87,40,83,91,0,0,0,0,41,86,91,44,0,0,0,0,87,40,83,48,41,0,0,0,
    27,80,0,0,64,46,0,0,64,58,65,80,40,66,41,87,40,73,51,41,87,40,67,41,87,40,77,56,41,80,50,86,
    50,50,80,54,54,54,54,54,54,86,50,50,80,50,48,86,48,48,80,52,52,52,52,86,52,52,80,40,69,41,86,91,
    93,64,59,0,64,58,66,80,40,66,41,87,40,73,51,41,87,40,67,41,87,40,77,49,50,41,80,50,86,50,55,55,
    52,80,48,86,53,53,50,80,54,86,51,51,48,80,52,86,49,49,80,40,69,41,86,91,93,64,59,0,64,58,67,87,
    40,73,51,41,87,40,67,41,67,91,43,49,54,93,86,91,93,64,59,0,64,58,68,80,40,66,41,87,40,73,51,41,
    87,40,67,41,87,40,77,56,41,80,51,86,51,48,48,48,48,86,53,80,54,54,86,55,59,86,50,50,50,50,59,80,
    54,54,54,54,86,52,52,52,52,49,80,53,86,50,50,50,50,80,40,69,41,86,91,93,64,59,0,0,64,58,69,80,
    40,66,41,87,40,73,51,41,87,40,67,41,87,40,77,54,41,80,51,86,51,51,80,48,48,48,48,48,48,86,53,53,
    80,53,53,86,53,53,80,48,48,48,48,48,48,86,51,51,80,40,69,41,86,91,93,64,59,0,0,0,64,58,70,80,
    40,66,41,87,40,73,51,41,87,40,67,41,87,40,77,56,41,80,50,86,50,50,80,54,54,54,54,54,54,86,50,50,
    80,50,48,86,48,48,80,52,52,52,52,86,52,52,80,40,69,41,67,91,43,56,93,86,91,93,64,59,0,0,0,0,
    59,27,92,0,80,40,66,41,83,40,73,0,83,40,69,41,83,40,73,48,41,80,40,69,41,0,0,0,59,27,92,0,
    27,61,36,32,0,0,0,0,27,91,37,100,77,0,0,0,27,91,37,100,76,0,0,0,0,0,0,0,27,91,37,100,
    64,27,91,37,100,88,10,0,27,91,37,100,64,27,91,37,100,88,0,0,0,0,0,0,27,91,37,100,80,10,0,0,
    27,91,37,100,80,0,0,0,0,0,0,0,27,91,37,100,88,10,0,0,27,91,37,100,88,0,0,0,217,4,0,0,
    33,5,0,0,253,4,0,0,139,5,0,0,64,64,65,0,59,27,92,27,91,51,50,109,0,0,0,0,238,6,0,0,
    164,6,0,0,138,6,0,0,116,1,0,0,218,0,0,0,31,1,0,0,124,4,0,0,177,1,0,0,186,2,0,0,
    133,3,0,0,152,3,0,0,176,4,0,0,92,6,0,0,116,2,0,0,148,2,0,0,91,4,0,0,137,0,0,0,
    84,0,0,0,191,0,0,0,237,3,0,0,35,4,0,0,5,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'TV'; Path := Name+'.pas';
    Pool := 191; Procs := 21; Code := Procs;
    Multi := 1; Extra := 8;
    Globals := 12; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 857;
    Imports[1].Target := 846;
    Imports[2].Target := 856;
    Imports[3].Target := 847;
  end end;

procedure Run562(var PC: Integer; const D: TDirectContext);
  procedure Routine17;
  label B84, B88, B91, B92, B97, B113, B119;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      84: goto B84;
      88: goto B88;
      91: goto B91;
      92: goto B92;
      97: goto B97;
      113: goto B113;
      119: goto B119;
    else D.Trap('invalid continuation') end;
  B84:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    begin D.Step(88); goto B88 end;
  B88:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(92); goto B92 end else begin D.Step(91); goto B91 end;
  B91:
    D.ReturnFrame();
    Exit;
  B92:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 10);
    if v2=0 then begin D.Step(113); goto B113 end else begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(48) + (v5));
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (7));
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  B113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdDiv);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 119;
    D.Enter(17,v3);
    Exit;
  B119:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := KronosDivide(v5,10,kdMod);
    v7 := LongInt(Int64(48) + (v6));
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (7));
    Inc(D.Words[D.Check(v9)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B137, B151, B154, B158, B167, B170, B190;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      137: goto B137;
      151: goto B151;
      154: goto B154;
      158: goto B158;
      167: goto B167;
      170: goto B170;
      190: goto B190;
    else D.Trap('invalid continuation') end;
  B137:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(154); goto B154 end else begin D.Step(151); goto B151 end;
  B151:
    D.Trap('TRAP 72');
    Exit;
  B154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(167); goto B167 end else begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(48);
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(170); goto B170 end;
  B167:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 170;
    D.Enter(17,D.Frame^);
    Exit;
  B170:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v6)] := Byte(0);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(15);
    PC := 190;
    D.Invoke(D.Target(1),4);
    Exit;
  B190:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B191, B200, B205, B207, B212, B217;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      191: goto B191;
      200: goto B200;
      205: goto B205;
      207: goto B207;
      212: goto B212;
      217: goto B217;
    else D.Trap('invalid continuation') end;
  B191:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(207); goto B207 end else begin D.Step(200); goto B200 end;
  B200:
    D.ResultWord(43);
    PC := 205;
    D.Invoke(D.Target(1),2);
    Exit;
  B205:
    begin D.Step(212); goto B212 end;
  B207:
    D.ResultWord(45);
    PC := 212;
    D.Invoke(D.Target(1),2);
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 217;
    D.Enter(16,D.Frame^);
    Exit;
  B217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B218, B229, B234, B236, B237, B247, B250, B257, B258, B265, B266, B273, B274, B281, B282, B286;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      218: goto B218;
      229: goto B229;
      234: goto B234;
      236: goto B236;
      237: goto B237;
      247: goto B247;
      250: goto B250;
      257: goto B257;
      258: goto B258;
      265: goto B265;
      266: goto B266;
      273: goto B273;
      274: goto B274;
      281: goto B281;
      282: goto B282;
      286: goto B286;
    else D.Trap('invalid continuation') end;
  B218:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+9;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(234); goto B234 end end else begin D.Step(229); goto B229 end;
  B229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),6);
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(234); goto B234 end;
  B234:
    v1 := D.Argument();
    if v1=0 then begin D.Step(237); goto B237 end else begin D.Step(236); goto B236 end;
  B236:
    D.ReturnFrame();
    Exit;
  B237:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(4),6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(282); goto B282 end else begin D.Step(247); goto B247 end;
  B247:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B250:
    v1 := D.Pool()+1;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 257;
    D.Invoke(D.Target(1),4);
    Exit;
  B257:
    D.ReturnFrame();
    Exit;
  B258:
    v1 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 265;
    D.Invoke(D.Target(1),4);
    Exit;
  B265:
    D.ReturnFrame();
    Exit;
  B266:
    v1 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 273;
    D.Invoke(D.Target(1),4);
    Exit;
  B273:
    D.ReturnFrame();
    Exit;
  B274:
    v1 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 281;
    D.Invoke(D.Target(1),4);
    Exit;
  B281:
    D.ReturnFrame();
    Exit;
  B282:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B286:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B287, B300, B303, B310, B311, B318, B319, B326, B327, B334, B335, B342, B343, B350, B351, B358, B359, B366, B367, B371;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      287: goto B287;
      300: goto B300;
      303: goto B303;
      310: goto B310;
      311: goto B311;
      318: goto B318;
      319: goto B319;
      326: goto B326;
      327: goto B327;
      334: goto B334;
      335: goto B335;
      342: goto B342;
      343: goto B343;
      350: goto B350;
      351: goto B351;
      358: goto B358;
      359: goto B359;
      366: goto B366;
      367: goto B367;
      371: goto B371;
    else D.Trap('invalid continuation') end;
  B287:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+29;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=7));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(367); goto B367 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B303:
    v1 := D.Pool()+13;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 310;
    D.Invoke(D.Target(1),4);
    Exit;
  B310:
    D.ReturnFrame();
    Exit;
  B311:
    v1 := D.Pool()+15;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 318;
    D.Invoke(D.Target(1),4);
    Exit;
  B318:
    D.ReturnFrame();
    Exit;
  B319:
    v1 := D.Pool()+17;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 326;
    D.Invoke(D.Target(1),4);
    Exit;
  B326:
    D.ReturnFrame();
    Exit;
  B327:
    v1 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 334;
    D.Invoke(D.Target(1),4);
    Exit;
  B334:
    D.ReturnFrame();
    Exit;
  B335:
    v1 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 342;
    D.Invoke(D.Target(1),4);
    Exit;
  B342:
    D.ReturnFrame();
    Exit;
  B343:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 350;
    D.Invoke(D.Target(1),4);
    Exit;
  B350:
    D.ReturnFrame();
    Exit;
  B351:
    v1 := D.Pool()+25;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 358;
    D.Invoke(D.Target(1),4);
    Exit;
  B358:
    D.ReturnFrame();
    Exit;
  B359:
    v1 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 366;
    D.Invoke(D.Target(1),4);
    Exit;
  B366:
    D.ReturnFrame();
    Exit;
  B367:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B372, B383, B388, B390, B391, B401, B404, B411, B412, B419, B420, B427, B428, B432;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      372: goto B372;
      383: goto B383;
      388: goto B388;
      390: goto B390;
      391: goto B391;
      401: goto B401;
      404: goto B404;
      411: goto B411;
      412: goto B412;
      419: goto B419;
      420: goto B420;
      427: goto B427;
      428: goto B428;
      432: goto B432;
    else D.Trap('invalid continuation') end;
  B372:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+43;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(388); goto B388 end end else begin D.Step(383); goto B383 end;
  B383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),7);
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Argument();
    if v1=0 then begin D.Step(391); goto B391 end else begin D.Step(390); goto B390 end;
  B390:
    D.ReturnFrame();
    Exit;
  B391:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(4),7)] := v1;
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(428); goto B428 end else begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B404:
    v1 := D.Pool()+37;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 411;
    D.Invoke(D.Target(1),4);
    Exit;
  B411:
    D.ReturnFrame();
    Exit;
  B412:
    v1 := D.Pool()+39;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 419;
    D.Invoke(D.Target(1),4);
    Exit;
  B419:
    D.ReturnFrame();
    Exit;
  B420:
    v1 := D.Pool()+41;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 427;
    D.Invoke(D.Target(1),4);
    Exit;
  B427:
    D.ReturnFrame();
    Exit;
  B428:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B432:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B433, B442, B447, B450, B453, B458, B463, B466, B469, B473, B478, B481, B483, B484, B489, B496, B504, B513, B515, B526, B528, B533, B540, B548, B555, B557, B562, B564, B571, B579, B586, B588, B593, B601, B610, B612, B623;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      433: goto B433;
      442: goto B442;
      447: goto B447;
      450: goto B450;
      453: goto B453;
      458: goto B458;
      463: goto B463;
      466: goto B466;
      469: goto B469;
      473: goto B473;
      478: goto B478;
      481: goto B481;
      483: goto B483;
      484: goto B484;
      489: goto B489;
      496: goto B496;
      504: goto B504;
      513: goto B513;
      515: goto B515;
      526: goto B526;
      528: goto B528;
      533: goto B533;
      540: goto B540;
      548: goto B548;
      555: goto B555;
      557: goto B557;
      562: goto B562;
      564: goto B564;
      571: goto B571;
      579: goto B579;
      586: goto B586;
      588: goto B588;
      593: goto B593;
      601: goto B601;
      610: goto B610;
      612: goto B612;
      623: goto B623;
    else D.Trap('invalid continuation') end;
  B433:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(0 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(447); goto B447 end end else begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(453); goto B453 end else begin D.Step(450); goto B450 end;
  B450:
    D.Trap('TRAP 72');
    Exit;
  B453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(463); goto B463 end end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(469); goto B469 end else begin D.Step(466); goto B466 end;
  B466:
    D.Trap('TRAP 72');
    Exit;
  B469:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(481); goto B481 end end else begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(484); goto B484 end else begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(481); goto B481 end;
  B481:
    v1 := D.Argument();
    if v1=0 then begin D.Step(484); goto B484 end else begin D.Step(483); goto B483 end;
  B483:
    D.ReturnFrame();
    Exit;
  B484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(528); goto B528 end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Pool()+46;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 496;
    D.Invoke(D.Target(1),4);
    Exit;
  B496:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 5);
    if v5=0 then begin D.Step(515); goto B515 end else begin D.Step(504); goto B504 end;
  B504:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 513;
    D.Enter(18,D.Frame^);
    Exit;
  B513:
    begin D.Step(623); goto B623 end;
  B515:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 526;
    D.Enter(16,D.Frame^);
    Exit;
  B526:
    begin D.Step(623); goto B623 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(564); goto B564 end else begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Pool()+47;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 540;
    D.Invoke(D.Target(1),4);
    Exit;
  B540:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 10);
    if v5=0 then begin D.Step(557); goto B557 end else begin D.Step(548); goto B548 end;
  B548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    D.ResultWord(93);
    PC := 555;
    D.Enter(18,D.Frame^);
    Exit;
  B555:
    begin D.Step(623); goto B623 end;
  B557:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(93);
    PC := 562;
    D.Enter(16,D.Frame^);
    Exit;
  B562:
    begin D.Step(623); goto B623 end;
  B564:
    v1 := D.Pool()+48;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 571;
    D.Invoke(D.Target(1),4);
    Exit;
  B571:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 10);
    if v5=0 then begin D.Step(588); goto B588 end else begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    D.ResultWord(44);
    PC := 586;
    D.Enter(18,D.Frame^);
    Exit;
  B586:
    begin D.Step(593); goto B593 end;
  B588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 593;
    D.Enter(16,D.Frame^);
    Exit;
  B593:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 5);
    if v5=0 then begin D.Step(612); goto B612 end else begin D.Step(601); goto B601 end;
  B601:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 610;
    D.Enter(18,D.Frame^);
    Exit;
  B610:
    begin D.Step(623); goto B623 end;
  B612:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 623;
    D.Enter(16,D.Frame^);
    Exit;
  B623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B628, B632, B633, B638, B645, B659;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      628: goto B628;
      632: goto B632;
      633: goto B633;
      638: goto B638;
      645: goto B645;
      659: goto B659;
    else D.Trap('invalid continuation') end;
  B628:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(633); goto B633 end else begin D.Step(632); goto B632 end;
  B632:
    D.ReturnFrame();
    Exit;
  B633:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 < 7);
    if v2=0 then begin D.Step(659); goto B659 end else begin D.Step(638); goto B638 end;
  B638:
    v1 := D.Pool()+49;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 645;
    D.Invoke(D.Target(1),4);
    Exit;
  B645:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Cardinal(v4) shl (16 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Global(6);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(659); goto B659 end;
  B659:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B660, B664, B665, B670, B677, B697;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      660: goto B660;
      664: goto B664;
      665: goto B665;
      670: goto B670;
      677: goto B677;
      697: goto B697;
    else D.Trap('invalid continuation') end;
  B660:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(665); goto B665 end else begin D.Step(664); goto B664 end;
  B664:
    D.ReturnFrame();
    Exit;
  B665:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(697); goto B697 end else begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Pool()+51;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 677;
    D.Invoke(D.Target(1),4);
    Exit;
  B677:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(6)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Global(2)] := v4;
    v5 := SarLongInt(v4,16 and 31);
    D.Words[D.Global(3)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := v6 and (65535);
    D.Words[D.Global(2)] := v7;
    begin D.Step(697); goto B697 end;
  B697:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B698, B706, B707, B712, B717, B720, B723, B728, B733, B736, B739, B744, B749, B756, B757, B762, B769, B777, B786, B788, B799, B801, B806, B813, B821, B828, B830, B835, B837, B844, B852, B859, B861, B866, B874, B883, B885, B896;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      698: goto B698;
      706: goto B706;
      707: goto B707;
      712: goto B712;
      717: goto B717;
      720: goto B720;
      723: goto B723;
      728: goto B728;
      733: goto B733;
      736: goto B736;
      739: goto B739;
      744: goto B744;
      749: goto B749;
      756: goto B756;
      757: goto B757;
      762: goto B762;
      769: goto B769;
      777: goto B777;
      786: goto B786;
      788: goto B788;
      799: goto B799;
      801: goto B801;
      806: goto B806;
      813: goto B813;
      821: goto B821;
      828: goto B828;
      830: goto B830;
      835: goto B835;
      837: goto B837;
      844: goto B844;
      852: goto B852;
      859: goto B859;
      861: goto B861;
      866: goto B866;
      874: goto B874;
      883: goto B883;
      885: goto B885;
      896: goto B896;
    else D.Trap('invalid continuation') end;
  B698:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(707); goto B707 end else begin D.Step(706); goto B706 end;
  B706:
    D.ReturnFrame();
    Exit;
  B707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(0 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(717); goto B717 end end else begin D.Step(712); goto B712 end;
  B712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(717); goto B717 end;
  B717:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(723); goto B723 end else begin D.Step(720); goto B720 end;
  B720:
    D.Trap('TRAP 72');
    Exit;
  B723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(733); goto B733 end end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(739); goto B739 end else begin D.Step(736); goto B736 end;
  B736:
    D.Trap('TRAP 72');
    Exit;
  B739:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(757); goto B757 end else begin D.Step(744); goto B744 end;
  B744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(757); goto B757 end else begin D.Step(749); goto B749 end;
  B749:
    v1 := D.Pool()+53;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 756;
    D.Invoke(D.Target(1),4);
    Exit;
  B756:
    D.ReturnFrame();
    Exit;
  B757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(801); goto B801 end else begin D.Step(762); goto B762 end;
  B762:
    v1 := D.Pool()+54;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 769;
    D.Invoke(D.Target(1),4);
    Exit;
  B769:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 5);
    if v5=0 then begin D.Step(788); goto B788 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 786;
    D.Enter(18,D.Frame^);
    Exit;
  B786:
    begin D.Step(896); goto B896 end;
  B788:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 799;
    D.Enter(16,D.Frame^);
    Exit;
  B799:
    begin D.Step(896); goto B896 end;
  B801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(837); goto B837 end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Pool()+55;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 813;
    D.Invoke(D.Target(1),4);
    Exit;
  B813:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 10);
    if v5=0 then begin D.Step(830); goto B830 end else begin D.Step(821); goto B821 end;
  B821:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    D.ResultWord(93);
    PC := 828;
    D.Enter(18,D.Frame^);
    Exit;
  B828:
    begin D.Step(896); goto B896 end;
  B830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(93);
    PC := 835;
    D.Enter(16,D.Frame^);
    Exit;
  B835:
    begin D.Step(896); goto B896 end;
  B837:
    v1 := D.Pool()+56;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 844;
    D.Invoke(D.Target(1),4);
    Exit;
  B844:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 10);
    if v5=0 then begin D.Step(861); goto B861 end else begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    D.ResultWord(44);
    PC := 859;
    D.Enter(18,D.Frame^);
    Exit;
  B859:
    begin D.Step(866); goto B866 end;
  B861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 866;
    D.Enter(16,D.Frame^);
    Exit;
  B866:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 5);
    if v5=0 then begin D.Step(885); goto B885 end else begin D.Step(874); goto B874 end;
  B874:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 883;
    D.Enter(18,D.Frame^);
    Exit;
  B883:
    begin D.Step(896); goto B896 end;
  B885:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 896;
    D.Enter(16,D.Frame^);
    Exit;
  B896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B901, B906, B907, B914, B919;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      901: goto B901;
      906: goto B906;
      907: goto B907;
      914: goto B914;
      919: goto B919;
    else D.Trap('invalid continuation') end;
  B901:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(907); goto B907 end else begin D.Step(906); goto B906 end;
  B906:
    D.ReturnFrame();
    Exit;
  B907:
    v1 := D.Pool()+57;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 914;
    D.Invoke(D.Target(1),4);
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(93);
    PC := 919;
    D.Enter(18,D.Frame^);
    Exit;
  B919:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B920, B928, B929, B936, B944, B951, B953, B958, B965, B973, B982, B984, B995, B1002;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      920: goto B920;
      928: goto B928;
      929: goto B929;
      936: goto B936;
      944: goto B944;
      951: goto B951;
      953: goto B953;
      958: goto B958;
      965: goto B965;
      973: goto B973;
      982: goto B982;
      984: goto B984;
      995: goto B995;
      1002: goto B1002;
    else D.Trap('invalid continuation') end;
  B920:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(929); goto B929 end else begin D.Step(928); goto B928 end;
  B928:
    D.ReturnFrame();
    Exit;
  B929:
    v1 := D.Pool()+58;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 936;
    D.Invoke(D.Target(1),4);
    Exit;
  B936:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 10);
    if v5=0 then begin D.Step(953); goto B953 end else begin D.Step(944); goto B944 end;
  B944:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    D.ResultWord(93);
    PC := 951;
    D.Enter(18,D.Frame^);
    Exit;
  B951:
    begin D.Step(958); goto B958 end;
  B953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(93);
    PC := 958;
    D.Enter(16,D.Frame^);
    Exit;
  B958:
    v1 := D.Pool()+60;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 965;
    D.Invoke(D.Target(1),4);
    Exit;
  B965:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 5);
    if v5=0 then begin D.Step(984); goto B984 end else begin D.Step(973); goto B973 end;
  B973:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 982;
    D.Enter(18,D.Frame^);
    Exit;
  B982:
    begin D.Step(995); goto B995 end;
  B984:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 995;
    D.Enter(16,D.Frame^);
    Exit;
  B995:
    v1 := D.Pool()+62;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1002;
    D.Invoke(D.Target(1),4);
    Exit;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1005, B1012, B1019, B1054, B1056, B1058;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1005: goto B1005;
      1012: goto B1012;
      1019: goto B1019;
      1054: goto B1054;
      1056: goto B1056;
      1058: goto B1058;
    else D.Trap('invalid continuation') end;
  B1005:
    D.Reserve(4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1012;
    D.Invoke(D.Target(1),10);
    Exit;
  B1012:
    v1 := D.Pool()+64;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1019;
    D.Invoke(D.Target(1),4);
    Exit;
  B1019:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.ExternalWord(D.Target(4),7);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.ExternalWord(D.Target(4),6);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := -(999);
    D.Words[D.Global(2)] := v5;
    v6 := -(999);
    D.Words[D.Global(3)] := v6;
    v7 := -(1);
    D.Words[D.ExternalAddress(D.Target(4),7)] := v7;
    v8 := -(1);
    D.Words[D.ExternalAddress(D.Target(4),6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1054;
    D.Enter(7,D.Frame^);
    Exit;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1056;
    D.Enter(3,D.Frame^);
    Exit;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1058;
    D.Enter(4,D.Frame^);
    Exit;
  B1058:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1059, B1066, B1074, B1082, B1090, B1098, B1106, B1114;
  var v1: LongInt;
  begin
    case PC of
      1059: goto B1059;
      1066: goto B1066;
      1074: goto B1074;
      1082: goto B1082;
      1090: goto B1090;
      1098: goto B1098;
      1106: goto B1106;
      1114: goto B1114;
    else D.Trap('invalid continuation') end;
  B1059:
    v1 := D.Pool()+65;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1066;
    D.Invoke(D.Target(1),4);
    Exit;
  B1066:
    v1 := D.Pool()+66;
    D.ResultWord(v1);
    D.ResultWord(59);
    PC := 1074;
    D.Invoke(D.Target(1),4);
    Exit;
  B1074:
    v1 := D.Pool()+81;
    D.ResultWord(v1);
    D.ResultWord(55);
    PC := 1082;
    D.Invoke(D.Target(1),4);
    Exit;
  B1082:
    v1 := D.Pool()+95;
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 1090;
    D.Invoke(D.Target(1),4);
    Exit;
  B1090:
    v1 := D.Pool()+101;
    D.ResultWord(v1);
    D.ResultWord(70);
    PC := 1098;
    D.Invoke(D.Target(1),4);
    Exit;
  B1098:
    v1 := D.Pool()+119;
    D.ResultWord(v1);
    D.ResultWord(61);
    PC := 1106;
    D.Invoke(D.Target(1),4);
    Exit;
  B1106:
    v1 := D.Pool()+135;
    D.ResultWord(v1);
    D.ResultWord(64);
    PC := 1114;
    D.Invoke(D.Target(1),4);
    Exit;
  B1114:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1115, B1124, B1125, B1132, B1137, B1142, B1145, B1147;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1115: goto B1115;
      1124: goto B1124;
      1125: goto B1125;
      1132: goto B1132;
      1137: goto B1137;
      1142: goto B1142;
      1145: goto B1145;
      1147: goto B1147;
    else D.Trap('invalid continuation') end;
  B1115:
    D.SaveValues();
    v1 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1125); goto B1125 end else begin D.Step(1124); goto B1124 end;
  B1124:
    D.ReturnFrame();
    Exit;
  B1125:
    v1 := D.Pool()+152;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1132;
    D.Invoke(D.Target(1),4);
    Exit;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1137;
    D.Invoke(D.Target(1),10);
    Exit;
  B1137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1142;
    D.Invoke(D.Target(1),4);
    Exit;
  B1142:
    PC := 1145;
    D.Invoke(D.Target(1),7);
    Exit;
  B1145:
    PC := 1147;
    D.Enter(19,D.Frame^);
    Exit;
  B1147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1148, B1153, B1154, B1159, B1164, B1167, B1170, B1177, B1182, B1189;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1148: goto B1148;
      1153: goto B1153;
      1154: goto B1154;
      1159: goto B1159;
      1164: goto B1164;
      1167: goto B1167;
      1170: goto B1170;
      1177: goto B1177;
      1182: goto B1182;
      1189: goto B1189;
    else D.Trap('invalid continuation') end;
  B1148:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1154); goto B1154 end else begin D.Step(1153); goto B1153 end;
  B1153:
    D.ReturnFrame();
    Exit;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1164); goto B1164 end end else begin D.Step(1159); goto B1159 end;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1170); goto B1170 end else begin D.Step(1167); goto B1167 end;
  B1167:
    D.Trap('TRAP 72');
    Exit;
  B1170:
    v1 := D.Pool()+153;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1177;
    D.Invoke(D.Target(1),4);
    Exit;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(41);
    PC := 1182;
    D.Enter(16,D.Frame^);
    Exit;
  B1182:
    v1 := D.Pool()+155;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1189;
    D.Invoke(D.Target(1),4);
    Exit;
  B1189:
    v1 := -(1);
    D.Words[D.ExternalAddress(D.Target(4),6)] := v1;
    v2 := -(1);
    D.Words[D.ExternalAddress(D.Target(4),7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1200, B1216, B1217, B1224, B1231, B1238, B1241, B1266, B1274, B1277, B1302, B1310, B1313, B1331, B1338, B1368, B1379, B1409, B1417, B1419, B1437, B1444, B1469, B1480, B1505, B1513, B1531, B1538, B1565, B1576, B1603, B1613, B1619, B1621, B1625, B1627;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1200: goto B1200;
      1216: goto B1216;
      1217: goto B1217;
      1224: goto B1224;
      1231: goto B1231;
      1238: goto B1238;
      1241: goto B1241;
      1266: goto B1266;
      1274: goto B1274;
      1277: goto B1277;
      1302: goto B1302;
      1310: goto B1310;
      1313: goto B1313;
      1331: goto B1331;
      1338: goto B1338;
      1368: goto B1368;
      1379: goto B1379;
      1409: goto B1409;
      1417: goto B1417;
      1419: goto B1419;
      1437: goto B1437;
      1444: goto B1444;
      1469: goto B1469;
      1480: goto B1480;
      1505: goto B1505;
      1513: goto B1513;
      1531: goto B1531;
      1538: goto B1538;
      1565: goto B1565;
      1576: goto B1576;
      1603: goto B1603;
      1613: goto B1613;
      1619: goto B1619;
      1621: goto B1621;
      1625: goto B1625;
      1627: goto B1627;
    else D.Trap('invalid continuation') end;
  B1200:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+183;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1217); goto B1217 end else begin D.Step(1216); goto B1216 end;
  B1216:
    D.ReturnFrame();
    Exit;
  B1217:
    v1 := D.Pool()+159;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1224;
    D.Invoke(D.Target(1),4);
    Exit;
  B1224:
    v1 := D.Pool()+160;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1231;
    D.Invoke(D.Target(1),4);
    Exit;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1621); goto B1621 end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1241:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+162;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1266;
    D.Invoke(D.Target(3),1);
    Exit;
  B1266:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1274;
    D.Invoke(D.Target(1),4);
    Exit;
  B1274:
    begin D.Step(1625); goto B1625 end;
  B1277:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+164;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1302;
    D.Invoke(D.Target(3),1);
    Exit;
  B1302:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1310;
    D.Invoke(D.Target(1),4);
    Exit;
  B1310:
    begin D.Step(1625); goto B1625 end;
  B1313:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Pool()+166;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1331;
    D.Invoke(D.Target(3),1);
    Exit;
  B1331:
    D.Release(2);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 19;
    begin D.Step(1338); goto B1338 end;
  B1338:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+167;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+1)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1368;
    D.Invoke(D.Target(3),2);
    Exit;
  B1368:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1338); goto B1338 end else begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+170;
    D.ResultWord(v4);
    D.ResultWord(10);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+1)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1409;
    D.Invoke(D.Target(3),2);
    Exit;
  B1409:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1417;
    D.Invoke(D.Target(1),4);
    Exit;
  B1417:
    begin D.Step(1625); goto B1625 end;
  B1419:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Pool()+173;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1437;
    D.Invoke(D.Target(3),1);
    Exit;
  B1437:
    D.Release(2);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 19;
    begin D.Step(1444); goto B1444 end;
  B1444:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+174;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1469;
    D.Invoke(D.Target(3),2);
    Exit;
  B1469:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1444); goto B1444 end else begin D.Step(1480); goto B1480 end;
  B1480:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+176;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1505;
    D.Invoke(D.Target(3),2);
    Exit;
  B1505:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1513;
    D.Invoke(D.Target(1),4);
    Exit;
  B1513:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Pool()+178;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1531;
    D.Invoke(D.Target(3),1);
    Exit;
  B1531:
    D.Release(2);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 19;
    begin D.Step(1538); goto B1538 end;
  B1538:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+179;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1565;
    D.Invoke(D.Target(3),2);
    Exit;
  B1565:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1576); goto B1576 end;
  B1576:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+181;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1603;
    D.Invoke(D.Target(3),2);
    Exit;
  B1603:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(79) - (v1));
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 1613;
    D.Invoke(D.Target(1),10);
    Exit;
  B1613:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1619;
    D.Invoke(D.Target(1),4);
    Exit;
  B1619:
    begin D.Step(1625); goto B1625 end;
  B1621:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1625:
    PC := 1627;
    D.Enter(19,D.Frame^);
    Exit;
  B1627:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1628, B1638, B1639, B1657, B1662, B1673;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1628: goto B1628;
      1638: goto B1638;
      1639: goto B1639;
      1657: goto B1657;
      1662: goto B1662;
      1673: goto B1673;
    else D.Trap('invalid continuation') end;
  B1628:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1639); goto B1639 end else begin D.Step(1638); goto B1638 end;
  B1638:
    D.ReturnFrame();
    Exit;
  B1639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+187;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(65) + (v5));
    D.Bytes[D.ByteIndex(v4,2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(3);
    PC := 1657;
    D.Invoke(D.Target(1),4);
    Exit;
  B1657:
    v1 := D.ExternalWord(D.Target(4),7);
    if v1=0 then begin D.Step(1673); goto B1673 end else begin D.Step(1662); goto B1662 end;
  B1662:
    v1 := D.ExternalWord(D.Target(4),7);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := -(1);
    D.Words[D.ExternalAddress(D.Target(4),7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 1673;
    D.Enter(3,D.Frame^);
    Exit;
  B1673:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1674, B1678, B1679, B1686, B1692, B1696;
  var v1, v2: LongInt;
  begin
    case PC of
      1674: goto B1674;
      1678: goto B1678;
      1679: goto B1679;
      1686: goto B1686;
      1692: goto B1692;
      1696: goto B1696;
    else D.Trap('invalid continuation') end;
  B1674:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1679); goto B1679 end else begin D.Step(1678); goto B1678 end;
  B1678:
    D.ReturnFrame();
    Exit;
  B1679:
    v1 := D.Pool()+188;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1686;
    D.Invoke(D.Target(1),4);
    Exit;
  B1686:
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 1692;
    D.Invoke(D.Target(1),10);
    Exit;
  B1692:
    D.ResultWord(1);
    PC := 1696;
    D.Invoke(D.Target(1),26);
    Exit;
  B1696:
    v1 := D.Argument();
    D.Words[D.Global(4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1700, B1703, B1704, B1766, B1771, B1773;
  var v1: LongInt;
  begin
    case PC of
      1700: goto B1700;
      1703: goto B1703;
      1704: goto B1704;
      1766: goto B1766;
      1771: goto B1771;
      1773: goto B1773;
    else D.Trap('invalid continuation') end;
  B1700:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1704); goto B1704 end else begin D.Step(1703); goto B1703 end;
  B1703:
    D.ReturnFrame();
    Exit;
  B1704:
    D.Words[D.ExternalAddress(D.Target(4),5)] := 4;
    D.Words[D.Global(6)] := 0;
    D.Words[D.ExternalAddress(D.Target(4),2)] := 300;
    D.Words[D.ExternalAddress(D.Target(4),3)] := 800;
    D.Words[D.ExternalAddress(D.Target(4),9)] := 2;
    D.Words[D.ExternalAddress(D.Target(4),6)] := 2;
    D.Words[D.ExternalAddress(D.Target(4),8)] := 1;
    D.Words[D.Global(2)] := 0;
    D.Words[D.ExternalAddress(D.Target(4),11)] := 12;
    D.Words[D.Global(3)] := 0;
    D.Words[D.ExternalAddress(D.Target(4),10)] := 10;
    D.Words[D.ExternalAddress(D.Target(4),7)] := 1;
    D.Words[D.ExternalAddress(D.Target(4),12)] := 10;
    D.Words[D.ExternalAddress(D.Target(4),13)] := 12;
    D.Words[D.ExternalAddress(D.Target(4),4)] := 6;
    D.ResultWord(0);
    PC := 1766;
    D.Invoke(D.Target(1),26);
    Exit;
  B1766:
    v1 := D.Argument();
    D.Words[D.Global(4)] := 1;
    PC := 1771;
    D.Enter(19,D.Frame^);
    Exit;
  B1771:
    PC := 1773;
    D.Enter(20,D.Frame^);
    Exit;
  B1773:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1774, B1782;
  var v1: LongInt;
  begin
    case PC of
      1774: goto B1774;
      1782: goto B1782;
    else D.Trap('invalid continuation') end;
  B1774:
    D.Words[D.Global(4)] := 0;
    v1 := D.Token(0,2);
    D.ResultWord(v1);
    PC := 1782;
    D.Invoke(D.Target(2),1);
    Exit;
  B1782:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    84..119: Routine17;
    137..190: Routine16;
    191..217: Routine18;
    218..286: Routine4;
    287..371: Routine5;
    372..432: Routine3;
    433..623: Routine7;
    628..659: Routine13;
    660..697: Routine14;
    698..896: Routine8;
    901..919: Routine9;
    920..1002: Routine10;
    1005..1058: Routine19;
    1059..1114: Routine20;
    1115..1147: Routine15;
    1148..1189: Routine6;
    1200..1627: Routine11;
    1628..1673: Routine12;
    1674..1696: Routine2;
    1700..1773: Routine1;
    1774..1782: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
