unit ExAot138_NETwsARC;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from net/NETwsARC.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init138(var Image: TCodeModule);
procedure Run138(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init138(var Image: TCodeModule);
  const DataBytes: array[0..195] of Byte = (
    78,69,84,119,115,65,82,67,0,0,0,0,180,8,0,0,97,114,99,48,0,0,0,0,207,10,0,0,100,0,0,0,
    163,0,0,0,62,2,0,0,162,1,0,0,223,1,0,0,19,2,0,0,115,3,0,0,58,3,0,0,254,3,0,0,
    131,4,0,0,30,6,0,0,36,6,0,0,246,6,0,0,60,7,0,0,72,7,0,0,139,7,0,0,156,7,0,0,
    234,7,0,0,12,8,0,0,198,8,0,0,5,9,0,0,95,9,0,0,237,9,0,0,11,10,0,0,32,0,0,0,
    0,2,0,0,31,0,0,0,2,0,0,0,30,0,0,0,0,1,0,0,29,0,0,0,18,0,0,0,28,0,0,0,
    12,0,0,0,27,0,0,0,4,0,0,0,16,0,0,0,5,0,0,0,10,0,0,0,4,0,0,0,8,0,0,0,
    5,0,0,0);

  begin with Image do begin
    Name := 'NETwsARC'; Path := Name+'.pas';
    Pool := 6; Procs := 25; Code := Procs;
    Multi := 9; Extra := 818;
    Globals := 42; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 56;
    Imports[1].Target := 46;
    Imports[2].Target := 0;
    Imports[3].Target := 58;
    Imports[4].Target := 55;
    Imports[5].Target := 141;
    Imports[6].Target := 142;
  end end;

procedure Run138(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B100, B117, B135;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      100: goto B100;
      117: goto B117;
      135: goto B135;
    else D.Trap('invalid continuation') end;
  B100:
    v1 := D.Words[D.Global(2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 30;
    v3 := D.Words[D.Global(2)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := 4 and (v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(100); goto B100 end else begin D.Step(117); goto B117 end;
  B117:
    v1 := D.Words[D.Global(2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 30;
    v3 := D.Words[D.Global(2)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := 16 and (v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(117); goto B117 end else begin D.Step(135); goto B135 end;
  B135:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 13;
    v2 := D.Words[D.Global(2)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+0)] := 4;
    v4 := D.Words[D.Global(3)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+0)] := 1;
    D.Words[D.Global(5)] := 128;
    v5 := D.Words[D.Global(2)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B163, B165, B175, B181, B199, B209, B214, B223, B225, B230, B235, B249, B255, B270, B279, B286, B291, B297, B311, B318, B330, B339, B347, B361, B371, B373, B379, B388, B390, B395, B405, B407, B416;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      163: goto B163;
      165: goto B165;
      175: goto B175;
      181: goto B181;
      199: goto B199;
      209: goto B209;
      214: goto B214;
      223: goto B223;
      225: goto B225;
      230: goto B230;
      235: goto B235;
      249: goto B249;
      255: goto B255;
      270: goto B270;
      279: goto B279;
      286: goto B286;
      291: goto B291;
      297: goto B297;
      311: goto B311;
      318: goto B318;
      330: goto B330;
      339: goto B339;
      347: goto B347;
      361: goto B361;
      371: goto B371;
      373: goto B373;
      379: goto B379;
      388: goto B388;
      390: goto B390;
      395: goto B395;
      405: goto B405;
      407: goto B407;
      416: goto B416;
    else D.Trap('invalid continuation') end;
  B163:
    D.Reserve(1);
    begin D.Step(165); goto B165 end;
  B165:
    v1 := D.Words[D.Global(2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := v3 and (128);
    if v4=0 then begin D.Step(225); goto B225 end else begin D.Step(175); goto B175 end;
  B175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := 128 and (v1);
    if v2=0 then begin D.Step(225); goto B225 end else begin D.Step(181); goto B181 end;
  B181:
    v1 := D.Words[D.Global(2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(5)];
    v3 := v2 and not (128);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(14)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := v5 and (1);
    D.Words[D.Global(14)] := v6;
    v7 := D.Words[D.Global(13)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(209); goto B209 end else begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(14)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(4) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(214); goto B214 end;
  B209:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and not (128);
    D.Words[D.Global(5)] := v2;
    begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Global(2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 223;
    D.Invoke(D.Target(2),14);
    Exit;
  B223:
    begin D.Step(165); goto B165 end;
  B225:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(373); goto B373 end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(373); goto B373 end else begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Words[D.Global(2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(5)];
    v3 := v2 and not (1);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(311); goto B311 end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := 2 and (v1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(291); goto B291 end else begin D.Step(255); goto B255 end;
  B255:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and not (1);
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := v3 or (1);
    D.Words[D.Global(21)] := v4;
    v5 := D.Words[D.Global(15)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(279); goto B279 end else begin D.Step(270); goto B270 end;
  B270:
    D.Words[D.Global(22)] := -1879048191;
    begin D.Step(286); goto B286 end;
  B279:
    D.Words[D.Global(22)] := -2147483135;
    begin D.Step(286); goto B286 end;
  B286:
    v1 := -(1);
    D.Words[D.Global(15)] := v1;
    begin D.Step(311); goto B311 end;
  B291:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(311); goto B311 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Global(20)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(20)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Global(20)] := v5;
    begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Global(21)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(361); goto B361 end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(17)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(339); goto B339 end else begin D.Step(330); goto B330 end;
  B330:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and not (1);
    D.Words[D.Global(5)] := v2;
    v3 := -(1);
    D.Words[D.Global(15)] := v3;
    begin D.Step(361); goto B361 end;
  B339:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(318); goto B318 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(3) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.Words[D.Global(15)] := 20;
    begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Global(2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 371;
    D.Invoke(D.Target(2),14);
    Exit;
  B371:
    begin D.Step(165); goto B165 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := 16 and (v1);
    if v2=0 then begin D.Step(390); goto B390 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 14;
    v2 := D.Global(6);
    v3 := D.Global(7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 388;
    D.TransferProcess();
    Exit;
  B388:
    begin D.Step(165); goto B165 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := 4 and (v1);
    if v2=0 then begin D.Step(407); goto B407 end else begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 22;
    v2 := D.Global(6);
    v3 := D.Global(7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 405;
    D.TransferProcess();
    Exit;
  B405:
    begin D.Step(165); goto B165 end;
  B407:
    v1 := D.Words[D.Global(2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(6);
    v4 := D.Global(7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 416;
    D.TransferProcess();
    Exit;
  B416:
    begin D.Step(165); goto B165 end;
  end;
  procedure Routine4;
  label B418, B433, B434, B437, B455, B462, B468, B473, B478;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      418: goto B418;
      433: goto B433;
      434: goto B434;
      437: goto B437;
      455: goto B455;
      462: goto B462;
      468: goto B468;
      473: goto B473;
      478: goto B478;
    else D.Trap('invalid continuation') end;
  B418:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Global(26)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(434); goto B434 end else begin D.Step(433); goto B433 end;
  B433:
    D.ReturnFrame();
    Exit;
  B434:
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(437); goto B437 end;
  B437:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(26)];
    v4 := Ord(v2 = v3);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := Ord(v6 = v8);
    if v9=0 then begin D.Step(473); goto B473 end else begin D.Step(455); goto B455 end;
  B455:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(473); goto B473 end else begin D.Step(462); goto B462 end;
  B462:
    v1 := D.Global(26);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 468;
    D.Invoke(D.Target(2),20);
    Exit;
  B468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 473;
    D.Invoke(D.Target(2),18);
    Exit;
  B473:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=0 then begin D.Step(437); goto B437 end else begin D.Step(478); goto B478 end;
  B478:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B479, B489, B490, B496, B500;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      479: goto B479;
      489: goto B489;
      490: goto B490;
      496: goto B496;
      500: goto B500;
    else D.Trap('invalid continuation') end;
  B479:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(490); goto B490 end else begin D.Step(489); goto B489 end;
  B489:
    D.ReturnFrame();
    Exit;
  B490:
    v1 := D.Words[D.Global(26)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(500); goto B500 end else begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(26)] := v1;
    D.ReturnFrame();
    Exit;
  B500:
    v1 := D.Words[D.Global(26)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(26)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Global(26)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+1)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B531, B541, B544;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      531: goto B531;
      541: goto B541;
      544: goto B544;
    else D.Trap('invalid continuation') end;
  B531:
    D.Reserve(1);
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(544); goto B544 end else begin D.Step(541); goto B541 end;
  B541:
    D.Trap('TRAP 72');
    Exit;
  B544:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(21)];
    v4 := v3 and not (1);
    D.Words[D.Global(21)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := v5 or (1);
    D.Words[D.Global(5)] := v6;
    v7 := D.Words[D.Global(3)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+0)] := 1;
    v8 := D.Words[D.Global(2)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := -(1);
    D.Words[D.Global(15)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B574, B592, B595, B605, B613, B623, B633, B641, B643, B662, B669, B678, B687, B697, B702, B708, B714, B728, B733, B735, B737, B741, B747, B752, B754, B756, B770, B775, B789, B794, B796, B803, B824, B825;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      574: goto B574;
      592: goto B592;
      595: goto B595;
      605: goto B605;
      613: goto B613;
      623: goto B623;
      633: goto B633;
      641: goto B641;
      643: goto B643;
      662: goto B662;
      669: goto B669;
      678: goto B678;
      687: goto B687;
      697: goto B697;
      702: goto B702;
      708: goto B708;
      714: goto B714;
      728: goto B728;
      733: goto B733;
      735: goto B735;
      737: goto B737;
      741: goto B741;
      747: goto B747;
      752: goto B752;
      754: goto B754;
      756: goto B756;
      770: goto B770;
      775: goto B775;
      789: goto B789;
      794: goto B794;
      796: goto B796;
      803: goto B803;
      824: goto B824;
      825: goto B825;
    else D.Trap('invalid continuation') end;
  B574:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(595); goto B595 end else begin D.Step(592); goto B592 end;
  B592:
    D.Trap('TRAP 72');
    Exit;
  B595:
    v1 := D.Words[D.Global(22)];
    v2 := Ord(v1 <> -2147483135);
    if v2=0 then begin D.Step(613); goto B613 end else begin D.Step(605); goto B605 end;
  B605:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(613); goto B613 end;
  B613:
    v1 := D.Words[D.Global(22)];
    v2 := Ord(v1 = -2147483135);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(641); goto B641 end end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Global(22)];
    v2 := Ord(v1 = -1879048191);
    if v2=0 then begin D.Step(756); goto B756 end else begin D.Step(633); goto B633 end;
  B633:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 >= 0);
    D.ResultWord(v4);
    begin D.Step(641); goto B641 end;
  B641:
    v1 := D.Argument();
    if v1=0 then begin D.Step(756); goto B756 end else begin D.Step(643); goto B643 end;
  B643:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v7 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+4)] := v7;
    begin D.Step(662); goto B662 end;
  B662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(737); goto B737 end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(737); goto B737 end else begin D.Step(678); goto B678 end;
  B678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(737); goto B737 end else begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(26)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(702); goto B702 end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Global(26);
    D.ResultWord(v1);
    PC := 702;
    D.Invoke(D.Target(2),19);
    Exit;
  B702:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 708;
    D.Invoke(D.Target(2),18);
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(714); goto B714 end;
  B714:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(18)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(733); goto B733 end end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Argument();
    if v1=0 then begin D.Step(714); goto B714 end else begin D.Step(735); goto B735 end;
  B735:
    begin D.Step(741); goto B741 end;
  B737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(18)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(662); goto B662 end else begin D.Step(747); goto B747 end;
  B747:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 752;
    D.Enter(4,D.Frame^);
    Exit;
  B752:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 754;
    D.Enter(5,D.Frame^);
    Exit;
  B754:
    begin D.Step(824); goto B824 end;
  B756:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(26)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(775); goto B775 end else begin D.Step(770); goto B770 end;
  B770:
    v1 := D.Global(26);
    D.ResultWord(v1);
    PC := 775;
    D.Invoke(D.Target(2),19);
    Exit;
  B775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(18)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(794); goto B794 end end else begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Argument();
    if v1=0 then begin D.Step(775); goto B775 end else begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 803;
    D.Invoke(D.Target(2),8);
    Exit;
  B803:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v4;
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Global(22)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 824;
    D.IndirectCall();
    Exit;
  B824:
    PC := 825;
    D.Enter(6,D.Frame^);
    Exit;
  B825:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B826, B839, B852, B882;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      826: goto B826;
      839: goto B839;
      852: goto B852;
      882: goto B882;
    else D.Trap('invalid continuation') end;
  B826:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (8));
    D.ResultWord(v5);
    PC := 839;
    D.Invoke(D.Target(2),8);
    Exit;
  B839:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(882); goto B882 end else begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Store(v5);
    v6 := D.Words[D.Global(30)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(-2147483135);
    PC := 882;
    D.IndirectCall();
    Exit;
  B882:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B883, B904, B911, B921, B934, B940, B950, B952, B957, B964, B966, B968, B974, B977, B994, B1000, B1002, B1007;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      883: goto B883;
      904: goto B904;
      911: goto B911;
      921: goto B921;
      934: goto B934;
      940: goto B940;
      950: goto B950;
      952: goto B952;
      957: goto B957;
      964: goto B964;
      966: goto B966;
      968: goto B968;
      974: goto B974;
      977: goto B977;
      994: goto B994;
      1000: goto B1000;
      1002: goto B1002;
      1007: goto B1007;
    else D.Trap('invalid continuation') end;
  B883:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Global(18)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(950); goto B950 end else begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(940); goto B940 end else begin D.Step(911); goto B911 end;
  B911:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(25)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(940); goto B940 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(940); goto B940 end else begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 940;
    D.Invoke(D.Target(2),18);
    Exit;
  B940:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(904); goto B904 end else begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(968); goto B968 end else begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    PC := 964;
    D.Invoke(D.Target(2),19);
    Exit;
  B964:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 966;
    D.Enter(8,D.Frame^);
    Exit;
  B966:
    begin D.Step(952); goto B952 end;
  B968:
    v1 := D.Words[D.Global(26)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1007); goto B1007 end else begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(26)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 = v4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Global(25)];
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(1002); goto B1002 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Global(26);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1000;
    D.Invoke(D.Target(2),20);
    Exit;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1002;
    D.Enter(8,D.Frame^);
    Exit;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=0 then begin D.Step(977); goto B977 end else begin D.Step(1007); goto B1007 end;
  B1007:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(21)];
    v4 := v3 and not (4);
    D.Words[D.Global(21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1022, B1036, B1045, B1049, B1052, B1060, B1065, B1067, B1071, B1081, B1085, B1092, B1100, B1127, B1128, B1154;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1022: goto B1022;
      1036: goto B1036;
      1045: goto B1045;
      1049: goto B1049;
      1052: goto B1052;
      1060: goto B1060;
      1065: goto B1065;
      1067: goto B1067;
      1071: goto B1071;
      1081: goto B1081;
      1085: goto B1085;
      1092: goto B1092;
      1100: goto B1100;
      1127: goto B1127;
      1128: goto B1128;
      1154: goto B1154;
    else D.Trap('invalid continuation') end;
  B1022:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Global(5)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(1081); goto B1081 end else begin D.Step(1036); goto B1036 end;
  B1036:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1049); goto B1049 end else begin D.Step(1045); goto B1045 end;
  B1045:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1071); goto B1071 end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1067); goto B1067 end else begin D.Step(1065); goto B1065 end;
  B1065:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(1067); goto B1067 end;
  B1067:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1052); goto B1052 end else begin D.Step(1081); goto B1081 end;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Global(26);
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1092;
    D.Invoke(D.Target(2),20);
    Exit;
  B1092:
    v1 := D.Words[D.Global(23)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 1100;
    D.Invoke(D.Target(2),8);
    Exit;
  B1100:
    v1 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := v3 and not (2);
    D.Words[D.Global(21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v5;
    v6 := D.Words[D.Global(30)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1127); goto B1127 end;
  B1127:
    D.ReturnFrame();
    Exit;
  B1128:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Store(v5);
    v6 := D.Words[D.Global(30)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1154;
    D.IndirectCall();
    Exit;
  B1154:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1155, B1167, B1173, B1180, B1187, B1191, B1193, B1235, B1252, B1304, B1306, B1313, B1319, B1321, B1375, B1387, B1394, B1416, B1428, B1433, B1442, B1449, B1459, B1477, B1503, B1518, B1522, B1528, B1531, B1533, B1539, B1541, B1543, B1549, B1551, B1560, B1563;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1155: goto B1155;
      1167: goto B1167;
      1173: goto B1173;
      1180: goto B1180;
      1187: goto B1187;
      1191: goto B1191;
      1193: goto B1193;
      1235: goto B1235;
      1252: goto B1252;
      1304: goto B1304;
      1306: goto B1306;
      1313: goto B1313;
      1319: goto B1319;
      1321: goto B1321;
      1375: goto B1375;
      1387: goto B1387;
      1394: goto B1394;
      1416: goto B1416;
      1428: goto B1428;
      1433: goto B1433;
      1442: goto B1442;
      1449: goto B1449;
      1459: goto B1459;
      1477: goto B1477;
      1503: goto B1503;
      1518: goto B1518;
      1522: goto B1522;
      1528: goto B1528;
      1531: goto B1531;
      1533: goto B1533;
      1539: goto B1539;
      1541: goto B1541;
      1543: goto B1543;
      1549: goto B1549;
      1551: goto B1551;
      1560: goto B1560;
      1563: goto B1563;
    else D.Trap('invalid continuation') end;
  B1155:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1167); goto B1167 end;
  B1167:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1442); goto B1442 end else begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := D.Words[D.Global(26)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1442); goto B1442 end else begin D.Step(1180); goto B1180 end;
  B1180:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1191); goto B1191 end end else begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1442); goto B1442 end else begin D.Step(1193); goto B1193 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Global(26)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 507;
    v6 := D.Words[D.Global(18)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Global(26)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+9)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Global(26)];
    v14 := D.Words[D.Global(18)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := LongInt(Int64(v14) + (2));
    v16 := D.Check(D.Frame^+6);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1235;
    D.IndirectCall();
    Exit;
  B1235:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(18)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 <= 252);
    if v7=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1252); goto B1252 end;
  B1252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(26)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := v3 and (255);
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(255) - (v6));
    v8 := v7 and (255);
    v9 := LongInt(RolDWord(Cardinal(v8),16 and 31));
    v10 := v5 or (v9);
    D.Words[D.Check(Int64(v1)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(255) - (v12));
    if (v13<0) or (v13>511) then D.Trap('range');
    v14 := D.Words[D.Global(26)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+4)];
    D.Bytes[D.ByteIndex(v11,v13)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+9)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+2)];
    D.Store(v17);
    v18 := D.Words[D.Check(D.Frame^+9)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := LongInt(Int64(256) - (v21));
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v22);
    PC := 1304;
    D.IndirectCall();
    Exit;
  B1304:
    begin D.Step(1375); goto B1375 end;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1313); goto B1313 end;
  B1313:
    D.Words[D.Check(D.Frame^+7)] := 256;
    begin D.Step(1321); goto B1321 end;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1321); goto B1321 end;
  B1321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(26)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := v3 and (255);
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(511) - (v6));
    v8 := v7 and (255);
    v9 := LongInt(RolDWord(Cardinal(v8),24 and 31));
    v10 := v5 or (v9);
    D.Words[D.Check(Int64(v1)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(511) - (v12));
    if (v13<0) or (v13>511) then D.Trap('range');
    v14 := D.Words[D.Global(26)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+4)];
    D.Bytes[D.ByteIndex(v11,v13)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+9)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+2)];
    D.Store(v17);
    v18 := D.Words[D.Check(D.Frame^+9)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := LongInt(Int64(512) - (v21));
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v22);
    PC := 1375;
    D.IndirectCall();
    Exit;
  B1375:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(5)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1416); goto B1416 end else begin D.Step(1387); goto B1387 end;
  B1387:
    v1 := D.Words[D.Global(21)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1416); goto B1416 end else begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(3) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.Words[D.Global(15)] := 20;
    v6 := D.Words[D.Global(5)];
    v7 := v6 or (1);
    D.Words[D.Global(5)] := v7;
    v8 := D.Words[D.Global(2)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    begin D.Step(1416); goto B1416 end;
  B1416:
    v1 := D.Words[D.Global(18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(18)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    if v4=0 then begin D.Step(1433); goto B1433 end else begin D.Step(1428); goto B1428 end;
  B1428:
    v1 := D.Global(26);
    D.ResultWord(v1);
    PC := 1433;
    D.Invoke(D.Target(2),19);
    Exit;
  B1433:
    v1 := D.Words[D.Global(18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(18)] := v2;
    begin D.Step(1167); goto B1167 end;
  B1442:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(19)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1518); goto B1518 end else begin D.Step(1449); goto B1449 end;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    v2 := D.Words[D.Global(19)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1503); goto B1503 end else begin D.Step(1459); goto B1459 end;
  B1459:
    v1 := D.Words[D.Global(19)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Global(19)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (8));
    D.ResultWord(v6);
    PC := 1477;
    D.Invoke(D.Target(2),8);
    Exit;
  B1477:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(19)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    D.Words[D.Check(D.Frame^+9)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+9)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Global(19)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 1503;
    D.IndirectCall();
    Exit;
  B1503:
    v1 := D.Words[D.Global(19)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(19)] := v2;
    v3 := D.Mask^;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1167); goto B1167 end;
  B1518:
    v1 := D.Words[D.Global(21)];
    if v1=0 then begin D.Step(1560); goto B1560 end else begin D.Step(1522); goto B1522 end;
  B1522:
    v1 := D.Words[D.Global(21)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1528); goto B1528 end;
  B1528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    PC := 1531;
    D.Enter(3,D.Frame^);
    Exit;
  B1531:
    begin D.Step(1551); goto B1551 end;
  B1533:
    v1 := D.Words[D.Global(21)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1539); goto B1539 end;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1541;
    D.Enter(9,D.Frame^);
    Exit;
  B1541:
    begin D.Step(1551); goto B1551 end;
  B1543:
    v1 := D.Words[D.Global(21)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(1551); goto B1551 end else begin D.Step(1549); goto B1549 end;
  B1549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1551;
    D.Enter(7,D.Frame^);
    Exit;
  B1551:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1167); goto B1167 end;
  B1560:
    PC := 1563;
    D.Invoke(D.Target(2),13);
    Exit;
  B1563:
    begin D.Step(1167); goto B1167 end;
  end;
  procedure Routine11;
  label B1566, B1571;
  var v1, v2: LongInt;
  begin
    case PC of
      1566: goto B1566;
      1571: goto B1571;
    else D.Trap('invalid continuation') end;
  B1566:
    v1 := D.Words[D.Global(8)];
    v2 := D.ProcessBase^;
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1571;
    D.Invoke(D.Target(2),14);
    Exit;
  B1571:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1572, B1580, B1586, B1591, B1597, B1600, B1602, B1628, B1642, B1646, B1673, B1694, B1696, B1709, B1726, B1737, B1750, B1762, B1766, B1768, B1778;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1572: goto B1572;
      1580: goto B1580;
      1586: goto B1586;
      1591: goto B1591;
      1597: goto B1597;
      1600: goto B1600;
      1602: goto B1602;
      1628: goto B1628;
      1642: goto B1642;
      1646: goto B1646;
      1673: goto B1673;
      1694: goto B1694;
      1696: goto B1696;
      1709: goto B1709;
      1726: goto B1726;
      1737: goto B1737;
      1750: goto B1750;
      1762: goto B1762;
      1766: goto B1766;
      1768: goto B1768;
      1778: goto B1778;
    else D.Trap('invalid continuation') end;
  B1572:
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    begin D.Step(1580); goto B1580 end;
  B1580:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1586); goto B1586 end;
  B1586:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1602); goto B1602 end else begin D.Step(1591); goto B1591 end;
  B1591:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and (128);
    if v2=0 then begin D.Step(1602); goto B1602 end else begin D.Step(1597); goto B1597 end;
  B1597:
    PC := 1600;
    D.Invoke(D.Target(2),13);
    Exit;
  B1600:
    begin D.Step(1586); goto B1586 end;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := LongInt(RorDWord(Cardinal(v7),16 and 31));
    v9 := v8 and (255);
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(1642); goto B1642 end else begin D.Step(1628); goto B1628 end;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),24 and 31));
    v3 := v2 and (255);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 512;
    begin D.Step(1646); goto B1646 end;
  B1642:
    D.Words[D.Check(D.Frame^+8)] := 256;
    begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>511) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(30)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+9)] := v7;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := Ord(v8 <> 2147483520);
    if v9=0 then begin D.Step(1696); goto B1696 end else begin D.Step(1673); goto B1673 end;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    v5 := D.Check(D.Frame^+5);
    v6 := D.Token(0,11);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v12);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 1694;
    D.IndirectCall();
    Exit;
  B1694:
    D.Release(1);
    begin D.Step(1696); goto B1696 end;
  B1696:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(5)];
    v4 := v3 and (128);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1726); goto B1726 end else begin D.Step(1709); goto B1709 end;
  B1709:
    v1 := D.Words[D.Global(5)];
    v2 := v1 or (128);
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(14)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(4) + (v5));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Global(2)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    begin D.Step(1726); goto B1726 end;
  B1726:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (1);
    D.Words[D.Global(13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1737); goto B1737 end;
  B1737:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Global(11)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1768); goto B1768 end else begin D.Step(1750); goto B1750 end;
  B1750:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(11)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1762); goto B1762 end;
  B1762:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 1766;
    D.Invoke(D.Target(5),12);
    Exit;
  B1766:
    begin D.Step(1778); goto B1778 end;
  B1768:
    v1 := D.Words[D.Global(11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(11)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    begin D.Step(1778); goto B1778 end;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    begin D.Step(1580); goto B1580 end;
  end;
  procedure Routine13;
  label B1782, B1788, B1794, B1799, B1803, B1805, B1816, B1822, B1839, B1840, B1850;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1782: goto B1782;
      1788: goto B1788;
      1794: goto B1794;
      1799: goto B1799;
      1803: goto B1803;
      1805: goto B1805;
      1816: goto B1816;
      1822: goto B1822;
      1839: goto B1839;
      1840: goto B1840;
      1850: goto B1850;
    else D.Trap('invalid continuation') end;
  B1782:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(1788); goto B1788 end;
  B1788:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1794); goto B1794 end;
  B1794:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1799); goto B1799 end;
  B1799:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 1803;
    D.Invoke(D.Target(5),15);
    Exit;
  B1803:
    begin D.Step(1794); goto B1794 end;
  B1805:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(11)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Global(11)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1822); goto B1822 end else begin D.Step(1816); goto B1816 end;
  B1816:
    v1 := D.Words[D.Global(11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(1822); goto B1822 end;
  B1822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(1840); goto B1840 end else begin D.Step(1839); goto B1839 end;
  B1839:
    D.ReturnFrame();
    Exit;
  B1840:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1850;
    D.IndirectCall();
    Exit;
  B1850:
    begin D.Step(1788); goto B1788 end;
  end;
  procedure Routine14;
  label B1852, B1859, B1863;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1852: goto B1852;
      1859: goto B1859;
      1863: goto B1863;
    else D.Trap('invalid continuation') end;
  B1852:
    v1 := D.Global(15);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1863); goto B1863 end else begin D.Step(1859); goto B1859 end;
  B1859:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1863); goto B1863 end;
  B1863:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1864, B1873, B1876, B1888, B1891, B1902, B1905, B1928;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1864: goto B1864;
      1873: goto B1873;
      1876: goto B1876;
      1888: goto B1888;
      1891: goto B1891;
      1902: goto B1902;
      1905: goto B1905;
      1928: goto B1928;
    else D.Trap('invalid continuation') end;
  B1864:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1876); goto B1876 end else begin D.Step(1873); goto B1873 end;
  B1873:
    D.Trap('TRAP 72');
    Exit;
  B1876:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+6)] := v1;
    v3 := D.Words[D.Global(21)];
    v4 := v3 and (2);
    if v4=0 then begin D.Step(1891); goto B1891 end else begin D.Step(1888); goto B1888 end;
  B1888:
    D.Trap('TRAP 72');
    Exit;
  B1891:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 4411969);
    if v3=0 then begin D.Step(1905); goto B1905 end else begin D.Step(1902); goto B1902 end;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(23)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(24)] := v4;
    v5 := D.Words[D.Global(21)];
    v6 := v5 or (2);
    D.Words[D.Global(21)] := v6;
    v7 := D.Words[D.Global(16)];
    v8 := D.ProcessBase^;
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1928;
    D.Invoke(D.Target(2),14);
    Exit;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1931, B1947;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1931: goto B1931;
      1947: goto B1947;
    else D.Trap('invalid continuation') end;
  B1931:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.ResultWord(v3);
    D.ResultWord(-2147483135);
    PC := 1947;
    D.Enter(15,D.Frame^);
    Exit;
  B1947:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1948, B1965, B1970, B1976, B1981, B1986;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1948: goto B1948;
      1965: goto B1965;
      1970: goto B1970;
      1976: goto B1976;
      1981: goto B1981;
      1986: goto B1986;
    else D.Trap('invalid continuation') end;
  B1948:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(1970); goto B1970 end else begin D.Step(1965); goto B1965 end;
  B1965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 141;
    D.ReturnFrame();
    Exit;
  B1970:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1976;
    D.Invoke(D.Target(2),4);
    Exit;
  B1976:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1986); goto B1986 end else begin D.Step(1981); goto B1981 end;
  B1981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 128;
    D.ReturnFrame();
    Exit;
  B1986:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Check(Int64(v10)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    D.Words[D.Check(Int64(v13)+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+8)];
    D.Words[D.Check(Int64(v16)+5)] := v18;
    v19 := D.Words[D.Global(30)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    if (v21<0) or (v21>255) then D.Trap('range');
    v22 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v19)+(v21))] := v22;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2026, B2049;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2026: goto B2026;
      2049: goto B2049;
    else D.Trap('invalid continuation') end;
  B2026:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.Words[D.Global(21)];
    v5 := v4 or (4);
    D.Words[D.Global(21)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(25)] := v6;
    v7 := D.Words[D.Global(16)];
    D.ResultWord(v7);
    PC := 2049;
    D.Invoke(D.Target(2),15);
    Exit;
  B2049:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2060, B2078, B2082, B2084, B2091, B2099, B2125, B2134, B2148, B2173, B2178, B2185, B2189, B2191, B2196, B2200, B2207, B2209, B2216, B2225, B2228, B2231, B2233, B2238, B2243;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2060: goto B2060;
      2078: goto B2078;
      2082: goto B2082;
      2084: goto B2084;
      2091: goto B2091;
      2099: goto B2099;
      2125: goto B2125;
      2134: goto B2134;
      2148: goto B2148;
      2173: goto B2173;
      2178: goto B2178;
      2185: goto B2185;
      2189: goto B2189;
      2191: goto B2191;
      2196: goto B2196;
      2200: goto B2200;
      2207: goto B2207;
      2209: goto B2209;
      2216: goto B2216;
      2225: goto B2225;
      2228: goto B2228;
      2231: goto B2231;
      2233: goto B2233;
      2238: goto B2238;
      2243: goto B2243;
    else D.Trap('invalid continuation') end;
  B2060:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 > 255);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2082); goto B2082 end end else begin D.Step(2078); goto B2078 end;
  B2078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    D.ResultWord(v3);
    begin D.Step(2082); goto B2082 end;
  B2082:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2091); goto B2091 end else begin D.Step(2084); goto B2084 end;
  B2084:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 132;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B2091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2200); goto B2200 end else begin D.Step(2099); goto B2099 end;
  B2099:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Global(30)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(2134); goto B2134 end else begin D.Step(2125); goto B2125 end;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 143;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B2134:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+2)] := 4411969;
    v2 := D.Global(26);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2148;
    D.Invoke(D.Target(2),18);
    Exit;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+6)] := 64;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Token(0,16);
    D.Words[D.Check(Int64(v2)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+7)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2173;
    D.Invoke(D.Target(2),7);
    Exit;
  B2173:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2196); goto B2196 end else begin D.Step(2178); goto B2178 end;
  B2178:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2189); goto B2189 end end else begin D.Step(2185); goto B2185 end;
  B2185:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(2189); goto B2189 end;
  B2189:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2196); goto B2196 end else begin D.Step(2191); goto B2191 end;
  B2191:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    PC := 2196;
    D.Invoke(D.Target(2),15);
    Exit;
  B2196:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2200:
    v1 := -(1);
    v2 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2207;
    D.Invoke(D.Target(5),16);
    Exit;
  B2207:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2216); goto B2216 end else begin D.Step(2209); goto B2209 end;
  B2209:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 134;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B2216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=0));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2233); goto B2233 end else begin D.Step(2225); goto B2225 end;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2231;
    D.Enter(17,D.Frame^);
    Exit;
  B2231:
    begin D.Step(2238); goto B2238 end;
  B2233:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 133;
    begin D.Step(2238); goto B2238 end;
  B2238:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 2243;
    D.Invoke(D.Target(5),12);
    Exit;
  B2243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2246, B2255, B2260, B2273, B2276, B2288, B2294, B2303, B2308;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2246: goto B2246;
      2255: goto B2255;
      2260: goto B2260;
      2273: goto B2273;
      2276: goto B2276;
      2288: goto B2288;
      2294: goto B2294;
      2303: goto B2303;
      2308: goto B2308;
    else D.Trap('invalid continuation') end;
  B2246:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 2255;
    D.Invoke(D.Target(5),15);
    Exit;
  B2255:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 255;
    begin D.Step(2260); goto B2260 end;
  B2260:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2294); goto B2294 end else begin D.Step(2273); goto B2273 end;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2276;
    D.Enter(18,D.Frame^);
    Exit;
  B2276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v4);
    D.ResultWord(2147483520);
    D.ResultWord(258);
    PC := 2288;
    D.IndirectCall();
    Exit;
  B2288:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2294;
    D.Invoke(D.Target(2),5);
    Exit;
  B2294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2260); goto B2260 end else begin D.Step(2303); goto B2303 end;
  B2303:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 2308;
    D.Invoke(D.Target(5),12);
    Exit;
  B2308:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2309, B2321, B2326, B2332, B2337, B2340;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2309: goto B2309;
      2321: goto B2321;
      2326: goto B2326;
      2332: goto B2332;
      2337: goto B2337;
      2340: goto B2340;
    else D.Trap('invalid continuation') end;
  B2309:
    D.Reserve(4);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Token(0,14);
    D.ResultWord(v2);
    PC := 2321;
    D.Invoke(D.Target(5),23);
    Exit;
  B2321:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2326;
    D.Invoke(D.Target(5),3);
    Exit;
  B2326:
    v1 := D.Words[D.Global(33)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2340); goto B2340 end else begin D.Step(2332); goto B2332 end;
  B2332:
    v1 := D.Words[D.Global(33)];
    D.ResultWord(v1);
    PC := 2337;
    D.Invoke(D.Target(1),2);
    Exit;
  B2337:
    v1 := D.Argument();
    PC := 2340;
    D.Enter(20,D.Frame^);
    Exit;
  B2340:
    D.Words[D.Check(D.Frame^+5)] := 38;
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(2)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Global(31)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Global(2)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Global(2)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v10)+0)] := 0;
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Global(31)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Global(2)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v14)+0)] := 0;
    v15 := D.Words[D.Global(3)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v15)+0)] := 30;
    v16 := D.Words[D.Global(3)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v16)+0)] := 1;
    v17 := D.Words[D.Global(3)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v17)+0)] := 2;
    D.Words[D.Global(5)] := 0;
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2399, B2412, B2429, B2433, B2470, B2490, B2516;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2399: goto B2399;
      2412: goto B2412;
      2429: goto B2429;
      2433: goto B2433;
      2470: goto B2470;
      2490: goto B2490;
      2516: goto B2516;
    else D.Trap('invalid continuation') end;
  B2399:
    D.Reserve(2);
    D.Words[D.Global(21)] := 0;
    v1 := -(1);
    D.Words[D.Global(15)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(2412); goto B2412 end;
  B2412:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2412); goto B2412 end else begin D.Step(2429); goto B2429 end;
  B2429:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2433); goto B2433 end;
  B2433:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    v4 := D.Words[D.Global(28)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>1) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v6)*6);
    D.Words[D.Check(Int64(v3)+5)] := v7;
    v8 := D.Words[D.Global(28)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>1) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*6);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (2));
    D.Words[D.Check(Int64(v10)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(2433); goto B2433 end else begin D.Step(2470); goto B2470 end;
  B2470:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    v3 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v3)+10)] := 3;
    v4 := D.Words[D.Global(28)];
    D.Words[D.Global(17)] := v4;
    D.Words[D.Global(18)] := v4;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(2490); goto B2490 end;
  B2490:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    v4 := D.Words[D.Global(29)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>2) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v6)*6);
    D.Words[D.Check(Int64(v3)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(2490); goto B2490 end else begin D.Step(2516); goto B2516 end;
  B2516:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v1)+17)] := v2;
    v3 := D.Words[D.Global(29)];
    D.Words[D.Global(20)] := v3;
    D.Words[D.Global(19)] := v3;
    D.Words[D.Global(26)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(14)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2541;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2541: goto B2541;
    else D.Trap('invalid continuation') end;
  B2541:
    D.Reserve(2);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 38;
    v3 := D.Words[D.Global(31)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Global(31)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2571, B2575, B2595, B2598, B2604, B2606, B2610, B2616, B2618, B2622, B2633, B2636, B2640, B2652, B2655, B2659, B2665, B2672, B2683, B2685, B2689, B2711, B2734, B2746, B2750, B2754, B2757, B2758, B2761, B2766;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2571: goto B2571;
      2575: goto B2575;
      2595: goto B2595;
      2598: goto B2598;
      2604: goto B2604;
      2606: goto B2606;
      2610: goto B2610;
      2616: goto B2616;
      2618: goto B2618;
      2622: goto B2622;
      2633: goto B2633;
      2636: goto B2636;
      2640: goto B2640;
      2652: goto B2652;
      2655: goto B2655;
      2659: goto B2659;
      2665: goto B2665;
      2672: goto B2672;
      2683: goto B2683;
      2685: goto B2685;
      2689: goto B2689;
      2711: goto B2711;
      2734: goto B2734;
      2746: goto B2746;
      2750: goto B2750;
      2754: goto B2754;
      2757: goto B2757;
      2758: goto B2758;
      2761: goto B2761;
      2766: goto B2766;
    else D.Trap('invalid continuation') end;
  B2571:
    D.Reserve(3);
    PC := 2575;
    D.Enter(22,D.Frame^);
    Exit;
  B2575:
    D.Words[D.Global(4)] := 1261568;
    D.Words[D.Global(2)] := 1573048;
    D.Words[D.Global(3)] := 1638584;
    PC := 2595;
    D.Enter(23,D.Frame^);
    Exit;
  B2595:
    PC := 2598;
    D.Invoke(D.Target(5),33);
    Exit;
  B2598:
    v1 := D.Token(0,21);
    D.ResultWord(v1);
    PC := 2604;
    D.Invoke(D.Target(5),40);
    Exit;
  B2604:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2610); goto B2610 end else begin D.Step(2606); goto B2606 end;
  B2606:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2610:
    v1 := D.Token(0,14);
    D.ResultWord(v1);
    PC := 2616;
    D.Invoke(D.Target(5),22);
    Exit;
  B2616:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2622); goto B2622 end else begin D.Step(2618); goto B2618 end;
  B2618:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2622:
    v1 := D.Words[D.Global(8)];
    v2 := D.Token(0,12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(128);
    D.ResultWord(31);
    PC := 2633;
    D.Invoke(D.Target(2),9);
    Exit;
  B2633:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2640); goto B2640 end else begin D.Step(2636); goto B2636 end;
  B2636:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2640:
    v1 := D.Words[D.Global(16)];
    v2 := D.Token(0,10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(128);
    D.ResultWord(30);
    PC := 2652;
    D.Invoke(D.Target(2),9);
    Exit;
  B2652:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2659); goto B2659 end else begin D.Step(2655); goto B2655 end;
  B2655:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2659:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2665;
    D.Invoke(D.Target(5),11);
    Exit;
  B2665:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 2672;
    D.Invoke(D.Target(5),11);
    Exit;
  B2672:
    v1 := D.Global(9);
    v2 := D.Token(0,13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(512);
    PC := 2683;
    D.Invoke(D.Target(5),41);
    Exit;
  B2683:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2689); goto B2689 end else begin D.Step(2685); goto B2685 end;
  B2685:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2689:
    D.Words[D.Check(D.Frame^+5)] := 19;
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Token(0,2);
    v4 := D.Words[D.Global(32)];
    v5 := D.Global(6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(512);
    D.ResultWord(v5);
    PC := 2711;
    D.Invoke(D.Target(5),24);
    Exit;
  B2711:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Global(7);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v7;
    v8 := D.Words[D.Global(9)];
    D.ResultWord(v8);
    PC := 2734;
    D.Invoke(D.Target(5),2);
    Exit;
  B2734:
    v1 := D.Pool()+4;
    v2 := D.Global(33);
    v3 := D.Token(0,19);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2746;
    D.Invoke(D.Target(1),1);
    Exit;
  B2746:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(2754); goto B2754 end else begin D.Step(2750); goto B2750 end;
  B2750:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2754:
    PC := 2757;
    D.Invoke(D.Target(6),8);
    Exit;
  B2757:
    PC := 2758;
    D.Enter(1,D.Frame^);
    Exit;
  B2758:
    PC := 2761;
    D.Invoke(D.Target(5),1);
    Exit;
  B2761:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 2766;
    D.Invoke(D.Target(5),9);
    Exit;
  B2766:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2767, B2803;
  begin
    case PC of
      2767: goto B2767;
      2803: goto B2803;
    else D.Trap('invalid continuation') end;
  B2767:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(23)] := 2147483520;
    D.Words[D.Global(26)] := 2147483520;
    D.Words[D.Global(33)] := 2147483520;
    D.Words[D.Global(33)] := 2147483520;
    PC := 2803;
    D.Enter(24,D.Frame^);
    Exit;
  B2803:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    100..135: Routine1;
    163..416: Routine2;
    418..478: Routine4;
    479..500: Routine5;
    531..544: Routine6;
    574..825: Routine3;
    826..882: Routine8;
    883..1007: Routine7;
    1022..1154: Routine9;
    1155..1563: Routine10;
    1566..1571: Routine11;
    1572..1778: Routine12;
    1782..1850: Routine13;
    1852..1863: Routine14;
    1864..1928: Routine15;
    1931..1947: Routine16;
    1948..1986: Routine17;
    2026..2049: Routine18;
    2060..2243: Routine19;
    2246..2308: Routine20;
    2309..2340: Routine21;
    2399..2516: Routine22;
    2541..2541: Routine23;
    2571..2766: Routine24;
    2767..2803: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
