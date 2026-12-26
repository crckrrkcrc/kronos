unit ExAot156_memTest;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from test/memTest.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init156(var Image: TCodeModule);
procedure Run156(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init156(var Image: TCodeModule);
  const DataBytes: array[0..47] of Byte = (
    109,101,109,84,101,115,116,0,58,3,0,0,178,0,0,0,2,1,0,0,49,1,0,0,160,1,0,0,42,2,0,0,
    226,2,0,0,40,0,0,0,101,0,0,0,139,2,0,0);

  begin with Image do begin
    Name := 'memTest'; Path := Name+'.pas';
    Pool := 2; Procs := 10; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 5; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run156(var PC: Integer; const D: TDirectContext);
  procedure Routine7;
  label B40, B50, B51, B60, B71, B73, B76, B90, B100;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      40: goto B40;
      50: goto B50;
      51: goto B51;
      60: goto B60;
      71: goto B71;
      73: goto B73;
      76: goto B76;
      90: goto B90;
      100: goto B100;
    else D.Trap('invalid continuation') end;
  B40:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(51); goto B51 end else begin D.Step(50); goto B50 end;
  B50:
    D.ReturnFrame();
    Exit;
  B51:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(100); goto B100 end else begin D.Step(60); goto B60 end;
  B60:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+32);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(73); goto B73 end else begin D.Step(71); goto B71 end;
  B71:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(73); goto B73 end;
  B73:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(RolDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := LongInt(Int64(v1) + (1));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 > v5);
    D.ResultWord(v4);
    if v6=0 then begin D.Step(76); goto B76 end else begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+33);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(60); goto B60 end else begin D.Step(100); goto B100 end;
  B100:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B101, B109, B110, B119, B130, B132, B135, B147, B154, B158, B159, B160, B167, B177;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      101: goto B101;
      109: goto B109;
      110: goto B110;
      119: goto B119;
      130: goto B130;
      132: goto B132;
      135: goto B135;
      147: goto B147;
      154: goto B154;
      158: goto B158;
      159: goto B159;
      160: goto B160;
      167: goto B167;
      177: goto B177;
    else D.Trap('invalid continuation') end;
  B101:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(110); goto B110 end else begin D.Step(109); goto B109 end;
  B109:
    D.ReturnFrame();
    Exit;
  B110:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(177); goto B177 end else begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v2)+32);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(132); goto B132 end else begin D.Step(130); goto B130 end;
  B130:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(132); goto B132 end;
  B132:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    begin D.Step(135); goto B135 end;
  B135:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v2 <> v4);
    D.ResultWord(v1);
    if v5=0 then begin D.Step(160); goto B160 end else begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 154;
    D.IndirectCall();
    Exit;
  B154:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    if v1=0 then begin D.Step(159); goto B159 end else begin D.Step(158); goto B158 end;
  B158:
    D.ReturnFrame();
    Exit;
  B159:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(160); goto B160 end;
  B160:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v2);
    if v4=0 then begin D.Step(135); goto B135 end else begin D.Step(167); goto B167 end;
  B167:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v2)+33);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(119); goto B119 end else begin D.Step(177); goto B177 end;
  B177:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B178, B186, B187, B196, B207, B209, B212, B227, B234, B238, B239, B240, B247, B257;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      178: goto B178;
      186: goto B186;
      187: goto B187;
      196: goto B196;
      207: goto B207;
      209: goto B209;
      212: goto B212;
      227: goto B227;
      234: goto B234;
      238: goto B238;
      239: goto B239;
      240: goto B240;
      247: goto B247;
      257: goto B257;
    else D.Trap('invalid continuation') end;
  B178:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(187); goto B187 end else begin D.Step(186); goto B186 end;
  B186:
    D.ReturnFrame();
    Exit;
  B187:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(257); goto B257 end else begin D.Step(196); goto B196 end;
  B196:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v2)+32);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(209); goto B209 end else begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(RolDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 <> v5);
    D.ResultWord(v1);
    if v6=0 then begin D.Step(240); goto B240 end else begin D.Step(227); goto B227 end;
  B227:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 234;
    D.IndirectCall();
    Exit;
  B234:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    if v1=0 then begin D.Step(239); goto B239 end else begin D.Step(238); goto B238 end;
  B238:
    D.ReturnFrame();
    Exit;
  B239:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v2);
    if v4=0 then begin D.Step(212); goto B212 end else begin D.Step(247); goto B247 end;
  B247:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v2)+33);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(196); goto B196 end else begin D.Step(257); goto B257 end;
  B257:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B258, B265, B271, B280, B290, B299, B304;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      258: goto B258;
      265: goto B265;
      271: goto B271;
      280: goto B280;
      290: goto B290;
      299: goto B299;
      304: goto B304;
    else D.Trap('invalid continuation') end;
  B258:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 265;
    D.Enter(7,D.Frame^);
    Exit;
  B265:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 5000;
    begin D.Step(271); goto B271 end;
  B271:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(271); goto B271 end else begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 5000;
    begin D.Step(290); goto B290 end;
  B290:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(290); goto B290 end else begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 304;
    D.Enter(8,D.Frame^);
    Exit;
  B304:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B305, B313, B314, B319, B320, B332, B333, B339, B340, B352, B353, B355, B360, B371, B373, B376, B386, B395, B399, B400, B401, B408, B415;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      305: goto B305;
      313: goto B313;
      314: goto B314;
      319: goto B319;
      320: goto B320;
      332: goto B332;
      333: goto B333;
      339: goto B339;
      340: goto B340;
      352: goto B352;
      353: goto B353;
      355: goto B355;
      360: goto B360;
      371: goto B371;
      373: goto B373;
      376: goto B376;
      386: goto B386;
      395: goto B395;
      399: goto B399;
      400: goto B400;
      401: goto B401;
      408: goto B408;
      415: goto B415;
    else D.Trap('invalid continuation') end;
  B305:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(314); goto B314 end else begin D.Step(313); goto B313 end;
  B313:
    D.ReturnFrame();
    Exit;
  B314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(333); goto B333 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(320); goto B320 end;
  B320:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 xor (v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := LongInt(Int64(v1) + (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    D.ResultWord(v4);
    if v6=0 then begin D.Step(320); goto B320 end else begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Argument();
    begin D.Step(333); goto B333 end;
  B333:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(353); goto B353 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(340); goto B340 end;
  B340:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 xor (v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := LongInt(Int64(v1) - (1));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 < v5);
    D.ResultWord(v4);
    if v6=0 then begin D.Step(340); goto B340 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Argument();
    begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(415); goto B415 end else begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1024));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(373); goto B373 end else begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v1 xor (v3);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 <> v5);
    D.ResultWord(v1);
    if v6=0 then begin D.Step(401); goto B401 end else begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := v5 xor (v6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 395;
    D.IndirectCall();
    Exit;
  B395:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    if v1=0 then begin D.Step(400); goto B400 end else begin D.Step(399); goto B399 end;
  B399:
    D.ReturnFrame();
    Exit;
  B400:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v2);
    if v4=0 then begin D.Step(376); goto B376 end else begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(355); goto B355 end;
  B415:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B416, B425, B434, B439, B440, B442, B447, B458, B460, B464, B472, B491, B509, B521, B525, B526, B531, B532, B537, B547, B553;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      416: goto B416;
      425: goto B425;
      434: goto B434;
      439: goto B439;
      440: goto B440;
      442: goto B442;
      447: goto B447;
      458: goto B458;
      460: goto B460;
      464: goto B464;
      472: goto B472;
      491: goto B491;
      509: goto B509;
      521: goto B521;
      525: goto B525;
      526: goto B526;
      531: goto B531;
      532: goto B532;
      537: goto B537;
      547: goto B547;
      553: goto B553;
    else D.Trap('invalid continuation') end;
  B416:
    D.SaveValues();
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+14)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 425;
    D.Enter(7,D.Frame^);
    Exit;
  B425:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(425); goto B425 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(440); goto B440 end else begin D.Step(439); goto B439 end;
  B439:
    D.ReturnFrame();
    Exit;
  B440:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(553); goto B553 end else begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1023));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(460); goto B460 end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(464); goto B464 end;
  B464:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v5);
    begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Argument();
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := v2 xor (v3);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 >= v5);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 <= v8);
    v10 := v6 and (v9);
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := Ord(v11 <> v12);
    v14 := v10 and (v13);
    D.ResultWord(v2);
    if v14=0 then begin D.Step(532); goto B532 end else begin D.Step(491); goto B491 end;
  B491:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := -(1);
    v6 := v4 xor (v5);
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v8 <> v9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    if v10=0 then begin D.Step(531); goto B531 end else begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 521;
    D.IndirectCall();
    Exit;
  B521:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(526); goto B526 end else begin D.Step(525); goto B525 end;
  B525:
    D.ReturnFrame();
    Exit;
  B526:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    begin D.Step(531); goto B531 end;
  B531:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    begin D.Step(532); goto B532 end;
  B532:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    D.ResultWord(v1);
    if v2=0 then begin D.Step(472); goto B472 end else begin D.Step(537); goto B537 end;
  B537:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(464); goto B464 end else begin D.Step(547); goto B547 end;
  B547:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(442); goto B442 end;
  B553:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B554, B562, B563, B572, B583, B585, B588, B602, B608, B620, B627, B631, B632, B633, B640, B650;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      554: goto B554;
      562: goto B562;
      563: goto B563;
      572: goto B572;
      583: goto B583;
      585: goto B585;
      588: goto B588;
      602: goto B602;
      608: goto B608;
      620: goto B620;
      627: goto B627;
      631: goto B631;
      632: goto B632;
      633: goto B633;
      640: goto B640;
      650: goto B650;
    else D.Trap('invalid continuation') end;
  B554:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(563); goto B563 end else begin D.Step(562); goto B562 end;
  B562:
    D.ReturnFrame();
    Exit;
  B563:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(650); goto B650 end else begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v2)+32);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(585); goto B585 end else begin D.Step(583); goto B583 end;
  B583:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(585); goto B585 end;
  B585:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    begin D.Step(588); goto B588 end;
  B588:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(RolDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := LongInt(Int64(v1) + (1));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 > v5);
    D.ResultWord(v4);
    if v6=0 then begin D.Step(588); goto B588 end else begin D.Step(602); goto B602 end;
  B602:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    begin D.Step(608); goto B608 end;
  B608:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v2 <> v4);
    D.ResultWord(v1);
    if v5=0 then begin D.Step(633); goto B633 end else begin D.Step(620); goto B620 end;
  B620:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 627;
    D.IndirectCall();
    Exit;
  B627:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    if v1=0 then begin D.Step(632); goto B632 end else begin D.Step(631); goto B631 end;
  B631:
    D.ReturnFrame();
    Exit;
  B632:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(633); goto B633 end;
  B633:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v2);
    if v4=0 then begin D.Step(608); goto B608 end else begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v2)+33);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(572); goto B572 end else begin D.Step(650); goto B650 end;
  B650:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B651, B661, B662, B671, B682, B684, B687, B699, B712, B718, B719, B720, B727, B737;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      651: goto B651;
      661: goto B661;
      662: goto B662;
      671: goto B671;
      682: goto B682;
      684: goto B684;
      687: goto B687;
      699: goto B699;
      712: goto B712;
      718: goto B718;
      719: goto B719;
      720: goto B720;
      727: goto B727;
      737: goto B737;
    else D.Trap('invalid continuation') end;
  B651:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(662); goto B662 end else begin D.Step(661); goto B661 end;
  B661:
    D.ReturnFrame();
    Exit;
  B662:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(737); goto B737 end else begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+32);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(684); goto B684 end else begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v2 <> v4);
    D.ResultWord(v1);
    if v5=0 then begin D.Step(720); goto B720 end else begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 712;
    D.IndirectCall();
    Exit;
  B712:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    if v5=0 then begin D.Step(719); goto B719 end else begin D.Step(718); goto B718 end;
  B718:
    D.ReturnFrame();
    Exit;
  B719:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(720); goto B720 end;
  B720:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v2);
    if v4=0 then begin D.Step(687); goto B687 end else begin D.Step(727); goto B727 end;
  B727:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+33);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(671); goto B671 end else begin D.Step(737); goto B737 end;
  B737:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B738, B747, B752, B763, B765, B776, B782, B785, B786, B792, B795, B796, B803, B806, B807, B811, B815, B818, B819, B825;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      738: goto B738;
      747: goto B747;
      752: goto B752;
      763: goto B763;
      765: goto B765;
      776: goto B776;
      782: goto B782;
      785: goto B785;
      786: goto B786;
      792: goto B792;
      795: goto B795;
      796: goto B796;
      803: goto B803;
      806: goto B806;
      807: goto B807;
      811: goto B811;
      815: goto B815;
      818: goto B818;
      819: goto B819;
      825: goto B825;
    else D.Trap('invalid continuation') end;
  B738:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 747;
    D.Enter(7,D.Frame^);
    Exit;
  B747:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(825); goto B825 end else begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (3266));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(765); goto B765 end else begin D.Step(763); goto B763 end;
  B763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := -(1);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v5 xor (v6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 776;
    D.Enter(7,D.Frame^);
    Exit;
  B776:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 782;
    D.Enter(9,D.Frame^);
    Exit;
  B782:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(786); goto B786 end else begin D.Step(785); goto B785 end;
  B785:
    D.ReturnFrame();
    Exit;
  B786:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 792;
    D.Enter(9,D.Frame^);
    Exit;
  B792:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(796); goto B796 end else begin D.Step(795); goto B795 end;
  B795:
    D.ReturnFrame();
    Exit;
  B796:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := -(1);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v3 xor (v4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 803;
    D.Enter(9,D.Frame^);
    Exit;
  B803:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(807); goto B807 end else begin D.Step(806); goto B806 end;
  B806:
    D.ReturnFrame();
    Exit;
  B807:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 811;
    D.Enter(7,D.Frame^);
    Exit;
  B811:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 815;
    D.Enter(9,D.Frame^);
    Exit;
  B815:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(819); goto B819 end else begin D.Step(818); goto B818 end;
  B818:
    D.ReturnFrame();
    Exit;
  B819:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(747); goto B747 end;
  B825:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B826;
  var v1: LongInt;
  begin
    case PC of
      826: goto B826;
    else D.Trap('invalid continuation') end;
  B826:
    v1 := -(1);
    D.Words[D.Global(2)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..100: Routine7;
    101..177: Routine8;
    178..257: Routine1;
    258..304: Routine2;
    305..415: Routine3;
    416..553: Routine4;
    554..650: Routine5;
    651..737: Routine9;
    738..825: Routine6;
    826..826: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
