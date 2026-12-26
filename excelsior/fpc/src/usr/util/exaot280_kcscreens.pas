unit ExAot280_kcScreens;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from util/kcScreens.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init280(var Image: TCodeModule);
procedure Run280(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init280(var Image: TCodeModule);
  const DataBytes: array[0..199] of Byte = (
    107,99,83,99,114,101,101,110,115,0,0,0,68,9,0,0,96,1,0,0,100,1,0,0,104,1,0,0,108,1,0,0,
    247,3,0,0,35,6,0,0,44,6,0,0,232,4,0,0,165,5,0,0,72,3,0,0,49,6,0,0,211,3,0,0,
    139,6,0,0,202,6,0,0,234,6,0,0,144,7,0,0,153,8,0,0,205,8,0,0,218,8,0,0,181,7,0,0,
    6,9,0,0,28,9,0,0,231,8,0,0,137,8,0,0,40,8,0,0,37,9,0,0,180,0,0,0,193,0,0,0,
    206,0,0,0,219,0,0,0,15,1,0,0,28,1,0,0,53,1,0,0,114,1,0,0,132,1,0,0,208,1,0,0,
    34,2,0,0,83,2,0,0,159,2,0,0,97,2,0,0,234,2,0,0,157,3,0,0,182,4,0,0,87,5,0,0,
    7,0,0,0,21,0,0,0);

  begin with Image do begin
    Name := 'kcScreens'; Path := Name+'.pas';
    Pool := 3; Procs := 45; Code := Procs;
    Multi := 1; Extra := 21;
    Globals := 29; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 34;
    Imports[2].Target := 7;
  end end;

procedure Run280(var PC: Integer; const D: TDirectContext);
  procedure Routine27;
  label B180, B189, B191;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      180: goto B180;
      189: goto B189;
      191: goto B191;
    else D.Trap('invalid continuation') end;
  B180:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(191); goto B191 end else begin D.Step(189); goto B189 end;
  B189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B193, B202, B204;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      193: goto B193;
      202: goto B202;
      204: goto B204;
    else D.Trap('invalid continuation') end;
  B193:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(204); goto B204 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B206, B215, B218;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      206: goto B206;
      215: goto B215;
      218: goto B218;
    else D.Trap('invalid continuation') end;
  B206:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 215;
    D.Enter(28,D.Frame^);
    Exit;
  B215:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 218;
    D.Enter(27,D.Frame^);
    Exit;
  B218:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B219, B228, B239, B255, B270;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      219: goto B219;
      228: goto B228;
      239: goto B239;
      255: goto B255;
      270: goto B270;
    else D.Trap('invalid continuation') end;
  B219:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(270); goto B270 end else begin D.Step(228); goto B228 end;
  B228:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(255); goto B255 end else begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>83) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(239); goto B239 end else begin D.Step(255); goto B255 end;
  B255:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>83) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(83);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 270;
    D.Invoke(D.Target(1),6);
    Exit;
  B270:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B271, B279, B283;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      271: goto B271;
      279: goto B279;
      283: goto B283;
    else D.Trap('invalid continuation') end;
  B271:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(283); goto B283 end else begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 283;
    D.Invoke(D.Target(1),28);
    Exit;
  B283:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B284, B297, B301, B304, B308;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      284: goto B284;
      297: goto B297;
      301: goto B301;
      304: goto B304;
      308: goto B308;
    else D.Trap('invalid continuation') end;
  B284:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(301); goto B301 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 301;
    D.Invoke(D.Target(1),37);
    Exit;
  B301:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(308); goto B308 end else begin D.Step(304); goto B304 end;
  B304:
    D.ResultWord(1);
    PC := 308;
    D.Invoke(D.Target(1),28);
    Exit;
  B308:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B309, B318, B323, B327, B329, B336, B340, B341, B347, B351;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      309: goto B309;
      318: goto B318;
      323: goto B323;
      327: goto B327;
      329: goto B329;
      336: goto B336;
      340: goto B340;
      341: goto B341;
      347: goto B347;
      351: goto B351;
    else D.Trap('invalid continuation') end;
  B309:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(15)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(341); goto B341 end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(327); goto B327 end else begin D.Step(323); goto B323 end;
  B323:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(329); goto B329 end;
  B327:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+24)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(351); goto B351 end else begin D.Step(336); goto B336 end;
  B336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 340;
    D.Invoke(D.Target(1),29);
    Exit;
  B340:
    D.ReturnFrame();
    Exit;
  B341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(351); goto B351 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 351;
    D.Invoke(D.Target(1),38);
    Exit;
  B351:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B352;
  var v1, v2: LongInt;
  begin
    case PC of
      352: goto B352;
    else D.Trap('invalid continuation') end;
  B352:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(14)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B356;
  var v1, v2: LongInt;
  begin
    case PC of
      356: goto B356;
    else D.Trap('invalid continuation') end;
  B356:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(12)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B360;
  var v1, v2: LongInt;
  begin
    case PC of
      360: goto B360;
    else D.Trap('invalid continuation') end;
  B360:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(13)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B364, B369;
  var v1, v2: LongInt;
  begin
    case PC of
      364: goto B364;
      369: goto B369;
    else D.Trap('invalid continuation') end;
  B364:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 369;
    D.Invoke(D.Target(1),27);
    Exit;
  B369:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B370;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      370: goto B370;
    else D.Trap('invalid continuation') end;
  B370:
    D.Reserve(1);
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(15)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Global(15)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Cardinal(v6) shl (4 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Global(14)];
    v10 := LongInt(Cardinal(v9) shl (3 and 31));
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(D.Frame^+4)] := v11;
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B388, B394, B399, B406, B411, B417, B423, B429, B435, B443, B447, B455, B457, B462;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      388: goto B388;
      394: goto B394;
      399: goto B399;
      406: goto B406;
      411: goto B411;
      417: goto B417;
      423: goto B423;
      429: goto B429;
      435: goto B435;
      443: goto B443;
      447: goto B447;
      455: goto B455;
      457: goto B457;
      462: goto B462;
    else D.Trap('invalid continuation') end;
  B388:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(399); goto B399 end else begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(462); goto B462 end else begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(457); goto B457 end else begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(457); goto B457 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(447); goto B447 end else begin D.Step(429); goto B429 end;
  B429:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(457); goto B457 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 443;
    D.Enter(27,D.Frame^);
    Exit;
  B443:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 455;
    D.Enter(27,D.Frame^);
    Exit;
  B455:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(457); goto B457 end;
  B457:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(406); goto B406 end;
  B462:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B464, B472, B481, B486, B491, B497, B503, B509, B515, B523, B527, B535, B537, B542, B545;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      464: goto B464;
      472: goto B472;
      481: goto B481;
      486: goto B486;
      491: goto B491;
      497: goto B497;
      503: goto B503;
      509: goto B509;
      515: goto B515;
      523: goto B523;
      527: goto B527;
      535: goto B535;
      537: goto B537;
      542: goto B542;
      545: goto B545;
    else D.Trap('invalid continuation') end;
  B464:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(481); goto B481 end else begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(486); goto B486 end;
  B481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(542); goto B542 end else begin D.Step(491); goto B491 end;
  B491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(537); goto B537 end else begin D.Step(497); goto B497 end;
  B497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(537); goto B537 end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(527); goto B527 end else begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(537); goto B537 end else begin D.Step(515); goto B515 end;
  B515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 523;
    D.Enter(27,D.Frame^);
    Exit;
  B523:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 535;
    D.Enter(27,D.Frame^);
    Exit;
  B535:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(537); goto B537 end;
  B537:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(486); goto B486 end;
  B542:
    D.Trap('TRAP 70');
    Exit;
  B545:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B546, B580, B583, B585, B588, B591, B594;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      546: goto B546;
      580: goto B580;
      583: goto B583;
      585: goto B585;
      588: goto B588;
      591: goto B591;
      594: goto B594;
    else D.Trap('invalid continuation') end;
  B546:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (14));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(v6) + (v6));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Check(v10);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := D.Bytes[D.ByteIndex(v13,v11)];
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := v14 and (7);
    v16 := D.Words[D.Global(15)];
    v17 := LongInt(Int64(v15) + (v16));
    D.Words[D.Check(D.Frame^+8)] := v17;
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := SarLongInt(v18,4 and 31);
    v20 := D.Words[D.Global(15)];
    v21 := LongInt(Int64(v19) + (v20));
    D.Words[D.Check(D.Frame^+9)] := v21;
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := Ord((Cardinal(3)<32) and Odd(Cardinal(v22) shr (3 and 31)));
    if v23=0 then begin D.Step(585); goto B585 end else begin D.Step(580); goto B580 end;
  B580:
    D.ResultWord(1);
    PC := 583;
    D.Enter(31,D.Frame^);
    Exit;
  B583:
    begin D.Step(588); goto B588 end;
  B585:
    D.ResultWord(0);
    PC := 588;
    D.Enter(31,D.Frame^);
    Exit;
  B588:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 591;
    D.Enter(32,D.Frame^);
    Exit;
  B591:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 594;
    D.Enter(33,D.Frame^);
    Exit;
  B594:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B595, B604;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      595: goto B595;
      604: goto B604;
    else D.Trap('invalid continuation') end;
  B595:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 604;
    D.Invoke(D.Target(1),8);
    Exit;
  B604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B609, B622, B638, B662;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      609: goto B609;
      622: goto B622;
      638: goto B638;
      662: goto B662;
    else D.Trap('invalid continuation') end;
  B609:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 622;
    D.Enter(37,D.Frame^);
    Exit;
  B622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 638;
    D.Enter(38,D.Frame^);
    Exit;
  B638:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Int64(v5) + (v5));
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v9)+1)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    v18 := LongInt(Int64(v15) - (v17));
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v18);
    PC := 662;
    D.Invoke(D.Target(1),6);
    Exit;
  B662:
    v1 := D.Global(9);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v3) - (v5));
    Inc(D.Words[D.Check(v1)],v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B671, B697, B702, B717, B719, B733, B738, B743, B745;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      671: goto B671;
      697: goto B697;
      702: goto B702;
      717: goto B717;
      719: goto B719;
      733: goto B733;
      738: goto B738;
      743: goto B743;
      745: goto B745;
    else D.Trap('invalid continuation') end;
  B671:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v7) + (14));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := LongInt(Int64(v9) + (v9));
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Check(v13);
    if (v14<0) or (v14>D.Words[D.Check(v15+1)]) then D.Trap('dynamic array range');
    v16 := D.Words[v15];
    v17 := D.Bytes[D.ByteIndex(v16,v14)];
    D.Words[D.Check(D.Frame^+10)] := v17;
    begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(738); goto B738 end else begin D.Step(702); goto B702 end;
  B702:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (14));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Bytes[D.ByteIndex(v11,v9)];
    v13 := Ord(v1 <> v12);
    if v13=0 then begin D.Step(733); goto B733 end else begin D.Step(717); goto B717 end;
  B717:
    PC := 719;
    D.Enter(40,D.Frame^);
    Exit;
  B719:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Bytes[D.ByteIndex(v10,v8)];
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v12;
    begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(697); goto B697 end;
  B738:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(745); goto B745 end else begin D.Step(743); goto B743 end;
  B743:
    PC := 745;
    D.Enter(40,D.Frame^);
    Exit;
  B745:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B746, B757, B770, B776, B781, B788, B790, B794, B799, B800, B805, B812, B827, B836;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      746: goto B746;
      757: goto B757;
      770: goto B770;
      776: goto B776;
      781: goto B781;
      788: goto B788;
      790: goto B790;
      794: goto B794;
      799: goto B799;
      800: goto B800;
      805: goto B805;
      812: goto B812;
      827: goto B827;
      836: goto B836;
    else D.Trap('invalid continuation') end;
  B746:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(770); goto B770 end else begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    begin D.Step(776); goto B776 end;
  B770:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(776); goto B776 end;
  B776:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(794); goto B794 end else begin D.Step(781); goto B781 end;
  B781:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 788;
    D.Enter(35,D.Frame^);
    Exit;
  B788:
    v1 := D.Argument();
    if v1=0 then begin D.Step(794); goto B794 end else begin D.Step(790); goto B790 end;
  B790:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(776); goto B776 end;
  B794:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(800); goto B800 end else begin D.Step(799); goto B799 end;
  B799:
    D.ReturnFrame();
    Exit;
  B800:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(776); goto B776 end else begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 812;
    D.Enter(36,D.Frame^);
    Exit;
  B812:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 827;
    D.Enter(27,D.Frame^);
    Exit;
  B827:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 836;
    D.Enter(39,D.Frame^);
    Exit;
  B836:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(800); goto B800 end;
  end;
  procedure Routine10;
  label B840, B848, B854, B855, B873, B877, B886, B892, B899, B902, B908, B915, B918, B924;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      840: goto B840;
      848: goto B848;
      854: goto B854;
      855: goto B855;
      873: goto B873;
      877: goto B877;
      886: goto B886;
      892: goto B892;
      899: goto B899;
      902: goto B902;
      908: goto B908;
      915: goto B915;
      918: goto B918;
      924: goto B924;
    else D.Trap('invalid continuation') end;
  B840:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(924); goto B924 end else begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(855); goto B855 end else begin D.Step(854); goto B854 end;
  B854:
    D.ReturnFrame();
    Exit;
  B855:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+11)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(886); goto B886 end else begin D.Step(873); goto B873 end;
  B873:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 877;
    D.Enter(41,D.Frame^);
    Exit;
  B877:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(873); goto B873 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(899); goto B899 end else begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    begin D.Step(902); goto B902 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(5)] := v2;
    begin D.Step(902); goto B902 end;
  B902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(915); goto B915 end else begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    begin D.Step(918); goto B918 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Global(6)] := v2;
    begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+6)] := 2147483520;
    begin D.Step(924); goto B924 end;
  B924:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B925, B940, B945, B952, B954, B958, B963, B964, B975;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      925: goto B925;
      940: goto B940;
      945: goto B945;
      952: goto B952;
      954: goto B954;
      958: goto B958;
      963: goto B963;
      964: goto B964;
      975: goto B975;
    else D.Trap('invalid continuation') end;
  B925:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(958); goto B958 end else begin D.Step(945); goto B945 end;
  B945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 952;
    D.Enter(35,D.Frame^);
    Exit;
  B952:
    v1 := D.Argument();
    if v1=0 then begin D.Step(958); goto B958 end else begin D.Step(954); goto B954 end;
  B954:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(940); goto B940 end;
  B958:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(964); goto B964 end else begin D.Step(963); goto B963 end;
  B963:
    D.ReturnFrame();
    Exit;
  B964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 975;
    D.Enter(39,D.Frame^);
    Exit;
  B975:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(940); goto B940 end;
  end;
  procedure Routine12;
  label B979, B988, B989, B1001, B1005, B1014;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      979: goto B979;
      988: goto B988;
      989: goto B989;
      1001: goto B1001;
      1005: goto B1005;
      1014: goto B1014;
    else D.Trap('invalid continuation') end;
  B979:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+10)];
    if v3=0 then begin D.Step(989); goto B989 end else begin D.Step(988); goto B988 end;
  B988:
    D.ReturnFrame();
    Exit;
  B989:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1014); goto B1014 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1005;
    D.Enter(42,D.Frame^);
    Exit;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1001); goto B1001 end else begin D.Step(1014); goto B1014 end;
  B1014:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1015, B1024, B1026, B1056, B1082, B1111, B1131, B1151, B1162, B1196, B1205;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      1015: goto B1015;
      1024: goto B1024;
      1026: goto B1026;
      1056: goto B1056;
      1082: goto B1082;
      1111: goto B1111;
      1131: goto B1131;
      1151: goto B1151;
      1162: goto B1162;
      1196: goto B1196;
      1205: goto B1205;
    else D.Trap('invalid continuation') end;
  B1015:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 1024;
    D.Invoke(D.Target(3),1);
    Exit;
  B1024:
    PC := 1026;
    D.Enter(34,D.Frame^);
    Exit;
  B1026:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(Int64(v7)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v11) + (12));
    v13 := LongInt(Int64(v12) + (1));
    v14 := -(1);
    D.Words[D.Check(Int64(v13)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(8);
    PC := 1056;
    D.Invoke(D.Target(3),3);
    Exit;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := LongInt(Int64(v9) + (14));
    v11 := LongInt(Int64(v10) + (1));
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(8);
    PC := 1082;
    D.Invoke(D.Target(3),3);
    Exit;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+6)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+9)] := 0;
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v5)+10)] := 1;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+11)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(1205); goto B1205 end else begin D.Step(1111); goto B1111 end;
  B1111:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 1131;
    D.Invoke(D.Target(3),3);
    Exit;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 1151;
    D.Invoke(D.Target(3),3);
    Exit;
  B1151:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1162); goto B1162 end;
  B1162:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    D.Bytes[D.ByteIndex(v10,v8)] := Byte(32);
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v11) + (14));
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Check(v12);
    if (v13<0) or (v13>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    v16 := LongInt(Int64(v13) + (v13));
    v17 := LongInt(Int64(v15) + (v16));
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Check(v17);
    if (v18<0) or (v18>D.Words[D.Check(v19+1)]) then D.Trap('dynamic array range');
    v20 := D.Words[v19];
    v21 := D.Words[D.Check(D.Frame^+11)];
    D.Bytes[D.ByteIndex(v20,v18)] := Byte(v21);
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := LongInt(Int64(v22) + (1));
    D.Words[D.Check(D.Frame^+10)] := v23;
    v24 := D.Words[D.Check(D.Frame^+14)];
    v25 := Ord(v23 > v24);
    if v25=0 then begin D.Step(1162); goto B1162 end else begin D.Step(1196); goto B1196 end;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1111); goto B1111 end else begin D.Step(1205); goto B1205 end;
  B1205:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B1206, B1221, B1226, B1233, B1235, B1246, B1251, B1255;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1206: goto B1206;
      1221: goto B1221;
      1226: goto B1226;
      1233: goto B1233;
      1235: goto B1235;
      1246: goto B1246;
      1251: goto B1251;
      1255: goto B1255;
    else D.Trap('invalid continuation') end;
  B1206:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    begin D.Step(1221); goto B1221 end;
  B1221:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1255); goto B1255 end else begin D.Step(1226); goto B1226 end;
  B1226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1233;
    D.Enter(35,D.Frame^);
    Exit;
  B1233:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1246;
    D.Enter(27,D.Frame^);
    Exit;
  B1246:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    PC := 1251;
    D.Enter(39,D.Frame^);
    Exit;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1221); goto B1221 end;
  B1255:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1256, B1264, B1265, B1271, B1275, B1278, B1280, B1281, B1293, B1297, B1306, B1312, B1317, B1322, B1325, B1339, B1356, B1358, B1366;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1256: goto B1256;
      1264: goto B1264;
      1265: goto B1265;
      1271: goto B1271;
      1275: goto B1275;
      1278: goto B1278;
      1280: goto B1280;
      1281: goto B1281;
      1293: goto B1293;
      1297: goto B1297;
      1306: goto B1306;
      1312: goto B1312;
      1317: goto B1317;
      1322: goto B1322;
      1325: goto B1325;
      1339: goto B1339;
      1356: goto B1356;
      1358: goto B1358;
      1366: goto B1366;
    else D.Trap('invalid continuation') end;
  B1256:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1265); goto B1265 end else begin D.Step(1264); goto B1264 end;
  B1264:
    D.ReturnFrame();
    Exit;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+11)];
    if v2=0 then begin D.Step(1339); goto B1339 end else begin D.Step(1271); goto B1271 end;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1278); goto B1278 end end else begin D.Step(1275); goto B1275 end;
  B1275:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1278); goto B1278 end;
  B1278:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1281); goto B1281 end else begin D.Step(1280); goto B1280 end;
  B1280:
    D.ReturnFrame();
    Exit;
  B1281:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1293); goto B1293 end;
  B1293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1297;
    D.Enter(43,D.Frame^);
    Exit;
  B1297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1293); goto B1293 end else begin D.Step(1306); goto B1306 end;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1317); goto B1317 end else begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    begin D.Step(1317); goto B1317 end;
  B1317:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1322); goto B1322 end;
  B1322:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+6)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v6)+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v8;
    D.ReturnFrame();
    Exit;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+6)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v7;
    v8 := D.Words[D.Global(6)];
    v9 := Ord(v8 = 2147483520);
    if v9=0 then begin D.Step(1358); goto B1358 end else begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(6)] := v1;
    begin D.Step(1358); goto B1358 end;
  B1358:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+11)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1366;
    D.Enter(12,D.Frame^);
    Exit;
  B1366:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B1367, B1384, B1389, B1396, B1399, B1406, B1411, B1417, B1431, B1436, B1440, B1444;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1367: goto B1367;
      1384: goto B1384;
      1389: goto B1389;
      1396: goto B1396;
      1399: goto B1399;
      1406: goto B1406;
      1411: goto B1411;
      1417: goto B1417;
      1431: goto B1431;
      1436: goto B1436;
      1440: goto B1440;
      1444: goto B1444;
    else D.Trap('invalid continuation') end;
  B1367:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1444); goto B1444 end else begin D.Step(1389); goto B1389 end;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1396;
    D.Enter(35,D.Frame^);
    Exit;
  B1396:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1399); goto B1399 end;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1406;
    D.Enter(36,D.Frame^);
    Exit;
  B1406:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1411;
    D.Enter(27,D.Frame^);
    Exit;
  B1411:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1436); goto B1436 end else begin D.Step(1417); goto B1417 end;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) - (v8));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1431;
    D.Enter(27,D.Frame^);
    Exit;
  B1431:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    PC := 1436;
    D.Enter(39,D.Frame^);
    Exit;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1384); goto B1384 end;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1384); goto B1384 end;
  B1444:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1445, B1453, B1454, B1460, B1464, B1468, B1470, B1471, B1483, B1487, B1496, B1501, B1504, B1510, B1515, B1535, B1540, B1542, B1555, B1559, B1570;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1445: goto B1445;
      1453: goto B1453;
      1454: goto B1454;
      1460: goto B1460;
      1464: goto B1464;
      1468: goto B1468;
      1470: goto B1470;
      1471: goto B1471;
      1483: goto B1483;
      1487: goto B1487;
      1496: goto B1496;
      1501: goto B1501;
      1504: goto B1504;
      1510: goto B1510;
      1515: goto B1515;
      1535: goto B1535;
      1540: goto B1540;
      1542: goto B1542;
      1555: goto B1555;
      1559: goto B1559;
      1570: goto B1570;
    else D.Trap('invalid continuation') end;
  B1445:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1454); goto B1454 end else begin D.Step(1453); goto B1453 end;
  B1453:
    D.ReturnFrame();
    Exit;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+11)];
    if v2=0 then begin D.Step(1535); goto B1535 end else begin D.Step(1460); goto B1460 end;
  B1460:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1468); goto B1468 end end else begin D.Step(1464); goto B1464 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(1468); goto B1468 end;
  B1468:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1471); goto B1471 end else begin D.Step(1470); goto B1470 end;
  B1470:
    D.ReturnFrame();
    Exit;
  B1471:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1496); goto B1496 end else begin D.Step(1483); goto B1483 end;
  B1483:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1487;
    D.Enter(44,D.Frame^);
    Exit;
  B1487:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1483); goto B1483 end else begin D.Step(1496); goto B1496 end;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1501); goto B1501 end;
  B1501:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(5)] := v2;
    begin D.Step(1504); goto B1504 end;
  B1504:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1515); goto B1515 end else begin D.Step(1510); goto B1510 end;
  B1510:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    begin D.Step(1515); goto B1515 end;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(Int64(v5)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+7)] := v10;
    v11 := D.Words[D.Global(2)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v13)+7)] := v14;
    D.ReturnFrame();
    Exit;
  B1535:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1542); goto B1542 end else begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v1;
    begin D.Step(1542); goto B1542 end;
  B1542:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v3)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1555); goto B1555 end;
  B1555:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    begin D.Step(1559); goto B1559 end;
  B1559:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+10)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+11)] := 1;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 1570;
    D.Enter(12,D.Frame^);
    Exit;
  B1570:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1571, B1576, B1579;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1571: goto B1571;
      1576: goto B1576;
      1579: goto B1579;
    else D.Trap('invalid continuation') end;
  B1571:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    if v3=0 then begin D.Step(1579); goto B1579 end else begin D.Step(1576); goto B1576 end;
  B1576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    begin D.Step(1579); goto B1579 end;
  B1579:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1580;
  var v1, v2: LongInt;
  begin
    case PC of
      1580: goto B1580;
    else D.Trap('invalid continuation') end;
  B1580:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+10)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1585, B1590, B1604, B1620, B1636, B1645, B1656, B1667, B1674;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1585: goto B1585;
      1590: goto B1590;
      1604: goto B1604;
      1620: goto B1620;
      1636: goto B1636;
      1645: goto B1645;
      1656: goto B1656;
      1667: goto B1667;
      1674: goto B1674;
    else D.Trap('invalid continuation') end;
  B1585:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1590;
    D.Enter(10,D.Frame^);
    Exit;
  B1590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1645); goto B1645 end else begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1620;
    D.Invoke(D.Target(3),3);
    Exit;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1636;
    D.Invoke(D.Target(3),3);
    Exit;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1604); goto B1604 end else begin D.Step(1645); goto B1645 end;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 1656;
    D.Invoke(D.Target(3),3);
    Exit;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 1667;
    D.Invoke(D.Target(3),3);
    Exit;
  B1667:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 1674;
    D.Invoke(D.Target(3),2);
    Exit;
  B1674:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1675, B1694, B1729, B1732, B1737;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1675: goto B1675;
      1694: goto B1694;
      1729: goto B1729;
      1732: goto B1732;
      1737: goto B1737;
    else D.Trap('invalid continuation') end;
  B1675:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    PC := 1694;
    D.Enter(10,D.Frame^);
    Exit;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v3)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := LongInt(Int64(v11) + (v13));
    D.Words[D.Check(Int64(v10)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v15)+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v17)+7)] := v18;
    v19 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v19)+11)] := 1;
    v20 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v20)+10)] := 0;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := Ord(v21 <> 2147483520);
    if v22=0 then begin D.Step(1732); goto B1732 end else begin D.Step(1729); goto B1729 end;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    begin D.Step(1732); goto B1732 end;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 1737;
    D.Enter(12,D.Frame^);
    Exit;
  B1737:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1738, B1755, B1767;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1738: goto B1738;
      1755: goto B1755;
      1767: goto B1767;
    else D.Trap('invalid continuation') end;
  B1738:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v8);
    PC := 1755;
    D.Enter(29,D.Frame^);
    Exit;
  B1755:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v8);
    PC := 1767;
    D.Enter(29,D.Frame^);
    Exit;
  B1767:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1770, B1787, B1790, B1802, B1849, B1853, B1865, B1868, B1878, B1883, B1894, B1896, B1900, B1904, B1917, B1921, B1933;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      1770: goto B1770;
      1787: goto B1787;
      1790: goto B1790;
      1802: goto B1802;
      1849: goto B1849;
      1853: goto B1853;
      1865: goto B1865;
      1868: goto B1868;
      1878: goto B1878;
      1883: goto B1883;
      1894: goto B1894;
      1896: goto B1896;
      1900: goto B1900;
      1904: goto B1904;
      1917: goto B1917;
      1921: goto B1921;
      1933: goto B1933;
    else D.Trap('invalid continuation') end;
  B1770:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    v11 := LongInt(Int64(v8) - (v10));
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 1787;
    D.Enter(27,D.Frame^);
    Exit;
  B1787:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1790;
    D.Enter(34,D.Frame^);
    Exit;
  B1790:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1849); goto B1849 end else begin D.Step(1802); goto B1802 end;
  B1802:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Check(v8);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) + (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    if (v18<0) or (v18>v19) then D.Trap('range');
    v20 := D.Bytes[D.ByteIndex(v15,v18)];
    D.Bytes[D.ByteIndex(v14,v12)] := Byte(v20);
    v21 := D.Words[D.Check(D.Frame^+14)];
    v22 := LongInt(Int64(v21) + (14));
    v23 := D.Words[D.Check(D.Frame^+14)];
    v24 := D.Words[D.Check(Int64(v23)+8)];
    v25 := D.Check(v22);
    if (v24<0) or (v24>D.Words[D.Check(v25+1)]) then D.Trap('dynamic array range');
    v26 := D.Words[v25];
    v27 := LongInt(Int64(v24) + (v24));
    v28 := LongInt(Int64(v26) + (v27));
    v29 := D.Words[D.Check(D.Frame^+14)];
    v30 := D.Words[D.Check(Int64(v29)+9)];
    v31 := D.Words[D.Check(D.Frame^+9)];
    v32 := LongInt(Int64(v30) + (v31));
    v33 := D.Check(v28);
    if (v32<0) or (v32>D.Words[D.Check(v33+1)]) then D.Trap('dynamic array range');
    v34 := D.Words[v33];
    v35 := D.Words[D.Check(D.Frame^+13)];
    D.Bytes[D.ByteIndex(v34,v32)] := Byte(v35);
    v36 := D.Words[D.Check(D.Frame^+9)];
    v37 := LongInt(Int64(v36) + (1));
    D.Words[D.Check(D.Frame^+9)] := v37;
    v38 := D.Words[D.Check(D.Frame^+15)];
    v39 := Ord(v37 > v38);
    if v39=0 then begin D.Step(1802); goto B1802 end else begin D.Step(1849); goto B1849 end;
  B1849:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(1868); goto B1868 end else begin D.Step(1853); goto B1853 end;
  B1853:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 1865;
    D.Enter(27,D.Frame^);
    Exit;
  B1865:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    D.ReturnFrame();
    Exit;
  B1868:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+11)] := v7;
    begin D.Step(1878); goto B1878 end;
  B1878:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1921); goto B1921 end else begin D.Step(1883); goto B1883 end;
  B1883:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1894;
    D.Enter(35,D.Frame^);
    Exit;
  B1894:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1900); goto B1900 end else begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1878); goto B1878 end;
  B1900:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1904;
    D.Enter(27,D.Frame^);
    Exit;
  B1904:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := LongInt(Int64(v9) - (v10));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 1917;
    D.Enter(39,D.Frame^);
    Exit;
  B1917:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1878); goto B1878 end;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 1933;
    D.Enter(27,D.Frame^);
    Exit;
  B1933:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1936, B1956, B1970, B1972;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1936: goto B1936;
      1956: goto B1956;
      1970: goto B1970;
      1972: goto B1972;
    else D.Trap('invalid continuation') end;
  B1936:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(2);
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 83;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1956;
    D.Invoke(D.Target(2),4);
    Exit;
  B1956:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(83);
    D.ResultWord(0);
    D.SaveValues();
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v3);
    D.ResultWord(83);
    PC := 1970;
    D.Invoke(D.Target(2),1);
    Exit;
  B1970:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1972;
    D.Enter(15,D.Frame^);
    Exit;
  B1972:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1973, B2008, B2014, B2026, B2029, B2044, B2047, B2059, B2066, B2070, B2073, B2085;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      1973: goto B1973;
      2008: goto B2008;
      2014: goto B2014;
      2026: goto B2026;
      2029: goto B2029;
      2044: goto B2044;
      2047: goto B2047;
      2059: goto B2059;
      2066: goto B2066;
      2070: goto B2070;
      2073: goto B2073;
      2085: goto B2085;
    else D.Trap('invalid continuation') end;
  B1973:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := LongInt(Int64(v3) + (12));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(v6) + (v6));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+9)];
    v13 := D.Check(v10);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v14,v12)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v16) + (14));
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+8)];
    v20 := D.Check(v17);
    if (v19<0) or (v19>D.Words[D.Check(v20+1)]) then D.Trap('dynamic array range');
    v21 := D.Words[v20];
    v22 := LongInt(Int64(v19) + (v19));
    v23 := LongInt(Int64(v21) + (v22));
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(Int64(v24)+9)];
    v26 := D.Check(v23);
    if (v25<0) or (v25>D.Words[D.Check(v26+1)]) then D.Trap('dynamic array range');
    v27 := D.Words[v26];
    D.ResultWord(v27);
    D.ResultWord(v25);
    D.SaveValues();
    PC := 2008;
    D.Enter(34,D.Frame^);
    Exit;
  B2008:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    if v6=0 then begin D.Step(2029); goto B2029 end else begin D.Step(2014); goto B2014 end;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 2026;
    D.Enter(27,D.Frame^);
    Exit;
  B2026:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    D.ReturnFrame();
    Exit;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 2044;
    D.Enter(35,D.Frame^);
    Exit;
  B2044:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2073); goto B2073 end else begin D.Step(2047); goto B2047 end;
  B2047:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := LongInt(Int64(v7) + (v9));
    D.ResultWord(v5);
    D.ResultWord(v10);
    PC := 2059;
    D.Enter(38,D.Frame^);
    Exit;
  B2059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2066;
    D.Enter(37,D.Frame^);
    Exit;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2070;
    D.Invoke(D.Target(1),1);
    Exit;
  B2070:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2073); goto B2073 end;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 2085;
    D.Enter(27,D.Frame^);
    Exit;
  B2085:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2088, B2097, B2102, B2111, B2116, B2128, B2132, B2137, B2144, B2149, B2158, B2165, B2170, B2179, B2184;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2088: goto B2088;
      2097: goto B2097;
      2102: goto B2102;
      2111: goto B2111;
      2116: goto B2116;
      2128: goto B2128;
      2132: goto B2132;
      2137: goto B2137;
      2144: goto B2144;
      2149: goto B2149;
      2158: goto B2158;
      2165: goto B2165;
      2170: goto B2170;
      2179: goto B2179;
      2184: goto B2184;
    else D.Trap('invalid continuation') end;
  B2088:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2097;
    D.Enter(14,D.Frame^);
    Exit;
  B2097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2102;
    D.Enter(20,D.Frame^);
    Exit;
  B2102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 2111;
    D.Enter(17,D.Frame^);
    Exit;
  B2111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2116;
    D.Enter(20,D.Frame^);
    Exit;
  B2116:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(2158); goto B2158 end else begin D.Step(2128); goto B2128 end;
  B2128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2132;
    D.Enter(14,D.Frame^);
    Exit;
  B2132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2137;
    D.Enter(20,D.Frame^);
    Exit;
  B2137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (2));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2144;
    D.Enter(18,D.Frame^);
    Exit;
  B2144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2149;
    D.Enter(20,D.Frame^);
    Exit;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2128); goto B2128 end else begin D.Step(2158); goto B2158 end;
  B2158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2165;
    D.Enter(14,D.Frame^);
    Exit;
  B2165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2170;
    D.Enter(20,D.Frame^);
    Exit;
  B2170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 2179;
    D.Enter(17,D.Frame^);
    Exit;
  B2179:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2184;
    D.Enter(20,D.Frame^);
    Exit;
  B2184:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2185, B2200;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2185: goto B2185;
      2200: goto B2200;
    else D.Trap('invalid continuation') end;
  B2185:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 2200;
    D.Enter(23,D.Frame^);
    Exit;
  B2200:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2201, B2211, B2212, B2217, B2229, B2245, B2252;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2201: goto B2201;
      2211: goto B2211;
      2212: goto B2212;
      2217: goto B2217;
      2229: goto B2229;
      2245: goto B2245;
      2252: goto B2252;
    else D.Trap('invalid continuation') end;
  B2201:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(2212); goto B2212 end else begin D.Step(2211); goto B2211 end;
  B2211:
    D.ReturnFrame();
    Exit;
  B2212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(84);
    PC := 2217;
    D.Enter(27,D.Frame^);
    Exit;
  B2217:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2245); goto B2245 end else begin D.Step(2229); goto B2229 end;
  B2229:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>83) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2229); goto B2229 end else begin D.Step(2245); goto B2245 end;
  B2245:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(83);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 2252;
    D.Enter(15,D.Frame^);
    Exit;
  B2252:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2253, B2265;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2253: goto B2253;
      2265: goto B2265;
    else D.Trap('invalid continuation') end;
  B2253:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 2265;
    D.Enter(14,D.Frame^);
    Exit;
  B2265:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2266, B2278;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2266: goto B2266;
      2278: goto B2278;
    else D.Trap('invalid continuation') end;
  B2266:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) - (v7));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 2278;
    D.Enter(14,D.Frame^);
    Exit;
  B2278:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2279, B2291, B2303, B2309;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2279: goto B2279;
      2291: goto B2291;
      2303: goto B2303;
      2309: goto B2309;
    else D.Trap('invalid continuation') end;
  B2279:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2291;
    D.Invoke(D.Target(2),1);
    Exit;
  B2291:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2303;
    D.Enter(14,D.Frame^);
    Exit;
  B2303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 2309;
    D.Enter(15,D.Frame^);
    Exit;
  B2309:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2310, B2329, B2331;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2310: goto B2310;
      2329: goto B2329;
      2331: goto B2331;
    else D.Trap('invalid continuation') end;
  B2310:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(0);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 2329;
    D.Invoke(D.Target(2),1);
    Exit;
  B2329:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2331;
    D.Enter(15,D.Frame^);
    Exit;
  B2331:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2332, B2340;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2332: goto B2332;
      2340: goto B2340;
    else D.Trap('invalid continuation') end;
  B2332:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2340;
    D.Enter(14,D.Frame^);
    Exit;
  B2340:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2341, B2354, B2358, B2362, B2371;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2341: goto B2341;
      2354: goto B2354;
      2358: goto B2358;
      2362: goto B2362;
      2371: goto B2371;
    else D.Trap('invalid continuation') end;
  B2341:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2371); goto B2371 end else begin D.Step(2354); goto B2354 end;
  B2354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 2358;
    D.Enter(41,D.Frame^);
    Exit;
  B2358:
    D.ResultWord(0);
    PC := 2362;
    D.Invoke(D.Target(1),13);
    Exit;
  B2362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2354); goto B2354 end else begin D.Step(2371); goto B2371 end;
  B2371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2372, B2383, B2387, B2391, B2481, B2484;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36: LongInt;
  begin
    case PC of
      2372: goto B2372;
      2383: goto B2383;
      2387: goto B2387;
      2391: goto B2391;
      2481: goto B2481;
      2484: goto B2484;
    else D.Trap('invalid continuation') end;
  B2372:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    PC := 2383;
    D.Invoke(D.Target(1),41);
    Exit;
  B2383:
    D.ResultWord(0);
    PC := 2387;
    D.Invoke(D.Target(1),27);
    Exit;
  B2387:
    D.ResultWord(2);
    PC := 2391;
    D.Invoke(D.Target(1),12);
    Exit;
  B2391:
    D.Words[D.Global(14)] := 0;
    v1 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Global(13)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+22)];
    D.Words[D.Global(14)] := v6;
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.Words[D.Global(15)] := v8;
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    D.Words[D.Global(16)] := v10;
    v11 := D.Words[D.Global(3)];
    D.Words[D.Global(24)] := v11;
    v12 := LongInt(Int64(v11) + (5));
    v13 := D.Bytes[D.ByteIndex(v12,0)];
    D.Words[D.Global(19)] := v13;
    v14 := D.Words[D.Global(24)];
    v15 := LongInt(Int64(v14) + (5));
    v16 := D.Bytes[D.ByteIndex(v15,2)];
    D.Words[D.Global(20)] := v16;
    v17 := D.Words[D.Global(24)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    D.Words[D.Global(17)] := v18;
    v19 := D.Words[D.Global(24)];
    v20 := LongInt(Int64(v19) + (5));
    v21 := LongInt(Int64(v20) + (2));
    v22 := D.Bytes[D.ByteIndex(v21,0)];
    D.Words[D.Global(21)] := v22;
    v23 := D.Words[D.Global(24)];
    v24 := LongInt(Int64(v23) + (5));
    v25 := LongInt(Int64(v24) + (2));
    v26 := D.Bytes[D.ByteIndex(v25,2)];
    D.Words[D.Global(22)] := v26;
    v27 := D.Words[D.Global(24)];
    v28 := D.Words[D.Check(Int64(v27)+3)];
    D.Words[D.Global(18)] := v28;
    v29 := D.Words[D.Global(3)];
    v30 := D.Words[D.Check(Int64(v29)+2)];
    D.Words[D.Global(10)] := v30;
    v31 := D.Words[D.Global(3)];
    v32 := D.Words[D.Check(Int64(v31)+4)];
    v33 := LongInt(Int64(v32) - (1));
    D.Words[D.Global(11)] := v33;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 0;
    v34 := D.Global(2);
    v35 := D.Words[D.Global(10)];
    v36 := D.Words[D.Global(11)];
    D.ResultWord(v34);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v35);
    D.ResultWord(v36);
    PC := 2481;
    D.Enter(5,D.Frame^);
    Exit;
  B2481:
    PC := 2484;
    D.Invoke(D.Target(1),9);
    Exit;
  B2484:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+11)] := 1;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+10)] := 0;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Global(6)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    180..191: Routine27;
    193..204: Routine28;
    206..218: Routine29;
    219..270: Routine30;
    271..283: Routine31;
    284..308: Routine32;
    309..351: Routine33;
    352..352: Routine1;
    356..356: Routine2;
    360..360: Routine3;
    364..369: Routine4;
    370..370: Routine34;
    388..462: Routine35;
    464..545: Routine36;
    546..594: Routine37;
    595..604: Routine38;
    609..662: Routine40;
    671..745: Routine39;
    746..836: Routine41;
    840..924: Routine10;
    925..975: Routine42;
    979..1014: Routine12;
    1015..1205: Routine5;
    1206..1255: Routine43;
    1256..1366: Routine8;
    1367..1444: Routine44;
    1445..1570: Routine9;
    1571..1579: Routine6;
    1580..1580: Routine7;
    1585..1674: Routine11;
    1675..1737: Routine13;
    1738..1767: Routine14;
    1770..1933: Routine15;
    1936..1972: Routine16;
    1973..2085: Routine20;
    2088..2184: Routine25;
    2185..2200: Routine24;
    2201..2252: Routine17;
    2253..2265: Routine18;
    2266..2278: Routine19;
    2279..2309: Routine23;
    2310..2331: Routine21;
    2332..2340: Routine22;
    2341..2371: Routine26;
    2372..2484: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
