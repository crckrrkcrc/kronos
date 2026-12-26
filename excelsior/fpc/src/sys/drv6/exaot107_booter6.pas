unit ExAot107_booter6;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv6/booter6.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init107(var Image: TCodeModule);
procedure Run107(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init107(var Image: TCodeModule);
  const DataBytes: array[0..167] of Byte = (
    98,111,111,116,101,114,0,0,48,49,50,51,52,53,54,55,56,57,65,66,67,68,69,70,0,0,0,0,105,108,108,101,
    103,97,108,32,83,89,83,84,69,77,46,66,79,79,84,32,102,105,108,101,10,13,0,0,35,98,111,111,116,101,114,58,
    32,116,111,111,32,115,109,97,108,108,32,109,101,109,111,114,121,10,13,0,100,107,48,0,13,10,0,0,75,66,32,109,
    101,109,111,114,121,13,10,0,131,3,0,0,56,0,0,0,74,0,0,0,159,0,0,0,100,0,0,0,205,0,0,0,
    38,1,0,0,142,1,0,0,196,1,0,0,249,1,0,0,69,2,0,0,61,2,0,0,233,2,0,0,94,3,0,0,
    3,0,0,0,1,0,0,0);

  begin with Image do begin
    Name := 'booter'; Path := Name+'.pas';
    Pool := 26; Procs := 14; Code := Procs;
    Multi := 1; Extra := 1;
    Globals := 10; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run107(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B56, B57, B65;
  var v1, v2: LongInt;
  begin
    case PC of
      56: goto B56;
      57: goto B57;
      65: goto B65;
    else D.Trap('invalid continuation') end;
  B56:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(57); goto B57 end;
  B57:
    v1 := D.Ports[Word(32698)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(57); goto B57 end else begin D.Step(65); goto B65 end;
  B65:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    D.Ports[Word(32699)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B74, B80, B85, B90, B94, B99;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      74: goto B74;
      80: goto B80;
      85: goto B85;
      90: goto B90;
      94: goto B94;
      99: goto B99;
    else D.Trap('invalid continuation') end;
  B74:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(80); goto B80 end;
  B80:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(99); goto B99 end else begin D.Step(85); goto B85 end;
  B85:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(99); goto B99 end else begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 94;
    D.Enter(1,D.Frame^);
    Exit;
  B94:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(80); goto B80 end;
  B99:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B100, B119, B124, B140, B145;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      100: goto B100;
      119: goto B119;
      124: goto B124;
      140: goto B140;
      145: goto B145;
    else D.Trap('invalid continuation') end;
  B100:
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
    if v9=0 then begin D.Step(140); goto B140 end else begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(145); goto B145 end else begin D.Step(124); goto B124 end;
  B124:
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
    begin D.Step(119); goto B119 end;
  B140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 145;
    D.Enter(4,v3);
    Exit;
  B145:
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
  label B159, B173, B175, B180, B194, B197, B204;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      159: goto B159;
      173: goto B173;
      175: goto B175;
      180: goto B180;
      194: goto B194;
      197: goto B197;
      204: goto B204;
    else D.Trap('invalid continuation') end;
  B159:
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
    if v5=0 then begin D.Step(175); goto B175 end else begin D.Step(173); goto B173 end;
  B173:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(175); goto B175 end;
  B175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(194); goto B194 end else begin D.Step(180); goto B180 end;
  B180:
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
    begin D.Step(194); goto B194 end;
  B194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 197;
    D.Enter(4,D.Frame^);
    Exit;
  B197:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 204;
    D.Enter(2,D.Frame^);
    Exit;
  B204:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B205, B219, B221, B226, B239, B243, B248, B257, B259, B264, B286, B293;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      205: goto B205;
      219: goto B219;
      221: goto B221;
      226: goto B226;
      239: goto B239;
      243: goto B243;
      248: goto B248;
      257: goto B257;
      259: goto B259;
      264: goto B264;
      286: goto B286;
      293: goto B293;
    else D.Trap('invalid continuation') end;
  B205:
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
    if v5=0 then begin D.Step(221); goto B221 end else begin D.Step(219); goto B219 end;
  B219:
    D.Words[D.Check(D.Frame^+4)] := 8;
    begin D.Step(221); goto B221 end;
  B221:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(239); goto B239 end else begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(221); goto B221 end;
  B239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(8) - (v1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(257); goto B257 end else begin D.Step(248); goto B248 end;
  B248:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(243); goto B243 end;
  B257:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(286); goto B286 end else begin D.Step(264); goto B264 end;
  B264:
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
    begin D.Step(259); goto B259 end;
  B286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 293;
    D.Enter(2,D.Frame^);
    Exit;
  B293:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B294, B323, B331, B368, B376, B384, B390;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      294: goto B294;
      323: goto B323;
      331: goto B331;
      368: goto B368;
      376: goto B376;
      384: goto B384;
      390: goto B390;
    else D.Trap('invalid continuation') end;
  B294:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v4 and (15);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := SarLongInt(v6,4 and 31);
    v8 := KronosDivide(v7,5,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,80,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v10;
    D.Ports[Word(32656)] := 32768;
    begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Ports[Word(32656)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(323); goto B323 end else begin D.Step(331); goto B331 end;
  B331:
    D.Ports[Word(32658)] := 0;
    v1 := -(2048);
    D.Ports[Word(32657)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (32768));
    D.Ports[Word(32664)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(RolDWord(Cardinal(v5),8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Ports[Word(32659)] := v7;
    D.Ports[Word(32656)] := 17;
    begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Ports[Word(32656)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(368); goto B368 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Ports[Word(32656)];
    v2 := Ord((Cardinal(15)<32) and Odd(Cardinal(v1) shr (15 and 31)));
    if v2=0 then begin D.Step(390); goto B390 end else begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Ports[Word(32656)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(390); goto B390 end;
  B390:
    D.Ports[Word(32656)] := 32768;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B398, B400, B408, B415, B423, B428, B436, B443, B451;
  var v1, v2: LongInt;
  begin
    case PC of
      398: goto B398;
      400: goto B400;
      408: goto B408;
      415: goto B415;
      423: goto B423;
      428: goto B428;
      436: goto B436;
      443: goto B443;
      451: goto B451;
    else D.Trap('invalid continuation') end;
  B398:
    D.Reserve(1);
    begin D.Step(400); goto B400 end;
  B400:
    v1 := D.Ports[Word(32656)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(400); goto B400 end else begin D.Step(408); goto B408 end;
  B408:
    D.Ports[Word(32656)] := 32768;
    begin D.Step(415); goto B415 end;
  B415:
    v1 := D.Ports[Word(32656)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(415); goto B415 end else begin D.Step(423); goto B423 end;
  B423:
    D.Ports[Word(32656)] := 5;
    begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Ports[Word(32656)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(428); goto B428 end else begin D.Step(436); goto B436 end;
  B436:
    D.Ports[Word(32656)] := 32768;
    begin D.Step(443); goto B443 end;
  B443:
    v1 := D.Ports[Word(32656)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(443); goto B443 end else begin D.Step(451); goto B451 end;
  B451:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B452, B474, B477, B483, B487, B488, B492, B494;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      452: goto B452;
      474: goto B474;
      477: goto B477;
      483: goto B483;
      487: goto B487;
      488: goto B488;
      492: goto B492;
      494: goto B494;
    else D.Trap('invalid continuation') end;
  B452:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+8)] := 4194304;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    D.Words[D.Check(D.Frame^+7)] := v7;
    D.Words[D.Check(D.Frame^+11)] := 4;
    begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 477;
    D.Enter(6,D.Frame^);
    Exit;
  B477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(494); goto B494 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(488); goto B488 end else begin D.Step(487); goto B487 end;
  B487:
    D.ReturnFrame();
    Exit;
  B488:
    v1 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v1)],1);
    PC := 492;
    D.Enter(7,D.Frame^);
    Exit;
  B492:
    begin D.Step(474); goto B474 end;
  B494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,4194304,1024);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B505, B526, B544, B569;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      505: goto B505;
      526: goto B526;
      544: goto B544;
      569: goto B569;
    else D.Trap('invalid continuation') end;
  B505:
    D.Reserve(1);
    v1 := D.Reserve(0);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(65536) - (v2));
    D.ForwardWords(v1,0,v3);
    D.Words[D.Check(D.Frame^+4)] := 65536;
    begin D.Step(526); goto B526 end;
  B526:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 305419896;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 305419896);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(569); goto B569 end else begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,0,65536);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (65536));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 >= 1048576);
    if v4=0 then begin D.Step(526); goto B526 end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B573, B579, B580;
  var v1: LongInt;
  begin
    case PC of
      573: goto B573;
      579: goto B579;
      580: goto B580;
    else D.Trap('invalid continuation') end;
  B573:
    v1 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 579;
    D.Enter(2,D.Frame^);
    Exit;
  B579:
    D.Finished^ := True;
    Exit;
  B580:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B581, B591, B596, B600, B633, B634, B641, B646, B647, B653, B659, B660, B666, B670, B685, B690, B699, B705, B706, B711, B712, B717, B721, B744;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      581: goto B581;
      591: goto B591;
      596: goto B596;
      600: goto B600;
      633: goto B633;
      634: goto B634;
      641: goto B641;
      646: goto B646;
      647: goto B647;
      653: goto B653;
      659: goto B659;
      660: goto B660;
      666: goto B666;
      670: goto B670;
      685: goto B685;
      690: goto B690;
      699: goto B699;
      705: goto B705;
      706: goto B706;
      711: goto B711;
      712: goto B712;
      717: goto B717;
      721: goto B721;
      744: goto B744;
    else D.Trap('invalid continuation') end;
  B581:
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := 14336;
    D.Words[D.Check(D.Frame^+10)] := 15360;
    begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 596;
    D.Enter(8,D.Frame^);
    Exit;
  B596:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(591); goto B591 end else begin D.Step(600); goto B600 end;
  B600:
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
    if v13=0 then begin D.Step(634); goto B634 end else begin D.Step(633); goto B633 end;
  B633:
    PC := 634;
    D.Enter(11,D.Frame^);
    Exit;
  B634:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := 4 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(653); goto B653 end else begin D.Step(641); goto B641 end;
  B641:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(647); goto B647 end else begin D.Step(646); goto B646 end;
  B646:
    PC := 647;
    D.Enter(11,D.Frame^);
    Exit;
  B647:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(670); goto B670 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(660); goto B660 end else begin D.Step(659); goto B659 end;
  B659:
    PC := 660;
    D.Enter(11,D.Frame^);
    Exit;
  B660:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 666;
    D.Enter(8,D.Frame^);
    Exit;
  B666:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(660); goto B660 end else begin D.Step(670); goto B670 end;
  B670:
    D.Words[D.Check(D.Frame^+5)] := 16384;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (256));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Global(5)] := 0;
    begin D.Step(685); goto B685 end;
  B685:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(744); goto B744 end else begin D.Step(690); goto B690 end;
  B690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1024));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(706); goto B706 end else begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Pool()+14;
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 705;
    D.Enter(2,D.Frame^);
    Exit;
  B705:
    D.Finished^ := True;
    Exit;
  B706:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(712); goto B712 end else begin D.Step(711); goto B711 end;
  B711:
    PC := 712;
    D.Enter(11,D.Frame^);
    Exit;
  B712:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 717;
    D.Enter(8,D.Frame^);
    Exit;
  B717:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(685); goto B685 end else begin D.Step(721); goto B721 end;
  B721:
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
    begin D.Step(685); goto B685 end;
  B744:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B745, B861;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41: LongInt;
  begin
    case PC of
      745: goto B745;
      861: goto B861;
    else D.Trap('invalid continuation') end;
  B745:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 16520;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(16520)+0)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 16521;
    D.Words[D.Check(D.Frame^+5)] := 16521;
    v2 := D.Words[D.Global(3)];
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
    PC := 861;
    D.TransferProcess();
    Exit;
  B861:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B862, B880, B896;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      862: goto B862;
      880: goto B880;
      896: goto B896;
    else D.Trap('invalid continuation') end;
  B862:
    D.Reserve(4);
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Mask^ := 0;
    D.Words[D.Check(D.Frame^+4)] := 20971008;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1023;
    begin D.Step(880); goto B880 end;
  B880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(880); goto B880 end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B899, B906, B915, B916, B928, B935, B940, B941, B942;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      899: goto B899;
      906: goto B906;
      915: goto B915;
      916: goto B916;
      928: goto B928;
      935: goto B935;
      940: goto B940;
      941: goto B941;
      942: goto B942;
    else D.Trap('invalid continuation') end;
  B899:
    D.ResetPorts();
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(7)] := 20000;
    begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(6)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(906); goto B906 end else begin D.Step(915); goto B915 end;
  B915:
    PC := 916;
    D.Enter(9,D.Frame^);
    Exit;
  B916:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+21;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+22;
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 928;
    D.Enter(2,D.Frame^);
    Exit;
  B928:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := SarLongInt(v2,8 and 31);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 935;
    D.Enter(3,D.Frame^);
    Exit;
  B935:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 940;
    D.Enter(2,D.Frame^);
    Exit;
  B940:
    PC := 941;
    D.Enter(10,D.Frame^);
    Exit;
  B941:
    PC := 942;
    D.Enter(12,D.Frame^);
    Exit;
  B942:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    56..65: Routine1;
    74..99: Routine2;
    100..145: Routine4;
    159..204: Routine3;
    205..293: Routine5;
    294..390: Routine6;
    398..451: Routine7;
    452..494: Routine8;
    505..569: Routine9;
    573..580: Routine11;
    581..744: Routine10;
    745..861: Routine12;
    862..896: Routine13;
    899..942: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
