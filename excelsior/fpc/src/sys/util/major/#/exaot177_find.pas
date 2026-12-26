unit ExAot177_find;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from #/find.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init177(var Image: TCodeModule);
procedure Run177(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init177(var Image: TCodeModule);
  const DataBytes: array[0..947] of Byte = (
    102,105,110,100,0,0,0,0,111,112,101,110,0,0,0,0,99,108,111,115,101,0,0,0,34,37,115,34,32,37,37,115,
    92,110,0,0,34,37,115,34,32,37,37,115,92,110,0,0,34,37,115,34,92,110,37,42,99,94,32,37,37,115,92,110,
    0,0,0,0,37,45,49,54,115,0,0,0,37,45,51,50,115,0,0,0,63,0,0,0,94,88,92,110,0,0,0,0,
    37,99,92,110,0,0,0,0,37,115,40,34,37,115,34,41,32,37,37,115,92,110,0,0,0,0,0,0,0,0,0,0,
    37,115,92,110,0,0,0,0,103,101,116,95,99,116,105,109,101,0,0,0,103,101,116,95,119,116,105,109,101,0,0,0,
    0,0,0,0,0,0,0,0,37,115,92,110,0,0,0,0,46,46,0,0,32,32,34,102,105,110,100,34,32,32,102,105,
    110,100,32,38,32,112,114,111,99,101,115,115,105,110,103,32,102,105,108,101,115,32,117,116,105,108,105,116,121,32,112,114,
    111,103,114,97,109,32,40,99,41,32,75,82,79,78,79,83,92,110,117,115,97,103,101,58,92,110,32,32,32,102,105,110,
    100,32,91,45,113,118,102,100,122,121,93,32,123,102,105,108,101,95,116,114,101,101,125,32,91,116,105,109,101,115,93,32,
    91,99,109,100,61,99,111,109,109,97,110,100,93,92,110,0,32,32,116,105,109,101,115,58,92,110,32,32,32,32,32,32,
    91,97,102,116,101,114,61,116,105,109,101,93,32,91,98,101,102,111,114,101,61,116,105,109,101,93,32,91,99,97,102,116,
    101,114,61,116,105,109,101,93,32,91,99,98,101,102,111,114,101,61,116,105,109,101,93,92,110,32,32,32,32,32,32,116,
    105,109,101,32,61,32,91,100,100,47,109,109,47,121,121,44,93,91,104,104,58,109,109,91,46,115,93,93,92,110,32,32,
    32,32,32,32,32,32,32,32,32,124,32,91,121,121,35,100,100,35,109,109,44,93,91,104,104,58,109,109,91,46,115,93,
    93,92,110,0,32,32,99,111,109,109,97,110,100,58,92,110,32,32,32,32,32,32,97,110,121,32,115,116,114,105,110,103,
    32,99,111,110,116,97,105,110,105,110,103,32,115,111,109,101,32,116,105,109,101,115,32,34,37,115,34,92,110,92,110,0,
    32,32,32,45,113,32,32,110,111,32,113,117,101,114,121,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,
    118,32,32,110,111,32,109,101,115,115,97,103,101,115,32,38,32,113,117,101,114,121,92,110,32,32,32,45,102,32,32,110,
    111,32,99,111,110,118,101,110,116,105,111,110,97,108,32,102,105,108,101,115,32,32,32,45,100,32,32,110,111,32,100,105,
    114,101,99,116,111,114,105,101,115,92,110,32,32,32,45,122,32,32,110,111,32,110,111,100,101,115,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,45,121,32,32,110,111,32,115,121,115,116,101,109,32,102,105,108,101,115,92,110,92,
    110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,76,101,103,44,32,78,111,118,32,50,50,32,57,48,92,110,0,0,0,
    67,111,109,109,97,110,100,32,115,116,114,105,110,103,32,119,105,116,104,111,117,116,32,34,37,37,115,34,92,110,0,0,
    105,108,108,101,103,97,108,32,116,105,109,101,32,115,112,101,99,105,102,105,99,97,116,105,111,110,92,110,0,0,0,0,
    0,0,0,0,97,102,116,101,114,0,0,0,98,101,102,111,114,101,0,0,99,97,102,116,101,114,0,0,99,98,101,102,
    111,114,101,0,105,110,118,97,108,105,100,32,116,105,109,101,32,114,97,110,103,101,0,0,99,109,100,0,0,0,0,0,
    213,5,0,0,76,0,0,0,104,0,0,0,129,0,0,0,192,0,0,0,213,0,0,0,230,0,0,0,237,1,0,0,
    179,1,0,0,209,2,0,0,149,2,0,0,179,2,0,0,81,3,0,0,189,3,0,0,88,4,0,0,234,3,0,0,
    243,4,0,0,205,4,0,0,188,5,0,0,6,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'find'; Path := Name+'.pas';
    Pool := 216; Procs := 19; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 36; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 3;
    Imports[1].Target := 43;
    Imports[2].Target := 37;
    Imports[3].Target := 46;
    Imports[4].Target := 45;
    Imports[5].Target := 34;
    Imports[6].Target := 41;
    Imports[7].Target := 7;
    Imports[8].Target := 56;
    Imports[9].Target := 36;
    Imports[10].Target := 76;
    Imports[11].Target := 6;
  end end;

procedure Run177(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B76, B98, B103;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      76: goto B76;
      98: goto B98;
      103: goto B103;
    else D.Trap('invalid continuation') end;
  B76:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+6;
    v6 := D.Reserve(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v6);
    v7 := D.Take();
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 98;
    D.Invoke(D.Target(5),7);
    Exit;
  B98:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B103:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B104, B126;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      104: goto B104;
      126: goto B126;
    else D.Trap('invalid continuation') end;
  B104:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+9;
    v6 := D.Reserve(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v6);
    v7 := D.Take();
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 126;
    D.Invoke(D.Target(5),7);
    Exit;
  B126:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B129, B138, B139, B147, B153, B155, B186, B188, B191;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      129: goto B129;
      138: goto B138;
      139: goto B139;
      147: goto B147;
      153: goto B153;
      155: goto B155;
      186: goto B186;
      188: goto B188;
      191: goto B191;
    else D.Trap('invalid continuation') end;
  B129:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(2),4);
    if v3=0 then begin D.Step(139); goto B139 end else begin D.Step(138); goto B138 end;
  B138:
    D.ReturnFrame();
    Exit;
  B139:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := Ord(v1 <> 132);
    if v2=0 then begin D.Step(155); goto B155 end else begin D.Step(147); goto B147 end;
  B147:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 153;
    D.Enter(1,D.Frame^);
    Exit;
  B153:
    begin D.Step(188); goto B188 end;
  B155:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.Pool()+12;
    v3 := D.Reserve(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.ExternalWord(D.Target(2),3);
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.Words[D.Check(Int64(v4)+2)] := 32;
    D.RestoreValues(v4);
    D.ResultWord(2);
    PC := 186;
    D.Invoke(D.Target(5),7);
    Exit;
  B186:
    D.Release(3);
    begin D.Step(188); goto B188 end;
  B188:
    D.Finished^ := True;
    Exit;
  B191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B192, B198, B199, B209, B212;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      192: goto B192;
      198: goto B198;
      199: goto B199;
      209: goto B209;
      212: goto B212;
    else D.Trap('invalid continuation') end;
  B192:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(199); goto B199 end else begin D.Step(198); goto B198 end;
  B198:
    D.ReturnFrame();
    Exit;
  B199:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 209;
    D.Invoke(D.Target(5),7);
    Exit;
  B209:
    D.Finished^ := True;
    Exit;
  B212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B213, B229;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      213: goto B213;
      229: goto B229;
    else D.Trap('invalid continuation') end;
  B213:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(9),1);
    v4 := D.Check(Int64(v3)+22);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 229;
    D.Invoke(D.Target(9),4);
    Exit;
  B229:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B230, B238, B240, B245, B250, B262, B266, B278, B280, B290, B295, B306, B312, B318, B324, B330, B334, B337, B341, B343, B349, B359, B361, B373, B375, B381, B384, B390, B393, B399, B401, B407, B410, B416, B418, B424, B430, B434;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      230: goto B230;
      238: goto B238;
      240: goto B240;
      245: goto B245;
      250: goto B250;
      262: goto B262;
      266: goto B266;
      278: goto B278;
      280: goto B280;
      290: goto B290;
      295: goto B295;
      306: goto B306;
      312: goto B312;
      318: goto B318;
      324: goto B324;
      330: goto B330;
      334: goto B334;
      337: goto B337;
      341: goto B341;
      343: goto B343;
      349: goto B349;
      359: goto B359;
      361: goto B361;
      373: goto B373;
      375: goto B375;
      381: goto B381;
      384: goto B384;
      390: goto B390;
      393: goto B393;
      399: goto B399;
      401: goto B401;
      407: goto B407;
      410: goto B410;
      416: goto B416;
      418: goto B418;
      424: goto B424;
      430: goto B430;
      434: goto B434;
    else D.Trap('invalid continuation') end;
  B230:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(240); goto B240 end else begin D.Step(238); goto B238 end;
  B238:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 245;
    D.Invoke(D.Target(7),1);
    Exit;
  B245:
    v1 := D.Argument();
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(266); goto B266 end else begin D.Step(250); goto B250 end;
  B250:
    v1 := D.Pool()+17;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 262;
    D.Invoke(D.Target(5),5);
    Exit;
  B262:
    D.Release(1);
    begin D.Step(280); goto B280 end;
  B266:
    v1 := D.Pool()+19;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 278;
    D.Invoke(D.Target(5),5);
    Exit;
  B278:
    D.Release(1);
    begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Pool()+21;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 290;
    D.Invoke(D.Target(5),5);
    Exit;
  B290:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 295;
    D.Invoke(D.Target(1),1);
    Exit;
  B295:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(334); goto B334 end end else begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 78);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(334); goto B334 end end else begin D.Step(312); goto B312 end;
  B312:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 81);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(334); goto B334 end end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 24);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(334); goto B334 end end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 65);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(334); goto B334 end end else begin D.Step(330); goto B330 end;
  B330:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 73);
    D.ResultWord(v2);
    begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(343); goto B343 end else begin D.Step(337); goto B337 end;
  B337:
    D.ResultWord(1);
    PC := 341;
    D.Invoke(D.Target(1),7);
    Exit;
  B341:
    begin D.Step(290); goto B290 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(361); goto B361 end else begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Pool()+22;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 359;
    D.Invoke(D.Target(5),5);
    Exit;
  B359:
    begin D.Step(375); goto B375 end;
  B361:
    v1 := D.Pool()+24;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 373;
    D.Invoke(D.Target(5),5);
    Exit;
  B373:
    D.Release(1);
    begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 81);
    if v2=0 then begin D.Step(384); goto B384 end else begin D.Step(381); goto B381 end;
  B381:
    D.Finished^ := True;
    Exit;
  B384:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(393); goto B393 end else begin D.Step(390); goto B390 end;
  B390:
    D.Words[D.Global(20)] := 1;
    begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 65);
    if v2=0 then begin D.Step(401); goto B401 end else begin D.Step(399); goto B399 end;
  B399:
    D.Words[D.Global(5)] := 0;
    begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 97);
    if v2=0 then begin D.Step(410); goto B410 end else begin D.Step(407); goto B407 end;
  B407:
    D.Words[D.Global(19)] := 1;
    begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(418); goto B418 end else begin D.Step(416); goto B416 end;
  B416:
    D.Words[D.Global(5)] := 0;
    begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 89);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(434); goto B434 end end else begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 65);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(434); goto B434 end end else begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 24);
    D.ResultWord(v2);
    begin D.Step(434); goto B434 end;
  B434:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B435, B458, B469, B492;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      435: goto B435;
      458: goto B458;
      469: goto B469;
      492: goto B492;
    else D.Trap('invalid continuation') end;
  B435:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (6));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (7));
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) + (v12));
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(1);
    PC := 458;
    D.Invoke(D.Target(10),3);
    Exit;
  B458:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(492); goto B492 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v8,v9)];
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(469); goto B469 end else begin D.Step(492); goto B492 end;
  B492:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B493, B507, B529, B543, B547, B549, B575, B584, B590, B593, B598, B601, B604, B613, B614, B622, B626, B628, B630, B642, B644, B651, B660;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      493: goto B493;
      507: goto B507;
      529: goto B529;
      543: goto B543;
      547: goto B547;
      549: goto B549;
      575: goto B575;
      584: goto B584;
      590: goto B590;
      593: goto B593;
      598: goto B598;
      601: goto B601;
      604: goto B604;
      613: goto B613;
      614: goto B614;
      622: goto B622;
      626: goto B626;
      628: goto B628;
      630: goto B630;
      642: goto B642;
      644: goto B644;
      651: goto B651;
      660: goto B660;
    else D.Trap('invalid continuation') end;
  B493:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 507;
    D.Invoke(D.Target(7),1);
    Exit;
  B507:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v5 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(584); goto B584 end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(17)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(549); goto B549 end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 547;
    D.Enter(8,D.Frame^);
    Exit;
  B547:
    begin D.Step(575); goto B575 end;
  B549:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(17)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Words[D.Global(16)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Global(17)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Int64(v9) + (v9));
    v12 := LongInt(Int64(v8) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (1));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v14);
    PC := 575;
    D.Enter(8,D.Frame^);
    Exit;
  B575:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(529); goto B529 end else begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 590;
    D.Enter(8,D.Frame^);
    Exit;
  B590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 593;
    D.Enter(5,D.Frame^);
    Exit;
  B593:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(614); goto B614 end else begin D.Step(598); goto B598 end;
  B598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 601;
    D.Enter(6,D.Frame^);
    Exit;
  B601:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(614); goto B614 end else begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 613;
    D.Invoke(D.Target(10),3);
    Exit;
  B613:
    D.ReturnFrame();
    Exit;
  B614:
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+31;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(644); goto B644 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Global(19)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(628); goto B628 end end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Argument();
    if v1=0 then begin D.Step(644); goto B644 end else begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Pool()+32;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 642;
    D.Invoke(D.Target(5),5);
    Exit;
  B642:
    D.Release(1);
    begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 651;
    D.Invoke(D.Target(12),3);
    Exit;
  B651:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 660;
    D.Invoke(D.Target(10),3);
    Exit;
  B660:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B661, B673, B687;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      661: goto B661;
      673: goto B673;
      687: goto B687;
    else D.Trap('invalid continuation') end;
  B661:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(v5);
    PC := 673;
    D.Invoke(D.Target(3),24);
    Exit;
  B673:
    v1 := D.Pool()+26;
    v2 := D.Reserve(0);
    v3 := D.Pool()+34;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 687;
    D.Enter(4,D.Frame^);
    Exit;
  B687:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B691, B703, B717;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      691: goto B691;
      703: goto B703;
      717: goto B717;
    else D.Trap('invalid continuation') end;
  B691:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(v5);
    PC := 703;
    D.Invoke(D.Target(3),24);
    Exit;
  B703:
    v1 := D.Pool()+26;
    v2 := D.Reserve(0);
    v3 := D.Pool()+37;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 717;
    D.Enter(4,D.Frame^);
    Exit;
  B717:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B721, B737, B740, B752, B766, B773, B779, B785, B790, B795, B800, B803, B805, B806, B809, B811, B815, B818, B826, B829, B833, B834, B846;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      721: goto B721;
      737: goto B737;
      740: goto B740;
      752: goto B752;
      766: goto B766;
      773: goto B773;
      779: goto B779;
      785: goto B785;
      790: goto B790;
      795: goto B795;
      800: goto B800;
      803: goto B803;
      805: goto B805;
      806: goto B806;
      809: goto B809;
      811: goto B811;
      815: goto B815;
      818: goto B818;
      826: goto B826;
      829: goto B829;
      833: goto B833;
      834: goto B834;
      846: goto B846;
    else D.Trap('invalid continuation') end;
  B721:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 737;
    D.Invoke(D.Target(2),12);
    Exit;
  B737:
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(806); goto B806 end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Pool()+40;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 752;
    D.Invoke(D.Target(3),1);
    Exit;
  B752:
    v1 := D.Pool()+26;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 766;
    D.Enter(4,D.Frame^);
    Exit;
  B766:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 773;
    D.Enter(11,D.Frame^);
    Exit;
  B773:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 779;
    D.Enter(10,D.Frame^);
    Exit;
  B779:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 785;
    D.Invoke(D.Target(3),4);
    Exit;
  B785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(803); goto B803 end end else begin D.Step(790); goto B790 end;
  B790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(803); goto B803 end end else begin D.Step(795); goto B795 end;
  B795:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(803); goto B803 end end else begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Argument();
    if v1=0 then begin D.Step(806); goto B806 end else begin D.Step(805); goto B805 end;
  B805:
    D.ReturnFrame();
    Exit;
  B806:
    PC := 809;
    D.Invoke(D.Target(9),7);
    Exit;
  B809:
    v1 := D.Argument();
    if v1=0 then begin D.Step(826); goto B826 end else begin D.Step(811); goto B811 end;
  B811:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(818); goto B818 end else begin D.Step(815); goto B815 end;
  B815:
    D.Finished^ := True;
    Exit;
  B818:
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+41;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(834); goto B834 end else begin D.Step(829); goto B829 end;
  B829:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 833;
    D.Enter(7,D.Frame^);
    Exit;
  B833:
    D.ReturnFrame();
    Exit;
  B834:
    v1 := D.Pool()+42;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 846;
    D.Invoke(D.Target(6),12);
    Exit;
  B846:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B849, B864, B867, B872, B874, B881, B886, B896, B898, B902, B910, B913, B917, B919, B922, B925, B927, B930, B933, B935, B938, B941, B945, B946, B948, B951, B956;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      849: goto B849;
      864: goto B864;
      867: goto B867;
      872: goto B872;
      874: goto B874;
      881: goto B881;
      886: goto B886;
      896: goto B896;
      898: goto B898;
      902: goto B902;
      910: goto B910;
      913: goto B913;
      917: goto B917;
      919: goto B919;
      922: goto B922;
      925: goto B925;
      927: goto B927;
      930: goto B930;
      933: goto B933;
      935: goto B935;
      938: goto B938;
      941: goto B941;
      945: goto B945;
      946: goto B946;
      948: goto B948;
      951: goto B951;
      956: goto B956;
    else D.Trap('invalid continuation') end;
  B849:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Global(18);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 864;
    D.Invoke(D.Target(2),1);
    Exit;
  B864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 867;
    D.Enter(3,D.Frame^);
    Exit;
  B867:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 872;
    D.Invoke(D.Target(2),5);
    Exit;
  B872:
    v1 := D.Argument();
    if v1=0 then begin D.Step(948); goto B948 end else begin D.Step(874); goto B874 end;
  B874:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    D.Words[D.Global(19)] := v2;
    D.Words[D.Global(20)] := 0;
    begin D.Step(881); goto B881 end;
  B881:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(867); goto B867 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 896;
    D.Invoke(D.Target(2),9);
    Exit;
  B896:
    v1 := D.Argument();
    if v1=0 then begin D.Step(867); goto B867 end else begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 902;
    D.Enter(3,D.Frame^);
    Exit;
  B902:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+44;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(941); goto B941 end end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(917); goto B917 end end else begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (13);
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(917); goto B917 end;
  B917:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(941); goto B941 end end else begin D.Step(919); goto B919 end;
  B919:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(925); goto B925 end end else begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (1);
    D.ResultWord(v2);
    begin D.Step(925); goto B925 end;
  B925:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(941); goto B941 end end else begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(933); goto B933 end end else begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (4);
    D.ResultWord(v2);
    begin D.Step(933); goto B933 end;
  B933:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(941); goto B941 end end else begin D.Step(935); goto B935 end;
  B935:
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(941); goto B941 end end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (8);
    D.ResultWord(v2);
    begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(881); goto B881 end else begin D.Step(945); goto B945 end;
  B945:
    PC := 946;
    D.Enter(9,D.Frame^);
    Exit;
  B946:
    begin D.Step(881); goto B881 end;
  B948:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 951;
    D.Enter(3,D.Frame^);
    Exit;
  B951:
    v1 := D.Global(18);
    D.ResultWord(v1);
    PC := 956;
    D.Invoke(D.Target(2),16);
    Exit;
  B956:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B957, B968, B979, B990, B1001;
  var v1, v2: LongInt;
  begin
    case PC of
      957: goto B957;
      968: goto B968;
      979: goto B979;
      990: goto B990;
      1001: goto B1001;
    else D.Trap('invalid continuation') end;
  B957:
    v1 := D.Pool()+45;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(123);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 968;
    D.Invoke(D.Target(6),12);
    Exit;
  B968:
    v1 := D.Pool()+76;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(147);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 979;
    D.Invoke(D.Target(6),12);
    Exit;
  B979:
    v1 := D.Pool()+113;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(59);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 990;
    D.Invoke(D.Target(6),12);
    Exit;
  B990:
    v1 := D.Pool()+128;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(221);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1001;
    D.Invoke(D.Target(6),12);
    Exit;
  B1001:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1002, B1022, B1046, B1047, B1072, B1081, B1111;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1002: goto B1002;
      1022: goto B1022;
      1046: goto B1046;
      1047: goto B1047;
      1072: goto B1072;
      1081: goto B1081;
      1111: goto B1111;
    else D.Trap('invalid continuation') end;
  B1002:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Global(16);
    v6 := D.Global(17);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(8);
    PC := 1022;
    D.Invoke(D.Target(10),3);
    Exit;
  B1022:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(17)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v8 < v9);
    if v10=0 then begin D.Step(1047); goto B1047 end else begin D.Step(1046); goto B1046 end;
  B1046:
    D.ReturnFrame();
    Exit;
  B1047:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(17)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(1);
    PC := 1072;
    D.Invoke(D.Target(10),3);
    Exit;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1111); goto B1111 end else begin D.Step(1081); goto B1081 end;
  B1081:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(17)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Check(v5);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+4)];
    if (v13<0) or (v13>v15) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v12,v13)];
    D.Bytes[D.ByteIndex(v10,v8)] := Byte(v16);
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+7)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := Ord(v18 > v19);
    if v20=0 then begin D.Step(1081); goto B1081 end else begin D.Step(1111); goto B1111 end;
  B1111:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1112, B1133, B1138, B1145, B1155, B1160, B1172, B1177, B1182, B1185, B1194, B1199, B1204, B1209, B1213, B1224, B1228;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1112: goto B1112;
      1133: goto B1133;
      1138: goto B1138;
      1145: goto B1145;
      1155: goto B1155;
      1160: goto B1160;
      1172: goto B1172;
      1177: goto B1177;
      1182: goto B1182;
      1185: goto B1185;
      1194: goto B1194;
      1199: goto B1199;
      1204: goto B1204;
      1209: goto B1209;
      1213: goto B1213;
      1224: goto B1224;
      1228: goto B1228;
    else D.Trap('invalid continuation') end;
  B1112:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := D.Global(16);
    v4 := D.Global(17);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 37);
    if v5=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1160); goto B1160 end;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 115);
    if v6=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1172); goto B1172 end;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1182); goto B1182 end else begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1182;
    D.Enter(15,D.Frame^);
    Exit;
  B1182:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1185;
    D.Enter(15,D.Frame^);
    Exit;
  B1185:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1133); goto B1133 end;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1209); goto B1209 end else begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1209;
    D.Enter(15,D.Frame^);
    Exit;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1228); goto B1228 end else begin D.Step(1213); goto B1213 end;
  B1213:
    v1 := D.Pool()+184;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1224;
    D.Invoke(D.Target(5),5);
    Exit;
  B1224:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1228:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1229, B1242, B1248, B1251, B1262, B1266;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1229: goto B1229;
      1242: goto B1242;
      1248: goto B1248;
      1251: goto B1251;
      1262: goto B1262;
      1266: goto B1266;
    else D.Trap('invalid continuation') end;
  B1229:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1242;
    D.Invoke(D.Target(11),11);
    Exit;
  B1242:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1248); goto B1248 end;
  B1248:
    D.Words[D.Global(8)] := 1;
    D.ReturnFrame();
    Exit;
  B1251:
    v1 := D.Pool()+192;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1262;
    D.Invoke(D.Target(6),12);
    Exit;
  B1262:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1266:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1267, B1281, B1290, B1299, B1308, B1317, B1324, B1331, B1333, B1339, B1350, B1352, B1357, B1359, B1361, B1370, B1372, B1377, B1379, B1384, B1393, B1395, B1400, B1402, B1404, B1413, B1415, B1420, B1422, B1427, B1432, B1435, B1437, B1448, B1451, B1460, B1464, B1467;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1267: goto B1267;
      1281: goto B1281;
      1290: goto B1290;
      1299: goto B1299;
      1308: goto B1308;
      1317: goto B1317;
      1324: goto B1324;
      1331: goto B1331;
      1333: goto B1333;
      1339: goto B1339;
      1350: goto B1350;
      1352: goto B1352;
      1357: goto B1357;
      1359: goto B1359;
      1361: goto B1361;
      1370: goto B1370;
      1372: goto B1372;
      1377: goto B1377;
      1379: goto B1379;
      1384: goto B1384;
      1393: goto B1393;
      1395: goto B1395;
      1400: goto B1400;
      1402: goto B1402;
      1404: goto B1404;
      1413: goto B1413;
      1415: goto B1415;
      1420: goto B1420;
      1422: goto B1422;
      1427: goto B1427;
      1432: goto B1432;
      1435: goto B1435;
      1437: goto B1437;
      1448: goto B1448;
      1451: goto B1451;
      1460: goto B1460;
      1464: goto B1464;
      1467: goto B1467;
    else D.Trap('invalid continuation') end;
  B1267:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(45);
    D.ResultWord(113);
    PC := 1281;
    D.Invoke(D.Target(8),3);
    Exit;
  B1281:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(5)] := v2;
    D.ResultWord(45);
    D.ResultWord(102);
    PC := 1290;
    D.Invoke(D.Target(8),3);
    Exit;
  B1290:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(9)] := v2;
    D.ResultWord(45);
    D.ResultWord(100);
    PC := 1299;
    D.Invoke(D.Target(8),3);
    Exit;
  B1299:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(4)] := v2;
    D.ResultWord(45);
    D.ResultWord(121);
    PC := 1308;
    D.Invoke(D.Target(8),3);
    Exit;
  B1308:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(3)] := v2;
    D.ResultWord(45);
    D.ResultWord(122);
    PC := 1317;
    D.Invoke(D.Target(8),3);
    Exit;
  B1317:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(2)] := v2;
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 1324;
    D.Invoke(D.Target(12),2);
    Exit;
  B1324:
    D.ResultWord(45);
    D.ResultWord(118);
    PC := 1331;
    D.Invoke(D.Target(8),3);
    Exit;
  B1331:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1339); goto B1339 end else begin D.Step(1333); goto B1333 end;
  B1333:
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+200;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1339); goto B1339 end;
  B1339:
    D.Words[D.Global(8)] := 0;
    v1 := D.Pool()+201;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 1350;
    D.Invoke(D.Target(8),4);
    Exit;
  B1350:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1359); goto B1359 end else begin D.Step(1352); goto B1352 end;
  B1352:
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1357;
    D.Enter(17,D.Frame^);
    Exit;
  B1357:
    begin D.Step(1361); goto B1361 end;
  B1359:
    D.Words[D.Global(10)] := 0;
    begin D.Step(1361); goto B1361 end;
  B1361:
    v1 := D.Pool()+203;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1370;
    D.Invoke(D.Target(8),4);
    Exit;
  B1370:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1372); goto B1372 end;
  B1372:
    v1 := D.Global(11);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1377;
    D.Enter(17,D.Frame^);
    Exit;
  B1377:
    begin D.Step(1384); goto B1384 end;
  B1379:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Global(11)] := v2;
    begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Pool()+205;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1393;
    D.Invoke(D.Target(8),4);
    Exit;
  B1393:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1402); goto B1402 end else begin D.Step(1395); goto B1395 end;
  B1395:
    v1 := D.Global(13);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1400;
    D.Enter(17,D.Frame^);
    Exit;
  B1400:
    begin D.Step(1404); goto B1404 end;
  B1402:
    D.Words[D.Global(13)] := 0;
    begin D.Step(1404); goto B1404 end;
  B1404:
    v1 := D.Pool()+207;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 1413;
    D.Invoke(D.Target(8),4);
    Exit;
  B1413:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1422); goto B1422 end else begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Global(14);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1420;
    D.Enter(17,D.Frame^);
    Exit;
  B1420:
    begin D.Step(1427); goto B1427 end;
  B1422:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Global(14)] := v2;
    begin D.Step(1427); goto B1427 end;
  B1427:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1435); goto B1435 end end else begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(1435); goto B1435 end;
  B1435:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1437); goto B1437 end;
  B1437:
    v1 := D.Pool()+209;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1448;
    D.Invoke(D.Target(6),12);
    Exit;
  B1448:
    D.Finished^ := True;
    Exit;
  B1451:
    v1 := D.Pool()+214;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1460;
    D.Invoke(D.Target(8),4);
    Exit;
  B1460:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    if v1=0 then begin D.Step(1467); goto B1467 end else begin D.Step(1464); goto B1464 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1467;
    D.Enter(14,D.Frame^);
    Exit;
  B1467:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1468, B1470, B1473, B1476, B1477, B1481, B1484;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1468: goto B1468;
      1470: goto B1470;
      1473: goto B1473;
      1476: goto B1476;
      1477: goto B1477;
      1481: goto B1481;
      1484: goto B1484;
    else D.Trap('invalid continuation') end;
  B1468:
    PC := 1470;
    D.Enter(16,D.Frame^);
    Exit;
  B1470:
    PC := 1473;
    D.Invoke(D.Target(9),7);
    Exit;
  B1473:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1477); goto B1477 end else begin D.Step(1476); goto B1476 end;
  B1476:
    D.ReturnFrame();
    Exit;
  B1477:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1484); goto B1484 end else begin D.Step(1481); goto B1481 end;
  B1481:
    D.Finished^ := True;
    Exit;
  B1484:
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+215;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1493, B1505, B1512, B1519, B1521, B1522, B1525, B1538, B1555, B1567;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1493: goto B1493;
      1505: goto B1505;
      1512: goto B1512;
      1519: goto B1519;
      1521: goto B1521;
      1522: goto B1522;
      1525: goto B1525;
      1538: goto B1538;
      1555: goto B1555;
      1567: goto B1567;
    else D.Trap('invalid continuation') end;
  B1493:
    D.Words[D.Global(16)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(17)] := v1;
    D.Words[D.Global(18)] := 2147483520;
    PC := 1505;
    D.Enter(18,D.Frame^);
    Exit;
  B1505:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1519); goto B1519 end end else begin D.Step(1512); goto B1512 end;
  B1512:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 1519;
    D.Invoke(D.Target(8),3);
    Exit;
  B1519:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1521); goto B1521 end;
  B1521:
    PC := 1522;
    D.Enter(13,D.Frame^);
    Exit;
  B1522:
    D.Finished^ := True;
    Exit;
  B1525:
    D.Words[D.Global(21)] := 0;
    v1 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Global(22)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1538); goto B1538 end;
  B1538:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Global(21)];
    v3 := D.ExternalWord(D.Target(8),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1555;
    D.Enter(12,D.Frame^);
    Exit;
  B1555:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(21)] := v2;
    v3 := D.Words[D.Global(22)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1567); goto B1567 end;
  B1567:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    76..103: Routine1;
    104..126: Routine2;
    129..191: Routine3;
    192..212: Routine4;
    213..229: Routine5;
    230..434: Routine6;
    435..492: Routine8;
    493..660: Routine7;
    661..687: Routine10;
    691..717: Routine11;
    721..846: Routine9;
    849..956: Routine12;
    957..1001: Routine13;
    1002..1111: Routine15;
    1112..1228: Routine14;
    1229..1266: Routine17;
    1267..1467: Routine16;
    1468..1484: Routine18;
    1493..1567: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
