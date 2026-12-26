unit ExAot224_mcSym;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/mcSym.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init224(var Image: TCodeModule);
procedure Run224(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init224(var Image: TCodeModule);
  const DataBytes: array[0..631] of Byte = (
    109,99,83,121,109,0,0,0,77,111,100,117,108,97,45,88,0,0,0,0,0,0,0,0,203,3,0,0,51,4,0,0,
    67,4,0,0,235,3,0,0,149,4,0,0,25,4,0,0,34,4,0,0,133,4,0,0,246,3,0,0,83,4,0,0,
    211,3,0,0,107,4,0,0,68,5,0,0,233,4,0,0,76,5,0,0,0,5,0,0,76,5,0,0,26,5,0,0,
    73,5,0,0,56,5,0,0,213,8,0,0,201,8,0,0,201,8,0,0,213,8,0,0,213,8,0,0,184,8,0,0,
    189,8,0,0,201,8,0,0,169,8,0,0,201,8,0,0,156,8,0,0,201,8,0,0,240,210,201,200,207,196,201,212,
    197,32,208,207,211,204,197,32,0,0,0,0,37,115,0,0,45,45,32,37,115,0,0,0,37,115,0,0,0,0,0,0,
    116,97,103,61,37,36,104,0,76,11,0,0,107,11,0,0,183,11,0,0,250,11,0,0,93,12,0,0,150,12,0,0,
    112,12,0,0,206,12,0,0,250,12,0,0,51,13,0,0,68,13,0,0,40,12,0,0,255,15,0,0,145,11,0,0,
    255,15,0,0,255,15,0,0,121,14,0,0,255,15,0,0,255,15,0,0,249,13,0,0,206,14,0,0,48,15,0,0,
    140,15,0,0,215,15,0,0,255,15,0,0,255,15,0,0,255,15,0,0,255,15,0,0,255,15,0,0,255,15,0,0,
    255,15,0,0,255,15,0,0,108,13,0,0,188,13,0,0,255,15,0,0,255,15,0,0,255,15,0,0,255,15,0,0,
    255,15,0,0,255,15,0,0,255,15,0,0,255,15,0,0,255,15,0,0,255,15,0,0,255,15,0,0,255,15,0,0,
    255,15,0,0,255,15,0,0,210,15,0,0,255,15,0,0,255,15,0,0,255,15,0,0,221,15,0,0,255,15,0,0,
    228,15,0,0,248,15,0,0,34,37,115,34,0,0,0,0,34,37,115,34,0,0,0,0,34,37,115,34,0,0,0,0,
    20,17,0,0,20,16,0,0,28,6,0,0,207,16,0,0,19,17,0,0,184,0,0,0,223,0,0,0,242,0,0,0,
    18,1,0,0,74,1,0,0,149,1,0,0,181,1,0,0,225,1,0,0,9,2,0,0,55,2,0,0,192,2,0,0,
    77,5,0,0,238,2,0,0,253,2,0,0,175,3,0,0,31,3,0,0,90,3,0,0,143,3,0,0,216,4,0,0,
    68,6,0,0,80,6,0,0,91,6,0,0,114,6,0,0,134,6,0,0,207,6,0,0,244,10,0,0,7,7,0,0,
    38,7,0,0,98,7,0,0,124,7,0,0,55,8,0,0,121,8,0,0,69,8,0,0,93,8,0,0,214,8,0,0,
    41,9,0,0,99,9,0,0,120,9,0,0,245,9,0,0,190,9,0,0,210,10,0,0);

  begin with Image do begin
    Name := 'mcSym'; Path := Name+'.pas';
    Pool := 112; Procs := 46; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 19; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 220;
    Imports[1].Target := 223;
    Imports[2].Target := 226;
    Imports[3].Target := 231;
    Imports[4].Target := 235;
    Imports[5].Target := 234;
    Imports[6].Target := 227;
    Imports[7].Target := 221;
  end end;

procedure Run224(var PC: Integer; const D: TDirectContext);
  procedure Routine5;
  label B184, B189, B190, B195, B198, B213, B218, B222;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      184: goto B184;
      189: goto B189;
      190: goto B190;
      195: goto B195;
      198: goto B198;
      213: goto B213;
      218: goto B218;
      222: goto B222;
    else D.Trap('invalid continuation') end;
  B184:
    v1 := D.ExternalWord(D.Target(7),4);
    if v1=0 then begin D.Step(190); goto B190 end else begin D.Step(189); goto B189 end;
  B189:
    D.ReturnFrame();
    Exit;
  B190:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(198); goto B198 end else begin D.Step(195); goto B195 end;
  B195:
    D.Trap('TRAP 72');
    Exit;
  B198:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Global(3);
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+6)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Store(v7);
    v8 := D.Words[D.Global(2)];
    D.ResultWord(v8);
    PC := 213;
    D.IndirectCall();
    Exit;
  B213:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(222); goto B222 end else begin D.Step(218); goto B218 end;
  B218:
    D.Words[D.ExternalAddress(D.Target(7),4)] := 1;
    begin D.Step(222); goto B222 end;
  B222:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B223, B229, B230, B232;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      223: goto B223;
      229: goto B229;
      230: goto B230;
      232: goto B232;
    else D.Trap('invalid continuation') end;
  B223:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(232); goto B232 end else begin D.Step(229); goto B229 end;
  B229:
    PC := 230;
    D.Enter(5,D.Frame^);
    Exit;
  B230:
    D.Words[D.Global(7)] := 0;
    begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(7);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B242, B250, B251, B253;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      242: goto B242;
      250: goto B250;
      251: goto B251;
      253: goto B253;
    else D.Trap('invalid continuation') end;
  B242:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(253); goto B253 end else begin D.Step(250); goto B250 end;
  B250:
    PC := 251;
    D.Enter(5,D.Frame^);
    Exit;
  B251:
    D.Words[D.Global(7)] := 0;
    begin D.Step(253); goto B253 end;
  B253:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(7);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Global(4)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(RorDWord(Cardinal(v9),8 and 31));
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v10);
    v11 := D.Global(7);
    Inc(D.Words[D.Check(v11)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B274, B282, B283, B285;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      274: goto B274;
      282: goto B282;
      283: goto B283;
      285: goto B285;
    else D.Trap('invalid continuation') end;
  B274:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(285); goto B285 end else begin D.Step(282); goto B282 end;
  B282:
    PC := 283;
    D.Enter(5,D.Frame^);
    Exit;
  B283:
    D.Words[D.Global(7)] := 0;
    begin D.Step(285); goto B285 end;
  B285:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(7);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Global(4)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(RorDWord(Cardinal(v9),8 and 31));
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v10);
    v11 := D.Global(7);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Global(3)];
    v13 := D.Words[D.Global(7)];
    v14 := D.Words[D.Global(4)];
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(RorDWord(Cardinal(v15),16 and 31));
    D.Bytes[D.ByteIndex(v12,v13)] := Byte(v16);
    v17 := D.Global(7);
    Inc(D.Words[D.Check(v17)],1);
    v18 := D.Words[D.Global(3)];
    v19 := D.Words[D.Global(7)];
    v20 := D.Words[D.Global(4)];
    if (v19<0) or (v19>v20) then D.Trap('range');
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(RorDWord(Cardinal(v21),24 and 31));
    D.Bytes[D.ByteIndex(v18,v19)] := Byte(v22);
    v23 := D.Global(7);
    Inc(D.Words[D.Check(v23)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B330, B338, B344, B348, B349, B354, B360, B362, B364, B365, B370, B377, B379, B382, B383, B388, B395, B397, B399, B400, B402, B404;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      330: goto B330;
      338: goto B338;
      344: goto B344;
      348: goto B348;
      349: goto B349;
      354: goto B354;
      360: goto B360;
      362: goto B362;
      364: goto B364;
      365: goto B365;
      370: goto B370;
      377: goto B377;
      379: goto B379;
      382: goto B382;
      383: goto B383;
      388: goto B388;
      395: goto B395;
      397: goto B397;
      399: goto B399;
      400: goto B400;
      402: goto B402;
      404: goto B404;
    else D.Trap('invalid continuation') end;
  B330:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(120);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(349); goto B349 end else begin D.Step(338); goto B338 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(349); goto B349 end else begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+128);
    D.ResultWord(v2);
    PC := 348;
    D.Enter(6,D.Frame^);
    Exit;
  B348:
    D.ReturnFrame();
    Exit;
  B349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(365); goto B365 end else begin D.Step(354); goto B354 end;
  B354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(365); goto B365 end else begin D.Step(360); goto B360 end;
  B360:
    D.ResultWord(0);
    PC := 362;
    D.Enter(6,D.Frame^);
    Exit;
  B362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 364;
    D.Enter(6,D.Frame^);
    Exit;
  B364:
    D.ReturnFrame();
    Exit;
  B365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(383); goto B383 end else begin D.Step(370); goto B370 end;
  B370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(255);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(383); goto B383 end else begin D.Step(377); goto B377 end;
  B377:
    D.ResultWord(1);
    PC := 379;
    D.Enter(6,D.Frame^);
    Exit;
  B379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 382;
    D.Enter(6,D.Frame^);
    Exit;
  B382:
    D.ReturnFrame();
    Exit;
  B383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(400); goto B400 end else begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 65535);
    if v2=0 then begin D.Step(400); goto B400 end else begin D.Step(395); goto B395 end;
  B395:
    D.ResultWord(2);
    PC := 397;
    D.Enter(6,D.Frame^);
    Exit;
  B397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 399;
    D.Enter(7,D.Frame^);
    Exit;
  B399:
    D.ReturnFrame();
    Exit;
  B400:
    D.ResultWord(3);
    PC := 402;
    D.Enter(6,D.Frame^);
    Exit;
  B402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 404;
    D.Enter(8,D.Frame^);
    Exit;
  B404:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B405, B411, B416, B423, B429, B434, B436;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      405: goto B405;
      411: goto B411;
      416: goto B416;
      423: goto B423;
      429: goto B429;
      434: goto B434;
      436: goto B436;
    else D.Trap('invalid continuation') end;
  B405:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(434); goto B434 end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(434); goto B434 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 429;
    D.Enter(6,D.Frame^);
    Exit;
  B429:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(411); goto B411 end;
  B434:
    D.ResultWord(0);
    PC := 436;
    D.Enter(6,D.Frame^);
    Exit;
  B436:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B437, B480;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      437: goto B437;
      480: goto B480;
    else D.Trap('invalid continuation') end;
  B437:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 1297699839;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := 5;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+2)] := 20;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v12)+5)] := 19;
    v13 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v13)+6)] := 20;
    v14 := D.Words[D.Global(2)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Store(v15);
    v16 := D.Words[D.Global(2)];
    D.ResultWord(v16);
    PC := 480;
    D.IndirectCall();
    Exit;
  B480:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B481, B492, B496, B505, B511, B520;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      481: goto B481;
      492: goto B492;
      496: goto B496;
      505: goto B505;
      511: goto B511;
      520: goto B520;
    else D.Trap('invalid continuation') end;
  B481:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(2),5);
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Global(5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 492;
    D.IndirectCall();
    Exit;
  B492:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 496;
    D.Enter(9,D.Frame^);
    Exit;
  B496:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(520); goto B520 end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 511;
    D.Enter(6,D.Frame^);
    Exit;
  B511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(505); goto B505 end else begin D.Step(520); goto B520 end;
  B520:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B521, B534, B537, B540, B548, B552, B557, B561, B563, B566;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      521: goto B521;
      534: goto B534;
      537: goto B537;
      540: goto B540;
      548: goto B548;
      552: goto B552;
      557: goto B557;
      561: goto B561;
      563: goto B563;
      566: goto B566;
    else D.Trap('invalid continuation') end;
  B521:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4 <> 7);
    if v5=0 then begin D.Step(537); goto B537 end else begin D.Step(534); goto B534 end;
  B534:
    D.Trap('TRAP 72');
    Exit;
  B537:
    D.ResultWord(80);
    PC := 540;
    D.Enter(6,D.Frame^);
    Exit;
  B540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 548;
    D.Invoke(D.Target(7),2);
    Exit;
  B548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 552;
    D.Enter(10,D.Frame^);
    Exit;
  B552:
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 557;
    D.Enter(10,D.Frame^);
    Exit;
  B557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    PC := 561;
    D.Enter(9,D.Frame^);
    Exit;
  B561:
    D.ResultWord(0);
    PC := 563;
    D.Enter(6,D.Frame^);
    Exit;
  B563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 566;
    D.Enter(12,D.Frame^);
    Exit;
  B566:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B567, B581, B585, B587, B600, B605, B610, B613, B618, B623, B638, B643, B646, B651, B653, B657, B659, B661, B666, B668, B670, B675, B677, B679, B682, B686, B690, B695, B698, B703;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      567: goto B567;
      581: goto B581;
      585: goto B585;
      587: goto B587;
      600: goto B600;
      605: goto B605;
      610: goto B610;
      613: goto B613;
      618: goto B618;
      623: goto B623;
      638: goto B638;
      643: goto B643;
      646: goto B646;
      651: goto B651;
      653: goto B653;
      657: goto B657;
      659: goto B659;
      661: goto B661;
      666: goto B666;
      668: goto B668;
      670: goto B670;
      675: goto B675;
      677: goto B677;
      679: goto B679;
      682: goto B682;
      686: goto B686;
      690: goto B690;
      695: goto B695;
      698: goto B698;
      703: goto B703;
    else D.Trap('invalid continuation') end;
  B567:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Global(8)] := 32;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    D.Words[D.Global(9)] := v2;
    if v2=0 then begin D.Step(585); goto B585 end else begin D.Step(581); goto B581 end;
  B581:
    D.Words[D.Check(D.Frame^+9)] := 5;
    begin D.Step(587); goto B587 end;
  B585:
    D.Words[D.Check(D.Frame^+9)] := 6;
    begin D.Step(587); goto B587 end;
  B587:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    v2 := D.Global(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Token(7,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 600;
    D.IndirectCall();
    Exit;
  B600:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(610); goto B610 end else begin D.Step(605); goto B605 end;
  B605:
    D.Words[D.ExternalAddress(D.Target(7),4)] := 1;
    D.ReturnFrame();
    Exit;
  B610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 613;
    D.Enter(11,D.Frame^);
    Exit;
  B613:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(623); goto B623 end else begin D.Step(618); goto B618 end;
  B618:
    D.Words[D.ExternalAddress(D.Target(7),4)] := 1;
    D.ReturnFrame();
    Exit;
  B623:
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(256);
    D.ResultWord(1);
    PC := 638;
    D.Invoke(D.Target(6),10);
    Exit;
  B638:
    D.Words[D.Global(7)] := 0;
    D.ResultWord(80);
    PC := 643;
    D.Enter(6,D.Frame^);
    Exit;
  B643:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 646;
    D.Enter(10,D.Frame^);
    Exit;
  B646:
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 651;
    D.Enter(10,D.Frame^);
    Exit;
  B651:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 653;
    D.Enter(9,D.Frame^);
    Exit;
  B653:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(661); goto B661 end else begin D.Step(657); goto B657 end;
  B657:
    D.ResultWord(0);
    PC := 659;
    D.Enter(6,D.Frame^);
    Exit;
  B659:
    begin D.Step(682); goto B682 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(670); goto B670 end else begin D.Step(666); goto B666 end;
  B666:
    D.ResultWord(1);
    PC := 668;
    D.Enter(6,D.Frame^);
    Exit;
  B668:
    begin D.Step(682); goto B682 end;
  B670:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(679); goto B679 end else begin D.Step(675); goto B675 end;
  B675:
    D.ResultWord(2);
    PC := 677;
    D.Enter(6,D.Frame^);
    Exit;
  B677:
    begin D.Step(682); goto B682 end;
  B679:
    D.Trap('TRAP 72');
    Exit;
  B682:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 686;
    D.Enter(12,D.Frame^);
    Exit;
  B686:
    v1 := D.ExternalWord(D.Target(1),6);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(690); goto B690 end;
  B690:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(703); goto B703 end else begin D.Step(695); goto B695 end;
  B695:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 698;
    D.Enter(13,D.Frame^);
    Exit;
  B698:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(690); goto B690 end;
  B703:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B704, B709, B712, B714, B719, B722, B724, B727, B732, B733, B740, B749;
  var v1, v2: LongInt;
  begin
    case PC of
      704: goto B704;
      709: goto B709;
      712: goto B712;
      714: goto B714;
      719: goto B719;
      722: goto B722;
      724: goto B724;
      727: goto B727;
      732: goto B732;
      733: goto B733;
      740: goto B740;
      749: goto B749;
    else D.Trap('invalid continuation') end;
  B704:
    v1 := D.ExternalWord(D.Target(7),4);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(712); goto B712 end end else begin D.Step(709); goto B709 end;
  B709:
    v1 := D.ExternalWord(D.Target(7),11);
    D.ResultWord(v1);
    begin D.Step(712); goto B712 end;
  B712:
    v1 := D.Argument();
    if v1=0 then begin D.Step(719); goto B719 end else begin D.Step(714); goto B714 end;
  B714:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(733); goto B733 end;
  B719:
    D.ResultWord(86);
    PC := 722;
    D.Enter(6,D.Frame^);
    Exit;
  B722:
    D.ResultWord(2147483520);
    PC := 724;
    D.Enter(12,D.Frame^);
    Exit;
  B724:
    D.ResultWord(253);
    PC := 727;
    D.Enter(6,D.Frame^);
    Exit;
  B727:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(733); goto B733 end else begin D.Step(732); goto B732 end;
  B732:
    PC := 733;
    D.Enter(5,D.Frame^);
    Exit;
  B733:
    v1 := D.ExternalWord(D.Target(6),3);
    D.Store(v1);
    v2 := D.Global(2);
    D.ResultWord(v2);
    PC := 740;
    D.IndirectCall();
    Exit;
  B740:
    v1 := D.Global(3);
    v2 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 749;
    D.Invoke(D.Target(6),10);
    Exit;
  B749:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B750, B759, B764;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      750: goto B750;
      759: goto B759;
      764: goto B764;
    else D.Trap('invalid continuation') end;
  B750:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 759;
    D.Invoke(D.Target(7),2);
    Exit;
  B759:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 764;
    D.Enter(10,D.Frame^);
    Exit;
  B764:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B765, B775, B779, B784, B788, B793, B797;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      765: goto B765;
      775: goto B775;
      779: goto B779;
      784: goto B784;
      788: goto B788;
      793: goto B793;
      797: goto B797;
    else D.Trap('invalid continuation') end;
  B765:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(779); goto B779 end else begin D.Step(775); goto B775 end;
  B775:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(779); goto B779 end;
  B779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(788); goto B788 end else begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 1);
    begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(797); goto B797 end else begin D.Step(793); goto B793 end;
  B793:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B799, B806, B811, B817, B823, B825, B830, B833, B838, B842, B848, B849, B852, B857;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      799: goto B799;
      806: goto B806;
      811: goto B811;
      817: goto B817;
      823: goto B823;
      825: goto B825;
      830: goto B830;
      833: goto B833;
      838: goto B838;
      842: goto B842;
      848: goto B848;
      849: goto B849;
      852: goto B852;
      857: goto B857;
    else D.Trap('invalid continuation') end;
  B799:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(823); goto B823 end else begin D.Step(811); goto B811 end;
  B811:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 817;
    D.Enter(19,v4);
    Exit;
  B817:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(806); goto B806 end;
  B823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(857); goto B857 end else begin D.Step(830); goto B830 end;
  B830:
    D.ResultWord(64);
    PC := 833;
    D.Enter(6,D.Frame^);
    Exit;
  B833:
    v1 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 838;
    D.Enter(10,D.Frame^);
    Exit;
  B838:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 842;
    D.Enter(9,D.Frame^);
    Exit;
  B842:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 848;
    D.Enter(18,v4);
    Exit;
  B848:
    PC := 849;
    D.Enter(9,D.Frame^);
    Exit;
  B849:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 852;
    D.Enter(12,D.Frame^);
    Exit;
  B852:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(825); goto B825 end;
  B857:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B858, B865, B870, B876, B882, B884, B889, B892, B898, B902, B905, B910;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      858: goto B858;
      865: goto B865;
      870: goto B870;
      876: goto B876;
      882: goto B882;
      884: goto B884;
      889: goto B889;
      892: goto B892;
      898: goto B898;
      902: goto B902;
      905: goto B905;
      910: goto B910;
    else D.Trap('invalid continuation') end;
  B858:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(865); goto B865 end;
  B865:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(882); goto B882 end else begin D.Step(870); goto B870 end;
  B870:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 876;
    D.Enter(19,v4);
    Exit;
  B876:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(865); goto B865 end;
  B882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(910); goto B910 end else begin D.Step(889); goto B889 end;
  B889:
    D.ResultWord(65);
    PC := 892;
    D.Enter(6,D.Frame^);
    Exit;
  B892:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 898;
    D.Enter(17,v4);
    Exit;
  B898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 902;
    D.Enter(9,D.Frame^);
    Exit;
  B902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 905;
    D.Enter(12,D.Frame^);
    Exit;
  B905:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(884); goto B884 end;
  B910:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B911, B916, B921, B924, B930, B932, B934, B937, B942;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      911: goto B911;
      916: goto B916;
      921: goto B921;
      924: goto B924;
      930: goto B930;
      932: goto B932;
      934: goto B934;
      937: goto B937;
      942: goto B942;
    else D.Trap('invalid continuation') end;
  B911:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(916); goto B916 end;
  B916:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(942); goto B942 end else begin D.Step(921); goto B921 end;
  B921:
    D.ResultWord(51);
    PC := 924;
    D.Enter(6,D.Frame^);
    Exit;
  B924:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 930;
    D.Enter(17,v4);
    Exit;
  B930:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 932;
    D.Enter(9,D.Frame^);
    Exit;
  B932:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 934;
    D.Enter(9,D.Frame^);
    Exit;
  B934:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 937;
    D.Enter(12,D.Frame^);
    Exit;
  B937:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(916); goto B916 end;
  B942:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B943, B956, B959, B968, B971, B974, B977, B979, B984, B992, B995, B998, B1001, B1003, B1009, B1012, B1014, B1019, B1025, B1034, B1037, B1040, B1042, B1044, B1047, B1049, B1053, B1056, B1058, B1063, B1068, B1071, B1073, B1075, B1080, B1084, B1086, B1089, B1091, B1096, B1100, B1102, B1105, B1107, B1112, B1121, B1124, B1127, B1129, B1131, B1136, B1145, B1148, B1151, B1153, B1155, B1157, B1162, B1166, B1168, B1171, B1173, B1176, B1178, B1182, B1188, B1191, B1197, B1199, B1203, B1215, B1221, B1225, B1229, B1236;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      943: goto B943;
      956: goto B956;
      959: goto B959;
      968: goto B968;
      971: goto B971;
      974: goto B974;
      977: goto B977;
      979: goto B979;
      984: goto B984;
      992: goto B992;
      995: goto B995;
      998: goto B998;
      1001: goto B1001;
      1003: goto B1003;
      1009: goto B1009;
      1012: goto B1012;
      1014: goto B1014;
      1019: goto B1019;
      1025: goto B1025;
      1034: goto B1034;
      1037: goto B1037;
      1040: goto B1040;
      1042: goto B1042;
      1044: goto B1044;
      1047: goto B1047;
      1049: goto B1049;
      1053: goto B1053;
      1056: goto B1056;
      1058: goto B1058;
      1063: goto B1063;
      1068: goto B1068;
      1071: goto B1071;
      1073: goto B1073;
      1075: goto B1075;
      1080: goto B1080;
      1084: goto B1084;
      1086: goto B1086;
      1089: goto B1089;
      1091: goto B1091;
      1096: goto B1096;
      1100: goto B1100;
      1102: goto B1102;
      1105: goto B1105;
      1107: goto B1107;
      1112: goto B1112;
      1121: goto B1121;
      1124: goto B1124;
      1127: goto B1127;
      1129: goto B1129;
      1131: goto B1131;
      1136: goto B1136;
      1145: goto B1145;
      1148: goto B1148;
      1151: goto B1151;
      1153: goto B1153;
      1155: goto B1155;
      1157: goto B1157;
      1162: goto B1162;
      1166: goto B1166;
      1168: goto B1168;
      1171: goto B1171;
      1173: goto B1173;
      1176: goto B1176;
      1178: goto B1178;
      1182: goto B1182;
      1188: goto B1188;
      1191: goto B1191;
      1197: goto B1197;
      1199: goto B1199;
      1203: goto B1203;
      1215: goto B1215;
      1221: goto B1221;
      1225: goto B1225;
      1229: goto B1229;
      1236: goto B1236;
    else D.Trap('invalid continuation') end;
  B943:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+6;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(959); goto B959 end else begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (9));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1178); goto B1178 end else begin D.Step(968); goto B968 end;
  B968:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B971:
    D.ResultWord(32);
    PC := 974;
    D.Enter(6,D.Frame^);
    Exit;
  B974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 977;
    D.Enter(12,D.Frame^);
    Exit;
  B977:
    begin D.Step(1182); goto B1182 end;
  B979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 984;
    D.Enter(21,D.Frame^);
    Exit;
  B984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 24);
    if v4=0 then begin D.Step(995); goto B995 end else begin D.Step(992); goto B992 end;
  B992:
    D.ResultWord(87);
    PC := 995;
    D.Enter(6,D.Frame^);
    Exit;
  B995:
    D.ResultWord(37);
    PC := 998;
    D.Enter(6,D.Frame^);
    Exit;
  B998:
    D.ResultWord(31);
    PC := 1001;
    D.Enter(9,D.Frame^);
    Exit;
  B1001:
    begin D.Step(1182); goto B1182 end;
  B1003:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1009;
    D.Invoke(D.Target(6),15);
    Exit;
  B1009:
    D.ResultWord(36);
    PC := 1012;
    D.Enter(6,D.Frame^);
    Exit;
  B1012:
    begin D.Step(1182); goto B1182 end;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1019;
    D.Enter(19,v3);
    Exit;
  B1019:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 1025;
    D.Enter(19,v4);
    Exit;
  B1025:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 21);
    if v5=0 then begin D.Step(1037); goto B1037 end else begin D.Step(1034); goto B1034 end;
  B1034:
    D.ResultWord(87);
    PC := 1037;
    D.Enter(6,D.Frame^);
    Exit;
  B1037:
    D.ResultWord(34);
    PC := 1040;
    D.Enter(6,D.Frame^);
    Exit;
  B1040:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1042;
    D.Enter(9,D.Frame^);
    Exit;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1044;
    D.Enter(9,D.Frame^);
    Exit;
  B1044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1047;
    D.Enter(12,D.Frame^);
    Exit;
  B1047:
    begin D.Step(1182); goto B1182 end;
  B1049:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1053;
    D.Enter(20,D.Frame^);
    Exit;
  B1053:
    D.ResultWord(39);
    PC := 1056;
    D.Enter(6,D.Frame^);
    Exit;
  B1056:
    begin D.Step(1182); goto B1182 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1063;
    D.Enter(19,v3);
    Exit;
  B1063:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 1068;
    D.Enter(20,D.Frame^);
    Exit;
  B1068:
    D.ResultWord(40);
    PC := 1071;
    D.Enter(6,D.Frame^);
    Exit;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1073;
    D.Enter(9,D.Frame^);
    Exit;
  B1073:
    begin D.Step(1182); goto B1182 end;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1080;
    D.Enter(19,v3);
    Exit;
  B1080:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(33);
    PC := 1084;
    D.Enter(6,D.Frame^);
    Exit;
  B1084:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1086;
    D.Enter(9,D.Frame^);
    Exit;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1089;
    D.Enter(12,D.Frame^);
    Exit;
  B1089:
    begin D.Step(1182); goto B1182 end;
  B1091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1096;
    D.Enter(19,v3);
    Exit;
  B1096:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(45);
    PC := 1100;
    D.Enter(6,D.Frame^);
    Exit;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1102;
    D.Enter(9,D.Frame^);
    Exit;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1105;
    D.Enter(12,D.Frame^);
    Exit;
  B1105:
    begin D.Step(1182); goto B1182 end;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1112;
    D.Enter(19,v3);
    Exit;
  B1112:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 23);
    if v5=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1121); goto B1121 end;
  B1121:
    D.ResultWord(87);
    PC := 1124;
    D.Enter(6,D.Frame^);
    Exit;
  B1124:
    D.ResultWord(35);
    PC := 1127;
    D.Enter(6,D.Frame^);
    Exit;
  B1127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1129;
    D.Enter(9,D.Frame^);
    Exit;
  B1129:
    begin D.Step(1182); goto B1182 end;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1136;
    D.Enter(19,v3);
    Exit;
  B1136:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 22);
    if v5=0 then begin D.Step(1148); goto B1148 end else begin D.Step(1145); goto B1145 end;
  B1145:
    D.ResultWord(87);
    PC := 1148;
    D.Enter(6,D.Frame^);
    Exit;
  B1148:
    D.ResultWord(43);
    PC := 1151;
    D.Enter(6,D.Frame^);
    Exit;
  B1151:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1153;
    D.Enter(9,D.Frame^);
    Exit;
  B1153:
    D.ResultWord(1);
    PC := 1155;
    D.Enter(9,D.Frame^);
    Exit;
  B1155:
    begin D.Step(1182); goto B1182 end;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1162;
    D.Enter(19,v3);
    Exit;
  B1162:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(38);
    PC := 1166;
    D.Enter(6,D.Frame^);
    Exit;
  B1166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1168;
    D.Enter(9,D.Frame^);
    Exit;
  B1168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1171;
    D.Enter(12,D.Frame^);
    Exit;
  B1171:
    begin D.Step(1182); goto B1182 end;
  B1173:
    D.ResultWord(41);
    PC := 1176;
    D.Enter(6,D.Frame^);
    Exit;
  B1176:
    begin D.Step(1182); goto B1182 end;
  B1178:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1203); goto B1203 end else begin D.Step(1188); goto B1188 end;
  B1188:
    D.ResultWord(54);
    PC := 1191;
    D.Enter(6,D.Frame^);
    Exit;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 1197;
    D.Enter(17,v4);
    Exit;
  B1197:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 1199;
    D.Enter(9,D.Frame^);
    Exit;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 1203;
    D.Enter(9,D.Frame^);
    Exit;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 9);
    if v6=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1221); goto B1221 end;
  B1221:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1229); goto B1229 end;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1229); goto B1229 end;
  B1229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1236;
    D.Enter(22,D.Frame^);
    Exit;
  B1236:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1240, B1254, B1257, B1262, B1266, B1271, B1273, B1276, B1279, B1280, B1285, B1289, B1294, B1296, B1301, B1302, B1305, B1306, B1312, B1313, B1318, B1322, B1327, B1329, B1332, B1335, B1336, B1339, B1344, B1347, B1348, B1351, B1352, B1353, B1356;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1240: goto B1240;
      1254: goto B1254;
      1257: goto B1257;
      1262: goto B1262;
      1266: goto B1266;
      1271: goto B1271;
      1273: goto B1273;
      1276: goto B1276;
      1279: goto B1279;
      1280: goto B1280;
      1285: goto B1285;
      1289: goto B1289;
      1294: goto B1294;
      1296: goto B1296;
      1301: goto B1301;
      1302: goto B1302;
      1305: goto B1305;
      1306: goto B1306;
      1312: goto B1312;
      1313: goto B1313;
      1318: goto B1318;
      1322: goto B1322;
      1327: goto B1327;
      1329: goto B1329;
      1332: goto B1332;
      1335: goto B1335;
      1336: goto B1336;
      1339: goto B1339;
      1344: goto B1344;
      1347: goto B1347;
      1348: goto B1348;
      1351: goto B1351;
      1352: goto B1352;
      1353: goto B1353;
      1356: goto B1356;
    else D.Trap('invalid continuation') end;
  B1240:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+18;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord((v4>=0) and (v4<=7));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1262;
    D.Enter(19,v3);
    Exit;
  B1262:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(48);
    PC := 1266;
    D.Enter(6,D.Frame^);
    Exit;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1271;
    D.Enter(17,v3);
    Exit;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1273;
    D.Enter(9,D.Frame^);
    Exit;
  B1273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1276;
    D.Enter(9,D.Frame^);
    Exit;
  B1276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1279;
    D.Enter(12,D.Frame^);
    Exit;
  B1279:
    D.ReturnFrame();
    Exit;
  B1280:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1285;
    D.Enter(19,v3);
    Exit;
  B1285:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(52);
    PC := 1289;
    D.Enter(6,D.Frame^);
    Exit;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1294;
    D.Enter(17,v3);
    Exit;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1296;
    D.Enter(9,D.Frame^);
    Exit;
  B1296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1301;
    D.Enter(18,v3);
    Exit;
  B1301:
    PC := 1302;
    D.Enter(9,D.Frame^);
    Exit;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1305;
    D.Enter(12,D.Frame^);
    Exit;
  B1305:
    D.ReturnFrame();
    Exit;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    if v3=0 then begin D.Step(1313); goto B1313 end else begin D.Step(1312); goto B1312 end;
  B1312:
    D.ReturnFrame();
    Exit;
  B1313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1318;
    D.Enter(19,v3);
    Exit;
  B1318:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(53);
    PC := 1322;
    D.Enter(6,D.Frame^);
    Exit;
  B1322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1327;
    D.Enter(17,v3);
    Exit;
  B1327:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1329;
    D.Enter(9,D.Frame^);
    Exit;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1332;
    D.Enter(9,D.Frame^);
    Exit;
  B1332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1335;
    D.Enter(12,D.Frame^);
    Exit;
  B1335:
    D.ReturnFrame();
    Exit;
  B1336:
    D.ResultWord(55);
    PC := 1339;
    D.Enter(6,D.Frame^);
    Exit;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1344;
    D.Enter(17,v3);
    Exit;
  B1344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1347;
    D.Enter(9,D.Frame^);
    Exit;
  B1347:
    D.ReturnFrame();
    Exit;
  B1348:
    D.Trap('TRAP 72');
    Exit;
  B1351:
    D.ReturnFrame();
    Exit;
  B1352:
    v1 := D.Argument();
    begin D.Step(1353); goto B1353 end;
  B1353:
    D.Trap('TRAP 72');
    Exit;
  B1356:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1357, B1375, B1376, B1381, B1385, B1389, B1394, B1401, B1410, B1416, B1421, B1426, B1430, B1435, B1441, B1448, B1452, B1460, B1463, B1467, B1469, B1472, B1477, B1481, B1486, B1492, B1499, B1502, B1507, B1513, B1515, B1519, B1523, B1526, B1528, B1530, B1535, B1541, B1544, B1546, B1552, B1555, B1557, B1560, B1563;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1357: goto B1357;
      1375: goto B1375;
      1376: goto B1376;
      1381: goto B1381;
      1385: goto B1385;
      1389: goto B1389;
      1394: goto B1394;
      1401: goto B1401;
      1410: goto B1410;
      1416: goto B1416;
      1421: goto B1421;
      1426: goto B1426;
      1430: goto B1430;
      1435: goto B1435;
      1441: goto B1441;
      1448: goto B1448;
      1452: goto B1452;
      1460: goto B1460;
      1463: goto B1463;
      1467: goto B1467;
      1469: goto B1469;
      1472: goto B1472;
      1477: goto B1477;
      1481: goto B1481;
      1486: goto B1486;
      1492: goto B1492;
      1499: goto B1499;
      1502: goto B1502;
      1507: goto B1507;
      1513: goto B1513;
      1515: goto B1515;
      1519: goto B1519;
      1523: goto B1523;
      1526: goto B1526;
      1528: goto B1528;
      1530: goto B1530;
      1535: goto B1535;
      1541: goto B1541;
      1544: goto B1544;
      1546: goto B1546;
      1552: goto B1552;
      1555: goto B1555;
      1557: goto B1557;
      1560: goto B1560;
      1563: goto B1563;
    else D.Trap('invalid continuation') end;
  B1357:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.ExternalWord(D.Target(7),11);
    if v3=0 then begin D.Step(1376); goto B1376 end else begin D.Step(1375); goto B1375 end;
  B1375:
    D.ReturnFrame();
    Exit;
  B1376:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1381;
    D.Invoke(D.Target(6),13);
    Exit;
  B1381:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1426); goto B1426 end else begin D.Step(1385); goto B1385 end;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1389); goto B1389 end;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1426); goto B1426 end else begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(160) shr (v2 and 31)));
    if v3=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1401); goto B1401 end;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and (288);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1416); goto B1416 end;
  B1416:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1421;
    D.Enter(16,D.Frame^);
    Exit;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1389); goto B1389 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1430); goto B1430 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1477); goto B1477 end else begin D.Step(1435); goto B1435 end;
  B1435:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1441); goto B1441 end;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(8)<32) and Odd(Cardinal(v2) shr (8 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1448); goto B1448 end;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1452;
    D.Enter(19,D.Frame^);
    Exit;
  B1452:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1460); goto B1460 end;
  B1460:
    D.ResultWord(54);
    PC := 1463;
    D.Enter(6,D.Frame^);
    Exit;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1467;
    D.Enter(17,D.Frame^);
    Exit;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1469;
    D.Enter(9,D.Frame^);
    Exit;
  B1469:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1472;
    D.Enter(9,D.Frame^);
    Exit;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1430); goto B1430 end;
  B1477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1481); goto B1481 end;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1486); goto B1486 end;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(1502); goto B1502 end else begin D.Step(1492); goto B1492 end;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(8)<32) and Odd(Cardinal(v2) shr (8 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1502); goto B1502 end else begin D.Step(1499); goto B1499 end;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1502;
    D.Enter(23,D.Frame^);
    Exit;
  B1502:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1481); goto B1481 end;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1513;
    D.Invoke(D.Target(6),16);
    Exit;
  B1513:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1530); goto B1530 end else begin D.Step(1515); goto B1515 end;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1519;
    D.Enter(19,D.Frame^);
    Exit;
  B1519:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ResultWord(42);
    PC := 1523;
    D.Enter(6,D.Frame^);
    Exit;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1526;
    D.Enter(9,D.Frame^);
    Exit;
  B1526:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1528;
    D.Enter(9,D.Frame^);
    Exit;
  B1528:
    begin D.Step(1507); goto B1507 end;
  B1530:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1535;
    D.Invoke(D.Target(6),14);
    Exit;
  B1535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(1546); goto B1546 end else begin D.Step(1541); goto B1541 end;
  B1541:
    D.ResultWord(85);
    PC := 1544;
    D.Enter(6,D.Frame^);
    Exit;
  B1544:
    begin D.Step(1560); goto B1560 end;
  B1546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1557); goto B1557 end else begin D.Step(1552); goto B1552 end;
  B1552:
    D.ResultWord(84);
    PC := 1555;
    D.Enter(6,D.Frame^);
    Exit;
  B1555:
    begin D.Step(1560); goto B1560 end;
  B1557:
    D.Trap('TRAP 72');
    Exit;
  B1560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1563;
    D.Enter(9,D.Frame^);
    Exit;
  B1563:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1564, B1588, B1597, B1602, B1603;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1564: goto B1564;
      1588: goto B1588;
      1597: goto B1597;
      1602: goto B1602;
      1603: goto B1603;
    else D.Trap('invalid continuation') end;
  B1564:
    D.SaveValues();
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Global(5);
    v3 := D.Global(6);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(255);
    PC := 1588;
    D.Invoke(D.Target(7),2);
    Exit;
  B1588:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1597;
    D.Enter(14,D.Frame^);
    Exit;
  B1597:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1602;
    D.Enter(16,D.Frame^);
    Exit;
  B1602:
    PC := 1603;
    D.Enter(15,D.Frame^);
    Exit;
  B1603:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1604;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1604: goto B1604;
    else D.Trap('invalid continuation') end;
  B1604:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Global(7);
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1616;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1616: goto B1616;
    else D.Trap('invalid continuation') end;
  B1616:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1627;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1627: goto B1627;
    else D.Trap('invalid continuation') end;
  B1627:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Global(7)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Global(4)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v9)];
    v12 := LongInt(RolDWord(Cardinal(v11),8 and 31));
    v13 := LongInt(Int64(v6) + (v12));
    D.Words[D.Check(Int64(v2)+0)] := v13;
    v14 := D.Global(7);
    Inc(D.Words[D.Check(v14)],2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1650, B1657, B1661;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1650: goto B1650;
      1657: goto B1657;
      1661: goto B1661;
    else D.Trap('invalid continuation') end;
  B1650:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 1657;
    D.Enter(26,D.Frame^);
    Exit;
  B1657:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1661;
    D.Enter(26,D.Frame^);
    Exit;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(RolDWord(Cardinal(v3),16 and 31));
    v5 := v2 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1670, B1687, B1695, B1700, B1703, B1704, B1710, B1713, B1719, B1725, B1728, B1729, B1735, B1738, B1739, B1742;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1670: goto B1670;
      1687: goto B1687;
      1695: goto B1695;
      1700: goto B1700;
      1703: goto B1703;
      1704: goto B1704;
      1710: goto B1710;
      1713: goto B1713;
      1719: goto B1719;
      1725: goto B1725;
      1728: goto B1728;
      1729: goto B1729;
      1735: goto B1735;
      1738: goto B1738;
      1739: goto B1739;
      1742: goto B1742;
    else D.Trap('invalid continuation') end;
  B1670:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Global(7);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 >= 8);
    if v10=0 then begin D.Step(1695); goto B1695 end else begin D.Step(1687); goto B1687 end;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (128));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1704); goto B1704 end else begin D.Step(1700); goto B1700 end;
  B1700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1703;
    D.Enter(24,D.Frame^);
    Exit;
  B1703:
    D.ReturnFrame();
    Exit;
  B1704:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1719); goto B1719 end else begin D.Step(1710); goto B1710 end;
  B1710:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1713;
    D.Enter(24,D.Frame^);
    Exit;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1725); goto B1725 end;
  B1725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1728;
    D.Enter(26,D.Frame^);
    Exit;
  B1728:
    D.ReturnFrame();
    Exit;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1739); goto B1739 end else begin D.Step(1735); goto B1735 end;
  B1735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1738;
    D.Enter(27,D.Frame^);
    Exit;
  B1738:
    D.ReturnFrame();
    Exit;
  B1739:
    D.Trap('TRAP 72');
    Exit;
  B1742:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1743, B1758, B1763, B1766, B1786, B1789, B1792;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1743: goto B1743;
      1758: goto B1758;
      1763: goto B1763;
      1766: goto B1766;
      1786: goto B1786;
      1789: goto B1789;
      1792: goto B1792;
    else D.Trap('invalid continuation') end;
  B1743:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Global(7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1758); goto B1758 end;
  B1758:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1786); goto B1786 end else begin D.Step(1763); goto B1763 end;
  B1763:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1786); goto B1786 end else begin D.Step(1766); goto B1766 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Global(4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Global(7);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(1758); goto B1758 end;
  B1786:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1792); goto B1792 end else begin D.Step(1789); goto B1789 end;
  B1789:
    D.Trap('TRAP 72');
    Exit;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1799, B1812, B1829;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1799: goto B1799;
      1812: goto B1812;
      1829: goto B1829;
    else D.Trap('invalid continuation') end;
  B1799:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1829); goto B1829 end else begin D.Step(1812); goto B1812 end;
  B1812:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1812); goto B1812 end else begin D.Step(1829); goto B1829 end;
  B1829:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1830, B1838, B1854, B1857, B1869, B1872;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1830: goto B1830;
      1838: goto B1838;
      1854: goto B1854;
      1857: goto B1857;
      1869: goto B1869;
      1872: goto B1872;
    else D.Trap('invalid continuation') end;
  B1830:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1857); goto B1857 end else begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Check(Int64(v7)+128);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 1854;
    D.Invoke(D.Target(6),10);
    Exit;
  B1854:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1857;
    D.Enter(31,v1);
    Exit;
  B1857:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v2)+(v4))];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(1872); goto B1872 end else begin D.Step(1869); goto B1869 end;
  B1869:
    D.Trap('TRAP 72');
    Exit;
  B1872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    if (v7<0) or (v7>v9) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+(v7))] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := LongInt(Int64(v11) + (12));
    Inc(D.Words[D.Check(v12)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1890, B1897, B1912, B1915;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1890: goto B1890;
      1897: goto B1897;
      1912: goto B1912;
      1915: goto B1915;
    else D.Trap('invalid continuation') end;
  B1890:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    PC := 1897;
    D.Enter(28,D.Frame^);
    Exit;
  B1897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(1915); goto B1915 end else begin D.Step(1912); goto B1912 end;
  B1912:
    D.Trap('TRAP 72');
    Exit;
  B1915:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B1916, B1941, B1951, B1968, B1985, B1995, B2012;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45: LongInt;
  begin
    case PC of
      1916: goto B1916;
      1941: goto B1941;
      1951: goto B1951;
      1968: goto B1968;
      1985: goto B1985;
      1995: goto B1995;
      2012: goto B2012;
    else D.Trap('invalid continuation') end;
  B1916:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 32;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+9)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(32);
    D.ResultWord(4);
    PC := 1941;
    D.Invoke(D.Target(6),10);
    Exit;
  B1941:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1968); goto B1968 end else begin D.Step(1951); goto B1951 end;
  B1951:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1951); goto B1951 end else begin D.Step(1968); goto B1968 end;
  B1968:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(256);
    D.ResultWord(4);
    PC := 1985;
    D.Invoke(D.Target(6),10);
    Exit;
  B1985:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2012); goto B2012 end else begin D.Step(1995); goto B1995 end;
  B1995:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1995); goto B1995 end else begin D.Step(2012); goto B2012 end;
  B2012:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (1<0) or (1>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(1),15);
    D.Words[D.Check(Int64(v2)+(1))] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    if (2<0) or (2>v9) then D.Trap('range');
    v10 := D.ExternalWord(D.Target(1),16);
    D.Words[D.Check(Int64(v7)+(2))] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+10)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+11)];
    if (3<0) or (3>v14) then D.Trap('range');
    v15 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v12)+(3))] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+10)];
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+11)];
    if (4<0) or (4>v19) then D.Trap('range');
    v20 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v17)+(4))] := v20;
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+10)];
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := D.Words[D.Check(Int64(v23)+11)];
    if (5<0) or (5>v24) then D.Trap('range');
    v25 := D.ExternalWord(D.Target(1),12);
    D.Words[D.Check(Int64(v22)+(5))] := v25;
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := D.Words[D.Check(Int64(v26)+10)];
    v28 := D.Words[D.Check(D.Frame^)];
    v29 := D.Words[D.Check(Int64(v28)+11)];
    if (6<0) or (6>v29) then D.Trap('range');
    v30 := D.ExternalWord(D.Target(1),10);
    D.Words[D.Check(Int64(v27)+(6))] := v30;
    v31 := D.Words[D.Check(D.Frame^)];
    v32 := D.Words[D.Check(Int64(v31)+10)];
    v33 := D.Words[D.Check(D.Frame^)];
    v34 := D.Words[D.Check(Int64(v33)+11)];
    if (7<0) or (7>v34) then D.Trap('range');
    v35 := D.ExternalWord(D.Target(1),13);
    D.Words[D.Check(Int64(v32)+(7))] := v35;
    v36 := D.Words[D.Check(D.Frame^)];
    v37 := D.Words[D.Check(Int64(v36)+10)];
    v38 := D.Words[D.Check(D.Frame^)];
    v39 := D.Words[D.Check(Int64(v38)+11)];
    if (8<0) or (8>v39) then D.Trap('range');
    v40 := D.ExternalWord(D.Target(1),14);
    D.Words[D.Check(Int64(v37)+(8))] := v40;
    v41 := D.Words[D.Check(D.Frame^)];
    v42 := D.Words[D.Check(Int64(v41)+10)];
    v43 := D.Words[D.Check(D.Frame^)];
    v44 := D.Words[D.Check(Int64(v43)+11)];
    if (9<0) or (9>v44) then D.Trap('range');
    v45 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Check(Int64(v42)+(9))] := v45;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2103, B2109, B2116;
  var v1, v2: LongInt;
  begin
    case PC of
      2103: goto B2103;
      2109: goto B2109;
      2116: goto B2116;
    else D.Trap('invalid continuation') end;
  B2103:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2109;
    D.Enter(29,D.Frame^);
    Exit;
  B2109:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2116;
    D.Invoke(D.Target(7),1);
    Exit;
  B2116:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2117, B2122, B2127, B2138, B2140;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2117: goto B2117;
      2122: goto B2122;
      2127: goto B2127;
      2138: goto B2138;
      2140: goto B2140;
    else D.Trap('invalid continuation') end;
  B2117:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(2122); goto B2122 end;
  B2122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2140); goto B2140 end else begin D.Step(2127); goto B2127 end;
  B2127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(10);
    PC := 2138;
    D.Invoke(D.Target(6),9);
    Exit;
  B2138:
    begin D.Step(2122); goto B2122 end;
  B2140:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2141, B2146, B2151, B2160, B2166, B2168;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2141: goto B2141;
      2146: goto B2146;
      2151: goto B2151;
      2160: goto B2160;
      2166: goto B2166;
      2168: goto B2168;
    else D.Trap('invalid continuation') end;
  B2141:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(2146); goto B2146 end;
  B2146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2168); goto B2168 end else begin D.Step(2151); goto B2151 end;
  B2151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 2160;
    D.Invoke(D.Target(1),8);
    Exit;
  B2160:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2166;
    D.Invoke(D.Target(6),9);
    Exit;
  B2166:
    begin D.Step(2146); goto B2146 end;
  B2168:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2169, B2182, B2183, B2201, B2204, B2209, B2216, B2217, B2224, B2231, B2232, B2236, B2237, B2241, B2248, B2249, B2256, B2257, B2261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2169: goto B2169;
      2182: goto B2182;
      2183: goto B2183;
      2201: goto B2201;
      2204: goto B2204;
      2209: goto B2209;
      2216: goto B2216;
      2217: goto B2217;
      2224: goto B2224;
      2231: goto B2231;
      2232: goto B2232;
      2236: goto B2236;
      2237: goto B2237;
      2241: goto B2241;
      2248: goto B2248;
      2249: goto B2249;
      2256: goto B2256;
      2257: goto B2257;
      2261: goto B2261;
    else D.Trap('invalid continuation') end;
  B2169:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+26;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2183); goto B2183 end else begin D.Step(2182); goto B2182 end;
  B2182:
    D.ReturnFrame();
    Exit;
  B2183:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v9) - (9));
    v11 := Ord((v10>=0) and (v10<=11));
    D.ResultWord(v10);
    if v11=0 then begin D.Step(2257); goto B2257 end else begin D.Step(2201); goto B2201 end;
  B2201:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 2209;
    D.Enter(38,D.Frame^);
    Exit;
  B2209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2216;
    D.Invoke(D.Target(6),9);
    Exit;
  B2216:
    D.ReturnFrame();
    Exit;
  B2217:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2224;
    D.Enter(36,v5);
    Exit;
  B2224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2231;
    D.Enter(36,v5);
    Exit;
  B2231:
    D.ReturnFrame();
    Exit;
  B2232:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2236;
    D.Enter(37,D.Frame^);
    Exit;
  B2236:
    D.ReturnFrame();
    Exit;
  B2237:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2241;
    D.Enter(37,D.Frame^);
    Exit;
  B2241:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2248;
    D.Enter(36,v5);
    Exit;
  B2248:
    D.ReturnFrame();
    Exit;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2256;
    D.Enter(36,v5);
    Exit;
  B2256:
    D.ReturnFrame();
    Exit;
  B2257:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B2261:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2262, B2283, B2286, B2296, B2298, B2306, B2309, B2318, B2326, B2331, B2333, B2343;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2262: goto B2262;
      2283: goto B2283;
      2286: goto B2286;
      2296: goto B2296;
      2298: goto B2298;
      2306: goto B2306;
      2309: goto B2309;
      2318: goto B2318;
      2326: goto B2326;
      2331: goto B2331;
      2333: goto B2333;
      2343: goto B2343;
    else D.Trap('invalid continuation') end;
  B2262:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(2286); goto B2286 end else begin D.Step(2283); goto B2283 end;
  B2283:
    D.Trap('TRAP 72');
    Exit;
  B2286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2296;
    D.Invoke(D.Target(1),11);
    Exit;
  B2296:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2333); goto B2333 end else begin D.Step(2298); goto B2298 end;
  B2298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(2309); goto B2309 end else begin D.Step(2306); goto B2306 end;
  B2306:
    D.Trap('TRAP 72');
    Exit;
  B2309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(298) shr (v3 and 31)));
    if v4=0 then begin D.Step(2331); goto B2331 end else begin D.Step(2318); goto B2318 end;
  B2318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2326;
    D.Enter(36,v6);
    Exit;
  B2326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2331;
    D.Invoke(D.Target(6),9);
    Exit;
  B2331:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2333:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2343;
    D.Invoke(D.Target(1),7);
    Exit;
  B2343:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2345, B2361, B2380, B2391, B2402;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2345: goto B2345;
      2361: goto B2361;
      2380: goto B2380;
      2391: goto B2391;
      2402: goto B2402;
    else D.Trap('invalid continuation') end;
  B2345:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 32;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 >= 32);
    if v4=0 then begin D.Step(2380); goto B2380 end else begin D.Step(2361); goto B2361 end;
  B2361:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(2361); goto B2361 end else begin D.Step(2380); goto B2380 end;
  B2380:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (11));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2391;
    D.Invoke(D.Target(6),10);
    Exit;
  B2391:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2402;
    D.Invoke(D.Target(6),10);
    Exit;
  B2402:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2403, B2409, B2414, B2418, B2423;
  var v1, v2: LongInt;
  begin
    case PC of
      2403: goto B2403;
      2409: goto B2409;
      2414: goto B2414;
      2418: goto B2418;
      2423: goto B2423;
    else D.Trap('invalid continuation') end;
  B2403:
    D.Reserve(2);
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2409;
    D.Enter(28,D.Frame^);
    Exit;
  B2409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2423); goto B2423 end else begin D.Step(2414); goto B2414 end;
  B2414:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2418;
    D.Enter(24,D.Frame^);
    Exit;
  B2418:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2409); goto B2409 end;
  B2423:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2424, B2434, B2443, B2454, B2458, B2473, B2477, B2481, B2484, B2493;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2424: goto B2424;
      2434: goto B2434;
      2443: goto B2443;
      2454: goto B2454;
      2458: goto B2458;
      2473: goto B2473;
      2477: goto B2477;
      2481: goto B2481;
      2484: goto B2484;
      2493: goto B2493;
    else D.Trap('invalid continuation') end;
  B2424:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 2434;
    D.Enter(28,D.Frame^);
    Exit;
  B2434:
    v1 := D.Global(5);
    v2 := D.Global(6);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2443;
    D.Invoke(D.Target(6),10);
    Exit;
  B2443:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2473); goto B2473 end else begin D.Step(2454); goto B2454 end;
  B2454:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2458;
    D.Enter(24,D.Frame^);
    Exit;
  B2458:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2454); goto B2454 end else begin D.Step(2473); goto B2473 end;
  B2473:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(2481); goto B2481 end else begin D.Step(2477); goto B2477 end;
  B2477:
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(2484); goto B2484 end;
  B2481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2484); goto B2484 end;
  B2484:
    v1 := D.ExternalWord(D.Target(2),6);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2493;
    D.IndirectCall();
    Exit;
  B2493:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B2494, B2520, B2529, B2546;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2494: goto B2494;
      2520: goto B2520;
      2529: goto B2529;
      2546: goto B2546;
    else D.Trap('invalid continuation') end;
  B2494:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 79;
    v5 := D.Pool()+38;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 2520;
    D.Invoke(D.Target(6),3);
    Exit;
  B2520:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    PC := 2529;
    D.Invoke(D.Target(6),4);
    Exit;
  B2529:
    v1 := D.Pool()+43;
    v2 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 2546;
    D.Invoke(D.Target(7),9);
    Exit;
  B2546:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2549, B2556, B2561, B2563, B2571, B2578, B2584, B2585, B2591, B2600, B2619, B2622, B2626, B2631, B2635, B2638, B2639, B2646, B2653, B2662, B2681, B2684, B2692, B2695, B2707, B2712, B2719, B2721, B2733, B2740, B2756;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2549: goto B2549;
      2556: goto B2556;
      2561: goto B2561;
      2563: goto B2563;
      2571: goto B2571;
      2578: goto B2578;
      2584: goto B2584;
      2585: goto B2585;
      2591: goto B2591;
      2600: goto B2600;
      2619: goto B2619;
      2622: goto B2622;
      2626: goto B2626;
      2631: goto B2631;
      2635: goto B2635;
      2638: goto B2638;
      2639: goto B2639;
      2646: goto B2646;
      2653: goto B2653;
      2662: goto B2662;
      2681: goto B2681;
      2684: goto B2684;
      2692: goto B2692;
      2695: goto B2695;
      2707: goto B2707;
      2712: goto B2712;
      2719: goto B2719;
      2721: goto B2721;
      2733: goto B2733;
      2740: goto B2740;
      2756: goto B2756;
    else D.Trap('invalid continuation') end;
  B2549:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2556;
    D.Enter(35,v1);
    Exit;
  B2556:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2561;
    D.Invoke(D.Target(1),17);
    Exit;
  B2561:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2563); goto B2563 end;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(69);
    PC := 2571;
    D.Invoke(D.Target(8),1);
    Exit;
  B2571:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(2585); goto B2585 end;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(2585); goto B2585 end else begin D.Step(2584); goto B2584 end;
  B2584:
    D.ReturnFrame();
    Exit;
  B2585:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2591;
    D.Enter(29,D.Frame^);
    Exit;
  B2591:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Pool()+2;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2622); goto B2622 end else begin D.Step(2600); goto B2600 end;
  B2600:
    v1 := D.Pool()+44;
    v2 := D.Reserve(1);
    D.ResultWord(34);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 2619;
    D.Invoke(D.Target(7),9);
    Exit;
  B2619:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2622:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2626;
    D.Enter(28,D.Frame^);
    Exit;
  B2626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2631;
    D.Invoke(D.Target(6),6);
    Exit;
  B2631:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    if v4=0 then begin D.Step(2639); goto B2639 end else begin D.Step(2635); goto B2635 end;
  B2635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2638;
    D.Enter(44,D.Frame^);
    Exit;
  B2638:
    D.ReturnFrame();
    Exit;
  B2639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2684); goto B2684 end else begin D.Step(2646); goto B2646 end;
  B2646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2684); goto B2684 end else begin D.Step(2653); goto B2653 end;
  B2653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 2662;
    D.Invoke(D.Target(7),2);
    Exit;
  B2662:
    v1 := D.Pool()+46;
    v2 := D.Reserve(1);
    D.ResultWord(35);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 2681;
    D.Invoke(D.Target(7),9);
    Exit;
  B2681:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    PC := 2692;
    D.Enter(24,D.Frame^);
    Exit;
  B2692:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2707); goto B2707 end else begin D.Step(2695); goto B2695 end;
  B2695:
    v1 := D.Pool()+47;
    v2 := -(1);
    D.ResultWord(33);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2707;
    D.Invoke(D.Target(7),9);
    Exit;
  B2707:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2721); goto B2721 end else begin D.Step(2712); goto B2712 end;
  B2712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2719;
    D.Enter(42,v5);
    Exit;
  B2719:
    begin D.Step(2733); goto B2733 end;
  B2721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(0))];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 2733;
    D.Enter(42,v8);
    Exit;
  B2733:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(2756); goto B2756 end else begin D.Step(2740); goto B2740 end;
  B2740:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Check(Int64(v7)+32);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 2756;
    D.Invoke(D.Target(6),10);
    Exit;
  B2756:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (9));
    Inc(D.Words[D.Check(v9)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B2770, B2784, B2787, B2792, B2795, B2800, B2803;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2770: goto B2770;
      2784: goto B2784;
      2787: goto B2787;
      2792: goto B2792;
      2795: goto B2795;
      2800: goto B2800;
      2803: goto B2803;
    else D.Trap('invalid continuation') end;
  B2770:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord((Cardinal(0)<32) and Odd(Cardinal(v5) shr (0 and 31)));
    if v6=0 then begin D.Step(2787); goto B2787 end else begin D.Step(2784); goto B2784 end;
  B2784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(2787); goto B2787 end;
  B2787:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(2795); goto B2795 end else begin D.Step(2792); goto B2792 end;
  B2792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 1);
    begin D.Step(2795); goto B2795 end;
  B2795:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(2803); goto B2803 end else begin D.Step(2800); goto B2800 end;
  B2800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(2803); goto B2803 end;
  B2803:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2804, B2853, B2868, B2888, B2892, B2895, B2900, B2911, B2921, B2923, B2927, B2933, B2937, B2944, B2959, B2961, B2965, B2971, B2975, B2982, B2997, B2999, B3003, B3007, B3014, B3018, B3022, B3030, B3035, B3043, B3064, B3066, B3070, B3075, B3079, B3083, B3091, B3096, B3104, B3112, B3116, B3120, B3127, B3131, B3135, B3143, B3148, B3156, B3165, B3169, B3173, B3181, B3184, B3188, B3193, B3197, B3204, B3219, B3222, B3228, B3231, B3241, B3245, B3254, B3258, B3265, B3268, B3272, B3278, B3284, B3287, B3297, B3299, B3307, B3312, B3316, B3322, B3328, B3331, B3341, B3343, B3351, B3355, B3362, B3373, B3379, B3383, B3387, B3396, B3400, B3404, B3411, B3415, B3418, B3421, B3436;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2804: goto B2804;
      2853: goto B2853;
      2868: goto B2868;
      2888: goto B2888;
      2892: goto B2892;
      2895: goto B2895;
      2900: goto B2900;
      2911: goto B2911;
      2921: goto B2921;
      2923: goto B2923;
      2927: goto B2927;
      2933: goto B2933;
      2937: goto B2937;
      2944: goto B2944;
      2959: goto B2959;
      2961: goto B2961;
      2965: goto B2965;
      2971: goto B2971;
      2975: goto B2975;
      2982: goto B2982;
      2997: goto B2997;
      2999: goto B2999;
      3003: goto B3003;
      3007: goto B3007;
      3014: goto B3014;
      3018: goto B3018;
      3022: goto B3022;
      3030: goto B3030;
      3035: goto B3035;
      3043: goto B3043;
      3064: goto B3064;
      3066: goto B3066;
      3070: goto B3070;
      3075: goto B3075;
      3079: goto B3079;
      3083: goto B3083;
      3091: goto B3091;
      3096: goto B3096;
      3104: goto B3104;
      3112: goto B3112;
      3116: goto B3116;
      3120: goto B3120;
      3127: goto B3127;
      3131: goto B3131;
      3135: goto B3135;
      3143: goto B3143;
      3148: goto B3148;
      3156: goto B3156;
      3165: goto B3165;
      3169: goto B3169;
      3173: goto B3173;
      3181: goto B3181;
      3184: goto B3184;
      3188: goto B3188;
      3193: goto B3193;
      3197: goto B3197;
      3204: goto B3204;
      3219: goto B3219;
      3222: goto B3222;
      3228: goto B3228;
      3231: goto B3231;
      3241: goto B3241;
      3245: goto B3245;
      3254: goto B3254;
      3258: goto B3258;
      3265: goto B3265;
      3268: goto B3268;
      3272: goto B3272;
      3278: goto B3278;
      3284: goto B3284;
      3287: goto B3287;
      3297: goto B3297;
      3299: goto B3299;
      3307: goto B3307;
      3312: goto B3312;
      3316: goto B3316;
      3322: goto B3322;
      3328: goto B3328;
      3331: goto B3331;
      3341: goto B3341;
      3343: goto B3343;
      3351: goto B3351;
      3355: goto B3355;
      3362: goto B3362;
      3373: goto B3373;
      3379: goto B3379;
      3383: goto B3383;
      3387: goto B3387;
      3396: goto B3396;
      3400: goto B3400;
      3404: goto B3404;
      3411: goto B3411;
      3415: goto B3415;
      3418: goto B3418;
      3421: goto B3421;
      3436: goto B3436;
    else D.Trap('invalid continuation') end;
  B2804:
    D.Reserve(26);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+50;
    D.Words[D.Check(D.Frame^+29)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+13)] := v7;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    D.Words[D.Check(D.Frame^+19)] := 2147483520;
    D.Words[D.Check(D.Frame^+24)] := 2147483520;
    D.Words[D.Check(D.Frame^+25)] := 2147483520;
    D.Words[D.Check(D.Frame^+26)] := 2147483520;
    D.Words[D.Check(D.Frame^+27)] := 2147483520;
    PC := 2853;
    D.Enter(34,D.Frame^);
    Exit;
  B2853:
    D.Words[D.Check(D.Frame^+24)] := 2147483520;
    D.Words[D.Check(D.Frame^+25)] := 2147483520;
    D.Words[D.Check(D.Frame^+26)] := 2147483520;
    D.Words[D.Check(D.Frame^+27)] := 2147483520;
    D.Words[D.Check(D.Frame^+28)] := 0;
    begin D.Step(2868); goto B2868 end;
  B2868:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Global(7);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(Int64(v6) - (32));
    v8 := Ord((v7>=0) and (v7<=55));
    D.ResultWord(v7);
    if v8=0 then begin PC := 4094; Exit end else begin D.Step(2888); goto B2888 end;
  B2888:
    v1 := D.Words[D.Check(D.Frame^+29)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2892:
    PC := 2895;
    D.Invoke(D.Target(1),29);
    Exit;
  B2895:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+24)] := v1;
    D.ResultWord(v1);
    PC := 2900;
    D.Enter(32,D.Frame^);
    Exit;
  B2900:
    D.Words[D.Check(D.Frame^+27)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 2911;
    D.Invoke(D.Target(8),1);
    Exit;
  B2911:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(0))];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 2921;
    D.Enter(42,D.Frame^);
    Exit;
  B2921:
    begin D.Step(2868); goto B2868 end;
  B2923:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 2927;
    D.Enter(33,D.Frame^);
    Exit;
  B2927:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2933;
    D.Invoke(D.Target(1),27);
    Exit;
  B2933:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 2937;
    D.Enter(32,D.Frame^);
    Exit;
  B2937:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 2944;
    D.Invoke(D.Target(8),1);
    Exit;
  B2944:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(0))];
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 2959;
    D.Enter(42,D.Frame^);
    Exit;
  B2959:
    begin D.Step(2868); goto B2868 end;
  B2961:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 2965;
    D.Enter(33,D.Frame^);
    Exit;
  B2965:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2971;
    D.Invoke(D.Target(1),27);
    Exit;
  B2971:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 2975;
    D.Enter(32,D.Frame^);
    Exit;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 2982;
    D.Invoke(D.Target(8),1);
    Exit;
  B2982:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(0))];
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 2997;
    D.Enter(42,D.Frame^);
    Exit;
  B2997:
    begin D.Step(2868); goto B2868 end;
  B2999:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3003;
    D.Enter(33,D.Frame^);
    Exit;
  B3003:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3007;
    D.Enter(33,D.Frame^);
    Exit;
  B3007:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3014;
    D.Invoke(D.Target(1),21);
    Exit;
  B3014:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 3018;
    D.Enter(32,D.Frame^);
    Exit;
  B3018:
    v1 := D.Words[D.Check(D.Frame^+28)];
    if v1=0 then begin D.Step(3035); goto B3035 end else begin D.Step(3022); goto B3022 end;
  B3022:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(21);
    PC := 3030;
    D.Invoke(D.Target(8),1);
    Exit;
  B3030:
    D.Words[D.Check(D.Frame^+28)] := 0;
    begin D.Step(3043); goto B3043 end;
  B3035:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(16);
    PC := 3043;
    D.Invoke(D.Target(8),1);
    Exit;
  B3043:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v7)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v14) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(0))];
    D.ResultWord(v12);
    D.ResultWord(v15);
    PC := 3064;
    D.Enter(42,D.Frame^);
    Exit;
  B3064:
    begin D.Step(2868); goto B2868 end;
  B3066:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3070;
    D.Enter(33,D.Frame^);
    Exit;
  B3070:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3075;
    D.Invoke(D.Target(1),24);
    Exit;
  B3075:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 3079;
    D.Enter(32,D.Frame^);
    Exit;
  B3079:
    v1 := D.Words[D.Check(D.Frame^+28)];
    if v1=0 then begin D.Step(3096); goto B3096 end else begin D.Step(3083); goto B3083 end;
  B3083:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(23);
    PC := 3091;
    D.Invoke(D.Target(8),1);
    Exit;
  B3091:
    D.Words[D.Check(D.Frame^+28)] := 0;
    begin D.Step(3104); goto B3104 end;
  B3096:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 3104;
    D.Invoke(D.Target(8),1);
    Exit;
  B3104:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    begin D.Step(2868); goto B2868 end;
  B3112:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3116;
    D.Enter(33,D.Frame^);
    Exit;
  B3116:
    v1 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    PC := 3120;
    D.Enter(28,D.Frame^);
    Exit;
  B3120:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3127;
    D.Invoke(D.Target(1),22);
    Exit;
  B3127:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 3131;
    D.Enter(32,D.Frame^);
    Exit;
  B3131:
    v1 := D.Words[D.Check(D.Frame^+28)];
    if v1=0 then begin D.Step(3148); goto B3148 end else begin D.Step(3135); goto B3135 end;
  B3135:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(22);
    PC := 3143;
    D.Invoke(D.Target(8),1);
    Exit;
  B3143:
    D.Words[D.Check(D.Frame^+28)] := 0;
    begin D.Step(3156); goto B3156 end;
  B3148:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(17);
    PC := 3156;
    D.Invoke(D.Target(8),1);
    Exit;
  B3156:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    begin D.Step(2868); goto B2868 end;
  B3165:
    D.ResultWord(0);
    PC := 3169;
    D.Invoke(D.Target(1),26);
    Exit;
  B3169:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 3173;
    D.Enter(32,D.Frame^);
    Exit;
  B3173:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(25);
    PC := 3181;
    D.Invoke(D.Target(8),1);
    Exit;
  B3181:
    begin D.Step(2868); goto B2868 end;
  B3184:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3188;
    D.Enter(33,D.Frame^);
    Exit;
  B3188:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3193;
    D.Invoke(D.Target(1),23);
    Exit;
  B3193:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 3197;
    D.Enter(32,D.Frame^);
    Exit;
  B3197:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 3204;
    D.Invoke(D.Target(8),1);
    Exit;
  B3204:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(0))];
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 3219;
    D.Enter(42,D.Frame^);
    Exit;
  B3219:
    begin D.Step(2868); goto B2868 end;
  B3222:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3241); goto B3241 end else begin D.Step(3228); goto B3228 end;
  B3228:
    PC := 3231;
    D.Invoke(D.Target(1),31);
    Exit;
  B3231:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+25)] := v1;
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 3241;
    D.Invoke(D.Target(8),1);
    Exit;
  B3241:
    v1 := D.Words[D.Check(D.Frame^+28)];
    if v1=0 then begin D.Step(3254); goto B3254 end else begin D.Step(3245); goto B3245 end;
  B3245:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+2)] := 24;
    D.Words[D.Check(D.Frame^+28)] := 0;
    begin D.Step(3254); goto B3254 end;
  B3254:
    v1 := D.Check(D.Frame^+22);
    D.ResultWord(v1);
    PC := 3258;
    D.Enter(28,D.Frame^);
    Exit;
  B3258:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(3268); goto B3268 end else begin D.Step(3265); goto B3265 end;
  B3265:
    D.Trap('TRAP 72');
    Exit;
  B3268:
    v1 := D.Words[D.Check(D.Frame^+25)];
    D.ResultWord(v1);
    PC := 3272;
    D.Enter(32,D.Frame^);
    Exit;
  B3272:
    D.Words[D.Check(D.Frame^+25)] := 2147483520;
    begin D.Step(2868); goto B2868 end;
  B3278:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3299); goto B3299 end else begin D.Step(3284); goto B3284 end;
  B3284:
    PC := 3287;
    D.Invoke(D.Target(1),33);
    Exit;
  B3287:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+26)] := v1;
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(26);
    PC := 3297;
    D.Invoke(D.Target(8),1);
    Exit;
  B3297:
    begin D.Step(3307); goto B3307 end;
  B3299:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 3307;
    D.Invoke(D.Target(8),18);
    Exit;
  B3307:
    v1 := D.Words[D.Check(D.Frame^+26)];
    D.ResultWord(v1);
    PC := 3312;
    D.Invoke(D.Target(1),35);
    Exit;
  B3312:
    v1 := D.Words[D.Check(D.Frame^+26)];
    D.ResultWord(v1);
    PC := 3316;
    D.Enter(32,D.Frame^);
    Exit;
  B3316:
    D.Words[D.Check(D.Frame^+26)] := 2147483520;
    begin D.Step(2868); goto B2868 end;
  B3322:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3343); goto B3343 end else begin D.Step(3328); goto B3328 end;
  B3328:
    PC := 3331;
    D.Invoke(D.Target(1),33);
    Exit;
  B3331:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+26)] := v1;
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(26);
    PC := 3341;
    D.Invoke(D.Target(8),1);
    Exit;
  B3341:
    begin D.Step(3351); goto B3351 end;
  B3343:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 3351;
    D.Invoke(D.Target(8),18);
    Exit;
  B3351:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3355;
    D.Enter(33,D.Frame^);
    Exit;
  B3355:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3362;
    D.Invoke(D.Target(1),36);
    Exit;
  B3362:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+26)];
    D.ResultWord(v5);
    PC := 3373;
    D.Enter(32,D.Frame^);
    Exit;
  B3373:
    D.Words[D.Check(D.Frame^+26)] := 2147483520;
    begin D.Step(2868); goto B2868 end;
  B3379:
    D.ResultWord(1);
    PC := 3383;
    D.Invoke(D.Target(1),28);
    Exit;
  B3383:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 3387;
    D.Enter(32,D.Frame^);
    Exit;
  B3387:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.ExternalWord(D.Target(1),15);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(2868); goto B2868 end;
  B3396:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3400;
    D.Enter(33,D.Frame^);
    Exit;
  B3400:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3404;
    D.Enter(33,D.Frame^);
    Exit;
  B3404:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3415); goto B3415 end end else begin D.Step(3411); goto B3411 end;
  B3411:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(3415); goto B3415 end;
  B3415:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3421); goto B3421 end else begin D.Step(3418); goto B3418 end;
  B3418:
    D.Trap('TRAP 72');
    Exit;
  B3421:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    begin D.Step(2868); goto B2868 end;
  B3436:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin PC := 3455; Exit end else begin PC := 3442; Exit end;
  end;
  procedure Routine30_1;
  label B3442, B3445, B3455, B3459, B3463, B3466, B3470, B3479, B3485, B3493, B3503, B3513, B3516, B3522, B3525, B3535, B3537, B3543, B3552, B3564, B3574, B3577, B3579, B3585, B3589, B3596, B3601, B3609, B3616, B3621, B3632, B3634, B3642, B3648, B3657, B3664, B3689, B3691, B3693, B3700, B3702, B3705, B3707, B3713, B3719, B3723, B3748, B3750, B3758, B3782, B3785, B3787, B3790, B3792, B3798, B3804, B3818, B3826, B3835, B3841, B3846, B3848, B3856, B3880, B3883, B3885, B3888, B3890, B3896, B3902, B3918, B3927, B3933, B3938, B3940, B3948, B3972, B3975, B3977, B3980, B3982, B3988, B3994, B4008, B4024, B4027, B4035, B4041, B4050, B4052, B4055, B4058, B4061, B4065, B4068, B4081;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3442: goto B3442;
      3445: goto B3445;
      3455: goto B3455;
      3459: goto B3459;
      3463: goto B3463;
      3466: goto B3466;
      3470: goto B3470;
      3479: goto B3479;
      3485: goto B3485;
      3493: goto B3493;
      3503: goto B3503;
      3513: goto B3513;
      3516: goto B3516;
      3522: goto B3522;
      3525: goto B3525;
      3535: goto B3535;
      3537: goto B3537;
      3543: goto B3543;
      3552: goto B3552;
      3564: goto B3564;
      3574: goto B3574;
      3577: goto B3577;
      3579: goto B3579;
      3585: goto B3585;
      3589: goto B3589;
      3596: goto B3596;
      3601: goto B3601;
      3609: goto B3609;
      3616: goto B3616;
      3621: goto B3621;
      3632: goto B3632;
      3634: goto B3634;
      3642: goto B3642;
      3648: goto B3648;
      3657: goto B3657;
      3664: goto B3664;
      3689: goto B3689;
      3691: goto B3691;
      3693: goto B3693;
      3700: goto B3700;
      3702: goto B3702;
      3705: goto B3705;
      3707: goto B3707;
      3713: goto B3713;
      3719: goto B3719;
      3723: goto B3723;
      3748: goto B3748;
      3750: goto B3750;
      3758: goto B3758;
      3782: goto B3782;
      3785: goto B3785;
      3787: goto B3787;
      3790: goto B3790;
      3792: goto B3792;
      3798: goto B3798;
      3804: goto B3804;
      3818: goto B3818;
      3826: goto B3826;
      3835: goto B3835;
      3841: goto B3841;
      3846: goto B3846;
      3848: goto B3848;
      3856: goto B3856;
      3880: goto B3880;
      3883: goto B3883;
      3885: goto B3885;
      3888: goto B3888;
      3890: goto B3890;
      3896: goto B3896;
      3902: goto B3902;
      3918: goto B3918;
      3927: goto B3927;
      3933: goto B3933;
      3938: goto B3938;
      3940: goto B3940;
      3948: goto B3948;
      3972: goto B3972;
      3975: goto B3975;
      3977: goto B3977;
      3980: goto B3980;
      3982: goto B3982;
      3988: goto B3988;
      3994: goto B3994;
      4008: goto B4008;
      4024: goto B4024;
      4027: goto B4027;
      4035: goto B4035;
      4041: goto B4041;
      4050: goto B4050;
      4052: goto B4052;
      4055: goto B4055;
      4058: goto B4058;
      4061: goto B4061;
      4065: goto B4065;
      4068: goto B4068;
      4081: goto B4081;
    else D.Trap('invalid continuation') end;
  B3442:
    PC := 3445;
    D.Invoke(D.Target(1),33);
    Exit;
  B3445:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+26)] := v1;
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(26);
    PC := 3455;
    D.Invoke(D.Target(8),1);
    Exit;
  B3455:
    v1 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    PC := 3459;
    D.Enter(24,D.Frame^);
    Exit;
  B3459:
    v1 := D.Words[D.Check(D.Frame^+20)];
    if v1=0 then begin D.Step(3466); goto B3466 end else begin D.Step(3463); goto B3463 end;
  B3463:
    D.Trap('TRAP 72');
    Exit;
  B3466:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 3470;
    D.Enter(33,D.Frame^);
    Exit;
  B3470:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3479;
    D.Invoke(D.Target(1),34);
    Exit;
  B3479:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Check(D.Frame^+20);
    D.ResultWord(v2);
    PC := 3485;
    D.Enter(28,D.Frame^);
    Exit;
  B3485:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3493;
    D.Enter(45,D.Frame^);
    Exit;
  B3493:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3503;
    D.Invoke(D.Target(8),6);
    Exit;
  B3503:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(0))];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 3513;
    D.Enter(42,D.Frame^);
    Exit;
  B3513:
    begin PC := 2868; Exit end;
  B3516:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3535); goto B3535 end else begin D.Step(3522); goto B3522 end;
  B3522:
    PC := 3525;
    D.Invoke(D.Target(1),31);
    Exit;
  B3525:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+25)] := v1;
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 3535;
    D.Invoke(D.Target(8),1);
    Exit;
  B3535:
    PC := 3537;
    D.Enter(35,D.Frame^);
    Exit;
  B3537:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    PC := 3543;
    D.Enter(33,D.Frame^);
    Exit;
  B3543:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3552;
    D.Invoke(D.Target(1),32);
    Exit;
  B3552:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3564;
    D.Invoke(D.Target(8),4);
    Exit;
  B3564:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(0))];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 3574;
    D.Enter(42,D.Frame^);
    Exit;
  B3574:
    begin PC := 2868; Exit end;
  B3577:
    PC := 3579;
    D.Enter(35,D.Frame^);
    Exit;
  B3579:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    PC := 3585;
    D.Enter(33,D.Frame^);
    Exit;
  B3585:
    v1 := D.Check(D.Frame^+23);
    D.ResultWord(v1);
    PC := 3589;
    D.Enter(28,D.Frame^);
    Exit;
  B3589:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3700); goto B3700 end else begin D.Step(3596); goto B3596 end;
  B3596:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v1);
    PC := 3601;
    D.Invoke(D.Target(1),30);
    Exit;
  B3601:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+27)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3616); goto B3616 end else begin D.Step(3609); goto B3609 end;
  B3609:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(3621); goto B3621 end;
  B3616:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(3621); goto B3621 end;
  B3621:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+19);
    v4 := D.Words[D.Check(D.Frame^+23)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3632;
    D.Enter(39,D.Frame^);
    Exit;
  B3632:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3691); goto B3691 end else begin D.Step(3634); goto B3634 end;
  B3634:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 3642;
    D.Invoke(D.Target(8),1);
    Exit;
  B3642:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3657); goto B3657 end else begin D.Step(3648); goto B3648 end;
  B3648:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    begin D.Step(3664); goto B3664 end;
  B3657:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    begin D.Step(3664); goto B3664 end;
  B3664:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+23)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v12))];
    D.ResultWord(v10);
    D.ResultWord(v14);
    PC := 3689;
    D.Enter(42,D.Frame^);
    Exit;
  B3689:
    begin D.Step(3693); goto B3693 end;
  B3691:
    PC := 3693;
    D.Enter(41,D.Frame^);
    Exit;
  B3693:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(D.Frame^+27)] := v1;
    begin PC := 2868; Exit end;
  B3700:
    PC := 3702;
    D.Enter(41,D.Frame^);
    Exit;
  B3702:
    begin PC := 2868; Exit end;
  B3705:
    PC := 3707;
    D.Enter(35,D.Frame^);
    Exit;
  B3707:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    PC := 3713;
    D.Enter(33,D.Frame^);
    Exit;
  B3713:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3719;
    D.Invoke(D.Target(1),1);
    Exit;
  B3719:
    v1 := D.Check(D.Frame^+23);
    D.ResultWord(v1);
    PC := 3723;
    D.Enter(28,D.Frame^);
    Exit;
  B3723:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v1)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v9)+5)] := v10;
    v11 := D.Check(D.Frame^+19);
    D.ResultWord(v11);
    D.ResultWord(0);
    PC := 3748;
    D.Enter(39,D.Frame^);
    Exit;
  B3748:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3785); goto B3785 end else begin D.Step(3750); goto B3750 end;
  B3750:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 3758;
    D.Invoke(D.Target(8),1);
    Exit;
  B3758:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v12) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(0))];
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 3782;
    D.Enter(42,D.Frame^);
    Exit;
  B3782:
    begin PC := 2868; Exit end;
  B3785:
    PC := 3787;
    D.Enter(41,D.Frame^);
    Exit;
  B3787:
    begin PC := 2868; Exit end;
  B3790:
    PC := 3792;
    D.Enter(35,D.Frame^);
    Exit;
  B3792:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    PC := 3798;
    D.Enter(33,D.Frame^);
    Exit;
  B3798:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3804;
    D.Invoke(D.Target(1),1);
    Exit;
  B3804:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Check(D.Frame^+20);
    D.ResultWord(v5);
    PC := 3818;
    D.Enter(28,D.Frame^);
    Exit;
  B3818:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3826;
    D.Enter(45,D.Frame^);
    Exit;
  B3826:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3841); goto B3841 end else begin D.Step(3835); goto B3835 end;
  B3835:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 2);
    begin D.Step(3841); goto B3841 end;
  B3841:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3846;
    D.Enter(39,D.Frame^);
    Exit;
  B3846:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3883); goto B3883 end else begin D.Step(3848); goto B3848 end;
  B3848:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 3856;
    D.Invoke(D.Target(8),1);
    Exit;
  B3856:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v12) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(0))];
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 3880;
    D.Enter(42,D.Frame^);
    Exit;
  B3880:
    begin PC := 2868; Exit end;
  B3883:
    PC := 3885;
    D.Enter(41,D.Frame^);
    Exit;
  B3885:
    begin PC := 2868; Exit end;
  B3888:
    PC := 3890;
    D.Enter(35,D.Frame^);
    Exit;
  B3890:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    PC := 3896;
    D.Enter(33,D.Frame^);
    Exit;
  B3896:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3902;
    D.Invoke(D.Target(1),1);
    Exit;
  B3902:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := LongInt(Int64(v5) + (6));
    D.ResultWord(v6);
    PC := 3918;
    D.Enter(28,D.Frame^);
    Exit;
  B3918:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3933); goto B3933 end else begin D.Step(3927); goto B3927 end;
  B3927:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 3);
    begin D.Step(3933); goto B3933 end;
  B3933:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3938;
    D.Enter(39,D.Frame^);
    Exit;
  B3938:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3975); goto B3975 end else begin D.Step(3940); goto B3940 end;
  B3940:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 3948;
    D.Invoke(D.Target(8),1);
    Exit;
  B3948:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v12) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(0))];
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 3972;
    D.Enter(42,D.Frame^);
    Exit;
  B3972:
    begin PC := 2868; Exit end;
  B3975:
    PC := 3977;
    D.Enter(41,D.Frame^);
    Exit;
  B3977:
    begin PC := 2868; Exit end;
  B3980:
    PC := 3982;
    D.Enter(35,D.Frame^);
    Exit;
  B3982:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    PC := 3988;
    D.Enter(33,D.Frame^);
    Exit;
  B3988:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 3994;
    D.Invoke(D.Target(1),1);
    Exit;
  B3994:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Check(D.Frame^+23);
    D.ResultWord(v5);
    PC := 4008;
    D.Enter(28,D.Frame^);
    Exit;
  B4008:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v1)+6)] := v6;
    v7 := D.Check(D.Frame^+19);
    v8 := D.Words[D.Check(D.Frame^+23)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4024;
    D.Enter(39,D.Frame^);
    Exit;
  B4024:
    v1 := D.Argument();
    if v1=0 then begin PC := 2868; Exit end else begin D.Step(4027); goto B4027 end;
  B4027:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(4041); goto B4041 end else begin D.Step(4035); goto B4035 end;
  B4035:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(4041); goto B4041 end;
  B4041:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin PC := 2868; Exit end;
  B4050:
    PC := 4052;
    D.Enter(43,D.Frame^);
    Exit;
  B4052:
    begin PC := 2868; Exit end;
  B4055:
    D.Trap('TRAP 81');
    Exit;
  B4058:
    begin PC := 2868; Exit end;
  B4061:
    v1 := D.Check(D.Frame^+23);
    D.ResultWord(v1);
    PC := 4065;
    D.Enter(28,D.Frame^);
    Exit;
  B4065:
    begin PC := 2868; Exit end;
  B4068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(0))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v7=0);
    if v8=0 then begin PC := 4085; Exit end else begin D.Step(4081); goto B4081 end;
  B4081:
    D.ResultWord(2147483520);
    D.ResultWord(2147483520);
    PC := 4085;
    D.Enter(42,D.Frame^);
    Exit;
  end;
  procedure Routine30_2;
  label B4085, B4087, B4088, B4094, B4095, B4113;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4085: goto B4085;
      4087: goto B4087;
      4088: goto B4088;
      4094: goto B4094;
      4095: goto B4095;
      4113: goto B4113;
    else D.Trap('invalid continuation') end;
  B4085:
    PC := 4087;
    D.Enter(40,D.Frame^);
    Exit;
  B4087:
    D.ReturnFrame();
    Exit;
  B4088:
    D.Words[D.Check(D.Frame^+28)] := 1;
    begin PC := 2868; Exit end;
  B4094:
    v1 := D.Argument();
    begin D.Step(4095); goto B4095 end;
  B4095:
    v1 := D.Pool()+48;
    v2 := D.Reserve(1);
    D.ResultWord(33);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 4113;
    D.Invoke(D.Target(7),9);
    Exit;
  B4113:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B4116, B4137, B4151, B4156, B4161, B4180, B4198, B4202, B4208, B4226, B4230, B4242, B4249, B4265, B4270, B4274, B4276, B4294, B4297;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4116: goto B4116;
      4137: goto B4137;
      4151: goto B4151;
      4156: goto B4156;
      4161: goto B4161;
      4180: goto B4180;
      4198: goto B4198;
      4202: goto B4202;
      4208: goto B4208;
      4226: goto B4226;
      4230: goto B4230;
      4242: goto B4242;
      4249: goto B4249;
      4265: goto B4265;
      4270: goto B4270;
      4274: goto B4274;
      4276: goto B4276;
      4294: goto B4294;
      4297: goto B4297;
    else D.Trap('invalid continuation') end;
  B4116:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(255);
    PC := 4137;
    D.Invoke(D.Target(7),2);
    Exit;
  B4137:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    v2 := D.Global(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Token(7,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 4151;
    D.IndirectCall();
    Exit;
  B4151:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4161); goto B4161 end else begin D.Step(4156); goto B4156 end;
  B4156:
    D.Words[D.ExternalAddress(D.Target(7),4)] := 1;
    D.ReturnFrame();
    Exit;
  B4161:
    v1 := D.Global(3);
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v2) + (4));
    D.ForwardWords(v1,v3,2);
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 1297699839);
    if v6=0 then begin D.Step(4202); goto B4202 end else begin D.Step(4180); goto B4180 end;
  B4180:
    v1 := D.Pool()+106;
    v2 := D.Reserve(1);
    D.ResultWord(31);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 4198;
    D.Invoke(D.Target(7),9);
    Exit;
  B4198:
    D.Release(1);
    begin D.Step(4242); goto B4242 end;
  B4202:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(4230); goto B4230 end else begin D.Step(4208); goto B4208 end;
  B4208:
    v1 := D.Pool()+108;
    v2 := D.Reserve(1);
    D.ResultWord(32);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 4226;
    D.Invoke(D.Target(7),9);
    Exit;
  B4226:
    D.Release(1);
    begin D.Step(4242); goto B4242 end;
  B4230:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    v7 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4242;
    D.Enter(30,D.Frame^);
    Exit;
  B4242:
    v1 := D.ExternalWord(D.Target(6),3);
    D.Store(v1);
    v2 := D.Global(2);
    D.ResultWord(v2);
    PC := 4249;
    D.IndirectCall();
    Exit;
  B4249:
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4274); goto B4274 end end else begin D.Step(4265); goto B4265 end;
  B4265:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4274); goto B4274 end end else begin D.Step(4270); goto B4270 end;
  B4270:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4274); goto B4274 end;
  B4274:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4297); goto B4297 end else begin D.Step(4276); goto B4276 end;
  B4276:
    v1 := D.Pool()+110;
    v2 := D.Reserve(1);
    D.ResultWord(33);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 4294;
    D.Invoke(D.Target(7),9);
    Exit;
  B4294:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4297:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B4303;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4303: goto B4303;
    else D.Trap('invalid continuation') end;
  B4303:
    v1 := D.ExternalWord(D.Target(1),15);
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.ExternalWord(D.Target(1),16);
    D.Words[D.Check(Int64(v2)+0)] := 2;
    v3 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v3)+0)] := 3;
    v4 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Check(Int64(v4)+0)] := 9;
    v5 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v5)+0)] := 4;
    v6 := D.ExternalWord(D.Target(1),12);
    D.Words[D.Check(Int64(v6)+0)] := 5;
    v7 := D.ExternalWord(D.Target(1),10);
    D.Words[D.Check(Int64(v7)+0)] := 6;
    v8 := D.ExternalWord(D.Target(1),13);
    D.Words[D.Check(Int64(v8)+0)] := 7;
    v9 := D.ExternalWord(D.Target(1),14);
    D.Words[D.Check(Int64(v9)+0)] := 8;
    v10 := D.Global(3);
    v11 := D.Global(4);
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Global(5);
    v14 := D.Global(6);
    v15 := -(1);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    D.Words[D.Check(Int64(v13)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B4371;
  begin
    case PC of
      4371: goto B4371;
    else D.Trap('invalid continuation') end;
  B4371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4372;
  var v1, v2: LongInt;
  begin
    case PC of
      4372: goto B4372;
    else D.Trap('invalid continuation') end;
  B4372:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(6)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    184..222: Routine5;
    223..232: Routine6;
    242..253: Routine7;
    274..285: Routine8;
    330..404: Routine9;
    405..436: Routine10;
    437..480: Routine11;
    481..520: Routine12;
    521..566: Routine13;
    567..703: Routine14;
    704..749: Routine15;
    750..764: Routine17;
    765..797: Routine18;
    799..857: Routine20;
    858..910: Routine21;
    911..942: Routine22;
    943..1236: Routine19;
    1240..1356: Routine23;
    1357..1563: Routine16;
    1564..1603: Routine2;
    1604..1604: Routine24;
    1616..1616: Routine25;
    1627..1627: Routine26;
    1650..1661: Routine27;
    1670..1742: Routine28;
    1743..1792: Routine29;
    1799..1829: Routine31;
    1830..1872: Routine32;
    1890..1915: Routine33;
    1916..2012: Routine34;
    2103..2116: Routine35;
    2117..2140: Routine37;
    2141..2168: Routine38;
    2169..2261: Routine36;
    2262..2343: Routine39;
    2345..2402: Routine40;
    2403..2423: Routine41;
    2424..2493: Routine42;
    2494..2546: Routine44;
    2549..2756: Routine43;
    2770..2803: Routine45;
    2804..3436: Routine30;
    3442..4081: Routine30_1;
    4085..4113: Routine30_2;
    4116..4297: Routine1;
    4303..4303: Routine3;
    4371..4371: Routine4;
    4372..4372: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
