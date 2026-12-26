unit ExAot585_inExpr;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86/inExpr.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init585(var Image: TCodeModule);
procedure Run585(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init585(var Image: TCodeModule);
  const DataBytes: array[0..1251] of Byte = (
    105,110,69,120,112,114,0,0,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,0,0,0,105,108,108,101,
    103,97,108,32,116,121,112,101,0,0,0,0,163,2,0,0,185,2,0,0,250,2,0,0,207,2,0,0,49,2,0,0,
    71,2,0,0,136,2,0,0,93,2,0,0,141,3,0,0,141,3,0,0,181,3,0,0,181,3,0,0,181,3,0,0,
    181,3,0,0,181,3,0,0,181,3,0,0,181,3,0,0,110,3,0,0,82,3,0,0,96,4,0,0,96,4,0,0,
    136,4,0,0,136,4,0,0,136,4,0,0,136,4,0,0,136,4,0,0,136,4,0,0,208,3,0,0,226,3,0,0,
    244,3,0,0,42,4,0,0,130,5,0,0,130,5,0,0,164,5,0,0,164,5,0,0,164,5,0,0,164,5,0,0,
    164,5,0,0,164,5,0,0,22,5,0,0,31,5,0,0,40,5,0,0,85,5,0,0,245,4,0,0,250,4,0,0,
    255,4,0,0,4,5,0,0,5,6,0,0,19,6,0,0,34,6,0,0,34,6,0,0,34,6,0,0,34,6,0,0,
    34,6,0,0,34,6,0,0,225,5,0,0,243,5,0,0,238,5,0,0,0,6,0,0,90,6,0,0,94,6,0,0,
    98,6,0,0,102,6,0,0,130,6,0,0,139,6,0,0,143,6,0,0,147,6,0,0,134,6,0,0,151,6,0,0,
    161,6,0,0,156,6,0,0,253,8,0,0,4,9,0,0,225,8,0,0,232,8,0,0,239,8,0,0,246,8,0,0,
    11,9,0,0,187,8,0,0,18,9,0,0,206,8,0,0,18,9,0,0,18,9,0,0,18,9,0,0,18,9,0,0,
    18,9,0,0,18,9,0,0,181,8,0,0,74,9,0,0,52,10,0,0,43,10,0,0,229,9,0,0,210,9,0,0,
    128,9,0,0,143,9,0,0,206,9,0,0,158,9,0,0,86,10,0,0,101,10,0,0,188,10,0,0,148,10,0,0,
    159,10,0,0,188,10,0,0,188,10,0,0,116,10,0,0,229,10,0,0,244,10,0,0,50,11,0,0,35,11,0,0,
    111,11,0,0,168,11,0,0,168,11,0,0,3,11,0,0,99,109,117,108,52,0,0,0,40,12,0,0,54,12,0,0,
    97,12,0,0,82,12,0,0,158,12,0,0,105,113,117,111,116,52,0,0,99,100,105,118,52,0,0,0,236,13,0,0,
    8,14,0,0,80,14,0,0,36,14,0,0,51,14,0,0,111,14,0,0,125,14,0,0,105,114,101,109,52,0,0,0,
    105,109,111,100,49,0,0,0,105,109,111,100,50,0,0,0,105,109,111,100,52,0,0,0,162,15,0,0,171,15,0,0,
    190,15,0,0,180,15,0,0,99,109,111,100,52,0,0,0,122,16,0,0,150,16,0,0,210,16,0,0,220,16,0,0,
    105,108,108,101,103,97,108,32,116,121,112,101,32,99,111,110,118,101,114,115,105,111,110,0,105,108,108,101,103,97,108,32,
    116,121,112,101,32,99,111,110,118,101,114,115,105,111,110,0,44,19,0,0,27,20,0,0,18,20,0,0,18,20,0,0,
    255,19,0,0,98,19,0,0,138,19,0,0,251,19,0,0,178,19,0,0,50,20,0,0,62,20,0,0,74,20,0,0,
    86,20,0,0,98,20,0,0,108,20,0,0,115,20,0,0,103,20,0,0,230,22,0,0,173,23,0,0,173,23,0,0,
    173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,
    173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,
    173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,
    173,23,0,0,173,23,0,0,225,22,0,0,69,23,0,0,173,23,0,0,138,23,0,0,131,23,0,0,145,23,0,0,
    166,23,0,0,117,23,0,0,124,23,0,0,110,23,0,0,152,23,0,0,159,23,0,0,54,23,0,0,44,23,0,0,
    39,23,0,0,98,23,0,0,104,23,0,0,74,23,0,0,80,23,0,0,86,23,0,0,92,23,0,0,59,23,0,0,
    243,22,0,0,238,22,0,0,248,22,0,0,253,22,0,0,24,23,0,0,7,23,0,0,2,23,0,0,12,23,0,0,
    18,23,0,0,64,23,0,0,173,23,0,0,173,23,0,0,34,23,0,0,29,23,0,0,49,23,0,0,173,23,0,0,
    173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,173,23,0,0,217,22,0,0,179,23,0,0,
    156,8,0,0,172,22,0,0,72,1,0,0,192,0,0,0,8,1,0,0,48,1,0,0,89,1,0,0,112,1,0,0,
    185,1,0,0,253,1,0,0,2,3,0,0,59,3,0,0,185,3,0,0,140,4,0,0,148,4,0,0,168,5,0,0,
    42,6,0,0,108,6,0,0,171,6,0,0,235,6,0,0,8,7,0,0,44,9,0,0,53,10,0,0,198,10,0,0,
    178,11,0,0,10,12,0,0,225,12,0,0,88,13,0,0,215,13,0,0,90,14,0,0,164,14,0,0,47,15,0,0,
    210,15,0,0,101,16,0,0,189,16,0,0,3,17,0,0,48,17,0,0,194,17,0,0,130,18,0,0,198,18,0,0,
    14,19,0,0,28,20,0,0,127,20,0,0,64,22,0,0,89,22,0,0,115,22,0,0,138,22,0,0,4,0,0,0,
    4,0,0,0);

  begin with Image do begin
    Name := 'inExpr'; Path := Name+'.pas';
    Pool := 263; Procs := 48; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 15; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 584;
    Imports[1].Target := 583;
    Imports[2].Target := 586;
    Imports[3].Target := 581;
    Imports[4].Target := 591;
    Imports[5].Target := 232;
    Imports[6].Target := 587;
    Imports[7].Target := 862;
    Imports[8].Target := 227;
  end end;

procedure Run585(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B192, B202, B208, B212, B214, B232, B236, B256, B258, B263;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      192: goto B192;
      202: goto B202;
      208: goto B208;
      212: goto B212;
      214: goto B214;
      232: goto B232;
      236: goto B236;
      256: goto B256;
      258: goto B258;
      263: goto B263;
    else D.Trap('invalid continuation') end;
  B192:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(212); goto B212 end end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(212); goto B212 end end else begin D.Step(208); goto B208 end;
  B208:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Argument();
    if v1=0 then begin D.Step(236); goto B236 end else begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Global(3)];
    v2 := SarLongInt(v1,12 and 31);
    D.Store(v2);
    v3 := D.Words[D.Global(3)];
    v4 := v3 and (4095);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(1),10);
    D.Store(v9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 232;
    D.IndirectCall();
    Exit;
  B232:
    D.Release(1);
    begin D.Step(258); goto B258 end;
  B236:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := SarLongInt(v2,12 and 31);
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := v5 and (4095);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.ExternalWord(D.Target(1),10);
    D.Store(v11);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 256;
    D.IndirectCall();
    Exit;
  B256:
    D.Release(1);
    begin D.Step(258); goto B258 end;
  B258:
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B263:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B264, B273, B281, B283, B288, B293, B302;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      264: goto B264;
      273: goto B273;
      281: goto B281;
      283: goto B283;
      288: goto B288;
      293: goto B293;
      302: goto B302;
    else D.Trap('invalid continuation') end;
  B264:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 30;
    begin D.Step(273); goto B273 end;
  B273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if Cardinal(v1)>31 then D.Trap('set element');
    v2 := LongInt(Cardinal(1) shl v1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(283); goto B283 end else begin D.Step(281); goto B281 end;
  B281:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B283:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(293); goto B293 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B293:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(273); goto B273 end else begin D.Step(302); goto B302 end;
  B302:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B304, B316, B317, B327;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      304: goto B304;
      316: goto B316;
      317: goto B317;
      327: goto B327;
    else D.Trap('invalid continuation') end;
  B304:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(776) shr (v4 and 31)));
    if v5=0 then begin D.Step(317); goto B317 end else begin D.Step(316); goto B316 end;
  B316:
    D.ReturnFrame();
    Exit;
  B317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 327;
    D.Enter(4,D.Frame^);
    Exit;
  B327:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B328, B339, B342;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      328: goto B328;
      339: goto B339;
      342: goto B342;
    else D.Trap('invalid continuation') end;
  B328:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 339;
    D.Invoke(D.Target(8),10);
    Exit;
  B339:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 342;
    D.Enter(6,D.Frame^);
    Exit;
  B342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B345, B354, B358, B361, B367;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      345: goto B345;
      354: goto B354;
      358: goto B358;
      361: goto B361;
      367: goto B367;
    else D.Trap('invalid continuation') end;
  B345:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 354;
    D.Enter(2,D.Frame^);
    Exit;
  B354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(367); goto B367 end else begin D.Step(358); goto B358 end;
  B358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 361;
    D.Enter(3,D.Frame^);
    Exit;
  B361:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 367;
    D.Invoke(D.Target(6),18);
    Exit;
  B367:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B368, B379, B382, B387, B388, B395, B404, B407, B413, B414, B418, B421, B427, B433, B436;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      368: goto B368;
      379: goto B379;
      382: goto B382;
      387: goto B387;
      388: goto B388;
      395: goto B395;
      404: goto B404;
      407: goto B407;
      413: goto B413;
      414: goto B414;
      418: goto B418;
      421: goto B421;
      427: goto B427;
      433: goto B433;
      436: goto B436;
    else D.Trap('invalid continuation') end;
  B368:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 379;
    D.Enter(2,D.Frame^);
    Exit;
  B379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 382;
    D.Enter(2,D.Frame^);
    Exit;
  B382:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(388); goto B388 end else begin D.Step(387); goto B387 end;
  B387:
    D.ReturnFrame();
    Exit;
  B388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(414); goto B414 end else begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(414); goto B414 end else begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 407;
    D.Enter(3,D.Frame^);
    Exit;
  B407:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 413;
    D.Invoke(D.Target(6),18);
    Exit;
  B413:
    D.ReturnFrame();
    Exit;
  B414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(427); goto B427 end else begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 421;
    D.Enter(3,D.Frame^);
    Exit;
  B421:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 427;
    D.Invoke(D.Target(6),18);
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(436); goto B436 end else begin D.Step(433); goto B433 end;
  B433:
    PC := 436;
    D.Invoke(D.Target(6),10);
    Exit;
  B436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B441, B452, B460, B463, B466, B472, B477, B480, B483, B488, B489, B494, B499, B503, B505, B508;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      441: goto B441;
      452: goto B452;
      460: goto B460;
      463: goto B463;
      466: goto B466;
      472: goto B472;
      477: goto B477;
      480: goto B480;
      483: goto B483;
      488: goto B488;
      489: goto B489;
      494: goto B494;
      499: goto B499;
      503: goto B503;
      505: goto B505;
      508: goto B508;
    else D.Trap('invalid continuation') end;
  B441:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 452;
    D.Enter(3,D.Frame^);
    Exit;
  B452:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(463); goto B463 end else begin D.Step(460); goto B460 end;
  B460:
    D.Trap('TRAP 72');
    Exit;
  B463:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 466;
    D.Enter(2,D.Frame^);
    Exit;
  B466:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(480); goto B480 end else begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 477;
    D.Invoke(D.Target(6),18);
    Exit;
  B477:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 483;
    D.Enter(2,D.Frame^);
    Exit;
  B483:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(489); goto B489 end else begin D.Step(488); goto B488 end;
  B488:
    D.ReturnFrame();
    Exit;
  B489:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 494;
    D.Invoke(D.Target(6),18);
    Exit;
  B494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(503); goto B503 end end else begin D.Step(499); goto B499 end;
  B499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Argument();
    if v1=0 then begin D.Step(508); goto B508 end else begin D.Step(505); goto B505 end;
  B505:
    PC := 508;
    D.Invoke(D.Target(6),10);
    Exit;
  B508:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B509, B523, B539, B558, B561, B566, B571, B576, B581, B583, B588, B593, B598, B603, B605, B610, B615, B620, B625, B630, B635, B640, B645, B647, B648, B651, B653, B672, B675, B680, B685, B690, B695, B697, B702, B707, B712, B717, B719, B724, B729, B734, B739, B744, B749, B754, B759, B761, B762, B765;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      509: goto B509;
      523: goto B523;
      539: goto B539;
      558: goto B558;
      561: goto B561;
      566: goto B566;
      571: goto B571;
      576: goto B576;
      581: goto B581;
      583: goto B583;
      588: goto B588;
      593: goto B593;
      598: goto B598;
      603: goto B603;
      605: goto B605;
      610: goto B610;
      615: goto B615;
      620: goto B620;
      625: goto B625;
      630: goto B630;
      635: goto B635;
      640: goto B640;
      645: goto B645;
      647: goto B647;
      648: goto B648;
      651: goto B651;
      653: goto B653;
      672: goto B672;
      675: goto B675;
      680: goto B680;
      685: goto B685;
      690: goto B690;
      695: goto B695;
      697: goto B697;
      702: goto B702;
      707: goto B707;
      712: goto B712;
      717: goto B717;
      719: goto B719;
      724: goto B724;
      729: goto B729;
      734: goto B734;
      739: goto B739;
      744: goto B744;
      749: goto B749;
      754: goto B754;
      759: goto B759;
      761: goto B761;
      762: goto B762;
      765: goto B765;
    else D.Trap('invalid continuation') end;
  B509:
    D.Reserve(2);
    v1 := D.Pool()+11;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+15;
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(2);
    PC := 523;
    D.Invoke(D.Target(6),1);
    Exit;
  B523:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(653); goto B653 end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(647); goto B647 end else begin D.Step(558); goto B558 end;
  B558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B561:
    D.ResultWord(246);
    PC := 566;
    D.Invoke(D.Target(4),1);
    Exit;
  B566:
    D.ResultWord(208);
    PC := 571;
    D.Invoke(D.Target(4),1);
    Exit;
  B571:
    D.ResultWord(34);
    PC := 576;
    D.Invoke(D.Target(4),1);
    Exit;
  B576:
    D.ResultWord(200);
    PC := 581;
    D.Invoke(D.Target(4),1);
    Exit;
  B581:
    begin D.Step(765); goto B765 end;
  B583:
    D.ResultWord(247);
    PC := 588;
    D.Invoke(D.Target(4),1);
    Exit;
  B588:
    D.ResultWord(208);
    PC := 593;
    D.Invoke(D.Target(4),1);
    Exit;
  B593:
    D.ResultWord(35);
    PC := 598;
    D.Invoke(D.Target(4),1);
    Exit;
  B598:
    D.ResultWord(200);
    PC := 603;
    D.Invoke(D.Target(4),1);
    Exit;
  B603:
    begin D.Step(765); goto B765 end;
  B605:
    D.ResultWord(247);
    PC := 610;
    D.Invoke(D.Target(4),1);
    Exit;
  B610:
    D.ResultWord(208);
    PC := 615;
    D.Invoke(D.Target(4),1);
    Exit;
  B615:
    D.ResultWord(35);
    PC := 620;
    D.Invoke(D.Target(4),1);
    Exit;
  B620:
    D.ResultWord(200);
    PC := 625;
    D.Invoke(D.Target(4),1);
    Exit;
  B625:
    D.ResultWord(247);
    PC := 630;
    D.Invoke(D.Target(4),1);
    Exit;
  B630:
    D.ResultWord(210);
    PC := 635;
    D.Invoke(D.Target(4),1);
    Exit;
  B635:
    D.ResultWord(35);
    PC := 640;
    D.Invoke(D.Target(4),1);
    Exit;
  B640:
    D.ResultWord(218);
    PC := 645;
    D.Invoke(D.Target(4),1);
    Exit;
  B645:
    begin D.Step(765); goto B765 end;
  B647:
    v1 := D.Argument();
    begin D.Step(648); goto B648 end;
  B648:
    D.Trap('TRAP 69');
    Exit;
  B651:
    begin D.Step(765); goto B765 end;
  B653:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(761); goto B761 end else begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B675:
    D.ResultWord(246);
    PC := 680;
    D.Invoke(D.Target(4),1);
    Exit;
  B680:
    D.ResultWord(209);
    PC := 685;
    D.Invoke(D.Target(4),1);
    Exit;
  B685:
    D.ResultWord(34);
    PC := 690;
    D.Invoke(D.Target(4),1);
    Exit;
  B690:
    D.ResultWord(193);
    PC := 695;
    D.Invoke(D.Target(4),1);
    Exit;
  B695:
    begin D.Step(765); goto B765 end;
  B697:
    D.ResultWord(247);
    PC := 702;
    D.Invoke(D.Target(4),1);
    Exit;
  B702:
    D.ResultWord(209);
    PC := 707;
    D.Invoke(D.Target(4),1);
    Exit;
  B707:
    D.ResultWord(35);
    PC := 712;
    D.Invoke(D.Target(4),1);
    Exit;
  B712:
    D.ResultWord(193);
    PC := 717;
    D.Invoke(D.Target(4),1);
    Exit;
  B717:
    begin D.Step(765); goto B765 end;
  B719:
    D.ResultWord(247);
    PC := 724;
    D.Invoke(D.Target(4),1);
    Exit;
  B724:
    D.ResultWord(209);
    PC := 729;
    D.Invoke(D.Target(4),1);
    Exit;
  B729:
    D.ResultWord(35);
    PC := 734;
    D.Invoke(D.Target(4),1);
    Exit;
  B734:
    D.ResultWord(193);
    PC := 739;
    D.Invoke(D.Target(4),1);
    Exit;
  B739:
    D.ResultWord(247);
    PC := 744;
    D.Invoke(D.Target(4),1);
    Exit;
  B744:
    D.ResultWord(211);
    PC := 749;
    D.Invoke(D.Target(4),1);
    Exit;
  B749:
    D.ResultWord(35);
    PC := 754;
    D.Invoke(D.Target(4),1);
    Exit;
  B754:
    D.ResultWord(211);
    PC := 759;
    D.Invoke(D.Target(4),1);
    Exit;
  B759:
    begin D.Step(765); goto B765 end;
  B761:
    v1 := D.Argument();
    begin D.Step(762); goto B762 end;
  B762:
    D.Trap('TRAP 69');
    Exit;
  B765:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B770, B786, B802, B806, B811, B813, B817, B822;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      770: goto B770;
      786: goto B786;
      802: goto B802;
      806: goto B806;
      811: goto B811;
      813: goto B813;
      817: goto B817;
      822: goto B822;
    else D.Trap('invalid continuation') end;
  B770:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 > 2);
    if v5=0 then begin D.Step(822); goto B822 end else begin D.Step(786); goto B786 end;
  B786:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(813); goto B813 end else begin D.Step(802); goto B802 end;
  B802:
    D.ResultWord(11);
    PC := 806;
    D.Invoke(D.Target(4),1);
    Exit;
  B806:
    D.ResultWord(194);
    PC := 811;
    D.Invoke(D.Target(4),1);
    Exit;
  B811:
    begin D.Step(822); goto B822 end;
  B813:
    D.ResultWord(11);
    PC := 817;
    D.Invoke(D.Target(4),1);
    Exit;
  B817:
    D.ResultWord(203);
    PC := 822;
    D.Invoke(D.Target(4),1);
    Exit;
  B822:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B827, B847, B850, B856, B872, B873, B874, B878, B884, B900, B903, B904, B905, B909, B915, B931, B936, B937, B938, B943, B948, B949, B952;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      827: goto B827;
      847: goto B847;
      850: goto B850;
      856: goto B856;
      872: goto B872;
      873: goto B873;
      874: goto B874;
      878: goto B878;
      884: goto B884;
      900: goto B900;
      903: goto B903;
      904: goto B904;
      905: goto B905;
      909: goto B909;
      915: goto B915;
      931: goto B931;
      936: goto B936;
      937: goto B937;
      938: goto B938;
      943: goto B943;
      948: goto B948;
      949: goto B949;
      952: goto B952;
    else D.Trap('invalid continuation') end;
  B827:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+19;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (4));
    v8 := Ord((v7>=0) and (v7<=10));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(948); goto B948 end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B850:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 856;
    D.Enter(9,D.Frame^);
    Exit;
  B856:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 872;
    D.Invoke(D.Target(6),18);
    Exit;
  B872:
    PC := 873;
    D.Enter(10,D.Frame^);
    Exit;
  B873:
    PC := 874;
    D.Enter(11,D.Frame^);
    Exit;
  B874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B878:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 884;
    D.Enter(9,D.Frame^);
    Exit;
  B884:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 900;
    D.Invoke(D.Target(6),18);
    Exit;
  B900:
    PC := 903;
    D.Invoke(D.Target(6),10);
    Exit;
  B903:
    PC := 904;
    D.Enter(10,D.Frame^);
    Exit;
  B904:
    PC := 905;
    D.Enter(11,D.Frame^);
    Exit;
  B905:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 915;
    D.Enter(8,D.Frame^);
    Exit;
  B915:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(938); goto B938 end else begin D.Step(931); goto B931 end;
  B931:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 936;
    D.Invoke(D.Target(6),6);
    Exit;
  B936:
    PC := 937;
    D.Enter(11,D.Frame^);
    Exit;
  B937:
    D.ReturnFrame();
    Exit;
  B938:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 943;
    D.Invoke(D.Target(6),6);
    Exit;
  B943:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B948:
    v1 := D.Argument();
    begin D.Step(949); goto B949 end;
  B949:
    D.Trap('TRAP 69');
    Exit;
  B952:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B953, B973, B976, B982, B987, B990, B994, B1000, B1005, B1008, B1012, B1018, B1034, B1039, B1042, B1049, B1054, B1059, B1062, B1065, B1066, B1072, B1088, B1093, B1096, B1103, B1108, B1113, B1116, B1119, B1120, B1126, B1142, B1147, B1148, B1149, B1154, B1159, B1160, B1163;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      953: goto B953;
      973: goto B973;
      976: goto B976;
      982: goto B982;
      987: goto B987;
      990: goto B990;
      994: goto B994;
      1000: goto B1000;
      1005: goto B1005;
      1008: goto B1008;
      1012: goto B1012;
      1018: goto B1018;
      1034: goto B1034;
      1039: goto B1039;
      1042: goto B1042;
      1049: goto B1049;
      1054: goto B1054;
      1059: goto B1059;
      1062: goto B1062;
      1065: goto B1065;
      1066: goto B1066;
      1072: goto B1072;
      1088: goto B1088;
      1093: goto B1093;
      1096: goto B1096;
      1103: goto B1103;
      1108: goto B1108;
      1113: goto B1113;
      1116: goto B1116;
      1119: goto B1119;
      1120: goto B1120;
      1126: goto B1126;
      1142: goto B1142;
      1147: goto B1147;
      1148: goto B1148;
      1149: goto B1149;
      1154: goto B1154;
      1159: goto B1159;
      1160: goto B1160;
      1163: goto B1163;
    else D.Trap('invalid continuation') end;
  B953:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (4));
    v8 := Ord((v7>=0) and (v7<=11));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(1159); goto B1159 end else begin D.Step(973); goto B973 end;
  B973:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B976:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 982;
    D.Enter(9,D.Frame^);
    Exit;
  B982:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 987;
    D.Invoke(D.Target(6),6);
    Exit;
  B987:
    PC := 990;
    D.Invoke(D.Target(6),11);
    Exit;
  B990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B994:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1000;
    D.Enter(9,D.Frame^);
    Exit;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1005;
    D.Invoke(D.Target(6),6);
    Exit;
  B1005:
    PC := 1008;
    D.Invoke(D.Target(6),11);
    Exit;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B1012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1018;
    D.Enter(9,D.Frame^);
    Exit;
  B1018:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1054); goto B1054 end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1039;
    D.Invoke(D.Target(6),18);
    Exit;
  B1039:
    PC := 1042;
    D.Invoke(D.Target(6),10);
    Exit;
  B1042:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1049;
    D.Invoke(D.Target(6),6);
    Exit;
  B1049:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(1062); goto B1062 end;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1059;
    D.Invoke(D.Target(6),6);
    Exit;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    begin D.Step(1062); goto B1062 end;
  B1062:
    PC := 1065;
    D.Invoke(D.Target(6),11);
    Exit;
  B1065:
    D.ReturnFrame();
    Exit;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1072;
    D.Enter(9,D.Frame^);
    Exit;
  B1072:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1108); goto B1108 end else begin D.Step(1088); goto B1088 end;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1093;
    D.Invoke(D.Target(6),18);
    Exit;
  B1093:
    PC := 1096;
    D.Invoke(D.Target(6),10);
    Exit;
  B1096:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1103;
    D.Invoke(D.Target(6),6);
    Exit;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(1116); goto B1116 end;
  B1108:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1113;
    D.Invoke(D.Target(6),6);
    Exit;
  B1113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    begin D.Step(1116); goto B1116 end;
  B1116:
    PC := 1119;
    D.Invoke(D.Target(6),11);
    Exit;
  B1119:
    D.ReturnFrame();
    Exit;
  B1120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1126;
    D.Enter(8,D.Frame^);
    Exit;
  B1126:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1149); goto B1149 end else begin D.Step(1142); goto B1142 end;
  B1142:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 1147;
    D.Invoke(D.Target(6),6);
    Exit;
  B1147:
    PC := 1148;
    D.Enter(11,D.Frame^);
    Exit;
  B1148:
    D.ReturnFrame();
    Exit;
  B1149:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1154;
    D.Invoke(D.Target(6),6);
    Exit;
  B1154:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1159:
    v1 := D.Argument();
    begin D.Step(1160); goto B1160 end;
  B1160:
    D.Trap('TRAP 69');
    Exit;
  B1163:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1164, B1171;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1164: goto B1164;
      1171: goto B1171;
    else D.Trap('invalid continuation') end;
  B1164:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1171;
    D.Enter(13,D.Frame^);
    Exit;
  B1171:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1172, B1194, B1198, B1202, B1209, B1218, B1222, B1228, B1230, B1234, B1238, B1244, B1250, B1253, B1266, B1269, B1274, B1279, B1284, B1289, B1290, B1299, B1302, B1307, B1310, B1311, B1316, B1319, B1320, B1336, B1341, B1344, B1351, B1356, B1361, B1364, B1365, B1381, B1386, B1389, B1396, B1401, B1406, B1409, B1410, B1426, B1431, B1432, B1433, B1438, B1443, B1444, B1447;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1172: goto B1172;
      1194: goto B1194;
      1198: goto B1198;
      1202: goto B1202;
      1209: goto B1209;
      1218: goto B1218;
      1222: goto B1222;
      1228: goto B1228;
      1230: goto B1230;
      1234: goto B1234;
      1238: goto B1238;
      1244: goto B1244;
      1250: goto B1250;
      1253: goto B1253;
      1266: goto B1266;
      1269: goto B1269;
      1274: goto B1274;
      1279: goto B1279;
      1284: goto B1284;
      1289: goto B1289;
      1290: goto B1290;
      1299: goto B1299;
      1302: goto B1302;
      1307: goto B1307;
      1310: goto B1310;
      1311: goto B1311;
      1316: goto B1316;
      1319: goto B1319;
      1320: goto B1320;
      1336: goto B1336;
      1341: goto B1341;
      1344: goto B1344;
      1351: goto B1351;
      1356: goto B1356;
      1361: goto B1361;
      1364: goto B1364;
      1365: goto B1365;
      1381: goto B1381;
      1386: goto B1386;
      1389: goto B1389;
      1396: goto B1396;
      1401: goto B1401;
      1406: goto B1406;
      1409: goto B1409;
      1410: goto B1410;
      1426: goto B1426;
      1431: goto B1431;
      1432: goto B1432;
      1433: goto B1433;
      1438: goto B1438;
      1443: goto B1443;
      1444: goto B1444;
      1447: goto B1447;
    else D.Trap('invalid continuation') end;
  B1172:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+42;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Pool()+54;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1194;
    D.Enter(2,D.Frame^);
    Exit;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1198;
    D.Enter(2,D.Frame^);
    Exit;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1290); goto B1290 end else begin D.Step(1202); goto B1202 end;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1222;
    D.Enter(3,D.Frame^);
    Exit;
  B1222:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1228;
    D.Invoke(D.Target(6),18);
    Exit;
  B1228:
    begin D.Step(1290); goto B1290 end;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1244); goto B1244 end else begin D.Step(1234); goto B1234 end;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1238;
    D.Enter(3,D.Frame^);
    Exit;
  B1238:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1244;
    D.Invoke(D.Target(6),18);
    Exit;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1253); goto B1253 end else begin D.Step(1250); goto B1250 end;
  B1250:
    PC := 1253;
    D.Invoke(D.Target(6),10);
    Exit;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (12));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1289); goto B1289 end else begin D.Step(1266); goto B1266 end;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    begin D.Step(1290); goto B1290 end;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 14;
    begin D.Step(1290); goto B1290 end;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    begin D.Step(1290); goto B1290 end;
  B1284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    begin D.Step(1290); goto B1290 end;
  B1289:
    v1 := D.Argument();
    begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1443); goto B1443 end else begin D.Step(1299); goto B1299 end;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1307;
    D.Invoke(D.Target(6),6);
    Exit;
  B1307:
    PC := 1310;
    D.Invoke(D.Target(6),11);
    Exit;
  B1310:
    D.ReturnFrame();
    Exit;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1316;
    D.Invoke(D.Target(6),6);
    Exit;
  B1316:
    PC := 1319;
    D.Invoke(D.Target(6),11);
    Exit;
  B1319:
    D.ReturnFrame();
    Exit;
  B1320:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1356); goto B1356 end else begin D.Step(1336); goto B1336 end;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1341;
    D.Invoke(D.Target(6),18);
    Exit;
  B1341:
    PC := 1344;
    D.Invoke(D.Target(6),10);
    Exit;
  B1344:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1351;
    D.Invoke(D.Target(6),6);
    Exit;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    begin D.Step(1361); goto B1361 end;
  B1356:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1361;
    D.Invoke(D.Target(6),6);
    Exit;
  B1361:
    PC := 1364;
    D.Invoke(D.Target(6),11);
    Exit;
  B1364:
    D.ReturnFrame();
    Exit;
  B1365:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1401); goto B1401 end else begin D.Step(1381); goto B1381 end;
  B1381:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1386;
    D.Invoke(D.Target(6),18);
    Exit;
  B1386:
    PC := 1389;
    D.Invoke(D.Target(6),10);
    Exit;
  B1389:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1396;
    D.Invoke(D.Target(6),6);
    Exit;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    begin D.Step(1406); goto B1406 end;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1406;
    D.Invoke(D.Target(6),6);
    Exit;
  B1406:
    PC := 1409;
    D.Invoke(D.Target(6),11);
    Exit;
  B1409:
    D.ReturnFrame();
    Exit;
  B1410:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1433); goto B1433 end else begin D.Step(1426); goto B1426 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 1431;
    D.Invoke(D.Target(6),6);
    Exit;
  B1431:
    PC := 1432;
    D.Enter(11,D.Frame^);
    Exit;
  B1432:
    D.ReturnFrame();
    Exit;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1438;
    D.Invoke(D.Target(6),6);
    Exit;
  B1438:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1443:
    v1 := D.Argument();
    begin D.Step(1444); goto B1444 end;
  B1444:
    D.Trap('TRAP 69');
    Exit;
  B1447:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1448, B1463, B1468, B1474, B1478, B1484, B1493, B1502, B1505, B1513, B1518, B1523, B1531, B1536, B1541, B1550, B1555, B1564, B1569, B1570, B1573;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1448: goto B1448;
      1463: goto B1463;
      1468: goto B1468;
      1474: goto B1474;
      1478: goto B1478;
      1484: goto B1484;
      1493: goto B1493;
      1502: goto B1502;
      1505: goto B1505;
      1513: goto B1513;
      1518: goto B1518;
      1523: goto B1523;
      1531: goto B1531;
      1536: goto B1536;
      1541: goto B1541;
      1550: goto B1550;
      1555: goto B1555;
      1564: goto B1564;
      1569: goto B1569;
      1570: goto B1570;
      1573: goto B1573;
    else D.Trap('invalid continuation') end;
  B1448:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+58;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v7);
    PC := 1463;
    D.Enter(3,D.Frame^);
    Exit;
  B1463:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1468;
    D.Enter(2,D.Frame^);
    Exit;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1474;
    D.Invoke(D.Target(7),1);
    Exit;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1478;
    D.Enter(2,D.Frame^);
    Exit;
  B1478:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1484;
    D.Invoke(D.Target(7),1);
    Exit;
  B1484:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 65;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 1493;
    D.Invoke(D.Target(6),6);
    Exit;
  B1493:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1569); goto B1569 end else begin D.Step(1502); goto B1502 end;
  B1502:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1505:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1513;
    D.Invoke(D.Target(6),6);
    Exit;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(1573); goto B1573 end;
  B1518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(1573); goto B1573 end;
  B1523:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1531;
    D.Invoke(D.Target(6),6);
    Exit;
  B1531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(1573); goto B1573 end;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(1573); goto B1573 end;
  B1541:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 64;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1550;
    D.Invoke(D.Target(6),6);
    Exit;
  B1550:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(1573); goto B1573 end;
  B1555:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 64;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1564;
    D.Invoke(D.Target(6),6);
    Exit;
  B1564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(1573); goto B1573 end;
  B1569:
    v1 := D.Argument();
    begin D.Step(1570); goto B1570 end;
  B1570:
    D.Trap('TRAP 69');
    Exit;
  B1573:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1578, B1595, B1600, B1606, B1611, B1614, B1623, B1626, B1630, B1634, B1638, B1642;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1578: goto B1578;
      1595: goto B1595;
      1600: goto B1600;
      1606: goto B1606;
      1611: goto B1611;
      1614: goto B1614;
      1623: goto B1623;
      1626: goto B1626;
      1630: goto B1630;
      1634: goto B1634;
      1638: goto B1638;
      1642: goto B1642;
    else D.Trap('invalid continuation') end;
  B1578:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+70;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1595;
    D.Invoke(D.Target(8),13);
    Exit;
  B1595:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1600;
    D.Invoke(D.Target(6),18);
    Exit;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1606;
    D.Invoke(D.Target(8),13);
    Exit;
  B1606:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1611;
    D.Invoke(D.Target(6),18);
    Exit;
  B1611:
    PC := 1614;
    D.Invoke(D.Target(6),29);
    Exit;
  B1614:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (12));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1642); goto B1642 end else begin D.Step(1623); goto B1623 end;
  B1623:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B1630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B1634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B1642:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1644, B1658, B1663, B1666, B1669, B1670, B1674, B1675, B1678, B1679, B1682, B1683, B1686, B1687, B1691, B1692, B1695, B1696, B1697, B1706;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1644: goto B1644;
      1658: goto B1658;
      1663: goto B1663;
      1666: goto B1666;
      1669: goto B1669;
      1670: goto B1670;
      1674: goto B1674;
      1675: goto B1675;
      1678: goto B1678;
      1679: goto B1679;
      1682: goto B1682;
      1683: goto B1683;
      1686: goto B1686;
      1687: goto B1687;
      1691: goto B1691;
      1692: goto B1692;
      1695: goto B1695;
      1696: goto B1696;
      1697: goto B1697;
      1706: goto B1706;
    else D.Trap('invalid continuation') end;
  B1644:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+74;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 1658;
    D.Invoke(D.Target(5),14);
    Exit;
  B1658:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1696); goto B1696 end else begin D.Step(1663); goto B1663 end;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1669;
    D.Enter(15,D.Frame^);
    Exit;
  B1669:
    D.ReturnFrame();
    Exit;
  B1670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1674;
    D.Enter(16,D.Frame^);
    Exit;
  B1674:
    D.ReturnFrame();
    Exit;
  B1675:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1678;
    D.Enter(13,D.Frame^);
    Exit;
  B1678:
    D.ReturnFrame();
    Exit;
  B1679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1682;
    D.Enter(13,D.Frame^);
    Exit;
  B1682:
    D.ReturnFrame();
    Exit;
  B1683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1686;
    D.Enter(12,D.Frame^);
    Exit;
  B1686:
    D.ReturnFrame();
    Exit;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1691;
    D.Enter(17,D.Frame^);
    Exit;
  B1691:
    D.ReturnFrame();
    Exit;
  B1692:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1695;
    D.Enter(14,D.Frame^);
    Exit;
  B1695:
    D.ReturnFrame();
    Exit;
  B1696:
    v1 := D.Argument();
    begin D.Step(1697); goto B1697 end;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1706;
    D.Enter(4,D.Frame^);
    Exit;
  B1706:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1707, B1717, B1725, B1732, B1736, B1743, B1751;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1707: goto B1707;
      1717: goto B1717;
      1725: goto B1725;
      1732: goto B1732;
      1736: goto B1736;
      1743: goto B1743;
      1751: goto B1751;
    else D.Trap('invalid continuation') end;
  B1707:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1717;
    D.Enter(18,D.Frame^);
    Exit;
  B1717:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1725;
    D.Invoke(D.Target(6),18);
    Exit;
  B1725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(112) + (v1));
    D.ResultWord(v2);
    PC := 1732;
    D.Invoke(D.Target(4),1);
    Exit;
  B1732:
    D.ResultWord(0);
    PC := 1736;
    D.Invoke(D.Target(4),1);
    Exit;
  B1736:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 1743;
    D.Invoke(D.Target(6),11);
    Exit;
  B1743:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1751;
    D.Invoke(D.Target(6),18);
    Exit;
  B1751:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(4),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(4),4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1771, B1777;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1771: goto B1771;
      1777: goto B1777;
    else D.Trap('invalid continuation') end;
  B1771:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1777;
    D.Enter(18,D.Frame^);
    Exit;
  B1777:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(3),2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.ExternalWord(D.Target(3),2);
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>15) then D.Trap('range');
    D.Words[D.Check(Int64(v6)+3)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1800, B1818, B1822, B1828, B1834, B1837, B1843, B1848, B1853, B1862, B1873, B1881, B1885, B1894, B1902, B1906, B1915, B1919, B1921, B1926, B1935, B1940, B1949, B1953, B1958, B1961, B1968, B1973, B1985, B1999, B2004, B2034, B2048, B2056, B2060, B2073, B2090, B2104, B2108, B2113, B2119, B2122, B2127, B2129, B2134, B2139, B2144, B2160, B2164, B2169, B2171, B2175, B2180, B2183;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1800: goto B1800;
      1818: goto B1818;
      1822: goto B1822;
      1828: goto B1828;
      1834: goto B1834;
      1837: goto B1837;
      1843: goto B1843;
      1848: goto B1848;
      1853: goto B1853;
      1862: goto B1862;
      1873: goto B1873;
      1881: goto B1881;
      1885: goto B1885;
      1894: goto B1894;
      1902: goto B1902;
      1906: goto B1906;
      1915: goto B1915;
      1919: goto B1919;
      1921: goto B1921;
      1926: goto B1926;
      1935: goto B1935;
      1940: goto B1940;
      1949: goto B1949;
      1953: goto B1953;
      1958: goto B1958;
      1961: goto B1961;
      1968: goto B1968;
      1973: goto B1973;
      1985: goto B1985;
      1999: goto B1999;
      2004: goto B2004;
      2034: goto B2034;
      2048: goto B2048;
      2056: goto B2056;
      2060: goto B2060;
      2073: goto B2073;
      2090: goto B2090;
      2104: goto B2104;
      2108: goto B2108;
      2113: goto B2113;
      2119: goto B2119;
      2122: goto B2122;
      2127: goto B2127;
      2129: goto B2129;
      2134: goto B2134;
      2139: goto B2139;
      2144: goto B2144;
      2160: goto B2160;
      2164: goto B2164;
      2169: goto B2169;
      2171: goto B2171;
      2175: goto B2175;
      2180: goto B2180;
      2183: goto B2183;
    else D.Trap('invalid continuation') end;
  B1800:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1818;
    D.Enter(2,D.Frame^);
    Exit;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1822;
    D.Enter(2,D.Frame^);
    Exit;
  B1822:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(1837); goto B1837 end else begin D.Step(1828); goto B1828 end;
  B1828:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(1837); goto B1837 end else begin D.Step(1834); goto B1834 end;
  B1834:
    PC := 1837;
    D.Invoke(D.Target(6),10);
    Exit;
  B1837:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1843;
    D.Invoke(D.Target(5),13);
    Exit;
  B1843:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 1848;
    D.Enter(3,D.Frame^);
    Exit;
  B1848:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 1853;
    D.Enter(3,D.Frame^);
    Exit;
  B1853:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 15);
    if v6=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1862); goto B1862 end;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1873;
    D.Enter(4,D.Frame^);
    Exit;
  B1873:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1881;
    D.Invoke(D.Target(8),5);
    Exit;
  B1881:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1885;
    D.Enter(6,D.Frame^);
    Exit;
  B1885:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(1935); goto B1935 end else begin D.Step(1894); goto B1894 end;
  B1894:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1902;
    D.Invoke(D.Target(8),6);
    Exit;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1906;
    D.Enter(6,D.Frame^);
    Exit;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1919); goto B1919 end end else begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(1919); goto B1919 end;
  B1919:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1926); goto B1926 end else begin D.Step(1921); goto B1921 end;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    begin D.Step(2108); goto B2108 end;
  B1926:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    begin D.Step(2108); goto B2108 end;
  B1935:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1940;
    D.Invoke(D.Target(6),18);
    Exit;
  B1940:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(5) shr (v3 and 31)));
    if v4=0 then begin D.Step(1953); goto B1953 end else begin D.Step(1949); goto B1949 end;
  B1949:
    D.ResultWord(2);
    PC := 1953;
    D.Invoke(D.Target(6),1);
    Exit;
  B1953:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1958;
    D.Invoke(D.Target(6),6);
    Exit;
  B1958:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(1968); goto B1968 end else begin D.Step(1961); goto B1961 end;
  B1961:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+3)] := 13;
    begin D.Step(1973); goto B1973 end;
  B1968:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+3)] := 3;
    begin D.Step(1973); goto B1973 end;
  B1973:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(v3);
    D.SaveValues();
    PC := 1985;
    D.Invoke(D.Target(3),1);
    Exit;
  B1985:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v4)+2)] := 2;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 1999;
    D.Invoke(D.Target(3),3);
    Exit;
  B1999:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2048); goto B2048 end else begin D.Step(2004); goto B2004 end;
  B2004:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 2;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v4)+3)] := 4;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(v7);
    D.SaveValues();
    PC := 2034;
    D.Invoke(D.Target(3),1);
    Exit;
  B2034:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v4)+2)] := 2;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 2048;
    D.Invoke(D.Target(3),3);
    Exit;
  B2048:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2056;
    D.Invoke(D.Target(8),6);
    Exit;
  B2056:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2060;
    D.Enter(6,D.Frame^);
    Exit;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(Int64(v3)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(6);
    D.ResultWord(v7);
    PC := 2073;
    D.Invoke(D.Target(6),6);
    Exit;
  B2073:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+3)] := 6;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2090;
    D.Invoke(D.Target(3),1);
    Exit;
  B2090:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v4)+2)] := 2;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 2104;
    D.Invoke(D.Target(3),3);
    Exit;
  B2104:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2108;
    D.Invoke(D.Target(8),17);
    Exit;
  B2108:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2129); goto B2129 end else begin D.Step(2113); goto B2113 end;
  B2113:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2122); goto B2122 end else begin D.Step(2119); goto B2119 end;
  B2119:
    PC := 2122;
    D.Invoke(D.Target(6),10);
    Exit;
  B2122:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 2127;
    D.Invoke(D.Target(6),6);
    Exit;
  B2127:
    begin D.Step(2139); goto B2139 end;
  B2129:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2134;
    D.Invoke(D.Target(6),18);
    Exit;
  B2134:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 2139;
    D.Invoke(D.Target(6),6);
    Exit;
  B2139:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(2180); goto B2180 end else begin D.Step(2144); goto B2144 end;
  B2144:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(2171); goto B2171 end else begin D.Step(2160); goto B2160 end;
  B2160:
    D.ResultWord(11);
    PC := 2164;
    D.Invoke(D.Target(4),1);
    Exit;
  B2164:
    D.ResultWord(194);
    PC := 2169;
    D.Invoke(D.Target(4),1);
    Exit;
  B2169:
    begin D.Step(2180); goto B2180 end;
  B2171:
    D.ResultWord(11);
    PC := 2175;
    D.Invoke(D.Target(4),1);
    Exit;
  B2175:
    D.ResultWord(203);
    PC := 2180;
    D.Invoke(D.Target(4),1);
    Exit;
  B2180:
    PC := 2183;
    D.Invoke(D.Target(6),11);
    Exit;
  B2183:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+3)] := 5;
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2204, B2226, B2229, B2234, B2235, B2238, B2244, B2248, B2253, B2254, B2257, B2263, B2267, B2272, B2273, B2279, B2280, B2286, B2287, B2293, B2294, B2300, B2301, B2307, B2308, B2314, B2315, B2320, B2321, B2322, B2324, B2327;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2204: goto B2204;
      2226: goto B2226;
      2229: goto B2229;
      2234: goto B2234;
      2235: goto B2235;
      2238: goto B2238;
      2244: goto B2244;
      2248: goto B2248;
      2253: goto B2253;
      2254: goto B2254;
      2257: goto B2257;
      2263: goto B2263;
      2267: goto B2267;
      2272: goto B2272;
      2273: goto B2273;
      2279: goto B2279;
      2280: goto B2280;
      2286: goto B2286;
      2287: goto B2287;
      2293: goto B2293;
      2294: goto B2294;
      2300: goto B2300;
      2301: goto B2301;
      2307: goto B2307;
      2308: goto B2308;
      2314: goto B2314;
      2315: goto B2315;
      2320: goto B2320;
      2321: goto B2321;
      2322: goto B2322;
      2324: goto B2324;
      2327: goto B2327;
    else D.Trap('invalid continuation') end;
  B2204:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+82;
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (45));
    v8 := Ord((v7>=0) and (v7<=16));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(2321); goto B2321 end else begin D.Step(2226); goto B2226 end;
  B2226:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2229:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2234;
    D.Enter(1,D.Frame^);
    Exit;
  B2234:
    D.ReturnFrame();
    Exit;
  B2235:
    PC := 2238;
    D.Invoke(D.Target(3),1);
    Exit;
  B2238:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2244;
    D.Enter(1,D.Frame^);
    Exit;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2248;
    D.Invoke(D.Target(3),3);
    Exit;
  B2248:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2253;
    D.Enter(1,D.Frame^);
    Exit;
  B2253:
    D.ReturnFrame();
    Exit;
  B2254:
    PC := 2257;
    D.Invoke(D.Target(3),1);
    Exit;
  B2257:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2263;
    D.Enter(1,D.Frame^);
    Exit;
  B2263:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2267;
    D.Invoke(D.Target(3),3);
    Exit;
  B2267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2272;
    D.Enter(1,D.Frame^);
    Exit;
  B2272:
    D.ReturnFrame();
    Exit;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2279;
    D.Enter(20,D.Frame^);
    Exit;
  B2279:
    D.ReturnFrame();
    Exit;
  B2280:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2286;
    D.Enter(20,D.Frame^);
    Exit;
  B2286:
    D.ReturnFrame();
    Exit;
  B2287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2293;
    D.Enter(20,D.Frame^);
    Exit;
  B2293:
    D.ReturnFrame();
    Exit;
  B2294:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2300;
    D.Enter(20,D.Frame^);
    Exit;
  B2300:
    D.ReturnFrame();
    Exit;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2307;
    D.Enter(20,D.Frame^);
    Exit;
  B2307:
    D.ReturnFrame();
    Exit;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2314;
    D.Enter(20,D.Frame^);
    Exit;
  B2314:
    D.ReturnFrame();
    Exit;
  B2315:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2320;
    D.Enter(21,D.Frame^);
    Exit;
  B2320:
    D.ReturnFrame();
    Exit;
  B2321:
    v1 := D.Argument();
    begin D.Step(2322); goto B2322 end;
  B2322:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2324;
    D.Enter(7,D.Frame^);
    Exit;
  B2324:
    PC := 2327;
    D.Invoke(D.Target(6),15);
    Exit;
  B2327:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+3)] := 5;
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2348, B2364, B2369, B2374, B2377, B2378, B2382, B2388, B2395, B2411, B2417, B2421, B2429, B2432, B2437, B2446, B2447, B2452, B2461, B2462, B2467, B2476, B2481, B2490, B2495, B2504, B2508, B2509, B2510, B2513, B2514, B2518, B2525, B2529, B2533, B2536, B2542, B2549, B2552, B2562, B2565, B2601, B2602, B2603, B2612;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2348: goto B2348;
      2364: goto B2364;
      2369: goto B2369;
      2374: goto B2374;
      2377: goto B2377;
      2378: goto B2378;
      2382: goto B2382;
      2388: goto B2388;
      2395: goto B2395;
      2411: goto B2411;
      2417: goto B2417;
      2421: goto B2421;
      2429: goto B2429;
      2432: goto B2432;
      2437: goto B2437;
      2446: goto B2446;
      2447: goto B2447;
      2452: goto B2452;
      2461: goto B2461;
      2462: goto B2462;
      2467: goto B2467;
      2476: goto B2476;
      2481: goto B2481;
      2490: goto B2490;
      2495: goto B2495;
      2504: goto B2504;
      2508: goto B2508;
      2509: goto B2509;
      2510: goto B2510;
      2513: goto B2513;
      2514: goto B2514;
      2518: goto B2518;
      2525: goto B2525;
      2529: goto B2529;
      2533: goto B2533;
      2536: goto B2536;
      2542: goto B2542;
      2549: goto B2549;
      2552: goto B2552;
      2562: goto B2562;
      2565: goto B2565;
      2601: goto B2601;
      2602: goto B2602;
      2603: goto B2603;
      2612: goto B2612;
    else D.Trap('invalid continuation') end;
  B2348:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+99;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+104;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2364;
    D.Enter(2,D.Frame^);
    Exit;
  B2364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2369;
    D.Invoke(D.Target(5),14);
    Exit;
  B2369:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2602); goto B2602 end else begin D.Step(2374); goto B2374 end;
  B2374:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2377:
    D.ReturnFrame();
    Exit;
  B2378:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2382;
    D.Enter(3,D.Frame^);
    Exit;
  B2382:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2388;
    D.Invoke(D.Target(6),18);
    Exit;
  B2388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(1);
    PC := 2395;
    D.Invoke(D.Target(6),1);
    Exit;
  B2395:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(2417); goto B2417 end else begin D.Step(2411); goto B2411 end;
  B2411:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(2421); goto B2421 end;
  B2417:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(2421); goto B2421 end;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2509); goto B2509 end else begin D.Step(2429); goto B2429 end;
  B2429:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2432:
    D.ResultWord(246);
    PC := 2437;
    D.Invoke(D.Target(4),1);
    Exit;
  B2437:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2446;
    D.Invoke(D.Target(4),1);
    Exit;
  B2446:
    D.ReturnFrame();
    Exit;
  B2447:
    D.ResultWord(247);
    PC := 2452;
    D.Invoke(D.Target(4),1);
    Exit;
  B2452:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2461;
    D.Invoke(D.Target(4),1);
    Exit;
  B2461:
    D.ReturnFrame();
    Exit;
  B2462:
    D.ResultWord(247);
    PC := 2467;
    D.Invoke(D.Target(4),1);
    Exit;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2476;
    D.Invoke(D.Target(4),1);
    Exit;
  B2476:
    D.ResultWord(247);
    PC := 2481;
    D.Invoke(D.Target(4),1);
    Exit;
  B2481:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2490;
    D.Invoke(D.Target(4),1);
    Exit;
  B2490:
    D.ResultWord(131);
    PC := 2495;
    D.Invoke(D.Target(4),1);
    Exit;
  B2495:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2504;
    D.Invoke(D.Target(4),1);
    Exit;
  B2504:
    D.ResultWord(0);
    PC := 2508;
    D.Invoke(D.Target(4),1);
    Exit;
  B2508:
    D.ReturnFrame();
    Exit;
  B2509:
    v1 := D.Argument();
    begin D.Step(2510); goto B2510 end;
  B2510:
    D.Trap('TRAP 69');
    Exit;
  B2513:
    D.ReturnFrame();
    Exit;
  B2514:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2518;
    D.Enter(3,D.Frame^);
    Exit;
  B2518:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2525;
    D.Invoke(D.Target(7),1);
    Exit;
  B2525:
    D.ResultWord(1);
    PC := 2529;
    D.Invoke(D.Target(7),3);
    Exit;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2536;
    D.Enter(3,D.Frame^);
    Exit;
  B2536:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2542;
    D.Invoke(D.Target(6),18);
    Exit;
  B2542:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2549;
    D.Invoke(D.Target(8),5);
    Exit;
  B2549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2552;
    D.Enter(6,D.Frame^);
    Exit;
  B2552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2562;
    D.Invoke(D.Target(8),6);
    Exit;
  B2562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2565;
    D.Enter(6,D.Frame^);
    Exit;
  B2565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>31) then D.Trap('range');
    D.Store(v6);
    v7 := LongInt(Int64(v6) - (0));
    v8 := Ord(v7 >= 0);
    v9 := LongInt(RorDWord(Cardinal(v8),1 and 31));
    v10 := SarLongInt(v9,v7 and 31);
    v11 := D.Take();
    v12 := LongInt(Int64(31) - (v11));
    v13 := LongInt(RorDWord(Cardinal(v10),v12 and 31));
    D.Words[D.Check(Int64(v5)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+0)] := 0;
    v15 := D.Words[D.Global(4)];
    D.ResultWord(4);
    D.ResultWord(v15);
    PC := 2601;
    D.Invoke(D.Target(6),6);
    Exit;
  B2601:
    D.ReturnFrame();
    Exit;
  B2602:
    v1 := D.Argument();
    begin D.Step(2603); goto B2603 end;
  B2603:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2612;
    D.Enter(4,D.Frame^);
    Exit;
  B2612:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2613, B2627, B2631, B2632, B2638, B2643, B2646, B2652, B2657, B2661, B2667, B2672, B2676, B2682, B2684, B2694, B2700, B2704, B2708, B2711, B2714, B2715, B2719, B2722, B2727, B2733, B2737, B2743, B2747, B2748, B2757;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2613: goto B2613;
      2627: goto B2627;
      2631: goto B2631;
      2632: goto B2632;
      2638: goto B2638;
      2643: goto B2643;
      2646: goto B2646;
      2652: goto B2652;
      2657: goto B2657;
      2661: goto B2661;
      2667: goto B2667;
      2672: goto B2672;
      2676: goto B2676;
      2682: goto B2682;
      2684: goto B2684;
      2694: goto B2694;
      2700: goto B2700;
      2704: goto B2704;
      2708: goto B2708;
      2711: goto B2711;
      2714: goto B2714;
      2715: goto B2715;
      2719: goto B2719;
      2722: goto B2722;
      2727: goto B2727;
      2733: goto B2733;
      2737: goto B2737;
      2743: goto B2743;
      2747: goto B2747;
      2748: goto B2748;
      2757: goto B2757;
    else D.Trap('invalid continuation') end;
  B2613:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+108;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(2632); goto B2632 end else begin D.Step(2627); goto B2627 end;
  B2627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2631;
    D.Enter(22,D.Frame^);
    Exit;
  B2631:
    D.ReturnFrame();
    Exit;
  B2632:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2638;
    D.Invoke(D.Target(5),14);
    Exit;
  B2638:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2747); goto B2747 end else begin D.Step(2643); goto B2643 end;
  B2643:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2652;
    D.Enter(9,D.Frame^);
    Exit;
  B2652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2657;
    D.Invoke(D.Target(6),6);
    Exit;
  B2657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2661:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2667;
    D.Enter(9,D.Frame^);
    Exit;
  B2667:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2672;
    D.Invoke(D.Target(6),6);
    Exit;
  B2672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2676:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2682;
    D.Invoke(D.Target(5),14);
    Exit;
  B2682:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2694); goto B2694 end else begin D.Step(2684); goto B2684 end;
  B2684:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2694;
    D.Enter(4,D.Frame^);
    Exit;
  B2694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2700;
    D.Enter(9,D.Frame^);
    Exit;
  B2700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2704;
    D.Invoke(D.Target(6),23);
    Exit;
  B2704:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2711;
    D.Enter(7,D.Frame^);
    Exit;
  B2711:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2714;
    D.Enter(7,D.Frame^);
    Exit;
  B2714:
    PC := 2715;
    D.Enter(10,D.Frame^);
    Exit;
  B2715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2722;
    D.Enter(3,D.Frame^);
    Exit;
  B2722:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2727;
    D.Enter(2,D.Frame^);
    Exit;
  B2727:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2733;
    D.Invoke(D.Target(7),1);
    Exit;
  B2733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2737;
    D.Enter(2,D.Frame^);
    Exit;
  B2737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2743;
    D.Invoke(D.Target(7),1);
    Exit;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2747:
    v1 := D.Argument();
    begin D.Step(2748); goto B2748 end;
  B2748:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2757;
    D.Enter(4,D.Frame^);
    Exit;
  B2757:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2758, B2781, B2786, B2789, B2795, B2800, B2804, B2810, B2815, B2819, B2825, B2827, B2837, B2843, B2847, B2851, B2857, B2862, B2866, B2869, B2873, B2877, B2882, B2886, B2894, B2897, B2906, B2914, B2923, B2927, B2930, B2935, B2939, B2945, B2951, B2953, B2959, B2965, B2967, B2973, B2979, B2983, B2984, B2993;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2758: goto B2758;
      2781: goto B2781;
      2786: goto B2786;
      2789: goto B2789;
      2795: goto B2795;
      2800: goto B2800;
      2804: goto B2804;
      2810: goto B2810;
      2815: goto B2815;
      2819: goto B2819;
      2825: goto B2825;
      2827: goto B2827;
      2837: goto B2837;
      2843: goto B2843;
      2847: goto B2847;
      2851: goto B2851;
      2857: goto B2857;
      2862: goto B2862;
      2866: goto B2866;
      2869: goto B2869;
      2873: goto B2873;
      2877: goto B2877;
      2882: goto B2882;
      2886: goto B2886;
      2894: goto B2894;
      2897: goto B2897;
      2906: goto B2906;
      2914: goto B2914;
      2923: goto B2923;
      2927: goto B2927;
      2930: goto B2930;
      2935: goto B2935;
      2939: goto B2939;
      2945: goto B2945;
      2951: goto B2951;
      2953: goto B2953;
      2959: goto B2959;
      2965: goto B2965;
      2967: goto B2967;
      2973: goto B2973;
      2979: goto B2979;
      2983: goto B2983;
      2984: goto B2984;
      2993: goto B2993;
    else D.Trap('invalid continuation') end;
  B2758:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+116;
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v7);
    PC := 2781;
    D.Invoke(D.Target(5),14);
    Exit;
  B2781:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2983); goto B2983 end else begin D.Step(2786); goto B2786 end;
  B2786:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2789:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2795;
    D.Enter(8,D.Frame^);
    Exit;
  B2795:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 2800;
    D.Invoke(D.Target(6),6);
    Exit;
  B2800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2804:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2810;
    D.Enter(8,D.Frame^);
    Exit;
  B2810:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 2815;
    D.Invoke(D.Target(6),6);
    Exit;
  B2815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2819:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2825;
    D.Invoke(D.Target(5),14);
    Exit;
  B2825:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2837); goto B2837 end else begin D.Step(2827); goto B2827 end;
  B2827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2837;
    D.Enter(4,D.Frame^);
    Exit;
  B2837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2843;
    D.Enter(9,D.Frame^);
    Exit;
  B2843:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2847;
    D.Invoke(D.Target(6),22);
    Exit;
  B2847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2851:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2857;
    D.Enter(8,D.Frame^);
    Exit;
  B2857:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 2862;
    D.Invoke(D.Target(6),6);
    Exit;
  B2862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2866:
    PC := 2869;
    D.Invoke(D.Target(3),1);
    Exit;
  B2869:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 2873;
    D.Invoke(D.Target(3),1);
    Exit;
  B2873:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 2877;
    D.Invoke(D.Target(3),1);
    Exit;
  B2877:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2882;
    D.Enter(1,D.Frame^);
    Exit;
  B2882:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2886;
    D.Invoke(D.Target(3),3);
    Exit;
  B2886:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2894;
    D.Invoke(D.Target(6),18);
    Exit;
  B2894:
    PC := 2897;
    D.Invoke(D.Target(6),11);
    Exit;
  B2897:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 2906;
    D.Invoke(D.Target(3),3);
    Exit;
  B2906:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2914;
    D.Invoke(D.Target(6),18);
    Exit;
  B2914:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 2923;
    D.Invoke(D.Target(3),3);
    Exit;
  B2923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2927:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2930;
    D.Enter(3,D.Frame^);
    Exit;
  B2930:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2935;
    D.Enter(2,D.Frame^);
    Exit;
  B2935:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2939;
    D.Enter(2,D.Frame^);
    Exit;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2953); goto B2953 end else begin D.Step(2945); goto B2945 end;
  B2945:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2951;
    D.Invoke(D.Target(7),1);
    Exit;
  B2951:
    begin D.Step(2979); goto B2979 end;
  B2953:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2967); goto B2967 end else begin D.Step(2959); goto B2959 end;
  B2959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2965;
    D.Invoke(D.Target(7),1);
    Exit;
  B2965:
    begin D.Step(2979); goto B2979 end;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2973;
    D.Invoke(D.Target(7),1);
    Exit;
  B2973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2979;
    D.Invoke(D.Target(7),1);
    Exit;
  B2979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2983:
    v1 := D.Argument();
    begin D.Step(2984); goto B2984 end;
  B2984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2993;
    D.Enter(4,D.Frame^);
    Exit;
  B2993:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2994, B3010, B3013, B3020, B3022, B3026, B3042, B3047, B3052, B3054, B3059, B3064;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2994: goto B2994;
      3010: goto B3010;
      3013: goto B3013;
      3020: goto B3020;
      3022: goto B3022;
      3026: goto B3026;
      3042: goto B3042;
      3047: goto B3047;
      3052: goto B3052;
      3054: goto B3054;
      3059: goto B3059;
      3064: goto B3064;
    else D.Trap('invalid continuation') end;
  B2994:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(3022); goto B3022 end else begin D.Step(3010); goto B3010 end;
  B3010:
    PC := 3013;
    D.Invoke(D.Target(6),13);
    Exit;
  B3013:
    v1 := D.Pool()+124;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3020;
    D.Invoke(D.Target(9),1);
    Exit;
  B3020:
    begin D.Step(3064); goto B3064 end;
  B3022:
    D.ResultWord(2);
    PC := 3026;
    D.Invoke(D.Target(6),1);
    Exit;
  B3026:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3054); goto B3054 end else begin D.Step(3042); goto B3042 end;
  B3042:
    D.ResultWord(247);
    PC := 3047;
    D.Invoke(D.Target(4),1);
    Exit;
  B3047:
    D.ResultWord(225);
    PC := 3052;
    D.Invoke(D.Target(4),1);
    Exit;
  B3052:
    begin D.Step(3064); goto B3064 end;
  B3054:
    D.ResultWord(246);
    PC := 3059;
    D.Invoke(D.Target(4),1);
    Exit;
  B3059:
    D.ResultWord(225);
    PC := 3064;
    D.Invoke(D.Target(4),1);
    Exit;
  B3064:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3082, B3104, B3109, B3112, B3118, B3122, B3126, B3132, B3148, B3150, B3154, B3160, B3165, B3169, B3172, B3176, B3180, B3185, B3189, B3197, B3200, B3209, B3217, B3226, B3230, B3233, B3238, B3242, B3248, B3254, B3256, B3262, B3268, B3270, B3276, B3282, B3286, B3296;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3082: goto B3082;
      3104: goto B3104;
      3109: goto B3109;
      3112: goto B3112;
      3118: goto B3118;
      3122: goto B3122;
      3126: goto B3126;
      3132: goto B3132;
      3148: goto B3148;
      3150: goto B3150;
      3154: goto B3154;
      3160: goto B3160;
      3165: goto B3165;
      3169: goto B3169;
      3172: goto B3172;
      3176: goto B3176;
      3180: goto B3180;
      3185: goto B3185;
      3189: goto B3189;
      3197: goto B3197;
      3200: goto B3200;
      3209: goto B3209;
      3217: goto B3217;
      3226: goto B3226;
      3230: goto B3230;
      3233: goto B3233;
      3238: goto B3238;
      3242: goto B3242;
      3248: goto B3248;
      3254: goto B3254;
      3256: goto B3256;
      3262: goto B3262;
      3268: goto B3268;
      3270: goto B3270;
      3276: goto B3276;
      3282: goto B3282;
      3286: goto B3286;
      3296: goto B3296;
    else D.Trap('invalid continuation') end;
  B3082:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+126;
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 3104;
    D.Invoke(D.Target(5),14);
    Exit;
  B3104:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3286); goto B3286 end else begin D.Step(3109); goto B3109 end;
  B3109:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3118;
    D.Enter(8,D.Frame^);
    Exit;
  B3118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3122;
    D.Invoke(D.Target(6),25);
    Exit;
  B3122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3132;
    D.Enter(8,D.Frame^);
    Exit;
  B3132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3148;
    D.Invoke(D.Target(6),18);
    Exit;
  B3148:
    PC := 3150;
    D.Enter(25,D.Frame^);
    Exit;
  B3150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3160;
    D.Enter(8,D.Frame^);
    Exit;
  B3160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 3165;
    D.Invoke(D.Target(6),6);
    Exit;
  B3165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3169:
    PC := 3172;
    D.Invoke(D.Target(3),1);
    Exit;
  B3172:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 3176;
    D.Invoke(D.Target(3),1);
    Exit;
  B3176:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 3180;
    D.Invoke(D.Target(3),1);
    Exit;
  B3180:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3185;
    D.Enter(1,D.Frame^);
    Exit;
  B3185:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3189;
    D.Invoke(D.Target(3),3);
    Exit;
  B3189:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3197;
    D.Invoke(D.Target(6),18);
    Exit;
  B3197:
    PC := 3200;
    D.Invoke(D.Target(6),11);
    Exit;
  B3200:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 3209;
    D.Invoke(D.Target(3),3);
    Exit;
  B3209:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3217;
    D.Invoke(D.Target(6),18);
    Exit;
  B3217:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 3226;
    D.Invoke(D.Target(3),3);
    Exit;
  B3226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3233;
    D.Enter(3,D.Frame^);
    Exit;
  B3233:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3238;
    D.Enter(2,D.Frame^);
    Exit;
  B3238:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3242;
    D.Enter(2,D.Frame^);
    Exit;
  B3242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3256); goto B3256 end else begin D.Step(3248); goto B3248 end;
  B3248:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3254;
    D.Invoke(D.Target(7),1);
    Exit;
  B3254:
    begin D.Step(3282); goto B3282 end;
  B3256:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3270); goto B3270 end else begin D.Step(3262); goto B3262 end;
  B3262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3268;
    D.Invoke(D.Target(7),1);
    Exit;
  B3268:
    begin D.Step(3282); goto B3282 end;
  B3270:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3276;
    D.Invoke(D.Target(7),1);
    Exit;
  B3276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3282;
    D.Invoke(D.Target(7),1);
    Exit;
  B3282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3286:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3296;
    D.Enter(4,D.Frame^);
    Exit;
  B3296:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3297, B3313, B3316, B3323, B3325, B3329, B3345, B3350, B3366, B3371, B3376, B3381, B3383, B3388, B3393, B3398;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3297: goto B3297;
      3313: goto B3313;
      3316: goto B3316;
      3323: goto B3323;
      3325: goto B3325;
      3329: goto B3329;
      3345: goto B3345;
      3350: goto B3350;
      3366: goto B3366;
      3371: goto B3371;
      3376: goto B3376;
      3381: goto B3381;
      3383: goto B3383;
      3388: goto B3388;
      3393: goto B3393;
      3398: goto B3398;
    else D.Trap('invalid continuation') end;
  B3297:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(3325); goto B3325 end else begin D.Step(3313); goto B3313 end;
  B3313:
    PC := 3316;
    D.Invoke(D.Target(6),13);
    Exit;
  B3316:
    v1 := D.Pool()+131;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 3323;
    D.Invoke(D.Target(9),1);
    Exit;
  B3323:
    begin D.Step(3398); goto B3398 end;
  B3325:
    D.ResultWord(2);
    PC := 3329;
    D.Invoke(D.Target(6),1);
    Exit;
  B3329:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3350); goto B3350 end else begin D.Step(3345); goto B3345 end;
  B3345:
    D.ResultWord(145);
    PC := 3350;
    D.Invoke(D.Target(4),1);
    Exit;
  B3350:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3383); goto B3383 end else begin D.Step(3366); goto B3366 end;
  B3366:
    D.ResultWord(153);
    PC := 3371;
    D.Invoke(D.Target(4),1);
    Exit;
  B3371:
    D.ResultWord(247);
    PC := 3376;
    D.Invoke(D.Target(4),1);
    Exit;
  B3376:
    D.ResultWord(249);
    PC := 3381;
    D.Invoke(D.Target(4),1);
    Exit;
  B3381:
    begin D.Step(3398); goto B3398 end;
  B3383:
    D.ResultWord(152);
    PC := 3388;
    D.Invoke(D.Target(4),1);
    Exit;
  B3388:
    D.ResultWord(246);
    PC := 3393;
    D.Invoke(D.Target(4),1);
    Exit;
  B3393:
    D.ResultWord(249);
    PC := 3398;
    D.Invoke(D.Target(4),1);
    Exit;
  B3398:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3416, B3432, B3435, B3442, B3444, B3448, B3464, B3469, B3485, B3490, B3494, B3499, B3504, B3506, B3511, B3515, B3520, B3525;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3416: goto B3416;
      3432: goto B3432;
      3435: goto B3435;
      3442: goto B3442;
      3444: goto B3444;
      3448: goto B3448;
      3464: goto B3464;
      3469: goto B3469;
      3485: goto B3485;
      3490: goto B3490;
      3494: goto B3494;
      3499: goto B3499;
      3504: goto B3504;
      3506: goto B3506;
      3511: goto B3511;
      3515: goto B3515;
      3520: goto B3520;
      3525: goto B3525;
    else D.Trap('invalid continuation') end;
  B3416:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(3444); goto B3444 end else begin D.Step(3432); goto B3432 end;
  B3432:
    PC := 3435;
    D.Invoke(D.Target(6),13);
    Exit;
  B3435:
    v1 := D.Pool()+133;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3442;
    D.Invoke(D.Target(9),1);
    Exit;
  B3442:
    begin D.Step(3525); goto B3525 end;
  B3444:
    D.ResultWord(2);
    PC := 3448;
    D.Invoke(D.Target(6),1);
    Exit;
  B3448:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3469); goto B3469 end else begin D.Step(3464); goto B3464 end;
  B3464:
    D.ResultWord(145);
    PC := 3469;
    D.Invoke(D.Target(4),1);
    Exit;
  B3469:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3506); goto B3506 end else begin D.Step(3485); goto B3485 end;
  B3485:
    D.ResultWord(186);
    PC := 3490;
    D.Invoke(D.Target(4),1);
    Exit;
  B3490:
    D.ResultWord(0);
    PC := 3494;
    D.Invoke(D.Target(4),2);
    Exit;
  B3494:
    D.ResultWord(247);
    PC := 3499;
    D.Invoke(D.Target(4),1);
    Exit;
  B3499:
    D.ResultWord(241);
    PC := 3504;
    D.Invoke(D.Target(4),1);
    Exit;
  B3504:
    begin D.Step(3525); goto B3525 end;
  B3506:
    D.ResultWord(180);
    PC := 3511;
    D.Invoke(D.Target(4),1);
    Exit;
  B3511:
    D.ResultWord(0);
    PC := 3515;
    D.Invoke(D.Target(4),1);
    Exit;
  B3515:
    D.ResultWord(246);
    PC := 3520;
    D.Invoke(D.Target(4),1);
    Exit;
  B3520:
    D.ResultWord(241);
    PC := 3525;
    D.Invoke(D.Target(4),1);
    Exit;
  B3525:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3543, B3556, B3561, B3564, B3570, B3586, B3588, B3592, B3598, B3614, B3616, B3620, B3626, B3631, B3635, B3638, B3643, B3649, B3653, B3659, B3663, B3664, B3673;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3543: goto B3543;
      3556: goto B3556;
      3561: goto B3561;
      3564: goto B3564;
      3570: goto B3570;
      3586: goto B3586;
      3588: goto B3588;
      3592: goto B3592;
      3598: goto B3598;
      3614: goto B3614;
      3616: goto B3616;
      3620: goto B3620;
      3626: goto B3626;
      3631: goto B3631;
      3635: goto B3635;
      3638: goto B3638;
      3643: goto B3643;
      3649: goto B3649;
      3653: goto B3653;
      3659: goto B3659;
      3663: goto B3663;
      3664: goto B3664;
      3673: goto B3673;
    else D.Trap('invalid continuation') end;
  B3543:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+135;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 3556;
    D.Invoke(D.Target(5),14);
    Exit;
  B3556:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3663); goto B3663 end else begin D.Step(3561); goto B3561 end;
  B3561:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3570;
    D.Enter(9,D.Frame^);
    Exit;
  B3570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3586;
    D.Invoke(D.Target(6),18);
    Exit;
  B3586:
    PC := 3588;
    D.Enter(27,D.Frame^);
    Exit;
  B3588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3592:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3598;
    D.Enter(9,D.Frame^);
    Exit;
  B3598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3614;
    D.Invoke(D.Target(6),18);
    Exit;
  B3614:
    PC := 3616;
    D.Enter(28,D.Frame^);
    Exit;
  B3616:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3626;
    D.Enter(8,D.Frame^);
    Exit;
  B3626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 3631;
    D.Invoke(D.Target(6),6);
    Exit;
  B3631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3638;
    D.Enter(3,D.Frame^);
    Exit;
  B3638:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3643;
    D.Enter(2,D.Frame^);
    Exit;
  B3643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3649;
    D.Invoke(D.Target(7),1);
    Exit;
  B3649:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3653;
    D.Enter(2,D.Frame^);
    Exit;
  B3653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3659;
    D.Invoke(D.Target(7),1);
    Exit;
  B3659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3663:
    v1 := D.Argument();
    begin D.Step(3664); goto B3664 end;
  B3664:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3673;
    D.Enter(4,D.Frame^);
    Exit;
  B3673:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3674, B3687, B3692, B3695, B3701, B3705, B3709, B3715, B3731, B3733, B3737, B3747;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3674: goto B3674;
      3687: goto B3687;
      3692: goto B3692;
      3695: goto B3695;
      3701: goto B3701;
      3705: goto B3705;
      3709: goto B3709;
      3715: goto B3715;
      3731: goto B3731;
      3733: goto B3733;
      3737: goto B3737;
      3747: goto B3747;
    else D.Trap('invalid continuation') end;
  B3674:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+140;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 3687;
    D.Invoke(D.Target(5),14);
    Exit;
  B3687:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3737); goto B3737 end else begin D.Step(3692); goto B3692 end;
  B3692:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3695:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3701;
    D.Enter(9,D.Frame^);
    Exit;
  B3701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3705;
    D.Invoke(D.Target(6),26);
    Exit;
  B3705:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3715;
    D.Enter(9,D.Frame^);
    Exit;
  B3715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3731;
    D.Invoke(D.Target(6),18);
    Exit;
  B3731:
    PC := 3733;
    D.Enter(28,D.Frame^);
    Exit;
  B3733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3737:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3747;
    D.Enter(4,D.Frame^);
    Exit;
  B3747:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3748, B3764, B3767, B3774, B3776, B3780, B3796, B3801, B3817, B3822, B3827, B3832, B3837, B3842, B3844, B3849, B3854, B3859, B3864, B3869;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3748: goto B3748;
      3764: goto B3764;
      3767: goto B3767;
      3774: goto B3774;
      3776: goto B3776;
      3780: goto B3780;
      3796: goto B3796;
      3801: goto B3801;
      3817: goto B3817;
      3822: goto B3822;
      3827: goto B3827;
      3832: goto B3832;
      3837: goto B3837;
      3842: goto B3842;
      3844: goto B3844;
      3849: goto B3849;
      3854: goto B3854;
      3859: goto B3859;
      3864: goto B3864;
      3869: goto B3869;
    else D.Trap('invalid continuation') end;
  B3748:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(3776); goto B3776 end else begin D.Step(3764); goto B3764 end;
  B3764:
    PC := 3767;
    D.Invoke(D.Target(6),13);
    Exit;
  B3767:
    v1 := D.Pool()+142;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3774;
    D.Invoke(D.Target(9),1);
    Exit;
  B3774:
    begin D.Step(3869); goto B3869 end;
  B3776:
    D.ResultWord(2);
    PC := 3780;
    D.Invoke(D.Target(6),1);
    Exit;
  B3780:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3801); goto B3801 end else begin D.Step(3796); goto B3796 end;
  B3796:
    D.ResultWord(145);
    PC := 3801;
    D.Invoke(D.Target(4),1);
    Exit;
  B3801:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3844); goto B3844 end else begin D.Step(3817); goto B3817 end;
  B3817:
    D.ResultWord(153);
    PC := 3822;
    D.Invoke(D.Target(4),1);
    Exit;
  B3822:
    D.ResultWord(247);
    PC := 3827;
    D.Invoke(D.Target(4),1);
    Exit;
  B3827:
    D.ResultWord(249);
    PC := 3832;
    D.Invoke(D.Target(4),1);
    Exit;
  B3832:
    D.ResultWord(139);
    PC := 3837;
    D.Invoke(D.Target(4),1);
    Exit;
  B3837:
    D.ResultWord(194);
    PC := 3842;
    D.Invoke(D.Target(4),1);
    Exit;
  B3842:
    begin D.Step(3869); goto B3869 end;
  B3844:
    D.ResultWord(152);
    PC := 3849;
    D.Invoke(D.Target(4),1);
    Exit;
  B3849:
    D.ResultWord(246);
    PC := 3854;
    D.Invoke(D.Target(4),1);
    Exit;
  B3854:
    D.ResultWord(249);
    PC := 3859;
    D.Invoke(D.Target(4),1);
    Exit;
  B3859:
    D.ResultWord(138);
    PC := 3864;
    D.Invoke(D.Target(4),1);
    Exit;
  B3864:
    D.ResultWord(196);
    PC := 3869;
    D.Invoke(D.Target(4),1);
    Exit;
  B3869:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3887, B3902, B3907, B3909, B3913, B3924, B3957, B3961, B3964, B3980, B3999, B4002, B4009, B4011, B4018, B4020, B4027, B4029, B4030, B4033;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3887: goto B3887;
      3902: goto B3902;
      3907: goto B3907;
      3909: goto B3909;
      3913: goto B3913;
      3924: goto B3924;
      3957: goto B3957;
      3961: goto B3961;
      3964: goto B3964;
      3980: goto B3980;
      3999: goto B3999;
      4002: goto B4002;
      4009: goto B4009;
      4011: goto B4011;
      4018: goto B4018;
      4020: goto B4020;
      4027: goto B4027;
      4029: goto B4029;
      4030: goto B4030;
      4033: goto B4033;
    else D.Trap('invalid continuation') end;
  B3887:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+150;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(776) shr (v4 and 31)));
    if v5=0 then begin D.Step(3961); goto B3961 end else begin D.Step(3902); goto B3902 end;
  B3902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3907;
    D.Enter(5,D.Frame^);
    Exit;
  B3907:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3961); goto B3961 end else begin D.Step(3909); goto B3909 end;
  B3909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3924); goto B3924 end else begin D.Step(3913); goto B3913 end;
  B3913:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B3924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Store(v3);
    v4 := LongInt(Int64(v3) - (0));
    v5 := Ord(v4 >= 0);
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    v7 := SarLongInt(v6,v4 and 31);
    v8 := D.Take();
    v9 := LongInt(Int64(31) - (v8));
    v10 := LongInt(RorDWord(Cardinal(v7),v9 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+0)] := 3;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(5);
    D.ResultWord(v12);
    PC := 3957;
    D.Invoke(D.Target(6),6);
    Exit;
  B3957:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3961:
    PC := 3964;
    D.Invoke(D.Target(6),13);
    Exit;
  B3964:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3980;
    D.Invoke(D.Target(6),24);
    Exit;
  B3980:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(4029); goto B4029 end else begin D.Step(3999); goto B3999 end;
  B3999:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4002:
    v1 := D.Pool()+144;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4009;
    D.Invoke(D.Target(9),1);
    Exit;
  B4009:
    begin D.Step(4033); goto B4033 end;
  B4011:
    v1 := D.Pool()+146;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4018;
    D.Invoke(D.Target(9),1);
    Exit;
  B4018:
    begin D.Step(4033); goto B4033 end;
  B4020:
    v1 := D.Pool()+148;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4027;
    D.Invoke(D.Target(9),1);
    Exit;
  B4027:
    begin D.Step(4033); goto B4033 end;
  B4029:
    v1 := D.Argument();
    begin D.Step(4030); goto B4030 end;
  B4030:
    D.Trap('TRAP 69');
    Exit;
  B4033:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4050, B4066, B4069, B4076, B4078, B4082, B4098, B4103, B4119, B4124, B4128, B4133, B4138, B4143, B4148, B4150, B4155, B4159, B4164, B4169, B4174, B4179;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4050: goto B4050;
      4066: goto B4066;
      4069: goto B4069;
      4076: goto B4076;
      4078: goto B4078;
      4082: goto B4082;
      4098: goto B4098;
      4103: goto B4103;
      4119: goto B4119;
      4124: goto B4124;
      4128: goto B4128;
      4133: goto B4133;
      4138: goto B4138;
      4143: goto B4143;
      4148: goto B4148;
      4150: goto B4150;
      4155: goto B4155;
      4159: goto B4159;
      4164: goto B4164;
      4169: goto B4169;
      4174: goto B4174;
      4179: goto B4179;
    else D.Trap('invalid continuation') end;
  B4050:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(4078); goto B4078 end else begin D.Step(4066); goto B4066 end;
  B4066:
    PC := 4069;
    D.Invoke(D.Target(6),13);
    Exit;
  B4069:
    v1 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4076;
    D.Invoke(D.Target(9),1);
    Exit;
  B4076:
    begin D.Step(4179); goto B4179 end;
  B4078:
    D.ResultWord(2);
    PC := 4082;
    D.Invoke(D.Target(6),1);
    Exit;
  B4082:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(4103); goto B4103 end else begin D.Step(4098); goto B4098 end;
  B4098:
    D.ResultWord(145);
    PC := 4103;
    D.Invoke(D.Target(4),1);
    Exit;
  B4103:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(4150); goto B4150 end else begin D.Step(4119); goto B4119 end;
  B4119:
    D.ResultWord(186);
    PC := 4124;
    D.Invoke(D.Target(4),1);
    Exit;
  B4124:
    D.ResultWord(0);
    PC := 4128;
    D.Invoke(D.Target(4),2);
    Exit;
  B4128:
    D.ResultWord(247);
    PC := 4133;
    D.Invoke(D.Target(4),1);
    Exit;
  B4133:
    D.ResultWord(241);
    PC := 4138;
    D.Invoke(D.Target(4),1);
    Exit;
  B4138:
    D.ResultWord(139);
    PC := 4143;
    D.Invoke(D.Target(4),1);
    Exit;
  B4143:
    D.ResultWord(194);
    PC := 4148;
    D.Invoke(D.Target(4),1);
    Exit;
  B4148:
    begin D.Step(4179); goto B4179 end;
  B4150:
    D.ResultWord(180);
    PC := 4155;
    D.Invoke(D.Target(4),1);
    Exit;
  B4155:
    D.ResultWord(0);
    PC := 4159;
    D.Invoke(D.Target(4),1);
    Exit;
  B4159:
    D.ResultWord(246);
    PC := 4164;
    D.Invoke(D.Target(4),1);
    Exit;
  B4164:
    D.ResultWord(241);
    PC := 4169;
    D.Invoke(D.Target(4),1);
    Exit;
  B4169:
    D.ResultWord(138);
    PC := 4174;
    D.Invoke(D.Target(4),1);
    Exit;
  B4174:
    D.ResultWord(196);
    PC := 4179;
    D.Invoke(D.Target(4),1);
    Exit;
  B4179:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4197, B4210, B4215, B4218, B4224, B4240, B4242, B4246, B4252, B4268, B4270, B4274, B4284;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4197: goto B4197;
      4210: goto B4210;
      4215: goto B4215;
      4218: goto B4218;
      4224: goto B4224;
      4240: goto B4240;
      4242: goto B4242;
      4246: goto B4246;
      4252: goto B4252;
      4268: goto B4268;
      4270: goto B4270;
      4274: goto B4274;
      4284: goto B4284;
    else D.Trap('invalid continuation') end;
  B4197:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+156;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 4210;
    D.Invoke(D.Target(5),14);
    Exit;
  B4210:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4274); goto B4274 end else begin D.Step(4215); goto B4215 end;
  B4215:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4224;
    D.Enter(9,D.Frame^);
    Exit;
  B4224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4240;
    D.Invoke(D.Target(6),18);
    Exit;
  B4240:
    PC := 4242;
    D.Enter(31,D.Frame^);
    Exit;
  B4242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4252;
    D.Enter(9,D.Frame^);
    Exit;
  B4252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4268;
    D.Invoke(D.Target(6),18);
    Exit;
  B4268:
    PC := 4270;
    D.Enter(33,D.Frame^);
    Exit;
  B4270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4274:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4284;
    D.Enter(4,D.Frame^);
    Exit;
  B4284:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B4285, B4298, B4303, B4306, B4312, B4315, B4316, B4322, B4338, B4340, B4344, B4354;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4285: goto B4285;
      4298: goto B4298;
      4303: goto B4303;
      4306: goto B4306;
      4312: goto B4312;
      4315: goto B4315;
      4316: goto B4316;
      4322: goto B4322;
      4338: goto B4338;
      4340: goto B4340;
      4344: goto B4344;
      4354: goto B4354;
    else D.Trap('invalid continuation') end;
  B4285:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+158;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 4298;
    D.Invoke(D.Target(5),14);
    Exit;
  B4298:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4344); goto B4344 end else begin D.Step(4303); goto B4303 end;
  B4303:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4312;
    D.Enter(9,D.Frame^);
    Exit;
  B4312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4315;
    D.Enter(32,D.Frame^);
    Exit;
  B4315:
    D.ReturnFrame();
    Exit;
  B4316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4322;
    D.Enter(9,D.Frame^);
    Exit;
  B4322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4338;
    D.Invoke(D.Target(6),18);
    Exit;
  B4338:
    PC := 4340;
    D.Enter(33,D.Frame^);
    Exit;
  B4340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4344:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4354;
    D.Enter(4,D.Frame^);
    Exit;
  B4354:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4355, B4366, B4374, B4384, B4389, B4399;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4355: goto B4355;
      4366: goto B4366;
      4374: goto B4374;
      4384: goto B4384;
      4389: goto B4389;
      4399: goto B4399;
    else D.Trap('invalid continuation') end;
  B4355:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4366;
    D.Invoke(D.Target(8),11);
    Exit;
  B4366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4384); goto B4384 end else begin D.Step(4374); goto B4374 end;
  B4374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B4384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4389;
    D.Invoke(D.Target(6),18);
    Exit;
  B4389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := 8;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    PC := 4399;
    D.Invoke(D.Target(6),25);
    Exit;
  B4399:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B4400, B4414, B4421, B4427, B4436, B4441, B4452, B4458, B4461, B4471, B4472, B4478, B4484, B4491, B4497, B4507, B4508, B4513, B4528, B4535, B4545;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4400: goto B4400;
      4414: goto B4414;
      4421: goto B4421;
      4427: goto B4427;
      4436: goto B4436;
      4441: goto B4441;
      4452: goto B4452;
      4458: goto B4458;
      4461: goto B4461;
      4471: goto B4471;
      4472: goto B4472;
      4478: goto B4478;
      4484: goto B4484;
      4491: goto B4491;
      4497: goto B4497;
      4507: goto B4507;
      4508: goto B4508;
      4513: goto B4513;
      4528: goto B4528;
      4535: goto B4535;
      4545: goto B4545;
    else D.Trap('invalid continuation') end;
  B4400:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4414;
    D.Enter(2,D.Frame^);
    Exit;
  B4414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4421;
    D.Invoke(D.Target(8),11);
    Exit;
  B4421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4427;
    D.Invoke(D.Target(5),14);
    Exit;
  B4427:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4436;
    D.Invoke(D.Target(8),11);
    Exit;
  B4436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4441;
    D.Invoke(D.Target(5),14);
    Exit;
  B4441:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(776) shr (v3 and 31)));
    if v4=0 then begin D.ResultWord(0); begin D.Step(4458); goto B4458 end end else begin D.Step(4452); goto B4452 end;
  B4452:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(4458); goto B4458 end;
  B4458:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4472); goto B4472 end else begin D.Step(4461); goto B4461 end;
  B4461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+160;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4471;
    D.Enter(4,D.Frame^);
    Exit;
  B4471:
    D.ReturnFrame();
    Exit;
  B4472:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(143) shr (v1 and 31)));
    if v2=0 then begin D.Step(4528); goto B4528 end else begin D.Step(4478); goto B4478 end;
  B4478:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(143) shr (v1 and 31)));
    if v2=0 then begin D.Step(4528); goto B4528 end else begin D.Step(4484); goto B4484 end;
  B4484:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(4508); goto B4508 end else begin D.Step(4491); goto B4491 end;
  B4491:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4497;
    D.Invoke(D.Target(6),18);
    Exit;
  B4497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v4=0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4507;
    D.Invoke(D.Target(6),17);
    Exit;
  B4507:
    D.ReturnFrame();
    Exit;
  B4508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4545); goto B4545 end else begin D.Step(4513); goto B4513 end;
  B4513:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v1)+(v3))] := v5;
    D.ReturnFrame();
    Exit;
  B4528:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(4545); goto B4545 end else begin D.Step(4535); goto B4535 end;
  B4535:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+166;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4545;
    D.Enter(4,D.Frame^);
    Exit;
  B4545:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B4546, B4554, B4573, B4582, B4585, B4590, B4593, B4597, B4602, B4604, B4609, B4617, B4626, B4631, B4634, B4638, B4643, B4645, B4650, B4654, B4656, B4661, B4665, B4670, B4672, B4677, B4685, B4692, B4696, B4701, B4703, B4708, B4712, B4733, B4737;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4546: goto B4546;
      4554: goto B4554;
      4573: goto B4573;
      4582: goto B4582;
      4585: goto B4585;
      4590: goto B4590;
      4593: goto B4593;
      4597: goto B4597;
      4602: goto B4602;
      4604: goto B4604;
      4609: goto B4609;
      4617: goto B4617;
      4626: goto B4626;
      4631: goto B4631;
      4634: goto B4634;
      4638: goto B4638;
      4643: goto B4643;
      4645: goto B4645;
      4650: goto B4650;
      4654: goto B4654;
      4656: goto B4656;
      4661: goto B4661;
      4665: goto B4665;
      4670: goto B4670;
      4672: goto B4672;
      4677: goto B4677;
      4685: goto B4685;
      4692: goto B4692;
      4696: goto B4696;
      4701: goto B4701;
      4703: goto B4703;
      4708: goto B4708;
      4712: goto B4712;
      4733: goto B4733;
      4737: goto B4737;
    else D.Trap('invalid continuation') end;
  B4546:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4554;
    D.Enter(2,D.Frame^);
    Exit;
  B4554:
    v1 := D.ExternalWord(D.Target(5),17);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*10);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 4573;
    D.Invoke(D.Target(6),18);
    Exit;
  B4573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(4656); goto B4656 end else begin D.Step(4582); goto B4582 end;
  B4582:
    PC := 4585;
    D.Invoke(D.Target(6),12);
    Exit;
  B4585:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4590;
    D.Invoke(D.Target(6),6);
    Exit;
  B4590:
    PC := 4593;
    D.Invoke(D.Target(6),11);
    Exit;
  B4593:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4604); goto B4604 end else begin D.Step(4597); goto B4597 end;
  B4597:
    D.ResultWord(124);
    PC := 4602;
    D.Invoke(D.Target(4),1);
    Exit;
  B4602:
    begin D.Step(4609); goto B4609 end;
  B4604:
    D.ResultWord(114);
    PC := 4609;
    D.Invoke(D.Target(4),1);
    Exit;
  B4609:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(0);
    PC := 4617;
    D.Invoke(D.Target(4),1);
    Exit;
  B4617:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    PC := 4626;
    D.Invoke(D.Target(6),12);
    Exit;
  B4626:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4631;
    D.Invoke(D.Target(6),6);
    Exit;
  B4631:
    PC := 4634;
    D.Invoke(D.Target(6),11);
    Exit;
  B4634:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4645); goto B4645 end else begin D.Step(4638); goto B4638 end;
  B4638:
    D.ResultWord(124);
    PC := 4643;
    D.Invoke(D.Target(4),1);
    Exit;
  B4643:
    begin D.Step(4650); goto B4650 end;
  B4645:
    D.ResultWord(114);
    PC := 4650;
    D.Invoke(D.Target(4),1);
    Exit;
  B4650:
    D.ResultWord(2);
    PC := 4654;
    D.Invoke(D.Target(4),1);
    Exit;
  B4654:
    begin D.Step(4712); goto B4712 end;
  B4656:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 4661;
    D.Invoke(D.Target(6),6);
    Exit;
  B4661:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4672); goto B4672 end else begin D.Step(4665); goto B4665 end;
  B4665:
    D.ResultWord(124);
    PC := 4670;
    D.Invoke(D.Target(4),1);
    Exit;
  B4670:
    begin D.Step(4677); goto B4677 end;
  B4672:
    D.ResultWord(114);
    PC := 4677;
    D.Invoke(D.Target(4),1);
    Exit;
  B4677:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(0);
    PC := 4685;
    D.Invoke(D.Target(4),1);
    Exit;
  B4685:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 4692;
    D.Invoke(D.Target(6),6);
    Exit;
  B4692:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4703); goto B4703 end else begin D.Step(4696); goto B4696 end;
  B4696:
    D.ResultWord(126);
    PC := 4701;
    D.Invoke(D.Target(4),1);
    Exit;
  B4701:
    begin D.Step(4708); goto B4708 end;
  B4703:
    D.ResultWord(118);
    PC := 4708;
    D.Invoke(D.Target(4),1);
    Exit;
  B4708:
    D.ResultWord(2);
    PC := 4712;
    D.Invoke(D.Target(4),1);
    Exit;
  B4712:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(4),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(4),4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    D.ResultWord(205);
    PC := 4733;
    D.Invoke(D.Target(4),1);
    Exit;
  B4733:
    D.ResultWord(4);
    PC := 4737;
    D.Invoke(D.Target(4),1);
    Exit;
  B4737:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4738, B4746, B4751, B4754, B4762, B4767, B4771, B4778, B4786;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4738: goto B4738;
      4746: goto B4746;
      4751: goto B4751;
      4754: goto B4754;
      4762: goto B4762;
      4767: goto B4767;
      4771: goto B4771;
      4778: goto B4778;
      4786: goto B4786;
    else D.Trap('invalid continuation') end;
  B4738:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4746;
    D.Enter(2,D.Frame^);
    Exit;
  B4746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4751;
    D.Invoke(D.Target(6),18);
    Exit;
  B4751:
    PC := 4754;
    D.Invoke(D.Target(6),15);
    Exit;
  B4754:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4762;
    D.Invoke(D.Target(6),18);
    Exit;
  B4762:
    D.ResultWord(116);
    PC := 4767;
    D.Invoke(D.Target(4),1);
    Exit;
  B4767:
    D.ResultWord(0);
    PC := 4771;
    D.Invoke(D.Target(4),1);
    Exit;
  B4771:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 4778;
    D.Invoke(D.Target(6),11);
    Exit;
  B4778:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4786;
    D.Invoke(D.Target(6),18);
    Exit;
  B4786:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(4),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(4),4);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4806, B4819, B4823, B4827, B4833, B4837, B4845, B4848, B4857, B4865, B4874;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4806: goto B4806;
      4819: goto B4819;
      4823: goto B4823;
      4827: goto B4827;
      4833: goto B4833;
      4837: goto B4837;
      4845: goto B4845;
      4848: goto B4848;
      4857: goto B4857;
      4865: goto B4865;
      4874: goto B4874;
    else D.Trap('invalid continuation') end;
  B4806:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 4819;
    D.Invoke(D.Target(3),1);
    Exit;
  B4819:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 4823;
    D.Invoke(D.Target(3),1);
    Exit;
  B4823:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 4827;
    D.Invoke(D.Target(3),1);
    Exit;
  B4827:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4833;
    D.Enter(21,D.Frame^);
    Exit;
  B4833:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4837;
    D.Invoke(D.Target(3),3);
    Exit;
  B4837:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4845;
    D.Invoke(D.Target(6),18);
    Exit;
  B4845:
    PC := 4848;
    D.Invoke(D.Target(6),11);
    Exit;
  B4848:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 4857;
    D.Invoke(D.Target(3),3);
    Exit;
  B4857:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4865;
    D.Invoke(D.Target(6),18);
    Exit;
  B4865:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 4874;
    D.Invoke(D.Target(3),3);
    Exit;
  B4874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4878, B4894, B4899, B4904, B4907, B4908, B4912, B4918, B4925, B4941, B4947, B4951, B4959, B4962, B4967, B4978, B4983, B4987, B4992, B5001, B5002, B5007, B5018, B5023, B5027, B5032, B5041, B5042, B5047, B5058, B5063, B5067, B5072, B5081, B5086, B5095, B5100, B5109, B5113, B5114, B5115, B5118, B5119, B5122, B5129, B5133, B5137, B5138, B5147;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4878: goto B4878;
      4894: goto B4894;
      4899: goto B4899;
      4904: goto B4904;
      4907: goto B4907;
      4908: goto B4908;
      4912: goto B4912;
      4918: goto B4918;
      4925: goto B4925;
      4941: goto B4941;
      4947: goto B4947;
      4951: goto B4951;
      4959: goto B4959;
      4962: goto B4962;
      4967: goto B4967;
      4978: goto B4978;
      4983: goto B4983;
      4987: goto B4987;
      4992: goto B4992;
      5001: goto B5001;
      5002: goto B5002;
      5007: goto B5007;
      5018: goto B5018;
      5023: goto B5023;
      5027: goto B5027;
      5032: goto B5032;
      5041: goto B5041;
      5042: goto B5042;
      5047: goto B5047;
      5058: goto B5058;
      5063: goto B5063;
      5067: goto B5067;
      5072: goto B5072;
      5081: goto B5081;
      5086: goto B5086;
      5095: goto B5095;
      5100: goto B5100;
      5109: goto B5109;
      5113: goto B5113;
      5114: goto B5114;
      5115: goto B5115;
      5118: goto B5118;
      5119: goto B5119;
      5122: goto B5122;
      5129: goto B5129;
      5133: goto B5133;
      5137: goto B5137;
      5138: goto B5138;
      5147: goto B5147;
    else D.Trap('invalid continuation') end;
  B4878:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+172;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+177;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4894;
    D.Enter(2,D.Frame^);
    Exit;
  B4894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4899;
    D.Invoke(D.Target(5),14);
    Exit;
  B4899:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5137); goto B5137 end else begin D.Step(4904); goto B4904 end;
  B4904:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4907:
    D.ReturnFrame();
    Exit;
  B4908:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4912;
    D.Enter(3,D.Frame^);
    Exit;
  B4912:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4918;
    D.Invoke(D.Target(6),18);
    Exit;
  B4918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(1);
    PC := 4925;
    D.Invoke(D.Target(6),1);
    Exit;
  B4925:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(4947); goto B4947 end else begin D.Step(4941); goto B4941 end;
  B4941:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(4951); goto B4951 end;
  B4947:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(4951); goto B4951 end;
  B4951:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5114); goto B5114 end else begin D.Step(4959); goto B4959 end;
  B4959:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4962:
    D.ResultWord(34);
    PC := 4967;
    D.Invoke(D.Target(4),1);
    Exit;
  B4967:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 4978;
    D.Invoke(D.Target(4),1);
    Exit;
  B4978:
    D.ResultWord(121);
    PC := 4983;
    D.Invoke(D.Target(4),1);
    Exit;
  B4983:
    D.ResultWord(2);
    PC := 4987;
    D.Invoke(D.Target(4),1);
    Exit;
  B4987:
    D.ResultWord(246);
    PC := 4992;
    D.Invoke(D.Target(4),1);
    Exit;
  B4992:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5001;
    D.Invoke(D.Target(4),1);
    Exit;
  B5001:
    D.ReturnFrame();
    Exit;
  B5002:
    D.ResultWord(35);
    PC := 5007;
    D.Invoke(D.Target(4),1);
    Exit;
  B5007:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 5018;
    D.Invoke(D.Target(4),1);
    Exit;
  B5018:
    D.ResultWord(121);
    PC := 5023;
    D.Invoke(D.Target(4),1);
    Exit;
  B5023:
    D.ResultWord(2);
    PC := 5027;
    D.Invoke(D.Target(4),1);
    Exit;
  B5027:
    D.ResultWord(247);
    PC := 5032;
    D.Invoke(D.Target(4),1);
    Exit;
  B5032:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5041;
    D.Invoke(D.Target(4),1);
    Exit;
  B5041:
    D.ReturnFrame();
    Exit;
  B5042:
    D.ResultWord(35);
    PC := 5047;
    D.Invoke(D.Target(4),1);
    Exit;
  B5047:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 5058;
    D.Invoke(D.Target(4),1);
    Exit;
  B5058:
    D.ResultWord(121);
    PC := 5063;
    D.Invoke(D.Target(4),1);
    Exit;
  B5063:
    D.ResultWord(7);
    PC := 5067;
    D.Invoke(D.Target(4),1);
    Exit;
  B5067:
    D.ResultWord(247);
    PC := 5072;
    D.Invoke(D.Target(4),1);
    Exit;
  B5072:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5081;
    D.Invoke(D.Target(4),1);
    Exit;
  B5081:
    D.ResultWord(247);
    PC := 5086;
    D.Invoke(D.Target(4),1);
    Exit;
  B5086:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5095;
    D.Invoke(D.Target(4),1);
    Exit;
  B5095:
    D.ResultWord(131);
    PC := 5100;
    D.Invoke(D.Target(4),1);
    Exit;
  B5100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5109;
    D.Invoke(D.Target(4),1);
    Exit;
  B5109:
    D.ResultWord(0);
    PC := 5113;
    D.Invoke(D.Target(4),1);
    Exit;
  B5113:
    D.ReturnFrame();
    Exit;
  B5114:
    v1 := D.Argument();
    begin D.Step(5115); goto B5115 end;
  B5115:
    D.Trap('TRAP 69');
    Exit;
  B5118:
    D.ReturnFrame();
    Exit;
  B5119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5122;
    D.Enter(3,D.Frame^);
    Exit;
  B5122:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5129;
    D.Invoke(D.Target(7),1);
    Exit;
  B5129:
    D.ResultWord(0);
    PC := 5133;
    D.Invoke(D.Target(7),3);
    Exit;
  B5133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B5137:
    v1 := D.Argument();
    begin D.Step(5138); goto B5138 end;
  B5138:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5147;
    D.Enter(4,D.Frame^);
    Exit;
  B5147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B5148, B5162, B5167, B5170, B5173, B5178, B5182, B5185, B5190, B5194, B5197, B5202, B5206, B5209, B5214, B5218, B5222, B5223, B5227, B5228, B5234, B5235, B5241, B5242, B5246;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5148: goto B5148;
      5162: goto B5162;
      5167: goto B5167;
      5170: goto B5170;
      5173: goto B5173;
      5178: goto B5178;
      5182: goto B5182;
      5185: goto B5185;
      5190: goto B5190;
      5194: goto B5194;
      5197: goto B5197;
      5202: goto B5202;
      5206: goto B5206;
      5209: goto B5209;
      5214: goto B5214;
      5218: goto B5218;
      5222: goto B5222;
      5223: goto B5223;
      5227: goto B5227;
      5228: goto B5228;
      5234: goto B5234;
      5235: goto B5235;
      5241: goto B5241;
      5242: goto B5242;
      5246: goto B5246;
    else D.Trap('invalid continuation') end;
  B5148:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+181;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 5162;
    D.Invoke(D.Target(5),14);
    Exit;
  B5162:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5242); goto B5242 end else begin D.Step(5167); goto B5167 end;
  B5167:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5173;
    D.Enter(7,D.Frame^);
    Exit;
  B5173:
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 5178;
    D.Invoke(D.Target(6),17);
    Exit;
  B5178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5182:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5185;
    D.Enter(7,D.Frame^);
    Exit;
  B5185:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 5190;
    D.Invoke(D.Target(6),17);
    Exit;
  B5190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5197;
    D.Enter(7,D.Frame^);
    Exit;
  B5197:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 5202;
    D.Invoke(D.Target(6),17);
    Exit;
  B5202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5209;
    D.Enter(7,D.Frame^);
    Exit;
  B5209:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 5214;
    D.Invoke(D.Target(6),17);
    Exit;
  B5214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5222;
    D.Enter(2,D.Frame^);
    Exit;
  B5222:
    D.ReturnFrame();
    Exit;
  B5223:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5227;
    D.Enter(2,D.Frame^);
    Exit;
  B5227:
    D.ReturnFrame();
    Exit;
  B5228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5234;
    D.Invoke(D.Target(8),13);
    Exit;
  B5234:
    D.ReturnFrame();
    Exit;
  B5235:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5241;
    D.Invoke(D.Target(8),13);
    Exit;
  B5241:
    D.ReturnFrame();
    Exit;
  B5242:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B5246:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B5247, B5256, B5261, B5266, B5272, B5276, B5284, B5287, B5292, B5303, B5310, B5326, B5331, B5333, B5338, B5343, B5350, B5356, B5372, B5378, B5382, B5394, B5399, B5408, B5413, B5422, B5427, B5436, B5440, B5449, B5453, B5458, B5462, B5478, B5486, B5492, B5501, B5504, B5509, B5518, B5523, B5532, B5537, B5542, B5546, B5551, B5560, B5565, B5574, B5579, B5588, B5592, B5599, B5604, B5609, B5615, B5618, B5622, B5638, B5643, B5648, B5653, B5655, B5660, B5663, B5668, B5670, B5675, B5692;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5247: goto B5247;
      5256: goto B5256;
      5261: goto B5261;
      5266: goto B5266;
      5272: goto B5272;
      5276: goto B5276;
      5284: goto B5284;
      5287: goto B5287;
      5292: goto B5292;
      5303: goto B5303;
      5310: goto B5310;
      5326: goto B5326;
      5331: goto B5331;
      5333: goto B5333;
      5338: goto B5338;
      5343: goto B5343;
      5350: goto B5350;
      5356: goto B5356;
      5372: goto B5372;
      5378: goto B5378;
      5382: goto B5382;
      5394: goto B5394;
      5399: goto B5399;
      5408: goto B5408;
      5413: goto B5413;
      5422: goto B5422;
      5427: goto B5427;
      5436: goto B5436;
      5440: goto B5440;
      5449: goto B5449;
      5453: goto B5453;
      5458: goto B5458;
      5462: goto B5462;
      5478: goto B5478;
      5486: goto B5486;
      5492: goto B5492;
      5501: goto B5501;
      5504: goto B5504;
      5509: goto B5509;
      5518: goto B5518;
      5523: goto B5523;
      5532: goto B5532;
      5537: goto B5537;
      5542: goto B5542;
      5546: goto B5546;
      5551: goto B5551;
      5560: goto B5560;
      5565: goto B5565;
      5574: goto B5574;
      5579: goto B5579;
      5588: goto B5588;
      5592: goto B5592;
      5599: goto B5599;
      5604: goto B5604;
      5609: goto B5609;
      5615: goto B5615;
      5618: goto B5618;
      5622: goto B5622;
      5638: goto B5638;
      5643: goto B5643;
      5648: goto B5648;
      5653: goto B5653;
      5655: goto B5655;
      5660: goto B5660;
      5663: goto B5663;
      5668: goto B5668;
      5670: goto B5670;
      5675: goto B5675;
      5692: goto B5692;
    else D.Trap('invalid continuation') end;
  B5247:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 5256;
    D.Enter(3,D.Frame^);
    Exit;
  B5256:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5261;
    D.Enter(2,D.Frame^);
    Exit;
  B5261:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5266;
    D.Invoke(D.Target(6),18);
    Exit;
  B5266:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(5615); goto B5615 end else begin D.Step(5272); goto B5272 end;
  B5272:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5276;
    D.Enter(2,D.Frame^);
    Exit;
  B5276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(5453); goto B5453 end else begin D.Step(5284); goto B5284 end;
  B5284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5292); goto B5292 end else begin D.Step(5287); goto B5287 end;
  B5287:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(5292); goto B5292 end;
  B5292:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := v2 and (31);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ResultWord(1);
    PC := 5303;
    D.Invoke(D.Target(6),1);
    Exit;
  B5303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 16);
    if v3=0 then begin D.Step(5350); goto B5350 end else begin D.Step(5310); goto B5310 end;
  B5310:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5333); goto B5333 end else begin D.Step(5326); goto B5326 end;
  B5326:
    D.ResultWord(146);
    PC := 5331;
    D.Invoke(D.Target(4),1);
    Exit;
  B5331:
    begin D.Step(5343); goto B5343 end;
  B5333:
    D.ResultWord(135);
    PC := 5338;
    D.Invoke(D.Target(4),1);
    Exit;
  B5338:
    D.ResultWord(203);
    PC := 5343;
    D.Invoke(D.Target(4),1);
    Exit;
  B5343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (16));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(5350); goto B5350 end;
  B5350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 3);
    if v3=0 then begin D.Step(5453); goto B5453 end else begin D.Step(5356); goto B5356 end;
  B5356:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5378); goto B5378 end else begin D.Step(5372); goto B5372 end;
  B5372:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(5382); goto B5382 end;
  B5378:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(5382); goto B5382 end;
  B5382:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5449); goto B5449 end else begin D.Step(5394); goto B5394 end;
  B5394:
    D.ResultWord(209);
    PC := 5399;
    D.Invoke(D.Target(4),1);
    Exit;
  B5399:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 5408;
    D.Invoke(D.Target(4),1);
    Exit;
  B5408:
    D.ResultWord(209);
    PC := 5413;
    D.Invoke(D.Target(4),1);
    Exit;
  B5413:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 5422;
    D.Invoke(D.Target(4),1);
    Exit;
  B5422:
    D.ResultWord(128);
    PC := 5427;
    D.Invoke(D.Target(4),1);
    Exit;
  B5427:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 5436;
    D.Invoke(D.Target(4),1);
    Exit;
  B5436:
    D.ResultWord(0);
    PC := 5440;
    D.Invoke(D.Target(4),1);
    Exit;
  B5440:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5394); goto B5394 end else begin D.Step(5449); goto B5449 end;
  B5449:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5453:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5458;
    D.Invoke(D.Target(6),18);
    Exit;
  B5458:
    D.ResultWord(2);
    PC := 5462;
    D.Invoke(D.Target(6),1);
    Exit;
  B5462:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5486); goto B5486 end else begin D.Step(5478); goto B5478 end;
  B5478:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 3;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(5492); goto B5492 end;
  B5486:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(5492); goto B5492 end;
  B5492:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5546); goto B5546 end else begin D.Step(5501); goto B5501 end;
  B5501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5518); goto B5518 end else begin D.Step(5504); goto B5504 end;
  B5504:
    D.ResultWord(246);
    PC := 5509;
    D.Invoke(D.Target(4),1);
    Exit;
  B5509:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5518;
    D.Invoke(D.Target(4),1);
    Exit;
  B5518:
    D.ResultWord(129);
    PC := 5523;
    D.Invoke(D.Target(4),1);
    Exit;
  B5523:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 5532;
    D.Invoke(D.Target(4),1);
    Exit;
  B5532:
    D.ResultWord(31);
    PC := 5537;
    D.Invoke(D.Target(4),2);
    Exit;
  B5537:
    D.ResultWord(116);
    PC := 5542;
    D.Invoke(D.Target(4),1);
    Exit;
  B5542:
    D.ResultWord(10);
    PC := 5546;
    D.Invoke(D.Target(4),1);
    Exit;
  B5546:
    D.ResultWord(209);
    PC := 5551;
    D.Invoke(D.Target(4),1);
    Exit;
  B5551:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 5560;
    D.Invoke(D.Target(4),1);
    Exit;
  B5560:
    D.ResultWord(209);
    PC := 5565;
    D.Invoke(D.Target(4),1);
    Exit;
  B5565:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 5574;
    D.Invoke(D.Target(4),1);
    Exit;
  B5574:
    D.ResultWord(128);
    PC := 5579;
    D.Invoke(D.Target(4),1);
    Exit;
  B5579:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 5588;
    D.Invoke(D.Target(4),1);
    Exit;
  B5588:
    D.ResultWord(0);
    PC := 5592;
    D.Invoke(D.Target(4),1);
    Exit;
  B5592:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(72) + (v1));
    D.ResultWord(v2);
    PC := 5599;
    D.Invoke(D.Target(4),1);
    Exit;
  B5599:
    D.ResultWord(117);
    PC := 5604;
    D.Invoke(D.Target(4),1);
    Exit;
  B5604:
    v1 := -(10);
    D.ResultWord(v1);
    PC := 5609;
    D.Invoke(D.Target(4),1);
    Exit;
  B5609:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(5692); goto B5692 end;
  B5615:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5618;
    D.Enter(7,D.Frame^);
    Exit;
  B5618:
    D.ResultWord(2);
    PC := 5622;
    D.Invoke(D.Target(6),1);
    Exit;
  B5622:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5643); goto B5643 end else begin D.Step(5638); goto B5638 end;
  B5638:
    D.ResultWord(145);
    PC := 5643;
    D.Invoke(D.Target(4),1);
    Exit;
  B5643:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(5655); goto B5655 end else begin D.Step(5648); goto B5648 end;
  B5648:
    D.ResultWord(210);
    PC := 5653;
    D.Invoke(D.Target(4),1);
    Exit;
  B5653:
    begin D.Step(5660); goto B5660 end;
  B5655:
    D.ResultWord(211);
    PC := 5660;
    D.Invoke(D.Target(4),1);
    Exit;
  B5660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5670); goto B5670 end else begin D.Step(5663); goto B5663 end;
  B5663:
    D.ResultWord(200);
    PC := 5668;
    D.Invoke(D.Target(4),1);
    Exit;
  B5668:
    begin D.Step(5675); goto B5675 end;
  B5670:
    D.ResultWord(192);
    PC := 5675;
    D.Invoke(D.Target(4),1);
    Exit;
  B5675:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(5692); goto B5692 end;
  B5692:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B5696, B5704, B5709, B5720;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5696: goto B5696;
      5704: goto B5704;
      5709: goto B5709;
      5720: goto B5720;
    else D.Trap('invalid continuation') end;
  B5696:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5704;
    D.Enter(2,D.Frame^);
    Exit;
  B5704:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5709;
    D.Invoke(D.Target(6),18);
    Exit;
  B5709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 5720;
    D.Invoke(D.Target(6),6);
    Exit;
  B5720:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B5721, B5729, B5734, B5746;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5721: goto B5721;
      5729: goto B5729;
      5734: goto B5734;
      5746: goto B5746;
    else D.Trap('invalid continuation') end;
  B5721:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5729;
    D.Enter(2,D.Frame^);
    Exit;
  B5729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5734;
    D.Invoke(D.Target(6),18);
    Exit;
  B5734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := 223;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 5746;
    D.Invoke(D.Target(6),6);
    Exit;
  B5746:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B5747, B5755, B5760, B5766;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5747: goto B5747;
      5755: goto B5755;
      5760: goto B5760;
      5766: goto B5766;
    else D.Trap('invalid continuation') end;
  B5747:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5755;
    D.Enter(3,D.Frame^);
    Exit;
  B5755:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5760;
    D.Enter(2,D.Frame^);
    Exit;
  B5760:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5766;
    D.Invoke(D.Target(7),2);
    Exit;
  B5766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B5770, B5778, B5783, B5789, B5792, B5798, B5803;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5770: goto B5770;
      5778: goto B5778;
      5783: goto B5783;
      5789: goto B5789;
      5792: goto B5792;
      5798: goto B5798;
      5803: goto B5803;
    else D.Trap('invalid continuation') end;
  B5770:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5778;
    D.Enter(3,D.Frame^);
    Exit;
  B5778:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5783;
    D.Enter(2,D.Frame^);
    Exit;
  B5783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5789;
    D.Invoke(D.Target(7),1);
    Exit;
  B5789:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5792;
    D.Enter(3,D.Frame^);
    Exit;
  B5792:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5798;
    D.Invoke(D.Target(8),2);
    Exit;
  B5798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5803;
    D.Invoke(D.Target(7),5);
    Exit;
  B5803:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B5804, B5817, B5827, B5833, B5836, B5846, B5849, B5853, B5857, B5861, B5862, B5870, B5874, B5875, B5879, B5880, B5884, B5885, B5889, B5890, B5894, B5895, B5899, B5900, B5905, B5906, B5911, B5912, B5916, B5917, B5921, B5922, B5926, B5927, B5931, B5932, B5936, B5937, B5941, B5942, B5946, B5947, B5951, B5952, B5956, B5957, B5961, B5962, B5967, B5968, B5973, B5974, B5979, B5980, B5985, B5986, B5991, B5992, B5997, B5998, B6004, B6005, B6011, B6012, B6018, B6019, B6025, B6026, B6032, B6033, B6039, B6040, B6046, B6047, B6053, B6054, B6059, B6060, B6061, B6066;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5804: goto B5804;
      5817: goto B5817;
      5827: goto B5827;
      5833: goto B5833;
      5836: goto B5836;
      5846: goto B5846;
      5849: goto B5849;
      5853: goto B5853;
      5857: goto B5857;
      5861: goto B5861;
      5862: goto B5862;
      5870: goto B5870;
      5874: goto B5874;
      5875: goto B5875;
      5879: goto B5879;
      5880: goto B5880;
      5884: goto B5884;
      5885: goto B5885;
      5889: goto B5889;
      5890: goto B5890;
      5894: goto B5894;
      5895: goto B5895;
      5899: goto B5899;
      5900: goto B5900;
      5905: goto B5905;
      5906: goto B5906;
      5911: goto B5911;
      5912: goto B5912;
      5916: goto B5916;
      5917: goto B5917;
      5921: goto B5921;
      5922: goto B5922;
      5926: goto B5926;
      5927: goto B5927;
      5931: goto B5931;
      5932: goto B5932;
      5936: goto B5936;
      5937: goto B5937;
      5941: goto B5941;
      5942: goto B5942;
      5946: goto B5946;
      5947: goto B5947;
      5951: goto B5951;
      5952: goto B5952;
      5956: goto B5956;
      5957: goto B5957;
      5961: goto B5961;
      5962: goto B5962;
      5967: goto B5967;
      5968: goto B5968;
      5973: goto B5973;
      5974: goto B5974;
      5979: goto B5979;
      5980: goto B5980;
      5985: goto B5985;
      5986: goto B5986;
      5991: goto B5991;
      5992: goto B5992;
      5997: goto B5997;
      5998: goto B5998;
      6004: goto B6004;
      6005: goto B6005;
      6011: goto B6011;
      6012: goto B6012;
      6018: goto B6018;
      6019: goto B6019;
      6025: goto B6025;
      6026: goto B6026;
      6032: goto B6032;
      6033: goto B6033;
      6039: goto B6039;
      6040: goto B6040;
      6046: goto B6046;
      6047: goto B6047;
      6053: goto B6053;
      6054: goto B6054;
      6059: goto B6059;
      6060: goto B6060;
      6061: goto B6061;
      6066: goto B6066;
    else D.Trap('invalid continuation') end;
  B5804:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+189;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(5827); goto B5827 end else begin D.Step(5817); goto B5817 end;
  B5817:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5827;
    D.Enter(4,D.Frame^);
    Exit;
  B5827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(5836); goto B5836 end else begin D.Step(5833); goto B5833 end;
  B5833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(3)] := v2;
    begin D.Step(5836); goto B5836 end;
  B5836:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=73));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(6060); goto B6060 end else begin D.Step(5846); goto B5846 end;
  B5846:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5849:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 5853;
    D.IndirectCall();
    Exit;
  B5853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5857:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5861;
    D.Enter(37,D.Frame^);
    Exit;
  B5861:
    D.ReturnFrame();
    Exit;
  B5862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.ReturnFrame();
    Exit;
  B5870:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5874;
    D.Enter(23,D.Frame^);
    Exit;
  B5874:
    D.ReturnFrame();
    Exit;
  B5875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5879;
    D.Enter(24,D.Frame^);
    Exit;
  B5879:
    D.ReturnFrame();
    Exit;
  B5880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5884;
    D.Enter(26,D.Frame^);
    Exit;
  B5884:
    D.ReturnFrame();
    Exit;
  B5885:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5889;
    D.Enter(29,D.Frame^);
    Exit;
  B5889:
    D.ReturnFrame();
    Exit;
  B5890:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5894;
    D.Enter(34,D.Frame^);
    Exit;
  B5894:
    D.ReturnFrame();
    Exit;
  B5895:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5899;
    D.Enter(35,D.Frame^);
    Exit;
  B5899:
    D.ReturnFrame();
    Exit;
  B5900:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5905;
    D.Enter(43,D.Frame^);
    Exit;
  B5905:
    D.ReturnFrame();
    Exit;
  B5906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 5911;
    D.Enter(43,D.Frame^);
    Exit;
  B5911:
    D.ReturnFrame();
    Exit;
  B5912:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5916;
    D.Enter(30,D.Frame^);
    Exit;
  B5916:
    D.ReturnFrame();
    Exit;
  B5917:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5921;
    D.Enter(46,D.Frame^);
    Exit;
  B5921:
    D.ReturnFrame();
    Exit;
  B5922:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5926;
    D.Enter(47,D.Frame^);
    Exit;
  B5926:
    D.ReturnFrame();
    Exit;
  B5927:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5931;
    D.Enter(45,D.Frame^);
    Exit;
  B5931:
    D.ReturnFrame();
    Exit;
  B5932:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5936;
    D.Enter(44,D.Frame^);
    Exit;
  B5936:
    D.ReturnFrame();
    Exit;
  B5937:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5941;
    D.Enter(42,D.Frame^);
    Exit;
  B5941:
    D.ReturnFrame();
    Exit;
  B5942:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5946;
    D.Enter(41,D.Frame^);
    Exit;
  B5946:
    D.ReturnFrame();
    Exit;
  B5947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5951;
    D.Enter(40,D.Frame^);
    Exit;
  B5951:
    D.ReturnFrame();
    Exit;
  B5952:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5956;
    D.Enter(39,D.Frame^);
    Exit;
  B5956:
    D.ReturnFrame();
    Exit;
  B5957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5961;
    D.Enter(38,D.Frame^);
    Exit;
  B5961:
    D.ReturnFrame();
    Exit;
  B5962:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 5967;
    D.Enter(19,D.Frame^);
    Exit;
  B5967:
    D.ReturnFrame();
    Exit;
  B5968:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 5973;
    D.Enter(19,D.Frame^);
    Exit;
  B5973:
    D.ReturnFrame();
    Exit;
  B5974:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5979;
    D.Enter(19,D.Frame^);
    Exit;
  B5979:
    D.ReturnFrame();
    Exit;
  B5980:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 5985;
    D.Enter(19,D.Frame^);
    Exit;
  B5985:
    D.ReturnFrame();
    Exit;
  B5986:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 5991;
    D.Enter(19,D.Frame^);
    Exit;
  B5991:
    D.ReturnFrame();
    Exit;
  B5992:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 5997;
    D.Enter(19,D.Frame^);
    Exit;
  B5997:
    D.ReturnFrame();
    Exit;
  B5998:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6004;
    D.Invoke(D.Target(8),13);
    Exit;
  B6004:
    D.ReturnFrame();
    Exit;
  B6005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6011;
    D.Invoke(D.Target(8),5);
    Exit;
  B6011:
    D.ReturnFrame();
    Exit;
  B6012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6018;
    D.Invoke(D.Target(8),6);
    Exit;
  B6018:
    D.ReturnFrame();
    Exit;
  B6019:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6025;
    D.Invoke(D.Target(8),7);
    Exit;
  B6025:
    D.ReturnFrame();
    Exit;
  B6026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6032;
    D.Invoke(D.Target(8),8);
    Exit;
  B6032:
    D.ReturnFrame();
    Exit;
  B6033:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6039;
    D.Invoke(D.Target(8),9);
    Exit;
  B6039:
    D.ReturnFrame();
    Exit;
  B6040:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6046;
    D.Invoke(D.Target(8),11);
    Exit;
  B6046:
    D.ReturnFrame();
    Exit;
  B6047:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6053;
    D.Invoke(D.Target(8),11);
    Exit;
  B6053:
    D.ReturnFrame();
    Exit;
  B6054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6059;
    D.Enter(36,D.Frame^);
    Exit;
  B6059:
    D.ReturnFrame();
    Exit;
  B6060:
    v1 := D.Argument();
    begin D.Step(6061); goto B6061 end;
  B6061:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6066;
    D.Invoke(D.Target(8),19);
    Exit;
  B6066:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6067;
  var v1, v2: LongInt;
  begin
    case PC of
      6067: goto B6067;
    else D.Trap('invalid continuation') end;
  B6067:
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Token(0,2);
    D.Words[D.ExternalAddress(D.Target(8),2)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    192..263: Routine4;
    264..302: Routine5;
    304..327: Routine6;
    328..342: Routine3;
    345..367: Routine7;
    368..436: Routine8;
    441..508: Routine9;
    509..765: Routine10;
    770..822: Routine11;
    827..952: Routine12;
    953..1163: Routine13;
    1164..1171: Routine14;
    1172..1447: Routine15;
    1448..1573: Routine16;
    1578..1642: Routine17;
    1644..1706: Routine18;
    1707..1751: Routine19;
    1771..1777: Routine20;
    1800..2183: Routine21;
    2204..2327: Routine1;
    2348..2612: Routine22;
    2613..2757: Routine23;
    2758..2993: Routine24;
    2994..3064: Routine25;
    3082..3296: Routine26;
    3297..3398: Routine27;
    3416..3525: Routine28;
    3543..3673: Routine29;
    3674..3747: Routine30;
    3748..3869: Routine31;
    3887..4033: Routine32;
    4050..4179: Routine33;
    4197..4284: Routine34;
    4285..4354: Routine35;
    4355..4399: Routine36;
    4400..4545: Routine37;
    4546..4737: Routine38;
    4738..4786: Routine39;
    4806..4874: Routine40;
    4878..5147: Routine41;
    5148..5246: Routine42;
    5247..5692: Routine43;
    5696..5720: Routine44;
    5721..5746: Routine45;
    5747..5766: Routine46;
    5770..5803: Routine47;
    5804..6066: Routine2;
    6067..6067: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
