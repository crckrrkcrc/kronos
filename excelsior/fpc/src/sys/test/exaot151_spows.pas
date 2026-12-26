unit ExAot151_SPOws;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from test/SPOws.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init151(var Image: TCodeModule);
procedure Run151(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init151(var Image: TCodeModule);
  const DataBytes: array[0..411] of Byte = (
    83,80,79,119,115,0,0,0,4,65,0,132,162,0,0,160,124,202,167,56,133,67,57,17,66,8,145,80,88,137,133,16,
    0,0,32,4,65,32,2,65,16,2,160,16,10,64,16,31,65,0,0,0,32,0,240,1,0,0,0,0,2,33,132,16,
    56,81,21,57,132,65,16,206,3,57,193,247,65,14,244,40,201,135,112,95,240,64,143,19,60,145,243,65,8,65,56,145,
    19,57,78,228,65,14,64,0,4,0,32,0,66,32,132,64,32,192,7,124,128,64,32,132,224,68,8,64,56,85,23,120,
    78,244,69,209,19,61,209,227,5,65,224,61,81,20,61,95,240,4,223,23,60,65,224,4,93,228,68,209,23,69,14,65,
    16,14,135,32,10,17,37,71,18,5,65,16,124,209,86,69,81,52,85,89,228,68,81,228,60,209,19,4,78,20,37,214,
    19,61,73,228,4,14,228,124,4,65,16,81,20,69,78,20,69,10,17,69,85,165,68,10,161,68,145,66,16,196,135,16,
    194,231,8,130,224,4,2,129,64,14,130,32,14,161,68,0,0,0,0,240,1,0,0,0,48,49,50,51,52,53,54,55,
    56,57,65,66,67,68,69,70,0,0,0,0,255,15,0,0,252,15,0,0,207,15,0,0,204,15,0,0,255,12,0,0,
    252,12,0,0,207,12,0,0,221,13,0,0,204,12,0,0,254,15,0,0,239,15,0,0,238,15,0,0,255,14,0,0,
    254,14,0,0,239,14,0,0,238,14,0,0,196,3,0,0,30,3,0,0,72,0,0,0,254,0,0,0,146,1,0,0,
    39,2,0,0,107,0,0,0,92,0,0,0,227,0,0,0,57,1,0,0,45,1,0,0,193,1,0,0,205,1,0,0,
    1,2,0,0,235,1,0,0,13,2,0,0,24,3,0,0,139,3,0,0,8,0,0,0,16,0,0,0);

  begin with Image do begin
    Name := 'SPOws'; Path := Name+'.pas';
    Pool := 83; Procs := 18; Code := Procs;
    Multi := 1; Extra := 16;
    Globals := 15; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run151(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B72;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      72: goto B72;
    else D.Trap('invalid continuation') end;
  B72:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2064384;
    D.Words[D.Check(Int64(2064384)+0)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,32767);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B92;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      92: goto B92;
    else D.Trap('invalid continuation') end;
  B92:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(6);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (9));
    Inc(D.Words[D.Check(v7)],16);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B107, B123, B129, B134, B158, B164, B173, B197, B201, B202, B211, B212, B216, B217, B226;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      107: goto B107;
      123: goto B123;
      129: goto B129;
      134: goto B134;
      158: goto B158;
      164: goto B164;
      173: goto B173;
      197: goto B197;
      201: goto B201;
      202: goto B202;
      211: goto B211;
      212: goto B212;
      216: goto B216;
      217: goto B217;
      226: goto B226;
    else D.Trap('invalid continuation') end;
  B107:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (127);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(97 <= v6);
    if v7=0 then begin D.Step(134); goto B134 end else begin D.Step(123); goto B123 end;
  B123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 122);
    if v2=0 then begin D.Step(134); goto B134 end else begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) * (6));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (33));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Cardinal(v8) shl (4 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := Ord(v11 >= 0);
    if v12=0 then begin D.Step(212); goto B212 end else begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 62);
    if v2=0 then begin D.Step(212); goto B212 end else begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) * (30));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 4;
    begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(6);
    D.BitTransfer(False);
    v5 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v5)],16);
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(173); goto B173 end else begin D.Step(197); goto B197 end;
  B197:
    D.Words[D.Check(D.Frame^+7)] := 5;
    D.Words[D.Check(D.Frame^+10)] := 7;
    begin D.Step(201); goto B201 end;
  B201:
    PC := 202;
    D.Enter(7,D.Frame^);
    Exit;
  B202:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(201); goto B201 end else begin D.Step(211); goto B211 end;
  B211:
    D.ReturnFrame();
    Exit;
  B212:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 7;
    begin D.Step(216); goto B216 end;
  B216:
    PC := 217;
    D.Enter(7,D.Frame^);
    Exit;
  B217:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(216); goto B216 end else begin D.Step(226); goto B226 end;
  B226:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B227;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      227: goto B227;
    else D.Trap('invalid continuation') end;
  B227:
    D.Reserve(1);
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (5760));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v4,v5,127);
    v6 := D.Words[D.Global(4)];
    v7 := D.Check(Int64(v6)+128);
    D.ForwardWords(v6,v7,5760);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B254, B280, B300;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      254: goto B254;
      280: goto B280;
      300: goto B300;
    else D.Trap('invalid continuation') end;
  B254:
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) * (6));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Cardinal(v6) shl (4 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(480) - (v9));
    D.Words[D.Check(D.Frame^+9)] := v10;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 7;
    begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.BitTransfer(False);
    v5 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v5)],16);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(280); goto B280 end else begin D.Step(300); goto B300 end;
  B300:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B301, B307, B311, B312;
  var v1, v2: LongInt;
  begin
    case PC of
      301: goto B301;
      307: goto B307;
      311: goto B311;
      312: goto B312;
    else D.Trap('invalid continuation') end;
  B301:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 < 44);
    if v2=0 then begin D.Step(311); goto B311 end else begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B311:
    PC := 312;
    D.Enter(8,D.Frame^);
    Exit;
  B312:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B313, B314, B319, B324, B329, B338, B342, B347, B348, B350, B356, B359, B361, B365, B368, B374, B377, B379, B384, B390, B393, B401;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      313: goto B313;
      314: goto B314;
      319: goto B319;
      324: goto B324;
      329: goto B329;
      338: goto B338;
      342: goto B342;
      347: goto B347;
      348: goto B348;
      350: goto B350;
      356: goto B356;
      359: goto B359;
      361: goto B361;
      365: goto B365;
      368: goto B368;
      374: goto B374;
      377: goto B377;
      379: goto B379;
      384: goto B384;
      390: goto B390;
      393: goto B393;
      401: goto B401;
    else D.Trap('invalid continuation') end;
  B313:
    D.SaveValues();
    begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(401); goto B401 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(401); goto B401 end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(401); goto B401 end else begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 = 13);
    if v4=0 then begin D.Step(342); goto B342 end else begin D.Step(338); goto B338 end;
  B338:
    D.Words[D.Global(10)] := 0;
    begin D.Step(393); goto B393 end;
  B342:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(350); goto B350 end else begin D.Step(347); goto B347 end;
  B347:
    PC := 348;
    D.Enter(10,D.Frame^);
    Exit;
  B348:
    begin D.Step(393); goto B393 end;
  B350:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(361); goto B361 end else begin D.Step(356); goto B356 end;
  B356:
    D.Words[D.Global(10)] := 0;
    PC := 359;
    D.Enter(10,D.Frame^);
    Exit;
  B359:
    begin D.Step(393); goto B393 end;
  B361:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 365;
    D.Enter(6,D.Frame^);
    Exit;
  B365:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(384); goto B384 end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 79);
    if v2=0 then begin D.Step(379); goto B379 end else begin D.Step(374); goto B374 end;
  B374:
    D.Words[D.Global(10)] := 0;
    PC := 377;
    D.Enter(10,D.Frame^);
    Exit;
  B377:
    begin D.Step(393); goto B393 end;
  B379:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(393); goto B393 end;
  B384:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 < 79);
    if v2=0 then begin D.Step(393); goto B393 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(314); goto B314 end;
  B401:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B402, B411, B415, B421, B426, B428, B433, B436, B442, B446;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      402: goto B402;
      411: goto B411;
      415: goto B415;
      421: goto B421;
      426: goto B426;
      428: goto B428;
      433: goto B433;
      436: goto B436;
      442: goto B442;
      446: goto B446;
    else D.Trap('invalid continuation') end;
  B402:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(415); goto B415 end else begin D.Step(411); goto B411 end;
  B411:
    D.Words[D.Global(9)] := 0;
    begin D.Step(428); goto B428 end;
  B415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 44);
    if v2=0 then begin D.Step(426); goto B426 end else begin D.Step(421); goto B421 end;
  B421:
    D.Words[D.Global(9)] := 44;
    begin D.Step(428); goto B428 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(9)] := v1;
    begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(436); goto B436 end else begin D.Step(433); goto B433 end;
  B433:
    D.Words[D.Global(10)] := 0;
    D.ReturnFrame();
    Exit;
  B436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 79);
    if v2=0 then begin D.Step(446); goto B446 end else begin D.Step(442); goto B442 end;
  B442:
    D.Words[D.Global(10)] := 79;
    D.ReturnFrame();
    Exit;
  B446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B449, B460;
  var v1, v2: LongInt;
  begin
    case PC of
      449: goto B449;
      460: goto B460;
    else D.Trap('invalid continuation') end;
  B449:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 460;
    D.Enter(9,D.Frame^);
    Exit;
  B460:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B461, B468, B474, B479, B484, B490;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      461: goto B461;
      468: goto B468;
      474: goto B474;
      479: goto B479;
      484: goto B484;
      490: goto B490;
    else D.Trap('invalid continuation') end;
  B461:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(484); goto B484 end else begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(484); goto B484 end else begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(468); goto B468 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 490;
    D.Enter(9,D.Frame^);
    Exit;
  B490:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B491, B497, B504, B512;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      491: goto B491;
      497: goto B497;
      504: goto B504;
      512: goto B512;
    else D.Trap('invalid continuation') end;
  B491:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 10);
    if v3=0 then begin D.Step(504); goto B504 end else begin D.Step(497); goto B497 end;
  B497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdDiv);
    v3 := Abs(v2);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 504;
    D.Enter(14,v4);
    Exit;
  B504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdMod);
    v3 := Abs(v2);
    v4 := LongInt(Int64(48) + (v3));
    D.ResultWord(v4);
    PC := 512;
    D.Enter(11,D.Frame^);
    Exit;
  B512:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B513, B519, B522, B524;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      513: goto B513;
      519: goto B519;
      522: goto B522;
      524: goto B524;
    else D.Trap('invalid continuation') end;
  B513:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(522); goto B522 end else begin D.Step(519); goto B519 end;
  B519:
    D.ResultWord(45);
    PC := 522;
    D.Enter(11,D.Frame^);
    Exit;
  B522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 524;
    D.Enter(14,D.Frame^);
    Exit;
  B524:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B525, B530, B542, B550;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      525: goto B525;
      530: goto B530;
      542: goto B542;
      550: goto B550;
    else D.Trap('invalid continuation') end;
  B525:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 8;
    begin D.Step(530); goto B530 end;
  B530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Pool()+62;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (15);
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.ResultWord(v6);
    PC := 542;
    D.Enter(11,D.Frame^);
    Exit;
  B542:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(530); goto B530 end else begin D.Step(550); goto B550 end;
  B550:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B551, B559, B560, B564, B570, B575, B578, B584, B590, B599, B608, B615, B617, B620, B629, B639, B645, B647, B649, B655, B658, B660, B666, B668, B670, B676, B678, B680, B682, B684, B686, B691, B693, B695, B697, B710, B712, B714, B720, B722, B724, B730, B732, B734, B740, B742, B744, B746, B748, B757, B763, B765, B770, B773, B782, B791;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      551: goto B551;
      559: goto B559;
      560: goto B560;
      564: goto B564;
      570: goto B570;
      575: goto B575;
      578: goto B578;
      584: goto B584;
      590: goto B590;
      599: goto B599;
      608: goto B608;
      615: goto B615;
      617: goto B617;
      620: goto B620;
      629: goto B629;
      639: goto B639;
      645: goto B645;
      647: goto B647;
      649: goto B649;
      655: goto B655;
      658: goto B658;
      660: goto B660;
      666: goto B666;
      668: goto B668;
      670: goto B670;
      676: goto B676;
      678: goto B678;
      680: goto B680;
      682: goto B682;
      684: goto B684;
      686: goto B686;
      691: goto B691;
      693: goto B693;
      695: goto B695;
      697: goto B697;
      710: goto B710;
      712: goto B712;
      714: goto B714;
      720: goto B720;
      722: goto B722;
      724: goto B724;
      730: goto B730;
      732: goto B732;
      734: goto B734;
      740: goto B740;
      742: goto B742;
      744: goto B744;
      746: goto B746;
      748: goto B748;
      757: goto B757;
      763: goto B763;
      765: goto B765;
      770: goto B770;
      773: goto B773;
      782: goto B782;
      791: goto B791;
    else D.Trap('invalid continuation') end;
  B551:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(560); goto B560 end else begin D.Step(559); goto B559 end;
  B559:
    D.ReturnFrame();
    Exit;
  B560:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(599); goto B599 end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(599); goto B599 end else begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 37);
    if v2=0 then begin D.Step(599); goto B599 end else begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 92);
    if v2=0 then begin D.Step(599); goto B599 end else begin D.Step(590); goto B590 end;
  B590:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(570); goto B570 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 608;
    D.Enter(9,D.Frame^);
    Exit;
  B608:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(617); goto B617 end end else begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(763); goto B763 end else begin D.Step(620); goto B620 end;
  B620:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(763); goto B763 end else begin D.Step(629); goto B629 end;
  B629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v4 = 92);
    if v5=0 then begin D.Step(686); goto B686 end else begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 92);
    if v2=0 then begin D.Step(649); goto B649 end else begin D.Step(645); goto B645 end;
  B645:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 647;
    D.Enter(11,D.Frame^);
    Exit;
  B647:
    begin D.Step(748); goto B748 end;
  B649:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 110);
    if v2=0 then begin D.Step(660); goto B660 end else begin D.Step(655); goto B655 end;
  B655:
    D.ResultWord(30);
    PC := 658;
    D.Enter(11,D.Frame^);
    Exit;
  B658:
    begin D.Step(748); goto B748 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 114);
    if v2=0 then begin D.Step(670); goto B670 end else begin D.Step(666); goto B666 end;
  B666:
    D.ResultWord(13);
    PC := 668;
    D.Enter(11,D.Frame^);
    Exit;
  B668:
    begin D.Step(748); goto B748 end;
  B670:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 108);
    if v2=0 then begin D.Step(680); goto B680 end else begin D.Step(676); goto B676 end;
  B676:
    D.ResultWord(10);
    PC := 678;
    D.Enter(11,D.Frame^);
    Exit;
  B678:
    begin D.Step(748); goto B748 end;
  B680:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 682;
    D.Enter(11,D.Frame^);
    Exit;
  B682:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 684;
    D.Enter(11,D.Frame^);
    Exit;
  B684:
    begin D.Step(748); goto B748 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(697); goto B697 end else begin D.Step(691); goto B691 end;
  B691:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 693;
    D.Enter(11,D.Frame^);
    Exit;
  B693:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 695;
    D.Enter(11,D.Frame^);
    Exit;
  B695:
    begin D.Step(763); goto B763 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v5 = 100);
    if v6=0 then begin D.Step(714); goto B714 end else begin D.Step(710); goto B710 end;
  B710:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 712;
    D.Enter(13,D.Frame^);
    Exit;
  B712:
    begin D.Step(748); goto B748 end;
  B714:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 115);
    if v2=0 then begin D.Step(724); goto B724 end else begin D.Step(720); goto B720 end;
  B720:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 722;
    D.Enter(12,D.Frame^);
    Exit;
  B722:
    begin D.Step(748); goto B748 end;
  B724:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 104);
    if v2=0 then begin D.Step(734); goto B734 end else begin D.Step(730); goto B730 end;
  B730:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 732;
    D.Enter(15,D.Frame^);
    Exit;
  B732:
    begin D.Step(748); goto B748 end;
  B734:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 99);
    if v2=0 then begin D.Step(744); goto B744 end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 742;
    D.Enter(11,D.Frame^);
    Exit;
  B742:
    begin D.Step(748); goto B748 end;
  B744:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 746;
    D.Enter(11,D.Frame^);
    Exit;
  B746:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 748;
    D.Enter(11,D.Frame^);
    Exit;
  B748:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(763); goto B763 end else begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(564); goto B564 end;
  B763:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(782); goto B782 end else begin D.Step(770); goto B770 end;
  B770:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(782); goto B782 end else begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(765); goto B765 end;
  B782:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 791;
    D.Enter(9,D.Frame^);
    Exit;
  B791:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B792;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      792: goto B792;
    else D.Trap('invalid continuation') end;
  B792:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B798, B822, B823, B827, B834, B842, B848, B857, B877, B884, B890;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      798: goto B798;
      822: goto B822;
      823: goto B823;
      827: goto B827;
      834: goto B834;
      842: goto B842;
      848: goto B848;
      857: goto B857;
      877: goto B877;
      884: goto B884;
      890: goto B890;
    else D.Trap('invalid continuation') end;
  B798:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Cardinal(v6) shl (13 and 31));
    v8 := LongInt(Int64(2064384) + (v7));
    v9 := Ord(v5 = v8);
    if v9=0 then begin D.Step(823); goto B823 end else begin D.Step(822); goto B822 end;
  B822:
    D.ReturnFrame();
    Exit;
  B823:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v1)>31 then D.Trap('set element');
    v2 := LongInt(Cardinal(1) shl v1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v2 and (v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(842); goto B842 end else begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := 4095;
    begin D.Step(848); goto B848 end;
  B842:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := 4047;
    begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(827); goto B827 end else begin D.Step(857); goto B857 end;
  B857:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (13 and 31));
    v4 := LongInt(Int64(2064384) + (v3));
    D.Words[D.Global(4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v4,v5,8192);
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(877); goto B877 end else begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(884); goto B884 end else begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,16);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v5,v6,8191);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B907, B931, B939, B957, B961;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      907: goto B907;
      931: goto B931;
      939: goto B939;
      957: goto B957;
      961: goto B961;
    else D.Trap('invalid continuation') end;
  B907:
    D.Reserve(2);
    D.Words[D.Global(5)] := 2031616;
    D.Words[D.Global(6)] := 2031632;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Global(7)] := 2031648;
    PC := 931;
    D.Enter(2,D.Frame^);
    Exit;
  B931:
    D.Words[D.Global(4)] := 2064384;
    D.ResultWord(1);
    PC := 939;
    D.Enter(1,D.Frame^);
    Exit;
  B939:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v3,v4,15);
    v5 := D.Pool()+2;
    D.ResultWord(v5);
    D.ResultWord(59);
    PC := 957;
    D.Enter(16,D.Frame^);
    Exit;
  B957:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 961;
    D.Enter(4,D.Frame^);
    Exit;
  B961:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B964, B966;
  begin
    case PC of
      964: goto B964;
      966: goto B966;
    else D.Trap('invalid continuation') end;
  B964:
    PC := 966;
    D.Enter(17,D.Frame^);
    Exit;
  B966:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    72..72: Routine2;
    92..92: Routine7;
    107..226: Routine6;
    227..227: Routine8;
    254..300: Routine3;
    301..312: Routine10;
    313..401: Routine9;
    402..446: Routine4;
    449..460: Routine11;
    461..490: Routine12;
    491..512: Routine14;
    513..524: Routine13;
    525..550: Routine15;
    551..791: Routine5;
    792..792: Routine16;
    798..890: Routine1;
    907..961: Routine17;
    964..966: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
