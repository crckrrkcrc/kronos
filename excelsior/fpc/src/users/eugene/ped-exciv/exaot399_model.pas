unit ExAot399_Model;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/Model.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init399(var Image: TCodeModule);
procedure Run399(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init399(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    77,111,100,101,108,0,0,0,57,2,0,0,59,2,0,0,61,2,0,0,63,2,0,0,65,2,0,0,72,2,0,0,
    67,2,0,0,69,2,0,0,251,2,0,0,173,3,0,0,135,3,0,0,173,3,0,0,90,3,0,0,173,3,0,0,
    173,3,0,0,32,3,0,0,228,3,0,0,33,4,0,0,33,4,0,0,242,3,0,0,223,3,0,0,6,4,0,0,
    250,3,0,0,10,4,0,0,101,4,0,0,126,4,0,0,139,4,0,0,152,4,0,0,165,4,0,0,226,4,0,0,
    178,4,0,0,191,4,0,0,227,4,0,0,80,0,0,0,20,1,0,0,133,0,0,0,52,1,0,0,239,1,0,0,
    118,1,0,0,192,1,0,0,37,2,0,0,41,2,0,0,84,2,0,0,180,2,0,0,220,2,0,0,37,4,0,0,
    83,4,0,0,88,0,0,0,125,0,0,0,213,0,0,0,79,2,0,0,188,3,0,0);

  begin with Image do begin
    Name := 'Model'; Path := Name+'.pas';
    Pool := 34; Procs := 20; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 10; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 0;
    Imports[2].Target := 403;
    Imports[3].Target := 408;
  end end;

procedure Run399(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B80;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      80: goto B80;
    else D.Trap('invalid continuation') end;
  B80:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B88, B99, B103, B108, B120;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      88: goto B88;
      99: goto B99;
      103: goto B103;
      108: goto B108;
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B88:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 99;
    D.Invoke(D.Target(1),4);
    Exit;
  B99:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(103); goto B103 end;
  B103:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(15);
    begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Argument();
    v2 := D.Argument();
    if (v2<0) or (v2>v1) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+(v2))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(103); goto B103 end else begin D.Step(120); goto B120 end;
  B120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B125, B132;
  var v1, v2: LongInt;
  begin
    case PC of
      125: goto B125;
      132: goto B132;
    else D.Trap('invalid continuation') end;
  B125:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(17);
    PC := 132;
    D.Invoke(D.Target(1),5);
    Exit;
  B132:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B133, B144, B145, B149, B157, B160, B168, B174, B186, B191, B198, B203;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      133: goto B133;
      144: goto B144;
      145: goto B145;
      149: goto B149;
      157: goto B157;
      160: goto B160;
      168: goto B168;
      174: goto B174;
      186: goto B186;
      191: goto B191;
      198: goto B198;
      203: goto B203;
    else D.Trap('invalid continuation') end;
  B133:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(145); goto B145 end else begin D.Step(144); goto B144 end;
  B144:
    D.ReturnFrame();
    Exit;
  B145:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(149); goto B149 end;
  B149:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(168); goto B168 end else begin D.Step(157); goto B157 end;
  B157:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 160;
    D.Enter(15,D.Frame^);
    Exit;
  B160:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v4)],16);
    begin D.Step(203); goto B203 end;
  B168:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(191); goto B191 end else begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(191); goto B191 end else begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(168); goto B168 end;
  B191:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 16);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(203); goto B203 end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(149); goto B149 end;
  B203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B213, B218, B228, B229, B236, B241, B245, B257, B258, B267, B270;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      213: goto B213;
      218: goto B218;
      228: goto B228;
      229: goto B229;
      236: goto B236;
      241: goto B241;
      245: goto B245;
      257: goto B257;
      258: goto B258;
      267: goto B267;
      270: goto B270;
    else D.Trap('invalid continuation') end;
  B213:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(229); goto B229 end else begin D.Step(228); goto B228 end;
  B228:
    D.ReturnFrame();
    Exit;
  B229:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(241); goto B241 end else begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(229); goto B229 end;
  B241:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(258); goto B258 end else begin D.Step(257); goto B257 end;
  B257:
    D.ReturnFrame();
    Exit;
  B258:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(245); goto B245 end else begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 270;
    D.Enter(16,D.Frame^);
    Exit;
  B270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],16);
    begin D.Step(218); goto B218 end;
  end;
  procedure Routine2;
  label B276, B283, B291, B295, B304, B307;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      276: goto B276;
      283: goto B283;
      291: goto B291;
      295: goto B295;
      304: goto B304;
      307: goto B307;
    else D.Trap('invalid continuation') end;
  B276:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 283;
    D.Enter(8,D.Frame^);
    Exit;
  B283:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(304); goto B304 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2147483520);
    PC := 295;
    D.Enter(6,D.Frame^);
    Exit;
  B295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(291); goto B291 end else begin D.Step(304); goto B304 end;
  B304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 307;
    D.Enter(17,D.Frame^);
    Exit;
  B307:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B308, B319, B322, B326, B332, B333, B339, B351, B360, B369;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      308: goto B308;
      319: goto B319;
      322: goto B322;
      326: goto B326;
      332: goto B332;
      333: goto B333;
      339: goto B339;
      351: goto B351;
      360: goto B360;
      369: goto B369;
    else D.Trap('invalid continuation') end;
  B308:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(322); goto B322 end else begin D.Step(319); goto B319 end;
  B319:
    D.Trap('TRAP 72');
    Exit;
  B322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(333); goto B333 end else begin D.Step(332); goto B332 end;
  B332:
    D.ReturnFrame();
    Exit;
  B333:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(360); goto B360 end else begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>15) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 2147483520;
    begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(339); goto B339 end else begin D.Step(369); goto B369 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(326); goto B326 end;
  end;
  procedure Routine6;
  label B374, B395, B401, B406, B407, B410, B416, B422, B430, B444, B447;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      374: goto B374;
      395: goto B395;
      401: goto B401;
      406: goto B406;
      407: goto B407;
      410: goto B410;
      416: goto B416;
      422: goto B422;
      430: goto B430;
      444: goto B444;
      447: goto B447;
    else D.Trap('invalid continuation') end;
  B374:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 and (15);
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := SarLongInt(v8,4 and 31);
    D.Words[D.Check(D.Frame^+10)] := v9;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(416); goto B416 end else begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(407); goto B407 end else begin D.Step(406); goto B406 end;
  B406:
    D.ReturnFrame();
    Exit;
  B407:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 410;
    D.Enter(15,D.Frame^);
    Exit;
  B410:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v4)],16);
    begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(430); goto B430 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(395); goto B395 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(447); goto B447 end else begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 447;
    D.Enter(17,D.Frame^);
    Exit;
  B447:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B448, B467, B472, B474, B479, B487;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      448: goto B448;
      467: goto B467;
      472: goto B472;
      474: goto B474;
      479: goto B479;
      487: goto B487;
    else D.Trap('invalid continuation') end;
  B448:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (15);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := SarLongInt(v7,4 and 31);
    D.Words[D.Check(D.Frame^+9)] := v8;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(474); goto B474 end else begin D.Step(472); goto B472 end;
  B472:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B474:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(487); goto B487 end else begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B487:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(467); goto B467 end;
  end;
  procedure Routine5;
  label B495, B507, B512, B516, B529, B534, B543, B548;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      495: goto B495;
      507: goto B507;
      512: goto B512;
      516: goto B516;
      529: goto B529;
      534: goto B534;
      543: goto B543;
      548: goto B548;
    else D.Trap('invalid continuation') end;
  B495:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(507); goto B507 end;
  B507:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(548); goto B548 end else begin D.Step(512); goto B512 end;
  B512:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 15;
    begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(534); goto B534 end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 534;
    D.IndirectCall();
    Exit;
  B534:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(516); goto B516 end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(507); goto B507 end;
  B548:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B549;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      549: goto B549;
    else D.Trap('invalid continuation') end;
  B549:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B553, B566, B569, B571, B573, B575, B577, B579, B581, B583, B584, B587, B590;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      553: goto B553;
      566: goto B566;
      569: goto B569;
      571: goto B571;
      573: goto B573;
      575: goto B575;
      577: goto B577;
      579: goto B579;
      581: goto B581;
      583: goto B583;
      584: goto B584;
      587: goto B587;
      590: goto B590;
    else D.Trap('invalid continuation') end;
  B553:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=7));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(583); goto B583 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B569:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B571:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B573:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B575:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B577:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B579:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B581:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B583:
    v1 := D.Argument();
    begin D.Step(584); goto B584 end;
  B584:
    D.Trap('TRAP 69');
    Exit;
  B587:
    D.Trap('TRAP 70');
    Exit;
  B590:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B591;
  var v1, v2: LongInt;
  begin
    case PC of
      591: goto B591;
    else D.Trap('invalid continuation') end;
  B591:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B596, B608, B612, B614, B615, B621, B653, B669, B679, B684, B690;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      596: goto B596;
      608: goto B608;
      612: goto B612;
      614: goto B614;
      615: goto B615;
      621: goto B621;
      653: goto B653;
      669: goto B669;
      679: goto B679;
      684: goto B684;
      690: goto B690;
    else D.Trap('invalid continuation') end;
  B596:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(612); goto B612 end else begin D.Step(608); goto B608 end;
  B608:
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(615); goto B615 end;
  B612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 614;
    D.Enter(9,D.Frame^);
    Exit;
  B614:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 621;
    D.Invoke(D.Target(1),4);
    Exit;
  B621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Take();
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(0);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := v5 and (255);
    v7 := D.Take();
    v8 := LongInt(Cardinal(v7) shl (8 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(Int64(v4)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v10;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) - (1));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := Ord(v12 >= 1);
    if v13=0 then begin D.Step(669); goto B669 end else begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>100) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(653); goto B653 end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Token(0,1);
    D.Words[D.Global(2)] := v1;
    v2 := D.Token(0,18);
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 679;
    D.Enter(14,D.Frame^);
    Exit;
  B679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(690); goto B690 end else begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+4)] := v2;
    begin D.Step(690); goto B690 end;
  B690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B692, B701, B702, B710, B720, B725, B726, B731;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      692: goto B692;
      701: goto B701;
      702: goto B702;
      710: goto B710;
      720: goto B720;
      725: goto B725;
      726: goto B726;
      731: goto B731;
    else D.Trap('invalid continuation') end;
  B692:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(702); goto B702 end else begin D.Step(701); goto B701 end;
  B701:
    D.ReturnFrame();
    Exit;
  B702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 = 5);
    if v4=0 then begin D.Step(720); goto B720 end else begin D.Step(710); goto B710 end;
  B710:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) * (3));
    v5 := LongInt(Int64(3) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(726); goto B726 end;
  B720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v3);
    PC := 725;
    D.Enter(9,D.Frame^);
    Exit;
  B725:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(726); goto B726 end;
  B726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 731;
    D.Invoke(D.Target(1),5);
    Exit;
  B731:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B732, B751, B752, B760, B763, B785, B800, B802, B824, B838, B846, B849, B857, B858, B880, B888, B903, B925, B940, B941, B955;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      732: goto B732;
      751: goto B751;
      752: goto B752;
      760: goto B760;
      763: goto B763;
      785: goto B785;
      800: goto B800;
      802: goto B802;
      824: goto B824;
      838: goto B838;
      846: goto B846;
      849: goto B849;
      857: goto B857;
      858: goto B858;
      880: goto B880;
      888: goto B888;
      903: goto B903;
      925: goto B925;
      940: goto B940;
      941: goto B941;
      955: goto B955;
    else D.Trap('invalid continuation') end;
  B732:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+10;
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(752); goto B752 end else begin D.Step(751); goto B751 end;
  B751:
    D.ReturnFrame();
    Exit;
  B752:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord((v2>=0) and (v2<=7));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(940); goto B940 end else begin D.Step(760); goto B760 end;
  B760:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B763:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := Ord(v9 <> 2147483520);
    if v10=0 then begin D.Step(955); goto B955 end else begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(1);
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(802); goto B802 end;
  B802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := Ord(v9 <> 2147483520);
    if v10=0 then begin D.Step(838); goto B838 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(838); goto B838 end;
  B838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(849); goto B849 end else begin D.Step(846); goto B846 end;
  B846:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 849;
    D.Enter(12,D.Frame^);
    Exit;
  B849:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(802); goto B802 end else begin D.Step(857); goto B857 end;
  B857:
    D.ReturnFrame();
    Exit;
  B858:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Token(0,12);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 880;
    D.Enter(5,D.Frame^);
    Exit;
  B880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Token(0,12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 888;
    D.Enter(5,D.Frame^);
    Exit;
  B888:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B903:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := Ord(v9 <> 2147483520);
    if v10=0 then begin D.Step(955); goto B955 end else begin D.Step(925); goto B925 end;
  B925:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(1);
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B940:
    v1 := D.Argument();
    begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(955); goto B955 end;
  B955:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B956, B979, B980, B988, B991, B995, B996, B1002, B1006, B1009, B1010, B1014, B1017, B1018, B1022, B1026, B1029, B1030, B1033, B1034, B1038, B1042, B1048, B1055, B1056, B1057, B1060;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      956: goto B956;
      979: goto B979;
      980: goto B980;
      988: goto B988;
      991: goto B991;
      995: goto B995;
      996: goto B996;
      1002: goto B1002;
      1006: goto B1006;
      1009: goto B1009;
      1010: goto B1010;
      1014: goto B1014;
      1017: goto B1017;
      1018: goto B1018;
      1022: goto B1022;
      1026: goto B1026;
      1029: goto B1029;
      1030: goto B1030;
      1033: goto B1033;
      1034: goto B1034;
      1038: goto B1038;
      1042: goto B1042;
      1048: goto B1048;
      1055: goto B1055;
      1056: goto B1056;
      1057: goto B1057;
      1060: goto B1060;
    else D.Trap('invalid continuation') end;
  B956:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+18;
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(980); goto B980 end else begin D.Step(979); goto B979 end;
  B979:
    D.ReturnFrame();
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord((v2>=0) and (v2<=7));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1056); goto B1056 end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B991:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 995;
    D.Enter(13,D.Frame^);
    Exit;
  B995:
    D.ReturnFrame();
    Exit;
  B996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 1002;
    D.Enter(11,D.Frame^);
    Exit;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1006;
    D.Enter(2,D.Frame^);
    Exit;
  B1006:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1009;
    D.Enter(11,D.Frame^);
    Exit;
  B1009:
    D.ReturnFrame();
    Exit;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1014;
    D.Enter(2,D.Frame^);
    Exit;
  B1014:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1017;
    D.Enter(11,D.Frame^);
    Exit;
  B1017:
    D.ReturnFrame();
    Exit;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1022;
    D.Enter(2,D.Frame^);
    Exit;
  B1022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 1026;
    D.Enter(2,D.Frame^);
    Exit;
  B1026:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1029;
    D.Enter(11,D.Frame^);
    Exit;
  B1029:
    D.ReturnFrame();
    Exit;
  B1030:
    D.Trap('TRAP 72');
    Exit;
  B1033:
    D.ReturnFrame();
    Exit;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1038); goto B1038 end;
  B1038:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 1042;
    D.Enter(11,D.Frame^);
    Exit;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    PC := 1048;
    D.Enter(11,D.Frame^);
    Exit;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1038); goto B1038 end else begin D.Step(1055); goto B1055 end;
  B1055:
    D.ReturnFrame();
    Exit;
  B1056:
    v1 := D.Argument();
    begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1060;
    D.Enter(11,D.Frame^);
    Exit;
  B1060:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1061, B1073, B1076, B1085, B1094, B1099, B1104, B1106;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1061: goto B1061;
      1073: goto B1073;
      1076: goto B1076;
      1085: goto B1085;
      1094: goto B1094;
      1099: goto B1099;
      1104: goto B1104;
      1106: goto B1106;
    else D.Trap('invalid continuation') end;
  B1061:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 <> 4);
    if v6=0 then begin D.Step(1076); goto B1076 end else begin D.Step(1073); goto B1073 end;
  B1073:
    D.Trap('TRAP 72');
    Exit;
  B1076:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,19);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1085;
    D.Enter(5,D.Frame^);
    Exit;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Token(0,19);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1094;
    D.Enter(5,D.Frame^);
    Exit;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1099;
    D.Enter(2,D.Frame^);
    Exit;
  B1099:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1104;
    D.Enter(2,D.Frame^);
    Exit;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1106;
    D.Enter(11,D.Frame^);
    Exit;
  B1106:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1107, B1122, B1125, B1131, B1137, B1143, B1149, B1150, B1156, B1162, B1163, B1169, B1175, B1176, B1182, B1188, B1189, B1195, B1201, B1202, B1208, B1214, B1215, B1221, B1227, B1233, B1239, B1245, B1246, B1250;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1107: goto B1107;
      1122: goto B1122;
      1125: goto B1125;
      1131: goto B1131;
      1137: goto B1137;
      1143: goto B1143;
      1149: goto B1149;
      1150: goto B1150;
      1156: goto B1156;
      1162: goto B1162;
      1163: goto B1163;
      1169: goto B1169;
      1175: goto B1175;
      1176: goto B1176;
      1182: goto B1182;
      1188: goto B1188;
      1189: goto B1189;
      1195: goto B1195;
      1201: goto B1201;
      1202: goto B1202;
      1208: goto B1208;
      1214: goto B1214;
      1215: goto B1215;
      1221: goto B1221;
      1227: goto B1227;
      1233: goto B1233;
      1239: goto B1239;
      1245: goto B1245;
      1246: goto B1246;
      1250: goto B1250;
    else D.Trap('invalid continuation') end;
  B1107:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+26;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord((v4>=0) and (v4<=7));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1246); goto B1246 end else begin D.Step(1122); goto B1122 end;
  B1122:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1125:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1131;
    D.IndirectCall();
    Exit;
  B1131:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1137;
    D.IndirectCall();
    Exit;
  B1137:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 1143;
    D.IndirectCall();
    Exit;
  B1143:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 1149;
    D.IndirectCall();
    Exit;
  B1149:
    D.ReturnFrame();
    Exit;
  B1150:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    PC := 1156;
    D.IndirectCall();
    Exit;
  B1156:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1162;
    D.IndirectCall();
    Exit;
  B1162:
    D.ReturnFrame();
    Exit;
  B1163:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1169;
    D.IndirectCall();
    Exit;
  B1169:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1175;
    D.IndirectCall();
    Exit;
  B1175:
    D.ReturnFrame();
    Exit;
  B1176:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1182;
    D.IndirectCall();
    Exit;
  B1182:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    PC := 1188;
    D.IndirectCall();
    Exit;
  B1188:
    D.ReturnFrame();
    Exit;
  B1189:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1195;
    D.IndirectCall();
    Exit;
  B1195:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1201;
    D.IndirectCall();
    Exit;
  B1201:
    D.ReturnFrame();
    Exit;
  B1202:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1208;
    D.IndirectCall();
    Exit;
  B1208:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1214;
    D.IndirectCall();
    Exit;
  B1214:
    D.ReturnFrame();
    Exit;
  B1215:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1221;
    D.IndirectCall();
    Exit;
  B1221:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    PC := 1227;
    D.IndirectCall();
    Exit;
  B1227:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1233;
    D.IndirectCall();
    Exit;
  B1233:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 1239;
    D.IndirectCall();
    Exit;
  B1239:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 1245;
    D.IndirectCall();
    Exit;
  B1245:
    D.ReturnFrame();
    Exit;
  B1246:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1250:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1251;
  begin
    case PC of
      1251: goto B1251;
    else D.Trap('invalid continuation') end;
  B1251:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    80..80: Routine1;
    88..120: Routine15;
    125..132: Routine16;
    133..203: Routine3;
    213..270: Routine17;
    276..307: Routine2;
    308..369: Routine4;
    374..447: Routine6;
    448..487: Routine7;
    495..548: Routine5;
    549..549: Routine8;
    553..590: Routine9;
    591..591: Routine18;
    596..690: Routine10;
    692..731: Routine11;
    732..955: Routine12;
    956..1060: Routine19;
    1061..1106: Routine13;
    1107..1250: Routine14;
    1251..1251: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
