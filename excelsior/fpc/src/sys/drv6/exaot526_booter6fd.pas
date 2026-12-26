unit ExAot526_booter6fd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv6/booter6fd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init526(var Image: TCodeModule);
procedure Run526(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init526(var Image: TCodeModule);
  const DataBytes: array[0..223] of Byte = (
    98,111,111,116,101,114,0,0,48,49,50,51,52,53,54,55,56,57,65,66,67,68,69,70,0,0,0,0,105,108,108,101,
    103,97,108,32,83,89,83,84,69,77,46,66,79,79,84,32,102,105,108,101,10,13,0,0,35,98,111,111,116,101,114,58,
    32,116,111,111,32,115,109,97,108,108,32,109,101,109,111,114,121,10,13,0,13,98,108,111,99,107,32,32,0,0,0,0,
    32,114,101,97,100,32,101,114,114,111,114,32,0,0,0,0,10,13,0,0,102,100,0,0,65,118,97,105,108,97,98,108,
    101,32,109,101,109,111,114,121,32,0,0,0,75,66,32,32,32,98,111,111,116,32,0,0,13,10,0,0,199,3,0,0,
    60,0,0,0,78,0,0,0,163,0,0,0,104,0,0,0,209,0,0,0,42,1,0,0,52,1,0,0,154,1,0,0,
    196,1,0,0,67,2,0,0,75,2,0,0,151,2,0,0,143,2,0,0,82,3,0,0,2,0,0,0,1,0,0,0);

  begin with Image do begin
    Name := 'booter'; Path := Name+'.pas';
    Pool := 39; Procs := 15; Code := Procs;
    Multi := 1; Extra := 1;
    Globals := 9; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run526(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B60, B61, B69;
  var v1, v2: LongInt;
  begin
    case PC of
      60: goto B60;
      61: goto B61;
      69: goto B69;
    else D.Trap('invalid continuation') end;
  B60:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(61); goto B61 end;
  B61:
    v1 := D.Ports[Word(32698)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(61); goto B61 end else begin D.Step(69); goto B69 end;
  B69:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    D.Ports[Word(32699)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B78, B84, B89, B94, B98, B103;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      78: goto B78;
      84: goto B84;
      89: goto B89;
      94: goto B94;
      98: goto B98;
      103: goto B103;
    else D.Trap('invalid continuation') end;
  B78:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(84); goto B84 end;
  B84:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(103); goto B103 end else begin D.Step(89); goto B89 end;
  B89:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(103); goto B103 end else begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 98;
    D.Enter(1,D.Frame^);
    Exit;
  B98:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(84); goto B84 end;
  B103:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B104, B123, B128, B144, B149;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      104: goto B104;
      123: goto B123;
      128: goto B128;
      144: goto B144;
      149: goto B149;
    else D.Trap('invalid continuation') end;
  B104:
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
    if v9=0 then begin D.Step(144); goto B144 end else begin D.Step(123); goto B123 end;
  B123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(149); goto B149 end else begin D.Step(128); goto B128 end;
  B128:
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
    begin D.Step(123); goto B123 end;
  B144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 149;
    D.Enter(4,v3);
    Exit;
  B149:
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
  label B163, B177, B179, B184, B198, B201, B208;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      163: goto B163;
      177: goto B177;
      179: goto B179;
      184: goto B184;
      198: goto B198;
      201: goto B201;
      208: goto B208;
    else D.Trap('invalid continuation') end;
  B163:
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
    if v5=0 then begin D.Step(179); goto B179 end else begin D.Step(177); goto B177 end;
  B177:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(179); goto B179 end;
  B179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(198); goto B198 end else begin D.Step(184); goto B184 end;
  B184:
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
    begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 201;
    D.Enter(4,D.Frame^);
    Exit;
  B201:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 208;
    D.Enter(2,D.Frame^);
    Exit;
  B208:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B209, B223, B225, B230, B243, B247, B252, B261, B263, B268, B290, B297;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      209: goto B209;
      223: goto B223;
      225: goto B225;
      230: goto B230;
      243: goto B243;
      247: goto B247;
      252: goto B252;
      261: goto B261;
      263: goto B263;
      268: goto B268;
      290: goto B290;
      297: goto B297;
    else D.Trap('invalid continuation') end;
  B209:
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
    if v5=0 then begin D.Step(225); goto B225 end else begin D.Step(223); goto B223 end;
  B223:
    D.Words[D.Check(D.Frame^+4)] := 8;
    begin D.Step(225); goto B225 end;
  B225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(243); goto B243 end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(225); goto B225 end;
  B243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(8) - (v1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(247); goto B247 end;
  B247:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(261); goto B261 end else begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(247); goto B247 end;
  B261:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(263); goto B263 end;
  B263:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(290); goto B290 end else begin D.Step(268); goto B268 end;
  B268:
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
    begin D.Step(263); goto B263 end;
  B290:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 297;
    D.Enter(2,D.Frame^);
    Exit;
  B297:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B298, B299, B307;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      298: goto B298;
      299: goto B299;
      307: goto B307;
    else D.Trap('invalid continuation') end;
  B298:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Ports[Word(32572)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(299); goto B299 end else begin D.Step(307); goto B307 end;
  B307:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B308, B323, B333, B341, B349, B359, B366, B376, B385, B393, B403, B409;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      308: goto B308;
      323: goto B323;
      333: goto B333;
      341: goto B341;
      349: goto B349;
      359: goto B359;
      366: goto B366;
      376: goto B376;
      385: goto B385;
      393: goto B393;
      403: goto B403;
      409: goto B409;
    else D.Trap('invalid continuation') end;
  B308:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.ResultWord(32);
    PC := 323;
    D.Enter(6,D.Frame^);
    Exit;
  B323:
    D.Ports[Word(32572)] := 263;
    D.ResultWord(128);
    PC := 333;
    D.Enter(6,D.Frame^);
    Exit;
  B333:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Ports[Word(32573)] := v1;
    D.ResultWord(128);
    PC := 341;
    D.Enter(6,D.Frame^);
    Exit;
  B341:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Ports[Word(32573)] := v1;
    D.ResultWord(32);
    PC := 349;
    D.Enter(6,D.Frame^);
    Exit;
  B349:
    v1 := D.Ports[Word(32572)];
    v2 := 32768 and (v1);
    if v2=0 then begin D.Step(366); goto B366 end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Ports[Word(32572)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B366:
    D.Ports[Word(32572)] := 259;
    D.ResultWord(128);
    PC := 376;
    D.Enter(6,D.Frame^);
    Exit;
  B376:
    D.Ports[Word(32573)] := 128;
    D.ResultWord(128);
    PC := 385;
    D.Enter(6,D.Frame^);
    Exit;
  B385:
    D.Ports[Word(32573)] := 0;
    D.ResultWord(32);
    PC := 393;
    D.Enter(6,D.Frame^);
    Exit;
  B393:
    v1 := D.Ports[Word(32572)];
    v2 := 32768 and (v1);
    if v2=0 then begin D.Step(409); goto B409 end else begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Ports[Word(32572)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(409); goto B409 end;
  B409:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B410, B413, B417, B421, B432, B437, B440, B442;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      410: goto B410;
      413: goto B413;
      417: goto B417;
      421: goto B421;
      432: goto B432;
      437: goto B437;
      440: goto B440;
      442: goto B442;
    else D.Trap('invalid continuation') end;
  B410:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 4;
    begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 417;
    D.Enter(7,D.Frame^);
    Exit;
  B417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(432); goto B432 end else begin D.Step(421); goto B421 end;
  B421:
    D.Ports[Word(32572)] := 16384;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(440); goto B440 end end else begin D.Step(437); goto B437 end;
  B437:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(440); goto B440 end;
  B440:
    v1 := D.Argument();
    if v1=0 then begin D.Step(413); goto B413 end else begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,4194304,64);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B452, B460, B462, B493, B496, B501, B511, B516, B521, B530, B534, B535, B548, B558, B578;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      452: goto B452;
      460: goto B460;
      462: goto B462;
      493: goto B493;
      496: goto B496;
      501: goto B501;
      511: goto B511;
      516: goto B516;
      521: goto B521;
      530: goto B530;
      534: goto B534;
      535: goto B535;
      548: goto B548;
      558: goto B558;
      578: goto B578;
    else D.Trap('invalid continuation') end;
  B452:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 460;
    D.Enter(3,D.Frame^);
    Exit;
  B460:
    D.ResultWord(13);
    PC := 462;
    D.Enter(1,D.Frame^);
    Exit;
  B462:
    D.Words[D.Check(D.Frame^+13)] := 16;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := KronosDivide(v3,26,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := KronosDivide(v7,26,kdDiv);
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v9;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+11)] := v12;
    v13 := Ord(v12 > 26);
    if v13=0 then begin D.Step(496); goto B496 end else begin D.Step(493); goto B493 end;
  B493:
    D.Words[D.Check(D.Frame^+11)] := 26;
    begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(578); goto B578 end else begin D.Step(501); goto B501 end;
  B501:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(558); goto B558 end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(548); goto B548 end else begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Cardinal(v4) shl (6 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 530;
    D.Enter(8,D.Frame^);
    Exit;
  B530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(535); goto B535 end else begin D.Step(534); goto B534 end;
  B534:
    D.ReturnFrame();
    Exit;
  B535:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],2);
    v2 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v2)],2);
    v3 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(516); goto B516 end;
  B548:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    begin D.Step(511); goto B511 end;
  B558:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(26) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(16) + (v4));
    v6 := LongInt(Int64(v5) - (26));
    D.Words[D.Check(D.Frame^+11)] := v6;
    begin D.Step(496); goto B496 end;
  B578:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B579;
  begin
    case PC of
      579: goto B579;
    else D.Trap('invalid continuation') end;
  B579:
    D.Ports[Word(32572)] := 16384;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B587, B608, B626, B651;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      587: goto B587;
      608: goto B608;
      626: goto B626;
      651: goto B651;
    else D.Trap('invalid continuation') end;
  B587:
    D.Reserve(1);
    v1 := D.Reserve(0);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(65536) - (v2));
    D.ForwardWords(v1,0,v3);
    D.Words[D.Check(D.Frame^+4)] := 65536;
    begin D.Step(608); goto B608 end;
  B608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 305419896;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 305419896);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(651); goto B651 end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,0,65536);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (65536));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 >= 1048576);
    if v4=0 then begin D.Step(608); goto B608 end else begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B655, B661, B662;
  var v1: LongInt;
  begin
    case PC of
      655: goto B655;
      661: goto B661;
      662: goto B662;
    else D.Trap('invalid continuation') end;
  B655:
    v1 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 661;
    D.Enter(2,D.Frame^);
    Exit;
  B661:
    D.Finished^ := True;
    Exit;
  B662:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B663, B673, B678, B682, B715, B716, B723, B728, B729, B735, B741, B742, B748, B752, B767, B772, B781, B787, B788, B793, B794, B799, B803, B826, B831, B834, B839, B842, B847, B849;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      663: goto B663;
      673: goto B673;
      678: goto B678;
      682: goto B682;
      715: goto B715;
      716: goto B716;
      723: goto B723;
      728: goto B728;
      729: goto B729;
      735: goto B735;
      741: goto B741;
      742: goto B742;
      748: goto B748;
      752: goto B752;
      767: goto B767;
      772: goto B772;
      781: goto B781;
      787: goto B787;
      788: goto B788;
      793: goto B793;
      794: goto B794;
      799: goto B799;
      803: goto B803;
      826: goto B826;
      831: goto B831;
      834: goto B834;
      839: goto B839;
      842: goto B842;
      847: goto B847;
      849: goto B849;
    else D.Trap('invalid continuation') end;
  B663:
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := 14336;
    D.Words[D.Check(D.Frame^+10)] := 15360;
    begin D.Step(673); goto B673 end;
  B673:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 678;
    D.Enter(9,D.Frame^);
    Exit;
  B678:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(673); goto B673 end else begin D.Step(682); goto B682 end;
  B682:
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
    if v13=0 then begin D.Step(716); goto B716 end else begin D.Step(715); goto B715 end;
  B715:
    PC := 716;
    D.Enter(13,D.Frame^);
    Exit;
  B716:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := 4 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(735); goto B735 end else begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(729); goto B729 end else begin D.Step(728); goto B728 end;
  B728:
    PC := 729;
    D.Enter(13,D.Frame^);
    Exit;
  B729:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(752); goto B752 end;
  B735:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(742); goto B742 end else begin D.Step(741); goto B741 end;
  B741:
    PC := 742;
    D.Enter(13,D.Frame^);
    Exit;
  B742:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 748;
    D.Enter(9,D.Frame^);
    Exit;
  B748:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(742); goto B742 end else begin D.Step(752); goto B752 end;
  B752:
    D.Words[D.Check(D.Frame^+5)] := 16384;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (256));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Global(4)] := 0;
    begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(849); goto B849 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1024));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(788); goto B788 end else begin D.Step(781); goto B781 end;
  B781:
    v1 := D.Pool()+14;
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 787;
    D.Enter(2,D.Frame^);
    Exit;
  B787:
    D.Finished^ := True;
    Exit;
  B788:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(794); goto B794 end else begin D.Step(793); goto B793 end;
  B793:
    PC := 794;
    D.Enter(13,D.Frame^);
    Exit;
  B794:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 799;
    D.Enter(9,D.Frame^);
    Exit;
  B799:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(826); goto B826 end else begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1024);
    v2 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Global(4);
    Inc(D.Words[D.Check(v5)],1024);
    v6 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v6)],1);
    begin D.Step(767); goto B767 end;
  B826:
    v1 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 831;
    D.Enter(2,D.Frame^);
    Exit;
  B831:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 834;
    D.Enter(3,D.Frame^);
    Exit;
  B834:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 839;
    D.Enter(2,D.Frame^);
    Exit;
  B839:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 842;
    D.Enter(5,D.Frame^);
    Exit;
  B842:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 847;
    D.Enter(2,D.Frame^);
    Exit;
  B847:
    begin D.Step(767); goto B767 end;
  B849:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B850, B966;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41: LongInt;
  begin
    case PC of
      850: goto B850;
      966: goto B966;
    else D.Trap('invalid continuation') end;
  B850:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 16520;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(16520)+0)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 16521;
    D.Words[D.Check(D.Frame^+5)] := 16521;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(16521)+0)] := v3;
    v4 := D.Words[D.Global(3)];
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
    v14 := D.Words[D.Global(3)];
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
    v37 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v36)+0)] := v37;
    v38 := D.Words[D.Check(D.Frame^+6)];
    v39 := D.Words[D.Check(Int64(v38)+0)];
    v40 := D.Words[D.Check(Int64(v39)+0)];
    D.Words[D.Check(D.Frame^+4)] := v40;
    D.Words[D.Check(Int64(v40)+0)] := 8488384;
    v41 := D.Check(D.Frame^+6);
    D.ResultWord(v41);
    D.ResultWord(v41);
    PC := 966;
    D.TransferProcess();
    Exit;
  B966:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B967, B974, B983, B984, B985, B998, B1005, B1010, B1013, B1018, B1019, B1020;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      967: goto B967;
      974: goto B974;
      983: goto B983;
      984: goto B984;
      985: goto B985;
      998: goto B998;
      1005: goto B1005;
      1010: goto B1010;
      1013: goto B1013;
      1018: goto B1018;
      1019: goto B1019;
      1020: goto B1020;
    else D.Trap('invalid continuation') end;
  B967:
    D.ResetPorts();
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 20000;
    begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(974); goto B974 end else begin D.Step(983); goto B983 end;
  B983:
    PC := 984;
    D.Enter(10,D.Frame^);
    Exit;
  B984:
    PC := 985;
    D.Enter(11,D.Frame^);
    Exit;
  B985:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Pool()+29;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+30;
    D.ResultWord(v5);
    D.ResultWord(17);
    PC := 998;
    D.Enter(2,D.Frame^);
    Exit;
  B998:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := SarLongInt(v2,8 and 31);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1005;
    D.Enter(3,D.Frame^);
    Exit;
  B1005:
    v1 := D.Pool()+35;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 1010;
    D.Enter(2,D.Frame^);
    Exit;
  B1010:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1013;
    D.Enter(2,D.Frame^);
    Exit;
  B1013:
    v1 := D.Pool()+38;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1018;
    D.Enter(2,D.Frame^);
    Exit;
  B1018:
    PC := 1019;
    D.Enter(12,D.Frame^);
    Exit;
  B1019:
    PC := 1020;
    D.Enter(14,D.Frame^);
    Exit;
  B1020:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    60..69: Routine1;
    78..103: Routine2;
    104..149: Routine4;
    163..208: Routine3;
    209..297: Routine5;
    298..307: Routine6;
    308..409: Routine7;
    410..442: Routine8;
    452..578: Routine9;
    579..579: Routine10;
    587..651: Routine11;
    655..662: Routine13;
    663..849: Routine12;
    850..966: Routine14;
    967..1020: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
