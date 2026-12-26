unit ExAot719_fcTproc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/fcTproc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init719(var Image: TCodeModule);
procedure Run719(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init719(var Image: TCodeModule);
  const DataBytes: array[0..203] of Byte = (
    102,99,84,112,114,111,99,0,154,6,0,0,185,6,0,0,237,6,0,0,123,5,0,0,188,5,0,0,13,6,0,0,
    200,4,0,0,231,4,0,0,69,5,0,0,86,3,0,0,130,3,0,0,223,3,0,0,48,8,0,0,179,7,0,0,
    193,7,0,0,251,7,0,0,2,8,0,0,12,8,0,0,22,8,0,0,32,8,0,0,77,14,0,0,245,13,0,0,
    118,0,0,0,84,0,0,0,231,0,0,0,36,1,0,0,83,1,0,0,123,1,0,0,236,1,0,0,60,2,0,0,
    80,7,0,0,88,7,0,0,136,7,0,0,63,8,0,0,132,9,0,0,6,10,0,0,7,10,0,0,43,10,0,0,
    158,11,0,0,126,12,0,0,161,12,0,0,13,0,0,0,64,0,0,0,10,0,0,0,64,0,0,0,5,0,0,0,
    11,0,0,0,4,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'fcTproc'; Path := Name+'.pas';
    Pool := 22; Procs := 21; Code := Procs;
    Multi := 4; Extra := 150;
    Globals := 28; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 849;
    Imports[1].Target := 710;
    Imports[2].Target := 708;
    Imports[3].Target := 709;
    Imports[4].Target := 720;
    Imports[5].Target := 721;
    Imports[6].Target := 867;
    Imports[7].Target := 492;
    Imports[8].Target := 498;
    Imports[9].Target := 495;
    Imports[10].Target := 718;
  end end;

procedure Run719(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B84, B101, B117;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      84: goto B84;
      101: goto B101;
      117: goto B117;
    else D.Trap('invalid continuation') end;
  B84:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := Ord(v3 <= v7);
    if v8=0 then begin D.Step(117); goto B117 end else begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(101); goto B101 end else begin D.Step(117); goto B117 end;
  B117:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B118, B128, B139, B143, B150, B155, B157, B164, B168, B170, B174, B191, B207, B214, B221, B226, B230;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      118: goto B118;
      128: goto B128;
      139: goto B139;
      143: goto B143;
      150: goto B150;
      155: goto B155;
      157: goto B157;
      164: goto B164;
      168: goto B168;
      170: goto B170;
      174: goto B174;
      191: goto B191;
      207: goto B207;
      214: goto B214;
      221: goto B221;
      226: goto B226;
      230: goto B230;
    else D.Trap('invalid continuation') end;
  B118:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(155); goto B155 end else begin D.Step(139); goto B139 end;
  B139:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(150); goto B150 end else begin D.Step(143); goto B143 end;
  B143:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(157); goto B157 end;
  B155:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(157); goto B157 end;
  B157:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(168); goto B168 end end else begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 255);
    D.ResultWord(v2);
    begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Argument();
    if v1=0 then begin D.Step(128); goto B128 end else begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(221); goto B221 end else begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := Ord(v7 <= v8);
    if v9=0 then begin D.Step(207); goto B207 end else begin D.Step(191); goto B191 end;
  B191:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(191); goto B191 end else begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(4),14);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(230); goto B230 end else begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.ExternalAddress(D.Target(4),14)] := v2;
    D.ReturnFrame();
    Exit;
  B221:
    D.ResultWord(68);
    PC := 226;
    D.Invoke(D.Target(1),9);
    Exit;
  B226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 255;
    begin D.Step(230); goto B230 end;
  B230:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B231, B245, B256, B259, B268, B277, B280;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      231: goto B231;
      245: goto B245;
      256: goto B256;
      259: goto B259;
      268: goto B268;
      277: goto B277;
      280: goto B280;
    else D.Trap('invalid continuation') end;
  B231:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := D.Words[D.Global(14)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(277); goto B277 end else begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(268); goto B268 end else begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 259;
    D.Enter(2,D.Frame^);
    Exit;
  B259:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    D.ReturnFrame();
    Exit;
  B268:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(245); goto B245 end else begin D.Step(277); goto B277 end;
  B277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 280;
    D.Enter(2,D.Frame^);
    Exit;
  B280:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(14);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B292, B306, B318, B321, B329, B338;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      292: goto B292;
      306: goto B306;
      318: goto B318;
      321: goto B321;
      329: goto B329;
      338: goto B338;
    else D.Trap('invalid continuation') end;
  B292:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := D.Words[D.Global(14)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(338); goto B338 end else begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(329); goto B329 end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 321;
    D.Enter(3,D.Frame^);
    Exit;
  B321:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B329:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(306); goto B306 end else begin D.Step(338); goto B338 end;
  B338:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B339, B352, B364, B367, B376;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      339: goto B339;
      352: goto B352;
      364: goto B364;
      367: goto B367;
      376: goto B376;
    else D.Trap('invalid continuation') end;
  B339:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(376); goto B376 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(367); goto B367 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 367;
    D.Enter(3,D.Frame^);
    Exit;
  B367:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(352); goto B352 end else begin D.Step(376); goto B376 end;
  B376:
    D.Words[D.Global(14)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B379, B387, B391, B397, B401, B405, B406, B410, B414, B419, B422, B425, B428, B429, B435, B441, B445, B449, B450, B456, B460, B464, B468, B469, B473, B477, B482, B485, B488, B491;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      379: goto B379;
      387: goto B387;
      391: goto B391;
      397: goto B397;
      401: goto B401;
      405: goto B405;
      406: goto B406;
      410: goto B410;
      414: goto B414;
      419: goto B419;
      422: goto B422;
      425: goto B425;
      428: goto B428;
      429: goto B429;
      435: goto B435;
      441: goto B441;
      445: goto B445;
      449: goto B449;
      450: goto B450;
      456: goto B456;
      460: goto B460;
      464: goto B464;
      468: goto B468;
      469: goto B469;
      473: goto B473;
      477: goto B477;
      482: goto B482;
      485: goto B485;
      488: goto B488;
      491: goto B491;
    else D.Trap('invalid continuation') end;
  B379:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(15)];
    if v4=0 then begin D.Step(429); goto B429 end else begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 391;
    D.Invoke(D.Target(7),33);
    Exit;
  B391:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(406); goto B406 end else begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 401;
    D.Invoke(D.Target(7),40);
    Exit;
  B401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 405;
    D.Invoke(D.Target(7),35);
    Exit;
  B405:
    D.ReturnFrame();
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 410;
    D.Invoke(D.Target(7),40);
    Exit;
  B410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 414;
    D.Invoke(D.Target(7),40);
    Exit;
  B414:
    D.ResultWord(81);
    PC := 419;
    D.Invoke(D.Target(7),9);
    Exit;
  B419:
    PC := 422;
    D.Invoke(D.Target(7),6);
    Exit;
  B422:
    PC := 425;
    D.Invoke(D.Target(7),6);
    Exit;
  B425:
    PC := 428;
    D.Invoke(D.Target(7),6);
    Exit;
  B428:
    D.ReturnFrame();
    Exit;
  B429:
    v1 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    PC := 435;
    D.Invoke(D.Target(7),31);
    Exit;
  B435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(450); goto B450 end else begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 445;
    D.Invoke(D.Target(7),40);
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 449;
    D.Invoke(D.Target(7),35);
    Exit;
  B449:
    D.ReturnFrame();
    Exit;
  B450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(469); goto B469 end else begin D.Step(456); goto B456 end;
  B456:
    D.ResultWord(0);
    PC := 460;
    D.Invoke(D.Target(7),36);
    Exit;
  B460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 464;
    D.Invoke(D.Target(7),40);
    Exit;
  B464:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 468;
    D.Invoke(D.Target(7),35);
    Exit;
  B468:
    D.ReturnFrame();
    Exit;
  B469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 473;
    D.Invoke(D.Target(7),40);
    Exit;
  B473:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 477;
    D.Invoke(D.Target(7),40);
    Exit;
  B477:
    D.ResultWord(81);
    PC := 482;
    D.Invoke(D.Target(7),9);
    Exit;
  B482:
    PC := 485;
    D.Invoke(D.Target(7),6);
    Exit;
  B485:
    PC := 488;
    D.Invoke(D.Target(7),6);
    Exit;
  B488:
    PC := 491;
    D.Invoke(D.Target(7),6);
    Exit;
  B491:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B492, B499, B503, B509, B513, B514, B518, B523, B526, B527, B533, B539, B543, B544, B550, B554, B558, B559, B563, B568, B571;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      492: goto B492;
      499: goto B499;
      503: goto B503;
      509: goto B509;
      513: goto B513;
      514: goto B514;
      518: goto B518;
      523: goto B523;
      526: goto B526;
      527: goto B527;
      533: goto B533;
      539: goto B539;
      543: goto B543;
      544: goto B544;
      550: goto B550;
      554: goto B554;
      558: goto B558;
      559: goto B559;
      563: goto B563;
      568: goto B568;
      571: goto B571;
    else D.Trap('invalid continuation') end;
  B492:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(15)];
    if v3=0 then begin D.Step(527); goto B527 end else begin D.Step(499); goto B499 end;
  B499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 503;
    D.Invoke(D.Target(7),33);
    Exit;
  B503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(514); goto B514 end else begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 513;
    D.Invoke(D.Target(7),37);
    Exit;
  B513:
    D.ReturnFrame();
    Exit;
  B514:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 518;
    D.Invoke(D.Target(7),40);
    Exit;
  B518:
    D.ResultWord(136);
    PC := 523;
    D.Invoke(D.Target(7),9);
    Exit;
  B523:
    PC := 526;
    D.Invoke(D.Target(7),6);
    Exit;
  B526:
    D.ReturnFrame();
    Exit;
  B527:
    v1 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    PC := 533;
    D.Invoke(D.Target(7),31);
    Exit;
  B533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(544); goto B544 end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 543;
    D.Invoke(D.Target(7),37);
    Exit;
  B543:
    D.ReturnFrame();
    Exit;
  B544:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(559); goto B559 end else begin D.Step(550); goto B550 end;
  B550:
    D.ResultWord(0);
    PC := 554;
    D.Invoke(D.Target(7),36);
    Exit;
  B554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 558;
    D.Invoke(D.Target(7),37);
    Exit;
  B558:
    D.ReturnFrame();
    Exit;
  B559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 563;
    D.Invoke(D.Target(7),40);
    Exit;
  B563:
    D.ResultWord(136);
    PC := 568;
    D.Invoke(D.Target(7),9);
    Exit;
  B568:
    PC := 571;
    D.Invoke(D.Target(7),6);
    Exit;
  B571:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B572, B622, B628, B636, B642, B659, B678, B692, B702, B706, B713, B716, B723, B733, B735, B748, B758, B765, B769, B776, B780, B782, B788, B792, B797, B802, B803, B813, B841, B850, B854, B861, B864, B870, B874, B879, B882, B885, B888, B890, B896, B898, B901, B908, B914, B921, B925, B929, B937, B941, B945, B947, B953, B957, B963, B967, B971, B975, B980, B983, B986, B989, B991, B994, B998, B1000, B1006, B1010, B1014, B1018, B1022, B1028, B1032, B1038, B1042, B1046, B1050, B1056, B1060, B1064, B1068, B1073, B1076, B1079, B1081, B1082, B1088, B1093, B1096, B1100, B1102, B1108, B1112, B1116, B1120, B1124;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      572: goto B572;
      622: goto B622;
      628: goto B628;
      636: goto B636;
      642: goto B642;
      659: goto B659;
      678: goto B678;
      692: goto B692;
      702: goto B702;
      706: goto B706;
      713: goto B713;
      716: goto B716;
      723: goto B723;
      733: goto B733;
      735: goto B735;
      748: goto B748;
      758: goto B758;
      765: goto B765;
      769: goto B769;
      776: goto B776;
      780: goto B780;
      782: goto B782;
      788: goto B788;
      792: goto B792;
      797: goto B797;
      802: goto B802;
      803: goto B803;
      813: goto B813;
      841: goto B841;
      850: goto B850;
      854: goto B854;
      861: goto B861;
      864: goto B864;
      870: goto B870;
      874: goto B874;
      879: goto B879;
      882: goto B882;
      885: goto B885;
      888: goto B888;
      890: goto B890;
      896: goto B896;
      898: goto B898;
      901: goto B901;
      908: goto B908;
      914: goto B914;
      921: goto B921;
      925: goto B925;
      929: goto B929;
      937: goto B937;
      941: goto B941;
      945: goto B945;
      947: goto B947;
      953: goto B953;
      957: goto B957;
      963: goto B963;
      967: goto B967;
      971: goto B971;
      975: goto B975;
      980: goto B980;
      983: goto B983;
      986: goto B986;
      989: goto B989;
      991: goto B991;
      994: goto B994;
      998: goto B998;
      1000: goto B1000;
      1006: goto B1006;
      1010: goto B1010;
      1014: goto B1014;
      1018: goto B1018;
      1022: goto B1022;
      1028: goto B1028;
      1032: goto B1032;
      1038: goto B1038;
      1042: goto B1042;
      1046: goto B1046;
      1050: goto B1050;
      1056: goto B1056;
      1060: goto B1060;
      1064: goto B1064;
      1068: goto B1068;
      1073: goto B1073;
      1076: goto B1076;
      1079: goto B1079;
      1081: goto B1081;
      1082: goto B1082;
      1088: goto B1088;
      1093: goto B1093;
      1096: goto B1096;
      1100: goto B1100;
      1102: goto B1102;
      1108: goto B1108;
      1112: goto B1112;
      1116: goto B1116;
      1120: goto B1120;
      1124: goto B1124;
    else D.Trap('invalid continuation') end;
  B572:
    D.Reserve(19);
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := D.Pool()+8;
    D.Words[D.Check(D.Frame^+20)] := v3;
    v4 := D.Pool()+11;
    D.Words[D.Check(D.Frame^+19)] := v4;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+15)] := v6;
    v7 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+16)] := v7;
    v8 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+17)] := v8;
    v9 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+18)] := v9;
    v10 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+11)] := v10;
    begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 1863; Exit end else begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 1836; Exit end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v8);
    PC := 659;
    D.Invoke(D.Target(2),5);
    Exit;
  B659:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v4)+1)] := 3;
    v5 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v7);
    PC := 678;
    D.Invoke(D.Target(2),10);
    Exit;
  B678:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Global(15)];
    if v9=0 then begin D.Step(735); goto B735 end else begin D.Step(692); goto B692 end;
  B692:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 702;
    D.Invoke(D.Target(2),3);
    Exit;
  B702:
    v1 := D.Argument();
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(716); goto B716 end else begin D.Step(706); goto B706 end;
  B706:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(716); goto B716 end else begin D.Step(713); goto B713 end;
  B713:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(758); goto B758 end else begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(2),3)] := v2;
    D.ResultWord(15);
    PC := 733;
    D.Invoke(D.Target(1),11);
    Exit;
  B733:
    begin D.Step(758); goto B758 end;
  B735:
    v1 := D.ExternalWord(D.Target(4),13);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5 <> 5);
    if v6=0 then begin D.Step(758); goto B758 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(2),3)] := v2;
    D.ResultWord(15);
    PC := 758;
    D.Invoke(D.Target(1),11);
    Exit;
  B758:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(769); goto B769 end else begin D.Step(765); goto B765 end;
  B765:
    D.Words[D.Check(D.Frame^+4)] := 3;
    begin D.Step(782); goto B782 end;
  B769:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(780); goto B780 end else begin D.Step(776); goto B776 end;
  B776:
    D.Words[D.Check(D.Frame^+4)] := 2;
    begin D.Step(782); goto B782 end;
  B780:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(782); goto B782 end;
  B782:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1088); goto B1088 end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(813); goto B813 end else begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(803); goto B803 end else begin D.Step(797); goto B797 end;
  B797:
    D.ResultWord(54);
    PC := 802;
    D.Invoke(D.Target(1),9);
    Exit;
  B802:
    D.ReturnFrame();
    Exit;
  B803:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ForwardWords(v1,v2,5);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    if (v4<0) or (v4>7) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(Int64(v5)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v8)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 841;
    D.Invoke(D.Target(10),2);
    Exit;
  B841:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1081); goto B1081 end else begin D.Step(850); goto B850 end;
  B850:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(890); goto B890 end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 864;
    D.Enter(8,D.Frame^);
    Exit;
  B864:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 870;
    D.Invoke(D.Target(7),54);
    Exit;
  B870:
    D.ResultWord(1);
    PC := 874;
    D.Invoke(D.Target(7),40);
    Exit;
  B874:
    D.ResultWord(192);
    PC := 879;
    D.Invoke(D.Target(7),9);
    Exit;
  B879:
    PC := 882;
    D.Invoke(D.Target(7),6);
    Exit;
  B882:
    PC := 885;
    D.Invoke(D.Target(7),6);
    Exit;
  B885:
    PC := 888;
    D.Invoke(D.Target(7),6);
    Exit;
  B888:
    begin D.Step(1082); goto B1082 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 896;
    D.Enter(7,D.Frame^);
    Exit;
  B896:
    begin D.Step(1082); goto B1082 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 901;
    D.Enter(8,D.Frame^);
    Exit;
  B901:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(947); goto B947 end else begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 914;
    D.Invoke(D.Target(7),54);
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 4);
    if v3=0 then begin D.Step(971); goto B971 end else begin D.Step(921); goto B921 end;
  B921:
    D.ResultWord(0);
    PC := 925;
    D.Invoke(D.Target(7),36);
    Exit;
  B925:
    D.ResultWord(4);
    PC := 929;
    D.Invoke(D.Target(7),32);
    Exit;
  B929:
    D.ResultWord(538976288);
    PC := 937;
    D.Invoke(D.Target(7),40);
    Exit;
  B937:
    D.ResultWord(5);
    PC := 941;
    D.Invoke(D.Target(7),32);
    Exit;
  B941:
    D.ResultWord(4);
    PC := 945;
    D.Invoke(D.Target(7),34);
    Exit;
  B945:
    begin D.Step(971); goto B971 end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 953;
    D.Invoke(D.Target(7),40);
    Exit;
  B953:
    D.ResultWord(4);
    PC := 957;
    D.Invoke(D.Target(7),32);
    Exit;
  B957:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 963;
    D.Invoke(D.Target(7),40);
    Exit;
  B963:
    D.ResultWord(5);
    PC := 967;
    D.Invoke(D.Target(7),32);
    Exit;
  B967:
    D.ResultWord(4);
    PC := 971;
    D.Invoke(D.Target(7),34);
    Exit;
  B971:
    D.ResultWord(2);
    PC := 975;
    D.Invoke(D.Target(7),40);
    Exit;
  B975:
    D.ResultWord(192);
    PC := 980;
    D.Invoke(D.Target(7),9);
    Exit;
  B980:
    PC := 983;
    D.Invoke(D.Target(7),6);
    Exit;
  B983:
    PC := 986;
    D.Invoke(D.Target(7),6);
    Exit;
  B986:
    PC := 989;
    D.Invoke(D.Target(7),6);
    Exit;
  B989:
    begin D.Step(1082); goto B1082 end;
  B991:
    v1 := D.Words[D.Global(15)];
    if v1=0 then begin D.Step(1000); goto B1000 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 998;
    D.Invoke(D.Target(7),33);
    Exit;
  B998:
    begin D.Step(1010); goto B1010 end;
  B1000:
    v1 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    PC := 1006;
    D.Invoke(D.Target(7),31);
    Exit;
  B1006:
    D.ResultWord(0);
    PC := 1010;
    D.Invoke(D.Target(7),36);
    Exit;
  B1010:
    D.ResultWord(4);
    PC := 1014;
    D.Invoke(D.Target(7),32);
    Exit;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1018;
    D.Invoke(D.Target(7),40);
    Exit;
  B1018:
    D.ResultWord(5);
    PC := 1022;
    D.Invoke(D.Target(7),32);
    Exit;
  B1022:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1028;
    D.Invoke(D.Target(7),40);
    Exit;
  B1028:
    D.ResultWord(6);
    PC := 1032;
    D.Invoke(D.Target(7),32);
    Exit;
  B1032:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1038;
    D.Invoke(D.Target(7),54);
    Exit;
  B1038:
    D.ResultWord(7);
    PC := 1042;
    D.Invoke(D.Target(7),32);
    Exit;
  B1042:
    D.ResultWord(0);
    PC := 1046;
    D.Invoke(D.Target(7),40);
    Exit;
  B1046:
    D.ResultWord(8);
    PC := 1050;
    D.Invoke(D.Target(7),32);
    Exit;
  B1050:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1056;
    D.Invoke(D.Target(7),40);
    Exit;
  B1056:
    D.ResultWord(9);
    PC := 1060;
    D.Invoke(D.Target(7),32);
    Exit;
  B1060:
    D.ResultWord(4);
    PC := 1064;
    D.Invoke(D.Target(7),34);
    Exit;
  B1064:
    D.ResultWord(7);
    PC := 1068;
    D.Invoke(D.Target(7),34);
    Exit;
  B1068:
    D.ResultWord(2);
    D.ResultWord(10);
    PC := 1073;
    D.Invoke(D.Target(7),41);
    Exit;
  B1073:
    PC := 1076;
    D.Invoke(D.Target(7),6);
    Exit;
  B1076:
    PC := 1079;
    D.Invoke(D.Target(7),6);
    Exit;
  B1079:
    begin D.Step(1082); goto B1082 end;
  B1081:
    v1 := D.Argument();
    begin D.Step(1082); goto B1082 end;
  B1082:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    begin PC := 1830; Exit end;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin PC := 1144; Exit end else begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.Words[D.Global(15)];
    if v1=0 then begin D.Step(1102); goto B1102 end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1100;
    D.Invoke(D.Target(7),33);
    Exit;
  B1100:
    begin D.Step(1112); goto B1112 end;
  B1102:
    v1 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    PC := 1108;
    D.Invoke(D.Target(7),31);
    Exit;
  B1108:
    D.ResultWord(0);
    PC := 1112;
    D.Invoke(D.Target(7),36);
    Exit;
  B1112:
    D.ResultWord(4);
    PC := 1116;
    D.Invoke(D.Target(7),32);
    Exit;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1120;
    D.Invoke(D.Target(7),40);
    Exit;
  B1120:
    D.ResultWord(5);
    PC := 1124;
    D.Invoke(D.Target(7),32);
    Exit;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1130;
    D.Invoke(D.Target(7),40);
    Exit;
  end;
  procedure Routine9_1;
  label B1130, B1134, B1138, B1142, B1144, B1147, B1151, B1157, B1161, B1166, B1171, B1173, B1180, B1183, B1211, B1220, B1224, B1231, B1237, B1241, B1243, B1249, B1253, B1255, B1262, B1269, B1275, B1279, B1283, B1291, B1295, B1297, B1301, B1307, B1311, B1316, B1319, B1322, B1325, B1327, B1333, B1337, B1343, B1347, B1349, B1355, B1359, B1365, B1369, B1371, B1372, B1378, B1384, B1389, B1399, B1403, B1407, B1411, B1415, B1421, B1424, B1428, B1432, B1436, B1440, B1445, B1449, B1454, B1457, B1460, B1466, B1468, B1472, B1476, B1480, B1486, B1490, B1494, B1498, B1503, B1506, B1509, B1512, B1516, B1520, B1525, B1529, B1534, B1537, B1540, B1547, B1549, B1553, B1557, B1564, B1569;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1130: goto B1130;
      1134: goto B1134;
      1138: goto B1138;
      1142: goto B1142;
      1144: goto B1144;
      1147: goto B1147;
      1151: goto B1151;
      1157: goto B1157;
      1161: goto B1161;
      1166: goto B1166;
      1171: goto B1171;
      1173: goto B1173;
      1180: goto B1180;
      1183: goto B1183;
      1211: goto B1211;
      1220: goto B1220;
      1224: goto B1224;
      1231: goto B1231;
      1237: goto B1237;
      1241: goto B1241;
      1243: goto B1243;
      1249: goto B1249;
      1253: goto B1253;
      1255: goto B1255;
      1262: goto B1262;
      1269: goto B1269;
      1275: goto B1275;
      1279: goto B1279;
      1283: goto B1283;
      1291: goto B1291;
      1295: goto B1295;
      1297: goto B1297;
      1301: goto B1301;
      1307: goto B1307;
      1311: goto B1311;
      1316: goto B1316;
      1319: goto B1319;
      1322: goto B1322;
      1325: goto B1325;
      1327: goto B1327;
      1333: goto B1333;
      1337: goto B1337;
      1343: goto B1343;
      1347: goto B1347;
      1349: goto B1349;
      1355: goto B1355;
      1359: goto B1359;
      1365: goto B1365;
      1369: goto B1369;
      1371: goto B1371;
      1372: goto B1372;
      1378: goto B1378;
      1384: goto B1384;
      1389: goto B1389;
      1399: goto B1399;
      1403: goto B1403;
      1407: goto B1407;
      1411: goto B1411;
      1415: goto B1415;
      1421: goto B1421;
      1424: goto B1424;
      1428: goto B1428;
      1432: goto B1432;
      1436: goto B1436;
      1440: goto B1440;
      1445: goto B1445;
      1449: goto B1449;
      1454: goto B1454;
      1457: goto B1457;
      1460: goto B1460;
      1466: goto B1466;
      1468: goto B1468;
      1472: goto B1472;
      1476: goto B1476;
      1480: goto B1480;
      1486: goto B1486;
      1490: goto B1490;
      1494: goto B1494;
      1498: goto B1498;
      1503: goto B1503;
      1506: goto B1506;
      1509: goto B1509;
      1512: goto B1512;
      1516: goto B1516;
      1520: goto B1520;
      1525: goto B1525;
      1529: goto B1529;
      1534: goto B1534;
      1537: goto B1537;
      1540: goto B1540;
      1547: goto B1547;
      1549: goto B1549;
      1553: goto B1553;
      1557: goto B1557;
      1564: goto B1564;
      1569: goto B1569;
    else D.Trap('invalid continuation') end;
  B1130:
    D.ResultWord(6);
    PC := 1134;
    D.Invoke(D.Target(7),32);
    Exit;
  B1134:
    D.ResultWord(0);
    PC := 1138;
    D.Invoke(D.Target(7),40);
    Exit;
  B1138:
    D.ResultWord(8);
    PC := 1142;
    D.Invoke(D.Target(7),32);
    Exit;
  B1142:
    begin D.Step(1151); goto B1151 end;
  B1144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1147;
    D.Enter(8,D.Frame^);
    Exit;
  B1147:
    D.ResultWord(4);
    PC := 1151;
    D.Invoke(D.Target(7),32);
    Exit;
  B1151:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin PC := 1830; Exit end else begin D.Step(1157); goto B1157 end;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1183); goto B1183 end else begin D.Step(1161); goto B1161 end;
  B1161:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1166); goto B1166 end;
  B1166:
    D.ResultWord(54);
    PC := 1171;
    D.Invoke(D.Target(1),9);
    Exit;
  B1171:
    begin D.Step(1180); goto B1180 end;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ForwardWords(v1,v2,5);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    begin D.Step(1180); goto B1180 end;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    if (v4<0) or (v4>7) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(Int64(v5)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v8)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1211;
    D.Invoke(D.Target(10),2);
    Exit;
  B1211:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1371); goto B1371 end else begin D.Step(1220); goto B1220 end;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1224:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1243); goto B1243 end else begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1237;
    D.Invoke(D.Target(7),54);
    Exit;
  B1237:
    D.ResultWord(0);
    PC := 1241;
    D.Invoke(D.Target(7),36);
    Exit;
  B1241:
    begin D.Step(1249); goto B1249 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1249;
    D.Invoke(D.Target(7),40);
    Exit;
  B1249:
    D.ResultWord(6);
    PC := 1253;
    D.Invoke(D.Target(7),32);
    Exit;
  B1253:
    begin D.Step(1372); goto B1372 end;
  B1255:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1327); goto B1327 end else begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 4);
    if v3=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1269); goto B1269 end;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1275;
    D.Invoke(D.Target(7),54);
    Exit;
  B1275:
    D.ResultWord(0);
    PC := 1279;
    D.Invoke(D.Target(7),36);
    Exit;
  B1279:
    D.ResultWord(6);
    PC := 1283;
    D.Invoke(D.Target(7),32);
    Exit;
  B1283:
    D.ResultWord(538976288);
    PC := 1291;
    D.Invoke(D.Target(7),40);
    Exit;
  B1291:
    D.ResultWord(7);
    PC := 1295;
    D.Invoke(D.Target(7),32);
    Exit;
  B1295:
    begin D.Step(1372); goto B1372 end;
  B1297:
    D.ResultWord(6);
    PC := 1301;
    D.Invoke(D.Target(7),34);
    Exit;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1307;
    D.Invoke(D.Target(7),54);
    Exit;
  B1307:
    D.ResultWord(2);
    PC := 1311;
    D.Invoke(D.Target(7),40);
    Exit;
  B1311:
    D.ResultWord(192);
    PC := 1316;
    D.Invoke(D.Target(7),9);
    Exit;
  B1316:
    PC := 1319;
    D.Invoke(D.Target(7),6);
    Exit;
  B1319:
    PC := 1322;
    D.Invoke(D.Target(7),6);
    Exit;
  B1322:
    PC := 1325;
    D.Invoke(D.Target(7),6);
    Exit;
  B1325:
    begin D.Step(1372); goto B1372 end;
  B1327:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1333;
    D.Invoke(D.Target(7),40);
    Exit;
  B1333:
    D.ResultWord(6);
    PC := 1337;
    D.Invoke(D.Target(7),32);
    Exit;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1343;
    D.Invoke(D.Target(7),40);
    Exit;
  B1343:
    D.ResultWord(7);
    PC := 1347;
    D.Invoke(D.Target(7),32);
    Exit;
  B1347:
    begin D.Step(1372); goto B1372 end;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1355;
    D.Invoke(D.Target(7),54);
    Exit;
  B1355:
    D.ResultWord(7);
    PC := 1359;
    D.Invoke(D.Target(7),32);
    Exit;
  B1359:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1365;
    D.Invoke(D.Target(7),40);
    Exit;
  B1365:
    D.ResultWord(9);
    PC := 1369;
    D.Invoke(D.Target(7),32);
    Exit;
  B1369:
    begin D.Step(1372); goto B1372 end;
  B1371:
    v1 := D.Argument();
    begin D.Step(1372); goto B1372 end;
  B1372:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin PC := 1678; Exit end else begin D.Step(1378); goto B1378 end;
  B1378:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin PC := 1678; Exit end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1389;
    D.Invoke(D.Target(5),1);
    Exit;
  B1389:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin PC := 1666; Exit end else begin D.Step(1399); goto B1399 end;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1407;
    D.Invoke(D.Target(7),40);
    Exit;
  B1407:
    D.ResultWord(5);
    PC := 1411;
    D.Invoke(D.Target(7),32);
    Exit;
  B1411:
    D.ResultWord(5);
    PC := 1415;
    D.Invoke(D.Target(7),33);
    Exit;
  B1415:
    D.ResultWord(26);
    D.ResultWord(11);
    PC := 1421;
    D.Invoke(D.Target(7),10);
    Exit;
  B1421:
    PC := 1424;
    D.Invoke(D.Target(7),6);
    Exit;
  B1424:
    D.ResultWord(4);
    PC := 1428;
    D.Invoke(D.Target(7),33);
    Exit;
  B1428:
    D.ResultWord(6);
    PC := 1432;
    D.Invoke(D.Target(7),33);
    Exit;
  B1432:
    D.ResultWord(0);
    PC := 1436;
    D.Invoke(D.Target(7),35);
    Exit;
  B1436:
    D.ResultWord(4);
    PC := 1440;
    D.Invoke(D.Target(7),34);
    Exit;
  B1440:
    D.ResultWord(228);
    PC := 1445;
    D.Invoke(D.Target(7),9);
    Exit;
  B1445:
    D.ResultWord(5);
    PC := 1449;
    D.Invoke(D.Target(7),34);
    Exit;
  B1449:
    D.ResultWord(229);
    PC := 1454;
    D.Invoke(D.Target(7),9);
    Exit;
  B1454:
    PC := 1457;
    D.Invoke(D.Target(7),6);
    Exit;
  B1457:
    PC := 1460;
    D.Invoke(D.Target(7),6);
    Exit;
  B1460:
    D.ResultWord(31);
    D.ResultWord(14);
    PC := 1466;
    D.Invoke(D.Target(7),10);
    Exit;
  B1466:
    begin PC := 1667; Exit end;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1472;
    D.Invoke(D.Target(7),40);
    Exit;
  B1472:
    D.ResultWord(5);
    PC := 1476;
    D.Invoke(D.Target(7),32);
    Exit;
  B1476:
    D.ResultWord(5);
    PC := 1480;
    D.Invoke(D.Target(7),33);
    Exit;
  B1480:
    D.ResultWord(26);
    D.ResultWord(14);
    PC := 1486;
    D.Invoke(D.Target(7),10);
    Exit;
  B1486:
    D.ResultWord(4);
    PC := 1490;
    D.Invoke(D.Target(7),33);
    Exit;
  B1490:
    D.ResultWord(6);
    PC := 1494;
    D.Invoke(D.Target(7),34);
    Exit;
  B1494:
    D.ResultWord(2);
    PC := 1498;
    D.Invoke(D.Target(7),40);
    Exit;
  B1498:
    D.ResultWord(192);
    PC := 1503;
    D.Invoke(D.Target(7),9);
    Exit;
  B1503:
    PC := 1506;
    D.Invoke(D.Target(7),6);
    Exit;
  B1506:
    PC := 1509;
    D.Invoke(D.Target(7),6);
    Exit;
  B1509:
    PC := 1512;
    D.Invoke(D.Target(7),6);
    Exit;
  B1512:
    D.ResultWord(4);
    PC := 1516;
    D.Invoke(D.Target(7),34);
    Exit;
  B1516:
    D.ResultWord(2);
    PC := 1520;
    D.Invoke(D.Target(7),40);
    Exit;
  B1520:
    D.ResultWord(230);
    PC := 1525;
    D.Invoke(D.Target(7),9);
    Exit;
  B1525:
    D.ResultWord(5);
    PC := 1529;
    D.Invoke(D.Target(7),34);
    Exit;
  B1529:
    D.ResultWord(229);
    PC := 1534;
    D.Invoke(D.Target(7),9);
    Exit;
  B1534:
    PC := 1537;
    D.Invoke(D.Target(7),6);
    Exit;
  B1537:
    PC := 1540;
    D.Invoke(D.Target(7),6);
    Exit;
  B1540:
    D.ResultWord(31);
    D.ResultWord(17);
    PC := 1547;
    D.Invoke(D.Target(7),10);
    Exit;
  B1547:
    begin PC := 1667; Exit end;
  B1549:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1553;
    D.Invoke(D.Target(7),40);
    Exit;
  B1553:
    D.ResultWord(10);
    PC := 1557;
    D.Invoke(D.Target(7),32);
    Exit;
  B1557:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 15);
    if v3=0 then begin D.Step(1569); goto B1569 end else begin D.Step(1564); goto B1564 end;
  B1564:
    D.Words[D.Check(D.Frame^+10)] := 16;
    begin PC := 1594; Exit end;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 255);
    if v3=0 then begin PC := 1582; Exit end else begin PC := 1577; Exit end;
  end;
  procedure Routine9_2;
  label B1577, B1582, B1591, B1594, B1598, B1604, B1607, B1611, B1615, B1620, B1623, B1626, B1630, B1636, B1641, B1645, B1650, B1653, B1656, B1664, B1666, B1667, B1678, B1686, B1690, B1694, B1698, B1702, B1707, B1711, B1716, B1719, B1721, B1725, B1729, B1733, B1738, B1741, B1744, B1747, B1752, B1756, B1760, B1765, B1768, B1771, B1773, B1777, B1781, B1786, B1789, B1792, B1797, B1801, B1807, B1812, B1815, B1818, B1820, B1821, B1830, B1836, B1839, B1842, B1844, B1847, B1852, B1857, B1863, B1868, B1871;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1577: goto B1577;
      1582: goto B1582;
      1591: goto B1591;
      1594: goto B1594;
      1598: goto B1598;
      1604: goto B1604;
      1607: goto B1607;
      1611: goto B1611;
      1615: goto B1615;
      1620: goto B1620;
      1623: goto B1623;
      1626: goto B1626;
      1630: goto B1630;
      1636: goto B1636;
      1641: goto B1641;
      1645: goto B1645;
      1650: goto B1650;
      1653: goto B1653;
      1656: goto B1656;
      1664: goto B1664;
      1666: goto B1666;
      1667: goto B1667;
      1678: goto B1678;
      1686: goto B1686;
      1690: goto B1690;
      1694: goto B1694;
      1698: goto B1698;
      1702: goto B1702;
      1707: goto B1707;
      1711: goto B1711;
      1716: goto B1716;
      1719: goto B1719;
      1721: goto B1721;
      1725: goto B1725;
      1729: goto B1729;
      1733: goto B1733;
      1738: goto B1738;
      1741: goto B1741;
      1744: goto B1744;
      1747: goto B1747;
      1752: goto B1752;
      1756: goto B1756;
      1760: goto B1760;
      1765: goto B1765;
      1768: goto B1768;
      1771: goto B1771;
      1773: goto B1773;
      1777: goto B1777;
      1781: goto B1781;
      1786: goto B1786;
      1789: goto B1789;
      1792: goto B1792;
      1797: goto B1797;
      1801: goto B1801;
      1807: goto B1807;
      1812: goto B1812;
      1815: goto B1815;
      1818: goto B1818;
      1820: goto B1820;
      1821: goto B1821;
      1830: goto B1830;
      1836: goto B1836;
      1839: goto B1839;
      1842: goto B1842;
      1844: goto B1844;
      1847: goto B1847;
      1852: goto B1852;
      1857: goto B1857;
      1863: goto B1863;
      1868: goto B1868;
      1871: goto B1871;
    else D.Trap('invalid continuation') end;
  B1577:
    D.Words[D.Check(D.Frame^+10)] := 17;
    begin D.Step(1594); goto B1594 end;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 65535);
    if v3=0 then begin D.Step(1594); goto B1594 end else begin D.Step(1591); goto B1591 end;
  B1591:
    D.Words[D.Check(D.Frame^+10)] := 18;
    begin D.Step(1594); goto B1594 end;
  B1594:
    D.ResultWord(10);
    PC := 1598;
    D.Invoke(D.Target(7),33);
    Exit;
  B1598:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(26);
    D.ResultWord(v1);
    PC := 1604;
    D.Invoke(D.Target(7),10);
    Exit;
  B1604:
    PC := 1607;
    D.Invoke(D.Target(7),6);
    Exit;
  B1607:
    D.ResultWord(4);
    PC := 1611;
    D.Invoke(D.Target(7),34);
    Exit;
  B1611:
    D.ResultWord(7);
    PC := 1615;
    D.Invoke(D.Target(7),34);
    Exit;
  B1615:
    D.ResultWord(2);
    D.ResultWord(10);
    PC := 1620;
    D.Invoke(D.Target(7),41);
    Exit;
  B1620:
    PC := 1623;
    D.Invoke(D.Target(7),6);
    Exit;
  B1623:
    PC := 1626;
    D.Invoke(D.Target(7),6);
    Exit;
  B1626:
    D.ResultWord(5);
    PC := 1630;
    D.Invoke(D.Target(7),34);
    Exit;
  B1630:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1636;
    D.Invoke(D.Target(7),40);
    Exit;
  B1636:
    D.ResultWord(230);
    PC := 1641;
    D.Invoke(D.Target(7),9);
    Exit;
  B1641:
    D.ResultWord(10);
    PC := 1645;
    D.Invoke(D.Target(7),34);
    Exit;
  B1645:
    D.ResultWord(229);
    PC := 1650;
    D.Invoke(D.Target(7),9);
    Exit;
  B1650:
    PC := 1653;
    D.Invoke(D.Target(7),6);
    Exit;
  B1653:
    PC := 1656;
    D.Invoke(D.Target(7),6);
    Exit;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 1664;
    D.Invoke(D.Target(7),10);
    Exit;
  B1664:
    begin D.Step(1667); goto B1667 end;
  B1666:
    v1 := D.Argument();
    begin D.Step(1667); goto B1667 end;
  B1667:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v3)],v4);
    begin PC := 1151; Exit end;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=2));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1820); goto B1820 end else begin D.Step(1686); goto B1686 end;
  B1686:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1690:
    D.ResultWord(4);
    PC := 1694;
    D.Invoke(D.Target(7),33);
    Exit;
  B1694:
    D.ResultWord(6);
    PC := 1698;
    D.Invoke(D.Target(7),33);
    Exit;
  B1698:
    D.ResultWord(0);
    PC := 1702;
    D.Invoke(D.Target(7),35);
    Exit;
  B1702:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1707); goto B1707 end;
  B1707:
    D.ResultWord(4);
    PC := 1711;
    D.Invoke(D.Target(7),34);
    Exit;
  B1711:
    D.ResultWord(228);
    PC := 1716;
    D.Invoke(D.Target(7),9);
    Exit;
  B1716:
    PC := 1719;
    D.Invoke(D.Target(7),6);
    Exit;
  B1719:
    begin D.Step(1821); goto B1821 end;
  B1721:
    D.ResultWord(4);
    PC := 1725;
    D.Invoke(D.Target(7),33);
    Exit;
  B1725:
    D.ResultWord(6);
    PC := 1729;
    D.Invoke(D.Target(7),34);
    Exit;
  B1729:
    D.ResultWord(2);
    PC := 1733;
    D.Invoke(D.Target(7),40);
    Exit;
  B1733:
    D.ResultWord(192);
    PC := 1738;
    D.Invoke(D.Target(7),9);
    Exit;
  B1738:
    PC := 1741;
    D.Invoke(D.Target(7),6);
    Exit;
  B1741:
    PC := 1744;
    D.Invoke(D.Target(7),6);
    Exit;
  B1744:
    PC := 1747;
    D.Invoke(D.Target(7),6);
    Exit;
  B1747:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1752); goto B1752 end;
  B1752:
    D.ResultWord(4);
    PC := 1756;
    D.Invoke(D.Target(7),34);
    Exit;
  B1756:
    D.ResultWord(2);
    PC := 1760;
    D.Invoke(D.Target(7),40);
    Exit;
  B1760:
    D.ResultWord(230);
    PC := 1765;
    D.Invoke(D.Target(7),9);
    Exit;
  B1765:
    PC := 1768;
    D.Invoke(D.Target(7),6);
    Exit;
  B1768:
    PC := 1771;
    D.Invoke(D.Target(7),6);
    Exit;
  B1771:
    begin D.Step(1821); goto B1821 end;
  B1773:
    D.ResultWord(4);
    PC := 1777;
    D.Invoke(D.Target(7),34);
    Exit;
  B1777:
    D.ResultWord(7);
    PC := 1781;
    D.Invoke(D.Target(7),34);
    Exit;
  B1781:
    D.ResultWord(2);
    D.ResultWord(10);
    PC := 1786;
    D.Invoke(D.Target(7),41);
    Exit;
  B1786:
    PC := 1789;
    D.Invoke(D.Target(7),6);
    Exit;
  B1789:
    PC := 1792;
    D.Invoke(D.Target(7),6);
    Exit;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1797); goto B1797 end;
  B1797:
    D.ResultWord(5);
    PC := 1801;
    D.Invoke(D.Target(7),34);
    Exit;
  B1801:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1807;
    D.Invoke(D.Target(7),40);
    Exit;
  B1807:
    D.ResultWord(230);
    PC := 1812;
    D.Invoke(D.Target(7),9);
    Exit;
  B1812:
    PC := 1815;
    D.Invoke(D.Target(7),6);
    Exit;
  B1815:
    PC := 1818;
    D.Invoke(D.Target(7),6);
    Exit;
  B1818:
    begin D.Step(1821); goto B1821 end;
  B1820:
    v1 := D.Argument();
    begin D.Step(1821); goto B1821 end;
  B1821:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v2)],1);
    begin PC := 1151; Exit end;
  B1830:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin PC := 636; Exit end;
  B1836:
    v1 := D.Words[D.Global(15)];
    if v1=0 then begin D.Step(1844); goto B1844 end else begin D.Step(1839); goto B1839 end;
  B1839:
    PC := 1842;
    D.Invoke(D.Target(7),43);
    Exit;
  B1842:
    begin D.Step(1847); goto B1847 end;
  B1844:
    PC := 1847;
    D.Invoke(D.Target(7),44);
    Exit;
  B1847:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1857); goto B1857 end else begin D.Step(1852); goto B1852 end;
  B1852:
    D.ResultWord(54);
    PC := 1857;
    D.Invoke(D.Target(1),9);
    Exit;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin PC := 622; Exit end;
  B1863:
    v1 := D.ExternalWord(D.Target(1),10);
    if v1=0 then begin D.Step(1871); goto B1871 end else begin D.Step(1868); goto B1868 end;
  B1868:
    PC := 1871;
    D.Invoke(D.Target(1),14);
    Exit;
  B1871:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1872, B1879;
  var v1, v2: LongInt;
  begin
    case PC of
      1872: goto B1872;
      1879: goto B1879;
    else D.Trap('invalid continuation') end;
  B1872:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := Ord(v1 = 1);
    D.Words[D.Global(15)] := v2;
    PC := 1879;
    D.Enter(9,D.Frame^);
    Exit;
  B1879:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1880, B1890, B1896, B1900, B1904, B1905, B1909, B1913, B1918, B1921, B1924, B1927;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1880: goto B1880;
      1890: goto B1890;
      1896: goto B1896;
      1900: goto B1900;
      1904: goto B1904;
      1905: goto B1905;
      1909: goto B1909;
      1913: goto B1913;
      1918: goto B1918;
      1921: goto B1921;
      1924: goto B1924;
      1927: goto B1927;
    else D.Trap('invalid continuation') end;
  B1880:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(4),12);
    D.ResultWord(v3);
    PC := 1890;
    D.Invoke(D.Target(7),33);
    Exit;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1905); goto B1905 end else begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1900;
    D.Invoke(D.Target(7),40);
    Exit;
  B1900:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1904;
    D.Invoke(D.Target(7),35);
    Exit;
  B1904:
    D.ReturnFrame();
    Exit;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1909;
    D.Invoke(D.Target(7),40);
    Exit;
  B1909:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1913;
    D.Invoke(D.Target(7),40);
    Exit;
  B1913:
    D.ResultWord(81);
    PC := 1918;
    D.Invoke(D.Target(7),9);
    Exit;
  B1918:
    PC := 1921;
    D.Invoke(D.Target(7),6);
    Exit;
  B1921:
    PC := 1924;
    D.Invoke(D.Target(7),6);
    Exit;
  B1924:
    PC := 1927;
    D.Invoke(D.Target(7),6);
    Exit;
  B1927:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1928, B1951, B1955, B1966, B1969, B1971, B1983, B1985, B2000, B2005, B2007, B2016, B2022, B2028, B2037, B2041, B2043, B2048, B2050, B2055, B2058, B2060, B2065, B2068, B2070, B2075, B2078, B2080, B2085, B2088, B2090, B2091, B2096, B2101, B2104, B2107, B2110;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1928: goto B1928;
      1951: goto B1951;
      1955: goto B1955;
      1966: goto B1966;
      1969: goto B1969;
      1971: goto B1971;
      1983: goto B1983;
      1985: goto B1985;
      2000: goto B2000;
      2005: goto B2005;
      2007: goto B2007;
      2016: goto B2016;
      2022: goto B2022;
      2028: goto B2028;
      2037: goto B2037;
      2041: goto B2041;
      2043: goto B2043;
      2048: goto B2048;
      2050: goto B2050;
      2055: goto B2055;
      2058: goto B2058;
      2060: goto B2060;
      2065: goto B2065;
      2068: goto B2068;
      2070: goto B2070;
      2075: goto B2075;
      2078: goto B2078;
      2080: goto B2080;
      2085: goto B2085;
      2088: goto B2088;
      2090: goto B2090;
      2091: goto B2091;
      2096: goto B2096;
      2101: goto B2101;
      2104: goto B2104;
      2107: goto B2107;
      2110: goto B2110;
    else D.Trap('invalid continuation') end;
  B1928:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+14;
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v6 := D.ExternalWord(D.Target(4),12);
    D.ResultWord(v6);
    PC := 1951;
    D.Invoke(D.Target(7),33);
    Exit;
  B1951:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1955;
    D.Invoke(D.Target(7),40);
    Exit;
  B1955:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord((v3>=0) and (v3<=7));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2090); goto B2090 end else begin D.Step(1966); goto B1966 end;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1969:
    begin D.Step(2096); goto B2096 end;
  B1971:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    PC := 1983;
    D.Invoke(D.Target(7),40);
    Exit;
  B1983:
    begin D.Step(2091); goto B2091 end;
  B1985:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    PC := 2000;
    D.Invoke(D.Target(2),5);
    Exit;
  B2000:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2005;
    D.Invoke(D.Target(2),10);
    Exit;
  B2005:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2016); goto B2016 end else begin D.Step(2007); goto B2007 end;
  B2007:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(2),3)] := v2;
    D.ResultWord(13);
    PC := 2016;
    D.Invoke(D.Target(1),11);
    Exit;
  B2016:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(2037); goto B2037 end else begin D.Step(2022); goto B2022 end;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(2037); goto B2037 end else begin D.Step(2028); goto B2028 end;
  B2028:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(2),3)] := v2;
    D.ResultWord(14);
    PC := 2037;
    D.Invoke(D.Target(1),11);
    Exit;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2041;
    D.Invoke(D.Target(8),7);
    Exit;
  B2041:
    begin D.Step(2091); goto B2091 end;
  B2043:
    D.ResultWord(167);
    PC := 2048;
    D.Invoke(D.Target(7),9);
    Exit;
  B2048:
    begin D.Step(2091); goto B2091 end;
  B2050:
    D.ResultWord(136);
    PC := 2055;
    D.Invoke(D.Target(7),9);
    Exit;
  B2055:
    PC := 2058;
    D.Invoke(D.Target(7),6);
    Exit;
  B2058:
    begin D.Step(2091); goto B2091 end;
  B2060:
    D.ResultWord(137);
    PC := 2065;
    D.Invoke(D.Target(7),9);
    Exit;
  B2065:
    PC := 2068;
    D.Invoke(D.Target(7),6);
    Exit;
  B2068:
    begin D.Step(2091); goto B2091 end;
  B2070:
    D.ResultWord(138);
    PC := 2075;
    D.Invoke(D.Target(7),9);
    Exit;
  B2075:
    PC := 2078;
    D.Invoke(D.Target(7),6);
    Exit;
  B2078:
    begin D.Step(2091); goto B2091 end;
  B2080:
    D.ResultWord(139);
    PC := 2085;
    D.Invoke(D.Target(7),9);
    Exit;
  B2085:
    PC := 2088;
    D.Invoke(D.Target(7),6);
    Exit;
  B2088:
    begin D.Step(2091); goto B2091 end;
  B2090:
    v1 := D.Argument();
    begin D.Step(2091); goto B2091 end;
  B2091:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1955); goto B1955 end;
  B2096:
    D.ResultWord(81);
    PC := 2101;
    D.Invoke(D.Target(7),9);
    Exit;
  B2101:
    PC := 2104;
    D.Invoke(D.Target(7),6);
    Exit;
  B2104:
    PC := 2107;
    D.Invoke(D.Target(7),6);
    Exit;
  B2107:
    PC := 2110;
    D.Invoke(D.Target(7),6);
    Exit;
  B2110:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2111, B2148, B2164, B2173, B2185, B2190, B2194, B2203, B2217, B2222, B2228, B2237, B2246, B2252, B2257, B2262, B2266, B2270, B2275, B2278, B2282, B2287, B2293, B2302, B2314, B2319, B2325, B2334, B2346, B2351, B2357, B2366, B2378, B2381, B2390, B2396, B2400, B2405, B2408, B2415, B2420, B2424, B2427, B2432, B2435;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2111: goto B2111;
      2148: goto B2148;
      2164: goto B2164;
      2173: goto B2173;
      2185: goto B2185;
      2190: goto B2190;
      2194: goto B2194;
      2203: goto B2203;
      2217: goto B2217;
      2222: goto B2222;
      2228: goto B2228;
      2237: goto B2237;
      2246: goto B2246;
      2252: goto B2252;
      2257: goto B2257;
      2262: goto B2262;
      2266: goto B2266;
      2270: goto B2270;
      2275: goto B2275;
      2278: goto B2278;
      2282: goto B2282;
      2287: goto B2287;
      2293: goto B2293;
      2302: goto B2302;
      2314: goto B2314;
      2319: goto B2319;
      2325: goto B2325;
      2334: goto B2334;
      2346: goto B2346;
      2351: goto B2351;
      2357: goto B2357;
      2366: goto B2366;
      2378: goto B2378;
      2381: goto B2381;
      2390: goto B2390;
      2396: goto B2396;
      2400: goto B2400;
      2405: goto B2405;
      2408: goto B2408;
      2415: goto B2415;
      2420: goto B2420;
      2424: goto B2424;
      2427: goto B2427;
      2432: goto B2432;
      2435: goto B2435;
    else D.Trap('invalid continuation') end;
  B2111:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := LongInt(Int64(v11) * (3));
    D.ForwardWords(v8,v9,v12);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    v15 := LongInt(Int64(v14) - (1));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := Ord(v15 >= 0);
    if v16=0 then begin D.Step(2390); goto B2390 end else begin D.Step(2148); goto B2148 end;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(2190); goto B2190 end else begin D.Step(2164); goto B2164 end;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 2173;
    D.Enter(11,D.Frame^);
    Exit;
  B2173:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 2185;
    D.Enter(11,D.Frame^);
    Exit;
  B2185:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2381); goto B2381 end;
  B2190:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2222); goto B2222 end else begin D.Step(2194); goto B2194 end;
  B2194:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 2203;
    D.Enter(11,D.Frame^);
    Exit;
  B2203:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 2217;
    D.Enter(11,D.Frame^);
    Exit;
  B2217:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2381); goto B2381 end;
  B2222:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2287); goto B2287 end else begin D.Step(2228); goto B2228 end;
  B2228:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 2237;
    D.Enter(12,D.Frame^);
    Exit;
  B2237:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(4),12);
    D.ResultWord(v2);
    PC := 2246;
    D.Invoke(D.Target(7),33);
    Exit;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 2252;
    D.Invoke(D.Target(7),40);
    Exit;
  B2252:
    D.ResultWord(136);
    PC := 2257;
    D.Invoke(D.Target(7),9);
    Exit;
  B2257:
    D.ResultWord(181);
    PC := 2262;
    D.Invoke(D.Target(7),9);
    Exit;
  B2262:
    D.ResultWord(0);
    PC := 2266;
    D.Invoke(D.Target(7),36);
    Exit;
  B2266:
    D.ResultWord(1);
    PC := 2270;
    D.Invoke(D.Target(7),40);
    Exit;
  B2270:
    D.ResultWord(137);
    PC := 2275;
    D.Invoke(D.Target(7),9);
    Exit;
  B2275:
    PC := 2278;
    D.Invoke(D.Target(7),6);
    Exit;
  B2278:
    D.ResultWord(1);
    PC := 2282;
    D.Invoke(D.Target(7),35);
    Exit;
  B2282:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2381); goto B2381 end;
  B2287:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := -(2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2319); goto B2319 end else begin D.Step(2293); goto B2293 end;
  B2293:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 2302;
    D.Enter(11,D.Frame^);
    Exit;
  B2302:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 2314;
    D.Enter(12,D.Frame^);
    Exit;
  B2314:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2381); goto B2381 end;
  B2319:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := -(3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2351); goto B2351 end else begin D.Step(2325); goto B2325 end;
  B2325:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 2334;
    D.Enter(12,D.Frame^);
    Exit;
  B2334:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 2346;
    D.Enter(11,D.Frame^);
    Exit;
  B2346:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2381); goto B2381 end;
  B2351:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := -(4);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2381); goto B2381 end else begin D.Step(2357); goto B2357 end;
  B2357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 2366;
    D.Enter(12,D.Frame^);
    Exit;
  B2366:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 2378;
    D.Enter(12,D.Frame^);
    Exit;
  B2378:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2381); goto B2381 end;
  B2381:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2148); goto B2148 end else begin D.Step(2390); goto B2390 end;
  B2390:
    v1 := D.ExternalWord(D.Target(4),12);
    D.ResultWord(v1);
    PC := 2396;
    D.Invoke(D.Target(7),33);
    Exit;
  B2396:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2400;
    D.Invoke(D.Target(7),40);
    Exit;
  B2400:
    D.ResultWord(136);
    PC := 2405;
    D.Invoke(D.Target(7),9);
    Exit;
  B2405:
    PC := 2408;
    D.Invoke(D.Target(7),6);
    Exit;
  B2408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) * (3));
    D.ResultWord(v3);
    PC := 2415;
    D.Invoke(D.Target(7),40);
    Exit;
  B2415:
    D.ResultWord(2);
    D.ResultWord(4);
    PC := 2420;
    D.Invoke(D.Target(7),41);
    Exit;
  B2420:
    D.ResultWord(0);
    PC := 2424;
    D.Invoke(D.Target(7),14);
    Exit;
  B2424:
    PC := 2427;
    D.Invoke(D.Target(7),43);
    Exit;
  B2427:
    v1 := D.ExternalWord(D.Target(1),10);
    if v1=0 then begin D.Step(2435); goto B2435 end else begin D.Step(2432); goto B2432 end;
  B2432:
    PC := 2435;
    D.Invoke(D.Target(1),14);
    Exit;
  B2435:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2436, B2444, B2457, B2464, B2472, B2476, B2481, B2487, B2491, B2495, B2522, B2530, B2532, B2536, B2556, B2565;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2436: goto B2436;
      2444: goto B2444;
      2457: goto B2457;
      2464: goto B2464;
      2472: goto B2472;
      2476: goto B2476;
      2481: goto B2481;
      2487: goto B2487;
      2491: goto B2491;
      2495: goto B2495;
      2522: goto B2522;
      2530: goto B2530;
      2532: goto B2532;
      2536: goto B2536;
      2556: goto B2556;
      2565: goto B2565;
    else D.Trap('invalid continuation') end;
  B2436:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 512;
    begin D.Step(2444); goto B2444 end;
  B2444:
    v1 := D.ExternalWord(D.Target(2),6);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>512) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2556); goto B2556 end else begin D.Step(2457); goto B2457 end;
  B2457:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 2464;
    D.Invoke(D.Target(2),3);
    Exit;
  B2464:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(2476); goto B2476 end else begin D.Step(2472); goto B2472 end;
  B2472:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 2476;
    D.Invoke(D.Target(2),5);
    Exit;
  B2476:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2556); goto B2556 end else begin D.Step(2481); goto B2481 end;
  B2481:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(2532); goto B2532 end else begin D.Step(2487); goto B2487 end;
  B2487:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2491;
    D.Invoke(D.Target(2),10);
    Exit;
  B2491:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(2556); goto B2556 end else begin D.Step(2495); goto B2495 end;
  B2495:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(4),12);
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.ExternalWord(D.Target(4),12);
    v9 := D.ExternalWord(D.Target(4),13);
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(Int64(v7)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.ExternalWord(D.Target(4),13);
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 2522;
    D.Invoke(D.Target(6),26);
    Exit;
  B2522:
    v1 := D.ExternalAddress(D.Target(4),13);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    PC := 2530;
    D.Invoke(D.Target(2),8);
    Exit;
  B2530:
    begin D.Step(2556); goto B2556 end;
  B2532:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(2556); goto B2556 end else begin D.Step(2536); goto B2536 end;
  B2536:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) * (3));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.ExternalWord(D.Target(4),11);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.ExternalAddress(D.Target(4),11);
    v9 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Words[D.Global(4)];
    D.ResultWord(v10);
    PC := 2556;
    D.Enter(13,D.Frame^);
    Exit;
  B2556:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2444); goto B2444 end else begin D.Step(2565); goto B2565 end;
  B2565:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2566;
  begin
    case PC of
      2566: goto B2566;
    else D.Trap('invalid continuation') end;
  B2566:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2567, B2575, B2581, B2586, B2591, B2592, B2597, B2602;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2567: goto B2567;
      2575: goto B2575;
      2581: goto B2581;
      2586: goto B2586;
      2591: goto B2591;
      2592: goto B2592;
      2597: goto B2597;
      2602: goto B2602;
    else D.Trap('invalid continuation') end;
  B2567:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 2575;
    D.Invoke(D.Target(2),10);
    Exit;
  B2575:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(2592); goto B2592 end else begin D.Step(2581); goto B2581 end;
  B2581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(2602); goto B2602 end else begin D.Step(2586); goto B2586 end;
  B2586:
    D.ResultWord(55);
    PC := 2591;
    D.Invoke(D.Target(1),9);
    Exit;
  B2591:
    D.ReturnFrame();
    Exit;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(2602); goto B2602 end else begin D.Step(2597); goto B2597 end;
  B2597:
    D.ResultWord(55);
    PC := 2602;
    D.Invoke(D.Target(1),9);
    Exit;
  B2602:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2603, B2619, B2633, B2640, B2648, B2652, B2657, B2660, B2662, B2668, B2685, B2691, B2695, B2703, B2707, B2714, B2729, B2734, B2738, B2745, B2751, B2756, B2763, B2769, B2775, B2778, B2788, B2794, B2801, B2817, B2823, B2829, B2836, B2846, B2851, B2853, B2857, B2863, B2870, B2877, B2884, B2890, B2903, B2908, B2912, B2917, B2921, B2925, B2927, B2932, B2938, B2951, B2955, B2965, B2970, B2973;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2603: goto B2603;
      2619: goto B2619;
      2633: goto B2633;
      2640: goto B2640;
      2648: goto B2648;
      2652: goto B2652;
      2657: goto B2657;
      2660: goto B2660;
      2662: goto B2662;
      2668: goto B2668;
      2685: goto B2685;
      2691: goto B2691;
      2695: goto B2695;
      2703: goto B2703;
      2707: goto B2707;
      2714: goto B2714;
      2729: goto B2729;
      2734: goto B2734;
      2738: goto B2738;
      2745: goto B2745;
      2751: goto B2751;
      2756: goto B2756;
      2763: goto B2763;
      2769: goto B2769;
      2775: goto B2775;
      2778: goto B2778;
      2788: goto B2788;
      2794: goto B2794;
      2801: goto B2801;
      2817: goto B2817;
      2823: goto B2823;
      2829: goto B2829;
      2836: goto B2836;
      2846: goto B2846;
      2851: goto B2851;
      2853: goto B2853;
      2857: goto B2857;
      2863: goto B2863;
      2870: goto B2870;
      2877: goto B2877;
      2884: goto B2884;
      2890: goto B2890;
      2903: goto B2903;
      2908: goto B2908;
      2912: goto B2912;
      2917: goto B2917;
      2921: goto B2921;
      2925: goto B2925;
      2927: goto B2927;
      2932: goto B2932;
      2938: goto B2938;
      2951: goto B2951;
      2955: goto B2955;
      2965: goto B2965;
      2970: goto B2970;
      2973: goto B2973;
    else D.Trap('invalid continuation') end;
  B2603:
    D.Reserve(6);
    v1 := D.ExternalWord(D.Target(4),12);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.ExternalAddress(D.Target(4),11)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 512;
    begin D.Step(2619); goto B2619 end;
  B2619:
    v1 := D.ExternalWord(D.Target(2),6);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>512) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2955); goto B2955 end else begin D.Step(2633); goto B2633 end;
  B2633:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 2640;
    D.Invoke(D.Target(2),3);
    Exit;
  B2640:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(2652); goto B2652 end else begin D.Step(2648); goto B2648 end;
  B2648:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 2652;
    D.Invoke(D.Target(2),5);
    Exit;
  B2652:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2660); goto B2660 end end else begin D.Step(2657); goto B2657 end;
  B2657:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 4);
    D.ResultWord(v2);
    begin D.Step(2660); goto B2660 end;
  B2660:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2853); goto B2853 end else begin D.Step(2662); goto B2662 end;
  B2662:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2685); goto B2685 end else begin D.Step(2668); goto B2668 end;
  B2668:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    v3 := D.ExternalWord(D.Target(4),12);
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v2)+5)] := v7;
    v8 := D.Words[D.Global(4)];
    D.ResultWord(v8);
    PC := 2685;
    D.Invoke(D.Target(2),8);
    Exit;
  B2685:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2955); goto B2955 end else begin D.Step(2691); goto B2691 end;
  B2691:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2695;
    D.Invoke(D.Target(2),10);
    Exit;
  B2695:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2745); goto B2745 end else begin D.Step(2703); goto B2703 end;
  B2703:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 2707;
    D.Invoke(D.Target(4),1);
    Exit;
  B2707:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=0 then begin D.Step(2729); goto B2729 end else begin D.Step(2714); goto B2714 end;
  B2714:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),11);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Global(7)] := v6;
    begin D.Step(2734); goto B2734 end;
  B2729:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),11);
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(2734); goto B2734 end;
  B2734:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 2738;
    D.Invoke(D.Target(2),8);
    Exit;
  B2738:
    v1 := D.ExternalAddress(D.Target(4),11);
    v2 := D.Words[D.Global(7)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(2955); goto B2955 end;
  B2745:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Global(3)] := v4;
    begin D.Step(2751); goto B2751 end;
  B2751:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2775); goto B2775 end else begin D.Step(2756); goto B2756 end;
  B2756:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    PC := 2763;
    D.Invoke(D.Target(2),5);
    Exit;
  B2763:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2769;
    D.Invoke(D.Target(5),1);
    Exit;
  B2769:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Global(3)] := v3;
    begin D.Step(2751); goto B2751 end;
  B2775:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2788); goto B2788 end else begin D.Step(2778); goto B2778 end;
  B2778:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(2794); goto B2794 end;
  B2788:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(2794); goto B2794 end;
  B2794:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    PC := 2801;
    D.Invoke(D.Target(2),5);
    Exit;
  B2801:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v3)+5)] := v6;
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Global(5)];
    D.ResultWord(v9);
    PC := 2817;
    D.Invoke(D.Target(4),1);
    Exit;
  B2817:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Global(7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=0 then begin D.Step(2829); goto B2829 end else begin D.Step(2823); goto B2823 end;
  B2823:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Global(7)] := v3;
    begin D.Step(2829); goto B2829 end;
  B2829:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2836;
    D.Invoke(D.Target(5),2);
    Exit;
  B2836:
    v1 := D.Argument();
    D.Words[D.ExternalAddress(D.Target(4),11)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Global(3)] := v3;
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v4);
    PC := 2846;
    D.Invoke(D.Target(2),8);
    Exit;
  B2846:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2794); goto B2794 end else begin D.Step(2851); goto B2851 end;
  B2851:
    begin D.Step(2955); goto B2955 end;
  B2853:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2927); goto B2927 end else begin D.Step(2857); goto B2857 end;
  B2857:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2884); goto B2884 end else begin D.Step(2863); goto B2863 end;
  B2863:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2870;
    D.Invoke(D.Target(2),17);
    Exit;
  B2870:
    v1 := D.ExternalWord(D.Target(2),4);
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 2877;
    D.Invoke(D.Target(6),24);
    Exit;
  B2877:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),12);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(2903); goto B2903 end;
  B2884:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2903); goto B2903 end else begin D.Step(2890); goto B2890 end;
  B2890:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    v3 := D.ExternalWord(D.Target(4),12);
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v2)+5)] := v7;
    begin D.Step(2903); goto B2903 end;
  B2903:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2908;
    D.Invoke(D.Target(2),10);
    Exit;
  B2908:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(2921); goto B2921 end else begin D.Step(2912); goto B2912 end;
  B2912:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2921); goto B2921 end else begin D.Step(2917); goto B2917 end;
  B2917:
    D.ResultWord(5);
    PC := 2921;
    D.Invoke(D.Target(1),9);
    Exit;
  B2921:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 2925;
    D.Invoke(D.Target(2),8);
    Exit;
  B2925:
    begin D.Step(2955); goto B2955 end;
  B2927:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2955); goto B2955 end else begin D.Step(2932); goto B2932 end;
  B2932:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2951); goto B2951 end else begin D.Step(2938); goto B2938 end;
  B2938:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    v3 := D.ExternalWord(D.Target(4),12);
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v2)+5)] := v7;
    begin D.Step(2951); goto B2951 end;
  B2951:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 2955;
    D.Invoke(D.Target(2),8);
    Exit;
  B2955:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2965); goto B2965 end;
  B2965:
    v1 := D.ExternalWord(D.Target(1),10);
    if v1=0 then begin D.Step(2973); goto B2973 end else begin D.Step(2970); goto B2970 end;
  B2970:
    PC := 2973;
    D.Invoke(D.Target(1),14);
    Exit;
  B2973:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2974, B2988, B2989, B3005, B3008, B3012, B3019, B3023, B3029, B3034, B3044, B3046, B3053, B3057, B3064, B3082, B3087, B3091, B3105, B3114, B3119, B3121, B3127, B3131, B3133, B3138, B3150, B3160, B3165, B3175, B3189, B3194, B3197;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2974: goto B2974;
      2988: goto B2988;
      2989: goto B2989;
      3005: goto B3005;
      3008: goto B3008;
      3012: goto B3012;
      3019: goto B3019;
      3023: goto B3023;
      3029: goto B3029;
      3034: goto B3034;
      3044: goto B3044;
      3046: goto B3046;
      3053: goto B3053;
      3057: goto B3057;
      3064: goto B3064;
      3082: goto B3082;
      3087: goto B3087;
      3091: goto B3091;
      3105: goto B3105;
      3114: goto B3114;
      3119: goto B3119;
      3121: goto B3121;
      3127: goto B3127;
      3131: goto B3131;
      3133: goto B3133;
      3138: goto B3138;
      3150: goto B3150;
      3160: goto B3160;
      3165: goto B3165;
      3175: goto B3175;
      3189: goto B3189;
      3194: goto B3194;
      3197: goto B3197;
    else D.Trap('invalid continuation') end;
  B2974:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Global(2)] := v5;
    v6 := -(1);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(2989); goto B2989 end else begin D.Step(2988); goto B2988 end;
  B2988:
    D.ReturnFrame();
    Exit;
  B2989:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+7)] := 0;
    v7 := D.Words[D.Global(2)];
    D.ResultWord(v7);
    PC := 3005;
    D.Invoke(D.Target(2),10);
    Exit;
  B3005:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(3008); goto B3008 end;
  B3008:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3012;
    D.Enter(16,D.Frame^);
    Exit;
  B3012:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    PC := 3019;
    D.Invoke(D.Target(2),5);
    Exit;
  B3019:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 3023;
    D.Invoke(D.Target(4),1);
    Exit;
  B3023:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3121); goto B3121 end else begin D.Step(3029); goto B3029 end;
  B3029:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3046); goto B3046 end else begin D.Step(3034); goto B3034 end;
  B3034:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Global(4)];
    D.ResultWord(v5);
    PC := 3044;
    D.Invoke(D.Target(2),8);
    Exit;
  B3044:
    begin D.Step(3138); goto B3138 end;
  B3046:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Global(2)];
    D.Words[D.Global(3)] := v5;
    begin D.Step(3053); goto B3053 end;
  B3053:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3057;
    D.Enter(16,D.Frame^);
    Exit;
  B3057:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    PC := 3064;
    D.Invoke(D.Target(2),5);
    Exit;
  B3064:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+3)] := 6;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v2)+5)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := Ord(v9 < 0);
    if v10=0 then begin D.Step(3087); goto B3087 end else begin D.Step(3082); goto B3082 end;
  B3082:
    D.ResultWord(50);
    PC := 3087;
    D.Invoke(D.Target(1),9);
    Exit;
  B3087:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3091;
    D.Invoke(D.Target(4),1);
    Exit;
  B3091:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 3105;
    D.Invoke(D.Target(5),2);
    Exit;
  B3105:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Global(3)] := v5;
    v6 := D.Words[D.Global(5)];
    D.ResultWord(v6);
    PC := 3114;
    D.Invoke(D.Target(2),8);
    Exit;
  B3114:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3053); goto B3053 end else begin D.Step(3119); goto B3119 end;
  B3119:
    begin D.Step(3138); goto B3138 end;
  B3121:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3131); goto B3131 end end else begin D.Step(3127); goto B3127 end;
  B3127:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(3131); goto B3131 end;
  B3131:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3138); goto B3138 end else begin D.Step(3133); goto B3133 end;
  B3133:
    D.ResultWord(37);
    PC := 3138;
    D.Invoke(D.Target(1),9);
    Exit;
  B3138:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(6)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(3008); goto B3008 end else begin D.Step(3150); goto B3150 end;
  B3150:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Global(6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3160;
    D.Invoke(D.Target(5),2);
    Exit;
  B3160:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=0 then begin D.Step(3175); goto B3175 end else begin D.Step(3165); goto B3165 end;
  B3165:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := SarLongInt(v6,2 and 31);
    D.Words[D.Check(Int64(v2)+7)] := v7;
    begin D.Step(3175); goto B3175 end;
  B3175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(4),12);
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 3189;
    D.Invoke(D.Target(6),22);
    Exit;
  B3189:
    v1 := D.ExternalWord(D.Target(1),10);
    if v1=0 then begin D.Step(3197); goto B3197 end else begin D.Step(3194); goto B3194 end;
  B3194:
    PC := 3197;
    D.Invoke(D.Target(1),14);
    Exit;
  B3197:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B3198, B3210, B3215, B3223, B3232;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3198: goto B3198;
      3210: goto B3210;
      3215: goto B3215;
      3223: goto B3223;
      3232: goto B3232;
    else D.Trap('invalid continuation') end;
  B3198:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(4),12);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3210); goto B3210 end;
  B3210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3232); goto B3232 end else begin D.Step(3215); goto B3215 end;
  B3215:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3223;
    D.Enter(18,D.Frame^);
    Exit;
  B3223:
    v1 := D.ExternalAddress(D.Target(4),13);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(3210); goto B3210 end;
  B3232:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B3233, B3258, B3264, B3272, B3278, B3288, B3292, B3300, B3306, B3315, B3320, B3327, B3352, B3391, B3406, B3413, B3418, B3424, B3436, B3438, B3445, B3459, B3463, B3465, B3482, B3486, B3491, B3494, B3499, B3506, B3521, B3526, B3533, B3544, B3548, B3554, B3560, B3564, B3569, B3572;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3233: goto B3233;
      3258: goto B3258;
      3264: goto B3264;
      3272: goto B3272;
      3278: goto B3278;
      3288: goto B3288;
      3292: goto B3292;
      3300: goto B3300;
      3306: goto B3306;
      3315: goto B3315;
      3320: goto B3320;
      3327: goto B3327;
      3352: goto B3352;
      3391: goto B3391;
      3406: goto B3406;
      3413: goto B3413;
      3418: goto B3418;
      3424: goto B3424;
      3436: goto B3436;
      3438: goto B3438;
      3445: goto B3445;
      3459: goto B3459;
      3463: goto B3463;
      3465: goto B3465;
      3482: goto B3482;
      3486: goto B3486;
      3491: goto B3491;
      3494: goto B3494;
      3499: goto B3499;
      3506: goto B3506;
      3521: goto B3521;
      3526: goto B3526;
      3533: goto B3533;
      3544: goto B3544;
      3548: goto B3548;
      3554: goto B3554;
      3560: goto B3560;
      3564: goto B3564;
      3569: goto B3569;
      3572: goto B3572;
    else D.Trap('invalid continuation') end;
  B3233:
    D.Reserve(18);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+19)] := 2147483520;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    D.Words[D.Check(D.Frame^+18)] := 0;
    v3 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(3258); goto B3258 end;
  B3258:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3560); goto B3560 end else begin D.Step(3264); goto B3264 end;
  B3264:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(3272); goto B3272 end;
  B3272:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3554); goto B3554 end else begin D.Step(3278); goto B3278 end;
  B3278:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    PC := 3288;
    D.Invoke(D.Target(2),5);
    Exit;
  B3288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3292;
    D.Invoke(D.Target(2),3);
    Exit;
  B3292:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3315); goto B3315 end else begin D.Step(3300); goto B3300 end;
  B3300:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3=0 then begin D.Step(3413); goto B3413 end else begin D.Step(3306); goto B3306 end;
  B3306:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+14)] := v5;
    begin D.Step(3413); goto B3413 end;
  B3315:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(3327); goto B3327 end else begin D.Step(3320); goto B3320 end;
  B3320:
    v1 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(3413); goto B3413 end;
  B3327:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+19)] := v4;
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 1;
    D.Words[D.Check(D.Frame^+17)] := 1;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+21)] := v6;
    v7 := Ord(v6 >= 1);
    if v7=0 then begin D.Step(3391); goto B3391 end else begin D.Step(3352); goto B3352 end;
  B3352:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v1) + (v7));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+20)];
    v10 := D.Words[D.Check(D.Frame^+17)];
    v11 := LongInt(Int64(v10) * (3));
    if (v11<0) or (v11>21) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    D.Words[D.Check(D.Frame^+16)] := v12;
    v13 := D.Words[D.Check(D.Frame^+17)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+17)] := v14;
    v15 := D.Words[D.Check(D.Frame^+21)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(3352); goto B3352 end else begin D.Step(3391); goto B3391 end;
  B3391:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) * (v7));
    v9 := LongInt(Int64(v1) + (v8));
    D.Words[D.Check(D.Frame^+14)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    if v11=0 then begin D.Step(3413); goto B3413 end else begin D.Step(3406); goto B3406 end;
  B3406:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+14)] := v5;
    begin D.Step(3413); goto B3413 end;
  B3413:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3465); goto B3465 end else begin D.Step(3418); goto B3418 end;
  B3418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3438); goto B3438 end else begin D.Step(3424); goto B3424 end;
  B3424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    PC := 3436;
    D.Invoke(D.Target(2),8);
    Exit;
  B3436:
    begin D.Step(3548); goto B3548 end;
  B3438:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    PC := 3445;
    D.Invoke(D.Target(2),5);
    Exit;
  B3445:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v8);
    PC := 3459;
    D.Invoke(D.Target(2),8);
    Exit;
  B3459:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3463;
    D.Invoke(D.Target(2),8);
    Exit;
  B3463:
    begin D.Step(3548); goto B3548 end;
  B3465:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := -(1);
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(3486); goto B3486 end else begin D.Step(3482); goto B3482 end;
  B3482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3548); goto B3548 end;
  B3486:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3499); goto B3499 end else begin D.Step(3491); goto B3491 end;
  B3491:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(3548); goto B3548 end else begin D.Step(3494); goto B3494 end;
  B3494:
    v1 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3548); goto B3548 end;
  B3499:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    PC := 3506;
    D.Invoke(D.Target(2),5);
    Exit;
  B3506:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v8);
    PC := 3521;
    D.Invoke(D.Target(2),8);
    Exit;
  B3521:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3486); goto B3486 end else begin D.Step(3526); goto B3526 end;
  B3526:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    PC := 3533;
    D.Invoke(D.Target(2),5);
    Exit;
  B3533:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    PC := 3544;
    D.Invoke(D.Target(2),8);
    Exit;
  B3544:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3548;
    D.Invoke(D.Target(2),8);
    Exit;
  B3548:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(3272); goto B3272 end;
  B3554:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(3258); goto B3258 end;
  B3560:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(3572); goto B3572 end else begin D.Step(3564); goto B3564 end;
  B3564:
    D.ResultWord(50);
    PC := 3569;
    D.Invoke(D.Target(1),9);
    Exit;
  B3569:
    PC := 3572;
    D.Invoke(D.Target(1),14);
    Exit;
  B3572:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B3573, B3579, B3590, B3602, B3608, B3610, B3612, B3613, B3614, B3640, B3656, B3660;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3573: goto B3573;
      3579: goto B3579;
      3590: goto B3590;
      3602: goto B3602;
      3608: goto B3608;
      3610: goto B3610;
      3612: goto B3612;
      3613: goto B3613;
      3614: goto B3614;
      3640: goto B3640;
      3656: goto B3656;
      3660: goto B3660;
    else D.Trap('invalid continuation') end;
  B3573:
    D.Reserve(2);
    D.ResultWord(0);
    PC := 3579;
    D.Invoke(D.Target(1),13);
    Exit;
  B3579:
    D.Words[D.ExternalAddress(D.Target(4),12)] := 4;
    v1 := D.ExternalWord(D.Target(4),7);
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3602); goto B3602 end else begin D.Step(3590); goto B3590 end;
  B3590:
    v1 := D.ExternalWord(D.Target(4),12);
    v2 := D.ExternalWord(D.Target(4),7);
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.ExternalAddress(D.Target(4),12)] := v4;
    begin D.Step(3602); goto B3602 end;
  B3602:
    D.Words[D.ExternalAddress(D.Target(4),13)] := 1;
    PC := 3608;
    D.Enter(20,D.Frame^);
    Exit;
  B3608:
    PC := 3610;
    D.Enter(19,D.Frame^);
    Exit;
  B3610:
    PC := 3612;
    D.Enter(17,D.Frame^);
    Exit;
  B3612:
    PC := 3613;
    D.Enter(14,D.Frame^);
    Exit;
  B3613:
    PC := 3614;
    D.Enter(10,D.Frame^);
    Exit;
  B3614:
    v1 := D.ExternalWord(D.Target(4),12);
    v2 := D.ExternalWord(D.Target(4),13);
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.ExternalAddress(D.Target(4),14)] := v3;
    D.Words[D.Global(11)] := v3;
    D.Words[D.Global(12)] := v3;
    D.Words[D.Global(14)] := 0;
    v4 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 255;
    v5 := Ord(v4 <= 255);
    if v5=0 then begin D.Step(3656); goto B3656 end else begin D.Step(3640); goto B3640 end;
  B3640:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3640); goto B3640 end else begin D.Step(3656); goto B3656 end;
  B3656:
    D.ResultWord(1);
    PC := 3660;
    D.Invoke(D.Target(1),13);
    Exit;
  B3660:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3661;
  begin
    case PC of
      3661: goto B3661;
    else D.Trap('invalid continuation') end;
  B3661:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    84..117: Routine3;
    118..230: Routine2;
    231..280: Routine4;
    292..338: Routine5;
    339..376: Routine6;
    379..491: Routine7;
    492..571: Routine8;
    572..1124: Routine9;
    1130..1569: Routine9_1;
    1577..1871: Routine9_2;
    1872..1879: Routine10;
    1880..1927: Routine11;
    1928..2110: Routine12;
    2111..2435: Routine13;
    2436..2565: Routine14;
    2566..2566: Routine15;
    2567..2602: Routine16;
    2603..2973: Routine17;
    2974..3197: Routine18;
    3198..3232: Routine19;
    3233..3572: Routine20;
    3573..3660: Routine1;
    3661..3661: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
