unit ExAot680_TV;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ted/TV.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init680(var Image: TCodeModule);
procedure Run680(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init680(var Image: TCodeModule);
  const DataBytes: array[0..891] of Byte = (
    84,86,0,0,87,40,73,48,41,0,0,0,87,40,73,49,41,0,0,0,87,40,73,50,41,0,0,0,87,40,73,51,
    41,0,0,0,254,0,0,0,6,1,0,0,14,1,0,0,22,1,0,0,87,40,80,48,41,0,0,0,87,40,80,49,
    41,0,0,0,87,40,80,50,41,0,0,0,87,40,80,51,41,0,0,0,87,40,80,52,41,0,0,0,87,40,80,53,
    41,0,0,0,87,40,80,54,41,0,0,0,87,40,80,55,41,0,0,0,51,1,0,0,59,1,0,0,67,1,0,0,
    75,1,0,0,83,1,0,0,91,1,0,0,99,1,0,0,107,1,0,0,87,40,67,41,0,0,0,0,87,40,82,41,
    0,0,0,0,87,40,86,41,0,0,0,0,152,1,0,0,160,1,0,0,168,1,0,0,80,91,44,0,80,91,0,0,
    80,91,0,0,80,40,66,41,0,0,0,0,80,40,69,41,0,0,0,0,86,91,93,0,86,91,44,0,86,91,0,0,
    86,91,0,0,67,91,0,0,87,40,83,91,0,0,0,0,41,86,91,44,0,0,0,0,87,40,83,48,41,0,0,0,
    87,40,83,91,43,48,44,43,48,93,41,86,91,0,0,0,86,91,0,0,86,91,0,0,87,40,83,48,41,0,0,0,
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
    27,91,37,100,80,0,0,0,0,0,0,0,27,91,37,100,88,10,0,0,27,91,37,100,88,0,0,0,53,5,0,0,
    125,5,0,0,89,5,0,0,231,5,0,0,64,64,65,0,59,27,92,27,91,51,50,109,0,0,0,0,74,7,0,0,
    0,7,0,0,230,6,0,0,120,1,0,0,222,0,0,0,35,1,0,0,216,4,0,0,181,1,0,0,190,2,0,0,
    137,3,0,0,156,3,0,0,241,3,0,0,12,5,0,0,184,6,0,0,120,2,0,0,152,2,0,0,183,4,0,0,
    141,0,0,0,88,0,0,0,195,0,0,0,73,4,0,0,127,4,0,0,5,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'TV'; Path := Name+'.pas';
    Pool := 199; Procs := 22; Code := Procs;
    Multi := 1; Extra := 8;
    Globals := 12; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 857;
    Imports[1].Target := 846;
    Imports[2].Target := 856;
    Imports[3].Target := 847;
  end end;

procedure Run680(var PC: Integer; const D: TDirectContext);
  procedure Routine18;
  label B88, B91, B95, B96, B101, B117, B123;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      88: goto B88;
      91: goto B91;
      95: goto B95;
      96: goto B96;
      101: goto B101;
      117: goto B117;
      123: goto B123;
    else D.Trap('invalid continuation') end;
  B88:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(91); goto B91 end;
  B91:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(96); goto B96 end else begin D.Step(95); goto B95 end;
  B95:
    D.ReturnFrame();
    Exit;
  B96:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 10);
    if v2=0 then begin D.Step(117); goto B117 end else begin D.Step(101); goto B101 end;
  B101:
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
  B117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdDiv);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 123;
    D.Enter(18,v3);
    Exit;
  B123:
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
  procedure Routine17;
  label B141, B155, B158, B162, B171, B174, B194;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      141: goto B141;
      155: goto B155;
      158: goto B158;
      162: goto B162;
      171: goto B171;
      174: goto B174;
      194: goto B194;
    else D.Trap('invalid continuation') end;
  B141:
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
    if v5=0 then begin D.Step(158); goto B158 end else begin D.Step(155); goto B155 end;
  B155:
    D.Trap('TRAP 72');
    Exit;
  B158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(171); goto B171 end else begin D.Step(162); goto B162 end;
  B162:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(48);
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(174); goto B174 end;
  B171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 174;
    D.Enter(18,D.Frame^);
    Exit;
  B174:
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
    PC := 194;
    D.Invoke(D.Target(1),4);
    Exit;
  B194:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B195, B204, B209, B211, B216, B221;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      195: goto B195;
      204: goto B204;
      209: goto B209;
      211: goto B211;
      216: goto B216;
      221: goto B221;
    else D.Trap('invalid continuation') end;
  B195:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(211); goto B211 end else begin D.Step(204); goto B204 end;
  B204:
    D.ResultWord(43);
    PC := 209;
    D.Invoke(D.Target(1),2);
    Exit;
  B209:
    begin D.Step(216); goto B216 end;
  B211:
    D.ResultWord(45);
    PC := 216;
    D.Invoke(D.Target(1),2);
    Exit;
  B216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 221;
    D.Enter(17,D.Frame^);
    Exit;
  B221:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B222, B233, B238, B240, B241, B251, B254, B261, B262, B269, B270, B277, B278, B285, B286, B290;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      222: goto B222;
      233: goto B233;
      238: goto B238;
      240: goto B240;
      241: goto B241;
      251: goto B251;
      254: goto B254;
      261: goto B261;
      262: goto B262;
      269: goto B269;
      270: goto B270;
      277: goto B277;
      278: goto B278;
      285: goto B285;
      286: goto B286;
      290: goto B290;
    else D.Trap('invalid continuation') end;
  B222:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+9;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(238); goto B238 end end else begin D.Step(233); goto B233 end;
  B233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),6);
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(238); goto B238 end;
  B238:
    v1 := D.Argument();
    if v1=0 then begin D.Step(241); goto B241 end else begin D.Step(240); goto B240 end;
  B240:
    D.ReturnFrame();
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(4),6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(286); goto B286 end else begin D.Step(251); goto B251 end;
  B251:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B254:
    v1 := D.Pool()+1;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 261;
    D.Invoke(D.Target(1),4);
    Exit;
  B261:
    D.ReturnFrame();
    Exit;
  B262:
    v1 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 269;
    D.Invoke(D.Target(1),4);
    Exit;
  B269:
    D.ReturnFrame();
    Exit;
  B270:
    v1 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 277;
    D.Invoke(D.Target(1),4);
    Exit;
  B277:
    D.ReturnFrame();
    Exit;
  B278:
    v1 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 285;
    D.Invoke(D.Target(1),4);
    Exit;
  B285:
    D.ReturnFrame();
    Exit;
  B286:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B290:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B291, B304, B307, B314, B315, B322, B323, B330, B331, B338, B339, B346, B347, B354, B355, B362, B363, B370, B371, B375;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      291: goto B291;
      304: goto B304;
      307: goto B307;
      314: goto B314;
      315: goto B315;
      322: goto B322;
      323: goto B323;
      330: goto B330;
      331: goto B331;
      338: goto B338;
      339: goto B339;
      346: goto B346;
      347: goto B347;
      354: goto B354;
      355: goto B355;
      362: goto B362;
      363: goto B363;
      370: goto B370;
      371: goto B371;
      375: goto B375;
    else D.Trap('invalid continuation') end;
  B291:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+29;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=7));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(371); goto B371 end else begin D.Step(304); goto B304 end;
  B304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B307:
    v1 := D.Pool()+13;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 314;
    D.Invoke(D.Target(1),4);
    Exit;
  B314:
    D.ReturnFrame();
    Exit;
  B315:
    v1 := D.Pool()+15;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 322;
    D.Invoke(D.Target(1),4);
    Exit;
  B322:
    D.ReturnFrame();
    Exit;
  B323:
    v1 := D.Pool()+17;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 330;
    D.Invoke(D.Target(1),4);
    Exit;
  B330:
    D.ReturnFrame();
    Exit;
  B331:
    v1 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 338;
    D.Invoke(D.Target(1),4);
    Exit;
  B338:
    D.ReturnFrame();
    Exit;
  B339:
    v1 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 346;
    D.Invoke(D.Target(1),4);
    Exit;
  B346:
    D.ReturnFrame();
    Exit;
  B347:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 354;
    D.Invoke(D.Target(1),4);
    Exit;
  B354:
    D.ReturnFrame();
    Exit;
  B355:
    v1 := D.Pool()+25;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 362;
    D.Invoke(D.Target(1),4);
    Exit;
  B362:
    D.ReturnFrame();
    Exit;
  B363:
    v1 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 370;
    D.Invoke(D.Target(1),4);
    Exit;
  B370:
    D.ReturnFrame();
    Exit;
  B371:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B375:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B376, B387, B392, B394, B395, B405, B408, B415, B416, B423, B424, B431, B432, B436;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      376: goto B376;
      387: goto B387;
      392: goto B392;
      394: goto B394;
      395: goto B395;
      405: goto B405;
      408: goto B408;
      415: goto B415;
      416: goto B416;
      423: goto B423;
      424: goto B424;
      431: goto B431;
      432: goto B432;
      436: goto B436;
    else D.Trap('invalid continuation') end;
  B376:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+43;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(392); goto B392 end end else begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),7);
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(392); goto B392 end;
  B392:
    v1 := D.Argument();
    if v1=0 then begin D.Step(395); goto B395 end else begin D.Step(394); goto B394 end;
  B394:
    D.ReturnFrame();
    Exit;
  B395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(4),7)] := v1;
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(432); goto B432 end else begin D.Step(405); goto B405 end;
  B405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B408:
    v1 := D.Pool()+37;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 415;
    D.Invoke(D.Target(1),4);
    Exit;
  B415:
    D.ReturnFrame();
    Exit;
  B416:
    v1 := D.Pool()+39;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 423;
    D.Invoke(D.Target(1),4);
    Exit;
  B423:
    D.ReturnFrame();
    Exit;
  B424:
    v1 := D.Pool()+41;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 431;
    D.Invoke(D.Target(1),4);
    Exit;
  B431:
    D.ReturnFrame();
    Exit;
  B432:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B436:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B437, B446, B451, B454, B457, B462, B467, B470, B473, B477, B482, B485, B487, B488, B493, B500, B508, B517, B519, B530, B532, B537, B544, B552, B559, B561, B566, B568, B575, B583, B590, B592, B597, B605, B614, B616, B627;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      437: goto B437;
      446: goto B446;
      451: goto B451;
      454: goto B454;
      457: goto B457;
      462: goto B462;
      467: goto B467;
      470: goto B470;
      473: goto B473;
      477: goto B477;
      482: goto B482;
      485: goto B485;
      487: goto B487;
      488: goto B488;
      493: goto B493;
      500: goto B500;
      508: goto B508;
      517: goto B517;
      519: goto B519;
      530: goto B530;
      532: goto B532;
      537: goto B537;
      544: goto B544;
      552: goto B552;
      559: goto B559;
      561: goto B561;
      566: goto B566;
      568: goto B568;
      575: goto B575;
      583: goto B583;
      590: goto B590;
      592: goto B592;
      597: goto B597;
      605: goto B605;
      614: goto B614;
      616: goto B616;
      627: goto B627;
    else D.Trap('invalid continuation') end;
  B437:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(0 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(451); goto B451 end end else begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(457); goto B457 end else begin D.Step(454); goto B454 end;
  B454:
    D.Trap('TRAP 72');
    Exit;
  B457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(467); goto B467 end end else begin D.Step(462); goto B462 end;
  B462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(473); goto B473 end else begin D.Step(470); goto B470 end;
  B470:
    D.Trap('TRAP 72');
    Exit;
  B473:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(485); goto B485 end end else begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(488); goto B488 end else begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(485); goto B485 end;
  B485:
    v1 := D.Argument();
    if v1=0 then begin D.Step(488); goto B488 end else begin D.Step(487); goto B487 end;
  B487:
    D.ReturnFrame();
    Exit;
  B488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(532); goto B532 end else begin D.Step(493); goto B493 end;
  B493:
    v1 := D.Pool()+46;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 500;
    D.Invoke(D.Target(1),4);
    Exit;
  B500:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 5);
    if v5=0 then begin D.Step(519); goto B519 end else begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 517;
    D.Enter(19,D.Frame^);
    Exit;
  B517:
    begin D.Step(627); goto B627 end;
  B519:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 530;
    D.Enter(17,D.Frame^);
    Exit;
  B530:
    begin D.Step(627); goto B627 end;
  B532:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(568); goto B568 end else begin D.Step(537); goto B537 end;
  B537:
    v1 := D.Pool()+47;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 544;
    D.Invoke(D.Target(1),4);
    Exit;
  B544:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 10);
    if v5=0 then begin D.Step(561); goto B561 end else begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    D.ResultWord(93);
    PC := 559;
    D.Enter(19,D.Frame^);
    Exit;
  B559:
    begin D.Step(627); goto B627 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(93);
    PC := 566;
    D.Enter(17,D.Frame^);
    Exit;
  B566:
    begin D.Step(627); goto B627 end;
  B568:
    v1 := D.Pool()+48;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 575;
    D.Invoke(D.Target(1),4);
    Exit;
  B575:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 10);
    if v5=0 then begin D.Step(592); goto B592 end else begin D.Step(583); goto B583 end;
  B583:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    D.ResultWord(44);
    PC := 590;
    D.Enter(19,D.Frame^);
    Exit;
  B590:
    begin D.Step(597); goto B597 end;
  B592:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 597;
    D.Enter(17,D.Frame^);
    Exit;
  B597:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 5);
    if v5=0 then begin D.Step(616); goto B616 end else begin D.Step(605); goto B605 end;
  B605:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 614;
    D.Enter(19,D.Frame^);
    Exit;
  B614:
    begin D.Step(627); goto B627 end;
  B616:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 627;
    D.Enter(17,D.Frame^);
    Exit;
  B627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B632, B636, B637, B642, B649, B663;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      632: goto B632;
      636: goto B636;
      637: goto B637;
      642: goto B642;
      649: goto B649;
      663: goto B663;
    else D.Trap('invalid continuation') end;
  B632:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(637); goto B637 end else begin D.Step(636); goto B636 end;
  B636:
    D.ReturnFrame();
    Exit;
  B637:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 < 7);
    if v2=0 then begin D.Step(663); goto B663 end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Pool()+49;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 649;
    D.Invoke(D.Target(1),4);
    Exit;
  B649:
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
    begin D.Step(663); goto B663 end;
  B663:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B664, B668, B669, B674, B681, B701;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      664: goto B664;
      668: goto B668;
      669: goto B669;
      674: goto B674;
      681: goto B681;
      701: goto B701;
    else D.Trap('invalid continuation') end;
  B664:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(669); goto B669 end else begin D.Step(668); goto B668 end;
  B668:
    D.ReturnFrame();
    Exit;
  B669:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(701); goto B701 end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Pool()+51;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 681;
    D.Invoke(D.Target(1),4);
    Exit;
  B681:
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
    begin D.Step(701); goto B701 end;
  B701:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B702, B710, B711, B716, B721, B724, B727, B732, B737, B740, B743, B748, B753, B760, B761, B766, B773, B781, B790, B792, B803, B805, B810, B817, B825, B832, B834, B839, B841, B848, B856, B863, B865, B870, B878, B887, B889, B900;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      702: goto B702;
      710: goto B710;
      711: goto B711;
      716: goto B716;
      721: goto B721;
      724: goto B724;
      727: goto B727;
      732: goto B732;
      737: goto B737;
      740: goto B740;
      743: goto B743;
      748: goto B748;
      753: goto B753;
      760: goto B760;
      761: goto B761;
      766: goto B766;
      773: goto B773;
      781: goto B781;
      790: goto B790;
      792: goto B792;
      803: goto B803;
      805: goto B805;
      810: goto B810;
      817: goto B817;
      825: goto B825;
      832: goto B832;
      834: goto B834;
      839: goto B839;
      841: goto B841;
      848: goto B848;
      856: goto B856;
      863: goto B863;
      865: goto B865;
      870: goto B870;
      878: goto B878;
      887: goto B887;
      889: goto B889;
      900: goto B900;
    else D.Trap('invalid continuation') end;
  B702:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(711); goto B711 end else begin D.Step(710); goto B710 end;
  B710:
    D.ReturnFrame();
    Exit;
  B711:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(0 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(721); goto B721 end end else begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(727); goto B727 end else begin D.Step(724); goto B724 end;
  B724:
    D.Trap('TRAP 72');
    Exit;
  B727:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(737); goto B737 end end else begin D.Step(732); goto B732 end;
  B732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(743); goto B743 end else begin D.Step(740); goto B740 end;
  B740:
    D.Trap('TRAP 72');
    Exit;
  B743:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(761); goto B761 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(761); goto B761 end else begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Pool()+53;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 760;
    D.Invoke(D.Target(1),4);
    Exit;
  B760:
    D.ReturnFrame();
    Exit;
  B761:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(805); goto B805 end else begin D.Step(766); goto B766 end;
  B766:
    v1 := D.Pool()+54;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 773;
    D.Invoke(D.Target(1),4);
    Exit;
  B773:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 5);
    if v5=0 then begin D.Step(792); goto B792 end else begin D.Step(781); goto B781 end;
  B781:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 790;
    D.Enter(19,D.Frame^);
    Exit;
  B790:
    begin D.Step(900); goto B900 end;
  B792:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 803;
    D.Enter(17,D.Frame^);
    Exit;
  B803:
    begin D.Step(900); goto B900 end;
  B805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(841); goto B841 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Pool()+55;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 817;
    D.Invoke(D.Target(1),4);
    Exit;
  B817:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 10);
    if v5=0 then begin D.Step(834); goto B834 end else begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    D.ResultWord(93);
    PC := 832;
    D.Enter(19,D.Frame^);
    Exit;
  B832:
    begin D.Step(900); goto B900 end;
  B834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(93);
    PC := 839;
    D.Enter(17,D.Frame^);
    Exit;
  B839:
    begin D.Step(900); goto B900 end;
  B841:
    v1 := D.Pool()+56;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 848;
    D.Invoke(D.Target(1),4);
    Exit;
  B848:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 10);
    if v5=0 then begin D.Step(865); goto B865 end else begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    D.ResultWord(44);
    PC := 863;
    D.Enter(19,D.Frame^);
    Exit;
  B863:
    begin D.Step(870); goto B870 end;
  B865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 870;
    D.Enter(17,D.Frame^);
    Exit;
  B870:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 5);
    if v5=0 then begin D.Step(889); goto B889 end else begin D.Step(878); goto B878 end;
  B878:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 887;
    D.Enter(19,D.Frame^);
    Exit;
  B887:
    begin D.Step(900); goto B900 end;
  B889:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 900;
    D.Enter(17,D.Frame^);
    Exit;
  B900:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B905, B910, B911, B918, B923;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      905: goto B905;
      910: goto B910;
      911: goto B911;
      918: goto B918;
      923: goto B923;
    else D.Trap('invalid continuation') end;
  B905:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(911); goto B911 end else begin D.Step(910); goto B910 end;
  B910:
    D.ReturnFrame();
    Exit;
  B911:
    v1 := D.Pool()+57;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 918;
    D.Invoke(D.Target(1),4);
    Exit;
  B918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(93);
    PC := 923;
    D.Enter(19,D.Frame^);
    Exit;
  B923:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B924, B932, B933, B940, B948, B955, B957, B962, B969, B977, B986, B988, B999, B1006;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      924: goto B924;
      932: goto B932;
      933: goto B933;
      940: goto B940;
      948: goto B948;
      955: goto B955;
      957: goto B957;
      962: goto B962;
      969: goto B969;
      977: goto B977;
      986: goto B986;
      988: goto B988;
      999: goto B999;
      1006: goto B1006;
    else D.Trap('invalid continuation') end;
  B924:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(933); goto B933 end else begin D.Step(932); goto B932 end;
  B932:
    D.ReturnFrame();
    Exit;
  B933:
    v1 := D.Pool()+58;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 940;
    D.Invoke(D.Target(1),4);
    Exit;
  B940:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 10);
    if v5=0 then begin D.Step(957); goto B957 end else begin D.Step(948); goto B948 end;
  B948:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    D.ResultWord(93);
    PC := 955;
    D.Enter(19,D.Frame^);
    Exit;
  B955:
    begin D.Step(962); goto B962 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(93);
    PC := 962;
    D.Enter(17,D.Frame^);
    Exit;
  B962:
    v1 := D.Pool()+60;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 969;
    D.Invoke(D.Target(1),4);
    Exit;
  B969:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 < 5);
    if v5=0 then begin D.Step(988); goto B988 end else begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 986;
    D.Enter(19,D.Frame^);
    Exit;
  B986:
    begin D.Step(999); goto B999 end;
  B988:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 999;
    D.Enter(17,D.Frame^);
    Exit;
  B999:
    v1 := D.Pool()+62;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1006;
    D.Invoke(D.Target(1),4);
    Exit;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1009, B1014, B1015, B1022, B1028, B1039, B1046, B1051, B1062, B1069, B1074, B1085, B1092;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1009: goto B1009;
      1014: goto B1014;
      1015: goto B1015;
      1022: goto B1022;
      1028: goto B1028;
      1039: goto B1039;
      1046: goto B1046;
      1051: goto B1051;
      1062: goto B1062;
      1069: goto B1069;
      1074: goto B1074;
      1085: goto B1085;
      1092: goto B1092;
    else D.Trap('invalid continuation') end;
  B1009:
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1015); goto B1015 end else begin D.Step(1014); goto B1014 end;
  B1014:
    D.ReturnFrame();
    Exit;
  B1015:
    v1 := D.Pool()+64;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1022;
    D.Invoke(D.Target(1),4);
    Exit;
  B1022:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 1028;
    D.Enter(17,D.Frame^);
    Exit;
  B1028:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 1039;
    D.Enter(17,D.Frame^);
    Exit;
  B1039:
    v1 := D.Pool()+68;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1046;
    D.Invoke(D.Target(1),4);
    Exit;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 1051;
    D.Enter(17,D.Frame^);
    Exit;
  B1051:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 1062;
    D.Enter(17,D.Frame^);
    Exit;
  B1062:
    v1 := D.Pool()+69;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1069;
    D.Invoke(D.Target(1),4);
    Exit;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 1074;
    D.Enter(17,D.Frame^);
    Exit;
  B1074:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    D.ResultWord(93);
    PC := 1085;
    D.Enter(17,D.Frame^);
    Exit;
  B1085:
    v1 := D.Pool()+70;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1092;
    D.Invoke(D.Target(1),4);
    Exit;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1097, B1104, B1111, B1146, B1148, B1150;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1097: goto B1097;
      1104: goto B1104;
      1111: goto B1111;
      1146: goto B1146;
      1148: goto B1148;
      1150: goto B1150;
    else D.Trap('invalid continuation') end;
  B1097:
    D.Reserve(4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1104;
    D.Invoke(D.Target(1),10);
    Exit;
  B1104:
    v1 := D.Pool()+72;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1111;
    D.Invoke(D.Target(1),4);
    Exit;
  B1111:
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
    PC := 1146;
    D.Enter(7,D.Frame^);
    Exit;
  B1146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1148;
    D.Enter(3,D.Frame^);
    Exit;
  B1148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1150;
    D.Enter(4,D.Frame^);
    Exit;
  B1150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1151, B1158, B1166, B1174, B1182, B1190, B1198, B1206;
  var v1: LongInt;
  begin
    case PC of
      1151: goto B1151;
      1158: goto B1158;
      1166: goto B1166;
      1174: goto B1174;
      1182: goto B1182;
      1190: goto B1190;
      1198: goto B1198;
      1206: goto B1206;
    else D.Trap('invalid continuation') end;
  B1151:
    v1 := D.Pool()+73;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1158;
    D.Invoke(D.Target(1),4);
    Exit;
  B1158:
    v1 := D.Pool()+74;
    D.ResultWord(v1);
    D.ResultWord(59);
    PC := 1166;
    D.Invoke(D.Target(1),4);
    Exit;
  B1166:
    v1 := D.Pool()+89;
    D.ResultWord(v1);
    D.ResultWord(55);
    PC := 1174;
    D.Invoke(D.Target(1),4);
    Exit;
  B1174:
    v1 := D.Pool()+103;
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 1182;
    D.Invoke(D.Target(1),4);
    Exit;
  B1182:
    v1 := D.Pool()+109;
    D.ResultWord(v1);
    D.ResultWord(70);
    PC := 1190;
    D.Invoke(D.Target(1),4);
    Exit;
  B1190:
    v1 := D.Pool()+127;
    D.ResultWord(v1);
    D.ResultWord(61);
    PC := 1198;
    D.Invoke(D.Target(1),4);
    Exit;
  B1198:
    v1 := D.Pool()+143;
    D.ResultWord(v1);
    D.ResultWord(64);
    PC := 1206;
    D.Invoke(D.Target(1),4);
    Exit;
  B1206:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1207, B1216, B1217, B1224, B1229, B1234, B1237, B1239;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1207: goto B1207;
      1216: goto B1216;
      1217: goto B1217;
      1224: goto B1224;
      1229: goto B1229;
      1234: goto B1234;
      1237: goto B1237;
      1239: goto B1239;
    else D.Trap('invalid continuation') end;
  B1207:
    D.SaveValues();
    v1 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1217); goto B1217 end else begin D.Step(1216); goto B1216 end;
  B1216:
    D.ReturnFrame();
    Exit;
  B1217:
    v1 := D.Pool()+160;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1224;
    D.Invoke(D.Target(1),4);
    Exit;
  B1224:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1229;
    D.Invoke(D.Target(1),10);
    Exit;
  B1229:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1234;
    D.Invoke(D.Target(1),4);
    Exit;
  B1234:
    PC := 1237;
    D.Invoke(D.Target(1),7);
    Exit;
  B1237:
    PC := 1239;
    D.Enter(20,D.Frame^);
    Exit;
  B1239:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1240, B1245, B1246, B1251, B1256, B1259, B1262, B1269, B1274, B1281;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1240: goto B1240;
      1245: goto B1245;
      1246: goto B1246;
      1251: goto B1251;
      1256: goto B1256;
      1259: goto B1259;
      1262: goto B1262;
      1269: goto B1269;
      1274: goto B1274;
      1281: goto B1281;
    else D.Trap('invalid continuation') end;
  B1240:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1246); goto B1246 end else begin D.Step(1245); goto B1245 end;
  B1245:
    D.ReturnFrame();
    Exit;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1256); goto B1256 end end else begin D.Step(1251); goto B1251 end;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1262); goto B1262 end else begin D.Step(1259); goto B1259 end;
  B1259:
    D.Trap('TRAP 72');
    Exit;
  B1262:
    v1 := D.Pool()+161;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1269;
    D.Invoke(D.Target(1),4);
    Exit;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(41);
    PC := 1274;
    D.Enter(17,D.Frame^);
    Exit;
  B1274:
    v1 := D.Pool()+163;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1281;
    D.Invoke(D.Target(1),4);
    Exit;
  B1281:
    v1 := -(1);
    D.Words[D.ExternalAddress(D.Target(4),6)] := v1;
    v2 := -(1);
    D.Words[D.ExternalAddress(D.Target(4),7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1292, B1308, B1309, B1316, B1323, B1330, B1333, B1358, B1366, B1369, B1394, B1402, B1405, B1423, B1430, B1460, B1471, B1501, B1509, B1511, B1529, B1536, B1561, B1572, B1597, B1605, B1623, B1630, B1657, B1668, B1695, B1705, B1711, B1713, B1717, B1719;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1292: goto B1292;
      1308: goto B1308;
      1309: goto B1309;
      1316: goto B1316;
      1323: goto B1323;
      1330: goto B1330;
      1333: goto B1333;
      1358: goto B1358;
      1366: goto B1366;
      1369: goto B1369;
      1394: goto B1394;
      1402: goto B1402;
      1405: goto B1405;
      1423: goto B1423;
      1430: goto B1430;
      1460: goto B1460;
      1471: goto B1471;
      1501: goto B1501;
      1509: goto B1509;
      1511: goto B1511;
      1529: goto B1529;
      1536: goto B1536;
      1561: goto B1561;
      1572: goto B1572;
      1597: goto B1597;
      1605: goto B1605;
      1623: goto B1623;
      1630: goto B1630;
      1657: goto B1657;
      1668: goto B1668;
      1695: goto B1695;
      1705: goto B1705;
      1711: goto B1711;
      1713: goto B1713;
      1717: goto B1717;
      1719: goto B1719;
    else D.Trap('invalid continuation') end;
  B1292:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+191;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1309); goto B1309 end else begin D.Step(1308); goto B1308 end;
  B1308:
    D.ReturnFrame();
    Exit;
  B1309:
    v1 := D.Pool()+167;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1316;
    D.Invoke(D.Target(1),4);
    Exit;
  B1316:
    v1 := D.Pool()+168;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1323;
    D.Invoke(D.Target(1),4);
    Exit;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1330); goto B1330 end;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1333:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+170;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1358;
    D.Invoke(D.Target(3),1);
    Exit;
  B1358:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1366;
    D.Invoke(D.Target(1),4);
    Exit;
  B1366:
    begin D.Step(1717); goto B1717 end;
  B1369:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+172;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1394;
    D.Invoke(D.Target(3),1);
    Exit;
  B1394:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1402;
    D.Invoke(D.Target(1),4);
    Exit;
  B1402:
    begin D.Step(1717); goto B1717 end;
  B1405:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Pool()+174;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1423;
    D.Invoke(D.Target(3),1);
    Exit;
  B1423:
    D.Release(2);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 19;
    begin D.Step(1430); goto B1430 end;
  B1430:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+175;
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
    PC := 1460;
    D.Invoke(D.Target(3),2);
    Exit;
  B1460:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+178;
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
    PC := 1501;
    D.Invoke(D.Target(3),2);
    Exit;
  B1501:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1509;
    D.Invoke(D.Target(1),4);
    Exit;
  B1509:
    begin D.Step(1717); goto B1717 end;
  B1511:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Pool()+181;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1529;
    D.Invoke(D.Target(3),1);
    Exit;
  B1529:
    D.Release(2);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 19;
    begin D.Step(1536); goto B1536 end;
  B1536:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+182;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1561;
    D.Invoke(D.Target(3),2);
    Exit;
  B1561:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1536); goto B1536 end else begin D.Step(1572); goto B1572 end;
  B1572:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+184;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1597;
    D.Invoke(D.Target(3),2);
    Exit;
  B1597:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1605;
    D.Invoke(D.Target(1),4);
    Exit;
  B1605:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Pool()+186;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1623;
    D.Invoke(D.Target(3),1);
    Exit;
  B1623:
    D.Release(2);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 19;
    begin D.Step(1630); goto B1630 end;
  B1630:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+187;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1657;
    D.Invoke(D.Target(3),2);
    Exit;
  B1657:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1630); goto B1630 end else begin D.Step(1668); goto B1668 end;
  B1668:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+189;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1695;
    D.Invoke(D.Target(3),2);
    Exit;
  B1695:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(79) - (v1));
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 1705;
    D.Invoke(D.Target(1),10);
    Exit;
  B1705:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1711;
    D.Invoke(D.Target(1),4);
    Exit;
  B1711:
    begin D.Step(1717); goto B1717 end;
  B1713:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1717:
    PC := 1719;
    D.Enter(20,D.Frame^);
    Exit;
  B1719:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1720, B1730, B1731, B1749, B1754, B1765;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1720: goto B1720;
      1730: goto B1730;
      1731: goto B1731;
      1749: goto B1749;
      1754: goto B1754;
      1765: goto B1765;
    else D.Trap('invalid continuation') end;
  B1720:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1731); goto B1731 end else begin D.Step(1730); goto B1730 end;
  B1730:
    D.ReturnFrame();
    Exit;
  B1731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+195;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(65) + (v5));
    D.Bytes[D.ByteIndex(v4,2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(3);
    PC := 1749;
    D.Invoke(D.Target(1),4);
    Exit;
  B1749:
    v1 := D.ExternalWord(D.Target(4),7);
    if v1=0 then begin D.Step(1765); goto B1765 end else begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.ExternalWord(D.Target(4),7);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := -(1);
    D.Words[D.ExternalAddress(D.Target(4),7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 1765;
    D.Enter(3,D.Frame^);
    Exit;
  B1765:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1766, B1770, B1771, B1778, B1784, B1788;
  var v1, v2: LongInt;
  begin
    case PC of
      1766: goto B1766;
      1770: goto B1770;
      1771: goto B1771;
      1778: goto B1778;
      1784: goto B1784;
      1788: goto B1788;
    else D.Trap('invalid continuation') end;
  B1766:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1771); goto B1771 end else begin D.Step(1770); goto B1770 end;
  B1770:
    D.ReturnFrame();
    Exit;
  B1771:
    v1 := D.Pool()+196;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1778;
    D.Invoke(D.Target(1),4);
    Exit;
  B1778:
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 1784;
    D.Invoke(D.Target(1),10);
    Exit;
  B1784:
    D.ResultWord(1);
    PC := 1788;
    D.Invoke(D.Target(1),26);
    Exit;
  B1788:
    v1 := D.Argument();
    D.Words[D.Global(4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1792, B1795, B1796, B1858, B1863, B1865;
  var v1: LongInt;
  begin
    case PC of
      1792: goto B1792;
      1795: goto B1795;
      1796: goto B1796;
      1858: goto B1858;
      1863: goto B1863;
      1865: goto B1865;
    else D.Trap('invalid continuation') end;
  B1792:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1796); goto B1796 end else begin D.Step(1795); goto B1795 end;
  B1795:
    D.ReturnFrame();
    Exit;
  B1796:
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
    PC := 1858;
    D.Invoke(D.Target(1),26);
    Exit;
  B1858:
    v1 := D.Argument();
    D.Words[D.Global(4)] := 1;
    PC := 1863;
    D.Enter(20,D.Frame^);
    Exit;
  B1863:
    PC := 1865;
    D.Enter(21,D.Frame^);
    Exit;
  B1865:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1866, B1874;
  var v1: LongInt;
  begin
    case PC of
      1866: goto B1866;
      1874: goto B1874;
    else D.Trap('invalid continuation') end;
  B1866:
    D.Words[D.Global(4)] := 0;
    v1 := D.Token(0,2);
    D.ResultWord(v1);
    PC := 1874;
    D.Invoke(D.Target(2),1);
    Exit;
  B1874:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    88..123: Routine18;
    141..194: Routine17;
    195..221: Routine19;
    222..290: Routine4;
    291..375: Routine5;
    376..436: Routine3;
    437..627: Routine7;
    632..663: Routine14;
    664..701: Routine15;
    702..900: Routine8;
    905..923: Routine9;
    924..1006: Routine10;
    1009..1092: Routine11;
    1097..1150: Routine20;
    1151..1206: Routine21;
    1207..1239: Routine16;
    1240..1281: Routine6;
    1292..1719: Routine12;
    1720..1765: Routine13;
    1766..1788: Routine2;
    1792..1865: Routine1;
    1866..1874: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
