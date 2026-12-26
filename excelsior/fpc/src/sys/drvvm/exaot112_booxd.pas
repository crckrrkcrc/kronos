unit ExAot112_booXD;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvvm/booXD.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init112(var Image: TCodeModule);
procedure Run112(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init112(var Image: TCodeModule);
  const DataBytes: array[0..191] of Byte = (
    98,111,111,88,68,0,0,0,48,49,50,51,52,53,54,55,56,57,65,66,67,68,69,70,0,0,0,0,105,108,108,101,
    103,97,108,32,83,89,83,84,69,77,46,66,79,79,84,32,102,105,108,101,10,13,0,0,35,98,111,111,116,101,114,58,
    32,116,111,111,32,115,109,97,108,108,32,109,101,109,111,114,121,10,13,0,102,97,105,108,101,100,32,116,111,32,109,111,
    117,110,116,32,88,68,48,13,10,0,0,0,120,100,49,0,13,10,0,0,75,66,32,109,101,109,111,114,121,13,10,0,
    76,111,97,100,101,100,32,79,75,13,10,0,145,2,0,0,44,0,0,0,62,0,0,0,147,0,0,0,88,0,0,0,
    193,0,0,0,26,1,0,0,51,1,0,0,120,1,0,0,112,1,0,0,28,2,0,0,2,0,0,0,1,0,0,0);

  begin with Image do begin
    Name := 'booXD'; Path := Name+'.pas';
    Pool := 35; Procs := 11; Code := Procs;
    Multi := 1; Extra := 1;
    Globals := 9; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run112(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B44, B45, B53;
  var v1, v2: LongInt;
  begin
    case PC of
      44: goto B44;
      45: goto B45;
      53: goto B53;
    else D.Trap('invalid continuation') end;
  B44:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(45); goto B45 end;
  B45:
    v1 := D.Ports[Word(32698)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(45); goto B45 end else begin D.Step(53); goto B53 end;
  B53:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    D.Ports[Word(32699)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B62, B68, B73, B78, B82, B87;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      62: goto B62;
      68: goto B68;
      73: goto B73;
      78: goto B78;
      82: goto B82;
      87: goto B87;
    else D.Trap('invalid continuation') end;
  B62:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(68); goto B68 end;
  B68:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(87); goto B87 end else begin D.Step(73); goto B73 end;
  B73:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(87); goto B87 end else begin D.Step(78); goto B78 end;
  B78:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 82;
    D.Enter(1,D.Frame^);
    Exit;
  B82:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(68); goto B68 end;
  B87:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B88, B107, B112, B128, B133;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      88: goto B88;
      107: goto B107;
      112: goto B112;
      128: goto B128;
      133: goto B133;
    else D.Trap('invalid continuation') end;
  B88:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := KronosDivide(v3,10,kdMod);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := KronosDivide(v5,10,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(128); goto B128 end else begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(133); goto B133 end else begin D.Step(112); goto B112 end;
  B112:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(32);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (7));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(107); goto B107 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 133;
    D.Enter(4,v3);
    Exit;
  B133:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(48) + (v5));
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (7));
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B147, B161, B163, B168, B182, B185, B192;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      147: goto B147;
      161: goto B161;
      163: goto B163;
      168: goto B168;
      182: goto B182;
      185: goto B185;
      192: goto B192;
    else D.Trap('invalid continuation') end;
  B147:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(163); goto B163 end else begin D.Step(161); goto B161 end;
  B161:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(163); goto B163 end;
  B163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(182); goto B182 end else begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(45);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Abs(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 185;
    D.Enter(4,D.Frame^);
    Exit;
  B185:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 192;
    D.Enter(2,D.Frame^);
    Exit;
  B192:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B193, B207, B209, B214, B227, B231, B236, B245, B247, B252, B274, B281;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      193: goto B193;
      207: goto B207;
      209: goto B209;
      214: goto B214;
      227: goto B227;
      231: goto B231;
      236: goto B236;
      245: goto B245;
      247: goto B247;
      252: goto B252;
      274: goto B274;
      281: goto B281;
    else D.Trap('invalid continuation') end;
  B193:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(209); goto B209 end else begin D.Step(207); goto B207 end;
  B207:
    D.Words[D.Check(D.Frame^+4)] := 8;
    begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(227); goto B227 end else begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(209); goto B209 end;
  B227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(8) - (v1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(231); goto B231 end;
  B231:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(245); goto B245 end else begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(231); goto B231 end;
  B245:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(247); goto B247 end;
  B247:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(274); goto B274 end else begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Pool()+2;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 and (15);
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v8);
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(247); goto B247 end;
  B274:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 281;
    D.Enter(2,D.Frame^);
    Exit;
  B281:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B282, B299, B303;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      282: goto B282;
      299: goto B299;
      303: goto B303;
    else D.Trap('invalid continuation') end;
  B282:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(4096);
    D.StaticDisk();
    v8 := D.Argument();
    if v8=0 then begin D.Step(303); goto B303 end else begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B307, B328, B346, B364;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      307: goto B307;
      328: goto B328;
      346: goto B346;
      364: goto B364;
    else D.Trap('invalid continuation') end;
  B307:
    D.Reserve(1);
    v1 := D.Reserve(0);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(65536) - (v2));
    D.ForwardWords(v1,0,v3);
    D.Words[D.Check(D.Frame^+4)] := 65536;
    begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 305419896;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 305419896);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(364); goto B364 end else begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,0,65536);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (65536));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(328); goto B328 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B368, B374, B375;
  var v1: LongInt;
  begin
    case PC of
      368: goto B368;
      374: goto B374;
      375: goto B375;
    else D.Trap('invalid continuation') end;
  B368:
    v1 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 374;
    D.Enter(2,D.Frame^);
    Exit;
  B374:
    D.Finished^ := True;
    Exit;
  B375:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B376, B386, B391, B395, B428, B429, B436, B441, B442, B448, B454, B455, B461, B465, B480, B485, B494, B500, B501, B506, B507, B512, B516, B539;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      376: goto B376;
      386: goto B386;
      391: goto B391;
      395: goto B395;
      428: goto B428;
      429: goto B429;
      436: goto B436;
      441: goto B441;
      442: goto B442;
      448: goto B448;
      454: goto B454;
      455: goto B455;
      461: goto B461;
      465: goto B465;
      480: goto B480;
      485: goto B485;
      494: goto B494;
      500: goto B500;
      501: goto B501;
      506: goto B506;
      507: goto B507;
      512: goto B512;
      516: goto B516;
      539: goto B539;
    else D.Trap('invalid continuation') end;
  B376:
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := 14336;
    D.Words[D.Check(D.Frame^+10)] := 15360;
    begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 391;
    D.Enter(6,D.Frame^);
    Exit;
  B391:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(386); goto B386 end else begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := LongInt(Int64(v4) + (4095));
    v6 := SarLongInt(v5,12 and 31);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (9));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (8));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := Ord(v12 <= 0);
    if v13=0 then begin D.Step(429); goto B429 end else begin D.Step(428); goto B428 end;
  B428:
    PC := 429;
    D.Enter(9,D.Frame^);
    Exit;
  B429:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := 4 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(448); goto B448 end else begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(442); goto B442 end else begin D.Step(441); goto B441 end;
  B441:
    PC := 442;
    D.Enter(9,D.Frame^);
    Exit;
  B442:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(465); goto B465 end;
  B448:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(455); goto B455 end else begin D.Step(454); goto B454 end;
  B454:
    PC := 455;
    D.Enter(9,D.Frame^);
    Exit;
  B455:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 461;
    D.Enter(6,D.Frame^);
    Exit;
  B461:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(455); goto B455 end else begin D.Step(465); goto B465 end;
  B465:
    D.Words[D.Check(D.Frame^+5)] := 16384;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (256));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Global(5)] := 0;
    begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(539); goto B539 end else begin D.Step(485); goto B485 end;
  B485:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1024));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(501); goto B501 end else begin D.Step(494); goto B494 end;
  B494:
    v1 := D.Pool()+14;
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 500;
    D.Enter(2,D.Frame^);
    Exit;
  B500:
    D.Finished^ := True;
    Exit;
  B501:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(507); goto B507 end else begin D.Step(506); goto B506 end;
  B506:
    PC := 507;
    D.Enter(9,D.Frame^);
    Exit;
  B507:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 512;
    D.Enter(6,D.Frame^);
    Exit;
  B512:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(480); goto B480 end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1024);
    v2 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1024);
    v6 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v6)],1);
    begin D.Step(480); goto B480 end;
  B539:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B540, B656;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41: LongInt;
  begin
    case PC of
      540: goto B540;
      656: goto B656;
    else D.Trap('invalid continuation') end;
  B540:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 16520;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(16520)+0)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 16521;
    D.Words[D.Check(D.Frame^+5)] := 16521;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(16521)+0)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) - (256));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (8));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (10));
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+3)] := 0;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+2)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v13)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Check(Int64(v16)+20);
    D.Words[D.Check(Int64(v15)+4)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v18)+6)] := 0;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(Int64(v21) + (9));
    D.Words[D.Check(Int64(v20)+0)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(Int64(v23)+4)];
    D.Words[D.Check(D.Frame^+4)] := v24;
    v25 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v25)],1);
    v26 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v26)+0)] := 5;
    v27 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v27)],1);
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v28)+0)] := 0;
    v29 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v29)],1);
    v30 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v30)+0)] := 1;
    v31 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v31)],1);
    v32 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v32)+0)] := 0;
    v33 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v33)],1);
    v34 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v34)+0)] := 16384;
    v35 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v35)],1);
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v36)+0)] := v37;
    v38 := D.Words[D.Check(D.Frame^+6)];
    v39 := D.Words[D.Check(Int64(v38)+0)];
    v40 := D.Words[D.Check(Int64(v39)+0)];
    D.Words[D.Check(D.Frame^+4)] := v40;
    D.Words[D.Check(Int64(v40)+0)] := 8488384;
    v41 := D.Check(D.Frame^+6);
    D.ResultWord(v41);
    D.ResultWord(v41);
    PC := 656;
    D.TransferProcess();
    Exit;
  B656:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B657, B658, B668, B674, B692, B699, B704, B705, B710, B711;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      657: goto B657;
      658: goto B658;
      668: goto B668;
      674: goto B674;
      692: goto B692;
      699: goto B699;
      704: goto B704;
      705: goto B705;
      710: goto B710;
      711: goto B711;
    else D.Trap('invalid continuation') end;
  B657:
    PC := 658;
    D.Enter(7,D.Frame^);
    Exit;
  B658:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(0);
    D.StaticDisk();
    v2 := D.Argument();
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(674); goto B674 end else begin D.Step(668); goto B668 end;
  B668:
    v1 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 674;
    D.Enter(2,D.Frame^);
    Exit;
  B674:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+27;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Bytes[D.ByteIndex(v4,2)];
    v6 := LongInt(Int64(v5) - (48));
    D.Words[D.Global(3)] := v6;
    v7 := D.Pool()+28;
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 692;
    D.Enter(2,D.Frame^);
    Exit;
  B692:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := SarLongInt(v2,8 and 31);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 699;
    D.Enter(3,D.Frame^);
    Exit;
  B699:
    v1 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 704;
    D.Enter(2,D.Frame^);
    Exit;
  B704:
    PC := 705;
    D.Enter(8,D.Frame^);
    Exit;
  B705:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 710;
    D.Enter(2,D.Frame^);
    Exit;
  B710:
    PC := 711;
    D.Enter(10,D.Frame^);
    Exit;
  B711:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..53: Routine1;
    62..87: Routine2;
    88..133: Routine4;
    147..192: Routine3;
    193..281: Routine5;
    282..303: Routine6;
    307..364: Routine7;
    368..375: Routine9;
    376..539: Routine8;
    540..656: Routine10;
    657..711: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
