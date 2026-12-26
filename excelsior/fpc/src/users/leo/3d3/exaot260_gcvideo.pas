unit ExAot260_gcVideo;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from 3d3/gcVideo.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init260(var Image: TCodeModule);
procedure Run260(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init260(var Image: TCodeModule);
  const DataBytes: array[0..203] of Byte = (
    103,99,86,105,100,101,111,0,15,0,0,0,7,0,0,0,11,0,0,0,3,0,0,0,13,0,0,0,5,0,0,0,
    9,0,0,0,1,0,0,0,14,0,0,0,6,0,0,0,10,0,0,0,2,0,0,0,12,0,0,0,4,0,0,0,
    8,0,0,0,0,0,0,0,189,4,0,0,193,0,0,0,220,0,0,0,206,0,0,0,235,2,0,0,178,2,0,0,
    186,4,0,0,188,4,0,0,84,0,0,0,105,0,0,0,122,0,0,0,140,0,0,0,156,0,0,0,173,0,0,0,
    235,0,0,0,23,1,0,0,145,1,0,0,39,2,0,0,175,3,0,0,133,3,0,0,44,4,0,0,16,0,0,0,
    16,0,0,0,15,0,0,0,16,0,0,0,14,0,0,0,16,0,0,0,13,0,0,0,16,0,0,0,12,0,0,0,
    16,0,0,0,10,0,0,0,5,0,0,0);

  begin with Image do begin
    Name := 'gcVideo'; Path := Name+'.pas';
    Pool := 18; Procs := 21; Code := Procs;
    Multi := 6; Extra := 85;
    Globals := 26; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 6;
    Imports[1].Target := 46;
    Imports[2].Target := 55;
  end end;

procedure Run260(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B84, B90, B95, B100, B103;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      84: goto B84;
      90: goto B90;
      95: goto B95;
      100: goto B100;
      103: goto B103;
    else D.Trap('invalid continuation') end;
  B84:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(103); goto B103 end end else begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(103); goto B103 end end else begin D.Step(95); goto B95 end;
  B95:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(103); goto B103 end end else begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(103); goto B103 end;
  B103:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B105;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      105: goto B105;
    else D.Trap('invalid continuation') end;
  B105:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(0))] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v6,v7,v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B122;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      122: goto B122;
    else D.Trap('invalid continuation') end;
  B122:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+(0))] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v8,v9,v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B140;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      140: goto B140;
    else D.Trap('invalid continuation') end;
  B140:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) - (1));
    D.ForwardWords(v5,v6,v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B156;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      156: goto B156;
    else D.Trap('invalid continuation') end;
  B156:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) - (1));
    D.ForwardWords(v7,v8,v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B173, B180, B186;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      173: goto B173;
      180: goto B180;
      186: goto B186;
    else D.Trap('invalid continuation') end;
  B173:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(8)];
    if v3=0 then begin D.Step(186); goto B186 end else begin D.Step(180); goto B180 end;
  B180:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(180); goto B180 end else begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ForwardWords(v1,v2,v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B193, B197, B201, B202, B205;
  var v1, v2: LongInt;
  begin
    case PC of
      193: goto B193;
      197: goto B197;
      201: goto B201;
      202: goto B202;
      205: goto B205;
    else D.Trap('invalid continuation') end;
  B193:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(202); goto B202 end else begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 201;
    D.Enter(13,D.Frame^);
    Exit;
  B201:
    D.ReturnFrame();
    Exit;
  B202:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 205;
    D.Enter(13,D.Frame^);
    Exit;
  B205:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B206;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      206: goto B206;
    else D.Trap('invalid continuation') end;
  B206:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (1);
    D.Words[D.Global(17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (30);
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    D.Words[D.Global(11)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B220, B222, B232, B234;
  begin
    case PC of
      220: goto B220;
      222: goto B222;
      232: goto B232;
      234: goto B234;
    else D.Trap('invalid continuation') end;
  B220:
    D.ResultWord(0);
    PC := 222;
    D.Enter(1,D.Frame^);
    Exit;
  B222:
    D.ResultWord(2064384);
    D.ResultWord(32768);
    D.ResultWord(0);
    PC := 232;
    D.Enter(12,D.Frame^);
    Exit;
  B232:
    D.ResultWord(1);
    PC := 234;
    D.Enter(1,D.Frame^);
    Exit;
  B234:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B235, B248, B251, B256, B263, B278;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      235: goto B235;
      248: goto B248;
      251: goto B251;
      256: goto B256;
      263: goto B263;
      278: goto B278;
    else D.Trap('invalid continuation') end;
  B235:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+3)] := 2064384;
    v4 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(248); goto B248 end;
  B248:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(278); goto B278 end else begin D.Step(251); goto B251 end;
  B251:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(263); goto B263 end else begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.Graphics(1);
    begin D.Step(263); goto B263 end;
  B263:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (3));
    Inc(D.Words[D.Check(v2)],8192);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and not (1);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(248); goto B248 end;
  B278:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B279, B289, B290, B295, B296, B301, B307, B312, B314, B319, B323, B328, B331, B332, B343, B344, B357, B362, B371, B378, B400;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      279: goto B279;
      289: goto B289;
      290: goto B290;
      295: goto B295;
      296: goto B296;
      301: goto B301;
      307: goto B307;
      312: goto B312;
      314: goto B314;
      319: goto B319;
      323: goto B323;
      328: goto B328;
      331: goto B331;
      332: goto B332;
      343: goto B343;
      344: goto B344;
      357: goto B357;
      362: goto B362;
      371: goto B371;
      378: goto B378;
      400: goto B400;
    else D.Trap('invalid continuation') end;
  B279:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(290); goto B290 end else begin D.Step(289); goto B289 end;
  B289:
    D.ReturnFrame();
    Exit;
  B290:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(296); goto B296 end else begin D.Step(295); goto B295 end;
  B295:
    D.ReturnFrame();
    Exit;
  B296:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(307); goto B307 end else begin D.Step(301); goto B301 end;
  B301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(314); goto B314 end else begin D.Step(312); goto B312 end;
  B312:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(323); goto B323 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(332); goto B332 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 331;
    D.Enter(14,D.Frame^);
    Exit;
  B331:
    D.ReturnFrame();
    Exit;
  B332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v5 <= 0);
    if v6=0 then begin D.Step(344); goto B344 end else begin D.Step(343); goto B343 end;
  B343:
    D.ReturnFrame();
    Exit;
  B344:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+3)] := 2064384;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 3;
    begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(371); goto B371 end else begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(1);
    begin D.Step(378); goto B378 end;
  B371:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(1);
    begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (3));
    Inc(D.Words[D.Check(v2)],8192);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := v3 and not (1);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(357); goto B357 end else begin D.Step(400); goto B400 end;
  B400:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B401, B411, B412, B417, B418, B423, B426, B427, B432, B438, B443, B445, B450, B454, B465, B466, B484, B489, B493, B497, B499, B503, B508, B519, B528, B550;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      401: goto B401;
      411: goto B411;
      412: goto B412;
      417: goto B417;
      418: goto B418;
      423: goto B423;
      426: goto B426;
      427: goto B427;
      432: goto B432;
      438: goto B438;
      443: goto B443;
      445: goto B445;
      450: goto B450;
      454: goto B454;
      465: goto B465;
      466: goto B466;
      484: goto B484;
      489: goto B489;
      493: goto B493;
      497: goto B497;
      499: goto B499;
      503: goto B503;
      508: goto B508;
      519: goto B519;
      528: goto B528;
      550: goto B550;
    else D.Trap('invalid continuation') end;
  B401:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(412); goto B412 end else begin D.Step(411); goto B411 end;
  B411:
    D.ReturnFrame();
    Exit;
  B412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(418); goto B418 end else begin D.Step(417); goto B417 end;
  B417:
    D.ReturnFrame();
    Exit;
  B418:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(427); goto B427 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 426;
    D.Enter(14,D.Frame^);
    Exit;
  B426:
    D.ReturnFrame();
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(438); goto B438 end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(445); goto B445 end else begin D.Step(443); goto B443 end;
  B443:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(454); goto B454 end else begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(466); goto B466 end else begin D.Step(465); goto B465 end;
  B465:
    D.ReturnFrame();
    Exit;
  B466:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(2064384) + (v3));
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Global(17)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(497); goto B497 end else begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(493); goto B493 end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(499); goto B499 end;
  B493:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(499); goto B499 end;
  B497:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(499); goto B499 end;
  B499:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 3;
    begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(519); goto B519 end else begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.Graphics(2);
    begin D.Step(528); goto B528 end;
  B519:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.Graphics(2);
    begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (3));
    Inc(D.Words[D.Check(v2)],8192);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := v3 and not (1);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(503); goto B503 end else begin D.Step(550); goto B550 end;
  B550:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B551, B561, B562, B567, B568, B573, B576, B577, B582, B588, B593, B595, B600, B604, B615, B616, B634, B639, B643, B647, B649, B653, B658, B667, B689;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      551: goto B551;
      561: goto B561;
      562: goto B562;
      567: goto B567;
      568: goto B568;
      573: goto B573;
      576: goto B576;
      577: goto B577;
      582: goto B582;
      588: goto B588;
      593: goto B593;
      595: goto B595;
      600: goto B600;
      604: goto B604;
      615: goto B615;
      616: goto B616;
      634: goto B634;
      639: goto B639;
      643: goto B643;
      647: goto B647;
      649: goto B649;
      653: goto B653;
      658: goto B658;
      667: goto B667;
      689: goto B689;
    else D.Trap('invalid continuation') end;
  B551:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(562); goto B562 end else begin D.Step(561); goto B561 end;
  B561:
    D.ReturnFrame();
    Exit;
  B562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(568); goto B568 end else begin D.Step(567); goto B567 end;
  B567:
    D.ReturnFrame();
    Exit;
  B568:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(577); goto B577 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 576;
    D.Enter(14,D.Frame^);
    Exit;
  B576:
    D.ReturnFrame();
    Exit;
  B577:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(588); goto B588 end else begin D.Step(582); goto B582 end;
  B582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(588); goto B588 end;
  B588:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(595); goto B595 end else begin D.Step(593); goto B593 end;
  B593:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(604); goto B604 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(616); goto B616 end else begin D.Step(615); goto B615 end;
  B615:
    D.ReturnFrame();
    Exit;
  B616:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(2064384) + (v3));
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Global(17)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(647); goto B647 end else begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(643); goto B643 end else begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(649); goto B649 end;
  B643:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(649); goto B649 end;
  B647:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(649); goto B649 end;
  B649:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 3;
    begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(667); goto B667 end else begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.Graphics(2);
    begin D.Step(667); goto B667 end;
  B667:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (3));
    Inc(D.Words[D.Check(v2)],8192);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := v3 and not (1);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(653); goto B653 end else begin D.Step(689); goto B689 end;
  B689:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B690, B699, B700, B705, B706, B721, B746;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      690: goto B690;
      699: goto B699;
      700: goto B700;
      705: goto B705;
      706: goto B706;
      721: goto B721;
      746: goto B746;
    else D.Trap('invalid continuation') end;
  B690:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(700); goto B700 end else begin D.Step(699); goto B699 end;
  B699:
    D.ReturnFrame();
    Exit;
  B700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(706); goto B706 end else begin D.Step(705); goto B705 end;
  B705:
    D.ReturnFrame();
    Exit;
  B706:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(2064384) + (v3));
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(3)];
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.Graphics(2);
    v5 := D.Words[D.Global(9)];
    v6 := LongInt(Int64(v5) + (3));
    Inc(D.Words[D.Check(v6)],8192);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(721); goto B721 end else begin D.Step(746); goto B746 end;
  B746:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B747, B758, B762, B763, B768, B773, B774, B779, B791, B796, B799, B804, B805, B807, B829, B830, B842, B855, B860, B870, B878, B900;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      747: goto B747;
      758: goto B758;
      762: goto B762;
      763: goto B763;
      768: goto B768;
      773: goto B773;
      774: goto B774;
      779: goto B779;
      791: goto B791;
      796: goto B796;
      799: goto B799;
      804: goto B804;
      805: goto B805;
      807: goto B807;
      829: goto B829;
      830: goto B830;
      842: goto B842;
      855: goto B855;
      860: goto B860;
      870: goto B870;
      878: goto B878;
      900: goto B900;
    else D.Trap('invalid continuation') end;
  B747:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(763); goto B763 end else begin D.Step(758); goto B758 end;
  B758:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 762;
    D.Enter(15,D.Frame^);
    Exit;
  B762:
    D.ReturnFrame();
    Exit;
  B763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(774); goto B774 end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 773;
    D.Enter(16,D.Frame^);
    Exit;
  B773:
    D.ReturnFrame();
    Exit;
  B774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(791); goto B791 end else begin D.Step(779); goto B779 end;
  B779:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 796;
    D.Enter(8,D.Frame^);
    Exit;
  B796:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(805); goto B805 end end else begin D.Step(799); goto B799 end;
  B799:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 804;
    D.Enter(8,D.Frame^);
    Exit;
  B804:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Argument();
    if v1=0 then begin D.Step(842); goto B842 end else begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Global(3)];
    v11 := D.Words[D.Global(4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.Graphics(4);
    v12 := D.Argument();
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(830); goto B830 end else begin D.Step(829); goto B829 end;
  B829:
    D.ReturnFrame();
    Exit;
  B830:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(D.Frame^+4)] := v8;
    begin D.Step(842); goto B842 end;
  B842:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+3)] := 2064384;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 3;
    begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(870); goto B870 end else begin D.Step(860); goto B860 end;
  B860:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.Graphics(5);
    begin D.Step(878); goto B878 end;
  B870:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.Graphics(5);
    begin D.Step(878); goto B878 end;
  B878:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (3));
    Inc(D.Words[D.Check(v2)],8192);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := v3 and not (1);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(855); goto B855 end else begin D.Step(900); goto B900 end;
  B900:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B901;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      901: goto B901;
    else D.Trap('invalid continuation') end;
  B901:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Pool()+2;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := D.Pool()+2;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    if (v12<0) or (v12>15) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v10)+(v12))];
    v14 := LongInt(Cardinal(v13) shl (4 and 31));
    v15 := LongInt(Int64(v9) + (v14));
    v16 := D.Pool()+2;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Cardinal(v17) shl (2 and 31));
    if (v18<0) or (v18>15) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v16)+(v18))];
    v20 := LongInt(Cardinal(v19) shl (8 and 31));
    v21 := LongInt(Int64(v15) + (v20));
    D.Words[D.Check(Int64(v2)+(v3))] := v21;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B943, B952, B958, B967, B970, B971, B977, B983, B989, B995, B1001, B1007, B1013, B1019, B1025, B1031, B1037, B1043, B1049, B1055, B1061, B1067;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      943: goto B943;
      952: goto B952;
      958: goto B958;
      967: goto B967;
      970: goto B970;
      971: goto B971;
      977: goto B977;
      983: goto B983;
      989: goto B989;
      995: goto B995;
      1001: goto B1001;
      1007: goto B1007;
      1013: goto B1013;
      1019: goto B1019;
      1025: goto B1025;
      1031: goto B1031;
      1037: goto B1037;
      1043: goto B1043;
      1049: goto B1049;
      1055: goto B1055;
      1061: goto B1061;
      1067: goto B1067;
    else D.Trap('invalid continuation') end;
  B943:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 15;
    begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 958;
    D.Enter(19,D.Frame^);
    Exit;
  B958:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(952); goto B952 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(971); goto B971 end else begin D.Step(970); goto B970 end;
  B970:
    D.ReturnFrame();
    Exit;
  B971:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 977;
    D.Enter(19,D.Frame^);
    Exit;
  B977:
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 983;
    D.Enter(19,D.Frame^);
    Exit;
  B983:
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 989;
    D.Enter(19,D.Frame^);
    Exit;
  B989:
    D.ResultWord(3);
    D.ResultWord(3);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 995;
    D.Enter(19,D.Frame^);
    Exit;
  B995:
    D.ResultWord(4);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1001;
    D.Enter(19,D.Frame^);
    Exit;
  B1001:
    D.ResultWord(5);
    D.ResultWord(0);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 1007;
    D.Enter(19,D.Frame^);
    Exit;
  B1007:
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 1013;
    D.Enter(19,D.Frame^);
    Exit;
  B1013:
    D.ResultWord(7);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 1019;
    D.Enter(19,D.Frame^);
    Exit;
  B1019:
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 1025;
    D.Enter(19,D.Frame^);
    Exit;
  B1025:
    D.ResultWord(9);
    D.ResultWord(0);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 1031;
    D.Enter(19,D.Frame^);
    Exit;
  B1031:
    D.ResultWord(10);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1037;
    D.Enter(19,D.Frame^);
    Exit;
  B1037:
    D.ResultWord(11);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(2);
    PC := 1043;
    D.Enter(19,D.Frame^);
    Exit;
  B1043:
    D.ResultWord(12);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 1049;
    D.Enter(19,D.Frame^);
    Exit;
  B1049:
    D.ResultWord(13);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 1055;
    D.Enter(19,D.Frame^);
    Exit;
  B1055:
    D.ResultWord(14);
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 1061;
    D.Enter(19,D.Frame^);
    Exit;
  B1061:
    D.ResultWord(15);
    D.ResultWord(3);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 1067;
    D.Enter(19,D.Frame^);
    Exit;
  B1067:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1068, B1103, B1113, B1115, B1117, B1120, B1124, B1133, B1135, B1137, B1171, B1177, B1180, B1181, B1193, B1201, B1209;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1068: goto B1068;
      1103: goto B1103;
      1113: goto B1113;
      1115: goto B1115;
      1117: goto B1117;
      1120: goto B1120;
      1124: goto B1124;
      1133: goto B1133;
      1135: goto B1135;
      1137: goto B1137;
      1171: goto B1171;
      1177: goto B1177;
      1180: goto B1180;
      1181: goto B1181;
      1193: goto B1193;
      1201: goto B1201;
      1209: goto B1209;
    else D.Trap('invalid continuation') end;
  B1068:
    D.Reserve(3);
    D.Words[D.Global(4)] := 360;
    D.Words[D.Global(3)] := 480;
    D.Words[D.Global(2)] := 16;
    D.Words[D.Global(5)] := 2031632;
    D.Words[D.Global(7)] := 2031648;
    D.Words[D.Global(6)] := 2031616;
    D.Words[D.Check(D.Frame^+4)] := 20000;
    begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1115); goto B1115 end end else begin D.Step(1113); goto B1113 end;
  B1113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1103); goto B1103 end else begin D.Step(1117); goto B1117 end;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1120); goto B1120 end;
  B1120:
    D.Words[D.Check(D.Frame^+4)] := 20000;
    begin D.Step(1124); goto B1124 end;
  B1124:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1135); goto B1135 end end else begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1135); goto B1135 end;
  B1135:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1137); goto B1137 end;
  B1137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 0);
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Global(10)];
    D.Words[D.Global(9)] := v3;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+2)] := 16;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+3)] := 2064384;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Global(15)];
    D.ResultWord(v11);
    D.ResultWord(15);
    D.ResultWord(1);
    PC := 1171;
    D.Enter(18,D.Frame^);
    Exit;
  B1171:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(0);
    PC := 1177;
    D.Enter(18,D.Frame^);
    Exit;
  B1177:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1180;
    D.Enter(13,D.Frame^);
    Exit;
  B1180:
    PC := 1181;
    D.Enter(2,D.Frame^);
    Exit;
  B1181:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := 267911168;
    v2 := D.Words[D.Global(12)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    PC := 1193;
    D.Enter(10,D.Frame^);
    Exit;
  B1193:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(-1431655766);
    PC := 1201;
    D.Enter(10,D.Frame^);
    Exit;
  B1201:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(1431655765);
    PC := 1209;
    D.Enter(10,D.Frame^);
    Exit;
  B1209:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1210;
  var v1: LongInt;
  begin
    case PC of
      1210: goto B1210;
    else D.Trap('invalid continuation') end;
  B1210:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1212;
  begin
    case PC of
      1212: goto B1212;
    else D.Trap('invalid continuation') end;
  B1212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1213, B1219, B1223, B1224, B1226;
  var v1, v2: LongInt;
  begin
    case PC of
      1213: goto B1213;
      1219: goto B1219;
      1223: goto B1223;
      1224: goto B1224;
      1226: goto B1226;
    else D.Trap('invalid continuation') end;
  B1213:
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    PC := 1219;
    D.Enter(20,D.Frame^);
    Exit;
  B1219:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 1223;
    D.Enter(3,D.Frame^);
    Exit;
  B1223:
    PC := 1224;
    D.Enter(2,D.Frame^);
    Exit;
  B1224:
    D.ResultWord(1);
    PC := 1226;
    D.Enter(1,D.Frame^);
    Exit;
  B1226:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    84..103: Routine8;
    105..105: Routine9;
    122..122: Routine10;
    140..140: Routine11;
    156..156: Routine12;
    173..186: Routine13;
    193..205: Routine1;
    206..206: Routine3;
    220..234: Routine2;
    235..278: Routine14;
    279..400: Routine15;
    401..550: Routine16;
    551..689: Routine17;
    690..746: Routine5;
    747..900: Routine4;
    901..901: Routine19;
    943..1067: Routine18;
    1068..1209: Routine20;
    1210..1210: Routine6;
    1212..1212: Routine7;
    1213..1226: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
