unit ExAot781_WMBuffer;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wordmaker/WMBuffer.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init781(var Image: TCodeModule);
procedure Run781(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init781(var Image: TCodeModule);
  const DataBytes: array[0..155] of Byte = (
    87,77,66,117,102,102,101,114,0,0,0,0,106,3,0,0,91,3,0,0,39,4,0,0,146,2,0,0,177,2,0,0,
    187,2,0,0,18,3,0,0,225,2,0,0,109,1,0,0,181,1,0,0,191,1,0,0,252,1,0,0,22,2,0,0,
    70,2,0,0,102,2,0,0,124,2,0,0,174,3,0,0,254,0,0,0,134,3,0,0,218,3,0,0,0,4,0,0,
    164,0,0,0,104,0,0,0,119,0,0,0,181,0,0,0,70,1,0,0,145,1,0,0,211,2,0,0,28,0,0,0,
    66,0,0,0,14,0,0,0,42,0,0,0,13,0,0,0,64,0,0,0,11,0,0,0,2,0,0,0);

  begin with Image do begin
    Name := 'WMBuffer'; Path := Name+'.pas';
    Pool := 5; Procs := 26; Code := Procs;
    Multi := 4; Extra := 174;
    Globals := 34; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 853;
    Imports[1].Target := 785;
    Imports[2].Target := 782;
    Imports[3].Target := 783;
  end end;

procedure Run781(var PC: Integer; const D: TDirectContext);
  procedure Routine20;
  label B104;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      104: goto B104;
    else D.Trap('invalid continuation') end;
  B104:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Bytes[D.ByteIndex(v7,0)];
    v9 := SarLongInt(v8,2 and 31);
    v10 := LongInt(Int64(v4) + (v9));
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B119, B145, B150, B157;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      119: goto B119;
      145: goto B145;
      150: goto B150;
      157: goto B157;
    else D.Trap('invalid continuation') end;
  B119:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Global(28)];
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Global(28)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(D.Frame^+5)] := v12;
    begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(157); goto B157 end else begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(145); goto B145 end;
  B157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B164, B176;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      164: goto B164;
      176: goto B176;
    else D.Trap('invalid continuation') end;
  B164:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 176;
    D.Enter(21,D.Frame^);
    Exit;
  B176:
    v1 := D.Words[D.Global(5)];
    v2 := D.Global(3);
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B181, B188, B193, B198, B201, B207, B210, B225, B228, B232, B242, B249, B253;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      181: goto B181;
      188: goto B188;
      193: goto B193;
      198: goto B198;
      201: goto B201;
      207: goto B207;
      210: goto B210;
      225: goto B225;
      228: goto B228;
      232: goto B232;
      242: goto B242;
      249: goto B249;
      253: goto B253;
    else D.Trap('invalid continuation') end;
  B181:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(253); goto B253 end else begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(201); goto B201 end else begin D.Step(198); goto B198 end;
  B198:
    D.Trap('TRAP 72');
    Exit;
  B201:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(210); goto B210 end else begin D.Step(207); goto B207 end;
  B207:
    D.Trap('TRAP 72');
    Exit;
  B210:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(5)];
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(228); goto B228 end else begin D.Step(225); goto B225 end;
  B225:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(5)] := v2;
    begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 232;
    D.Enter(20,D.Frame^);
    Exit;
  B232:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) - (v6));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 242;
    D.Invoke(D.Target(4),1);
    Exit;
  B242:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 249;
    D.Enter(20,D.Frame^);
    Exit;
  B249:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(188); goto B188 end;
  B253:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B254, B271, B278, B279, B289, B290, B298, B304, B308, B311, B318;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      254: goto B254;
      271: goto B271;
      278: goto B278;
      279: goto B279;
      289: goto B289;
      290: goto B290;
      298: goto B298;
      304: goto B304;
      308: goto B308;
      311: goto B311;
      318: goto B318;
    else D.Trap('invalid continuation') end;
  B254:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := -(1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 271;
    D.Invoke(D.Target(1),11);
    Exit;
  B271:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(279); goto B279 end else begin D.Step(278); goto B278 end;
  B278:
    D.ReturnFrame();
    Exit;
  B279:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 289;
    D.Enter(20,D.Frame^);
    Exit;
  B289:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(290); goto B290 end;
  B290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(311); goto B311 end else begin D.Step(298); goto B298 end;
  B298:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 304;
    D.Enter(22,D.Frame^);
    Exit;
  B304:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 308;
    D.Enter(20,D.Frame^);
    Exit;
  B308:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(290); goto B290 end;
  B311:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 318;
    D.Enter(22,D.Frame^);
    Exit;
  B318:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B326, B340, B342, B344, B353, B355, B363;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      326: goto B326;
      340: goto B340;
      342: goto B342;
      344: goto B344;
      353: goto B353;
      355: goto B355;
      363: goto B363;
    else D.Trap('invalid continuation') end;
  B326:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 132;
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(17)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(342); goto B342 end else begin D.Step(340); goto B340 end;
  B340:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 344;
    D.Enter(15,D.Frame^);
    Exit;
  B344:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(17)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(355); goto B355 end else begin D.Step(353); goto B353 end;
  B353:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B355:
    v1 := -(1);
    D.ResultWord(26);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 363;
    D.Invoke(D.Target(1),11);
    Exit;
  B363:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B365, B369, B378, B380, B385, B394, B396, B399;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      365: goto B365;
      369: goto B369;
      378: goto B378;
      380: goto B380;
      385: goto B385;
      394: goto B394;
      396: goto B396;
      399: goto B399;
    else D.Trap('invalid continuation') end;
  B365:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(385); goto B385 end else begin D.Step(369); goto B369 end;
  B369:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(5)] := v2;
    v3 := D.Global(3);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(380); goto B380 end else begin D.Step(378); goto B378 end;
  B378:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B380:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(5)] := v2;
    begin D.Step(399); goto B399 end;
  B385:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(5)] := v2;
    v3 := D.Global(3);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(396); goto B396 end else begin D.Step(394); goto B394 end;
  B394:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B396:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(5)] := v2;
    begin D.Step(399); goto B399 end;
  B399:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B401, B434;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      401: goto B401;
      434: goto B434;
    else D.Trap('invalid continuation') end;
  B401:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Global(5)] := v8;
    v9 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Global(17)];
    D.Words[D.Global(5)] := v12;
    v13 := D.Global(17);
    D.ResultWord(v13);
    PC := 434;
    D.Enter(20,D.Frame^);
    Exit;
  B434:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B437, B439, B441, B443, B445;
  var v1: LongInt;
  begin
    case PC of
      437: goto B437;
      439: goto B439;
      441: goto B441;
      443: goto B443;
      445: goto B445;
    else D.Trap('invalid continuation') end;
  B437:
    PC := 439;
    D.Enter(23,D.Frame^);
    Exit;
  B439:
    v1 := D.Argument();
    if v1=0 then begin D.Step(443); goto B443 end else begin D.Step(441); goto B441 end;
  B441:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B443:
    PC := 445;
    D.Enter(24,D.Frame^);
    Exit;
  B445:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B447, B449, B451, B458, B460, B463, B466, B468, B471, B474, B478, B480, B482, B484, B488, B490, B498, B500, B502, B506;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      447: goto B447;
      449: goto B449;
      451: goto B451;
      458: goto B458;
      460: goto B460;
      463: goto B463;
      466: goto B466;
      468: goto B468;
      471: goto B471;
      474: goto B474;
      478: goto B478;
      480: goto B480;
      482: goto B482;
      484: goto B484;
      488: goto B488;
      490: goto B490;
      498: goto B498;
      500: goto B500;
      502: goto B502;
      506: goto B506;
    else D.Trap('invalid continuation') end;
  B447:
    D.ResultWord(1);
    PC := 449;
    D.Enter(6,D.Frame^);
    Exit;
  B449:
    v1 := D.Argument();
    if v1=0 then begin D.Step(480); goto B480 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Global(3);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(474); goto B474 end else begin D.Step(458); goto B458 end;
  B458:
    D.ResultWord(0);
    PC := 460;
    D.Enter(6,D.Frame^);
    Exit;
  B460:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(466); goto B466 end else begin D.Step(463); goto B463 end;
  B463:
    D.Trap('TRAP 72');
    Exit;
  B466:
    D.ResultWord(1);
    PC := 468;
    D.Enter(6,D.Frame^);
    Exit;
  B468:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(474); goto B474 end else begin D.Step(471); goto B471 end;
  B471:
    D.Trap('TRAP 72');
    Exit;
  B474:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 478;
    D.Enter(21,D.Frame^);
    Exit;
  B478:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B480:
    D.ResultWord(0);
    PC := 482;
    D.Enter(6,D.Frame^);
    Exit;
  B482:
    v1 := D.Argument();
    if v1=0 then begin D.Step(490); goto B490 end else begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 488;
    D.Enter(21,D.Frame^);
    Exit;
  B488:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B490:
    v1 := D.Words[D.Global(17)];
    v2 := LongInt(Int64(v1) + (2));
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    PC := 498;
    D.Enter(7,D.Frame^);
    Exit;
  B498:
    v1 := D.Argument();
    if v1=0 then begin D.Step(502); goto B502 end else begin D.Step(500); goto B500 end;
  B500:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B502:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 506;
    D.Enter(21,D.Frame^);
    Exit;
  B506:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B508, B509, B511, B513, B515, B518, B521, B522, B524, B526, B529, B532;
  var v1, v2: LongInt;
  begin
    case PC of
      508: goto B508;
      509: goto B509;
      511: goto B511;
      513: goto B513;
      515: goto B515;
      518: goto B518;
      521: goto B521;
      522: goto B522;
      524: goto B524;
      526: goto B526;
      529: goto B529;
      532: goto B532;
    else D.Trap('invalid continuation') end;
  B508:
    PC := 509;
    D.Enter(7,D.Frame^);
    Exit;
  B509:
    v1 := D.Argument();
    if v1=0 then begin D.Step(513); goto B513 end else begin D.Step(511); goto B511 end;
  B511:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B513:
    D.ResultWord(1);
    PC := 515;
    D.Enter(6,D.Frame^);
    Exit;
  B515:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(521); goto B521 end else begin D.Step(518); goto B518 end;
  B518:
    D.Trap('TRAP 72');
    Exit;
  B521:
    PC := 522;
    D.Enter(8,D.Frame^);
    Exit;
  B522:
    v1 := D.Argument();
    if v1=0 then begin D.Step(532); goto B532 end else begin D.Step(524); goto B524 end;
  B524:
    D.ResultWord(0);
    PC := 526;
    D.Enter(6,D.Frame^);
    Exit;
  B526:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(532); goto B532 end else begin D.Step(529); goto B529 end;
  B529:
    D.Trap('TRAP 72');
    Exit;
  B532:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B534, B549, B559, B561, B562, B564, B568, B570, B573, B576, B580;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      534: goto B534;
      549: goto B549;
      559: goto B559;
      561: goto B561;
      562: goto B562;
      564: goto B564;
      568: goto B568;
      570: goto B570;
      573: goto B573;
      576: goto B576;
      580: goto B580;
    else D.Trap('invalid continuation') end;
  B534:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(11);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 549;
    D.Invoke(D.Target(1),11);
    Exit;
  B549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(17)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 559;
    D.Invoke(D.Target(2),8);
    Exit;
  B559:
    v1 := D.Argument();
    if v1=0 then begin D.Step(580); goto B580 end else begin D.Step(561); goto B561 end;
  B561:
    PC := 562;
    D.Enter(7,D.Frame^);
    Exit;
  B562:
    v1 := D.Argument();
    if v1=0 then begin D.Step(568); goto B568 end else begin D.Step(564); goto B564 end;
  B564:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(580); goto B580 end;
  B568:
    D.ResultWord(1);
    PC := 570;
    D.Enter(6,D.Frame^);
    Exit;
  B570:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(576); goto B576 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Global(3);
    D.Words[D.Global(5)] := v1;
    begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(549); goto B549 end;
  B580:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B582, B583, B590, B601, B603, B613;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      582: goto B582;
      583: goto B583;
      590: goto B590;
      601: goto B601;
      603: goto B603;
      613: goto B613;
    else D.Trap('invalid continuation') end;
  B582:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(583); goto B583 end;
  B583:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(613); goto B613 end else begin D.Step(590); goto B590 end;
  B590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 601;
    D.Invoke(D.Target(3),10);
    Exit;
  B601:
    v1 := D.Argument();
    if v1=0 then begin D.Step(613); goto B613 end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := LongInt(Int64(v3) - (1));
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v4);
    begin D.Step(583); goto B583 end;
  B613:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B614, B617, B619, B621, B623, B625;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      614: goto B614;
      617: goto B617;
      619: goto B619;
      621: goto B621;
      623: goto B623;
      625: goto B625;
    else D.Trap('invalid continuation') end;
  B614:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(619); goto B619 end else begin D.Step(617); goto B617 end;
  B617:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B619:
    PC := 621;
    D.Enter(23,D.Frame^);
    Exit;
  B621:
    v1 := D.Argument();
    if v1=0 then begin D.Step(625); goto B625 end else begin D.Step(623); goto B623 end;
  B623:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B625:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (2));
    D.ForwardWords(v1,v3,64);
    D.Words[D.Global(12)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B636, B639, B641, B650, B652, B655, B657;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      636: goto B636;
      639: goto B639;
      641: goto B641;
      650: goto B650;
      652: goto B652;
      655: goto B655;
      657: goto B657;
    else D.Trap('invalid continuation') end;
  B636:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(657); goto B657 end else begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 641;
    D.Enter(11,D.Frame^);
    Exit;
  B641:
    v1 := D.Words[D.Global(17)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(13)];
    D.ForwardWords(v2,v3,64);
    PC := 650;
    D.Enter(9,D.Frame^);
    Exit;
  B650:
    v1 := D.Argument();
    if v1=0 then begin D.Step(655); goto B655 end else begin D.Step(652); goto B652 end;
  B652:
    D.Trap('TRAP 72');
    Exit;
  B655:
    D.Words[D.Global(12)] := 0;
    begin D.Step(657); goto B657 end;
  B657:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B658;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      658: goto B658;
    else D.Trap('invalid continuation') end;
  B658:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>13) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(Int64(v4)+0)] := 1;
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>13) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*3);
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Global(8)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(Int64(v7)+1)] := v10;
    v11 := D.Words[D.Global(14)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if (v12<0) or (v12>13) then D.Trap('range');
    v13 := D.Check(Int64(v11)+Int64(v12)*3);
    v14 := D.Words[D.Global(10)];
    if (v14<0) or (v14>255) then D.Trap('range');
    D.Words[D.Check(Int64(v13)+2)] := v14;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B689;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      689: goto B689;
    else D.Trap('invalid continuation') end;
  B689:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>13) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B699, B705, B722;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      699: goto B699;
      705: goto B705;
      722: goto B722;
    else D.Trap('invalid continuation') end;
  B699:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 13;
    begin D.Step(705); goto B705 end;
  B705:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>13) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(705); goto B705 end else begin D.Step(722); goto B722 end;
  B722:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B723, B732, B734, B736;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      723: goto B723;
      732: goto B732;
      734: goto B734;
      736: goto B736;
    else D.Trap('invalid continuation') end;
  B723:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(736); goto B736 end else begin D.Step(732); goto B732 end;
  B732:
    D.ResultWord(13);
    PC := 734;
    D.Enter(2,D.Frame^);
    Exit;
  B734:
    D.ResultWord(12);
    PC := 736;
    D.Enter(2,D.Frame^);
    Exit;
  B736:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B737, B744, B753, B766, B776, B785;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      737: goto B737;
      744: goto B744;
      753: goto B753;
      766: goto B766;
      776: goto B776;
      785: goto B785;
    else D.Trap('invalid continuation') end;
  B737:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 13;
    begin D.Step(744); goto B744 end;
  B744:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>13) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(776); goto B776 end else begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>13) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*3);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v3 <= v7);
    if v8=0 then begin D.Step(776); goto B776 end else begin D.Step(766); goto B766 end;
  B766:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>13) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v4)],v5);
    begin D.Step(776); goto B776 end;
  B776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(744); goto B744 end else begin D.Step(785); goto B785 end;
  B785:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B786, B801, B810, B821, B836, B848, B856, B859, B872, B874, B887, B889, B892, B901;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      786: goto B786;
      801: goto B801;
      810: goto B810;
      821: goto B821;
      836: goto B836;
      848: goto B848;
      856: goto B856;
      859: goto B859;
      872: goto B872;
      874: goto B874;
      887: goto B887;
      889: goto B889;
      892: goto B892;
      901: goto B901;
    else D.Trap('invalid continuation') end;
  B786:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 13;
    begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>13) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(892); goto B892 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>13) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(892); goto B892 end else begin D.Step(821); goto B821 end;
  B821:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>13) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*3);
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v4 < v8);
    if v9=0 then begin D.Step(848); goto B848 end else begin D.Step(836); goto B836 end;
  B836:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>13) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v4)],v5);
    begin D.Step(892); goto B892 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (12));
    v3 := Ord((v2>=0) and (v2<=1));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(889); goto B889 end else begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B859:
    v1 := D.Words[D.Global(14)];
    v2 := D.Check(Int64(v1)+40);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Check(Int64(v6)+40)];
    v8 := LongInt(Int64(v5) - (v7));
    Inc(D.Words[D.Check(v2)],v8);
    PC := 872;
    D.Enter(25,D.Frame^);
    Exit;
  B872:
    begin D.Step(892); goto B892 end;
  B874:
    v1 := D.Words[D.Global(14)];
    v2 := D.Check(Int64(v1)+37);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    Dec(D.Words[D.Check(v2)],v7);
    PC := 887;
    D.Enter(25,D.Frame^);
    Exit;
  B887:
    begin D.Step(892); goto B892 end;
  B889:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 892;
    D.Enter(2,D.Frame^);
    Exit;
  B892:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(801); goto B801 end else begin D.Step(901); goto B901 end;
  B901:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B902, B917, B941;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      902: goto B902;
      917: goto B917;
      941: goto B941;
    else D.Trap('invalid continuation') end;
  B902:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(941); goto B941 end else begin D.Step(917); goto B917 end;
  B917:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^-2)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(917); goto B917 end else begin D.Step(941); goto B941 end;
  B941:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B942, B971;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      942: goto B942;
      971: goto B971;
    else D.Trap('invalid continuation') end;
  B942:
    D.SaveValues();
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 971;
    D.Enter(16,D.Frame^);
    Exit;
  B971:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B986, B1003, B1005, B1008, B1012, B1021;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      986: goto B986;
      1003: goto B1003;
      1005: goto B1005;
      1008: goto B1008;
      1012: goto B1012;
      1021: goto B1021;
    else D.Trap('invalid continuation') end;
  B986:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 > 0);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Abs(v4);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := Ord(v5 >= 1);
    if v6=0 then begin D.Step(1021); goto B1021 end else begin D.Step(1003); goto B1003 end;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1005;
    D.Enter(6,D.Frame^);
    Exit;
  B1005:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1012); goto B1012 end else begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1003); goto B1003 end else begin D.Step(1021); goto B1021 end;
  B1021:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Abs(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1024, B1033, B1040;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1024: goto B1024;
      1033: goto B1033;
      1040: goto B1040;
    else D.Trap('invalid continuation') end;
  B1024:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(15)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 <= 132);
    if v4=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := -(1);
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1040;
    D.Invoke(D.Target(1),11);
    Exit;
  B1040:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Global(18)] := v2;
    v3 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Global(3);
    D.Words[D.Global(4)] := v4;
    v5 := D.Global(3);
    D.Words[D.Global(3)] := v5;
    v6 := D.Global(3);
    D.Words[D.Global(5)] := v6;
    D.Words[D.Global(12)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1063;
  begin
    case PC of
      1063: goto B1063;
    else D.Trap('invalid continuation') end;
  B1063:
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(20)] := 1;
    D.Words[D.Global(21)] := 1;
    D.Words[D.Global(22)] := 1;
    D.Words[D.Global(23)] := 1;
    D.Words[D.Global(24)] := 0;
    D.Words[D.Global(25)] := 1;
    D.Words[D.Global(26)] := 65;
    D.Words[D.Global(27)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    104..104: Routine20;
    119..157: Routine21;
    164..176: Routine19;
    181..253: Routine22;
    254..318: Routine15;
    326..363: Routine23;
    365..399: Routine6;
    401..434: Routine24;
    437..445: Routine7;
    447..506: Routine8;
    508..532: Routine9;
    534..580: Routine10;
    582..613: Routine11;
    614..625: Routine12;
    636..657: Routine13;
    658..658: Routine1;
    689..689: Routine2;
    699..722: Routine3;
    723..736: Routine25;
    737..785: Routine5;
    786..901: Routine4;
    902..941: Routine16;
    942..971: Routine14;
    986..1021: Routine17;
    1024..1040: Routine18;
    1063..1063: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
