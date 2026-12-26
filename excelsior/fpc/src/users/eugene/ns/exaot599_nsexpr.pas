unit ExAot599_nsExpr;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ns/nsExpr.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init599(var Image: TCodeModule);
procedure Run599(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init599(var Image: TCodeModule);
  const DataBytes: array[0..1575] of Byte = (
    110,115,69,120,112,114,0,0,97,115,115,101,114,116,0,0,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,0,
    102,2,0,0,106,2,0,0,104,2,0,0,108,2,0,0,115,2,0,0,122,2,0,0,124,2,0,0,126,2,0,0,
    152,2,0,0,152,2,0,0,152,2,0,0,152,2,0,0,152,2,0,0,128,2,0,0,135,2,0,0,142,2,0,0,
    152,2,0,0,149,2,0,0,175,2,0,0,225,2,0,0,223,2,0,0,191,2,0,0,207,2,0,0,227,2,0,0,
    229,2,0,0,234,2,0,0,234,2,0,0,234,2,0,0,234,2,0,0,234,2,0,0,234,2,0,0,234,2,0,0,
    234,2,0,0,234,2,0,0,234,2,0,0,231,2,0,0,23,3,0,0,144,4,0,0,89,4,0,0,94,3,0,0,
    145,3,0,0,200,4,0,0,59,5,0,0,168,6,0,0,165,5,0,0,33,6,0,0,77,7,0,0,174,7,0,0,
    194,8,0,0,9,8,0,0,76,8,0,0,246,8,0,0,198,10,0,0,78,10,0,0,108,9,0,0,199,9,0,0,
    236,10,0,0,116,11,0,0,52,13,0,0,108,14,0,0,108,14,0,0,144,13,0,0,244,13,0,0,146,14,0,0,
    24,15,0,0,170,15,0,0,170,15,0,0,95,15,0,0,109,117,115,116,32,98,101,32,105,110,116,101,103,101,114,32,
    116,121,112,101,0,0,0,0,205,15,0,0,109,117,115,116,32,98,101,32,114,101,97,108,32,116,121,112,101,0,0,0,
    46,16,0,0,114,101,103,105,115,116,101,114,115,32,111,118,101,114,102,108,111,119,0,0,105,108,108,101,103,97,108,32,
    111,112,101,114,97,116,105,111,110,32,102,111,114,32,115,101,116,0,0,0,105,108,108,101,103,97,108,32,111,112,101,114,
    97,116,105,111,110,32,102,111,114,32,115,101,116,0,0,0,14,18,0,0,5,18,0,0,110,18,0,0,110,18,0,0,
    110,18,0,0,23,18,0,0,110,18,0,0,110,18,0,0,110,18,0,0,110,18,0,0,110,18,0,0,66,18,0,0,
    212,17,0,0,204,17,0,0,240,17,0,0,240,17,0,0,240,17,0,0,220,17,0,0,240,17,0,0,240,17,0,0,
    240,17,0,0,240,17,0,0,240,17,0,0,229,17,0,0,32,19,0,0,32,19,0,0,29,19,0,0,29,19,0,0,
    16,19,0,0,20,19,0,0,29,19,0,0,29,19,0,0,29,19,0,0,29,19,0,0,12,19,0,0,24,19,0,0,
    205,18,0,0,197,18,0,0,246,18,0,0,246,18,0,0,221,18,0,0,229,18,0,0,246,18,0,0,246,18,0,0,
    246,18,0,0,246,18,0,0,213,18,0,0,237,18,0,0,211,19,0,0,211,19,0,0,208,19,0,0,208,19,0,0,
    195,19,0,0,199,19,0,0,208,19,0,0,208,19,0,0,208,19,0,0,208,19,0,0,191,19,0,0,203,19,0,0,
    123,19,0,0,114,19,0,0,169,19,0,0,169,19,0,0,141,19,0,0,150,19,0,0,169,19,0,0,169,19,0,0,
    169,19,0,0,169,19,0,0,132,19,0,0,159,19,0,0,36,20,0,0,28,20,0,0,77,20,0,0,77,20,0,0,
    52,20,0,0,60,20,0,0,77,20,0,0,77,20,0,0,77,20,0,0,77,20,0,0,44,20,0,0,68,20,0,0,
    118,20,0,0,134,20,0,0,142,20,0,0,126,20,0,0,150,20,0,0,158,20,0,0,105,108,108,101,103,97,108,32,
    116,121,112,101,32,99,111,110,118,101,114,115,105,111,110,0,118,25,0,0,146,25,0,0,146,25,0,0,203,25,0,0,
    174,25,0,0,186,25,0,0,189,25,0,0,192,25,0,0,199,25,0,0,195,25,0,0,158,25,0,0,161,25,0,0,
    164,25,0,0,171,25,0,0,167,25,0,0,130,25,0,0,133,25,0,0,136,25,0,0,143,25,0,0,139,25,0,0,
    109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,231,25,0,0,245,25,0,0,3,26,0,0,
    254,26,0,0,53,27,0,0,53,27,0,0,108,27,0,0,175,27,0,0,92,28,0,0,80,28,0,0,152,29,0,0,
    152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,
    152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,
    152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,
    152,29,0,0,152,29,0,0,28,29,0,0,73,28,0,0,34,29,0,0,152,29,0,0,10,29,0,0,1,29,0,0,
    19,29,0,0,82,29,0,0,239,28,0,0,248,28,0,0,230,28,0,0,64,29,0,0,73,29,0,0,149,28,0,0,
    40,29,0,0,46,29,0,0,210,28,0,0,217,28,0,0,182,28,0,0,189,28,0,0,196,28,0,0,203,28,0,0,
    224,28,0,0,109,28,0,0,102,28,0,0,115,28,0,0,135,28,0,0,121,28,0,0,128,28,0,0,142,28,0,0,
    168,28,0,0,175,28,0,0,52,29,0,0,152,29,0,0,152,29,0,0,162,28,0,0,156,28,0,0,58,29,0,0,
    152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,152,29,0,0,64,28,0,0,
    20,31,0,0,28,31,0,0,244,30,0,0,252,30,0,0,4,31,0,0,12,31,0,0,36,31,0,0,208,30,0,0,
    44,31,0,0,226,30,0,0,44,31,0,0,44,31,0,0,44,31,0,0,44,31,0,0,44,31,0,0,44,31,0,0,
    200,30,0,0,99,97,108,108,32,105,115,32,117,110,114,101,97,108,105,122,101,100,0,0,122,31,0,0,27,1,0,0,
    123,1,0,0,201,1,0,0,24,2,0,0,42,2,0,0,81,2,0,0,154,2,0,0,154,4,0,0,41,7,0,0,
    10,28,0,0,132,30,0,0,208,0,0,0,53,2,0,0,241,2,0,0,204,8,0,0,208,10,0,0,88,11,0,0,
    224,11,0,0,20,13,0,0,118,14,0,0,255,14,0,0,180,15,0,0,19,16,0,0,117,16,0,0,136,16,0,0,
    100,17,0,0,121,18,0,0,33,19,0,0,212,19,0,0,89,20,0,0,185,20,0,0,221,20,0,0,84,25,0,0,
    156,21,0,0,232,21,0,0,52,22,0,0,160,22,0,0,236,22,0,0,88,23,0,0,164,23,0,0,17,24,0,0,
    158,24,0,0,206,25,0,0,30,26,0,0,39,26,0,0,104,26,0,0,171,26,0,0,228,26,0,0,166,29,0,0,
    85,30,0,0,106,31,0,0,7,0,0,0,7,0,0,0,6,0,0,0,7,0,0,0,5,0,0,0,7,0,0,0,
    2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'nsExpr'; Path := Name+'.pas';
    Pool := 334; Procs := 52; Code := Procs;
    Multi := 4; Extra := 25;
    Globals := 19; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 234;
    Imports[1].Target := 231;
    Imports[2].Target := 226;
    Imports[3].Target := 55;
    Imports[4].Target := 597;
    Imports[5].Target := 227;
    Imports[6].Target := 369;
    Imports[7].Target := 598;
  end end;

procedure Run599(var PC: Integer; const D: TDirectContext);
  procedure Routine12;
  label B208, B218, B225, B230, B232, B250, B254, B276, B278, B282;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      208: goto B208;
      218: goto B218;
      225: goto B225;
      230: goto B230;
      232: goto B232;
      250: goto B250;
      254: goto B254;
      276: goto B276;
      278: goto B278;
      282: goto B282;
    else D.Trap('invalid continuation') end;
  B208:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(230); goto B230 end end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(230); goto B230 end end else begin D.Step(225); goto B225 end;
  B225:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Argument();
    if v1=0 then begin D.Step(254); goto B254 end else begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Global(8)];
    v2 := SarLongInt(v1,12 and 31);
    D.Store(v2);
    v3 := D.Words[D.Global(8)];
    v4 := v3 and (4095);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(3),10);
    D.Store(v9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 250;
    D.IndirectCall();
    Exit;
  B250:
    D.Release(1);
    begin D.Step(278); goto B278 end;
  B254:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := SarLongInt(v2,12 and 31);
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := v5 and (4095);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.ExternalWord(D.Target(3),10);
    D.Store(v11);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 276;
    D.IndirectCall();
    Exit;
  B276:
    D.Release(1);
    begin D.Step(278); goto B278 end;
  B278:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B282:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B283, B295, B298, B304, B311, B320, B332, B337, B343, B350, B359, B364, B371, B375;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      283: goto B283;
      295: goto B295;
      298: goto B298;
      304: goto B304;
      311: goto B311;
      320: goto B320;
      332: goto B332;
      337: goto B337;
      343: goto B343;
      350: goto B350;
      359: goto B359;
      364: goto B364;
      371: goto B371;
      375: goto B375;
    else D.Trap('invalid continuation') end;
  B283:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(272) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(298); goto B298 end else begin D.Step(295); goto B295 end;
  B295:
    D.Trap('TRAP 72');
    Exit;
  B298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(304); goto B304 end;
  B304:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(320); goto B320 end else begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 320;
    D.Enter(12,D.Frame^);
    Exit;
  B320:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 = 4);
    if v6=0 then begin D.Step(337); goto B337 end else begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(364); goto B364 end;
  B337:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(304); goto B304 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(359); goto B359 end else begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 359;
    D.Enter(12,D.Frame^);
    Exit;
  B359:
    v1 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 2;
    begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(375); goto B375 end else begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B379, B391, B394, B400, B403, B409, B410, B423, B429, B430, B436, B442, B447, B450, B453;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      379: goto B379;
      391: goto B391;
      394: goto B394;
      400: goto B400;
      403: goto B403;
      409: goto B409;
      410: goto B410;
      423: goto B423;
      429: goto B429;
      430: goto B430;
      436: goto B436;
      442: goto B442;
      447: goto B447;
      450: goto B450;
      453: goto B453;
    else D.Trap('invalid continuation') end;
  B379:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (8));
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(394); goto B394 end else begin D.Step(391); goto B391 end;
  B391:
    D.Trap('TRAP 72');
    Exit;
  B394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(403); goto B403 end else begin D.Step(400); goto B400 end;
  B400:
    D.Trap('TRAP 72');
    Exit;
  B403:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(410); goto B410 end else begin D.Step(409); goto B409 end;
  B409:
    D.ReturnFrame();
    Exit;
  B410:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := v3 and (7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.Step(430); goto B430 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(430); goto B430 end else begin D.Step(429); goto B429 end;
  B429:
    D.ReturnFrame();
    Exit;
  B430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(453); goto B453 end else begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(453); goto B453 end else begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(450); goto B450 end else begin D.Step(447); goto B447 end;
  B447:
    D.Trap('TRAP 72');
    Exit;
  B450:
    v1 := D.Words[D.Global(2)];
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B453:
    v1 := D.Words[D.Global(2)];
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(403); goto B403 end;
  end;
  procedure Routine3;
  label B457, B468;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      457: goto B457;
      468: goto B468;
    else D.Trap('invalid continuation') end;
  B457:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 468;
    D.Invoke(D.Target(6),8);
    Exit;
  B468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := 3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (7));
    v11 := LongInt(Int64(v10) + (1));
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+9)] := 0;
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+10)] := 0;
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+11)] := 0;
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v16)+12)] := 0;
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v17)+13)] := 0;
    v18 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v18)+14)] := 0;
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v19)+15)] := 2147483520;
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v20)+16)] := 0;
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v21);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B536, B541, B553;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      536: goto B536;
      541: goto B541;
      553: goto B553;
    else D.Trap('invalid continuation') end;
  B536:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(553); goto B553 end else begin D.Step(541); goto B541 end;
  B541:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.Words[D.Global(3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+10)] := v5;
    D.Words[D.Global(3)] := 2147483520;
    begin D.Step(553); goto B553 end;
  B553:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B554, B556;
  var v1, v2: LongInt;
  begin
    case PC of
      554: goto B554;
      556: goto B556;
    else D.Trap('invalid continuation') end;
  B554:
    v1 := D.Argument();
    D.Store(v1);
    PC := 556;
    D.Enter(4,D.Frame^);
    Exit;
  B556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B565, B573, B575, B582, B588, B591;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      565: goto B565;
      573: goto B573;
      575: goto B575;
      582: goto B582;
      588: goto B588;
      591: goto B591;
    else D.Trap('invalid continuation') end;
  B565:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(575); goto B575 end else begin D.Step(573); goto B573 end;
  B573:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B575:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(591); goto B591 end else begin D.Step(582); goto B582 end;
  B582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 588;
    D.Enter(13,v3);
    Exit;
  B588:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B591:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B593, B611, B614, B616, B618, B620, B624, B627, B631, B634, B636, B638, B640, B644, B647, B651, B654, B658, B661, B663, B664;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      593: goto B593;
      611: goto B611;
      614: goto B614;
      616: goto B616;
      618: goto B618;
      620: goto B620;
      624: goto B624;
      627: goto B627;
      631: goto B631;
      634: goto B634;
      636: goto B636;
      638: goto B638;
      640: goto B640;
      644: goto B644;
      647: goto B647;
      651: goto B651;
      654: goto B654;
      658: goto B658;
      661: goto B661;
      663: goto B663;
      664: goto B664;
    else D.Trap('invalid continuation') end;
  B593:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+8;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (8));
    v6 := Ord((v5>=0) and (v5<=17));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(663); goto B663 end else begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B614:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B616:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B618:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 624;
    D.Enter(6,D.Frame^);
    Exit;
  B624:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 631;
    D.Enter(6,D.Frame^);
    Exit;
  B631:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B634:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B636:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B638:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 644;
    D.Enter(13,D.Frame^);
    Exit;
  B644:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 651;
    D.Enter(13,D.Frame^);
    Exit;
  B651:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 658;
    D.Enter(13,D.Frame^);
    Exit;
  B658:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B661:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B663:
    v1 := D.Argument();
    begin D.Step(664); goto B664 end;
  B664:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B666, B684, B687, B703, B719, B735, B737, B739, B741, B743, B745, B746, B749, B752;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      666: goto B666;
      684: goto B684;
      687: goto B687;
      703: goto B703;
      719: goto B719;
      735: goto B735;
      737: goto B737;
      739: goto B739;
      741: goto B741;
      743: goto B743;
      745: goto B745;
      746: goto B746;
      749: goto B749;
      752: goto B752;
    else D.Trap('invalid continuation') end;
  B666:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+26;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (8));
    v6 := Ord((v5>=0) and (v5<=17));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(745); goto B745 end else begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B687:
    v1 := D.ExternalWord(D.Target(1),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(1),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+15)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B703:
    v1 := D.ExternalWord(D.Target(1),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(1),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+15)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B719:
    v1 := D.ExternalWord(D.Target(1),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(1),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+15)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B735:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B737:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B739:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B741:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B743:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B745:
    v1 := D.Argument();
    begin D.Step(746); goto B746 end;
  B746:
    D.Trap('TRAP 69');
    Exit;
  B749:
    D.Trap('TRAP 70');
    Exit;
  B752:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B753, B782, B788, B791, B800, B806, B813, B815, B825, B830, B838, B841, B846, B850, B858, B861, B862, B871, B877, B884, B888, B890, B897, B902, B905, B912, B913, B922, B929, B938, B947, B956, B964, B971, B974, B980, B983, B990, B993, B1000, B1003, B1009, B1011, B1020, B1053, B1055, B1066, B1071, B1083, B1088, B1092, B1100, B1112, B1113, B1122, B1128, B1130, B1140, B1145, B1153, B1154, B1158, B1166, B1167, B1168, B1177;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      753: goto B753;
      782: goto B782;
      788: goto B788;
      791: goto B791;
      800: goto B800;
      806: goto B806;
      813: goto B813;
      815: goto B815;
      825: goto B825;
      830: goto B830;
      838: goto B838;
      841: goto B841;
      846: goto B846;
      850: goto B850;
      858: goto B858;
      861: goto B861;
      862: goto B862;
      871: goto B871;
      877: goto B877;
      884: goto B884;
      888: goto B888;
      890: goto B890;
      897: goto B897;
      902: goto B902;
      905: goto B905;
      912: goto B912;
      913: goto B913;
      922: goto B922;
      929: goto B929;
      938: goto B938;
      947: goto B947;
      956: goto B956;
      964: goto B964;
      971: goto B971;
      974: goto B974;
      980: goto B980;
      983: goto B983;
      990: goto B990;
      993: goto B993;
      1000: goto B1000;
      1003: goto B1003;
      1009: goto B1009;
      1011: goto B1011;
      1020: goto B1020;
      1053: goto B1053;
      1055: goto B1055;
      1066: goto B1066;
      1071: goto B1071;
      1083: goto B1083;
      1088: goto B1088;
      1092: goto B1092;
      1100: goto B1100;
      1112: goto B1112;
      1113: goto B1113;
      1122: goto B1122;
      1128: goto B1128;
      1130: goto B1130;
      1140: goto B1140;
      1145: goto B1145;
      1153: goto B1153;
      1154: goto B1154;
      1158: goto B1158;
      1166: goto B1166;
      1167: goto B1167;
      1168: goto B1168;
      1177: goto B1177;
    else D.Trap('invalid continuation') end;
  B753:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+44;
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.ResultWord(v11);
    PC := 782;
    D.Enter(6,D.Frame^);
    Exit;
  B782:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1167); goto B1167 end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B791:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 800;
    D.IndirectCall();
    Exit;
  B800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 806;
    D.Enter(7,D.Frame^);
    Exit;
  B806:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 813;
    D.Invoke(D.Target(1),16);
    Exit;
  B813:
    v1 := D.Argument();
    if v1=0 then begin D.Step(825); goto B825 end else begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := -(v5);
    D.Words[D.Check(Int64(v3)+4)] := v6;
    D.ReturnFrame();
    Exit;
  B825:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(846); goto B846 end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(30);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 838;
    D.Invoke(D.Target(4),9);
    Exit;
  B838:
    PC := 841;
    D.Invoke(D.Target(4),19);
    Exit;
  B841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 850;
    D.Invoke(D.Target(1),21);
    Exit;
  B850:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(30);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 858;
    D.Invoke(D.Target(4),9);
    Exit;
  B858:
    PC := 861;
    D.Invoke(D.Target(4),19);
    Exit;
  B861:
    D.ReturnFrame();
    Exit;
  B862:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 871;
    D.IndirectCall();
    Exit;
  B871:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 877;
    D.Enter(7,D.Frame^);
    Exit;
  B877:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(888); goto B888 end end else begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(888); goto B888 end;
  B888:
    v1 := D.Argument();
    if v1=0 then begin D.Step(902); goto B902 end else begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(6);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 897;
    D.Invoke(D.Target(4),9);
    Exit;
  B897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 905;
    D.Enter(1,D.Frame^);
    Exit;
  B905:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 912;
    D.Invoke(D.Target(4),9);
    Exit;
  B912:
    D.ReturnFrame();
    Exit;
  B913:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 922;
    D.IndirectCall();
    Exit;
  B922:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 929;
    D.Invoke(D.Target(1),31);
    Exit;
  B929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 938;
    D.Invoke(D.Target(1),26);
    Exit;
  B938:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 947;
    D.Invoke(D.Target(1),27);
    Exit;
  B947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 956;
    D.Invoke(D.Target(1),31);
    Exit;
  B956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 964;
    D.Invoke(D.Target(1),14);
    Exit;
  B964:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 971;
    D.Invoke(D.Target(1),16);
    Exit;
  B971:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1009); goto B1009 end end else begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 980;
    D.Invoke(D.Target(1),16);
    Exit;
  B980:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1009); goto B1009 end end else begin D.Step(983); goto B983 end;
  B983:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 990;
    D.Invoke(D.Target(1),16);
    Exit;
  B990:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1009); goto B1009 end end else begin D.Step(993); goto B993 end;
  B993:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1000;
    D.Invoke(D.Target(1),16);
    Exit;
  B1000:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1009); goto B1009 end end else begin D.Step(1003); goto B1003 end;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1020); goto B1020 end else begin D.Step(1011); goto B1011 end;
  B1011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1020;
    D.Enter(12,D.Frame^);
    Exit;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    if (v5<0) or (v5>31) then D.Trap('range');
    D.Store(v5);
    v6 := LongInt(Int64(v5) - (0));
    v7 := Ord(v6 >= 0);
    v8 := LongInt(RorDWord(Cardinal(v7),1 and 31));
    v9 := SarLongInt(v8,v6 and 31);
    v10 := D.Take();
    v11 := LongInt(Int64(31) - (v10));
    v12 := LongInt(RorDWord(Cardinal(v9),v11 and 31));
    D.Words[D.Check(D.Frame^+12)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+4)];
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(v15);
    PC := 1053;
    D.Invoke(D.Target(1),16);
    Exit;
  B1053:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1055); goto B1055 end;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := v5 xor (v6);
    D.Words[D.Check(Int64(v3)+4)] := v7;
    D.ReturnFrame();
    Exit;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1088); goto B1088 end else begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(19);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1083;
    D.Invoke(D.Target(4),9);
    Exit;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1092;
    D.Invoke(D.Target(1),21);
    Exit;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1100;
    D.Invoke(D.Target(4),9);
    Exit;
  B1100:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(19);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1112;
    D.Invoke(D.Target(4),9);
    Exit;
  B1112:
    D.ReturnFrame();
    Exit;
  B1113:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1122;
    D.IndirectCall();
    Exit;
  B1122:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1128;
    D.Invoke(D.Target(1),16);
    Exit;
  B1128:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1130); goto B1130 end;
  B1130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v5=0);
    D.Words[D.Check(Int64(v3)+4)] := v6;
    D.ReturnFrame();
    Exit;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1154); goto B1154 end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(31);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1153;
    D.Invoke(D.Target(4),9);
    Exit;
  B1153:
    D.ReturnFrame();
    Exit;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1158;
    D.Invoke(D.Target(1),21);
    Exit;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1166;
    D.Invoke(D.Target(4),9);
    Exit;
  B1166:
    D.ReturnFrame();
    Exit;
  B1167:
    v1 := D.Argument();
    begin D.Step(1168); goto B1168 end;
  B1168:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1177;
    D.Enter(12,D.Frame^);
    Exit;
  B1177:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1178, B1214, B1220, B1224, B1233, B1242, B1248, B1255, B1257, B1263, B1265, B1277, B1282, B1289, B1292, B1297, B1302, B1309, B1312, B1317, B1321, B1328, B1335, B1338, B1339, B1348, B1357, B1363, B1370, B1372, B1378, B1380, B1392, B1397, B1404, B1409, B1414, B1421, B1426, B1430, B1437, B1444, B1445, B1454, B1463, B1469, B1475, B1481, B1483, B1489, B1491, B1503, B1509, B1513, B1515, B1522, B1527, B1533, B1537, B1539, B1546, B1551, B1554, B1561, B1568, B1569, B1578, B1587, B1594, B1600, B1606, B1608, B1617, B1624, B1626, B1633, B1635, B1647, B1652, B1660, B1665, B1670, B1678, B1683, B1687, B1695, B1703, B1704, B1705, B1707, B1709, B1716, B1731, B1737, B1753, B1757;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1178: goto B1178;
      1214: goto B1214;
      1220: goto B1220;
      1224: goto B1224;
      1233: goto B1233;
      1242: goto B1242;
      1248: goto B1248;
      1255: goto B1255;
      1257: goto B1257;
      1263: goto B1263;
      1265: goto B1265;
      1277: goto B1277;
      1282: goto B1282;
      1289: goto B1289;
      1292: goto B1292;
      1297: goto B1297;
      1302: goto B1302;
      1309: goto B1309;
      1312: goto B1312;
      1317: goto B1317;
      1321: goto B1321;
      1328: goto B1328;
      1335: goto B1335;
      1338: goto B1338;
      1339: goto B1339;
      1348: goto B1348;
      1357: goto B1357;
      1363: goto B1363;
      1370: goto B1370;
      1372: goto B1372;
      1378: goto B1378;
      1380: goto B1380;
      1392: goto B1392;
      1397: goto B1397;
      1404: goto B1404;
      1409: goto B1409;
      1414: goto B1414;
      1421: goto B1421;
      1426: goto B1426;
      1430: goto B1430;
      1437: goto B1437;
      1444: goto B1444;
      1445: goto B1445;
      1454: goto B1454;
      1463: goto B1463;
      1469: goto B1469;
      1475: goto B1475;
      1481: goto B1481;
      1483: goto B1483;
      1489: goto B1489;
      1491: goto B1491;
      1503: goto B1503;
      1509: goto B1509;
      1513: goto B1513;
      1515: goto B1515;
      1522: goto B1522;
      1527: goto B1527;
      1533: goto B1533;
      1537: goto B1537;
      1539: goto B1539;
      1546: goto B1546;
      1551: goto B1551;
      1554: goto B1554;
      1561: goto B1561;
      1568: goto B1568;
      1569: goto B1569;
      1578: goto B1578;
      1587: goto B1587;
      1594: goto B1594;
      1600: goto B1600;
      1606: goto B1606;
      1608: goto B1608;
      1617: goto B1617;
      1624: goto B1624;
      1626: goto B1626;
      1633: goto B1633;
      1635: goto B1635;
      1647: goto B1647;
      1652: goto B1652;
      1660: goto B1660;
      1665: goto B1665;
      1670: goto B1670;
      1678: goto B1678;
      1683: goto B1683;
      1687: goto B1687;
      1695: goto B1695;
      1703: goto B1703;
      1704: goto B1704;
      1705: goto B1705;
      1707: goto B1707;
      1709: goto B1709;
      1716: goto B1716;
      1731: goto B1731;
      1737: goto B1737;
      1753: goto B1753;
      1757: goto B1757;
    else D.Trap('invalid continuation') end;
  B1178:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+49;
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Global(8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.ResultWord(v11);
    PC := 1214;
    D.Enter(6,D.Frame^);
    Exit;
  B1214:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin PC := 1822; Exit end else begin D.Step(1220); goto B1220 end;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1224:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1233;
    D.IndirectCall();
    Exit;
  B1233:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1242;
    D.IndirectCall();
    Exit;
  B1242:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1248;
    D.Enter(7,D.Frame^);
    Exit;
  B1248:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 1255;
    D.Invoke(D.Target(1),16);
    Exit;
  B1255:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1277); goto B1277 end else begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 1263;
    D.Invoke(D.Target(1),16);
    Exit;
  B1263:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1277); goto B1277 end else begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1282); goto B1282 end;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1289;
    D.Invoke(D.Target(4),9);
    Exit;
  B1289:
    PC := 1292;
    D.Invoke(D.Target(4),19);
    Exit;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B1297:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1317); goto B1317 end else begin D.Step(1302); goto B1302 end;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1309;
    D.Invoke(D.Target(4),9);
    Exit;
  B1309:
    PC := 1312;
    D.Invoke(D.Target(4),19);
    Exit;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1321;
    D.Invoke(D.Target(1),21);
    Exit;
  B1321:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1328;
    D.Invoke(D.Target(4),9);
    Exit;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1335;
    D.Invoke(D.Target(4),9);
    Exit;
  B1335:
    PC := 1338;
    D.Invoke(D.Target(4),19);
    Exit;
  B1338:
    D.ReturnFrame();
    Exit;
  B1339:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1348;
    D.IndirectCall();
    Exit;
  B1348:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1357;
    D.IndirectCall();
    Exit;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1363;
    D.Enter(7,D.Frame^);
    Exit;
  B1363:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1370;
    D.Invoke(D.Target(1),16);
    Exit;
  B1370:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1392); goto B1392 end else begin D.Step(1372); goto B1372 end;
  B1372:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1378;
    D.Invoke(D.Target(1),16);
    Exit;
  B1378:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1392); goto B1392 end else begin D.Step(1380); goto B1380 end;
  B1380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1409); goto B1409 end else begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1404;
    D.Invoke(D.Target(4),9);
    Exit;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B1409:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1426); goto B1426 end else begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1421;
    D.Invoke(D.Target(4),9);
    Exit;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1430;
    D.Invoke(D.Target(1),21);
    Exit;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1437;
    D.Invoke(D.Target(4),9);
    Exit;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1444;
    D.Invoke(D.Target(4),9);
    Exit;
  B1444:
    D.ReturnFrame();
    Exit;
  B1445:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1454;
    D.IndirectCall();
    Exit;
  B1454:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1463;
    D.IndirectCall();
    Exit;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1469;
    D.Enter(7,D.Frame^);
    Exit;
  B1469:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(1503); goto B1503 end else begin D.Step(1475); goto B1475 end;
  B1475:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1481;
    D.Invoke(D.Target(1),16);
    Exit;
  B1481:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1503); goto B1503 end else begin D.Step(1483); goto B1483 end;
  B1483:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1489;
    D.Invoke(D.Target(1),16);
    Exit;
  B1489:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1503); goto B1503 end else begin D.Step(1491); goto B1491 end;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := RealBits(RealValue(v5) + RealValue(v7));
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B1503:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1513); goto B1513 end end else begin D.Step(1509); goto B1509 end;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1527); goto B1527 end else begin D.Step(1515); goto B1515 end;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1522;
    D.Invoke(D.Target(4),9);
    Exit;
  B1522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B1527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1537); goto B1537 end end else begin D.Step(1533); goto B1533 end;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(1537); goto B1537 end;
  B1537:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1551); goto B1551 end else begin D.Step(1539); goto B1539 end;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1546;
    D.Invoke(D.Target(4),9);
    Exit;
  B1546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1554;
    D.Enter(1,D.Frame^);
    Exit;
  B1554:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1561;
    D.Invoke(D.Target(4),9);
    Exit;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1568;
    D.Invoke(D.Target(4),9);
    Exit;
  B1568:
    D.ReturnFrame();
    Exit;
  B1569:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1578;
    D.IndirectCall();
    Exit;
  B1578:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1587;
    D.IndirectCall();
    Exit;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1594;
    D.Invoke(D.Target(1),31);
    Exit;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1606); goto B1606 end end else begin D.Step(1600); goto B1600 end;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(1606); goto B1606 end;
  B1606:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1617); goto B1617 end else begin D.Step(1608); goto B1608 end;
  B1608:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1617;
    D.Enter(12,D.Frame^);
    Exit;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1624;
    D.Invoke(D.Target(1),16);
    Exit;
  B1624:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1647); goto B1647 end else begin D.Step(1626); goto B1626 end;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1633;
    D.Invoke(D.Target(1),16);
    Exit;
  B1633:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1647); goto B1647 end else begin D.Step(1635); goto B1635 end;
  B1635:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := v5 or (v7);
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B1647:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1665); goto B1665 end else begin D.Step(1652); goto B1652 end;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1660;
    D.Invoke(D.Target(4),9);
    Exit;
  B1660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B1665:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1683); goto B1683 end else begin D.Step(1670); goto B1670 end;
  B1670:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1678;
    D.Invoke(D.Target(4),9);
    Exit;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B1683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1687;
    D.Invoke(D.Target(1),21);
    Exit;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1695;
    D.Invoke(D.Target(4),9);
    Exit;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1703;
    D.Invoke(D.Target(4),9);
    Exit;
  B1703:
    D.ReturnFrame();
    Exit;
  B1704:
    PC := 1705;
    D.Enter(3,D.Frame^);
    Exit;
  B1705:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 1707;
    D.Enter(3,D.Frame^);
    Exit;
  B1707:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    PC := 1709;
    D.Enter(3,D.Frame^);
    Exit;
  B1709:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1716;
    D.Enter(11,D.Frame^);
    Exit;
  B1716:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 3);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Global(3)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 = v6);
    D.Words[D.Check(D.Frame^+16)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v8);
    PC := 1731;
    D.Enter(5,D.Frame^);
    Exit;
  B1731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1737;
    D.Enter(11,D.Frame^);
    Exit;
  B1737:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 3);
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Global(3)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 = v6);
    D.Words[D.Check(D.Frame^+17)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    if v8=0 then begin PC := 1781; Exit end else begin D.Step(1753); goto B1753 end;
  B1753:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1<>0 then begin D.ResultWord(1); begin PC := 1758; Exit end end else begin D.Step(1757); goto B1757 end;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    begin PC := 1758; Exit end;
  end;
  procedure Routine8_1;
  label B1758, B1760, B1769, B1771, B1774, B1780, B1781, B1785, B1786, B1789, B1799, B1805, B1815, B1821, B1822, B1832;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1758: goto B1758;
      1760: goto B1760;
      1769: goto B1769;
      1771: goto B1771;
      1774: goto B1774;
      1780: goto B1780;
      1781: goto B1781;
      1785: goto B1785;
      1786: goto B1786;
      1789: goto B1789;
      1799: goto B1799;
      1805: goto B1805;
      1815: goto B1815;
      1821: goto B1821;
      1822: goto B1822;
      1832: goto B1832;
    else D.Trap('invalid continuation') end;
  B1758:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1781); goto B1781 end else begin D.Step(1760); goto B1760 end;
  B1760:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1771); goto B1771 end end else begin D.Step(1769); goto B1769 end;
  B1769:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    begin D.Step(1771); goto B1771 end;
  B1771:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+4)] := v1;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    PC := 1774;
    D.Enter(5,D.Frame^);
    Exit;
  B1774:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    PC := 1780;
    D.Enter(5,D.Frame^);
    Exit;
  B1780:
    D.ReturnFrame();
    Exit;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1785;
    D.Invoke(D.Target(1),21);
    Exit;
  B1785:
    PC := 1786;
    D.Enter(3,D.Frame^);
    Exit;
  B1786:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    PC := 1789;
    D.Enter(5,D.Frame^);
    Exit;
  B1789:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1799;
    D.Invoke(D.Target(4),9);
    Exit;
  B1799:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    PC := 1805;
    D.Enter(5,D.Frame^);
    Exit;
  B1805:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1815;
    D.Invoke(D.Target(4),9);
    Exit;
  B1815:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    PC := 1821;
    D.Enter(5,D.Frame^);
    Exit;
  B1821:
    D.ReturnFrame();
    Exit;
  B1822:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1832;
    D.Enter(12,D.Frame^);
    Exit;
  B1832:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1833, B1860, B1866, B1869, B1878, B1887, B1893, B1900, B1902, B1908, B1910, B1922, B1927, B1935, B1938, B1943, B1947, B1954, B1962, B1965, B1966, B1975, B1984, B1990, B1997, B1999, B2005, B2007, B2019, B2024, B2032, B2037, B2041, B2048, B2056, B2057, B2066, B2075, B2081, B2088, B2092, B2094, B2101, B2106, B2109, B2116, B2123, B2124, B2133, B2142, B2149, B2155, B2161, B2163, B2172, B2179, B2181, B2188, B2190, B2202, B2207, B2215, B2220, B2224, B2232, B2240, B2241, B2242, B2251;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1833: goto B1833;
      1860: goto B1860;
      1866: goto B1866;
      1869: goto B1869;
      1878: goto B1878;
      1887: goto B1887;
      1893: goto B1893;
      1900: goto B1900;
      1902: goto B1902;
      1908: goto B1908;
      1910: goto B1910;
      1922: goto B1922;
      1927: goto B1927;
      1935: goto B1935;
      1938: goto B1938;
      1943: goto B1943;
      1947: goto B1947;
      1954: goto B1954;
      1962: goto B1962;
      1965: goto B1965;
      1966: goto B1966;
      1975: goto B1975;
      1984: goto B1984;
      1990: goto B1990;
      1997: goto B1997;
      1999: goto B1999;
      2005: goto B2005;
      2007: goto B2007;
      2019: goto B2019;
      2024: goto B2024;
      2032: goto B2032;
      2037: goto B2037;
      2041: goto B2041;
      2048: goto B2048;
      2056: goto B2056;
      2057: goto B2057;
      2066: goto B2066;
      2075: goto B2075;
      2081: goto B2081;
      2088: goto B2088;
      2092: goto B2092;
      2094: goto B2094;
      2101: goto B2101;
      2106: goto B2106;
      2109: goto B2109;
      2116: goto B2116;
      2123: goto B2123;
      2124: goto B2124;
      2133: goto B2133;
      2142: goto B2142;
      2149: goto B2149;
      2155: goto B2155;
      2161: goto B2161;
      2163: goto B2163;
      2172: goto B2172;
      2179: goto B2179;
      2181: goto B2181;
      2188: goto B2188;
      2190: goto B2190;
      2202: goto B2202;
      2207: goto B2207;
      2215: goto B2215;
      2220: goto B2220;
      2224: goto B2224;
      2232: goto B2232;
      2240: goto B2240;
      2241: goto B2241;
      2242: goto B2242;
      2251: goto B2251;
    else D.Trap('invalid continuation') end;
  B1833:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+54;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Global(8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.ResultWord(v11);
    PC := 1860;
    D.Enter(6,D.Frame^);
    Exit;
  B1860:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2241); goto B2241 end else begin D.Step(1866); goto B1866 end;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1869:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1878;
    D.IndirectCall();
    Exit;
  B1878:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1887;
    D.IndirectCall();
    Exit;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1893;
    D.Enter(7,D.Frame^);
    Exit;
  B1893:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 1900;
    D.Invoke(D.Target(1),16);
    Exit;
  B1900:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1922); goto B1922 end else begin D.Step(1902); goto B1902 end;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 1908;
    D.Invoke(D.Target(1),16);
    Exit;
  B1908:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1922); goto B1922 end else begin D.Step(1910); goto B1910 end;
  B1910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B1922:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1943); goto B1943 end else begin D.Step(1927); goto B1927 end;
  B1927:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1935;
    D.Invoke(D.Target(4),9);
    Exit;
  B1935:
    PC := 1938;
    D.Invoke(D.Target(4),19);
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1947;
    D.Invoke(D.Target(1),21);
    Exit;
  B1947:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1954;
    D.Invoke(D.Target(4),9);
    Exit;
  B1954:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1962;
    D.Invoke(D.Target(4),9);
    Exit;
  B1962:
    PC := 1965;
    D.Invoke(D.Target(4),19);
    Exit;
  B1965:
    D.ReturnFrame();
    Exit;
  B1966:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1975;
    D.IndirectCall();
    Exit;
  B1975:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1984;
    D.IndirectCall();
    Exit;
  B1984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1990;
    D.Enter(7,D.Frame^);
    Exit;
  B1990:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1997;
    D.Invoke(D.Target(1),16);
    Exit;
  B1997:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2019); goto B2019 end else begin D.Step(1999); goto B1999 end;
  B1999:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2005;
    D.Invoke(D.Target(1),16);
    Exit;
  B2005:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2019); goto B2019 end else begin D.Step(2007); goto B2007 end;
  B2007:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B2019:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2037); goto B2037 end else begin D.Step(2024); goto B2024 end;
  B2024:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2032;
    D.Invoke(D.Target(4),9);
    Exit;
  B2032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2041;
    D.Invoke(D.Target(1),21);
    Exit;
  B2041:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2048;
    D.Invoke(D.Target(4),9);
    Exit;
  B2048:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2056;
    D.Invoke(D.Target(4),9);
    Exit;
  B2056:
    D.ReturnFrame();
    Exit;
  B2057:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2066;
    D.IndirectCall();
    Exit;
  B2066:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2075;
    D.IndirectCall();
    Exit;
  B2075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2081;
    D.Enter(7,D.Frame^);
    Exit;
  B2081:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2092); goto B2092 end end else begin D.Step(2088); goto B2088 end;
  B2088:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(2092); goto B2092 end;
  B2092:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2106); goto B2106 end else begin D.Step(2094); goto B2094 end;
  B2094:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2101;
    D.Invoke(D.Target(4),9);
    Exit;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B2106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2109;
    D.Enter(1,D.Frame^);
    Exit;
  B2109:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2116;
    D.Invoke(D.Target(4),9);
    Exit;
  B2116:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2123;
    D.Invoke(D.Target(4),9);
    Exit;
  B2123:
    D.ReturnFrame();
    Exit;
  B2124:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2133;
    D.IndirectCall();
    Exit;
  B2133:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2142;
    D.IndirectCall();
    Exit;
  B2142:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2149;
    D.Invoke(D.Target(1),31);
    Exit;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2161); goto B2161 end end else begin D.Step(2155); goto B2155 end;
  B2155:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(2161); goto B2161 end;
  B2161:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2172); goto B2172 end else begin D.Step(2163); goto B2163 end;
  B2163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2172;
    D.Enter(12,D.Frame^);
    Exit;
  B2172:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 2179;
    D.Invoke(D.Target(1),16);
    Exit;
  B2179:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2202); goto B2202 end else begin D.Step(2181); goto B2181 end;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 2188;
    D.Invoke(D.Target(1),16);
    Exit;
  B2188:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2202); goto B2202 end else begin D.Step(2190); goto B2190 end;
  B2190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := v5 and not (v7);
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B2202:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2220); goto B2220 end else begin D.Step(2207); goto B2207 end;
  B2207:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2215;
    D.Invoke(D.Target(4),9);
    Exit;
  B2215:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B2220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2224;
    D.Invoke(D.Target(1),21);
    Exit;
  B2224:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2232;
    D.Invoke(D.Target(4),9);
    Exit;
  B2232:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2240;
    D.Invoke(D.Target(4),9);
    Exit;
  B2240:
    D.ReturnFrame();
    Exit;
  B2241:
    v1 := D.Argument();
    begin D.Step(2242); goto B2242 end;
  B2242:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2251;
    D.Enter(12,D.Frame^);
    Exit;
  B2251:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2252, B2284, B2290, B2294, B2303, B2312, B2318, B2325, B2327, B2333, B2335, B2347, B2352, B2360, B2363, B2368, B2373, B2381, B2384, B2389, B2393, B2400, B2408, B2411, B2412, B2421, B2430, B2436, B2443, B2447, B2449, B2456, B2461, B2467, B2471, B2473, B2480, B2485, B2488, B2495, B2502, B2503, B2512, B2521, B2528, B2534, B2540, B2542, B2551, B2558, B2560, B2567, B2569, B2581, B2586, B2594, B2599, B2604, B2612, B2617, B2621, B2629, B2637, B2638, B2639, B2641, B2643, B2650, B2665, B2671, B2687, B2692, B2693, B2695, B2704, B2706, B2709, B2715, B2716, B2720, B2721, B2724, B2734, B2740, B2750, B2756, B2757, B2758, B2767;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2252: goto B2252;
      2284: goto B2284;
      2290: goto B2290;
      2294: goto B2294;
      2303: goto B2303;
      2312: goto B2312;
      2318: goto B2318;
      2325: goto B2325;
      2327: goto B2327;
      2333: goto B2333;
      2335: goto B2335;
      2347: goto B2347;
      2352: goto B2352;
      2360: goto B2360;
      2363: goto B2363;
      2368: goto B2368;
      2373: goto B2373;
      2381: goto B2381;
      2384: goto B2384;
      2389: goto B2389;
      2393: goto B2393;
      2400: goto B2400;
      2408: goto B2408;
      2411: goto B2411;
      2412: goto B2412;
      2421: goto B2421;
      2430: goto B2430;
      2436: goto B2436;
      2443: goto B2443;
      2447: goto B2447;
      2449: goto B2449;
      2456: goto B2456;
      2461: goto B2461;
      2467: goto B2467;
      2471: goto B2471;
      2473: goto B2473;
      2480: goto B2480;
      2485: goto B2485;
      2488: goto B2488;
      2495: goto B2495;
      2502: goto B2502;
      2503: goto B2503;
      2512: goto B2512;
      2521: goto B2521;
      2528: goto B2528;
      2534: goto B2534;
      2540: goto B2540;
      2542: goto B2542;
      2551: goto B2551;
      2558: goto B2558;
      2560: goto B2560;
      2567: goto B2567;
      2569: goto B2569;
      2581: goto B2581;
      2586: goto B2586;
      2594: goto B2594;
      2599: goto B2599;
      2604: goto B2604;
      2612: goto B2612;
      2617: goto B2617;
      2621: goto B2621;
      2629: goto B2629;
      2637: goto B2637;
      2638: goto B2638;
      2639: goto B2639;
      2641: goto B2641;
      2643: goto B2643;
      2650: goto B2650;
      2665: goto B2665;
      2671: goto B2671;
      2687: goto B2687;
      2692: goto B2692;
      2693: goto B2693;
      2695: goto B2695;
      2704: goto B2704;
      2706: goto B2706;
      2709: goto B2709;
      2715: goto B2715;
      2716: goto B2716;
      2720: goto B2720;
      2721: goto B2721;
      2724: goto B2724;
      2734: goto B2734;
      2740: goto B2740;
      2750: goto B2750;
      2756: goto B2756;
      2757: goto B2757;
      2758: goto B2758;
      2767: goto B2767;
    else D.Trap('invalid continuation') end;
  B2252:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+59;
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.ResultWord(v9);
    PC := 2284;
    D.Enter(6,D.Frame^);
    Exit;
  B2284:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2757); goto B2757 end else begin D.Step(2290); goto B2290 end;
  B2290:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2294:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2303;
    D.IndirectCall();
    Exit;
  B2303:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2312;
    D.IndirectCall();
    Exit;
  B2312:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2318;
    D.Enter(7,D.Frame^);
    Exit;
  B2318:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 2325;
    D.Invoke(D.Target(1),16);
    Exit;
  B2325:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2347); goto B2347 end else begin D.Step(2327); goto B2327 end;
  B2327:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 2333;
    D.Invoke(D.Target(1),16);
    Exit;
  B2333:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2347); goto B2347 end else begin D.Step(2335); goto B2335 end;
  B2335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) * (v7));
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B2347:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2368); goto B2368 end else begin D.Step(2352); goto B2352 end;
  B2352:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(38);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2360;
    D.Invoke(D.Target(4),9);
    Exit;
  B2360:
    PC := 2363;
    D.Invoke(D.Target(4),19);
    Exit;
  B2363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B2368:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2389); goto B2389 end else begin D.Step(2373); goto B2373 end;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(38);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2381;
    D.Invoke(D.Target(4),9);
    Exit;
  B2381:
    PC := 2384;
    D.Invoke(D.Target(4),19);
    Exit;
  B2384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B2389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2393;
    D.Invoke(D.Target(1),21);
    Exit;
  B2393:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2400;
    D.Invoke(D.Target(4),9);
    Exit;
  B2400:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(38);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2408;
    D.Invoke(D.Target(4),9);
    Exit;
  B2408:
    PC := 2411;
    D.Invoke(D.Target(4),19);
    Exit;
  B2411:
    D.ReturnFrame();
    Exit;
  B2412:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2421;
    D.IndirectCall();
    Exit;
  B2421:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2430;
    D.IndirectCall();
    Exit;
  B2430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2436;
    D.Enter(7,D.Frame^);
    Exit;
  B2436:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2447); goto B2447 end end else begin D.Step(2443); goto B2443 end;
  B2443:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(2447); goto B2447 end;
  B2447:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2461); goto B2461 end else begin D.Step(2449); goto B2449 end;
  B2449:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2456;
    D.Invoke(D.Target(4),9);
    Exit;
  B2456:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B2461:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2471); goto B2471 end end else begin D.Step(2467); goto B2467 end;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(2471); goto B2471 end;
  B2471:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2485); goto B2485 end else begin D.Step(2473); goto B2473 end;
  B2473:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2480;
    D.Invoke(D.Target(4),9);
    Exit;
  B2480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B2485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2488;
    D.Enter(1,D.Frame^);
    Exit;
  B2488:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2495;
    D.Invoke(D.Target(4),9);
    Exit;
  B2495:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2502;
    D.Invoke(D.Target(4),9);
    Exit;
  B2502:
    D.ReturnFrame();
    Exit;
  B2503:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2512;
    D.IndirectCall();
    Exit;
  B2512:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2521;
    D.IndirectCall();
    Exit;
  B2521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2528;
    D.Invoke(D.Target(1),31);
    Exit;
  B2528:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2540); goto B2540 end end else begin D.Step(2534); goto B2534 end;
  B2534:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(2540); goto B2540 end;
  B2540:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2551); goto B2551 end else begin D.Step(2542); goto B2542 end;
  B2542:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2551;
    D.Enter(12,D.Frame^);
    Exit;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 2558;
    D.Invoke(D.Target(1),16);
    Exit;
  B2558:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2581); goto B2581 end else begin D.Step(2560); goto B2560 end;
  B2560:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 2567;
    D.Invoke(D.Target(1),16);
    Exit;
  B2567:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2581); goto B2581 end else begin D.Step(2569); goto B2569 end;
  B2569:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := v5 and (v7);
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B2581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2599); goto B2599 end else begin D.Step(2586); goto B2586 end;
  B2586:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2594;
    D.Invoke(D.Target(4),9);
    Exit;
  B2594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B2599:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2617); goto B2617 end else begin D.Step(2604); goto B2604 end;
  B2604:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2612;
    D.Invoke(D.Target(4),9);
    Exit;
  B2612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B2617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2621;
    D.Invoke(D.Target(1),21);
    Exit;
  B2621:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2629;
    D.Invoke(D.Target(4),9);
    Exit;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2637;
    D.Invoke(D.Target(4),9);
    Exit;
  B2637:
    D.ReturnFrame();
    Exit;
  B2638:
    PC := 2639;
    D.Enter(3,D.Frame^);
    Exit;
  B2639:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 2641;
    D.Enter(3,D.Frame^);
    Exit;
  B2641:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    PC := 2643;
    D.Enter(3,D.Frame^);
    Exit;
  B2643:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2650;
    D.Enter(11,D.Frame^);
    Exit;
  B2650:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 3);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Global(3)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 = v6);
    D.Words[D.Check(D.Frame^+16)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v8);
    PC := 2665;
    D.Enter(5,D.Frame^);
    Exit;
  B2665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2671;
    D.Enter(11,D.Frame^);
    Exit;
  B2671:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 3);
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Global(3)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := Ord(v5 = v6);
    D.Words[D.Check(D.Frame^+17)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    if v8=0 then begin D.Step(2716); goto B2716 end else begin D.Step(2687); goto B2687 end;
  B2687:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2693); goto B2693 end end else begin D.Step(2692); goto B2692 end;
  B2692:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    begin D.Step(2693); goto B2693 end;
  B2693:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2716); goto B2716 end else begin D.Step(2695); goto B2695 end;
  B2695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(2706); goto B2706 end end else begin D.Step(2704); goto B2704 end;
  B2704:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    begin D.Step(2706); goto B2706 end;
  B2706:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+4)] := v1;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    PC := 2709;
    D.Enter(5,D.Frame^);
    Exit;
  B2709:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    PC := 2715;
    D.Enter(5,D.Frame^);
    Exit;
  B2715:
    D.ReturnFrame();
    Exit;
  B2716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2720;
    D.Invoke(D.Target(1),21);
    Exit;
  B2720:
    PC := 2721;
    D.Enter(3,D.Frame^);
    Exit;
  B2721:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    PC := 2724;
    D.Enter(5,D.Frame^);
    Exit;
  B2724:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2734;
    D.Invoke(D.Target(4),9);
    Exit;
  B2734:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    PC := 2740;
    D.Enter(5,D.Frame^);
    Exit;
  B2740:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2750;
    D.Invoke(D.Target(4),9);
    Exit;
  B2750:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    PC := 2756;
    D.Enter(5,D.Frame^);
    Exit;
  B2756:
    D.ReturnFrame();
    Exit;
  B2757:
    v1 := D.Argument();
    begin D.Step(2758); goto B2758 end;
  B2758:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2767;
    D.Enter(12,D.Frame^);
    Exit;
  B2767:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2768, B2788, B2793, B2796, B2805, B2814, B2820, B2827, B2829, B2835, B2837, B2849, B2854, B2862, B2865, B2870, B2874, B2881, B2889, B2892, B2893, B2903;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2768: goto B2768;
      2788: goto B2788;
      2793: goto B2793;
      2796: goto B2796;
      2805: goto B2805;
      2814: goto B2814;
      2820: goto B2820;
      2827: goto B2827;
      2829: goto B2829;
      2835: goto B2835;
      2837: goto B2837;
      2849: goto B2849;
      2854: goto B2854;
      2862: goto B2862;
      2865: goto B2865;
      2870: goto B2870;
      2874: goto B2874;
      2881: goto B2881;
      2889: goto B2889;
      2892: goto B2892;
      2893: goto B2893;
      2903: goto B2903;
    else D.Trap('invalid continuation') end;
  B2768:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+64;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v8);
    PC := 2788;
    D.Enter(6,D.Frame^);
    Exit;
  B2788:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=0));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2893); goto B2893 end else begin D.Step(2793); goto B2793 end;
  B2793:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2796:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2805;
    D.IndirectCall();
    Exit;
  B2805:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2814;
    D.IndirectCall();
    Exit;
  B2814:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2820;
    D.Enter(7,D.Frame^);
    Exit;
  B2820:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 2827;
    D.Invoke(D.Target(1),16);
    Exit;
  B2827:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2849); goto B2849 end else begin D.Step(2829); goto B2829 end;
  B2829:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 2835;
    D.Invoke(D.Target(1),16);
    Exit;
  B2835:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2849); goto B2849 end else begin D.Step(2837); goto B2837 end;
  B2837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdDiv);
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B2849:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2870); goto B2870 end else begin D.Step(2854); goto B2854 end;
  B2854:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(35);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2862;
    D.Invoke(D.Target(4),9);
    Exit;
  B2862:
    PC := 2865;
    D.Invoke(D.Target(4),19);
    Exit;
  B2865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B2870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2874;
    D.Invoke(D.Target(1),21);
    Exit;
  B2874:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2881;
    D.Invoke(D.Target(4),9);
    Exit;
  B2881:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(35);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2889;
    D.Invoke(D.Target(4),9);
    Exit;
  B2889:
    PC := 2892;
    D.Invoke(D.Target(4),19);
    Exit;
  B2892:
    D.ReturnFrame();
    Exit;
  B2893:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2903;
    D.Enter(12,D.Frame^);
    Exit;
  B2903:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2904, B2924, B2929, B2932, B2941, B2950, B2956, B2963, B2965, B2971, B2973, B2985, B2990, B2998, B3001, B3006, B3010, B3017, B3025, B3028, B3029, B3039;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2904: goto B2904;
      2924: goto B2924;
      2929: goto B2929;
      2932: goto B2932;
      2941: goto B2941;
      2950: goto B2950;
      2956: goto B2956;
      2963: goto B2963;
      2965: goto B2965;
      2971: goto B2971;
      2973: goto B2973;
      2985: goto B2985;
      2990: goto B2990;
      2998: goto B2998;
      3001: goto B3001;
      3006: goto B3006;
      3010: goto B3010;
      3017: goto B3017;
      3025: goto B3025;
      3028: goto B3028;
      3029: goto B3029;
      3039: goto B3039;
    else D.Trap('invalid continuation') end;
  B2904:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+65;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v8);
    PC := 2924;
    D.Enter(6,D.Frame^);
    Exit;
  B2924:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=0));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3029); goto B3029 end else begin D.Step(2929); goto B2929 end;
  B2929:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2932:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2941;
    D.IndirectCall();
    Exit;
  B2941:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2950;
    D.IndirectCall();
    Exit;
  B2950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2956;
    D.Enter(7,D.Frame^);
    Exit;
  B2956:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 2963;
    D.Invoke(D.Target(1),16);
    Exit;
  B2963:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2985); goto B2985 end else begin D.Step(2965); goto B2965 end;
  B2965:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 2971;
    D.Invoke(D.Target(1),16);
    Exit;
  B2971:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2985); goto B2985 end else begin D.Step(2973); goto B2973 end;
  B2973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B2985:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3006); goto B3006 end else begin D.Step(2990); goto B2990 end;
  B2990:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(37);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2998;
    D.Invoke(D.Target(4),9);
    Exit;
  B2998:
    PC := 3001;
    D.Invoke(D.Target(4),19);
    Exit;
  B3001:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B3006:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3010;
    D.Invoke(D.Target(1),21);
    Exit;
  B3010:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3017;
    D.Invoke(D.Target(4),9);
    Exit;
  B3017:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(37);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3025;
    D.Invoke(D.Target(4),9);
    Exit;
  B3025:
    PC := 3028;
    D.Invoke(D.Target(4),19);
    Exit;
  B3028:
    D.ReturnFrame();
    Exit;
  B3029:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3039;
    D.Enter(12,D.Frame^);
    Exit;
  B3039:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B3040, B3060, B3069, B3077, B3084, B3090, B3092, B3103, B3112, B3118, B3124, B3127, B3134, B3139, B3147, B3149, B3153, B3161, B3165, B3172, B3174, B3177, B3196, B3209, B3218, B3226, B3232, B3241, B3244, B3255, B3281, B3307, B3312, B3321, B3322, B3326, B3334, B3347;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3040: goto B3040;
      3060: goto B3060;
      3069: goto B3069;
      3077: goto B3077;
      3084: goto B3084;
      3090: goto B3090;
      3092: goto B3092;
      3103: goto B3103;
      3112: goto B3112;
      3118: goto B3118;
      3124: goto B3124;
      3127: goto B3127;
      3134: goto B3134;
      3139: goto B3139;
      3147: goto B3147;
      3149: goto B3149;
      3153: goto B3153;
      3161: goto B3161;
      3165: goto B3165;
      3172: goto B3172;
      3174: goto B3174;
      3177: goto B3177;
      3196: goto B3196;
      3209: goto B3209;
      3218: goto B3218;
      3226: goto B3226;
      3232: goto B3232;
      3241: goto B3241;
      3244: goto B3244;
      3255: goto B3255;
      3281: goto B3281;
      3307: goto B3307;
      3312: goto B3312;
      3321: goto B3321;
      3322: goto B3322;
      3326: goto B3326;
      3334: goto B3334;
      3347: goto B3347;
    else D.Trap('invalid continuation') end;
  B3040:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.ExternalWord(D.Target(1),26);
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3060;
    D.IndirectCall();
    Exit;
  B3060:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3069;
    D.Invoke(D.Target(1),34);
    Exit;
  B3069:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 3077;
    D.Invoke(D.Target(1),14);
    Exit;
  B3077:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 7);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3090); goto B3090 end end else begin D.Step(3084); goto B3084 end;
  B3084:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(3090); goto B3090 end;
  B3090:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3103); goto B3103 end else begin D.Step(3092); goto B3092 end;
  B3092:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3103;
    D.Enter(12,D.Frame^);
    Exit;
  B3103:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3112;
    D.IndirectCall();
    Exit;
  B3112:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3118;
    D.Invoke(D.Target(1),16);
    Exit;
  B3118:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3165); goto B3165 end else begin D.Step(3124); goto B3124 end;
  B3124:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(3134); goto B3134 end else begin D.Step(3127); goto B3127 end;
  B3127:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(3165); goto B3165 end;
  B3134:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3149); goto B3149 end else begin D.Step(3139); goto B3139 end;
  B3139:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(30);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3147;
    D.Invoke(D.Target(4),9);
    Exit;
  B3147:
    begin D.Step(3165); goto B3165 end;
  B3149:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3153;
    D.Invoke(D.Target(1),21);
    Exit;
  B3153:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(30);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3161;
    D.Invoke(D.Target(4),9);
    Exit;
  B3161:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(3165); goto B3165 end;
  B3165:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3172;
    D.Invoke(D.Target(1),16);
    Exit;
  B3172:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3307); goto B3307 end else begin D.Step(3174); goto B3174 end;
  B3174:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(3307); goto B3307 end else begin D.Step(3177); goto B3177 end;
  B3177:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v2,v5,kdMod);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    D.Words[D.Check(D.Frame^+9)] := 1;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := Ord(v8 >= 1);
    if v9=0 then begin D.Step(3241); goto B3241 end else begin D.Step(3196); goto B3196 end;
  B3196:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(RolDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v5 = 4);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(3232); goto B3232 end else begin D.Step(3209); goto B3209 end;
  B3209:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v5) shr (v3 and 31)));
    if v6=0 then begin D.Step(3226); goto B3226 end else begin D.Step(3218); goto B3218 end;
  B3218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 or (1);
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(3232); goto B3232 end;
  B3226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and not (1);
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(3232); goto B3232 end;
  B3232:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3196); goto B3196 end else begin D.Step(3241); goto B3241 end;
  B3241:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(3281); goto B3281 end else begin D.Step(3244); goto B3244 end;
  B3244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v6) shr (v4 and 31)));
    if v7=0 then begin D.Step(3281); goto B3281 end else begin D.Step(3255); goto B3255 end;
  B3255:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := LongInt(Int64(31) - (v6));
    v8 := Ord(v7 >= 0);
    v9 := LongInt(RorDWord(Cardinal(v8),1 and 31));
    v10 := SarLongInt(v9,v7 and 31);
    v11 := v2 or (v10);
    D.Words[D.Check(Int64(v1)+4)] := v11;
    D.ReturnFrame();
    Exit;
  B3281:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := LongInt(Int64(31) - (v6));
    v8 := Ord(v7 >= 0);
    v9 := LongInt(RorDWord(Cardinal(v8),1 and 31));
    v10 := SarLongInt(v9,v7 and 31);
    v11 := v2 and not (v10);
    D.Words[D.Check(Int64(v1)+4)] := v11;
    D.ReturnFrame();
    Exit;
  B3307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3322); goto B3322 end else begin D.Step(3312); goto B3312 end;
  B3312:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(32);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3321;
    D.Invoke(D.Target(4),9);
    Exit;
  B3321:
    D.ReturnFrame();
    Exit;
  B3322:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 3326;
    D.Invoke(D.Target(1),21);
    Exit;
  B3326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3334;
    D.Invoke(D.Target(4),9);
    Exit;
  B3334:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(32);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 3347;
    D.Invoke(D.Target(4),9);
    Exit;
  B3347:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B3348, B3371, B3377, B3380, B3389, B3398, B3404, B3411, B3413, B3419, B3421, B3434, B3439, B3447, B3452, B3456, B3463, B3471, B3472, B3481, B3490, B3496, B3502, B3508, B3510, B3516, B3518, B3530, B3536, B3540, B3542, B3549, B3554, B3557, B3564, B3571, B3572, B3581, B3590, B3597, B3603, B3609, B3611, B3620, B3627, B3629, B3636, B3638, B3650, B3655, B3664, B3669, B3673, B3681, B3690, B3691, B3692, B3701;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3348: goto B3348;
      3371: goto B3371;
      3377: goto B3377;
      3380: goto B3380;
      3389: goto B3389;
      3398: goto B3398;
      3404: goto B3404;
      3411: goto B3411;
      3413: goto B3413;
      3419: goto B3419;
      3421: goto B3421;
      3434: goto B3434;
      3439: goto B3439;
      3447: goto B3447;
      3452: goto B3452;
      3456: goto B3456;
      3463: goto B3463;
      3471: goto B3471;
      3472: goto B3472;
      3481: goto B3481;
      3490: goto B3490;
      3496: goto B3496;
      3502: goto B3502;
      3508: goto B3508;
      3510: goto B3510;
      3516: goto B3516;
      3518: goto B3518;
      3530: goto B3530;
      3536: goto B3536;
      3540: goto B3540;
      3542: goto B3542;
      3549: goto B3549;
      3554: goto B3554;
      3557: goto B3557;
      3564: goto B3564;
      3571: goto B3571;
      3572: goto B3572;
      3581: goto B3581;
      3590: goto B3590;
      3597: goto B3597;
      3603: goto B3603;
      3609: goto B3609;
      3611: goto B3611;
      3620: goto B3620;
      3627: goto B3627;
      3629: goto B3629;
      3636: goto B3636;
      3638: goto B3638;
      3650: goto B3650;
      3655: goto B3655;
      3664: goto B3664;
      3669: goto B3669;
      3673: goto B3673;
      3681: goto B3681;
      3690: goto B3690;
      3691: goto B3691;
      3692: goto B3692;
      3701: goto B3701;
    else D.Trap('invalid continuation') end;
  B3348:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+66;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.ResultWord(v9);
    PC := 3371;
    D.Enter(6,D.Frame^);
    Exit;
  B3371:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3691); goto B3691 end else begin D.Step(3377); goto B3377 end;
  B3377:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3380:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3389;
    D.IndirectCall();
    Exit;
  B3389:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3398;
    D.IndirectCall();
    Exit;
  B3398:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 3404;
    D.Enter(7,D.Frame^);
    Exit;
  B3404:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 3411;
    D.Invoke(D.Target(1),16);
    Exit;
  B3411:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3434); goto B3434 end else begin D.Step(3413); goto B3413 end;
  B3413:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 3419;
    D.Invoke(D.Target(1),16);
    Exit;
  B3419:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3434); goto B3434 end else begin D.Step(3421); goto B3421 end;
  B3421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdQuot);
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B3434:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3452); goto B3452 end else begin D.Step(3439); goto B3439 end;
  B3439:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(39);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3447;
    D.Invoke(D.Target(4),9);
    Exit;
  B3447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B3452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3456;
    D.Invoke(D.Target(1),21);
    Exit;
  B3456:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3463;
    D.Invoke(D.Target(4),9);
    Exit;
  B3463:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(39);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3471;
    D.Invoke(D.Target(4),9);
    Exit;
  B3471:
    D.ReturnFrame();
    Exit;
  B3472:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3481;
    D.IndirectCall();
    Exit;
  B3481:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3490;
    D.IndirectCall();
    Exit;
  B3490:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 3496;
    D.Enter(7,D.Frame^);
    Exit;
  B3496:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3502); goto B3502 end;
  B3502:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3508;
    D.Invoke(D.Target(1),16);
    Exit;
  B3508:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3510); goto B3510 end;
  B3510:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3516;
    D.Invoke(D.Target(1),16);
    Exit;
  B3516:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3518); goto B3518 end;
  B3518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    if RealValue(v7)=0 then D.Trap('real division by zero');
    v8 := RealBits(RealValue(v5) / RealValue(v7));
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B3530:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3540); goto B3540 end end else begin D.Step(3536); goto B3536 end;
  B3536:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(3540); goto B3540 end;
  B3540:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3554); goto B3554 end else begin D.Step(3542); goto B3542 end;
  B3542:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3549;
    D.Invoke(D.Target(4),9);
    Exit;
  B3549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B3554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3557;
    D.Enter(1,D.Frame^);
    Exit;
  B3557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3564;
    D.Invoke(D.Target(4),9);
    Exit;
  B3564:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3571;
    D.Invoke(D.Target(4),9);
    Exit;
  B3571:
    D.ReturnFrame();
    Exit;
  B3572:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3581;
    D.IndirectCall();
    Exit;
  B3581:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3590;
    D.IndirectCall();
    Exit;
  B3590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3597;
    D.Invoke(D.Target(1),31);
    Exit;
  B3597:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3609); goto B3609 end end else begin D.Step(3603); goto B3603 end;
  B3603:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(3609); goto B3609 end;
  B3609:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3620); goto B3620 end else begin D.Step(3611); goto B3611 end;
  B3611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3620;
    D.Enter(12,D.Frame^);
    Exit;
  B3620:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 3627;
    D.Invoke(D.Target(1),16);
    Exit;
  B3627:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3650); goto B3650 end else begin D.Step(3629); goto B3629 end;
  B3629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 3636;
    D.Invoke(D.Target(1),16);
    Exit;
  B3636:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3650); goto B3650 end else begin D.Step(3638); goto B3638 end;
  B3638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := v5 xor (v7);
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B3650:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3669); goto B3669 end else begin D.Step(3655); goto B3655 end;
  B3655:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3664;
    D.Invoke(D.Target(4),9);
    Exit;
  B3664:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B3669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3673;
    D.Invoke(D.Target(1),21);
    Exit;
  B3673:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3681;
    D.Invoke(D.Target(4),9);
    Exit;
  B3681:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3690;
    D.Invoke(D.Target(4),9);
    Exit;
  B3690:
    D.ReturnFrame();
    Exit;
  B3691:
    v1 := D.Argument();
    begin D.Step(3692); goto B3692 end;
  B3692:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3701;
    D.Enter(12,D.Frame^);
    Exit;
  B3701:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B3702, B3722, B3727, B3730, B3739, B3748, B3754, B3761, B3763, B3769, B3771, B3784, B3789, B3797, B3800, B3805, B3809, B3816, B3824, B3827, B3828, B3838;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3702: goto B3702;
      3722: goto B3722;
      3727: goto B3727;
      3730: goto B3730;
      3739: goto B3739;
      3748: goto B3748;
      3754: goto B3754;
      3761: goto B3761;
      3763: goto B3763;
      3769: goto B3769;
      3771: goto B3771;
      3784: goto B3784;
      3789: goto B3789;
      3797: goto B3797;
      3800: goto B3800;
      3805: goto B3805;
      3809: goto B3809;
      3816: goto B3816;
      3824: goto B3824;
      3827: goto B3827;
      3828: goto B3828;
      3838: goto B3838;
    else D.Trap('invalid continuation') end;
  B3702:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+71;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v8);
    PC := 3722;
    D.Enter(6,D.Frame^);
    Exit;
  B3722:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=0));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3828); goto B3828 end else begin D.Step(3727); goto B3727 end;
  B3727:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3730:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3739;
    D.IndirectCall();
    Exit;
  B3739:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3748;
    D.IndirectCall();
    Exit;
  B3748:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 3754;
    D.Enter(7,D.Frame^);
    Exit;
  B3754:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 3761;
    D.Invoke(D.Target(1),16);
    Exit;
  B3761:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3784); goto B3784 end else begin D.Step(3763); goto B3763 end;
  B3763:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 3769;
    D.Invoke(D.Target(1),16);
    Exit;
  B3769:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3784); goto B3784 end else begin D.Step(3771); goto B3771 end;
  B3771:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdRem);
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.ReturnFrame();
    Exit;
  B3784:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3805); goto B3805 end else begin D.Step(3789); goto B3789 end;
  B3789:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(40);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3797;
    D.Invoke(D.Target(4),9);
    Exit;
  B3797:
    PC := 3800;
    D.Invoke(D.Target(4),19);
    Exit;
  B3800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B3805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3809;
    D.Invoke(D.Target(1),21);
    Exit;
  B3809:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3816;
    D.Invoke(D.Target(4),9);
    Exit;
  B3816:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(40);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3824;
    D.Invoke(D.Target(4),9);
    Exit;
  B3824:
    PC := 3827;
    D.Invoke(D.Target(4),19);
    Exit;
  B3827:
    D.ReturnFrame();
    Exit;
  B3828:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3838;
    D.Enter(12,D.Frame^);
    Exit;
  B3838:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3839, B3856, B3861, B3864, B3873, B3879, B3886, B3888, B3898, B3903, B3911, B3914, B3919, B3923, B3931, B3934, B3935, B3944, B3950, B3956, B3962, B3964, B3974, B3980, B3984, B3986, B3993, B3998, B4001, B4008, B4009, B4010, B4019;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3839: goto B3839;
      3856: goto B3856;
      3861: goto B3861;
      3864: goto B3864;
      3873: goto B3873;
      3879: goto B3879;
      3886: goto B3886;
      3888: goto B3888;
      3898: goto B3898;
      3903: goto B3903;
      3911: goto B3911;
      3914: goto B3914;
      3919: goto B3919;
      3923: goto B3923;
      3931: goto B3931;
      3934: goto B3934;
      3935: goto B3935;
      3944: goto B3944;
      3950: goto B3950;
      3956: goto B3956;
      3962: goto B3962;
      3964: goto B3964;
      3974: goto B3974;
      3980: goto B3980;
      3984: goto B3984;
      3986: goto B3986;
      3993: goto B3993;
      3998: goto B3998;
      4001: goto B4001;
      4008: goto B4008;
      4009: goto B4009;
      4010: goto B4010;
      4019: goto B4019;
    else D.Trap('invalid continuation') end;
  B3839:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+72;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v7);
    PC := 3856;
    D.Enter(6,D.Frame^);
    Exit;
  B3856:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4009); goto B4009 end else begin D.Step(3861); goto B3861 end;
  B3861:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3864:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3873;
    D.IndirectCall();
    Exit;
  B3873:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 3879;
    D.Enter(7,D.Frame^);
    Exit;
  B3879:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 3886;
    D.Invoke(D.Target(1),16);
    Exit;
  B3886:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3898); goto B3898 end else begin D.Step(3888); goto B3888 end;
  B3888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Abs(v5);
    D.Words[D.Check(Int64(v3)+4)] := v6;
    D.ReturnFrame();
    Exit;
  B3898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3919); goto B3919 end else begin D.Step(3903); goto B3903 end;
  B3903:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3911;
    D.Invoke(D.Target(4),9);
    Exit;
  B3911:
    PC := 3914;
    D.Invoke(D.Target(4),19);
    Exit;
  B3914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B3919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3923;
    D.Invoke(D.Target(1),21);
    Exit;
  B3923:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3931;
    D.Invoke(D.Target(4),9);
    Exit;
  B3931:
    PC := 3934;
    D.Invoke(D.Target(4),19);
    Exit;
  B3934:
    D.ReturnFrame();
    Exit;
  B3935:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3944;
    D.IndirectCall();
    Exit;
  B3944:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 3950;
    D.Enter(7,D.Frame^);
    Exit;
  B3950:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(3974); goto B3974 end else begin D.Step(3956); goto B3956 end;
  B3956:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3962;
    D.Invoke(D.Target(1),16);
    Exit;
  B3962:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3974); goto B3974 end else begin D.Step(3964); goto B3964 end;
  B3964:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := RealBits(Abs(RealValue(v5)));
    D.Words[D.Check(Int64(v3)+4)] := v6;
    D.ReturnFrame();
    Exit;
  B3974:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3984); goto B3984 end end else begin D.Step(3980); goto B3980 end;
  B3980:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(3984); goto B3984 end;
  B3984:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3998); goto B3998 end else begin D.Step(3986); goto B3986 end;
  B3986:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3993;
    D.Invoke(D.Target(4),9);
    Exit;
  B3993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B3998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4001;
    D.Enter(1,D.Frame^);
    Exit;
  B4001:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4008;
    D.Invoke(D.Target(4),9);
    Exit;
  B4008:
    D.ReturnFrame();
    Exit;
  B4009:
    v1 := D.Argument();
    begin D.Step(4010); goto B4010 end;
  B4010:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4019;
    D.Enter(12,D.Frame^);
    Exit;
  B4019:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B4020, B4037, B4042, B4045, B4054, B4060, B4065, B4071, B4077, B4079, B4090, B4093, B4100, B4101, B4114;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4020: goto B4020;
      4037: goto B4037;
      4042: goto B4042;
      4045: goto B4045;
      4054: goto B4054;
      4060: goto B4060;
      4065: goto B4065;
      4071: goto B4071;
      4077: goto B4077;
      4079: goto B4079;
      4090: goto B4090;
      4093: goto B4093;
      4100: goto B4100;
      4101: goto B4101;
      4114: goto B4114;
    else D.Trap('invalid continuation') end;
  B4020:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+82;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v7);
    PC := 4037;
    D.Enter(6,D.Frame^);
    Exit;
  B4037:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=0));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4101); goto B4101 end else begin D.Step(4042); goto B4042 end;
  B4042:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4045:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4054;
    D.IndirectCall();
    Exit;
  B4054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4060;
    D.Enter(7,D.Frame^);
    Exit;
  B4060:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4065;
    D.Enter(7,D.Frame^);
    Exit;
  B4065:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(4090); goto B4090 end else begin D.Step(4071); goto B4071 end;
  B4071:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 4077;
    D.Invoke(D.Target(1),16);
    Exit;
  B4077:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4090); goto B4090 end else begin D.Step(4079); goto B4079 end;
  B4079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := RealBits(v5);
    D.Words[D.Check(Int64(v3)+4)] := v6;
    D.ReturnFrame();
    Exit;
  B4090:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4093;
    D.Enter(1,D.Frame^);
    Exit;
  B4093:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4100;
    D.Invoke(D.Target(4),24);
    Exit;
  B4100:
    D.ReturnFrame();
    Exit;
  B4101:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Pool()+76;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 4114;
    D.Enter(12,D.Frame^);
    Exit;
  B4114:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B4115, B4132, B4139, B4142, B4151, B4155, B4162, B4168, B4174, B4176, B4187, B4191, B4198, B4199, B4212;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4115: goto B4115;
      4132: goto B4132;
      4139: goto B4139;
      4142: goto B4142;
      4151: goto B4151;
      4155: goto B4155;
      4162: goto B4162;
      4168: goto B4168;
      4174: goto B4174;
      4176: goto B4176;
      4187: goto B4187;
      4191: goto B4191;
      4198: goto B4198;
      4199: goto B4199;
      4212: goto B4212;
    else D.Trap('invalid continuation') end;
  B4115:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+88;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v7);
    PC := 4132;
    D.Enter(6,D.Frame^);
    Exit;
  B4132:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (3));
    v3 := Ord((v2>=0) and (v2<=0));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4199); goto B4199 end else begin D.Step(4139); goto B4139 end;
  B4139:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4142:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4151;
    D.IndirectCall();
    Exit;
  B4151:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4155;
    D.Enter(7,D.Frame^);
    Exit;
  B4155:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 4162;
    D.Enter(7,D.Frame^);
    Exit;
  B4162:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(4187); goto B4187 end else begin D.Step(4168); goto B4168 end;
  B4168:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 4174;
    D.Invoke(D.Target(1),16);
    Exit;
  B4174:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4187); goto B4187 end else begin D.Step(4176); goto B4176 end;
  B4176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Trunc(RealValue(v5));
    D.Words[D.Check(Int64(v3)+4)] := v6;
    D.ReturnFrame();
    Exit;
  B4187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4191;
    D.Invoke(D.Target(1),21);
    Exit;
  B4191:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4198;
    D.Invoke(D.Target(4),23);
    Exit;
  B4198:
    D.ReturnFrame();
    Exit;
  B4199:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Pool()+83;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 4212;
    D.Enter(12,D.Frame^);
    Exit;
  B4212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B4213, B4224, B4227, B4228, B4231;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4213: goto B4213;
      4224: goto B4224;
      4227: goto B4227;
      4228: goto B4228;
      4231: goto B4231;
    else D.Trap('invalid continuation') end;
  B4213:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(4228); goto B4228 end else begin D.Step(4224); goto B4224 end;
  B4224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4227;
    D.Enter(14,D.Frame^);
    Exit;
  B4227:
    D.ReturnFrame();
    Exit;
  B4228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4231;
    D.Enter(9,D.Frame^);
    Exit;
  B4231:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B4232, B4266, B4282, B4290, B4296, B4301, B4305, B4323, B4325, B4339, B4355, B4359, B4363, B4365, B4375, B4390, B4394, B4398, B4400, B4410, B4417, B4420, B4431, B4441, B4445;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4232: goto B4232;
      4266: goto B4266;
      4282: goto B4282;
      4290: goto B4290;
      4296: goto B4296;
      4301: goto B4301;
      4305: goto B4305;
      4323: goto B4323;
      4325: goto B4325;
      4339: goto B4339;
      4355: goto B4355;
      4359: goto B4359;
      4363: goto B4363;
      4365: goto B4365;
      4375: goto B4375;
      4390: goto B4390;
      4394: goto B4394;
      4398: goto B4398;
      4400: goto B4400;
      4410: goto B4410;
      4417: goto B4417;
      4420: goto B4420;
      4431: goto B4431;
      4441: goto B4441;
      4445: goto B4445;
    else D.Trap('invalid continuation') end;
  B4232:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(1),30);
    D.ForwardWords(v4,v5,4);
    D.Words[D.Check(D.Frame^+9)] := 255;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := Ord(v7 <= v10);
    if v11=0 then begin D.Step(4282); goto B4282 end else begin D.Step(4266); goto B4266 end;
  B4266:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := v2 and (7);
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v1 xor (v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(4266); goto B4266 end else begin D.Step(4282); goto B4282 end;
  B4282:
    v1 := D.ExternalWord(D.Target(1),30);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (7);
    if v3=0 then begin D.Step(4296); goto B4296 end else begin D.Step(4290); goto B4290 end;
  B4290:
    v1 := D.ExternalWord(D.Target(1),30);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4282); goto B4282 end;
  B4296:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (7);
    if v2=0 then begin D.Step(4323); goto B4323 end else begin D.Step(4301); goto B4301 end;
  B4301:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4305;
    D.Invoke(D.Target(4),13);
    Exit;
  B4305:
    v1 := D.ExternalWord(D.Target(1),30);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.ExternalWord(D.Target(1),30);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (8));
    D.Words[D.Check(Int64(v4)+2)] := v6;
    begin D.Step(4325); goto B4325 end;
  B4323:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(4325); goto B4325 end;
  B4325:
    v1 := D.Words[D.Global(5)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    D.ResultWord(14);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4339;
    D.Invoke(D.Target(4),9);
    Exit;
  B4339:
    v1 := D.ExternalWord(D.Target(1),30);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(1),30);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4355;
    D.Invoke(D.Target(1),36);
    Exit;
  B4355:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4363); goto B4363 end end else begin D.Step(4359); goto B4359 end;
  B4359:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    D.ResultWord(v3);
    begin D.Step(4363); goto B4363 end;
  B4363:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4375); goto B4375 end else begin D.Step(4365); goto B4365 end;
  B4365:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4375;
    D.Invoke(D.Target(4),9);
    Exit;
  B4375:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(1),30);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4390;
    D.Invoke(D.Target(1),36);
    Exit;
  B4390:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4398); goto B4398 end end else begin D.Step(4394); goto B4394 end;
  B4394:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2);
    D.ResultWord(v3);
    begin D.Step(4398); goto B4398 end;
  B4398:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4410); goto B4410 end else begin D.Step(4400); goto B4400 end;
  B4400:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4410;
    D.Invoke(D.Target(4),9);
    Exit;
  B4410:
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4417;
    D.Invoke(D.Target(4),31);
    Exit;
  B4417:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(4445); goto B4445 end else begin D.Step(4420); goto B4420 end;
  B4420:
    v1 := D.ExternalWord(D.Target(1),30);
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(1),30);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(4441); goto B4441 end else begin D.Step(4431); goto B4431 end;
  B4431:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+89;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4441;
    D.Enter(12,D.Frame^);
    Exit;
  B4441:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4445;
    D.Invoke(D.Target(4),12);
    Exit;
  B4445:
    v1 := D.ExternalWord(D.Target(1),30);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B4452, B4481, B4490, B4497, B4503, B4509, B4511, B4520, B4529, B4532, B4540, B4541, B4546, B4553, B4556, B4564, B4572, B4581, B4591, B4592, B4602, B4603, B4610, B4613, B4621, B4622, B4630, B4631, B4635, B4639, B4647, B4651, B4659, B4670, B4674, B4678, B4682, B4690, B4694, B4702, B4713, B4717, B4718, B4728;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4452: goto B4452;
      4481: goto B4481;
      4490: goto B4490;
      4497: goto B4497;
      4503: goto B4503;
      4509: goto B4509;
      4511: goto B4511;
      4520: goto B4520;
      4529: goto B4529;
      4532: goto B4532;
      4540: goto B4540;
      4541: goto B4541;
      4546: goto B4546;
      4553: goto B4553;
      4556: goto B4556;
      4564: goto B4564;
      4572: goto B4572;
      4581: goto B4581;
      4591: goto B4591;
      4592: goto B4592;
      4602: goto B4602;
      4603: goto B4603;
      4610: goto B4610;
      4613: goto B4613;
      4621: goto B4621;
      4622: goto B4622;
      4630: goto B4630;
      4631: goto B4631;
      4635: goto B4635;
      4639: goto B4639;
      4647: goto B4647;
      4651: goto B4651;
      4659: goto B4659;
      4670: goto B4670;
      4674: goto B4674;
      4678: goto B4678;
      4682: goto B4682;
      4690: goto B4690;
      4694: goto B4694;
      4702: goto B4702;
      4713: goto B4713;
      4717: goto B4717;
      4718: goto B4718;
      4728: goto B4728;
    else D.Trap('invalid continuation') end;
  B4452:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Pool()+108;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Pool()+120;
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.ExternalWord(D.Target(1),26);
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4481;
    D.IndirectCall();
    Exit;
  B4481:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4490;
    D.IndirectCall();
    Exit;
  B4490:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4497;
    D.Invoke(D.Target(1),31);
    Exit;
  B4497:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4509); goto B4509 end end else begin D.Step(4503); goto B4503 end;
  B4503:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(4509); goto B4509 end;
  B4509:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4520); goto B4520 end else begin D.Step(4511); goto B4511 end;
  B4511:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4520;
    D.Enter(12,D.Frame^);
    Exit;
  B4520:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 4529;
    D.Invoke(D.Target(1),16);
    Exit;
  B4529:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if v2=0 then begin D.ResultWord(0); begin D.Step(4541); goto B4541 end end else begin D.Step(4532); goto B4532 end;
  B4532:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 4540;
    D.Invoke(D.Target(1),16);
    Exit;
  B4540:
    v1 := D.Argument();
    D.RestoreValues(v1);
    begin D.Step(4541); goto B4541 end;
  B4541:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(4603); goto B4603 end else begin D.Step(4546); goto B4546 end;
  B4546:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4591); goto B4591 end else begin D.Step(4553); goto B4553 end;
  B4553:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 <> v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B4564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 = v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B4572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := v3 and not (v5);
    v7 := Ord(v6=0);
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B4581:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := v5 and not (v3);
    v7 := Ord(v6=0);
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B4591:
    v1 := D.Argument();
    begin D.Step(4592); goto B4592 end;
  B4592:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+94;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4602;
    D.Enter(12,D.Frame^);
    Exit;
  B4602:
    D.ReturnFrame();
    Exit;
  B4603:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4717); goto B4717 end else begin D.Step(4610); goto B4610 end;
  B4610:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4613:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4621;
    D.Invoke(D.Target(4),9);
    Exit;
  B4621:
    D.ReturnFrame();
    Exit;
  B4622:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4630;
    D.Invoke(D.Target(4),9);
    Exit;
  B4630:
    D.ReturnFrame();
    Exit;
  B4631:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(4651); goto B4651 end else begin D.Step(4635); goto B4635 end;
  B4635:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4639;
    D.Invoke(D.Target(1),21);
    Exit;
  B4639:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4647;
    D.Invoke(D.Target(4),9);
    Exit;
  B4647:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(4651); goto B4651 end;
  B4651:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4659;
    D.Invoke(D.Target(4),9);
    Exit;
  B4659:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4670;
    D.Invoke(D.Target(4),9);
    Exit;
  B4670:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4674:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(4694); goto B4694 end else begin D.Step(4678); goto B4678 end;
  B4678:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4682;
    D.Invoke(D.Target(1),21);
    Exit;
  B4682:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4690;
    D.Invoke(D.Target(4),9);
    Exit;
  B4690:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(4694); goto B4694 end;
  B4694:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4702;
    D.Invoke(D.Target(4),9);
    Exit;
  B4702:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4713;
    D.Invoke(D.Target(4),9);
    Exit;
  B4713:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4717:
    v1 := D.Argument();
    begin D.Step(4718); goto B4718 end;
  B4718:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+101;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4728;
    D.Enter(12,D.Frame^);
    Exit;
  B4728:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B4729, B4755, B4764, B4770, B4779, B4782, B4789, B4790, B4795, B4802, B4805, B4813, B4821, B4829, B4837, B4845, B4853, B4854, B4857, B4858, B4865, B4872, B4875, B4876, B4880, B4884, B4888, B4892, B4893, B4896;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4729: goto B4729;
      4755: goto B4755;
      4764: goto B4764;
      4770: goto B4770;
      4779: goto B4779;
      4782: goto B4782;
      4789: goto B4789;
      4790: goto B4790;
      4795: goto B4795;
      4802: goto B4802;
      4805: goto B4805;
      4813: goto B4813;
      4821: goto B4821;
      4829: goto B4829;
      4837: goto B4837;
      4845: goto B4845;
      4853: goto B4853;
      4854: goto B4854;
      4857: goto B4857;
      4858: goto B4858;
      4865: goto B4865;
      4872: goto B4872;
      4875: goto B4875;
      4876: goto B4876;
      4880: goto B4880;
      4884: goto B4884;
      4888: goto B4888;
      4892: goto B4892;
      4893: goto B4893;
      4896: goto B4896;
    else D.Trap('invalid continuation') end;
  B4729:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Pool()+132;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Pool()+144;
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.ExternalWord(D.Target(1),26);
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4755;
    D.IndirectCall();
    Exit;
  B4755:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4764;
    D.IndirectCall();
    Exit;
  B4764:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4770;
    D.Enter(7,D.Frame^);
    Exit;
  B4770:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 4779;
    D.Invoke(D.Target(1),16);
    Exit;
  B4779:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if v2=0 then begin D.ResultWord(0); begin D.Step(4790); goto B4790 end end else begin D.Step(4782); goto B4782 end;
  B4782:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 4789;
    D.Invoke(D.Target(1),16);
    Exit;
  B4789:
    v1 := D.Argument();
    D.RestoreValues(v1);
    begin D.Step(4790); goto B4790 end;
  B4790:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(4858); goto B4858 end else begin D.Step(4795); goto B4795 end;
  B4795:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4853); goto B4853 end else begin D.Step(4802); goto B4802 end;
  B4802:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 <> v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B4813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 = v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B4821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 < v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B4829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 > v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B4837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 <= v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B4845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 >= v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B4853:
    v1 := D.Argument();
    begin D.Step(4854); goto B4854 end;
  B4854:
    D.Trap('TRAP 69');
    Exit;
  B4857:
    D.ReturnFrame();
    Exit;
  B4858:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4865;
    D.Invoke(D.Target(4),9);
    Exit;
  B4865:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4892); goto B4892 end else begin D.Step(4872); goto B4872 end;
  B4872:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4875:
    D.ReturnFrame();
    Exit;
  B4876:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    D.ReturnFrame();
    Exit;
  B4880:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B4884:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B4888:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    D.ReturnFrame();
    Exit;
  B4892:
    v1 := D.Argument();
    begin D.Step(4893); goto B4893 end;
  B4893:
    D.Trap('TRAP 69');
    Exit;
  B4896:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B4897, B4923, B4932, B4938, B4945, B4952, B4955, B4962, B4963, B4968, B4975, B4978, B4987, B4996, B5005, B5014, B5023, B5032, B5033, B5036, B5037, B5044, B5051, B5054, B5055, B5059, B5063, B5067, B5071, B5072, B5075;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4897: goto B4897;
      4923: goto B4923;
      4932: goto B4932;
      4938: goto B4938;
      4945: goto B4945;
      4952: goto B4952;
      4955: goto B4955;
      4962: goto B4962;
      4963: goto B4963;
      4968: goto B4968;
      4975: goto B4975;
      4978: goto B4978;
      4987: goto B4987;
      4996: goto B4996;
      5005: goto B5005;
      5014: goto B5014;
      5023: goto B5023;
      5032: goto B5032;
      5033: goto B5033;
      5036: goto B5036;
      5037: goto B5037;
      5044: goto B5044;
      5051: goto B5051;
      5054: goto B5054;
      5055: goto B5055;
      5059: goto B5059;
      5063: goto B5063;
      5067: goto B5067;
      5071: goto B5071;
      5072: goto B5072;
      5075: goto B5075;
    else D.Trap('invalid continuation') end;
  B4897:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Pool()+156;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Pool()+168;
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.ExternalWord(D.Target(1),26);
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4923;
    D.IndirectCall();
    Exit;
  B4923:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4932;
    D.IndirectCall();
    Exit;
  B4932:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4938;
    D.Enter(7,D.Frame^);
    Exit;
  B4938:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3 = 4);
    D.ResultWord(v2);
    if v4=0 then begin D.ResultWord(0); begin D.Step(4963); goto B4963 end end else begin D.Step(4945); goto B4945 end;
  B4945:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 4952;
    D.Invoke(D.Target(1),16);
    Exit;
  B4952:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if v2=0 then begin D.ResultWord(0); begin D.Step(4963); goto B4963 end end else begin D.Step(4955); goto B4955 end;
  B4955:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 4962;
    D.Invoke(D.Target(1),16);
    Exit;
  B4962:
    v1 := D.Argument();
    D.RestoreValues(v1);
    begin D.Step(4963); goto B4963 end;
  B4963:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(5037); goto B5037 end else begin D.Step(4968); goto B4968 end;
  B4968:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5032); goto B5032 end else begin D.Step(4975); goto B4975 end;
  B4975:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4978:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v3)>RealValue(v5)));
    v7 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v3)<RealValue(v5)));
    v8 := Ord(v6 <> v7);
    D.Words[D.Check(Int64(v1)+0)] := v8;
    D.ReturnFrame();
    Exit;
  B4987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v3)>RealValue(v5)));
    v7 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v3)<RealValue(v5)));
    v8 := Ord(v6 = v7);
    D.Words[D.Check(Int64(v1)+0)] := v8;
    D.ReturnFrame();
    Exit;
  B4996:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v3)>RealValue(v5)));
    v7 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v3)<RealValue(v5)));
    v8 := Ord(v6 < v7);
    D.Words[D.Check(Int64(v1)+0)] := v8;
    D.ReturnFrame();
    Exit;
  B5005:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v3)>RealValue(v5)));
    v7 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v3)<RealValue(v5)));
    v8 := Ord(v6 > v7);
    D.Words[D.Check(Int64(v1)+0)] := v8;
    D.ReturnFrame();
    Exit;
  B5014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v3)>RealValue(v5)));
    v7 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v3)<RealValue(v5)));
    v8 := Ord(v6 <= v7);
    D.Words[D.Check(Int64(v1)+0)] := v8;
    D.ReturnFrame();
    Exit;
  B5023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v3)>RealValue(v5)));
    v7 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v3)<RealValue(v5)));
    v8 := Ord(v6 >= v7);
    D.Words[D.Check(Int64(v1)+0)] := v8;
    D.ReturnFrame();
    Exit;
  B5032:
    v1 := D.Argument();
    begin D.Step(5033); goto B5033 end;
  B5033:
    D.Trap('TRAP 69');
    Exit;
  B5036:
    D.ReturnFrame();
    Exit;
  B5037:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5044;
    D.Invoke(D.Target(4),9);
    Exit;
  B5044:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5071); goto B5071 end else begin D.Step(5051); goto B5051 end;
  B5051:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5054:
    D.ReturnFrame();
    Exit;
  B5055:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    D.ReturnFrame();
    Exit;
  B5059:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B5063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B5067:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    D.ReturnFrame();
    Exit;
  B5071:
    v1 := D.Argument();
    begin D.Step(5072); goto B5072 end;
  B5072:
    D.Trap('TRAP 69');
    Exit;
  B5075:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B5076, B5098, B5107, B5113, B5122, B5125, B5132, B5133, B5138, B5145, B5148, B5156, B5164, B5172, B5180, B5188, B5196, B5197, B5200, B5201, B5208;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5076: goto B5076;
      5098: goto B5098;
      5107: goto B5107;
      5113: goto B5113;
      5122: goto B5122;
      5125: goto B5125;
      5132: goto B5132;
      5133: goto B5133;
      5138: goto B5138;
      5145: goto B5145;
      5148: goto B5148;
      5156: goto B5156;
      5164: goto B5164;
      5172: goto B5172;
      5180: goto B5180;
      5188: goto B5188;
      5196: goto B5196;
      5197: goto B5197;
      5200: goto B5200;
      5201: goto B5201;
      5208: goto B5208;
    else D.Trap('invalid continuation') end;
  B5076:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Pool()+180;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.ExternalWord(D.Target(1),26);
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5098;
    D.IndirectCall();
    Exit;
  B5098:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5107;
    D.IndirectCall();
    Exit;
  B5107:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5113;
    D.Enter(7,D.Frame^);
    Exit;
  B5113:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 5122;
    D.Invoke(D.Target(1),16);
    Exit;
  B5122:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if v2=0 then begin D.ResultWord(0); begin D.Step(5133); goto B5133 end end else begin D.Step(5125); goto B5125 end;
  B5125:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 5132;
    D.Invoke(D.Target(1),16);
    Exit;
  B5132:
    v1 := D.Argument();
    D.RestoreValues(v1);
    begin D.Step(5133); goto B5133 end;
  B5133:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(5201); goto B5201 end else begin D.Step(5138); goto B5138 end;
  B5138:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5196); goto B5196 end else begin D.Step(5145); goto B5145 end;
  B5145:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5148:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 <> v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B5156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 = v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B5164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 < v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B5172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 > v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B5180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 <= v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B5188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 >= v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B5196:
    v1 := D.Argument();
    begin D.Step(5197); goto B5197 end;
  B5197:
    D.Trap('TRAP 69');
    Exit;
  B5200:
    D.ReturnFrame();
    Exit;
  B5201:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5208;
    D.Invoke(D.Target(4),9);
    Exit;
  B5208:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B5209, B5230, B5235, B5238, B5244, B5246, B5252, B5254, B5260, B5262, B5268, B5270, B5276, B5278, B5284, B5286, B5296;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5209: goto B5209;
      5230: goto B5230;
      5235: goto B5235;
      5238: goto B5238;
      5244: goto B5244;
      5246: goto B5246;
      5252: goto B5252;
      5254: goto B5254;
      5260: goto B5260;
      5262: goto B5262;
      5268: goto B5268;
      5270: goto B5270;
      5276: goto B5276;
      5278: goto B5278;
      5284: goto B5284;
      5286: goto B5286;
      5296: goto B5296;
    else D.Trap('invalid continuation') end;
  B5209:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Pool()+192;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.ExternalWord(D.Target(1),30);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v8);
    PC := 5230;
    D.Enter(6,D.Frame^);
    Exit;
  B5230:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=5));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5286); goto B5286 end else begin D.Step(5235); goto B5235 end;
  B5235:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5238:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5244;
    D.Enter(27,D.Frame^);
    Exit;
  B5244:
    begin D.Step(5296); goto B5296 end;
  B5246:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5252;
    D.Enter(28,D.Frame^);
    Exit;
  B5252:
    begin D.Step(5296); goto B5296 end;
  B5254:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5260;
    D.Enter(29,D.Frame^);
    Exit;
  B5260:
    begin D.Step(5296); goto B5296 end;
  B5262:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5268;
    D.Enter(29,D.Frame^);
    Exit;
  B5268:
    begin D.Step(5296); goto B5296 end;
  B5270:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5276;
    D.Enter(26,D.Frame^);
    Exit;
  B5276:
    begin D.Step(5296); goto B5296 end;
  B5278:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5284;
    D.Enter(25,D.Frame^);
    Exit;
  B5284:
    begin D.Step(5296); goto B5296 end;
  B5286:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5296;
    D.Enter(12,D.Frame^);
    Exit;
  B5296:
    v1 := D.ExternalWord(D.Target(1),30);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B5305, B5319, B5322, B5330, B5334, B5340;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5305: goto B5305;
      5319: goto B5319;
      5322: goto B5322;
      5330: goto B5330;
      5334: goto B5334;
      5340: goto B5340;
    else D.Trap('invalid continuation') end;
  B5305:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+4);
    v6 := D.Check(D.Frame^+7);
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5319;
    D.Enter(30,D.Frame^);
    Exit;
  B5319:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(5330); goto B5330 end else begin D.Step(5322); goto B5322 end;
  B5322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    D.ReturnFrame();
    Exit;
  B5330:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5334;
    D.Invoke(D.Target(1),21);
    Exit;
  B5334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 5340;
    D.Invoke(D.Target(4),50);
    Exit;
  B5340:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B5341, B5366, B5370, B5381, B5390, B5399, B5405, B5414, B5421, B5448, B5453, B5459, B5463, B5471, B5472, B5474, B5476, B5495, B5503, B5509, B5515, B5525, B5531;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5341: goto B5341;
      5366: goto B5366;
      5370: goto B5370;
      5381: goto B5381;
      5390: goto B5390;
      5399: goto B5399;
      5405: goto B5405;
      5414: goto B5414;
      5421: goto B5421;
      5448: goto B5448;
      5453: goto B5453;
      5459: goto B5459;
      5463: goto B5463;
      5471: goto B5471;
      5472: goto B5472;
      5474: goto B5474;
      5476: goto B5476;
      5495: goto B5495;
      5503: goto B5503;
      5509: goto B5509;
      5515: goto B5515;
      5525: goto B5525;
      5531: goto B5531;
    else D.Trap('invalid continuation') end;
  B5341:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v8);
    PC := 5366;
    D.Enter(6,D.Frame^);
    Exit;
  B5366:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(5381); goto B5381 end else begin D.Step(5370); goto B5370 end;
  B5370:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5381;
    D.Enter(12,D.Frame^);
    Exit;
  B5381:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5390;
    D.IndirectCall();
    Exit;
  B5390:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5399;
    D.IndirectCall();
    Exit;
  B5399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5405;
    D.Enter(7,D.Frame^);
    Exit;
  B5405:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 5414;
    D.Invoke(D.Target(1),14);
    Exit;
  B5414:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5421;
    D.Invoke(D.Target(1),18);
    Exit;
  B5421:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(1),17);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(1),18);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (4 and 31));
    v9 := LongInt(Int64(v2) + (v8));
    v10 := LongInt(Int64(v9) + (7));
    D.ForwardWords(v1,v10,7);
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v11);
    PC := 5448;
    D.Invoke(D.Target(1),19);
    Exit;
  B5448:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5459); goto B5459 end else begin D.Step(5453); goto B5453 end;
  B5453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(5463); goto B5463 end;
  B5459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5463;
    D.Invoke(D.Target(1),21);
    Exit;
  B5463:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5471;
    D.Invoke(D.Target(4),18);
    Exit;
  B5471:
    PC := 5472;
    D.Enter(3,D.Frame^);
    Exit;
  B5472:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    PC := 5474;
    D.Enter(3,D.Frame^);
    Exit;
  B5474:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    PC := 5476;
    D.Enter(3,D.Frame^);
    Exit;
  B5476:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+2)] := 2;
    v3 := D.Words[D.Global(3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+3)] := 9;
    v4 := D.Words[D.Global(3)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(3)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v8);
    PC := 5495;
    D.Enter(5,D.Frame^);
    Exit;
  B5495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5503;
    D.Invoke(D.Target(4),9);
    Exit;
  B5503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5509;
    D.Invoke(D.Target(4),50);
    Exit;
  B5509:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    PC := 5515;
    D.Enter(5,D.Frame^);
    Exit;
  B5515:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5525;
    D.Invoke(D.Target(4),9);
    Exit;
  B5525:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    PC := 5531;
    D.Enter(5,D.Frame^);
    Exit;
  B5531:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B5532, B5545, B5552, B5560, B5562, B5563, B5568, B5574, B5575, B5581, B5589, B5590, B5594, B5602;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5532: goto B5532;
      5545: goto B5545;
      5552: goto B5552;
      5560: goto B5560;
      5562: goto B5562;
      5563: goto B5563;
      5568: goto B5568;
      5574: goto B5574;
      5575: goto B5575;
      5581: goto B5581;
      5589: goto B5589;
      5590: goto B5590;
      5594: goto B5594;
      5602: goto B5602;
    else D.Trap('invalid continuation') end;
  B5532:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 5545;
    D.IndirectCall();
    Exit;
  B5545:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 5552;
    D.Enter(7,D.Frame^);
    Exit;
  B5552:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 5560;
    D.Invoke(D.Target(1),16);
    Exit;
  B5560:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5563); goto B5563 end else begin D.Step(5562); goto B5562 end;
  B5562:
    D.ReturnFrame();
    Exit;
  B5563:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5568;
    D.Enter(7,D.Frame^);
    Exit;
  B5568:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5575); goto B5575 end else begin D.Step(5574); goto B5574 end;
  B5574:
    D.ReturnFrame();
    Exit;
  B5575:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5590); goto B5590 end else begin D.Step(5581); goto B5581 end;
  B5581:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5589;
    D.Invoke(D.Target(4),35);
    Exit;
  B5589:
    D.ReturnFrame();
    Exit;
  B5590:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 5594;
    D.Invoke(D.Target(1),21);
    Exit;
  B5594:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5602;
    D.Invoke(D.Target(4),35);
    Exit;
  B5602:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    D.ForwardWords(v2,v3,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B5608, B5621, B5628, B5636, B5638, B5639, B5644, B5650, B5651, B5657, B5665, B5666, B5670, B5678;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5608: goto B5608;
      5621: goto B5621;
      5628: goto B5628;
      5636: goto B5636;
      5638: goto B5638;
      5639: goto B5639;
      5644: goto B5644;
      5650: goto B5650;
      5651: goto B5651;
      5657: goto B5657;
      5665: goto B5665;
      5666: goto B5666;
      5670: goto B5670;
      5678: goto B5678;
    else D.Trap('invalid continuation') end;
  B5608:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 5621;
    D.IndirectCall();
    Exit;
  B5621:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 5628;
    D.Enter(7,D.Frame^);
    Exit;
  B5628:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 5636;
    D.Invoke(D.Target(1),16);
    Exit;
  B5636:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5639); goto B5639 end else begin D.Step(5638); goto B5638 end;
  B5638:
    D.ReturnFrame();
    Exit;
  B5639:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5644;
    D.Enter(7,D.Frame^);
    Exit;
  B5644:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5651); goto B5651 end else begin D.Step(5650); goto B5650 end;
  B5650:
    D.ReturnFrame();
    Exit;
  B5651:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5666); goto B5666 end else begin D.Step(5657); goto B5657 end;
  B5657:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5665;
    D.Invoke(D.Target(4),35);
    Exit;
  B5665:
    D.ReturnFrame();
    Exit;
  B5666:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 5670;
    D.Invoke(D.Target(1),21);
    Exit;
  B5670:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5678;
    D.Invoke(D.Target(4),35);
    Exit;
  B5678:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    D.ForwardWords(v2,v3,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B5684, B5700, B5707, B5715, B5717, B5718, B5726, B5732, B5738, B5740, B5750, B5756, B5757, B5763, B5772, B5773, B5777, B5786;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5684: goto B5684;
      5700: goto B5700;
      5707: goto B5707;
      5715: goto B5715;
      5717: goto B5717;
      5718: goto B5718;
      5726: goto B5726;
      5732: goto B5732;
      5738: goto B5738;
      5740: goto B5740;
      5750: goto B5750;
      5756: goto B5756;
      5757: goto B5757;
      5763: goto B5763;
      5772: goto B5772;
      5773: goto B5773;
      5777: goto B5777;
      5786: goto B5786;
    else D.Trap('invalid continuation') end;
  B5684:
    D.Reserve(2);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(1),26);
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 5700;
    D.IndirectCall();
    Exit;
  B5700:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 5707;
    D.Enter(7,D.Frame^);
    Exit;
  B5707:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 5715;
    D.Invoke(D.Target(1),16);
    Exit;
  B5715:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5718); goto B5718 end else begin D.Step(5717); goto B5717 end;
  B5717:
    D.ReturnFrame();
    Exit;
  B5718:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5726;
    D.Invoke(D.Target(1),31);
    Exit;
  B5726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5738); goto B5738 end end else begin D.Step(5732); goto B5732 end;
  B5732:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(5738); goto B5738 end;
  B5738:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5750); goto B5750 end else begin D.Step(5740); goto B5740 end;
  B5740:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5750;
    D.Enter(12,D.Frame^);
    Exit;
  B5750:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(5757); goto B5757 end else begin D.Step(5756); goto B5756 end;
  B5756:
    D.ReturnFrame();
    Exit;
  B5757:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5773); goto B5773 end else begin D.Step(5763); goto B5763 end;
  B5763:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5772;
    D.Invoke(D.Target(4),35);
    Exit;
  B5772:
    D.ReturnFrame();
    Exit;
  B5773:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 5777;
    D.Invoke(D.Target(1),21);
    Exit;
  B5777:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 5786;
    D.Invoke(D.Target(4),35);
    Exit;
  B5786:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    D.ForwardWords(v2,v3,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B5792, B5805, B5812, B5820, B5822, B5823, B5828, B5834, B5835, B5841, B5849, B5850, B5854, B5862;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5792: goto B5792;
      5805: goto B5805;
      5812: goto B5812;
      5820: goto B5820;
      5822: goto B5822;
      5823: goto B5823;
      5828: goto B5828;
      5834: goto B5834;
      5835: goto B5835;
      5841: goto B5841;
      5849: goto B5849;
      5850: goto B5850;
      5854: goto B5854;
      5862: goto B5862;
    else D.Trap('invalid continuation') end;
  B5792:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 5805;
    D.IndirectCall();
    Exit;
  B5805:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 5812;
    D.Enter(7,D.Frame^);
    Exit;
  B5812:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 5820;
    D.Invoke(D.Target(1),16);
    Exit;
  B5820:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5823); goto B5823 end else begin D.Step(5822); goto B5822 end;
  B5822:
    D.ReturnFrame();
    Exit;
  B5823:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5828;
    D.Enter(7,D.Frame^);
    Exit;
  B5828:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5835); goto B5835 end else begin D.Step(5834); goto B5834 end;
  B5834:
    D.ReturnFrame();
    Exit;
  B5835:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5850); goto B5850 end else begin D.Step(5841); goto B5841 end;
  B5841:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5849;
    D.Invoke(D.Target(4),36);
    Exit;
  B5849:
    D.ReturnFrame();
    Exit;
  B5850:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 5854;
    D.Invoke(D.Target(1),21);
    Exit;
  B5854:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5862;
    D.Invoke(D.Target(4),36);
    Exit;
  B5862:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    D.ForwardWords(v2,v3,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B5868, B5884, B5891, B5899, B5901, B5902, B5910, B5916, B5922, B5924, B5934, B5940, B5941, B5947, B5956, B5957, B5961, B5970;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5868: goto B5868;
      5884: goto B5884;
      5891: goto B5891;
      5899: goto B5899;
      5901: goto B5901;
      5902: goto B5902;
      5910: goto B5910;
      5916: goto B5916;
      5922: goto B5922;
      5924: goto B5924;
      5934: goto B5934;
      5940: goto B5940;
      5941: goto B5941;
      5947: goto B5947;
      5956: goto B5956;
      5957: goto B5957;
      5961: goto B5961;
      5970: goto B5970;
    else D.Trap('invalid continuation') end;
  B5868:
    D.Reserve(2);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(1),26);
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 5884;
    D.IndirectCall();
    Exit;
  B5884:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 5891;
    D.Enter(7,D.Frame^);
    Exit;
  B5891:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 5899;
    D.Invoke(D.Target(1),16);
    Exit;
  B5899:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5902); goto B5902 end else begin D.Step(5901); goto B5901 end;
  B5901:
    D.ReturnFrame();
    Exit;
  B5902:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5910;
    D.Invoke(D.Target(1),31);
    Exit;
  B5910:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5922); goto B5922 end end else begin D.Step(5916); goto B5916 end;
  B5916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(5922); goto B5922 end;
  B5922:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5934); goto B5934 end else begin D.Step(5924); goto B5924 end;
  B5924:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5934;
    D.Enter(12,D.Frame^);
    Exit;
  B5934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(5941); goto B5941 end else begin D.Step(5940); goto B5940 end;
  B5940:
    D.ReturnFrame();
    Exit;
  B5941:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5957); goto B5957 end else begin D.Step(5947); goto B5947 end;
  B5947:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5956;
    D.Invoke(D.Target(4),36);
    Exit;
  B5956:
    D.ReturnFrame();
    Exit;
  B5957:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 5961;
    D.Invoke(D.Target(1),21);
    Exit;
  B5961:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 5970;
    D.Invoke(D.Target(4),36);
    Exit;
  B5970:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    D.ForwardWords(v2,v3,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B5976, B5989, B5996, B6004, B6006, B6007, B6012, B6018, B6019, B6025, B6033, B6034, B6038, B6046;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5976: goto B5976;
      5989: goto B5989;
      5996: goto B5996;
      6004: goto B6004;
      6006: goto B6006;
      6007: goto B6007;
      6012: goto B6012;
      6018: goto B6018;
      6019: goto B6019;
      6025: goto B6025;
      6033: goto B6033;
      6034: goto B6034;
      6038: goto B6038;
      6046: goto B6046;
    else D.Trap('invalid continuation') end;
  B5976:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 5989;
    D.IndirectCall();
    Exit;
  B5989:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 5996;
    D.Enter(7,D.Frame^);
    Exit;
  B5996:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 6004;
    D.Invoke(D.Target(1),16);
    Exit;
  B6004:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6007); goto B6007 end else begin D.Step(6006); goto B6006 end;
  B6006:
    D.ReturnFrame();
    Exit;
  B6007:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 6012;
    D.Enter(7,D.Frame^);
    Exit;
  B6012:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6019); goto B6019 end else begin D.Step(6018); goto B6018 end;
  B6018:
    D.ReturnFrame();
    Exit;
  B6019:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6034); goto B6034 end else begin D.Step(6025); goto B6025 end;
  B6025:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6033;
    D.Invoke(D.Target(4),36);
    Exit;
  B6033:
    D.ReturnFrame();
    Exit;
  B6034:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 6038;
    D.Invoke(D.Target(1),21);
    Exit;
  B6038:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6046;
    D.Invoke(D.Target(4),36);
    Exit;
  B6046:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    D.ForwardWords(v2,v3,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B6052, B6068, B6078, B6084, B6090, B6092, B6102, B6110, B6112, B6113, B6118, B6125, B6126, B6132, B6141, B6142, B6146, B6155;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6052: goto B6052;
      6068: goto B6068;
      6078: goto B6078;
      6084: goto B6084;
      6090: goto B6090;
      6092: goto B6092;
      6102: goto B6102;
      6110: goto B6110;
      6112: goto B6112;
      6113: goto B6113;
      6118: goto B6118;
      6125: goto B6125;
      6126: goto B6126;
      6132: goto B6132;
      6141: goto B6141;
      6142: goto B6142;
      6146: goto B6146;
      6155: goto B6155;
    else D.Trap('invalid continuation') end;
  B6052:
    D.Reserve(2);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(1),26);
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 6068;
    D.IndirectCall();
    Exit;
  B6068:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6078;
    D.Invoke(D.Target(1),31);
    Exit;
  B6078:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6090); goto B6090 end end else begin D.Step(6084); goto B6084 end;
  B6084:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(6090); goto B6090 end;
  B6090:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6102); goto B6102 end else begin D.Step(6092); goto B6092 end;
  B6092:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6102;
    D.Enter(12,D.Frame^);
    Exit;
  B6102:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 6110;
    D.Invoke(D.Target(1),16);
    Exit;
  B6110:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6113); goto B6113 end else begin D.Step(6112); goto B6112 end;
  B6112:
    D.ReturnFrame();
    Exit;
  B6113:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 6118;
    D.Enter(7,D.Frame^);
    Exit;
  B6118:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(6126); goto B6126 end else begin D.Step(6125); goto B6125 end;
  B6125:
    D.ReturnFrame();
    Exit;
  B6126:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6142); goto B6142 end else begin D.Step(6132); goto B6132 end;
  B6132:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6141;
    D.Invoke(D.Target(4),36);
    Exit;
  B6141:
    D.ReturnFrame();
    Exit;
  B6142:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 6146;
    D.Invoke(D.Target(1),21);
    Exit;
  B6146:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6155;
    D.Invoke(D.Target(4),36);
    Exit;
  B6155:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    D.ForwardWords(v2,v3,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B6161, B6180, B6190, B6196, B6202, B6204, B6214, B6222, B6224, B6225, B6233, B6239, B6245, B6247, B6257, B6264, B6265, B6271, B6281, B6282, B6286, B6296;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6161: goto B6161;
      6180: goto B6180;
      6190: goto B6190;
      6196: goto B6196;
      6202: goto B6202;
      6204: goto B6204;
      6214: goto B6214;
      6222: goto B6222;
      6224: goto B6224;
      6225: goto B6225;
      6233: goto B6233;
      6239: goto B6239;
      6245: goto B6245;
      6247: goto B6247;
      6257: goto B6257;
      6264: goto B6264;
      6265: goto B6265;
      6271: goto B6271;
      6281: goto B6281;
      6282: goto B6282;
      6286: goto B6286;
      6296: goto B6296;
    else D.Trap('invalid continuation') end;
  B6161:
    D.Reserve(2);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),26);
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 6180;
    D.IndirectCall();
    Exit;
  B6180:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6190;
    D.Invoke(D.Target(1),31);
    Exit;
  B6190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6202); goto B6202 end end else begin D.Step(6196); goto B6196 end;
  B6196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(6202); goto B6202 end;
  B6202:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6214); goto B6214 end else begin D.Step(6204); goto B6204 end;
  B6204:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6214;
    D.Enter(12,D.Frame^);
    Exit;
  B6214:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 6222;
    D.Invoke(D.Target(1),16);
    Exit;
  B6222:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6225); goto B6225 end else begin D.Step(6224); goto B6224 end;
  B6224:
    D.ReturnFrame();
    Exit;
  B6225:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6233;
    D.Invoke(D.Target(1),31);
    Exit;
  B6233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6245); goto B6245 end end else begin D.Step(6239); goto B6239 end;
  B6239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(6245); goto B6245 end;
  B6245:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6257); goto B6257 end else begin D.Step(6247); goto B6247 end;
  B6247:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6257;
    D.Enter(12,D.Frame^);
    Exit;
  B6257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(6265); goto B6265 end else begin D.Step(6264); goto B6264 end;
  B6264:
    D.ReturnFrame();
    Exit;
  B6265:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6282); goto B6282 end else begin D.Step(6271); goto B6271 end;
  B6271:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 6281;
    D.Invoke(D.Target(4),36);
    Exit;
  B6281:
    D.ReturnFrame();
    Exit;
  B6282:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 6286;
    D.Invoke(D.Target(1),21);
    Exit;
  B6286:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 6296;
    D.Invoke(D.Target(4),36);
    Exit;
  B6296:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(6)];
    D.ForwardWords(v2,v3,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B6302, B6324, B6334, B6342, B6348, B6352, B6354, B6364, B6371, B6382, B6387, B6391, B6398, B6402, B6408, B6414, B6423, B6429, B6436, B6440, B6445, B6449, B6456, B6461, B6463, B6469, B6478, B6483;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6302: goto B6302;
      6324: goto B6324;
      6334: goto B6334;
      6342: goto B6342;
      6348: goto B6348;
      6352: goto B6352;
      6354: goto B6354;
      6364: goto B6364;
      6371: goto B6371;
      6382: goto B6382;
      6387: goto B6387;
      6391: goto B6391;
      6398: goto B6398;
      6402: goto B6402;
      6408: goto B6408;
      6414: goto B6414;
      6423: goto B6423;
      6429: goto B6429;
      6436: goto B6436;
      6440: goto B6440;
      6445: goto B6445;
      6449: goto B6449;
      6456: goto B6456;
      6461: goto B6461;
      6463: goto B6463;
      6469: goto B6469;
      6478: goto B6478;
      6483: goto B6483;
    else D.Trap('invalid continuation') end;
  B6302:
    D.Reserve(3);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(1),26);
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 6324;
    D.IndirectCall();
    Exit;
  B6324:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6334;
    D.Invoke(D.Target(1),34);
    Exit;
  B6334:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6342;
    D.Invoke(D.Target(1),34);
    Exit;
  B6342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6352); goto B6352 end end else begin D.Step(6348); goto B6348 end;
  B6348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    D.ResultWord(v3);
    begin D.Step(6352); goto B6352 end;
  B6352:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6364); goto B6364 end else begin D.Step(6354); goto B6354 end;
  B6354:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6364;
    D.Enter(12,D.Frame^);
    Exit;
  B6364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(6382); goto B6382 end else begin D.Step(6371); goto B6371 end;
  B6371:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+198;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6382;
    D.Enter(12,D.Frame^);
    Exit;
  B6382:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 6387;
    D.Enter(6,D.Frame^);
    Exit;
  B6387:
    v1 := D.Argument();
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(6429); goto B6429 end else begin D.Step(6391); goto B6391 end;
  B6391:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 6398;
    D.Enter(6,D.Frame^);
    Exit;
  B6398:
    v1 := D.Argument();
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(6429); goto B6429 end else begin D.Step(6402); goto B6402 end;
  B6402:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6429); goto B6429 end else begin D.Step(6408); goto B6408 end;
  B6408:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6414;
    D.Invoke(D.Target(1),23);
    Exit;
  B6414:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6423;
    D.Invoke(D.Target(4),9);
    Exit;
  B6423:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v2,v3,7);
    D.ReturnFrame();
    Exit;
  B6429:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 6436;
    D.Enter(6,D.Frame^);
    Exit;
  B6436:
    v1 := D.Argument();
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(6483); goto B6483 end else begin D.Step(6440); goto B6440 end;
  B6440:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 6445;
    D.Enter(6,D.Frame^);
    Exit;
  B6445:
    v1 := D.Argument();
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(6483); goto B6483 end else begin D.Step(6449); goto B6449 end;
  B6449:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6461); goto B6461 end end else begin D.Step(6456); goto B6456 end;
  B6456:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2);
    D.ResultWord(v4);
    begin D.Step(6461); goto B6461 end;
  B6461:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6483); goto B6483 end else begin D.Step(6463); goto B6463 end;
  B6463:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6469;
    D.Invoke(D.Target(1),23);
    Exit;
  B6469:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6478;
    D.Invoke(D.Target(4),9);
    Exit;
  B6478:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v2,v3,7);
    begin D.Step(6483); goto B6483 end;
  B6483:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B6484, B6510, B6515, B6518, B6522, B6527, B6530, B6532, B6533, B6535, B6536, B6538, B6539, B6541, B6542, B6543, B6545, B6546, B6550, B6555, B6558, B6560, B6561, B6563, B6564, B6566, B6567, B6569, B6570, B6571, B6573, B6574, B6578, B6583, B6586, B6588, B6589, B6591, B6592, B6594, B6595, B6597, B6598, B6599, B6601, B6602, B6603, B6605;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6484: goto B6484;
      6510: goto B6510;
      6515: goto B6515;
      6518: goto B6518;
      6522: goto B6522;
      6527: goto B6527;
      6530: goto B6530;
      6532: goto B6532;
      6533: goto B6533;
      6535: goto B6535;
      6536: goto B6536;
      6538: goto B6538;
      6539: goto B6539;
      6541: goto B6541;
      6542: goto B6542;
      6543: goto B6543;
      6545: goto B6545;
      6546: goto B6546;
      6550: goto B6550;
      6555: goto B6555;
      6558: goto B6558;
      6560: goto B6560;
      6561: goto B6561;
      6563: goto B6563;
      6564: goto B6564;
      6566: goto B6566;
      6567: goto B6567;
      6569: goto B6569;
      6570: goto B6570;
      6571: goto B6571;
      6573: goto B6573;
      6574: goto B6574;
      6578: goto B6578;
      6583: goto B6583;
      6586: goto B6586;
      6588: goto B6588;
      6589: goto B6589;
      6591: goto B6591;
      6592: goto B6592;
      6594: goto B6594;
      6595: goto B6595;
      6597: goto B6597;
      6598: goto B6598;
      6599: goto B6599;
      6601: goto B6601;
      6602: goto B6602;
      6603: goto B6603;
      6605: goto B6605;
    else D.Trap('invalid continuation') end;
  B6484:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+204;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+209;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Pool()+214;
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Pool()+219;
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.ResultWord(v9);
    PC := 6510;
    D.Enter(6,D.Frame^);
    Exit;
  B6510:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(6602); goto B6602 end else begin D.Step(6515); goto B6515 end;
  B6515:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 6522;
    D.Enter(6,D.Frame^);
    Exit;
  B6522:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(6542); goto B6542 end else begin D.Step(6527); goto B6527 end;
  B6527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6530:
    PC := 6532;
    D.Enter(34,D.Frame^);
    Exit;
  B6532:
    D.ReturnFrame();
    Exit;
  B6533:
    PC := 6535;
    D.Enter(35,D.Frame^);
    Exit;
  B6535:
    D.ReturnFrame();
    Exit;
  B6536:
    PC := 6538;
    D.Enter(35,D.Frame^);
    Exit;
  B6538:
    D.ReturnFrame();
    Exit;
  B6539:
    PC := 6541;
    D.Enter(36,D.Frame^);
    Exit;
  B6541:
    D.ReturnFrame();
    Exit;
  B6542:
    v1 := D.Argument();
    begin D.Step(6543); goto B6543 end;
  B6543:
    PC := 6545;
    D.Enter(42,D.Frame^);
    Exit;
  B6545:
    D.ReturnFrame();
    Exit;
  B6546:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 6550;
    D.Enter(6,D.Frame^);
    Exit;
  B6550:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(6570); goto B6570 end else begin D.Step(6555); goto B6555 end;
  B6555:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6558:
    PC := 6560;
    D.Enter(37,D.Frame^);
    Exit;
  B6560:
    D.ReturnFrame();
    Exit;
  B6561:
    PC := 6563;
    D.Enter(39,D.Frame^);
    Exit;
  B6563:
    D.ReturnFrame();
    Exit;
  B6564:
    PC := 6566;
    D.Enter(39,D.Frame^);
    Exit;
  B6566:
    D.ReturnFrame();
    Exit;
  B6567:
    PC := 6569;
    D.Enter(38,D.Frame^);
    Exit;
  B6569:
    D.ReturnFrame();
    Exit;
  B6570:
    v1 := D.Argument();
    begin D.Step(6571); goto B6571 end;
  B6571:
    PC := 6573;
    D.Enter(42,D.Frame^);
    Exit;
  B6573:
    D.ReturnFrame();
    Exit;
  B6574:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 6578;
    D.Enter(6,D.Frame^);
    Exit;
  B6578:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(6598); goto B6598 end else begin D.Step(6583); goto B6583 end;
  B6583:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6586:
    PC := 6588;
    D.Enter(40,D.Frame^);
    Exit;
  B6588:
    D.ReturnFrame();
    Exit;
  B6589:
    PC := 6591;
    D.Enter(40,D.Frame^);
    Exit;
  B6591:
    D.ReturnFrame();
    Exit;
  B6592:
    PC := 6594;
    D.Enter(40,D.Frame^);
    Exit;
  B6594:
    D.ReturnFrame();
    Exit;
  B6595:
    PC := 6597;
    D.Enter(41,D.Frame^);
    Exit;
  B6597:
    D.ReturnFrame();
    Exit;
  B6598:
    v1 := D.Argument();
    begin D.Step(6599); goto B6599 end;
  B6599:
    PC := 6601;
    D.Enter(42,D.Frame^);
    Exit;
  B6601:
    D.ReturnFrame();
    Exit;
  B6602:
    v1 := D.Argument();
    begin D.Step(6603); goto B6603 end;
  B6603:
    PC := 6605;
    D.Enter(42,D.Frame^);
    Exit;
  B6605:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B6606, B6619, B6623, B6628, B6631, B6638, B6642, B6645, B6652, B6656, B6659, B6665, B6668, B6671, B6674, B6675, B6685;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6606: goto B6606;
      6619: goto B6619;
      6623: goto B6623;
      6628: goto B6628;
      6631: goto B6631;
      6638: goto B6638;
      6642: goto B6642;
      6645: goto B6645;
      6652: goto B6652;
      6656: goto B6656;
      6659: goto B6659;
      6665: goto B6665;
      6668: goto B6668;
      6671: goto B6671;
      6674: goto B6674;
      6675: goto B6675;
      6685: goto B6685;
    else D.Trap('invalid continuation') end;
  B6606:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+229;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6619;
    D.Enter(10,D.Frame^);
    Exit;
  B6619:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 6623;
    D.Enter(6,D.Frame^);
    Exit;
  B6623:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(6668); goto B6668 end else begin D.Step(6628); goto B6628 end;
  B6628:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 6638;
    D.Enter(7,D.Frame^);
    Exit;
  B6638:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 6642;
    D.Invoke(D.Target(1),16);
    Exit;
  B6642:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(6671); goto B6671 end;
  B6645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 6652;
    D.Enter(7,D.Frame^);
    Exit;
  B6652:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 6656;
    D.Invoke(D.Target(1),16);
    Exit;
  B6656:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(6671); goto B6671 end;
  B6659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6665;
    D.Invoke(D.Target(1),16);
    Exit;
  B6665:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(6671); goto B6671 end;
  B6668:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6671); goto B6671 end;
  B6671:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(6675); goto B6675 end else begin D.Step(6674); goto B6674 end;
  B6674:
    D.ReturnFrame();
    Exit;
  B6675:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+224;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6685;
    D.Enter(12,D.Frame^);
    Exit;
  B6685:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B6686, B6694;
  var v1, v2: LongInt;
  begin
    case PC of
      6686: goto B6686;
      6694: goto B6694;
    else D.Trap('invalid continuation') end;
  B6686:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B6694:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B6695, B6703, B6707, B6716, B6721, B6729, B6736, B6737, B6741, B6748, B6755;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6695: goto B6695;
      6703: goto B6703;
      6707: goto B6707;
      6716: goto B6716;
      6721: goto B6721;
      6729: goto B6729;
      6736: goto B6736;
      6737: goto B6737;
      6741: goto B6741;
      6748: goto B6748;
      6755: goto B6755;
    else D.Trap('invalid continuation') end;
  B6695:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 6703;
    D.Enter(6,D.Frame^);
    Exit;
  B6703:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(6716); goto B6716 end else begin D.Step(6707); goto B6707 end;
  B6707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6716;
    D.Enter(12,D.Frame^);
    Exit;
  B6716:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6721;
    D.Enter(10,D.Frame^);
    Exit;
  B6721:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6737); goto B6737 end else begin D.Step(6729); goto B6729 end;
  B6729:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6736;
    D.Invoke(D.Target(4),9);
    Exit;
  B6736:
    D.ReturnFrame();
    Exit;
  B6737:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 6741;
    D.Invoke(D.Target(1),21);
    Exit;
  B6741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6748;
    D.Invoke(D.Target(4),9);
    Exit;
  B6748:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6755;
    D.Invoke(D.Target(4),9);
    Exit;
  B6755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B6760, B6773, B6782, B6787, B6796, B6803, B6804, B6808, B6815, B6822;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6760: goto B6760;
      6773: goto B6773;
      6782: goto B6782;
      6787: goto B6787;
      6796: goto B6796;
      6803: goto B6803;
      6804: goto B6804;
      6808: goto B6808;
      6815: goto B6815;
      6822: goto B6822;
    else D.Trap('invalid continuation') end;
  B6760:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 10);
    if v6=0 then begin D.Step(6782); goto B6782 end else begin D.Step(6773); goto B6773 end;
  B6773:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6782;
    D.Enter(12,D.Frame^);
    Exit;
  B6782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6787;
    D.Enter(10,D.Frame^);
    Exit;
  B6787:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+4)] := 32;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6804); goto B6804 end else begin D.Step(6796); goto B6796 end;
  B6796:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6803;
    D.Invoke(D.Target(4),9);
    Exit;
  B6803:
    D.ReturnFrame();
    Exit;
  B6804:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 6808;
    D.Invoke(D.Target(1),21);
    Exit;
  B6808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6815;
    D.Invoke(D.Target(4),9);
    Exit;
  B6815:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6822;
    D.Invoke(D.Target(4),9);
    Exit;
  B6822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B6827, B6835, B6839, B6848, B6853, B6858, B6866, B6867, B6871, B6879;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6827: goto B6827;
      6835: goto B6835;
      6839: goto B6839;
      6848: goto B6848;
      6853: goto B6853;
      6858: goto B6858;
      6866: goto B6866;
      6867: goto B6867;
      6871: goto B6871;
      6879: goto B6879;
    else D.Trap('invalid continuation') end;
  B6827:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 6835;
    D.Enter(6,D.Frame^);
    Exit;
  B6835:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(6848); goto B6848 end else begin D.Step(6839); goto B6839 end;
  B6839:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6848;
    D.Enter(12,D.Frame^);
    Exit;
  B6848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6853;
    D.Enter(10,D.Frame^);
    Exit;
  B6853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6867); goto B6867 end else begin D.Step(6858); goto B6858 end;
  B6858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(31);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6866;
    D.Invoke(D.Target(4),9);
    Exit;
  B6866:
    D.ReturnFrame();
    Exit;
  B6867:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 6871;
    D.Invoke(D.Target(1),21);
    Exit;
  B6871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6879;
    D.Invoke(D.Target(4),9);
    Exit;
  B6879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B6884, B6901, B6907, B6910, B6915, B6921, B6928, B6931, B6936, B6941, B6948, B6949, B6953, B6960, B6965, B6970, B6976, B6983, B6986, B6991, B6996, B7003, B7004, B7008, B7015, B7020, B7026, B7032, B7039, B7040, B7045, B7051, B7054, B7060, B7067, B7071, B7075, B7082, B7087, B7096, B7102, B7109, B7114, B7121, B7124, B7130, B7135, B7143, B7144, B7148, B7156, B7161, B7168, B7169, B7177;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6884: goto B6884;
      6901: goto B6901;
      6907: goto B6907;
      6910: goto B6910;
      6915: goto B6915;
      6921: goto B6921;
      6928: goto B6928;
      6931: goto B6931;
      6936: goto B6936;
      6941: goto B6941;
      6948: goto B6948;
      6949: goto B6949;
      6953: goto B6953;
      6960: goto B6960;
      6965: goto B6965;
      6970: goto B6970;
      6976: goto B6976;
      6983: goto B6983;
      6986: goto B6986;
      6991: goto B6991;
      6996: goto B6996;
      7003: goto B7003;
      7004: goto B7004;
      7008: goto B7008;
      7015: goto B7015;
      7020: goto B7020;
      7026: goto B7026;
      7032: goto B7032;
      7039: goto B7039;
      7040: goto B7040;
      7045: goto B7045;
      7051: goto B7051;
      7054: goto B7054;
      7060: goto B7060;
      7067: goto B7067;
      7071: goto B7071;
      7075: goto B7075;
      7082: goto B7082;
      7087: goto B7087;
      7096: goto B7096;
      7102: goto B7102;
      7109: goto B7109;
      7114: goto B7114;
      7121: goto B7121;
      7124: goto B7124;
      7130: goto B7130;
      7135: goto B7135;
      7143: goto B7143;
      7144: goto B7144;
      7148: goto B7148;
      7156: goto B7156;
      7161: goto B7161;
      7168: goto B7168;
      7169: goto B7169;
      7177: goto B7177;
    else D.Trap('invalid continuation') end;
  B6884:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+232;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v7);
    PC := 6901;
    D.Enter(6,D.Frame^);
    Exit;
  B6901:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(7169); goto B7169 end else begin D.Step(6907); goto B6907 end;
  B6907:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6910:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6915;
    D.Enter(10,D.Frame^);
    Exit;
  B6915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 6921;
    D.Enter(7,D.Frame^);
    Exit;
  B6921:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 6928;
    D.Invoke(D.Target(1),16);
    Exit;
  B6928:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7177); goto B7177 end else begin D.Step(6931); goto B6931 end;
  B6931:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(7177); goto B7177 end else begin D.Step(6936); goto B6936 end;
  B6936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6949); goto B6949 end else begin D.Step(6941); goto B6941 end;
  B6941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 6948;
    D.Invoke(D.Target(4),35);
    Exit;
  B6948:
    D.ReturnFrame();
    Exit;
  B6949:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 6953;
    D.Invoke(D.Target(1),21);
    Exit;
  B6953:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 6960;
    D.Invoke(D.Target(4),35);
    Exit;
  B6960:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B6965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6970;
    D.Enter(10,D.Frame^);
    Exit;
  B6970:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 6976;
    D.Enter(7,D.Frame^);
    Exit;
  B6976:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 6983;
    D.Invoke(D.Target(1),16);
    Exit;
  B6983:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7177); goto B7177 end else begin D.Step(6986); goto B6986 end;
  B6986:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(7177); goto B7177 end else begin D.Step(6991); goto B6991 end;
  B6991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7004); goto B7004 end else begin D.Step(6996); goto B6996 end;
  B6996:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 7003;
    D.Invoke(D.Target(4),36);
    Exit;
  B7003:
    D.ReturnFrame();
    Exit;
  B7004:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 7008;
    D.Invoke(D.Target(1),21);
    Exit;
  B7008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 7015;
    D.Invoke(D.Target(4),36);
    Exit;
  B7015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B7020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 7026;
    D.Enter(7,D.Frame^);
    Exit;
  B7026:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(7040); goto B7040 end else begin D.Step(7032); goto B7032 end;
  B7032:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7039;
    D.Invoke(D.Target(1),36);
    Exit;
  B7039:
    D.ReturnFrame();
    Exit;
  B7040:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7045;
    D.Enter(10,D.Frame^);
    Exit;
  B7045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 7051;
    D.Invoke(D.Target(1),16);
    Exit;
  B7051:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7177); goto B7177 end else begin D.Step(7054); goto B7054 end;
  B7054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(7071); goto B7071 end else begin D.Step(7060); goto B7060 end;
  B7060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 7067;
    D.Invoke(D.Target(4),9);
    Exit;
  B7067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(7)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(7071); goto B7071 end;
  B7071:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 7075;
    D.Invoke(D.Target(1),21);
    Exit;
  B7075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 7082;
    D.Invoke(D.Target(4),9);
    Exit;
  B7082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B7087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7096;
    D.Invoke(D.Target(1),31);
    Exit;
  B7096:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(7161); goto B7161 end else begin D.Step(7102); goto B7102 end;
  B7102:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    if v3=0 then begin D.Step(7161); goto B7161 end else begin D.Step(7109); goto B7109 end;
  B7109:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7114;
    D.Enter(10,D.Frame^);
    Exit;
  B7114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 7121;
    D.Invoke(D.Target(1),16);
    Exit;
  B7121:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7177); goto B7177 end else begin D.Step(7124); goto B7124 end;
  B7124:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(7177); goto B7177 end else begin D.Step(7130); goto B7130 end;
  B7130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7144); goto B7144 end else begin D.Step(7135); goto B7135 end;
  B7135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 7143;
    D.Invoke(D.Target(4),36);
    Exit;
  B7143:
    D.ReturnFrame();
    Exit;
  B7144:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 7148;
    D.Invoke(D.Target(1),21);
    Exit;
  B7148:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 7156;
    D.Invoke(D.Target(4),36);
    Exit;
  B7156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B7161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7168;
    D.Invoke(D.Target(1),36);
    Exit;
  B7168:
    D.ReturnFrame();
    Exit;
  B7169:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7177;
    D.Invoke(D.Target(1),36);
    Exit;
  B7177:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B7178, B7199, B7208, B7215, B7219, B7229, B7232, B7238, B7241, B7245, B7248, B7260, B7270, B7274, B7277, B7280, B7283, B7286, B7289, B7293, B7296, B7300, B7303, B7307, B7310, B7314, B7317, B7321, B7324, B7328, B7330, B7334, B7336, B7341, B7343, B7348, B7350, B7355, B7357, B7362, B7364, B7369, B7371, B7376, B7378, B7383, B7385, B7390, B7392, B7396, B7398, B7405, B7407, B7414, B7416, B7423, B7425, B7432, B7434, B7441, B7443, B7450, B7452, B7456, B7458, B7462, B7464, B7468, B7470, B7474, B7476, B7480, B7482, B7486, B7488, B7495, B7497, B7504, B7506, B7515, B7521, B7529, B7534, B7545, B7547, B7551, B7558, B7573, B7575, B7576, B7581, B7586, B7589;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7178: goto B7178;
      7199: goto B7199;
      7208: goto B7208;
      7215: goto B7215;
      7219: goto B7219;
      7229: goto B7229;
      7232: goto B7232;
      7238: goto B7238;
      7241: goto B7241;
      7245: goto B7245;
      7248: goto B7248;
      7260: goto B7260;
      7270: goto B7270;
      7274: goto B7274;
      7277: goto B7277;
      7280: goto B7280;
      7283: goto B7283;
      7286: goto B7286;
      7289: goto B7289;
      7293: goto B7293;
      7296: goto B7296;
      7300: goto B7300;
      7303: goto B7303;
      7307: goto B7307;
      7310: goto B7310;
      7314: goto B7314;
      7317: goto B7317;
      7321: goto B7321;
      7324: goto B7324;
      7328: goto B7328;
      7330: goto B7330;
      7334: goto B7334;
      7336: goto B7336;
      7341: goto B7341;
      7343: goto B7343;
      7348: goto B7348;
      7350: goto B7350;
      7355: goto B7355;
      7357: goto B7357;
      7362: goto B7362;
      7364: goto B7364;
      7369: goto B7369;
      7371: goto B7371;
      7376: goto B7376;
      7378: goto B7378;
      7383: goto B7383;
      7385: goto B7385;
      7390: goto B7390;
      7392: goto B7392;
      7396: goto B7396;
      7398: goto B7398;
      7405: goto B7405;
      7407: goto B7407;
      7414: goto B7414;
      7416: goto B7416;
      7423: goto B7423;
      7425: goto B7425;
      7432: goto B7432;
      7434: goto B7434;
      7441: goto B7441;
      7443: goto B7443;
      7450: goto B7450;
      7452: goto B7452;
      7456: goto B7456;
      7458: goto B7458;
      7462: goto B7462;
      7464: goto B7464;
      7468: goto B7468;
      7470: goto B7470;
      7474: goto B7474;
      7476: goto B7476;
      7480: goto B7480;
      7482: goto B7482;
      7486: goto B7486;
      7488: goto B7488;
      7495: goto B7495;
      7497: goto B7497;
      7504: goto B7504;
      7506: goto B7506;
      7515: goto B7515;
      7521: goto B7521;
      7529: goto B7529;
      7534: goto B7534;
      7545: goto B7545;
      7547: goto B7547;
      7551: goto B7551;
      7558: goto B7558;
      7573: goto B7573;
      7575: goto B7575;
      7576: goto B7576;
      7581: goto B7581;
      7586: goto B7586;
      7589: goto B7589;
    else D.Trap('invalid continuation') end;
  B7178:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+237;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.ExternalWord(D.Target(1),30);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v8 = 2147483520);
    if v9=0 then begin D.Step(7208); goto B7208 end else begin D.Step(7199); goto B7199 end;
  B7199:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7208;
    D.Enter(12,D.Frame^);
    Exit;
  B7208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(7219); goto B7219 end else begin D.Step(7215); goto B7215 end;
  B7215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(8)] := v2;
    begin D.Step(7219); goto B7219 end;
  B7219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((v2>=0) and (v2<=74));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(7575); goto B7575 end else begin D.Step(7229); goto B7229 end;
  B7229:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7232:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 7238;
    D.IndirectCall();
    Exit;
  B7238:
    begin D.Step(7581); goto B7581 end;
  B7241:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7245;
    D.Enter(33,D.Frame^);
    Exit;
  B7245:
    begin D.Step(7581); goto B7581 end;
  B7248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    begin D.Step(7581); goto B7581 end;
  B7260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    begin D.Step(7581); goto B7581 end;
  B7270:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7274;
    D.Enter(24,D.Frame^);
    Exit;
  B7274:
    begin D.Step(7581); goto B7581 end;
  B7277:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7280;
    D.Enter(8,D.Frame^);
    Exit;
  B7280:
    begin D.Step(7581); goto B7581 end;
  B7283:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7286;
    D.Enter(15,D.Frame^);
    Exit;
  B7286:
    begin D.Step(7581); goto B7581 end;
  B7289:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7293;
    D.Enter(16,D.Frame^);
    Exit;
  B7293:
    begin D.Step(7581); goto B7581 end;
  B7296:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7300;
    D.Enter(17,D.Frame^);
    Exit;
  B7300:
    begin D.Step(7581); goto B7581 end;
  B7303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7307;
    D.Enter(19,D.Frame^);
    Exit;
  B7307:
    begin D.Step(7581); goto B7581 end;
  B7310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7314;
    D.Enter(20,D.Frame^);
    Exit;
  B7314:
    begin D.Step(7581); goto B7581 end;
  B7317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7321;
    D.Enter(21,D.Frame^);
    Exit;
  B7321:
    begin D.Step(7581); goto B7581 end;
  B7324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7328;
    D.Enter(22,D.Frame^);
    Exit;
  B7328:
    begin D.Step(7581); goto B7581 end;
  B7330:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7334;
    D.Enter(23,D.Frame^);
    Exit;
  B7334:
    begin D.Step(7581); goto B7581 end;
  B7336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7341;
    D.Enter(18,D.Frame^);
    Exit;
  B7341:
    begin D.Step(7581); goto B7581 end;
  B7343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 7348;
    D.Enter(18,D.Frame^);
    Exit;
  B7348:
    begin D.Step(7581); goto B7581 end;
  B7350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 7355;
    D.Enter(31,D.Frame^);
    Exit;
  B7355:
    begin D.Step(7581); goto B7581 end;
  B7357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 7362;
    D.Enter(31,D.Frame^);
    Exit;
  B7362:
    begin D.Step(7581); goto B7581 end;
  B7364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 7369;
    D.Enter(31,D.Frame^);
    Exit;
  B7369:
    begin D.Step(7581); goto B7581 end;
  B7371:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 7376;
    D.Enter(31,D.Frame^);
    Exit;
  B7376:
    begin D.Step(7581); goto B7581 end;
  B7378:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7383;
    D.Enter(31,D.Frame^);
    Exit;
  B7383:
    begin D.Step(7581); goto B7581 end;
  B7385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 7390;
    D.Enter(31,D.Frame^);
    Exit;
  B7390:
    begin D.Step(7581); goto B7581 end;
  B7392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7396;
    D.Enter(32,D.Frame^);
    Exit;
  B7396:
    begin D.Step(7581); goto B7581 end;
  B7398:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7405;
    D.Invoke(D.Target(1),36);
    Exit;
  B7405:
    begin D.Step(7581); goto B7581 end;
  B7407:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7414;
    D.Invoke(D.Target(1),26);
    Exit;
  B7414:
    begin D.Step(7581); goto B7581 end;
  B7416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7423;
    D.Invoke(D.Target(1),27);
    Exit;
  B7423:
    begin D.Step(7581); goto B7581 end;
  B7425:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7432;
    D.Invoke(D.Target(1),28);
    Exit;
  B7432:
    begin D.Step(7581); goto B7581 end;
  B7434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7441;
    D.Invoke(D.Target(1),29);
    Exit;
  B7441:
    begin D.Step(7581); goto B7581 end;
  B7443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7450;
    D.Invoke(D.Target(1),30);
    Exit;
  B7450:
    begin D.Step(7581); goto B7581 end;
  B7452:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7456;
    D.Enter(43,D.Frame^);
    Exit;
  B7456:
    begin D.Step(7581); goto B7581 end;
  B7458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7462;
    D.Enter(44,D.Frame^);
    Exit;
  B7462:
    begin D.Step(7581); goto B7581 end;
  B7464:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7468;
    D.Enter(45,D.Frame^);
    Exit;
  B7468:
    begin D.Step(7581); goto B7581 end;
  B7470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7474;
    D.Enter(46,D.Frame^);
    Exit;
  B7474:
    begin D.Step(7581); goto B7581 end;
  B7476:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7480;
    D.Enter(47,D.Frame^);
    Exit;
  B7480:
    begin D.Step(7581); goto B7581 end;
  B7482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7486;
    D.Enter(48,D.Frame^);
    Exit;
  B7486:
    begin D.Step(7581); goto B7581 end;
  B7488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7495;
    D.Invoke(D.Target(1),34);
    Exit;
  B7495:
    begin D.Step(7581); goto B7581 end;
  B7497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7504;
    D.Invoke(D.Target(1),34);
    Exit;
  B7504:
    begin D.Step(7581); goto B7581 end;
  B7506:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7515;
    D.Invoke(D.Target(1),34);
    Exit;
  B7515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(7529); goto B7529 end else begin D.Step(7521); goto B7521 end;
  B7521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(7581); goto B7581 end;
  B7529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7547); goto B7547 end else begin D.Step(7534); goto B7534 end;
  B7534:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+4)] := 8;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 7545;
    D.Invoke(D.Target(4),9);
    Exit;
  B7545:
    begin D.Step(7581); goto B7581 end;
  B7547:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 7551;
    D.Invoke(D.Target(1),21);
    Exit;
  B7551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 7558;
    D.Invoke(D.Target(4),9);
    Exit;
  B7558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+4)] := 8;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(38);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 7573;
    D.Invoke(D.Target(4),9);
    Exit;
  B7573:
    begin D.Step(7581); goto B7581 end;
  B7575:
    v1 := D.Argument();
    begin D.Step(7576); goto B7576 end;
  B7576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7581;
    D.Invoke(D.Target(1),40);
    Exit;
  B7581:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7586;
    D.Invoke(D.Target(1),22);
    Exit;
  B7586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7589;
    D.Enter(2,D.Frame^);
    Exit;
  B7589:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B7590, B7610, B7617, B7621, B7632, B7641, B7650, B7656, B7665, B7672, B7699, B7704, B7710, B7714, B7722, B7740, B7748;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7590: goto B7590;
      7610: goto B7610;
      7617: goto B7617;
      7621: goto B7621;
      7632: goto B7632;
      7641: goto B7641;
      7650: goto B7650;
      7656: goto B7656;
      7665: goto B7665;
      7672: goto B7672;
      7699: goto B7699;
      7704: goto B7704;
      7710: goto B7710;
      7714: goto B7714;
      7722: goto B7722;
      7740: goto B7740;
      7748: goto B7748;
    else D.Trap('invalid continuation') end;
  B7590:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := v7;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    PC := 7610;
    D.Enter(3,D.Frame^);
    Exit;
  B7610:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 7617;
    D.Enter(6,D.Frame^);
    Exit;
  B7617:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(7632); goto B7632 end else begin D.Step(7621); goto B7621 end;
  B7621:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7632;
    D.Enter(12,D.Frame^);
    Exit;
  B7632:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7641;
    D.IndirectCall();
    Exit;
  B7641:
    v1 := D.ExternalWord(D.Target(1),26);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7650;
    D.IndirectCall();
    Exit;
  B7650:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 7656;
    D.Enter(7,D.Frame^);
    Exit;
  B7656:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 7665;
    D.Invoke(D.Target(1),14);
    Exit;
  B7665:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7672;
    D.Invoke(D.Target(1),18);
    Exit;
  B7672:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(1),17);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(1),18);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (4 and 31));
    v9 := LongInt(Int64(v2) + (v8));
    v10 := LongInt(Int64(v9) + (7));
    D.ForwardWords(v1,v10,7);
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v11);
    PC := 7699;
    D.Invoke(D.Target(1),19);
    Exit;
  B7699:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7710); goto B7710 end else begin D.Step(7704); goto B7704 end;
  B7704:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(7714); goto B7714 end;
  B7710:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 7714;
    D.Invoke(D.Target(1),21);
    Exit;
  B7714:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7722;
    D.Invoke(D.Target(4),18);
    Exit;
  B7722:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.Words[D.Global(3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+3)] := 9;
    v3 := D.Words[D.Global(3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(3)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v7);
    PC := 7740;
    D.Enter(5,D.Frame^);
    Exit;
  B7740:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7748;
    D.Invoke(D.Target(4),9);
    Exit;
  B7748:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.Words[D.Global(3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+3)] := 8;
    v3 := D.Words[D.Global(3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(3)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B7765, B7777, B7780, B7783, B7788, B7793;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7765: goto B7765;
      7777: goto B7777;
      7780: goto B7780;
      7783: goto B7783;
      7788: goto B7788;
      7793: goto B7793;
    else D.Trap('invalid continuation') end;
  B7765:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7777;
    D.Enter(30,D.Frame^);
    Exit;
  B7777:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(7793); goto B7793 end else begin D.Step(7780); goto B7780 end;
  B7780:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(7788); goto B7788 end else begin D.Step(7783); goto B7783 end;
  B7783:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7788:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B7793:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.Words[D.Global(3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(3)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Global(3)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>13) then D.Trap('range');
    D.Words[D.Check(Int64(v6)+3)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B7812, B7831, B7840, B7844, B7848, B7857, B7877, B7880, B7886, B7888, B7889, B7896, B7898, B7904, B7906, B7907, B7914, B7916, B7922, B7924, B7930, B7932, B7938, B7940, B7946, B7948, B7954, B7956, B7962, B7964, B7970, B7972, B7977, B7979, B7980, B7983, B7989, B7991, B7995, B8001, B8007, B8017, B8033;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7812: goto B7812;
      7831: goto B7831;
      7840: goto B7840;
      7844: goto B7844;
      7848: goto B7848;
      7857: goto B7857;
      7877: goto B7877;
      7880: goto B7880;
      7886: goto B7886;
      7888: goto B7888;
      7889: goto B7889;
      7896: goto B7896;
      7898: goto B7898;
      7904: goto B7904;
      7906: goto B7906;
      7907: goto B7907;
      7914: goto B7914;
      7916: goto B7916;
      7922: goto B7922;
      7924: goto B7924;
      7930: goto B7930;
      7932: goto B7932;
      7938: goto B7938;
      7940: goto B7940;
      7946: goto B7946;
      7948: goto B7948;
      7954: goto B7954;
      7956: goto B7956;
      7962: goto B7962;
      7964: goto B7964;
      7970: goto B7970;
      7972: goto B7972;
      7977: goto B7977;
      7979: goto B7979;
      7980: goto B7980;
      7983: goto B7983;
      7989: goto B7989;
      7991: goto B7991;
      7995: goto B7995;
      8001: goto B8001;
      8007: goto B8007;
      8017: goto B8017;
      8033: goto B8033;
    else D.Trap('invalid continuation') end;
  B7812:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+312;
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(7840); goto B7840 end else begin D.Step(7831); goto B7831 end;
  B7831:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7840;
    D.Enter(12,D.Frame^);
    Exit;
  B7840:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 7844;
    D.Enter(6,D.Frame^);
    Exit;
  B7844:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(7857); goto B7857 end else begin D.Step(7848); goto B7848 end;
  B7848:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7857;
    D.Enter(12,D.Frame^);
    Exit;
  B7857:
    v1 := D.ExternalWord(D.Target(1),30);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (45));
    v8 := Ord((v7>=0) and (v7<=16));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(7979); goto B7979 end else begin D.Step(7877); goto B7877 end;
  B7877:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7880:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7886;
    D.Enter(11,D.Frame^);
    Exit;
  B7886:
    begin D.Step(8033); goto B8033 end;
  B7888:
    PC := 7889;
    D.Enter(3,D.Frame^);
    Exit;
  B7889:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7896;
    D.Enter(11,D.Frame^);
    Exit;
  B7896:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7898;
    D.Enter(5,D.Frame^);
    Exit;
  B7898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7904;
    D.Enter(11,D.Frame^);
    Exit;
  B7904:
    begin D.Step(8033); goto B8033 end;
  B7906:
    PC := 7907;
    D.Enter(3,D.Frame^);
    Exit;
  B7907:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7914;
    D.Enter(11,D.Frame^);
    Exit;
  B7914:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7916;
    D.Enter(5,D.Frame^);
    Exit;
  B7916:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7922;
    D.Enter(11,D.Frame^);
    Exit;
  B7922:
    begin D.Step(8033); goto B8033 end;
  B7924:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7930;
    D.Enter(50,D.Frame^);
    Exit;
  B7930:
    begin D.Step(8033); goto B8033 end;
  B7932:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7938;
    D.Enter(50,D.Frame^);
    Exit;
  B7938:
    begin D.Step(8033); goto B8033 end;
  B7940:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7946;
    D.Enter(50,D.Frame^);
    Exit;
  B7946:
    begin D.Step(8033); goto B8033 end;
  B7948:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7954;
    D.Enter(50,D.Frame^);
    Exit;
  B7954:
    begin D.Step(8033); goto B8033 end;
  B7956:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7962;
    D.Enter(50,D.Frame^);
    Exit;
  B7962:
    begin D.Step(8033); goto B8033 end;
  B7964:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7970;
    D.Enter(50,D.Frame^);
    Exit;
  B7970:
    begin D.Step(8033); goto B8033 end;
  B7972:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7977;
    D.Enter(49,D.Frame^);
    Exit;
  B7977:
    begin D.Step(8033); goto B8033 end;
  B7979:
    v1 := D.Argument();
    begin D.Step(7980); goto B7980 end;
  B7980:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7983;
    D.Enter(10,D.Frame^);
    Exit;
  B7983:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7989;
    D.Invoke(D.Target(1),16);
    Exit;
  B7989:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8007); goto B8007 end else begin D.Step(7991); goto B7991 end;
  B7991:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(8001); goto B8001 end else begin D.Step(7995); goto B7995 end;
  B7995:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(8033); goto B8033 end;
  B8001:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(8033); goto B8033 end;
  B8007:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 8017;
    D.Invoke(D.Target(4),9);
    Exit;
  B8017:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.Words[D.Global(3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+3)] := 1;
    v3 := D.Words[D.Global(3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(3)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    begin D.Step(8033); goto B8033 end;
  B8033:
    v1 := D.ExternalWord(D.Target(1),30);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B8042, B8057;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8042: goto B8042;
      8057: goto B8057;
    else D.Trap('invalid continuation') end;
  B8042:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+329;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 8057;
    D.Enter(12,D.Frame^);
    Exit;
  B8057:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B8058;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      8058: goto B8058;
    else D.Trap('invalid continuation') end;
  B8058:
    D.Words[D.Global(3)] := 2147483520;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(9)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    v8 := D.Words[D.Global(6)];
    D.Words[D.Global(9)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v9)+1)] := 0;
    v10 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v10)+2)] := 0;
    v11 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v11)+3)] := 0;
    v12 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v12)+4)] := 0;
    v13 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v13)+5)] := 0;
    v14 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v14)+6)] := 0;
    v15 := D.Words[D.Global(7)];
    D.Words[D.Global(9)] := v15;
    D.Words[D.Check(Int64(v15)+0)] := 10;
    v16 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v16)+1)] := 0;
    v17 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v17)+2)] := 0;
    v18 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v18)+3)] := 0;
    v19 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v19)+4)] := 0;
    v20 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v20)+5)] := 0;
    v21 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v21)+6)] := 0;
    v22 := D.Token(0,10);
    D.Words[D.ExternalAddress(D.Target(1),26)] := v22;
    v23 := D.Token(0,51);
    D.Words[D.Global(4)] := v23;
    D.Words[D.Global(8)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    208..282: Routine12;
    283..375: Routine1;
    379..453: Routine2;
    457..468: Routine3;
    536..553: Routine4;
    554..556: Routine5;
    565..591: Routine13;
    593..664: Routine6;
    666..752: Routine7;
    753..1177: Routine14;
    1178..1757: Routine8;
    1758..1832: Routine8_1;
    1833..2251: Routine9;
    2252..2767: Routine15;
    2768..2903: Routine16;
    2904..3039: Routine17;
    3040..3347: Routine18;
    3348..3701: Routine19;
    3702..3838: Routine20;
    3839..4019: Routine21;
    4020..4114: Routine22;
    4115..4212: Routine23;
    4213..4231: Routine24;
    4232..4445: Routine25;
    4452..4728: Routine26;
    4729..4896: Routine27;
    4897..5075: Routine28;
    5076..5208: Routine29;
    5209..5296: Routine30;
    5305..5340: Routine31;
    5341..5531: Routine32;
    5532..5602: Routine34;
    5608..5678: Routine35;
    5684..5786: Routine36;
    5792..5862: Routine37;
    5868..5970: Routine38;
    5976..6046: Routine39;
    6052..6155: Routine40;
    6161..6296: Routine41;
    6302..6483: Routine42;
    6484..6605: Routine33;
    6606..6685: Routine43;
    6686..6694: Routine44;
    6695..6755: Routine45;
    6760..6822: Routine46;
    6827..6879: Routine47;
    6884..7177: Routine48;
    7178..7589: Routine10;
    7590..7748: Routine49;
    7765..7793: Routine50;
    7812..8033: Routine11;
    8042..8057: Routine51;
    8058..8058: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
